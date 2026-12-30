-- Haut pinacle : fut a niches, gables fleuris, quatre petits clochetons d'angle, fleche a crochets
return function(S) local V3=Vector3.new local o,M=S.atelier("gris",{nb=5,nbas=2,nu=4,graine=14}) local R=S.zrelief(o,S.mat(M),S.medaillon(S.motif.trefle),1.4,1.4,.2) S.pinacle(o,M,V3(),3.0,16,{hs=6.3,crochets=6,R=R,hf=2,tc=.34,rangs=4}) S.leger=true for sx=-1,1,2 do for sz=-1,1,2 do S.pinacle(o,M,V3(sx*1.62,0,sz*1.62),.95,8.6,{hs=5.6,crochets=2,niche=false,sanssocle=false,hf=.8,rangs=2,h=1.4}) end end S.leger=nil
return {ref="E0199",pieces={{nom="Pinacle",objet=o}}} end
