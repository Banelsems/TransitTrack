import vine from '@vinejs/vine'

const money = vine.string().trim().regex(/^\d+(\.\d{1,2})?$/)

export const packagePaymentUpdateValidator = vine.compile(
  vine.object({
    payment_status: vine.enum(['UNPAID', 'PARTIAL', 'PAID', 'REFUNDED'] as const),
    amount_due: money.optional(),
    amount_paid: money.optional(),
    paid_at: vine.string().trim().optional(),
    payment_method: vine.string().trim().maxLength(40).optional(),
    receipt_ref: vine.string().trim().maxLength(1000).optional(),
  })
)
