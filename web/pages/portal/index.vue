<template>
  <div class="min-h-screen bg-[#0f172a] text-slate-300 font-sans selection:bg-blue-500/30">
    <!-- Top Navigation -->
    <nav class="sticky top-0 z-30 border-b border-slate-800 bg-[#0f172a]/80 backdrop-blur-xl">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex h-16 items-center justify-between">
          <div class="flex items-center gap-8">
            <div class="flex items-center gap-2">
              <div class="p-2 bg-blue-600 rounded-lg">
                <TruckIcon class="w-5 h-5 text-white" />
              </div>
              <span class="text-lg font-bold text-white tracking-tight">TransitTrack</span>
            </div>
            <!-- Search -->
            <div class="hidden md:block relative w-96">
              <SearchIcon class="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-500" />
              <input
                type="text"
                placeholder="Search tracking numbers, destinations..."
                class="w-full bg-[#1e293b] border border-slate-700 text-slate-200 pl-10 pr-4 py-2 rounded-lg focus:outline-none focus:border-blue-500 text-sm"
              />
            </div>
          </div>
          <div class="flex items-center gap-4">
            <button class="relative p-2 text-slate-400 hover:text-white transition-colors">
              <BellIcon class="w-5 h-5" />
              <span class="absolute top-2 right-2.5 h-2 w-2 bg-red-500 rounded-full border-2 border-[#0f172a]"></span>
            </button>
            <div class="flex items-center gap-3 pl-4 border-l border-slate-700">
              <div class="text-right hidden sm:block">
                <div class="text-sm font-bold text-white">Robert Techson</div>
                <div class="text-xs text-slate-500">Global Logistics Inc.</div>
              </div>
              <div class="h-9 w-9 rounded-full bg-blue-600 flex items-center justify-center text-white font-bold text-sm">RT</div>
            </div>
          </div>
        </div>
      </div>
    </nav>

    <div class="flex">
      <!-- Sidebar -->
      <aside class="w-64 hidden lg:block border-r border-slate-800 p-4 space-y-1 sticky top-16 h-[calc(100vh-4rem)]">
        <a href="#" class="flex items-center gap-3 px-3 py-2 bg-blue-600/10 text-blue-400 rounded-lg font-medium">
          <LayoutDashboardIcon class="w-5 h-5" />
          Dashboard
        </a>
        <a href="#" class="flex items-center gap-3 px-3 py-2 text-slate-400 hover:text-white hover:bg-slate-800 rounded-lg transition-colors">
          <PackageIcon class="w-5 h-5" />
          My Shipments
        </a>
        <a href="#" class="flex items-center gap-3 px-3 py-2 text-slate-400 hover:text-white hover:bg-slate-800 rounded-lg transition-colors">
          <ReceiptIcon class="w-5 h-5" />
          Billing & Invoices
        </a>
        <a href="#" class="flex items-center gap-3 px-3 py-2 text-slate-400 hover:text-white hover:bg-slate-800 rounded-lg transition-colors">
          <LifeBuoyIcon class="w-5 h-5" />
          Support Center
        </a>
        <a href="#" class="flex items-center gap-3 px-3 py-2 text-slate-400 hover:text-white hover:bg-slate-800 rounded-lg transition-colors">
          <SettingsIcon class="w-5 h-5" />
          Portal Settings
        </a>

        <div class="mt-auto pt-8">
          <div class="bg-[#1e293b] rounded-xl p-4 border border-slate-700">
            <h4 class="text-sm font-bold text-white mb-2">Need Help?</h4>
            <button class="w-full py-2 bg-blue-600 hover:bg-blue-500 text-white text-sm font-bold rounded-lg flex items-center justify-center gap-2 transition-colors">
              <HeadphonesIcon class="w-4 h-4" />
              Contact Support
            </button>
          </div>
        </div>
      </aside>

      <!-- Main Content -->
      <main class="flex-1 p-8 max-w-7xl mx-auto w-full">
        <!-- Header -->
        <div class="flex flex-col md:flex-row md:items-center justify-between gap-4 mb-8">
          <div>
            <h1 class="text-2xl font-bold text-white">Dashboard Overview</h1>
            <p class="text-slate-400 mt-1">Welcome back. You have 3 shipments arriving this week.</p>
          </div>
          <div class="flex gap-3">
            <button class="px-4 py-2 bg-[#1e293b] text-blue-400 border border-slate-700 rounded-lg hover:bg-slate-800 transition-colors flex items-center gap-2 font-medium">
              <TruckIcon class="w-4 h-4" />
              <span>Request Pickup</span>
            </button>
            <button class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-500 transition-all shadow-lg shadow-blue-500/20 flex items-center gap-2 font-bold">
              <PlusIcon class="w-4 h-4" />
              <span>New Shipment</span>
            </button>
          </div>
        </div>

        <!-- KPI Grid -->
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4 mb-8">
          <!-- Active Shipments -->
          <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-5 relative overflow-hidden group">
            <div class="flex justify-between items-start mb-4">
              <div class="p-2 bg-blue-600/10 rounded-lg border border-blue-500/20">
                <PackageIcon class="w-5 h-5 text-blue-400" />
              </div>
              <span class="px-2 py-1 bg-blue-500/10 text-blue-400 text-[10px] font-bold uppercase tracking-wider rounded border border-blue-500/20">Active</span>
            </div>
            <div class="text-3xl font-bold text-white mb-1">12</div>
            <div class="text-sm text-slate-400">Total Active Shipments</div>
          </div>

          <!-- Awaiting Customs -->
          <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-5 relative overflow-hidden group">
            <div class="flex justify-between items-start mb-4">
              <div class="p-2 bg-amber-500/10 rounded-lg border border-amber-500/20">
                <GavelIcon class="w-5 h-5 text-amber-400" />
              </div>
              <span class="px-2 py-1 bg-amber-500/10 text-amber-400 text-[10px] font-bold uppercase tracking-wider rounded border border-amber-500/20">Attention</span>
            </div>
            <div class="text-3xl font-bold text-white mb-1">03</div>
            <div class="text-sm text-slate-400">Awaiting Customs</div>
          </div>

          <!-- Delivered -->
          <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-5 relative overflow-hidden group">
            <div class="flex justify-between items-start mb-4">
              <div class="p-2 bg-emerald-500/10 rounded-lg border border-emerald-500/20">
                <CheckCircleIcon class="w-5 h-5 text-emerald-400" />
              </div>
              <span class="px-2 py-1 bg-emerald-500/10 text-emerald-400 text-[10px] font-bold uppercase tracking-wider rounded border border-emerald-500/20">MTD</span>
            </div>
            <div class="text-3xl font-bold text-white mb-1">48</div>
            <div class="text-sm text-slate-400">Delivered this Month</div>
          </div>

          <!-- Pending Invoices -->
          <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-5 relative overflow-hidden group">
            <div class="flex justify-between items-start mb-4">
              <div class="p-2 bg-slate-700/50 rounded-lg border border-slate-600">
                <WalletIcon class="w-5 h-5 text-slate-300" />
              </div>
            </div>
            <div class="text-3xl font-bold text-white mb-1">$4,290</div>
            <div class="text-sm text-slate-400">Pending Invoices</div>
          </div>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
          <!-- Left Column (Shipments) -->
          <div class="lg:col-span-2 space-y-8">
            <!-- Active Packages List -->
            <div class="bg-[#1e293b] border border-slate-800 rounded-xl overflow-hidden">
              <div class="px-6 py-4 border-b border-slate-700/50 flex justify-between items-center">
                <h3 class="font-bold text-white">Active Packages</h3>
                <button class="text-sm text-blue-400 hover:text-blue-300 font-medium">View All Active</button>
              </div>
              <div class="overflow-x-auto">
                <table class="w-full text-left">
                  <thead>
                    <tr class="text-xs text-slate-500 uppercase tracking-wider border-b border-slate-700/50">
                      <th class="px-6 py-3 font-medium">Shipment ID</th>
                      <th class="px-6 py-3 font-medium">Route</th>
                      <th class="px-6 py-3 font-medium">Status</th>
                      <th class="px-6 py-3 font-medium">ETA</th>
                      <th class="px-6 py-3 font-medium text-right"></th>
                    </tr>
                  </thead>
                  <tbody class="divide-y divide-slate-700/50">
                    <tr v-for="shipment in activeShipments" :key="shipment.id" class="group hover:bg-slate-800/30 transition-colors">
                      <td class="px-6 py-4">
                        <div class="font-bold text-white text-sm">{{ shipment.id }}</div>
                        <div class="text-xs text-slate-500">{{ shipment.type }}</div>
                      </td>
                      <td class="px-6 py-4">
                        <div class="flex items-center gap-2 text-sm text-slate-300 font-medium">
                          {{ shipment.origin }} <ArrowRightIcon class="w-3 h-3 text-slate-500" /> {{ shipment.dest }}
                        </div>
                      </td>
                      <td class="px-6 py-4">
                        <span class="px-2 py-1 rounded text-[10px] font-bold uppercase tracking-wider border" :class="statusClass(shipment.status)">
                          {{ shipment.status }}
                        </span>
                      </td>
                      <td class="px-6 py-4 text-sm text-slate-300">
                        {{ shipment.eta }}
                      </td>
                      <td class="px-6 py-4 text-right">
                        <button class="text-slate-500 hover:text-white">
                          <MoreVerticalIcon class="w-4 h-4" />
                        </button>
                      </td>
                    </tr>
                  </tbody>
                </table>
              </div>
            </div>

            <!-- Past Shipment History -->
            <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-6">
              <div class="flex justify-between items-center mb-6">
                <h3 class="font-bold text-white">Past Shipment History</h3>
                <div class="flex gap-2">
                  <button class="p-2 border border-slate-700 rounded-lg text-slate-400 hover:text-white hover:bg-slate-800">
                    <FilterIcon class="w-4 h-4" />
                  </button>
                  <button class="p-2 border border-slate-700 rounded-lg text-slate-400 hover:text-white hover:bg-slate-800">
                    <DownloadIcon class="w-4 h-4" />
                  </button>
                </div>
              </div>

              <div class="space-y-4">
                <div v-for="order in pastOrders" :key="order.id" class="flex items-center gap-4 p-4 bg-[#0f172a] border border-slate-800 rounded-xl hover:border-slate-700 transition-colors">
                  <div class="h-10 w-10 bg-slate-800 rounded-lg flex items-center justify-center text-slate-400">
                    <ArchiveIcon class="w-5 h-5" />
                  </div>
                  <div class="flex-1">
                    <div class="font-bold text-white text-sm">Order {{ order.id }}</div>
                    <div class="text-xs text-slate-500 mt-0.5">Delivered on {{ order.date }} • {{ order.items }} items • {{ order.weight }}</div>
                  </div>
                  <div class="flex gap-2">
                    <button class="px-3 py-1.5 bg-[#1e293b] text-xs font-medium text-slate-300 border border-slate-700 rounded-lg hover:bg-slate-700 hover:text-white transition-colors">Invoice</button>
                    <button class="px-3 py-1.5 bg-[#1e293b] text-xs font-medium text-slate-300 border border-slate-700 rounded-lg hover:bg-slate-700 hover:text-white transition-colors">Details</button>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Right Column (Widgets) -->
          <div class="space-y-8">
            <!-- Live Tracking Widget -->
            <div class="bg-blue-600 rounded-2xl p-6 text-white shadow-xl shadow-blue-900/20 relative overflow-hidden">
              <div class="absolute top-0 right-0 p-32 bg-white/5 rounded-full blur-3xl -translate-y-1/2 translate-x-1/2"></div>

              <div class="relative z-10">
                <div class="text-xs font-bold uppercase tracking-wider text-blue-200 mb-1">Live Tracking</div>
                <h3 class="text-2xl font-bold mb-6">LHR to JFK</h3>

                <div class="flex justify-between text-xs font-medium mb-2">
                  <span>Progress</span>
                  <span>75%</span>
                </div>
                <div class="h-1.5 bg-blue-900/30 rounded-full overflow-hidden mb-6">
                  <div class="h-full bg-white w-3/4 rounded-full"></div>
                </div>

                <div class="flex items-center gap-3 mb-6">
                  <PlaneIcon class="w-5 h-5" />
                  <div>
                    <div class="font-bold">In Air</div>
                    <div class="text-xs text-blue-200">Estimated arrival: 4 hours</div>
                  </div>
                </div>

                <button class="w-full py-3 bg-white text-blue-600 font-bold rounded-xl hover:bg-blue-50 transition-colors shadow-lg">
                  View Map
                </button>
              </div>
            </div>

            <!-- Map Preview -->
            <div class="bg-[#1e293b] border border-slate-800 rounded-xl overflow-hidden relative h-40 group cursor-pointer">
               <img
                 src="https://api.mapbox.com/styles/v1/mapbox/dark-v10/static/-74.006,40.7128,3,0/600x400?access_token=pk.eyJ1IjoiYmFuZWxzZW1zIiwiYSI6ImNrbjZ5b3Z5bzAxbjIydm81b3Z5b3Z5bzAifQ.1"
                 class="w-full h-full object-cover opacity-60 group-hover:opacity-80 transition-opacity"
               />
               <div class="absolute inset-0 bg-gradient-to-t from-[#1e293b] to-transparent"></div>
               <div class="absolute bottom-3 left-3">
                 <div class="text-[10px] font-bold text-slate-400 uppercase tracking-wider mb-1">Last Checkpoint</div>
                 <div class="text-sm font-bold text-white">Mid-Atlantic Corridor</div>
               </div>
               <div class="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2">
                 <div class="h-4 w-4 bg-blue-500 rounded-full animate-ping absolute"></div>
                 <div class="h-4 w-4 bg-blue-500 rounded-full border-2 border-white relative shadow-xl"></div>
               </div>
            </div>

            <!-- Service Feedback -->
            <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-6">
              <h3 class="font-bold text-white mb-1">Service Feedback</h3>
              <p class="text-xs text-slate-400 mb-4">How was your last shipment experience?</p>

              <div class="flex gap-1 mb-4">
                <StarIcon v-for="i in 4" :key="i" class="w-5 h-5 text-blue-500 fill-blue-500" />
                <StarIcon class="w-5 h-5 text-slate-600" />
              </div>

              <textarea
                class="w-full bg-[#0f172a] border border-slate-700 rounded-lg p-3 text-sm text-slate-300 placeholder:text-slate-600 focus:outline-none focus:border-blue-500 resize-none mb-3"
                rows="3"
                placeholder="Tell us more about our service..."
              ></textarea>

              <button class="w-full py-2 bg-slate-700 text-white font-medium rounded-lg hover:bg-slate-600 transition-colors text-sm">
                Submit Testimonial
              </button>
            </div>

            <!-- Dedicated Agent -->
            <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-4 flex items-center gap-4">
              <div class="relative">
                <img src="https://i.pravatar.cc/150?u=sarah" class="w-10 h-10 rounded-full bg-slate-700" />
                <div class="absolute -bottom-0.5 -right-0.5 w-3 h-3 bg-emerald-500 border-2 border-[#1e293b] rounded-full"></div>
              </div>
              <div>
                <div class="text-[10px] font-bold text-slate-500 uppercase tracking-wider">Your Dedicated Agent</div>
                <div class="font-bold text-white">Sarah Henderson</div>
                <div class="text-xs text-slate-400 mt-0.5">sarah@transittrack.com</div>
              </div>
            </div>
          </div>
        </div>
      </main>
    </div>
  </div>
