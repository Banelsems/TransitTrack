importScripts('https://www.gstatic.com/firebasejs/9.23.0/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/9.23.0/firebase-messaging-compat.js');

let messaging = null;

async function ensureFirebaseReady() {
  if (messaging) return;

  try {
    const response = await fetch('/api/firebase-config', { cache: 'no-store' });
    const firebaseConfig = await response.json();

    if (!firebaseConfig || !firebaseConfig.apiKey) return;

    firebase.initializeApp(firebaseConfig);
    messaging = firebase.messaging();

    messaging.onBackgroundMessage((payload) => {
      const notificationTitle = payload.notification?.title || 'Notification';
      const notificationOptions = {
        body: payload.notification?.body,
        icon: '/favicon.ico',
        data: payload.data,
      };

      self.registration.showNotification(notificationTitle, notificationOptions);
    });
  } catch (_) {
    return;
  }
}

ensureFirebaseReady();
