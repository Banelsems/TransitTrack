<script setup lang="ts">
import { LayoutGrid } from 'lucide-vue-next'

withDefaults(defineProps<{ size?: number | string }>(), {
  size: 24,
})
</script>

<template>
  <LayoutGrid
    :width="size"
    :height="size"
  />
</template>
