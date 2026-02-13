<template>
  <div>
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-text-primary">Suivre mon colis</h1>
      <p class="mt-1 text-sm text-text-secondary">Entrez votre numéro de tracking pour voir l’historique.</p>
    </div>

    <form class="rounded-2xl border border-border bg-surface p-5 shadow-sm" @submit.prevent="onSubmit">
      <label class="block text-sm font-semibold text-text-primary">Numéro de tracking</label>
      <div class="mt-2 flex flex-col sm:flex-row gap-3">
        <input
          v-model="trackingNumber"
          type="text"
          class="w-full rounded-xl border border-border bg-surface px-4 py-3 text-sm text-text-primary outline-none focus:border-primary-400"
          placeholder="Ex: TT-123456"
          required
        />
        <button
          type="submit"
          class="shrink-0 rounded-xl px-5 py-3 text-sm font-semibold text-white w-full sm:w-auto"
          :style="{ backgroundColor: brandColor }"
          :disabled="loading"
        >
          Rechercher
        </button>
      </div>
      <p v-if="error" class="mt-3 text-sm text-error">{{ error }}</p>
    </form>

    <div class="mt-6" v-if="result">
      <div class="mb-4 rounded-2xl border border-border bg-surface p-5 shadow-sm">
        <p class="text-sm text-text-secondary">Tracking</p>
        <p class="mt-1 text-lg font-semibold text-text-primary">{{ result.package.tracking_number }}</p>
        <p class="mt-1 text-sm text-text-secondary">Statut: {{ result.package.status }}</p>
        <p v-if="result.package.payment_status" class="mt-1 text-sm text-text-secondary">
          Paiement: {{ result.package.payment_status }}
        </p>
      </div>

      <div class="mb-4 rounded-2xl border border-border bg-surface p-5 shadow-sm">
        <p class="text-sm font-semibold text-text-primary">Notifications</p>
        <p class="mt-1 text-sm text-text-secondary">Recevez un email quand le statut du colis change.</p>

        <div class="mt-4 flex flex-col gap-3 sm:flex-row sm:items-center">
          <input
            v-model="notificationEmail"
            type="email"
            class="w-full rounded-xl border border-border bg-surface px-4 py-3 text-sm text-text-primary outline-none focus:border-primary-400"
            placeholder="Votre email"
            :disabled="subscribeLoading"
          />

          <button
            v-if="!unsubscribeToken"
            type="button"
            class="shrink-0 rounded-xl px-5 py-3 text-sm font-semibold text-white"
            :style="{ backgroundColor: brandColor }"
            :disabled="subscribeLoading"
            @click="onSubscribe"
          >
            S’abonner
          </button>

          <button
            v-else
            type="button"
            class="shrink-0 rounded-xl border border-border bg-surface px-5 py-3 text-sm font-semibold text-text-primary hover:bg-surface-elevated transition-colors"
            :disabled="subscribeLoading"
            @click="onUnsubscribe"
          >
            Se désabonner
          </button>
        </div>

        <p v-if="subscribeError" class="mt-3 text-sm text-error">{{ subscribeError }}</p>
        <p v-if="subscribeSuccess" class="mt-3 text-sm text-success">{{ subscribeSuccess }}</p>
      </div>

      <TrackingTimeline :events="result.events" />
    </div>
  </div>
</template>

<script setup lang="ts">
import { storeToRefs } from 'pinia'
import type { TrackResponse } from '~/stores/tenant'

definePageMeta({ layout: 'public' })

const tenantStore = useTenantStore()
const { tenant } = storeToRefs(tenantStore)

const slug = useTenantSlug()
if (slug) {
  await tenantStore.ensureTenantLoaded(slug)
}

const brandColor = computed(() => tenant.value?.brand_color ?? '#2563eb')

const route = useRoute()

const trackingNumber = ref('')
const loading = ref(false)
const error = ref<string | null>(null)
const result = ref<TrackResponse | null>(null)

const notificationEmail = ref('')
const subscribeLoading = ref(false)
const subscribeError = ref<string | null>(null)
const subscribeSuccess = ref<string | null>(null)
const unsubscribeToken = ref<string | null>(null)

function unsubscribeTokenKey(trackingNumber: string) {
  return `tt:unsubscribe_token:${trackingNumber}`
}

const queryTracking = (route.query.tracking ?? route.query.t ?? '') as string
if (queryTracking) {
  trackingNumber.value = queryTracking
}

watch(result, (value) => {
  subscribeError.value = null
  subscribeSuccess.value = null

  if (!process.client) return
  if (!value) return

  unsubscribeToken.value = localStorage.getItem(unsubscribeTokenKey(value.package.tracking_number))
})

async function onSubmit() {
  if (!slug) {
    error.value = 'Tenant introuvable'
    return
  }

  loading.value = true
  error.value = null
  result.value = null
  try {
    result.value = await tenantStore.track(slug, trackingNumber.value)
  } catch (e: any) {
    error.value = e?.data?.message ?? 'Numéro introuvable'
  } finally {
    loading.value = false
  }
}

async function onSubscribe() {
  if (!result.value) return

  subscribeLoading.value = true
  subscribeError.value = null
  subscribeSuccess.value = null
  try {
    const res = await tenantStore.subscribeToTracking(result.value.package.tracking_number, notificationEmail.value)
    unsubscribeToken.value = res.unsubscribe_token
    if (process.client) {
      localStorage.setItem(unsubscribeTokenKey(result.value.package.tracking_number), res.unsubscribe_token)
    }
    subscribeSuccess.value = 'Abonnement activé.'
  } catch (e: any) {
    subscribeError.value = e?.data?.message ?? 'Impossible de s’abonner'
  } finally {
    subscribeLoading.value = false
  }
}

async function onUnsubscribe() {
  if (!result.value || !unsubscribeToken.value) return

  subscribeLoading.value = true
  subscribeError.value = null
  subscribeSuccess.value = null
  try {
    await tenantStore.unsubscribeFromTracking(result.value.package.tracking_number, unsubscribeToken.value)
    if (process.client) {
      localStorage.removeItem(unsubscribeTokenKey(result.value.package.tracking_number))
    }
    unsubscribeToken.value = null
    subscribeSuccess.value = 'Abonnement désactivé.'
  } catch (e: any) {
    subscribeError.value = e?.data?.message ?? 'Impossible de se désabonner'
  } finally {
    subscribeLoading.value = false
  }
}

onMounted(() => {
  if (queryTracking && slug) {
    onSubmit()
  }
})
</script>
