<script setup lang="ts">
import { storeToRefs } from 'pinia'
import { Menu, X } from 'lucide-vue-next'

const tenantStore = useTenantStore()
const { tenant } = storeToRefs(tenantStore)
const slug = useTenantSlug()

if (slug && !tenant.value) {
  await tenantStore.ensureTenantLoaded(slug)
}

const mobileMenuOpen = ref(false)
const route = useRoute()

watch(() => route.fullPath, () => {
  mobileMenuOpen.value = false
})
</script>

<template>
  <div class="min-h-screen bg-background text-foreground transition-colors duration-300 font-sans antialiased">
    <header class="sticky top-0 z-50 w-full border-b border-border/40 bg-background/95 backdrop-blur supports-[backdrop-filter]:bg-background/60">
      <div class="container flex h-16 items-center justify-between">
        <div class="flex items-center gap-4 md:gap-6">
          <button class="p-1.5 rounded-md hover:bg-muted md:hidden" @click="mobileMenuOpen = !mobileMenuOpen">
            <Menu v-if="!mobileMenuOpen" :size="22" />
            <X v-else :size="22" />
          </button>

          <NuxtLink to="/" class="flex items-center space-x-3 transition-transform hover:scale-105">
            <img
              v-if="tenant?.logo_url"
              :src="tenant.logo_url"
              :alt="tenant.name"
              class="h-9 w-9 rounded-xl object-cover shadow-sm"
            />
            <div class="flex flex-col">
              <span class="text-sm font-bold tracking-tight">{{ tenant?.name ?? 'TransitTrack' }}</span>
              <span class="hidden sm:block text-[10px] text-muted-foreground font-medium" v-if="tenant?.slug">{{ tenant.slug }}.transittrack.com</span>
            </div>
          </NuxtLink>

          <nav class="hidden md:flex items-center gap-6 text-sm font-medium text-muted-foreground">
            <NuxtLink to="/" class="transition-colors hover:text-primary" active-class="text-foreground font-semibold">Accueil</NuxtLink>
            <NuxtLink to="/#rates" class="transition-colors hover:text-primary">Tarifs</NuxtLink>
            <NuxtLink to="/#contact" class="transition-colors hover:text-primary">Contact</NuxtLink>
          </nav>
        </div>

        <div class="flex items-center gap-2 sm:gap-4">
           <NotificationCenter />
           <ThemeToggle class="hidden sm:inline-flex" />
           <UiButton as="NuxtLink" to="/track" variant="default" size="sm" class="shadow-lg shadow-primary/20">
              <span class="hidden sm:inline">Suivre mon colis</span>
              <span class="sm:hidden">Suivi</span>
           </UiButton>
        </div>
      </div>

      <!-- Mobile dropdown nav -->
      <Transition
        enter-active-class="transition-all duration-200 ease-out"
        enter-from-class="opacity-0 -translate-y-2"
        enter-to-class="opacity-100 translate-y-0"
        leave-active-class="transition-all duration-150 ease-in"
        leave-from-class="opacity-100 translate-y-0"
        leave-to-class="opacity-0 -translate-y-2"
      >
        <div v-if="mobileMenuOpen" class="border-t bg-background px-4 py-3 md:hidden">
          <nav class="flex flex-col gap-1 text-sm font-medium">
            <NuxtLink to="/" class="rounded-lg px-3 py-2.5 text-muted-foreground hover:bg-muted hover:text-primary transition-colors" active-class="bg-muted text-primary">Accueil</NuxtLink>
            <NuxtLink to="/#rates" class="rounded-lg px-3 py-2.5 text-muted-foreground hover:bg-muted hover:text-primary transition-colors" @click="mobileMenuOpen = false">Tarifs</NuxtLink>
            <NuxtLink to="/#contact" class="rounded-lg px-3 py-2.5 text-muted-foreground hover:bg-muted hover:text-primary transition-colors" @click="mobileMenuOpen = false">Contact</NuxtLink>
          </nav>
          <div class="mt-3 flex items-center justify-between border-t pt-3">
            <span class="text-xs text-muted-foreground">{{ tenant?.name ?? 'TransitTrack' }}</span>
            <ThemeToggle />
          </div>
        </div>
      </Transition>
    </header>

    <main class="flex-1">
      <div class="container py-6 md:py-12 animate-fade-in">
        <slot />
      </div>
    </main>

    <footer class="border-t bg-muted/30">
      <div class="container flex flex-col items-center justify-between gap-4 py-10 md:h-24 md:flex-row md:py-0">
        <p class="text-balance text-center text-sm leading-loose text-muted-foreground md:text-left">
          &copy; {{ new Date().getFullYear() }} {{ tenant?.name ?? 'TransitTrack' }}. Tous droits réservés.
        </p>
        <p class="text-sm text-muted-foreground">
          Propulsé par <span class="font-semibold text-foreground">TransitTrack</span>
        </p>
      </div>
    </footer>

    <DemoBadge :is-demo="!!tenant?.is_demo" />
    <ToastHost />
  </div>
</template>
