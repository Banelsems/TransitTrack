<template>
  <div class="overflow-hidden">
    <!-- Hero Section -->
    <section class="relative pt-20 pb-32 overflow-hidden">
      <!-- Background Effects -->
      <div class="absolute top-0 left-1/2 -translate-x-1/2 w-[1000px] h-[500px] bg-indigo-500/20 rounded-full blur-[100px] -z-10"></div>
      <div class="absolute bottom-0 right-0 w-[800px] h-[600px] bg-violet-500/10 rounded-full blur-[120px] -z-10"></div>

      <div class="container text-center">
        <div class="inline-flex items-center gap-2 rounded-full border border-indigo-500/30 bg-indigo-500/10 px-3 py-1 text-xs font-medium text-indigo-300 mb-8 animate-fade-in">
          <span class="relative flex h-2 w-2">
            <span class="animate-ping absolute inline-flex h-full w-full rounded-full bg-indigo-400 opacity-75"></span>
            <span class="relative inline-flex rounded-full h-2 w-2 bg-indigo-500"></span>
          </span>
          Nouvelle version 2.0 disponible
        </div>

        <h1 class="mx-auto max-w-4xl text-3xl font-bold tracking-tight text-white sm:text-5xl lg:text-7xl mb-6 bg-clip-text text-transparent bg-gradient-to-b from-white to-white/60">
          La plateforme ultime pour les <br class="hidden sm:block" /> <span class="text-indigo-400">transitaires modernes</span>
        </h1>
        
        <p class="mx-auto max-w-2xl text-lg text-slate-400 mb-10 leading-relaxed">
          Automatisez votre logistique, offrez un suivi en temps réel à vos clients et encaissez vos paiements plus rapidement. TransitTrack propulse votre business vers de nouveaux sommets.
        </p>

        <div class="flex flex-col sm:flex-row items-center justify-center gap-4">
          <NuxtLink to="/platform/pricing" class="h-12 px-8 rounded-full bg-indigo-600 text-white font-semibold hover:bg-indigo-500 transition-all flex items-center justify-center shadow-lg shadow-indigo-500/25 w-full sm:w-auto">
            Commencer gratuitement
          </NuxtLink>
          <button class="h-12 px-8 rounded-full border border-white/10 bg-white/5 text-white font-semibold hover:bg-white/10 transition-all flex items-center justify-center backdrop-blur-sm w-full sm:w-auto">
            Voir la démo
          </button>
        </div>

        <!-- Dashboard Preview -->
        <div class="mt-20 relative mx-auto max-w-5xl rounded-2xl border border-white/10 bg-slate-900/50 p-2 shadow-2xl backdrop-blur-sm lg:rounded-3xl lg:p-4">
          <div class="rounded-xl lg:rounded-2xl overflow-hidden border border-white/5 bg-slate-950 aspect-[16/9] relative group">
             <!-- Placeholder for Dashboard UI -->
             <div class="absolute inset-0 flex items-center justify-center bg-gradient-to-br from-slate-900 to-slate-950">
                <div class="text-center">
                   <div class="mx-auto h-20 w-20 rounded-2xl bg-indigo-500/20 flex items-center justify-center mb-4 group-hover:scale-110 transition-transform duration-500">
                      <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="w-10 h-10 text-indigo-400">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M3 13.125C3 12.504 3.504 12 4.125 12h2.25c.621 0 1.125.504 1.125 1.125v6.75C7.5 20.496 6.996 21 6.375 21h-2.25A1.125 1.125 0 0 1 3 19.875v-6.75ZM9.75 8.625c0-.621.504-1.125 1.125-1.125h2.25c.621 0 1.125.504 1.125 1.125v11.25c0 .621-.504 1.125-1.125 1.125h-2.25a1.125 1.125 0 0 1-1.125-1.125V8.625ZM16.5 4.125c0-.621.504-1.125 1.125-1.125h2.25C20.496 3 21 3.504 21 4.125v15.75c0 .621-.504 1.125-1.125 1.125h-2.25a1.125 1.125 0 0 1-1.125-1.125V4.125Z" />
                      </svg>
                   </div>
                   <p class="text-slate-500 font-medium">Tableau de bord interactif</p>
                </div>
             </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Features Section -->
    <section class="py-24 bg-slate-950 relative">
      <div class="container">
        <div class="text-center max-w-3xl mx-auto mb-16">
          <h2 class="text-3xl font-bold text-white mb-4">Tout ce dont vous avez besoin</h2>
          <p class="text-slate-400">Une suite complète d'outils conçus pour simplifier la gestion de votre entreprise de transit, de la réception du colis à la livraison finale.</p>
        </div>

        <div class="grid md:grid-cols-3 gap-8">
          <div class="p-8 rounded-3xl border border-white/5 bg-white/5 hover:bg-white/10 transition-colors group">
            <div class="h-12 w-12 rounded-2xl bg-indigo-500/20 flex items-center justify-center mb-6 text-indigo-400 group-hover:text-indigo-300 group-hover:scale-110 transition-all">
              <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="w-6 h-6"><path stroke-linecap="round" stroke-linejoin="round" d="M15.042 21.672 13.684 16.6m0 0-2.51 2.225.569-9.47 5.227 7.917-3.286-.672ZM12 2.25V4.5m5.834.166-1.591 1.591M20.25 10.5H18M7.757 14.743l-1.59 1.59M6 10.5H3.75m4.007-4.243-1.59-1.59" /></svg>
            </div>
            <h3 class="text-xl font-bold text-white mb-3">Suivi en temps réel</h3>
            <p class="text-slate-400 leading-relaxed">Offrez à vos clients une transparence totale avec un portail de suivi dédié et des notifications automatiques par email et WhatsApp.</p>
          </div>

          <div class="p-8 rounded-3xl border border-white/5 bg-white/5 hover:bg-white/10 transition-colors group">
            <div class="h-12 w-12 rounded-2xl bg-emerald-500/20 flex items-center justify-center mb-6 text-emerald-400 group-hover:text-emerald-300 group-hover:scale-110 transition-all">
              <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="w-6 h-6"><path stroke-linecap="round" stroke-linejoin="round" d="M2.25 8.25h19.5M2.25 9h19.5m-16.5 5.25h6m-6 2.25h3m-3.75 3h15a2.25 2.25 0 0 0 2.25-2.25V6.75A2.25 2.25 0 0 0 19.5 4.5h-15a2.25 2.25 0 0 0-2.25 2.25v10.5A2.25 2.25 0 0 0 4.5 19.5Z" /></svg>
            </div>
            <h3 class="text-xl font-bold text-white mb-3">Paiements Intégrés</h3>
            <p class="text-slate-400 leading-relaxed">Générez des liens de paiement, acceptez les cartes bancaires et Mobile Money, et suivez votre trésorerie sans effort.</p>
          </div>

          <div class="p-8 rounded-3xl border border-white/5 bg-white/5 hover:bg-white/10 transition-colors group">
            <div class="h-12 w-12 rounded-2xl bg-amber-500/20 flex items-center justify-center mb-6 text-amber-400 group-hover:text-amber-300 group-hover:scale-110 transition-all">
              <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="w-6 h-6"><path stroke-linecap="round" stroke-linejoin="round" d="M10.5 6a7.5 7.5 0 1 0 7.5 7.5h-7.5V6Z" /><path stroke-linecap="round" stroke-linejoin="round" d="M13.5 10.5H21A7.5 7.5 0 0 0 13.5 3v7.5Z" /></svg>
            </div>
            <h3 class="text-xl font-bold text-white mb-3">Statistiques Avancées</h3>
            <p class="text-slate-400 leading-relaxed">Visualisez vos performances, identifiez les tendances et prenez des décisions éclairées grâce à des tableaux de bord détaillés.</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Stats Section -->
    <section class="py-24 border-y border-white/5 bg-slate-900/50">
      <div class="container">
        <div class="grid grid-cols-2 md:grid-cols-4 gap-8 text-center">
          <div>
            <div class="text-4xl font-bold text-white mb-2">10k+</div>
            <div class="text-sm text-slate-500 font-medium uppercase tracking-wider">Colis suivis</div>
          </div>
          <div>
            <div class="text-4xl font-bold text-white mb-2">500+</div>
            <div class="text-sm text-slate-500 font-medium uppercase tracking-wider">Transitaires</div>
          </div>
          <div>
            <div class="text-4xl font-bold text-white mb-2">99.9%</div>
            <div class="text-sm text-slate-500 font-medium uppercase tracking-wider">Disponibilité</div>
          </div>
          <div>
            <div class="text-4xl font-bold text-white mb-2">24/7</div>
            <div class="text-sm text-slate-500 font-medium uppercase tracking-wider">Support</div>
          </div>
        </div>
      </div>
    </section>

    <!-- CTA Section -->
    <section class="py-32 relative overflow-hidden">
      <div class="absolute inset-0 bg-indigo-600/10"></div>
      <div class="container relative z-10 text-center">
        <h2 class="text-3xl md:text-5xl font-bold text-white mb-6">Prêt à transformer votre logistique ?</h2>
        <p class="text-xl text-slate-300 mb-10 max-w-2xl mx-auto">Rejoignez des centaines de transitaires qui font confiance à TransitTrack pour développer leur activité.</p>
        <NuxtLink to="/platform/pricing" class="inline-flex h-14 items-center justify-center rounded-full bg-white px-8 text-lg font-bold text-indigo-600 shadow-xl hover:bg-indigo-50 transition-all">
          Commencer maintenant
        </NuxtLink>
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
definePageMeta({
  layout: 'saas'
})
</script>
