import type { HttpContext } from '@adonisjs/core/http'
import * as paymentService from '#services/payment_service'
import PaymentMethod from '#models/payment_method'
import CustomPaymentProvider from '#models/custom_payment_provider'
import {
  validatePaymentValidator,
  rejectPaymentValidator,
  createPaymentMethodValidator,
  createCustomProviderValidator,
} from '#validators/payment_validators'

export default class AdminPaymentsController {
  async index({ request, response }: HttpContext) {
    const page = request.input('page', 1)
    const limit = request.input('limit', 20)
    const status = request.input('status')

    const payments = await paymentService.getAllPayments({ page, limit, status })
    return response.ok({
      data: payments.all(),
      meta: {
        total: payments.total,
        per_page: payments.perPage,
        current_page: payments.currentPage,
        last_page: payments.lastPage,
        has_more: payments.hasMorePages,
      },
    })
  }

  async pending({ response }: HttpContext) {
    const payments = await paymentService.getPendingPayments()
    return response.ok(payments)
  }

  async validate({ params, request, response, auth }: HttpContext) {
    const payload = await request.validateUsing(validatePaymentValidator)
    const adminId = auth.user!.id

    try {
      const result = await paymentService.validatePayment(params.id, adminId, payload.notes)
      return response.ok(result)
    } catch (error: any) {
      return response.badRequest({ message: error.message })
    }
  }

  async reject({ params, request, response, auth }: HttpContext) {
    const payload = await request.validateUsing(rejectPaymentValidator)
    const adminId = auth.user!.id

    const payment = await paymentService.rejectPayment(params.id, adminId, payload.reason)
    return response.ok(payment)
  }

  // Payment Methods CRUD
  async createMethod({ request, response }: HttpContext) {
    const payload = await request.validateUsing(createPaymentMethodValidator)

    const method = await PaymentMethod.create({
      name: payload.name,
      code: payload.code,
      type: payload.type,
      provider: payload.provider ?? null,
      phoneNumber: payload.phone_number ?? null,
      accountName: payload.account_name ?? null,
      instructions: payload.instructions ?? null,
      logoUrl: payload.logo_url ?? null,
      isActive: payload.is_active ?? true,
      requiresValidation: payload.requires_validation ?? true,
      displayOrder: payload.display_order ?? 0,
    })

    return response.created(method)
  }

  async updateMethod({ params, request, response }: HttpContext) {
    const payload = await request.validateUsing(createPaymentMethodValidator)
    const method = await PaymentMethod.findOrFail(params.id)

    method.merge({
      name: payload.name,
      code: payload.code,
      type: payload.type,
      provider: payload.provider ?? null,
      phoneNumber: payload.phone_number ?? null,
      accountName: payload.account_name ?? null,
      instructions: payload.instructions ?? null,
      logoUrl: payload.logo_url ?? null,
      isActive: payload.is_active ?? method.isActive,
      requiresValidation: payload.requires_validation ?? method.requiresValidation,
      displayOrder: payload.display_order ?? method.displayOrder,
    })
    await method.save()

    return response.ok(method)
  }

  async deleteMethod({ params, response }: HttpContext) {
    const method = await PaymentMethod.findOrFail(params.id)
    await method.delete()
    return response.noContent()
  }

  // Custom Providers CRUD
  async createProvider({ request, response, auth }: HttpContext) {
    const payload = await request.validateUsing(createCustomProviderValidator)

    const provider = await CustomPaymentProvider.create({
      name: payload.name,
      code: payload.code,
      phoneNumber: payload.phone_number,
      accountName: payload.account_name ?? null,
      instructions: payload.instructions ?? null,
      logoUrl: payload.logo_url ?? null,
      isActive: payload.is_active ?? true,
      displayOrder: payload.display_order ?? 0,
      createdBy: auth.user!.id,
    })

    return response.created(provider)
  }

  async updateProvider({ params, request, response }: HttpContext) {
    const payload = await request.validateUsing(createCustomProviderValidator)
    const provider = await CustomPaymentProvider.findOrFail(params.id)

    provider.merge({
      name: payload.name,
      code: payload.code,
      phoneNumber: payload.phone_number,
      accountName: payload.account_name ?? null,
      instructions: payload.instructions ?? null,
      logoUrl: payload.logo_url ?? null,
      isActive: payload.is_active ?? provider.isActive,
      displayOrder: payload.display_order ?? provider.displayOrder,
    })
    await provider.save()

    return response.ok(provider)
  }

  async deleteProvider({ params, response }: HttpContext) {
    const provider = await CustomPaymentProvider.findOrFail(params.id)
    await provider.delete()
    return response.noContent()
  }
}
