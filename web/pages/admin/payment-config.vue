<template>
  <div>
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-text-primary">Configuration Paiements</h1>
      <p class="mt-1 text-sm text-text-secondary">Gérer les méthodes de paiement et les fournisseurs personnalisés</p>
    </div>

    <!-- Tabs -->
    <div class="flex items-center gap-1 mb-6 border-b border-border">
      <button
        @click="activeTab = 'methods'"
        class="px-4 py-2.5 text-sm font-medium transition-colors border-b-2 -mb-px"
        :class="activeTab === 'methods' ? 'border-primary-500 text-primary-500' : 'border-transparent text-text-secondary hover:text-text-primary'"
      >
        Méthodes de paiement
      </button>
      <button
        @click="activeTab = 'providers'"
        class="px-4 py-2.5 text-sm font-medium transition-colors border-b-2 -mb-px"
        :class="activeTab === 'providers' ? 'border-primary-500 text-primary-500' : 'border-transparent text-text-secondary hover:text-text-primary'"
      >
        Fournisseurs personnalisés
      </button>
    </div>

    <!-- Methods Tab -->
    <div v-if="activeTab === 'methods'">
      <div class="flex items-center justify-between mb-4">
        <h2 class="text-lg font-semibold text-text-primary">Méthodes de paiement</h2>
        <button @click="openMethodForm()" class="rounded-xl bg-primary-500 px-4 py-2 text-sm font-semibold text-white hover:bg-primary-600 transition-colors">
          + Ajouter
        </button>
      </div>

      <div v-if="loadingMethods" class="text-center py-8 text-text-secondary">Chargement...</div>

      <div v-else class="space-y-3">
        <div
          v-for="method in methods"
          :key="method.id"
          class="rounded-2xl border border-border bg-surface p-4 shadow-sm flex items-center justify-between gap-4"
        >
          <div class="flex items-center gap-3 min-w-0">
            <div class="flex h-10 w-10 shrink-0 items-center justify-center rounded-lg bg-primary-500/10">
              <span class="text-lg">{{ method.type === 'card' ? '💳' : method.type === 'digital_wallet' ? '📱' : '🏦' }}</span>
            </div>
            <div class="min-w-0">
              <div class="font-medium text-text-primary">{{ method.name }}</div>
              <div class="text-xs text-text-secondary truncate">{{ method.code }} · {{ method.type }}{{ method.provider ? ` · ${method.provider}` : '' }}</div>
            </div>
          </div>
          <div class="flex items-center gap-2 shrink-0">
            <span class="rounded-full px-2 py-0.5 text-xs font-medium" :class="method.is_active ? 'bg-emerald-100 text-emerald-700 dark:bg-emerald-500/10 dark:text-emerald-400' : 'bg-slate-100 text-slate-500 dark:bg-slate-500/10 dark:text-slate-400'">
              {{ method.is_active ? 'Actif' : 'Inactif' }}
            </span>
            <button @click="openMethodForm(method)" class="rounded-lg bg-muted px-2.5 py-1 text-xs font-medium text-text-secondary hover:bg-muted/80 transition-colors">Modifier</button>
            <button @click="deleteMethod(method.id)" class="rounded-lg bg-red-500/10 px-2.5 py-1 text-xs font-medium text-red-600 dark:text-red-400 hover:bg-red-500/20 transition-colors">Suppr.</button>
          </div>
        </div>
        <div v-if="!methods.length" class="text-center py-8 text-text-secondary">Aucune méthode configurée.</div>
      </div>
    </div>

    <!-- Providers Tab -->
    <div v-if="activeTab === 'providers'">
      <div class="flex items-center justify-between mb-4">
        <h2 class="text-lg font-semibold text-text-primary">Fournisseurs personnalisés (Mobile Money, Virement...)</h2>
        <button @click="openProviderForm()" class="rounded-xl bg-primary-500 px-4 py-2 text-sm font-semibold text-white hover:bg-primary-600 transition-colors">
          + Ajouter
        </button>
      </div>

      <div v-if="loadingProviders" class="text-center py-8 text-text-secondary">Chargement...</div>

      <div v-else class="space-y-3">
        <div
          v-for="provider in providers"
          :key="provider.id"
          class="rounded-2xl border border-border bg-surface p-4 shadow-sm"
        >
          <div class="flex items-center justify-between gap-4">
            <div class="min-w-0">
              <div class="font-medium text-text-primary">{{ provider.name }}</div>
              <div class="text-xs text-text-secondary">{{ provider.code }} · {{ provider.phone_number }}</div>
              <div v-if="provider.account_name" class="text-xs text-text-secondary mt-0.5">Compte: {{ provider.account_name }}</div>
            </div>
            <div class="flex items-center gap-2 shrink-0">
              <span class="rounded-full px-2 py-0.5 text-xs font-medium" :class="provider.is_active ? 'bg-emerald-100 text-emerald-700 dark:bg-emerald-500/10 dark:text-emerald-400' : 'bg-slate-100 text-slate-500 dark:bg-slate-500/10 dark:text-slate-400'">
                {{ provider.is_active ? 'Actif' : 'Inactif' }}
              </span>
              <button @click="openProviderForm(provider)" class="rounded-lg bg-muted px-2.5 py-1 text-xs font-medium text-text-secondary hover:bg-muted/80 transition-colors">Modifier</button>
              <button @click="deleteProvider(provider.id)" class="rounded-lg bg-red-500/10 px-2.5 py-1 text-xs font-medium text-red-600 dark:text-red-400 hover:bg-red-500/20 transition-colors">Suppr.</button>
            </div>
          </div>
          <div v-if="provider.instructions" class="mt-2 rounded-lg bg-muted/50 p-2 text-xs text-text-secondary">
            {{ provider.instructions }}
          </div>
        </div>
        <div v-if="!providers.length" class="text-center py-8 text-text-secondary">Aucun fournisseur configuré.</div>
      </div>
    </div>

    <!-- Method Form Modal -->
    <Teleport to="body">
      <div v-if="showMethodModal" class="fixed inset-0 z-50 flex items-center justify-center p-4">
        <div class="fixed inset-0 bg-black/50" @click="showMethodModal = false" />
        <div class="relative w-full max-w-lg rounded-2xl border border-border bg-background p-6 shadow-xl max-h-[85vh] overflow-y-auto">
          <h2 class="text-lg font-bold text-text-primary mb-4">{{ editingMethodId ? 'Modifier' : 'Ajouter' }} une méthode</h2>
          <form @submit.prevent="saveMethod" class="space-y-3">
            <div class="grid grid-cols-2 gap-3">
              <div>
                <label class="block text-xs font-medium text-text-secondary mb-1">Nom *</label>
                <input v-model="methodForm.name" required class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary" placeholder="Carte Visa" />
              </div>
              <div>
                <label class="block text-xs font-medium text-text-secondary mb-1">Code *</label>
                <input v-model="methodForm.code" required class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary" placeholder="visa_card" />
              </div>
            </div>
            <div class="grid grid-cols-2 gap-3">
              <div>
                <label class="block text-xs font-medium text-text-secondary mb-1">Type *</label>
                <select v-model="methodForm.type" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary">
                  <option value="card">Carte bancaire</option>
                  <option value="digital_wallet">Portefeuille digital</option>
                  <option value="manual">Manuel</option>
                </select>
              </div>
              <div>
                <label class="block text-xs font-medium text-text-secondary mb-1">Fournisseur</label>
                <input v-model="methodForm.provider" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary" placeholder="paypal, alipay..." />
              </div>
            </div>
            <div class="grid grid-cols-2 gap-3">
              <div>
                <label class="block text-xs font-medium text-text-secondary mb-1">Téléphone</label>
                <input v-model="methodForm.phone_number" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary" />
              </div>
              <div>
                <label class="block text-xs font-medium text-text-secondary mb-1">Nom du compte</label>
                <input v-model="methodForm.account_name" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary" />
              </div>
            </div>
            <div>
              <label class="block text-xs font-medium text-text-secondary mb-1">Instructions</label>
              <textarea v-model="methodForm.instructions" rows="2" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary resize-none" />
            </div>
            <div class="grid grid-cols-2 gap-3">
              <div>
                <label class="block text-xs font-medium text-text-secondary mb-1">Ordre d'affichage</label>
                <input v-model.number="methodForm.display_order" type="number" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary" />
              </div>
              <div class="flex items-end gap-4 pb-1">
                <label class="flex items-center gap-2 text-sm text-text-primary cursor-pointer">
                  <input v-model="methodForm.is_active" type="checkbox" class="rounded" /> Actif
                </label>
                <label class="flex items-center gap-2 text-sm text-text-primary cursor-pointer">
                  <input v-model="methodForm.requires_validation" type="checkbox" class="rounded" /> Validation requise
                </label>
              </div>
            </div>
            <p v-if="formError" class="text-xs text-error">{{ formError }}</p>
            <div class="flex gap-2 pt-2">
              <button type="submit" :disabled="formLoading" class="flex-1 rounded-xl bg-primary-500 py-2.5 text-sm font-semibold text-white hover:bg-primary-600 disabled:opacity-50">
                {{ formLoading ? 'Enregistrement...' : 'Enregistrer' }}
              </button>
              <button type="button" @click="showMethodModal = false" class="rounded-xl border border-border px-4 py-2.5 text-sm font-medium text-text-secondary hover:bg-muted">Annuler</button>
            </div>
          </form>
        </div>
      </div>
    </Teleport>

    <!-- Provider Form Modal -->
    <Teleport to="body">
      <div v-if="showProviderModal" class="fixed inset-0 z-50 flex items-center justify-center p-4">
        <div class="fixed inset-0 bg-black/50" @click="showProviderModal = false" />
        <div class="relative w-full max-w-lg rounded-2xl border border-border bg-background p-6 shadow-xl max-h-[85vh] overflow-y-auto">
          <h2 class="text-lg font-bold text-text-primary mb-4">{{ editingProviderId ? 'Modifier' : 'Ajouter' }} un fournisseur</h2>
          <form @submit.prevent="saveProvider" class="space-y-3">
            <div class="grid grid-cols-2 gap-3">
              <div>
                <label class="block text-xs font-medium text-text-secondary mb-1">Nom *</label>
                <input v-model="providerForm.name" required class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary" placeholder="MTN Mobile Money" />
              </div>
              <div>
                <label class="block text-xs font-medium text-text-secondary mb-1">Code *</label>
                <input v-model="providerForm.code" required class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary" placeholder="mtn_momo" />
              </div>
            </div>
            <div class="grid grid-cols-2 gap-3">
              <div>
                <label class="block text-xs font-medium text-text-secondary mb-1">Numéro / IBAN *</label>
                <input v-model="providerForm.phone_number" required class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary" placeholder="+243 XXX XXX XXX" />
              </div>
              <div>
                <label class="block text-xs font-medium text-text-secondary mb-1">Nom du compte</label>
                <input v-model="providerForm.account_name" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary" placeholder="TransitTrack SARL" />
              </div>
            </div>
            <div>
              <label class="block text-xs font-medium text-text-secondary mb-1">Instructions pour le client</label>
              <textarea v-model="providerForm.instructions" rows="3" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary resize-none" placeholder="Envoyez le montant exact au numéro ci-dessus..." />
            </div>
            <div class="grid grid-cols-2 gap-3">
              <div>
                <label class="block text-xs font-medium text-text-secondary mb-1">Ordre d'affichage</label>
                <input v-model.number="providerForm.display_order" type="number" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary" />
              </div>
              <div class="flex items-end pb-1">
                <label class="flex items-center gap-2 text-sm text-text-primary cursor-pointer">
                  <input v-model="providerForm.is_active" type="checkbox" class="rounded" /> Actif
                </label>
              </div>
            </div>
            <p v-if="formError" class="text-xs text-error">{{ formError }}</p>
            <div class="flex gap-2 pt-2">
              <button type="submit" :disabled="formLoading" class="flex-1 rounded-xl bg-primary-500 py-2.5 text-sm font-semibold text-white hover:bg-primary-600 disabled:opacity-50">
                {{ formLoading ? 'Enregistrement...' : 'Enregistrer' }}
              </button>
              <button type="button" @click="showProviderModal = false" class="rounded-xl border border-border px-4 py-2.5 text-sm font-medium text-text-secondary hover:bg-muted">Annuler</button>
            </div>
          </form>
        </div>
      </div>
    </Teleport>
  </div>
