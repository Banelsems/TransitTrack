<script setup lang="ts">
import { type HTMLAttributes } from 'vue'
import { TabsList, useForwardProps } from 'radix-vue'
import { cn } from '@/utils/cn'
import { tabsList } from './variants'
import type { TabsListProps } from 'radix-vue'

const props = defineProps<TabsListProps & { class?: HTMLAttributes['class'], variant?: 'default' | 'pills' }>()
const forwardedProps = useForwardProps(props)
</script>

<template>
  <TabsList v-bind="forwardedProps" :class="cn(tabsList({ variant }), props.class)">
    <slot />
  </TabsList>
</template>
