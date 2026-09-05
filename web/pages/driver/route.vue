<script setup lang="ts">
import {
  Truck,
  History,
  BarChart2,
  Settings,
  MapPin,
  Phone,
  Navigation,
  CheckCircle,
  Clock,
  Map as MapIcon,
  ChevronRight,
  User,
  LogOut
} from 'lucide-vue-next'

definePageMeta({
  layout: 'default'
})

const currentProgress = 58
const deliveredPackages = 14
const totalPackages = 24
const estCompletion = '4:30 PM'

const stops = [
  {
    id: 15,
    name: 'Global Logistics Hub',
    address: '456 Industrial Blvd, Suite 200, North Port',
    status: 'In Progress',
    isNext: true,
    location: { lat: 41.8781, lng: -87.6298 } // Chicago coordinates
  },
  {
    id: 16,
    name: 'Sarah J. Jenkins',
    address: '122 Oak Street, Apartment 4B, Residential Area',
    status: 'Pending',
    isNext: false,
    location: { lat: 41.88, lng: -87.63 }
  },
  {
    id: 17,
    name: 'Apex Hardware Store',
    address: '890 Market Square, Commercial District',
    status: 'Pending',
    isNext: false,
    location: { lat: 41.89, lng: -87.64 }
  }
]
</script>

