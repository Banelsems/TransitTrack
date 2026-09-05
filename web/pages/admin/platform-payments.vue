<template>
  <div class="min-h-screen bg-[#0f172a] text-slate-300 font-sans selection:bg-blue-500/30">
    <!-- Top Navigation -->
    <nav class="sticky top-0 z-30 border-b border-slate-800 bg-[#0f172a]/80 backdrop-blur-xl">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex h-16 items-center justify-between">
          <div class="flex items-center gap-2">
            <div class="p-2 bg-blue-500/10 rounded-lg border border-blue-500/20">
              <CreditCardIcon class="w-5 h-5 text-blue-400" />
            </div>
            <span class="text-lg font-bold text-white tracking-tight">Payment Validation</span>
          </div>
          <div class="flex items-center gap-4">
            <button class="p-2 text-slate-400 hover:text-white transition-colors">
              <BellIcon class="w-5 h-5" />
            </button>
            <div class="h-8 w-8 rounded-full bg-gradient-to-tr from-blue-500 to-purple-500 border border-white/10"></div>
          </div>
        </div>
      </div>
    </nav>

    <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 space-y-8">
      <!-- Header Actions -->
      <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 class="text-3xl font-bold text-white">Transaction Review</h1>
          <p class="text-slate-400 mt-1">Validate pending payments and monitor financial risk.</p>
        </div>
        <div class="flex gap-3">
          <button class="px-4 py-2 bg-[#1e293b] text-slate-300 border border-slate-700 rounded-lg hover:bg-slate-800 transition-colors flex items-center gap-2">
            <DownloadIcon class="w-4 h-4" />
            <span>Export CSV</span>
          </button>
          <button class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-500 transition-all shadow-lg shadow-blue-500/20 flex items-center gap-2 font-medium">
            <RefreshCwIcon class="w-4 h-4" />
            <span>Refresh Data</span>
          </button>
        </div>
      </div>

      <!-- KPI Grid -->
      <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800 relative overflow-hidden group">
          <div class="absolute right-0 top-0 p-4 opacity-10 group-hover:opacity-20 transition-opacity">
            <ClockIcon class="w-24 h-24 text-amber-500" />
          </div>
          <div class="flex justify-between items-start mb-4 relative z-10">
            <div class="p-2 bg-amber-500/10 rounded-lg border border-amber-500/20">
              <HourglassIcon class="w-5 h-5 text-amber-400" />
            </div>
            <span class="text-xs font-medium text-amber-400 bg-amber-500/10 px-2 py-1 rounded-full border border-amber-500/20">High Priority</span>
          </div>
          <div class="text-3xl font-bold text-white mb-1 relative z-10">{{ pendingCount }}</div>
          <div class="text-sm text-slate-400 relative z-10">Pending Requests</div>
        </div>

        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800 relative overflow-hidden group">
          <div class="absolute right-0 top-0 p-4 opacity-10 group-hover:opacity-20 transition-opacity">
            <ActivityIcon class="w-24 h-24 text-blue-500" />
          </div>
          <div class="flex justify-between items-start mb-4 relative z-10">
            <div class="p-2 bg-blue-500/10 rounded-lg border border-blue-500/20">
              <ZapIcon class="w-5 h-5 text-blue-400" />
            </div>
            <span class="text-xs font-medium text-emerald-400 bg-emerald-500/10 px-2 py-1 rounded-full border border-emerald-500/20">-12% vs last week</span>
          </div>
          <div class="text-3xl font-bold text-white mb-1 relative z-10">2.4h</div>
          <div class="text-sm text-slate-400 relative z-10">Avg Response Time</div>
        </div>

        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800 relative overflow-hidden group">
          <div class="absolute right-0 top-0 p-4 opacity-10 group-hover:opacity-20 transition-opacity">
            <CheckCircleIcon class="w-24 h-24 text-emerald-500" />
          </div>
          <div class="flex justify-between items-start mb-4 relative z-10">
            <div class="p-2 bg-emerald-500/10 rounded-lg border border-emerald-500/20">
              <DollarSignIcon class="w-5 h-5 text-emerald-400" />
            </div>
            <span class="text-xs font-medium text-slate-400">This Month</span>
          </div>
          <div class="text-3xl font-bold text-white mb-1 relative z-10">$142.5k</div>
          <div class="text-sm text-slate-400 relative z-10">Total Processed</div>
        </div>
      </div>

      <!-- Filters & Table -->
      <div class="space-y-4">
        <div class="flex flex-col sm:flex-row items-center justify-between gap-4 bg-[#1e293b] p-4 rounded-xl border border-slate-800">
          <div class="flex items-center gap-4 w-full sm:w-auto">
            <div class="relative flex-1 sm:flex-initial">
              <SearchIcon class="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-500" />
              <input
                type="text"
                placeholder="Search transaction ID..."
                class="w-full sm:w-64 bg-slate-900/50 border border-slate-700 text-slate-200 pl-10 pr-4 py-2 rounded-lg focus:outline-none focus:border-blue-500 focus:ring-1 focus:ring-blue-500 transition-all placeholder:text-slate-600"
              />
            </div>
            <div class="h-8 w-px bg-slate-700 hidden sm:block"></div>
            <select v-model="statusFilter" class="bg-slate-900/50 border border-slate-700 text-slate-300 rounded-lg px-3 py-2 focus:outline-none focus:border-blue-500">
              <option value="">All Statuses</option>
              <option value="pending">Pending Review</option>
              <option value="completed">Approved</option>
              <option value="rejected">Rejected</option>
            </select>
          </div>
        </div>

        <div class="bg-[#1e293b] border border-slate-800 rounded-xl overflow-hidden shadow-xl shadow-black/20">
          <div class="overflow-x-auto">
            <table class="w-full text-left">
              <thead>
                <tr class="border-b border-slate-700/50 text-slate-400 text-xs uppercase tracking-wider bg-slate-800/30">
                  <th class="px-6 py-4 font-medium">Transaction ID</th>
                  <th class="px-6 py-4 font-medium">Customer</th>
                  <th class="px-6 py-4 font-medium">Amount</th>
                  <th class="px-6 py-4 font-medium">Status</th>
                  <th class="px-6 py-4 font-medium">Risk Score</th>
                  <th class="px-6 py-4 font-medium">Date</th>
                  <th class="px-6 py-4 font-medium text-right">Actions</th>
                </tr>
              </thead>
              <tbody class="divide-y divide-slate-700/50">
                <tr v-if="loading" class="animate-pulse">
                  <td colspan="7" class="px-6 py-8 text-center text-slate-500">Loading transactions...</td>
                </tr>
                <tr v-else-if="payments.length === 0">
                  <td colspan="7" class="px-6 py-12 text-center text-slate-500">
                    <div class="flex flex-col items-center gap-2">
                      <InboxIcon class="w-8 h-8 opacity-50" />
                      <p>No transactions found matching your criteria.</p>
                    </div>
                  </td>
                </tr>
                <tr v-for="payment in payments" :key="payment.id" class="group hover:bg-slate-800/30 transition-colors">
                  <td class="px-6 py-4">
                    <div class="font-mono text-sm text-blue-400">#{{ payment.id }}</div>
                    <div class="text-xs text-slate-500">{{ payment.payment_method?.name || 'Manual Transfer' }}</div>
                  </td>
                  <td class="px-6 py-4">
                    <div class="flex items-center gap-3">
                      <div class="w-8 h-8 rounded-full bg-slate-700 flex items-center justify-center text-xs font-bold text-white">
                        {{ payment.user_name.charAt(0) }}
                      </div>
                      <div>
                        <div class="font-medium text-slate-200">{{ payment.user_name }}</div>
                        <div class="text-xs text-slate-500">{{ payment.user_email }}</div>
                      </div>
                    </div>
                  </td>
                  <td class="px-6 py-4">
                    <div class="font-bold text-white">{{ payment.amount }} {{ payment.currency === 'EUR' ? '€' : payment.currency }}</div>
                    <div class="text-xs text-slate-500">{{ payment.plan?.name || 'One-time' }}</div>
                  </td>
                  <td class="px-6 py-4">
                    <span
                      class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium border"
                      :class="statusClass(payment.status)"
                    >
                      <span class="w-1.5 h-1.5 rounded-full mr-1.5" :class="statusDotClass(payment.status)"></span>
                      {{ statusLabel(payment.status) }}
                    </span>
                  </td>
                  <td class="px-6 py-4">
                    <div class="flex items-center gap-2">
                      <div class="h-1.5 w-16 bg-slate-700 rounded-full overflow-hidden">
                        <div
                          class="h-full rounded-full"
                          :class="riskScoreColor(payment.risk_score || 10)"
                          :style="{ width: `${payment.risk_score || 10}%` }"
                        ></div>
                      </div>
                      <span class="text-xs font-mono text-slate-400">{{ payment.risk_score || 10 }}/100</span>
                    </div>
                  </td>
                  <td class="px-6 py-4 text-sm text-slate-400">
                    {{ formatDate(payment.created_at) }}
                  </td>
                  <td class="px-6 py-4 text-right">
                    <div class="flex items-center justify-end gap-2 opacity-0 group-hover:opacity-100 transition-opacity">
                      <button
                        v-if="payment.status === 'awaiting_validation'"
                        @click="openValidate(payment)"
                        class="p-2 text-emerald-400 hover:bg-emerald-500/10 rounded-lg transition-colors"
                        title="Approve"
                      >
                        <CheckCircle2Icon class="w-4 h-4" />
                      </button>
                      <button
                        v-if="payment.status === 'awaiting_validation'"
                        @click="openReject(payment)"
                        class="p-2 text-rose-400 hover:bg-rose-500/10 rounded-lg transition-colors"
                        title="Reject"
                      >
                        <XCircleIcon class="w-4 h-4" />
                      </button>
                      <button
                        @click="viewDetails(payment)"
                        class="p-2 text-slate-400 hover:text-white hover:bg-slate-700/50 rounded-lg transition-colors"
                        title="View Details"
                      >
                        <EyeIcon class="w-4 h-4" />
                      </button>
                    </div>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
          <!-- Pagination -->
          <div class="border-t border-slate-700/50 px-6 py-4 flex items-center justify-between text-sm text-slate-400">
            <span>Showing {{ payments.length }} of {{ meta.total }} transactions</span>
            <div class="flex gap-2">
              <button
                @click="loadPage(meta.current_page - 1)"
                :disabled="meta.current_page <= 1"
                class="px-3 py-1 rounded hover:bg-slate-800 disabled:opacity-50 transition-colors"
              >
                Previous
              </button>
              <button
                @click="loadPage(meta.current_page + 1)"
                :disabled="!meta.has_more"
                class="px-3 py-1 rounded hover:bg-slate-800 disabled:opacity-50 transition-colors"
              >
                Next
              </button>
            </div>
          </div>
        </div>
      </div>
    </main>

    <!-- Validate Modal -->
    <Teleport to="body">
      <div v-if="showValidateModal" class="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/60 backdrop-blur-sm">
        <div class="bg-[#1e293b] w-full max-w-md rounded-2xl border border-slate-700 shadow-2xl p-6" @click.stop>
          <div class="flex items-center gap-4 mb-6">
            <div class="p-3 bg-emerald-500/10 rounded-full border border-emerald-500/20">
              <CheckCircle2Icon class="w-6 h-6 text-emerald-500" />
            </div>
            <div>
              <h3 class="text-xl font-bold text-white">Approve Payment</h3>
              <p class="text-slate-400 text-sm">Verify transaction details before approval.</p>
            </div>
          </div>

          <div class="bg-slate-900/50 rounded-lg p-4 mb-6 border border-slate-700/50 space-y-2 text-sm">
            <div class="flex justify-between">
              <span class="text-slate-500">Amount:</span>
              <span class="text-white font-mono">{{ activePayment?.amount }} {{ activePayment?.currency }}</span>
            </div>
            <div class="flex justify-between">
              <span class="text-slate-500">Reference:</span>
              <span class="text-white font-mono">{{ activePayment?.proof_data?.transactionRef || 'N/A' }}</span>
            </div>
          </div>

          <div class="mb-6">
            <label class="block text-sm font-medium text-slate-300 mb-2">Approval Notes (Optional)</label>
            <textarea
              v-model="validateNotes"
              rows="3"
              class="w-full bg-slate-900/50 border border-slate-700 rounded-lg px-3 py-2 text-white focus:ring-1 focus:ring-emerald-500 focus:border-emerald-500 resize-none"
              placeholder="Add any internal notes..."
            ></textarea>
          </div>

          <div class="flex gap-3">
            <button @click="showValidateModal = false" class="flex-1 px-4 py-2 bg-slate-800 text-slate-300 rounded-lg hover:bg-slate-700 transition-colors">Cancel</button>
            <button
              @click="confirmValidate"
              :disabled="actionLoading"
              class="flex-1 px-4 py-2 bg-emerald-600 text-white rounded-lg hover:bg-emerald-500 transition-colors flex items-center justify-center gap-2"
            >
              <span v-if="actionLoading" class="w-4 h-4 border-2 border-white/30 border-t-white rounded-full animate-spin"></span>
              <span>Confirm Approval</span>
            </button>
          </div>
        </div>
      </div>
    </Teleport>

    <!-- Reject Modal -->
    <Teleport to="body">
      <div v-if="showRejectModal" class="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/60 backdrop-blur-sm">
        <div class="bg-[#1e293b] w-full max-w-md rounded-2xl border border-slate-700 shadow-2xl p-6" @click.stop>
          <div class="flex items-center gap-4 mb-6">
            <div class="p-3 bg-rose-500/10 rounded-full border border-rose-500/20">
              <XCircleIcon class="w-6 h-6 text-rose-500" />
            </div>
            <div>
              <h3 class="text-xl font-bold text-white">Reject Payment</h3>
              <p class="text-slate-400 text-sm">This action cannot be undone.</p>
            </div>
          </div>

          <div class="mb-6">
            <label class="block text-sm font-medium text-slate-300 mb-2">Rejection Reason <span class="text-rose-400">*</span></label>
            <textarea
              v-model="rejectReason"
              rows="3"
              class="w-full bg-slate-900/50 border border-slate-700 rounded-lg px-3 py-2 text-white focus:ring-1 focus:ring-rose-500 focus:border-rose-500 resize-none"
              placeholder="Please explain why this payment is being rejected..."
            ></textarea>
          </div>

          <div class="flex gap-3">
            <button @click="showRejectModal = false" class="flex-1 px-4 py-2 bg-slate-800 text-slate-300 rounded-lg hover:bg-slate-700 transition-colors">Cancel</button>
            <button
              @click="confirmReject"
              :disabled="actionLoading || !rejectReason"
              class="flex-1 px-4 py-2 bg-rose-600 text-white rounded-lg hover:bg-rose-500 transition-colors flex items-center justify-center gap-2 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <span v-if="actionLoading" class="w-4 h-4 border-2 border-white/30 border-t-white rounded-full animate-spin"></span>
              <span>Reject Transaction</span>
            </button>
          </div>
        </div>
      </div>
    </Teleport>
  </div>
