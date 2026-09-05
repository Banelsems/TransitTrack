<template>
  <div class="space-y-8">
      <!-- Header Actions -->
      <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 class="text-3xl font-bold text-white">Team & Permissions</h1>
          <p class="text-slate-400 mt-1">Manage access levels and staff roles across your organization.</p>
        </div>
        <div class="flex gap-3">
          <button class="px-4 py-2 bg-[#1e293b] text-slate-300 border border-slate-700 rounded-lg hover:bg-slate-800 transition-colors flex items-center gap-2">
            <DownloadIcon class="w-4 h-4" />
            <span>Export Log</span>
          </button>
          <button @click="showInviteModal = true" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-500 transition-all shadow-lg shadow-blue-500/20 flex items-center gap-2 font-medium">
            <PlusIcon class="w-4 h-4" />
            <span>Invite Member</span>
          </button>
        </div>
      </div>

      <!-- Stats Grid -->
      <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800">
          <div class="flex justify-between items-start mb-4">
            <div class="p-2 bg-emerald-500/10 rounded-lg">
              <UserCheckIcon class="w-5 h-5 text-emerald-400" />
            </div>
            <span class="text-xs font-medium text-emerald-400 bg-emerald-500/10 px-2 py-1 rounded-full">+2 this week</span>
          </div>
          <div class="text-3xl font-bold text-white mb-1">{{ staff.filter(s => s.status === 'Active').length }}</div>
          <div class="text-sm text-slate-400">Active Members</div>
        </div>

        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800">
          <div class="flex justify-between items-start mb-4">
            <div class="p-2 bg-amber-500/10 rounded-lg">
              <ShieldAlertIcon class="w-5 h-5 text-amber-400" />
            </div>
            <span class="text-xs font-medium text-amber-400 bg-amber-500/10 px-2 py-1 rounded-full">Action required</span>
          </div>
          <div class="text-3xl font-bold text-white mb-1">{{ staff.filter(s => s.status !== 'Active').length }}</div>
          <div class="text-sm text-slate-400">Inactive / Pending</div>
        </div>

        <div class="p-5 rounded-2xl bg-[#1e293b] border border-slate-800">
          <div class="flex justify-between items-start mb-4">
            <div class="p-2 bg-purple-500/10 rounded-lg">
              <KeyIcon class="w-5 h-5 text-purple-400" />
            </div>
            <span class="text-xs font-medium text-slate-400">Roles</span>
          </div>
          <div class="flex items-center gap-2 mt-2">
            <span class="px-2 py-1 rounded bg-blue-500/10 text-blue-400 text-xs border border-blue-500/20">Admin</span>
            <span class="px-2 py-1 rounded bg-purple-500/10 text-purple-400 text-xs border border-purple-500/20">Manager</span>
            <span class="px-2 py-1 rounded bg-slate-700/50 text-slate-300 text-xs border border-slate-600">Driver</span>
          </div>
          <div class="text-sm text-slate-400 mt-2">5 Defined Roles</div>
        </div>
      </div>

      <!-- Staff List & Permissions -->
      <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
        <!-- Staff List (Left 2/3) -->
        <div class="lg:col-span-2 space-y-4">
          <div class="flex items-center justify-between">
            <div class="relative max-w-sm w-full">
              <SearchIcon class="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-500" />
              <input
                v-model="searchQuery"
                type="text"
                placeholder="Search by name or email..."
                class="w-full bg-[#1e293b] border border-slate-700 text-slate-200 pl-10 pr-4 py-2 rounded-lg focus:outline-none focus:border-blue-500 focus:ring-1 focus:ring-blue-500 transition-all placeholder:text-slate-600"
              />
            </div>
            <div class="flex items-center gap-2">
              <button class="p-2 text-slate-400 hover:text-white bg-[#1e293b] border border-slate-700 rounded-lg transition-colors">
                <FilterIcon class="w-4 h-4" />
              </button>
            </div>
          </div>

          <div class="bg-[#1e293b] border border-slate-800 rounded-xl overflow-hidden">
            <table class="w-full text-left">
              <thead>
                <tr class="border-b border-slate-700/50 text-slate-400 text-xs uppercase tracking-wider bg-slate-800/20">
                  <th class="px-6 py-4 font-medium">Member</th>
                  <th class="px-6 py-4 font-medium">Role</th>
                  <th class="px-6 py-4 font-medium">Status</th>
                  <th class="px-6 py-4 font-medium">Last Active</th>
                  <th class="px-6 py-4 font-medium text-right">Actions</th>
                </tr>
              </thead>
              <tbody class="divide-y divide-slate-700/50">
                <tr v-for="member in staff" :key="member.id" class="group hover:bg-slate-800/30 transition-colors cursor-pointer" @click="selectMember(member)">
                  <td class="px-6 py-4">
                    <div class="flex items-center gap-3">
                      <div class="relative">
                        <img :src="member.avatar" class="w-10 h-10 rounded-full bg-slate-700 object-cover border border-slate-700" alt="" />
                        <div class="absolute -bottom-0.5 -right-0.5 w-3 h-3 rounded-full border-2 border-[#1e293b]" :class="member.online ? 'bg-emerald-500' : 'bg-slate-500'"></div>
                      </div>
                      <div>
                        <div class="font-medium text-slate-200">{{ member.name }}</div>
                        <div class="text-xs text-slate-500">{{ member.email }}</div>
                      </div>
                    </div>
                  </td>
                  <td class="px-6 py-4">
                    <span
                      class="px-2.5 py-1 rounded-full text-xs font-medium border"
                      :class="roleBadgeClass(member.role)"
                    >
                      {{ member.role }}
                    </span>
                  </td>
                  <td class="px-6 py-4">
                    <span v-if="member.status === 'Active'" class="text-emerald-400 text-xs flex items-center gap-1.5">
                      <CheckCircle2Icon class="w-3 h-3" />
                      Active
                    </span>
                    <span v-else class="text-amber-400 text-xs flex items-center gap-1.5">
                      <ClockIcon class="w-3 h-3" />
                      Pending
                    </span>
                  </td>
                  <td class="px-6 py-4 text-sm text-slate-400">
                    {{ member.lastActive }}
                  </td>
                  <td class="px-6 py-4 text-right">
                    <button class="p-2 text-slate-500 hover:text-white transition-colors opacity-0 group-hover:opacity-100">
                      <MoreVerticalIcon class="w-4 h-4" />
                    </button>
                  </td>
                </tr>
              </tbody>
            </table>
            <!-- Pagination -->
            <div class="border-t border-slate-700/50 px-6 py-4 flex items-center justify-between text-sm text-slate-400">
              <span>Showing page {{ pagination.currentPage }} of {{ pagination.lastPage }} ({{ pagination.total }} members)</span>
              <div class="flex gap-2">
                <button class="px-3 py-1 rounded hover:bg-slate-800 disabled:opacity-50" :disabled="pagination.currentPage <= 1" @click="fetchStaff(pagination.currentPage - 1)">Prev</button>
                <button class="px-3 py-1 rounded hover:bg-slate-800 disabled:opacity-50" :disabled="pagination.currentPage >= pagination.lastPage" @click="fetchStaff(pagination.currentPage + 1)">Next</button>
              </div>
            </div>
          </div>
        </div>

        <!-- Permissions Panel (Right 1/3) -->
        <div class="lg:col-span-1">
          <div v-if="selectedMember" class="bg-[#1e293b] border border-slate-800 rounded-xl p-6 sticky top-24">
            <div class="flex items-center gap-4 mb-6 pb-6 border-b border-slate-700/50">
              <img :src="selectedMember.avatar" class="w-16 h-16 rounded-full border-2 border-slate-700" />
              <div>
                <h3 class="text-xl font-bold text-white">{{ selectedMember.name }}</h3>
                <p class="text-slate-400 text-sm">{{ selectedMember.role }}</p>
              </div>
            </div>

            <div class="space-y-6">
              <div>
                <h4 class="text-xs font-bold text-slate-500 uppercase tracking-wider mb-4">Access Control</h4>
                <div class="space-y-4">
                  <div class="flex items-center justify-between">
                    <div>
                      <div class="text-sm font-medium text-slate-200">View Shipments</div>
                      <div class="text-xs text-slate-500">Can view full shipment details</div>
                    </div>
                    <button
                      class="w-10 h-6 rounded-full transition-colors relative"
                      :class="selectedMember.permissions.viewShipments ? 'bg-blue-600' : 'bg-slate-700'"
                      @click="togglePermission('viewShipments')"
                    >
                      <div
                        class="absolute top-1 left-1 bg-white w-4 h-4 rounded-full transition-transform"
                        :class="selectedMember.permissions.viewShipments ? 'translate-x-4' : 'translate-x-0'"
                      ></div>
                    </button>
                  </div>

                  <div class="flex items-center justify-between">
                    <div>
                      <div class="text-sm font-medium text-slate-200">Edit Financials</div>
                      <div class="text-xs text-slate-500">Access to billing and payments</div>
                    </div>
                    <button
                      class="w-10 h-6 rounded-full transition-colors relative"
                      :class="selectedMember.permissions.editFinancials ? 'bg-blue-600' : 'bg-slate-700'"
                      @click="togglePermission('editFinancials')"
                    >
                      <div
                        class="absolute top-1 left-1 bg-white w-4 h-4 rounded-full transition-transform"
                        :class="selectedMember.permissions.editFinancials ? 'translate-x-4' : 'translate-x-0'"
                      ></div>
                    </button>
                  </div>

                  <div class="flex items-center justify-between">
                    <div>
                      <div class="text-sm font-medium text-slate-200">Manage Users</div>
                      <div class="text-xs text-slate-500">Can invite and delete staff</div>
                    </div>
                    <button
                      class="w-10 h-6 rounded-full transition-colors relative"
                      :class="selectedMember.permissions.manageUsers ? 'bg-blue-600' : 'bg-slate-700'"
                      @click="togglePermission('manageUsers')"
                    >
                      <div
                        class="absolute top-1 left-1 bg-white w-4 h-4 rounded-full transition-transform"
                        :class="selectedMember.permissions.manageUsers ? 'translate-x-4' : 'translate-x-0'"
                      ></div>
                    </button>
                  </div>

                  <div class="flex items-center justify-between">
                    <div>
                      <div class="text-sm font-medium text-slate-200">System Config</div>
                      <div class="text-xs text-slate-500">Global settings access</div>
                    </div>
                    <button
                      class="w-10 h-6 rounded-full transition-colors relative"
                      :class="selectedMember.permissions.systemConfig ? 'bg-blue-600' : 'bg-slate-700'"
                      @click="togglePermission('systemConfig')"
                    >
                      <div
                        class="absolute top-1 left-1 bg-white w-4 h-4 rounded-full transition-transform"
                        :class="selectedMember.permissions.systemConfig ? 'translate-x-4' : 'translate-x-0'"
                      ></div>
                    </button>
                  </div>
                </div>
              </div>

              <div class="pt-6 border-t border-slate-700/50">
                <button class="w-full py-2 bg-slate-800 text-slate-300 rounded-lg hover:bg-slate-700 transition-colors text-sm font-medium">
                  Reset to Default Role Permissions
                </button>
                <button @click="deactivateAccount" class="w-full mt-2 py-2 text-rose-400 hover:text-rose-300 transition-colors text-sm font-medium">
                  Deactivate Account
                </button>
              </div>
            </div>
          </div>

          <div v-else class="h-full flex flex-col items-center justify-center p-8 text-center bg-[#1e293b]/50 border border-slate-800 border-dashed rounded-xl">
            <div class="p-4 bg-slate-800/50 rounded-full mb-4">
              <UserCogIcon class="w-8 h-8 text-slate-500" />
            </div>
            <h3 class="text-lg font-medium text-slate-300">Select a member</h3>
            <p class="text-slate-500 text-sm mt-1 max-w-[200px]">Click on a staff member from the list to view and edit their permissions.</p>
          </div>
        </div>
      </div>
    <!-- Invite Modal -->
    <Transition
      enter-active-class="transition duration-200 ease-out"
      enter-from-class="opacity-0"
      enter-to-class="opacity-100"
      leave-active-class="transition duration-150 ease-in"
      leave-from-class="opacity-100"
      leave-to-class="opacity-0"
    >
      <div v-if="showInviteModal" class="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/60 backdrop-blur-sm">
        <div class="bg-[#1e293b] w-full max-w-md rounded-2xl border border-slate-700 shadow-2xl p-6" @click.stop>
          <div class="flex justify-between items-center mb-6">
            <h3 class="text-xl font-bold text-white">Invite New Member</h3>
            <button @click="showInviteModal = false" class="text-slate-400 hover:text-white">
              <XIcon class="w-5 h-5" />
            </button>
          </div>

          <form @submit.prevent="sendInvite" class="space-y-4">
            <div>
              <label class="block text-sm font-medium text-slate-300 mb-1">Email Address</label>
              <input type="email" class="w-full bg-slate-900/50 border border-slate-700 rounded-lg px-3 py-2 text-white focus:ring-1 focus:ring-blue-500 focus:border-blue-500" placeholder="colleague@company.com" />
            </div>

            <div>
              <label class="block text-sm font-medium text-slate-300 mb-1">Role</label>
              <select class="w-full bg-slate-900/50 border border-slate-700 rounded-lg px-3 py-2 text-white focus:ring-1 focus:ring-blue-500 focus:border-blue-500">
                <option>Admin</option>
                <option>Manager</option>
                <option>Support Agent</option>
                <option>Driver</option>
              </select>
            </div>

            <div class="pt-4 flex gap-3">
              <button type="button" @click="showInviteModal = false" class="flex-1 px-4 py-2 bg-slate-800 text-slate-300 rounded-lg hover:bg-slate-700 transition-colors">Cancel</button>
              <button type="submit" class="flex-1 px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-500 transition-colors">Send Invite</button>
            </div>
          </form>
        </div>
      </div>
    </Transition>
  </div>
