# 📋 Document de Spécifications — TrackMyParcel

## 1. Vision & Objectif

**Plateforme SaaS multi-tenant de suivi logistique** connectant les transitaires (sociétés de transport Chine → Afrique) à leurs clients via un suivi de colis en temps réel.

**Utilisateurs cibles :**
- 🔹 **Clients finaux** — Suivre leurs colis via un numéro de suivi chinois
- 🔹 **Agents transitaires** — Gérer les colis et lots de leur entreprise
- 🔹 **Super-Admins** — Superviser toute la plateforme

---

## 2. Architecture Technique

| Couche | Technologie |
|---|---|
| Frontend | React 18 + TypeScript + Vite |
| UI | Tailwind CSS + shadcn/ui |
| Backend | Lovable Cloud (Supabase) |
| Auth | Email/Password via Supabase Auth |
| API | Supabase JS SDK + Edge Functions |
| Déploiement | Lovable Hosting |

---

## 3. Modèle de Données

### 3.1 `shipping_companies`
| Colonne | Type | Description |
|---|---|---|
| id | UUID PK | Identifiant unique |
| name | TEXT NOT NULL | Nom de l'entreprise |
| slug | TEXT UNIQUE | URL publique `/company/:slug` |
| logo_url | TEXT | Logo de l'entreprise |
| phone | TEXT | Téléphone principal |
| country | TEXT | Pays de destination |
| description | TEXT | Présentation |
| address_guangzhou | TEXT | Adresse entrepôt Chine |
| address_africa | TEXT | Adresse destination |
| whatsapp_china | TEXT | WhatsApp Chine |
| whatsapp_africa | TEXT | WhatsApp Afrique |
| rates_json | JSONB | Grille tarifaire `[{service, price}]` |
| suspended | BOOLEAN | Compte suspendu par l'admin |
| created_at | TIMESTAMPTZ | Date de création |

### 3.2 `parcels`
| Colonne | Type | Description |
|---|---|---|
| id | UUID PK | Identifiant unique |
| tracking_number_china | TEXT NOT NULL | Numéro de suivi chinois |
| shipping_mark | TEXT | Marque d'expédition |
| status | ENUM `parcel_status` | received / in_transit / arrived / ready_for_pickup |
| shipping_mode | TEXT | Aérien / Maritime |
| shipping_company_id | UUID FK | Lien vers l'entreprise |
| weight_kg | FLOAT | Poids en kg |
| estimated_cost | NUMERIC | Coût estimé |
| customer_phone | TEXT | Téléphone du client |
| photo_url | TEXT | Photo du colis |
| received_at | TIMESTAMPTZ | Date de réception |
| status_updated_at | TIMESTAMPTZ | Dernière mise à jour statut |
| created_at | TIMESTAMPTZ | Date d'enregistrement |

### 3.3 `batches`
| Colonne | Type | Description |
|---|---|---|
| id | UUID PK | |
| batch_name | TEXT | Nom du lot |
| status | TEXT | pending / shipped / delivered |
| shipping_company_id | UUID FK | |
| created_at | TIMESTAMPTZ | |

### 3.4 `batch_parcels` (table de liaison)
| Colonne | Type |
|---|---|
| id | UUID PK |
| batch_id | UUID FK → batches |
| parcel_id | UUID FK → parcels |
| added_at | TIMESTAMPTZ |

### 3.5 `profiles`
| Colonne | Type | Description |
|---|---|---|
| id | UUID PK = auth.uid | Lié à l'utilisateur auth |
| full_name | TEXT | Nom complet |
| shipping_company_id | UUID FK | Entreprise de l'agent |

### 3.6 `user_roles`
| Colonne | Type | Description |
|---|---|---|
| id | UUID PK | |
| user_id | UUID | Référence auth.users |
| role | ENUM `app_role` | admin / agent |

### 3.7 Enums
- `parcel_status`: received, in_transit, arrived, ready_for_pickup
- `app_role`: admin, agent

### 3.8 Fonctions SQL
- `has_role(_user_id, _role)` → BOOLEAN (SECURITY DEFINER)
- `get_user_company_id(_user_id)` → UUID (SECURITY DEFINER)
- `update_batch_status(_batch_id, _new_status)` → void

---

## 4. Sécurité (RLS)

| Table | Règle |
|---|---|
| `parcels` | Agents : CRUD sur colis de leur entreprise uniquement. Public : SELECT global (filtré côté app par tracking_number) |
| `batches` | Agents : CRUD sur lots de leur entreprise |
| `batch_parcels` | Agents : accès via batch appartenant à leur entreprise |
| `profiles` | Users : lecture/écriture de leur propre profil. Admins : lecture de tous |
| `shipping_companies` | Public : lecture. Agents : UPDATE de leur propre entreprise. Admins : ALL |
| `user_roles` | Users : lecture de leurs propres rôles. Admins : ALL |

---

## 5. Pages & Fonctionnalités

