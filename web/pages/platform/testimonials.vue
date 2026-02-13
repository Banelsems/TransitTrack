<template>
  <div class="py-24 relative overflow-hidden">
    <div class="absolute top-0 right-0 w-96 h-96 bg-indigo-500/10 rounded-full blur-3xl -z-10" />

    <div class="container">
      <!-- Header + Stats -->
      <div class="text-center max-w-3xl mx-auto mb-16">
        <h1 class="text-4xl font-bold text-white mb-6">Ce que disent nos clients</h1>
        <p class="text-xl text-slate-400 mb-8">Découvrez les témoignages de transitaires qui utilisent TransitTrack au quotidien.</p>

        <!-- Stats -->
        <div v-if="stats" class="flex items-center justify-center gap-8 flex-wrap">
          <div class="text-center">
            <div class="text-3xl font-bold text-white">{{ stats.total }}</div>
            <div class="text-sm text-slate-400">Avis</div>
          </div>
          <div class="text-center">
            <div class="text-3xl font-bold text-amber-400 flex items-center gap-1 justify-center">
              {{ stats.averageRating }}
              <StarIcon class="h-6 w-6 fill-amber-400" />
            </div>
            <div class="text-sm text-slate-400">Note moyenne</div>
          </div>
          <div class="text-center">
            <div class="text-3xl font-bold text-emerald-400">98%</div>
            <div class="text-sm text-slate-400">Recommandent</div>
          </div>
        </div>
      </div>

      <!-- Filters -->
      <div class="flex items-center justify-between flex-wrap gap-4 mb-8 max-w-4xl mx-auto">
        <div class="flex items-center gap-2">
          <button
            v-for="r in [0, 5, 4, 3]"
            :key="r"
            @click="filterRating = r"
            class="rounded-full px-3 py-1.5 text-sm font-medium transition-colors"
            :class="filterRating === r ? 'bg-indigo-600 text-white' : 'bg-white/5 text-slate-400 hover:bg-white/10'"
          >
            <span v-if="r === 0">Tous</span>
            <span v-else class="flex items-center gap-1">{{ r }} <StarIcon class="h-3.5 w-3.5 fill-current" /></span>
          </button>
        </div>
        <select v-model="sortBy" class="rounded-lg border border-white/10 bg-white/5 px-3 py-1.5 text-sm text-white focus:outline-none focus:border-indigo-500">
          <option value="recent">Plus récents</option>
          <option value="rating">Meilleure note</option>
          <option value="helpful">Plus utiles</option>
        </select>
      </div>

      <!-- Testimonials Grid -->
      <div class="max-w-4xl mx-auto space-y-6">
        <div
          v-for="testimonial in testimonials"
          :key="testimonial.id"
          class="rounded-2xl border border-white/10 bg-slate-900/50 p-6 backdrop-blur-sm"
        >
          <div class="flex items-start justify-between mb-4">
            <div class="flex items-center gap-3">
              <div class="flex h-10 w-10 items-center justify-center rounded-full bg-indigo-500/20 text-indigo-400 font-bold text-sm">
                {{ testimonial.author_name?.charAt(0)?.toUpperCase() }}
              </div>
              <div>
                <div class="font-medium text-white">{{ testimonial.author_name }}</div>
                <div class="text-xs text-slate-400">
                  <span v-if="testimonial.author_role">{{ testimonial.author_role }}</span>
                  <span v-if="testimonial.author_role && testimonial.author_company"> · </span>
                  <span v-if="testimonial.author_company">{{ testimonial.author_company }}</span>
                </div>
              </div>
            </div>
            <div class="flex items-center gap-0.5">
              <StarIcon v-for="i in 5" :key="i" class="h-4 w-4" :class="i <= testimonial.rating ? 'text-amber-400 fill-amber-400' : 'text-slate-600'" />
            </div>
          </div>

          <p class="text-slate-300 text-sm leading-relaxed mb-4">{{ testimonial.content }}</p>

          <!-- Replies -->
          <div v-if="testimonial.replies?.length" class="mt-4 space-y-3">
            <div
              v-for="reply in testimonial.replies"
              :key="reply.id"
              class="ml-6 rounded-lg border-l-2 border-indigo-500/50 bg-white/5 p-3"
            >
              <div class="text-xs text-indigo-400 font-medium mb-1">
                {{ reply.is_admin_reply ? 'Réponse de l\'équipe TransitTrack' : reply.user?.full_name || 'Utilisateur' }}
              </div>
              <p class="text-sm text-slate-300">{{ reply.content }}</p>
            </div>
          </div>

          <!-- Footer -->
          <div class="flex items-center justify-between mt-4 pt-4 border-t border-white/5">
            <div class="text-xs text-slate-500">
              {{ formatDate(testimonial.created_at) }}
            </div>
            <button @click="react(testimonial.id)" class="flex items-center gap-1.5 text-xs text-slate-400 hover:text-indigo-400 transition-colors">
              <ThumbsUpIcon class="h-3.5 w-3.5" />
              Utile
            </button>
          </div>
        </div>

        <!-- Loading more -->
        <div v-if="loadingMore" class="text-center py-8 text-slate-400">Chargement...</div>

        <!-- Load more trigger -->
        <div v-if="hasMore && !loadingMore" ref="loadMoreTrigger" class="h-1" />

        <!-- Empty state -->
        <div v-if="!loading && !testimonials.length" class="text-center py-16 text-slate-400">
          Aucun témoignage pour le moment.
        </div>
      </div>

      <!-- Submit Testimonial Section -->
      <div class="mt-24 max-w-2xl mx-auto">
        <div class="rounded-2xl border border-white/10 bg-slate-900/50 p-8 backdrop-blur-sm">
          <h2 class="text-2xl font-bold text-white mb-2">Partagez votre expérience</h2>
          <p class="text-sm text-slate-400 mb-6">Votre avis aide d'autres transitaires à faire le bon choix.</p>

          <div v-if="submitted" class="text-center py-8">
            <CheckCircleIcon class="mx-auto h-12 w-12 text-emerald-400 mb-4" />
            <p class="text-white font-medium">Merci pour votre témoignage !</p>
            <p class="text-sm text-slate-400 mt-1">Il sera publié après modération.</p>
          </div>

          <form v-else @submit.prevent="submitForm" class="space-y-4">
            <div class="grid sm:grid-cols-2 gap-4">
              <div>
                <label class="block text-sm font-medium text-slate-300 mb-1">Nom complet *</label>
                <input v-model="newTestimonial.author_name" type="text" required class="w-full rounded-lg border border-white/10 bg-white/5 px-4 py-2.5 text-white placeholder-slate-500 focus:border-indigo-500 focus:outline-none" placeholder="Votre nom" />
              </div>
              <div>
                <label class="block text-sm font-medium text-slate-300 mb-1">Email</label>
                <input v-model="newTestimonial.author_email" type="email" class="w-full rounded-lg border border-white/10 bg-white/5 px-4 py-2.5 text-white placeholder-slate-500 focus:border-indigo-500 focus:outline-none" placeholder="votre@email.com" />
              </div>
            </div>
            <div class="grid sm:grid-cols-2 gap-4">
              <div>
                <label class="block text-sm font-medium text-slate-300 mb-1">Entreprise</label>
                <input v-model="newTestimonial.author_company" type="text" class="w-full rounded-lg border border-white/10 bg-white/5 px-4 py-2.5 text-white placeholder-slate-500 focus:border-indigo-500 focus:outline-none" placeholder="Nom de votre entreprise" />
              </div>
              <div>
                <label class="block text-sm font-medium text-slate-300 mb-1">Poste</label>
                <input v-model="newTestimonial.author_role" type="text" class="w-full rounded-lg border border-white/10 bg-white/5 px-4 py-2.5 text-white placeholder-slate-500 focus:border-indigo-500 focus:outline-none" placeholder="Votre fonction" />
              </div>
            </div>

            <!-- Rating -->
            <div>
              <label class="block text-sm font-medium text-slate-300 mb-2">Note *</label>
              <div class="flex items-center gap-1">
                <button
                  v-for="i in 5"
                  :key="i"
                  type="button"
                  @click="newTestimonial.rating = i"
                  class="transition-transform hover:scale-110"
                >
                  <StarIcon class="h-7 w-7" :class="i <= newTestimonial.rating ? 'text-amber-400 fill-amber-400' : 'text-slate-600 hover:text-slate-400'" />
                </button>
              </div>
            </div>

            <div>
              <label class="block text-sm font-medium text-slate-300 mb-1">Votre témoignage *</label>
              <textarea v-model="newTestimonial.content" rows="4" required minlength="10" class="w-full rounded-lg border border-white/10 bg-white/5 px-4 py-2.5 text-white placeholder-slate-500 focus:border-indigo-500 focus:outline-none resize-none" placeholder="Décrivez votre expérience avec TransitTrack..." />
            </div>

            <div v-if="submitError" class="rounded-lg border border-red-500/20 bg-red-500/5 p-3 text-sm text-red-300">
              {{ submitError }}
            </div>

            <button type="submit" :disabled="submitting || !newTestimonial.author_name || !newTestimonial.content || !newTestimonial.rating" class="w-full rounded-xl bg-indigo-600 py-3 font-semibold text-white hover:bg-indigo-500 transition-colors disabled:opacity-40 disabled:cursor-not-allowed">
              {{ submitting ? 'Envoi...' : 'Envoyer mon témoignage' }}
            </button>
          </form>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, watch, onMounted, onUnmounted } from 'vue'
