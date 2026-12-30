# Planches recapitulatives : 50 modeles par image
import csv,os
from PIL import Image,ImageDraw,ImageFont
R=os.path.dirname(os.path.dirname(os.path.abspath(__file__)));L=[l.split(';') for l in open(R+'/LISTE_200.csv',encoding='utf-8-sig').read().split('\n')[1:] if l]
try: F=ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf',12)
except OSError: F=ImageFont.load_default()
for k in range(4):
    im=Image.new('RGB',(10*220,5*200),(30,32,36));d=ImageDraw.Draw(im)
    for i,c in enumerate(L[k*50:k*50+50]):
        p=Image.open(f'{R}/apercus/{c[1]}.jpg').crop((700,0,1400,560)).resize((220,176),Image.LANCZOS);x,y=i%10*220,i//10*200;im.paste(p,(x,y));d.text((x+4,y+180),c[2].replace('GrandeSalle','GdeSalle')[:30],font=F,fill=(230,230,230))
    im.save(f'{R}/apercus/PLANCHE_{k+1}.jpg',quality=84)
