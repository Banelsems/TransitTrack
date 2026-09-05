<template>
  <div class="min-h-screen bg-[#0f172a] text-slate-300 font-sans selection:bg-blue-500/30">
    <!-- Top Navigation -->
    <nav class="sticky top-0 z-30 border-b border-slate-800 bg-[#0f172a]/80 backdrop-blur-xl">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex h-16 items-center justify-between">
          <div class="flex items-center gap-2">
            <div class="p-2 bg-blue-500/10 rounded-lg border border-blue-500/20">
              <TruckIcon class="w-5 h-5 text-blue-400" />
            </div>
            <span class="text-lg font-bold text-white tracking-tight">Tenant Management</span>
          </div>
          <div class="flex items-center gap-4">
            <div class="relative w-64 hidden sm:block">
              <SearchIcon class="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-500" />
              <input
                type="text"
                placeholder="Search tenants or slugs..."
                class="w-full bg-[#1e293b] border border-slate-700 text-slate-200 pl-10 pr-4 py-1.5 rounded-lg focus:outline-none focus:border-blue-500 text-sm"
              />
            </div>
            <button class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-500 transition-all shadow-lg shadow-blue-500/20 flex items-center gap-2 font-medium text-sm">
              <PlusIcon class="w-4 h-4" />
              <span>Create New Tenant</span>
            </button>
          </div>
        </div>
      </div>
    </nav>

    <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 space-y-8">
      <!-- Header Info -->
      <div class="mb-2">
        <p class="text-slate-400 text-sm">Managing 124 international freight forwarder instances</p>
      </div>

      <!-- KPI Grid -->
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800 relative overflow-hidden">
          <div class="flex justify-between items-start mb-4">
            <div class="text-xs font-bold text-slate-500 uppercase tracking-wider">Total Tenants</div>
            <UsersIcon class="w-5 h-5 text-blue-400" />
          </div>
          <div class="text-3xl font-bold text-white mb-1">124</div>
          <div class="text-xs text-emerald-400 flex items-center gap-1">
            <TrendingUpIcon class="w-3 h-3" />
            +12% from last month
          </div>
        </div>

        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800 relative overflow-hidden">
          <div class="flex justify-between items-start mb-4">
            <div class="text-xs font-bold text-slate-500 uppercase tracking-wider">Active Instances</div>
            <SignalIcon class="w-5 h-5 text-emerald-400" />
          </div>
          <div class="text-3xl font-bold text-white mb-1">118</div>
          <div class="text-xs text-slate-400">95.1% operational rate</div>
        </div>

        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800 relative overflow-hidden">
          <div class="flex justify-between items-start mb-4">
            <div class="text-xs font-bold text-slate-500 uppercase tracking-wider">Storage Usage</div>
            <DatabaseIcon class="w-5 h-5 text-amber-400" />
          </div>
          <div class="text-3xl font-bold text-white mb-2">4.2 TB</div>
          <div class="h-1.5 w-full bg-slate-700 rounded-full overflow-hidden">
            <div class="h-full bg-blue-500 w-[65%] rounded-full"></div>
          </div>
        </div>

        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800 relative overflow-hidden">
          <div class="flex justify-between items-start mb-4">
            <div class="text-xs font-bold text-slate-500 uppercase tracking-wider">Monthly Revenue</div>
            <DollarSignIcon class="w-5 h-5 text-emerald-400" />
          </div>
          <div class="text-3xl font-bold text-white mb-1">$84,200</div>
          <div class="text-xs text-slate-400">Estimated MRR (USD)</div>
        </div>
      </div>

      <!-- Filters -->
      <div class="flex items-center gap-2 overflow-x-auto pb-2 scrollbar-hide">
        <button class="px-4 py-1.5 bg-blue-600 text-white rounded-full text-xs font-bold whitespace-nowrap">All Tenants</button>
        <button class="px-4 py-1.5 bg-[#1e293b] border border-slate-700 text-slate-400 hover:text-white rounded-full text-xs font-bold whitespace-nowrap transition-colors">Enterprise Only</button>
        <button class="px-4 py-1.5 bg-[#1e293b] border border-slate-700 text-slate-400 hover:text-white rounded-full text-xs font-bold whitespace-nowrap transition-colors">Trial/Demo</button>
        <button class="px-4 py-1.5 bg-[#1e293b] border border-slate-700 text-slate-400 hover:text-white rounded-full text-xs font-bold whitespace-nowrap transition-colors">Suspended</button>

        <div class="ml-auto flex gap-2">
          <button class="p-2 text-slate-400 hover:text-white transition-colors"><FilterIcon class="w-4 h-4" /></button>
          <button class="p-2 text-slate-400 hover:text-white transition-colors"><DownloadIcon class="w-4 h-4" /></button>
        </div>
      </div>

      <!-- Tenants Table -->
      <div class="bg-[#1e293b] border border-slate-800 rounded-xl overflow-hidden shadow-xl shadow-black/20">
        <div class="overflow-x-auto">
          <table class="w-full text-left">
            <thead>
              <tr class="bg-slate-800/30 text-slate-500 text-[10px] font-bold uppercase tracking-wider border-b border-slate-700/50">
                <th class="px-6 py-4">Tenant Name</th>
                <th class="px-6 py-4">Slug</th>
                <th class="px-6 py-4">Subscription Plan</th>
                <th class="px-6 py-4">Status</th>
                <th class="px-6 py-4">Join Date</th>
                <th class="px-6 py-4 text-right">Actions</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-slate-700/50 text-sm">
              <tr v-for="tenant in tenants" :key="tenant.id" class="group hover:bg-slate-800/30 transition-colors">
                <td class="px-6 py-4">
                  <div class="flex items-center gap-3">
                    <div class="w-8 h-8 rounded bg-slate-800 flex items-center justify-center text-xs font-bold" :class="tenant.color">
                      {{ tenant.initials }}
                    </div>
                    <div class="font-bold text-white">{{ tenant.name }}</div>
                  </div>
                </td>
                <td class="px-6 py-4">
                  <span class="bg-slate-800 text-blue-400 px-2 py-1 rounded text-xs font-mono border border-slate-700/50">
                    {{ tenant.slug }}
                  </span>
                </td>
                <td class="px-6 py-4">
                  <span class="px-2 py-1 rounded text-[10px] font-bold uppercase tracking-wider border" :class="planClass(tenant.plan)">
                    {{ tenant.plan }}
                  </span>
                </td>
                <td class="px-6 py-4">
                  <div class="flex items-center gap-2">
                    <div class="w-2 h-2 rounded-full" :class="statusDotClass(tenant.status)"></div>
                    <span class="text-slate-300">{{ tenant.status }}</span>
                  </div>
                </td>
                <td class="px-6 py-4 text-slate-400">
                  {{ tenant.joinDate }}
                </td>
                <td class="px-6 py-4 text-right">
                  <button class="p-2 text-slate-500 hover:text-white opacity-0 group-hover:opacity-100 transition-all">
                    <MoreHorizontalIcon class="w-4 h-4" />
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>

        <!-- Pagination -->
        <div class="border-t border-slate-700/50 px-6 py-4 flex items-center justify-between text-xs text-slate-500">
          <span>Showing <span class="text-white font-bold">1</span> to <span class="text-white font-bold">10</span> of <span class="text-white font-bold">124</span> tenants</span>
          <div class="flex items-center gap-1">
            <button class="p-2 hover:bg-slate-800 rounded disabled:opacity-50" disabled><ChevronLeftIcon class="w-3 h-3" /></button>
            <button class="w-7 h-7 flex items-center justify-center bg-blue-600 text-white rounded font-bold shadow-lg shadow-blue-500/20">1</button>
            <button class="w-7 h-7 flex items-center justify-center hover:bg-slate-800 rounded transition-colors">2</button>
            <button class="w-7 h-7 flex items-center justify-center hover:bg-slate-800 rounded transition-colors">3</button>
            <span class="px-1">...</span>
            <button class="w-7 h-7 flex items-center justify-center hover:bg-slate-800 rounded transition-colors">13</button>
            <button class="p-2 hover:bg-slate-800 rounded"><ChevronRightIcon class="w-3 h-3" /></button>
          </div>
        </div>
      </div>
    </main>
  </div>