</template>

<script setup lang="ts">
definePageMeta({ layout: 'admin' })

const { apiBase, authHeaders, requireAuth } = useAdminAuth()

const activeTab = ref<'methods' | 'providers'>('methods')
const methods = ref<any[]>([])
const providers = ref<any[]>([])
const loadingMethods = ref(true)
const loadingProviders = ref(true)

// Method form
const showMethodModal = ref(false)
const editingMethodId = ref<number | null>(null)
const methodForm = ref(emptyMethodForm())
const formLoading = ref(false)
const formError = ref('')

// Provider form
const showProviderModal = ref(false)
const editingProviderId = ref<number | null>(null)
const providerForm = ref(emptyProviderForm())

function emptyMethodForm() {
  return { name: '', code: '', type: 'card', provider: '', phone_number: '', account_name: '', instructions: '', is_active: true, requires_validation: false, display_order: 0 }
}

function emptyProviderForm() {
  return { name: '', code: '', phone_number: '', account_name: '', instructions: '', is_active: true, display_order: 0 }
}

async function loadMethods() {
  loadingMethods.value = true
  try {
    methods.value = await $fetch<any[]>(`${apiBase}/api/platform/payments/methods`)
  } catch { /* empty */ } finally {
    loadingMethods.value = false
  }
}

