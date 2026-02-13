<script setup lang="ts">
import { type HTMLAttributes } from 'vue'
import { cn } from '@/utils/cn'
import { dialogHeader } from './variants'

const props = defineProps<{ class?: HTMLAttributes['class'] }>()
</script>

<template>
  <div :class="cn(dialogHeader(), props.class)">
    <slot />
  </div>
</template>