</template>

<script setup lang="ts">
import { ref, watch, onMounted } from 'vue';
import {
  CreditCardIcon, BellIcon, DownloadIcon, RefreshCwIcon,
  ClockIcon, HourglassIcon, ActivityIcon, ZapIcon, CheckCircleIcon, DollarSignIcon,
  SearchIcon, InboxIcon, CheckCircle2Icon, XCircleIcon, EyeIcon
} from 'lucide-vue-next';

definePageMeta({ layout: 'admin' });

const { apiBase, authHeaders, requireAuth } = useAdminAuth();

const payments = ref<any[]>([]);
const loading = ref(true);
const statusFilter = ref('');
const pendingCount = ref(0);
const meta = ref({ total: 0, per_page: 20, current_page: 1, last_page: 1, has_more: false });

const showValidateModal = ref(false);
const showRejectModal = ref(false);
const showDetailsModal = ref(false);
const activePayment = ref<any>(null);
const validateNotes = ref('');
const rejectReason = ref('');
const actionLoading = ref(false);
const actionError = ref('');

watch(statusFilter, () => loadPage(1));

async function loadPage(page: number) {
  if (!(await requireAuth())) return;
  loading.value = true;
  try {
    const params = new URLSearchParams({ page: String(page), limit: '20' });
    if (statusFilter.value) params.set('status', statusFilter.value);

    const res = await $fetch<any>(`${apiBase}/api/admin/payments?${params}`, { headers: authHeaders() });
    payments.value = res.data;
    meta.value = res.meta;
  } catch { /* empty */ } finally {
    loading.value = false;
  }
}

