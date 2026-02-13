import { test } from '@japa/runner'
import AuditLogService from '#services/audit_log_service'
import TenantAuditLog from '#models/tenant_audit_log'

test('audit log service is a no-op without tenantDb', async ({ assert }) => {
  let called = false
  const originalCreate = TenantAuditLog.create
  ;(TenantAuditLog as any).create = async () => {
    called = true
  }

  try {
    await AuditLogService.record(
      {
        request: { ip: () => '127.0.0.1', header: () => null },
        tenantDb: undefined,
      } as any,
      { action: 'test' }
    )

    assert.isFalse(called)
  } finally {
    ;(TenantAuditLog as any).create = originalCreate
  }
})

