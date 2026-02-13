<script setup lang="ts">
import { Pencil } from 'lucide-vue-next'

withDefaults(defineProps<{ size?: number | string }>(), {
  size: 20,
})
</script>

<template>
  <Pencil
    :width="size"
    :height="size"
    class="transition-colors duration-200 ease-in-out hover:text-primary-500"
  />
</template>
