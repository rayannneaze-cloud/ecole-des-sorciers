-- Mur plein 1 : deux contreforts fins, larmier et assises regulieres
return function(S) return S.fab.mur({ref="E0322",W=16,H=12.8,D=5.9,g=131,motif=S.motif.trefle,bas=2.5,ep=3,bandes={{0,"socle",.4,1.6},{7.6,"larmier",.45,.7},{11.7,"corniche",.6,1.1}},contreforts={{x=-5,e={{.45,2.0,2.2},{.86,1.2,1.8}}},{x=5,e={{.45,2.0,2.2},{.86,1.2,1.8}}}},medailles={{xs={0},y=9.7,r=1.15}}}) end
