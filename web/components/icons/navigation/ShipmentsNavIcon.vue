<script setup lang="ts">
import { computed } from 'vue'
import { Truck, Ship, Plane } from 'lucide-vue-next'

const props = withDefaults(defineProps<{ size?: number | string }>(), {
  size: 24,
})

const numericSize = computed(() => {
  if (typeof props.size === 'string')
    return parseInt(props.size, 10)
  return props.size
})
</script>

<template>
  <div class="relative" :style="{ width: `${numericSize}px`, height: `${numericSize}px` }">
    <Truck :size="numericSize * 0.6" class="absolute bottom-0 left-0 text-primary-400" />
    <Ship :size="numericSize * 0.6" class="absolute top-0 right-0 text-primary-500" />
    <Plane :size="numericSize * 0.6" class="absolute bottom-0 right-0 text-primary-600" />
  </div>
</template>
