<script setup lang="ts">
import Sidebar from '@/components/layout/Sidebar.vue'
import MobileNav from '@/components/layout/MobileNav.vue'
</script>

<template>
  <div class="flex min-h-screen w-full bg-background text-text-primary">
    <Sidebar />
    <div class="flex flex-1 flex-col">
      <header class="sticky top-0 z-40 flex h-16 items-center justify-end gap-4 border-b bg-surface/95 px-6 backdrop-blur-sm">
        <ThemeToggle />
      </header>
      <main class="flex-1 p-6 md:p-8">
        <slot />
      </main>
    </div>
    <MobileNav />
    <ToastHost />
  </div>
</template>
