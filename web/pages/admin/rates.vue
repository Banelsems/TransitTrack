<template>
  <div>
    <div class="mb-6 flex items-end justify-between gap-4">
      <div>
        <h1 class="text-2xl font-bold text-text-primary">Mes Tarifs</h1>
        <p class="mt-1 text-sm text-text-secondary">Gérer les tarifs publics</p>
      </div>
      <button
        type="button"
        class="rounded-xl border border-border bg-surface px-4 py-2 text-sm font-semibold text-text-primary hover:bg-surface-elevated transition-colors"
        @click="reload"
      >
        Actualiser
      </button>
    </div>

    <div class="grid gap-6 lg:grid-cols-3">
      <div class="lg:col-span-2">
        <div class="overflow-hidden rounded-2xl border border-border bg-surface shadow-sm">
          <table class="w-full border-collapse">
            <thead class="bg-background-alt">
              <tr class="text-left text-xs font-semibold uppercase tracking-wide text-text-secondary">
                <th class="px-4 py-3">Destination</th>
                <th class="px-4 py-3">Type</th>
                <th class="px-4 py-3">Prix/Kg</th>
                <th class="px-4 py-3">Min</th>
                <th class="px-4 py-3">Délai</th>
                <th class="px-4 py-3">Actif</th>
                <th class="px-4 py-3"></th>
              </tr>
            </thead>
            <tbody class="divide-y divide-border">
              <tr v-for="rate in rates" :key="rate.id" class="text-sm text-text-primary">
                <td class="px-4 py-3">{{ rate.country_destination }}</td>
                <td class="px-4 py-3">{{ rate.transport_type }}</td>
                <td class="px-4 py-3">{{ rate.price_per_kg }}</td>
                <td class="px-4 py-3">{{ rate.minimum_charge }}</td>
                <td class="px-4 py-3">{{ rate.estimated_days }} j</td>
                <td class="px-4 py-3">
                  <span
                    class="inline-flex items-center rounded-full px-2 py-1 text-xs font-semibold"
                    :class="rate.active ? 'bg-success/10 text-success' : 'bg-muted text-text-muted'"
                  >
                    {{ rate.active ? 'Oui' : 'Non' }}
                  </span>
                </td>
                <td class="px-4 py-3 text-right">
                  <button
                    type="button"
                    class="rounded-xl border border-border bg-surface px-3 py-2 text-sm font-semibold text-text-primary hover:bg-surface-elevated transition-colors"
                    @click="select(rate)"
                  >
                    Modifier
                  </button>
                </td>
              </tr>
              <tr v-if="rates.length === 0">
                <td colspan="7" class="px-4 py-6 text-center text-sm text-text-tertiary">
                  Aucun tarif.
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>

      <div class="space-y-6">
        <div class="rounded-2xl border border-border bg-surface p-5 shadow-sm">
          <h2 class="text-sm font-semibold text-text-primary">Ajouter un tarif</h2>
          <form class="mt-4 space-y-3" @submit.prevent="createRate">
            <input
              v-model="newRate.country_destination"
              class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary outline-none focus:border-primary-400"
              placeholder="Destination (ex: Sénégal)"
              required
            />
            <select
              v-model="newRate.transport_type"
              class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary outline-none focus:border-primary-400"
              required
            >
              <option value="AIR">AIR</option>
              <option value="SEA">SEA</option>
            </select>
            <input
              v-model="newRate.price_per_kg"
              class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary outline-none focus:border-primary-400"
              placeholder="Prix/Kg (ex: 2.50)"
              required
            />
            <input
              v-model="newRate.minimum_charge"
              class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary outline-none focus:border-primary-400"
              placeholder="Minimum (ex: 10.00)"
              required
            />
            <input
              v-model.number="newRate.estimated_days"
              type="number"
              min="1"
              class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary outline-none focus:border-primary-400"
              placeholder="Délai (jours)"
              required
            />
            <button
              type="submit"
              class="w-full rounded-xl bg-primary-500 px-4 py-2 text-sm font-semibold text-white hover:bg-primary-600 transition-colors"
              :disabled="loading"
            >
              Ajouter
            </button>
            <p v-if="error" class="text-sm text-error">{{ error }}</p>
          </form>
        </div>

        <div v-if="selected" class="rounded-2xl border border-border bg-surface p-5 shadow-sm">
          <h2 class="text-sm font-semibold text-text-primary">Modifier</h2>
          <form class="mt-4 space-y-3" @submit.prevent="updateSelected">
            <div class="text-xs text-text-tertiary">{{ selected.country_destination }} / {{ selected.transport_type }}</div>
            <input v-model="selected.price_per_kg" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary" />
            <input v-model="selected.minimum_charge" class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary" />
            <input
              v-model.number="selected.estimated_days"
              type="number"
              min="1"
              class="w-full rounded-xl border border-border bg-surface px-3 py-2 text-sm text-text-primary"
            />
            <label class="flex items-center gap-2 text-sm text-text-secondary">
              <input v-model="selected.active" type="checkbox" class="h-4 w-4" />
              Actif
            </label>
            <button type="submit" class="w-full rounded-xl bg-primary-500 px-4 py-2 text-sm font-semibold text-white hover:bg-primary-600 transition-colors">
              Enregistrer
            </button>
          </form>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
definePageMeta({ layout: 'admin' })

type Rate = {
  id: number
  country_destination: string
  transport_type: 'AIR' | 'SEA'
  price_per_kg: string
  minimum_charge: string
  estimated_days: number
  active: boolean
}

const { apiBase, authHeaders, requireAuth } = useAdminAuth()
const { show } = useToast()

const rates = ref<Rate[]>([])
const selected = ref<Rate | null>(null)
const loading = ref(false)
const error = ref<string | null>(null)

const newRate = ref<Omit<Rate, 'id'>>({
  country_destination: '',
  transport_type: 'AIR',
  price_per_kg: '',
  minimum_charge: '',
  estimated_days: 1,
  active: true,
})

async function reload() {
  if (!(await requireAuth())) return

  error.value = null
  rates.value = await $fetch<Rate[]>(`${apiBase}/api/admin/rates`, { headers: authHeaders() })
}

function select(rate: Rate) {
  selected.value = { ...rate }
}

async function createRate() {
  if (!(await requireAuth())) return

  loading.value = true
  error.value = null
  try {
    await $fetch(`${apiBase}/api/admin/rates`, {
      method: 'POST',
      body: newRate.value,
      headers: authHeaders(),
    })
    newRate.value = {
      country_destination: '',
      transport_type: 'AIR',
      price_per_kg: '',
      minimum_charge: '',
      estimated_days: 1,
      active: true,
    }
    await reload()
    show('Tarif ajouté', 2000)
  } catch (e: any) {
    error.value = e?.data?.message ?? 'Erreur'
  } finally {
    loading.value = false
  }
}

async function updateSelected() {
  if (!(await requireAuth()) || !selected.value) return

  loading.value = true
  error.value = null
  try {
    await $fetch(`${apiBase}/api/admin/rates/${selected.value.id}`, {
      method: 'PATCH',
      body: {
        price_per_kg: selected.value.price_per_kg,
        minimum_charge: selected.value.minimum_charge,
        estimated_days: selected.value.estimated_days,
        active: selected.value.active,
      },
      headers: authHeaders(),
    })
    await reload()
    show('Tarif mis à jour', 2000)
  } catch (e: any) {
    error.value = e?.data?.message ?? 'Erreur'
  } finally {
    loading.value = false
  }
}

onMounted(() => reload())
</script>
