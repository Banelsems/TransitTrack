<script setup lang="ts">
import { Bell } from 'lucide-vue-next'
import { onClickOutside } from '@vueuse/core'

const { notifications, unreadCount, markAsRead, initialize } = useNotifications()

const slug = useTenantSlug()
const tokenState = useState<string | null>('admin_token', () => null)

const isOpen = ref(false)
const dropdownRef = ref<HTMLElement | null>(null)

onClickOutside(dropdownRef, () => {
  isOpen.value = false
})

onMounted(() => {
  if (!slug) return
  const userId = tokenState.value ? 'admin' : 'public'
  initialize(slug, userId)
})

const toggleOpen = () => {
  isOpen.value = !isOpen.value
}

const handleRead = (id: string) => {
  if (!slug) return
  markAsRead(slug, id)
}
</script>

<template>
  <div class="relative" ref="dropdownRef">
    <button @click="toggleOpen" class="relative p-2 rounded-full hover:bg-muted transition-colors">
      <Bell class="w-5 h-5 text-text-secondary" />
      <span v-if="unreadCount > 0" class="absolute -top-0.5 -right-0.5 inline-flex items-center justify-center min-w-[18px] h-[18px] px-1 text-[10px] font-bold leading-none text-white bg-destructive rounded-full">
        {{ unreadCount }}
      </span>
    </button>

    <Transition
      enter-active-class="transition-all duration-150 ease-out"
      enter-from-class="opacity-0 scale-95"
      enter-to-class="opacity-100 scale-100"
      leave-active-class="transition-all duration-100 ease-in"
      leave-from-class="opacity-100 scale-100"
      leave-to-class="opacity-0 scale-95"
    >
      <div v-if="isOpen" class="absolute right-0 w-[min(320px,calc(100vw-2rem))] mt-2 origin-top-right bg-popover border border-border divide-y divide-border rounded-lg shadow-lg outline-none z-50">
        <div class="px-4 py-3">
          <p class="text-sm font-medium text-foreground">Notifications</p>
        </div>
        <div class="max-h-80 overflow-y-auto">
          <div v-if="notifications.length === 0" class="p-4 text-sm text-muted-foreground text-center">
            Aucune notification
          </div>
          <div 
            v-for="notif in notifications" 
            :key="notif.id"
            class="px-4 py-3 hover:bg-muted/50 cursor-pointer transition-colors"
            :class="{ 'bg-primary/5': !notif.read }"
            @click="handleRead(notif.id)"
          >
            <div class="flex justify-between items-start gap-2">
              <p class="text-sm font-semibold text-foreground">{{ notif.title }}</p>
              <span v-if="!notif.read" class="mt-1.5 w-2 h-2 shrink-0 bg-primary rounded-full"></span>
            </div>
            <p class="text-sm text-muted-foreground truncate">{{ notif.body }}</p>
            <p class="text-xs text-muted-foreground/60 mt-1">{{ notif.created_at?.toDate ? notif.created_at.toDate().toLocaleString() : '' }}</p>
          </div>
        </div>
      </div>
    </Transition>
  </div>
</template>
