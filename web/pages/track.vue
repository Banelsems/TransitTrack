<script setup lang="ts">
import {
  Truck,
  CheckCircle,
  MapPin,
  Clock,
  Search,
  MessageCircle,
  Package,
  Mail,
  Smartphone,
  ArrowRight
} from 'lucide-vue-next'

definePageMeta({
  layout: 'public'
})

const trackingNumber = ref('CX-88294102-HK')
const isTracking = ref(false)

const shipment = ref({
  id: 'CX-88294102-HK',
  estimatedDelivery: 'Oct 24, 2023',
  timeRemaining: 'by 7:00 PM',
  origin: 'Hong Kong (HKG)',
  destination: 'San Francisco (SFO)',
  status: 'In Transit',
  details: {
    service: 'Express Priority',
    weight: '12.50 kg',
    dimensions: '45 x 30 x 25 cm',
    pieces: '3 units'
  },
  progress: [
    {
      status: 'Out for Delivery',
      location: 'San Francisco, CA, USA',
      time: 'Pending local courier',
      active: false,
      completed: false
    },
    {
      status: 'Arrived at Destination',
      location: 'SFO International Airport, USA',
      time: 'Pending customs clearance',
      active: false,
      completed: false
    },
    {
      status: 'In Transit',
      location: 'Pacific Crossing - Flight CX872',
      time: 'Oct 22, 2023 - 04:15 AM (UTC)',
      active: true,
      completed: true,
      badge: 'LATEST'
    },
    {
      status: 'In Warehouse',
      location: 'HKG Regional Distribution Center',
      time: 'Oct 20, 2023 - 11:30 PM (HKT)',
      active: false,
      completed: true
    },
    {
      status: 'Shipment Created',
      location: 'Kowloon North Hub, Hong Kong',
      time: 'Oct 19, 2023 - 09:45 AM (HKT)',
      active: false,
      completed: true
    }
  ]
})

const handleTrack = () => {
  isTracking.value = true
  setTimeout(() => {
    isTracking.value = false
  }, 1000)
}
</script>

