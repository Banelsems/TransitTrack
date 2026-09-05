<template>
  <div>
        <div class="mb-8">
          <h1 class="text-2xl font-bold">Dashboard Overview</h1>
          <p class="text-muted-foreground mt-1">Real-time metrics for international logistics operations.</p>
        </div>

        <!-- KPI Grid -->
        <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-8">
          <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-5">
            <div class="flex justify-between items-start mb-4">
              <div class="p-2 bg-blue-600/10 rounded-lg border border-blue-500/20">
                <ScaleIcon class="w-5 h-5 text-blue-400" />
              </div>
              <span class="text-xs font-bold text-emerald-400 flex items-center gap-1">
                <TrendingUpIcon class="w-3 h-3" /> ~12%
              </span>
            </div>
            <div class="text-sm text-slate-400 mb-1">Total Weight</div>
            <div class="flex items-baseline gap-1">
              <span class="text-3xl font-bold text-white">45,200</span>
              <span class="text-sm text-slate-500 font-medium">kg</span>
            </div>
          </div>

          <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-5">
            <div class="flex justify-between items-start mb-4">
              <div class="p-2 bg-emerald-500/10 rounded-lg border border-emerald-500/20">
                <DollarSignIcon class="w-5 h-5 text-emerald-400" />
              </div>
              <span class="text-xs font-bold text-emerald-400 flex items-center gap-1">
                <TrendingUpIcon class="w-3 h-3" /> ~8.4%
              </span>
            </div>
            <div class="text-sm text-slate-400 mb-1">Total Revenue</div>
            <div class="text-3xl font-bold text-white">$1.2M</div>
          </div>

          <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-5">
            <div class="flex justify-between items-start mb-4">
              <div class="p-2 bg-amber-500/10 rounded-lg border border-amber-500/20">
                <TruckIcon class="w-5 h-5 text-amber-400" />
              </div>
              <span class="text-[10px] font-bold text-slate-500 uppercase">Current</span>
            </div>
            <div class="text-sm text-slate-400 mb-1">Active Shipments</div>
            <div class="text-3xl font-bold text-white">842</div>
          </div>

          <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-5">
            <div class="flex justify-between items-start mb-4">
              <div class="p-2 bg-purple-500/10 rounded-lg border border-purple-500/20">
                <ArchiveIcon class="w-5 h-5 text-purple-400" />
              </div>
              <span class="text-[10px] font-bold text-blue-400 uppercase cursor-pointer hover:underline">Update</span>
            </div>
            <div class="text-sm text-slate-400 mb-1">Pending Processing</div>
            <div class="text-3xl font-bold text-white">120</div>
          </div>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-3 gap-8 mb-8">
          <!-- Shipment Volume Trend -->
          <div class="lg:col-span-2 bg-[#1e293b] border border-slate-800 rounded-xl p-6">
            <div class="flex justify-between items-center mb-6">
              <h3 class="font-bold text-white">Shipment Volume Trend</h3>
              <select class="bg-[#0f172a] border border-slate-700 text-slate-300 text-xs rounded-lg px-3 py-1.5 focus:outline-none focus:border-blue-500">
                <option>Last 6 Months</option>
                <option>This Year</option>
              </select>
            </div>

            <!-- Mock Chart Area -->
            <div class="h-64 w-full relative flex items-end justify-between px-4 pb-6 border-b border-slate-700/50">
               <!-- Grid lines -->
               <div class="absolute inset-0 flex flex-col justify-between pointer-events-none pb-6">
                 <div class="border-t border-slate-700/30 w-full h-0"></div>
                 <div class="border-t border-slate-700/30 w-full h-0"></div>
                 <div class="border-t border-slate-700/30 w-full h-0"></div>
                 <div class="border-t border-slate-700/30 w-full h-0"></div>
               </div>

               <!-- Bars -->
               <div class="w-12 bg-blue-500/20 h-[30%] rounded-t relative group cursor-pointer hover:bg-blue-500/40 transition-colors"></div>
               <div class="w-12 bg-blue-500/30 h-[45%] rounded-t relative group cursor-pointer hover:bg-blue-500/50 transition-colors"></div>
               <div class="w-12 bg-blue-500/40 h-[40%] rounded-t relative group cursor-pointer hover:bg-blue-500/60 transition-colors"></div>
               <div class="w-12 bg-blue-500/60 h-[65%] rounded-t relative group cursor-pointer hover:bg-blue-500/80 transition-colors"></div>
               <div class="w-12 bg-blue-500/80 h-[55%] rounded-t relative group cursor-pointer hover:bg-blue-500/90 transition-colors"></div>
               <div class="w-12 bg-blue-500 h-[85%] rounded-t relative group cursor-pointer hover:bg-blue-400 transition-colors"></div>
            </div>
            <div class="flex justify-between px-4 pt-4 text-xs text-slate-500 font-medium">
              <span class="w-12 text-center">Jan</span>
              <span class="w-12 text-center">Feb</span>
              <span class="w-12 text-center">Mar</span>
              <span class="w-12 text-center">Apr</span>
              <span class="w-12 text-center">May</span>
              <span class="w-12 text-center">Jun</span>
            </div>
          </div>

          <!-- Regional Distribution -->
          <div class="bg-[#1e293b] border border-slate-800 rounded-xl p-6">
            <h3 class="font-bold text-white mb-6">Regional Distribution</h3>

            <div class="space-y-6">
              <div>
                <div class="flex justify-between text-sm mb-2">
                  <span class="text-slate-300">North America</span>
                  <span class="font-bold text-white">42%</span>
                </div>
                <div class="h-2 w-full bg-slate-700 rounded-full overflow-hidden">
                  <div class="h-full bg-blue-500 w-[42%] rounded-full"></div>
                </div>
              </div>

              <div>
                <div class="flex justify-between text-sm mb-2">
                  <span class="text-slate-300">European Union</span>
                  <span class="font-bold text-white">35%</span>
                </div>
                <div class="h-2 w-full bg-slate-700 rounded-full overflow-hidden">
                  <div class="h-full bg-indigo-500 w-[35%] rounded-full"></div>
                </div>
              </div>

              <div>
                <div class="flex justify-between text-sm mb-2">
                  <span class="text-slate-300">Asia Pacific</span>
                  <span class="font-bold text-white">18%</span>
                </div>
                <div class="h-2 w-full bg-slate-700 rounded-full overflow-hidden">
                  <div class="h-full bg-emerald-500 w-[18%] rounded-full"></div>
                </div>
              </div>

              <div>
                <div class="flex justify-between text-sm mb-2">
                  <span class="text-slate-300">Others</span>
                  <span class="font-bold text-white">5%</span>
                </div>
                <div class="h-2 w-full bg-slate-700 rounded-full overflow-hidden">
                  <div class="h-full bg-slate-500 w-[5%] rounded-full"></div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Recent Shipments -->
        <div class="bg-[#1e293b] border border-slate-800 rounded-xl overflow-hidden">
          <div class="px-6 py-4 border-b border-slate-700/50 flex justify-between items-center">
            <h3 class="font-bold text-white">Recent Shipments</h3>
            <button class="text-sm text-blue-400 hover:text-blue-300 font-medium">View All Shipments</button>
          </div>
          <div class="overflow-x-auto">
            <table class="w-full text-left">
              <thead>
                <tr class="text-[10px] font-bold text-slate-500 uppercase tracking-wider border-b border-slate-700/50">
                  <th class="px-6 py-4">Tracking ID</th>
                  <th class="px-6 py-4">Destination</th>
                  <th class="px-6 py-4">Status</th>
                  <th class="px-6 py-4 text-right">Weight</th>
                  <th class="px-6 py-4 text-right">Action</th>
                </tr>
              </thead>
              <tbody class="divide-y divide-slate-700/50">
                <tr v-for="shipment in shipments" :key="shipment.id" class="group hover:bg-slate-800/30 transition-colors">
                  <td class="px-6 py-4">
                    <div class="flex items-center gap-3">
                      <div class="p-1.5 bg-slate-800 rounded text-slate-400">
                        <QrCodeIcon class="w-4 h-4" />
                      </div>
                      <span class="text-sm font-medium text-slate-200">{{ shipment.id }}</span>
                    </div>
                  </td>
                  <td class="px-6 py-4">
                    <div class="text-sm font-medium text-white">{{ shipment.city }}, {{ shipment.country }}</div>
                    <div class="text-xs text-slate-500">{{ shipment.airport }}</div>
                  </td>
                  <td class="px-6 py-4">
                    <span class="px-2 py-1 rounded text-[10px] font-bold uppercase tracking-wider border" :class="statusClass(shipment.status)">
                      {{ shipment.status }}
                    </span>
                  </td>
                  <td class="px-6 py-4 text-right text-sm font-medium text-white">
                    {{ shipment.weight }}
                  </td>
                  <td class="px-6 py-4 text-right">
                    <button class="text-slate-500 hover:text-white">
                      <MoreHorizontalIcon class="w-4 h-4" />
                    </button>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
  </div>
