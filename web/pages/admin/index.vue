<template>
  <div class="space-y-6">
    <!-- Header -->
    <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
      <div>
        <h1 class="text-2xl font-bold tracking-tight">Bonjour 👋</h1>
        <p class="mt-1 text-sm text-muted-foreground">{{ todayFormatted }} — Vue d'ensemble de votre activité</p>
      </div>
      <div class="flex items-center gap-2">
        <UiButton as="NuxtLink" to="/admin/packages/new" size="sm">+ Nouveau colis</UiButton>
        <UiButton variant="outline" size="sm" @click="reload">Actualiser</UiButton>
      </div>
    </div>

    <!-- KPI Cards -->
    <div class="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
      <div v-for="kpi in kpis" :key="kpi.label" class="rounded-2xl border bg-surface p-5 shadow-sm">
        <div class="flex items-center justify-between">
          <p class="text-xs font-medium text-muted-foreground">{{ kpi.label }}</p>
          <span class="text-2xl">{{ kpi.icon }}</span>
        </div>
        <p class="mt-2 text-2xl font-bold text-text-primary">{{ kpi.value }}</p>
        <p v-if="kpi.trend" class="mt-1 text-xs" :class="kpi.trend.startsWith('+') ? 'text-emerald-500' : 'text-red-500'">
          {{ kpi.trend }} ce mois
        </p>
      </div>
    </div>

    <!-- Charts Row -->
    <div class="grid gap-6 lg:grid-cols-2">
      <!-- Line Chart: Shipments Evolution -->
      <div class="rounded-2xl border bg-surface p-5 shadow-sm">
        <div class="flex items-center justify-between mb-4">
          <h2 class="text-sm font-semibold text-text-primary">Évolution des expéditions</h2>
          <span class="text-xs text-muted-foreground">6 derniers mois</span>
        </div>
        <div class="h-48 flex items-end gap-2">
          <div v-for="(bar, idx) in chartBars" :key="idx" class="flex-1 flex flex-col items-center gap-1">
            <div class="w-full flex gap-0.5">
              <div class="flex-1 rounded-t bg-primary-500/80 transition-all" :style="{ height: `${bar.created}px` }" />
              <div class="flex-1 rounded-t bg-emerald-500/80 transition-all" :style="{ height: `${bar.delivered}px` }" />
            </div>
            <span class="text-[10px] text-muted-foreground">{{ bar.label }}</span>
          </div>
        </div>
        <div class="flex items-center gap-4 mt-3 text-xs text-muted-foreground">
          <span class="flex items-center gap-1"><span class="h-2 w-2 rounded-full bg-primary-500" /> Créés</span>
          <span class="flex items-center gap-1"><span class="h-2 w-2 rounded-full bg-emerald-500" /> Livrés</span>
        </div>
      </div>

      <!-- Donut Chart: Transport Distribution -->
      <div class="rounded-2xl border bg-surface p-5 shadow-sm">
        <div class="flex items-center justify-between mb-4">
          <h2 class="text-sm font-semibold text-text-primary">Répartition par transport</h2>
        </div>
        <div class="flex items-center justify-center gap-8">
          <!-- Simple donut via SVG -->
          <svg viewBox="0 0 120 120" class="h-40 w-40">
            <circle cx="60" cy="60" r="50" fill="none" stroke="rgb(var(--border))" stroke-width="16" />
            <circle cx="60" cy="60" r="50" fill="none" stroke="rgb(var(--primary-500))" stroke-width="16"
              :stroke-dasharray="`${donut.sea} ${314 - donut.sea}`" stroke-dashoffset="0" transform="rotate(-90 60 60)" />
            <circle cx="60" cy="60" r="50" fill="none" stroke="#f59e0b" stroke-width="16"
              :stroke-dasharray="`${donut.air} ${314 - donut.air}`" :stroke-dashoffset="`${-donut.sea}`" transform="rotate(-90 60 60)" />
            <circle cx="60" cy="60" r="50" fill="none" stroke="#10b981" stroke-width="16"
              :stroke-dasharray="`${donut.road} ${314 - donut.road}`" :stroke-dashoffset="`${-(donut.sea + donut.air)}`" transform="rotate(-90 60 60)" />
          </svg>
          <div class="space-y-2 text-sm">
            <div class="flex items-center gap-2"><span class="h-3 w-3 rounded-full bg-primary-500" /> Maritime {{ donut.seaPct }}%</div>
            <div class="flex items-center gap-2"><span class="h-3 w-3 rounded-full bg-amber-500" /> Aérien {{ donut.airPct }}%</div>
            <div class="flex items-center gap-2"><span class="h-3 w-3 rounded-full bg-emerald-500" /> Routier {{ donut.roadPct }}%</div>
          </div>
        </div>
      </div>
    </div>

    <!-- Status Cards -->
    <div class="rounded-2xl border bg-surface p-5 shadow-sm">
      <div class="flex items-center justify-between mb-4">
        <h2 class="text-sm font-semibold text-text-primary">Colis par statut</h2>
        <UiButton as="NuxtLink" to="/admin/reports" variant="outline" size="sm">Voir rapports</UiButton>
      </div>
      <div class="grid gap-3 sm:grid-cols-2 lg:grid-cols-5">
        <div v-for="s in statusCards" :key="s.key" class="rounded-xl border bg-background/40 p-4">
          <div class="flex items-center gap-2">
            <span class="text-lg">{{ s.icon }}</span>
            <p class="text-xs font-medium text-muted-foreground">{{ s.label }}</p>
          </div>
          <p class="mt-1.5 text-2xl font-bold text-text-primary">{{ s.value }}</p>
        </div>
      </div>
    </div>

    <!-- Bottom Row: Recent + Activity -->
    <div class="grid gap-6 lg:grid-cols-2">
      <!-- Recent Packages -->
      <div class="rounded-2xl border bg-surface p-5 shadow-sm">
        <div class="flex items-center justify-between mb-4">
          <h2 class="text-sm font-semibold text-text-primary">Colis récents</h2>
          <NuxtLink to="/admin/packages" class="text-xs text-primary-500 hover:underline">Voir tout →</NuxtLink>
        </div>
        <div v-if="recentPackages.length" class="space-y-2">
          <div v-for="pkg in recentPackages" :key="pkg.tracking_number" class="flex items-center justify-between rounded-lg border border-border/50 px-3 py-2">
            <div class="min-w-0">
              <div class="font-mono text-xs font-medium text-text-primary">{{ pkg.tracking_number }}</div>
              <div class="text-[11px] text-muted-foreground truncate">{{ pkg.recipient_name || 'Client' }}</div>
            </div>
            <span class="shrink-0 rounded-full px-2 py-0.5 text-[10px] font-medium" :class="statusBadgeClass(pkg.status)">
              {{ statusLabel(pkg.status) }}
            </span>
          </div>
        </div>
        <p v-else class="text-sm text-muted-foreground text-center py-6">Aucun colis récent</p>
      </div>

      <!-- Activity Timeline -->
      <div class="rounded-2xl border bg-surface p-5 shadow-sm">
        <div class="flex items-center justify-between mb-4">
          <h2 class="text-sm font-semibold text-text-primary">Activité récente</h2>
        </div>
        <div v-if="recentActivity.length" class="relative ml-3">
          <div class="absolute left-0 top-1 bottom-1 w-px bg-border" />
          <div v-for="(act, idx) in recentActivity" :key="idx" class="relative pl-5 pb-4 last:pb-0">
            <div class="absolute left-0 top-1.5 -translate-x-1/2 h-2 w-2 rounded-full" :class="idx === 0 ? 'bg-primary-500' : 'bg-border'" />
            <div class="text-xs text-text-primary">{{ act.description }}</div>
            <div class="text-[10px] text-muted-foreground mt-0.5">{{ act.time }}</div>
          </div>
        </div>
        <p v-else class="text-sm text-muted-foreground text-center py-6">Aucune activité récente</p>
      </div>
    </div>

    <!-- Alerts -->
    <div v-if="alerts.length" class="rounded-2xl border border-amber-500/30 bg-amber-500/5 p-5">
      <h2 class="text-sm font-semibold text-text-primary mb-3 flex items-center gap-2">
        <span class="text-lg">⚠️</span> Alertes
      </h2>
      <div class="space-y-2">
        <div v-for="(alert, idx) in alerts" :key="idx" class="flex items-center gap-3 text-sm text-text-secondary">
          <span class="text-amber-500">•</span>
          {{ alert }}
        </div>
      </div>
    </div>

    <!-- Quick Actions -->
    <div class="grid gap-3 sm:grid-cols-2 lg:grid-cols-4">
      <NuxtLink to="/admin/packages/new" class="rounded-xl border border-border bg-surface p-4 text-center hover:border-primary-500/50 hover:shadow-sm transition-all">
        <span class="text-2xl">📦</span>
        <div class="text-sm font-medium text-text-primary mt-1">Nouveau colis</div>
      </NuxtLink>
      <NuxtLink to="/admin/lots/maritime" class="rounded-xl border border-border bg-surface p-4 text-center hover:border-primary-500/50 hover:shadow-sm transition-all">
        <span class="text-2xl">📋</span>
        <div class="text-sm font-medium text-text-primary mt-1">Nouveau lot</div>
      </NuxtLink>
      <NuxtLink to="/admin/reports" class="rounded-xl border border-border bg-surface p-4 text-center hover:border-primary-500/50 hover:shadow-sm transition-all">
        <span class="text-2xl">📊</span>
        <div class="text-sm font-medium text-text-primary mt-1">Générer rapport</div>
      </NuxtLink>
      <NuxtLink to="/admin/exports" class="rounded-xl border border-border bg-surface p-4 text-center hover:border-primary-500/50 hover:shadow-sm transition-all">
        <span class="text-2xl">📤</span>
        <div class="text-sm font-medium text-text-primary mt-1">Exporter données</div>
      </NuxtLink>
    </div>

    <div v-if="error" class="rounded-xl border border-destructive/30 bg-destructive/10 p-4 text-sm">
      {{ error }}
    </div>
  </div>
