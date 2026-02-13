export type ShipmentStatus = 'CREATED' | 'IN_TRANSIT' | 'ARRIVED' | 'DELIVERED' | 'CANCELLED'

export type PropagateShipmentStatusParams = {
  tenantId: number
  shipmentId: number
  status: ShipmentStatus
}

export type ShipmentsRepository = {
  setStatus: (params: { tenantId: number; shipmentId: number; status: ShipmentStatus }) => Promise<void>
}

export type PackagesRepository = {
  setStatusByShipmentId: (params: {
    tenantId: number
    shipmentId: number
    status: ShipmentStatus
  }) => Promise<void>
}

export async function propagateShipmentStatus(
  deps: { shipments: ShipmentsRepository; packages: PackagesRepository },
  params: PropagateShipmentStatusParams
) {
  await deps.shipments.setStatus(params)
  await deps.packages.setStatusByShipmentId(params)
}
