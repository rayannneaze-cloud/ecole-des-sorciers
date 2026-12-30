-- Mur de soubassement 5 : gargouilles d'ecoulement et cascade de mousse
return function(S) local V3=Vector3.new return S.fab.mur({ref="E0338",W=16,H=13.3,D=5.2,g=163,teinte="vert",mousse=.3,motif=S.motif.heron,bas=8,ep=3.2,talus={1.2,3.2},bandes={{12.2,"corniche",.6,1.1}},plus=function(o,M,zf) for i=-1,1 do S.gargouille(o,M,V3(i*5,9.6,zf+.5),-Vector3.zAxis,1.9,{pas=.2}) end end}) end