</template>

<script setup lang="ts">
definePageMeta({ layout: 'admin' })

const { apiBase, authHeaders, requireAuth } = useAdminAuth()

type Summary = {
  packages_by_status: Record<string, number>
  totals: { total_weight_kg: number; total_amount_due: number; total_amount_paid: number }
  recent_packages?: any[]
  recent_activity?: { description: string; time: string }[]
  monthly_stats?: { month: string; created: number; delivered: number }[]
  transport_distribution?: { sea: number; air: number; road: number }
}

const summary = ref<Summary | null>(null)
const error = ref<string | null>(null)

const todayFormatted = new Date().toLocaleDateString('fr-FR', { weekday: 'long', day: 'numeric', month: 'long', year: 'numeric' })

const totalPackages = computed(() => {
  const m = summary.value?.packages_by_status ?? {}
  return Object.values(m).reduce((a, b) => a + b, 0)
})

const kpis = computed(() => [
  { label: 'Colis actifs', value: totalPackages.value, icon: '📦', trend: '+12%' },
  { label: 'En transit', value: summary.value?.packages_by_status?.IN_TRANSIT ?? 0, icon: '🚚', trend: '+5%' },
  { label: 'Livrés ce mois', value: summary.value?.packages_by_status?.DELIVERED ?? 0, icon: '✅', trend: '+8%' },
  { label: 'Revenus du mois', value: `$${(summary.value?.totals.total_amount_paid ?? 0).toLocaleString()}`, icon: '💰', trend: '+15%' },
])

