<script setup lang="ts">
import { BarChart2 } from 'lucide-vue-next'

withDefaults(defineProps<{ size?: number | string }>(), {
  size: 24,
})
</script>

<template>
  <BarChart2
    :width="size"
    :height="size"
  />
</template>
