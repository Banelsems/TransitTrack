<template>
  <div class="space-y-6">
    <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
      <div>
        <h1 class="text-2xl font-bold tracking-tight">Gestion des Plans</h1>
        <p class="mt-1 text-sm text-muted-foreground">Créez et gérez les plans tarifaires de la plateforme</p>
      </div>
      <UiButton size="sm" @click="openCreateModal">+ Nouveau plan</UiButton>
    </div>

    <!-- Plans List -->
    <div v-if="loading" class="text-center text-muted-foreground py-12">Chargement...</div>

    <div v-else-if="plans.length" class="space-y-4">
      <div
        v-for="plan in plans"
        :key="plan.id"
        class="rounded-2xl border bg-surface p-5 shadow-sm"
      >
        <div class="flex flex-col sm:flex-row sm:items-start justify-between gap-4">
          <div class="flex-1 min-w-0">
            <div class="flex items-center gap-3 mb-2">
              <h3 class="text-lg font-bold text-text-primary">{{ plan.name }}</h3>
              <span v-if="plan.is_popular" class="rounded-full bg-primary-500/10 text-primary-500 px-2 py-0.5 text-xs font-medium">Populaire</span>
              <span v-if="!plan.is_active" class="rounded-full bg-red-500/10 text-red-500 px-2 py-0.5 text-xs font-medium">Inactif</span>
              <span class="rounded-full bg-muted px-2 py-0.5 text-xs text-muted-foreground">{{ plan.code }}</span>
            </div>
            <p class="text-sm text-muted-foreground mb-3">{{ plan.description || 'Aucune description' }}</p>

            <!-- Pricing -->
            <div class="flex items-center gap-6 text-sm mb-3">
              <div>
                <span class="text-muted-foreground">Mensuel:</span>
                <span class="font-semibold text-text-primary ml-1">${{ plan.price_monthly }}</span>
              </div>
              <div>
                <span class="text-muted-foreground">Annuel:</span>
                <span class="font-semibold text-text-primary ml-1">{{ plan.price_yearly ? `$${plan.price_yearly}` : '—' }}</span>
              </div>
              <div>
                <span class="text-muted-foreground">Colis/mois:</span>
                <span class="font-semibold text-text-primary ml-1">{{ plan.max_packages_per_month ?? 'Illimité' }}</span>
              </div>
              <div>
                <span class="text-muted-foreground">Utilisateurs:</span>
                <span class="font-semibold text-text-primary ml-1">{{ plan.max_users ?? 'Illimité' }}</span>
              </div>
            </div>

            <!-- Features -->
            <div class="flex flex-wrap gap-2">
              <span v-if="plan.custom_branding" class="rounded-full bg-emerald-500/10 text-emerald-600 dark:text-emerald-400 px-2 py-0.5 text-xs">Marque blanche</span>
              <span v-if="plan.whatsapp_notifications" class="rounded-full bg-emerald-500/10 text-emerald-600 dark:text-emerald-400 px-2 py-0.5 text-xs">WhatsApp</span>
              <span v-if="plan.online_payments" class="rounded-full bg-emerald-500/10 text-emerald-600 dark:text-emerald-400 px-2 py-0.5 text-xs">Paiements en ligne</span>
              <span v-if="plan.custom_domain" class="rounded-full bg-emerald-500/10 text-emerald-600 dark:text-emerald-400 px-2 py-0.5 text-xs">Domaine perso</span>
              <span v-if="plan.api_access" class="rounded-full bg-emerald-500/10 text-emerald-600 dark:text-emerald-400 px-2 py-0.5 text-xs">API</span>
              <span v-if="plan.priority_support" class="rounded-full bg-emerald-500/10 text-emerald-600 dark:text-emerald-400 px-2 py-0.5 text-xs">Support prioritaire</span>
            </div>
          </div>

          <!-- Actions -->
          <div class="flex items-center gap-2 shrink-0">
            <button @click="editPlan(plan)" class="rounded-lg border border-border px-3 py-1.5 text-xs font-medium text-text-secondary hover:bg-muted transition-colors">
              Modifier
            </button>
            <button @click="toggleActive(plan)" class="rounded-lg border px-3 py-1.5 text-xs font-medium transition-colors"
              :class="plan.is_active ? 'border-amber-500/30 text-amber-600 dark:text-amber-400 hover:bg-amber-500/10' : 'border-emerald-500/30 text-emerald-600 dark:text-emerald-400 hover:bg-emerald-500/10'"
            >
              {{ plan.is_active ? 'Désactiver' : 'Activer' }}
            </button>
            <button @click="confirmDelete(plan)" class="rounded-lg border border-red-500/30 px-3 py-1.5 text-xs font-medium text-red-600 dark:text-red-400 hover:bg-red-500/10 transition-colors">
              Supprimer
            </button>
          </div>
        </div>
      </div>
    </div>

    <div v-else class="text-center text-muted-foreground py-12">
      Aucun plan configuré. Créez votre premier plan.
    </div>

    <div v-if="error" class="rounded-xl border border-destructive/30 bg-destructive/10 p-4 text-sm">
      {{ error }}
    </div>

    <!-- Create/Edit Modal -->
    <Teleport to="body">
      <Transition
        enter-active-class="transition-opacity duration-200"
        enter-from-class="opacity-0"
        enter-to-class="opacity-100"
        leave-active-class="transition-opacity duration-150"
        leave-from-class="opacity-100"
        leave-to-class="opacity-0"
      >
        <div v-if="showModal" class="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4" @click.self="showModal = false">
          <div class="w-full max-w-2xl max-h-[90vh] overflow-y-auto rounded-2xl border bg-surface p-6 shadow-xl">
            <h2 class="text-lg font-bold text-text-primary mb-4">{{ editingPlan ? 'Modifier le plan' : 'Nouveau plan' }}</h2>

            <div class="grid gap-4 sm:grid-cols-2">
              <div>
                <label class="block text-xs font-medium text-muted-foreground mb-1">Nom *</label>
                <input v-model="form.name" type="text" class="w-full rounded-lg border border-border bg-background px-3 py-2 text-sm text-text-primary focus:border-primary-500 focus:outline-none" placeholder="Standard" />
              </div>
              <div>
                <label class="block text-xs font-medium text-muted-foreground mb-1">Code *</label>
                <input v-model="form.code" type="text" class="w-full rounded-lg border border-border bg-background px-3 py-2 text-sm text-text-primary focus:border-primary-500 focus:outline-none" placeholder="standard" />
              </div>
              <div class="sm:col-span-2">
                <label class="block text-xs font-medium text-muted-foreground mb-1">Description</label>
                <textarea v-model="form.description" rows="2" class="w-full rounded-lg border border-border bg-background px-3 py-2 text-sm text-text-primary focus:border-primary-500 focus:outline-none resize-none" placeholder="Description du plan..." />
              </div>
              <div>
                <label class="block text-xs font-medium text-muted-foreground mb-1">Prix mensuel ($) *</label>
                <input v-model.number="form.price_monthly" type="number" min="0" step="0.01" class="w-full rounded-lg border border-border bg-background px-3 py-2 text-sm text-text-primary focus:border-primary-500 focus:outline-none" />
              </div>
              <div>
                <label class="block text-xs font-medium text-muted-foreground mb-1">Prix annuel ($)</label>
                <input v-model.number="form.price_yearly" type="number" min="0" step="0.01" class="w-full rounded-lg border border-border bg-background px-3 py-2 text-sm text-text-primary focus:border-primary-500 focus:outline-none" />
              </div>
              <div>
                <label class="block text-xs font-medium text-muted-foreground mb-1">Max colis/mois</label>
                <input v-model.number="form.max_packages_per_month" type="number" min="0" class="w-full rounded-lg border border-border bg-background px-3 py-2 text-sm text-text-primary focus:border-primary-500 focus:outline-none" placeholder="Vide = illimité" />
              </div>
              <div>
                <label class="block text-xs font-medium text-muted-foreground mb-1">Max utilisateurs</label>
                <input v-model.number="form.max_users" type="number" min="0" class="w-full rounded-lg border border-border bg-background px-3 py-2 text-sm text-text-primary focus:border-primary-500 focus:outline-none" placeholder="Vide = illimité" />
              </div>
              <div>
                <label class="block text-xs font-medium text-muted-foreground mb-1">Devise</label>
                <input v-model="form.currency" type="text" class="w-full rounded-lg border border-border bg-background px-3 py-2 text-sm text-text-primary focus:border-primary-500 focus:outline-none" placeholder="USD" />
              </div>
              <div>
                <label class="block text-xs font-medium text-muted-foreground mb-1">Ordre d'affichage</label>
                <input v-model.number="form.display_order" type="number" min="0" class="w-full rounded-lg border border-border bg-background px-3 py-2 text-sm text-text-primary focus:border-primary-500 focus:outline-none" />
              </div>
            </div>

            <!-- Feature Toggles -->
            <div class="mt-5">
              <h3 class="text-sm font-semibold text-text-primary mb-3">Fonctionnalités incluses</h3>
              <div class="grid gap-2 sm:grid-cols-2">
                <label v-for="feat in featureToggles" :key="feat.key" class="flex items-center gap-2 rounded-lg border border-border px-3 py-2 cursor-pointer hover:bg-muted transition-colors">
                  <input type="checkbox" v-model="form[feat.key]" class="rounded border-border text-primary-500 focus:ring-primary-500" />
                  <span class="text-sm text-text-secondary">{{ feat.label }}</span>
                </label>
              </div>
            </div>

            <!-- Flags -->
            <div class="mt-4 flex items-center gap-6">
              <label class="flex items-center gap-2 cursor-pointer">
                <input type="checkbox" v-model="form.is_active" class="rounded border-border text-primary-500 focus:ring-primary-500" />
                <span class="text-sm text-text-secondary">Actif</span>
              </label>
              <label class="flex items-center gap-2 cursor-pointer">
                <input type="checkbox" v-model="form.is_popular" class="rounded border-border text-primary-500 focus:ring-primary-500" />
                <span class="text-sm text-text-secondary">Populaire (badge)</span>
              </label>
            </div>

            <!-- Actions -->
            <div class="flex items-center justify-end gap-3 mt-6 pt-4 border-t border-border">
              <button @click="showModal = false" class="rounded-lg border border-border px-4 py-2 text-sm font-medium text-text-secondary hover:bg-muted transition-colors">
                Annuler
              </button>
              <button @click="savePlan" :disabled="saving" class="rounded-lg bg-primary-500 px-4 py-2 text-sm font-medium text-white hover:bg-primary-600 transition-colors disabled:opacity-50">
                {{ saving ? 'Enregistrement...' : (editingPlan ? 'Mettre à jour' : 'Créer') }}
              </button>
            </div>
          </div>
        </div>
      </Transition>
    </Teleport>

    <!-- Delete Confirmation -->
    <Teleport to="body">
      <Transition
        enter-active-class="transition-opacity duration-200"
        enter-from-class="opacity-0"
        enter-to-class="opacity-100"
        leave-active-class="transition-opacity duration-150"
        leave-from-class="opacity-100"
        leave-to-class="opacity-0"
      >
        <div v-if="showDeleteConfirm" class="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4" @click.self="showDeleteConfirm = false">
          <div class="w-full max-w-sm rounded-2xl border bg-surface p-6 shadow-xl">
            <h2 class="text-lg font-bold text-text-primary mb-2">Supprimer le plan</h2>
            <p class="text-sm text-muted-foreground mb-6">
              Êtes-vous sûr de vouloir supprimer le plan <strong>{{ deletingPlan?.name }}</strong> ? Cette action est irréversible.
            </p>
            <div class="flex items-center justify-end gap-3">
              <button @click="showDeleteConfirm = false" class="rounded-lg border border-border px-4 py-2 text-sm font-medium text-text-secondary hover:bg-muted transition-colors">
                Annuler
              </button>
              <button @click="deletePlan" :disabled="saving" class="rounded-lg bg-red-500 px-4 py-2 text-sm font-medium text-white hover:bg-red-600 transition-colors disabled:opacity-50">
                {{ saving ? 'Suppression...' : 'Supprimer' }}
              </button>
            </div>
          </div>
        </div>
      </Transition>
    </Teleport>
  </div>
