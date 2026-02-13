import { DateTime } from 'luxon'
import { BaseModel, column, hasMany } from '@adonisjs/lucid/orm'
import type { HasMany } from '@adonisjs/lucid/types/relations'
import User from '#models/user'
import ShippingRate from '#models/shipping_rate'
import Shipment from '#models/shipment'
import Package from '#models/package'

export default class Tenant extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare name: string

  @column()
  declare slug: string

  @column()
  declare customDomain: string | null

  @column()
  declare dbName: string | null

  @column()
  declare dbHost: string | null

  @column()
  declare dbPort: number | null

  @column()
  declare dbUser: string | null

  @column()
  declare dbPasswordEncrypted: string | null

  @column()
  declare dbSsl: boolean

  @column()
  declare brandColor: string | null

  @column()
  declare logoUrl: string | null

  @column()
  declare coverImageUrl: string | null

  @column()
  declare description: string | null

  @column()
  declare whatsappNumber: string | null

  @column()
  declare addressChina: string | null

  @column()
  declare addressLocal: string | null

  @column()
  declare phoneChina: string | null

  @column()
  declare phoneLocal: string | null

  @column()
  declare workingHours: string | null

  @column()
  declare suspended: boolean

  @column()
  declare isDemo: boolean

  @column.dateTime()
  declare demoExpiresAt: DateTime | null

  @column()
  declare planId: number | null

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @column.dateTime({ autoCreate: true, autoUpdate: true })
  declare updatedAt: DateTime | null

  @hasMany(() => User)
  declare users: HasMany<typeof User>

  @hasMany(() => ShippingRate)
  declare shippingRates: HasMany<typeof ShippingRate>

  @hasMany(() => Shipment)
  declare shipments: HasMany<typeof Shipment>

  @hasMany(() => Package)
  declare packages: HasMany<typeof Package>
}
