<template>
  <Teleport to="body">
    <Transition name="modal">
      <div v-if="modelValue" class="fixed inset-0 z-50 flex items-center justify-center p-4" @click.self="close">
        <div class="fixed inset-0 bg-black/60 backdrop-blur-sm" @click="close" />
        <div class="relative w-full max-w-lg rounded-2xl border border-white/10 bg-slate-900 p-6 shadow-2xl max-h-[90vh] overflow-y-auto">
          <!-- Close -->
          <button @click="close" class="absolute top-4 right-4 text-slate-400 hover:text-white transition-colors">
            <XIcon class="h-5 w-5" />
          </button>

          <!-- Step 1: User Info -->
          <div v-if="step === 1">
            <h2 class="text-xl font-bold text-white mb-1">Souscrire au plan {{ plan?.name }}</h2>
            <p class="text-sm text-slate-400 mb-6">{{ billingCycle === 'monthly' ? `${plan?.price_monthly}€/mois` : `${plan?.price_yearly}€/an` }}</p>

            <div class="space-y-4">
              <div>
                <label class="block text-sm font-medium text-slate-300 mb-1">Nom complet *</label>
                <input v-model="form.user_name" type="text" class="w-full rounded-lg border border-white/10 bg-white/5 px-4 py-2.5 text-white placeholder-slate-500 focus:border-indigo-500 focus:outline-none" placeholder="Jean Dupont" />
              </div>
              <div>
                <label class="block text-sm font-medium text-slate-300 mb-1">Email *</label>
                <input v-model="form.user_email" type="email" class="w-full rounded-lg border border-white/10 bg-white/5 px-4 py-2.5 text-white placeholder-slate-500 focus:border-indigo-500 focus:outline-none" placeholder="jean@exemple.com" />
              </div>
              <div>
                <label class="block text-sm font-medium text-slate-300 mb-1">Nom de l'entreprise</label>
                <input v-model="form.company_name" type="text" class="w-full rounded-lg border border-white/10 bg-white/5 px-4 py-2.5 text-white placeholder-slate-500 focus:border-indigo-500 focus:outline-none" placeholder="Mon Entreprise SARL" />
              </div>
            </div>

            <button @click="goToStep2" :disabled="!form.user_name || !form.user_email" class="mt-6 w-full rounded-xl bg-indigo-600 py-3 font-semibold text-white hover:bg-indigo-500 transition-colors disabled:opacity-40 disabled:cursor-not-allowed">
              Continuer
            </button>
          </div>

          <!-- Step 2: Payment Method -->
          <div v-if="step === 2">
            <button @click="step = 1" class="flex items-center gap-1 text-sm text-slate-400 hover:text-white mb-4 transition-colors">
              <ArrowLeftIcon class="h-4 w-4" /> Retour
            </button>
            <h2 class="text-xl font-bold text-white mb-6">Choisir le mode de paiement</h2>

            <div class="space-y-3">
              <button
                v-for="method in methods"
                :key="method.id"
                @click="selectMethod(method)"
                class="w-full flex items-center gap-4 rounded-xl border p-4 text-left transition-all"
                :class="selectedMethod?.id === method.id ? 'border-indigo-500 bg-indigo-500/10' : 'border-white/10 bg-white/5 hover:border-white/20'"
              >
                <div class="flex h-10 w-10 items-center justify-center rounded-lg bg-white/10 text-white">
                  <CreditCardIcon v-if="method.type === 'card'" class="h-5 w-5" />
                  <SmartphoneIcon v-else-if="method.type === 'digital_wallet'" class="h-5 w-5" />
                  <BanknoteIcon v-else class="h-5 w-5" />
                </div>
                <div>
                  <div class="font-medium text-white">{{ method.name }}</div>
                  <div v-if="method.requires_validation" class="text-xs text-slate-400">Validation manuelle requise</div>
                </div>
              </button>
            </div>

            <!-- Custom Providers (shown when "Autre" is selected) -->
            <div v-if="selectedMethod?.type === 'manual' && customProviders.length" class="mt-6">
              <h3 class="text-sm font-medium text-slate-300 mb-3">Choisir un fournisseur :</h3>
              <div class="space-y-2">
                <button
                  v-for="provider in customProviders"
                  :key="provider.id"
                  @click="selectedProvider = provider"
                  class="w-full flex items-center gap-3 rounded-lg border p-3 text-left transition-all text-sm"
                  :class="selectedProvider?.id === provider.id ? 'border-indigo-500 bg-indigo-500/10' : 'border-white/10 bg-white/5 hover:border-white/20'"
                >
                  <div class="font-medium text-white">{{ provider.name }}</div>
                  <div class="text-xs text-slate-400 ml-auto">{{ provider.phone_number }}</div>
                </button>
              </div>
            </div>

            <button
              @click="submitPayment"
              :disabled="!selectedMethod || (selectedMethod.type === 'manual' && !selectedProvider) || submitting"
              class="mt-6 w-full rounded-xl bg-indigo-600 py-3 font-semibold text-white hover:bg-indigo-500 transition-colors disabled:opacity-40 disabled:cursor-not-allowed"
            >
              <span v-if="submitting">Traitement...</span>
              <span v-else>Confirmer le paiement</span>
            </button>
          </div>

          <!-- Step 3: Proof Upload (for manual methods) -->
          <div v-if="step === 3">
            <h2 class="text-xl font-bold text-white mb-2">Envoyer la preuve de paiement</h2>
            <p class="text-sm text-slate-400 mb-6">
              Envoyez <strong class="text-white">{{ amount }}€</strong> à
              <strong class="text-white">{{ selectedProvider?.name }}</strong>
              ({{ selectedProvider?.phone_number }})
            </p>

            <div v-if="selectedProvider?.instructions" class="mb-6 rounded-lg border border-amber-500/20 bg-amber-500/5 p-4 text-sm text-amber-200">
              {{ selectedProvider.instructions }}
            </div>

            <div class="space-y-4">
              <div>
                <label class="block text-sm font-medium text-slate-300 mb-1">Référence de transaction</label>
                <input v-model="proofForm.transaction_ref" type="text" class="w-full rounded-lg border border-white/10 bg-white/5 px-4 py-2.5 text-white placeholder-slate-500 focus:border-indigo-500 focus:outline-none" placeholder="Ex: TXN123456" />
              </div>
              <div class="grid grid-cols-2 gap-3">
                <div>
                  <label class="block text-sm font-medium text-slate-300 mb-1">Date</label>
                  <input v-model="proofForm.payment_date" type="date" class="w-full rounded-lg border border-white/10 bg-white/5 px-4 py-2.5 text-white focus:border-indigo-500 focus:outline-none" />
                </div>
                <div>
                  <label class="block text-sm font-medium text-slate-300 mb-1">Heure</label>
                  <input v-model="proofForm.payment_time" type="time" class="w-full rounded-lg border border-white/10 bg-white/5 px-4 py-2.5 text-white focus:border-indigo-500 focus:outline-none" />
                </div>
              </div>
              <div>
                <label class="block text-sm font-medium text-slate-300 mb-1">Notes</label>
                <textarea v-model="proofForm.notes" rows="2" class="w-full rounded-lg border border-white/10 bg-white/5 px-4 py-2.5 text-white placeholder-slate-500 focus:border-indigo-500 focus:outline-none resize-none" placeholder="Informations supplémentaires..." />
              </div>
            </div>

            <button @click="submitProofData" :disabled="submitting" class="mt-6 w-full rounded-xl bg-indigo-600 py-3 font-semibold text-white hover:bg-indigo-500 transition-colors disabled:opacity-40">
              <span v-if="submitting">Envoi...</span>
              <span v-else>Envoyer la preuve</span>
            </button>
          </div>

          <!-- Step 4: Confirmation -->
          <div v-if="step === 4" class="text-center py-6">
            <div class="mx-auto mb-4 flex h-16 w-16 items-center justify-center rounded-full bg-emerald-500/10">
              <CheckCircleIcon class="h-8 w-8 text-emerald-400" />
            </div>
            <h2 class="text-xl font-bold text-white mb-2">
              {{ paymentResult?.status === 'awaiting_validation' ? 'Preuve envoyée !' : 'Paiement initié !' }}
            </h2>
            <p class="text-sm text-slate-400 mb-6">
              {{ paymentResult?.status === 'awaiting_validation'
                ? 'Votre preuve de paiement a été envoyée. Nous la vérifierons dans les plus brefs délais.'
                : 'Votre paiement est en cours de traitement. Vous recevrez un email de confirmation.'
              }}
            </p>
            <button @click="close" class="rounded-xl bg-white/10 px-6 py-2.5 font-medium text-white hover:bg-white/20 transition-colors">
              Fermer
            </button>
          </div>

          <!-- Error -->
          <div v-if="error" class="mt-4 rounded-lg border border-red-500/20 bg-red-500/5 p-3 text-sm text-red-300">
            {{ error }}
          </div>
        </div>
      </div>
    </Transition>
  </Teleport>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import { XIcon, ArrowLeftIcon, CreditCardIcon, SmartphoneIcon, BanknoteIcon, CheckCircleIcon } from 'lucide-vue-next'

