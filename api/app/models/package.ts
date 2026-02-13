import { DateTime } from 'luxon'
import { BaseModel, belongsTo, column, hasMany } from '@adonisjs/lucid/orm'
import type { BelongsTo, HasMany } from '@adonisjs/lucid/types/relations'
import Shipment from '#models/shipment'
import Tenant from '#models/tenant'
import TrackingEvent from '#models/tracking_event'
import PackageSubscription from '#models/package_subscription'

export type PaymentStatus = 'UNPAID' | 'PARTIAL' | 'PAID' | 'REFUNDED'

export default class Package extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare tenantId: number

  @column()
  declare shipmentId: number | null

  @column()
  declare trackingNumber: string

  @column()
  declare status: 'CREATED' | 'IN_TRANSIT' | 'ARRIVED' | 'DELIVERED' | 'CANCELLED'

  @column()
  declare weightKg: string | null

  @column()
  declare description: string | null

  @column()
  declare paymentStatus: PaymentStatus

  @column()
  declare amountDue: string | null

  @column()
  declare amountPaid: string | null

  @column.dateTime()
  declare paidAt: DateTime | null

  @column()
  declare paymentMethod: string | null

  @column()
  declare receiptRef: string | null

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @column.dateTime({ autoCreate: true, autoUpdate: true })
  declare updatedAt: DateTime | null

  @belongsTo(() => Tenant)
  declare tenant: BelongsTo<typeof Tenant>

  @belongsTo(() => Shipment)
  declare shipment: BelongsTo<typeof Shipment>

  @hasMany(() => TrackingEvent)
  declare trackingEvents: HasMany<typeof TrackingEvent>

  @hasMany(() => PackageSubscription)
  declare subscriptions: HasMany<typeof PackageSubscription>
}
