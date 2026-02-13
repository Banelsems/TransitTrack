<script setup lang="ts">
import { SelectLabel } from 'radix-vue'
import { cn } from '@/utils/cn'
import type { SelectLabelProps } from 'radix-vue'

const props = defineProps<SelectLabelProps & { class?: string }>()
</script>

<template>
  <SelectLabel :class="cn('py-1.5 pl-8 pr-2 text-sm font-semibold', props.class)">
    <slot />
  </SelectLabel>
</template>
