-- Toit de la tour du Chene : bardeaux bruns, deux tourelles, feuille de chene au sommet
return function(S) local pi=math.pi return S.fab.toit({ref="E0068",R=13,H=25.7,g=29,ard="brun",bois="chene",teinte="brun",motif=S.motif.chene,he=2.6,hm=3.2,pointe=.6,tourelles={{a=pi/2,r=14.1,y=0,rad=1.65,h=6.4},{a=-pi/2,r=14.1,y=0,rad=1.65,h=6.4}},prof=function(k) return (1-k)^1.3*.8+.2*(1-k)^6 end}) end
