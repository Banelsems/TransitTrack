import { initializeApp, type FirebaseApp } from 'firebase/app'
import { getMessaging, type Messaging } from 'firebase/messaging'
import { getFirestore, type Firestore } from 'firebase/firestore'

export type FirebaseInstance = {
  app: FirebaseApp | null
  messaging: Messaging | null
  firestore: Firestore | null
}

export default defineNuxtPlugin(() => {
  const config = useRuntimeConfig()
  const firebaseConfig = config.public.firebase

  const firebase: FirebaseInstance = { app: null, messaging: null, firestore: null }

  if (!firebaseConfig?.apiKey) {
    return { provide: { firebase } }
  }

  firebase.app = initializeApp(firebaseConfig)

  try {
    firebase.messaging = getMessaging(firebase.app)
  } catch (e) {
    console.warn('Firebase Messaging not supported in this environment')
  }

  firebase.firestore = getFirestore(firebase.app)

  return { provide: { firebase } }
})
