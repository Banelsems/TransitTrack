<template>
  <div>
    <!-- Tenant Landing Page (Existing) -->
    <NuxtLayout name="public" v-if="tenant">
      <div class="space-y-12">
        <!-- Hero Section -->
      <section class="relative overflow-hidden rounded-2xl md:rounded-3xl border shadow-lg group h-[300px] sm:h-[350px] md:h-[400px] flex items-center">
         <!-- Background Image/Gradient -->
         <div class="absolute inset-0 transition-transform duration-700 group-hover:scale-105" :style="heroStyle"></div>
         <div class="absolute inset-0 bg-black/50 backdrop-blur-[2px]"></div>

         <div class="relative z-10 p-8 md:p-16 flex flex-col items-start gap-6 w-full">
           <div class="space-y-2">
             <UiBadge variant="secondary" class="bg-white/20 text-white hover:bg-white/30 backdrop-blur-md border-white/10 px-3 py-1">Transitaire</UiBadge>
             <h1 class="text-4xl font-extrabold tracking-tight text-white lg:text-5xl drop-shadow-md">
               {{ tenant?.name ?? 'TransitTrack' }}
             </h1>
             <p v-if="tenant?.description" class="max-w-2xl text-lg text-white/90 leading-relaxed drop-shadow-sm">
               {{ tenant.description }}
             </p>
           </div>

           <div class="flex flex-wrap gap-4 pt-4">
             <UiButton as="NuxtLink" to="/track" size="lg" class="bg-white text-slate-900 hover:bg-white/90 shadow-xl shadow-white/10 font-bold px-8">
               Suivre mon colis
             </UiButton>
             <UiButton
               v-if="tenant?.whatsapp_number"
               as="a"
               :href="waLink"
               target="_blank"
               rel="noreferrer"
               variant="outline"
               size="lg"
               class="border-white/30 bg-white/10 text-white hover:bg-white/20 hover:text-white backdrop-blur-md px-6"
             >
               Contacter sur WhatsApp
             </UiButton>
             <UiButton
               as="NuxtLink"
               to="/onboarding"
               size="lg"
               class="bg-blue-600 text-white hover:bg-blue-700 shadow-xl shadow-blue-600/20 font-bold px-8"
             >
               S'inscrire (SaaS)
             </UiButton>
           </div>
         </div>
      </section>

      <!-- Contact Grid -->
      <section class="grid gap-6 md:grid-cols-3" id="contact">
        <AddressCard
          v-if="tenant?.address_china"
          title="Chine"
          :address="tenant.address_china"
          class="glass hover:shadow-xl transition-all duration-300"
        />
        <AddressCard
          v-if="tenant?.address_local"
          title="Local"
          :address="tenant.address_local"
          class="glass hover:shadow-xl transition-all duration-300"
        />

        <UiCard class="glass hover:shadow-xl transition-all duration-300 border-primary/20">
          <div class="p-6 space-y-4">
            <h3 class="font-semibold text-lg flex items-center gap-2">
              Contact
            </h3>
            <div class="space-y-3 text-sm text-muted-foreground">
              <div v-if="tenant?.phone_china" class="flex justify-between border-b border-dashed pb-2">
                <span>Chine:</span>
                <span class="font-medium text-foreground">{{ tenant.phone_china }}</span>
              </div>
              <div v-if="tenant?.phone_local" class="flex justify-between border-b border-dashed pb-2">
                <span>Local:</span>
                <span class="font-medium text-foreground">{{ tenant.phone_local }}</span>
              </div>
              <div v-if="tenant?.working_hours" class="pt-2 text-xs text-center text-muted-foreground">
                Horaires: {{ tenant.working_hours }}
              </div>
            </div>

            <UiButton
              v-if="tenant?.whatsapp_number"
              as="a"
              :href="waLink"
              target="_blank"
              rel="noreferrer"
              class="w-full mt-4"
            >
              WhatsApp
            </UiButton>
          </div>
        </UiCard>
      </section>

      <!-- Rates Section -->
      <section id="rates" class="space-y-6">
        <div class="flex items-end justify-between border-b pb-4">
          <div>
            <h2 class="text-2xl font-bold tracking-tight">Tarifs</h2>
            <p class="text-muted-foreground">Grille tarifaire publique</p>
          </div>
        </div>

        <RateTable :rates="rates" :whatsapp-number="tenant?.whatsapp_number ?? null" :button-color="brandColor" />
      </section>
    </div>
    </NuxtLayout>

    <!-- SaaS Landing Page (New) -->
    <div v-else class="min-h-screen bg-[#0f172a] text-white font-sans overflow-x-hidden">
      <!-- Navbar -->
      <nav class="fixed top-0 w-full z-50 bg-[#0f172a]/80 backdrop-blur-lg border-b border-white/5">
        <div class="container mx-auto px-6 h-20 flex items-center justify-between">
          <div class="flex items-center gap-2">
            <div class="p-2 bg-blue-600 rounded-lg">
              <TruckIcon class="w-5 h-5 text-white" />
            </div>
            <span class="text-xl font-bold tracking-tight">TransitTrack</span>
          </div>

          <div class="hidden md:flex items-center gap-8 text-sm font-medium text-slate-300">
            <a href="#features" class="hover:text-white transition-colors">Features</a>
            <a href="#pricing" class="hover:text-white transition-colors">Pricing</a>
            <a href="#testimonials" class="hover:text-white transition-colors">Testimonials</a>
          </div>

          <div class="flex items-center gap-4">
            <NuxtLink to="/login" class="text-sm font-bold text-slate-300 hover:text-white transition-colors">Login</NuxtLink>
            <NuxtLink to="/onboarding" class="px-5 py-2.5 bg-blue-600 hover:bg-blue-500 text-white text-sm font-bold rounded-lg transition-all shadow-lg shadow-blue-600/20">
              Start Free Trial
            </NuxtLink>
          </div>
        </div>
      </nav>

      <!-- Hero Section -->
      <section class="pt-32 pb-20 relative">
        <div class="container mx-auto px-6 grid lg:grid-cols-2 gap-12 items-center">
          <div class="space-y-8">
            <div class="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-blue-500/10 border border-blue-500/20 text-blue-400 text-xs font-bold uppercase tracking-wider">
              <span class="w-2 h-2 rounded-full bg-blue-400 animate-pulse"></span>
              The Future of Global Logistics
            </div>
            <h1 class="text-5xl lg:text-6xl font-extrabold leading-tight">
              Revolutionize <br />
              your <span class="text-blue-500">Transit</span> <br />
              <span class="text-blue-500">Business</span>
            </h1>
            <p class="text-lg text-slate-400 leading-relaxed max-w-xl">
              The all-in-one multi-tenant platform designed for modern international freight forwarders. Scale faster, track better, and automate your entire logistics lifecycle.
            </p>
            <div class="flex gap-4">
              <NuxtLink to="/onboarding" class="px-8 py-4 bg-blue-600 hover:bg-blue-500 text-white font-bold rounded-xl transition-all shadow-xl shadow-blue-600/20 flex items-center gap-2">
                Start Free Trial <ArrowRightIcon class="w-4 h-4" />
              </NuxtLink>
              <button class="px-8 py-4 bg-[#1e293b] hover:bg-slate-800 text-white font-bold rounded-xl border border-slate-700 transition-all">
                Book a Demo
              </button>
            </div>
            <div class="flex items-center gap-4 pt-4">
              <div class="flex -space-x-3">
                <img src="https://i.pravatar.cc/100?u=1" class="w-10 h-10 rounded-full border-2 border-[#0f172a]" />
                <img src="https://i.pravatar.cc/100?u=2" class="w-10 h-10 rounded-full border-2 border-[#0f172a]" />
                <img src="https://i.pravatar.cc/100?u=3" class="w-10 h-10 rounded-full border-2 border-[#0f172a]" />
              </div>
              <div class="text-sm">
                <div class="flex text-amber-400 text-xs mb-0.5">
                  <StarIcon v-for="i in 5" :key="i" class="w-3 h-3 fill-amber-400" />
                </div>
                <span class="text-slate-400">4.9/5 from 2,000+ reviews</span>
              </div>
            </div>
          </div>

          <div class="relative">
            <div class="absolute -inset-4 bg-blue-500/20 blur-3xl rounded-full opacity-50"></div>
            <div class="relative rounded-2xl overflow-hidden border border-slate-700 shadow-2xl bg-[#1e293b]">
              <img src="https://images.unsplash.com/photo-1586528116311-ad8dd3c8310d?auto=format&fit=crop&q=80&w=2000" class="w-full h-full object-cover opacity-80" />

              <!-- Floating UI Elements Mockup -->
              <div class="absolute bottom-6 left-6 right-6 bg-[#0f172a]/90 backdrop-blur border border-white/10 rounded-xl p-4">
                <div class="flex justify-between items-end">
                  <div>
                    <div class="text-xs text-slate-400 mb-1">Active Shipments</div>
                    <div class="h-2 w-48 bg-slate-700 rounded-full overflow-hidden">
                      <div class="h-full bg-blue-500 w-[75%]"></div>
                    </div>
                  </div>
                  <div class="text-right">
                    <div class="text-2xl font-bold text-white">1,284</div>
                    <div class="text-xs text-emerald-400 font-bold">+12.4%</div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      <!-- Trusted By -->
      <section class="py-12 border-y border-white/5 bg-[#0f172a]/50">
        <div class="container mx-auto px-6 text-center">
          <p class="text-xs font-bold text-slate-500 uppercase tracking-widest mb-8">Trusted by Global Leaders</p>
          <div class="flex flex-wrap justify-center gap-12 opacity-50 grayscale hover:opacity-100 transition-opacity duration-500">
            <!-- Logo Placeholders -->
            <div v-for="i in 5" :key="i" class="h-8 w-32 bg-white/10 rounded"></div>
          </div>
        </div>
      </section>

      <!-- Core Capabilities -->
      <section id="features" class="py-24">
        <div class="container mx-auto px-6">
          <div class="text-center max-w-3xl mx-auto mb-16">
            <span class="text-blue-500 font-bold text-sm uppercase tracking-wider">Core Capabilities</span>
            <h2 class="text-3xl lg:text-4xl font-extrabold text-white mt-3 mb-4">Designed for the future of global trade</h2>
            <p class="text-slate-400 text-lg">Powerful features built specifically for international freight forwarders looking to modernize their operations.</p>
          </div>

          <div class="grid md:grid-cols-3 gap-8">
            <div class="p-8 rounded-2xl bg-[#1e293b] border border-slate-800 hover:border-blue-500/50 transition-all group">
              <div class="w-12 h-12 bg-blue-500/10 rounded-xl flex items-center justify-center mb-6 group-hover:scale-110 transition-transform">
                <LayoutGridIcon class="w-6 h-6 text-blue-400" />
              </div>
              <h3 class="text-xl font-bold text-white mb-3">Multi-tenant Architecture</h3>
              <p class="text-slate-400 leading-relaxed">Manage multiple branches, regional offices, or sub-clients under one unified dashboard with secure data isolation.</p>
            </div>

            <div class="p-8 rounded-2xl bg-[#1e293b] border border-slate-800 hover:border-blue-500/50 transition-all group">
              <div class="w-12 h-12 bg-blue-500/10 rounded-xl flex items-center justify-center mb-6 group-hover:scale-110 transition-transform">
                <MapPinIcon class="w-6 h-6 text-blue-400" />
              </div>
              <h3 class="text-xl font-bold text-white mb-3">Real-time Tracking</h3>
              <p class="text-slate-400 leading-relaxed">End-to-end visibility across air, sea, and land with automated status updates and predictive delay alerts.</p>
            </div>

            <div class="p-8 rounded-2xl bg-[#1e293b] border border-slate-800 hover:border-blue-500/50 transition-all group">
              <div class="w-12 h-12 bg-blue-500/10 rounded-xl flex items-center justify-center mb-6 group-hover:scale-110 transition-transform">
                <SmartphoneIcon class="w-6 h-6 text-blue-400" />
              </div>
              <h3 class="text-xl font-bold text-white mb-3">Mobile-First App</h3>
              <p class="text-slate-400 leading-relaxed">Empower your field agents with our robust mobile application. Scan docs, update statuses, and communicate on the go.</p>
            </div>
          </div>
        </div>
      </section>

      <!-- Testimonials & Video -->
      <section class="py-24 bg-[#1e293b]/30">
        <div class="container mx-auto px-6 grid lg:grid-cols-2 gap-16 items-center">
          <div>
            <h2 class="text-3xl font-bold text-white mb-12">Trusted by industry veterans who demand excellence</h2>

            <div class="space-y-8">
              <div class="p-6 bg-[#1e293b] rounded-xl border border-slate-800 relative">
                <QuoteIcon class="absolute top-6 right-6 w-8 h-8 text-slate-700" />
                <p class="text-slate-300 italic mb-6">"TransitTrack has reduced our transit delays by 30%. The multi-tenancy feature allowed us to scale across 12 countries in record time."</p>
                <div class="flex items-center gap-4">
                  <img src="https://i.pravatar.cc/100?u=marcus" class="w-12 h-12 rounded-full border border-slate-600" />
                  <div>
                    <div class="font-bold text-white">Marcus Sterling</div>
                    <div class="text-xs text-slate-500">CTO, Global Logistics Corp</div>
                  </div>
                </div>
              </div>

              <div class="p-6 bg-[#1e293b] rounded-xl border border-slate-800 relative opacity-60 hover:opacity-100 transition-opacity">
                <p class="text-slate-300 italic mb-6">"Automating our documentation process was a game-changer. We saved over 40 hours of manual work per week per branch."</p>
                <div class="flex items-center gap-4">
                  <img src="https://i.pravatar.cc/100?u=elena" class="w-12 h-12 rounded-full border border-slate-600" />
                  <div>
                    <div class="font-bold text-white">Elena Rodriguez</div>
                    <div class="text-xs text-slate-500">Operations Director, SwiftFlow</div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <div class="relative group cursor-pointer">
            <div class="absolute inset-0 bg-blue-600/20 rounded-2xl transform rotate-3 group-hover:rotate-2 transition-transform"></div>
            <div class="relative rounded-2xl overflow-hidden shadow-2xl bg-black aspect-video">
              <img src="https://images.unsplash.com/photo-1494412574643-35d324698420?auto=format&fit=crop&q=80&w=1000" class="w-full h-full object-cover opacity-60" />
              <div class="absolute inset-0 flex items-center justify-center">
                <div class="w-20 h-20 bg-blue-600 rounded-full flex items-center justify-center shadow-xl shadow-blue-600/30 group-hover:scale-110 transition-transform">
                  <PlayIcon class="w-8 h-8 text-white ml-1" />
                </div>
              </div>
              <div class="absolute bottom-4 left-4 bg-black/60 backdrop-blur px-3 py-1 rounded text-xs font-bold text-white">
                See how TransitTrack works • 2:45
              </div>
            </div>
          </div>
        </div>
      </section>

      <!-- Global Map Section -->
      <section class="py-24 overflow-hidden">
        <div class="container mx-auto px-6 text-center">
          <h2 class="text-2xl font-bold text-white mb-12">Powering Freight Forwarders <span class="text-blue-500">Worldwide</span></h2>

          <div class="relative max-w-5xl mx-auto aspect-[2/1] bg-[#1e293b] rounded-3xl border border-slate-800 overflow-hidden group">
            <img
              src="https://api.mapbox.com/styles/v1/mapbox/dark-v10/static/0,20,1.5,0/1000x500?access_token=pk.eyJ1IjoiYmFuZWxzZW1zIiwiYSI6ImNrbjZ5b3Z5bzAxbjIydm81b3Z5b3Z5bzAifQ.1"
              class="w-full h-full object-cover opacity-40 mix-blend-screen"
            />
            <div class="absolute inset-0 bg-gradient-to-t from-[#0f172a] via-transparent to-transparent"></div>

            <!-- Pulse Points -->
            <div class="absolute top-[30%] left-[25%]">
              <div class="w-3 h-3 bg-blue-500 rounded-full animate-ping absolute"></div>
              <div class="w-3 h-3 bg-blue-500 rounded-full relative"></div>
            </div>
            <div class="absolute top-[40%] right-[30%]">
              <div class="w-3 h-3 bg-blue-500 rounded-full animate-ping absolute delay-300"></div>
              <div class="w-3 h-3 bg-blue-500 rounded-full relative"></div>
            </div>
            <div class="absolute bottom-[35%] right-[20%]">
              <div class="w-3 h-3 bg-blue-500 rounded-full animate-ping absolute delay-700"></div>
              <div class="w-3 h-3 bg-blue-500 rounded-full relative"></div>
            </div>
          </div>
        </div>
      </section>

      <!-- CTA Footer -->
      <section class="py-20 container mx-auto px-6">
        <div class="bg-gradient-to-r from-blue-600 to-cyan-500 rounded-3xl p-12 text-center relative overflow-hidden">
          <div class="absolute top-0 left-0 w-64 h-64 bg-white/10 rounded-full blur-3xl -translate-x-1/2 -translate-y-1/2"></div>

          <div class="relative z-10 max-w-3xl mx-auto">
            <h2 class="text-3xl md:text-4xl font-extrabold text-white mb-6">Ready to scale your forwarding operations?</h2>
            <p class="text-blue-100 text-lg mb-10">Join the thousands of forwarders who have already simplified their business with TransitTrack. Get started today.</p>
            <div class="flex flex-col sm:flex-row gap-4 justify-center">
              <button class="px-8 py-4 bg-white text-blue-600 font-bold rounded-xl hover:bg-blue-50 transition-colors shadow-xl">Start 14-Day Free Trial</button>
              <button class="px-8 py-4 bg-blue-700/50 text-white font-bold rounded-xl hover:bg-blue-700 border border-blue-400/30 transition-colors">View Pricing</button>
            </div>
            <p class="mt-6 text-xs text-blue-200">No credit card required. Cancel anytime.</p>
          </div>
        </div>
      </section>

      <!-- Footer -->
      <footer class="border-t border-slate-800 bg-[#0b1120] py-16">
        <div class="container mx-auto px-6">
          <div class="grid md:grid-cols-4 gap-12 mb-12">
            <div>
              <div class="flex items-center gap-2 mb-6">
                <div class="p-1.5 bg-blue-600 rounded">
                  <TruckIcon class="w-4 h-4 text-white" />
                </div>
                <span class="text-lg font-bold tracking-tight">TransitTrack</span>
              </div>
              <p class="text-slate-500 text-sm leading-relaxed">
                The modern platform for international freight forwarders. Simplifying logistics through technology.
              </p>
              <div class="flex gap-4 mt-6">
                <a href="#" class="text-slate-500 hover:text-white"><FacebookIcon class="w-5 h-5" /></a>
                <a href="#" class="text-slate-500 hover:text-white"><TwitterIcon class="w-5 h-5" /></a>
                <a href="#" class="text-slate-500 hover:text-white"><LinkedinIcon class="w-5 h-5" /></a>
              </div>
            </div>

            <div>
              <h4 class="font-bold text-white mb-6">Product</h4>
              <ul class="space-y-4 text-sm text-slate-500">
                <li><a href="#" class="hover:text-blue-400">Features</a></li>
                <li><a href="#" class="hover:text-blue-400">Integrations</a></li>
                <li><a href="#" class="hover:text-blue-400">Pricing</a></li>
                <li><a href="#" class="hover:text-blue-400">API Docs</a></li>
              </ul>
            </div>

            <div>
              <h4 class="font-bold text-white mb-6">Company</h4>
              <ul class="space-y-4 text-sm text-slate-500">
                <li><a href="#" class="hover:text-blue-400">About</a></li>
                <li><a href="#" class="hover:text-blue-400">Blog</a></li>
                <li><a href="#" class="hover:text-blue-400">Careers</a></li>
                <li><a href="#" class="hover:text-blue-400">Press</a></li>
              </ul>
            </div>

            <div>
              <h4 class="font-bold text-white mb-6">Legal</h4>
              <ul class="space-y-4 text-sm text-slate-500">
                <li><a href="#" class="hover:text-blue-400">Privacy</a></li>
                <li><a href="#" class="hover:text-blue-400">Terms</a></li>
                <li><a href="#" class="hover:text-blue-400">Security</a></li>
              </ul>
            </div>
          </div>

          <div class="border-t border-slate-800 pt-8 flex flex-col md:flex-row justify-between items-center text-xs text-slate-600">
            <p>© 2024 TransitTrack Inc. All rights reserved.</p>
            <div class="flex items-center gap-2 mt-4 md:mt-0">
              <span class="w-2 h-2 rounded-full bg-emerald-500"></span>
              All systems operational
            </div>
          </div>
        </div>
      </footer>
    </div>
  </div>