import { StarIcon, ThumbsUpIcon, CheckCircleIcon } from 'lucide-vue-next'

definePageMeta({
  layout: 'saas'
})

const { getTestimonials, getTestimonialStats, submitTestimonial, toggleReaction } = usePlatformApi()

const testimonials = ref<any[]>([])
const stats = ref<any>(null)
const loading = ref(true)
const loadingMore = ref(false)
const hasMore = ref(true)
const page = ref(1)
const filterRating = ref(0)
const sortBy = ref('recent')
const loadMoreTrigger = ref<HTMLElement | null>(null)
let observer: IntersectionObserver | null = null

const submitted = ref(false)
const submitting = ref(false)
const submitError = ref('')
const newTestimonial = ref({
  author_name: '',
  author_email: '',
  author_company: '',
  author_role: '',
  content: '',
  rating: 0,
})

async function loadTestimonials(reset = false) {
  if (reset) {
    page.value = 1
    testimonials.value = []
    hasMore.value = true
  }

  if (!hasMore.value) return

  const isFirst = page.value === 1
  if (isFirst) loading.value = true
  else loadingMore.value = true

  try {
    const result = await getTestimonials({
      page: page.value,
      limit: 10,
      rating: filterRating.value || undefined,
      sort: sortBy.value,
    })

    testimonials.value.push(...result.data)
    hasMore.value = result.meta.has_more
    page.value++
  } catch {
    // silent
  } finally {
    loading.value = false
    loadingMore.value = false
  }
}

