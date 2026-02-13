import type { HttpContext } from '@adonisjs/core/http'
import CacheService from '#services/cache_service'

export default class RateLimitMiddleware {
  async handle(ctx: HttpContext, next: () => Promise<void>) {
    const ip = ctx.request.ip()
    const path = ctx.request.url().split('?')[0]
    const windowSeconds = 60
    const limit = 60

    const bucket = Math.floor(Date.now() / (windowSeconds * 1000))
    const key = `rl:${bucket}:${ip}:${path}`
    const count = await CacheService.incr(key, windowSeconds + 5)

    if (count > limit) {
      return ctx.response.status(429).send({ message: 'Too many requests' })
    }

    await next()
  }
}