</template>

<script setup lang="ts">
definePageMeta({ layout: 'admin' })

const { apiBase, authHeaders, requireAuth } = useAdminAuth()

const plans = ref<any[]>([])
const loading = ref(true)
const saving = ref(false)
const error = ref<string | null>(null)
const showModal = ref(false)
const showDeleteConfirm = ref(false)
const editingPlan = ref<any>(null)
const deletingPlan = ref<any>(null)

const defaultForm = () => ({
  name: '',
  code: '',
  description: '',
  price_monthly: 0,
  price_yearly: null as number | null,
  currency: 'USD',
  max_packages_per_month: null as number | null,
  max_users: null as number | null,
  custom_branding: false,
  whatsapp_notifications: false,
  online_payments: false,
  custom_domain: false,
  api_access: false,
  priority_support: false,
  is_active: true,
  is_popular: false,
  display_order: 0,
})

const form = ref<Record<string, any>>(defaultForm())

const featureToggles = [
  { key: 'custom_branding', label: 'Personnalisation (Logo/Couleurs)' },
  { key: 'whatsapp_notifications', label: 'Notifications WhatsApp' },
  { key: 'online_payments', label: 'Paiements en ligne' },
  { key: 'custom_domain', label: 'Domaine personnalisé' },
  { key: 'api_access', label: 'API dédiée' },
  { key: 'priority_support', label: 'Support prioritaire 24/7' },
]

