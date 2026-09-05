<template>
  <div class="min-h-screen bg-[#0f172a] text-slate-300 font-sans selection:bg-blue-500/30">
    <!-- Top Navigation -->
    <nav class="sticky top-0 z-30 border-b border-slate-800 bg-[#0f172a]/80 backdrop-blur-xl">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex h-16 items-center justify-between">
          <div class="flex items-center gap-2">
            <div class="p-2 bg-blue-500/10 rounded-lg border border-blue-500/20">
              <MessageSquareIcon class="w-5 h-5 text-blue-400" />
            </div>
            <span class="text-lg font-bold text-white tracking-tight">Testimonial Moderation Center</span>
          </div>
          <button class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-500 transition-all shadow-lg shadow-blue-500/20 flex items-center gap-2 font-medium text-sm">
            <DownloadIcon class="w-4 h-4" />
            <span>Export Report</span>
          </button>
        </div>
      </div>
    </nav>

    <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 space-y-8">
      <!-- Header Info -->
      <div class="mb-2">
        <p class="text-slate-400 text-sm">Review and manage freight forwarder testimonials across the TransitTrack platform.</p>
      </div>

      <!-- KPI Grid -->
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800 relative overflow-hidden">
          <div class="text-xs font-bold text-slate-500 uppercase tracking-wider mb-2">Total Reviews</div>
          <div class="text-3xl font-bold text-white mb-1">1,284</div>
          <div class="text-xs text-emerald-400 flex items-center gap-1">
            <TrendingUpIcon class="w-3 h-3" />
            +12%
          </div>
        </div>

        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800 relative overflow-hidden">
          <div class="flex justify-between items-start">
            <div>
              <div class="text-xs font-bold text-slate-500 uppercase tracking-wider mb-2">Pending Approval</div>
              <div class="text-3xl font-bold text-blue-400 mb-1">42</div>
            </div>
            <span class="px-2 py-1 bg-blue-600 text-white text-[10px] font-bold uppercase rounded">Action Needed</span>
          </div>
        </div>

        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800 relative overflow-hidden">
          <div class="text-xs font-bold text-slate-500 uppercase tracking-wider mb-2">Avg. Platform Rating</div>
          <div class="flex items-baseline gap-2 mb-1">
            <div class="text-3xl font-bold text-white">4.8</div>
            <div class="flex text-amber-400 text-sm">
              <StarIcon class="w-4 h-4 fill-amber-400" />
              <StarIcon class="w-4 h-4 fill-amber-400" />
              <StarIcon class="w-4 h-4 fill-amber-400" />
              <StarIcon class="w-4 h-4 fill-amber-400" />
              <StarIcon class="w-4 h-4 text-slate-600" />
            </div>
          </div>
        </div>

        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800 relative overflow-hidden">
          <div class="flex justify-between items-start">
            <div>
              <div class="text-xs font-bold text-slate-500 uppercase tracking-wider mb-2">Flagged Reviews</div>
              <div class="text-3xl font-bold text-rose-500 mb-1">8</div>
            </div>
            <span class="text-[10px] text-slate-500 italic mt-1">Review required</span>
          </div>
        </div>
      </div>

      <!-- Search & Filters -->
      <div class="bg-[#1e293b] p-2 rounded-xl border border-slate-800 flex flex-col sm:flex-row items-center gap-2">
        <div class="relative flex-1 w-full">
          <SearchIcon class="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-500" />
          <input
            type="text"
            placeholder="Search by reviewer name..."
            class="w-full bg-[#0f172a] border border-slate-700 text-slate-200 pl-10 pr-4 py-2 rounded-lg focus:outline-none focus:border-blue-500 text-sm"
          />
        </div>
        <div class="flex items-center gap-2 w-full sm:w-auto overflow-x-auto pb-2 sm:pb-0">
          <div class="flex items-center gap-2 px-3 py-2 bg-[#0f172a] border border-slate-700 rounded-lg">
            <span class="text-xs text-slate-500">Tenant:</span>
            <span class="text-sm font-medium text-white">All Tenants</span>
            <ChevronDownIcon class="w-3 h-3 text-slate-500" />
          </div>
          <div class="flex items-center gap-2 px-3 py-2 bg-[#0f172a] border border-slate-700 rounded-lg">
            <span class="text-xs text-slate-500">Rating:</span>
            <span class="text-sm font-medium text-white">All Ratings</span>
            <ChevronDownIcon class="w-3 h-3 text-slate-500" />
          </div>
          <button class="px-3 py-2 text-slate-400 hover:text-white text-sm font-medium flex items-center gap-2">
            <FilterIcon class="w-3 h-3" /> Advanced Filters
          </button>
        </div>
      </div>

      <!-- Reviews List -->
      <div class="bg-[#1e293b] border border-slate-800 rounded-xl overflow-hidden shadow-xl shadow-black/20">
        <div class="grid grid-cols-12 px-6 py-4 bg-slate-800/30 border-b border-slate-700/50 text-[10px] font-bold text-slate-500 uppercase tracking-wider">
          <div class="col-span-3">Reviewer</div>
          <div class="col-span-2">Tenant Context</div>
          <div class="col-span-2">Rating</div>
          <div class="col-span-3">Testimonial</div>
          <div class="col-span-2 text-right">Actions</div>
        </div>

        <div class="divide-y divide-slate-700/50">
          <div v-for="review in reviews" :key="review.id" class="grid grid-cols-12 px-6 py-4 items-center hover:bg-slate-800/30 transition-colors group">
            <!-- Reviewer -->
            <div class="col-span-3 flex items-center gap-3">
              <img :src="review.avatar" class="w-10 h-10 rounded-full bg-slate-700 object-cover" />
              <div>
                <div class="font-bold text-white text-sm">{{ review.name }}</div>
                <div class="text-xs text-slate-500">{{ review.time }}</div>
              </div>
            </div>

            <!-- Context -->
            <div class="col-span-2">
              <span class="px-2 py-1 bg-blue-500/10 text-blue-400 text-[10px] font-bold rounded border border-blue-500/20">
                {{ review.tenant }}
              </span>
            </div>

            <!-- Rating -->
            <div class="col-span-2 flex text-amber-400 text-xs">
              <StarIcon v-for="i in 5" :key="i" class="w-3 h-3" :class="i <= review.rating ? 'fill-amber-400' : 'text-slate-600'" />
            </div>

            <!-- Testimonial -->
            <div class="col-span-3">
              <p class="text-sm text-slate-300 line-clamp-2" :class="{'text-rose-400': review.flagged}">"{{ review.text }}"</p>
            </div>

            <!-- Actions -->
            <div class="col-span-2 flex justify-end gap-2">
              <template v-if="review.status === 'pending'">
                <button class="px-3 py-1.5 bg-emerald-600 hover:bg-emerald-500 text-white text-xs font-bold rounded-lg flex items-center gap-1 shadow-lg shadow-emerald-500/20">
                  <CheckCircleIcon class="w-3 h-3" /> Approve
                </button>
              </template>
              <template v-else-if="review.status === 'approved'">
                <div class="px-3 py-1.5 bg-emerald-500/10 text-emerald-400 border border-emerald-500/20 text-[10px] font-bold rounded-lg flex items-center gap-1">
                  <CheckIcon class="w-3 h-3" /> Live on Home
                </div>
              </template>
              <template v-else-if="review.status === 'flagged'">
                <button class="px-3 py-1.5 bg-blue-600 hover:bg-blue-500 text-white text-xs font-bold rounded-lg flex items-center gap-1 shadow-lg shadow-blue-500/20">
                  <ReplyIcon class="w-3 h-3" /> Respond Now
                </button>
                <button class="p-1.5 bg-rose-600 hover:bg-rose-500 text-white rounded-lg shadow-lg shadow-rose-500/20">
                  <BanIcon class="w-3 h-3" />
                </button>
              </template>

              <div class="flex gap-1 ml-2">
                <button class="p-1.5 bg-[#0f172a] text-slate-400 hover:text-white rounded-lg border border-slate-700">
                  <CornerUpLeftIcon class="w-3 h-3" />
                </button>
                <button class="p-1.5 bg-[#0f172a] text-slate-400 hover:text-white rounded-lg border border-slate-700">
                  <EyeOffIcon class="w-3 h-3" />
                </button>
              </div>
            </div>
          </div>
        </div>

        <!-- Pagination -->
        <div class="border-t border-slate-700/50 px-6 py-4 flex items-center justify-between text-xs text-slate-500">
          <span>Showing 1 to 4 of 42 results</span>
          <div class="flex items-center gap-1">
            <button class="p-2 hover:bg-slate-800 rounded disabled:opacity-50" disabled><ChevronLeftIcon class="w-3 h-3" /></button>
            <button class="w-7 h-7 flex items-center justify-center bg-blue-600 text-white rounded font-bold shadow-lg shadow-blue-500/20">1</button>
            <button class="w-7 h-7 flex items-center justify-center hover:bg-slate-800 rounded transition-colors">2</button>
            <button class="w-7 h-7 flex items-center justify-center hover:bg-slate-800 rounded transition-colors">3</button>
            <button class="p-2 hover:bg-slate-800 rounded"><ChevronRightIcon class="w-3 h-3" /></button>
          </div>
        </div>
      </div>
    </main>
  </div>
