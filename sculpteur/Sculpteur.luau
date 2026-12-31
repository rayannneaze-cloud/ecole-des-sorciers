-- Sculpteur : modeles 3D fabriques par le code (forme + texture couleur, relief, rugosite, metal), sans IA 3D
local AS=game:GetService("AssetService") local V3=Vector3.new local S={} local ns=math.noise
function S.hh(a,b) local x=math.sin(a*127.1+(b or 0)*311.7)*43758.5453 return x-math.floor(x) end local hh=S.hh
local function fbm(x,y,z) return ns(x,y,z)*.55+ns(x*2.1,y*2.1,z+7.3)*.3+ns(x*4.3,y*4.3,z+3.1)*.15 end S.fbm=fbm
local function mix(a,b,k) return a+(b-a)*k end S.mix=mix
local function cl(x) return math.clamp(x,0,1) end
-- matieres : renvoient r,g,b,hauteur(studs),rugosite,metal
function S.pierre(x,y,seed,ton) local f=fbm(x*.9,y*.9,seed) local g=ns(x*6.5,y*6.5,seed) local gf=ns(x*17,y*17,seed) local k=ton*(1+.38*f+.13*g+.12*gf)
	local r,v,b=112*k,108*k,100*k local h=.055*f+.018*g+.008*gf local p=ns(x*4.2,y*4.2,seed+20) if p>.34 then local q=cl((p-.34)*6) h-=.05*q k=1-.45*q r*=k v*=k b*=k end
	local c=math.abs(ns(x*.55,y*.55,seed+40)+.25*ns(x*2.6,y*2.6,seed+41)) if c<.018 then local q=1-c/.018 h-=.045*q r*=1-.6*q v*=1-.6*q b*=1-.6*q end
	local l=fbm(x*.7,y*.7,seed+60) if l>.2 then local q=cl((l-.2)*3)*.45 r=mix(r,118*ton,q) v=mix(v,121*ton,q) b=mix(b,96*ton,q) end return r,v,b,h,228,0 end
function S.bois(u,v,seed,ton) local w=u+.22*fbm(u*.8,v*.16,seed) local rg=math.sin(w*24+4.5*ns(v*.2,u*1.6,seed)) local fin=ns(u*34,v*1.25,seed) local tf=ns(u*80,v*3,seed+2) local k=cl(.42+.2*rg+.42*fin+.2*tf+.3*fbm(u*.7,v*.35,seed+9))
	local r,g,b=mix(34,104,k)*ton,mix(24,75,k)*ton,mix(17,50,k)*ton local h=.010*rg+.02*fin+.006*tf local c=ns(u*8.5,v*.42,seed+5) if c>.4 then local q=cl((c-.4)*9) h-=.035*q r*=1-.7*q g*=1-.7*q b*=1-.7*q end
	local d=fbm(u*1.1,v*.5,seed+13) if d<-.12 then local q=cl((-.12-d)*4)*.5 r=mix(r,30,q) g=mix(g,28,q) b=mix(b,24,q) end return r,g,b,h,196,0 end