function openCreateModal() {
  editingPlan.value = null
  form.value = defaultForm()
  showModal.value = true
}

function editPlan(plan: any) {
  editingPlan.value = plan
  form.value = {
    name: plan.name,
    code: plan.code,
    description: plan.description || '',
    price_monthly: plan.price_monthly,
    price_yearly: plan.price_yearly,
    currency: plan.currency || 'USD',
    max_packages_per_month: plan.max_packages_per_month,
    max_users: plan.max_users,
    custom_branding: !!plan.custom_branding,
    whatsapp_notifications: !!plan.whatsapp_notifications,
    online_payments: !!plan.online_payments,
    custom_domain: !!plan.custom_domain,
    api_access: !!plan.api_access,
    priority_support: !!plan.priority_support,
    is_active: !!plan.is_active,
    is_popular: !!plan.is_popular,
    display_order: plan.display_order ?? 0,
  }
  showModal.value = true
}

function confirmDelete(plan: any) {
  deletingPlan.value = plan
  showDeleteConfirm.value = true
}

async function loadPlans() {
  if (!(await requireAuth())) return
  loading.value = true
  error.value = null
  try {
    plans.value = await $fetch<any[]>(`${apiBase}/api/admin/plans`, {
      headers: authHeaders(),
    })
  } catch (e: any) {
    error.value = e?.data?.message ?? 'Erreur de chargement'
  } finally {
    loading.value = false
  }
}