<template>
  <div class="min-h-screen bg-zinc-950 text-white font-sans selection:bg-blue-500/30">
    <div class="flex min-h-screen">
      <!-- Sidebar -->
      <aside class="w-64 border-r border-zinc-800 bg-zinc-900/50 hidden md:flex flex-col">
        <div class="h-16 flex items-center px-6 border-b border-zinc-800">
          <div class="flex items-center gap-2 font-bold text-lg tracking-tight">
            <div class="p-1.5 bg-blue-600 rounded">
              <Truck class="h-4 w-4 text-white" />
            </div>
            TransitTrack
          </div>
        </div>

        <nav class="flex-1 p-4 space-y-1">
          <Button variant="secondary" class="w-full justify-start gap-3 bg-blue-600/10 text-blue-500 hover:bg-blue-600/20 font-medium">
            <MapIcon class="h-4 w-4" /> Manifest
          </Button>
          <Button variant="ghost" class="w-full justify-start gap-3 text-zinc-400 hover:text-white hover:bg-zinc-800">
            <History class="h-4 w-4" /> History
          </Button>
          <Button variant="ghost" class="w-full justify-start gap-3 text-zinc-400 hover:text-white hover:bg-zinc-800">
            <BarChart2 class="h-4 w-4" /> Performance
          </Button>
          <Button variant="ghost" class="w-full justify-start gap-3 text-zinc-400 hover:text-white hover:bg-zinc-800">
            <Settings class="h-4 w-4" /> Settings
          </Button>
        </nav>

        <div class="p-4 border-t border-zinc-800">
          <div class="flex items-center gap-3 p-2 rounded-lg bg-zinc-800/50 border border-zinc-700/50">
            <div class="h-8 w-8 rounded-full bg-zinc-700 flex items-center justify-center">
              <User class="h-4 w-4 text-zinc-400" />
            </div>
            <div class="flex-1 min-w-0">
              <div class="text-sm font-medium truncate">Alex Rivera</div>
              <div class="text-xs text-zinc-500 truncate">Fleet Driver #402</div>
            </div>
            <Button variant="ghost" size="icon" class="h-8 w-8 text-zinc-400 hover:text-white">
              <LogOut class="h-4 w-4" />
            </Button>
          </div>
        </div>
      </aside>

      <!-- Main Content -->
      <main class="flex-1 flex flex-col">
        <!-- Header -->
        <header class="h-16 border-b border-zinc-800 flex items-center justify-between px-6 bg-zinc-900/50 backdrop-blur md:hidden">
          <div class="flex items-center gap-2 font-bold">
            <Truck class="h-5 w-5 text-blue-500" />
            TransitTrack
          </div>
          <Button variant="ghost" size="icon">
            <Menu class="h-5 w-5" />
          </Button>
        </header>

        <div class="flex-1 p-6 lg:p-8 overflow-auto">
          <div class="max-w-5xl mx-auto space-y-8">
            <div>
              <h1 class="text-3xl font-bold tracking-tight">Today's Route</h1>
              <p class="text-zinc-400 mt-1">Monday, Oct 23 • District 7-North</p>
            </div>

            <!-- Progress Card -->
            <Card class="bg-zinc-900 border-zinc-800">
              <CardContent class="p-6 space-y-6">
                <div class="flex items-center justify-between">
                  <span class="text-xs font-bold text-zinc-500 tracking-wider uppercase">Current Progress</span>
                  <span class="text-xl font-bold text-blue-500">{{ currentProgress }}%</span>
                </div>

                <div class="space-y-2">
                  <div class="flex items-end justify-between">
                    <div class="flex items-baseline gap-2">
                      <span class="text-3xl font-bold text-white">{{ deliveredPackages }} / {{ totalPackages }}</span>
                      <span class="text-sm text-zinc-500">Packages Delivered</span>
                    </div>
                    <span class="text-xs text-zinc-500 font-medium">Est. completion: {{ estCompletion }}</span>
                  </div>
                  <div class="h-2 w-full bg-zinc-800 rounded-full overflow-hidden">
                    <div class="h-full bg-blue-500 rounded-full transition-all duration-500" :style="{ width: `${currentProgress}%` }"></div>
                  </div>
                </div>
              </CardContent>
            </Card>

            <!-- Stops List -->
            <div class="space-y-6">
              <div class="flex items-center justify-between">
                <div class="flex items-center gap-2">
                  <MapPin class="h-5 w-5 text-blue-500" />
                  <h2 class="text-lg font-bold">Upcoming Stops</h2>
                </div>
                <button class="text-xs font-bold text-zinc-500 hover:text-white transition-colors">Sort by Priority</button>
              </div>

              <div class="space-y-4">
                <div v-for="stop in stops" :key="stop.id" class="relative">
                  <!-- Connector Line -->
                  <div v-if="!stop.isNext" class="absolute left-6 -top-6 bottom-6 w-px bg-zinc-800 -z-10"></div>

                  <Card
                    class="border-zinc-800 transition-all duration-200"
                    :class="[
                      stop.isNext ? 'bg-zinc-900 ring-1 ring-blue-500/50 shadow-lg shadow-blue-500/5' : 'bg-zinc-900/50 hover:bg-zinc-900'
                    ]"
                  >
                    <CardContent class="p-0">
                      <div class="p-5 flex gap-4">
                        <!-- Status Indicator -->
                        <div class="flex flex-col items-center gap-2 pt-1">
                          <div
                            class="h-3 w-3 rounded-full ring-4"
                            :class="stop.isNext ? 'bg-blue-500 ring-blue-500/20' : 'bg-zinc-700 ring-zinc-800'"
                          ></div>
                        </div>

                        <div class="flex-1 space-y-1">
                          <div class="flex items-start justify-between">
                            <div>
                              <div v-if="stop.isNext" class="inline-flex items-center gap-1.5 px-2 py-0.5 rounded text-[10px] font-bold bg-blue-500/10 text-blue-500 mb-2">
                                NEXT STOP
                              </div>
                              <div class="text-xs text-zinc-500 font-medium mb-0.5">Stop #{{ stop.id }}</div>
                              <h3 class="font-bold text-lg text-white">{{ stop.name }}</h3>
                              <div class="flex items-center gap-1.5 text-sm text-zinc-400 mt-1">
                                <MapPin class="h-3.5 w-3.5" />
                                {{ stop.address }}
                              </div>
                            </div>
                            <Badge
                              variant="outline"
                              class="font-bold border-0"
                              :class="stop.isNext ? 'bg-blue-500 text-white' : 'bg-zinc-800 text-zinc-400'"
                            >
                              {{ stop.status }}
                            </Badge>
                          </div>
                        </div>
                      </div>

                      <!-- Actions Footer for Next Stop -->
                      <div v-if="stop.isNext" class="px-5 pb-5 pt-0 flex gap-3">
                        <Button class="flex-1 bg-blue-600 hover:bg-blue-500 text-white gap-2 h-12 text-base">
                          <Navigation class="h-5 w-5" /> Open in Maps
                        </Button>
                        <Button variant="secondary" size="icon" class="h-12 w-12 bg-zinc-800 hover:bg-zinc-700 text-zinc-300">
                          <Phone class="h-5 w-5" />
                        </Button>
                      </div>

                      <!-- Simple Footer for Other Stops -->
                      <div v-else class="px-5 pb-5 pt-0">
                         <Button variant="outline" class="w-full border-zinc-700 hover:bg-zinc-800 text-zinc-400 gap-2 h-10">
                          <MapIcon class="h-4 w-4" /> Preview Location
                        </Button>
                      </div>
                    </CardContent>
                  </Card>
                </div>
              </div>

              <!-- Map Preview -->
              <div class="relative h-48 rounded-xl overflow-hidden border border-zinc-800 group cursor-pointer">
                <!-- Placeholder Map Image -->
                <div class="absolute inset-0 bg-zinc-800">
                  <div class="w-full h-full opacity-50 bg-[url('https://api.mapbox.com/styles/v1/mapbox/dark-v10/static/-87.6298,41.8781,13,0/800x400?access_token=pk.eyJ1IjoiYmFuZWxzZW1zIiwiYSI6ImNrbjZ5b3Z5bzAxbjIydm81b3Z5b3Z5bzAifQ.1')] bg-cover bg-center"></div>
                </div>

                <!-- Overlay Gradient -->
                <div class="absolute inset-0 bg-gradient-to-t from-zinc-950 via-zinc-950/50 to-transparent"></div>

                <div class="absolute bottom-0 left-0 right-0 p-4 flex items-end justify-between">
                  <div>
                    <div class="text-[10px] font-bold text-zinc-400 uppercase tracking-wider mb-1">Next Destination</div>
                    <div class="text-lg font-bold text-white flex items-center gap-2">
                      2.4 miles away
                      <span class="text-zinc-500 text-sm font-normal">(8 mins)</span>
                    </div>
                  </div>
                  <div class="flex items-center gap-2 px-3 py-1.5 rounded-full bg-zinc-900/80 backdrop-blur border border-zinc-800 text-xs font-medium text-zinc-300">
                    <div class="flex -space-x-1.5">
                      <div class="h-5 w-5 rounded-full bg-blue-500 border-2 border-zinc-900"></div>
                      <div class="h-5 w-5 rounded-full bg-indigo-500 border-2 border-zinc-900"></div>
                    </div>
                    2 Drivers Nearby
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </main>
    </div>
  </div>
</template>
