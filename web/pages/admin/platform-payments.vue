<template>
  <div>
    <div class="mb-6 flex items-center justify-between flex-wrap gap-4">
      <div>
        <h1 class="text-2xl font-bold text-text-primary">Paiements Plateforme</h1>
        <p class="mt-1 text-sm text-text-secondary">Gérer les souscriptions et valider les paiements manuels</p>
      </div>
      <div class="flex items-center gap-2">
        <select v-model="statusFilter" class="rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary">
          <option value="">Tous les statuts</option>
          <option value="pending">En attente</option>
          <option value="awaiting_validation">À valider</option>
          <option value="completed">Complétés</option>
          <option value="failed">Échoués</option>
          <option value="cancelled">Annulés</option>
        </select>
      </div>
    </div>

    <!-- Pending Payments Alert -->
    <div v-if="pendingCount > 0" class="mb-6 rounded-2xl border border-amber-500/20 bg-amber-50 dark:bg-amber-500/5 p-4 flex items-center gap-3">
      <div class="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-amber-100 dark:bg-amber-500/10">
        <span class="text-xl">⏳</span>
      </div>
      <div>
        <p class="text-sm font-semibold text-amber-800 dark:text-amber-300">{{ pendingCount }} paiement(s) en attente de validation</p>
        <p class="text-xs text-amber-600 dark:text-amber-400">Ces paiements nécessitent une vérification manuelle de la preuve.</p>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="text-center py-12 text-text-secondary">Chargement...</div>

    <!-- Payments Table -->
    <div v-else class="rounded-2xl border border-border bg-surface shadow-sm overflow-hidden">
      <div class="overflow-x-auto">
        <table class="w-full text-sm">
          <thead class="bg-muted/50 text-text-secondary">
            <tr>
              <th class="px-4 py-3 text-left font-medium">ID</th>
              <th class="px-4 py-3 text-left font-medium">Client</th>
              <th class="px-4 py-3 text-left font-medium">Plan</th>
              <th class="px-4 py-3 text-left font-medium">Montant</th>
              <th class="px-4 py-3 text-left font-medium">Méthode</th>
              <th class="px-4 py-3 text-left font-medium">Statut</th>
              <th class="px-4 py-3 text-left font-medium">Date</th>
              <th class="px-4 py-3 text-left font-medium">Actions</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-border">
            <tr v-for="payment in payments" :key="payment.id" class="hover:bg-muted/30 transition-colors">
              <td class="px-4 py-3 font-mono text-xs text-text-secondary">#{{ payment.id }}</td>
              <td class="px-4 py-3">
                <div class="font-medium text-text-primary">{{ payment.user_name }}</div>
                <div class="text-xs text-text-secondary">{{ payment.user_email }}</div>
                <div v-if="payment.company_name" class="text-xs text-text-secondary">{{ payment.company_name }}</div>
              </td>
              <td class="px-4 py-3 text-text-primary">{{ payment.plan?.name ?? '-' }}</td>
              <td class="px-4 py-3 font-semibold text-text-primary">{{ payment.amount }}{{ payment.currency === 'EUR' ? '€' : payment.currency }}</td>
              <td class="px-4 py-3 text-text-secondary text-xs">{{ payment.payment_method?.name ?? '-' }}</td>
              <td class="px-4 py-3">
                <span class="inline-flex items-center rounded-full px-2 py-0.5 text-xs font-medium"
                  :class="statusClass(payment.status)"
                >
                  {{ statusLabel(payment.status) }}
                </span>
              </td>
              <td class="px-4 py-3 text-xs text-text-secondary">{{ formatDate(payment.created_at) }}</td>
              <td class="px-4 py-3">
                <div class="flex items-center gap-1">
                  <button
                    v-if="payment.status === 'awaiting_validation'"
                    @click="openValidate(payment)"
                    class="rounded-lg bg-emerald-500/10 px-2.5 py-1 text-xs font-medium text-emerald-600 dark:text-emerald-400 hover:bg-emerald-500/20 transition-colors"
                  >
                    Valider
                  </button>
                  <button
                    v-if="payment.status === 'awaiting_validation'"
                    @click="openReject(payment)"
                    class="rounded-lg bg-red-500/10 px-2.5 py-1 text-xs font-medium text-red-600 dark:text-red-400 hover:bg-red-500/20 transition-colors"
                  >
                    Rejeter
                  </button>
                  <button
                    @click="viewDetails(payment)"
                    class="rounded-lg bg-muted px-2.5 py-1 text-xs font-medium text-text-secondary hover:bg-muted/80 transition-colors"
                  >
                    Détails
                  </button>
                </div>
              </td>
            </tr>
            <tr v-if="!payments.length">
              <td colspan="8" class="px-4 py-12 text-center text-text-secondary">Aucun paiement trouvé.</td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Pagination -->
      <div v-if="meta.last_page > 1" class="flex items-center justify-between border-t border-border px-4 py-3">
        <span class="text-xs text-text-secondary">{{ meta.total }} résultat(s)</span>
        <div class="flex items-center gap-1">
          <button @click="loadPage(meta.current_page - 1)" :disabled="meta.current_page <= 1" class="rounded-lg px-3 py-1 text-xs font-medium text-text-secondary hover:bg-muted disabled:opacity-40 transition-colors">Précédent</button>
          <span class="text-xs text-text-secondary px-2">{{ meta.current_page }} / {{ meta.last_page }}</span>
          <button @click="loadPage(meta.current_page + 1)" :disabled="!meta.has_more" class="rounded-lg px-3 py-1 text-xs font-medium text-text-secondary hover:bg-muted disabled:opacity-40 transition-colors">Suivant</button>
        </div>
      </div>
    </div>

    <!-- Validate Modal -->
    <Teleport to="body">
      <div v-if="showValidateModal" class="fixed inset-0 z-50 flex items-center justify-center p-4">
        <div class="fixed inset-0 bg-black/50" @click="showValidateModal = false" />
        <div class="relative w-full max-w-md rounded-2xl border border-border bg-background p-6 shadow-xl">
          <h2 class="text-lg font-bold text-text-primary mb-4">Valider le paiement #{{ activePayment?.id }}</h2>
          <p class="text-sm text-text-secondary mb-4">
            <strong>{{ activePayment?.user_name }}</strong> — {{ activePayment?.amount }}{{ activePayment?.currency === 'EUR' ? '€' : activePayment?.currency }}
          </p>

          <!-- Proof info -->
          <div v-if="activePayment?.proof_data" class="mb-4 rounded-lg border border-border bg-muted/50 p-3 text-xs space-y-1">
            <div v-if="activePayment.proof_data.transactionRef"><strong>Réf:</strong> {{ activePayment.proof_data.transactionRef }}</div>
            <div v-if="activePayment.proof_data.paymentDate"><strong>Date:</strong> {{ activePayment.proof_data.paymentDate }}</div>
            <div v-if="activePayment.proof_data.notes"><strong>Notes:</strong> {{ activePayment.proof_data.notes }}</div>
          </div>
          <div v-if="activePayment?.proof_file_url" class="mb-4">
            <a :href="activePayment.proof_file_url" target="_blank" class="text-xs text-primary-500 underline">Voir la preuve</a>
          </div>

          <div class="mb-4">
            <label class="block text-sm font-medium text-text-secondary mb-1">Notes (optionnel)</label>
            <textarea v-model="validateNotes" rows="2" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary resize-none" placeholder="Notes de validation..." />
          </div>
          <div class="flex gap-2">
            <button @click="confirmValidate" :disabled="actionLoading" class="flex-1 rounded-xl bg-emerald-600 py-2.5 text-sm font-semibold text-white hover:bg-emerald-500 transition-colors disabled:opacity-50">
              {{ actionLoading ? 'Validation...' : 'Confirmer la validation' }}
            </button>
            <button @click="showValidateModal = false" class="rounded-xl border border-border px-4 py-2.5 text-sm font-medium text-text-secondary hover:bg-muted transition-colors">Annuler</button>
          </div>
          <p v-if="actionError" class="mt-2 text-xs text-error">{{ actionError }}</p>
        </div>
      </div>
    </Teleport>

    <!-- Reject Modal -->
    <Teleport to="body">
      <div v-if="showRejectModal" class="fixed inset-0 z-50 flex items-center justify-center p-4">
        <div class="fixed inset-0 bg-black/50" @click="showRejectModal = false" />
        <div class="relative w-full max-w-md rounded-2xl border border-border bg-background p-6 shadow-xl">
          <h2 class="text-lg font-bold text-text-primary mb-4">Rejeter le paiement #{{ activePayment?.id }}</h2>
          <div class="mb-4">
            <label class="block text-sm font-medium text-text-secondary mb-1">Raison du rejet *</label>
            <textarea v-model="rejectReason" rows="3" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary resize-none" placeholder="Expliquez la raison du rejet..." />
          </div>
          <div class="flex gap-2">
            <button @click="confirmReject" :disabled="actionLoading || !rejectReason" class="flex-1 rounded-xl bg-red-600 py-2.5 text-sm font-semibold text-white hover:bg-red-500 transition-colors disabled:opacity-50">
              {{ actionLoading ? 'Rejet...' : 'Confirmer le rejet' }}
            </button>
            <button @click="showRejectModal = false" class="rounded-xl border border-border px-4 py-2.5 text-sm font-medium text-text-secondary hover:bg-muted transition-colors">Annuler</button>
          </div>
          <p v-if="actionError" class="mt-2 text-xs text-error">{{ actionError }}</p>
        </div>
      </div>
    </Teleport>

    <!-- Details Modal -->
    <Teleport to="body">
      <div v-if="showDetailsModal" class="fixed inset-0 z-50 flex items-center justify-center p-4">
        <div class="fixed inset-0 bg-black/50" @click="showDetailsModal = false" />
        <div class="relative w-full max-w-lg rounded-2xl border border-border bg-background p-6 shadow-xl max-h-[80vh] overflow-y-auto">
          <h2 class="text-lg font-bold text-text-primary mb-4">Paiement #{{ activePayment?.id }}</h2>
          <div class="space-y-3 text-sm">
            <div class="grid grid-cols-2 gap-2">
              <div><span class="text-text-secondary">Client:</span></div>
              <div class="text-text-primary font-medium">{{ activePayment?.user_name }}</div>
              <div><span class="text-text-secondary">Email:</span></div>
              <div class="text-text-primary">{{ activePayment?.user_email }}</div>
              <div><span class="text-text-secondary">Entreprise:</span></div>
              <div class="text-text-primary">{{ activePayment?.company_name || '-' }}</div>
              <div><span class="text-text-secondary">Plan:</span></div>
              <div class="text-text-primary">{{ activePayment?.plan?.name }}</div>
              <div><span class="text-text-secondary">Montant:</span></div>
              <div class="text-text-primary font-semibold">{{ activePayment?.amount }}{{ activePayment?.currency === 'EUR' ? '€' : activePayment?.currency }}</div>
              <div><span class="text-text-secondary">Cycle:</span></div>
              <div class="text-text-primary">{{ activePayment?.billing_cycle === 'monthly' ? 'Mensuel' : 'Annuel' }}</div>
              <div><span class="text-text-secondary">Statut:</span></div>
              <div><span class="inline-flex items-center rounded-full px-2 py-0.5 text-xs font-medium" :class="statusClass(activePayment?.status)">{{ statusLabel(activePayment?.status) }}</span></div>
              <div><span class="text-text-secondary">Créé le:</span></div>
              <div class="text-text-primary">{{ formatDate(activePayment?.created_at) }}</div>
            </div>
            <div v-if="activePayment?.validation_notes" class="mt-3 rounded-lg border border-border bg-muted/50 p-3">
              <div class="text-xs text-text-secondary mb-1">Notes de validation:</div>
              <div class="text-sm text-text-primary">{{ activePayment.validation_notes }}</div>
            </div>
            <div v-if="activePayment?.rejection_reason" class="mt-3 rounded-lg border border-red-500/20 bg-red-50 dark:bg-red-500/5 p-3">
              <div class="text-xs text-red-600 dark:text-red-400 mb-1">Raison du rejet:</div>
              <div class="text-sm text-red-800 dark:text-red-300">{{ activePayment.rejection_reason }}</div>
            </div>
          </div>
          <button @click="showDetailsModal = false" class="mt-6 w-full rounded-xl border border-border py-2.5 text-sm font-medium text-text-secondary hover:bg-muted transition-colors">Fermer</button>
        </div>
      </div>
    </Teleport>
  </div>
