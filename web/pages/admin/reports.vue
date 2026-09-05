<template>
  <div class="space-y-6">
    <!-- Header -->
    <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
      <div>
        <div class="flex items-center gap-2 text-sm text-muted-foreground mb-1">
          <span>Finance</span>
          <ChevronRight class="h-4 w-4" />
          <span>Reports</span>
        </div>
        <h1 class="text-2xl font-bold tracking-tight text-white">Revenue & Payment Reports</h1>
      </div>
      <div class="flex items-center gap-3">
        <button class="flex items-center gap-2 px-4 py-2 bg-[#1e293b] border border-white/10 rounded-lg text-sm font-medium text-slate-300 hover:text-white hover:bg-white/5 transition-colors">
          <FileText class="h-4 w-4" />
          Export to PDF
        </button>
        <button class="flex items-center gap-2 px-4 py-2 bg-blue-600 hover:bg-blue-500 text-white rounded-lg text-sm font-medium transition-colors">
          <FileSpreadsheet class="h-4 w-4" />
          Export to Excel
        </button>
      </div>
    </div>

    <!-- KPI Cards -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
      <!-- Total Revenue -->
      <div class="bg-[#1e293b] border border-white/5 rounded-xl p-5 relative overflow-hidden group">
        <div class="flex justify-between items-start mb-4">
          <div class="p-2 bg-blue-500/10 rounded-lg">
            <Wallet class="h-5 w-5 text-blue-500" />
          </div>
          <span class="px-2 py-0.5 bg-emerald-500/10 text-emerald-500 text-xs font-bold rounded">+12.5%</span>
        </div>
        <div class="text-sm text-slate-400 mb-1">Total Revenue</div>
        <div class="text-2xl font-bold text-white">$452,890.00</div>
      </div>

      <!-- Pending Payments -->
      <div class="bg-[#1e293b] border border-white/5 rounded-xl p-5 relative overflow-hidden group">
        <div class="flex justify-between items-start mb-4">
          <div class="p-2 bg-amber-500/10 rounded-lg">
            <Clock class="h-5 w-5 text-amber-500" />
          </div>
          <span class="px-2 py-0.5 bg-amber-500/10 text-amber-500 text-xs font-bold rounded">18 Pending</span>
        </div>
        <div class="text-sm text-slate-400 mb-1">Pending Payments</div>
        <div class="text-2xl font-bold text-white">$24,150.50</div>
      </div>

      <!-- Avg Revenue -->
      <div class="bg-[#1e293b] border border-white/5 rounded-xl p-5 relative overflow-hidden group">
        <div class="flex justify-between items-start mb-4">
          <div class="p-2 bg-blue-500/10 rounded-lg">
            <Truck class="h-5 w-5 text-blue-500" />
          </div>
          <span class="px-2 py-0.5 bg-slate-700 text-slate-300 text-xs font-bold rounded">Per Unit</span>
        </div>
        <div class="text-sm text-slate-400 mb-1">Avg Revenue / Shipment</div>
        <div class="text-2xl font-bold text-white">$842.12</div>
      </div>

      <!-- Outstanding Debts -->
      <div class="bg-[#1e293b] border border-white/5 rounded-xl p-5 relative overflow-hidden group">
        <div class="flex justify-between items-start mb-4">
          <div class="p-2 bg-red-500/10 rounded-lg">
            <AlertTriangle class="h-5 w-5 text-red-500" />
          </div>
          <span class="px-2 py-0.5 bg-red-500/10 text-red-500 text-xs font-bold rounded">High Priority</span>
        </div>
        <div class="text-sm text-slate-400 mb-1">Outstanding Debts</div>
        <div class="text-2xl font-bold text-white">$12,400.00</div>
      </div>
    </div>

    <!-- Monthly Revenue Trends Chart -->
    <div class="bg-[#1e293b] border border-white/5 rounded-xl p-6">
      <div class="flex items-center justify-between mb-8">
        <div>
          <h2 class="text-lg font-bold text-white">Monthly Revenue Trends</h2>
          <p class="text-sm text-slate-400">Visualizing income patterns for the current fiscal year</p>
        </div>
        <div class="flex bg-[#0f172a] rounded-lg p-1 border border-white/5">
          <button class="px-3 py-1 text-xs font-bold rounded bg-blue-600 text-white">Monthly</button>
          <button class="px-3 py-1 text-xs font-bold rounded text-slate-400 hover:text-white">Quarterly</button>
        </div>
      </div>

      <div class="h-64 flex items-end justify-between gap-2 sm:gap-4 px-2">
        <div v-for="(bar, i) in chartData" :key="i" class="flex-1 flex flex-col items-center gap-2 group">
          <div class="w-full bg-[#0f172a] rounded-t-sm relative h-full flex items-end group-hover:bg-[#0f172a]/80 transition-colors">
             <div
               class="w-full rounded-t-sm transition-all duration-500 relative group-hover:shadow-[0_0_20px_rgba(59,130,246,0.3)]"
               :class="bar.highlight ? 'bg-blue-500' : 'bg-[#2d3b4e]'"
               :style="{ height: `${bar.height}%` }"
             >
               <!-- Tooltip -->
               <div class="absolute -top-10 left-1/2 -translate-x-1/2 bg-white text-slate-900 text-xs font-bold px-2 py-1 rounded opacity-0 group-hover:opacity-100 transition-opacity whitespace-nowrap pointer-events-none z-10">
                 ${{ bar.value }}
               </div>
             </div>
          </div>
          <span class="text-[10px] font-bold text-slate-500 uppercase">{{ bar.label }}</span>
        </div>
      </div>
    </div>

    <!-- Transactions Table -->
    <div class="bg-[#1e293b] border border-white/5 rounded-xl overflow-hidden">
      <!-- Toolbar -->
      <div class="p-4 border-b border-white/5 flex flex-col sm:flex-row gap-4 justify-between">
        <div class="relative max-w-xs w-full">
          <Search class="absolute left-3 top-2.5 h-4 w-4 text-slate-500" />
          <input
            type="text"
            placeholder="Search Tracking ID, Customer..."
            class="w-full h-9 bg-[#0f172a] border border-white/10 rounded-lg pl-9 pr-3 text-xs text-white placeholder:text-slate-500 focus:outline-none focus:border-blue-500/50"
          />
        </div>

        <div class="flex gap-3">
          <div class="flex items-center gap-2 px-3 py-1.5 bg-[#0f172a] border border-white/10 rounded-lg text-xs text-slate-300">
            <CreditCard class="h-3.5 w-3.5 text-slate-500" />
            Payment Method: All
            <ChevronDown class="h-3 w-3 text-slate-500 ml-1" />
          </div>
          <div class="flex items-center gap-2 px-3 py-1.5 bg-[#0f172a] border border-white/10 rounded-lg text-xs text-slate-300">
            <Calendar class="h-3.5 w-3.5 text-slate-500" />
            Date Range: Last 30 Days
            <ChevronDown class="h-3 w-3 text-slate-500 ml-1" />
          </div>
        </div>

        <div class="text-xs text-slate-400 self-center ml-auto">
          Showing <span class="text-white font-bold">12</span> of <span class="text-white font-bold">156</span> transactions
        </div>
      </div>

      <!-- Table -->
      <div class="overflow-x-auto">
        <table class="w-full text-left text-sm">
          <thead class="bg-[#0f172a] text-xs font-bold uppercase text-slate-500 border-b border-white/5">
            <tr>
              <th class="px-6 py-3">Tracking ID</th>
              <th class="px-6 py-3">Customer</th>
              <th class="px-6 py-3 text-right">Amount</th>
              <th class="px-6 py-3">Payment Method</th>
              <th class="px-6 py-3">Date</th>
              <th class="px-6 py-3">Status</th>
              <th class="px-6 py-3 text-center">Action</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-white/5">
            <tr v-for="tx in transactions" :key="tx.id" class="hover:bg-white/5 transition-colors group">
              <td class="px-6 py-4 font-mono text-blue-400 font-medium">{{ tx.id }}</td>
              <td class="px-6 py-4">
                <div class="flex items-center gap-3">
                  <div class="h-8 w-8 rounded-full bg-slate-700 flex items-center justify-center text-xs font-bold text-white">
                    {{ tx.customer.initials }}
                  </div>
                  <span class="text-white font-medium">{{ tx.customer.name }}</span>
                </div>
              </td>
              <td class="px-6 py-4 text-right font-bold text-white">{{ tx.amount }}</td>
              <td class="px-6 py-4 text-slate-400">
                <div class="flex items-center gap-2">
                  <component :is="tx.methodIcon" class="h-4 w-4" />
                  {{ tx.method }}
                </div>
              </td>
              <td class="px-6 py-4 text-slate-400">{{ tx.date }}</td>
              <td class="px-6 py-4">
                <span
                  class="px-2 py-0.5 rounded text-[10px] font-bold uppercase tracking-wider"
                  :class="statusClass(tx.status)"
                >
                  {{ tx.status }}
                </span>
              </td>
              <td class="px-6 py-4 text-center">
                <button class="text-slate-500 hover:text-white transition-colors">
                  <MoreVertical class="h-4 w-4" />
                </button>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Pagination -->
      <div class="p-4 border-t border-white/5 flex items-center justify-between bg-[#0f172a]/50">
        <div class="flex items-center gap-2 text-xs text-slate-400">
          Rows per page:
          <select class="bg-transparent border-none text-white font-bold focus:ring-0">
            <option>10</option>
            <option>20</option>
            <option>50</option>
          </select>
        </div>
        <div class="flex items-center gap-4">
          <span class="text-xs text-slate-400">Page 1 of 16</span>
          <div class="flex gap-1">
            <button class="p-1 rounded hover:bg-white/10 text-slate-400 disabled:opacity-50">
              <ChevronLeft class="h-4 w-4" />
            </button>
            <button class="p-1 rounded hover:bg-white/10 text-slate-400 hover:text-white">
              <ChevronRight class="h-4 w-4" />
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import {
  ChevronRight,
  FileText,
  FileSpreadsheet,
  Wallet,
  Clock,
  Truck,
  AlertTriangle,
  Search,
  ChevronDown,
  CreditCard,
  Calendar,
  MoreVertical,
  ChevronLeft,
  Smartphone,
  Banknote
} from 'lucide-vue-next'

