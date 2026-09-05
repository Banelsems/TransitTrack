<template>
  <div class="h-[calc(100vh-4rem)] flex flex-col bg-[#0f172a] relative">
    <!-- Header -->
    <div class="py-8 text-center">
      <h1 class="text-3xl font-bold text-white mb-2">Create New Shipment</h1>
      <p class="text-slate-400">Initialize your freight movement with basic route details.</p>
    </div>

    <!-- Stepper -->
    <div class="max-w-4xl mx-auto w-full px-4 mb-12">
      <div class="flex items-center justify-between relative">
        <div class="absolute left-0 right-0 top-1/2 -translate-y-1/2 h-0.5 bg-[#1e293b] -z-10"></div>
        <div
          v-for="step in steps"
          :key="step.id"
          class="flex flex-col items-center gap-2 bg-[#0f172a] px-2"
        >
          <div
            class="h-8 w-8 rounded-full flex items-center justify-center text-sm font-bold border-2 transition-colors"
            :class="[
              currentStep === step.id ? 'bg-blue-600 border-blue-600 text-white' :
              currentStep > step.id ? 'bg-[#0f172a] border-blue-600 text-blue-600' :
              'bg-[#0f172a] border-slate-700 text-slate-500'
            ]"
          >
            <Check v-if="currentStep > step.id" class="h-4 w-4" />
            <span v-else>{{ step.id }}</span>
          </div>
          <span
            class="text-xs font-medium"
            :class="currentStep === step.id ? 'text-blue-500' : 'text-slate-500'"
          >
            {{ step.label }}
          </span>
        </div>
      </div>
    </div>

    <!-- Step 1: Basic Info -->
    <div v-if="currentStep === 1" class="flex-1 max-w-4xl mx-auto w-full px-4 pb-12">
      <div class="bg-[#1e293b] border border-white/5 rounded-2xl p-8">
        <div class="mb-8">
          <label class="block text-xs font-bold text-slate-500 uppercase tracking-wider mb-3">
            Transport Mode <Info class="inline h-3 w-3 ml-1" />
          </label>
          <div class="grid grid-cols-3 gap-4">
            <button
              v-for="mode in transportModes"
              :key="mode.id"
              @click="selectedMode = mode.id"
              class="relative p-6 rounded-xl border-2 transition-all flex flex-col items-center text-center gap-3 group"
              :class="selectedMode === mode.id ? 'border-blue-500 bg-blue-500/10' : 'border-white/5 bg-[#0f172a] hover:border-white/10'"
            >
              <div v-if="selectedMode === mode.id" class="absolute top-3 right-3 bg-blue-500 rounded-full p-0.5">
                <Check class="h-3 w-3 text-white" />
              </div>
              <div class="h-12 w-12 rounded-full bg-[#1e293b] flex items-center justify-center group-hover:scale-110 transition-transform" :class="selectedMode === mode.id ? 'bg-blue-500 text-white' : 'text-slate-400'">
                <component :is="mode.icon" class="h-6 w-6" />
              </div>
              <div>
                <div class="font-bold text-white mb-1">{{ mode.label }}</div>
                <div class="text-xs text-slate-500">{{ mode.desc }}</div>
              </div>
            </button>
          </div>
        </div>

        <div class="grid grid-cols-2 gap-6 mb-8">
          <div>
            <label class="block text-xs font-bold text-slate-500 uppercase tracking-wider mb-2">
              Origin City / Port <span class="text-red-500">*</span>
            </label>
            <div class="relative">
              <MapPin class="absolute left-3 top-3 h-5 w-5 text-slate-500" />
              <input type="text" value="Port of Rotterdam (NLRTM)" class="w-full bg-[#0f172a] border border-white/10 rounded-lg h-11 pl-10 pr-4 text-white focus:outline-none focus:border-blue-500" />
            </div>
          </div>
          <div>
            <label class="block text-xs font-bold text-slate-500 uppercase tracking-wider mb-2">
              Destination City / Port <span class="text-red-500">*</span>
            </label>
            <div class="relative">
              <Navigation class="absolute left-3 top-3 h-5 w-5 text-slate-500" />
              <input type="text" value="Port of Singapore (SGSIN)" class="w-full bg-[#0f172a] border border-white/10 rounded-lg h-11 pl-10 pr-4 text-white focus:outline-none focus:border-blue-500" />
            </div>
          </div>
        </div>

        <div class="mb-8">
          <label class="block text-xs font-bold text-slate-500 uppercase tracking-wider mb-2">
            Estimated Departure Date
          </label>
          <div class="grid grid-cols-2 gap-6">
            <div class="relative">
              <Calendar class="absolute left-3 top-3 h-5 w-5 text-slate-500" />
              <input type="date" class="w-full bg-[#0f172a] border border-white/10 rounded-lg h-11 pl-10 pr-4 text-white focus:outline-none focus:border-blue-500" />
            </div>
            <div class="bg-blue-500/10 border border-blue-500/20 rounded-lg p-3 flex items-start gap-3">
              <Info class="h-5 w-5 text-blue-500 shrink-0 mt-0.5" />
              <p class="text-xs text-blue-200 italic">
                Automated scheduling will suggest the best carriers based on this departure date once we move to the next steps.
              </p>
            </div>
          </div>
        </div>

        <div class="pt-6 border-t border-white/5 flex items-center justify-between">
          <button class="flex items-center gap-2 px-4 py-2 border border-white/10 rounded-lg text-sm font-medium text-slate-300 hover:text-white hover:bg-white/5 transition-colors">
            <Save class="h-4 w-4" />
            Save Draft
          </button>
          <div class="flex items-center gap-4">
            <button class="text-slate-400 hover:text-white text-sm font-medium">Cancel</button>
            <button @click="currentStep = 2" class="flex items-center gap-2 px-6 py-2.5 bg-blue-600 hover:bg-blue-500 text-white font-bold rounded-lg transition-colors shadow-lg shadow-blue-500/20">
              Next: Consignee Details
              <ArrowRight class="h-4 w-4" />
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Step 2: Consignee (Mock) -->
    <div v-if="currentStep === 2" class="flex-1 max-w-4xl mx-auto w-full px-4 pb-12 flex items-center justify-center">
      <div class="text-center">
        <h2 class="text-2xl font-bold text-white mb-4">Consignee Details</h2>
        <p class="text-slate-400 mb-8">Mock step. Click Next to see Packages.</p>
        <button @click="currentStep = 3" class="px-6 py-2.5 bg-blue-600 text-white font-bold rounded-lg">Next Step</button>
      </div>
    </div>

    <!-- Step 3: Packages -->
    <div v-if="currentStep === 3" class="flex-1 w-full px-6 pb-6 overflow-hidden flex flex-col">
      <div class="flex-1 grid grid-cols-1 lg:grid-cols-3 gap-6 min-h-0">
        <!-- Left: Inventory -->
        <div class="lg:col-span-2 flex flex-col gap-6 overflow-y-auto pr-2">
          <!-- Quick Add -->
          <div class="bg-[#1e293b] border border-white/5 rounded-2xl p-6">
            <div class="flex items-center justify-between mb-6">
              <h2 class="flex items-center gap-2 text-lg font-bold text-white">
                <div class="bg-blue-600 h-6 w-6 rounded flex items-center justify-center text-xs">
                  <Plus class="h-4 w-4" />
                </div>
                Quick Add Package
              </h2>
              <button class="flex items-center gap-2 px-3 py-1.5 bg-[#0f172a] border border-white/10 rounded-lg text-xs font-medium text-blue-400 hover:text-blue-300 transition-colors">
                <Scan class="h-4 w-4" />
                Scan Barcode
              </button>
            </div>

            <div class="grid grid-cols-1 md:grid-cols-4 gap-4 items-end">
              <div class="md:col-span-2">
                <label class="block text-[10px] font-bold text-slate-500 uppercase tracking-wider mb-2">Tracking ID</label>
                <input type="text" placeholder="e.g. PKG-10293" class="w-full bg-[#0f172a] border border-white/10 rounded-lg h-10 px-3 text-sm text-white focus:outline-none focus:border-blue-500" />
              </div>
              <div>
                <label class="block text-[10px] font-bold text-slate-500 uppercase tracking-wider mb-2">Weight (KG)</label>
                <input type="number" placeholder="0.00" class="w-full bg-[#0f172a] border border-white/10 rounded-lg h-10 px-3 text-sm text-white focus:outline-none focus:border-blue-500" />
              </div>
              <div>
                <label class="block text-[10px] font-bold text-slate-500 uppercase tracking-wider mb-2">Volume (CBM)</label>
                <input type="number" placeholder="0.000" class="w-full bg-[#0f172a] border border-white/10 rounded-lg h-10 px-3 text-sm text-white focus:outline-none focus:border-blue-500" />
              </div>
            </div>
            <button class="mt-4 w-full bg-blue-600 hover:bg-blue-500 text-white font-bold py-2.5 rounded-lg text-sm transition-colors shadow-lg shadow-blue-500/20 flex items-center justify-center gap-2">
              <Plus class="h-4 w-4" />
              Add Package
            </button>
          </div>

          <!-- Inventory List -->
          <div class="bg-[#1e293b] border border-white/5 rounded-2xl overflow-hidden flex-1 flex flex-col">
            <div class="p-4 border-b border-white/5 flex items-center justify-between bg-[#1e293b]">
              <h3 class="text-xs font-bold text-slate-500 uppercase tracking-wider">Package Inventory</h3>
              <div class="flex gap-2">
                <button class="p-1.5 hover:bg-white/5 rounded text-slate-400 hover:text-white"><Download class="h-4 w-4" /></button>
                <button class="p-1.5 hover:bg-white/5 rounded text-slate-400 hover:text-white"><Trash2 class="h-4 w-4" /></button>
              </div>
            </div>

            <div class="flex-1 overflow-auto">
              <table class="w-full text-left text-sm">
                <thead class="bg-[#0f172a] text-[10px] font-bold uppercase text-slate-500">
                  <tr>
                    <th class="px-4 py-3">No.</th>
                    <th class="px-4 py-3">Tracking ID</th>
                    <th class="px-4 py-3">Weight</th>
                    <th class="px-4 py-3">Volume</th>
                    <th class="px-4 py-3 text-right">Actions</th>
                  </tr>
                </thead>
                <tbody class="divide-y divide-white/5">
                  <tr v-for="(pkg, idx) in packages" :key="idx" class="hover:bg-white/5 transition-colors group">
                    <td class="px-4 py-3 text-slate-500">{{ String(idx + 1).padStart(2, '0') }}</td>
                    <td class="px-4 py-3 font-medium text-white">{{ pkg.id }}</td>
                    <td class="px-4 py-3 font-mono text-slate-300">{{ pkg.weight }} kg</td>
                    <td class="px-4 py-3 font-mono text-slate-300">{{ pkg.volume }} CBM</td>
                    <td class="px-4 py-3 text-right">
                      <div class="flex justify-end gap-2 opacity-0 group-hover:opacity-100 transition-opacity">
                        <button class="p-1 hover:text-blue-400 text-slate-500"><Edit2 class="h-3 w-3" /></button>
                        <button class="p-1 hover:text-red-400 text-slate-500"><Trash2 class="h-3 w-3" /></button>
                      </div>
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
        </div>

        <!-- Right: Summary -->
        <div class="flex flex-col gap-6">
          <div class="bg-[#1e293b] border border-white/5 rounded-2xl p-6">
            <h2 class="flex items-center gap-2 text-lg font-bold text-white mb-6">
              <BarChart3 class="h-5 w-5 text-blue-500" />
              Shipment Summary
            </h2>

            <div class="space-y-6">
              <div class="bg-[#0f172a] border border-white/5 rounded-xl p-4">
                <div class="flex justify-between items-start mb-1">
                  <div class="text-[10px] font-bold text-slate-500 uppercase tracking-wider">Total Packages</div>
                  <span class="bg-blue-500/20 text-blue-400 text-[10px] font-bold px-1.5 py-0.5 rounded">VERIFIED</span>
                </div>
                <div class="text-3xl font-bold text-white">03</div>
              </div>

              <div class="bg-[#0f172a] border border-white/5 rounded-xl p-4">
                <div class="flex justify-between items-start mb-2">
                  <div class="text-[10px] font-bold text-slate-500 uppercase tracking-wider">Total Weight</div>
                  <div class="text-[10px] text-slate-500">Limit: 2000 kg</div>
                </div>
                <div class="text-3xl font-bold text-white mb-2">245.75 <span class="text-lg font-normal text-slate-500">kg</span></div>
                <div class="h-1.5 bg-[#1e293b] rounded-full overflow-hidden">
                  <div class="h-full bg-blue-500 w-[12%]" ></div>
                </div>
              </div>

              <div class="bg-[#0f172a] border border-white/5 rounded-xl p-4">
                <div class="flex justify-between items-start mb-2">
                  <div class="text-[10px] font-bold text-slate-500 uppercase tracking-wider">Total Volume</div>
                  <div class="text-[10px] text-slate-500">Limit: 5.0 CBM</div>
                </div>
                <div class="text-3xl font-bold text-white mb-2">0.795 <span class="text-lg font-normal text-slate-500">CBM</span></div>
                <div class="h-1.5 bg-[#1e293b] rounded-full overflow-hidden">
                  <div class="h-full bg-blue-500 w-[16%]" ></div>
                </div>
              </div>

              <div class="border-t border-white/5 pt-4 space-y-3">
                <div class="flex justify-between text-sm">
                  <span class="text-slate-400">Service Class</span>
                  <span class="text-blue-400 font-medium">Standard Air Freight</span>
                </div>
                <div class="flex justify-between text-sm">
                  <span class="text-slate-400">Estimated Transit</span>
                  <span class="text-white font-bold">3-5 Business Days</span>
                </div>
              </div>
            </div>
          </div>

          <div class="bg-blue-900/20 border border-blue-500/20 rounded-2xl p-4 flex gap-3">
            <Info class="h-5 w-5 text-blue-500 shrink-0" />
            <div>
              <div class="text-sm font-bold text-blue-400 mb-1">Bulk Entry Mode</div>
              <p class="text-xs text-blue-200/70 leading-relaxed">
                Press <kbd class="bg-[#0f172a] px-1 rounded border border-white/10 text-white font-mono text-[10px]">ENTER</kbd> after each entry to quickly add the next package.
              </p>
            </div>
          </div>
        </div>
      </div>

      <!-- Step 3 Footer -->
      <div class="mt-6 pt-6 border-t border-white/5 flex items-center justify-between">
        <button @click="currentStep = 2" class="flex items-center gap-2 px-4 py-2 border border-white/10 rounded-lg text-sm font-medium text-slate-300 hover:text-white hover:bg-white/5 transition-colors">
          <ArrowLeft class="h-4 w-4" />
          Back to Destination
        </button>
        <div class="flex items-center gap-4">
          <button class="text-slate-400 hover:text-white text-sm font-medium px-4 py-2 border border-white/10 rounded-lg hover:bg-white/5">Save as Draft</button>
          <button @click="currentStep = 4" class="flex items-center gap-2 px-6 py-2.5 bg-blue-600 hover:bg-blue-500 text-white font-bold rounded-lg transition-colors shadow-lg shadow-blue-500/20">
            Next: Review Shipment
            <ArrowRight class="h-4 w-4" />
          </button>
        </div>
      </div>
    </div>

    <!-- Step 4: Review Shipment -->
    <div v-if="currentStep === 4" class="flex-1 w-full max-w-6xl mx-auto px-6 pb-6 overflow-hidden flex flex-col">
      <div class="bg-[#1e293b] border border-white/5 rounded-2xl p-8 flex-1 flex flex-col gap-8 relative overflow-hidden">

        <!-- Main Content Grid -->
        <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
          <div class="lg:col-span-2 space-y-8">
            <h2 class="text-2xl font-bold text-white">Review Shipment</h2>
            <p class="text-slate-400 -mt-6">Please verify all logistics and cargo details before confirmation.</p>

            <!-- Logistics & Route -->
            <div>
              <h3 class="flex items-center gap-2 text-lg font-bold text-blue-400 mb-4">
                <MapPin class="h-5 w-5" />
                Logistics & Route
              </h3>
              <div class="bg-[#0f172a] rounded-xl p-6 border border-white/5 flex justify-between items-center">
                <div>
                  <div class="text-[10px] text-slate-500 font-bold uppercase tracking-wider mb-1">Origin</div>
                  <div class="text-lg font-bold text-white">Shanghai Port (CNSHA)</div>
                  <div class="text-sm text-slate-400">Yangshan Deep Water Port, Shanghai, China</div>
                  <div class="text-xs text-slate-500 mt-1">Departure: Oct 24, 2023</div>
                </div>
                <div class="flex-1 mx-8 border-t-2 border-dashed border-slate-700 relative">
                  <div class="absolute -top-3 left-1/2 -translate-x-1/2 bg-[#0f172a] px-2 text-slate-500 text-xs">
                    14 Days Transit
                  </div>
                  <Plane class="absolute -top-3 right-0 h-5 w-5 text-blue-500" />
                </div>
                <div class="text-right">
                  <div class="text-[10px] text-slate-500 font-bold uppercase tracking-wider mb-1">Destination</div>
                  <div class="text-lg font-bold text-white">Los Angeles (USLAX)</div>
                  <div class="text-sm text-slate-400">Port of Los Angeles, California, USA</div>
                  <div class="text-xs text-slate-500 mt-1">Arrival: Nov 07, 2023</div>
                </div>
              </div>
            </div>

            <!-- Cargo & Inventory Details -->
            <div>
              <h3 class="flex items-center gap-2 text-lg font-bold text-blue-400 mb-4">
                <Package class="h-5 w-5" />
                Cargo & Inventory Details
              </h3>
              <div class="bg-[#0f172a] rounded-xl overflow-hidden border border-white/5">
                <table class="w-full text-sm">
                  <thead class="bg-[#1e293b] text-xs font-bold text-slate-500 uppercase">
                    <tr>
                      <th class="px-6 py-3 text-left">Item Description</th>
                      <th class="px-6 py-3 text-center">Total</th>
                      <th class="px-6 py-3 text-right">Value</th>
                      <th class="px-6 py-3 text-right">Weight</th>
                    </tr>
                  </thead>
                  <tbody class="divide-y divide-white/5 text-slate-300">
                    <tr>
                      <td class="px-6 py-4">Industrial Electronics Components A1</td>
                      <td class="px-6 py-4 text-center">15</td>
                      <td class="px-6 py-4 text-right">$4,250.00</td>
                      <td class="px-6 py-4 text-right">45.50 kg</td>
                    </tr>
                    <tr>
                      <td class="px-6 py-4">Precision Control Units</td>
                      <td class="px-6 py-4 text-center">08</td>
                      <td class="px-6 py-4 text-right">$850.00</td>
                      <td class="px-6 py-4 text-right">12.25 kg</td>
                    </tr>
                    <tr class="bg-blue-500/5 font-bold text-white">
                      <td class="px-6 py-4">Totals</td>
                      <td class="px-6 py-4 text-center">23 Units</td>
                      <td class="px-6 py-4 text-right">$5,100.00 USD</td>
                      <td class="px-6 py-4 text-right">57.75 KG</td>
                    </tr>
                  </tbody>
                </table>
              </div>
            </div>
          </div>

          <!-- Right Sidebar -->
          <div class="space-y-6">
            <!-- Carrier & Billing -->
            <div>
              <h3 class="flex items-center gap-2 text-lg font-bold text-blue-400 mb-4">
                <CreditCard class="h-5 w-5" />
                Carrier & Billing
              </h3>
              <div class="bg-[#0f172a] rounded-xl p-6 border border-white/5 space-y-4">
                <div class="flex items-center gap-4 mb-4">
                  <div class="h-10 w-10 bg-white rounded-lg flex items-center justify-center">
                    <!-- Maersk Logo Mock -->
                    <span class="text-blue-900 font-black text-xs">MAERSK</span>
                  </div>
                  <div>
                    <div class="font-bold text-white">Maersk Line</div>
                    <div class="text-xs text-slate-500">Standard Ocean Freight</div>
                  </div>
                </div>

                <div class="space-y-2 text-sm border-t border-white/5 pt-4">
                  <div class="flex justify-between">
                    <span class="text-slate-400">Freight Charges</span>
                    <span class="text-white font-mono">$1,250.00</span>
                  </div>
                  <div class="flex justify-between">
                    <span class="text-slate-400">Fuel Surcharge</span>
                    <span class="text-white font-mono">$150.00</span>
                  </div>
                  <div class="flex justify-between">
                    <span class="text-slate-400">Documentation Fee</span>
                    <span class="text-white font-mono">$50.00</span>
                  </div>
                  <div class="flex justify-between pt-2 border-t border-white/5 font-bold text-lg">
                    <span class="text-blue-400">Total Estimated</span>
                    <span class="text-blue-400">$1,450.00</span>
                  </div>
                </div>

                <div class="mt-4 bg-[#1e293b] rounded-lg p-3 flex items-center gap-3">
                  <FileText class="h-4 w-4 text-slate-400" />
                  <span class="text-xs text-slate-300">Invoice Number: INV-2023-001</span>
                </div>
              </div>
            </div>

            <!-- Confirmation Action -->
            <div class="pt-4">
              <label class="flex items-start gap-3 mb-6 cursor-pointer group">
                <div class="mt-0.5 h-4 w-4 border border-slate-600 rounded bg-[#0f172a] group-hover:border-blue-500 transition-colors flex items-center justify-center">
                  <Check class="h-3 w-3 text-blue-500 opacity-0 group-hover:opacity-100" />
                </div>
                <span class="text-xs text-slate-400 leading-relaxed">
                  I certify that all shipment data is accurate and compliant with international shipping regulations.
                </span>
              </label>

              <button @click="dispatchShipment" class="w-full bg-blue-600 hover:bg-blue-500 text-white font-bold py-3.5 rounded-xl transition-all shadow-lg shadow-blue-500/20 flex items-center justify-center gap-2 group">
                Confirm & Dispatch Shipment
                <ArrowRight class="h-4 w-4 group-hover:translate-x-1 transition-transform" />
              </button>

              <div class="flex justify-between mt-4 text-sm font-medium">
                <button @click="currentStep = 3" class="text-slate-500 hover:text-white flex items-center gap-1">
                  <Edit2 class="h-3 w-3" /> Edit Details
                </button>
                <button class="text-red-500 hover:text-red-400">Cancel</button>
              </div>
            </div>
          </div>
        </div>

        <!-- Success Modal Overlay -->
        <Transition
          enter-active-class="transition duration-300 ease-out"
          enter-from-class="opacity-0 scale-95"
          enter-to-class="opacity-100 scale-100"
          leave-active-class="transition duration-200 ease-in"
          leave-from-class="opacity-100 scale-100"
          leave-to-class="opacity-0 scale-95"
        >
          <div v-if="showSuccessModal" class="absolute inset-0 z-50 bg-[#0f172a]/80 backdrop-blur-sm flex items-center justify-center">
            <div class="bg-[#1e293b] border border-white/10 rounded-2xl p-8 max-w-md w-full text-center shadow-2xl relative">
              <!-- Glow effect -->
              <div class="absolute -top-20 left-1/2 -translate-x-1/2 w-40 h-40 bg-green-500/20 blur-[50px] rounded-full pointer-events-none"></div>

              <div class="h-16 w-16 bg-green-500 rounded-full flex items-center justify-center mx-auto mb-6 shadow-lg shadow-green-500/30">
                <Check class="h-8 w-8 text-white" />
              </div>

              <h2 class="text-2xl font-bold text-white mb-2">Shipment Dispatched!</h2>
              <p class="text-sm text-slate-400 mb-8 leading-relaxed">
                Shipment <span class="text-white font-medium">#TT-98234-SH</span> has been successfully queued for pickup and transmission to carrier.
              </p>

              <div class="bg-[#0f172a] rounded-lg p-1 border border-white/5 mb-8 flex items-center">
                <div class="px-3 text-[10px] font-bold text-slate-500 uppercase tracking-wider">Tracking Number</div>
                <div class="flex-1 relative h-8 overflow-hidden rounded bg-[#1e293b]">
                   <!-- Barcode Mock -->
                   <div class="absolute inset-0 bg-[url('data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAQAAAABCAYAAAD5PA/NAAAAFklEQVR42mN88f79fwYgYGRkZGQEAQA7bQbG24p2UwAAAABJRU5ErkJggg==')] bg-repeat-x opacity-50 mix-blend-overlay"></div>
                   <div class="absolute inset-0 flex items-center justify-center font-mono text-sm text-blue-400 font-bold tracking-widest z-10">MSK-7729-001X</div>
                </div>
                <button class="px-3 text-slate-400 hover:text-white"><Copy class="h-4 w-4" /></button>
              </div>

              <div class="grid grid-cols-2 gap-3 mb-6">
                <button class="flex items-center justify-center gap-2 py-3 rounded-xl bg-[#0f172a] border border-white/10 text-white font-medium hover:bg-white/5 transition-colors">
                  <Printer class="h-4 w-4" /> Labels
                </button>
                <button @click="navigateToTracking" class="flex items-center justify-center gap-2 py-3 rounded-xl bg-blue-600 text-white font-bold hover:bg-blue-500 transition-colors shadow-lg shadow-blue-500/20">
                  <RefreshCw class="h-4 w-4" /> Track Now
                </button>
              </div>

              <button @click="navigateToDashboard" class="text-sm text-slate-500 hover:text-white transition-colors">
                Return to Dashboard
              </button>

              <div class="mt-8 pt-4 border-t border-white/5 text-[10px] text-slate-600">
                A confirmation email has been sent to the operations team and the carrier.
              </div>
            </div>
          </div>
        </Transition>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import {
  Check,
  Ship,
  Plane,
  Truck,
  Info,
  MapPin,
  Navigation,
  Calendar,
  Save,
  ArrowRight,
  ArrowLeft,
  Plus,
  Scan,
  Download,
  Trash2,
  Edit2,
  BarChart3,
  Package,
  CreditCard,
  FileText,
  Printer,
  RefreshCw,
  Copy
} from 'lucide-vue-next'

