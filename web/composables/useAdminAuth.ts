export function useAdminAuth() {
  const tokenState = useState<string | null>('admin_token', () => null)
  const slug = useTenantSlug()
  const apiBase = useRuntimeConfig().public.apiBase as string

  function initToken() {
    if (import.meta.client && !tokenState.value) {
      tokenState.value = localStorage.getItem('admin_token')
    }
  }

  function isAuthenticated(): boolean {
    return !!slug && !!tokenState.value
  }

  function authHeaders(): Record<string, string> {
    return {
      Authorization: `Bearer ${tokenState.value}`,
      ...(slug ? { 'x-tenant-slug': slug } : {}),
    }
  }

  async function login(email: string, password: string) {
    if (!slug) throw new Error('Tenant introuvable')

    const res = await $fetch<{ token: string }>(`${apiBase}/api/admin/auth/login`, {
      method: 'POST',
      body: { email, password },
      headers: { 'x-tenant-slug': slug },
    })

    tokenState.value = res.token
    if (import.meta.client) {
      localStorage.setItem('admin_token', res.token)
    }
  }

  function logout() {
    tokenState.value = null
    if (import.meta.client) {
      localStorage.removeItem('admin_token')
    }
  }

  async function requireAuth() {
    initToken()
    if (!isAuthenticated()) {
      await navigateTo('/admin/login')
      return false
    }
    return true
  }

  return {
    tokenState,
    slug,
    apiBase,
    initToken,
    isAuthenticated,
    authHeaders,
    login,
    logout,
    requireAuth,
  }
}
