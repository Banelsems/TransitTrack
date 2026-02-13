<script setup lang="ts">
import { SelectContent, useForwardPropsEmits } from 'radix-vue'
import { cn } from '@/utils/cn'
import { selectContentVariants } from './variants'
import type { SelectContentEmits, SelectContentProps } from 'radix-vue'

const props = withDefaults(defineProps<SelectContentProps & { class?: string }>(), {
  position: 'popper',
})
const emits = defineEmits<SelectContentEmits>()

const forwarded = useForwardPropsEmits(props, emits)
</script>

<template>
  <SelectContent
    v-bind="forwarded"
    :class="cn(selectContentVariants(), props.class)"
  >
    <slot />
  </SelectContent>
</template>
