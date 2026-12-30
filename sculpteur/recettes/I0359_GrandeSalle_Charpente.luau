-- Ferme de charpente a blochets : arbaletriers, entrait retrousse, poincon a pendentif, aisseliers courbes, ferrures
return function(S) local V3=Vector3.new local X,Y,Z=Vector3.xAxis,Vector3.yAxis,Vector3.zAxis local o=S.nouveau() local B=S.boiserie(o,"sombre",{nb=4,h=10,w=2.4,lw=1.1,lh=7}) local zm=S.metaux(o,"fer",3,1) local mt=S.matbois("sombre") local function P(a,b,w,h,op) op=op or {} op.B=B op.ch=op.ch or .09 op.nu=op.nu S.poutre(o,B.long,a,b,w,h,op) end
local H=21.2 local function pente(x) return H-.5-(13-0)*0-math.abs(x)*1.42 end
for c=-1,1,2 do P(V3(-.0*c,H-.55,0),V3(12.55*c,H-.55-12.55*1.42,0),1.1,1.5) P(V3(.35*c,H-1.95,0),V3(12.4*c,H-3.55-11.9*1.3,0),.8,.5)
	P(V3(13*c,4.2,0),V3(5.6*c,4.2,0),1.25,1.3) P(V3(6.4*c,4.7,0),V3(6.4*c,12.3,0),1.05,1.05,{up=X}) P(V3(12.4*c,0,0),V3(12.4*c,4.0,0),1.1,1.1,{up=X})
	local function arc(x0,y0,x1,y1,b,n,w,h) local L={} for i=0,n do local t=i/n local x=x0+(x1-x0)*t local y=y0+(y1-y0)*t local k=math.sin(t*math.pi)*b local dx,dy=(x1-x0),(y1-y0) local l=math.sqrt(dx*dx+dy*dy) local q=V3((x+dy/l*k)*c,y-dx/l*k*1,0) L[i+1]=q end S.cintre(o,B,L,w,h,Z,{ch=.08}) end
	arc(12.1,.7,6.7,3.7,-1.1,6,.62,.75) arc(6.0,5.4,.9,13.6,-1.9,8,.62,.8) arc(6.1,8.4,4.6,12.7,-.3,3,.5,.55)
	-- pendentif tourne sous le poteau
	S.tourne(o,B,{{0,2.05},{.22,2.15},{.42,2.4},{.3,2.62},{.5,2.8},{.62,3.05},{.62,3.6}},10,V3(6.4*c,0,0)) for s=-1,1,2 do for _,q in {{6.4,4.2},{12.1,4.2},{6.4,12.2},{9.5,7.4}} do S.boule(o,zm,V3(q[1]*c,q[2],s*(q[2]==4.2 and .64 or .56)),Z*s,.2,{n=7}) end S.boite(o,zm,V3(6.4*c,4.2,s*.65),.42,.16,.03,{W=2,ch=.02}) S.boite(o,zm,V3(6.4*c,4.9,s*.56),.14,.8,.03,{W=2,ch=.02}) end
	for _,q in {{11.2,5.2-.35},{7.4,10.1},{3.2,16.1}} do local x=q[1] local y=H-.55-x*1.42+.98 S.boite(o,B.long,V3(x*c,y,0),.42,.5,2.85,{B=B,ch=.07,X=V3(.5757,-.8177*c,0)*1,Y=V3(.8177*c,.5757,0),Z=Z}) end end
P(V3(-7.2,12.7,0),V3(7.2,12.7,0),1.15,1.25) P(V3(0,11.4,0),V3(0,H-.6,0),1.1,1.1,{up=X}) P(V3(-2.9,16.6,0),V3(2.9,16.6,0),.8,.85) S.boite(o,B.long,V3(0,H-.05,0),.5,.52,2.85,{B=B,ch=.08})
S.tourne(o,B,{{0,9.5},{.2,9.62},{.5,9.95},{.3,10.25},{.62,10.5},{.78,10.85},{.78,11.5}},10,V3())
local R=S.zrelief(o,mt,S.medaillon(S.motif.calice),2,2,.3) for s=-1,1,2 do S.medaille(o,R,V3(0,12.75,s*.6),Z*s,1.05,{bord=.1}) end
return {ref="I0359",pieces={{nom="Charpente",objet=o}}} end