</template>

<script setup lang="ts">
definePageMeta({ layout: 'admin' })

const { apiBase, authHeaders, requireAuth } = useAdminAuth()

const payments = ref<any[]>([])
const loading = ref(true)
const statusFilter = ref('')
const pendingCount = ref(0)
const meta = ref({ total: 0, per_page: 20, current_page: 1, last_page: 1, has_more: false })

const showValidateModal = ref(false)
const showRejectModal = ref(false)
const showDetailsModal = ref(false)
const activePayment = ref<any>(null)
const validateNotes = ref('')
const rejectReason = ref('')
const actionLoading = ref(false)
const actionError = ref('')

watch(statusFilter, () => loadPage(1))

async function loadPage(page: number) {
  if (!(await requireAuth())) return
  loading.value = true
  try {
    const params = new URLSearchParams({ page: String(page), limit: '20' })
    if (statusFilter.value) params.set('status', statusFilter.value)

    const res = await $fetch<any>(`${apiBase}/api/admin/payments?${params}`, { headers: authHeaders() })
    payments.value = res.data
    meta.value = res.meta
  } catch { /* empty */ } finally {
    loading.value = false
  }
}

async function loadPendingCount() {
  try {
    const res = await $fetch<any[]>(`${apiBase}/api/admin/payments/pending`, { headers: authHeaders() })
    pendingCount.value = res.length
  } catch { /* empty */ }
}

