<template>
  <div>
    <div class="mb-6 flex items-center justify-between flex-wrap gap-4">
      <div>
        <h1 class="text-2xl font-bold text-text-primary">Témoignages</h1>
        <p class="mt-1 text-sm text-text-secondary">Modérer et gérer les témoignages clients</p>
      </div>
      <div class="flex items-center gap-2">
        <select v-model="statusFilter" class="rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary">
          <option value="">Tous</option>
          <option value="pending">En attente</option>
          <option value="approved">Approuvés</option>
          <option value="hidden">Masqués</option>
          <option value="rejected">Rejetés</option>
        </select>
      </div>
    </div>

    <!-- Pending Alert -->
    <div v-if="pendingCount > 0" class="mb-6 rounded-2xl border border-amber-500/20 bg-amber-50 dark:bg-amber-500/5 p-4 flex items-center gap-3">
      <span class="text-xl">💬</span>
      <div>
        <p class="text-sm font-semibold text-amber-800 dark:text-amber-300">{{ pendingCount }} témoignage(s) en attente de modération</p>
      </div>
    </div>

    <div v-if="loading" class="text-center py-12 text-text-secondary">Chargement...</div>

    <!-- Testimonials List -->
    <div v-else class="space-y-4">
      <div
        v-for="t in testimonials"
        :key="t.id"
        class="rounded-2xl border border-border bg-surface p-5 shadow-sm"
      >
        <div class="flex items-start justify-between gap-4">
          <div class="flex items-center gap-3">
            <div class="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-primary-500/10 text-primary-500 font-bold text-sm">
              {{ t.author_name?.charAt(0)?.toUpperCase() }}
            </div>
            <div>
              <div class="font-medium text-text-primary">{{ t.author_name }}</div>
              <div class="text-xs text-text-secondary">
                <span v-if="t.author_role">{{ t.author_role }}</span>
                <span v-if="t.author_role && t.author_company"> · </span>
                <span v-if="t.author_company">{{ t.author_company }}</span>
              </div>
            </div>
          </div>
          <div class="flex items-center gap-2 shrink-0">
            <div class="flex items-center gap-0.5">
              <span v-for="i in 5" :key="i" class="text-sm" :class="i <= t.rating ? 'text-amber-400' : 'text-slate-300 dark:text-slate-600'">★</span>
            </div>
            <span class="inline-flex items-center rounded-full px-2 py-0.5 text-xs font-medium" :class="statusClass(t.status)">
              {{ statusLabel(t.status) }}
            </span>
          </div>
        </div>

        <p class="mt-3 text-sm text-text-primary leading-relaxed">{{ t.content }}</p>

        <!-- Replies -->
        <div v-if="t.replies?.length" class="mt-3 space-y-2">
          <div v-for="reply in t.replies" :key="reply.id" class="ml-4 rounded-lg border-l-2 border-primary-500/50 bg-muted/50 p-3">
            <div class="text-xs font-medium" :class="reply.is_admin_reply ? 'text-primary-500' : 'text-text-secondary'">
              {{ reply.is_admin_reply ? 'Réponse admin' : 'Réponse' }}
            </div>
            <p class="text-sm text-text-primary mt-1">{{ reply.content }}</p>
          </div>
        </div>

        <div class="mt-3 text-xs text-text-secondary">{{ formatDate(t.created_at) }}</div>

        <!-- Actions -->
        <div class="mt-4 flex items-center gap-2 flex-wrap border-t border-border pt-3">
          <button
            v-if="t.status === 'pending'"
            @click="moderate(t.id, 'approve')"
            :disabled="actionLoading === t.id"
            class="rounded-lg bg-emerald-500/10 px-3 py-1.5 text-xs font-medium text-emerald-600 dark:text-emerald-400 hover:bg-emerald-500/20 transition-colors"
          >
            Approuver
          </button>
          <button
            v-if="t.status === 'pending' || t.status === 'approved'"
            @click="moderate(t.id, 'hide')"
            :disabled="actionLoading === t.id"
            class="rounded-lg bg-slate-500/10 px-3 py-1.5 text-xs font-medium text-slate-600 dark:text-slate-400 hover:bg-slate-500/20 transition-colors"
          >
            Masquer
          </button>
          <button
            v-if="t.status === 'pending'"
            @click="openReject(t)"
            class="rounded-lg bg-red-500/10 px-3 py-1.5 text-xs font-medium text-red-600 dark:text-red-400 hover:bg-red-500/20 transition-colors"
          >
            Rejeter
          </button>
          <button
            v-if="t.status === 'approved'"
            @click="toggleFeatured(t)"
            class="rounded-lg bg-amber-500/10 px-3 py-1.5 text-xs font-medium text-amber-600 dark:text-amber-400 hover:bg-amber-500/20 transition-colors"
          >
            {{ t.is_featured ? 'Retirer vedette' : 'Mettre en vedette' }}
          </button>
          <button
            @click="openReply(t)"
            class="rounded-lg bg-primary-500/10 px-3 py-1.5 text-xs font-medium text-primary-600 dark:text-primary-400 hover:bg-primary-500/20 transition-colors"
          >
            Répondre
          </button>
          <button
            @click="deleteTestimonial(t.id)"
            class="rounded-lg bg-red-500/10 px-3 py-1.5 text-xs font-medium text-red-600 dark:text-red-400 hover:bg-red-500/20 transition-colors ml-auto"
          >
            Supprimer
          </button>
        </div>
      </div>

      <div v-if="!testimonials.length" class="text-center py-12 text-text-secondary">Aucun témoignage trouvé.</div>

      <!-- Pagination -->
      <div v-if="meta.last_page > 1" class="flex items-center justify-between pt-4">
        <span class="text-xs text-text-secondary">{{ meta.total }} résultat(s)</span>
        <div class="flex items-center gap-1">
          <button @click="loadPage(meta.current_page - 1)" :disabled="meta.current_page <= 1" class="rounded-lg px-3 py-1 text-xs font-medium text-text-secondary hover:bg-muted disabled:opacity-40">Précédent</button>
          <span class="text-xs text-text-secondary px-2">{{ meta.current_page }} / {{ meta.last_page }}</span>
          <button @click="loadPage(meta.current_page + 1)" :disabled="!meta.has_more" class="rounded-lg px-3 py-1 text-xs font-medium text-text-secondary hover:bg-muted disabled:opacity-40">Suivant</button>
        </div>
      </div>
    </div>

    <!-- Reject Modal -->
    <Teleport to="body">
      <div v-if="showRejectModal" class="fixed inset-0 z-50 flex items-center justify-center p-4">
        <div class="fixed inset-0 bg-black/50" @click="showRejectModal = false" />
        <div class="relative w-full max-w-md rounded-2xl border border-border bg-background p-6 shadow-xl">
          <h2 class="text-lg font-bold text-text-primary mb-4">Rejeter le témoignage</h2>
          <div class="mb-4">
            <label class="block text-sm font-medium text-text-secondary mb-1">Raison *</label>
            <textarea v-model="rejectReason" rows="3" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary resize-none" placeholder="Raison du rejet..." />
          </div>
          <div class="flex gap-2">
            <button @click="confirmReject" :disabled="modalLoading || !rejectReason" class="flex-1 rounded-xl bg-red-600 py-2.5 text-sm font-semibold text-white hover:bg-red-500 disabled:opacity-50">
              {{ modalLoading ? 'Rejet...' : 'Confirmer' }}
            </button>
            <button @click="showRejectModal = false" class="rounded-xl border border-border px-4 py-2.5 text-sm font-medium text-text-secondary hover:bg-muted">Annuler</button>
          </div>
        </div>
      </div>
    </Teleport>

    <!-- Reply Modal -->
    <Teleport to="body">
      <div v-if="showReplyModal" class="fixed inset-0 z-50 flex items-center justify-center p-4">
        <div class="fixed inset-0 bg-black/50" @click="showReplyModal = false" />
        <div class="relative w-full max-w-md rounded-2xl border border-border bg-background p-6 shadow-xl">
          <h2 class="text-lg font-bold text-text-primary mb-4">Répondre au témoignage</h2>
          <p class="text-sm text-text-secondary mb-4">Réponse à <strong>{{ activeTestimonial?.author_name }}</strong></p>
          <div class="mb-4">
            <textarea v-model="replyContent" rows="4" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary resize-none" placeholder="Votre réponse..." />
          </div>
          <div class="flex gap-2">
            <button @click="confirmReply" :disabled="modalLoading || !replyContent" class="flex-1 rounded-xl bg-primary-500 py-2.5 text-sm font-semibold text-white hover:bg-primary-600 disabled:opacity-50">
              {{ modalLoading ? 'Envoi...' : 'Envoyer' }}
            </button>
            <button @click="showReplyModal = false" class="rounded-xl border border-border px-4 py-2.5 text-sm font-medium text-text-secondary hover:bg-muted">Annuler</button>
          </div>
        </div>
      </div>
    </Teleport>
  </div>
