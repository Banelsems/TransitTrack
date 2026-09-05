<script setup lang="ts">
import {
  Settings,
  Activity,
  Server,
  Database,
  Shield,
  CreditCard,
  Mail,
  Terminal,
  Save,
  AlertTriangle,
  CheckCircle,
  Clock,
  Download,
  Trash2,
  Lock,
  Eye,
  EyeOff
} from 'lucide-vue-next'

definePageMeta({
  layout: 'admin'
})

const maintenanceMode = ref(false)
const showSmtpPassword = ref(false)
const showStripeSecret = ref(false)
const showWebhookSecret = ref(false)

const logs = [
  { time: '2023-11-24 14:02:11', type: 'INFO', message: 'SuperAdmin (ID: 001) updated SMTP Configuration. Connection test: SUCCESS', color: 'text-emerald-500' },
  { time: '2023-11-24 14:05:42', type: 'AUDIT', message: "Tenant 'LogiWorld' (TEN_492) storage limit adjusted to 500GB.", color: 'text-blue-500' },
  { time: '2023-11-24 14:10:05', type: 'ERROR', message: 'Worker thread #04: Database connection timeout (retry 2/3).', color: 'text-red-500' },
  { time: '2023-11-24 14:15:21', type: 'INFO', message: "Stripe Webhook 'invoice.paid' processed for payload_id: _9281XkaL2.", color: 'text-emerald-500' },
]

const healthStats = [
  { label: 'Postgres Latency', value: '12ms', color: 'text-emerald-500' },
  { label: 'Redis Cache Hit', value: '94.2%', color: 'text-blue-500' },
  { label: 'Active Connections', value: '1,242', color: 'text-foreground' },
  { label: 'Storage Usage', value: '42%', color: 'text-foreground' },
]
</script>

