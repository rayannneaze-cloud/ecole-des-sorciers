-- Lambris de chene : quatre travees, plis de serviette, frise de rinceaux, medaillons au calice, corniche et banc de plinthe
return function(S) local V3=Vector3.new local X,Y,Z=Vector3.xAxis,Vector3.yAxis,Vector3.zAxis local o=S.nouveau() local B=S.boiserie(o,"sombre",{nb=3,h=8}) local mt=S.matbois("sombre")
local Rp=S.zrelief(o,mt,S.motif.plis,1.9,4.4,.17,{dens=1}) local Rc=S.zrelief(o,mt,S.medaillon(S.motif.calice),1.7,1.7,.2,{dens=1.5}) local Rf=S.zrelief(o,mt,function(x,y) return S.motif.rinceau(y*.62,x) end,3,1,.12,{dens=1.2}) local n=-Z local zf=.35
S.planches(o,B,V3(6,0,1.0),-X*12,Y*11.8,Z) for s=-1,1,2 do S.planches(o,B,V3(6*s,0,.3),Z*.7,Y*11.8,X*s) end
for i=0,3 do local x=6-i*3 -- vu de face, u va vers -X
	S.panneau(o,B,V3(x,1.5,zf),-X,n,3,5.1,{R=Rp,lb=.34,g=i,n=22,m=6,k=.96}) S.panneau(o,B,V3(x,6.6,zf),-X,n,3,2.6,{R=Rc,garde=true,rond=true,n=24,lb=.34,g=i+9,champ=false}) S.relief(o,Rf,function(a,b,d) return V3(x-1.5-a*.98,9.72+b*.98,zf-.06-d) end,{n=20,m=6,dehors=n}) end
for i=0,4 do local x=-6+i*3 local w=(i==0 or i==4) and .16 or .24 local xx=i==0 and -5.84 or i==4 and 5.84 or x S.boite(o,B.long,V3(xx,5.1,zf-.24),w,3.65,.12,{B=B,ch=.05}) S.tour(o,B.long,{{.0,-.3},{.12,-.22},{.17,0},{.1,.16},{.16,.24},{.0,.4}},6,{c=V3(xx,8.9,zf-.42),r={0,0,.2,.08}}) end
local g=S.PR.socle(.55,1.6) local Zs=S.zpb(o,"sombre",g,5,1) S.barre(o,{nu=B.bout,nw=1},Zs,V3(-6,0,zf),V3(6,0,zf),n,Y,{joint=0,jeu=0,grain=0,long=12}) local gc=S.PR.corniche(.95,1.35) local Zc=S.zpb(o,"sombre",gc,5,1) S.barre(o,{nu=B.bout,nw=1},Zc,V3(-6,10.5,zf),V3(6,10.5,zf),n,Y,{joint=0,jeu=0,grain=0,long=12})
S.planches(o,B,V3(6,9,.52),-X*12,Y*2,-Z) S.boite(o,B.long,V3(0,11.55,.62),6,.3,.38,{B=B,ch=.02}) S.boite(o,B.long,V3(0,.35,.65),6,.35,.34,{B=B,ch=.02}) for i=0,15 do S.boite(o,B.long,V3(-5.62+i*.75,10.42,zf-.22),.14,.16,.2,{B=B,ch=.04,nu=true}) end
return {ref="I0363",pieces={{nom="Lambris",objet=o}}} end
