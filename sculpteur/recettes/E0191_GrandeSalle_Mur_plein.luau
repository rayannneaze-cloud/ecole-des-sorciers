-- Travee pleine de la grande salle : deux belles faces, contrefort central a ressauts, larmiers, arcature aveugle et medaillons au calice
return function(S) local V3=Vector3.new local X,Y,Z=Vector3.xAxis,Vector3.yAxis,Vector3.zAxis local o,M=S.atelier("gris",{nb=10,nbas=4,nu=4,graine=21}) local W=23.5 local zf,zr=2.6,5.8
S.mur(o,M,{W=W,y1=24,zf=zf,zr=zr,h=1.25,long=2.6,graine=4,bas=3,h2=1.6,long2=3.2,abime=.05})
local Zs=S.zpr(o,M,S.PR.socle(.55,2.1),2.4,2) S.barre(o,M,Zs,V3(-W/2,0,zf),V3(W/2,0,zf),-Z,Y,{}) local Zl=S.zpr(o,M,S.PR.larmier(.55,.8),2.4,2) for _,y in {8.6,16.4} do S.barre(o,M,Zl,V3(-W/2,y,zf),V3(W/2,y,zf),-Z,Y,{graine=y}) end local Zc=S.zpr(o,M,S.PR.corniche(1,1.5),2.4,2) S.barre(o,M,Zc,V3(-W/2,22.5,zf),V3(W/2,22.5,zf),-Z,Y,{}) local Zi=S.zpr(o,M,S.PR.larmier(.4,.7),2.4,1) S.barre(o,M,Zi,V3(-W/2,15.6,zr),V3(W/2,15.6,zr),Z,Y,{}) S.barre(o,M,Zs,V3(-W/2,0,zr),V3(W/2,0,zr),Z,Y,{})
S.contrefort(o,M,{zm=zf,graine=9,bas=3,etages={{7.6,8.2,4.2},{15,5.4,3.5},{20.2,2.8,2.9}}}) 
local R=S.zrelief(o,S.mat(M),S.medaillon(S.motif.calice),2.2,2.2,.3) local n=-Z for c=-1,1,2 do for i=0,1 do local x=c*(4.8+i*3.9) S.niche(o,M,V3(x,10.0,zf-.06),n,1.45,5.7,.3) end S.medaille(o,R,V3(c*6.8,19.5,zf-.1),n,1.6,{n=16}) S.medaille(o,R,V3(c*6,19.4,zr+.1),Z,1.5,{n=16}) end S.medaille(o,R,V3(0,12,zf-5.5),n,1.15,{n=16})
return {ref="E0191",pieces={{nom="Mur",objet=o}}} end
