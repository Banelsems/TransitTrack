<script setup lang="ts">
import { DialogOverlay, useForwardProps } from 'radix-vue'
import { cn } from '@/utils/cn'
import { dialogOverlay } from './variants'
import type { DialogOverlayProps } from 'radix-vue'

const props = defineProps<DialogOverlayProps & { class?: string }>()
const forwardedProps = useForwardProps(props)
</script>

<template>
  <DialogOverlay
    v-bind="forwardedProps"
    :class="cn(dialogOverlay(), props.class)"
  />
</template>
