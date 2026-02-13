<template>
  <div class="py-16 md:py-24 relative overflow-hidden">
    <div class="absolute bottom-0 left-0 w-80 h-80 bg-emerald-500/10 rounded-full blur-3xl -z-10" />

    <div class="container">
      <!-- Hero -->
      <div class="text-center max-w-3xl mx-auto mb-12">
        <div class="inline-flex items-center gap-2 rounded-full bg-emerald-500/10 border border-emerald-500/20 px-4 py-1.5 text-sm text-emerald-500 mb-6">
          <PlayCircleIcon class="h-4 w-4" />
          Mode Démo
        </div>
        <h1 class="text-3xl md:text-4xl font-bold text-text-primary mb-4">Testez TransitTrack gratuitement</h1>
        <p class="text-lg text-text-secondary">Explorez toutes les fonctionnalités avec des données de démonstration. Aucune inscription requise.</p>
      </div>

      <div class="grid lg:grid-cols-2 gap-10 max-w-6xl mx-auto">
        <!-- Left: Demo Tracking -->
        <div>
          <h2 class="text-lg font-bold text-text-primary mb-5 flex items-center gap-2">
            <PackageIcon class="h-5 w-5 text-primary-500" />
            Suivre un colis de démo
          </h2>

          <div v-if="loadingNumbers" class="text-text-secondary text-sm">Chargement...</div>

          <div v-else class="space-y-3">
            <button
              v-for="pkg in trackingNumbers"
              :key="pkg.tracking_number"
              @click="trackPackage(pkg.tracking_number)"
              class="w-full flex items-start gap-4 rounded-xl border p-4 text-left transition-all"
              :class="selectedTracking === pkg.tracking_number ? 'border-primary-500 bg-primary-500/10' : 'border-border bg-surface hover:border-primary-500/40'"
            >
              <div class="flex h-10 w-10 shrink-0 items-center justify-center rounded-lg text-xs font-bold"
                :class="{
                  'bg-blue-500/20 text-blue-500': pkg.status === 'IN_TRANSIT',
                  'bg-emerald-500/20 text-emerald-500': pkg.status === 'DELIVERED',
                  'bg-amber-500/20 text-amber-500': pkg.status === 'ARRIVED',
                  'bg-muted text-text-muted': pkg.status === 'CREATED',
                }"
              >
                {{ pkg.type === 'sea' ? '🚢' : pkg.type === 'air' ? '✈️' : '🚛' }}
              </div>
              <div class="min-w-0 flex-1">
                <div class="font-mono text-sm font-medium text-text-primary">{{ pkg.tracking_number }}</div>
                <div class="text-xs text-text-secondary mt-0.5">{{ pkg.description }}</div>
                <div class="flex items-center gap-2 mt-1.5">
                  <span class="text-xs text-text-muted">{{ pkg.origin }}</span>
                  <ArrowRightIcon class="h-3 w-3 text-text-muted" />
                  <span class="text-xs text-text-muted">{{ pkg.destination }}</span>
                </div>
              </div>
              <span class="shrink-0 rounded-full px-2 py-0.5 text-xs font-medium"
                :class="{
                  'bg-blue-500/10 text-blue-500': pkg.status === 'IN_TRANSIT',
                  'bg-emerald-500/10 text-emerald-500': pkg.status === 'DELIVERED',
                  'bg-amber-500/10 text-amber-500': pkg.status === 'ARRIVED',
                  'bg-muted text-text-muted': pkg.status === 'CREATED',
                }"
              >
                {{ statusLabel(pkg.status) }}
              </span>
            </button>
          </div>

          <!-- Tracking Result -->
          <Transition name="slide">
            <div v-if="trackingResult" class="mt-6 rounded-2xl border border-border bg-surface p-6">
              <div class="flex items-center justify-between mb-4">
                <h3 class="font-bold text-text-primary">{{ trackingResult.package.tracking_number }}</h3>
                <span class="rounded-full px-2.5 py-1 text-xs font-medium"
                  :class="{
                    'bg-blue-500/10 text-blue-500': trackingResult.package.status === 'IN_TRANSIT',
                    'bg-emerald-500/10 text-emerald-500': trackingResult.package.status === 'DELIVERED',
                    'bg-amber-500/10 text-amber-500': trackingResult.package.status === 'ARRIVED',
                    'bg-muted text-text-muted': trackingResult.package.status === 'CREATED',
                  }"
                >
                  {{ statusLabel(trackingResult.package.status) }}
                </span>
              </div>

              <!-- Timeline -->
              <div class="relative ml-3">
                <div class="absolute left-0 top-2 bottom-2 w-px bg-border" />
                <div v-for="(event, idx) in trackingResult.events" :key="event.id" class="relative pl-6 pb-5 last:pb-0">
                  <div class="absolute left-0 top-1.5 -translate-x-1/2 h-2.5 w-2.5 rounded-full border-2"
                    :class="idx === trackingResult.events.length - 1 ? 'bg-primary-500 border-primary-400' : 'bg-muted border-border'"
                  />
                  <div class="text-sm font-medium text-text-primary">{{ event.title }}</div>
                  <div class="text-xs text-text-secondary mt-0.5">{{ event.description }}</div>
                  <div class="flex items-center gap-3 mt-1 text-xs text-text-muted">
                    <span v-if="event.location" class="flex items-center gap-1">
                      <MapPinIcon class="h-3 w-3" /> {{ event.location }}
                    </span>
                    <span>{{ formatDateTime(event.occurred_at) }}</span>
                  </div>
                </div>
              </div>

              <!-- Link to full track page -->
              <a
                :href="demoTrackUrl(trackingResult.package.tracking_number)"
                target="_blank"
                class="mt-4 inline-flex items-center gap-1.5 text-xs text-primary-500 hover:underline"
              >
                <ExternalLinkIcon class="h-3.5 w-3.5" />
                Ouvrir la page de suivi complète
              </a>
            </div>
          </Transition>
        </div>

        <!-- Right: Demo Accounts + CTA -->
        <div>
          <h2 class="text-lg font-bold text-text-primary mb-5 flex items-center gap-2">
            <UserIcon class="h-5 w-5 text-primary-500" />
            Comptes de démonstration
          </h2>

          <div v-if="loadingAccounts" class="text-text-secondary text-sm">Chargement...</div>

          <div v-else class="space-y-3">
            <div
              v-for="account in accounts"
              :key="account.email"
              class="rounded-xl border border-border bg-surface p-4"
            >
              <div class="flex items-center justify-between mb-2">
                <div class="font-medium text-text-primary">{{ account.tenant_name }}</div>
                <span class="text-xs text-text-muted">{{ account.full_name }}</span>
              </div>
              <p class="text-xs text-text-secondary mb-3">{{ account.description }}</p>
              <div class="flex flex-wrap items-center gap-3 text-xs">
                <div class="flex items-center gap-1.5 text-text-secondary">
                  <MailIcon class="h-3.5 w-3.5 text-text-muted" />
                  <code class="bg-muted px-1.5 py-0.5 rounded text-text-primary">{{ account.email }}</code>
                </div>
                <div class="flex items-center gap-1.5 text-text-secondary">
                  <KeyIcon class="h-3.5 w-3.5 text-text-muted" />
                  <code class="bg-muted px-1.5 py-0.5 rounded text-text-primary">{{ account.password }}</code>
                </div>
              </div>
              <a
                :href="`/?tenant=${account.tenant_slug}`"
                target="_blank"
                class="mt-3 inline-flex items-center gap-1.5 rounded-lg bg-primary-500/10 border border-primary-500/30 px-3 py-1.5 text-xs font-medium text-primary-500 hover:bg-primary-500/20 transition-colors"
              >
                <ExternalLinkIcon class="h-3.5 w-3.5" />
                Accéder au dashboard
              </a>
            </div>
          </div>

          <!-- CTA -->
          <div class="mt-8 rounded-2xl border border-primary-500/30 bg-primary-500/5 p-6 text-center">
            <h3 class="text-lg font-bold text-text-primary mb-2">Convaincu ?</h3>
            <p class="text-sm text-text-secondary mb-4">Créez votre compte en quelques minutes et commencez à suivre vos colis.</p>
            <NuxtLink to="/platform/pricing" class="inline-flex items-center gap-2 rounded-xl bg-primary-500 px-6 py-2.5 font-semibold text-white hover:bg-primary-600 transition-colors">
              Voir les tarifs
              <ArrowRightIcon class="h-4 w-4" />
            </NuxtLink>
          </div>

          <!-- Demo Badge Info -->
          <div class="mt-6 rounded-xl border border-amber-500/20 bg-amber-500/5 p-4">
            <div class="flex items-start gap-3">
              <AlertTriangleIcon class="h-5 w-5 text-amber-500 shrink-0 mt-0.5" />
              <div>
                <div class="text-sm font-medium text-amber-600 dark:text-amber-400">Mode démo</div>
                <p class="text-xs text-text-secondary mt-1">Les données de démonstration sont réinitialisées régulièrement. Les actions de modification (ajout de colis, changement de statut) sont désactivées en mode démo.</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import {
  PlayCircleIcon, PackageIcon, ArrowRightIcon, MapPinIcon,
  UserIcon, MailIcon, KeyIcon, ExternalLinkIcon, AlertTriangleIcon,
} from 'lucide-vue-next'

