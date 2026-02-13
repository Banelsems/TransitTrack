<script setup lang="ts">
import { type HTMLAttributes } from 'vue'
import { cn } from '@/utils/cn'
import { table } from './variants'

const props = defineProps<{ class?: HTMLAttributes['class'] }>()
</script>

<template>
  <div class="w-full overflow-auto">
    <table :class="cn(table(), props.class)">
      <slot />
    </table>
  </div>
</template>
