<script setup lang="ts">
import { DialogDescription, useForwardProps } from 'radix-vue'
import { cn } from '@/utils/cn'
import { dialogDescription } from './variants'
import type { DialogDescriptionProps } from 'radix-vue'

const props = defineProps<DialogDescriptionProps & { class?: string }>()
const forwardedProps = useForwardProps(props)
</script>

<template>
  <DialogDescription
    v-bind="forwardedProps"
    :class="cn(dialogDescription(), props.class)"
  >
    <slot />
  </DialogDescription>
</template>
