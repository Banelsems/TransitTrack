<template>
  <div class="space-y-6">
    <div class="flex flex-col gap-4 sm:flex-row sm:items-end sm:justify-between">
      <div>
        <h1 class="text-2xl font-bold tracking-tight">Rapports</h1>
        <p class="mt-1 text-sm text-muted-foreground">Filtres, exports et analyse</p>
      </div>
      <div class="flex flex-wrap gap-2">
        <UiButton variant="outline" size="sm" @click="reload">Actualiser</UiButton>
        <UiButton variant="outline" size="sm" @click="download('csv')">CSV</UiButton>
        <UiButton variant="outline" size="sm" @click="download('xlsx')">Excel</UiButton>
        <UiButton variant="outline" size="sm" @click="download('pdf')">PDF</UiButton>
      </div>
    </div>

    <UiCard class="glass">
      <div class="p-6 grid gap-4 md:grid-cols-4">
        <div class="space-y-2">
          <label class="text-xs font-medium text-muted-foreground">Statut</label>
          <select v-model="filters.status" class="h-10 w-full rounded-md border bg-background px-3 text-sm">
            <option value="">Tous</option>
            <option value="CREATED">CREATED</option>
            <option value="IN_TRANSIT">IN_TRANSIT</option>
            <option value="ARRIVED">ARRIVED</option>
            <option value="DELIVERED">DELIVERED</option>
            <option value="CANCELLED">CANCELLED</option>
          </select>
        </div>
        <div class="space-y-2">
          <label class="text-xs font-medium text-muted-foreground">Paiement</label>
          <select v-model="filters.payment_status" class="h-10 w-full rounded-md border bg-background px-3 text-sm">
            <option value="">Tous</option>
            <option value="UNPAID">UNPAID</option>
            <option value="PARTIAL">PARTIAL</option>
            <option value="PAID">PAID</option>
            <option value="REFUNDED">REFUNDED</option>
          </select>
        </div>
        <div class="space-y-2">
          <label class="text-xs font-medium text-muted-foreground">Du</label>
          <input v-model="filters.from" type="date" class="h-10 w-full rounded-md border bg-background px-3 text-sm" />
        </div>
        <div class="space-y-2">
          <label class="text-xs font-medium text-muted-foreground">Au</label>
          <input v-model="filters.to" type="date" class="h-10 w-full rounded-md border bg-background px-3 text-sm" />
        </div>
      </div>
    </UiCard>

    <UiCard class="glass">
      <div class="p-0 overflow-x-auto">
        <table class="w-full text-sm">
          <thead class="border-b bg-muted/30">
            <tr class="text-left text-xs font-semibold uppercase tracking-wide text-muted-foreground">
              <th class="px-4 py-3">Tracking</th>
              <th class="px-4 py-3">Statut</th>
              <th class="px-4 py-3">Poids</th>
              <th class="px-4 py-3">Paiement</th>
              <th class="px-4 py-3">Dû</th>
              <th class="px-4 py-3">Payé</th>
            </tr>
          </thead>
          <tbody class="divide-y">
            <tr v-for="p in data" :key="p.id" class="hover:bg-muted/20">
              <td class="px-4 py-3 font-mono text-xs">{{ p.tracking_number }}</td>
              <td class="px-4 py-3">{{ p.status }}</td>
              <td class="px-4 py-3">{{ p.weight_kg }}</td>
              <td class="px-4 py-3">{{ p.payment_status }}</td>
              <td class="px-4 py-3">{{ p.amount_due }}</td>
              <td class="px-4 py-3">{{ p.amount_paid }}</td>
            </tr>
            <tr v-if="data.length === 0">
              <td colspan="6" class="px-4 py-10 text-center text-muted-foreground">Aucun résultat</td>
            </tr>
          </tbody>
        </table>
      </div>
      <div class="p-6 flex items-center justify-between">
        <p class="text-sm text-muted-foreground">
          Total: {{ meta.total }} • Page {{ meta.page }}
        </p>
        <div class="flex gap-2">
          <UiButton variant="outline" size="sm" :disabled="meta.page <= 1" @click="prev">Précédent</UiButton>
          <UiButton variant="outline" size="sm" :disabled="meta.page * meta.per_page >= meta.total" @click="next">Suivant</UiButton>
        </div>
      </div>
    </UiCard>

    <div v-if="error" class="rounded-xl border border-destructive/30 bg-destructive/10 p-4 text-sm">
      {{ error }}
    </div>
  </div>
</template>

<script setup lang="ts">
definePageMeta({ layout: 'admin' })

const { apiBase, authHeaders, requireAuth } = useAdminAuth()

type ReportResponse = {
  meta: { page: number; per_page: number; total: number }
  data: any[]
}

const filters = reactive<{ status: string; payment_status: string; from: string; to: string }>({
  status: '',
  payment_status: '',
  from: '',
  to: '',
})

const page = ref(1)
const meta = reactive({ page: 1, per_page: 25, total: 0 })
const data = ref<any[]>([])
const error = ref<string | null>(null)

function buildQuery() {
  const qs = new URLSearchParams()
  if (filters.status) qs.set('status', filters.status)
  if (filters.payment_status) qs.set('payment_status', filters.payment_status)
  if (filters.from) qs.set('from', filters.from)
  if (filters.to) qs.set('to', filters.to)
  qs.set('page', String(page.value))
  qs.set('per_page', String(meta.per_page))
  return qs.toString()
}

async function reload() {
  if (!(await requireAuth())) return

  error.value = null
  try {
    const res = await $fetch<ReportResponse>(`${apiBase}/api/admin/reports/packages?${buildQuery()}`, {
      headers: authHeaders(),
    })
    data.value = res.data
    meta.page = res.meta.page
    meta.per_page = res.meta.per_page
    meta.total = res.meta.total
  } catch (e: any) {
    error.value = e?.data?.message ?? 'Erreur'
  }
}

function prev() {
  page.value = Math.max(1, page.value - 1)
  reload()
}
function next() {
  page.value += 1
  reload()
}

function download(kind: 'csv' | 'xlsx' | 'pdf') {
  const url =
    kind === 'csv'
      ? `${apiBase}/api/admin/exports/packages.csv?${buildQuery()}`
      : kind === 'xlsx'
        ? `${apiBase}/api/admin/exports/packages.xlsx?${buildQuery()}`
        : `${apiBase}/api/admin/exports/packages.pdf?${buildQuery()}`
  fetch(url, { headers: authHeaders() })
    .then((r) => r.blob())
    .then((blob) => {
      const a = document.createElement('a')
      const objectUrl = URL.createObjectURL(blob)
      a.href = objectUrl
      a.download = `packages.${kind}`
      document.body.appendChild(a)
      a.click()
      a.remove()
      URL.revokeObjectURL(objectUrl)
    })
}

watch(
  () => ({ ...filters }),
  () => {
    page.value = 1
    reload()
  },
  { deep: true }
)

onMounted(() => reload())
</script>
