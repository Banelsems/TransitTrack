import { DateTime } from 'luxon'
import { BaseModel, belongsTo, column, hasMany } from '@adonisjs/lucid/orm'
import type { BelongsTo, HasMany } from '@adonisjs/lucid/types/relations'
import Tenant from '#models/tenant'
import User from '#models/user'
import SupportMessage from '#models/support_message'

export default class SupportTicket extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare tenantId: number

  @column()
  declare requesterUserId: number | null

  @column()
  declare requesterEmail: string | null

  @column()
  declare subject: string

  @column()
  declare status: 'OPEN' | 'IN_PROGRESS' | 'WAITING' | 'RESOLVED' | 'CLOSED'

  @column()
  declare priority: 'LOW' | 'MEDIUM' | 'HIGH' | 'URGENT'

  @column()
  declare assignedTo: number | null

  @column.dateTime()
  declare slaDueAt: DateTime | null

  @column.dateTime()
  declare resolvedAt: DateTime | null

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @column.dateTime({ autoCreate: true, autoUpdate: true })
  declare updatedAt: DateTime | null

  @belongsTo(() => Tenant)
  declare tenant: BelongsTo<typeof Tenant>

  @belongsTo(() => User, { foreignKey: 'requesterUserId' })
  declare requester: BelongsTo<typeof User>

  @belongsTo(() => User, { foreignKey: 'assignedTo' })
  declare assignee: BelongsTo<typeof User>

  @hasMany(() => SupportMessage, { foreignKey: 'ticketId' })
  declare messages: HasMany<typeof SupportMessage>
}
