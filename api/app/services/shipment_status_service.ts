import Package from '#models/package'
import Shipment from '#models/shipment'
import { propagateShipmentStatus, type ShipmentStatus } from '#services/shipment_status_propagation'

export async function setShipmentStatus(params: {
  tenantId: number
  shipmentId: number
  status: ShipmentStatus
}) {
  return propagateShipmentStatus(
    {
      shipments: {
        async setStatus({ tenantId, shipmentId, status }) {
          await Shipment.query()
            .where('tenant_id', tenantId)
            .where('id', shipmentId)
            .update({ status, updated_at: new Date() })
        },
      },
      packages: {
        async setStatusByShipmentId({ tenantId, shipmentId, status }) {
          await Package.query()
            .where('tenant_id', tenantId)
            .where('shipment_id', shipmentId)
            .update({ status, updated_at: new Date() })
        },
      },
    },
    params
  )
}
