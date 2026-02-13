<script setup lang="ts">
import { Package } from 'lucide-vue-next'

withDefaults(defineProps<{ size?: number | string }>(), {
  size: 24,
})
</script>

<template>
  <div class="relative">
    <Package
      :width="size"
      :height="size"
    />
    <span class="absolute top-0 right-0 block h-1.5 w-1.5 rounded-full bg-primary-500"></span>
  </div>
</template>
