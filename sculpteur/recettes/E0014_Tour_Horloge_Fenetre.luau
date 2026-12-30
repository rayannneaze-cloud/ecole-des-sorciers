-- Fenetre de la tour de l'Horloge : grand cadran de verre a cheval... un dans chaque battant, ambre et bleu
return function(S) return S.fab.fenetre({ref="E0014",W=11,H=13,D=2.8,g=251,teinte="chaud",motif=S.motif.cadran,cadre={ordres=2,cle=S.motif.cadran,zsaillie=.4},verre={pal="chaud",seuil=.3,rel={{.5,.4,.42},{.68,.74,.16,S.motif.soleil}}}}) end
