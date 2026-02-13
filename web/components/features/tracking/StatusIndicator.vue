<script setup lang="ts">
import { computed } from 'vue'
import TransportStatusIcon from './TransportStatusIcon.vue'

type Status = 'en_attente' | 'en_transit' | 'arrive_bientot' | 'livre' | 'retarde' | 'bloque' | 'annule'
type TransportType = 'cargo' | 'plane' | 'truck'

const props = defineProps<{
  status: Status
  transportType: TransportType
}>()

const stages = ['en_attente', 'en_transit', 'arrive_bientot', 'livre']
const currentStageIndex = computed(() => stages.indexOf(props.status))

const statusText = computed(() => {
  const texts: Record<Status, string> = {
    en_attente: 'En attente de prise en charge',
    en_transit: 'En transit',
    arrive_bientot: 'Arrivée imminente',
    livre: 'Livré',
    retarde: 'Retardé',
    bloque: 'Bloqué',
    annule: 'Annulé',
  }
  return texts[props.status]
})
</script>

<template>
  <div class="p-4 border rounded-lg bg-surface">
    <div class="flex items-center gap-4">
      <TransportStatusIcon :transport-type="transportType" :status="status" :size="32" />
      <div>
        <p class="font-semibold text-text-primary">Statut</p>
        <p class="text-sm text-text-secondary">{{ statusText }}</p>
      </div>
    </div>
    <div v-if="currentStageIndex > -1" class="mt-4 flex items-center gap-2">
      <div
        v-for="(stage, index) in stages"
        :key="stage"
        class="h-1.5 flex-1 rounded-full transition-colors duration-500"
        :class="index <= currentStageIndex ? 'bg-primary-500' : 'bg-surface-elevated'"
      ></div>
    </div>
  </div>
</template>
