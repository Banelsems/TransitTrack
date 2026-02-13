# Configuration Firebase pour TransitTrack

Ce projet utilise Firebase pour les notifications (FCM) et le stockage temps réel (Firestore).

## 1. Backend (AdonisJS)

### Prérequis
1.  Allez dans la console Firebase > Project Settings > Service Accounts.
2.  Générez une nouvelle clé privée (fichier JSON).
3.  Enregistrez ce fichier (ex: `service-account.json`) à la racine de `api/` (ne pas commiter !).
4.  Ajoutez le chemin dans `api/.env`:
    ```env
    FIREBASE_SERVICE_ACCOUNT_PATH=./service-account.json
    ```

## 2. Web (Nuxt.js)

### Prérequis
1.  Allez dans la console Firebase > Project Settings > General > Your apps > Web app.
2.  Copiez l'objet `firebaseConfig`.
3.  Renseignez les variables d’environnement (sans commiter de secrets) :
    - Copiez [web/.env.example](file:///Users/banelsems/workspaces/TransitTrack/web/.env.example) vers `web/.env.local`
    - Remplissez `NUXT_PUBLIC_FIREBASE_*` avec les valeurs de votre `firebaseConfig`
    - Remplissez `NUXT_PUBLIC_FIREBASE_VAPID_PUBLIC_KEY` avec la clé publique Web Push (VAPID)

### Service Worker
Le fichier `firebase-messaging-sw.js` est nécessaire pour les notifications en arrière-plan.
Il récupère maintenant la config Firebase via l’endpoint `GET /api/firebase-config` (alimenté par `runtimeConfig`), donc aucune clé n’est écrite en dur dans le fichier.

## 3. Mobile (Flutter)

### Prérequis
1.  **Android**: Téléchargez `google-services.json` et placez-le dans `client/android/app/`.
2.  **iOS**: Téléchargez `GoogleService-Info.plist` et placez-le dans `client/ios/Runner/`.
3.  Assurez-vous que les IDs de bundle (ex: `com.example.transittrack`) correspondent à ceux de la console Firebase.

## 4. Règles de Sécurité

Déployez les règles Firestore pour sécuriser les données multi-tenant :

```bash
firebase deploy --only firestore:rules
```

Le fichier `firestore.rules` se trouve à la racine du projet.
