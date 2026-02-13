<script setup lang="ts">
import { Plus } from 'lucide-vue-next'

withDefaults(defineProps<{ size?: number | string }>(), {
  size: 18,
})
</script>

<template>
  <span class="flex items-center justify-center bg-primary-500 text-white rounded-full p-1 group">
    <Plus
      :width="size"
      :height="size"
      class="transition-transform duration-300 ease-in-out group-hover:rotate-90"
    />
  </span>
</template>
