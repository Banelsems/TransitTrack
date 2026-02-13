import { defineStore } from 'pinia'

export type TenantProfile = {
  id: number
  name: string
  slug: string
  brand_color: string | null
  logo_url: string | null
  cover_image_url: string | null
  description: string | null
  whatsapp_number: string | null
  address_china: string | null
  address_local: string | null
  phone_china: string | null
  phone_local: string | null
  working_hours: string | null
  is_demo?: boolean
}

export type ShippingRate = {
  id: number
  country_destination: string
  transport_type: 'AIR' | 'SEA'
  price_per_kg: string
  minimum_charge: string
  estimated_days: number
  active: boolean
}

export type TrackingEvent = {
  id: number
  status: string
  title: string | null
  description: string | null
  location: string | null
  occurred_at: string
}

export type TrackResponse = {
  package: {
    id: number
    tracking_number: string
    status: string
    payment_status?: string
    amount_due?: string | null
    amount_paid?: string | null
    paid_at?: string | null
  }
  events: TrackingEvent[]
}

export type TrackingSubscriptionResponse = {
  subscription: {
    id: number
    channel: 'EMAIL'
    destination: string
    active: boolean
  }
  unsubscribe_token: string
}

export const useTenantStore = defineStore('tenant', () => {
  const tenant = ref<TenantProfile | null>(null)
  const rates = ref<ShippingRate[]>([])
  const lastSlug = ref<string | null>(null)

  const runtimeConfig = useRuntimeConfig()
  const apiBase = runtimeConfig.public.apiBase as string

  async function fetchTenant(slug: string) {
    const data = await $fetch<TenantProfile>(`${apiBase}/api/public/${slug}/profile`)
    tenant.value = data
    lastSlug.value = slug
  }

  async function fetchRates(slug: string) {
    const data = await $fetch<ShippingRate[]>(`${apiBase}/api/public/${slug}/rates`)
    rates.value = data
    lastSlug.value = slug
  }

  async function track(slug: string, trackingNumber: string) {
    const data = await $fetch<TrackResponse>(`${apiBase}/api/public/${slug}/track`, {
      method: 'POST',
      body: { tracking_number: trackingNumber },
    })
    lastSlug.value = slug
    return data
  }

  async function subscribeToTracking(trackingNumber: string, email: string) {
    return await $fetch<TrackingSubscriptionResponse>(`${apiBase}/api/public/packages/${trackingNumber}/subscribe`, {
      method: 'POST',
      body: { email },
    })
  }

  async function unsubscribeFromTracking(trackingNumber: string, token: string) {
    return await $fetch<{ ok: true }>(`${apiBase}/api/public/packages/${trackingNumber}/unsubscribe`, {
      method: 'POST',
      body: { token },
    })
  }

  async function ensureTenantLoaded(slug: string) {
    if (tenant.value && lastSlug.value === slug) {
      return
    }
    await fetchTenant(slug)
  }

  return {
    tenant,
    rates,
    fetchTenant,
    fetchRates,
    track,
    subscribeToTracking,
    unsubscribeFromTracking,
    ensureTenantLoaded,
  }
})
