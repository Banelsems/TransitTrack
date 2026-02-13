import { DateTime } from 'luxon'
import TrackingEvent from '#models/tracking_event'
import PackageSubscription from '#models/package_subscription'
import NotificationDelivery from '#models/notification_delivery'
import { createSmtpNotificationProvider } from '#services/notification_smtp_provider'
import { createFirebaseNotificationProvider } from '#services/notification_firebase_provider'
import {
  deliverTrackingEventNotifications,
  type TrackingEventForNotification,
  type NotificationProvider,
} from '#services/tracking_event_notifications'

function createCompositeProvider(): NotificationProvider {
  const smtp = createSmtpNotificationProvider()
  const firebase = createFirebaseNotificationProvider()

  return {
    async sendTrackingUpdate(params) {
      if (params.channel === 'EMAIL') {
        return smtp.sendTrackingUpdate(params)
      }
      if (params.channel === 'PUSH') {
        return firebase.sendTrackingUpdate(params)
      }
      return {
        status: 'SKIPPED',
        provider: 'composite',
        reason: `Unsupported channel: ${params.channel}`,
      }
    },
  }
}

export async function deliverNotificationsForTrackingEventId(trackingEventId: number) {
  const trackingEvent = await TrackingEvent.query()
    .where('id', trackingEventId)
    .preload('package', (pkgQuery) => pkgQuery.preload('tenant'))
    .first()

  if (!trackingEvent) return

  const pkg = trackingEvent.package
  const tenant = pkg.tenant

  const event: TrackingEventForNotification = {
    id: trackingEvent.id,
    status: trackingEvent.status,
    title: trackingEvent.title,
    description: trackingEvent.description,
    location: trackingEvent.location,
    occurredAtIso: trackingEvent.occurredAt.toUTC().toISO()!,
    trackingNumber: pkg.trackingNumber,
    tenantName: tenant.name,
    tenantSlug: tenant.slug,
  }

  await deliverTrackingEventNotifications(
    {
      subscriptions: {
        async listActiveByPackageTrackingNumber() {
          const subscriptions = await PackageSubscription.query()
            .where('package_id', pkg.id)
            .where('active', true)

          return subscriptions.map((s) => ({
            id: s.id,
            channel: s.channel,
            destination: s.destination,
          }))
        },
        async markLastNotifiedEvent({ subscriptionId, trackingEventId }) {
          await PackageSubscription.query()
            .where('id', subscriptionId)
            .update({ last_notified_event_id: trackingEventId, updated_at: new Date() })
        },
      },
      deliveries: {
        async hasDelivery({ subscriptionId, trackingEventId }) {
          const existing = await NotificationDelivery.query()
            .where('subscription_id', subscriptionId)
            .where('tracking_event_id', trackingEventId)
            .first()
          return Boolean(existing)
        },
        async recordDelivery({ subscriptionId, trackingEventId, provider, status, error, sentAtIso }) {
          await NotificationDelivery.create({
            subscriptionId,
            trackingEventId,
            provider,
            status,
            error: error ?? null,
            sentAt: sentAtIso ? DateTime.fromISO(sentAtIso) : null,
          })
        },
      },
      provider: createCompositeProvider(),
    },
    { event }
  )
}
