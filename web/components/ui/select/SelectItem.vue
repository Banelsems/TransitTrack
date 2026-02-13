<script setup lang="ts">
import { SelectItem, SelectItemIndicator, useForwardProps } from 'radix-vue'
import { Check } from 'lucide-vue-next'
import { cn } from '@/utils/cn'
import { selectItemVariants } from './variants'
import type { SelectItemProps } from 'radix-vue'

const props = defineProps<SelectItemProps & { class?: string }>()
const forwardedProps = useForwardProps(props)
</script>

<template>
  <SelectItem
    v-bind="forwardedProps"
    :class="cn(selectItemVariants(), props.class)"
  >
    <span class="absolute left-2 flex h-3.5 w-3.5 items-center justify-center">
      <SelectItemIndicator>
        <Check class="h-4 w-4" />
      </SelectItemIndicator>
    </span>
    <slot />
  </SelectItem>
</template>
