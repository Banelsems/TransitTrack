import admin from 'firebase-admin'
import env from '#start/env'
import logger from '@adonisjs/core/services/logger'

export interface NotificationPayload {
  type: 'tracking_update' | 'delivered' | 'payment_success' | 'payment_failed' | 'system' | 'alert'
  title: string
  body: string
  data?: Record<string, string>
  recipientId: string | 'all'
}

export class FirebaseService {
  private initialized = false

  constructor() {
    this.initialize()
  }

  private initialize() {
    if (this.initialized) return

    try {
      const serviceAccountPath = env.get('FIREBASE_SERVICE_ACCOUNT_PATH')
      // Alternatively, parse JSON from env
      // const serviceAccount = JSON.parse(env.get('FIREBASE_SERVICE_ACCOUNT_JSON'))
      
      if (serviceAccountPath) {
        admin.initializeApp({
          credential: admin.credential.cert(serviceAccountPath),
        })
        this.initialized = true
        logger.info('Firebase Admin SDK initialized successfully')
      } else {
        logger.warn('FIREBASE_SERVICE_ACCOUNT_PATH not set. Firebase features will be disabled.')
      }
    } catch (error) {
      logger.error({ err: error }, 'Failed to initialize Firebase Admin SDK')
    }
  }

  public getFirestore() {
    if (!this.initialized) throw new Error('Firebase not initialized')
    return admin.firestore()
  }

  public getMessaging() {
    if (!this.initialized) throw new Error('Firebase not initialized')
    return admin.messaging()
  }

  /**
   * Register a device token for a user in a specific tenant
   */
  public async registerDeviceToken(
    tenantId: string,
    userId: string,
    token: string,
    platform: 'web' | 'ios' | 'android'
  ) {
    if (!this.initialized) return

    const db = this.getFirestore()
    // Use token as document ID to avoid duplicates easily
    const deviceRef = db.collection(`tenants/${tenantId}/user_devices`).doc(token)

    await deviceRef.set({
      user_id: userId,
      fcm_token: token,
      platform,
      last_active: admin.firestore.FieldValue.serverTimestamp(),
    }, { merge: true })
  }

  /**
   * Remove a device token
   */
  public async removeDeviceToken(tenantId: string, token: string) {
    if (!this.initialized) return
    const db = this.getFirestore()
    await db.collection(`tenants/${tenantId}/user_devices`).doc(token).delete()
  }

  /**
   * Send a notification to a specific user or all users in a tenant
   */
  public async sendNotification(tenantId: string, payload: NotificationPayload) {
    if (!this.initialized) return

    const db = this.getFirestore()
    const messaging = this.getMessaging()

    // 1. Save to Firestore
    const notificationRef = db.collection(`tenants/${tenantId}/notifications`).doc()
    await notificationRef.set({
      id: notificationRef.id,
      type: payload.type,
      title: payload.title,
      body: payload.body,
      data: payload.data || {},
      read: false, // Default for individual
      recipient_id: payload.recipientId,
      created_at: admin.firestore.FieldValue.serverTimestamp(),
    })

    // 2. Send FCM
    let tokens: string[] = []

    if (payload.recipientId === 'all') {
      // For broadcast, we might use a topic, but here we'll query all devices for simplicity in this scope
      // Ideally: Subscribe users to `tenant_{tenantId}` topic.
      // Let's assume we use topics for broadcast to save resources.
      const topic = `tenant_${tenantId}`
      try {
        await messaging.send({
          topic: topic,
          notification: {
            title: payload.title,
            body: payload.body,
          },
          data: {
            ...payload.data,
            notification_id: notificationRef.id,
            click_action: 'FLUTTER_NOTIFICATION_CLICK', 
          },
        })
      } catch (error) {
        logger.error({ err: error }, `Failed to send broadcast to topic ${topic}`)
      }
      return
    } else {
      // Get user devices
      const devicesSnapshot = await db
        .collection(`tenants/${tenantId}/user_devices`)
        .where('user_id', '==', payload.recipientId)
        .get()

      tokens = devicesSnapshot.docs.map(doc => doc.data().fcm_token)
    }

    if (tokens.length === 0) return

    // Send multicast
    // Note: sendEachForMulticast is better for error handling (invalid tokens)
    const message = {
      notification: {
        title: payload.title,
        body: payload.body,
      },
      data: {
        ...payload.data,
        notification_id: notificationRef.id,
        click_action: 'FLUTTER_NOTIFICATION_CLICK',
      },
      tokens: tokens,
    }

    try {
      const response = await messaging.sendEachForMulticast(message)
      
      // Cleanup invalid tokens
      if (response.failureCount > 0) {
        const failedTokens: string[] = []
        response.responses.forEach((resp, idx) => {
          if (!resp.success) {
            const error = resp.error
            if (error?.code === 'messaging/registration-token-not-registered' || 
                error?.code === 'messaging/invalid-argument') {
              failedTokens.push(tokens[idx])
            }
          }
        })

        if (failedTokens.length > 0) {
          const batch = db.batch()
          failedTokens.forEach(t => {
            const ref = db.collection(`tenants/${tenantId}/user_devices`).doc(t)
            batch.delete(ref)
          })
          await batch.commit()
          logger.info(`Cleaned up ${failedTokens.length} invalid tokens`)
        }
      }
    } catch (error) {
      logger.error({ err: error }, 'Failed to send FCM messages')
    }
  }
}

export default new FirebaseService()
