<template>
  <div class="rounded-2xl border border-border bg-surface p-6 shadow-sm">
    <h1 class="text-xl font-bold text-text-primary">Connexion</h1>
    <p class="mt-1 text-sm text-text-secondary">Espace admin</p>

    <form class="mt-6 space-y-4" @submit.prevent="onSubmit">
      <div>
        <label class="block text-sm font-semibold text-text-primary">Email</label>
        <input
          v-model="email"
          type="email"
          class="mt-2 w-full rounded-xl border border-border bg-surface px-4 py-3 text-sm text-text-primary outline-none focus:border-primary-400"
          required
        />
      </div>
      <div>
        <label class="block text-sm font-semibold text-text-primary">Mot de passe</label>
        <input
          v-model="password"
          type="password"
          class="mt-2 w-full rounded-xl border border-border bg-surface px-4 py-3 text-sm text-text-primary outline-none focus:border-primary-400"
          required
        />
      </div>
      <button
        type="submit"
        class="w-full rounded-xl bg-primary-500 px-4 py-3 text-sm font-semibold text-white hover:bg-primary-600 transition-colors"
        :disabled="loading"
      >
        Se connecter
      </button>
      <p v-if="error" class="text-sm text-error">{{ error }}</p>
    </form>
  </div>
</template>

<script setup lang="ts">
definePageMeta({ layout: 'admin' })

const { login, initToken, isAuthenticated } = useAdminAuth()

const email = ref('')
const password = ref('')
const loading = ref(false)
const error = ref<string | null>(null)

async function onSubmit() {
  loading.value = true
  error.value = null
  try {
    await login(email.value, password.value)
    await navigateTo('/admin')
  } catch (e: any) {
    error.value = e?.data?.message ?? e?.message ?? 'Connexion impossible'
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  initToken()
  if (isAuthenticated()) {
    navigateTo('/admin')
  }
})
</script>