</template>

<script setup>
import { ref, onMounted, watch } from 'vue';
import {
  UsersIcon, BellIcon, PlusIcon, DownloadIcon, UserCheckIcon, ShieldAlertIcon, KeyIcon,
  SearchIcon, FilterIcon, MoreVerticalIcon, CheckCircle2Icon, ClockIcon, UserCogIcon, XIcon
} from 'lucide-vue-next';

definePageMeta({ layout: 'admin' });

const { users: usersApi } = useAdminApi();

const showInviteModal = ref(false);
const loading = ref(true);
const searchQuery = ref('');
const staff = ref([]);
const pagination = ref({ total: 0, currentPage: 1, lastPage: 1 });
const inviteForm = ref({ email: '', fullName: '', password: '', role: 'STAFF' });

async function fetchStaff(page = 1) {
  loading.value = true;
  try {
    const params = { page, limit: 20 };
    if (searchQuery.value) params.search = searchQuery.value;

    const res = await usersApi.list(params);
    staff.value = (res.data || res).map(u => ({
      ...u,
      name: u.full_name || u.fullName || u.email,
      email: u.email,
      avatar: `https://i.pravatar.cc/150?u=${u.id}`,
      role: u.role || 'STAFF',
      status: u.is_active ?? u.isActive ? 'Active' : 'Inactive',
      online: false,
      lastActive: u.last_login_at || u.lastLoginAt || 'Never',
      permissions: {
        viewShipments: true,
        editFinancials: u.role === 'ADMIN',
        manageUsers: u.role === 'ADMIN',
        systemConfig: u.role === 'ADMIN',
      }
    }));
    if (res.meta) {
      pagination.value = {
        total: res.meta.total,
        currentPage: res.meta.current_page,
        lastPage: res.meta.last_page,
      };
    }
  } catch (e) {
    console.error('Failed to load staff', e);
  } finally {
    loading.value = false;
  }
}

