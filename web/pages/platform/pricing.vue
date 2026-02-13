<template>
  <div class="py-16 md:py-24 relative overflow-hidden">
    <div class="absolute top-0 left-0 w-full h-[500px] bg-primary-500/10 skew-y-6 -z-10 origin-top-left" />

    <div class="container">
      <!-- Hero -->
      <div class="text-center max-w-3xl mx-auto mb-12">
        <h1 class="text-3xl md:text-4xl font-bold text-text-primary mb-4">Des tarifs adaptés à votre activité</h1>
        <p class="text-lg text-text-secondary">Commencez gratuitement, évoluez selon vos besoins. Aucun frais caché, annulez à tout moment.</p>
      </div>

      <!-- Billing Toggle -->
      <div class="flex items-center justify-center gap-4 mb-12">
        <span class="text-sm font-medium" :class="billingCycle === 'monthly' ? 'text-text-primary' : 'text-text-secondary'">Mensuel</span>
        <button @click="billingCycle = billingCycle === 'monthly' ? 'yearly' : 'monthly'" class="relative h-7 w-14 rounded-full transition-colors" :class="billingCycle === 'yearly' ? 'bg-primary-500' : 'bg-border'">
          <span class="absolute top-0.5 left-0.5 h-6 w-6 rounded-full bg-white shadow transition-transform" :class="billingCycle === 'yearly' ? 'translate-x-7' : ''" />
        </button>
        <span class="text-sm font-medium" :class="billingCycle === 'yearly' ? 'text-text-primary' : 'text-text-secondary'">
          Annuel <span class="text-emerald-500 text-xs font-bold ml-1">-17%</span>
        </span>
      </div>

      <!-- Loading -->
      <div v-if="loading" class="text-center text-text-secondary py-20">Chargement des plans...</div>

      <!-- Pricing Cards -->
      <div v-else class="grid sm:grid-cols-2 lg:grid-cols-4 gap-6 max-w-7xl mx-auto">
        <div
          v-for="plan in displayPlans"
          :key="plan.code"
          class="rounded-2xl border p-6 relative transition-all duration-300 flex flex-col"
          :class="planCardClass(plan)"
        >
          <!-- Badge -->
          <div v-if="plan.is_popular" class="absolute -top-3 left-1/2 -translate-x-1/2 rounded-full bg-primary-500 px-3 py-1 text-xs font-bold text-white uppercase tracking-wider whitespace-nowrap">
            ⭐ Populaire
          </div>
          <div v-else-if="plan.code === 'vip'" class="absolute -top-3 left-1/2 -translate-x-1/2 rounded-full bg-amber-500 px-3 py-1 text-xs font-bold text-white uppercase tracking-wider whitespace-nowrap">
            💎 Sur mesure
          </div>

          <div class="mb-4">
            <h3 class="text-lg font-bold text-text-primary">{{ plan.name }}</h3>
            <p class="text-xs text-text-secondary mt-1">{{ plan.description }}</p>
          </div>

          <!-- Price -->
          <div class="mb-5">
            <template v-if="plan.code === 'vip'">
              <span class="text-2xl font-bold text-text-primary">Sur devis</span>
              <div class="text-xs text-text-secondary mt-0.5">À partir de 500$/mois</div>
            </template>
            <template v-else>
              <div class="flex items-baseline gap-1">
                <span class="text-3xl font-bold text-text-primary">${{ billingCycle === 'monthly' ? plan.price_monthly : plan.price_yearly }}</span>
                <span class="text-text-secondary text-sm">{{ billingCycle === 'monthly' ? '/mois' : '/an' }}</span>
              </div>
              <div v-if="billingCycle === 'yearly' && plan.price_yearly" class="text-xs text-emerald-500 mt-0.5">2 mois gratuits</div>
            </template>
          </div>

          <!-- Features -->
          <ul class="space-y-2.5 mb-6 text-sm flex-1">
            <li class="flex items-start gap-2 text-text-secondary">
              <CheckIcon class="h-4 w-4 text-primary-500 shrink-0 mt-0.5" />
              <span>{{ plan.max_packages_per_month ? `${plan.max_packages_per_month.toLocaleString()} colis/mois` : 'Colis illimités' }}</span>
            </li>
            <li class="flex items-start gap-2 text-text-secondary">
              <CheckIcon class="h-4 w-4 text-primary-500 shrink-0 mt-0.5" />
              <span>{{ plan.max_users ? `${plan.max_users} utilisateur${plan.max_users > 1 ? 's' : ''}` : 'Utilisateurs illimités' }}</span>
            </li>
            <li v-for="feat in planFeatures(plan)" :key="feat" class="flex items-start gap-2 text-text-secondary">
              <CheckIcon class="h-4 w-4 text-primary-500 shrink-0 mt-0.5" />
              <span>{{ feat }}</span>
            </li>
          </ul>

          <!-- CTA -->
          <button
            v-if="plan.code !== 'vip'"
            @click="openPayment(plan)"
            class="w-full rounded-xl py-2.5 text-sm font-semibold transition-colors"
            :class="plan.is_popular
              ? 'bg-primary-500 text-white hover:bg-primary-600 shadow-lg shadow-primary-500/25'
              : 'border border-border bg-surface text-text-primary hover:bg-muted'"
          >
            Commencer
          </button>
          <a
            v-else
            href="mailto:contact@transittrack.com?subject=Plan VIP - Demande de devis"
            class="w-full rounded-xl py-2.5 text-sm font-semibold text-center transition-colors border border-amber-500/30 bg-amber-500/10 text-amber-600 dark:text-amber-400 hover:bg-amber-500/20"
          >
            Nous contacter
          </a>
        </div>
      </div>

      <!-- VIP Modules Section -->
      <div class="mt-20 max-w-4xl mx-auto">
        <div class="text-center mb-10">
          <h2 class="text-2xl font-bold text-text-primary mb-3">Modules personnalisés disponibles</h2>
          <p class="text-text-secondary">Avec le plan VIP, nous développons des modules sur mesure pour votre activité.</p>
        </div>
        <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-4">
          <div v-for="mod in vipModules" :key="mod.name" class="rounded-xl border border-border bg-surface p-4 flex items-start gap-3 hover:shadow-md transition-shadow">
            <span class="text-2xl">{{ mod.icon }}</span>
            <div>
              <div class="font-medium text-text-primary text-sm">{{ mod.name }}</div>
              <div class="text-xs text-text-secondary mt-0.5">{{ mod.desc }}</div>
            </div>
          </div>
        </div>
        <div class="text-center mt-6">
          <a href="mailto:contact@transittrack.com?subject=Plan VIP - Modules personnalisés" class="inline-flex items-center gap-2 rounded-xl bg-primary-500 px-6 py-2.5 text-sm font-semibold text-white hover:bg-primary-600 transition-colors">
            Discuter de vos besoins
            <ArrowRightIcon class="h-4 w-4" />
          </a>
        </div>
      </div>

      <!-- Comparison Table -->
      <div v-if="displayPlans.length" class="mt-20 max-w-6xl mx-auto">
        <h2 class="text-2xl font-bold text-text-primary mb-8 text-center">Comparez tous les plans</h2>

        <div class="overflow-x-auto rounded-2xl border border-border bg-surface">
          <table class="w-full text-left text-sm">
            <thead>
              <tr class="border-b border-border bg-muted/50">
                <th class="p-4 font-semibold text-text-primary">Fonctionnalité</th>
                <th v-for="plan in displayPlans" :key="plan.code" class="p-4 font-semibold text-center" :class="plan.is_popular ? 'text-primary-500' : 'text-text-primary'">
                  {{ plan.name }}
                </th>
              </tr>
            </thead>
            <tbody class="divide-y divide-border">
              <tr v-for="section in comparisonSections" :key="section.title">
                <td colspan="5" class="px-4 pt-4 pb-2 text-xs font-bold text-text-secondary uppercase tracking-wider bg-muted/30">{{ section.title }}</td>
              </tr>
              <template v-for="section in comparisonSections" :key="'s-' + section.title">
                <tr class="bg-muted/30">
                  <td colspan="5" class="px-4 pt-3 pb-1 text-xs font-bold text-text-secondary uppercase tracking-wider">{{ section.title }}</td>
                </tr>
                <tr v-for="row in section.rows" :key="row.label">
                  <td class="p-3 pl-4 text-text-primary text-sm">{{ row.label }}</td>
                  <td v-for="(val, idx) in row.values" :key="idx" class="p-3 text-center text-sm">
                    <CheckIcon v-if="val === true" class="mx-auto h-4 w-4 text-emerald-500" />
                    <XIcon v-else-if="val === false" class="mx-auto h-4 w-4 text-text-muted" />
                    <span v-else class="text-text-secondary">{{ val }}</span>
                  </td>
                </tr>
              </template>
            </tbody>
          </table>
        </div>
      </div>

      <!-- FAQ -->
      <div class="mt-20 max-w-3xl mx-auto">
        <h2 class="text-2xl font-bold text-text-primary mb-8 text-center">Questions fréquentes</h2>
        <div class="space-y-3">
          <div v-for="(faq, idx) in faqs" :key="idx" class="rounded-xl border border-border bg-surface overflow-hidden">
            <button @click="toggleFaq(idx)" class="w-full flex items-center justify-between p-4 text-left">
              <span class="font-medium text-text-primary text-sm">{{ faq.q }}</span>
              <ChevronDownIcon class="h-4 w-4 text-text-secondary shrink-0 transition-transform" :class="openFaq === idx ? 'rotate-180' : ''" />
            </button>
            <Transition
              enter-active-class="transition-all duration-200 ease-out"
              enter-from-class="max-h-0 opacity-0"
              enter-to-class="max-h-40 opacity-100"
              leave-active-class="transition-all duration-150 ease-in"
              leave-from-class="max-h-40 opacity-100"
              leave-to-class="max-h-0 opacity-0"
            >
              <div v-if="openFaq === idx" class="px-4 pb-4 text-sm text-text-secondary overflow-hidden">
                {{ faq.a }}
              </div>
            </Transition>
          </div>
        </div>
      </div>

      <!-- Secure Payment -->
      <div class="mt-20 max-w-2xl mx-auto text-center">
        <h2 class="text-2xl font-bold text-text-primary mb-4">Paiement 100% Sécurisé</h2>
        <p class="text-text-secondary text-sm mb-6">Carte bancaire, mobile money, virement. Vos informations sont protégées.</p>
        <div class="flex items-center justify-center gap-4 opacity-70 hover:opacity-100 transition-opacity">
          <div class="h-9 w-14 bg-surface border border-border rounded flex items-center justify-center font-bold text-text-primary text-xs">VISA</div>
          <div class="h-9 w-14 bg-surface border border-border rounded flex items-center justify-center font-bold text-text-primary text-xs">MC</div>
          <div class="h-9 w-14 bg-orange-500 rounded flex items-center justify-center font-bold text-white text-xs">MoMo</div>
          <div class="h-9 w-14 bg-blue-500 rounded flex items-center justify-center font-bold text-white text-xs">Wave</div>
        </div>
      </div>

      <!-- Final CTA -->
      <div class="mt-20 max-w-2xl mx-auto text-center rounded-2xl border border-primary-500/30 bg-primary-500/5 p-8">
        <h2 class="text-2xl font-bold text-text-primary mb-2">Prêt à commencer ?</h2>
        <p class="text-text-secondary text-sm mb-6">Essai gratuit 14 jours. Aucune carte de crédit requise.</p>
        <NuxtLink to="/platform/demo" class="inline-flex items-center gap-2 rounded-xl bg-primary-500 px-8 py-3 font-semibold text-white hover:bg-primary-600 transition-colors shadow-lg shadow-primary-500/25">
          Essayer gratuitement
          <ArrowRightIcon class="h-4 w-4" />
        </NuxtLink>
      </div>
    </div>

    <PaymentModal v-model="showPaymentModal" :plan="selectedPlan" :billing-cycle="billingCycle" />
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { CheckIcon, XIcon, ArrowRightIcon, ChevronDownIcon } from 'lucide-vue-next'