watch([filterRating, sortBy], () => loadTestimonials(true))

async function react(id: number) {
  try {
    await toggleReaction(id, 'helpful')
  } catch {
    // silent
  }
}

async function submitForm() {
  submitting.value = true
  submitError.value = ''
  try {
    await submitTestimonial({
      author_name: newTestimonial.value.author_name,
      author_email: newTestimonial.value.author_email || undefined,
      author_company: newTestimonial.value.author_company || undefined,
      author_role: newTestimonial.value.author_role || undefined,
      content: newTestimonial.value.content,
      rating: newTestimonial.value.rating,
    })
    submitted.value = true
  } catch (e: any) {
    submitError.value = e?.data?.message || 'Erreur lors de l\'envoi.'
  } finally {
    submitting.value = false
  }
}

function formatDate(iso: string) {
  if (!iso) return ''
  return new Date(iso).toLocaleDateString('fr-FR', { year: 'numeric', month: 'long', day: 'numeric' })
}

onMounted(async () => {
  await Promise.all([loadTestimonials(), getTestimonialStats().then(s => stats.value = s).catch(() => {})])

  observer = new IntersectionObserver((entries) => {
    if (entries[0]?.isIntersecting && !loadingMore.value && hasMore.value) {
      loadTestimonials()
    }
  }, { threshold: 0.1 })

  if (loadMoreTrigger.value) observer.observe(loadMoreTrigger.value)
})

onUnmounted(() => {
  observer?.disconnect()
})
</script>
