<template>
  <div class="h-screen bg-[#0f172a] text-slate-300 font-sans flex overflow-hidden">
    <!-- Sidebar (Ticket List) -->
    <div class="w-80 border-r border-slate-800 bg-[#0f172a] flex flex-col">
      <div class="p-4 border-b border-slate-800">
        <h2 class="text-xl font-bold text-white mb-4 flex items-center gap-2">
          <LifeBuoyIcon class="w-6 h-6 text-indigo-500" />
          Support Desk
        </h2>
        <div class="relative">
          <SearchIcon class="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-500" />
          <input
            type="text"
            placeholder="Search tickets..."
            class="w-full bg-[#1e293b] border border-slate-700 text-slate-200 pl-10 pr-4 py-2 rounded-lg focus:outline-none focus:border-indigo-500 text-sm"
          />
        </div>
      </div>

      <div class="flex-1 overflow-y-auto">
        <div v-for="ticket in tickets" :key="ticket.id"
          class="p-4 border-b border-slate-800 hover:bg-slate-800/50 cursor-pointer transition-colors"
          :class="{ 'bg-slate-800/50 border-l-2 border-l-indigo-500': selectedTicket?.id === ticket.id }"
          @click="selectTicket(ticket)"
        >
          <div class="flex justify-between items-start mb-1">
            <span class="font-bold text-slate-200 truncate pr-2">{{ ticket.subject }}</span>
            <span class="text-xs text-slate-500 whitespace-nowrap">{{ ticket.time }}</span>
          </div>
          <div class="text-sm text-slate-400 truncate mb-2">{{ ticket.lastMessage }}</div>
          <div class="flex items-center gap-2">
            <span class="px-2 py-0.5 rounded text-[10px] font-medium uppercase tracking-wide border" :class="priorityClass(ticket.priority)">
              {{ ticket.priority }}
            </span>
            <span class="px-2 py-0.5 rounded text-[10px] font-medium uppercase tracking-wide border" :class="statusClass(ticket.status)">
              {{ ticket.status }}
            </span>
            <span v-if="ticket.sla < 60" class="ml-auto flex items-center gap-1 text-[10px] text-rose-400 font-bold animate-pulse">
              <ClockIcon class="w-3 h-3" />
              {{ ticket.sla }}m left
            </span>
          </div>
        </div>
      </div>
    </div>

    <!-- Main Chat Area -->
    <div class="flex-1 flex flex-col bg-[#1e293b] relative">
      <div v-if="selectedTicket" class="flex-1 flex flex-col h-full">
        <!-- Chat Header -->
        <div class="h-16 border-b border-slate-800 flex items-center justify-between px-6 bg-[#1e293b]/95 backdrop-blur z-10">
          <div class="flex items-center gap-4">
            <div class="relative">
              <img :src="selectedTicket.user.avatar" class="w-10 h-10 rounded-full bg-slate-700" />
              <div class="absolute -bottom-0.5 -right-0.5 w-3 h-3 rounded-full border-2 border-[#1e293b] bg-emerald-500"></div>
            </div>
            <div>
              <div class="font-bold text-white">{{ selectedTicket.user.name }}</div>
              <div class="text-xs text-slate-400">{{ selectedTicket.user.email }} • {{ selectedTicket.user.company }}</div>
            </div>
          </div>
          <div class="flex items-center gap-3">
            <button class="p-2 text-slate-400 hover:text-white hover:bg-slate-700 rounded-lg transition-colors">
              <PhoneIcon class="w-5 h-5" />
            </button>
            <button class="p-2 text-slate-400 hover:text-white hover:bg-slate-700 rounded-lg transition-colors">
              <VideoIcon class="w-5 h-5" />
            </button>
            <div class="h-6 w-px bg-slate-700 mx-1"></div>
            <button @click="resolveTicket" class="px-3 py-1.5 bg-emerald-600 hover:bg-emerald-500 text-white text-sm font-medium rounded-lg transition-colors flex items-center gap-2">
              <CheckIcon class="w-4 h-4" />
              Resolve
            </button>
          </div>
        </div>

        <!-- Messages -->
        <div class="flex-1 overflow-y-auto p-6 space-y-6">
          <div v-for="(msg, index) in selectedTicket.messages" :key="index" class="flex gap-4" :class="{ 'flex-row-reverse': msg.isAgent }">
            <img :src="msg.isAgent ? agentAvatar : selectedTicket.user.avatar" class="w-8 h-8 rounded-full bg-slate-700 self-end" />
            <div
              class="max-w-[70%] rounded-2xl p-4 text-sm leading-relaxed"
              :class="msg.isAgent ? 'bg-indigo-600 text-white rounded-br-none' : 'bg-slate-800 text-slate-200 rounded-bl-none'"
            >
              <p>{{ msg.text }}</p>
              <div class="mt-1 text-[10px] opacity-60 text-right">{{ msg.time }}</div>
            </div>
          </div>
        </div>

        <!-- Input Area -->
        <div class="p-4 bg-[#1e293b] border-t border-slate-800">
          <div class="relative flex items-end gap-2 bg-slate-900/50 border border-slate-700 rounded-xl p-2">
            <button class="p-2 text-slate-400 hover:text-white transition-colors">
              <PaperclipIcon class="w-5 h-5" />
            </button>
            <textarea
              v-model="newMessage"
              rows="1"
              class="flex-1 bg-transparent border-none text-slate-200 placeholder:text-slate-600 focus:ring-0 resize-none py-2 max-h-32"
              placeholder="Type your reply..."
              @keydown.enter.prevent="sendMessage"
            ></textarea>
            <button class="p-2 text-indigo-400 hover:text-indigo-300 transition-colors">
              <SmileIcon class="w-5 h-5" />
            </button>
            <button @click="sendMessage" class="p-2 bg-indigo-600 text-white rounded-lg hover:bg-indigo-500 transition-colors">
              <SendIcon class="w-4 h-4" />
            </button>
          </div>
          <div class="mt-2 flex justify-between items-center px-1">
            <div class="text-xs text-slate-500 flex items-center gap-2">
              <span class="w-2 h-2 rounded-full bg-emerald-500"></span>
              Agent Online
            </div>
            <div class="text-xs text-slate-500">Press Enter to send</div>
          </div>
        </div>
      </div>

      <!-- Empty State -->
      <div v-else class="flex-1 flex flex-col items-center justify-center text-center p-8">
        <div class="w-24 h-24 bg-slate-800 rounded-full flex items-center justify-center mb-6">
          <MessageSquareIcon class="w-10 h-10 text-slate-500" />
        </div>
        <h3 class="text-xl font-bold text-white mb-2">Select a Ticket</h3>
        <p class="text-slate-400 max-w-sm">Choose a conversation from the sidebar to start chatting with the customer.</p>
      </div>
    </div>

    <!-- Right Sidebar (Context) -->
    <div v-if="selectedTicket" class="w-72 border-l border-slate-800 bg-[#0f172a] p-6 hidden xl:block overflow-y-auto">
      <h3 class="text-sm font-bold text-slate-400 uppercase tracking-wider mb-6">Ticket Details</h3>

      <div class="space-y-6">
        <div>
          <div class="text-xs text-slate-500 mb-1">Ticket ID</div>
          <div class="font-mono text-sm text-white">#{{ selectedTicket.id }}</div>
        </div>

        <div>
          <div class="text-xs text-slate-500 mb-1">Created</div>
          <div class="text-sm text-slate-300">{{ selectedTicket.created }}</div>
        </div>

        <div>
          <div class="text-xs text-slate-500 mb-1">Tags</div>
          <div class="flex flex-wrap gap-2">
            <span class="px-2 py-1 bg-slate-800 rounded text-xs text-slate-300 border border-slate-700">Billing</span>
            <span class="px-2 py-1 bg-slate-800 rounded text-xs text-slate-300 border border-slate-700">Urgent</span>
          </div>
        </div>

        <div class="pt-6 border-t border-slate-800">
          <h4 class="text-sm font-bold text-white mb-4">Customer Context</h4>
          <div class="p-4 bg-slate-800/50 rounded-lg border border-slate-800 space-y-3">
            <div class="flex justify-between text-sm">
              <span class="text-slate-500">Total Spend</span>
              <span class="text-emerald-400 font-bold">$4,250</span>
            </div>
            <div class="flex justify-between text-sm">
              <span class="text-slate-500">Plan</span>
              <span class="text-indigo-400 font-medium">Enterprise</span>
            </div>
            <div class="flex justify-between text-sm">
              <span class="text-slate-500">Last Ticket</span>
              <span class="text-slate-300">14 days ago</span>
            </div>
          </div>
        </div>

        <div class="pt-6 border-t border-slate-800">
          <button class="w-full py-2 bg-slate-800 text-slate-300 rounded-lg hover:bg-slate-700 transition-colors text-sm font-medium mb-2">
            View Customer Profile
          </button>
          <button class="w-full py-2 border border-slate-700 text-slate-400 rounded-lg hover:bg-slate-800 transition-colors text-sm font-medium">
            Transfer Ticket
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import {
  LifeBuoyIcon, SearchIcon, ClockIcon, PhoneIcon, VideoIcon, CheckIcon,
  PaperclipIcon, SmileIcon, SendIcon, MessageSquareIcon
} from 'lucide-vue-next';

