<template>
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
</template>

<script setup lang="ts">
import { storeToRefs } from 'pinia'

definePageMeta({ layout: 'public' })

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
