-- Execute une recette hors Roblox et ecrit maillages + textures brutes. arg : racine, nom de recette, dossier de sortie, taille de texture
local racine,nom,sortie,T=arg[1],arg[2],arg[3],tonumber(arg[4] or "1024")
Vector2={new=function(x,y) return {X=x,Y=y} end} Vector2.zero=Vector2.new(0,0)
CFrame={new=function(v) return {Position=v} end}
Enum=setmetatable({},{__index=function() return setmetatable({},{__index=function(_,k) return k end}) end})
Content={fromObject=function(o) return o end} task={wait=function() end}
local AS={}
function AS:CreateEditableImage(q) return {Size=q.Size,WritePixelsBuffer=function(s,_,_,b) s.b=b end} end
function AS:CreateEditableMesh() local m={V={},N={},U={},T={}} function m:AddVertex(v) table.insert(m.V,v) return #m.V end function m:AddNormal(v) table.insert(m.N,v) return #m.N end function m:AddUV(v) table.insert(m.U,v) return #m.U end
	function m:AddTriangle(a,b,c) table.insert(m.T,{a,b,c}) return #m.T end function m:SetFaceNormals(f,t) m.T[f].n=t end function m:SetFaceUVs(f,t) m.T[f].u=t end return m end
function AS:CreateMeshPartAsync(m) local at={} return {mesh=m,at=at,SetAttribute=function(_,k,v) at[k]=v end} end
function AS:CreateSurfaceAppearanceAsync(c) return {cartes=c} end
game={GetService=function() return AS end}
local function charge(f) local s=assert(lire(f),"absent : "..f) local fn,e=charger(s,f:match("[^/]+$")) if not fn then error(e,0) end return fn() end
local S=charge(racine.."/Sculpteur.luau") for _,c in {"matieres","formes","motifs","macon","menuiserie","gothique","tour","modeles","etages","meubles"} do if lire(racine.."/communs/"..c..".luau") then charge(racine.."/communs/"..c..".luau")(S) end end
local t0=horloge() local R=charge(racine.."/recettes/"..nom..".luau")
if nom=="PorteReference" then local q=R(S,3.2,7.6,11) R={ref="PorteReference",pieces={{nom="Cadre",objet=q.cadre},{nom="Battant_gauche",objet=q.battant,pos=Vector3.new(-q.a,0,0)},{nom="Battant_droit",objet=q.battant,mir=Vector3.new(-1,1,1),pos=Vector3.new(q.a,0,0)}}} else R=R(S) end
local t1=horloge() local out={} local tex={} local n=0 local mn,mx=Vector3.one*1e9,-Vector3.one*1e9 local tot=0 local bad=0
local function js(v) return string.format("[%.5g,%.5g,%.5g]",v.X,v.Y,v.Z) end
for i,p in ipairs(R.pieces) do local o=p.objet if not o.cartes then local k=S.peindre(o,o.taille or T) print(string.format("  texture %s : %.0f px/stud",p.nom,k)) end
	local id=tex[o.cartes] if not id then n+=1 id=n tex[o.cartes]=id for _,k in {"ColorMap","NormalMap","RoughnessMap","MetalnessMap"} do ecrire(string.format("%s/%d_%s.rgba",sortie,id,k),o.cartes[k].b) end end
	local mp=S.fondre(o,p.nom,p.mir) local m=mp.mesh local c=mp.CFrame.Position+(p.pos or Vector3.zero) local nt=#m.T local b=buffer.create(nt*3*32) local k=0 local mauvais=0
	for _,t in m.T do local A,B,C=m.V[t[1]],m.V[t[2]],m.V[t[3]] local fn=(B-A):Cross(C-A) local s=0 for q=1,3 do local v,nn,u=m.V[t[q]],m.N[t.n[q]],m.U[t.u[q]] if v~=v or nn~=nn or u.X~=u.X then error("NaN dans "..p.nom) end s+=fn:Dot(nn) local w=v+c mn=mn:Min(w) mx=mx:Max(w) for _,x in {v.X,v.Y,v.Z,nn.X,nn.Y,nn.Z,u.X,u.Y} do buffer.writef32(b,k,x) k+=4 end end if s<0 then mauvais+=1 end end
	if mauvais>0 then print("  !! "..mauvais.." faces dont la normale contredit le sens ("..p.nom..")") end if nt>20000 or #m.V>60000 then print("  !! TROP LOURD "..p.nom.." "..nt) end
	ecrire(string.format("%s/p%d.bin",sortie,i),b) tot+=nt local vv={} out[i]=string.format('{"nom":"%s","tex":%d,"T":%d,"pos":%s,"tris":%d}',p.nom,id,o.T,js(c),nt) print(string.format("  %s : %d triangles, %d sommets",p.nom,nt,#m.V)) end
local vs={} for _,v in R.vues or {} do vs[#vs+1]=string.format('{"oeil":%s,"cible":%s,"seul":"%s"}',js(v[1]),js(v[2]),v.seul or "") end
ecrire(sortie.."/infos.json",string.format('{"ref":"%s","nom":"%s","min":%s,"max":%s,"tris":%d,"pieces":[%s],"vues":[%s]}',R.ref,nom,js(mn),js(mx),tot,table.concat(out,","),table.concat(vs,",")))
local d=mx-mn print(string.format("%s : %.1f x %.1f x %.1f (y min %.2f, centre %.2f %.2f) %d triangles, forme %.1fs peinture %.1fs",nom,d.X,d.Y,d.Z,mn.Y,(mn.X+mx.X)/2,(mn.Z+mx.Z)/2,tot,t1-t0,horloge()-t1))
