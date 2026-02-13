import Tenant from '#models/tenant'
import PackageRoute from '#models/package_route'
import CacheService from '#services/cache_service'
import TenantConnectionManager from '#services/tenant_connection_manager'

export type RoutedTenant = {
  tenant: Tenant
  connectionName: string
}

export default class TrackingRouterService {
  static async resolveTenantForTrackingNumber(trackingNumber: string): Promise<RoutedTenant | null> {
    const cacheKey = `route:${trackingNumber}`
    const cached = await CacheService.get(cacheKey)
    if (cached) {
      const parsed = JSON.parse(cached) as { tenantId: number }
      const tenant = await Tenant.find(parsed.tenantId)
      if (!tenant) return null
      if (tenant.suspended) return null
      return { tenant, connectionName: TenantConnectionManager.ensureConnection(tenant) }
    }

    const route = await PackageRoute.find(trackingNumber)
    if (!route) return null

    const tenant = await Tenant.find(route.tenantId)
    if (!tenant) return null
    if (tenant.suspended) return null

    await CacheService.set(cacheKey, JSON.stringify({ tenantId: tenant.id }), 3600)
    return { tenant, connectionName: TenantConnectionManager.ensureConnection(tenant) }
  }
}

