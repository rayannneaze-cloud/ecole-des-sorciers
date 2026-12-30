-- Socle de la tour d'Astronomie : tube habitable, dix pilastres, medaillons a l'etoile, large empattement mouluré
-- OUVERTURES : ajouter p. ex. {a=0,l=3.2,h=11,y=0} (angle, demi-largeur, hauteur, appui) pour percer une porte
return function(S) local OUVERTURES={} return S.fab.tour({ref="E0001",D=26,H=13.4,g=51,teinte="sombre",motif=S.motif.etoile,bas=3,deb=1.35,socle={1.3,2.6},ouvertures=OUVERTURES,bandes={{.84,"larmier",.6,.8},{1,"corniche",.75,1.1}},pilastres={n=10,w=1.7,d=.75,y0=.17,y1=.86,ph=math.pi/10},medailles={{n=10,y=.56,r=1.75}}}) end
