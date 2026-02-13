<script setup lang="ts">
import { type HTMLAttributes } from 'vue'
import { cn } from '@/utils/cn'
import { tableCaption } from './variants'

const props = defineProps<{ class?: HTMLAttributes['class'] }>()
</script>

<template>
  <caption :class="cn(tableCaption(), props.class)">
    <slot />
  </caption>
</template>
