<template>
  <div class="overflow-x-auto rounded-2xl border border-border bg-surface shadow-sm">
    <table class="w-full border-collapse">
      <thead class="bg-background-alt">
        <tr class="text-left text-xs font-semibold uppercase tracking-wide text-text-secondary">
          <th class="px-4 py-3">Destination</th>
          <th class="px-4 py-3">Type</th>
          <th class="px-4 py-3">Prix/Kg</th>
          <th class="px-4 py-3">Délai</th>
          <th class="px-4 py-3"></th>
        </tr>
      </thead>
      <tbody class="divide-y divide-border">
        <tr v-for="rate in rates" :key="rate.id" class="text-sm text-text-primary">
          <td class="px-4 py-3">{{ rate.country_destination }}</td>
          <td class="px-4 py-3">
            <span class="rounded-full bg-muted px-2 py-1 text-xs font-medium text-text-secondary">
              {{ rate.transport_type }}
            </span>
          </td>
          <td class="px-4 py-3">{{ rate.price_per_kg }}</td>
          <td class="px-4 py-3">{{ rate.estimated_days }} j</td>
          <td class="px-4 py-3 text-right">
            <a
              v-if="whatsappNumber"
              class="inline-flex items-center justify-center rounded-xl px-3 py-2 text-sm font-semibold text-white whitespace-nowrap"
              :style="{ backgroundColor: buttonColor }"
              :href="whatsAppHref(rate)"
              target="_blank"
              rel="noreferrer"
            >
              WhatsApp
            </a>
          </td>
        </tr>
        <tr v-if="rates.length === 0">
          <td colspan="5" class="px-4 py-6 text-center text-sm text-text-tertiary">
            Aucun tarif disponible pour le moment.
          </td>
        </tr>
      </tbody>
    </table>
  </div>
</template>

<script setup lang="ts">
import type { ShippingRate } from '~/stores/tenant'

const props = defineProps<{
  rates: ShippingRate[]
  whatsappNumber: string | null
  buttonColor?: string
}>()

const buttonColor = computed(() => props.buttonColor ?? '#2563eb')

function normalizeWhatsApp(number: string) {
  return number.replace(/[^\d]/g, '')
}

function whatsAppHref(rate: ShippingRate) {
  const number = normalizeWhatsApp(props.whatsappNumber ?? '')
  const text = encodeURIComponent(
    `Bonjour, je souhaite connaître les détails pour ${rate.country_destination} (${rate.transport_type}).`
  )
  return `https://wa.me/${number}?text=${text}`
}
</script>
