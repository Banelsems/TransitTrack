export function usePlatformApi() {
  const apiBase = useRuntimeConfig().public.apiBase as string

  async function getPlans() {
    return $fetch<any[]>(`${apiBase}/api/platform/plans`)
  }

  async function getPaymentMethods() {
    return $fetch<any[]>(`${apiBase}/api/platform/payments/methods`)
  }

  async function getCustomProviders() {
    return $fetch<any[]>(`${apiBase}/api/platform/payments/custom-providers`)
  }

  async function initiatePayment(data: {
    plan_id: number
    payment_method_id: number
    custom_provider_id?: number
    billing_cycle: 'monthly' | 'yearly'
    user_email: string
    user_name: string
    company_name?: string
  }) {
    return $fetch<any>(`${apiBase}/api/platform/payments/initiate`, {
      method: 'POST',
      body: data,
    })
  }

  async function getPayment(id: number) {
    return $fetch<any>(`${apiBase}/api/platform/payments/${id}`)
  }

  async function submitProof(id: number, data: Record<string, any>) {
    return $fetch<any>(`${apiBase}/api/platform/payments/${id}/proof`, {
      method: 'POST',
      body: data,
    })
  }

  async function cancelPayment(id: number) {
    return $fetch<any>(`${apiBase}/api/platform/payments/${id}/cancel`, {
      method: 'POST',
    })
  }

  async function getTestimonials(params: Record<string, any> = {}) {
    const query = new URLSearchParams()
    for (const [k, v] of Object.entries(params)) {
      if (v !== undefined && v !== null) query.set(k, String(v))
    }
    return $fetch<any>(`${apiBase}/api/platform/testimonials?${query}`)
  }

  async function getFeaturedTestimonials() {
    return $fetch<any[]>(`${apiBase}/api/platform/testimonials/featured`)
  }

  async function getTestimonialStats() {
    return $fetch<any>(`${apiBase}/api/platform/testimonials/stats`)
  }

  async function submitTestimonial(data: {
    author_name: string
    author_email?: string
    author_company?: string
    author_role?: string
    content: string
    rating: number
    language?: string
  }) {
    return $fetch<any>(`${apiBase}/api/platform/testimonials`, {
      method: 'POST',
      body: data,
    })
  }

  async function toggleReaction(id: number, reactionType: string) {
    return $fetch<any>(`${apiBase}/api/platform/testimonials/${id}/reactions`, {
      method: 'POST',
      body: { reaction_type: reactionType },
    })
  }

  // Demo
  async function getDemoTrackingNumbers() {
    return $fetch<any[]>(`${apiBase}/api/demo/tracking-numbers`)
  }

  async function getDemoAccounts() {
    return $fetch<any[]>(`${apiBase}/api/demo/accounts`)
  }

  async function trackDemo(number: string) {
    return $fetch<any>(`${apiBase}/api/demo/track/${number}`)
  }

  async function demoLogin(email: string, password: string) {
    return $fetch<any>(`${apiBase}/api/demo/login`, {
      method: 'POST',
      body: { email, password },
    })
  }

  return {
    getPlans,
    getPaymentMethods,
    getCustomProviders,
    initiatePayment,
    getPayment,
    submitProof,
    cancelPayment,
    getTestimonials,
    getFeaturedTestimonials,
    getTestimonialStats,
    submitTestimonial,
    toggleReaction,
    getDemoTrackingNumbers,
    getDemoAccounts,
    trackDemo,
    demoLogin,
  }
}
