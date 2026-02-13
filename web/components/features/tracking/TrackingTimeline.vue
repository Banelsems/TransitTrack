<script setup lang="ts">
import { ref } from 'vue'
import { useIntersectionObserver } from '@vueuse/core'
import { Package, Truck, CheckCircle } from 'lucide-vue-next'

// This would typically come from an API
const timelineEvents = ref([
  { id: 1, icon: Package, title: 'Colis créé', description: 'Le colis a été enregistré dans notre système.', location: 'Entrepôt A', timestamp: '2026-02-12 09:00', visible: false },
  { id: 2, icon: Truck, title: 'En transit', description: 'Le colis a quitté l\'entrepôt.', location: 'Paris, France', timestamp: '2026-02-12 14:30', visible: false },
  { id: 3, icon: Truck, title: 'Arrivé au centre de tri', description: 'Le colis est en cours de traitement.', location: 'Lyon, France', timestamp: '2026-02-13 02:15', visible: false },
  { id: 4, icon: CheckCircle, title: 'Livré', description: 'Le colis a été livré avec succès.', location: 'Marseille, France', timestamp: '2026-02-13 11:45', visible: false },
])

import { onMounted } from 'vue'

const itemRefs = ref<HTMLElement[]>([])

onMounted(() => {
  itemRefs.value.forEach((item, index) => {
    if (item) {
      const { stop } = useIntersectionObserver(
        item,
        ([{ isIntersecting }]) => {
          if (isIntersecting) {
            setTimeout(() => {
              timelineEvents.value[index].visible = true
            }, index * 100) // Staggered animation
            stop() // Stop observing after it becomes visible
          }
        }
      )
    }
  })
})
</script>

<template>
  <div class="relative pl-8">
    <!-- Vertical line -->
    <div class="absolute left-4 top-2 h-full w-0.5 bg-border"></div>

    <div v-for="(event, index) in timelineEvents" :key="event.id" class="relative mb-8">
      <div :ref="el => { if (el) itemRefs[index] = el as HTMLElement }">
        <transition
          enter-active-class="transition-all duration-500 ease-out"
          enter-from-class="opacity-0 translate-x-4"
          enter-to-class="opacity-100 translate-x-0"
        >
          <div v-if="event.visible" class="flex items-start">
            <!-- Icon & Dot -->
            <div class="absolute left-0 top-1.5 -translate-x-1/2 flex h-8 w-8 items-center justify-center rounded-full bg-surface">
              <div class="flex h-6 w-6 items-center justify-center rounded-full" :class="index === timelineEvents.length - 1 ? 'bg-primary-500 text-white' : 'bg-secondary-200 dark:bg-secondary-800 text-text-secondary'">
                <component :is="event.icon" :size="14" />
              </div>
            </div>

            <!-- Content -->
            <div class="ml-4 flex-1">
              <p class="font-semibold text-text-primary">{{ event.title }}</p>
              <p class="text-sm text-text-secondary">{{ event.description }}</p>
              <p class="mt-1 text-xs text-text-muted">{{ event.location }} - {{ event.timestamp }}</p>
            </div>
          </div>
        </transition>
        <!-- Placeholder for height calculation before animation -->
        <div v-if="!event.visible" class="h-16"></div>
      </div>
    </div>
  </div>
</template>
