import type { HttpContext } from '@adonisjs/core/http'
import * as testimonialService from '#services/testimonial_service'
import {
  moderateTestimonialValidator,
  replyTestimonialValidator,
} from '#validators/testimonial_validators'

export default class AdminTestimonialsController {
  async index({ request, response }: HttpContext) {
    const page = request.input('page', 1)
    const limit = request.input('limit', 20)
    const status = request.input('status')

    const testimonials = await testimonialService.getAllTestimonials({ page, limit, status })

    return response.ok({
      data: testimonials.all(),
      meta: {
        total: testimonials.total,
        per_page: testimonials.perPage,
        current_page: testimonials.currentPage,
        last_page: testimonials.lastPage,
        has_more: testimonials.hasMorePages,
      },
    })
  }

  async pending({ response }: HttpContext) {
    const testimonials = await testimonialService.getPendingTestimonials()
    return response.ok(testimonials)
  }

  async moderate({ params, request, response, auth }: HttpContext) {
    const payload = await request.validateUsing(moderateTestimonialValidator)
    const adminId = auth.user!.id

    const testimonial = await testimonialService.moderateTestimonial(
      params.id,
      payload.action,
      adminId,
      payload.reason
    )

    return response.ok(testimonial)
  }

  async feature({ params, request, response }: HttpContext) {
    const featured = request.input('featured', true)
    const testimonial = await testimonialService.setFeatured(params.id, featured)
    return response.ok(testimonial)
  }

  async reply({ params, request, response, auth }: HttpContext) {
    const payload = await request.validateUsing(replyTestimonialValidator)
    const adminId = auth.user!.id

    const reply = await testimonialService.replyToTestimonial(
      params.id,
      adminId,
      payload.content,
      true
    )

    return response.created(reply)
  }

  async destroy({ params, response }: HttpContext) {
    await testimonialService.deleteTestimonial(params.id)
    return response.noContent()
  }

  async metrics({ response }: HttpContext) {
    const stats = await testimonialService.getTestimonialStats()
    const pending = await testimonialService.getPendingTestimonials()

    return response.ok({
      ...stats,
      pendingCount: pending.length,
    })
  }
}
