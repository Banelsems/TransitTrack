import { DateTime } from 'luxon'
import { BaseModel, belongsTo, column, hasMany } from '@adonisjs/lucid/orm'
import type { BelongsTo, HasMany } from '@adonisjs/lucid/types/relations'
import Tenant from '#models/tenant'
import Package from '#models/package'

export default class Shipment extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare tenantId: number

  @column()
  declare reference: string | null

  @column()
  declare status: 'CREATED' | 'IN_TRANSIT' | 'ARRIVED' | 'DELIVERED' | 'CANCELLED'

  @column()
  declare transportType: 'AIR' | 'SEA' | 'ROAD'

  @column()
  declare origin: string | null

  @column()
  declare destination: string | null

  @column()
  declare carrier: string | null

  @column()
  declare notes: string | null

  @column.dateTime()
  declare departedAt: DateTime | null

  @column.dateTime()
  declare arrivedAt: DateTime | null

  @column.dateTime()
  declare estimatedArrival: DateTime | null

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @column.dateTime({ autoCreate: true, autoUpdate: true })
  declare updatedAt: DateTime | null

  @belongsTo(() => Tenant)
  declare tenant: BelongsTo<typeof Tenant>

  @hasMany(() => Package)
  declare packages: HasMany<typeof Package>
}
