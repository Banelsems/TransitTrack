import vine from '@vinejs/vine'

export const submitTestimonialValidator = vine.compile(
  vine.object({
    author_name: vine.string().trim().minLength(2).maxLength(200),
    author_email: vine.string().email().trim().optional(),
    author_company: vine.string().trim().maxLength(200).optional(),
    author_role: vine.string().trim().maxLength(100).optional(),
    content: vine.string().trim().minLength(10).maxLength(5000),
    rating: vine.number().min(1).max(5),
    language: vine.string().trim().maxLength(10).optional(),
  })
)

export const moderateTestimonialValidator = vine.compile(
  vine.object({
    action: vine.enum(['approve', 'hide', 'reject']),
    reason: vine.string().trim().maxLength(1000).optional(),
  })
)

export const replyTestimonialValidator = vine.compile(
  vine.object({
    content: vine.string().trim().minLength(2).maxLength(2000),
  })
)

export const reactionValidator = vine.compile(
  vine.object({
    reaction_type: vine.enum(['helpful', 'like', 'love']),
  })
)
