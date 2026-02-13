<script setup lang="ts">
import { type HTMLAttributes } from 'vue'
import { TabsTrigger, useForwardProps } from 'radix-vue'
import { cn } from '@/utils/cn'
import { tabsTrigger } from './variants'
import type { TabsTriggerProps } from 'radix-vue'

const props = defineProps<TabsTriggerProps & { class?: HTMLAttributes['class'], variant?: 'default' | 'pills' }>()
const forwardedProps = useForwardProps(props)
</script>

<template>
  <TabsTrigger v-bind="forwardedProps" :class="cn(tabsTrigger({ variant }), props.class)">
    <slot />
  </TabsTrigger>
</template>
