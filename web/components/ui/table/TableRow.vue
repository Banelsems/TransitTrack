<script setup lang="ts">
import { type HTMLAttributes } from 'vue'
import { cn } from '@/utils/cn'
import { tableRow } from './variants'

const props = defineProps<{ class?: HTMLAttributes['class'] }>()
</script>

<template>
  <tr :class="cn(tableRow(), props.class)">
    <slot />
  </tr>
</template>
