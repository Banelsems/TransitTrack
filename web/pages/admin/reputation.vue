<script setup lang="ts">
import {
  Star,
  MessageSquare,
  ClipboardList,
  Eye,
  Search,
  Clock,
  Archive,
  AlertTriangle,
  CheckCircle,
  MoreVertical,
  Reply,
  Edit,
  MessageCircle,
  Filter
} from 'lucide-vue-next'

definePageMeta({
  layout: 'admin'
})

const stats = [
  { label: 'AVERAGE RATING', value: '4.8', sub: '/5.0', footer: '+0.2 this month', icon: Star, color: 'text-blue-500', bg: 'bg-blue-500/10' },
  { label: 'TOTAL REVIEWS', value: '1,240', sub: '', footer: '85% Approval rate', icon: MessageSquare, color: 'text-blue-500', bg: 'bg-blue-500/10' },
  { label: 'PENDING APPROVAL', value: '12', sub: '', footer: 'Action required today', icon: ClipboardList, color: 'text-amber-500', bg: 'bg-amber-500/10' },
  { label: 'PUBLIC VISIBILITY', value: '92%', sub: '', footer: 'Growth of 5% vs LY', icon: Eye, color: 'text-emerald-500', bg: 'bg-emerald-500/10' },
]

const reviews = [
  {
    id: 1,
    client: 'Global Logistics Co.',
    initials: 'GL',
    avatarColor: 'bg-blue-900 text-white',
    time: '2 hours ago',
    rating: 5,
    content: "Exceptional visibility on our last ocean freight shipment. The real-time tracking dashboard was incredibly accurate, and our customer was able to prepare their warehouse exactly on time. Best logistics tech we've used this year.",
    trackingId: '#TT-9921-XF',
    status: 'PENDING',
    statusColor: 'text-amber-500 bg-amber-500/10',
    reply: null
  },
  {
    id: 2,
    client: 'Swift Air Cargo',
    initials: 'SA',
    avatarColor: 'bg-slate-800 text-blue-400',
    time: 'Yesterday',
    rating: 4,
    content: "The automated notification system saved us hours of manual emailing. There was a slight delay in the API update for one of the transshipment points, but overall a solid 4.5 star experience.",
    trackingId: '#TT-8842-LQ',
    status: 'APPROVED',
    statusColor: 'text-emerald-500 bg-emerald-500/10',
    reply: "Thank you for the feedback, Swift Air. We are currently patching the API latency issue for the Southeast Asia route."
  },
  {
    id: 3,
    client: 'Northern Maritime',
    initials: 'NM',
    avatarColor: 'bg-slate-800 text-blue-400',
    time: '3 days ago',
    rating: 2,
    content: "Difficulty getting in touch with the local agent at the port. The platform showed the ship docked but no one was answering the logistics hotline.",
    trackingId: '#TT-7710-BB',
    status: 'PENDING',
    statusColor: 'text-amber-500 bg-amber-500/10',
    reply: null
  }
]

const filters = [
  { label: 'Pending Approval', count: 12, icon: Clock, active: true },
  { label: 'Top Rated', count: null, icon: Star, active: false },
  { label: 'Recent', count: null, icon: MessageSquare, active: false },
  { label: 'Critical/Low', count: null, icon: AlertTriangle, active: false },
  { label: 'Archived', count: null, icon: Archive, active: false },
]
</script>

