<script setup lang="ts">
import { ref, computed } from 'vue'
import {
  Truck,
  Check,
  ChevronRight,
  Shield,
  Clock,
  ArrowRight,
  Upload,
  CreditCard,
  Smartphone,
  Landmark,
  FileText
} from 'lucide-vue-next'

definePageMeta({
  layout: 'public'
})

const steps = [
  { id: 1, label: 'Profile' },
  { id: 2, label: 'Branding' },
  { id: 3, label: 'Rates' },
  { id: 4, label: 'Confirmation' }
]

const currentStep = ref(1)

// Step 1 Data
const profileData = ref({
  legalName: '',
  workspaceUrl: '',
  industry: ''
})

// Step 2 Data
const brandingData = ref({
  primaryColor: '#139CEC',
  font: 'Inter'
})

// Step 3 Data
const billingData = ref({
  method: 'bank', // 'momo' | 'card' | 'bank'
})

const nextStep = () => {
  if (currentStep.value < 4) {
    currentStep.value++
  }
}

const prevStep = () => {
  if (currentStep.value > 1) {
    currentStep.value--
  }
}
</script>

<template>
  <div class="min-h-screen bg-slate-50 font-sans">
    <!-- Header -->
    <header class="bg-white border-b border-slate-200 h-16 px-8 flex items-center justify-between">
      <div class="flex items-center gap-2 font-bold text-xl text-slate-900">
        <div class="bg-blue-500 p-1.5 rounded-lg">
          <Truck class="h-5 w-5 text-white" />
        </div>
        TransitTrack
      </div>
      <div class="text-sm text-slate-500">
        Need help? <a href="#" class="text-blue-500 hover:underline">Contact Support</a>
      </div>
    </header>

    <main class="max-w-4xl mx-auto py-12 px-4">
      <!-- Stepper -->
      <div class="mb-12">
        <div class="flex justify-between items-center relative">
          <!-- Progress Line -->
          <div class="absolute left-0 top-4 w-full h-0.5 bg-slate-200 -z-10"></div>
          <div
            class="absolute left-0 top-4 h-0.5 bg-blue-500 -z-10 transition-all duration-500"
            :style="{ width: `${((currentStep - 1) / 3) * 100}%` }"
          ></div>

          <div v-for="step in steps" :key="step.id" class="flex flex-col items-center gap-2">
            <div
              class="w-8 h-8 rounded-full flex items-center justify-center font-bold text-sm transition-colors duration-300"
              :class="[
                step.id < currentStep ? 'bg-blue-500 text-white' :
                step.id === currentStep ? 'bg-blue-500 text-white ring-4 ring-blue-100' : 'bg-white border-2 border-slate-200 text-slate-400'
              ]"
            >
              <Check v-if="step.id < currentStep" class="h-4 w-4" />
              <span v-else>{{ step.id }}</span>
            </div>
            <span
              class="text-xs font-medium transition-colors duration-300"
              :class="step.id <= currentStep ? 'text-blue-600' : 'text-slate-400'"
            >
              {{ step.label }}
            </span>
          </div>
        </div>
      </div>

      <!-- Step Content -->
      <Card class="shadow-xl border-none overflow-hidden">
        <div class="p-8 md:p-12">
          <!-- Step 1: Profile -->
          <div v-if="currentStep === 1" class="max-w-lg mx-auto space-y-8">
            <div class="text-center space-y-2">
              <h1 class="text-2xl font-bold text-slate-900">Set up your business profile</h1>
              <p class="text-slate-500">Welcome to TransitTrack. Let's start by configuring your freight forwarder workspace details.</p>
            </div>

            <div class="space-y-6">
              <div class="space-y-2">
                <label class="text-sm font-bold text-slate-700">Company Legal Name</label>
                <Input v-model="profileData.legalName" placeholder="e.g. Global Logistics Inc." class="h-12" />
              </div>

              <div class="space-y-2">
                <label class="text-sm font-bold text-slate-700">Workspace URL</label>
                <div class="flex rounded-md shadow-sm">
                  <Input v-model="profileData.workspaceUrl" placeholder="companyname" class="h-12 rounded-r-none border-r-0 focus-visible:ring-0" />
                  <div class="flex items-center px-4 bg-slate-100 border border-l-0 border-slate-200 rounded-r-md text-slate-500 text-sm font-medium">
                    .transittrack.com
                  </div>
                </div>
                <p class="text-xs text-slate-400 flex items-center gap-1">
                  <span class="inline-block w-3 h-3 rounded-full bg-slate-200 text-slate-500 flex items-center justify-center text-[8px]">i</span>
                  This will be your unique address for team members to log in.
                </p>
              </div>

              <div class="space-y-2">
                <label class="text-sm font-bold text-slate-700">Primary Industry Segment</label>
                <Select v-model="profileData.industry">
                  <SelectTrigger class="h-12">
                    <SelectValue placeholder="Select your segment" />
                  </SelectTrigger>
                  <SelectContent>
                    <SelectItem value="freight">Freight Forwarding</SelectItem>
                    <SelectItem value="ecom">E-commerce Logistics</SelectItem>
                    <SelectItem value="trucking">Trucking & Haulage</SelectItem>
                  </SelectContent>
                </Select>
              </div>
            </div>

            <div class="flex items-center justify-between pt-4">
              <Button variant="ghost" class="text-slate-500 hover:text-slate-900">Cancel</Button>
              <Button class="bg-blue-500 hover:bg-blue-600 text-white px-8 h-12 font-bold" @click="nextStep">
                Next Step <ArrowRight class="ml-2 h-4 w-4" />
              </Button>
            </div>
          </div>

          <!-- Step 2: Branding -->
          <div v-if="currentStep === 2" class="grid grid-cols-1 lg:grid-cols-12 gap-12">
            <!-- Left: Controls -->
            <div class="lg:col-span-5 space-y-8">
              <div>
                <h2 class="text-2xl font-bold text-slate-900">Brand Identity</h2>
                <p class="text-slate-500 mt-2">Customize how your customers see your business in the tracking portal.</p>
              </div>

              <div class="space-y-4">
                <label class="text-xs font-bold text-slate-500 uppercase tracking-wider">Company Logo</label>
                <div class="border-2 border-dashed border-slate-200 rounded-xl p-8 flex flex-col items-center justify-center text-center cursor-pointer hover:border-blue-500 hover:bg-blue-50 transition-colors group">
                  <div class="h-10 w-10 bg-blue-100 rounded-full flex items-center justify-center mb-3 group-hover:bg-blue-200">
                    <Upload class="h-5 w-5 text-blue-600" />
                  </div>
                  <div class="text-sm font-medium text-slate-900">Click to upload or drag and drop</div>
                  <div class="text-xs text-slate-500 mt-1">SVG, PNG or JPG (max. 800x400px)</div>
                </div>
              </div>

              <div class="space-y-4">
                <label class="text-xs font-bold text-slate-500 uppercase tracking-wider">Primary Brand Color</label>
                <div class="flex gap-3">
                  <div class="relative">
                    <Input v-model="brandingData.primaryColor" class="pl-10 font-mono uppercase w-32" />
                    <div class="absolute left-3 top-2.5 w-4 h-4 rounded-full border border-slate-200" :style="{ backgroundColor: brandingData.primaryColor }"></div>
                  </div>
                  <div class="flex gap-2">
                    <button class="w-10 h-10 rounded-full bg-[#139CEC] ring-2 ring-offset-2 ring-blue-500"></button>
                    <button class="w-10 h-10 rounded-full bg-[#0EA5E9] hover:ring-2 hover:ring-offset-2 hover:ring-slate-200"></button>
                    <button class="w-10 h-10 rounded-full bg-[#8B5CF6] hover:ring-2 hover:ring-offset-2 hover:ring-slate-200"></button>
                    <button class="w-10 h-10 rounded-full bg-[#EC4899] hover:ring-2 hover:ring-offset-2 hover:ring-slate-200"></button>
                    <button class="w-10 h-10 rounded-full bg-[#F59E0B] hover:ring-2 hover:ring-offset-2 hover:ring-slate-200"></button>
                    <button class="w-10 h-10 rounded-full bg-[#10B981] hover:ring-2 hover:ring-offset-2 hover:ring-slate-200"></button>
                  </div>
                </div>
              </div>

              <div class="space-y-4">
                <label class="text-xs font-bold text-slate-500 uppercase tracking-wider">Typography</label>
                <div class="space-y-3">
                  <div class="flex items-center p-4 border-2 border-blue-500 bg-blue-50/50 rounded-lg cursor-pointer">
                    <div class="h-4 w-4 rounded-full border-[5px] border-blue-500 bg-white mr-3"></div>
                    <div>
                      <div class="font-bold text-slate-900">Inter</div>
                      <div class="text-xs text-slate-500">Modern & Clean (Default)</div>
                    </div>
                  </div>
                  <div class="flex items-center p-4 border border-slate-200 rounded-lg cursor-pointer hover:border-slate-300">
                    <div class="h-4 w-4 rounded-full border border-slate-300 mr-3"></div>
                    <div>
                      <div class="font-bold text-slate-900 font-serif">Roboto Slab</div>
                      <div class="text-xs text-slate-500">Professional & Classic</div>
                    </div>
                  </div>
                  <div class="flex items-center p-4 border border-slate-200 rounded-lg cursor-pointer hover:border-slate-300">
                    <div class="h-4 w-4 rounded-full border border-slate-300 mr-3"></div>
                    <div>
                      <div class="font-bold text-slate-900 font-mono">JetBrains Mono</div>
                      <div class="text-xs text-slate-500">Tech-focused & Structured</div>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- Right: Preview -->
            <div class="lg:col-span-7 bg-slate-900 rounded-2xl p-8 border border-slate-800 relative overflow-hidden">
              <div class="flex items-center justify-between mb-6">
                <Badge variant="secondary" class="bg-blue-500/20 text-blue-400 border-0">LIVE PREVIEW</Badge>
                <div class="flex gap-2">
                  <div class="w-8 h-8 rounded bg-slate-800 flex items-center justify-center text-slate-400">
                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="3" width="20" height="14" rx="2" ry="2"></rect><line x1="8" y1="21" x2="16" y2="21"></line><line x1="12" y1="17" x2="12" y2="21"></line></svg>
                  </div>
                  <div class="w-8 h-8 rounded bg-slate-800/50 flex items-center justify-center text-slate-600">
                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="5" y="2" width="14" height="20" rx="2" ry="2"></rect><line x1="12" y1="18" x2="12.01" y2="18"></line></svg>
                  </div>
                </div>
              </div>

              <div class="text-white font-bold mb-4">Customer Tracking Portal</div>

              <!-- Browser Mockup -->
              <div class="bg-slate-800 rounded-lg overflow-hidden border border-slate-700 shadow-2xl">
                <div class="bg-slate-900 px-4 py-3 flex items-center gap-4 border-b border-slate-700">
                  <div class="flex gap-1.5">
                    <div class="w-3 h-3 rounded-full bg-red-500/50"></div>
                    <div class="w-3 h-3 rounded-full bg-amber-500/50"></div>
                    <div class="w-3 h-3 rounded-full bg-green-500/50"></div>
                  </div>
                  <div class="flex-1 bg-slate-800 rounded px-3 py-1 text-[10px] text-slate-500 font-mono text-center">
                    portal.transittrack.com/yourbrand
                  </div>
                </div>
                <div class="bg-slate-900 p-8 min-h-[300px]">
                  <div class="flex justify-between items-center mb-12">
                    <div class="flex items-center gap-2">
                      <div class="bg-blue-500 p-1 rounded">
                        <Truck class="h-3 w-3 text-white" />
                      </div>
                      <span class="font-bold text-sm text-white">Your Logo</span>
                    </div>
                    <div class="flex gap-4">
                      <div class="w-16 h-2 bg-slate-800 rounded"></div>
                      <div class="w-8 h-8 rounded-full bg-slate-800"></div>
                    </div>
                  </div>

                  <div class="text-center max-w-md mx-auto space-y-6">
                    <h3 class="text-xl font-bold text-white">Track your shipment</h3>
                    <div class="flex gap-2">
                      <div class="flex-1 bg-slate-800 border border-slate-700 rounded h-10 px-3 flex items-center text-xs text-slate-500">
                        Enter Tracking ID (e.g. TRK-92810)
                      </div>
                      <div class="bg-blue-500 rounded h-10 px-4 flex items-center text-xs font-bold text-white">
                        Track
                      </div>
                    </div>
                  </div>

                  <div class="mt-12 bg-slate-800/50 rounded-lg p-4 border border-slate-700/50 flex gap-4">
                    <div class="w-1/2 space-y-4">
                      <div class="flex justify-between items-center">
                        <Badge variant="outline" class="bg-blue-500/10 text-blue-400 border-blue-500/20 text-[10px]">IN TRANSIT</Badge>
                        <span class="text-[10px] text-slate-500">Est. Oct 24</span>
                      </div>
                      <div class="text-sm font-bold text-white">SHA to LAX · Container #291</div>
                      <div class="h-1 bg-slate-700 rounded-full overflow-hidden">
                        <div class="h-full w-1/3 bg-blue-500"></div>
                      </div>
                      <div class="flex justify-between text-[10px] text-slate-500 pt-2">
                        <div>
                          <div class="text-slate-400">DELIVERED</div>
                          <div>LHR to JFK · Box #882</div>
                        </div>
                        <div>Oct 18</div>
                      </div>
                    </div>
                    <div class="w-1/2 bg-slate-700/50 rounded flex items-center justify-center relative overflow-hidden">
                      <div class="absolute inset-0 bg-slate-800 opacity-50"></div>
                      <!-- Simplified Map Dots -->
                      <div class="relative w-full h-full">
                        <div class="absolute top-1/2 left-1/4 w-2 h-2 bg-blue-500 rounded-full ring-4 ring-blue-500/20"></div>
                        <div class="absolute top-1/3 right-1/4 w-1.5 h-1.5 bg-slate-600 rounded-full"></div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <div class="lg:col-span-12 flex justify-between pt-8 border-t border-slate-200">
              <Button variant="outline" @click="prevStep">Back</Button>
              <Button class="bg-blue-500 hover:bg-blue-600 text-white px-8" @click="nextStep">
                Continue to Integration
              </Button>
            </div>
          </div>

          <!-- Step 3: Billing -->
          <div v-if="currentStep === 3" class="space-y-8">
            <div>
              <h2 class="text-2xl font-bold text-slate-900">Subscription & Billing</h2>
              <p class="text-slate-500 mt-2">Finalize your plan to start tracking freight and managing your operations.</p>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-12 gap-8">
              <div class="lg:col-span-8 space-y-8">
                <div class="space-y-4">
                  <h3 class="font-bold text-slate-900 flex items-center gap-2">
                    <CreditCard class="h-5 w-5 text-blue-500" />
                    Select Payment Method
                  </h3>
                  <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                    <div
                      class="border rounded-xl p-4 cursor-pointer transition-all"
                      :class="billingData.method === 'momo' ? 'border-blue-500 bg-blue-50/50 ring-1 ring-blue-500' : 'border-slate-200 hover:border-slate-300'"
                      @click="billingData.method = 'momo'"
                    >
                      <div class="flex justify-between mb-4">
                        <Smartphone class="h-6 w-6 text-slate-700" />
                        <div class="w-4 h-4 rounded-full border flex items-center justify-center" :class="billingData.method === 'momo' ? 'border-blue-500' : 'border-slate-300'">
                          <div v-if="billingData.method === 'momo'" class="w-2 h-2 bg-blue-500 rounded-full"></div>
                        </div>
                      </div>
                      <div class="font-bold text-sm">Mobile Money</div>
                      <div class="text-xs text-slate-500 mt-1">MTN, Orange, AirtelTigo</div>
                    </div>

                    <div
                      class="border rounded-xl p-4 cursor-pointer transition-all"
                      :class="billingData.method === 'card' ? 'border-blue-500 bg-blue-50/50 ring-1 ring-blue-500' : 'border-slate-200 hover:border-slate-300'"
                      @click="billingData.method = 'card'"
                    >
                      <div class="flex justify-between mb-4">
                        <CreditCard class="h-6 w-6 text-slate-700" />
                        <div class="w-4 h-4 rounded-full border flex items-center justify-center" :class="billingData.method === 'card' ? 'border-blue-500' : 'border-slate-300'">
                          <div v-if="billingData.method === 'card'" class="w-2 h-2 bg-blue-500 rounded-full"></div>
                        </div>
                      </div>
                      <div class="font-bold text-sm">Card / Online</div>
                      <div class="text-xs text-slate-500 mt-1">Visa, Mastercard, Stripe</div>
                    </div>

                    <div
                      class="border rounded-xl p-4 cursor-pointer transition-all"
                      :class="billingData.method === 'bank' ? 'border-blue-500 bg-blue-50/50 ring-1 ring-blue-500' : 'border-slate-200 hover:border-slate-300'"
                      @click="billingData.method = 'bank'"
                    >
                      <div class="flex justify-between mb-4">
                        <Landmark class="h-6 w-6 text-blue-600" />
                        <div class="w-4 h-4 rounded-full border flex items-center justify-center" :class="billingData.method === 'bank' ? 'border-blue-500' : 'border-slate-300'">
                          <div v-if="billingData.method === 'bank'" class="w-2 h-2 bg-blue-500 rounded-full"></div>
                        </div>
                      </div>
                      <div class="font-bold text-sm">Bank Transfer</div>
                      <div class="text-xs text-slate-500 mt-1">Direct wire or manual deposit</div>
                    </div>
                  </div>
                </div>

                <div v-if="billingData.method === 'bank'" class="bg-slate-900 rounded-xl p-6 text-white space-y-6">
                  <div class="text-xs font-bold text-slate-500 uppercase tracking-wider">Bank Transfer Instructions</div>
                  <div class="grid grid-cols-2 gap-8">
                    <div>
                      <div class="text-xs text-slate-400 mb-1">Bank Name</div>
                      <div class="font-medium">Standard Chartered Bank Africa</div>
                    </div>
                    <div>
                      <div class="text-xs text-slate-400 mb-1">Account Name</div>
                      <div class="font-medium text-blue-400">TransitTrack Solutions Ltd.</div>
                    </div>
                    <div>
                      <div class="text-xs text-slate-400 mb-1">Account Number / IBAN</div>
                      <div class="font-mono text-sm">GH12 STCB 0100 2938 4756 01</div>
                    </div>
                    <div>
                      <div class="text-xs text-slate-400 mb-1">Reference Code (Required)</div>
                      <div class="font-mono font-bold">TR-99420-INV</div>
                    </div>
                  </div>
                </div>

                <div class="space-y-4">
                  <h3 class="font-bold text-slate-900 flex items-center gap-2">
                    <Upload class="h-5 w-5 text-blue-500" />
                    Upload Proof of Payment
                  </h3>
                  <div class="border-2 border-dashed border-slate-200 rounded-xl py-12 flex flex-col items-center justify-center bg-slate-50">
                    <div class="h-12 w-12 bg-blue-100 rounded-full flex items-center justify-center mb-4">
                      <FileText class="h-6 w-6 text-blue-600" />
                    </div>
                    <div class="font-medium text-slate-900">Drag and drop your receipt</div>
                    <div class="text-sm text-slate-500 mt-1">Supports PDF, JPG, or PNG (Max 5MB)</div>
                    <Button variant="outline" class="mt-6">Browse Files</Button>
                  </div>
                </div>

                <div class="bg-blue-50 border border-blue-100 rounded-lg p-4 flex gap-3">
                  <div class="text-blue-500 mt-0.5">
                    <div class="w-4 h-4 rounded-full bg-blue-500 text-white flex items-center justify-center text-xs font-bold">i</div>
                  </div>
                  <div>
                    <div class="text-sm font-bold text-blue-900">Pending Review</div>
                    <div class="text-xs text-blue-700 mt-1">Once uploaded, our billing team will verify your transaction within 12-24 business hours. You'll receive an email notification.</div>
                  </div>
                </div>
              </div>

              <div class="lg:col-span-4">
                <div class="bg-slate-900 rounded-xl overflow-hidden text-white sticky top-8">
                  <div class="p-6 bg-blue-600">
                    <div class="text-sm font-medium opacity-90">Plan Summary</div>
                    <div class="text-xl font-bold mt-1">Professional Tier</div>
                  </div>
                  <div class="p-6 space-y-6">
                    <div class="bg-slate-800 rounded-lg p-4 flex items-center gap-4">
                      <div class="h-10 w-10 bg-blue-500/20 text-blue-400 rounded flex items-center justify-center">
                        <User class="h-5 w-5" />
                      </div>
                      <div>
                        <div class="text-xs text-slate-400">Capacity</div>
                        <div class="font-bold text-sm">Up to 25 Users</div>
                      </div>
                    </div>

                    <div class="space-y-3 text-sm border-b border-slate-800 pb-6">
                      <div class="flex justify-between">
                        <span class="text-slate-400">Monthly Subscription</span>
                        <span>$199.00</span>
                      </div>
                      <div class="flex justify-between text-green-400">
                        <span>African Regional Discount</span>
                        <span>-$20.00</span>
                      </div>
                      <div class="flex justify-between">
                        <span class="text-slate-400">Setup Fee (One-time)</span>
                        <span>$49.00</span>
                      </div>
                    </div>

                    <div>
                      <div class="flex justify-between items-end mb-1">
                        <span class="text-xs font-bold text-slate-400 uppercase tracking-wider">Total Amount</span>
                        <span class="text-3xl font-bold text-blue-400">$228.00</span>
                      </div>
                      <div class="text-right text-[10px] text-slate-500 italic">Renews Sep 12, 2024</div>
                    </div>

                    <div class="flex items-center gap-2 text-[10px] text-slate-500 justify-center pt-2">
                      <Shield class="h-3 w-3" /> Secure checkout powered by TransitTrack
                    </div>
                  </div>

                  <div class="bg-slate-950 p-4 flex gap-3 items-center">
                    <div class="h-8 w-8 rounded-full bg-slate-800 flex items-center justify-center text-xs font-bold">JD</div>
                    <div class="text-[10px] text-slate-400 leading-tight">
                      "The direct bank transfer was easy for our logistics team."
                      <div class="text-slate-500 mt-0.5">— Koffi A., Ghana Forwarding</div>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <div class="flex justify-between items-center pt-8 border-t border-slate-200">
              <Button variant="ghost" class="text-slate-500" @click="prevStep">
                <ArrowRight class="h-4 w-4 rotate-180 mr-2" /> Back to Pricing
              </Button>
              <div class="flex items-center gap-4">
                <div class="text-right">
                  <div class="text-[10px] font-bold text-slate-500 uppercase">Next Step</div>
                  <div class="text-sm font-bold text-slate-900">ACCOUNT VERIFICATION</div>
                </div>
                <Button class="bg-blue-500 hover:bg-blue-600 text-white px-6 h-12" @click="nextStep">
                  Complete Setup <CheckCircle class="ml-2 h-4 w-4" />
                </Button>
              </div>
            </div>
          </div>

          <!-- Step 4: Confirmation (Dashboard Preview) -->
          <div v-if="currentStep === 4" class="max-w-3xl mx-auto">
            <div class="text-center space-y-6 mb-12">
              <div class="h-16 w-16 bg-slate-900 rounded-2xl flex items-center justify-center mx-auto shadow-xl">
                <div class="text-blue-500">🚀</div>
              </div>
              <div>
                <h1 class="text-4xl font-bold text-slate-900 mb-4">
                  Welcome aboard, <span class="text-blue-500">Global Logistics Inc.</span>
                </h1>
                <p class="text-slate-500 max-w-xl mx-auto">
                  Your workspace is ready. We've configured your tenant environment with your preferred settings. You're now ready to streamline your freight operations.
                </p>
              </div>
            </div>

            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div class="bg-slate-900 rounded-2xl p-8 text-white md:col-span-2 border border-slate-800">
                <label class="text-xs font-bold text-blue-400 uppercase tracking-wider mb-4 block">Your Unique Portal URL</label>
                <div class="flex gap-2">
                  <div class="flex-1 bg-slate-950 rounded-lg border border-slate-800 px-4 py-3 font-mono text-sm text-slate-300">
                    global-logistics.transittrack.io
                  </div>
                  <Button variant="secondary" class="bg-slate-800 text-white hover:bg-slate-700">Copy</Button>
                </div>
                <p class="text-xs text-slate-500 mt-3">Share this link with your team to log in to the dashboard.</p>

                <div class="mt-8 flex gap-4">
                  <Button class="bg-blue-500 hover:bg-blue-600 text-white h-12 px-8 flex-1">
                    Go to Dashboard <ArrowRight class="ml-2 h-4 w-4" />
                  </Button>
                  <Button variant="outline" class="h-12 border-slate-700 text-slate-300 hover:bg-slate-800 hover:text-white flex-1">
                    Download Config Summary
                  </Button>
                </div>
              </div>

              <!-- Quick Actions -->
              <div class="bg-slate-900 rounded-xl p-6 border border-slate-800 group hover:border-blue-500/50 transition-colors cursor-pointer">
                <div class="h-10 w-10 bg-emerald-500/10 rounded-lg flex items-center justify-center mb-4 text-emerald-500">
                  <User class="h-5 w-5" />
                </div>
                <h3 class="font-bold text-white mb-2">Invite Staff</h3>
                <p class="text-sm text-slate-400 mb-4">Bring your team into the fold. Assign dispatcher, billing, and admin roles.</p>
                <div class="text-sm font-bold text-blue-400 flex items-center group-hover:gap-2 transition-all">
                  Start Inviting <ChevronRight class="h-4 w-4 ml-1" />
                </div>
              </div>

              <div class="bg-slate-900 rounded-xl p-6 border border-slate-800 group hover:border-blue-500/50 transition-colors cursor-pointer">
                <div class="h-10 w-10 bg-amber-500/10 rounded-lg flex items-center justify-center mb-4 text-amber-500">
                  <Truck class="h-5 w-5" />
                </div>
                <h3 class="font-bold text-white mb-2">Create Shipment</h3>
                <p class="text-sm text-slate-400 mb-4">Get moving immediately by logging your first freight and assigning a carrier.</p>
                <div class="text-sm font-bold text-blue-400 flex items-center group-hover:gap-2 transition-all">
                  New Shipment <ChevronRight class="h-4 w-4 ml-1" />
                </div>
              </div>
            </div>
          </div>
        </div>
      </Card>

      <div class="mt-12 flex justify-center gap-8 text-xs text-slate-400">
        <div class="flex items-center gap-2">
          <Shield class="h-4 w-4" /> ENTERPRISE GRADE SECURITY
        </div>
        <div class="flex items-center gap-2">
          <CheckCircle class="h-4 w-4" /> GDPR COMPLIANT
        </div>
        <div class="flex items-center gap-2">
          <Clock class="h-4 w-4" /> 99.9% UPTIME SLA
        </div>
      </div>

      <footer class="mt-12 text-center text-xs text-slate-400">
        © 2024 TransitTrack SaaS. All rights reserved.
      </footer>
    </main>
  </div>
</template>