</template>

<script setup lang="ts">
import {
  MessageSquareIcon, DownloadIcon, TrendingUpIcon, StarIcon, SearchIcon,
  ChevronDownIcon, FilterIcon, CheckCircleIcon, ReplyIcon, BanIcon,
  CornerUpLeftIcon, EyeOffIcon, ChevronLeftIcon, ChevronRightIcon, CheckIcon
} from 'lucide-vue-next'

definePageMeta({ layout: 'admin' })

const reviews = [
  {
    id: 1,
    name: 'James Wilson',
    avatar: 'https://i.pravatar.cc/150?u=james',
    time: '2 hours ago',
    tenant: 'Global Logistics Inc.',
    rating: 5,
    text: "Their tracking system is miles ahead of the competition. We've managed to reduce customer...",
    status: 'pending',
    flagged: false
  },
  {
    id: 2,
    name: 'Sarah Chen',
    avatar: 'https://i.pravatar.cc/150?u=sarah',
    time: 'Yesterday',
    tenant: 'Oceanic Freight Ltd.',
    rating: 4,
    text: "Integrations were a bit rocky at first, but the support team at TransitTrack helped Oceanic resolve it withi...",
    status: 'approved',
    flagged: false
  },
  {
    id: 3,
    name: 'Mark Reynolds',
    avatar: 'https://i.pravatar.cc/150?u=mark',
    time: '3 days ago',
    tenant: 'RapidShip Cargo',
    rating: 2,
    text: "Extremely frustrated with the billing module. It keeps duplicating invoices for our high-volume...",
    status: 'flagged',
    flagged: true
  },
  {
    id: 4,
    name: 'Elena Gomez',
    avatar: 'https://i.pravatar.cc/150?u=elena',
    time: '4 days ago',
    tenant: 'SkyGate Airways',
    rating: 5,
    text: "TransitTrack has revolutionized our air freight management. The UI is incredibly intuitive and our...",
    status: 'pending',
    flagged: false
  }
]
</script>
