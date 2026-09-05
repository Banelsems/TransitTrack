import { DateTime } from 'luxon'
import { BaseModel, belongsTo, column } from '@adonisjs/lucid/orm'
import type { BelongsTo } from '@adonisjs/lucid/types/relations'
import User from '#models/user'
import SupportTicket from '#models/support_ticket'

export default class SupportMessage extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare ticketId: number

  @column()
  declare authorUserId: number | null

  @column()
  declare authorType: 'CUSTOMER' | 'AGENT' | 'SYSTEM'

  @column()
  declare body: string

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @belongsTo(() => SupportTicket, { foreignKey: 'ticketId' })
  declare ticket: BelongsTo<typeof SupportTicket>

  @belongsTo(() => User, { foreignKey: 'authorUserId' })
  declare author: BelongsTo<typeof User>
}
