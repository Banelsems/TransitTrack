<script setup lang="ts">
import { ref, onMounted, watch } from 'vue'
import {
  Package,
  Search,
  Filter,
  Download,
  Plus,
  Plane,
  Ship,
  Truck,
  MoreVertical,
  X,
  MapPin,
  Calendar,
  Printer,
  Edit
} from 'lucide-vue-next'

definePageMeta({
  layout: 'admin'
})

const { packages: packagesApi } = useAdminApi()

const loading = ref(true)
const packageList = ref<any[]>([])
const pagination = ref({ total: 0, perPage: 20, currentPage: 1, lastPage: 1 })
const searchQuery = ref('')
const statusFilter = ref('all')
const selectedPackage = ref<any>(null)
const selectedIds = ref<string[]>([])

async function fetchPackages(page = 1) {
  loading.value = true
  try {
    const params: Record<string, any> = { page, limit: 20 }
    if (searchQuery.value) params.search = searchQuery.value
    if (statusFilter.value !== 'all') params.status = statusFilter.value

    const res = await packagesApi.list(params)
    packageList.value = res.data || res
    if (res.meta) {
      pagination.value = {
        total: res.meta.total,
        perPage: res.meta.per_page,
        currentPage: res.meta.current_page,
        lastPage: res.meta.last_page,
      }
    }
  } catch (e) {
    console.error('Failed to load packages', e)
  } finally {
    loading.value = false
  }
}

async function openDetails(pkg: any) {
  try {
    const detail = await packagesApi.get(pkg.id)
    selectedPackage.value = detail
  } catch {
    selectedPackage.value = pkg
  }
}

function statusColor(status: string) {
  const map: Record<string, string> = {
    'CREATED': 'bg-slate-500/10 text-slate-500',
    'IN_TRANSIT': 'bg-blue-500/10 text-blue-500',
    'ARRIVED': 'bg-amber-500/10 text-amber-500',
    'DELIVERED': 'bg-emerald-500/10 text-emerald-500',
    'CANCELLED': 'bg-rose-500/10 text-rose-500',
  }
  return map[status] || 'bg-slate-500/10 text-slate-500'
}

function transportIcon(type: string) {
  if (type === 'AIR') return Plane
  if (type === 'SEA') return Ship
  return Truck
}

const toggleSelection = (id: string) => {
  if (selectedIds.value.includes(id)) {
    selectedIds.value = selectedIds.value.filter(i => i !== id)
  } else {
    selectedIds.value.push(id)
  }
}

let searchTimeout: any
watch(searchQuery, () => {
  clearTimeout(searchTimeout)
  searchTimeout = setTimeout(() => fetchPackages(1), 400)
})

watch(statusFilter, () => fetchPackages(1))

onMounted(() => fetchPackages())
</script>

