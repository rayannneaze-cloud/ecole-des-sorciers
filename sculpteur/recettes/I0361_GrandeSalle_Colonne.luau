-- Pile fasciculee de la grande salle : huit fuseaux, bague, chapiteau a deux rangs de crochets
return function(S) local V3=Vector3.new local o,M=S.atelier("gris",{nb=1,nbas=0,nu=5,graine=11}) S.pilier(o,M,V3(),20,{nl=8,D=1.5,rs=.67,rc=1.68,bague=true,bas=3,hb=2.6,hc=3.0,hz=14.4,feuilles=16,rangs=1,dens=1})
return {ref="I0361",pieces={{nom="Colonne",objet=o}}} end
