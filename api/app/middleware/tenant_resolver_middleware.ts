import type { HttpContext } from '@adonisjs/core/http'
import env from '#start/env'
import Tenant from '#models/tenant'

function normalizeHost(rawHost: string): string {
  return rawHost.split(':')[0].trim().toLowerCase()
}

function extractTenantSlugFromHost(host: string, baseDomain: string): string | null {
  const normalizedHost = normalizeHost(host)

  if (normalizedHost === 'localhost') {
    return null
  }

  if (normalizedHost.endsWith('.localhost')) {
    const parts = normalizedHost.split('.')
    return parts.length >= 2 ? parts[0] : null
  }

  if (!baseDomain) {
    return null
  }

  const normalizedBase = baseDomain.toLowerCase()
  if (normalizedHost === normalizedBase) {
    return null
  }

  if (!normalizedHost.endsWith(`.${normalizedBase}`)) {
    return null
  }

  const withoutBase = normalizedHost.slice(0, -(normalizedBase.length + 1))
  const firstLabel = withoutBase.split('.')[0]
  if (!firstLabel || firstLabel === 'www' || firstLabel === 'api') {
    return null
  }

  return firstLabel
}

export default class TenantResolverMiddleware {
  async handle(ctx: HttpContext, next: () => Promise<void>) {
    const url = ctx.request.url()

    // Routes that don't require tenant resolution
    if (url === '/health' || url.startsWith('/health?')) {
      return next()
    }
    if (url.startsWith('/api/public/packages/')) {
      return next()
    }
    if (url.startsWith('/api/stripe/webhook')) {
      return next()
    }
    if (url.startsWith('/api/platform/')) {
      return next()
    }
    if (url.startsWith('/api/demo/')) {
      return next()
    }

    const baseDomain = env.get('BASE_DOMAIN', 'transittrack.com')
    const landingUrl = env.get('LANDING_URL', `https://${baseDomain}`)

    const hostHeader = ctx.request.header('host') ?? ''
    const slugFromHost = extractTenantSlugFromHost(hostHeader, baseDomain)
    let slug = slugFromHost ?? ctx.request.header('x-tenant-slug')

    if (!slug) {
      const path = ctx.request.url().split('?')[0]
      const segments = path.split('/').filter(Boolean)
      if (segments[0] === 'api' && segments[1] === 'public' && segments[2] && segments[2] !== 'packages') {
        slug = segments[2]
      }
    }

    if (!slug) {
      const normalizedHost = normalizeHost(hostHeader)
      if (normalizedHost && normalizedHost !== 'localhost' && !normalizedHost.endsWith('.localhost')) {
        const byDomain = await Tenant.query().where('custom_domain', normalizedHost).first()
        if (byDomain) {
          slug = byDomain.slug
        }
      }
    }

    if (!slug) {
      return ctx.response.redirect(landingUrl)
    }

    const tenant = await Tenant.query().where('slug', slug).first()
    if (!tenant) {
      return ctx.response.redirect(landingUrl)
    }

    ctx.tenant = tenant
    await next()
  }
}
