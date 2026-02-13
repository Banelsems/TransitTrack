import { ref, onMounted, onUnmounted } from 'vue'
import { collection, query, where, orderBy, onSnapshot, updateDoc, doc } from 'firebase/firestore'
import { getToken, onMessage } from 'firebase/messaging'
import { useNuxtApp } from '#app'

export interface Notification {
  id: string
  type: string
  title: string
  body: string
  read: boolean
  created_at: any
  data?: any
}

export function useNotifications() {
  const { $firebase } = useNuxtApp()
  const config = useRuntimeConfig()
  const notifications = ref<Notification[]>([])
  const unreadCount = ref(0)
  const permissionGranted = ref(false)
  
  let unsubscribeSnapshot: (() => void) | null = null

  // Initialize: Request permission and get token
  const initialize = async (tenantSlug: string, userId: string) => {
    if (!$firebase.messaging) return

    try {
      const permission = await Notification.requestPermission()
      permissionGranted.value = permission === 'granted'

      if (permission === 'granted') {
        let serviceWorkerRegistration: ServiceWorkerRegistration | undefined = undefined
        if ('serviceWorker' in navigator) {
          serviceWorkerRegistration = await navigator.serviceWorker.register('/firebase-messaging-sw.js')
        }

        const token = await getToken($firebase.messaging, {
          vapidKey: config.public.firebaseVapidPublicKey || undefined,
          serviceWorkerRegistration,
        })
        
        if (token) {
          console.log('FCM Token:', token)
          // Register token with backend
          await registerToken(tenantSlug, token)
        }
      }
    } catch (e) {
      console.error('Notification permission error:', e)
    }

    // Foreground listener
    onMessage($firebase.messaging, (payload) => {
      console.log('Message received. ', payload)
      // UI is updated via Firestore stream usually, but we can show a toast here
      // const { title, body } = payload.notification
      // alert(`${title}: ${body}`)
    })

    // Subscribe to Firestore
    subscribeToNotifications(tenantSlug, userId)
  }

  const registerToken = async (tenantSlug: string, token: string) => {
     try {
       await fetch(`${config.public.apiBase}/api/admin/device-token`, {
         method: 'POST',
         headers: {
           'Content-Type': 'application/json',
           'x-tenant-slug': tenantSlug,
           // Add Auth header if needed
         },
         body: JSON.stringify({ token, platform: 'web' })
       })
     } catch (e) {
       console.error('Failed to register token', e)
     }
  }

  const subscribeToNotifications = (tenantSlug: string, userId: string) => {
    if (unsubscribeSnapshot) unsubscribeSnapshot()
    if (!$firebase.firestore) return

    const q = query(
      collection($firebase.firestore, `tenants/${tenantSlug}/notifications`),
      where('recipient_id', 'in', [userId, 'all']),
      orderBy('created_at', 'desc')
    )

    unsubscribeSnapshot = onSnapshot(q, (snapshot) => {
      notifications.value = snapshot.docs.map(doc => ({
        id: doc.id,
        ...doc.data()
      })) as Notification[]
      
      unreadCount.value = notifications.value.filter(n => !n.read).length
    })
  }

  const markAsRead = async (tenantSlug: string, notificationId: string) => {
    if (!$firebase.firestore) return
    try {
      const notifRef = doc($firebase.firestore, `tenants/${tenantSlug}/notifications`, notificationId)
      // Check if broadcast logic needed (omitted for brevity, assume simple)
      await updateDoc(notifRef, { read: true })
    } catch (e) {
      console.error('Error marking as read', e)
    }
  }

  onUnmounted(() => {
    if (unsubscribeSnapshot) unsubscribeSnapshot()
  })

  return {
    notifications,
    unreadCount,
    permissionGranted,
    initialize,
    markAsRead
  }
}
