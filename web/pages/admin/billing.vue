<template>
  <div>
    <div class="mb-6 flex items-end justify-between gap-4">
      <div>
        <h1 class="text-2xl font-bold text-text-primary">Facturation</h1>
        <p class="mt-1 text-sm text-text-secondary">Gérer votre abonnement</p>
      </div>
      <button
        type="button"
        class="rounded-xl border border-border bg-surface px-4 py-2 text-sm font-semibold text-text-primary hover:bg-surface-elevated transition-colors"
        @click="reload"
      >
        Actualiser
      </button>
    </div>

    <div class="space-y-6">
      <div class="rounded-2xl border border-border bg-surface p-5 shadow-sm">
        <div class="flex flex-col gap-4 md:flex-row md:items-center md:justify-between">
          <div>
            <p class="text-sm font-semibold text-text-primary">Statut</p>
            <p v-if="status?.tenant_suspended" class="mt-1 text-sm text-error">Compte suspendu</p>
            <p v-else-if="status?.subscription" class="mt-1 text-sm text-text-secondary">
              {{ status.subscription.status }}
              <span v-if="status.subscription.current_period_end" class="text-text-tertiary">
                · Renouvellement: {{ formatDate(status.subscription.current_period_end) }}
              </span>
            </p>
            <p v-else class="mt-1 text-sm text-text-secondary">Aucun abonnement actif</p>
          </div>

          <div class="flex flex-col gap-2 sm:flex-row">
            <button
              type="button"
              class="rounded-xl bg-primary-500 px-4 py-2 text-sm font-semibold text-white hover:bg-primary-600 transition-colors"
              :disabled="loading"
              @click="startCheckout"
            >
              S’abonner
            </button>
            <button
              type="button"
              class="rounded-xl border border-border bg-surface px-4 py-2 text-sm font-semibold text-text-primary hover:bg-surface-elevated transition-colors"
              :disabled="loading"
              @click="openPortal"
            >
              Gérer mon abonnement
            </button>
          </div>
        </div>

        <p v-if="status && !status.stripe_configured" class="mt-4 text-sm text-warning">
          Stripe n’est pas configuré sur l’API.
        </p>
        <p v-if="error" class="mt-4 text-sm text-error">{{ error }}</p>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
definePageMeta({ layout: 'admin' })

type BillingStatus = {
  stripe_configured: boolean
  tenant_suspended: boolean
  subscription: null | {
    status: string
    current_period_end: string | null
    cancel_at_period_end: boolean
  }
}

const { apiBase, authHeaders, requireAuth } = useAdminAuth()

const status = ref<BillingStatus | null>(null)
const loading = ref(false)
const error = ref<string | null>(null)

function formatDate(iso: string) {
  try {
    return new Date(iso).toLocaleDateString()
  } catch {
    return iso
  }
}

async function reload() {
  if (!(await requireAuth())) return

  loading.value = true
  error.value = null
  try {
    status.value = await $fetch<BillingStatus>(`${apiBase}/api/admin/billing/status`, {
      headers: authHeaders(),
    })
  } catch (e: any) {
    error.value = e?.data?.message ?? 'Erreur'
  } finally {
    loading.value = false
  }
}

async function startCheckout() {
  if (!(await requireAuth())) return

  loading.value = true
  error.value = null
  try {
    const res = await $fetch<{ url: string }>(`${apiBase}/api/admin/billing/checkout`, {
      method: 'POST',
      headers: authHeaders(),
    })
    if (import.meta.client) {
      window.location.href = res.url
    }
  } catch (e: any) {
    error.value = e?.data?.message ?? 'Checkout indisponible'
  } finally {
    loading.value = false
  }
}

async function openPortal() {
  if (!(await requireAuth())) return

  loading.value = true
  error.value = null
  try {
    const res = await $fetch<{ url: string }>(`${apiBase}/api/admin/billing/portal`, {
      method: 'POST',
      headers: authHeaders(),
    })
    if (import.meta.client) {
      window.location.href = res.url
    }
  } catch (e: any) {
    error.value = e?.data?.message ?? 'Portail indisponible'
  } finally {
    loading.value = false
  }
}

onMounted(() => reload())
</script>
