import { DateTime } from 'luxon'
import { BaseModel, belongsTo, column, hasMany } from '@adonisjs/lucid/orm'
import type { BelongsTo, HasMany } from '@adonisjs/lucid/types/relations'
import Package from '#models/package'
import Tenant from '#models/tenant'
import NotificationDelivery from '#models/notification_delivery'

export type NotificationChannel = 'EMAIL' | 'PUSH'

export default class PackageSubscription extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare tenantId: number

  @column()
  declare packageId: number

  @column()
  declare channel: NotificationChannel

  @column()
  declare destination: string

  @column()
  declare unsubscribeToken: string

  @column()
  declare lastNotifiedEventId: number | null

  @column()
  declare active: boolean

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @column.dateTime({ autoCreate: true, autoUpdate: true })
  declare updatedAt: DateTime | null

  @belongsTo(() => Tenant)
  declare tenant: BelongsTo<typeof Tenant>

  @belongsTo(() => Package)
  declare package: BelongsTo<typeof Package>

  @hasMany(() => NotificationDelivery, { foreignKey: 'subscriptionId' })
  declare deliveries: HasMany<typeof NotificationDelivery>
}