</template>

<script setup lang="ts">
import {
  TruckIcon, SearchIcon, PlusIcon, UsersIcon, TrendingUpIcon, SignalIcon,
  DatabaseIcon, DollarSignIcon, FilterIcon, DownloadIcon, MoreHorizontalIcon,
  ChevronLeftIcon, ChevronRightIcon
} from 'lucide-vue-next'

definePageMeta({ layout: 'admin' })

const tenants = [
  { id: 1, name: 'Global Logistics Co.', initials: 'GL', color: 'text-blue-400 bg-blue-500/10', slug: 'global-logs-main', plan: 'Enterprise', status: 'Active', joinDate: 'Jan 12, 2024' },
  { id: 2, name: 'Oceanic Freight Systems', initials: 'OF', color: 'text-amber-400 bg-amber-500/10', slug: 'oceanic-systems-v2', plan: 'Professional', status: 'Active', joinDate: 'Feb 05, 2024' },
  { id: 3, name: 'Trans-Continental Ltd', initials: 'TC', color: 'text-slate-400 bg-slate-500/10', slug: 't-continental-demo', plan: 'Trial', status: 'Demo', joinDate: 'Mar 10, 2024' },
  { id: 4, name: 'Apex Forwarding', initials: 'AF', color: 'text-rose-400 bg-rose-500/10', slug: 'apex-forward-susp', plan: 'Basic', status: 'Suspended', joinDate: 'Nov 22, 2023' },
  { id: 5, name: 'EuroLink Cargo', initials: 'EL', color: 'text-indigo-400 bg-indigo-500/10', slug: 'eurolink-cgo-intl', plan: 'Enterprise', status: 'Active', joinDate: 'Dec 15, 2023' },
]

const planClass = (plan: string) => {
  switch(plan) {
    case 'Enterprise': return 'bg-emerald-500/10 text-emerald-400 border-emerald-500/20'
    case 'Professional': return 'bg-blue-500/10 text-blue-400 border-blue-500/20'
    case 'Basic': return 'bg-slate-700 text-slate-400 border-slate-600'
    case 'Trial': return 'bg-slate-700 text-slate-300 border-slate-600'
    default: return 'bg-slate-700 text-slate-300'
  }
}

const statusDotClass = (status: string) => {
  switch(status) {
    case 'Active': return 'bg-emerald-500'
    case 'Demo': return 'bg-amber-500'
    case 'Suspended': return 'bg-rose-500'
    default: return 'bg-slate-500'
  }
}
</script>
