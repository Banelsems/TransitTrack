<template>
  <div class="min-h-screen bg-[#0f172a] text-slate-300 font-sans selection:bg-blue-500/30">
    <!-- Top Navigation -->
    <nav class="sticky top-0 z-30 border-b border-slate-800 bg-[#0f172a]/80 backdrop-blur-xl">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex h-16 items-center justify-between">
          <div class="flex items-center gap-2">
            <div class="p-2 bg-blue-600 rounded-lg">
              <TruckIcon class="w-5 h-5 text-white" />
            </div>
            <span class="text-lg font-bold text-white tracking-tight">Logistics Command Center</span>
          </div>

          <div class="flex items-center gap-4">
            <div class="relative w-96 hidden sm:block">
              <SearchIcon class="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-500" />
              <input
                type="text"
                placeholder="Search tracking ID, container, or client..."
                class="w-full bg-[#1e293b] border border-slate-700 text-slate-200 pl-10 pr-4 py-1.5 rounded-lg focus:outline-none focus:border-blue-500 text-sm"
              />
            </div>
            <button class="px-4 py-1.5 bg-[#1e293b] border border-slate-700 text-slate-300 rounded-lg hover:bg-slate-800 transition-colors flex items-center gap-2 text-sm">
              <FilterIcon class="w-3 h-3" />
              <span>Filters</span>
            </button>
            <div class="h-6 w-px bg-slate-700 mx-2"></div>
            <div class="flex items-center gap-2 px-3 py-1.5 bg-emerald-500/10 border border-emerald-500/20 rounded-full">
              <span class="relative flex h-2 w-2">
                <span class="animate-ping absolute inline-flex h-full w-full rounded-full bg-emerald-400 opacity-75"></span>
                <span class="relative inline-flex rounded-full h-2 w-2 bg-emerald-500"></span>
              </span>
              <span class="text-xs font-bold text-emerald-400 uppercase tracking-wide">System Operational</span>
            </div>
            <button class="relative p-2 text-slate-400 hover:text-white transition-colors">
              <BellIcon class="w-5 h-5" />
              <span class="absolute top-2 right-2.5 h-2 w-2 bg-blue-500 rounded-full border-2 border-[#0f172a]"></span>
            </button>
          </div>
        </div>
      </div>
    </nav>

    <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 space-y-8">
      <!-- Header Actions -->
      <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 class="text-2xl font-bold text-white">Logistics Command Center</h1>
          <p class="text-slate-400 text-sm mt-1">Real-time oversight for Global Forwarding operations.</p>
        </div>
        <div class="flex gap-3">
          <button class="px-4 py-2 bg-[#1e293b] text-slate-300 border border-slate-700 rounded-lg hover:bg-slate-800 transition-colors flex items-center gap-2 text-sm font-medium">
            <QrCodeIcon class="w-4 h-4" />
            <span>Generate QR</span>
          </button>
          <button class="px-4 py-2 bg-[#1e293b] text-slate-300 border border-slate-700 rounded-lg hover:bg-slate-800 transition-colors flex items-center gap-2 text-sm font-medium">
            <DownloadIcon class="w-4 h-4" />
            <span>Export Report</span>
          </button>
          <button class="px-4 py-2 bg-blue-500 text-white rounded-lg hover:bg-blue-400 transition-all shadow-lg shadow-blue-500/20 flex items-center gap-2 font-bold text-sm">
            <PlusIcon class="w-4 h-4" />
            <span>Create Shipment</span>
          </button>
        </div>
      </div>

      <!-- KPI Grid -->
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
        <!-- Active Shipments -->
        <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-5 relative overflow-hidden group">
          <div class="flex justify-between items-start mb-4">
            <div class="p-2 bg-blue-500/10 rounded-lg border border-blue-500/20">
              <PackageIcon class="w-5 h-5 text-blue-400" />
            </div>
            <span class="text-xs font-bold text-emerald-400 flex items-center gap-1">
              <TrendingUpIcon class="w-3 h-3" /> +12.5%
            </span>
          </div>
          <div class="text-xs font-bold text-slate-500 uppercase tracking-wider mb-1">Active Shipments</div>
          <div class="text-3xl font-bold text-white">{{ loading ? '—' : Number(summary.shipments?.total || 0).toLocaleString() }}</div>
          <div class="mt-4 flex gap-1 items-end h-8">
            <div class="w-1/4 bg-blue-900/40 h-[40%] rounded-t-sm"></div>
            <div class="w-1/4 bg-blue-800/60 h-[60%] rounded-t-sm"></div>
            <div class="w-1/4 bg-blue-600/80 h-[45%] rounded-t-sm"></div>
            <div class="w-1/4 bg-blue-500 h-[80%] rounded-t-sm"></div>
          </div>
        </div>

        <!-- Revenue -->
        <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-5 relative overflow-hidden group">
          <div class="flex justify-between items-start mb-4">
            <div class="p-2 bg-emerald-500/10 rounded-lg border border-emerald-500/20">
              <DollarSignIcon class="w-5 h-5 text-emerald-400" />
            </div>
            <span class="text-xs font-bold text-emerald-400 flex items-center gap-1">
              <TrendingUpIcon class="w-3 h-3" /> +8.2%
            </span>
          </div>
          <div class="text-xs font-bold text-slate-500 uppercase tracking-wider mb-1">Revenue (MTD)</div>
          <div class="text-3xl font-bold text-white">{{ loading ? '—' : formatCurrency(Number(summary.packages?.total_revenue || 0)) }}</div>
          <div class="mt-4 flex gap-1 items-end h-8">
            <div class="w-1/4 bg-emerald-900/40 h-[30%] rounded-t-sm"></div>
            <div class="w-1/4 bg-emerald-800/60 h-[40%] rounded-t-sm"></div>
            <div class="w-1/4 bg-emerald-600/80 h-[65%] rounded-t-sm"></div>
            <div class="w-1/4 bg-emerald-500 h-[50%] rounded-t-sm"></div>
          </div>
        </div>

        <!-- Delayed Alerts -->
        <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-5 relative overflow-hidden group">
          <div class="flex justify-between items-start mb-4">
            <div class="p-2 bg-amber-500/10 rounded-lg border border-amber-500/20">
              <AlertTriangleIcon class="w-5 h-5 text-amber-400" />
            </div>
            <span class="text-xs font-bold text-rose-400 flex items-center gap-1">
              <TrendingUpIcon class="w-3 h-3" /> +4%
            </span>
          </div>
          <div class="text-xs font-bold text-slate-500 uppercase tracking-wider mb-1">Delayed Alerts</div>
          <div class="text-3xl font-bold text-white">{{ loading ? '—' : Number(summary.shipments?.cancelled || 0) }}</div>
          <div class="mt-4 flex gap-1 items-end h-8">
            <div class="w-1/4 bg-amber-900/40 h-[20%] rounded-t-sm"></div>
            <div class="w-1/4 bg-amber-700/60 h-[50%] rounded-t-sm"></div>
            <div class="w-1/4 bg-amber-600/80 h-[30%] rounded-t-sm"></div>
            <div class="w-1/4 bg-amber-500 h-[40%] rounded-t-sm"></div>
          </div>
        </div>

        <!-- Avg Transit Time -->
        <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-5 relative overflow-hidden group">
          <div class="flex justify-between items-start mb-4">
            <div class="p-2 bg-indigo-500/10 rounded-lg border border-indigo-500/20">
              <ClockIcon class="w-5 h-5 text-indigo-400" />
            </div>
            <span class="text-xs font-bold text-emerald-400 flex items-center gap-1">
              <TrendingDownIcon class="w-3 h-3" /> -2.1%
            </span>
          </div>
          <div class="text-xs font-bold text-slate-500 uppercase tracking-wider mb-1">Packages Total</div>
          <div class="text-3xl font-bold text-white">{{ loading ? '—' : Number(summary.packages?.total || 0).toLocaleString() }}</div>
          <div class="mt-4 flex gap-1 items-end h-8">
            <div class="w-1/4 bg-indigo-900/40 h-[40%] rounded-t-sm"></div>
            <div class="w-1/4 bg-indigo-800/60 h-[35%] rounded-t-sm"></div>
            <div class="w-1/4 bg-indigo-600/80 h-[30%] rounded-t-sm"></div>
            <div class="w-1/4 bg-indigo-500 h-[25%] rounded-t-sm"></div>
          </div>
        </div>
      </div>

      <!-- Content Row -->
      <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
        <!-- Status Distribution -->
        <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-6 relative">
          <div class="flex justify-between items-center mb-6">
            <h3 class="font-bold text-white">Status Distribution</h3>
            <button class="text-slate-500 hover:text-white"><MoreHorizontalIcon class="w-5 h-5" /></button>
          </div>

          <div class="flex justify-center mb-8 relative">
             <!-- Donut Chart Mock -->
             <div class="w-48 h-48 rounded-full border-[16px] border-[#0f172a] relative flex items-center justify-center">
                <div class="absolute inset-0 rounded-full border-[16px] border-blue-500" style="clip-path: polygon(0 0, 100% 0, 100% 100%, 0 100%); transform: rotate(-45deg);"></div>
                <div class="absolute inset-0 rounded-full border-[16px] border-emerald-500" style="clip-path: polygon(0 0, 50% 0, 50% 50%, 0 50%); transform: rotate(135deg);"></div>
                <div class="absolute inset-0 rounded-full border-[16px] border-amber-500" style="clip-path: polygon(0 0, 30% 0, 30% 30%, 0 30%); transform: rotate(200deg);"></div>

                <div class="text-center z-10">
                  <div class="text-3xl font-bold text-white">92%</div>
                  <div class="text-[10px] font-bold text-slate-500 uppercase tracking-wider">On-Time</div>
                </div>
             </div>
          </div>

          <div class="space-y-3">
            <div class="flex items-center justify-between text-sm">
              <div class="flex items-center gap-2">
                <div class="w-3 h-3 rounded-full bg-blue-500"></div>
                <span class="text-slate-300">In Transit</span>
              </div>
              <span class="font-bold text-white">{{ Number(summary.shipments?.in_transit || 0) }}</span>
            </div>
            <div class="flex items-center justify-between text-sm">
              <div class="flex items-center gap-2">
                <div class="w-3 h-3 rounded-full bg-emerald-500"></div>
                <span class="text-slate-300">Delivered</span>
              </div>
              <span class="font-bold text-white">{{ Number(summary.shipments?.delivered || 0) }}</span>
            </div>
            <div class="flex items-center justify-between text-sm">
              <div class="flex items-center gap-2">
                <div class="w-3 h-3 rounded-full bg-amber-500"></div>
                <span class="text-slate-300">Arrived</span>
              </div>
              <span class="font-bold text-white">{{ Number(summary.shipments?.arrived || 0) }}</span>
            </div>
            <div class="flex items-center justify-between text-sm">
              <div class="flex items-center gap-2">
                <div class="w-3 h-3 rounded-full bg-rose-500"></div>
                <span class="text-slate-300">Cancelled</span>
              </div>
              <span class="font-bold text-white">{{ Number(summary.shipments?.cancelled || 0) }}</span>
            </div>
          </div>
        </div>

        <!-- Global Map -->
        <div class="lg:col-span-2 bg-[#1e293b] border border-slate-800 rounded-xl overflow-hidden relative group">
          <div class="absolute top-4 left-4 z-10 flex items-center gap-4">
            <h3 class="font-bold text-white">Global Logistics Hubs</h3>
            <span class="px-2 py-0.5 bg-blue-600 text-white text-[10px] font-bold uppercase tracking-wider rounded">Live</span>
          </div>

          <div class="absolute top-4 right-4 z-10 flex bg-[#0f172a] rounded-lg border border-slate-700 p-1">
            <button class="px-3 py-1 text-xs font-medium text-slate-400 hover:text-white transition-colors">Air</button>
            <button class="px-3 py-1 text-xs font-bold text-white bg-blue-600 rounded shadow-lg">Sea</button>
            <button class="px-3 py-1 text-xs font-medium text-slate-400 hover:text-white transition-colors">Road</button>
          </div>

          <img
            src="https://api.mapbox.com/styles/v1/mapbox/dark-v10/static/100,20,1.5,0/800x500?access_token=pk.eyJ1IjoiYmFuZWxzZW1zIiwiYSI6ImNrbjZ5b3Z5bzAxbjIydm81b3Z5b3Z5bzAifQ.1"
            class="w-full h-full object-cover opacity-50 group-hover:opacity-70 transition-opacity"
          />

          <!-- Map Markers -->
          <div class="absolute top-1/2 left-1/2 -translate-x-24 -translate-y-12">
            <div class="relative">
              <div class="h-3 w-3 bg-blue-500 rounded-full animate-ping absolute"></div>
              <div class="h-3 w-3 bg-blue-500 rounded-full border-2 border-white relative shadow-xl"></div>

              <!-- Tooltip -->
              <div class="absolute bottom-6 left-1/2 -translate-x-1/2 bg-[#0f172a]/90 backdrop-blur border border-slate-700 px-3 py-2 rounded-lg w-32 shadow-xl">
                <div class="text-[10px] font-bold text-blue-400 uppercase tracking-wider mb-0.5">SGP Port</div>
                <div class="text-xs font-bold text-white">14 Ships Docked</div>
              </div>
            </div>
          </div>

          <div class="absolute bottom-24 right-32">
            <div class="relative">
              <div class="h-3 w-3 bg-amber-500 rounded-full animate-ping absolute"></div>
              <div class="h-3 w-3 bg-amber-500 rounded-full border-2 border-white relative shadow-xl"></div>

              <!-- Tooltip -->
              <div class="absolute bottom-6 left-1/2 -translate-x-1/2 bg-[#0f172a]/90 backdrop-blur border border-slate-700 px-3 py-2 rounded-lg w-32 shadow-xl">
                <div class="text-[10px] font-bold text-amber-400 uppercase tracking-wider mb-0.5">LAX Hub</div>
                <div class="text-xs font-bold text-white">Storm Warning</div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </main>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import {
  TruckIcon, SearchIcon, FilterIcon, BellIcon, QrCodeIcon, DownloadIcon, PlusIcon,
  PackageIcon, TrendingUpIcon, DollarSignIcon, AlertTriangleIcon, ClockIcon, TrendingDownIcon,
  MoreHorizontalIcon
} from 'lucide-vue-next'

definePageMeta({ layout: 'admin' })

const { system } = useAdminApi()

const loading = ref(true)
const summary = ref<any>({
  shipments: { total: 0, in_transit: 0, arrived: 0, delivered: 0, cancelled: 0 },
  packages: { total: 0, in_transit: 0, delivered: 0, total_revenue: 0 },
  transport_distribution: [],
  recent_events: [],
})

onMounted(async () => {
  try {
    summary.value = await system.commandCenterSummary()
  } catch (e) {
    console.error('Failed to load command center summary', e)
  } finally {
    loading.value = false
  }
})

function formatCurrency(val: number) {
  if (val >= 1000) return `$${(val / 1000).toFixed(1)}k`
  return `$${val}`
}
</script>
