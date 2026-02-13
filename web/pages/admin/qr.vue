<template>
  <div class="rounded-2xl border border-border bg-surface p-6 shadow-sm">
    <div class="flex items-start justify-between gap-6">
      <div>
        <h1 class="text-2xl font-bold text-text-primary">QR Code</h1>
        <p class="mt-1 text-sm text-text-secondary">Partagez votre mini-site en un scan</p>
        <p class="mt-3 text-sm text-text-secondary" v-if="tenantUrl">
          URL: <span class="font-semibold">{{ tenantUrl }}</span>
        </p>
      </div>
      <button
        v-if="qrDataUrl"
        type="button"
        class="h-10 rounded-xl bg-primary-500 px-4 text-sm font-semibold text-white hover:bg-primary-600 transition-colors"
        @click="download"
      >
        Télécharger PNG
      </button>
    </div>

    <div class="mt-6 flex items-center justify-center">
      <div class="rounded-2xl border border-border bg-surface p-4">
        <img v-if="qrDataUrl" :src="qrDataUrl" alt="QR Code" class="h-56 w-56" />
        <div v-else class="h-56 w-56 animate-pulse rounded-xl bg-muted"></div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import QRCode from 'qrcode'

definePageMeta({ layout: 'admin' })

const slug = useTenantSlug()

const tenantUrl = computed(() => {
  if (!slug) return null
  return `https://${slug}.transittrack.com`
})

const qrDataUrl = ref<string | null>(null)

watchEffect(async () => {
  if (!tenantUrl.value) {
    qrDataUrl.value = null
    return
  }

  qrDataUrl.value = await QRCode.toDataURL(tenantUrl.value, { width: 512, margin: 2 })
})

function download() {
  if (!qrDataUrl.value || !slug) return

  const a = document.createElement('a')
  a.href = qrDataUrl.value
  a.download = `${slug}-transittrack.png`
  a.click()
}
</script>
