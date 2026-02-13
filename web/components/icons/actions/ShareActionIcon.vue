<script setup lang="ts">
import { Share2 } from 'lucide-vue-next'

withDefaults(defineProps<{ size?: number | string }>(), {
  size: 20,
})
</script>

<template>
  <Share2
    :width="size"
    :height="size"
    class="transition-colors duration-200 ease-in-out hover:text-primary-500"
  />
</template>
