<template>
  <div v-if="isDemo" class="fixed bottom-4 right-4 z-40">
    <div class="flex items-center gap-2 rounded-full border border-amber-500/30 bg-amber-500/10 backdrop-blur-md px-4 py-2 shadow-lg">
      <div class="h-2 w-2 rounded-full bg-amber-400 animate-pulse" />
      <span class="text-xs font-medium text-amber-300">Mode Démo</span>
      <NuxtLink to="/platform/pricing" class="ml-1 text-xs font-semibold text-amber-400 hover:text-amber-300 underline underline-offset-2 transition-colors">
        Passer au réel
      </NuxtLink>
    </div>
  </div>
</template>

<script setup lang="ts">
defineProps<{
  isDemo: boolean
}>()
</script>
