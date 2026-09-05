<template>
  <div class="space-y-8">
    <!-- Header -->
    <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
      <div>
        <h1 class="text-2xl font-bold tracking-tight text-white">Plan & Feature Management</h1>
        <p class="mt-1 text-sm text-slate-400">Configure subscription tiers, feature availability, and pricing architecture.</p>
      </div>
      <div class="flex items-center gap-3">
        <button class="flex items-center gap-2 px-4 py-2 bg-[#1e293b] border border-white/10 rounded-lg text-sm font-medium text-slate-300 hover:text-white hover:bg-white/5 transition-colors">
          <Settings class="h-4 w-4" />
          Manage Master Features
        </button>
        <button class="flex items-center gap-2 px-4 py-2 bg-blue-600 hover:bg-blue-500 text-white rounded-lg text-sm font-medium transition-colors">
          <Plus class="h-4 w-4" />
          New Plan
        </button>
      </div>
    </div>

    <!-- Plans Grid -->
    <div class="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-4 gap-6">
      <div
        v-for="plan in plans"
        :key="plan.name"
        class="bg-[#1e293b] border border-white/5 rounded-2xl p-6 flex flex-col relative group"
        :class="plan.popular ? 'ring-2 ring-blue-500' : ''"
      >
        <div v-if="plan.popular" class="absolute -top-3 left-1/2 -translate-x-1/2 bg-blue-500 text-white text-[10px] font-bold uppercase tracking-wider px-3 py-1 rounded-full shadow-lg">
          Most Popular
        </div>

        <div class="flex justify-between items-start mb-6">
          <div class="h-10 w-10 rounded-lg flex items-center justify-center" :class="plan.iconBg">
            <component :is="plan.icon" class="h-5 w-5" :class="plan.iconColor" />
          </div>
          <span
            class="px-2 py-0.5 rounded text-[10px] font-bold uppercase tracking-wider"
            :class="plan.active ? 'bg-emerald-500/10 text-emerald-500' : 'bg-slate-500/10 text-slate-500'"
          >
            {{ plan.active ? 'Active' : 'Inactive' }}
          </span>
        </div>

        <h3 class="text-lg font-bold text-white mb-1">{{ plan.name }}</h3>
        <div class="text-[10px] text-slate-500 font-bold uppercase tracking-wider mb-2">Monthly Price ($)</div>

        <div class="bg-[#0f172a] border border-white/10 rounded-lg px-3 py-2 text-xl font-bold text-white mb-6 flex items-center">
          <span class="text-slate-500 text-sm mr-1">$</span>
          {{ plan.price }}
        </div>

        <!-- Usage Limits -->
        <div class="space-y-4 mb-8">
          <div class="text-[10px] text-slate-500 font-bold uppercase tracking-wider">Usage Limits</div>

          <div>
            <div class="flex justify-between text-xs mb-2">
              <span class="text-slate-400">Monthly Packages</span>
              <span class="font-bold text-white">{{ plan.limits.packages }}</span>
            </div>
            <div class="h-1.5 w-full bg-[#0f172a] rounded-full overflow-hidden">
              <div class="h-full bg-blue-500 rounded-full" :style="{ width: `${plan.limits.packagesPct}%` }"></div>
            </div>
            <input type="range" class="w-full mt-2 opacity-0 h-0" /> <!-- Mock slider interaction -->
            <div class="h-3 w-3 bg-blue-500 rounded-full border-2 border-[#1e293b] -mt-2.5 relative z-10 cursor-pointer" :style="{ marginLeft: `${plan.limits.packagesPct}%` }"></div>
          </div>

          <div>
            <div class="flex justify-between text-xs mb-2">
              <span class="text-slate-400">User Seats</span>
              <span class="font-bold text-white">{{ plan.limits.seats }}</span>
            </div>
            <div class="h-1.5 w-full bg-[#0f172a] rounded-full overflow-hidden">
              <div class="h-full bg-blue-500 rounded-full" :style="{ width: `${plan.limits.seatsPct}%` }"></div>
            </div>
             <div class="h-3 w-3 bg-blue-500 rounded-full border-2 border-[#1e293b] -mt-2.5 relative z-10 cursor-pointer" :style="{ marginLeft: `${plan.limits.seatsPct}%` }"></div>
          </div>
        </div>

        <!-- Feature Set -->
        <div class="flex-1">
          <div class="text-[10px] text-slate-500 font-bold uppercase tracking-wider mb-3">Feature Set</div>
          <div class="space-y-2">
            <label v-for="feat in plan.features" :key="feat.name" class="flex items-center justify-between cursor-pointer group/item">
              <span class="text-sm text-slate-300 group-hover/item:text-white transition-colors">{{ feat.name }}</span>
              <div
                class="h-4 w-4 rounded border flex items-center justify-center transition-colors"
                :class="feat.enabled ? 'bg-blue-500 border-blue-500' : 'border-slate-600 bg-transparent'"
              >
                <Check v-if="feat.enabled" class="h-3 w-3 text-white" />
              </div>
            </label>
          </div>
        </div>
      </div>
    </div>

    <!-- Platform Feature Ecosystem -->
    <div class="bg-[#1e293b] border border-white/5 rounded-2xl overflow-hidden">
      <div class="p-6 border-b border-white/5 flex items-center justify-between">
        <div>
          <h2 class="text-lg font-bold text-white">Platform Feature Ecosystem</h2>
          <p class="text-sm text-slate-400">Manage all features available to be assigned to plans.</p>
        </div>
        <button class="px-4 py-2 bg-[#0f172a] border border-white/10 rounded-lg text-sm font-medium text-slate-300 hover:text-white hover:bg-white/5 transition-colors">
          Add Feature Flag
        </button>
      </div>

      <div class="divide-y divide-white/5">
        <div class="px-6 py-3 bg-[#0f172a]/50 flex text-[10px] font-bold text-slate-500 uppercase tracking-wider">
          <div class="flex-1">Feature Name</div>
          <div class="w-32">Status</div>
          <div class="w-32">Availability</div>
          <div class="w-20 text-right">Actions</div>
        </div>

        <div v-for="feature in features" :key="feature.name" class="px-6 py-4 flex items-center hover:bg-white/5 transition-colors group">
          <div class="flex-1">
            <div class="flex items-center gap-3">
              <div class="p-2 rounded-lg bg-[#0f172a] text-slate-400">
                <component :is="feature.icon" class="h-4 w-4" />
              </div>
              <div>
                <div class="text-sm font-bold text-white">{{ feature.name }}</div>
                <div class="text-xs text-slate-500">{{ feature.description }}</div>
              </div>
            </div>
          </div>
          <div class="w-32">
            <div class="flex items-center gap-2">
              <div class="h-2 w-2 rounded-full" :class="feature.status === 'Live' ? 'bg-emerald-500' : 'bg-amber-500'"></div>
              <span class="text-sm text-slate-300">{{ feature.status }}</span>
            </div>
          </div>
          <div class="w-32 flex -space-x-1">
            <div
              v-for="plan in feature.availability"
              :key="plan"
              class="h-6 w-6 rounded-full border-2 border-[#1e293b] flex items-center justify-center text-[8px] font-bold text-white"
              :class="planColor(plan)"
            >
              {{ plan[0] }}
            </div>
          </div>
          <div class="w-20 text-right">
             <button class="text-slate-500 hover:text-white transition-colors">
               <Settings class="h-4 w-4" />
             </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Unsaved Changes Toast -->
    <Transition
      enter-active-class="transition ease-out duration-300"
      enter-from-class="translate-y-full opacity-0"
      enter-to-class="translate-y-0 opacity-100"
      leave-active-class="transition ease-in duration-200"
      leave-from-class="translate-y-0 opacity-100"
      leave-to-class="translate-y-full opacity-0"
    >
      <div v-if="hasChanges" class="fixed bottom-6 left-1/2 -translate-x-1/2 z-50 w-full max-w-2xl bg-blue-600 rounded-xl shadow-2xl p-4 flex items-center justify-between">
        <div class="flex items-center gap-4">
          <div class="h-8 w-8 bg-white/20 rounded-full flex items-center justify-center">
            <Info class="h-5 w-5 text-white" />
          </div>
          <div>
            <div class="text-sm font-bold text-white">Unsaved changes detected</div>
            <div class="text-xs text-blue-100">You have modified pricing and feature sets for 2 plans.</div>
          </div>
        </div>
        <div class="flex gap-2">
          <button @click="hasChanges = false" class="px-4 py-2 rounded-lg text-sm font-bold text-white hover:bg-white/10 transition-colors">Discard</button>
          <button @click="saveChanges" class="px-4 py-2 bg-white text-blue-600 rounded-lg text-sm font-bold hover:bg-blue-50 transition-colors shadow-lg">Save All Changes</button>
        </div>
      </div>
    </Transition>
  </div>
