import type { HttpContext } from '@adonisjs/core/http'
import TenantAuditLog from '#models/tenant_audit_log'

export default class AuditLogService {
  static async record(
    ctx: HttpContext,
    params: {
      action: string
      entity?: string
      entityId?: string | number
      metadata?: unknown
    }
  ) {
    if (!ctx.tenantDb) return

    await TenantAuditLog.create(
      {
        tenantId: ctx.tenantDb.tenantId,
        actorUserId: ctx.adminUser?.id ?? null,
        action: params.action,
        entity: params.entity ?? null,
        entityId: params.entityId != null ? String(params.entityId) : null,
        ip: ctx.request.ip() ?? null,
        userAgent: ctx.request.header('user-agent') ?? null,
        metadata: params.metadata ?? null,
      },
      { connection: ctx.tenantDb.connectionName }
    )
  }
}