</template>

<script setup lang="ts">
import {
  TruckIcon, SearchIcon, BellIcon, SunIcon, LayoutDashboardIcon, PackageIcon,
  UsersIcon, BarChart3Icon, SettingsIcon, ScaleIcon, TrendingUpIcon, DollarSignIcon,
  ArchiveIcon, QrCodeIcon, MoreHorizontalIcon
} from 'lucide-vue-next'

definePageMeta({ layout: 'admin' })

const shipments = [
  { id: 'TRK-8422-901', city: 'London', country: 'UK', airport: 'LHR Air Cargo', status: 'In Transit', weight: '245.0 kg' },
  { id: 'TRK-2103-445', city: 'Singapore', country: '', airport: 'Changi Terminal 4', status: 'Arrived', weight: '1,200.5 kg' },
  { id: 'TRK-9921-002', city: 'New York', country: 'USA', airport: 'JFK International', status: 'Pending', weight: '85.2 kg' },
  { id: 'TRK-3310-558', city: 'Tokyo', country: 'Japan', airport: 'Narita Cargo Hub', status: 'In Transit', weight: '450.0 kg' },
]

const statusClass = (status: string) => {
  switch(status) {
    case 'In Transit': return 'bg-blue-500/10 text-blue-400 border-blue-500/20'
    case 'Arrived': return 'bg-amber-500/10 text-amber-400 border-amber-500/20'
    case 'Pending': return 'bg-slate-700 text-slate-400 border-slate-600'
    default: return 'bg-slate-700 text-slate-300'
  }
}
</script>
