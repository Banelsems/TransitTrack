import vine from '@vinejs/vine'

export const trackValidator = vine.compile(
  vine.object({
    tracking_number: vine.string().trim().minLength(3).maxLength(80),
  })
)