definePageMeta({ layout: 'saas' })

const { getPlans } = usePlatformApi()

const plans = ref<any[]>([])
const loading = ref(true)
const billingCycle = ref<'monthly' | 'yearly'>('monthly')
const showPaymentModal = ref(false)
const selectedPlan = ref<any>(null)
const openFaq = ref<number | null>(null)

const vipPlan = {
  code: 'vip',
  name: 'VIP',
  description: 'Solutions personnalisées pour grandes entreprises et groupes logistiques',
  price_monthly: 0,
  price_yearly: null,
  max_packages_per_month: null,
  max_users: null,
  is_popular: false,
  custom_branding: true,
  whatsapp_notifications: true,
  online_payments: true,
  custom_domain: true,
  api_access: true,
  priority_support: true,
}

const displayPlans = computed(() => {
  const p = plans.value.map((pl: any) => ({ ...pl, code: pl.code || pl.name?.toLowerCase() }))
  if (!p.find((x: any) => x.code === 'vip')) {
    p.push(vipPlan)
  }
  return p
})

function planCardClass(plan: any) {
  if (plan.is_popular) return 'border-primary-500 bg-surface shadow-xl shadow-primary-500/10 md:scale-[1.03] z-10'
  if (plan.code === 'vip') return 'border-amber-500/40 bg-surface hover:border-amber-500/60'
  return 'border-border bg-surface hover:border-primary-500/40'
}

