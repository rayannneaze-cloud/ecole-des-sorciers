-- Couronne de la tour des Cloches : quatre clochetons d'angle, merlons ajoures
return function(S) local pi=math.pi return S.fab.corniche({ref="E0077",nom="Couronne",D=28,H=12.9,g=327,teinte="gris",motif=S.motif.cloche,hb=1.0,hc=2.2,n=24,hm=1,creneaux={n=20,h=2.0,plein=.5,ph=pi/20},medailles={{n=20,k=.45,r=.8}},pinacles={n=4,ph=pi/4,w=2.3,hs=4.0,r=.9,cr=3,niche=true}}) end
