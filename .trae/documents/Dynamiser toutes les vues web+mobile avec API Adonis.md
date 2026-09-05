## Diagnostic

* L’erreur SSR vient de [Button.vue](file:///Users/banelsems/workspaces/TransitTrack/web/components/ui/Button.vue) : le template fait `props.class`, mais aucun `const props = ...` n’est défini.

* En SSR, ça devient un accès `undefined.class`, d’où `Cannot read properties of undefined (reading 'class')`.

## Correctif

* Mettre en place une variable `props` en assignant `withDefaults(defineProps<Props>(), { as: 'button' })`.

* Garder la logique de classes existante (`cn(buttonVariants(...), $attrs.class, props.class)`).

* (Optionnel, mais recommandé pour éviter double-merge) Ajouter `defineOptions({ inheritAttrs: false })` pour que `class` ne soit pas appliquée deux fois quand on la fusionne manuellement.

## Vérification

* Relancer le serveur Nuxt (ou laisser HMR recompiler) et recharger `/`.

* Valider que le rendu SSR ne plante plus (plus d’erreur dans la page et dans la console serveur).

## Livraison

* 1 fichier modifié : [Button.vue](file:///Users/banelsems/workspaces/TransitTrack/web/components/ui/Button.vue).