function openValidate(payment: any) {
  activePayment.value = payment
  validateNotes.value = ''
  actionError.value = ''
  showValidateModal.value = true
}

function openReject(payment: any) {
  activePayment.value = payment
  rejectReason.value = ''
  actionError.value = ''
  showRejectModal.value = true
}

function viewDetails(payment: any) {
  activePayment.value = payment
  showDetailsModal.value = true
}

async function confirmValidate() {
  if (!activePayment.value) return
  actionLoading.value = true
  actionError.value = ''
  try {
    await $fetch(`${apiBase}/api/admin/payments/${activePayment.value.id}/validate`, {
      method: 'PUT',
      body: { notes: validateNotes.value || undefined },
      headers: authHeaders(),
    })
    showValidateModal.value = false
    await loadPage(meta.value.current_page)
    await loadPendingCount()
  } catch (e: any) {
    actionError.value = e?.data?.message || 'Erreur lors de la validation.'
  } finally {
    actionLoading.value = false
  }
}

async function confirmReject() {
  if (!activePayment.value || !rejectReason.value) return
  actionLoading.value = true
  actionError.value = ''
  try {
    await $fetch(`${apiBase}/api/admin/payments/${activePayment.value.id}/reject`, {
      method: 'PUT',
      body: { reason: rejectReason.value },
      headers: authHeaders(),
    })
    showRejectModal.value = false
    await loadPage(meta.value.current_page)
    await loadPendingCount()
  } catch (e: any) {
    actionError.value = e?.data?.message || 'Erreur lors du rejet.'
  } finally {
    actionLoading.value = false
  }
}