const props = defineProps<{
  modelValue: boolean
  plan: any
  billingCycle: 'monthly' | 'yearly'
}>()

const emit = defineEmits<{
  'update:modelValue': [value: boolean]
}>()

const { getPaymentMethods, getCustomProviders, initiatePayment, submitProof } = usePlatformApi()

const step = ref(1)
const methods = ref<any[]>([])
const customProviders = ref<any[]>([])
const selectedMethod = ref<any>(null)
const selectedProvider = ref<any>(null)
const submitting = ref(false)
const error = ref('')
const paymentResult = ref<any>(null)
const createdPaymentId = ref<number | null>(null)

const form = ref({
  user_name: '',
  user_email: '',
  company_name: '',
})

const proofForm = ref({
  transaction_ref: '',
  payment_date: '',
  payment_time: '',
  notes: '',
})

const amount = computed(() => {
  if (!props.plan) return 0
  return props.billingCycle === 'yearly' ? props.plan.price_yearly : props.plan.price_monthly
})

watch(() => props.modelValue, async (open) => {
  if (open) {
    step.value = 1
    error.value = ''
    selectedMethod.value = null
    selectedProvider.value = null
    paymentResult.value = null
    createdPaymentId.value = null
    try {
      const [m, p] = await Promise.all([getPaymentMethods(), getCustomProviders()])
      methods.value = m
      customProviders.value = p
    } catch {
      error.value = 'Impossible de charger les méthodes de paiement.'
    }
  }
})

