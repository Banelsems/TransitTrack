import { DateTime } from 'luxon'
import { BaseModel, afterCreate, belongsTo, column } from '@adonisjs/lucid/orm'
import type { BelongsTo } from '@adonisjs/lucid/types/relations'
import Package from '#models/package'
import Tenant from '#models/tenant'
import { deliverNotificationsForTrackingEventId } from '#services/notification_delivery_runner'

export default class TrackingEvent extends BaseModel {
  @afterCreate()
  static async notifySubscribers(event: TrackingEvent) {
    try {
      await deliverNotificationsForTrackingEventId(event.id)
    } catch {
      return
    }
  }

  @column({ isPrimary: true })
  declare id: number

  @column()
  declare tenantId: number

  @column()
  declare packageId: number

  @column()
  declare status: 'CREATED' | 'IN_TRANSIT' | 'ARRIVED' | 'DELIVERED' | 'CANCELLED'

  @column()
  declare title: string | null

  @column()
  declare description: string | null

  @column()
  declare location: string | null

  @column.dateTime()
  declare occurredAt: DateTime

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @column.dateTime({ autoCreate: true, autoUpdate: true })
  declare updatedAt: DateTime | null

  @belongsTo(() => Tenant)
  declare tenant: BelongsTo<typeof Tenant>

  @belongsTo(() => Package)
  declare package: BelongsTo<typeof Package>
}
