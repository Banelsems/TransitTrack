import { DateTime } from 'luxon'
import { BaseModel, column } from '@adonisjs/lucid/orm'

export default class Plan extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare name: string

  @column()
  declare code: string

  @column()
  declare description: string | null

  @column()
  declare priceMonthly: number

  @column()
  declare priceYearly: number | null

  @column()
  declare currency: string

  @column()
  declare maxPackagesPerMonth: number | null

  @column()
  declare maxUsers: number | null

  @column()
  declare customBranding: boolean

  @column()
  declare whatsappNotifications: boolean

  @column()
  declare onlinePayments: boolean

  @column()
  declare customDomain: boolean

  @column()
  declare apiAccess: boolean

  @column()
  declare prioritySupport: boolean

  @column()
  declare features: Record<string, any> | null

  @column()
  declare isActive: boolean

  @column()
  declare isPopular: boolean

  @column()
  declare displayOrder: number

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @column.dateTime({ autoCreate: true, autoUpdate: true })
  declare updatedAt: DateTime | null
}