function statusLabel(status: string) {
  const map: Record<string, string> = {
    pending: 'En attente',
    processing: 'En cours',
    completed: 'Complété',
    failed: 'Échoué',
    refunded: 'Remboursé',
    cancelled: 'Annulé',
    awaiting_validation: 'À valider',
  }
  return map[status] || status
}

function statusClass(status: string) {
  const map: Record<string, string> = {
    pending: 'bg-slate-100 text-slate-700 dark:bg-slate-500/10 dark:text-slate-400',
    processing: 'bg-blue-100 text-blue-700 dark:bg-blue-500/10 dark:text-blue-400',
    completed: 'bg-emerald-100 text-emerald-700 dark:bg-emerald-500/10 dark:text-emerald-400',
    failed: 'bg-red-100 text-red-700 dark:bg-red-500/10 dark:text-red-400',
    refunded: 'bg-purple-100 text-purple-700 dark:bg-purple-500/10 dark:text-purple-400',
    cancelled: 'bg-gray-100 text-gray-700 dark:bg-gray-500/10 dark:text-gray-400',
    awaiting_validation: 'bg-amber-100 text-amber-700 dark:bg-amber-500/10 dark:text-amber-400',
  }
  return map[status] || ''
}

function formatDate(iso: string) {
  if (!iso) return '-'
  return new Date(iso).toLocaleDateString('fr-FR', { day: 'numeric', month: 'short', year: 'numeric', hour: '2-digit', minute: '2-digit' })
}

onMounted(async () => {
  await requireAuth()
  await Promise.all([loadPage(1), loadPendingCount()])
})
</script>