</template>

<script setup lang="ts">
import { storeToRefs } from 'pinia'
import {
  TruckIcon, ArrowRightIcon, StarIcon, LayoutGridIcon, MapPinIcon,
  SmartphoneIcon, QuoteIcon, PlayIcon, FacebookIcon, TwitterIcon, LinkedinIcon
} from 'lucide-vue-next'

definePageMeta({ layout: false })

const tenantStore = useTenantStore()
const { tenant, rates } = storeToRefs(tenantStore)

const slug = useTenantSlug()
if (slug) {
  await tenantStore.ensureTenantLoaded(slug)
  await tenantStore.fetchRates(slug)
}

const brandColor = computed(() => tenant.value?.brand_color ?? '#2563eb')

const heroStyle = computed(() => {
  const cover = tenant.value?.cover_image_url
  if (cover) {
    return { backgroundImage: `url(${cover})`, backgroundSize: 'cover', backgroundPosition: 'center' }
  }
  return { backgroundImage: `linear-gradient(135deg, ${brandColor.value}, #0f172a)` }
})

const waLink = computed(() => {
  const number = (tenant.value?.whatsapp_number ?? '').replace(/[^\d]/g, '')
  const text = encodeURIComponent('Bonjour, je souhaite des informations.')
  return `https://wa.me/${number}?text=${text}`
})
</script>