definePageMeta({
  layout: 'admin'
})

const chartData = [
  { label: 'JAN', value: '120k', height: 45, highlight: false },
  { label: 'FEB', value: '180k', height: 60, highlight: false },
  { label: 'MAR', value: '140k', height: 50, highlight: false },
  { label: 'APR', value: '280k', height: 85, highlight: true },
  { label: 'MAY', value: '210k', height: 65, highlight: false },
  { label: 'JUN', value: '240k', height: 75, highlight: false },
  { label: 'JUL', value: '260k', height: 80, highlight: false },
  { label: 'AUG', value: '310k', height: 95, highlight: true },
  { label: 'SEP', value: '190k', height: 60, highlight: false },
  { label: 'OCT', value: '0', height: 0, highlight: false },
  { label: 'NOV', value: '270k', height: 82, highlight: false },
  { label: 'DEC', value: '0', height: 0, highlight: false },
]

const transactions = [
  {
    id: 'TT-8842-X1',
    customer: { name: 'Johnathan Doe', initials: 'JD' },
    amount: '$1,240.00',
    method: 'Stripe',
    methodIcon: CreditCard,
    date: 'Aug 24, 2023',
    status: 'Paid'
  },
  {
    id: 'TT-8910-B4',
    customer: { name: 'Alice Miller', initials: 'AM' },
    amount: '$450.50',
    method: 'Mobile Money',
    methodIcon: Smartphone,
    date: 'Aug 23, 2023',
    status: 'Partial'
  },
  {
    id: 'TT-9022-L2',
    customer: { name: 'Robert Brown', initials: 'RB' },
    amount: '$3,100.00',
    method: 'Cash',
    methodIcon: Banknote,
    date: 'Aug 22, 2023',
    status: 'Unpaid'
  },
  {
    id: 'TT-9112-C8',
    customer: { name: 'Sarah Williams', initials: 'SW' },
    amount: '$680.00',
    method: 'Stripe',
    methodIcon: CreditCard,
    date: 'Aug 21, 2023',
    status: 'Paid'
  },
]

const statusClass = (status: string) => {
  switch (status) {
    case 'Paid': return 'bg-emerald-500/10 text-emerald-500'
    case 'Partial': return 'bg-amber-500/10 text-amber-500'
    case 'Unpaid': return 'bg-red-500/10 text-red-500'
    default: return 'bg-slate-500/10 text-slate-500'
  }
}
</script>