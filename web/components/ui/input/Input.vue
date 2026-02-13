<script setup lang="ts">
import { useVModel } from '@vueuse/core'
import { type HTMLAttributes } from 'vue'
import { cn } from '@/utils/cn'
import { inputVariants } from './variants'
import type { VariantProps } from 'tailwind-variants'

interface InputProps extends /* @vue-ignore */ VariantProps<typeof inputVariants> {
  class?: HTMLAttributes['class']
  defaultValue?: string | number
  modelValue?: string | number
}

const props = defineProps<InputProps>()
const emits = defineEmits<{ (e: 'update:modelValue', payload: string | number): void }>()

const modelValue = useVModel(props, 'modelValue', emits, {
  passive: true,
  defaultValue: props.defaultValue,
})
</script>

<template>
  <input v-model="modelValue" :class="cn(inputVariants({ variant, hasError }), props.class)">
</template>
