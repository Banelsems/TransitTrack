<script setup lang="ts">
import { Menu, X } from 'lucide-vue-next'

const mobileMenuOpen = ref(false)
const route = useRoute()

watch(() => route.fullPath, () => {
  mobileMenuOpen.value = false
})

const adminNavItems = [
  { label: 'Dashboard', emoji: '📊', to: '/admin' },
  { label: 'Command Center', emoji: '🌐', to: '/admin/command-center' },
  { label: 'Tenants', emoji: '🏢', to: '/platform/tenants' },
  { label: 'Staff & Perms', emoji: '👥', to: '/admin/staff' },
  { label: 'Support Desk', emoji: '🎧', to: '/admin/support' },
  { label: 'Nouvelle Expédition', emoji: '➕', to: '/admin/shipments/create' },
  { label: 'Rapports', emoji: '🧾', to: '/admin/reports' },
  { label: 'Mes Tarifs', emoji: '💰', to: '/admin/rates' },
  { label: 'QR Code', emoji: '📱', to: '/admin/qr' },
  { label: 'Facturation', emoji: '💳', to: '/admin/billing' },
  { label: 'Paiements', emoji: '📦', to: '/admin/payments' },
  { label: 'Souscriptions', emoji: '🔑', to: '/admin/platform-payments' },
  { label: 'Témoignages', emoji: '💬', to: '/admin/platform-testimonials' },
  { label: 'Config Paiements', emoji: '⚙️', to: '/admin/payment-config' },
  { label: 'Gestion Plans', emoji: '📋', to: '/admin/plans' },
  { label: 'Réputation', emoji: '⭐', to: '/admin/reputation' },
  { label: 'Config Globale', emoji: '🌍', to: '/admin/global-config' },
  { label: 'Inventaire', emoji: '📦', to: '/admin/inventory' },
  { label: 'Infrastructure', emoji: '🖥️', to: '/admin/infrastructure' },
]
</script>

<template>
  <div class="min-h-screen bg-muted/40 font-sans antialiased">
    <div class="flex min-h-screen flex-col md:flex-row">
      <!-- Desktop Sidebar -->
      <aside class="fixed inset-y-0 left-0 z-10 hidden w-64 flex-col border-r bg-background/95 backdrop-blur md:flex">
        <div class="flex h-14 items-center border-b px-6 lg:h-[60px]">
          <NuxtLink to="/admin" class="flex items-center gap-2 font-semibold">
            <span class="text-lg tracking-tight">TransitTrack Admin</span>
          </NuxtLink>
        </div>
        <div class="flex-1 overflow-auto py-4">
          <nav class="grid items-start px-4 text-sm font-medium">
            <NuxtLink
              v-for="item in adminNavItems"
              :key="item.to"
              :to="item.to"
              class="flex items-center gap-3 rounded-lg px-3 py-2 text-muted-foreground transition-all hover:text-primary hover:bg-muted"
              active-class="bg-muted text-primary"
            >
              <span class="text-xl">{{ item.emoji }}</span> {{ item.label }}
            </NuxtLink>
          </nav>
        </div>
        <div class="mt-auto p-4 border-t">
          <div class="flex items-center justify-between">
             <span class="text-xs text-muted-foreground">v1.0.0</span>
             <ThemeToggle />
          </div>
        </div>
      </aside>

      <!-- Mobile Overlay -->
      <Transition
        enter-active-class="transition-opacity duration-200"
        enter-from-class="opacity-0"
        enter-to-class="opacity-100"
        leave-active-class="transition-opacity duration-200"
        leave-from-class="opacity-100"
        leave-to-class="opacity-0"
      >
        <div v-if="mobileMenuOpen" class="fixed inset-0 z-40 bg-black/50 md:hidden" @click="mobileMenuOpen = false" />
      </Transition>

      <!-- Mobile Drawer -->
      <Transition
        enter-active-class="transition-transform duration-200 ease-out"
        enter-from-class="-translate-x-full"
        enter-to-class="translate-x-0"
        leave-active-class="transition-transform duration-200 ease-in"
        leave-from-class="translate-x-0"
        leave-to-class="-translate-x-full"
      >
        <aside v-if="mobileMenuOpen" class="fixed inset-y-0 left-0 z-50 w-64 flex-col border-r bg-background md:hidden flex">
          <div class="flex h-14 items-center justify-between border-b px-6">
            <span class="font-semibold tracking-tight">TransitTrack Admin</span>
            <button @click="mobileMenuOpen = false" class="p-1 rounded-md hover:bg-muted">
              <X :size="20" />
            </button>
          </div>
          <div class="flex-1 overflow-auto py-4">
            <nav class="grid items-start px-4 text-sm font-medium">
              <NuxtLink
                v-for="item in adminNavItems"
                :key="item.to"
                :to="item.to"
                class="flex items-center gap-3 rounded-lg px-3 py-2 text-muted-foreground transition-all hover:text-primary hover:bg-muted"
                active-class="bg-muted text-primary"
              >
                <span class="text-xl">{{ item.emoji }}</span> {{ item.label }}
              </NuxtLink>
            </nav>
          </div>
          <div class="p-4 border-t">
            <div class="flex items-center justify-between">
              <span class="text-xs text-muted-foreground">v1.0.0</span>
              <ThemeToggle />
            </div>
          </div>
        </aside>
      </Transition>

      <!-- Main Content -->
      <div class="flex flex-1 flex-col md:pl-64">
        <header class="flex h-14 items-center gap-4 border-b bg-muted/40 px-4 sm:px-6 lg:h-[60px]">
          <button class="p-1.5 rounded-md hover:bg-muted md:hidden" @click="mobileMenuOpen = true">
            <Menu :size="22" />
          </button>
          <NuxtLink to="/admin" class="font-semibold md:hidden">TransitTrack Admin</NuxtLink>
          <div class="ml-auto flex items-center gap-2">
             <NotificationCenter />
             <ThemeToggle class="hidden md:inline-flex" />
          </div>
        </header>
        <main class="flex-1 p-4 lg:p-6 animate-fade-in">
           <div class="rounded-xl border bg-card text-card-foreground shadow-sm glass">
              <div class="p-4 sm:p-6">
                <slot />
              </div>
           </div>
        </main>
      </div>
    </div>
    <ToastHost />
  </div>
</template>
