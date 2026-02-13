<script setup lang="ts">
import { type HTMLAttributes } from 'vue'
import { cn } from '@/utils/cn'
import { tableFooter } from './variants'

const props = defineProps<{ class?: HTMLAttributes['class'] }>()
</script>

<template>
  <tfoot :class="cn(tableFooter(), props.class)">
    <slot />
  </tfoot>
</template>
