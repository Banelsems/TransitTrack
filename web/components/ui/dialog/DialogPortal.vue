<script setup lang="ts">
import { DialogPortal } from 'radix-vue'
import type { DialogPortalProps } from 'radix-vue'

const props = defineProps<DialogPortalProps>()
</script>

<template>
  <DialogPortal v-bind="props">
    <slot />
  </DialogPortal>
</template>