definePageMeta({
  layout: 'admin'
})

const router = useRouter()
const currentStep = ref(1)
const selectedMode = ref('sea')
const showSuccessModal = ref(false)

const steps = [
  { id: 1, label: 'Basic Info' },
  { id: 2, label: 'Consignee' },
  { id: 3, label: 'Packages' },
  { id: 4, label: 'Summary' },
]

const transportModes = [
  { id: 'sea', label: 'Sea Freight', desc: 'Standard & LCL shipping via ocean', icon: Ship },
  { id: 'air', label: 'Air Freight', desc: 'Express delivery via air carriers', icon: Plane },
  { id: 'road', label: 'Road/Rail', desc: 'Domestic trucking & rail logistics', icon: Truck },
]

const packages = [
  { id: 'TRK-8821049', weight: '45.50', volume: '0.125' },
  { id: 'TRK-8821050', weight: '112.25', volume: '0.450' },
  { id: 'TRK-8821051', weight: '88.00', volume: '0.220' },
]

function dispatchShipment() {
  // Simulate API call
  setTimeout(() => {
    showSuccessModal.value = true
  }, 500)
}

function navigateToDashboard() {
  router.push('/admin')
}

function navigateToTracking() {
  router.push('/track?id=MSK-7729-001X')
}
</script>