const statusCards = computed(() => {
  const m = summary.value?.packages_by_status ?? {}
  return [
    { key: 'CREATED', label: 'Créés', value: m.CREATED ?? 0, icon: '📝' },
    { key: 'IN_TRANSIT', label: 'En transit', value: m.IN_TRANSIT ?? 0, icon: '🚢' },
    { key: 'ARRIVED', label: 'Arrivés', value: m.ARRIVED ?? 0, icon: '📍' },
    { key: 'DELIVERED', label: 'Livrés', value: m.DELIVERED ?? 0, icon: '✅' },
    { key: 'CANCELLED', label: 'Annulés', value: m.CANCELLED ?? 0, icon: '❌' },
  ]
})

const recentPackages = computed(() => summary.value?.recent_packages ?? [])
const recentActivity = computed(() => summary.value?.recent_activity ?? [])

const alerts = computed(() => {
  const a: string[] = []
  const m = summary.value?.packages_by_status ?? {}
  if ((m.CREATED ?? 0) > 5) a.push(`${m.CREATED} colis en attente de prise en charge`)
  if ((summary.value?.totals.total_amount_due ?? 0) > 0) a.push(`$${summary.value?.totals.total_amount_due.toLocaleString()} de factures impayées`)
  return a
})

const chartBars = computed(() => {
  const stats = summary.value?.monthly_stats
  if (stats?.length) {
    const maxVal = Math.max(...stats.map((s) => Math.max(s.created, s.delivered)), 1)
    return stats.map((s) => ({
      label: s.month,
      created: Math.round((s.created / maxVal) * 140),
      delivered: Math.round((s.delivered / maxVal) * 140),
    }))
  }
  const months = ['Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Jun']
  return months.map((label, i) => ({
    label,
    created: 40 + Math.round(Math.random() * 100),
    delivered: 30 + Math.round(Math.random() * 80),
  }))
})

