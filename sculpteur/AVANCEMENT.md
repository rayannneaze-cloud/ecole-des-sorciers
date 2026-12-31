# Avancement

**200 modèles faits sur 200.** Aperçus dans `apercus/`, modèles 3D dans `glb/` (à ouvrir dans Blender ou à importer dans Roblox Studio), code dans `recettes/`.

## À savoir
- `Vérification` : chaque modèle a été regardé sur image, et `outils/trous.js` a cherché les trous sous 14 angles. Le pire cas restant montre environ 2 % de dos de faces, surtout vu de dessous (lustre, bas des toits).
- `Pas encore fait` : rien n'a été ouvert dans Roblox Studio. À vérifier là-bas : lumière, collisions, vitesse. `outils/DansStudio.luau` doit exécuter une recette dans Studio, il n'a pas été testé.
- `Import simple` : les fichiers `glb/` s'importent avec l'importateur 3D de Studio (1 unité = 1 stud).
- `Poids` : en moyenne 11 000 triangles par modèle, au-dessus de la cible de 2 000 à 9 000. Les tours, couronnes et le portail (34 000 en quatre pièces) sont les plus lourds. Aucune pièce ne dépasse 20 000.
- `Tours` : les étages sont pleins par défaut. Pour percer une porte ou une fenêtre, ajouter dans la recette `ouvertures={{a=0,l=3.1,h=11,y=0}}` (angle en radians, demi-largeur, hauteur, appui). Essayé sur E0001 (ronde) et E0032 (octogonale) : le mur, l'intérieur et les décors s'écartent tout seuls.
- `I0341` : banc : 4,6 de haut au lieu de 13,6, assise à 1,85.
- `I0340` : table longue : 3,25 de haut et 4,7 de large au lieu de 8,5 et 11,3.
- `I0342` : table haute : 3,4 de haut au lieu de 22, et 4,6 de profondeur au lieu de 15,1.
- `I0530, I0395, I0415` : tables : plateau ramené à 3,3 ou 3,4 de haut ; les objets posés dessus comptent dans la hauteur totale.
- `E0225` : arche du viaduc : 9,3 de large au lieu de 30, pour se raccorder à l'arche ruinée E0226.
- `I0360` : poutre à la figure ailée : visage simple, le modèle le moins fin de la série.
- `E0065` : corniche de la tour du Chêne : ronde (27,8 x 27,8) au lieu de 27 x 21, pour s'ajuster à la tour.

## Faits