</template>

<script setup lang="ts">
definePageMeta({ layout: 'admin' })

const { apiBase, authHeaders, requireAuth } = useAdminAuth()

const testimonials = ref<any[]>([])
const loading = ref(true)
const statusFilter = ref('')
const pendingCount = ref(0)
const meta = ref({ total: 0, per_page: 20, current_page: 1, last_page: 1, has_more: false })
const actionLoading = ref<number | null>(null)

const showRejectModal = ref(false)
const showReplyModal = ref(false)
const activeTestimonial = ref<any>(null)
const rejectReason = ref('')
const replyContent = ref('')
const modalLoading = ref(false)

watch(statusFilter, () => loadPage(1))

async function loadPage(page: number) {
  if (!(await requireAuth())) return
  loading.value = true
  try {
    const params = new URLSearchParams({ page: String(page), limit: '20' })
    if (statusFilter.value) params.set('status', statusFilter.value)

    const res = await $fetch<any>(`${apiBase}/api/admin/testimonials?${params}`, { headers: authHeaders() })
    testimonials.value = res.data
    meta.value = res.meta
  } catch { /* empty */ } finally {
    loading.value = false
  }
}

async function loadPendingCount() {
  try {
    const res = await $fetch<any[]>(`${apiBase}/api/admin/testimonials/pending`, { headers: authHeaders() })
    pendingCount.value = res.length
  } catch { /* empty */ }
}