async function loadProviders() {
  loadingProviders.value = true
  try {
    providers.value = await $fetch<any[]>(`${apiBase}/api/platform/payments/custom-providers`)
  } catch { /* empty */ } finally {
    loadingProviders.value = false
  }
}

function openMethodForm(method?: any) {
  formError.value = ''
  if (method) {
    editingMethodId.value = method.id
    methodForm.value = {
      name: method.name, code: method.code, type: method.type,
      provider: method.provider || '', phone_number: method.phone_number || '',
      account_name: method.account_name || '', instructions: method.instructions || '',
      is_active: method.is_active, requires_validation: method.requires_validation,
      display_order: method.display_order || 0,
    }
  } else {
    editingMethodId.value = null
    methodForm.value = emptyMethodForm()
  }
  showMethodModal.value = true
}

function openProviderForm(provider?: any) {
  formError.value = ''
  if (provider) {
    editingProviderId.value = provider.id
    providerForm.value = {
      name: provider.name, code: provider.code,
      phone_number: provider.phone_number || '',
      account_name: provider.account_name || '',
      instructions: provider.instructions || '',
      is_active: provider.is_active,
      display_order: provider.display_order || 0,
    }
  } else {
    editingProviderId.value = null
    providerForm.value = emptyProviderForm()
  }
  showProviderModal.value = true
}

