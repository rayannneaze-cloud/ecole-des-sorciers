-- Toit de la tour Nord : pyramide sombre, deux tourelles jumelles, rose des vents forgee
return function(S) local pi=math.pi return S.fab.toit({ref="E0088",R=12.8,H=25.9,g=31,ard="noir",nc=6,teinte="sombre",metal="fer",motif=S.motif.vents,he=2.8,hm=3.4,tourelles={{a=pi/2,r=13.4,y=0,rad=1.8,h=7,hc=6},{a=-pi/2,r=13.4,y=0,rad=1.8,h=7,hc=6}},prof=function(k) return .85*(1-k)+.15*(1-k)^6 end}) end
