export type NotificationChannel = 'EMAIL' | 'PUSH'

export type Subscription = {
  id: number
  channel: NotificationChannel
  destination: string
}

export type TrackingEventForNotification = {
  id: number
  status: string
  title: string | null
  description: string | null
  location: string | null
  occurredAtIso: string
  trackingNumber: string
  tenantName: string
  tenantSlug: string
}

export type NotificationSendResult =
  | { status: 'SENT'; provider: string; sentAtIso: string }
  | { status: 'FAILED'; provider: string; error: string }
  | { status: 'SKIPPED'; provider: string; reason: string }

export type DeliveriesRepository = {
  hasDelivery: (params: { subscriptionId: number; trackingEventId: number }) => Promise<boolean>
  recordDelivery: (params: {
    subscriptionId: number
    trackingEventId: number
    provider: string
    status: 'SENT' | 'FAILED' | 'SKIPPED'
    error?: string
    sentAtIso?: string
  }) => Promise<void>
}

export type SubscriptionsRepository = {
  listActiveByPackageTrackingNumber: (params: {
    trackingNumber: string
    tenantSlug: string
  }) => Promise<Subscription[]>
  markLastNotifiedEvent: (params: { subscriptionId: number; trackingEventId: number }) => Promise<void>
}

export type NotificationProvider = {
  sendTrackingUpdate: (params: {
    channel: NotificationChannel
    destination: string
    event: TrackingEventForNotification
  }) => Promise<NotificationSendResult>
}

export async function deliverTrackingEventNotifications(
  deps: {
    subscriptions: SubscriptionsRepository
    deliveries: DeliveriesRepository
    provider: NotificationProvider
  },
  params: { event: TrackingEventForNotification }
) {
  const subscriptions = await deps.subscriptions.listActiveByPackageTrackingNumber({
    trackingNumber: params.event.trackingNumber,
    tenantSlug: params.event.tenantSlug,
  })

  for (const subscription of subscriptions) {
    const alreadyDelivered = await deps.deliveries.hasDelivery({
      subscriptionId: subscription.id,
      trackingEventId: params.event.id,
    })
    if (alreadyDelivered) {
      continue
    }

    const sendResult = await deps.provider.sendTrackingUpdate({
      channel: subscription.channel,
      destination: subscription.destination,
      event: params.event,
    })

    if (sendResult.status === 'SENT') {
      await deps.deliveries.recordDelivery({
        subscriptionId: subscription.id,
        trackingEventId: params.event.id,
        provider: sendResult.provider,
        status: 'SENT',
        sentAtIso: sendResult.sentAtIso,
      })
      await deps.subscriptions.markLastNotifiedEvent({
        subscriptionId: subscription.id,
        trackingEventId: params.event.id,
      })
      continue
    }

    if (sendResult.status === 'SKIPPED') {
      await deps.deliveries.recordDelivery({
        subscriptionId: subscription.id,
        trackingEventId: params.event.id,
        provider: sendResult.provider,
        status: 'SKIPPED',
        error: sendResult.reason,
      })
      continue
    }

    await deps.deliveries.recordDelivery({
      subscriptionId: subscription.id,
      trackingEventId: params.event.id,
      provider: sendResult.provider,
      status: 'FAILED',
      error: sendResult.error,
    })
  }
}