definePageMeta({ layout: 'saas' })

const { getDemoTrackingNumbers, getDemoAccounts, trackDemo } = usePlatformApi()

const trackingNumbers = ref<any[]>([])
const accounts = ref<any[]>([])
const loadingNumbers = ref(true)
const loadingAccounts = ref(true)
const selectedTracking = ref('')
const trackingResult = ref<any>(null)

function statusLabel(status: string) {
  const map: Record<string, string> = {
    CREATED: 'En attente',
    IN_TRANSIT: 'En transit',
    ARRIVED: 'Arrivé',
    DELIVERED: 'Livré',
    CANCELLED: 'Annulé',
  }
  return map[status] || status
}

function formatDateTime(iso: string) {
  if (!iso) return ''
  return new Date(iso).toLocaleString('fr-FR', {
    day: 'numeric', month: 'short', year: 'numeric', hour: '2-digit', minute: '2-digit',
  })
}

function demoTrackUrl(trackingNumber: string) {
  const base = useRuntimeConfig().public.appUrl || ''
  return `${base}/track?tracking=${encodeURIComponent(trackingNumber)}&tenant=demo`
}

async function trackPackage(number: string) {
  selectedTracking.value = number
  try {
    trackingResult.value = await trackDemo(number)
  } catch {
    trackingResult.value = null
  }
}

onMounted(async () => {
  try {
    trackingNumbers.value = await getDemoTrackingNumbers()
  } catch { /* empty */ } finally {
    loadingNumbers.value = false
  }
  try {
    accounts.value = await getDemoAccounts()
  } catch { /* empty */ } finally {
    loadingAccounts.value = false
  }
})
</script>

<style scoped>
.slide-enter-active,
.slide-leave-active {
  transition: all 0.3s ease;
}
.slide-enter-from {
  opacity: 0;
  transform: translateY(10px);
}
.slide-leave-to {
  opacity: 0;
}
</style>
