<script setup lang="ts">
const { toasts } = useToast()
</script>

<template>
  <Teleport to="body">
    <div class="fixed bottom-4 left-1/2 z-50 flex -translate-x-1/2 flex-col gap-2">
      <TransitionGroup
        enter-active-class="transition duration-200 ease-out"
        enter-from-class="translate-y-2 opacity-0"
        enter-to-class="translate-y-0 opacity-100"
        leave-active-class="transition duration-150 ease-in"
        leave-from-class="translate-y-0 opacity-100"
        leave-to-class="translate-y-2 opacity-0"
      >
        <div
          v-for="toast in toasts"
          :key="toast.id"
          class="w-[min(92vw,420px)] rounded-xl border bg-surface px-4 py-3 text-sm text-text-primary shadow-lg"
          :class="{
            'border-destructive/30 bg-red-50 text-red-900 dark:bg-red-950 dark:text-red-200': toast.variant === 'destructive',
            'border-success/30 bg-emerald-50 text-emerald-900 dark:bg-emerald-950 dark:text-emerald-200': toast.variant === 'success',
          }"
        >
          <p v-if="toast.title" class="font-semibold">{{ toast.title }}</p>
          <p v-if="toast.description" :class="{ 'mt-1 text-xs opacity-80': toast.title }">{{ toast.description }}</p>
        </div>
      </TransitionGroup>
    </div>
  </Teleport>
</template>
