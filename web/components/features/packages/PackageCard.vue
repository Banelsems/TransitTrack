<script setup lang="ts">
import { computed } from 'vue'
import { cn } from '@/utils/cn'
import { MoreHorizontal } from 'lucide-vue-next'

type Status = 'en_attente' | 'en_transit' | 'arrive_bientot' | 'livre' | 'retarde' | 'bloque' | 'annule'
type TransportType = 'cargo' | 'plane' | 'truck'

type PackageVariant = 'compact' | 'detailed' | 'tracking'

const variantStyles: Record<PackageVariant, { card: string; header: string; content: string; footer: string }> = {
  compact: { card: 'flex-row items-center', header: 'p-4', content: 'p-4 flex-1', footer: 'p-4' },
  detailed: { card: 'flex-col', header: 'p-6', content: 'p-6', footer: 'p-6 border-t' },
  tracking: { card: 'flex-col', header: 'p-6 text-center', content: 'p-6 text-center', footer: 'p-6 border-t' },
}

interface PackageCardProps {
  variant?: PackageVariant
  transportType: TransportType
  trackingNumber: string
  status: Status
  origin: string
  destination: string
  eta: string
}

const props = withDefaults(defineProps<PackageCardProps>(), { variant: 'detailed' })

const styles = computed(() => variantStyles[props.variant])
</script>

<template>
  <UiCard :class="cn('transition-all hover:shadow-md hover:-translate-y-1', styles.card)">
    <UiCardHeader :class="styles.header">
      <FeaturesTrackingTransportStatusIcon :transport-type="transportType" :status="status" :size="variant === 'compact' ? 32 : 40" />
    </UiCardHeader>

    <UiCardContent :class="styles.content">
      <div class="flex flex-col">
        <div class="flex items-center justify-between">
          <p class="text-sm font-semibold text-text-primary">{{ trackingNumber }}</p>
          <UiBadge>{{ status.replace('_', ' ') }}</UiBadge>
        </div>
        <div class="mt-2 flex items-center text-sm text-text-secondary">
          <span>{{ origin }}</span>
          <span class="mx-2">→</span>
          <span>{{ destination }}</span>
        </div>
        <p class="mt-1 text-xs text-text-muted">ETA: {{ eta }}</p>
      </div>
    </UiCardContent>

    <UiCardFooter v-if="variant !== 'compact'" :class="styles.footer">
      <button class="ml-auto p-1 text-text-muted hover:text-text-primary">
        <MoreHorizontal :size="20" />
        <span class="sr-only">Plus d'options</span>
      </button>
    </UiCardFooter>
  </UiCard>
</template>