definePageMeta({ layout: 'admin' });

const { support } = useAdminApi();

const agentAvatar = 'https://i.pravatar.cc/150?u=agent';
const newMessage = ref('');
const loading = ref(true);
const tickets = ref([]);
const selectedTicket = ref(null);

function mapTicket(t) {
  const requester = t.requester || {};
  const msgs = (t.messages || []).map(m => ({
    text: m.body,
    isAgent: m.author_type === 'AGENT' || m.authorType === 'AGENT',
    time: m.created_at || m.createdAt || '',
  }));
  return {
    ...t,
    id: `T-${t.id}`,
    _id: t.id,
    subject: t.subject,
    lastMessage: msgs.length ? msgs[msgs.length - 1].text : '',
    time: t.created_at || t.createdAt || '',
    priority: t.priority || 'MEDIUM',
    status: t.status || 'OPEN',
    sla: t.sla_due_at || t.slaDueAt ? 30 : 999,
    created: t.created_at || t.createdAt || '',
    user: {
      name: requester.full_name || requester.fullName || t.requester_email || t.requesterEmail || 'Unknown',
      email: requester.email || t.requester_email || t.requesterEmail || '',
      company: '',
      avatar: `https://i.pravatar.cc/150?u=${t.requester_user_id || t.requesterUserId || t.id}`,
    },
    messages: msgs,
  };
}

