<script setup lang="ts">
import { ref } from 'vue'
import {
  Home, Package, Ship, Plane, Truck, Users, Receipt, BarChart3,
  Bell, Settings, ChevronsLeft, ChevronsRight, ChevronDown,
  Plus, Upload, Archive, Layers, Route, Car, UserPlus, PieChart,
  FileText, DollarSign, CreditCard, TrendingDown, HelpCircle,
  Shield, CheckCircle, LifeBuoy, MessageSquare, LayoutDashboard
} from 'lucide-vue-next'

const isCollapsed = ref(false)

type NavSection = {
  label: string
  icon: any
  children: { name: string; icon: any; path: string }[]
  open: boolean
}

const sections = ref<NavSection[]>([
  {
    label: 'Colis',
    icon: Package,
    open: true,
    children: [
      { name: 'Liste des colis', icon: Package, path: '/admin/packages' },
      { name: 'Nouveau colis', icon: Plus, path: '/admin/packages/new' },
      { name: 'Import en masse', icon: Upload, path: '/admin/packages/import' },
      { name: 'Archives', icon: Archive, path: '/admin/packages/archives' },
    ],
  },
  {
    label: 'Lots',
    icon: Layers,
    open: false,
    children: [
      { name: 'Lots maritimes', icon: Ship, path: '/admin/lots/maritime' },
      { name: 'Lots aériens', icon: Plane, path: '/admin/lots/air' },
      { name: 'Lots routiers', icon: Truck, path: '/admin/lots/road' },
    ],
  },
  {
    label: 'Transport',
    icon: Truck,
    open: false,
    children: [
      { name: 'Expéditions', icon: Route, path: '/admin/transport/shipments' },
      { name: 'Transporteurs', icon: Truck, path: '/admin/transport/carriers' },
      { name: 'Véhicules', icon: Car, path: '/admin/transport/vehicles' },
    ],
  },
  {
    label: 'Équipe',
    icon: Users,
    open: false,
    children: [
      { name: 'Gestion Staff', icon: Users, path: '/admin/staff' },
      { name: 'Permissions', icon: Shield, path: '/admin/staff' }, // Re-using staff page for now
    ],
  },
  {
    label: 'Finances',
    icon: DollarSign,
    open: false,
    children: [
      { name: 'Factures', icon: Receipt, path: '/admin/billing' },
      { name: 'Paiements Colis', icon: CreditCard, path: '/admin/payments' },
      { name: 'Validations', icon: CheckCircle, path: '/admin/platform-payments' },
      { name: 'Dépenses', icon: TrendingDown, path: '/admin/expenses' },
    ],
  },
  {
    label: 'Support',
    icon: LifeBuoy,
    open: false,
    children: [
      { name: 'Tickets', icon: MessageSquare, path: '/admin/support' },
    ],
  },
  {
    label: 'Rapports',
    icon: BarChart3,
    open: false,
    children: [
      { name: 'Statistiques', icon: PieChart, path: '/admin/reports' },
      { name: 'Exports', icon: FileText, path: '/admin/exports' },
    ],
  },
  {
    label: 'Super Admin',
    icon: Shield,
    open: false,
    children: [
      { name: 'Overview', icon: LayoutDashboard, path: '/platform/dashboard' },
    ],
  },
])

const bottomItems = [
  { name: 'Notifications', icon: Bell, path: '/admin/notifications' },
  { name: 'Paramètres', icon: Settings, path: '/admin/settings' },
]

function toggleSection(idx: number) {
  if (isCollapsed.value) return
  sections.value[idx].open = !sections.value[idx].open
}

function toggleCollapse() {
  isCollapsed.value = !isCollapsed.value
  if (isCollapsed.value) {
    sections.value.forEach((s) => (s.open = false))
  }
}
</script>

