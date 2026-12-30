-- Couronne de la tour de la Lune : merlons arrondis en quartiers, pinacles
return function(S) local pi=math.pi return S.fab.corniche({ref="E0057",nom="Couronne",D=28,H=13.1,g=319,teinte="bleu",motif=S.motif.lune,hb=1.3,hc=2.3,n=24,hm=1,creneaux={n=12,h=2.6,plein=.66},medailles={{n=12,k=.42,r=1.0,ph=pi/12}},pinacles={n=6,ph=pi/12,w=1.6,hs=3.8,r=.7,cr=2}}) end
