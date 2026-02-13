import vine from '@vinejs/vine'

const money = vine.string().trim().regex(/^\d+(\.\d{1,2})?$/)

export const shippingRateUpdateValidator = vine.compile(
  vine.object({
    country_destination: vine.string().trim().minLength(2).maxLength(120).optional(),
    transport_type: vine.enum(['AIR', 'SEA'] as const).optional(),
    price_per_kg: money.optional(),
    minimum_charge: money.optional(),
    estimated_days: vine.number().min(1).max(365).optional(),
    active: vine.boolean().optional(),
  })
)
