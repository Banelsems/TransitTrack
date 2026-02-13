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
    <circle cx="26" cy="26" r="25" class="stroke-current text-success/30" stroke-width="2" />
    <path
      class="checkmark-success stroke-current text-success"
      fill="none"
      stroke-width="3"
      stroke-linecap="round"
      stroke-linejoin="round"
      d="M14 27l8 8 16-16"
    />
  </svg>
</template>

<style scoped>
.checkmark-success {
  stroke-dasharray: 48;
  stroke-dashoffset: 48;
  animation: drawCheck 400ms ease-out 200ms forwards;
}

@keyframes drawCheck {
  to {
    stroke-dashoffset: 0;
  }
}
</style>