<template>
  <div class="h-[calc(100vh-4rem)] flex flex-col relative">
    <!-- Header -->
    <div class="flex items-center justify-between mb-6">
      <div>
        <h2 class="text-2xl font-bold tracking-tight">Package Inventory</h2>
        <p class="text-muted-foreground">Manage and track all warehouse inventory across global hubs.</p>
      </div>
      <div class="flex gap-3">
        <Button variant="outline" class="gap-2">
          <Download class="h-4 w-4" /> Export
        </Button>
        <Button class="gap-2 bg-blue-500 hover:bg-blue-600 text-white">
          <Plus class="h-4 w-4" /> New Package
        </Button>
      </div>
    </div>

    <!-- Filters -->
    <div class="flex gap-4 mb-6">
      <div class="relative flex-1 max-w-md">
        <Search class="absolute left-3 top-2.5 h-4 w-4 text-muted-foreground" />
        <Input v-model="searchQuery" placeholder="Search by ID, Customer, or Destination" class="pl-9 bg-background/50" />
      </div>
      <Select v-model="statusFilter">
        <SelectTrigger class="w-[180px]">
          <SelectValue placeholder="All Statuses" />
        </SelectTrigger>
        <SelectContent>
          <SelectItem value="all">All Statuses</SelectItem>
          <SelectItem value="IN_TRANSIT">In Transit</SelectItem>
          <SelectItem value="ARRIVED">Arrived</SelectItem>
          <SelectItem value="DELIVERED">Delivered</SelectItem>
          <SelectItem value="CANCELLED">Cancelled</SelectItem>
        </SelectContent>
      </Select>

      <div class="flex bg-muted rounded-lg p-1">
        <button class="px-3 py-1.5 text-sm font-medium rounded bg-background shadow-sm">All</button>
        <button class="px-3 py-1.5 text-sm font-medium text-muted-foreground hover:text-foreground">Air</button>
        <button class="px-3 py-1.5 text-sm font-medium text-muted-foreground hover:text-foreground">Sea</button>
        <button class="px-3 py-1.5 text-sm font-medium text-muted-foreground hover:text-foreground">Road</button>
      </div>

      <Select defaultValue="30">
        <SelectTrigger class="w-[180px] ml-auto">
          <Calendar class="mr-2 h-4 w-4" />
          <SelectValue placeholder="Last 30 Days" />
        </SelectTrigger>
        <SelectContent>
          <SelectItem value="7">Last 7 Days</SelectItem>
          <SelectItem value="30">Last 30 Days</SelectItem>
          <SelectItem value="90">Last 90 Days</SelectItem>
        </SelectContent>
      </Select>
      <Button variant="outline" size="icon">
        <Filter class="h-4 w-4" />
      </Button>
    </div>

    <!-- Bulk Actions -->
    <div v-if="selectedIds.length > 0" class="bg-blue-500/10 border border-blue-500/20 text-blue-500 px-4 py-2 rounded-lg mb-4 flex items-center justify-between">
      <span class="text-sm font-medium">{{ selectedIds.length }} packages selected</span>
      <div class="flex gap-4 text-xs font-bold uppercase tracking-wider">
        <button class="hover:underline flex items-center gap-1"><Edit class="h-3 w-3" /> Update Status</button>
        <button class="hover:underline flex items-center gap-1"><Printer class="h-3 w-3" /> Print Labels</button>
        <button class="hover:underline flex items-center gap-1 text-red-500"><X class="h-3 w-3" /> Remove</button>
      </div>
      <button @click="selectedIds = []" class="text-muted-foreground hover:text-foreground">
        <X class="h-4 w-4" />
      </button>
    </div>

    <!-- Table -->
    <div class="border rounded-lg bg-card flex-1 overflow-hidden">
      <Table>
        <TableHeader>
          <TableRow class="hover:bg-transparent">
            <TableHead class="w-12">
              <input type="checkbox" class="rounded border-muted-foreground" />
            </TableHead>
            <TableHead>TRACKING ID</TableHead>
            <TableHead>CUSTOMER</TableHead>
            <TableHead>METHOD</TableHead>
            <TableHead>DESTINATION</TableHead>
            <TableHead>STATUS</TableHead>
            <TableHead class="w-12"></TableHead>
          </TableRow>
        </TableHeader>
        <TableBody>
          <TableRow v-if="loading">
            <TableCell colspan="7" class="text-center py-8 text-muted-foreground">Loading...</TableCell>
          </TableRow>
          <TableRow v-else-if="packageList.length === 0">
            <TableCell colspan="7" class="text-center py-8 text-muted-foreground">No packages found</TableCell>
          </TableRow>
          <TableRow
            v-for="pkg in packageList"
            :key="pkg.id"
            class="cursor-pointer"
            :class="selectedIds.includes(String(pkg.id)) ? 'bg-muted/50' : ''"
            @click="openDetails(pkg)"
          >
            <TableCell @click.stop>
              <input
                type="checkbox"
                :checked="selectedIds.includes(String(pkg.id))"
                @change="toggleSelection(String(pkg.id))"
                class="rounded border-muted-foreground"
              />
            </TableCell>
            <TableCell class="font-mono font-bold text-blue-500">{{ pkg.tracking_number || pkg.trackingNumber }}</TableCell>
            <TableCell>
              <div class="font-medium">{{ pkg.description || '—' }}</div>
              <div class="text-xs text-muted-foreground">ID: #{{ pkg.id }}</div>
            </TableCell>
            <TableCell>
              <div class="flex items-center gap-2">
                <component :is="transportIcon(pkg.shipment?.transport_type || pkg.shipment?.transportType || 'ROAD')" class="h-4 w-4 text-muted-foreground" />
                {{ pkg.shipment?.transport_type || pkg.shipment?.transportType || '—' }}
              </div>
            </TableCell>
            <TableCell>
              <div class="flex items-center gap-2">
                <MapPin class="h-3 w-3 text-muted-foreground" />
                {{ pkg.shipment?.destination || '—' }}
              </div>
            </TableCell>
            <TableCell>
              <Badge variant="outline" :class="['border-0 font-bold', statusColor(pkg.status)]">
                {{ pkg.status }}
              </Badge>
            </TableCell>
            <TableCell>
              <Button variant="ghost" size="icon" class="h-8 w-8">
                <MoreVertical class="h-4 w-4" />
              </Button>
            </TableCell>
          </TableRow>
        </TableBody>
      </Table>
    </div>

    <div class="flex items-center justify-between py-4 text-sm text-muted-foreground">
      <div>Showing page {{ pagination.currentPage }} of {{ pagination.lastPage }} ({{ pagination.total }} results)</div>
      <div class="flex gap-2">
        <Button variant="outline" size="sm" :disabled="pagination.currentPage <= 1" @click="fetchPackages(pagination.currentPage - 1)">&lt;</Button>
        <Button variant="default" size="sm" class="bg-blue-500 hover:bg-blue-600">{{ pagination.currentPage }}</Button>
        <Button variant="outline" size="sm" :disabled="pagination.currentPage >= pagination.lastPage" @click="fetchPackages(pagination.currentPage + 1)">&gt;</Button>
      </div>
    </div>

    <!-- Details Slide-over -->
    <div
      v-if="selectedPackage"
      class="absolute top-0 right-0 w-[400px] h-full bg-card border-l shadow-2xl p-6 overflow-y-auto transform transition-transform duration-300 z-20"
    >
      <div class="flex items-start justify-between mb-8">
        <div>
          <h3 class="text-lg font-bold">Package Details</h3>
          <p class="text-sm text-blue-500 font-mono">{{ selectedPackage.tracking_number || selectedPackage.trackingNumber }}</p>
        </div>
        <Button variant="ghost" size="icon" @click="selectedPackage = null">
          <X class="h-5 w-5" />
        </Button>
      </div>

      <div class="space-y-8">
        <div class="flex justify-between items-center text-sm">
          <div>
            <div class="text-muted-foreground text-xs uppercase font-bold mb-1">Current Status</div>
            <div class="flex items-center gap-2 font-medium">
              <div class="w-2 h-2 rounded-full bg-amber-500"></div>
              {{ selectedPackage.status }}
            </div>
          </div>
          <div class="text-right">
            <div class="text-muted-foreground text-xs uppercase font-bold mb-1">Payment Status</div>
            <div class="text-amber-500 font-medium flex items-center gap-1 justify-end">
              <Clock class="h-3 w-3" /> Pending
            </div>
          </div>
        </div>

        <div class="p-4 bg-muted/30 rounded-lg border">
          <div class="text-xs font-bold text-muted-foreground uppercase mb-3">Customer Information</div>
          <div class="flex gap-3 mb-4">
            <div class="h-10 w-10 bg-blue-500/20 text-blue-500 rounded flex items-center justify-center">
              <Package class="h-5 w-5" />
            </div>
            <div>
              <div class="font-bold">{{ selectedPackage.description || 'Package' }}</div>
              <div class="text-xs text-muted-foreground">ID: #{{ selectedPackage.id }}</div>
            </div>
          </div>
          <div class="text-xs">
            <div class="text-muted-foreground mb-1">Contact Phone</div>
            <div class="font-medium">+1 (555) 012-9844</div>
          </div>
        </div>

        <div>
          <div class="text-xs font-bold text-muted-foreground uppercase mb-3">Current Location</div>
          <div class="h-32 bg-slate-800 rounded-lg relative overflow-hidden">
            <img src="https://api.mapbox.com/styles/v1/mapbox/dark-v10/static/103.8198,1.3521,1,0/400x200?access_token=pk.eyJ1IjoiYmFuZWxzZW1zIiwiYSI6ImNrbjZ5b3Z5bzAxbjIydm81b3Z5b3Z5bzAifQ.1" class="w-full h-full object-cover opacity-50" />
            <div class="absolute bottom-2 left-2 text-xs font-bold text-white">Port of Singapore</div>
          </div>
        </div>

        <div>
          <div class="text-xs font-bold text-muted-foreground uppercase mb-3">Dimensions & Weight</div>
          <div class="grid grid-cols-2 gap-4">
            <div class="p-3 bg-muted/30 rounded border">
              <div class="text-xs text-muted-foreground mb-1">Gross Weight</div>
              <div class="font-bold text-lg">{{ selectedPackage.weight_kg || selectedPackage.weightKg || '—' }} kg</div>
            </div>
            <div class="p-3 bg-muted/30 rounded border">
              <div class="text-xs text-muted-foreground mb-1">Payment</div>
              <div class="font-bold text-lg">{{ selectedPackage.payment_status || selectedPackage.paymentStatus || '—' }}</div>
            </div>
          </div>
          <div class="mt-2 p-3 bg-muted/30 rounded border flex justify-between text-sm">
            <span>Amount Due: {{ selectedPackage.amount_due || selectedPackage.amountDue || 0 }}</span>
            <span>Paid: {{ selectedPackage.amount_paid || selectedPackage.amountPaid || 0 }}</span>
          </div>
        </div>

        <div>
          <div class="text-xs font-bold text-muted-foreground uppercase mb-3">Recent History</div>
          <div class="relative space-y-6 pl-2">
            <div class="absolute left-[11px] top-2 bottom-2 w-0.5 bg-muted"></div>
            <div v-for="(event, idx) in (selectedPackage.trackingEvents || selectedPackage.tracking_events || [])" :key="idx" class="relative flex gap-4">
              <div class="relative z-10">
                <div class="w-6 h-6 rounded-full border-4 border-background flex items-center justify-center" :class="idx === 0 ? 'bg-blue-500' : 'bg-muted-foreground'"></div>
              </div>
              <div>
                <div class="font-medium text-sm">{{ event.title || event.status }}</div>
                <div class="text-xs text-muted-foreground">{{ event.location || '' }} {{ event.created_at || event.createdAt || '' }}</div>
              </div>
            </div>
            <div v-if="!(selectedPackage.trackingEvents || selectedPackage.tracking_events || []).length" class="text-sm text-muted-foreground">No tracking events yet</div>
          </div>
        </div>
      </div>

      <div class="sticky bottom-0 bg-card pt-6 mt-6 border-t flex gap-3">
        <Button class="flex-1 bg-blue-500 hover:bg-blue-600 text-white">Edit Details</Button>
        <Button variant="outline" size="icon">
          <Printer class="h-4 w-4" />
        </Button>
      </div>
    </div>
  </div>
</template>
