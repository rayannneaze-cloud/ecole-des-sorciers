# Assemble maillages + textures bruts en un GLB (textures JPEG). Usage : glb.py dossier sortie.glb
import sys,json,struct,io,os
import numpy as np
from PIL import Image
d,out=sys.argv[1:3]; I=json.load(open(d+'/infos.json')); bl=[];off=0;views=[];acc=[];meshes=[];nodes=[];mats=[];imgs=[];texs=[];done={}
def add(b,target=None):
    global off
    b=b+b'\0'*(-len(b)%4); v={"buffer":0,"byteOffset":off,"byteLength":len(b)}
    if target: v["target"]=target
    views.append(v); bl.append(b); off+=len(b); return len(views)-1
def image(im,q):
    f=io.BytesIO(); im.save(f,'JPEG',quality=q,subsampling=0 if q>85 else 2,optimize=True); imgs.append({"bufferView":add(f.getvalue()),"mimeType":"image/jpeg"}); texs.append({"source":len(imgs)-1,"sampler":0}); return len(texs)-1
def lire(i,k,T): return np.fromfile(f'{d}/{i}_{k}.rgba',np.uint8).reshape(T,T,4)[...,:3]
for i,p in enumerate(I['pieces']):
    t=p['tex'];T=p['T']
    if t not in done:
        c,n,r,m=[lire(t,k,T) for k in("ColorMap","NormalMap","RoughnessMap","MetalnessMap")]
        orm=np.stack([np.full((T,T),255,np.uint8),r[...,0],m[...,0]],-1)
        mats.append({"name":f"mat{t}","pbrMetallicRoughness":{"baseColorTexture":{"index":image(Image.fromarray(c),84)},"metallicRoughnessTexture":{"index":image(Image.fromarray(orm).resize((T//2,T//2),Image.BOX),82)}},"normalTexture":{"index":image(Image.fromarray(n),84)}}); done[t]=len(mats)-1
    a=np.fromfile(f'{d}/p{i+1}.bin',np.float32).reshape(-1,8); u,inv=np.unique(a,axis=0,return_inverse=True); inv=inv.reshape(-1)
    ty=(5125,np.uint32) if len(u)>65535 else (5123,np.uint16)
    vp=add(u[:,:3].tobytes(),34962);vn=add(u[:,3:6].tobytes(),34962);vu=add(u[:,6:8].tobytes(),34962);vi=add(inv.astype(ty[1]).tobytes(),34963); k=len(acc)
    acc+=[{"bufferView":vp,"componentType":5126,"count":len(u),"type":"VEC3","min":u[:,:3].min(0).tolist(),"max":u[:,:3].max(0).tolist()},{"bufferView":vn,"componentType":5126,"count":len(u),"type":"VEC3"},{"bufferView":vu,"componentType":5126,"count":len(u),"type":"VEC2"},{"bufferView":vi,"componentType":ty[0],"count":len(inv),"type":"SCALAR"}]
    meshes.append({"name":p['nom'],"primitives":[{"attributes":{"POSITION":k,"NORMAL":k+1,"TEXCOORD_0":k+2},"indices":k+3,"material":done[t]}]}); nodes.append({"name":p['nom'],"mesh":i,"translation":p['pos']})
g={"asset":{"version":"2.0","generator":"Sculpteur"},"scene":0,"scenes":[{"nodes":list(range(len(nodes)))}],"nodes":nodes,"meshes":meshes,"materials":mats,"textures":texs,"images":imgs,"samplers":[{"magFilter":9729,"minFilter":9987}],"accessors":acc,"bufferViews":views,"buffers":[{"byteLength":off}]}
j=json.dumps(g,separators=(',',':')).encode(); j+=b' '*(-len(j)%4); b=b''.join(bl)
open(out,'wb').write(struct.pack('<III',0x46546C67,2,12+8+len(j)+8+len(b))+struct.pack('<II',len(j),0x4E4F534A)+j+struct.pack('<II',len(b),0x004E4942)+b)
