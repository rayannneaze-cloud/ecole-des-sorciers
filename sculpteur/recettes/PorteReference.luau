-- Porte gothique a deux battants, fabriquee par le Sculpteur. a = demi-largeur du passage, ys = depart de l'arc
return function(S,a,ys,graine) local V3=Vector3.new local hh,fbm,mix=S.hh,S.fbm,S.mix local ns=math.noise local sin,cos,pi=math.sin,math.cos,math.pi local suite=S.suite
local R=2*a local cxx=R-a local fm=math.acos(cxx/R) local Larc=R*fm local Ltot=ys+Larc local yap=ys+R*sin(fm)
-- point du bord du passage a la distance s, et direction sortante (cote droit, x>0)
local function bord(s) if s<=ys then return V3(a,s,0),V3(1,0,0) end local f=(s-ys)/R return V3(-cxx+R*cos(f),ys+R*sin(f),0),V3(cos(f),sin(f),0) end
local function grain(p,k) k=k or .03 return V3(ns(p.X*1.7,p.Y*1.7,p.Z*1.7+3)+.5*ns(p.X*5,p.Y*5,p.Z*5),ns(p.X*1.7+9,p.Y*1.7,p.Z*1.7)+.5*ns(p.X*5+9,p.Y*5,p.Z*5),ns(p.X*1.7,p.Y*1.7+17,p.Z*1.7)+.5*ns(p.X*5,p.Y*5+17,p.Z*5))*k end
------------------------------------------------ CADRE
local o=S.nouveau() local zav,zar=-1.35,.5
local prof={{0,.42},{0,-.42}} -- profil : n (vers l'exterieur), z
local G={ {{.06,.5},{0,.42},{0,-.42},{.05,-.48},{.3,-.5},{.34,-.55}}, {}, {}, {{1.62,zav+.08},{1.7,zav},{2.12,zav},{2.24,zav+.12},{2.24,zar-.1},{2.14,zar},{1.0,zar},{.06,zar}} }
for i=0,8 do local t=pi*1.5+ (i/8)*-pi*1.25 table.insert(G[2],{.66+.32*cos(t+pi*.75),-.78+.30*sin(t+pi*.75)}) end
do G[2]={} for i=0,8 do local t=pi-(-.25+1.35*i/8)*pi*.9 G[2][#G[2]+1]={.66+.32*cos(t),-.72-.32*math.max(-.55,sin(t))} end end
G[3]={{.98,-.66},{1.02,-.74}} for i=0,6 do local t=i/6*pi/2 G[3][#G[3]+1]={1.04+.58*(1-cos(t)),-.78-(-zav-.08-.78)*sin(t)} end
local blocs={} do local s=0 local i=0 while s<ys-.01 do i+=1 local l=1.0+.75*hh(i,graine) if ys-s-l<.8 then l=ys-s end blocs[#blocs+1]={s,s+l} s+=l end local nv=5 for j=0,nv-1 do blocs[#blocs+1]={ys+Larc*j/nv,ys+Larc*(j+1)/nv} end end
local function bloc(s) for i,b in blocs do if s<b[2] or i==#blocs then return i,b end end end
local demi={} for cote=-1,1,2 do local cs=cote==-1 and 100 or 0
 for gi,g in G do local T={0} for i=2,#g do T[i]=T[i-1]+math.sqrt((g[i][1]-g[i-1][1])^2+(g[i][2]-g[i-1][2])^2) end local Lt=T[#g]
  local function prf(t) for i=2,#g do if t<=T[i]+1e-6 then local k=(t-T[i-1])/(T[i]-T[i-1]) return mix(g[i-1][1],g[i][1],k),mix(g[i-1][2],g[i][2],k) end end return g[#g][1],g[#g][2] end
  local z=S.zone(o,Ltot,Lt,function(x,y) local i,b=bloc(x) local n,zz=prf(y) local d=math.min(x-b[1],b[2]-x) local sd=graine+i*7.7+cs+gi local r,v,bl,h,ro,me=S.pierre(x,y+gi*9,sd,.80+.34*hh(i,cs+graine))
   if hh(i,cs+5)>.5 then h+=.007*sin((x*.8+y)*30+3*ns(x*2,y*2,sd)) end local ao=mix(.52,1,math.clamp((-zz+.3)/1.3,0,1)) if zz>.45 then ao=.95 end if gi==1 then ao*=.9 end
   local e=.075+.03*ns(x*3,y*3,sd) if d<e then local q=1-d/e h-=.07*q ao*=1-.62*q end local pt=bord(x) local py=pt.Y+(x>ys and n*.6 or 0) local bas=math.clamp((2.6-py)/2.6+.5*fbm(x*.8,y*.8,sd),0,1)*.55 r=mix(r,54,bas) v=mix(v,50,bas) bl=mix(bl,39,bas)
   local cl2=1+.16*ns(x*.5,y*2.2,sd+3) return r*ao*cl2,v*ao*cl2,bl*ao*cl2,h,ro,me end)
  local bs={} for i=1,#g do bs[i]=T[i]/Lt end
  local function centre(p) local m,md=nil,1e9 for q=0,40 do local pp,nn=bord(Ltot*q/40) local c=V3(pp.X*cote,pp.Y,0)+V3(nn.X*cote,nn.Y,0)*1.15+V3(0,0,-.35) local e=(c-p).Magnitude if e<md then m,md=c,e end end return p-m end
  local function place(s,t,retrait,dec) local n,zz=prf(t) n=mix(n,1.15,retrait) zz=mix(zz,-.4,retrait) local p,d=bord(s) local q=p+d*(n+dec.X)+V3(0,0,zz+dec.Z) return V3(q.X*cote,q.Y,q.Z) end
  for i,b in blocs do local L=b[2]-b[1] local m=.10/L local dec=V3((hh(i,cs+1)-.5)*.05,0,(hh(i,cs+2)-.5)*.07) S.grille(o,z,{b[1]/Ltot,(b[1]+.09)/Ltot,(b[1]+L*.36)/Ltot,(b[1]+L*.68)/Ltot,(b[2]-.09)/Ltot,b[2]/Ltot},bs,function(aa,bb) local s=aa*Ltot local e=math.min(s-b[1],b[2]-s) local r=e<.05 and .10 or 0 local p=place(s,bb*Lt,r,dec) return p+grain(p+V3(i*3,0,0),.045) end,centre) end
  S.grille(o,z,suite(0,1,26),bs,function(aa,bb) return place(aa*Ltot,bb*Lt,.09,Vector3.zero) end,centre) end end
-- bloc mouluré : profil vertical {hauteur, debord}
local function moulu(x0,x1,z0,z1,pf,sd,cote,ton) local H=pf[#pf][1] local tour={{x0,z1},{x0,z0},{x1,z0},{x1,z1}} for f=1,4 do local A,B=tour[f],tour[f%4+1] local L=math.abs(B[1]-A[1])+math.abs(B[2]-A[2])+.3 local z=S.zone(o,L,H,function(x,y) local r,v,b,h,ro,me=S.pierre(x,y,sd+f*3,ton) local dd=0 for i=2,#pf do if y<=pf[i][1] then dd=mix(pf[i-1][2],pf[i][2],(y-pf[i-1][1])/math.max(1e-4,pf[i][1]-pf[i-1][1])) break end end local ao=.68+.32*math.clamp(dd/.3+.3,0,1) local bas=math.clamp(1-(pf.y0+y)/2.6+.4*fbm(x,y,sd),0,1)*.5 return mix(r,54,bas)*ao,mix(v,50,bas)*ao,mix(b,39,bas)*ao,h,ro,me end)
   local bs={} for i,q in ipairs(pf) do bs[i]=q[1]/H end S.grille(o,z,{0,.05,.35,.65,.95,1},bs,function(aa,bb) local y=bb*H local d=0 for i=1,#pf do if math.abs(pf[i][1]-y)<1e-4 then d=pf[i][2] break end end local function ex(P) local sx=P[1]==x0 and -1 or 1 local sz=P[2]==z0 and -1 or 1 return P[1]+sx*(sx==-1 and d*.35 or d),P[2]+sz*(sz==1 and d*.25 or d) end local ax,az=ex(A) local bx,bz=ex(B) local p=V3(mix(ax,bx,aa)*cote,pf.y0+y,mix(az,bz,aa)) return p+grain(p,.03) end,function(p) return p-V3((x0+x1)/2*cote,p.Y,(z0+z1)/2) end) end
  for _,ht in {0,H} do local d=ht==0 and pf[1][2] or pf[#pf][2] local z=S.zone(o,x1-x0+.6,z1-z0+.6,function(x,y) local r,v,b,h,ro,me=S.pierre(x,y,sd+31,ton) return r*.85,v*.85,b*.85,h,ro,me end) S.grille(o,z,{0,.5,1},{0,.5,1},function(aa,bb) local p=V3(mix(x0-d*.35,x1+d,aa)*cote,pf.y0+ht,mix(z0-d,z1+d*.25,bb)) return p+grain(p,.03) end,function() return V3(0,ht==0 and -1 or 1,0) end) end end
for cote=-1,1,2 do local socle={{0,.34},{.95,.34},{1.05,.30},{1.12,.20},{1.2,.24},{1.32,.24},{1.44,.12},{1.6,.03}} socle.y0=0 moulu(a+.02,a+2.2,zav,zar,socle,graine+50+cote,cote,.84)
 local imp={{0,.02},{.12,.10},{.2,.10},{.34,.2},{.46,.34},{.56,.38},{.78,.38},{.86,.32},{.9,.2}} imp.y0=ys-.55 moulu(a+.02,a+2.2,zav,zar,imp,graine+60+cote,cote,.98) end
-- clef de voute et son etoile
do local y0,y1=yap-.22,yap+2.62 local function larg(y) return .46+.44*(y-y0)/(y1-y0) end local zf=-1.72 local H=y1-y0 local function faceav(ay) return zf+.0 end
 local z=S.zone(o,2,H,function(x,y) local r,v,b,h,ro,me=S.pierre(x,y,graine+80,1.0) return r,v,b,h,ro,me end) local bs={0,.05,.5,.95,1} S.grille(o,z,{0,.08,.5,.92,1},bs,function(aa,bb) local y=y0+bb*H local e=(aa==0 or aa==1 or bb==0 or bb==1) and .09 or 0 local p=V3((aa*2-1)*larg(y),y,zf+e) return p+grain(p,.03) end,function() return V3(0,0,-1) end)
 for c=-1,1,2 do local zz=S.zone(o,2.3,H,function(x,y) local r,v,b,h,ro,me=S.pierre(x,y,graine+82+c,.85) return r*.85,v*.85,b*.85,h,ro,me end) S.grille(o,zz,{0,.5,1},bs,function(aa,bb) local y=y0+bb*H local p=V3(c*larg(y),y,mix(zf+.09,.56,aa)) return p+grain(p,.03) end,function() return V3(c,0,0) end) end
 for _,q in {{y0,-1},{y1,1}} do local zz=S.zone(o,1.8,2.3,function(x,y) local r,v,b,h,ro,me=S.pierre(x,y,graine+85,.9) return r*.8,v*.8,b*.8,h,ro,me end) S.grille(o,zz,{0,.5,1},{0,.5,1},function(aa,bb) local p=V3((aa*2-1)*larg(q[1]),q[1],mix(zf+.09,.56,bb)) return p+grain(p,.03) end,function() return V3(0,q[2],0) end) end
 local zz=S.zone(o,1.8,H,function(x,y) local r,v,b,h,ro,me=S.pierre(x,y,graine+88,.95) return r,v,b,h,ro,me end) S.grille(o,zz,{0,.5,1},{0,.5,1},function(aa,bb) local y=y0+bb*H return V3((aa*2-1)*larg(y),y,.56) end,function() return V3(0,0,1) end) end
local function etoile(ob,z,c,r,h,nb,cr) local as={} for i=0,nb*2 do as[i+1]=i/(nb*2) end S.grille(ob,z,as,{0,.12,1},function(aa,bb) local i=math.floor(aa*nb*2+.5) local t=aa*2*pi+pi/2 local rr=(i%2==0) and r*((i%4==0 or nb<6) and 1 or .72) or r*cr local k=1-bb if bb==.12 then k=.97 end return c+V3(cos(t)*rr*k,sin(t)*rr*k,bb==0 and 0 or bb==.12 and -h*.35 or -h) end,function() return V3(0,0,-1) end) end
local ze=S.zone(o,3,.9,function(x,y) local r,v,b,h,ro,me=S.pierre(x,y,graine+90,1.05) local q=.62+.42*y/.9 return r*q,v*q,b*q,h*.6,ro,me end) etoile(o,ze,V3(0,yap+1.35,-1.72),.66,.24,8,.46)
for i,b in blocs do local s=(b[1]+b[2])/2 if s>ys+.3 or (s>2.1 and s<ys-1 ) then for cote=-1,1,2 do local p,d=bord(s) local q=p+d*1.93 if not (s>Ltot-1.0) then etoile(o,ze,V3(q.X*cote,q.Y,zav+.03),.21,.13,8,.45) end end end end
------------------------------------------------ BATTANT (cote gauche vu dans son repere : x=0 charniere, x=W milieu)
local b=S.nouveau() local j=.03 local W=a-.02 local function topd(d) return ys+math.sqrt(math.max(0,R*R-(d+a)^2)) end local function top(x) return topd(a-x) end
local zst,zpl=-.27,-.13 local function lisse() return V3(0,0,-1) end
local function boisz(w,h,sd,ton,hor,ao) return S.zone(b,w,h,function(x,y) local r,g,bl,hh2,ro,me if hor then r,g,bl,hh2,ro,me=S.bois(y,x,sd,ton) else r,g,bl,hh2,ro,me=S.bois(x,y,sd,ton) end local q=ao and ao(x,y) or 1 return r*q,g*q,bl*q,hh2,ro,me end) end
-- planches
do local x0,x1=.42,W-.42 local np=4 local lp=(x1-x0)/np local as={} for i=0,np-1 do for _,q in {0,.045,.10,.5,.90,.955} do as[#as+1]=(i+q)/np end end as[#as+1]=1 local H=top(x1)
 local z=S.zone(b,x1-x0,H,function(x,y) local i=math.floor(x/lp) local u=x-i*lp local d=math.min(u,lp-u) local r,g,bl,h,ro,me=S.bois(x+i*3.7,y+i*5,graine+i*11,.80+.34*hh(i,graine+3)) local q=1 if d<.07 then q=.3+.7*d/.07 h-=.03*(1-d/.07) end local xm=math.min(x,x1-x0-x) q*=.55+.45*math.clamp(xm/.28,0,1) for _,yy in {1.35,5.1,5.95} do q*=.62+.38*math.clamp(math.abs(y-yy)/.22,0,1) end local bas=math.clamp(1-y/3+.5*fbm(x,y*.6,graine),0,1)*.4 return mix(r*q,30,bas),mix(g*q,27,bas),mix(bl*q,22,bas),h,ro,me end)
 local bs={0,.12,.25,.4,.55,.7,.82,.92,1} S.grille(b,z,as,bs,function(aa,bb) local u=aa*np local fr=u-math.floor(u+1e-6) local d=math.min(fr,1-fr) local x=x0+aa*(x1-x0) return V3(x,math.min(bb*H,top(x)-.18),d<.02 and zpl+.055 or zpl) end,lisse) end
-- montant courbe cote charniere
local function poly(w,zf) return {{0,0},{0,zf+.07},{.07,zf},{w-.09,zf},{w,zf+.08},{w,zpl+.02}} end
local function lpoly(p) local T={0} for i=2,#p do T[i]=T[i-1]+math.sqrt((p[i][1]-p[i-1][1])^2+(p[i][2]-p[i-1][2])^2) end return T end
local function barre(p,L,nb2,f,zfn,deh) local T=lpoly(p) local Lp=T[#T] local as={} for i=1,#p do as[i]=T[i]/Lp end local z=zfn(Lp,L) S.grille(b,z,as,suite(0,1,nb2),function(aa,bb) local q for i=1,#p do if math.abs(as[i]-aa)<1e-6 then q=p[i] end end return f(q[1],q[2],bb) end,deh) end
local usure=function(x,y) return 1+.18*math.max(0,ns(x*1.3,y*.7,3)) end
barre(poly(.56,zst),Ltot,30,function(m,z,v) local p,d=bord(v*(Ltot)) local q=p-d*(m+j) return V3(math.min(a-q.X,W),q.Y,z) end,function(w,h) return boisz(w,h,graine+101,.98,false,usure) end,lisse)
barre(poly(.5,zst-.02),yap,20,function(m,z,v) local x=W-m return V3(x,v*(top(x)-j*1.2),z) end,function(w,h) return boisz(w,h,graine+107,1.05,false,usure) end,lisse)
barre({{0,0},{0,zst+.09},{.07,zst+.02},{1.26,zst+.02},{1.35,zst+.10},{1.35,zpl+.02}},W,6,function(m,z,v) return V3(.02+v*(W-.02),m+.0,z) end,function(w,h) return boisz(w,h,graine+113,.86,true,function(x,y) return .7+.3*math.clamp(x/1.2,0,1) end) end,lisse)
barre({{0,zpl+.02},{0,zst+.10},{.08,zst+.02},{.77,zst+.02},{.85,zst+.10},{.85,zpl+.02}},W,6,function(m,z,v) return V3(.02+v*(W-.02),5.1+m,z) end,function(w,h) return boisz(w,h,graine+119,1.0,true,usure) end,lisse)
-- ferrures
local zf2=S.zone(b,3.2,1.1,function(x,y) local r,g,bl,h,ro,me=S.fer(x,y,graine+7) local d=math.min(y,1.1-y) local q=.72+.28*math.clamp(d/.18,0,1) return r*q,g*q,bl*q,h,ro,me end) local zc=S.zone(b,1.1,.5,function(x,y) local r,g,bl,h,ro,me=S.fer(x*1.5,y*1.5,graine+9) local q=.55+.6*y/.5 return r*q,g*q,bl*q,h*.5,ro,me end) local zt=S.zone(b,2.2,.45,function(x,y) return S.fer(x,y,graine+17) end)
local function clou(c,r) S.grille(b,zc,suite(0,1,8),{0,.4,.75,1},function(aa,bb) local t=aa*2*pi local k=cos(bb*pi/2) return c+V3(cos(t)*r*k,sin(t)*r*k,-sin(bb*pi/2)*r*.75) end,lisse) end
for _,y0 in {2.75,7.15} do local L=2.62 local function hw(x) if x<.2 then return .30 end local k=L-.72 if x<k then return mix(.27,.15,(x-.2)/(k-.2)) end local t=(x-k)/.72 return t<.12 and mix(.15,.10,t/.12) or t<.45 and mix(.10,.27,sin((t-.12)/.33*pi/2)) or .27*(1-(t-.45)/.55)^.85 end
 S.grille(b,zf2,suite(0,1,24),{0,.02,.14,.86,.98,1},function(aa,bb) local x=aa*L local w=math.max(.004,hw(x)) local q=bb*2-1 local e=(bb==0 or bb==1) and zpl+.02 or (bb==.02 or bb==.98) and zst-.03 or zst-.075 return V3(x+.05,y0+math.clamp(q*1.04,-1,1)*w,e) end,lisse)
 for _,c in {-1,1} do S.tige(b,zt,function(t) local x=L-1.05 local an=-pi/2*c+c*t*pi*1.62 local r=.36*(1-.62*t) return V3(x+.02+.40*t*0+cos(an)*r,y0+c*(.50)+sin(an)*r,zpl-.09) end,14,function(t) return .062*(1-.35*t) end,6) end
 for _,x in {.24,.8,1.36} do clou(V3(x+.05,y0,zst-.07),.095) end end
for k=0,2 do clou(V3(.62+k*(W-1.24)/2,.62,zst+.03),.13) clou(V3(.62+k*(W-1.24)/2,5.53,zst+.03),.12) end for _,y in {1.9,4.3,6.4,8.4,9.8} do if y<top(.3)-.4 or y<ys then clou(V3(.30,y,zst+.01),.085) end end for _,y in {2.0,3.4,4.7,6.6,8.2,9.6,11} do if y<yap-1.6 then clou(V3(W-.25,y,zst-.01),.085) end end
etoile(b,zc,V3(W*.56,ys+1.75,zpl),.56,.19,8,.42)
local an=V3(W-.25,5.62,zst-.02) S.grille(b,zc,suite(0,1,12),{0,.15,.6,1},function(aa,bb) local t=aa*2*pi local k=bb==0 and 1 or bb==.15 and .95 or bb==.6 and .5 or 0 return an+V3(cos(t)*.24*k,sin(t)*.24*k,bb==0 and 0 or bb==.15 and -.05 or bb==.6 and -.10 or -.15) end,lisse)
S.tige(b,zt,function(t) local q=t*2*pi return an+V3(sin(q)*.34,-.30+cos(q)*.34,-.15-.05*cos(q)) end,18,.05,6)
S.symetrie(b,V3(1,1,-1)) -- l'arriere est aussi soigne que l'avant
return {cadre=o,battant=b,a=a,W=W,ys=ys,yap=yap} end
