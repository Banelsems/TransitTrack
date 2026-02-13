<script setup lang="ts">
withDefaults(defineProps<{ size?: number | string }>(), {
  size: 48,
})
</script>

<template>
  <svg
    :width="size"
    :height="size"
    viewBox="0 0 52 52"
    fill="none"
    xmlns="http://www.w3.org/2000/svg"
  >
    <circle cx="26" cy="26" r="25" class="stroke-current text-error/30" stroke-width="2" />
    <path
      class="x-error-1 stroke-current text-error"
      stroke-width="3"
      stroke-linecap="round"
      d="M16 16 36 36"
    />
    <path
      class="x-error-2 stroke-current text-error"
      stroke-width="3"
      stroke-linecap="round"
      d="M36 16 16 36"
    />
  </svg>
</template>

<style scoped>
.x-error-1, .x-error-2 {
  stroke-dasharray: 29;
  stroke-dashoffset: 29;
}

.x-error-1 {
  animation: drawX 300ms ease-out 200ms forwards;
}
.x-error-2 {
  animation: drawX 300ms ease-out 400ms forwards;
}

@keyframes drawX {
  to {
    stroke-dashoffset: 0;
  }
}
</style>
