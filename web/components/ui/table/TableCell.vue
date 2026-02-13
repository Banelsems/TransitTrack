<script setup lang="ts">
import { type HTMLAttributes } from 'vue'
import { cn } from '@/utils/cn'
import { tableCell } from './variants'

const props = defineProps<{ class?: HTMLAttributes['class'] }>()
</script>

<template>
  <td :class="cn(tableCell(), props.class)">
    <slot />
  </td>
</template>
