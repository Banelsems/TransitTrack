<script setup lang="ts">
import { PackageIcon } from '@/components/icons/transport'

withDefaults(defineProps<{ size?: number | string }>(), {
  size: 24,
})
</script>

<template>
  <PackageIcon
    :width="size"
    :height="size"
    class="animate-spin text-primary-500"
    style="animation-duration: 1.5s;"
  />
</template>