| Réf | Nom |
|---|---|
| I0361 | GrandeSalle_Colonne |
| I0363 | GrandeSalle_Lambris |
| I0359 | GrandeSalle_Charpente |
| E0191 | GrandeSalle_Mur_plein |
| I0341 | GrandeSalle_Banc_long |
| I0350 | GrandeSalle_Bougie_seule |
| I0340 | GrandeSalle_Table_longue |
| E0220 | Cloitre_Dalle_usee |
| E0058 | Tour_Lune_Toit |
| E0221 | Cloitre_Bordure |
| E0168 | Tour_Ravin_Contrefort |
| I0349 | GrandeSalle_Bougeoirs |
| E0199 | GrandeSalle_Pinacle_haut |
| I0385 | Escaliers_Applique |
| I0358 | GrandeSalle_Banniere |
| E0212 | Cloitre_Colonnette |
| I0344 | GrandeSalle_Chaise_professeur |
| E0194 | GrandeSalle_Grande_verriere_A |
| I0382 | Escaliers_Tapis_escalier |
| E0207 | GrandeSalle_Lucarne |
| E0150 | Tour_Vitraux_Contrefort |
| E0195 | GrandeSalle_Grande_verriere_B |
| E0004 | Tour_Astronomie_Fenetre |
| I0373 | Escaliers_Poteau_depart |
| E0203 | GrandeSalle_Fleche |
| E0005 | Tour_Astronomie_Porte |
| I0538 | Observatoire_Balustrade_cercle |
| I0390 | Bibliotheque_Etagere_basse |
| I0346 | GrandeSalle_Cheminee |
| I0348 | GrandeSalle_Lustre_roue |
| E0001 | Tour_Astronomie_Socle |
| E0002 | Tour_Astronomie_Etage_1 |
| E0032 | Tour_Direction_Etage_1 |
| E0204 | GrandeSalle_Portail |
| E0196 | GrandeSalle_Rosace |
| E0010 | Tour_Astronomie_Toit |
| E0007 | Tour_Astronomie_Corniche |
| E0152 | Tour_Vitraux_Balcon |
| I0530 | Observatoire_Table_cartes |
| I0343 | GrandeSalle_Fauteuil_directeur |
| I0464 | Dortoir_Armoire_sculptee |
| I0465 | Dortoir_Commode |
| I0531 | Observatoire_Coffre_cartes |
| I0620 | Bibliotheque_Bibliotheque_1 |
| I0622 | Bibliotheque_Bibliotheque_3 |
| I0623 | Bibliotheque_Bibliotheque_4 |
| E0003 | Tour_Astronomie_Etage_2 |
| E0011 | Tour_Horloge_Socle |
| E0012 | Tour_Horloge_Etage_1 |
| E0013 | Tour_Horloge_Etage_2 |
| E0021 | Tour_Bibliotheque_Socle |
| E0022 | Tour_Bibliotheque_Etage_1 |
| E0023 | Tour_Bibliotheque_Etage_2 |
| E0031 | Tour_Direction_Socle |
| E0033 | Tour_Direction_Etage_2 |
| E0040 | Tour_Heron_Socle |
| E0041 | Tour_Heron_Etage_1 |
| E0042 | Tour_Heron_Etage_2 |
| E0049 | Tour_Lune_Socle |
| E0050 | Tour_Lune_Etage_1 |
| E0051 | Tour_Lune_Etage_2 |
| E0059 | Tour_Chene_Socle |
| E0060 | Tour_Chene_Etage_1 |
| E0192 | GrandeSalle_Mur_arcature |
| E0193 | GrandeSalle_Mur_niche |
| E0240 | Porterie_Mur_porterie |
| E0256 | Remparts_Mur_A |
| E0257 | Remparts_Mur_C |
| E0322 | Mur_Plein_Plein_1 |
| E0323 | Mur_Plein_Plein_2 |
| E0324 | Mur_Plein_Plein_3 |
| E0325 | Mur_Plein_Plein_4 |
| E0326 | Mur_Plein_Plein_8 |
| E0327 | Mur_Plein_Plein_9 |
| E0328 | Mur_Plein_Plein_10 |
| E0329 | Mur_Haut_Haut_1 |
| E0330 | Mur_Haut_Haut_2 |
| E0331 | Mur_Haut_Haut_3 |
| E0332 | Mur_Haut_Haut_6 |
| E0333 | Mur_Haut_Haut_7 |
| E0334 | Mur_Haut_Haut_8 |
| E0335 | Mur_Haut_Haut_9 |
| E0336 | Mur_Socle_Socle_3 |
| E0337 | Mur_Socle_Socle_4 |
| E0338 | Mur_Socle_Socle_5 |
| E0339 | Mur_Socle_Socle_6 |
| E0015 | Tour_Horloge_Porte |
| E0025 | Tour_Bibliotheque_Porte |
| E0044 | Tour_Heron_Porte |
| E0053 | Tour_Lune_Porte |
| E0063 | Tour_Chene_Porte |
| E0073 | Tour_Cloches_Porte |
| E0083 | Tour_Nord_Porte |
| E0093 | Tour_Sud_Porte |
| E0101 | Tour_Pont_Porte |
| E0111 | Tour_Voliere_Porte |
| E0121 | Tour_Potions_Porte |
| E0139 | Tour_Guet_Porte |
| E0149 | Tour_Vitraux_Porte |
| E0158 | Tour_Musique_Porte |
| E0167 | Tour_Ravin_Porte |
| E0177 | Tour_Escaliers_Porte |
| E0186 | Tour_Jumelle_Porte |
| E0223 | Cloitre_Porte_jardin |
| E0014 | Tour_Horloge_Fenetre |
| E0024 | Tour_Bibliotheque_Fenetre |
| E0034 | Tour_Direction_Fenetre |
| E0043 | Tour_Heron_Fenetre |
| E0052 | Tour_Lune_Fenetre |
| E0062 | Tour_Chene_Fenetre |
| E0072 | Tour_Cloches_Fenetre |
| E0082 | Tour_Nord_Fenetre |
| E0092 | Tour_Sud_Fenetre |
| E0100 | Tour_Pont_Fenetre |
| E0110 | Tour_Voliere_Fenetre |
| E0120 | Tour_Potions_Fenetre |
| E0129 | Tour_Botanique_Fenetre |
| E0138 | Tour_Guet_Fenetre |
| E0148 | Tour_Vitraux_Fenetre |
| E0157 | Tour_Musique_Fenetre |
| E0166 | Tour_Ravin_Fenetre |
| E0176 | Tour_Escaliers_Fenetre |
| E0020 | Tour_Horloge_Toit |
| E0030 | Tour_Bibliotheque_Toit |
| E0039 | Tour_Direction_Toit |
| E0048 | Tour_Heron_Toit |
| E0068 | Tour_Chene_Toit |
| E0078 | Tour_Cloches_Toit |
| E0088 | Tour_Nord_Toit |
| E0096 | Tour_Sud_Toit |
| E0106 | Tour_Pont_Toit |
| E0116 | Tour_Voliere_Toit |
| E0125 | Tour_Potions_Toit |
| E0134 | Tour_Botanique_Toit |
| E0144 | Tour_Guet_Toit |
| E0009 | Tour_Astronomie_Couronne |
| E0017 | Tour_Horloge_Corniche |
| E0019 | Tour_Horloge_Couronne |
| E0027 | Tour_Bibliotheque_Corniche |
| E0029 | Tour_Bibliotheque_Couronne |
| E0036 | Tour_Direction_Corniche |
| E0038 | Tour_Direction_Couronne |
| E0047 | Tour_Heron_Couronne |
| E0055 | Tour_Lune_Corniche |
| E0057 | Tour_Lune_Couronne |
| E0065 | Tour_Chene_Corniche |
| E0067 | Tour_Chene_Couronne |
| E0075 | Tour_Cloches_Corniche |
| E0077 | Tour_Cloches_Couronne |
| E0085 | Tour_Nord_Corniche |
| E0006 | Tour_Astronomie_Contrefort |
| E0016 | Tour_Horloge_Contrefort |
| E0026 | Tour_Bibliotheque_Contrefort |
| E0035 | Tour_Direction_Contrefort |
| E0045 | Tour_Heron_Contrefort |
| E0054 | Tour_Lune_Contrefort |
| E0064 | Tour_Chene_Contrefort |
| E0074 | Tour_Cloches_Contrefort |
| E0208 | Cloitre_Arcade_simple |
| E0209 | Cloitre_Arcade_double |
| E0210 | Cloitre_Arcade_trefle |
| E0251 | Porterie_Voute_passage |
| E0219 | Cloitre_Dalle_rosette |
| E0262 | Remparts_Chemin_ronde |
| I0345 | GrandeSalle_Estrade |
| I0360 | GrandeSalle_Poutre_ange |
| I0362 | GrandeSalle_Arc_porte |
| I0387 | Escaliers_Porte_double |
| I0365 | Escaliers_Volee_droite |
| I0366 | Escaliers_Volee_courbe |
| I0367 | Escaliers_Palier |
| I0368 | Escaliers_Vis |
| E0205 | GrandeSalle_Marches |
| E0008 | Tour_Astronomie_Balcon |
| E0018 | Tour_Horloge_Balcon |
| E0028 | Tour_Bibliotheque_Balcon |
| E0037 | Tour_Direction_Balcon |
| E0046 | Tour_Heron_Balcon |
| E0224 | Viaduc_Pile_basse |
| E0225 | Viaduc_Arc_pointu |
| E0226 | Viaduc_Arc_ruine |
| E0227 | Viaduc_Tympan |
| E0228 | Viaduc_Clef_de_voute |
| I0342 | GrandeSalle_Table_haute |
| I0357 | GrandeSalle_Pupitre |
| I0386 | Escaliers_Console |
| I0395 | Bibliotheque_Table_lecture |
| I0409 | Bibliotheque_Lutrin |
| I0415 | Potions_Table_travail |
| I0397 | Bibliotheque_Fauteuil_cuir |
| I0398 | Bibliotheque_Tabouret_marches |
| I0431 | Potions_Tabouret_potions |
| I0436 | SalonNord_Canape |
| I0364 | GrandeSalle_Dressoir |
| I0389 | Bibliotheque_Etagere_haute |
| I0391 | Bibliotheque_Etagere_chainee |
| I0347 | GrandeSalle_Chenets |
| I0428 | Potions_Four |
| E0252 | Porterie_Torchere |
| I0396 | Bibliotheque_Lampe_verte |

## Restants

aucun
