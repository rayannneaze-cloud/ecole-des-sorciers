-- Porte de la tour des Cloches : cloches de bronze en relief, gros clous
return function(S) return S.fab.porte({ref="E0073",W=10.1,H=14,D=2.7,g=211,teinte="gris",motif=S.motif.cloche,cadre={ordres=2,cle=S.motif.cloche,crochets=3},vantail={metal="bronze",motifmat=function(x,y,sd) return S.metal(x,y,sd,"bronze") end,rm=.9,clous={.03,.12,.21,.4,.49,.58,.76,.85,.94}}}) end
