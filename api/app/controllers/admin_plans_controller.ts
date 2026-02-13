import type { HttpContext } from '@adonisjs/core/http'
import Plan from '#models/plan'

export default class AdminPlansController {
  async index({ response }: HttpContext) {
    const plans = await Plan.query().orderBy('display_order', 'asc')
    return response.ok(plans)
  }

  async show({ params, response }: HttpContext) {
    const plan = await Plan.find(params.id)
    if (!plan) {
      return response.notFound({ message: 'Plan introuvable' })
    }
    return response.ok(plan)
  }

  async store({ request, response }: HttpContext) {
    const data = request.only([
      'name',
      'code',
      'description',
      'price_monthly',
      'price_yearly',
      'currency',
      'max_packages_per_month',
      'max_users',
      'custom_branding',
      'whatsapp_notifications',
      'online_payments',
      'custom_domain',
      'api_access',
      'priority_support',
      'features',
      'is_active',
      'is_popular',
      'display_order',
    ])

    const plan = await Plan.create(data)
    return response.created(plan)
  }

  async update({ params, request, response }: HttpContext) {
    const plan = await Plan.find(params.id)
    if (!plan) {
      return response.notFound({ message: 'Plan introuvable' })
    }

    const data = request.only([
      'name',
      'code',
      'description',
      'price_monthly',
      'price_yearly',
      'currency',
      'max_packages_per_month',
      'max_users',
      'custom_branding',
      'whatsapp_notifications',
      'online_payments',
      'custom_domain',
      'api_access',
      'priority_support',
      'features',
      'is_active',
      'is_popular',
      'display_order',
    ])

    plan.merge(data)
    await plan.save()
    return response.ok(plan)
  }

  async destroy({ params, response }: HttpContext) {
    const plan = await Plan.find(params.id)
    if (!plan) {
      return response.notFound({ message: 'Plan introuvable' })
    }

    await plan.delete()
    return response.ok({ message: 'Plan supprimé' })
  }
}