function close() {
  emit('update:modelValue', false)
}

function goToStep2() {
  if (!form.value.user_name || !form.value.user_email) return
  error.value = ''
  step.value = 2
}

function selectMethod(method: any) {
  selectedMethod.value = method
  selectedProvider.value = null
}

async function submitPayment() {
  if (!selectedMethod.value || !props.plan) return
  submitting.value = true
  error.value = ''

  try {
    const result = await initiatePayment({
      plan_id: props.plan.id,
      payment_method_id: selectedMethod.value.id,
      custom_provider_id: selectedProvider.value?.id,
      billing_cycle: props.billingCycle,
      user_email: form.value.user_email,
      user_name: form.value.user_name,
      company_name: form.value.company_name || undefined,
    })

    createdPaymentId.value = result.id
    paymentResult.value = result

    if (selectedMethod.value.requires_validation || selectedMethod.value.type === 'manual') {
      step.value = 3
    } else {
      step.value = 4
    }
  } catch (e: any) {
    error.value = e?.data?.message || 'Une erreur est survenue.'
  } finally {
    submitting.value = false
  }
}

async function submitProofData() {
  if (!createdPaymentId.value) return
  submitting.value = true
  error.value = ''

  try {
    const result = await submitProof(createdPaymentId.value, proofForm.value)
    paymentResult.value = result
    step.value = 4
  } catch (e: any) {
    error.value = e?.data?.message || 'Erreur lors de l\'envoi de la preuve.'
  } finally {
    submitting.value = false
  }
}
</script>

<style scoped>
.modal-enter-active,
.modal-leave-active {
  transition: opacity 0.2s ease;
}
.modal-enter-from,
.modal-leave-to {
  opacity: 0;
}
</style>
