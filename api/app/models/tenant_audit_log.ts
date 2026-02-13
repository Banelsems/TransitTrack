import { DateTime } from 'luxon'
import { BaseModel, column } from '@adonisjs/lucid/orm'

export default class TenantAuditLog extends BaseModel {
  static table = 'tenant_audit_logs'

  @column({ isPrimary: true })
  declare id: number

  @column()
  declare tenantId: number | null

  @column()
  declare actorUserId: number | null

  @column()
  declare action: string

  @column()
  declare entity: string | null

  @column()
  declare entityId: string | null

  @column()
  declare ip: string | null

  @column()
  declare userAgent: string | null

  @column()
  declare metadata: unknown | null

  @column.dateTime()
  declare createdAt: DateTime
}

