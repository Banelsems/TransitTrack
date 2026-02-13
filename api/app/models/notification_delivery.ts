import { DateTime } from 'luxon'
import { BaseModel, belongsTo, column } from '@adonisjs/lucid/orm'
import type { BelongsTo } from '@adonisjs/lucid/types/relations'
import PackageSubscription from '#models/package_subscription'
import TrackingEvent from '#models/tracking_event'

export type NotificationDeliveryStatus = 'SENT' | 'FAILED' | 'SKIPPED'

export default class NotificationDelivery extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare subscriptionId: number

  @column()
  declare trackingEventId: number

  @column()
  declare provider: string

  @column()
  declare status: NotificationDeliveryStatus

  @column()
  declare error: string | null

  @column.dateTime()
  declare sentAt: DateTime | null

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @column.dateTime({ autoCreate: true, autoUpdate: true })
  declare updatedAt: DateTime | null

  @belongsTo(() => PackageSubscription)
  declare subscription: BelongsTo<typeof PackageSubscription>

  @belongsTo(() => TrackingEvent)
  declare trackingEvent: BelongsTo<typeof TrackingEvent>
}
