"""Norb without his hat, so that the other ones have somewhere to go. Paints the fedora out of face-norb.webp: the wall goes on
behind him, and there's hair under there after all, combed back to where it's tied. The numbers are where things are on the
picture at 960 across.
    python art/src/build_bare_norb.py
"""
import math, pathlib, random
import numpy as np
from PIL import Image, ImageDraw, ImageFilter
S=4; K=303/960*S
ART=pathlib.Path(__file__).resolve().parents[2]/'game/art'
src=Image.open(ART/'face-norb.webp').convert('RGB')
W,H=src.size
P=lambda pts:[(x*K,y*K) for x,y in pts]
def smooth(pts,closed=True,n=10):
    out=[];L=len(pts)
    for i in range(L if closed else L-1):
        g=lambda j: pts[j%L] if closed else pts[max(0,min(L-1,j))]
        a,b,c,d=g(i-1),g(i),g(i+1),g(i+2)
        for k in range(n):
            t=k/n
            out.append(tuple(.5*(2*b[q]+(c[q]-a[q])*t+(2*a[q]-5*b[q]+4*c[q]-d[q])*t*t+(3*b[q]-a[q]-3*c[q]+d[q])*t**3) for q in (0,1)))
    if not closed: out.append(pts[-1])
    return out
def mask(poly,soft=0):
    m=Image.new('L',(W*S,H*S),0); ImageDraw.Draw(m).polygon(P(poly),fill=255)
    m=m.resize((W,H),Image.BOX); return m.filter(ImageFilter.GaussianBlur(soft)) if soft else m
a=np.asarray(src).astype(float)
# what the hat covers
hat=[(-5,-5),(965,-5),(965,215),(905,250),(860,290),(822,296),(815,287),(778,284),(772,262),(748,246),(735,214),(700,206),(600,199),(500,207),(430,221),(392,243),(372,262),(335,276),(282,296),(252,322),(232,356),(224,398),(212,412),(150,402),(85,372),(80,300),(-5,290)]
hm=np.asarray(mask(hat)).astype(float)/255
# the wall behind him: a smooth fit, and the grain of what's there
yy,xx=np.mgrid[0:H,0:W]/303.0
wall=(a[:,:,0]<45)&(a[:,:,1]>45)&(a[:,:,2]>45)&(a[:,:,1]>a[:,:,0]*1.8)
f=np.stack([np.ones_like(xx),xx,yy,xx*xx,yy*yy,xx*yy],-1)
co,*_=np.linalg.lstsq(f[wall],a[wall],rcond=None); fit=f@co
res=(a-fit)[2:50,246:300]
gr=np.zeros_like(a); t=np.concatenate([res,res[::-1]],0); t=np.concatenate([t,t[:,::-1]],1)
for y in range(0,H,t.shape[0]):
    for x in range(0,W,t.shape[1]):
        q=gr[y:y+t.shape[0],x:x+t.shape[1]]; q[:]=t[:q.shape[0],:q.shape[1]]
back=fit+np.clip(gr,-9,9)
o=a*(1-hm[...,None])+back*hm[...,None]
im=Image.fromarray(np.clip(o,0,255).astype('uint8'))
big=im.resize((W*S,H*S),Image.BICUBIC); d=ImageDraw.Draw(big); random.seed(4)
# his head, as it is under there
dome=smooth([(210,425),(206,345),(222,250),(268,160),(345,92),(440,55),(540,48),(640,68),(715,118),(752,185),(764,262)],False)
front=[(372,262),(396,205),(440,158),(500,128),(580,114),(660,118),(715,140),(748,180)]
fr=smooth(front,False)
lay=Image.new('RGBA',big.size,(0,0,0,0)); l=ImageDraw.Draw(lay)
INK=(14,9,8,255)
l.polygon(P(dome+[(745,246),(735,214),(600,199),(430,221),(372,262),(282,296),(232,356),(224,425)]),fill=(92,56,32,255))
# the forehead goes on up
skin=fr+[(764,262),(748,250),(735,212),(700,204),(600,197),(500,205),(430,219),(392,241)]
l.polygon(P(skin),fill=(206,150,122,255))
def stroke(p,w,c): 
    q=P(p); 
    for i in range(len(q)-1):
        s=w*K*math.sin(math.pi*(i+1)/(len(q)+1))**.35
        l.line([q[i],q[i+1]],fill=c,width=max(1,int(s))); 
