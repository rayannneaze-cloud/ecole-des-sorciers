# École des sorciers

Jeu de rôle Roblox dans une école de sorciers : un grand château gothique au bord d'un ravin, un village, des forêts et des montagnes. Projet en cours.

## Contenu

| Dossier | Ce qu'il y a dedans |
|---|---|
| `src/serveur` | Scripts du serveur : corps R6 carré, partage du regard |
| `src/client` | Scripts du joueur : tête qui suit la souris, herbe qui s'écarte, qualité automatique |
| `src/personnage` | Marche, course, saut et animations |
| `src/partage` | Plans du terrain et de la verdure |
| `chateau` | Outils qui ont servi à bâtir la première version du château |
| `map` | Générateur de la map, de A à Z |
| `modeles/roblox` | Modèles au format Roblox (`.rbxm`) : château, pièces, animations |
| `modeles/obj` | Pièces 3D pour Blender et autres logiciels |
| `modeles/stl` | Les mêmes pièces, visibles en 3D directement sur GitHub |

## Générer la map

1. Ouvre une place **vide** dans Roblox Studio.
2. Glisse `map/GenerateurMap.rbxm` dans Studio, puis range le dossier dans `ServerStorage`.
3. Dans la barre de commande, lance :

```lua
require(game.ServerStorage.GenerateurMap.GenererMap)()
```

Il crée les matières, le relief, le château, la nature et la lumière. Cela prend quelques minutes, et Studio peut ralentir pendant ce temps.
Si une map existe déjà, il s'arrête sans rien toucher.

Le code est lisible dans `map/GenerateurMap`. Les positions des objets sont dans `Donnees`.

## Installer le jeu avec Rojo

`default.project.json` range les scripts et les modèles au bon endroit pour [Rojo](https://rojo.space). Lance ensuite le générateur de map.

## Bon à savoir

- Les `.rbxm` et le générateur chargent les maillages et les textures depuis Roblox, avec leur identifiant.
- Les pièces du château de `modeles/obj` ont été générées avec l'IA de Roblox Studio. Les fichiers contiennent la forme, sans les textures.
- Les arbres, rochers, plantes et matières viennent de packs de la boutique Roblox et appartiennent à leurs créateurs. Les packs d'origine ne sont pas inclus.
- `Animate` est le script d'animation standard de Roblox, modifié.
