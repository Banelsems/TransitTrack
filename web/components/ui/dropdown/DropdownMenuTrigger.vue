<script setup lang="ts">
import { DropdownMenuTrigger } from 'radix-vue'
</script>

<template>
  <DropdownMenuTrigger class="focus:outline-none">
    <slot />
  </DropdownMenuTrigger>
</template>