function planFeatures(plan: any): string[] {
  const feats: string[] = []
  if (plan.custom_branding) feats.push('Marque blanche')
  if (plan.whatsapp_notifications) feats.push('Notifications WhatsApp')
  if (plan.online_payments) feats.push('Paiements en ligne')
  if (plan.custom_domain) feats.push('Domaine personnalisé')
  if (plan.api_access) feats.push('API dédiée')
  if (plan.priority_support) feats.push('Support prioritaire 24/7')
  if (plan.code === 'vip') {
    feats.push('Modules personnalisés')
    feats.push('SLA garanti 99.99%')
    feats.push('Formation sur site')
  }
  return feats
}

const vipModules = [
  { icon: '🚛', name: 'Gestion flotte véhicules', desc: 'Suivi GPS, maintenance, affectation' },
  { icon: '🏭', name: 'Gestion entrepôts avancée', desc: 'Multi-sites, inventaire temps réel' },
  { icon: '💼', name: 'CRM intégré', desc: 'Gestion clients, pipeline commercial' },
  { icon: '📄', name: 'Documents douaniers', desc: 'Génération automatique, conformité' },
  { icon: '💰', name: 'Facturation multi-clients', desc: 'Factures, devis, relances auto' },
  { icon: '🔧', name: 'Modules sur mesure', desc: 'Développement selon vos besoins' },
]

