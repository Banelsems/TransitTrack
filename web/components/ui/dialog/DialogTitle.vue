<script setup lang="ts">
import { DialogTitle, useForwardProps } from 'radix-vue'
import { cn } from '@/utils/cn'
import { dialogTitle } from './variants'
import type { DialogTitleProps } from 'radix-vue'

const props = defineProps<DialogTitleProps & { class?: string }>()
const forwardedProps = useForwardProps(props)
</script>

<template>
  <DialogTitle
    v-bind="forwardedProps"
    :class="cn(dialogTitle(), props.class)"
  >
    <slot />
  </DialogTitle>
</template>
