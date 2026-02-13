import { test } from '@japa/runner'
import { deliverTrackingEventNotifications } from '#services/tracking_event_notifications'

test('deliverTrackingEventNotifications sends only once per subscription/event', async ({ assert }) => {
  const deliveries: any[] = []
  const marks: any[] = []
  const sends: any[] = []

  await deliverTrackingEventNotifications(
    {
      subscriptions: {
        async listActiveByPackageTrackingNumber() {
          return [
            { id: 1, channel: 'EMAIL', destination: 'a@test.com' },
            { id: 2, channel: 'EMAIL', destination: 'b@test.com' },
          ]
        },
        async markLastNotifiedEvent(params) {
          marks.push(params)
        },
      },
      deliveries: {
        async hasDelivery({ subscriptionId }) {
          return subscriptionId === 1
        },
        async recordDelivery(params) {
          deliveries.push(params)
        },
      },
      provider: {
        async sendTrackingUpdate(params) {
          sends.push(params)
          return { status: 'SENT', provider: 'smtp', sentAtIso: '2026-01-01T00:00:00.000Z' }
        },
      },
    },
    {
      event: {
        id: 10,
        status: 'IN_TRANSIT',
        title: null,
        description: null,
        location: null,
        occurredAtIso: '2026-01-01T00:00:00.000Z',
        trackingNumber: 'TT-123',
        tenantName: 'ACME',
        tenantSlug: 'acme',
      },
    }
  )

  assert.equal(sends.length, 1)
  assert.equal(sends[0].destination, 'b@test.com')
  assert.deepEqual(deliveries, [
    {
      subscriptionId: 2,
      trackingEventId: 10,
      provider: 'smtp',
      status: 'SENT',
      sentAtIso: '2026-01-01T00:00:00.000Z',
    },
  ])
  assert.deepEqual(marks, [{ subscriptionId: 2, trackingEventId: 10 }])
})

test('deliverTrackingEventNotifications records skipped deliveries', async ({ assert }) => {
  const deliveries: any[] = []
  const marks: any[] = []

  await deliverTrackingEventNotifications(
    {
      subscriptions: {
        async listActiveByPackageTrackingNumber() {
          return [{ id: 1, channel: 'EMAIL', destination: 'a@test.com' }]
        },
        async markLastNotifiedEvent(params) {
          marks.push(params)
        },
      },
      deliveries: {
        async hasDelivery() {
          return false
        },
        async recordDelivery(params) {
          deliveries.push(params)
        },
      },
      provider: {
        async sendTrackingUpdate() {
          return { status: 'SKIPPED', provider: 'smtp', reason: 'SMTP not configured' }
        },
      },
    },
    {
      event: {
        id: 11,
        status: 'ARRIVED',
        title: null,
        description: null,
        location: null,
        occurredAtIso: '2026-01-01T00:00:00.000Z',
        trackingNumber: 'TT-456',
        tenantName: 'ACME',
        tenantSlug: 'acme',
      },
    }
  )

  assert.deepEqual(deliveries, [
    {
      subscriptionId: 1,
      trackingEventId: 11,
      provider: 'smtp',
      status: 'SKIPPED',
      error: 'SMTP not configured',
    },
  ])
  assert.deepEqual(marks, [])
})