<template>
  <div class="space-y-6">
    <div class="flex items-center justify-between">
      <div>
        <h2 class="text-2xl font-bold tracking-tight">Global System Configuration</h2>
        <p class="text-muted-foreground">Configure core infrastructure and platform parameters</p>
      </div>
      <div class="flex items-center gap-4">
        <div class="flex items-center gap-2 text-xs font-medium text-muted-foreground">
          <div class="h-2 w-2 rounded-full bg-emerald-500"></div> POSTGRES <span class="text-emerald-500">Online</span>
        </div>
        <div class="flex items-center gap-2 text-xs font-medium text-muted-foreground">
          <div class="h-2 w-2 rounded-full bg-emerald-500"></div> REDIS <span class="text-emerald-500">Online</span>
        </div>
        <Button class="bg-blue-500 hover:bg-blue-600 text-white gap-2">
          <Save class="h-4 w-4" /> Save All Changes
        </Button>
      </div>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-12 gap-6">
      <!-- Sidebar Nav (Simulated) -->
      <div class="hidden lg:block lg:col-span-2 space-y-1">
        <nav class="space-y-1">
          <Button variant="ghost" class="w-full justify-start gap-2 text-muted-foreground">
            <LayoutDashboard class="h-4 w-4" /> Dashboard
          </Button>
          <Button variant="ghost" class="w-full justify-start gap-2 text-muted-foreground">
            <Building2 class="h-4 w-4" /> Tenants
          </Button>
          <Button variant="secondary" class="w-full justify-start gap-2 bg-blue-500/10 text-blue-500 font-bold border-l-4 border-blue-500 rounded-none">
            <Settings class="h-4 w-4" /> Global Config
          </Button>
          <Button variant="ghost" class="w-full justify-start gap-2 text-muted-foreground">
            <Shield class="h-4 w-4" /> Access Control
          </Button>
          <Button variant="ghost" class="w-full justify-start gap-2 text-muted-foreground">
            <BarChart3 class="h-4 w-4" /> Global Analytics
          </Button>
        </nav>
      </div>

      <div class="lg:col-span-10 space-y-6">
        <!-- Maintenance & Health -->
        <div class="grid gap-6 md:grid-cols-3">
          <!-- Maintenance Mode -->
          <Card class="md:col-span-2 border-l-4 border-l-amber-500">
            <CardHeader class="flex flex-row items-start justify-between space-y-0 pb-2">
              <div class="flex items-center gap-4">
                <div class="p-2 rounded bg-amber-500/10 text-amber-500">
                  <Wrench class="h-5 w-5" />
                </div>
                <div>
                  <CardTitle class="text-base font-bold">MAINTENANCE MODE</CardTitle>
                  <CardDescription>Toggle global platform accessibility</CardDescription>
                </div>
              </div>
              <div class="flex items-center space-x-2">
                <Switch :checked="maintenanceMode" @update:checked="maintenanceMode = $event" />
              </div>
            </CardHeader>
            <CardContent class="space-y-4 pt-4">
              <div class="space-y-2">
                <label class="text-xs font-bold text-muted-foreground uppercase">Custom Maintenance Message</label>
                <textarea
                  class="flex min-h-[80px] w-full rounded-md border border-input bg-background px-3 py-2 text-sm ring-offset-background placeholder:text-muted-foreground focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:cursor-not-allowed disabled:opacity-50"
                  placeholder="TransitTrack is currently undergoing scheduled maintenance. We will be back online at 04:00 UTC."
                ></textarea>
              </div>
              <div class="flex items-center gap-3 p-3 rounded-lg bg-amber-500/10 border border-amber-500/20 text-amber-500 text-xs">
                <AlertTriangle class="h-4 w-4" />
                <span>Enabling this will block all tenant access except for authorized Super Admins.</span>
              </div>
            </CardContent>
          </Card>

          <!-- Infrastructure Health -->
          <Card>
            <CardHeader>
              <CardTitle class="text-sm font-bold uppercase tracking-wider text-muted-foreground">Infrastructure Health</CardTitle>
            </CardHeader>
            <CardContent class="space-y-4">
              <div v-for="stat in healthStats" :key="stat.label" class="flex items-center justify-between text-sm">
                <span class="text-muted-foreground">{{ stat.label }}</span>
                <span class="font-bold font-mono" :class="stat.color">{{ stat.value }}</span>
              </div>
              <Button variant="outline" class="w-full mt-4 text-xs">
                VIEW INFRASTRUCTURE METRICS
              </Button>
            </CardContent>
          </Card>
        </div>

        <!-- Gateways -->
        <div class="grid gap-6 md:grid-cols-2">
          <!-- SMTP Gateway -->
          <Card>
            <CardHeader class="flex flex-row items-center justify-between space-y-0 pb-2">
              <div class="flex items-center gap-2">
                <Mail class="h-4 w-4 text-blue-500" />
                <CardTitle class="text-base font-bold">SMTP GATEWAY</CardTitle>
              </div>
              <Button variant="ghost" size="sm" class="text-blue-500 hover:text-blue-600 h-auto p-0 font-bold text-xs">Test Connection</Button>
            </CardHeader>
            <CardContent class="space-y-4 pt-4">
              <div class="grid grid-cols-4 gap-4">
                <div class="col-span-3 space-y-2">
                  <label class="text-xs font-bold text-muted-foreground">HOST</label>
                  <Input model-value="smtp.postmarkapp.com" class="font-mono text-xs" />
                </div>
                <div class="col-span-1 space-y-2">
                  <label class="text-xs font-bold text-muted-foreground">PORT</label>
                  <Input model-value="587" class="font-mono text-xs" />
                </div>
              </div>
              <div class="space-y-2">
                <label class="text-xs font-bold text-muted-foreground">USERNAME</label>
                <Input model-value="api-key-transit-track" class="font-mono text-xs" />
              </div>
              <div class="space-y-2">
                <label class="text-xs font-bold text-muted-foreground">PASSWORD</label>
                <div class="relative">
                  <Input :type="showSmtpPassword ? 'text' : 'password'" model-value="•••••••••••••••" class="font-mono text-xs pr-10" />
                  <button @click="showSmtpPassword = !showSmtpPassword" class="absolute right-3 top-2.5 text-muted-foreground hover:text-foreground">
                    <component :is="showSmtpPassword ? EyeOff : Eye" class="h-4 w-4" />
                  </button>
                </div>
              </div>
            </CardContent>
          </Card>

          <!-- Stripe Payments -->
          <Card>
            <CardHeader class="flex flex-row items-center justify-between space-y-0 pb-2">
              <div class="flex items-center gap-2">
                <CreditCard class="h-4 w-4 text-blue-500" />
                <CardTitle class="text-base font-bold">STRIPE PAYMENTS API</CardTitle>
              </div>
              <div class="flex items-center gap-3">
                <Badge variant="secondary" class="bg-amber-500 text-black font-bold text-[10px] px-1.5 py-0.5">LIVE MODE</Badge>
                <Button variant="ghost" size="sm" class="text-blue-500 hover:text-blue-600 h-auto p-0 font-bold text-xs">Check API</Button>
              </div>
            </CardHeader>
            <CardContent class="space-y-4 pt-4">
              <div class="space-y-2">
                <label class="text-xs font-bold text-muted-foreground">PUBLISHABLE KEY</label>
                <Input model-value="pk_live_51Mkh6TIEvS..." class="font-mono text-xs" />
              </div>
              <div class="space-y-2">
                <label class="text-xs font-bold text-muted-foreground">SECRET KEY</label>
                <div class="relative">
                  <Input :type="showStripeSecret ? 'text' : 'password'" model-value="sk_live_..." class="font-mono text-xs pr-10" />
                  <button @click="showStripeSecret = !showStripeSecret" class="absolute right-3 top-2.5 text-muted-foreground hover:text-foreground">
                    <component :is="showStripeSecret ? EyeOff : Eye" class="h-4 w-4" />
                  </button>
                </div>
              </div>
              <div class="space-y-2">
                <label class="text-xs font-bold text-muted-foreground">WEBHOOK SECRET</label>
                <div class="relative">
                  <Input :type="showWebhookSecret ? 'text' : 'password'" model-value="whsec_..." class="font-mono text-xs pr-10" />
                  <button @click="showWebhookSecret = !showWebhookSecret" class="absolute right-3 top-2.5 text-muted-foreground hover:text-foreground">
                    <component :is="showWebhookSecret ? EyeOff : Eye" class="h-4 w-4" />
                  </button>
                </div>
              </div>
            </CardContent>
          </Card>
        </div>

        <!-- Logs -->
        <Card class="border-t-4 border-t-blue-500">
          <CardHeader class="flex flex-row items-center justify-between pb-2">
            <div class="flex items-center gap-2">
              <Terminal class="h-5 w-5 text-blue-500" />
              <CardTitle class="text-base font-bold">SYSTEM LOGS & ACTIVITY AUDIT</CardTitle>
            </div>
            <div class="flex items-center gap-2">
              <div class="flex bg-muted rounded-lg p-1">
                <button class="px-3 py-1 text-xs font-bold rounded bg-blue-500 text-white shadow-sm">ALL</button>
                <button class="px-3 py-1 text-xs font-bold text-muted-foreground hover:text-foreground">ERRORS</button>
                <button class="px-3 py-1 text-xs font-bold text-muted-foreground hover:text-foreground">AUDIT</button>
              </div>
              <div class="w-px h-4 bg-border mx-2"></div>
              <Button variant="ghost" size="icon" class="h-8 w-8 text-muted-foreground hover:text-foreground">
                <Download class="h-4 w-4" />
              </Button>
              <Button variant="ghost" size="icon" class="h-8 w-8 text-muted-foreground hover:text-foreground">
                <Trash2 class="h-4 w-4" />
              </Button>
            </div>
          </CardHeader>
          <CardContent>
            <div class="bg-black/90 rounded-lg p-4 font-mono text-xs space-y-2 h-[200px] overflow-y-auto custom-scrollbar">
              <div v-for="(log, i) in logs" :key="i" class="flex gap-3">
                <span class="text-zinc-500">{{ log.time }}</span>
                <span class="font-bold w-12" :class="log.color">[{{ log.type }}]</span>
                <span class="text-zinc-300">{{ log.message }}</span>
              </div>
              <div class="animate-pulse text-blue-500">_</div>
            </div>
          </CardContent>
        </Card>
      </div>
    </div>
  </div>
</template>

<style scoped>
.custom-scrollbar::-webkit-scrollbar {
  width: 8px;
}
.custom-scrollbar::-webkit-scrollbar-track {
  background: rgba(255, 255, 255, 0.05);
}
.custom-scrollbar::-webkit-scrollbar-thumb {
  background: rgba(255, 255, 255, 0.1);
  border-radius: 4px;
}
.custom-scrollbar::-webkit-scrollbar-thumb:hover {
  background: rgba(255, 255, 255, 0.2);
}
</style>
