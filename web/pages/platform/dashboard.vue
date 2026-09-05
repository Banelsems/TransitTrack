<template>
  <div class="min-h-screen bg-[#0f172a] text-slate-300 font-sans selection:bg-indigo-500/30">
    <!-- Top Navigation -->
    <nav class="sticky top-0 z-30 border-b border-slate-800 bg-[#0f172a]/80 backdrop-blur-xl">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex h-16 items-center justify-between">
          <div class="flex items-center gap-2">
            <div class="p-2 bg-indigo-500/10 rounded-lg border border-indigo-500/20">
              <LayoutDashboardIcon class="w-5 h-5 text-indigo-400" />
            </div>
            <span class="text-lg font-bold text-white tracking-tight">Platform Overview</span>
          </div>
          <div class="flex items-center gap-4">
            <button class="p-2 text-slate-400 hover:text-white transition-colors">
              <BellIcon class="w-5 h-5" />
            </button>
            <div class="h-8 w-8 rounded-full bg-gradient-to-tr from-indigo-500 to-purple-500 border border-white/10"></div>
          </div>
        </div>
      </div>
    </nav>

    <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 space-y-8">
      <!-- Header Actions -->
      <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 class="text-3xl font-bold text-white">Super Admin Dashboard</h1>
          <p class="text-slate-400 mt-1">Monitor global platform health, revenue, and tenant growth.</p>
        </div>
        <div class="flex gap-3">
          <button class="px-4 py-2 bg-[#1e293b] text-slate-300 border border-slate-700 rounded-lg hover:bg-slate-800 transition-colors flex items-center gap-2">
            <CalendarIcon class="w-4 h-4" />
            <span>Last 30 Days</span>
          </button>
          <button class="px-4 py-2 bg-indigo-600 text-white rounded-lg hover:bg-indigo-500 transition-all shadow-lg shadow-indigo-500/20 flex items-center gap-2 font-medium">
            <PlusIcon class="w-4 h-4" />
            <span>New Tenant</span>
          </button>
        </div>
      </div>

      <!-- Stats Grid -->
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800">
          <div class="flex justify-between items-start mb-4">
            <div class="p-2 bg-indigo-500/10 rounded-lg border border-indigo-500/20">
              <DollarSignIcon class="w-5 h-5 text-indigo-400" />
            </div>
            <span class="text-xs font-medium text-emerald-400 bg-emerald-500/10 px-2 py-1 rounded-full border border-emerald-500/20">+12.5%</span>
          </div>
          <div class="text-3xl font-bold text-white mb-1">$42,590</div>
          <div class="text-sm text-slate-400">Monthly Recurring Revenue</div>
        </div>

        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800">
          <div class="flex justify-between items-start mb-4">
            <div class="p-2 bg-blue-500/10 rounded-lg border border-blue-500/20">
              <Building2Icon class="w-5 h-5 text-blue-400" />
            </div>
            <span class="text-xs font-medium text-emerald-400 bg-emerald-500/10 px-2 py-1 rounded-full border border-emerald-500/20">+8 this month</span>
          </div>
          <div class="text-3xl font-bold text-white mb-1">142</div>
          <div class="text-sm text-slate-400">Active Tenants</div>
        </div>

        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800">
          <div class="flex justify-between items-start mb-4">
            <div class="p-2 bg-purple-500/10 rounded-lg border border-purple-500/20">
              <UsersIcon class="w-5 h-5 text-purple-400" />
            </div>
            <span class="text-xs font-medium text-emerald-400 bg-emerald-500/10 px-2 py-1 rounded-full border border-emerald-500/20">+24%</span>
          </div>
          <div class="text-3xl font-bold text-white mb-1">15.4k</div>
          <div class="text-sm text-slate-400">Total End Users</div>
        </div>

        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800">
          <div class="flex justify-between items-start mb-4">
            <div class="p-2 bg-rose-500/10 rounded-lg border border-rose-500/20">
              <ActivityIcon class="w-5 h-5 text-rose-400" />
            </div>
            <span class="text-xs font-medium text-slate-400">Global</span>
          </div>
          <div class="text-3xl font-bold text-white mb-1">99.98%</div>
          <div class="text-sm text-slate-400">System Uptime</div>
        </div>
      </div>

      <!-- Charts & Lists -->
      <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
        <!-- MRR Growth (Chart Placeholder) -->
        <div class="lg:col-span-2 bg-[#1e293b] border border-slate-800 rounded-2xl p-6">
          <div class="flex items-center justify-between mb-6">
            <h3 class="text-lg font-bold text-white">Revenue Growth</h3>
            <select class="bg-slate-900/50 border border-slate-700 text-slate-300 rounded-lg px-3 py-1 text-sm focus:outline-none focus:border-indigo-500">
              <option>This Year</option>
              <option>Last Year</option>
            </select>
          </div>
          <div class="h-64 w-full flex items-end justify-between gap-2 px-2">
            <!-- Mock Bar Chart -->
            <div v-for="(height, i) in [30, 45, 40, 60, 75, 65, 85, 90, 80, 95, 100, 110]" :key="i" class="w-full bg-indigo-500/10 rounded-t-lg relative group">
              <div
                class="absolute bottom-0 left-0 right-0 bg-indigo-500 rounded-t-lg transition-all duration-500 group-hover:bg-indigo-400"
                :style="{ height: `${height/1.5}%` }"
              ></div>
              <div class="absolute -top-8 left-1/2 -translate-x-1/2 bg-slate-800 text-white text-xs py-1 px-2 rounded opacity-0 group-hover:opacity-100 transition-opacity whitespace-nowrap z-10">
                ${{ height * 400 }}
              </div>
            </div>
          </div>
          <div class="flex justify-between mt-4 text-xs text-slate-500 font-medium uppercase">
            <span>Jan</span><span>Feb</span><span>Mar</span><span>Apr</span><span>May</span><span>Jun</span>
            <span>Jul</span><span>Aug</span><span>Sep</span><span>Oct</span><span>Nov</span><span>Dec</span>
          </div>
        </div>

        <!-- Plan Distribution -->
        <div class="bg-[#1e293b] border border-slate-800 rounded-2xl p-6">
          <h3 class="text-lg font-bold text-white mb-6">Plan Distribution</h3>
          <div class="space-y-6">
            <div v-for="plan in plans" :key="plan.name" class="space-y-2">
              <div class="flex justify-between text-sm">
                <span class="text-white font-medium">{{ plan.name }}</span>
                <span class="text-slate-400">{{ plan.count }} tenants ({{ plan.percent }}%)</span>
              </div>
              <div class="h-2 w-full bg-slate-700/50 rounded-full overflow-hidden">
                <div
                  class="h-full rounded-full"
                  :class="plan.color"
                  :style="{ width: `${plan.percent}%` }"
                ></div>
              </div>
            </div>
          </div>

          <div class="mt-8 pt-8 border-t border-slate-700/50">
            <h4 class="text-sm font-bold text-slate-400 uppercase tracking-wider mb-4">Regional Health</h4>
            <div class="space-y-3">
              <div v-for="region in regions" :key="region.name" class="flex items-center justify-between p-3 rounded-xl bg-slate-900/50 border border-slate-700/50">
                <div class="flex items-center gap-3">
                  <div class="w-2 h-2 rounded-full" :class="region.status === 'Healthy' ? 'bg-emerald-500' : 'bg-amber-500'"></div>
                  <span class="text-sm font-medium text-slate-200">{{ region.name }}</span>
                </div>
                <div class="text-xs text-slate-500">{{ region.latency }}ms</div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Recent Tenants Table -->
      <div class="bg-[#1e293b] border border-slate-800 rounded-2xl overflow-hidden">
        <div class="px-6 py-4 border-b border-slate-700/50 flex justify-between items-center">
          <h3 class="text-lg font-bold text-white">Recent Registrations</h3>
          <button class="text-indigo-400 hover:text-indigo-300 text-sm font-medium">View All</button>
        </div>
        <div class="overflow-x-auto">
          <table class="w-full text-left">
            <thead>
              <tr class="bg-slate-800/30 text-slate-400 text-xs uppercase tracking-wider">
                <th class="px-6 py-3 font-medium">Tenant</th>
                <th class="px-6 py-3 font-medium">Plan</th>
                <th class="px-6 py-3 font-medium">Status</th>
                <th class="px-6 py-3 font-medium">Joined</th>
                <th class="px-6 py-3 font-medium text-right">Actions</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-slate-700/50">
              <tr v-for="tenant in recentTenants" :key="tenant.id" class="hover:bg-slate-800/30 transition-colors">
                <td class="px-6 py-4">
                  <div class="flex items-center gap-3">
                    <div class="w-8 h-8 rounded bg-indigo-500/10 flex items-center justify-center text-indigo-400 font-bold border border-indigo-500/20">
                      {{ tenant.name.charAt(0) }}
                    </div>
                    <div>
                      <div class="font-medium text-slate-200">{{ tenant.name }}</div>
                      <div class="text-xs text-slate-500">{{ tenant.domain }}</div>
                    </div>
                  </div>
                </td>
                <td class="px-6 py-4">
                  <span class="px-2 py-1 rounded-md text-xs font-medium bg-slate-700/50 text-slate-300 border border-slate-600">
                    {{ tenant.plan }}
                  </span>
                </td>
                <td class="px-6 py-4">
                  <span class="flex items-center gap-1.5 text-xs text-emerald-400">
                    <CheckCircle2Icon class="w-3 h-3" />
                    Active
                  </span>
                </td>
                <td class="px-6 py-4 text-sm text-slate-400">
                  {{ tenant.joined }}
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
    </main>
  </div>