</template>

<script setup lang="ts">
import {
  TruckIcon, SearchIcon, BellIcon, LayoutDashboardIcon, PackageIcon,
  ReceiptIcon, LifeBuoyIcon, SettingsIcon, HeadphonesIcon, PlusIcon,
  GavelIcon, CheckCircleIcon, WalletIcon, ArrowRightIcon, MoreVerticalIcon,
  FilterIcon, DownloadIcon, ArchiveIcon, PlaneIcon, StarIcon
} from 'lucide-vue-next'

definePageMeta({
  layout: false // Custom layout within the page
})

const activeShipments = [
  { id: '#TT-49201', type: 'Premium Air', origin: 'LHR', dest: 'JFK', status: 'In Transit', eta: 'Oct 24, 2023' },
  { id: '#TT-48192', type: 'Ocean Freight', origin: 'SIN', dest: 'LAX', status: 'Customs', eta: 'Nov 02, 2023' },
  { id: '#TT-47900', type: 'Standard Ground', origin: 'TOR', dest: 'CHI', status: 'Out for Delivery', eta: 'Today' },
]

const pastOrders = [
  { id: '#TT-45210', date: 'Oct 12, 2023', items: 4, weight: '120kg' },
  { id: '#TT-44988', date: 'Sep 28, 2023', items: 1, weight: '45kg' },
]

const statusClass = (status: string) => {
  switch (status) {
    case 'In Transit': return 'bg-blue-500/10 text-blue-400 border-blue-500/20'
    case 'Customs': return 'bg-amber-500/10 text-amber-400 border-amber-500/20'
    case 'Out for Delivery': return 'bg-cyan-500/10 text-cyan-400 border-cyan-500/20'
    default: return 'bg-slate-700 text-slate-300'
  }
}
</script>
