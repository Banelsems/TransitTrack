import { DateTime } from 'luxon'
import { BaseModel, column } from '@adonisjs/lucid/orm'

export default class PaymentMethod extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare name: string

  @column()
  declare code: string

  @column()
  declare type: string

  @column()
  declare provider: string | null

  @column()
  declare phoneNumber: string | null

  @column()
  declare accountName: string | null

  @column()
  declare accountDetails: Record<string, any> | null

  @column()
  declare instructions: string | null

  @column()
  declare logoUrl: string | null

  @column()
  declare countries: string[] | null

  @column()
  declare isActive: boolean

  @column()
  declare requiresValidation: boolean

  @column()
  declare displayOrder: number

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @column.dateTime({ autoCreate: true, autoUpdate: true })
  declare updatedAt: DateTime | null
}
