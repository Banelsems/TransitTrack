import type { NotificationProvider } from '#services/tracking_event_notifications'
import firebaseService from '#services/firebase_service'
import { DateTime } from 'luxon'

export function createFirebaseNotificationProvider(): NotificationProvider {
  return {
    async sendTrackingUpdate({ channel, destination, event }) {
      if (channel !== 'PUSH') {
        return {
          status: 'SKIPPED',
          provider: 'firebase',
          reason: 'Channel not supported by Firebase provider',
        }
      }

      try {
        await firebaseService.sendNotification(event.tenantSlug, {
          type: 'tracking_update',
          title: `Mise à jour colis ${event.trackingNumber}`,
          body: `${event.status} - ${event.location || ''}`,
          recipientId: destination, // Assuming destination is userId
          data: {
            tracking_number: event.trackingNumber,
            event_id: event.id.toString(),
            status: event.status,
          },
        })

        return {
          status: 'SENT',
          provider: 'firebase',
          sentAtIso: DateTime.now().toISO(),
        }
      } catch (error) {
        return {
          status: 'FAILED',
          provider: 'firebase',
          error: error instanceof Error ? error.message : String(error),
        }
      }
    },
  }
}
