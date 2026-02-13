import { DateTime } from 'luxon'
import { BaseModel, column, belongsTo, hasMany } from '@adonisjs/lucid/orm'
import type { BelongsTo, HasMany } from '@adonisjs/lucid/types/relations'
import User from '#models/user'
import Plan from '#models/plan'
import Tenant from '#models/tenant'
import PaymentMethod from '#models/payment_method'
import CustomPaymentProvider from '#models/custom_payment_provider'
import PaymentProofFile from '#models/payment_proof_file'

export default class Payment extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare userId: number | null

  @column()
  declare planId: number

  @column()
  declare tenantId: number | null

  @column()
  declare paymentMethodId: number | null

  @column()
  declare customProviderId: number | null

  @column()
  declare amount: number

  @column()
  declare currency: string

  @column()
  declare billingCycle: string

  @column()
  declare status: 'pending' | 'processing' | 'completed' | 'failed' | 'refunded' | 'cancelled' | 'awaiting_validation'

  @column()
  declare transactionId: string | null

  @column()
  declare transactionData: Record<string, any> | null

  @column()
  declare proofFileUrl: string | null

  @column.dateTime()
  declare proofSubmittedAt: DateTime | null

  @column()
  declare proofData: Record<string, any> | null

  @column()
  declare validatedBy: number | null

  @column.dateTime()
  declare validatedAt: DateTime | null

  @column()
  declare validationNotes: string | null

  @column()
  declare rejectionReason: string | null

  @column()
  declare userEmail: string | null

  @column()
  declare userName: string | null

  @column()
  declare companyName: string | null

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @column.dateTime({ autoCreate: true, autoUpdate: true })
  declare updatedAt: DateTime | null

  @column.dateTime()
  declare completedAt: DateTime | null

  @belongsTo(() => User)
  declare user: BelongsTo<typeof User>

  @belongsTo(() => Plan)
  declare plan: BelongsTo<typeof Plan>

  @belongsTo(() => Tenant)
  declare tenant: BelongsTo<typeof Tenant>

  @belongsTo(() => PaymentMethod)
  declare paymentMethod: BelongsTo<typeof PaymentMethod>

  @belongsTo(() => CustomPaymentProvider)
  declare customProvider: BelongsTo<typeof CustomPaymentProvider>

  @belongsTo(() => User, { foreignKey: 'validatedBy' })
  declare validator: BelongsTo<typeof User>

  @hasMany(() => PaymentProofFile)
  declare proofFiles: HasMany<typeof PaymentProofFile>
}
