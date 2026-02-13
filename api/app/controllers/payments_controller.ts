import type { HttpContext } from '@adonisjs/core/http'
import Plan from '#models/plan'
import Payment from '#models/payment'
import * as paymentService from '#services/payment_service'
import {
  initiatePaymentValidator,
  submitProofValidator,
} from '#validators/payment_validators'

export default class PaymentsController {
  async methods({ response }: HttpContext) {
    const methods = await paymentService.getActivePaymentMethods()
    return response.ok(methods)
  }

  async customProviders({ response }: HttpContext) {
    const providers = await paymentService.getActiveCustomProviders()
    return response.ok(providers)
  }

  async plans({ response }: HttpContext) {
    const plans = await Plan.query()
      .where('is_active', true)
      .orderBy('display_order', 'asc')
    return response.ok(plans)
  }

  async initiate({ request, response }: HttpContext) {
    const payload = await request.validateUsing(initiatePaymentValidator)

    const payment = await paymentService.initiatePayment({
      planId: payload.plan_id,
      paymentMethodId: payload.payment_method_id,
      customProviderId: payload.custom_provider_id,
      billingCycle: payload.billing_cycle,
      userEmail: payload.user_email,
      userName: payload.user_name,
      companyName: payload.company_name,
    })

    return response.created(payment)
  }

  async show({ params, response }: HttpContext) {
    const payment = await Payment.query()
      .where('id', params.id)
      .preload('plan')
      .preload('paymentMethod')
      .preload('proofFiles')
      .firstOrFail()

    return response.ok(payment)
  }

  async submitProof({ params, request, response }: HttpContext) {
    const payload = await request.validateUsing(submitProofValidator)

    const payment = await paymentService.submitProof(params.id, {
      transactionRef: payload.transaction_ref,
      paymentDate: payload.payment_date,
      paymentTime: payload.payment_time,
      notes: payload.notes,
      fileUrl: payload.file_url,
      fileName: payload.file_name,
      fileType: payload.file_type,
      fileSize: payload.file_size,
    })

    return response.ok(payment)
  }

  async cancel({ params, response }: HttpContext) {
    try {
      // For public payments, we allow cancel by payment ID without auth
      const payment = await paymentService.cancelPayment(params.id, 0)
      return response.ok(payment)
    } catch (error: any) {
      return response.badRequest({ message: error.message })
    }
  }
}