async function loadPendingCount() {
  try {
    const res = await $fetch<any[]>(`${apiBase}/api/admin/payments/pending`, { headers: authHeaders() });
    pendingCount.value = res.length;
  } catch { /* empty */ }
}

function openValidate(payment: any) {
  activePayment.value = payment;
  validateNotes.value = '';
  actionError.value = '';
  showValidateModal.value = true;
}

function openReject(payment: any) {
  activePayment.value = payment;
  rejectReason.value = '';
  actionError.value = '';
  showRejectModal.value = true;
}

function viewDetails(payment: any) {
  activePayment.value = payment;
  showDetailsModal.value = true;
}

async function confirmValidate() {
  if (!activePayment.value) return;
  actionLoading.value = true;
  actionError.value = '';
  try {
    await $fetch(`${apiBase}/api/admin/payments/${activePayment.value.id}/validate`, {
      method: 'PUT',
      body: { notes: validateNotes.value || undefined },
      headers: authHeaders(),
    });
    showValidateModal.value = false;
    await loadPage(meta.value.current_page);
    await loadPendingCount();
  } catch (e: any) {
    actionError.value = e?.data?.message || 'Error validating payment.';
  } finally {
    actionLoading.value = false;
  }
}

async function confirmReject() {
  if (!activePayment.value || !rejectReason.value) return;
  actionLoading.value = true;
  actionError.value = '';
  try {
    await $fetch(`${apiBase}/api/admin/payments/${activePayment.value.id}/reject`, {
      method: 'PUT',
      body: { reason: rejectReason.value },
      headers: authHeaders(),
    });
    showRejectModal.value = false;
    await loadPage(meta.value.current_page);
    await loadPendingCount();
  } catch (e: any) {
    actionError.value = e?.data?.message || 'Error rejecting payment.';
  } finally {
    actionLoading.value = false;
  }
}

