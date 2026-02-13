import { DateTime } from 'luxon'
import { BaseModel, column, belongsTo } from '@adonisjs/lucid/orm'
import type { BelongsTo } from '@adonisjs/lucid/types/relations'
import Payment from '#models/payment'

export default class PaymentProofFile extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare paymentId: number

  @column()
  declare fileUrl: string

  @column()
  declare fileName: string | null

  @column()
  declare fileType: string | null

  @column()
  declare fileSize: number | null

  @column.dateTime({ autoCreate: true })
  declare uploadedAt: DateTime

  @belongsTo(() => Payment)
  declare payment: BelongsTo<typeof Payment>
}
