<script setup lang="ts">
import { DialogClose, useForwardProps } from 'radix-vue'
import type { DialogCloseProps } from 'radix-vue'

const props = defineProps<DialogCloseProps>()
const forwardedProps = useForwardProps(props)
</script>

<template>
  <DialogClose v-bind="forwardedProps">
    <slot />
  </DialogClose>
</template>
