<template>
  <div class="space-y-6">
    <!-- Header -->
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
      <div>
        <h1 class="text-2xl font-bold tracking-tight flex items-center gap-2">
          Infrastructure Status
          <span class="relative flex h-2 w-2">
            <span class="animate-ping absolute inline-flex h-full w-full rounded-full bg-emerald-400 opacity-75"></span>
            <span class="relative inline-flex rounded-full h-2 w-2 bg-emerald-500"></span>
          </span>
        </h1>
        <div class="flex items-center gap-2 mt-1 text-sm text-muted-foreground">
          <ClockIcon class="h-3.5 w-3.5" />
          <span>Last updated: {{ currentTime }}</span>
        </div>
      </div>
      <div class="flex items-center gap-3">
        <button class="inline-flex items-center gap-2 rounded-lg bg-primary-500 px-4 py-2 text-sm font-medium text-white hover:bg-primary-600 transition-colors shadow-sm">
          <DownloadIcon class="h-4 w-4" />
          Download Debug Report
        </button>
      </div>
    </div>

    <!-- Key Metrics Grid -->
    <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
      <!-- CPU -->
      <div class="rounded-xl border border-border bg-surface p-6">
        <div class="flex items-center justify-between">
          <div>
            <div class="text-sm font-medium text-muted-foreground mb-1">CPU Utilization</div>
            <div class="text-3xl font-bold text-text-primary">42.8%</div>
            <div class="flex items-center gap-1 mt-1 text-xs text-emerald-500">
              <ArrowDownRightIcon class="h-3 w-3" />
              <span>3.4% vs last hour</span>
            </div>
          </div>
          <div class="relative h-16 w-16">
            <svg class="h-full w-full -rotate-90" viewBox="0 0 36 36">
              <path class="text-muted/20" d="M18 2.0845 a 15.9155 15.9155 0 0 1 0 31.831 a 15.9155 15.9155 0 0 1 0 -31.831" fill="none" stroke="currentColor" stroke-width="3" />
              <path class="text-primary-500 transition-all duration-1000 ease-out" stroke-dasharray="42.8, 100" d="M18 2.0845 a 15.9155 15.9155 0 0 1 0 31.831 a 15.9155 15.9155 0 0 1 0 -31.831" fill="none" stroke="currentColor" stroke-width="3" />
            </svg>
            <div class="absolute inset-0 flex items-center justify-center text-xs font-bold text-text-primary">42%</div>
          </div>
        </div>
      </div>

      <!-- RAM -->
      <div class="rounded-xl border border-border bg-surface p-6">
        <div class="flex items-center justify-between">
          <div>
            <div class="text-sm font-medium text-muted-foreground mb-1">RAM Consumption</div>
            <div class="text-3xl font-bold text-text-primary">{{ healthData?.system?.memory?.heap_used_mb || 12.4 }}<span class="text-lg font-normal text-muted-foreground">MB</span></div>
            <div class="flex items-center gap-1 mt-1 text-xs text-amber-500">
              <ArrowUpRightIcon class="h-3 w-3" />
              <span>8% vs last hour</span>
            </div>
          </div>
          <div class="relative h-16 w-16">
            <svg class="h-full w-full -rotate-90" viewBox="0 0 36 36">
              <path class="text-muted/20" d="M18 2.0845 a 15.9155 15.9155 0 0 1 0 31.831 a 15.9155 15.9155 0 0 1 0 -31.831" fill="none" stroke="currentColor" stroke-width="3" />
              <path class="text-amber-500 transition-all duration-1000 ease-out" stroke-dasharray="78, 100" d="M18 2.0845 a 15.9155 15.9155 0 0 1 0 31.831 a 15.9155 15.9155 0 0 1 0 -31.831" fill="none" stroke="currentColor" stroke-width="3" />
            </svg>
            <div class="absolute inset-0 flex items-center justify-center text-xs font-bold text-text-primary">78%</div>
          </div>
        </div>
      </div>

      <!-- DB Connections -->
      <div class="rounded-xl border border-border bg-surface p-6">
        <div class="flex items-center justify-between">
          <div>
            <div class="text-sm font-medium text-muted-foreground mb-1">DB Connection Pool</div>
            <div class="text-3xl font-bold text-text-primary">186<span class="text-lg font-normal text-muted-foreground">/500</span></div>
            <div class="flex items-center gap-1 mt-1 text-xs text-emerald-500">
              <CheckCircleIcon class="h-3 w-3" />
              <span>Optimal Latency</span>
            </div>
          </div>
          <div class="relative h-16 w-16">
            <svg class="h-full w-full -rotate-90" viewBox="0 0 36 36">
              <path class="text-muted/20" d="M18 2.0845 a 15.9155 15.9155 0 0 1 0 31.831 a 15.9155 15.9155 0 0 1 0 -31.831" fill="none" stroke="currentColor" stroke-width="3" />
              <path class="text-blue-500 transition-all duration-1000 ease-out" stroke-dasharray="37, 100" d="M18 2.0845 a 15.9155 15.9155 0 0 1 0 31.831 a 15.9155 15.9155 0 0 1 0 -31.831" fill="none" stroke="currentColor" stroke-width="3" />
            </svg>
            <div class="absolute inset-0 flex items-center justify-center text-xs font-bold text-text-primary">37%</div>
          </div>
        </div>
      </div>
    </div>

    <!-- Service Node Cluster -->
    <div class="space-y-3">
      <div class="flex items-center justify-between">
        <h3 class="text-xs font-bold text-muted-foreground uppercase tracking-wider">Service Node Cluster</h3>
        <button class="text-xs text-primary-500 hover:text-primary-600 font-medium">View Topology Map</button>
      </div>
      <div class="grid grid-cols-2 md:grid-cols-4 gap-4">
        <div v-for="node in nodes" :key="node.name" class="rounded-lg border border-border bg-surface p-4">
          <div class="flex items-center justify-between mb-2">
            <span class="text-xs font-bold text-text-secondary uppercase">{{ node.name }}</span>
            <div class="h-2 w-2 rounded-full" :class="node.status === 'healthy' ? 'bg-emerald-500' : 'bg-amber-500'"></div>
          </div>
          <div class="flex items-baseline gap-1">
            <span class="text-2xl font-bold text-text-primary">{{ node.latency }}</span>
            <span class="text-xs text-muted-foreground">ms</span>
          </div>
          <div class="text-xs text-muted-foreground mt-1">{{ node.role }}</div>
        </div>
      </div>
    </div>

    <!-- Logs Console -->
    <div class="rounded-xl border border-border bg-[#0a0a0a] overflow-hidden flex flex-col h-[500px]">
      <!-- Toolbar -->
      <div class="flex items-center gap-3 p-3 border-b border-white/10 bg-white/5">
        <div class="relative flex-1">
          <SearchIcon class="absolute left-2.5 top-1/2 -translate-y-1/2 h-4 w-4 text-gray-500" />
          <input type="text" placeholder="Search logs..." class="w-full h-9 rounded bg-black/50 border border-white/10 pl-9 pr-3 text-sm text-gray-300 placeholder:text-gray-600 focus:outline-none focus:border-primary-500/50" />
        </div>

        <select class="h-9 rounded bg-black/50 border border-white/10 px-3 text-sm text-gray-300 focus:outline-none focus:border-primary-500/50">
          <option>All Tenants</option>
          <option>Global Logistics</option>
          <option>TechNova</option>
        </select>

        <div class="flex items-center gap-1 rounded bg-black/50 border border-white/10 p-1">
          <button
            v-for="type in ['INFO', 'WARN', 'ERROR']"
            :key="type"
            class="px-2 py-0.5 rounded text-[10px] font-bold transition-colors"
            :class="{
              'bg-emerald-500/20 text-emerald-400': type === 'INFO',
              'bg-amber-500/20 text-amber-400': type === 'WARN',
              'bg-red-500/20 text-red-400': type === 'ERROR'
            }"
          >
            {{ type }}
          </button>
        </div>

        <div class="flex items-center gap-2 border-l border-white/10 pl-3">
          <button class="text-gray-500 hover:text-gray-300"><DownloadIcon class="h-4 w-4" /></button>
          <button class="text-gray-500 hover:text-gray-300"><FilterIcon class="h-4 w-4" /></button>
          <div class="flex items-center gap-2 px-2 py-1 rounded bg-primary-500/10 text-primary-400 text-xs font-bold uppercase tracking-wider">
            <span class="relative flex h-2 w-2">
              <span class="animate-ping absolute inline-flex h-full w-full rounded-full bg-primary-500 opacity-75"></span>
              <span class="relative inline-flex rounded-full h-2 w-2 bg-primary-500"></span>
            </span>
            Live
          </div>
        </div>
      </div>

      <!-- Log Output -->
      <div class="flex-1 overflow-y-auto p-4 font-mono text-xs space-y-1">
        <div v-for="(log, i) in logs" :key="i" class="flex items-start gap-3 hover:bg-white/5 p-0.5 rounded px-2 -mx-2 transition-colors">
          <span class="text-gray-500 shrink-0">{{ log.timestamp }}</span>
          <span
            class="shrink-0 w-12 text-center font-bold"
            :class="{
              'text-emerald-400': log.level === 'INFO',
              'text-amber-400': log.level === 'WARN',
              'text-red-400': log.level === 'ERROR'
            }"
          >{{ log.level }}</span>
          <span class="text-blue-400 shrink-0 w-24">{{ log.service }}</span>
          <span class="text-gray-500 shrink-0 w-12">{{ log.code }}</span>
          <span class="text-gray-300 break-all">{{ log.message }}</span>
          <span v-if="log.latency" class="ml-auto text-gray-500 shrink-0">{{ log.latency }}</span>
        </div>
      </div>

      <!-- Footer Info -->
      <div class="flex items-center justify-between p-2 border-t border-white/10 bg-white/5 text-[10px] text-gray-500 uppercase tracking-wider font-medium">
        <div>Cluster: US-EAST-1</div>
        <div>Showing 142 events in last 5m</div>
        <div>Auto-scroll: ON · Buffer: 10,000 lines</div>
      </div>
    </div>

    <!-- Bottom Metrics -->
    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
      <!-- Database Health -->
      <div class="rounded-xl border border-border bg-surface p-6">
        <div class="flex items-center gap-2 mb-6">
          <div class="h-2 w-2 rounded-full bg-blue-500"></div>
          <h3 class="font-bold text-text-primary">Database Health</h3>
        </div>

        <div class="space-y-6">
          <div>
            <div class="flex justify-between text-xs mb-2">
              <span class="text-muted-foreground">Active Query Threads</span>
              <span class="font-medium text-text-primary">38 / 50</span>
            </div>
            <div class="h-1.5 w-full rounded-full bg-muted overflow-hidden">
              <div class="h-full bg-blue-500 rounded-full" style="width: 76%"></div>
            </div>
          </div>

          <div>
            <div class="flex justify-between text-xs mb-2">
              <span class="text-muted-foreground">I/O Wait (ms)</span>
              <span class="font-medium text-text-primary">4.2ms</span>
            </div>
            <div class="h-1.5 w-full rounded-full bg-muted overflow-hidden">
              <div class="h-full bg-emerald-500 rounded-full" style="width: 15%"></div>
            </div>
          </div>

          <div>
            <div class="flex justify-between text-xs mb-2">
              <span class="text-muted-foreground">Cache Hit Ratio</span>
              <span class="font-medium text-text-primary">99.4%</span>
            </div>
            <div class="h-1.5 w-full rounded-full bg-muted overflow-hidden">
              <div class="h-full bg-emerald-500 rounded-full" style="width: 99.4%"></div>
            </div>
          </div>
        </div>
      </div>

      <!-- Platform Uptime -->
      <div class="rounded-xl border border-border bg-surface p-6">
        <div class="flex items-center gap-2 mb-6">
          <div class="h-2 w-2 rounded-full bg-blue-500"></div>
          <h3 class="font-bold text-text-primary">Platform Uptime</h3>
        </div>

        <div class="grid grid-cols-4 gap-4 text-center mb-6">
          <div>
            <div class="text-3xl font-bold text-text-primary">{{ healthData?.system?.uptime_seconds ? Math.floor(healthData.system.uptime_seconds / 86400) : 142 }}</div>
            <div class="text-[10px] uppercase font-bold text-muted-foreground tracking-wider mt-1">Days</div>
          </div>
          <div>
            <div class="text-3xl font-bold text-text-primary">08</div>
            <div class="text-[10px] uppercase font-bold text-muted-foreground tracking-wider mt-1">Hours</div>
          </div>
          <div>
            <div class="text-3xl font-bold text-text-primary">44</div>
            <div class="text-[10px] uppercase font-bold text-muted-foreground tracking-wider mt-1">Mins</div>
          </div>
          <div>
            <div class="text-3xl font-bold text-text-primary">19</div>
            <div class="text-[10px] uppercase font-bold text-muted-foreground tracking-wider mt-1">Secs</div>
          </div>
        </div>

        <div class="rounded-lg bg-emerald-500/10 border border-emerald-500/20 py-3 text-center">
          <span class="text-sm font-bold text-emerald-600 dark:text-emerald-400">SLA Status: 99.998% Compliance</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue'