<template>
  <div class="min-h-screen bg-[#0f172a] text-slate-200 font-sans selection:bg-blue-500/30">
    <!-- Navbar -->
    <header class="border-b border-white/5 bg-[#0f172a]/80 backdrop-blur sticky top-0 z-50">
      <div class="container mx-auto px-4 h-16 flex items-center justify-between">
        <div class="flex items-center gap-2 font-bold text-xl text-white">
          <div class="bg-blue-600 p-1.5 rounded-lg">
            <Truck class="h-5 w-5 text-white" />
          </div>
          TransitTrack
        </div>
        <div class="flex items-center gap-6 text-sm font-medium">
          <a href="#" class="hover:text-white transition-colors">Help Center</a>
          <a href="#" class="px-4 py-2 rounded-lg border border-white/10 hover:bg-white/5 transition-colors">Contact Sales</a>
        </div>
      </div>
    </header>

    <main class="container mx-auto px-4 py-12 md:py-20">
      <!-- Search Section -->
      <div class="max-w-3xl mx-auto text-center mb-16">
        <h1 class="text-3xl md:text-4xl font-bold text-white mb-4">Track Your Shipment</h1>
        <p class="text-slate-400 mb-8">Enter your Air Waybill (AWB) or tracking number to get real-time status updates on your international freight.</p>

        <div class="relative max-w-xl mx-auto group">
          <div class="absolute -inset-1 bg-gradient-to-r from-blue-600 to-cyan-600 rounded-lg blur opacity-25 group-hover:opacity-50 transition duration-1000"></div>
          <div class="relative flex bg-[#1e293b] rounded-lg border border-white/10 p-1">
            <div class="flex-1 relative">
              <Search class="absolute left-3 top-3.5 h-5 w-5 text-slate-500" />
              <input
                v-model="trackingNumber"
                type="text"
                placeholder="CX-88294102-HK"
                class="w-full h-12 bg-transparent border-none pl-10 pr-4 text-white placeholder:text-slate-600 focus:ring-0"
              />
            </div>
            <button
              @click="handleTrack"
              class="px-6 h-12 bg-blue-600 hover:bg-blue-500 text-white font-bold rounded-md transition-colors flex items-center gap-2"
            >
              {{ isTracking ? '...' : 'Track' }}
            </button>
          </div>
        </div>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-12 gap-8 max-w-6xl mx-auto">
        <!-- Left Column: Tracking Info -->
        <div class="lg:col-span-8 space-y-6">
          <!-- Status Card -->
          <div class="bg-[#1e293b] border border-white/5 rounded-2xl p-6 md:p-8">
            <div class="flex flex-col md:flex-row justify-between md:items-center gap-4 mb-8 pb-8 border-b border-white/5">
              <div>
                <div class="flex items-center gap-2 mb-1">
                  <span class="px-2 py-0.5 rounded text-[10px] font-bold bg-blue-500/10 text-blue-400 uppercase tracking-wider">In Transit</span>
                </div>
                <h2 class="text-3xl font-bold text-white mb-1">{{ shipment.id }}</h2>
                <div class="text-sm text-slate-400 flex items-center gap-2">
                  <span>From: <span class="text-slate-200">{{ shipment.origin }}</span></span>
                  <ArrowRight class="h-3 w-3" />
                  <span>To: <span class="text-slate-200">{{ shipment.destination }}</span></span>
                </div>
              </div>
              <div class="text-left md:text-right">
                <div class="text-xs font-bold text-slate-500 uppercase tracking-wider mb-1">Estimated Delivery</div>
                <div class="text-2xl font-bold text-white">{{ shipment.estimatedDelivery }}</div>
                <div class="text-sm text-slate-400">{{ shipment.timeRemaining }}</div>
              </div>
            </div>

            <!-- Timeline -->
            <div class="relative space-y-8">
              <!-- Line -->
              <div class="absolute left-[19px] top-2 bottom-2 w-0.5 bg-slate-700/50"></div>

              <div v-for="(step, idx) in shipment.progress" :key="idx" class="relative flex gap-6 group">
                <!-- Dot -->
                <div class="relative z-10">
                  <div
                    class="h-10 w-10 rounded-full flex items-center justify-center border-4 transition-all duration-300"
                    :class="[
                      step.active ? 'bg-blue-600 border-blue-900 shadow-[0_0_15px_rgba(37,99,235,0.5)]' :
                      step.completed ? 'bg-slate-800 border-[#1e293b]' : 'bg-[#1e293b] border-slate-700'
                    ]"
                  >
                    <div v-if="step.completed || step.active" class="h-2.5 w-2.5 rounded-full bg-white"></div>
                    <div v-else class="h-2.5 w-2.5 rounded-full bg-slate-600"></div>
                  </div>
                </div>

                <!-- Content -->
                <div class="flex-1 pt-1 pb-4">
                  <div class="flex items-center gap-3 mb-1">
                    <h3
                      class="font-bold text-lg"
                      :class="step.active ? 'text-blue-400' : (step.completed ? 'text-slate-300' : 'text-slate-500')"
                    >
                      {{ step.status }}
                    </h3>
                    <span v-if="step.badge" class="px-1.5 py-0.5 rounded text-[10px] font-bold bg-blue-500 text-white uppercase tracking-wider">
                      {{ step.badge }}
                    </span>
                  </div>
                  <p class="text-slate-400 mb-1">{{ step.location }}</p>
                  <p class="text-xs font-mono text-slate-500">{{ step.time }}</p>
                </div>
              </div>
            </div>
          </div>

          <!-- Map Preview (Bottom of Left Col) -->
          <div class="bg-[#1e293b] border border-white/5 rounded-2xl overflow-hidden relative h-64 group">
            <div class="absolute inset-0 bg-[url('https://api.mapbox.com/styles/v1/mapbox/dark-v10/static/114.1694,22.3193,1,0/1000x400?access_token=pk.eyJ1IjoiYmFuZWxzZW1zIiwiYSI6ImNrbjZ5b3Z5bzAxbjIydm81b3Z5b3Z5bzAifQ.1')] bg-cover bg-center opacity-50 group-hover:opacity-70 transition-opacity"></div>
            <div class="absolute inset-0 bg-gradient-to-t from-[#1e293b] via-transparent to-transparent"></div>

            <div class="absolute bottom-6 left-6 right-6">
              <div class="bg-blue-900/80 backdrop-blur border border-blue-500/30 rounded-xl p-4 flex items-center justify-between">
                <div class="flex items-center gap-3">
                  <div class="bg-blue-500 p-2 rounded-full animate-pulse">
                    <MapPin class="h-5 w-5 text-white" />
                  </div>
                  <div>
                    <div class="font-bold text-white text-sm">Live Route Preview</div>
                    <div class="text-xs text-blue-200">Connecting Hong Kong to San Francisco via CX872</div>
                  </div>
                </div>
              </div>
            </div>

            <!-- Path visualization (decorative) -->
            <svg class="absolute inset-0 h-full w-full pointer-events-none" style="filter: drop-shadow(0 0 4px rgba(59, 130, 246, 0.5));">
              <path d="M200,150 Q400,50 600,150" fill="none" stroke="#3b82f6" stroke-width="2" stroke-dasharray="6,4" class="animate-[dash_20s_linear_infinite]" />
            </svg>
          </div>
        </div>

        <!-- Right Column: Sidebar -->
        <div class="lg:col-span-4 space-y-6">
          <!-- Subscribe -->
          <div class="bg-[#1e293b] border border-white/5 rounded-2xl p-6">
            <div class="flex items-start gap-3 mb-4">
              <div class="h-1 w-1 rounded-full bg-blue-500 mt-2"></div>
              <div>
                <h3 class="font-bold text-white text-sm">Subscribe to Updates</h3>
                <p class="text-xs text-slate-400 mt-1">Get real-time alerts directly to your preferred channel.</p>
              </div>
            </div>

            <div class="flex bg-[#0f172a] rounded-lg p-1 mb-3">
              <button class="flex-1 py-1.5 text-xs font-bold rounded bg-slate-700 text-white">Email</button>
              <button class="flex-1 py-1.5 text-xs font-bold rounded text-slate-400 hover:text-white">WhatsApp</button>
            </div>

            <input type="email" placeholder="email@address.com" class="w-full bg-[#0f172a] border border-white/10 rounded-lg px-3 py-2 text-sm text-white mb-3 focus:border-blue-500 focus:outline-none" />

            <button class="w-full bg-blue-600 hover:bg-blue-500 text-white font-bold py-2 rounded-lg text-sm transition-colors">
              Enable Alerts
            </button>
            <p class="text-[10px] text-slate-500 text-center mt-3">We value your privacy. Unsubscribe at any time.</p>
          </div>

          <!-- Shipment Details -->
          <div class="bg-[#1e293b] border border-white/5 rounded-2xl p-6">
            <h3 class="text-xs font-bold text-slate-500 uppercase tracking-wider mb-4">Shipment Details</h3>
            <div class="space-y-4">
              <div class="flex justify-between items-center py-2 border-b border-white/5">
                <span class="text-sm text-slate-400">Service Type</span>
                <span class="text-sm font-medium text-white">{{ shipment.details.service }}</span>
              </div>
              <div class="flex justify-between items-center py-2 border-b border-white/5">
                <span class="text-sm text-slate-400">Weight</span>
                <span class="text-sm font-medium text-white">{{ shipment.details.weight }}</span>
              </div>
              <div class="flex justify-between items-center py-2 border-b border-white/5">
                <span class="text-sm text-slate-400">Dimensions</span>
                <span class="text-sm font-medium text-white">{{ shipment.details.dimensions }}</span>
              </div>
              <div class="flex justify-between items-center py-2">
                <span class="text-sm text-slate-400">Total Pieces</span>
                <span class="text-sm font-medium text-white">{{ shipment.details.pieces }}</span>
              </div>
            </div>
          </div>

          <!-- Help Card -->
          <div class="bg-[#1e293b] border border-white/5 rounded-2xl p-6 relative overflow-hidden">
            <div class="absolute top-0 right-0 p-4 opacity-10">
              <MessageCircle class="h-24 w-24 text-blue-500" />
            </div>
            <div class="relative z-10">
              <div class="bg-blue-500/20 w-10 h-10 rounded-full flex items-center justify-center mb-4">
                <MessageCircle class="h-5 w-5 text-blue-400" />
              </div>
              <h3 class="font-bold text-white text-sm mb-1">Need help with this?</h3>
              <p class="text-xs text-slate-400 mb-4">Our support team is online 24/7 for instant assistance.</p>
              <button class="w-full bg-slate-700 hover:bg-slate-600 text-white font-bold py-2 rounded-lg text-sm transition-colors">
                Start Live Chat
              </button>
            </div>
          </div>
        </div>
      </div>
    </main>

    <footer class="border-t border-white/5 bg-[#0f172a] py-8 mt-12">
      <div class="container mx-auto px-4 text-center">
        <p class="text-slate-500 text-sm mb-4">Powered by <span class="font-bold text-white">TransitTrack</span></p>
        <div class="flex justify-center gap-6 text-xs text-slate-600">
          <a href="#" class="hover:text-slate-400">Legal Terms</a>
          <a href="#" class="hover:text-slate-400">Privacy Policy</a>
          <a href="#" class="hover:text-slate-400">Cookies</a>
          <a href="#" class="hover:text-slate-400">Branch Locator</a>
        </div>
        <p class="text-[10px] text-slate-700 mt-6">© 2023 Cargo Express Logistics Inc. All rights reserved. International Freight Forwarding License #992384.</p>
      </div>
    </footer>
  </div>
</template>

<style scoped>
@keyframes dash {
  to {
    stroke-dashoffset: -100;
  }
}
</style>