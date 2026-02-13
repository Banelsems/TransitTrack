<template>
  <div class="dots-loader flex gap-1">
    <span class="h-1.5 w-1.5 rounded-full bg-primary-500"></span>
    <span class="h-1.5 w-1.5 rounded-full bg-primary-500"></span>
    <span class="h-1.5 w-1.5 rounded-full bg-primary-500"></span>
  </div>
</template>

<style scoped>
.dots-loader span {
  animation: dotBounce 1.4s ease-in-out infinite;
}

.dots-loader span:nth-child(2) { animation-delay: 0.2s; }
.dots-loader span:nth-child(3) { animation-delay: 0.4s; }

@keyframes dotBounce {
  0%, 80%, 100% { transform: scale(0.6); opacity: 0.5; }
  40% { transform: scale(1); opacity: 1; }
}
</style>
