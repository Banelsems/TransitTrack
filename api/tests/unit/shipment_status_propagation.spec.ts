import { test } from '@japa/runner'
import { propagateShipmentStatus } from '#services/shipment_status_propagation'

test('propagateShipmentStatus updates shipment then packages', async ({ assert }) => {
  const calls: string[] = []

  await propagateShipmentStatus(
    {
      shipments: {
        async setStatus() {
          calls.push('shipment')
        },
      },
      packages: {
        async setStatusByShipmentId() {
          calls.push('packages')
        },
      },
    },
    { tenantId: 10, shipmentId: 20, status: 'IN_TRANSIT' }
  )

  assert.deepEqual(calls, ['shipment', 'packages'])
})
