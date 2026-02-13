import vine from '@vinejs/vine'

const money = vine.string().trim().regex(/^\d+(\.\d{1,2})?$/)

export const shippingRateCreateValidator = vine.compile(
  vine.object({
    country_destination: vine.string().trim().minLength(2).maxLength(120),
    transport_type: vine.enum(['AIR', 'SEA'] as const),
    price_per_kg: money,
    minimum_charge: money,
    estimated_days: vine.number().min(1).max(365),
    active: vine.boolean().optional(),
  })
)