def lerp(A,B,t): return (A[0]+(B[0]-A[0])*t,A[1]+(B[1]-A[1])*t)
# combed back, all of it, to where it's tied
def at(c,u):
    f=max(0,min(1,u))*(len(c)-1); i=min(len(c)-2,int(f)); return lerp(c[i],c[i+1],f-i)
inner=smooth([(372,262),(312,292),(262,340),(226,420)],False); outer=dome[::-1][16:]
def comb(t,u0,u1,j):
    out=[]
    base=lerp(inner[0],outer[0],t); s0=at(fr,t); off=(s0[0]-base[0],s0[1]-base[1])
    for k in range(15):
        u=u0+(u1-u0)*k/14; p=lerp(at(inner,u),at(outer,u),t); w=(1-u)**2
        out.append((p[0]+off[0]*w+j[0],p[1]+off[1]*w+j[1]))
    return out
TONE=[(122,76,42,255),(146,94,52,255),(104,62,34,255),(168,112,64,255),(70,40,24,255)]
for i in range(620):
    t=random.random(); u=random.uniform(-.1,.8); stroke(comb(t,max(0,u),min(1,u+random.uniform(.15,.4)),(random.uniform(-3,3),random.uniform(-3,3))),random.uniform(4,9),random.choice(TONE))
for i in range(150):
    t=random.random(); u=random.uniform(-.1,.85); stroke(comb(t,max(0,u),min(1,u+random.uniform(.12,.4)),(random.uniform(-3,3),random.uniform(-3,3))),random.uniform(2.5,5),(30,17,12,255))
keep=Image.new('L',big.size,0); ImageDraw.Draw(keep).polygon(P(dome+[(745,246),(735,214),(600,199),(430,221),(372,262),(282,296),(232,356),(224,425)]),fill=255)
al=np.minimum(np.asarray(lay)[...,3],np.asarray(keep)); lay.putalpha(Image.fromarray(al))
l=ImageDraw.Draw(lay)
l.line(P(fr),fill=(48,27,18,255),width=int(4*K))
q=P(dome); l.line(q,fill=INK,width=int(11*K),joint='curve')
big.paste(lay,(0,0),lay)
new=big.resize((W,H),Image.BOX)
# skin like the rest of his skin
n_=np.asarray(new).astype(float); sm=np.asarray(mask(skin,1.0)).astype(float)/255
patch=a[136:166,120:165]; pr=patch-patch.mean((0,1)); pr=np.concatenate([pr,pr[:,::-1]],1); pr=np.concatenate([pr,pr[::-1]],0)
tile=np.tile(pr,(9,9,1))[:H,:W]; n_+=np.clip(tile,-22,22)*sm[...,None]*.35
# only where the hat was
far=np.asarray(mask(hat,.7)).astype(float)/255
dm=np.asarray(mask(dome+[(232,356),(224,425)],.5)).astype(float)/255

lit=np.array([206,150,122.]); yy9=yy*960; xx9=xx*960
low=np.interp(xx9,[380,430,480,600,625,665,750],[262,240,226,232,262,262,238]); fade=np.clip((low-yy9)/14,0,1)*np.clip((xx9-388)/14,0,1)*np.clip((744-xx9)/10,0,1)*(yy9>160)
dark=np.clip((120-a.max(-1))/50,0,1); fade=fade*(1-dark*(yy9>low-14))
a=a*(1-fade[...,None])+(lit+np.clip(tile,-22,22)*.35)*fade[...,None]
out=a*(1-far[...,None])+n_*far[...,None]
Image.fromarray(np.clip(out,0,255).astype('uint8')).save(ART/'face-norb-bare.webp',quality=92,method=6)