async function savePlan() {
  if (!(await requireAuth())) return
  saving.value = true
  error.value = null
  try {
    const url = editingPlan.value
      ? `${apiBase}/api/admin/plans/${editingPlan.value.id}`
      : `${apiBase}/api/admin/plans`
    await $fetch(url, {
      method: editingPlan.value ? 'PUT' : 'POST',
      headers: authHeaders(),
      body: form.value,
    })
    showModal.value = false
    await loadPlans()
  } catch (e: any) {
    error.value = e?.data?.message ?? 'Erreur lors de l\'enregistrement'
  } finally {
    saving.value = false
  }
}

async function toggleActive(plan: any) {
  if (!(await requireAuth())) return
  try {
    await $fetch(`${apiBase}/api/admin/plans/${plan.id}`, {
      method: 'PUT',
      headers: authHeaders(),
      body: { is_active: !plan.is_active },
    })
    await loadPlans()
  } catch (e: any) {
    error.value = e?.data?.message ?? 'Erreur'
  }
}

async function deletePlan() {
  if (!(await requireAuth()) || !deletingPlan.value) return
  saving.value = true
  try {
    await $fetch(`${apiBase}/api/admin/plans/${deletingPlan.value.id}`, {
      method: 'DELETE',
      headers: authHeaders(),
    })
    showDeleteConfirm.value = false
    deletingPlan.value = null
    await loadPlans()
  } catch (e: any) {
    error.value = e?.data?.message ?? 'Erreur lors de la suppression'
  } finally {
    saving.value = false
  }
}

onMounted(() => loadPlans())
</script>