<template>
  <div class="space-y-6">
    <div class="flex items-center justify-between">
      <div>
        <h2 class="text-2xl font-bold tracking-tight">Reputation Management</h2>
        <p class="text-muted-foreground">Monitor and moderate customer feedback for your logistics services.</p>
      </div>
      <Button variant="outline" class="gap-2 bg-blue-500 text-white hover:bg-blue-600 border-none">
        <ArrowDownToLine class="h-4 w-4" /> Export Report
      </Button>
    </div>

    <div class="grid gap-4 md:grid-cols-2 lg:grid-cols-4">
      <Card v-for="stat in stats" :key="stat.label">
        <CardHeader class="flex flex-row items-center justify-between space-y-0 pb-2">
          <CardTitle class="text-xs font-medium text-muted-foreground tracking-wider uppercase">
            {{ stat.label }}
          </CardTitle>
          <div :class="['p-1.5 rounded', stat.bg]">
            <component :is="stat.icon" :class="['h-4 w-4', stat.color]" />
          </div>
        </CardHeader>
        <CardContent>
          <div class="flex items-baseline gap-1">
            <div class="text-2xl font-bold">{{ stat.value }}</div>
            <div class="text-sm text-muted-foreground">{{ stat.sub }}</div>
          </div>
          <p class="text-xs font-medium mt-1" :class="stat.color">{{ stat.footer }}</p>
        </CardContent>
      </Card>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-4 gap-6">
      <!-- Sidebar Filters -->
      <div class="lg:col-span-1 space-y-6">
        <Card>
          <CardContent class="p-4 space-y-6">
            <div>
              <h3 class="text-xs font-bold text-muted-foreground mb-4 tracking-wider uppercase">Filter By</h3>
              <nav class="space-y-1">
                <button
                  v-for="filter in filters"
                  :key="filter.label"
                  :class="[
                    'w-full flex items-center justify-between px-3 py-2 text-sm font-medium rounded-md transition-colors',
                    filter.active ? 'bg-blue-500 text-white' : 'text-muted-foreground hover:bg-muted hover:text-foreground'
                  ]"
                >
                  <div class="flex items-center gap-3">
                    <component :is="filter.icon" class="h-4 w-4" />
                    {{ filter.label }}
                  </div>
                  <Badge v-if="filter.count" variant="secondary" class="bg-white/20 text-white hover:bg-white/30">
                    {{ filter.count }}
                  </Badge>
                </button>
              </nav>
            </div>

            <div>
              <h3 class="text-xs font-bold text-muted-foreground mb-4 tracking-wider uppercase">Search</h3>
              <div class="relative">
                <Search class="absolute left-2.5 top-2.5 h-4 w-4 text-muted-foreground" />
                <Input type="search" placeholder="Tracking ID or Client..." class="pl-9 bg-background/50" />
              </div>
            </div>
          </CardContent>
        </Card>
      </div>

      <!-- Reviews List -->
      <div class="lg:col-span-3 space-y-4">
        <Card v-for="review in reviews" :key="review.id" class="border-l-4" :class="review.status === 'PENDING' ? 'border-l-amber-500' : 'border-l-transparent'">
          <CardContent class="p-6 space-y-4">
            <div class="flex items-start justify-between">
              <div class="flex gap-4">
                <div :class="['h-10 w-10 rounded-full flex items-center justify-center font-bold text-sm', review.avatarColor]">
                  {{ review.initials }}
                </div>
                <div>
                  <h4 class="font-bold text-foreground">{{ review.client }}</h4>
                  <div class="flex items-center gap-2 mt-1">
                    <div class="flex">
                      <Star
                        v-for="i in 5"
                        :key="i"
                        class="h-3 w-3"
                        :class="i <= review.rating ? 'fill-blue-500 text-blue-500' : 'text-muted'"
                      />
                    </div>
                    <span class="text-xs text-muted-foreground">{{ review.time }}</span>
                  </div>
                </div>
              </div>
              <div class="flex items-center gap-3">
                <span class="text-xs font-bold text-blue-500">{{ review.trackingId }}</span>
                <Badge variant="outline" :class="['border-0 font-bold', review.statusColor]">
                  {{ review.status }}
                </Badge>
              </div>
            </div>

            <p class="text-sm text-muted-foreground leading-relaxed">
              "{{ review.content }}"
            </p>

            <div v-if="review.reply" class="bg-muted/50 p-4 rounded-lg border-l-2 border-blue-500">
              <div class="text-xs font-bold text-blue-500 mb-1">YOUR REPLY</div>
              <p class="text-sm text-muted-foreground italic">"{{ review.reply }}"</p>
            </div>

            <div class="flex items-center gap-3 pt-2">
              <template v-if="review.status === 'PENDING'">
                <Button size="sm" class="bg-blue-500 hover:bg-blue-600 text-white gap-2">
                  <CheckCircle class="h-4 w-4" /> Approve for Public Portal
                </Button>
              </template>

              <Button v-if="review.reply" variant="outline" size="sm" class="gap-2">
                <Edit class="h-4 w-4" /> Edit Response
              </Button>
              <Button v-else variant="outline" size="sm" class="gap-2">
                <Reply class="h-4 w-4" /> Reply
              </Button>

              <Button v-if="review.status === 'PENDING'" variant="outline" size="sm" class="gap-2 border-blue-500 text-blue-500 hover:bg-blue-50">
                <MessageCircle class="h-4 w-4" /> Contact Client
              </Button>

              <div class="ml-auto">
                 <Button variant="ghost" size="sm" class="text-muted-foreground hover:text-foreground gap-2">
                  <Archive class="h-4 w-4" /> Archive
                </Button>
              </div>
            </div>
          </CardContent>
        </Card>

        <!-- Pagination -->
        <div class="flex items-center justify-between pt-4">
          <p class="text-sm text-muted-foreground">Showing 1 to 3 of 12 pending reviews</p>
          <div class="flex items-center gap-2">
            <Button variant="outline" size="icon" class="h-8 w-8" disabled>
              <span class="sr-only">Previous</span>
              &lt;
            </Button>
            <Button variant="default" size="icon" class="h-8 w-8 bg-blue-500 hover:bg-blue-600 text-white">1</Button>
            <Button variant="outline" size="icon" class="h-8 w-8">2</Button>
            <Button variant="outline" size="icon" class="h-8 w-8">3</Button>
            <Button variant="outline" size="icon" class="h-8 w-8">
              <span class="sr-only">Next</span>
              &gt;
            </Button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>
