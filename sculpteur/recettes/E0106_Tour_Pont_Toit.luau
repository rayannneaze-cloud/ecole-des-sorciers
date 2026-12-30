-- Toit de la tour du Pont : comble allonge en croupe, deux lucarnes de guet
return function(S) local pi=math.pi return S.fab.toit({ref="E0106",R=14,H=21.6,g=35,ard="gris",nc=8,ex=1.27,ez=1,motif=S.motif.pont,motifl=S.motif.pont,he=2.2,hm=2.8,lucarnes={{a=0,r=10.6,y=3.6,w=1.9,h=3.6},{a=pi,r=10.6,y=3.6,w=1.9,h=3.6}},prof=function(k) return .8*(1-k)+.2*(1-k)^5 end}) end
