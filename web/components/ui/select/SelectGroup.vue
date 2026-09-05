<script setup lang="ts">
import { SelectGroup } from 'radix-vue'
import { cn } from '@/utils/cn'
import type { SelectGroupProps } from 'radix-vue'

const props = defineProps<SelectGroupProps & { class?: string }>()
</script>

<template>
  <SelectGroup :class="cn('p-1', props.class)">
    <slot />
  </SelectGroup>
</template>
