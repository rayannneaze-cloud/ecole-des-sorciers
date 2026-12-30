-- Toit de la tour de la Bibliotheque : large cone bas, six lucarnes de lecture, livre ouvert au sommet
return function(S) local pi=math.pi local L={} for i=0,5 do L[i+1]={a=i*pi/3,r=12.2,y=3.6,w=1.8,h=3.8} end return S.fab.toit({ref="E0030",R=16.8,H=25.1,g=23,ard="gris",motif=S.motif.livre,motifl=S.motif.livre,he=2.4,hm=3,lucarnes=L,prof=function(k) return (1-k)^1.15 end}) end
