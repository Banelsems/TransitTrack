<script setup lang="ts">
import { type HTMLAttributes } from 'vue'
import { TabsContent, useForwardProps } from 'radix-vue'
import { cn } from '@/utils/cn'
import { tabsContent } from './variants'
import type { TabsContentProps } from 'radix-vue'

const props = defineProps<TabsContentProps & { class?: HTMLAttributes['class'] }>()
const forwardedProps = useForwardProps(props)
</script>

<template>
  <TabsContent :class="cn(tabsContent(), props.class)" v-bind="forwardedProps">
    <slot />
  </TabsContent>
</template>
