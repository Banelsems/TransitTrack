import vine from '@vinejs/vine'

export const initiatePaymentValidator = vine.compile(
  vine.object({
    plan_id: vine.number(),
    payment_method_id: vine.number(),
    custom_provider_id: vine.number().optional(),
    billing_cycle: vine.enum(['monthly', 'yearly']),
    user_email: vine.string().email().trim(),
    user_name: vine.string().trim().minLength(2).maxLength(200),
    company_name: vine.string().trim().maxLength(200).optional(),
  })
)

export const submitProofValidator = vine.compile(
  vine.object({
    transaction_ref: vine.string().trim().maxLength(200).optional(),
    payment_date: vine.string().trim().optional(),
    payment_time: vine.string().trim().optional(),
    notes: vine.string().trim().maxLength(1000).optional(),
    file_url: vine.string().trim().maxLength(500).optional(),
    file_name: vine.string().trim().maxLength(255).optional(),
    file_type: vine.string().trim().maxLength(50).optional(),
    file_size: vine.number().optional(),
  })
)

export const validatePaymentValidator = vine.compile(
  vine.object({
    notes: vine.string().trim().maxLength(1000).optional(),
  })
)

export const rejectPaymentValidator = vine.compile(
  vine.object({
    reason: vine.string().trim().minLength(5).maxLength(1000),
  })
)

export const createPaymentMethodValidator = vine.compile(
  vine.object({
    name: vine.string().trim().minLength(2).maxLength(100),
    code: vine.string().trim().minLength(2).maxLength(50),
    type: vine.string().trim().maxLength(50),
    provider: vine.string().trim().maxLength(100).optional(),
    phone_number: vine.string().trim().maxLength(50).optional(),
    account_name: vine.string().trim().maxLength(200).optional(),
    instructions: vine.string().trim().maxLength(2000).optional(),
    logo_url: vine.string().trim().maxLength(500).optional(),
    is_active: vine.boolean().optional(),
    requires_validation: vine.boolean().optional(),
    display_order: vine.number().optional(),
  })
)

export const createCustomProviderValidator = vine.compile(
  vine.object({
    name: vine.string().trim().minLength(2).maxLength(100),
    code: vine.string().trim().minLength(2).maxLength(50),
    phone_number: vine.string().trim().minLength(3).maxLength(50),
    account_name: vine.string().trim().maxLength(200).optional(),
    instructions: vine.string().trim().maxLength(2000).optional(),
    logo_url: vine.string().trim().maxLength(500).optional(),
    is_active: vine.boolean().optional(),
    display_order: vine.number().optional(),
  })
)
