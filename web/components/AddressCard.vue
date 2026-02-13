<template>
  <UiCard class="border-primary/20">
    <div class="p-6 flex items-start justify-between gap-3">
      <div class="space-y-2">
        <h3 class="text-lg font-semibold flex items-center gap-2">
          <span class="text-2xl">{{ title === 'Chine' ? '🇨🇳' : '📍' }}</span>
          {{ title }}
        </h3>
        <p class="whitespace-pre-line text-sm text-muted-foreground leading-relaxed">{{ address }}</p>
      </div>
      <UiButton
        variant="outline"
        size="icon"
        class="shrink-0"
        :aria-label="`Copier ${title}`"
        @click="copy"
      >
        <Copy class="h-4 w-4" />
      </UiButton>
    </div>
  </UiCard>
</template>

<script setup lang="ts">
import { Copy } from 'lucide-vue-next'

const props = defineProps<{
  title: string
  address: string
}>()

const { show } = useToast()

async function copy() {
  try {
    await navigator.clipboard.writeText(props.address)
    show('Adresse copiée !', 2000)
  } catch {
    show("Impossible de copier l'adresse", 2000)
  }
}
</script>