<template>
  <aside
    class="hidden md:flex flex-col border-r bg-surface transition-all duration-300 ease-in-out"
    :class="isCollapsed ? 'w-[72px]' : 'w-64'"
  >
    <!-- Logo -->
    <div class="flex h-16 items-center border-b px-4">
      <NuxtLink to="/admin" class="flex items-center gap-2 font-bold overflow-hidden">
        <Package :size="26" class="text-primary-500 shrink-0" />
        <span v-if="!isCollapsed" class="whitespace-nowrap text-sm tracking-tight text-text-primary">TransitTrack</span>
      </NuxtLink>
      <ThemeToggle v-if="!isCollapsed" class="ml-auto" />
    </div>

    <!-- Dashboard link -->
    <div class="px-3 pt-3 pb-1">
      <NuxtLink
        to="/admin"
        class="flex items-center gap-3 rounded-lg px-3 py-2.5 text-text-secondary transition-colors hover:bg-primary-100/50 hover:text-primary-500 dark:hover:bg-primary-900/20"
        active-class="!text-primary-500 bg-primary-100/80 dark:bg-primary-900/30 font-semibold"
        :title="isCollapsed ? 'Dashboard' : undefined"
      >
        <Home :size="20" class="shrink-0" />
        <span v-if="!isCollapsed" class="text-sm">Dashboard</span>
      </NuxtLink>
    </div>

    <!-- Scrollable nav -->
    <nav class="flex-1 overflow-y-auto px-3 py-1 space-y-0.5">
      <div v-for="(section, idx) in sections" :key="section.label">
        <!-- Section header -->
        <button
          @click="toggleSection(idx)"
          class="flex w-full items-center gap-3 rounded-lg px-3 py-2 text-text-secondary transition-colors hover:bg-muted text-sm"
          :title="isCollapsed ? section.label : undefined"
        >
          <component :is="section.icon" :size="20" class="shrink-0" />
          <span v-if="!isCollapsed" class="flex-1 text-left font-medium">{{ section.label }}</span>
          <ChevronDown v-if="!isCollapsed" :size="14" class="shrink-0 transition-transform text-text-muted" :class="section.open ? 'rotate-180' : ''" />
        </button>

        <!-- Children -->
        <Transition
          enter-active-class="transition-all duration-200 ease-out overflow-hidden"
          enter-from-class="max-h-0 opacity-0"
          enter-to-class="max-h-96 opacity-100"
          leave-active-class="transition-all duration-150 ease-in overflow-hidden"
          leave-from-class="max-h-96 opacity-100"
          leave-to-class="max-h-0 opacity-0"
        >
          <div v-if="section.open && !isCollapsed" class="ml-3 pl-3 border-l border-border space-y-0.5 pb-1">
            <NuxtLink
              v-for="child in section.children"
              :key="child.path"
              :to="child.path"
              class="flex items-center gap-2.5 rounded-lg px-3 py-1.5 text-xs text-text-secondary transition-colors hover:bg-muted hover:text-primary-500"
              active-class="!text-primary-500 bg-primary-100/60 dark:bg-primary-900/20 font-semibold"
            >
              <component :is="child.icon" :size="16" class="shrink-0" />
              <span>{{ child.name }}</span>
            </NuxtLink>
          </div>
        </Transition>
      </div>
    </nav>

    <!-- Bottom items -->
    <div class="border-t px-3 py-2 space-y-0.5">
      <NuxtLink
        v-for="item in bottomItems"
        :key="item.path"
        :to="item.path"
        class="flex items-center gap-3 rounded-lg px-3 py-2 text-text-secondary transition-colors hover:bg-muted hover:text-primary-500 text-sm"
        active-class="!text-primary-500 bg-primary-100/80 dark:bg-primary-900/30 font-semibold"
        :title="isCollapsed ? item.name : undefined"
      >
        <component :is="item.icon" :size="20" class="shrink-0" />
        <span v-if="!isCollapsed">{{ item.name }}</span>
      </NuxtLink>

      <a
        href="mailto:support@transittrack.com"
        class="flex items-center gap-3 rounded-lg px-3 py-2 text-text-muted transition-colors hover:bg-muted hover:text-text-secondary text-sm"
        :title="isCollapsed ? 'Aide & Support' : undefined"
      >
        <HelpCircle :size="20" class="shrink-0" />
        <span v-if="!isCollapsed">Aide & Support</span>
      </a>

      <button
        @click="toggleCollapse"
        class="flex w-full items-center gap-3 rounded-lg px-3 py-2 text-text-muted transition-colors hover:bg-surface-elevated text-sm"
      >
        <ChevronsLeft v-if="!isCollapsed" :size="20" class="shrink-0" />
        <ChevronsRight v-else :size="20" class="shrink-0" />
        <span v-if="!isCollapsed">Réduire</span>
      </button>
    </div>
  </aside>
</template>
