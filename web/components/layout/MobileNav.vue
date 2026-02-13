<script setup lang="ts">
import { Home, Package, BarChart3, Bell, Settings } from 'lucide-vue-next'

const navItems = [
  { name: 'Dashboard', icon: Home, path: '/admin' },
  { name: 'Colis', icon: Package, path: '/admin/packages' },
  { name: 'Rapports', icon: BarChart3, path: '/admin/reports' },
  { name: 'Alertes', icon: Bell, path: '/admin/notifications' },
  { name: 'Config', icon: Settings, path: '/admin/settings' },
]
</script>

<template>
  <nav class="fixed bottom-0 left-0 right-0 z-50 border-t border-border bg-surface/95 backdrop-blur-sm md:hidden">
    <div class="grid h-16" :style="{ gridTemplateColumns: `repeat(${navItems.length}, 1fr)` }">
      <NuxtLink
        v-for="item in navItems"
        :key="item.name"
        :to="item.path"
        class="flex flex-col items-center justify-center gap-1 text-xs text-text-muted transition-colors hover:text-primary-500"
        active-class="text-primary-500"
      >
        <component :is="item.icon" :size="20" />
        <span>{{ item.name }}</span>
      </NuxtLink>
    </div>
  </nav>
</template>
