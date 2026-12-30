-- Couronne de la tour d'Astronomie : seize merlons, quatre pinacles, etoiles
return function(S) local pi=math.pi return S.fab.corniche({ref="E0009",nom="Couronne",D=28,H=12.6,g=301,teinte="sombre",motif=S.motif.etoile,hb=1.2,hc=2.2,n=24,hm=1,creneaux={n=16,h=2.6,plein=.6,ph=pi/16},medailles={{n=16,k=.42,r=.95}},pinacles={n=4,ph=pi/4,w=1.9,hs=3.6,r=.75,cr=3}}) end
