<script setup lang="ts">
import { Plane, Ship, Package, CheckCircle, Clock, AlertTriangle } from 'lucide-vue-next'
import { cn } from '@/utils/cn'

const props = defineProps<{
  type: 'air' | 'sea' | 'land'
  status?: 'pending' | 'in_transit' | 'delivered' | 'delayed'
  class?: string
}>()

const statusColor = computed(() => {
  switch (props.status) {
    case 'delivered': return 'text-emerald-500'
    case 'delayed': return 'text-red-500'
    case 'in_transit': return 'text-blue-500'
    default: return 'text-slate-400'
  }
})
</script>

<template>
  <div :class="cn('relative inline-flex items-center justify-center', props.class)">
    <Plane v-if="type === 'air'" :class="cn('w-6 h-6 transition-colors', statusColor)" />
    <Ship v-else-if="type === 'sea'" :class="cn('w-6 h-6 transition-colors', statusColor)" />
    <Package v-else :class="cn('w-6 h-6 transition-colors', statusColor)" />
    
    <!-- Status Indicator -->
    <div v-if="status" class="absolute -top-1 -right-1">
      <span v-if="status === 'delivered'" class="flex h-2 w-2 rounded-full bg-emerald-500 ring-2 ring-white dark:ring-slate-900"></span>
      <span v-if="status === 'delayed'" class="flex h-2 w-2 rounded-full bg-red-500 ring-2 ring-white dark:ring-slate-900 animate-pulse"></span>
      <span v-if="status === 'in_transit'" class="flex h-2 w-2 rounded-full bg-blue-500 ring-2 ring-white dark:ring-slate-900 animate-pulse-subtle"></span>
    </div>
  </div>
</template>
