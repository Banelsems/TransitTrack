export function useTenantSlug(): string | null {
  const route = useRoute()

  const queryTenant = route.query.tenant
  if (typeof queryTenant === 'string' && queryTenant.trim().length > 0) {
    return queryTenant.trim().toLowerCase()
  }

  const host =
    import.meta.server
      ? (useRequestHeaders(['host']).host ?? '')
      : window.location.host

  const normalized = host.split(':')[0].trim().toLowerCase()
  if (!normalized) {
    return null
  }

  if (normalized === 'localhost') {
    return null
  }

  if (normalized.endsWith('.localhost')) {
    const parts = normalized.split('.')
    return parts.length >= 2 ? parts[0] : null
  }

  const parts = normalized.split('.')
  if (parts.length < 3) {
    return null
  }

  const slug = parts[0]
  if (!slug || slug === 'www' || slug === 'api') {
    return null
  }

  return slug
}