async function saveMethod() {
  formLoading.value = true
  formError.value = ''
  try {
    const url = editingMethodId.value
      ? `${apiBase}/api/admin/payment-methods/${editingMethodId.value}`
      : `${apiBase}/api/admin/payment-methods`
    const method = editingMethodId.value ? 'PUT' : 'POST'
    await $fetch(url, { method, body: methodForm.value, headers: authHeaders() })
    showMethodModal.value = false
    await loadMethods()
  } catch (e: any) {
    formError.value = e?.data?.message || 'Erreur lors de l\'enregistrement.'
  } finally {
    formLoading.value = false
  }
}

async function saveProvider() {
  formLoading.value = true
  formError.value = ''
  try {
    const url = editingProviderId.value
      ? `${apiBase}/api/admin/custom-providers/${editingProviderId.value}`
      : `${apiBase}/api/admin/custom-providers`
    const method = editingProviderId.value ? 'PUT' : 'POST'
    await $fetch(url, { method, body: providerForm.value, headers: authHeaders() })
    showProviderModal.value = false
    await loadProviders()
  } catch (e: any) {
    formError.value = e?.data?.message || 'Erreur lors de l\'enregistrement.'
  } finally {
    formLoading.value = false
  }
}

async function deleteMethod(id: number) {
  if (!confirm('Supprimer cette méthode ?')) return
  try {
    await $fetch(`${apiBase}/api/admin/payment-methods/${id}`, { method: 'DELETE', headers: authHeaders() })
    await loadMethods()
  } catch { /* empty */ }
}

async function deleteProvider(id: number) {
  if (!confirm('Supprimer ce fournisseur ?')) return
  try {
    await $fetch(`${apiBase}/api/admin/custom-providers/${id}`, { method: 'DELETE', headers: authHeaders() })
    await loadProviders()
  } catch { /* empty */ }
}

onMounted(async () => {
  await requireAuth()
  await Promise.all([loadMethods(), loadProviders()])
})
</script>
