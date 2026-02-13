<script setup lang="ts">
import { cn } from '@/utils/cn'

interface SkeletonProps {
  class?: string
}

defineProps<SkeletonProps>()
</script>

<template>
  <div :class="cn('animate-shimmer bg-surface-elevated rounded-md', $props.class)" />
</template>

<style scoped>
.animate-shimmer {
  background: linear-gradient(
    90deg,
    hsl(var(--surface-elevated)) 0%,
    hsl(var(--background-alt)) 50%,
    hsl(var(--surface-elevated)) 100%
  );
  background-size: 200% 100%;
}
</style>
