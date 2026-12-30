-- Matieres communes (couleur, relief en studs, rugosite, metal) et zones de texture reutilisables
return function(S) local ns,sin,cos,pi,abs,min,max,floor=math.noise,math.sin,math.cos,math.pi,math.abs,math.min,math.max,math.floor local hh,fbm,mix=S.hh,S.fbm,S.mix
local function cl(x) return x<0 and 0 or x>1 and 1 or x end S.cl=cl
function S.ss(a,b,x) local t=cl((x-a)/(b-a)) return t*t*(3-2*t) end local ss=S.ss
-- zone a densite relative : dens=1 normale, 2 = deux fois plus de pixels par stud
function S.zd(o,w,h,dens,f) return S.zone(o,w*dens,h*dens,function(x,y) local r,g,b,z,ro,me=f(x/dens,y/dens) return r,g,b,z*dens,ro,me end) end
S.TEINTE={gris={97,96,93},sombre={76,78,83},chaud={108,99,84},bleu={79,87,98},vert={86,92,80},brun={97,87,75},clair={114,110,102},noir={58,58,62}}
-- roche taillee : t={r,v,b}, opt : mousse 0..1, use 0..1, taille (coups de ciseau) 0..1
function S.roc(x,y,sd,ton,t,op) op=op or {} local f=fbm(x*.8,y*.8,sd) local g=ns(x*5.3,y*5.3,sd+3) local gf=ns(x*15,y*15,sd+5) local k=ton*(1+.34*f+.12*g+.13*gf) local te=ns(x*.6,y*.6,sd+11)
	local r,v,b=t[1]*k*(1+.07*te),t[2]*k,t[3]*k*(1-.09*te) local h=.05*f+.017*g+.008*gf local ro=226
	local p=ns(x*7.5,y*7.5,sd+20)+.3*ns(x*2,y*2,sd+22) if p>.42 then local q=cl((p-.42)*7) h-=.028*q local e=1-.42*q r*=e v*=e b*=e end
	local ta=op.taille or .5 if ta>0 then local m=cl(ns(x*.9,y*.9,sd+31)*2.2+.35)*ta local s=sin((x*.75+y)*21+3.2*ns(x*1.7,y*1.7,sd+33)) h+=.0065*s*m local e=1+.045*s*m r*=e v*=e b*=e end
	local mf=ns(x*.37,y*.37,sd+50) if mf>.0 then local c=abs(ns(x*.62,y*.62,sd+40)+.28*ns(x*2.4,y*2.4,sd+41)+.08*ns(x*8,y*8,sd+42)) local lw=.012+.02*mf if c<lw then local q=(1-c/lw)*cl(mf*6) h-=.04*q local e=1-.58*q r*=e v*=e b*=e end end
	local l=ns(x*2.3,y*2.3,sd+60)+.5*ns(x*7,y*7,sd+61) if l>.52 then local q=cl((l-.52)*5)*.45 r=mix(r,136*ton,q) v=mix(v,136*ton,q) b=mix(b,112*ton,q) h+=.004*q end
	local mo=op.mousse or 0 if mo>0 then local m=fbm(x*1.1,y*1.1,sd+70)+.35*ns(x*6,y*6,sd+71)+mo-.55 if m>0 then local q=cl(m*3.2)*.85 local n2=ns(x*22,y*22,sd+72) r=mix(r,(50+22*n2)*1,q) v=mix(v,57+24*n2,q) b=mix(b,31+10*n2,q) h+=.022*q*(1+n2) ro=mix(ro,250,q) end end
	return r,v,b,h,ro,0 end
-- pierre isolee avec bords uses et joint : x,y dans [0,w]x[0,h]
function S.cellPierre(w,h,sd,t,op) op=op or {} local jo=op.joint or .045 local tn=.80+.40*hh(sd,3.1) return function(x,y) local n1=ns(x*2.6,y*2.6,sd+80) local n2=ns(x*8,y*8,sd+81) local dx,dy=min(x,w-x),min(y,h-y) local d=min(dx,dy) if dx<.3 and dy<.3 then d=.3-math.sqrt((.3-dx)^2+(.3-dy)^2) end d+=.035*n1+.018*n2
	local r,v,b,z,ro,me=S.roc(x+sd*3.3,y+sd*1.7,sd,tn,t,op) if d<jo then local g=ns(x*16,y*16,sd+7) local k=.56+.12*g+.22*max(0,d/jo) return mix(t[1],70,.5)*k,mix(t[2],66,.5)*k,mix(t[3],58,.5)*k,-.075+.012*g,245,0 end
	local e=d-jo local q=ss(0,.16,e) local usure=1+.16*ss(.02,.1,e)*(1-ss(.1,.24,e)) z-=.06*(1-q)*(1-q) local a=(.70+.30*q)*usure return r*a,v*a,b*a,z,ro,me end end