import {
  ClockIcon,
  DownloadIcon,
  ArrowDownRightIcon,
  ArrowUpRightIcon,
  CheckCircleIcon,
  SearchIcon,
  FilterIcon
} from 'lucide-vue-next'

definePageMeta({
  layout: 'admin'
})

const { system } = useAdminApi()

const currentTime = ref(new Date().toLocaleTimeString('en-US', { hour12: false }))
const healthData = ref<any>(null)
const auditLogs = ref<any[]>([])
const loading = ref(true)
let timer: ReturnType<typeof setInterval>

onMounted(async () => {
  timer = setInterval(() => {
    currentTime.value = new Date().toLocaleTimeString('en-US', { hour12: false })
  }, 1000)

  try {
    const [health, logsRes] = await Promise.all([
      system.health(),
      system.auditLogs({ limit: 20 }),
    ])
    healthData.value = health
    auditLogs.value = logsRes.data || logsRes || []
  } catch (e) {
    console.error('Failed to load infrastructure data', e)
  } finally {
    loading.value = false
  }
})

onUnmounted(() => {
  clearInterval(timer)
})

const nodes = ref([
  { name: 'API-NODE-01', latency: 24, role: 'API Gateway', status: 'healthy' },
  { name: 'WEB-CLUSTER-A', latency: 142, role: 'Static Assets', status: 'warning' },
  { name: 'REDIS-PRIMARY', latency: 2, role: 'In-Memory Store', status: 'healthy' },
  { name: 'WORKER-FLEET', latency: 88, role: 'Async Tasks', status: 'healthy' },
])

