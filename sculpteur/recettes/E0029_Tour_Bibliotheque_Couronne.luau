-- Couronne de la tour de la Bibliotheque : parapet haut a arcatures, huit pinacles
return function(S) local pi=math.pi return S.fab.corniche({ref="E0029",nom="Couronne",D=27.7,H=14.2,g=309,teinte="gris",motif=S.motif.livre,hb=1.2,hc=2.2,n=24,hm=1,creneaux={n=16,h=2.0,plein=.5,ph=pi/16},arcatures={{n=16,y=.12,h=.72,l=.95}},pinacles={n=8,ph=pi/8,w=1.7,hs=5,r=.7,cr=3}}) end
