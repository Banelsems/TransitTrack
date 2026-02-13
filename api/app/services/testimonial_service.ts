import { DateTime } from 'luxon'
import Testimonial from '#models/testimonial'
import TestimonialReply from '#models/testimonial_reply'
import TestimonialReaction from '#models/testimonial_reaction'
import db from '@adonisjs/lucid/services/db'

export async function getApprovedTestimonials(options: {
  page: number
  limit: number
  rating?: number
  language?: string
  sort?: 'recent' | 'rating' | 'helpful'
}) {
  const query = Testimonial.query()
    .where('status', 'approved')
    .preload('replies', (q) => q.orderBy('created_at', 'asc'))
    .withCount('reactions')

  if (options.rating) {
    query.where('rating', options.rating)
  }

  if (options.language) {
    query.where('language', options.language)
  }

  switch (options.sort) {
    case 'rating':
      query.orderBy('rating', 'desc')
      break
    case 'helpful':
      query.orderByRaw('(SELECT COUNT(*) FROM testimonial_reactions WHERE testimonial_reactions.testimonial_id = testimonials.id) DESC')
      break
    default:
      query.orderBy('created_at', 'desc')
  }

  return query.paginate(options.page, options.limit)
}

export async function getFeaturedTestimonials() {
  return Testimonial.query()
    .where('status', 'approved')
    .where('is_featured', true)
    .preload('replies', (q) => q.where('is_admin_reply', true))
    .orderBy('display_order', 'asc')
    .limit(6)
}

export async function getTestimonialStats() {
  const result = await db.from('testimonials')
    .where('status', 'approved')
    .select(
      db.raw('COUNT(*) as total'),
      db.raw('COALESCE(AVG(rating), 0) as average_rating')
    )
    .first()

  const distribution = await db.from('testimonials')
    .where('status', 'approved')
    .select('rating')
    .count('* as count')
    .groupBy('rating')
    .orderBy('rating', 'desc')

  const ratingDistribution: Record<number, number> = {}
  for (const row of distribution) {
    ratingDistribution[row.rating] = Number(row.count)
  }

  return {
    total: Number(result?.total ?? 0),
    averageRating: Math.round((Number(result?.average_rating ?? 0)) * 10) / 10,
    ratingDistribution,
  }
}

export async function submitTestimonial(data: {
  userId?: number
  tenantId?: number
  authorName: string
  authorEmail?: string
  authorCompany?: string
  authorRole?: string
  content: string
  rating: number
  language?: string
}) {
  return Testimonial.create({
    userId: data.userId ?? null,
    tenantId: data.tenantId ?? null,
    authorName: data.authorName,
    authorEmail: data.authorEmail ?? null,
    authorCompany: data.authorCompany ?? null,
    authorRole: data.authorRole ?? null,
    content: data.content,
    rating: data.rating,
    language: data.language ?? 'fr',
    status: 'pending',
    source: 'platform',
    isFeatured: false,
    displayOrder: 0,
  })
}

export async function moderateTestimonial(
  id: number,
  action: 'approve' | 'hide' | 'reject',
  adminId: number,
  reason?: string
) {
  const testimonial = await Testimonial.findOrFail(id)

  const statusMap = { approve: 'approved', hide: 'hidden', reject: 'rejected' } as const
  testimonial.status = statusMap[action]
  testimonial.moderatedBy = adminId
  testimonial.moderatedAt = DateTime.now()

  if (action === 'reject' && reason) {
    testimonial.rejectionReason = reason
  }

  await testimonial.save()
  return testimonial
}

export async function setFeatured(id: number, featured: boolean) {
  const testimonial = await Testimonial.findOrFail(id)
  testimonial.isFeatured = featured
  await testimonial.save()
  return testimonial
}

export async function replyToTestimonial(
  testimonialId: number,
  userId: number,
  content: string,
  isAdmin: boolean
) {
  return TestimonialReply.create({
    testimonialId,
    userId,
    content,
    isAdminReply: isAdmin,
  })
}

export async function toggleReaction(
  testimonialId: number,
  userId: number,
  reactionType: string
) {
  const existing = await TestimonialReaction.query()
    .where('testimonial_id', testimonialId)
    .where('user_id', userId)
    .first()

  if (existing) {
    await existing.delete()
    return { action: 'removed' }
  }

  await TestimonialReaction.create({
    testimonialId,
    userId,
    reactionType,
  })
  return { action: 'added' }
}

export async function getAllTestimonials(options: {
  page: number
  limit: number
  status?: string
}) {
  const query = Testimonial.query()
    .preload('replies')
    .withCount('reactions')
    .orderBy('created_at', 'desc')

  if (options.status) {
    query.where('status', options.status)
  }

  return query.paginate(options.page, options.limit)
}

export async function getPendingTestimonials() {
  return Testimonial.query()
    .where('status', 'pending')
    .orderBy('created_at', 'asc')
}

export async function deleteTestimonial(id: number) {
  const testimonial = await Testimonial.findOrFail(id)
  await testimonial.delete()
}