function S.fer(x,y,seed) local f=fbm(x*1.6,y*1.6,seed) local d=ns(x*5.5,y*5.5,seed) local g=ns(x*18,y*18,seed) local k=1+.45*f+.25*d+.2*g local r,v,b=50*k,50*k,54*k local h=.03*d+.008*g local ru=fbm(x*2.2,y*2.2,seed+30) local me=150 local ro=125 if ru>.1 then local q=cl((ru-.1)*4)*.75 r=mix(r,96+30*g,q) v=mix(v,55+18*g,q) b=mix(b,32,q) me=mix(me,10,q) ro=mix(ro,235,q) h+=.012*q*g end return r,v,b,h,ro,me end
function S.nouveau() return {zones={},v={},t={}} end
function S.zone(o,w,h,f) local z={w=w,h=h,f=f} table.insert(o.zones,z) return z end
-- grille de points : as,bs fractions (0..1) de la zone ; pos(a,b) point ; dehors(p) direction sortante
function S.grille(o,z,as,bs,pos,dehors) local P={} local N={} local na,nb=#as,#bs for i=1,na do P[i]={} N[i]={} for j=1,nb do P[i][j]=pos(as[i],bs[j]) N[i][j]=Vector3.zero end end
	local som=0 local F={} for i=1,na-1 do for j=1,nb-1 do local a,b,c,d=P[i][j],P[i+1][j],P[i+1][j+1],P[i][j+1] local n=(c-a):Cross(d-b) som+=n:Dot(dehors((a+c)/2)) F[#F+1]={i,j,n} end end local s=som>=0 and 1 or -1
	for _,f in F do local i,j,n=f[1],f[2],f[3]*s for _,q in {{i,j},{i+1,j},{i+1,j+1},{i,j+1}} do N[q[1]][q[2]]+=n end end
	local I={} for i=1,na do I[i]={} for j=1,nb do local n=N[i][j] o.v[#o.v+1]={p=P[i][j],n=n.Magnitude>1e-9 and n.Unit or Vector3.yAxis,z=z,a=as[i],b=bs[j]} I[i][j]=#o.v end end
	for i=1,na-1 do for j=1,nb-1 do local a,b,c,d=I[i][j],I[i+1][j],I[i+1][j+1],I[i][j+1] if s>0 then o.t[#o.t+1]={a,b,c} o.t[#o.t+1]={a,c,d} else o.t[#o.t+1]={a,c,b} o.t[#o.t+1]={a,d,c} end end end end
-- detache dans un nouvel objet ce qui a ete ajoute apres le point nv,nt ; la peinture reste commune (peindre o d'abord)
function S.detacher(o,nv,nt) local q=setmetatable({v={},t={}},{__index=o}) for i=nv+1,#o.v do q.v[i-nv]=o.v[i] o.v[i]=nil end for i=nt+1,#o.t do local t=o.t[i] q.t[i-nt]={t[1]-nv,t[2]-nv,t[3]-nv} o.t[i]=nil end return q end
-- copie symetrique de tout ce qui existe deja
function S.symetrie(o,k) local n0,t0=#o.v,#o.t for i=1,n0 do local v=o.v[i] o.v[#o.v+1]={p=v.p*k,n=v.n*k,z=v.z,a=v.a,b=v.b} end local inv=k.X*k.Y*k.Z<0 for i=1,t0 do local t=o.t[i] o.t[#o.t+1]=inv and {t[1]+n0,t[3]+n0,t[2]+n0} or {t[1]+n0,t[2]+n0,t[3]+n0} end end
-- texture : range les zones dans un carre puis peint chaque pixel
function S.peindre(o,T) T=T or 1024 local L={} for i,z in o.zones do L[i]=z end table.sort(L,function(a,b) return a.h>b.h end) local k=170 local pad=4
	while true do local x,y,lh=pad,pad,0 local ok=true for _,z in L do local w,h=math.ceil(z.w*k),math.ceil(z.h*k) if x+w+pad>T then x=pad y+=lh+pad*2 lh=0 end if w+2*pad>T or y+h+pad>T then ok=false break end z.x,z.y,z.pw,z.ph=x,y,w,h x+=w+pad*2 lh=math.max(lh,h) end if ok then break end k*=.98 end
	local C,Nm,Ro,Me=buffer.create(T*T*4),buffer.create(T*T*4),buffer.create(T*T*4),buffer.create(T*T*4) for i=0,T*T-1 do buffer.writeu32(C,i*4,0xFF303234) buffer.writeu32(Nm,i*4,0xFFFF8080) buffer.writeu32(Ro,i*4,0xFFE0E0E0) buffer.writeu32(Me,i*4,0xFF000000) end local cpt=0
	for _,z in L do local pw,ph=z.pw,z.ph local H=table.create(pw*ph,0) local c1=buffer.create(pw*ph*8) for y=0,ph-1 do for x=0,pw-1 do local r,g,b,h,ro,me=z.f((x+.5)/pw*z.w,(y+.5)/ph*z.h) local i=y*pw+x H[i+1]=h buffer.writeu8(c1,i*8,math.clamp(r,0,255)) buffer.writeu8(c1,i*8+1,math.clamp(g,0,255)) buffer.writeu8(c1,i*8+2,math.clamp(b,0,255)) buffer.writeu8(c1,i*8+3,math.clamp(ro,0,255)) buffer.writeu8(c1,i*8+4,math.clamp(me,0,255)) end cpt+=pw if cpt>24000 then cpt=0 task.wait() end end
		for y=-3,ph+2 do local yy=math.clamp(y,0,ph-1) for x=-3,pw+2 do local xx=math.clamp(x,0,pw-1) local i=yy*pw+xx local dx=(H[yy*pw+math.min(xx+1,pw-1)+1]-H[yy*pw+math.max(xx-1,0)+1])*k*.5 local dy=(H[math.min(yy+1,ph-1)*pw+xx+1]-H[math.max(yy-1,0)*pw+xx+1])*k*.5 local l=1/math.sqrt(dx*dx+dy*dy+1) local j=((z.y+y)*T+z.x+x)*4
			for q=0,2 do buffer.writeu8(C,j+q,buffer.readu8(c1,i*8+q)) end buffer.writeu8(Nm,j,math.clamp(127.5-dx*l*127,0,255)) buffer.writeu8(Nm,j+1,math.clamp(127.5+dy*l*127,0,255)) buffer.writeu8(Nm,j+2,math.clamp(127.5+l*127,0,255)) local ro,me=buffer.readu8(c1,i*8+3),buffer.readu8(c1,i*8+4) for q=0,2 do buffer.writeu8(Ro,j+q,ro) buffer.writeu8(Me,j+q,me) end end end task.wait() end
	local function im(b) local i=AS:CreateEditableImage({Size=Vector2.new(T,T)}) i:WritePixelsBuffer(Vector2.zero,i.Size,b) return Content.fromObject(i) end
	o.T=T o.k=k o.cartes={ColorMap=im(C),NormalMap=im(Nm),RoughnessMap=im(Ro),MetalnessMap=im(Me)} return k end
-- fabrique le MeshPart ; mir = Vector3 de symetrie
function S.fondre(o,nom,mir,fid) mir=mir or Vector3.one local mn,mx=V3(1e9,1e9,1e9),V3(-1e9,-1e9,-1e9) for _,v in o.v do local p=v.p*mir mn=mn:Min(p) mx=mx:Max(p) end local c=(mn+mx)/2 local em=AS:CreateEditableMesh() local A,B,C={},{},{}
	for i,v in o.v do A[i]=em:AddVertex(v.p*mir-c) B[i]=em:AddNormal(v.n*mir) local z=v.z C[i]=em:AddUV(Vector2.new((z.x+v.a*z.pw)/o.T,(z.y+v.b*z.ph)/o.T)) end local inv=mir.X*mir.Y*mir.Z<0 local n=0
	for _,t in o.t do local a,b,d=t[1],t[2],t[3] if inv then b,d=d,b end if (o.v[b].p-o.v[a].p):Cross(o.v[d].p-o.v[a].p).Magnitude>1e-7 then local f=em:AddTriangle(A[a],A[b],A[d]) em:SetFaceNormals(f,{B[a],B[b],B[d]}) em:SetFaceUVs(f,{C[a],C[b],C[d]}) n+=1 end end
	local p=AS:CreateMeshPartAsync(Content.fromObject(em),{CollisionFidelity=fid or Enum.CollisionFidelity.Box}) p.Name=nom p.Size=mx-mn p.Anchored=true p.CanTouch=false p.Material=Enum.Material.SmoothPlastic local s=AS:CreateSurfaceAppearanceAsync(o.cartes) s.Parent=p p.CFrame=CFrame.new(c) p:SetAttribute("Triangles",n) return p end
function S.suite(a,b,n) local t={} for i=0,n do t[i+1]=a+(b-a)*i/n end return t end
-- tige ronde le long d'une courbe
function S.tige(o,z,f,n,r,cote) cote=cote or 6 local as,bs=S.suite(0,1,n),S.suite(0,1,cote) local function base(a) local p=f(a) local d=(f(math.min(1,a+.01))-f(math.max(0,a-.01))) d=d.Magnitude>0 and d.Unit or Vector3.xAxis local u=Vector3.zAxis local w=d:Cross(u).Unit return p,u,w end S.grille(o,z,as,bs,function(a,b) local p,u,w=base(a) local t=b*2*math.pi local rr=type(r)=="function" and r(a) or r return p+u*math.cos(t)*rr+w*math.sin(t)*rr end,function(q) local m,md=nil,1e9 for i=0,n*2 do local c=f(i/(n*2)) local e=(c-q).Magnitude if e<md then m,md=c,e end end return q-m end) end
return S