async function moderate(id: number, action: 'approve' | 'hide' | 'reject', reason?: string) {
  actionLoading.value = id
  try {
    await $fetch(`${apiBase}/api/admin/testimonials/${id}/moderate`, {
      method: 'PUT',
      body: { action, reason },
      headers: authHeaders(),
    })
    await loadPage(meta.value.current_page)
    await loadPendingCount()
  } catch { /* empty */ } finally {
    actionLoading.value = null
  }
}

async function toggleFeatured(t: any) {
  actionLoading.value = t.id
  try {
    await $fetch(`${apiBase}/api/admin/testimonials/${t.id}/feature`, {
      method: 'PUT',
      body: { featured: !t.is_featured },
      headers: authHeaders(),
    })
    t.is_featured = !t.is_featured
  } catch { /* empty */ } finally {
    actionLoading.value = null
  }
}

function openReject(t: any) {
  activeTestimonial.value = t
  rejectReason.value = ''
  showRejectModal.value = true
}

async function confirmReject() {
  if (!activeTestimonial.value || !rejectReason.value) return
  modalLoading.value = true
  try {
    await moderate(activeTestimonial.value.id, 'reject', rejectReason.value)
    showRejectModal.value = false
  } finally {
    modalLoading.value = false
  }
}

function openReply(t: any) {
  activeTestimonial.value = t
  replyContent.value = ''
  showReplyModal.value = true
}

async function confirmReply() {
  if (!activeTestimonial.value || !replyContent.value) return
  modalLoading.value = true
  try {
    await $fetch(`${apiBase}/api/admin/testimonials/${activeTestimonial.value.id}/reply`, {
      method: 'POST',
      body: { content: replyContent.value },
      headers: authHeaders(),
    })
    showReplyModal.value = false
    await loadPage(meta.value.current_page)
  } catch { /* empty */ } finally {
    modalLoading.value = false
  }
}

async function deleteTestimonial(id: number) {
  if (!confirm('Supprimer ce témoignage ?')) return
  try {
    await $fetch(`${apiBase}/api/admin/testimonials/${id}`, {
      method: 'DELETE',
      headers: authHeaders(),
    })
    await loadPage(meta.value.current_page)
    await loadPendingCount()
  } catch { /* empty */ }
}

function statusLabel(status: string) {
  const map: Record<string, string> = { pending: 'En attente', approved: 'Approuvé', hidden: 'Masqué', rejected: 'Rejeté' }
  return map[status] || status
}

function statusClass(status: string) {
  const map: Record<string, string> = {
    pending: 'bg-amber-100 text-amber-700 dark:bg-amber-500/10 dark:text-amber-400',
    approved: 'bg-emerald-100 text-emerald-700 dark:bg-emerald-500/10 dark:text-emerald-400',
    hidden: 'bg-slate-100 text-slate-700 dark:bg-slate-500/10 dark:text-slate-400',
    rejected: 'bg-red-100 text-red-700 dark:bg-red-500/10 dark:text-red-400',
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
