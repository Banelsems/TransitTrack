<script setup lang="ts">
import { Search } from 'lucide-vue-next'
import Input from '@/components/ui/input/Input.vue'

const searchQuery = ref('')
</script>

<template>
  <div class="relative w-full max-w-md">
    <div class="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3">
      <Search class="h-5 w-5 text-text-muted" />
    </div>
    <Input
      v-model="searchQuery"
      type="text"
      placeholder="Rechercher un colis, une expédition..."
      class="w-full pl-10"
      variant="filled"
    />
  </div>
</template>
