<script setup lang="ts">
import { computed } from 'vue'
import { HelpCircle, Clock, CheckCircle, AlertTriangle, XCircle } from 'lucide-vue-next'
import CargoIcon from '@/components/icons/transport/CargoIcon.vue'
import PlaneIcon from '@/components/icons/transport/PlaneIcon.vue'
import TruckIcon from '@/components/icons/transport/TruckIcon.vue'

type Status = 'en_attente' | 'en_transit' | 'arrive_bientot' | 'livre' | 'retarde' | 'bloque' | 'annule'
type TransportType = 'cargo' | 'plane' | 'truck'

const props = defineProps<{
  transportType: TransportType
  status: Status
  size?: number
}>()

const transportComponent = computed(() => {
  switch (props.transportType) {
    case 'plane':
      return PlaneIcon
    case 'truck':
      return TruckIcon
    case 'cargo':
    default:
      return CargoIcon
  }
})

const statusConfig = computed(() => {
  const baseClasses = 'transition-colors duration-300'
  switch (props.status) {
    case 'en_attente':
      return { icon: HelpCircle, color: 'text-secondary-400', animation: '' }
    case 'en_transit':
      return { icon: null, color: 'text-primary-500', animation: 'animate-pulse-soft' }
    case 'arrive_bientot':
      return { icon: Clock, color: 'text-accent-400', animation: 'animate-pulse' }
    case 'livre':
      return { icon: CheckCircle, color: 'text-success', animation: 'animate-bounce-soft' }
    case 'retarde':
      return { icon: Clock, color: 'text-warning', animation: 'animate-spin-slow' }
    case 'bloque':
      return { icon: AlertTriangle, color: 'text-error', animation: 'animate-shake' }
    case 'annule':
      return { icon: XCircle, color: 'text-secondary-400', animation: '' }
    default:
      return { icon: null, color: 'text-secondary-400', animation: '' }
  }
})

const iconSize = computed(() => props.size || 24)
const overlayIconSize = computed(() => Math.max(12, Math.floor(iconSize.value * 0.6)))
</script>

<template>
  <div class="relative" :style="{ width: `${iconSize}px`, height: `${iconSize}px` }">
    <component
      :is="transportComponent"
      :class="[statusConfig.color, statusConfig.animation]"
      :width="iconSize"
      :height="iconSize"
    />
    <div v-if="statusConfig.icon" class="absolute -top-1 -right-1 bg-surface rounded-full p-0.5">
        <component 
            :is="statusConfig.icon" 
            :class="statusConfig.color"
            :width="overlayIconSize"
            :height="overlayIconSize"
        />
    </div>
  </div>
</template>

<style scoped>
@keyframes shake {
  0%, 100% { transform: translateX(0); }
  20% { transform: translateX(-2px); }
  40% { transform: translateX(2px); }
  60% { transform: translateX(-1px); }
  80% { transform: translateX(1px); }
}
.animate-shake {
  animation: shake 400ms ease-in-out;
}
</style>
