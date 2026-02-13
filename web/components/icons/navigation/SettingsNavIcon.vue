<script setup lang="ts">
import { Settings } from 'lucide-vue-next'

withDefaults(defineProps<{ size?: number | string }>(), {
  size: 24,
})
</script>

<template>
  <Settings
    :width="size"
    :height="size"
    class="transition-transform duration-300 ease-in-out group-hover:rotate-90"
  />
</template>
