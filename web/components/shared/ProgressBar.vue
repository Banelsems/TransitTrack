<script setup lang="ts">
import { computed } from 'vue'

const props = defineProps<{
  value?: number // 0 to 100
}>()

const isIndeterminate = computed(() => props.value === undefined)
</script>

<template>
  <div class="progress-bar h-1 w-full overflow-hidden rounded-full bg-surface-elevated">
    <div
      class="progress-bar-fill h-full rounded-full bg-primary-500 transition-all duration-300 ease-out"
      :class="{ 'animate-progress-slide': isIndeterminate }"
      :style="{ width: isIndeterminate ? '30%' : `${value}%` }"
    />
  </div>
</template>

<style scoped>
@keyframes progressSlide {
  0% { transform: translateX(-150%); }
  100% { transform: translateX(450%); }
}

.animate-progress-slide {
  animation: progressSlide 2s ease-in-out infinite;
}
</style>
