<script setup lang="ts">
import { cn } from '@/utils/cn'

interface GlassPaneProps {
  class?: string
}

const props = defineProps<GlassPaneProps>()
</script>

<template>
  <div :class="cn('glass rounded-lg', props.class)">
    <slot />
  </div>
</template>
