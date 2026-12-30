-- Toit de la tour Sud : grand cone doux couleur de terre, soleil de laiton
return function(S) return S.fab.toit({ref="E0096",R=16.8,H=23,g=33,ard="brun",motif=S.motif.soleil,metal="laiton",he=2.4,hm=3.6,pas=1.5,lw=1.6,pointe=1.3,prof=function(k) return (1-k)^1.05 end}) end