-- jeu de pierres : cellules (hautes, basses moussues) et une grande surface nue. nt = nombre de cellules
function S.pierres(o,t,op) op=op or {} t=type(t)=="string" and S.TEINTE[t] or t local M={t=t,op=op,c={},bas={},sd=op.graine or 5} local dens=op.dens or 1 local lw,lh=op.lw or 2.3,op.lh or 1.15
	for i=1,op.nb or 12 do local w=lw*(.62+.72*((i*.618)%1)) local z=S.zd(o,w,lh,dens,S.cellPierre(w,lh,M.sd+i*7.13,t,op)) table.insert(M.c,{z=z,w=w,h=lh}) end
	for i=1,op.nbas or 4 do local w=lw*(.7+.6*((i*.618)%1)) local z=S.zd(o,w,lh,dens,S.cellPierre(w,lh,M.sd+100+i*7.13,t,{mousse=.62,taille=op.taille,joint=op.joint})) table.insert(M.bas,{z=z,w=w,h=lh}) end
	local nw=op.nu or 5 M.nw=nw M.nu=S.zd(o,nw,nw,op.densnu or dens,function(x,y) return S.roc(x,y,M.sd+200,1,t,op) end) return M end
function S.cellule(M,w,h,r,bas) local L=bas and M.bas or M.c if #L==0 then L=M.c end local m,md=L[1],1e9 for k=0,3 do local c=L[floor(hh(r,k+.7)*#L)+1] local e=abs(math.log((w/h)/(c.w/c.h))) if e<md then m,md=c,e end end return m.z end
-- rectangle au hasard dans une zone nue de cote W (studs) pour une surface w x h
function S.coin(W,w,h,r) local k=1/max(W,w,h) local da,db=w*k,h*k local a,b=hh(r,1.3)*(1-da),hh(r,8.9)*(1-db) return a,b,a+da,b+db end
-- bois vieilli : le fil suit y
S.BOIS={chene={104,75,50},sombre={74,52,35},rouge={98,58,40},gris={96,86,72},noir={52,42,34},miel={122,88,54}}
function S.boisv(x,y,sd,ton,t) local w=x+.2*fbm(x*.8,y*.16,sd) local rg=sin(w*20+4.2*ns(y*.2,x*1.6,sd)) local fin=ns(x*30,y*1.1,sd) local tf=ns(x*70,y*2.6,sd+2) local k=cl(.45+.19*rg+.42*fin+.2*tf+.3*fbm(x*.7,y*.35,sd+9)) local e=ton*(.36+.68*k) local r,g,b=t[1]*e,t[2]*e*(.97+.04*k),t[3]*e*(.94+.06*k) local h=.009*rg+.018*fin+.006*tf
	local c=ns(x*8.5,y*.42,sd+5) if c>.42 then local q=cl((c-.42)*9) h-=.03*q local m=1-.68*q r*=m g*=m b*=m end
	local nx,ny=x*.55,y*.17 local kn=ns(nx*1.7,ny*3.1,sd+44) if kn>.62 then local q=cl((kn-.62)*8) local rr=.75+.25*sin(kn*90) r*=mix(1,.55*rr,q) g*=mix(1,.5*rr,q) b*=mix(1,.5*rr,q) h+=.008*rr*q end
	local d=fbm(x*1.1,y*.5,sd+13) if d<-.12 then local q=cl((-.12-d)*4)*.45 r=mix(r,28,q) g=mix(g,25,q) b=mix(b,21,q) end return r,g,b,h,192+18*fin,0 end
-- jeu de bois : B.long (fil dans la hauteur), planches a bords assombris, bout de fil
function S.boiserie(o,t,op) op=op or {} t=type(t)=="string" and S.BOIS[t] or t local B={t=t,c={},sd=op.graine or 9} local d=op.dens or 1 local W,H=op.w or 2.6,op.h or 9 B.W=W B.H=H
	B.long=S.zd(o,W,H,d,function(x,y) return S.boisv(x,y,B.sd,.98,t) end)
	for i=1,op.nb or 5 do local w,h=op.lw or .9,op.lh or 6 local sd=B.sd+i*9.7 local tn=.82+.34*hh(sd,1) table.insert(B.c,{w=w,h=h,z=S.zd(o,w,h,d,function(x,y) local r,g,b,z,ro,me=S.boisv(x,y,sd,tn,t) local e=min(x,w-x)+.012*ns(y*2,x*3,sd) local e2=min(y,h-y) e=min(e,e2) local q=ss(0,.085,e) local a=.3+.7*q a*=1+.14*ss(.05,.1,e)*(1-ss(.1,.2,e)) return r*a,g*a,b*a,z-.03*(1-q),ro,me end)}) end
	B.bout=S.zd(o,1,1,d,function(x,y) local dx,dy=x-.42,y-.6 local r0=math.sqrt(dx*dx+dy*dy)+.03*ns(x*4,y*4,B.sd) local a=sin(r0*70) local g=ns(x*22,y*22,B.sd) local k=.5+.13*a+.16*g return t[1]*k,t[2]*k,t[3]*k,.006*a+.004*g,225,0 end) return B end
