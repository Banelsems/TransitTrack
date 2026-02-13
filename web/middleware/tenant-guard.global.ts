/**
 * Global middleware that redirects to the SaaS landing page (/platform)
 * when no tenant slug is detected (i.e. plain localhost or bare domain).
 *
 * Tenant-specific pages (/, /track) require a slug from subdomain or ?tenant= query.
 * Platform pages (/platform/*, /admin/*) work without a slug.
 */
export default defineNuxtRouteMiddleware((to) => {
  // Pages that don't require a tenant slug
  const publicPrefixes = ['/platform', '/admin', '/design-system']
  const isPublicRoute = publicPrefixes.some((prefix) => to.path.startsWith(prefix))

  if (isPublicRoute) {
    return
  }

  // Check if we have a tenant slug
  const slug = useTenantSlug()

  // No slug detected → redirect to landing page
  if (!slug) {
    return navigateTo('/platform', { redirectCode: 302 })
  }
})
