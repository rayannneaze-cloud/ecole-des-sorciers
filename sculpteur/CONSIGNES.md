# Le Sculpteur : 200 modèles 3D fabriqués par le code

Le joueur-créateur a validé la porte de référence (« absolument parfait, c'est ce que je voulais »). But : refaire de la même façon les 200 modèles de `LISTE_200.csv`, dans l'ordre, un maximum avant la fin des jetons.

## Principe
- `Sculpteur.luau` : la bibliothèque (zones de texture, grilles, tiges, symétrie, peinture couleur + relief + rugosité + métal, fabrication du MeshPart).
- `recettes/PorteReference.luau` : la recette validée. Regarder `references/porte_*.jpg` pour le niveau attendu, `references/ambiance_*.jpg` pour le style du château.
- Une recette = un fichier `recettes/<Ref>_<Nom>.luau` qui renvoie `function(S) ... return { ref="E0191", pieces={ {nom="Mur", objet=o}, ... } } end`. Elle ne contient que du code Luau compatible Roblox (Vector3, math.noise, table...) et n'appelle jamais de service Roblox : c'est `Sculpteur.luau` qui le fait. Elle sera exécutée telle quelle dans Roblox Studio plus tard.
- Mettre en commun ce qui se répète (moulures, appareils de pierre, vitraux, tuiles, ferrures, créneaux...) dans `communs/*.luau`, reçus en paramètre ou ajoutés à `S`. Ne pas changer la signature des fonctions existantes de `Sculpteur.luau` (en ajouter est permis).

## Pas de Roblox dans le cloud
Construire d'abord un petit atelier hors Roblox dans `outils/` :
1. exécuter les recettes avec Lune ou Luau (Vector3 et math.noise compris ; écrire un remplaçant si besoin, math.noise doit donner le même bruit de Perlin que Luau) ;
2. remplacer `AssetService` par un export : maillage + 4 textures PNG + fichier GLB ;
3. faire des images d'aperçu (face, trois-quarts, dos, gros plan) avec lumière et relief, et LES REGARDER avant de valider. Valider l'atelier en refaisant la porte de référence et en la comparant aux photos.

## Règles du créateur (non négociables)
- Réaliste, sombre, vieilli, très détaillé, gothique. Jamais cartoon, jamais lisse, jamais de couleurs vives ni de blanc pur. Pas de répétition : chaque tour a son thème (étoiles, lune, chêne, héron, cloches, hiboux...) visible dans la forme, pas seulement la texture.
- Création originale : aucun nom, logo ni blason de Harry Potter. Éviter runes, doubles éclairs, S en zigzag, croix coudées.
- Aucun trou : fermer toutes les faces visibles, pas de jour entre les pièces (la porte de référence a de fins jours entre battant et cadre et entre certaines pierres : corriger cela partout).
- Jamais d'étirement : le modèle est fait directement à la bonne taille.
- Architecture creuse et utilisable : les étages de tour sont de vrais tubes habitables (mur ~2,4 studs, intérieur soigné, ouvertures prévues en option par paramètre), les toits ont un dessous, les murs ont deux belles faces et se raccordent bord à bord sans fente.
- Portes et fenêtres : trois pièces, `Cadre`, `Battant_gauche`, `Battant_droit` ; le droit est le miroir exact du gauche ; passage libre et battants prévus pour s'ouvrir vers l'intérieur sans rien traverser. Pour les vitraux : plomb en relief, verre ancien terni.
- Personnage de 5 studs : assise ~1,8, table ~3,2, marche ~1 maximum, porte au moins 9 de passage en hauteur. Si la taille de la liste est absurde pour un meuble (certaines viennent d'une IA), garder les proportions justes et noter l'échelle conseillée.

## Contraintes techniques
- 1 unité = 1 stud, Y vers le haut, face avant vers -Z, posé sur y=0, centré en x et z. Respecter les dimensions de la liste à 5 % près (sauf cas ci-dessus).
- Par MeshPart : moins de 20 000 triangles et moins de 60 000 sommets, normales ou UV. Viser 2 000 à 9 000 (PC modeste) ; petits objets 500 à 2 500. Au-delà, couper en plusieurs pièces.
- Une texture 1024x1024 par objet (partagée entre pièces semblables), au moins ~25 pixels par stud ; couper les très grands objets en morceaux répétables si c'est flou.
- Normales vers l'extérieur, pas de faces confondues.

## Suivi
Pour chaque modèle : recette, `apercus/<Ref>.jpg` (petite planche des 4 vues, < 200 Ko), GLB dans `glb/` seulement s'il fait moins de 3 Mo, colonne `Fait` de `LISTE_200.csv` à `oui`. Commit et push au moins tous les 5 modèles : le travail doit survivre à un arrêt brutal. `AVANCEMENT.md` : ce qui est fait, ce qui reste, ce qui est douteux.
Qualité avant quantité, mais avancer : une bonne famille de fonctions communes permet de décliner vite.
