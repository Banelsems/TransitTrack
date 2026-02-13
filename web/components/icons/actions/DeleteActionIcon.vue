<script setup lang="ts">
import { Trash2 } from 'lucide-vue-next'

withDefaults(defineProps<{ size?: number | string }>(), {
  size: 20,
})
</script>

<template>
  <Trash2
    :width="size"
    :height="size"
    class="transition-colors duration-200 ease-in-out hover:text-error"
  />
</template>