-- metaux : fer forge, or terni, plomb, bronze, etain
function S.metal(x,y,sd,g) if g=="fer" then return S.fer(x,y,sd) end local C=({laiton={148,112,54},bronze={104,78,48},plomb={72,74,78},etain={112,112,110},cuivre={122,74,50},argent={140,138,132}})[g] local f=fbm(x*1.8,y*1.8,sd) local d=ns(x*6,y*6,sd+1) local gf=ns(x*19,y*19,sd+2) local k=.92+.32*f+.16*d+.1*gf local r,v,b=C[1]*k,C[2]*k,C[3]*k local ro,me=104+30*f+20*gf,205 local s=fbm(x*2.6,y*2.6,sd+30)+.2*gf if s>.08 then local q=cl((s-.08)*3.4)*.72 local vt=(g=="bronze" or g=="cuivre" or g=="laiton") and ns(x*1.4,y*1.4,sd+37)>.12 local R=vt and {58,74,60} or {38,31,23} r=mix(r,R[1],q) v=mix(v,R[2],q) b=mix(b,R[3],q) me=mix(me,30,q) ro=mix(ro,215,q) end return r,v,b,.02*d+.006*gf,ro,me end
function S.metaux(o,g,w,h,op) op=op or {} return S.zd(o,w or 2,h or 2,op.dens or 1,function(x,y) return S.metal(x*(op.ech or 1),y*(op.ech or 1),op.graine or 7,g) end) end
-- tissu tisse use ; motif(x,y)->0..1 brode en fil terni
function S.tissu(x,y,sd,t,m,t2) local tr=sin(x*95)*sin(y*95) local f=fbm(x*.7,y*.7,sd) local g=ns(x*26,y*26,sd) local k=.86+.34*f+.1*g+.09*tr local pl=ns(x*1.1,y*.25,sd+4) k*=1+.16*pl local r,v,b=t[1]*k,t[2]*k,t[3]*k local h=.004*tr+.02*pl if m and m>0 then local br=.8+.3*sin((x+y)*60)+.2*g r=mix(r,t2[1]*br,m) v=mix(v,t2[2]*br,m) b=mix(b,t2[3]*br,m) h+=.02*m end local d=fbm(x*1.3,y*1.3,sd+21) if d>.22 then local q=cl((d-.22)*3)*.5 r=mix(r,34,q) v=mix(v,29,q) b=mix(b,24,q) end return r,v,b,h,242,0 end
function S.cuir(x,y,sd,t) local c=abs(ns(x*7,y*7,sd))+abs(ns(x*15,y*15,sd+3))*.6 local f=fbm(x*.9,y*.9,sd+5) local pl=abs(ns(x*1.3,y*1.3,sd+8)+.3*ns(x*4,y*4,sd+9)) local q=cl(1-pl/.03) local k=(.8+.4*f+.28*c)*(1-.45*q) local u=ns(x*2,y*2,sd+12) if u>.3 then k*=1+(u-.3)*1.1 end return t[1]*k,t[2]*k,t[3]*k,.03*c-.02*q,150+50*c,0 end
function S.cire(x,y,sd) local f=fbm(x*2,y*2,sd) local g=ns(x*9,y*2,sd) local k=.9+.2*f+.08*g return 176*k,158*k,118*k,.02*g,150,0 end
function S.braise(x,y,sd) local f=fbm(x*3,y*3,sd) local c=abs(ns(x*3.4,y*3.4,sd+4)) local q=cl(1-c/.14) return mix(34+30*f,214,q),mix(30+26*f,88,q*q),mix(28+22*f,24,q*q),.06*f-.03*q,235,0 end
-- verre ancien : couleur c, bulles et stries
function S.verre(x,y,sd,c) local f=fbm(x*1.6,y*1.6,sd) local st=ns(x*1.2,y*9,sd+2) local g=ns(x*13,y*13,sd+3) local k=.78+.5*f+.16*st+.1*g local s=fbm(x*2.4,y*2.4,sd+9) local r,v,b=c[1]*k,c[2]*k,c[3]*k if s>.14 then local q=cl((s-.14)*3)*.55 r=mix(r,30,q) v=mix(v,29,q) b=mix(b,24,q) end return r,v,b,.018*f+.006*st,62+60*cl(s*3),28 end
S.VERRE={bleu={34,52,96},nuit={24,32,64},vert={38,78,52},ambre={148,98,36},rouge={112,30,30},violet={76,42,84},gris={92,98,92},paille={134,122,84},turq={36,84,88},rose={128,70,68}}
end