// Update nodes from health data when available
function updateNodesFromHealth() {
  if (!healthData.value?.services) return
  const svc = healthData.value.services
  if (svc.postgres) {
    nodes.value[0] = { name: 'POSTGRES', latency: svc.postgres.latency_ms || 0, role: 'Database', status: svc.postgres.status === 'up' ? 'healthy' : 'warning' }
  }
  if (svc.redis) {
    nodes.value[2] = { name: 'REDIS', latency: svc.redis.latency_ms || 0, role: 'In-Memory Store', status: svc.redis.status === 'up' ? 'healthy' : svc.redis.status === 'unavailable' ? 'warning' : 'warning' }
  }
}

const logs = ref([
  { timestamp: '2023-10-24 14:25:44.022', level: 'INFO', service: 'API_GATEWAY', code: 'T-102', message: 'GET /api/v2/shipments/active - 200 OK (42ms)', latency: '42ms' },
  { timestamp: '2023-10-24 14:25:45.110', level: 'WARN', service: 'REDIS_POOL', code: 'D-550', message: 'Connection pool near limit (80%). Scaling up background workers.', latency: '' },
  { timestamp: '2023-10-24 14:25:46.632', level: 'INFO', service: 'WORKER_FLT', code: 'T-606', message: 'Job #99282 "RouteOptimizationTask" started for Tenant GeoPacCargo.', latency: '' },
  { timestamp: '2023-10-24 14:25:47.001', level: 'ERROR', service: 'AUTH_SRV', code: 'T-098', message: 'Failed login attempt from unauthorized IP: 192.168.1.204. Invalid API Key.', latency: '' },
  { timestamp: '2023-10-24 14:25:48.225', level: 'INFO', service: 'API_GATEWAY', code: 'T-102', message: 'POST /api/v2/auth/refresh - 200 OK (12ms)', latency: '12ms' },
  { timestamp: '2023-10-24 14:25:49.112', level: 'INFO', service: 'NOTIF_SRV', code: 'S-501', message: 'Push notification delivered to 142 clients in 500ms.', latency: '500ms' },
  { timestamp: '2023-10-24 14:25:50.005', level: 'INFO', service: 'DB_POOL', code: 'T-221', message: 'Migration script completed: add_tracking_indices.sql (4.2s)', latency: '4.2s' },
  { timestamp: '2023-10-24 14:25:51.990', level: 'INFO', service: 'API_GATEWAY', code: 'T-102', message: 'GET /api/v2/analytics/daily - 200 OK (110ms)', latency: '110ms' },
  { timestamp: '2023-10-24 14:25:52.424', level: 'WARN', service: 'EMAIL_SRV', code: 'T-501', message: 'Rate limit reached for SMTP relay. Retrying in 2000ms.', latency: '' },
  { timestamp: '2023-10-24 14:25:53.055', level: 'ERROR', service: 'STRIPE_WEBHOOK', code: 'ERR', message: 'Critical: Invalid signature on incoming webhook. Potential spoofing attempt.', latency: '' },
])
</script>