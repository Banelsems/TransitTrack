<template>
  <div>
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-text-primary">Paiements</h1>
      <p class="mt-1 text-sm text-text-secondary">Marquer un colis comme payé</p>
    </div>

    <div class="rounded-2xl border border-border bg-surface p-5 shadow-sm">
      <form class="flex flex-col gap-3 md:flex-row md:items-center" @submit.prevent="search">
        <input
          v-model="trackingNumber"
          type="text"
          class="w-full rounded-xl border border-border bg-surface px-4 py-3 text-sm text-text-primary outline-none focus:border-primary-400"
          placeholder="Numéro de tracking"
          required
        />
        <button type="submit" class="shrink-0 rounded-xl bg-primary-500 px-5 py-3 text-sm font-semibold text-white hover:bg-primary-600 transition-colors">
          Rechercher
        </button>
      </form>
      <p v-if="error" class="mt-3 text-sm text-error">{{ error }}</p>
    </div>

    <div v-if="pkg" class="mt-6 space-y-6">
      <div class="rounded-2xl border border-border bg-surface p-5 shadow-sm">
        <p class="text-sm text-text-secondary">Tracking</p>
        <p class="mt-1 text-lg font-semibold text-text-primary">{{ pkg.tracking_number }}</p>
        <p class="mt-1 text-sm text-text-secondary">Statut: {{ pkg.status }}</p>
      </div>

      <div class="rounded-2xl border border-border bg-surface p-5 shadow-sm">
        <p class="text-sm font-semibold text-text-primary">Paiement</p>

        <form class="mt-4 grid gap-3 md:grid-cols-2" @submit.prevent="save">
          <select v-model="form.payment_status" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary">
            <option value="UNPAID">UNPAID</option>
            <option value="PARTIAL">PARTIAL</option>
            <option value="PAID">PAID</option>
            <option value="REFUNDED">REFUNDED</option>
          </select>

          <input
            v-model="form.payment_method"
            class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary"
            placeholder="Méthode (cash, momo, virement...)"
          />

          <input v-model="form.amount_due" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary" placeholder="Montant dû" />
          <input
            v-model="form.amount_paid"
            class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary"
            placeholder="Montant payé"
          />

          <input
            v-model="form.paid_at"
            class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary md:col-span-2"
            placeholder="paid_at ISO (optionnel)"
          />

          <input
            v-model="form.receipt_ref"
            class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary md:col-span-2"
            placeholder="Référence reçu (optionnel)"
          />

          <button
            type="submit"
            class="rounded-xl bg-primary-500 px-4 py-2 text-sm font-semibold text-white hover:bg-primary-600 transition-colors md:col-span-2"
            :disabled="loading"
          >
            Enregistrer
          </button>
          <p v-if="saveError" class="text-sm text-error md:col-span-2">{{ saveError }}</p>
          <p v-if="saveSuccess" class="text-sm text-success md:col-span-2">{{ saveSuccess }}</p>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
definePageMeta({ layout: 'admin' })

type PackageInfo = {
  id: number
  tracking_number: string
  status: string
  payment_status: 'UNPAID' | 'PARTIAL' | 'PAID' | 'REFUNDED'
  amount_due: string | null
  amount_paid: string | null
  paid_at: string | null
  payment_method: string | null
  receipt_ref: string | null
}

const { apiBase, authHeaders, requireAuth } = useAdminAuth()

const trackingNumber = ref('')
const pkg = ref<PackageInfo | null>(null)
const error = ref<string | null>(null)

const loading = ref(false)
const saveError = ref<string | null>(null)
const saveSuccess = ref<string | null>(null)

const form = ref({
  payment_status: 'UNPAID' as PackageInfo['payment_status'],
  amount_due: '' as string,
  amount_paid: '' as string,
  paid_at: '' as string,
  payment_method: '' as string,
  receipt_ref: '' as string,
})

function hydrateForm(data: PackageInfo) {
  form.value.payment_status = data.payment_status
  form.value.amount_due = data.amount_due ?? ''
  form.value.amount_paid = data.amount_paid ?? ''
  form.value.paid_at = data.paid_at ?? ''
  form.value.payment_method = data.payment_method ?? ''
  form.value.receipt_ref = data.receipt_ref ?? ''
}

async function search() {
  if (!(await requireAuth())) return

  loading.value = true
  error.value = null
  saveError.value = null
  saveSuccess.value = null
  try {
    const data = await $fetch<PackageInfo>(
      `${apiBase}/api/admin/packages/by-tracking/${encodeURIComponent(trackingNumber.value)}`,
      { headers: authHeaders() }
    )
    pkg.value = data
    hydrateForm(data)
  } catch (e: any) {
    pkg.value = null
    error.value = e?.data?.message ?? 'Introuvable'
  } finally {
    loading.value = false
  }
}

async function save() {
  if (!(await requireAuth()) || !pkg.value) return

  loading.value = true
  saveError.value = null
  saveSuccess.value = null
  try {
    const payload: any = {
      payment_status: form.value.payment_status,
    }

    if (form.value.amount_due) payload.amount_due = form.value.amount_due
    if (form.value.amount_paid) payload.amount_paid = form.value.amount_paid
    if (form.value.paid_at) payload.paid_at = form.value.paid_at
    if (form.value.payment_method) payload.payment_method = form.value.payment_method
    if (form.value.receipt_ref) payload.receipt_ref = form.value.receipt_ref

    const res = await $fetch<any>(`${apiBase}/api/admin/packages/${pkg.value.id}/payment`, {
      method: 'PATCH',
      body: payload,
      headers: authHeaders(),
    })
    pkg.value = { ...pkg.value, ...res }
    saveSuccess.value = 'Enregistré.'
  } catch (e: any) {
    saveError.value = e?.data?.message ?? 'Erreur'
  } finally {
    loading.value = false
  }
}
</script>
