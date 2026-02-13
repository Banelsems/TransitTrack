<script setup lang="ts">
import { Menu, X } from 'lucide-vue-next'

const mobileMenuOpen = ref(false)
const route = useRoute()

watch(() => route.fullPath, () => {
  mobileMenuOpen.value = false
})
</script>

<template>
  <div class="min-h-screen bg-slate-950 text-white font-sans antialiased selection:bg-indigo-500/30">
    <!-- SaaS Header -->
    <header class="fixed top-0 z-50 w-full border-b border-white/10 bg-slate-950/80 backdrop-blur-md">
      <div class="container flex h-16 items-center justify-between">
        <div class="flex items-center gap-4">
          <button class="p-1.5 rounded-md hover:bg-white/10 md:hidden" @click="mobileMenuOpen = !mobileMenuOpen">
            <Menu v-if="!mobileMenuOpen" :size="22" />
            <X v-else :size="22" />
          </button>

          <NuxtLink to="/platform" class="flex items-center gap-2 font-bold text-xl tracking-tight">
            <div class="flex h-8 w-8 items-center justify-center rounded-lg bg-gradient-to-br from-indigo-500 to-violet-600 shadow-lg shadow-indigo-500/20">
              <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="h-5 w-5 text-white"><path d="M20 10c0 6-8 12-8 12s-8-6-8-12a8 8 0 0 1 16 0Z"/><circle cx="12" cy="10" r="3"/></svg>
            </div>
            <span class="hidden sm:inline">TransitTrack</span>
          </NuxtLink>
        </div>

        <nav class="hidden md:flex items-center gap-8 text-sm font-medium text-slate-400">
          <NuxtLink to="/platform" class="hover:text-white transition-colors">Fonctionnalités</NuxtLink>
          <NuxtLink to="/platform/pricing" class="hover:text-white transition-colors">Tarifs</NuxtLink>
          <NuxtLink to="/platform/testimonials" class="hover:text-white transition-colors">Témoignages</NuxtLink>
          <NuxtLink to="/platform/demo" class="hover:text-white transition-colors">Démo</NuxtLink>
        </nav>

        <div class="flex items-center gap-3 sm:gap-4">
          <NuxtLink to="/admin/login" class="text-sm font-medium text-slate-400 hover:text-white transition-colors hidden sm:block">
            Connexion
          </NuxtLink>
          <NuxtLink to="/platform/pricing" class="rounded-full bg-white px-4 sm:px-5 py-2 text-sm font-semibold text-slate-950 hover:bg-slate-200 transition-colors">
            Commencer
          </NuxtLink>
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
        <div v-if="mobileMenuOpen" class="border-t border-white/10 bg-slate-950/95 backdrop-blur-md px-4 py-3 md:hidden">
          <nav class="flex flex-col gap-1 text-sm font-medium">
            <NuxtLink to="/platform" class="rounded-lg px-3 py-2.5 text-slate-400 hover:bg-white/10 hover:text-white transition-colors">Fonctionnalités</NuxtLink>
            <NuxtLink to="/platform/pricing" class="rounded-lg px-3 py-2.5 text-slate-400 hover:bg-white/10 hover:text-white transition-colors">Tarifs</NuxtLink>
            <NuxtLink to="/platform/testimonials" class="rounded-lg px-3 py-2.5 text-slate-400 hover:bg-white/10 hover:text-white transition-colors">Témoignages</NuxtLink>
            <NuxtLink to="/platform/demo" class="rounded-lg px-3 py-2.5 text-slate-400 hover:bg-white/10 hover:text-white transition-colors">Démo</NuxtLink>
          </nav>
          <div class="mt-3 border-t border-white/10 pt-3">
            <NuxtLink to="/admin/login" class="block rounded-lg px-3 py-2.5 text-sm font-medium text-slate-400 hover:bg-white/10 hover:text-white transition-colors">
              Connexion
            </NuxtLink>
          </div>
        </div>
      </Transition>
    </header>

    <main class="pt-16">
      <slot />
    </main>

    <!-- SaaS Footer -->
    <footer class="border-t border-white/10 bg-slate-950 py-12">
      <div class="container">
        <div class="grid gap-8 md:grid-cols-4">
          <div class="space-y-4">
            <div class="flex items-center gap-2 font-bold text-xl">
              <div class="flex h-8 w-8 items-center justify-center rounded-lg bg-white/10">
                <span class="text-lg">T</span>
              </div>
              <span>TransitTrack</span>
            </div>
            <p class="text-sm text-slate-400 leading-relaxed">
              La solution tout-en-un pour les transitaires modernes. Gerez vos expéditions, vos clients et vos paiements en un seul endroit.
            </p>
          </div>
          
          <div>
            <h4 class="font-semibold text-white mb-4">Produit</h4>
            <ul class="space-y-2 text-sm text-slate-400">
              <li><NuxtLink to="/platform" class="hover:text-indigo-400">Fonctionnalités</NuxtLink></li>
              <li><NuxtLink to="/platform/pricing" class="hover:text-indigo-400">Tarifs</NuxtLink></li>
              <li><NuxtLink to="/platform/testimonials" class="hover:text-indigo-400">Témoignages</NuxtLink></li>
              <li><NuxtLink to="/platform/demo" class="hover:text-indigo-400">Démo gratuite</NuxtLink></li>
            </ul>
          </div>

          <div>
            <h4 class="font-semibold text-white mb-4">Entreprise</h4>
            <ul class="space-y-2 text-sm text-slate-400">
              <li><a href="#" class="hover:text-indigo-400">À propos</a></li>
              <li><a href="#" class="hover:text-indigo-400">Blog</a></li>
              <li><a href="#" class="hover:text-indigo-400">Contact</a></li>
            </ul>
          </div>

          <div>
            <h4 class="font-semibold text-white mb-4">Légal</h4>
            <ul class="space-y-2 text-sm text-slate-400">
              <li><a href="#" class="hover:text-indigo-400">Confidentialité</a></li>
              <li><a href="#" class="hover:text-indigo-400">CGU</a></li>
            </ul>
          </div>
        </div>
        <div class="mt-12 border-t border-white/10 pt-8 text-center text-sm text-slate-500">
          &copy; {{ new Date().getFullYear() }} TransitTrack. Tous droits réservés.
        </div>
      </div>
    </footer>
  </div>
</template>

<style scoped>
/* Custom Scrollbar for SaaS */
::-webkit-scrollbar {
  width: 8px;
}
::-webkit-scrollbar-track {
  background: #020617;
}
::-webkit-scrollbar-thumb {
  background: #1e293b;
  border-radius: 4px;
}
::-webkit-scrollbar-thumb:hover {
  background: #334155;
}
</style>
