# Met a jour la colonne Fait et AVANCEMENT.md d'apres les recettes et apercus presents
import csv,os,json,glob
R=os.path.dirname(os.path.dirname(os.path.abspath(__file__)));p=R+'/LISTE_200.csv'
raw=open(p,encoding='utf-8-sig').read();bom=open(p,'rb').read(3)==b'\xef\xbb\xbf'
L=raw.replace('\r\n','\n').rstrip('\n').split('\n');nl='\r\n' if b'\r\n' in open(p,'rb').read() else '\n';out=[L[0]];fait=[];reste=[]
notes=json.load(open(R+'/outils/notes.json')) if os.path.exists(R+'/outils/notes.json') else {}
for l in L[1:]:
    c=l.split(';');ok=os.path.exists(f'{R}/apercus/{c[1]}.jpg') and glob.glob(f'{R}/recettes/{c[1]}_*.luau');c[-1]='oui' if ok else '';out.append(';'.join(c));(fait if ok else reste).append(c)
open(p,'w',encoding='utf-8-sig' if bom else 'utf-8',newline='').write(nl.join(out)+nl)
with open(R+'/AVANCEMENT.md','w') as f:
    f.write(f"# Avancement\n\n**{len(fait)} modèles faits sur {len(L)-1}.** Aperçus dans `apercus/`, modèles 3D dans `glb/` (à ouvrir dans Blender ou à importer dans Roblox Studio), code dans `recettes/`.\n\n## À savoir\n")
    for k,v in notes.items(): f.write(f"- `{k}` : {v}\n")
    f.write("\n## Faits\n\n| Réf | Nom |\n|---|---|\n"+''.join(f"| {c[1]} | {c[2]} |\n" for c in fait)+"\n## Restants\n\n"+(', '.join(c[1]+' '+c[2] for c in reste) or 'aucun')+'\n')
print(len(fait),'faits')
