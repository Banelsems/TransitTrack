<script setup lang="ts">
import { Sun, Moon } from 'lucide-vue-next'

const colorMode = useColorMode()

function toggle() {
  colorMode.preference = colorMode.value === 'dark' ? 'light' : 'dark'
}
</script>

<template>
  <ClientOnly>
    <button
      class="inline-flex items-center justify-center w-10 h-10 rounded-full text-text-secondary transition-colors hover:bg-surface-elevated hover:text-text-primary focus:outline-none focus-visible:ring-2 focus-visible:ring-primary-500"
      aria-label="Changer le thème"
      @click="toggle"
    >
      <Sun v-if="colorMode.value === 'dark'" class="h-5 w-5" />
      <Moon v-else class="h-5 w-5" />
      <span class="sr-only">Changer le thème</span>
    </button>
    <template #fallback>
      <div class="w-10 h-10" />
    </template>
  </ClientOnly>
</template>
