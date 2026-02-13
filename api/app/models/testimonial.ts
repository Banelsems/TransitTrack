import { DateTime } from 'luxon'
import { BaseModel, column, belongsTo, hasMany } from '@adonisjs/lucid/orm'
import type { BelongsTo, HasMany } from '@adonisjs/lucid/types/relations'
import User from '#models/user'
import Tenant from '#models/tenant'
import TestimonialReply from '#models/testimonial_reply'
import TestimonialReaction from '#models/testimonial_reaction'

export default class Testimonial extends BaseModel {
  @column({ isPrimary: true })
  declare id: number

  @column()
  declare tenantId: number | null

  @column()
  declare userId: number | null

  @column()
  declare authorName: string

  @column()
  declare authorEmail: string | null

  @column()
  declare authorCompany: string | null

  @column()
  declare authorRole: string | null

  @column()
  declare authorAvatarUrl: string | null

  @column()
  declare content: string

  @column()
  declare rating: number

  @column()
  declare status: 'pending' | 'approved' | 'hidden' | 'rejected'

  @column()
  declare language: string

  @column()
  declare moderatedBy: number | null

  @column.dateTime()
  declare moderatedAt: DateTime | null

  @column()
  declare rejectionReason: string | null

  @column()
  declare isFeatured: boolean

  @column()
  declare displayOrder: number

  @column()
  declare source: string

  @column.dateTime({ autoCreate: true })
  declare createdAt: DateTime

  @column.dateTime({ autoCreate: true, autoUpdate: true })
  declare updatedAt: DateTime | null

  @belongsTo(() => User)
  declare user: BelongsTo<typeof User>

  @belongsTo(() => Tenant)
  declare tenant: BelongsTo<typeof Tenant>

  @belongsTo(() => User, { foreignKey: 'moderatedBy' })
  declare moderator: BelongsTo<typeof User>

  @hasMany(() => TestimonialReply)
  declare replies: HasMany<typeof TestimonialReply>

  @hasMany(() => TestimonialReaction)
  declare reactions: HasMany<typeof TestimonialReaction>
}
