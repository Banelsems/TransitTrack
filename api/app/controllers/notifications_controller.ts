import type { HttpContext } from '@adonisjs/core/http'
import firebaseService from '#services/firebase_service'
import admin from 'firebase-admin'

export default class NotificationsController {
  
  /**
   * Register a device token
   */
  public async registerDevice({ request, response, auth }: HttpContext) {
    const user = auth.user!
    const tenantId = request.header('x-tenant-slug')
    
    if (!tenantId) {
      return response.badRequest({ message: 'Missing x-tenant-slug header' })
    }

    const { token, platform } = request.only(['token', 'platform'])
    
    if (!token || !platform) {
      return response.badRequest({ message: 'Token and platform are required' })
    }

    await firebaseService.registerDeviceToken(
      tenantId as string,
      user.id.toString(), // user.id is number usually in Lucid, convert to string
      token,
      platform
    )

    return response.ok({ message: 'Device registered successfully' })
  }

  /**
   * Remove a device token
   */
  public async removeDevice({ request, response }: HttpContext) {
    const tenantId = request.header('x-tenant-slug')
    const { token } = request.only(['token'])

    if (!tenantId) {
      return response.badRequest({ message: 'Missing x-tenant-slug header' })
    }

    if (!token) {
      return response.badRequest({ message: 'Token is required' })
    }

    await firebaseService.removeDeviceToken(tenantId as string, token)

    return response.ok({ message: 'Device removed successfully' })
  }

  /**
   * List notifications (via Firestore usually, but API provided as backup/admin)
   */
  public async index({ request, response, auth }: HttpContext) {
    const user = auth.user!
    const tenantId = request.header('x-tenant-slug')

    if (!tenantId) {
      return response.badRequest({ message: 'Missing x-tenant-slug header' })
    }

    try {
      const db = firebaseService.getFirestore()
      const snapshot = await db.collection(`tenants/${tenantId}/notifications`)
        .where('recipient_id', 'in', [user.id.toString(), 'all'])
        .orderBy('created_at', 'desc')
        .limit(20)
        .get()

      const notifications = snapshot.docs.map(doc => {
        const data = doc.data()
        // Convert timestamp to ISO string if needed
        return {
          ...data,
          created_at: data.created_at?.toDate(),
        }
      })

      return response.ok(notifications)
    } catch (error) {
      return response.internalServerError({ message: 'Failed to fetch notifications', error: error.message })
    }
  }

  /**
   * Mark notification as read
   * Note: This is better done client-side with Firestore directly, but implemented here as requested
   */
  public async markAsRead({ request, response, params, auth }: HttpContext) {
    const user = auth.user!
    const tenantId = request.header('x-tenant-slug')
    const notificationId = params.id

    if (!tenantId) {
      return response.badRequest({ message: 'Missing x-tenant-slug header' })
    }

    try {
      const db = firebaseService.getFirestore()
      const notifRef = db.collection(`tenants/${tenantId}/notifications`).doc(notificationId)
      
      const doc = await notifRef.get()
      if (!doc.exists) {
        return response.notFound({ message: 'Notification not found' })
      }

      const data = doc.data()
      if (data?.recipient_id !== user.id.toString() && data?.recipient_id !== 'all') {
        return response.forbidden({ message: 'Not authorized' })
      }

      // If it's a broadcast ('all'), we can't just update the doc 'read' field because it affects everyone.
      // For broadcast, we usually track 'read' status in a separate collection: `notifications/{id}/read_receipts/{userId}`
      // OR we just assume this endpoint is for personal notifications.
      
      if (data?.recipient_id === 'all') {
        // Implement read receipt logic or ignore for now
         await notifRef.collection('read_receipts').doc(user.id.toString()).set({
           read_at: admin.firestore.FieldValue.serverTimestamp()
         })
      } else {
        await notifRef.update({ read: true })
      }

      return response.ok({ message: 'Marked as read' })
    } catch (error) {
      return response.internalServerError({ message: 'Failed to update notification', error: error.message })
    }
  }
}
