<template>
  <div class="rounded-2xl border border-gray-200 bg-white p-5 shadow-sm">
    <div v-if="events.length === 0" class="text-sm text-gray-500">Aucun événement.</div>
    <ol v-else class="relative border-s border-gray-200">
      <li v-for="event in events" :key="event.id" class="ms-6 py-4">
        <span class="absolute -start-1.5 mt-1.5 flex h-3 w-3 rounded-full bg-gray-400"></span>
        <div class="flex items-start justify-between gap-4">
          <div>
            <p class="text-sm font-semibold text-gray-900">
              {{ event.title ?? event.status }}
            </p>
            <p v-if="event.description" class="mt-1 text-sm text-gray-700">
              {{ event.description }}
            </p>
            <p v-if="event.location" class="mt-1 text-xs text-gray-500">
              {{ event.location }}
            </p>
          </div>
          <time class="shrink-0 text-xs text-gray-500">{{ formatDate(event.occurred_at) }}</time>
        </div>
      </li>
    </ol>
  </div>
</template>

<script setup lang="ts">
import type { TrackingEvent } from '~/stores/tenant'

defineProps<{
  events: TrackingEvent[]
}>()

function formatDate(iso: string) {
  const d = new Date(iso)
  if (Number.isNaN(d.getTime())) return iso
  return d.toLocaleString()
}
</script>
