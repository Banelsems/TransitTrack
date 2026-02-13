import type Tenant from '#models/tenant'
import type User from '#models/user'

declare module '@adonisjs/core/http' {
  export interface HttpContext {
    tenant: Tenant
    tenantDb?: { connectionName: string; tenantId: number }
    adminUser?: User
  }
}
