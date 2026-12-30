-- Couronne de la tour de l'Horloge : parapet a douze heures, merlons larges
return function(S) local pi=math.pi return S.fab.corniche({ref="E0019",nom="Couronne",D=27.8,H=10.8,g=305,teinte="chaud",motif=S.motif.cadran,hb=1,hc=1.9,n=24,stc=2,hm=.9,creneaux={n=12,h=2.2,plein=.55},medailles={{n=12,k=.45,r=.85,ph=pi/12}}}) end
