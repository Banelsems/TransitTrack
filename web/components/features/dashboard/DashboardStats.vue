<script setup lang="ts">
import { computed, type Component } from 'vue'
import { ArrowUpRight, ArrowDownRight } from 'lucide-vue-next'

const props = defineProps<{
  icon: Component
  value: string
  label: string
  trendPercentage: number
  trendDirection: 'up' | 'down'
}>()

const trendColor = computed(() => {
  return props.trendDirection === 'up' ? 'text-success' : 'text-error'
})

const TrendIcon = computed(() => {
  return props.trendDirection === 'up' ? ArrowUpRight : ArrowDownRight
})
</script>

<template>
  <UiCard>
    <UiCardHeader class="flex flex-row items-center justify-between space-y-0 pb-2">
      <UiCardTitle class="text-sm font-medium">
        {{ label }}
      </UiCardTitle>
      <component :is="icon" class="h-5 w-5 text-text-muted" />
    </UiCardHeader>
    <UiCardContent>
      <div class="text-2xl font-bold">{{ value }}</div>
      <p :class="['text-xs text-text-muted', trendColor]">
        <span class="flex items-center">
          <TrendIcon class="h-4 w-4" />
          {{ trendPercentage }}% par rapport au mois dernier
        </span>
      </p>
    </UiCardContent>
  </UiCard>
</template>
