-- Bougie flottante : cire coulante sur une coupelle de bronze ciselee ; flamme en piece separee
return function(S) local V3=Vector3.new local o=S.nouveau() local zc=S.cires(o) local zm=S.metaux(o,"bronze",2,1) local zn=S.metaux(o,"fer",1,1)
S.tour(o,zm,{{.0,.02},{.5,0},{.62,.06},{.45,.16},{.5,.24},{1.05,.36},{1.36,.56},{1.44,.62},{1.42,.70},{1.3,.68},{1.0,.52},{.0,.47}},22,{r={0,0,1,1},rep=4}) S.bougie(o,zc,zn,V3(0,.46,0),.62,1.5,{n=14,coulures=7})
S.tour(o,zc,{{.0,.60},{.95,.50},{.98,.56},{.8,.66},{.6,.70}},14,{r={0,.7,1,1},rep=2,rayon=function(r,t) return r*(1+.09*math.sin(t*3)+.05*math.sin(t*7+1)) end}) local L={} for i=0,10 do local a=i/10*4.4 L[i+1]=V3(1.32+.27*math.sin(a),.58+.27*(1-math.cos(a))-.15,0) end S.tube(o,zm,L,.055,6)
local f=S.nouveau() S.flamme(f,S.zflamme(f),V3(.03,1.98,0),.62) f.taille=128 return {ref="I0350",pieces={{nom="Bougie",objet=o},{nom="Flamme",objet=f}}} end
