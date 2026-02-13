<script setup lang="ts">
const status = ref('')
const transportType = ref('')
</script>

<template>
  <div class="space-y-4 rounded-lg border bg-surface p-4">
    <h3 class="text-lg font-semibold">Filtres</h3>
    <div class="grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-4">
      <div>
        <label for="status-filter" class="text-sm font-medium text-text-secondary">Statut</label>
        <UiSelect v-model="status">
          <UiSelectTrigger id="status-filter">
            <UiSelectValue placeholder="Tous les statuts" />
          </UiSelectTrigger>
          <UiSelectContent>
            <UiSelectItem value="en_attente">En attente</UiSelectItem>
            <UiSelectItem value="en_transit">En transit</UiSelectItem>
            <UiSelectItem value="livre">Livré</UiSelectItem>
            <UiSelectItem value="retarde">Retardé</UiSelectItem>
          </UiSelectContent>
        </UiSelect>
      </div>
      <div>
        <label for="transport-filter" class="text-sm font-medium text-text-secondary">Type de transport</label>
        <UiSelect v-model="transportType">
          <UiSelectTrigger id="transport-filter">
            <UiSelectValue placeholder="Tous les types" />
          </UiSelectTrigger>
          <UiSelectContent>
            <UiSelectItem value="cargo">Maritime</UiSelectItem>
            <UiSelectItem value="plane">Aérien</UiSelectItem>
            <UiSelectItem value="truck">Routier</UiSelectItem>
          </UiSelectContent>
        </UiSelect>
      </div>
      <div>
        <label for="date-filter" class="text-sm font-medium text-text-secondary">Plage de dates</label>
        <UiInput id="date-filter" type="text" placeholder="Sélecteur de dates ici" disabled />
      </div>
    </div>
    <div class="flex justify-end gap-2">
      <UiButton variant="ghost">Réinitialiser</UiButton>
      <UiButton>Appliquer</UiButton>
    </div>
  </div>
</template>