</template>

<script setup>
import { ref } from 'vue';
import {
  LayoutDashboardIcon, BellIcon, CalendarIcon, PlusIcon, DollarSignIcon,
  Building2Icon, UsersIcon, ActivityIcon, CheckCircle2Icon, MoreHorizontalIcon
} from 'lucide-vue-next';

definePageMeta({ layout: 'admin' }); // Or a dedicated platform layout

const plans = ref([
  { name: 'Enterprise', count: 12, percent: 8, color: 'bg-purple-500' },
  { name: 'Professional', count: 48, percent: 34, color: 'bg-indigo-500' },
  { name: 'Starter', count: 82, percent: 58, color: 'bg-blue-500' },
]);

const regions = ref([
  { name: 'Europe (Paris)', status: 'Healthy', latency: 24 },
  { name: 'US East (N. Virginia)', status: 'Healthy', latency: 86 },
  { name: 'Asia (Singapore)', status: 'Degraded', latency: 142 },
]);

const recentTenants = ref([
  { id: 1, name: 'Global Logistics Co.', domain: 'global-logistics.transittrack.com', plan: 'Enterprise', joined: '2 hours ago' },
  { id: 2, name: 'FastShip Express', domain: 'fastship.transittrack.com', plan: 'Professional', joined: '5 hours ago' },
  { id: 3, name: 'Dakar Fret', domain: 'dakar-fret.transittrack.com', plan: 'Starter', joined: '1 day ago' },
  { id: 4, name: 'EuroTrans', domain: 'eurotrans.transittrack.com', plan: 'Professional', joined: '2 days ago' },
]);
</script>