</template>

<script setup lang="ts">
import {
  Settings,
  Plus,
  Leaf,
  Zap,
  Diamond,
  Star,
  Check,
  MessageCircle,
  MapPin,
  Info
} from 'lucide-vue-next'

definePageMeta({
  layout: 'admin'
})

const hasChanges = ref(true)

const plans = ref([
  {
    name: 'Standard',
    icon: Leaf,
    iconBg: 'bg-slate-700/50',
    iconColor: 'text-slate-300',
    price: 199,
    active: true,
    popular: false,
    limits: { packages: 500, packagesPct: 15, seats: 5, seatsPct: 10 },
    features: [
      { name: 'Basic Tracking', enabled: true },
      { name: 'WhatsApp Alerts', enabled: false },
      { name: 'Custom Domain', enabled: false },
      { name: 'White-labeling', enabled: false },
    ]
  },
  {
    name: 'Pro',
    icon: Zap,
    iconBg: 'bg-blue-500/20',
    iconColor: 'text-blue-500',
    price: 499,
    active: true,
    popular: true,
    limits: { packages: '2,500', packagesPct: 45, seats: 20, seatsPct: 35 },
    features: [
      { name: 'Basic Tracking', enabled: true },
      { name: 'WhatsApp Alerts', enabled: true },
      { name: 'Custom Domain', enabled: false },
      { name: 'API Access (Ltd)', enabled: true },
    ]
  },
  {
    name: 'Premium',
    icon: Diamond,
    iconBg: 'bg-purple-500/20',
    iconColor: 'text-purple-500',
    price: 999,
    active: true,
    popular: false,
    limits: { packages: '10,000', packagesPct: 75, seats: 100, seatsPct: 70 },
    features: [
      { name: 'WhatsApp Alerts', enabled: true },
      { name: 'Custom Domain', enabled: true },
      { name: 'Advanced Reporting', enabled: true },
      { name: 'Priority Support', enabled: true },
    ]
  },
  {
    name: 'VIP / Enterprise',
    icon: Star,
    iconBg: 'bg-amber-500/20',
    iconColor: 'text-amber-500',
    price: 2499,
    active: false,
    popular: false,
    limits: { packages: 'UNLIMITED', packagesPct: 100, seats: 'UNLIMITED', seatsPct: 100 },
    features: [
      { name: 'White-labeling', enabled: true },
      { name: 'Full API Access', enabled: true },
      { name: 'Insurance Integration', enabled: true },
      { name: 'Dedicated Manager', enabled: true },
    ]
  }
])

const features = [
  {
    name: 'WhatsApp Notifications',
    description: 'Real-time delivery status via WhatsApp',
    icon: MessageCircle,
    status: 'Live',
    availability: ['Pro', 'Premium', 'VIP']
  },
  {
    name: 'Real-time GPS Tracking',
    description: 'Integration with hardware GPS devices',
    icon: MapPin,
    status: 'Beta',
    availability: ['VIP']
  }
]

function planColor(name: string) {
  switch (name) {
    case 'Pro': return 'bg-blue-500'
    case 'Premium': return 'bg-purple-500'
    case 'VIP': return 'bg-amber-500'
    default: return 'bg-slate-500'
  }
}

function saveChanges() {
  hasChanges.value = false
  // Simulate save
}
</script>