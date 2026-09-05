<template>
  <div class="h-[calc(100vh-4rem)] flex flex-col md:flex-row overflow-hidden bg-[#09090b]">
    <!-- Left Sidebar: Configuration -->
    <div class="w-full md:w-80 border-r border-white/10 bg-[#0c0c0e] flex flex-col h-full shrink-0">
      <div class="p-4 border-b border-white/10">
        <h2 class="text-xs font-bold text-gray-500 uppercase tracking-wider mb-4">Print Configuration</h2>

        <!-- Printer Select -->
        <div class="space-y-2 mb-6">
          <label class="text-sm font-medium text-gray-300">Select Printer</label>
          <Select v-model="selectedPrinter">
            <SelectTrigger class="bg-[#18181b] border-white/10 text-gray-300">
              <SelectValue placeholder="Select a printer" />
            </SelectTrigger>
            <SelectContent class="bg-[#18181b] border-white/10 text-gray-300">
              <SelectItem value="zebra-zt411">Zebra ZT411 Thermal (Main)</SelectItem>
              <SelectItem value="hp-laserjet">HP LaserJet Pro M404</SelectItem>
              <SelectItem value="dymo-4xl">Dymo LabelWriter 4XL</SelectItem>
            </SelectContent>
          </Select>
        </div>

        <!-- Label Size -->
        <div class="space-y-2 mb-6">
          <label class="text-sm font-medium text-gray-300">Label Size</label>
          <div class="grid grid-cols-2 gap-2">
            <button
              v-for="size in labelSizes"
              :key="size.id"
              @click="selectedSize = size.id"
              class="px-3 py-2 rounded text-xs font-medium border transition-colors"
              :class="selectedSize === size.id ? 'bg-primary-500/20 border-primary-500 text-primary-400' : 'bg-[#18181b] border-white/10 text-gray-400 hover:border-white/20'"
            >
              {{ size.label }}
            </button>
          </div>
        </div>

        <!-- Info to Include -->
        <div class="space-y-3 mb-6">
          <label class="text-sm font-medium text-gray-300">Information to Include</label>
          <div class="space-y-2">
            <label v-for="opt in includeOptions" :key="opt.id" class="flex items-center gap-2 cursor-pointer">
              <div
                class="h-4 w-4 rounded border flex items-center justify-center transition-colors"
                :class="opt.value ? 'bg-primary-500 border-primary-500' : 'border-gray-600 bg-transparent'"
                @click="opt.value = !opt.value"
              >
                <CheckIcon v-if="opt.value" class="h-3 w-3 text-white" />
              </div>
              <span class="text-sm text-gray-400 select-none" @click="opt.value = !opt.value">{{ opt.label }}</span>
            </label>
          </div>
        </div>

        <!-- Print Options -->
        <div class="space-y-3 mb-6">
          <label class="text-sm font-medium text-gray-300">Print Options</label>
          <div class="rounded-lg bg-[#18181b] p-3 flex items-center justify-between border border-white/10">
            <div>
              <div class="text-sm font-medium text-gray-300">Bulk Print</div>
              <div class="text-[10px] text-gray-500 mt-0.5">Print all items in shipment</div>
            </div>
            <Switch :checked="bulkPrint" @update:checked="bulkPrint = $event" />
          </div>
        </div>
      </div>

      <!-- Actions Footer -->
      <div class="mt-auto p-4 border-t border-white/10 space-y-3">
        <button class="w-full rounded-lg bg-primary-500 py-2.5 text-sm font-bold text-white hover:bg-primary-600 transition-colors flex items-center justify-center gap-2 shadow-lg shadow-primary-500/20">
          <PrinterIcon class="h-4 w-4" />
          Print Labels
        </button>
        <button class="w-full rounded-lg border border-white/10 bg-[#18181b] py-2.5 text-sm font-medium text-gray-300 hover:bg-[#27272a] transition-colors flex items-center justify-center gap-2">
          <FileTextIcon class="h-4 w-4" />
          Download as PDF
        </button>
      </div>
    </div>

    <!-- Main Area: Preview -->
    <div class="flex-1 flex flex-col h-full min-w-0 bg-[#09090b]">
      <!-- Toolbar -->
      <div class="h-14 border-b border-white/10 flex items-center px-4 justify-between bg-[#09090b]">
        <div class="flex items-center gap-2">
          <div class="flex items-center bg-[#18181b] rounded-lg border border-white/10 p-0.5">
            <button class="p-1.5 hover:bg-white/5 rounded text-gray-400 hover:text-white"><ZoomInIcon class="h-4 w-4" /></button>
            <span class="text-xs font-medium text-gray-500 px-2">100%</span>
            <button class="p-1.5 hover:bg-white/5 rounded text-gray-400 hover:text-white"><ZoomOutIcon class="h-4 w-4" /></button>
          </div>
          <button class="flex items-center gap-2 px-3 py-1.5 bg-[#18181b] rounded-lg border border-white/10 text-xs font-medium text-gray-300 hover:bg-white/5">
            <RefreshCwIcon class="h-3.5 w-3.5" />
            Regenerate QR
          </button>
        </div>
        <div class="flex items-center gap-2">
          <div class="h-2 w-2 rounded-full bg-emerald-500"></div>
          <span class="text-xs font-bold text-emerald-500 uppercase tracking-wider">Printer Online</span>
        </div>
      </div>

      <!-- Preview Canvas -->
      <div class="flex-1 overflow-auto flex items-center justify-center p-8 bg-[url('https://grainy-gradients.vercel.app/noise.svg')] bg-repeat opacity-100">
        <!-- Label Container -->
        <div class="bg-white p-6 shadow-2xl relative animate-in fade-in zoom-in duration-300" :style="{ width: '384px', height: '576px' }">
          <!-- Label Header -->
          <div class="flex justify-between items-start border-b-2 border-black pb-4 mb-6">
            <div>
              <div class="text-[10px] font-bold uppercase tracking-widest text-gray-500">TransitTrack Logistics</div>
              <div class="text-4xl font-black uppercase tracking-tighter mt-1">Berlin</div>
              <div class="text-xs font-mono mt-1">Station: DE-BER-09</div>
            </div>
            <div class="text-right">
              <div class="text-[10px] font-bold uppercase tracking-widest text-gray-500">Weight</div>
              <div class="text-xl font-bold">12.50 KG</div>
            </div>
          </div>

          <!-- QR Code Section -->
          <div class="flex justify-center mb-6">
            <div class="border-4 border-black p-2">
               <!-- Mock QR -->
               <img src="https://api.qrserver.com/v1/create-qr-code/?size=150x150&data=TRK-99201-X-001" alt="QR Code" class="h-32 w-32" />
            </div>
          </div>

          <!-- Tracking Number -->
          <div class="text-center mb-8">
            <div class="text-xl font-mono font-bold tracking-[0.2em]">TRK-99201-X-001</div>
          </div>

          <!-- Details Footer -->
          <div class="border-t-2 border-dashed border-gray-300 pt-6 mt-auto">
            <div class="grid grid-cols-2 gap-6">
              <div>
                <div class="text-[10px] font-bold uppercase text-gray-500 mb-1">Customer</div>
                <div class="font-bold text-sm">Global Industrial GmbH</div>
              </div>
              <div>
                <div class="text-[10px] font-bold uppercase text-gray-500 mb-1">Service Level</div>
                <div class="font-bold text-sm uppercase">Express Freight</div>
              </div>
              <div class="col-span-2">
                <div class="text-[10px] font-bold uppercase text-gray-500 mb-1">Destination Address</div>
                <div class="font-bold text-sm leading-tight">Tempelhofer Ufer 10<br>10963 Berlin, Germany</div>
              </div>
            </div>
          </div>

          <!-- Barcode Strip (Mock) -->
          <div class="absolute bottom-4 left-0 right-0 h-8 bg-[url('data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAQAAAABCAYAAAD5PA/NAAAAFklEQVR42mN88f79fwYgYGRkZGQEAQA7bQbG24p2UwAAAABJRU5ErkJggg==')] bg-repeat-x opacity-50"></div>
        </div>

        <div class="text-gray-500 text-xs mt-4 absolute bottom-4">
          Live preview updates automatically based on settings.
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import {
  PrinterIcon,
  FileTextIcon,
  ZoomInIcon,
  ZoomOutIcon,
  RefreshCwIcon,
  CheckIcon
} from 'lucide-vue-next'
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from '@/components/ui/select'
import { Switch } from '@/components/ui'

definePageMeta({
  layout: 'admin',
})

const selectedPrinter = ref('zebra-zt411')
const selectedSize = ref('4x6')
const bulkPrint = ref(true)

const labelSizes = [
  { id: '4x6', label: '4" x 6" Thermal' },
  { id: 'a4', label: 'A4 Sheet' },
  { id: '2x1', label: '2" x 1" Small' },
  { id: 'custom', label: 'Custom Size' },
]

const includeOptions = ref([
  { id: 'tracking', label: 'Tracking ID', value: true },
  { id: 'weight', label: 'Package Weight', value: true },
  { id: 'destination', label: 'Destination Address', value: true },
  { id: 'customer', label: 'Customer Name', value: true },
  { id: 'handling', label: 'Handling Instructions', value: false },
])
</script>