### 5.1 Page d'Accueil (`/`)
- Hero avec barre de recherche centrale \"Entrez votre numéro de suivi\"
- Design épuré blanc/bleu (#2563EB)/gris clair
- Bouton \"Suivre\" → redirige vers `/track?q=NUMERO`

### 5.2 Suivi Public (`/track`)
- Recherche par `tracking_number_china`
- **Timeline verticale 5 étapes** :
  1. 📋 Enregistré
  2. 📦 En entrepôt (Guangzhou)
  3. 🚢 En transit
  4. 🛬 Arrivé au pays
  5. ✅ Prêt à retirer
- Affiche : marque d'expédition, mode, nom/logo de l'entreprise
- Message \"Colis non trouvé\" si introuvable

### 5.3 Profil Public Entreprise (`/company/:slug`)
- **Onglet Profil** : description, adresses, WhatsApp, grille tarifaire
- **Onglet Suivi** : recherche de colis filtrée par cette entreprise
- Chatbot IA d'assistance intégré

### 5.4 Connexion (`/login`)
- Formulaire email/password
- Redirection vers `/dashboard` après connexion
- Gestion d'erreur (identifiants incorrects, compte suspendu)

### 5.5 Dashboard Agent (`/dashboard`)
- **Onglet Colis** :
  - Tableau avec colonnes : N° suivi, marque, statut, mode, poids, coût, date
  - **Filtres** : statut, mode d'expédition, plage de dates
  - Ajout/modification/suppression de colis
  - Changement de statut individuel ou en masse
- **Onglet Lots** :
  - Création de lots, ajout de colis aux lots
  - Changement de statut du lot (cascade sur les colis)
- Données filtrées par RLS (entreprise de l'agent)

### 5.6 Scan Rapide (`/scan`)
- Scanner QR/code-barre via caméra (html5-qrcode)
- Recherche rapide et mise à jour du statut

### 5.7 Paramètres Entreprise (`/settings`)
- Modification du profil entreprise (nom, logo, adresses, contacts, tarifs)
- Génération du slug pour la page publique
- QR Code de la page publique (qrcode.react)

### 5.8 Portail Super-Admin (`/admin-portal`)
- **Accès** : réservé aux utilisateurs avec rôle `admin`
- **KPIs globaux** : nombre de transitaires, volume total de colis, revenu estimé
- **Gestion des entreprises** : tableau avec actions Suspendre/Activer
- **Impersonation** : \"Voir en tant qu'agent\" pour consulter les colis d'un transitaire
- **Style** : accent doré distinct du dashboard standard

---

## 6. Edge Functions

### `tracking-chat`
- Chatbot IA pour assistance au suivi
- Utilise Lovable AI Gateway (modèle Gemini)
- Répond en français, aide les clients à comprendre le statut de leur colis

---

## 7. Design System

| Token | Valeur | Usage |
|---|---|---|
| `--primary` | Bleu #2563EB | Actions, liens, boutons |
| `--background` | Blanc | Fond principal |
| `--muted` | Gris clair | Sections secondaires |
| `--admin-accent` | Or/Doré | Interface super-admin |
| `--destructive` | Rouge | Actions de suppression |

- **Typographie** : système par défaut Tailwind
- **Composants** : shadcn/ui (Button, Card, Table, Tabs, Dialog, Select, Badge, etc.)
- **Icônes** : Lucide React
- **Responsive** : mobile-first

---

## 8. Flux Utilisateur

```mermaid
graph TD
   A[Client] -->|Numéro de suivi| B[Page d'accueil /]
   B --> C[Page de suivi /track]
   C --> D{Colis trouvé ?}
   D -->|Oui| E[Timeline 5 étapes]
   D -->|Non| F[Message 'Non trouvé']

   G[Agent] -->|Login| H[/login]
   H --> I[Dashboard /dashboard]
   I --> J[Gérer Colis]
   I --> K[Gérer Lots]
   I --> L[Paramètres /settings]
   I --> M[Scan /scan]

   N[Super-Admin] -->|Login| H
   H --> O[Admin Portal /admin-portal]
   O --> P[KPIs Globaux]
   O --> Q[Gérer Transitaires]
   O --> R[Impersonation]
```

---

Ce document couvre **100% de l'application actuelle**. Il peut servir de base pour recréer le projet ou pour onboarder un nouveau développeur.

---

## 9. Annexe — Blueprint technique complet

### Étape 1 : Fondations, Design System & Multi-Tenancy

Initialize a Next.js 14 project with TypeScript, Tailwind CSS, and ShadcnUI.

Design Requirements: Create a 'Wazzap-inspired' dark theme. Background: #0a0a0a, Cards: #1a1a1a, Accents: Emerald Green #10b981.

Architecture: Set up a Multi-tenant structure. All data tables must be linked to a shipping_company_id.

Folder Structure:
- /app/(auth): Login/Register.
- /app/(dashboard): Private agent area.
- /app/(public): Tracking and company profiles.
- /components/logistics: Custom components for parcel cards and timelines.

### Étape 2 : Schéma Supabase & Sécurité RLS (Le \"Mur\" entre les clients)

Configure the Supabase database with the following SQL:

1. shipping_companies: id, name, slug (unique), logo_url, guangzhou_address, africa_address, rates(JSONB for Air/Sea prices), whatsapp_numbers (JSONB).
2. parcels: id, tracking_number_china (indexé), shipping_mark, weight_kg, price_per_kg, total_estimated_price, status (enum: received, in_transit, arrived, delivered), photo_url, shipping_company_id (FK), batch_id (FK, nullable).
3. batches: id, name, status, shipping_company_id (FK).

Security: Enable Row Level Security (RLS). Define policies so auth.uid() can only read/write parcels where their profile.shipping_company_id matches the parcel's shipping_company_id.

### Étape 3 : Dashboard Agent & KPIs Logistiques

Develop the Agent Dashboard (/dashboard/page.tsx).

KPI Logic:
- Inventory Card: Count all parcels with status 'received' AND batch_id IS NULL.
- Monthly Volume: Sum of weight_kg where created_at is current month.
- Revenue Pipeline: Sum of total_estimated_price for all parcels not yet 'delivered'.

Visuals: Add a LineChart (Recharts) showing 'Daily Package Inflow'. Add an 'Urgent' list showing the 5 oldest parcels still in the warehouse to prevent delays.

### Étape 4 : Interface de Scan & Capture Photo (Cœur de l'App)

Create the /dashboard/scan page.

Workflow:
1. Use html5-qrcode to trigger the camera.
2. On successful scan of a Chinese tracking number, immediately check if it already exists in the DB to avoid duplicates.
3. Form Fields:
   - shipping_mark: Required.
   - weight_kg: Input number.
   - price_per_kg: Pre-filled from the company's rates JSON but overrideable.
4. Live Calculation: Update a 'Total to Pay' label as weight/price changes.
5. Media: Integrate a button to capture a photo of the parcel using the camera API, upload it to Supabase Bucket /parcels, and save the URL in the DB.

### Étape 5 : Gestion des Lots & Mise à jour de Masse

Create the /dashboard/batches interface.

Functionality:
- Page 1: List of active batches with progress bars (e.g., '15/50 parcels loaded').
- Page 2: 'Create Batch' flow. The agent selects a destination (e.g., Kinshasa) and scans/clicks parcels from the 'In Warehouse' list to add them.
- The 'Global Trigger': When the agent clicks 'Ship Batch', use a Supabase RPC or a Database Function to update the status of ALL linked parcels to 'in_transit' and record the shipped_at timestamp.

### Étape 6 : Profil Transitaire (Le \"Linktree\" Logistique)

Create a dynamic public route /c/[slug].

1. Fetch company data based on the slug.
2. Header: Brand name, logo, and a 'Trusted Partner' badge.
3. The 'China Office' Card: Display the Guangzhou address with a 'Copy for Taobao' button that formats the address correctly with the user's mark.
4. The Tracking Search Bar: A large input field that redirects to /c/[slug]/track/[number].

### Étape 7 : Page de Suivi Client \"Full Détail\"

Build the public tracking result page.

Content:
1. Visual Timeline: Vertical line with dots. Green for completed steps, Grey for pending. Each step must show the DATE and CITY (e.g., 'Feb 11: Received in Guangzhou').
2. Parcel Specs: Show Weight (kg), Price per Kg, and Total Price.
3. Proof of Life: Display the photo taken by the agent in China.
4. WhatsApp Integration: Add a button 'Chat with Agent about this parcel' which opens WhatsApp with a pre-filled message: 'Hello [Company], I am inquiring about parcel [Number], Mark [Mark]'.

### Étape 8 : L'Assistant IA (Support Client automatisé)

Integrate an AI Chatbot widget on the tracking page.

Context: Feed the current parcel status and the company's FAQ (from shipping_companies.description) into the OpenAI prompt.

Capabilities:
- If the user asks 'Where is my parcel?', the bot explains the current status in a human way (e.g., 'It's currently flying to Kinshasa, usually takes 3 more days').
- If the status is 'Arrived', the bot provides the local warehouse pick-up hours.

### Étape 9 : Le Portail Super-Admin (SAMA SOURCING)

Create a restricted /sama-internal dashboard.

Features:
1. Tenant Onboarding: A form to create a new shipping_company and generate an admin login for them.
2. Global Analytics: A map or chart showing total cargo volume across all transitaires.
3. Health Check: Identify companies with many 'Orphan Parcels' (parcels without marks) to offer them support.

### Étape 10 : Optimisation Mobile & \"Offline-First\"

Finalize the mobile experience.

1. Add 'PWA' capabilities (Progressive Web App) so agents can 'install' the dashboard on their Android phones in Guangzhou.
2. Optimization: Implement image compression for parcel photos before upload to ensure the app stays fast even with 2G/3G connections in certain African regions.