function statusLabel(status: string) {
  const map: Record<string, string> = {
    pending: 'Pending',
    processing: 'Processing',
    completed: 'Completed',
    failed: 'Failed',
    refunded: 'Refunded',
    cancelled: 'Cancelled',
    awaiting_validation: 'Pending Review',
  };
  return map[status] || status;
}

function statusClass(status: string) {
  const map: Record<string, string> = {
    pending: 'bg-slate-500/10 text-slate-400 border-slate-500/20',
    processing: 'bg-blue-500/10 text-blue-400 border-blue-500/20',
    completed: 'bg-emerald-500/10 text-emerald-400 border-emerald-500/20',
    failed: 'bg-rose-500/10 text-rose-400 border-rose-500/20',
    refunded: 'bg-purple-500/10 text-purple-400 border-purple-500/20',
    cancelled: 'bg-slate-500/10 text-slate-400 border-slate-500/20',
    awaiting_validation: 'bg-amber-500/10 text-amber-400 border-amber-500/20',
  };
  return map[status] || 'bg-slate-500/10 text-slate-400';
}

function statusDotClass(status: string) {
  const map: Record<string, string> = {
    pending: 'bg-slate-400',
    processing: 'bg-blue-400',
    completed: 'bg-emerald-400',
    failed: 'bg-rose-400',
    refunded: 'bg-purple-400',
    cancelled: 'bg-slate-400',
    awaiting_validation: 'bg-amber-400',
  };
  return map[status] || 'bg-slate-400';
}

function riskScoreColor(score: number) {
  if (score < 30) return 'bg-emerald-500';
  if (score < 70) return 'bg-amber-500';
  return 'bg-rose-500';
}

function formatDate(iso: string) {
  if (!iso) return '-';
  return new Date(iso).toLocaleDateString('en-US', { day: 'numeric', month: 'short', year: 'numeric' });
}

onMounted(async () => {
  await requireAuth();
  await Promise.all([loadPage(1), loadPendingCount()]);
});
</script>