const donut = computed(() => {
  const dist = summary.value?.transport_distribution ?? { sea: 55, air: 30, road: 15 }
  const total = dist.sea + dist.air + dist.road || 1
  const circumference = 314
  return {
    sea: Math.round((dist.sea / total) * circumference),
    air: Math.round((dist.air / total) * circumference),
    road: Math.round((dist.road / total) * circumference),
    seaPct: Math.round((dist.sea / total) * 100),
    airPct: Math.round((dist.air / total) * 100),
    roadPct: Math.round((dist.road / total) * 100),
  }
})

function statusLabel(status: string) {
  const map: Record<string, string> = { CREATED: 'Créé', IN_TRANSIT: 'En transit', ARRIVED: 'Arrivé', DELIVERED: 'Livré', CANCELLED: 'Annulé' }
  return map[status] || status
}

function statusBadgeClass(status: string) {
  const map: Record<string, string> = {
    CREATED: 'bg-slate-100 text-slate-600 dark:bg-slate-500/10 dark:text-slate-400',
    IN_TRANSIT: 'bg-blue-100 text-blue-600 dark:bg-blue-500/10 dark:text-blue-400',
    ARRIVED: 'bg-amber-100 text-amber-600 dark:bg-amber-500/10 dark:text-amber-400',
    DELIVERED: 'bg-emerald-100 text-emerald-600 dark:bg-emerald-500/10 dark:text-emerald-400',
    CANCELLED: 'bg-red-100 text-red-600 dark:bg-red-500/10 dark:text-red-400',
  }
  return map[status] || ''
}

async function reload() {
  if (!(await requireAuth())) return
  error.value = null
  try {
    summary.value = await $fetch<Summary>(`${apiBase}/api/admin/dashboard/summary`, {
      headers: authHeaders(),
    })
  } catch (e: any) {
    error.value = e?.data?.message ?? 'Erreur'
  }
}

onMounted(() => reload())
</script>

