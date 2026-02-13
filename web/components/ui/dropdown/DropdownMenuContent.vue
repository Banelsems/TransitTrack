<script setup lang="ts">
import { DropdownMenuContent, useForwardPropsEmits } from 'radix-vue'
import { cn } from '@/utils/cn'
import type { DropdownMenuContentEmits, DropdownMenuContentProps } from 'radix-vue'

const props = withDefaults(defineProps<DropdownMenuContentProps>(), {
  sideOffset: 4,
})
const emits = defineEmits<DropdownMenuContentEmits>()

const forwarded = useForwardPropsEmits(props, emits)
</script>

<template>
  <DropdownMenuContent
    v-bind="forwarded"
    :class="cn('z-50 min-w-[8rem] overflow-hidden rounded-md border bg-surface p-1 text-text-primary shadow-md animate-in fade-in-80', $attrs.class ?? '')"
  >
    <slot />
  </DropdownMenuContent>
</template>
