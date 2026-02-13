<script setup lang="ts">
import { Users } from 'lucide-vue-next'

withDefaults(defineProps<{ size?: number | string }>(), {
  size: 24,
})
</script>

<template>
  <Users
    :width="size"
    :height="size"
  />
</template>