const comparisonSections = computed(() => [
  {
    title: 'Général',
    rows: [
      { label: 'Prix mensuel', values: displayPlans.value.map((p: any) => p.code === 'vip' ? 'Sur devis' : `$${p.price_monthly}`) },
      { label: 'Colis / mois', values: displayPlans.value.map((p: any) => p.max_packages_per_month ? p.max_packages_per_month.toLocaleString() : 'Illimité') },
      { label: 'Utilisateurs', values: displayPlans.value.map((p: any) => p.max_users ?? 'Illimité') },
    ],
  },
  {
    title: 'Fonctionnalités',
    rows: [
      { label: 'Personnalisation (Logo/Couleurs)', values: displayPlans.value.map((p: any) => !!p.custom_branding) },
      { label: 'Notifications WhatsApp', values: displayPlans.value.map((p: any) => !!p.whatsapp_notifications) },
      { label: 'Paiements en ligne', values: displayPlans.value.map((p: any) => !!p.online_payments) },
      { label: 'Domaine personnalisé', values: displayPlans.value.map((p: any) => !!p.custom_domain) },
    ],
  },
  {
    title: 'Intégrations & Support',
    rows: [
      { label: 'API dédiée', values: displayPlans.value.map((p: any) => !!p.api_access) },
      { label: 'Support prioritaire', values: displayPlans.value.map((p: any) => !!p.priority_support) },
      { label: 'Account manager', values: displayPlans.value.map((p: any) => p.code === 'premium' || p.code === 'vip') },
      { label: 'Modules personnalisés', values: displayPlans.value.map((p: any) => p.code === 'vip') },
    ],
  },
])

const faqs = [
  { q: 'Puis-je changer de plan à tout moment ?', a: 'Oui, vous pouvez passer à un plan supérieur ou inférieur à tout moment. La différence de prix sera calculée au prorata.' },
  { q: 'Comment fonctionne l\'essai gratuit ?', a: 'Vous bénéficiez de 14 jours d\'essai gratuit avec toutes les fonctionnalités du plan Professionnel. Aucune carte de crédit n\'est requise.' },
  { q: 'Qu\'est-ce que le plan VIP ?', a: 'Le plan VIP est une offre sur mesure pour les grandes entreprises. Nous développons des modules spécifiques à votre activité et vous bénéficiez d\'un support dédié.' },
  { q: 'Proposez-vous des réductions annuelles ?', a: 'Oui, en choisissant la facturation annuelle vous économisez l\'équivalent de 2 mois (environ 17% de réduction).' },
  { q: 'Quels modes de paiement acceptez-vous ?', a: 'Nous acceptons les cartes bancaires (Visa, Mastercard), le mobile money (MTN MoMo, Orange Money, Wave) et les virements bancaires.' },
]

function toggleFaq(idx: number) {
  openFaq.value = openFaq.value === idx ? null : idx
}

function openPayment(plan: any) {
  selectedPlan.value = plan
  showPaymentModal.value = true
}

onMounted(async () => {
  try {
    plans.value = await getPlans()
  } catch {
    // fallback: keep empty
  } finally {
    loading.value = false
  }
})
</script>
