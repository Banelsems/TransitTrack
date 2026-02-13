<script setup lang="ts">
import { type HTMLAttributes } from 'vue'
import { cn } from '@/utils/cn'
import { tableHeader } from './variants'

const props = defineProps<{ class?: HTMLAttributes['class'] }>()
</script>

<template>
  <thead :class="cn(tableHeader(), props.class)">
    <slot />
  </thead>
</template>