const selectedMember = ref(null);

const selectMember = (member) => {
  selectedMember.value = member;
};

const togglePermission = (perm) => {
  if (selectedMember.value) {
    selectedMember.value.permissions[perm] = !selectedMember.value.permissions[perm];
  }
};

const sendInvite = async () => {
  try {
    await usersApi.create({
      fullName: inviteForm.value.fullName || inviteForm.value.email.split('@')[0],
      email: inviteForm.value.email,
      password: inviteForm.value.password || 'TempPass123!',
      role: inviteForm.value.role,
    });
    showInviteModal.value = false;
    inviteForm.value = { email: '', fullName: '', password: '', role: 'STAFF' };
    await fetchStaff();
  } catch (e) {
    console.error('Failed to invite member', e);
  }
};

const deactivateAccount = async () => {
  if (!selectedMember.value) return;
  try {
    await usersApi.deactivate(selectedMember.value.id);
    selectedMember.value = null;
    await fetchStaff();
  } catch (e) {
    console.error('Failed to deactivate', e);
  }
};

const roleBadgeClass = (role) => {
  switch (role) {
    case 'ADMIN':
    case 'Admin': return 'bg-blue-500/10 text-blue-400 border-blue-500/20';
    case 'Manager': return 'bg-purple-500/10 text-purple-400 border-purple-500/20';
    case 'Support': return 'bg-emerald-500/10 text-emerald-400 border-emerald-500/20';
    default: return 'bg-slate-700/50 text-slate-300 border-slate-600';
  }
};

let searchTimeout;
watch(searchQuery, () => {
  clearTimeout(searchTimeout);
  searchTimeout = setTimeout(() => fetchStaff(1), 400);
});

onMounted(() => fetchStaff());
</script>
