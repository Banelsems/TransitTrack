<script setup lang="ts">
import { ref } from 'vue'
import { Home, Package, Truck, Users, Settings, CheckCircle, BarChart2 } from 'lucide-vue-next'

const { toast } = useToast()

const colorGroups = {
  Primary: ['50', '100', '200', '300', '400', '500', '600', '700', '800', '900', '950'],
  Secondary: ['50', '100', '200', '300', '400', '500', '600', '700', '800', '900', '950'],
  Accent: ['50', '100', '200', '300', '400', '500', '600', '700', '800', '900'],
}
</script>

<template>
  <div class="space-y-12">
    <section>
      <h1 class="text-3xl font-bold mb-4">Design System</h1>
      <p class="text-text-secondary">Cette page présente tous les composants de base et métier de l'application.</p>
    </section>

    <!-- Colors -->
    <section>
      <h2 class="text-2xl font-semibold mb-4">Couleurs</h2>
      <div class="space-y-6">
        <div v-for="(shades, name) in colorGroups" :key="name">
          <h3 class="text-lg font-medium mb-2">{{ name }}</h3>
          <div class="grid grid-cols-5 md:grid-cols-11 gap-2">
            <div v-for="shade in shades" :key="shade" class="flex flex-col items-center">
              <div :class="`w-16 h-16 rounded-lg bg-${name.toLowerCase()}-${shade} border`"></div>
              <span class="text-xs mt-1">{{ shade }}</span>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Typography -->
    <section>
      <h2 class="text-2xl font-semibold mb-4">Typographie</h2>
      <div class="space-y-4">
        <h1 class="text-4xl font-bold">Titre H1 (4xl, bold)</h1>
        <h2 class="text-3xl font-semibold">Titre H2 (3xl, semibold)</h2>
        <h3 class="text-2xl font-semibold">Titre H3 (2xl, semibold)</h3>
        <h4 class="text-xl font-medium">Titre H4 (xl, medium)</h4>
        <p class="text-base">Paragraphe (base). Lorem ipsum dolor sit amet, consectetur adipiscing elit.</p>
        <p class="text-sm text-text-secondary">Texte secondaire (sm). Utilisé pour les descriptions.</p>
        <p class="text-xs text-text-muted">Texte muet (xs). Pour les informations de bas niveau.</p>
      </div>
    </section>

    <!-- Buttons -->
    <section>
      <h2 class="text-2xl font-semibold mb-4">Boutons</h2>
      <div class="space-y-4">
        <div class="flex flex-wrap items-center gap-4">
          <UiButton size="lg">Large</UiButton>
          <UiButton size="default">Default</UiButton>
          <UiButton size="sm">Small</UiButton>
          <UiButton size="icon"><Home :size="20" /></UiButton>
        </div>
        <div class="flex flex-wrap items-center gap-4">
          <UiButton variant="default">Primary</UiButton>
          <UiButton variant="secondary">Secondary</UiButton>
          <UiButton variant="outline">Outline</UiButton>
          <UiButton variant="ghost">Ghost</UiButton>
          <UiButton variant="destructive">Destructive</UiButton>
          <UiButton variant="link">Link</UiButton>
        </div>
        <div class="flex flex-wrap items-center gap-4">
            <UiButton :loading="true">Loading</UiButton>
            <UiButton disabled>Disabled</UiButton>
        </div>
      </div>
    </section>

    <!-- Cards -->
    <section>
      <h2 class="text-2xl font-semibold mb-4">Cartes</h2>
      <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
        <UiCard>
          <UiCardHeader>
            <UiCardTitle>Carte Standard</UiCardTitle>
            <UiCardDescription>Description de la carte</UiCardDescription>
          </UiCardHeader>
          <UiCardContent>
            <p>Contenu de la carte. Peut contenir n'importe quel élément.</p>
          </UiCardContent>
          <UiCardFooter>
            <UiButton>Action</UiButton>
          </UiCardFooter>
        </UiCard>
        <UiCard class="hover:border-primary-300 hover:shadow-lg transition-all">
          <UiCardHeader>
            <UiCardTitle>Carte Interactive</UiCardTitle>
            <UiCardDescription>Avec effet au survol</UiCardDescription>
          </UiCardHeader>
          <UiCardContent>
            <p>Cette carte réagit au passage de la souris.</p>
          </UiCardContent>
        </UiCard>
      </div>
    </section>

    <!-- Badges -->
    <section>
      <h2 class="text-2xl font-semibold mb-4">Badges</h2>
      <div class="space-y-4">
        <div class="flex flex-wrap items-center gap-4">
          <UiBadge variant="default">Default</UiBadge>
          <UiBadge variant="secondary">Secondary</UiBadge>
          <UiBadge variant="outline">Outline</UiBadge>
          <UiBadge variant="destructive">Destructive</UiBadge>
          <UiBadge variant="success">Success</UiBadge>
          <UiBadge variant="warning">Warning</UiBadge>
        </div>
        <div class="flex flex-wrap items-center gap-4">
          <UiBadge size="sm">Small</UiBadge>
          <UiBadge size="md">Default</UiBadge>
          <UiBadge size="lg">Large</UiBadge>
        </div>
        <div class="flex flex-wrap items-center gap-4">
            <UiBadge variant="success"><CheckCircle class="h-3 w-3" />Avec icône</UiBadge>
        </div>
      </div>
    </section>

    <!-- Inputs -->
    <section>
        <h2 class="text-2xl font-semibold mb-4">Champs de saisie</h2>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
            <div class="space-y-2">
                <label class="text-sm font-medium">Default</label>
                <UiInput placeholder="Placeholder..." />
            </div>
            <div class="space-y-2">
                <label class="text-sm font-medium">Filled</label>
                <UiInput variant="filled" placeholder="Placeholder..." />
            </div>
            <div class="space-y-2">
                <label class="text-sm font-medium">Underline</label>
                <UiInput variant="underline" placeholder="Placeholder..." />
            </div>
            <div class="space-y-2">
                <label class="text-sm font-medium">Avec icône</label>
                <div class="relative">
                    <Home class="absolute left-3 top-1/2 -translate-y-1/2 h-5 w-5 text-text-muted" />
                    <UiInput placeholder="Rechercher..." class="pl-10" />
                </div>
            </div>
            <div class="space-y-2">
                <label class="text-sm font-medium">Erreur</label>
                <UiInput placeholder="email@example.com" hasError />
            </div>
            <div class="space-y-2">
                <label class="text-sm font-medium">Désactivé</label>
                <UiInput placeholder="Désactivé" disabled />
            </div>
        </div>
    </section>

    <!-- Selects -->
    <section>
      <h2 class="text-2xl font-semibold mb-4">Sélecteurs</h2>
      <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
        <div class="space-y-2">
          <label class="text-sm font-medium">Simple</label>
          <UiSelect>
            <UiSelectTrigger>
              <UiSelectValue placeholder="Sélectionner un fruit" />
            </UiSelectTrigger>
            <UiSelectContent>
              <UiSelectItem value="apple">Pomme</UiSelectItem>
              <UiSelectItem value="banana">Banane</UiSelectItem>
              <UiSelectItem value="blueberry">Myrtille</UiSelectItem>
            </UiSelectContent>
          </UiSelect>
        </div>
      </div>
    </section>

    <!-- Dialogs -->
    <section>
      <h2 class="text-2xl font-semibold mb-4">Boîtes de dialogue</h2>
      <UiDialog>
        <UiDialogTrigger as-child>
          <UiButton variant="outline">Ouvrir la dialogue</UiButton>
        </UiDialogTrigger>
        <UiDialogContent class="sm:max-w-[425px]">
          <UiDialogHeader>
            <UiDialogTitle>Éditer le profil</UiDialogTitle>
            <UiDialogDescription>
              Modifiez vos informations ici. Cliquez sur enregistrer lorsque vous avez terminé.
            </UiDialogDescription>
          </UiDialogHeader>
          <div class="grid gap-4 py-4">
            <div class="grid grid-cols-4 items-center gap-4">
              <label for="name" class="text-right">Nom</label>
              <UiInput id="name" value="John Doe" class="col-span-3" />
            </div>
            <div class="grid grid-cols-4 items-center gap-4">
              <label for="username" class="text-right">Email</label>
              <UiInput id="username" value="john.doe@example.com" class="col-span-3" />
            </div>
          </div>
          <UiDialogFooter>
            <UiButton type="submit">Enregistrer</UiButton>
          </UiDialogFooter>
        </UiDialogContent>
      </UiDialog>
    </section>

    <!-- Toasts -->
    <section>
        <h2 class="text-2xl font-semibold mb-4">Notifications (Toasts)</h2>
        <div class="flex gap-4">
            <UiButton variant="outline" @click="() => toast({ title: 'Notification', description: 'Ceci est une notification simple.' })">
                Afficher le toast
            </UiButton>
            <UiButton variant="destructive" @click="() => toast({ variant: 'destructive', title: 'Erreur', description: 'Une erreur est survenue.' })">
                Toast d'erreur
            </UiButton>
        </div>
    </section>

    <!-- Table -->
    <section>
        <h2 class="text-2xl font-semibold mb-4">Tableau</h2>
        <UiCard>
            <UiTable>
                <UiTableCaption>Liste des dernières expéditions.</UiTableCaption>
                <UiTableHeader>
                    <UiTableRow>
                        <UiTableHead class="w-[100px]">ID</UiTableHead>
                        <UiTableHead>Statut</UiTableHead>
                        <UiTableHead>Destination</UiTableHead>
                        <UiTableHead class="text-right">Date</UiTableHead>
                    </UiTableRow>
                </UiTableHeader>
                <UiTableBody>
                    <UiTableRow>
                        <UiTableCell class="font-medium">TRK-001</UiTableCell>
                        <UiTableCell><UiBadge variant="success">Livré</UiBadge></UiTableCell>
                        <UiTableCell>New York, USA</UiTableCell>
                        <UiTableCell class="text-right">2026-02-12</UiTableCell>
                    </UiTableRow>
                    <UiTableRow>
                        <UiTableCell class="font-medium">TRK-002</UiTableCell>
                        <UiTableCell><UiBadge variant="default">En transit</UiBadge></UiTableCell>
                        <UiTableCell>Paris, France</UiTableCell>
                        <UiTableCell class="text-right">2026-02-13</UiTableCell>
                    </UiTableRow>
                </UiTableBody>
            </UiTable>
        </UiCard>
    </section>

    <!-- Tabs -->
    <section>
        <h2 class="text-2xl font-semibold mb-4">Onglets</h2>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <Tabs default-value="account">
                <TabsList>
                    <TabsTrigger value="account">Compte</TabsTrigger>
                    <TabsTrigger value="password">Mot de passe</TabsTrigger>
                </TabsList>
                <TabsContent value="account">
                    <p class="p-4 border-t">Contenu de l'onglet Compte.</p>
                </TabsContent>
                <TabsContent value="password">
                    <p class="p-4 border-t">Contenu de l'onglet Mot de passe.</p>
                </TabsContent>
            </Tabs>
            <Tabs default-value="account" variant="pills">
                <TabsList>
                    <TabsTrigger value="account">Compte</TabsTrigger>
                    <TabsTrigger value="password">Mot de passe</TabsTrigger>
                </TabsList>
                <TabsContent value="account">
                    <p class="p-4">Contenu de l'onglet Compte (style pilules).</p>
                </TabsContent>
                <TabsContent value="password">
                    <p class="p-4">Contenu de l'onglet Mot de passe (style pilules).</p>
                </TabsContent>
            </Tabs>
        </div>
    </section>

    <!-- Business Components -->
    <section>
        <h2 class="text-2xl font-semibold mb-4">Composants Métier</h2>
        <div class="space-y-8">
            <div>
                <h3 class="text-lg font-medium mb-2">Package Card</h3>
                <div class="grid grid-cols-1 lg:grid-cols-3 gap-4">
                    <PackageCard transport-type="plane" tracking-number="AE-123456789" status="en_transit" origin="JFK" destination="CDG" eta="2026-02-14" />
                    <PackageCard transport-type="cargo" tracking-number="MA-987654321" status="arrive_bientot" origin="SGSIN" destination="NLRTM" eta="2026-02-15" />
                    <PackageCard transport-type="truck" tracking-number="TR-555444333" status="livre" origin="Lyon" destination="Paris" eta="2026-02-13" />
                </div>
            </div>
            <div>
                <h3 class="text-lg font-medium mb-2">Dashboard Stats</h3>
                <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
                    <DashboardStats :icon="Package" label="Colis Actifs" value="1,254" :trend-percentage="12.5" trend-direction="up" />
                    <DashboardStats :icon="CheckCircle" label="Colis Livrés" value="8,540" :trend-percentage="5.2" trend-direction="up" />
                    <DashboardStats :icon="Users" label="Nouveaux Clients" value="32" :trend-percentage="-2.1" trend-direction="down" />
                    <DashboardStats :icon="BarChart2" label="Revenu Mensuel" value="€25,480" :trend-percentage="8.0" trend-direction="up" />
                </div>
            </div>
            <div>
                <h3 class="text-lg font-medium mb-2">Tracking Timeline</h3>
                <UiCard>
                    <UiCardContent class="pt-6">
                        <TrackingTimeline :events="[]" />
                    </UiCardContent>
                </UiCard>
            </div>
        </div>
    </section>

  </div>
</template>
