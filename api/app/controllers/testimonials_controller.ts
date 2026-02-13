import type { HttpContext } from '@adonisjs/core/http'
import * as testimonialService from '#services/testimonial_service'
import {
  submitTestimonialValidator,
  reactionValidator,
} from '#validators/testimonial_validators'

export default class TestimonialsController {
  async index({ request, response }: HttpContext) {
    const page = request.input('page', 1)
    const limit = request.input('limit', 20)
    const rating = request.input('rating')
    const language = request.input('language')
    const sort = request.input('sort', 'recent')

    const testimonials = await testimonialService.getApprovedTestimonials({
      page,
      limit,
      rating: rating ? Number(rating) : undefined,
      language,
      sort,
    })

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

  async featured({ response }: HttpContext) {
    const testimonials = await testimonialService.getFeaturedTestimonials()
    return response.ok(testimonials)
  }

  async stats({ response }: HttpContext) {
    const stats = await testimonialService.getTestimonialStats()
    return response.ok(stats)
  }

  async store({ request, response }: HttpContext) {
    const payload = await request.validateUsing(submitTestimonialValidator)

    const testimonial = await testimonialService.submitTestimonial({
      authorName: payload.author_name,
      authorEmail: payload.author_email,
      authorCompany: payload.author_company,
      authorRole: payload.author_role,
      content: payload.content,
      rating: payload.rating,
      language: payload.language,
    })

    return response.created(testimonial)
  }

  async toggleReaction({ params, request, response }: HttpContext) {
    const payload = await request.validateUsing(reactionValidator)

    // For public reactions, use 0 as userId (anonymous)
    const result = await testimonialService.toggleReaction(
      params.id,
      0,
      payload.reaction_type
    )

    return response.ok(result)
  }
}