async function fetchTickets() {
  loading.value = true;
  try {
    const res = await support.listTickets({ limit: 50 });
    tickets.value = (res.data || res).map(mapTicket);
  } catch (e) {
    console.error('Failed to load tickets', e);
  } finally {
    loading.value = false;
  }
}

async function selectTicket(ticket) {
  try {
    const detail = await support.getTicket(ticket._id);
    selectedTicket.value = mapTicket(detail);
  } catch {
    selectedTicket.value = ticket;
  }
}

const sendMessage = async () => {
  if (!newMessage.value.trim() || !selectedTicket.value) return;

  try {
    await support.addMessage(selectedTicket.value._id, {
      body: newMessage.value,
      authorType: 'AGENT',
    });

    selectedTicket.value.messages.push({
      text: newMessage.value,
      isAgent: true,
      time: new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' }),
    });
    newMessage.value = '';
  } catch (e) {
    console.error('Failed to send message', e);
  }
};

const resolveTicket = async () => {
  if (!selectedTicket.value) return;
  try {
    await support.updateTicket(selectedTicket.value._id, { status: 'RESOLVED' });
    selectedTicket.value.status = 'RESOLVED';
    await fetchTickets();
  } catch (e) {
    console.error('Failed to resolve ticket', e);
  }
};

const priorityClass = (p) => {
  const key = (p || '').toUpperCase();
  switch(key) {
    case 'HIGH':
    case 'URGENT': return 'bg-rose-500/10 text-rose-400 border-rose-500/20';
    case 'MEDIUM': return 'bg-amber-500/10 text-amber-400 border-amber-500/20';
    case 'LOW': return 'bg-blue-500/10 text-blue-400 border-blue-500/20';
    default: return 'bg-slate-700 text-slate-300';
  }
};

const statusClass = (s) => {
  const key = (s || '').toUpperCase();
  switch(key) {
    case 'OPEN': return 'bg-emerald-500/10 text-emerald-400 border-emerald-500/20';
    case 'IN_PROGRESS': return 'bg-blue-500/10 text-blue-400 border-blue-500/20';
    case 'RESOLVED':
    case 'CLOSED': return 'bg-slate-500/10 text-slate-400 border-slate-500/20';
    case 'WAITING': return 'bg-amber-500/10 text-amber-400 border-amber-500/20';
    default: return 'bg-slate-700 text-slate-300';
  }
};

onMounted(() => fetchTickets());
</script>
