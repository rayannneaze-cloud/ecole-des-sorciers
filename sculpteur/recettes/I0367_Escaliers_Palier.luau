-- Palier d'escalier : dallage, balustrade sur trois cotes, corniche et consoles
return function(S) local V3=Vector3.new local X,Y,Z=Vector3.xAxis,Vector3.yAxis,Vector3.zAxis local r=S.fab.balcon({ref="I0367",W=12,H=6.6,D=8.8,g=421,teinte="gris",motif=S.motif.spirale,style="colonnettes",hb=3.2,pin=.95,ed=1.0,nc=4,wc=.9,kc=.8,pas=.9}) r.pieces[1].nom="Palier" return r end
