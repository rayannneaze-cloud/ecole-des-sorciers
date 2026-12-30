-- Porte de la tour de la Lune : large ebrasement, croissants d'argent, etoiles sur la clef
return function(S) return S.fab.porte({ref="E0053",W=11.9,H=14,D=2.2,g=207,teinte="bleu",motif=S.motif.lune,bois="noir",cadre={ordres=3,l=2.5,cle=S.motif.etoile,rt=.26},vantail={metal="etain",motifmat=function(x,y,sd) return S.metal(x,y,sd,"argent") end,rm=.85}}) end
