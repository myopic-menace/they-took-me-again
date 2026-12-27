"""Norb in his other clothes, painted over his own portrait (Everett's "every single person to have a picture", Dec 25 2026): new clothes on the same picture.
    python art/src/build_norb_clothes.py
The ones called bare have no hat. ui.gd puts on the one he's wearing.
"""
import math,pathlib,random
import numpy as np
from PIL import Image,ImageDraw,ImageFilter,ImageChops
ART=pathlib.Path(__file__).resolve().parents[2]/'game/art'
A=str(ART)+'/face-norb%s.webp'
S=4;N=303;INK=(13,10,12)
fed=Image.open(A%'').convert('RGB');bare=Image.open(A%'-bare').convert('RGB')
def sm(p,closed=False,n=10):
    o=[];L=len(p)
    for i in range(L if closed else L-1):
        g=lambda j:p[j%L] if closed else p[max(0,min(L-1,j))]
        a,b,c,d=g(i-1),g(i),g(i+1),g(i+2)
        for k in range(n):
            t=k/n;o.append(tuple(.5*(2*b[q]+(c[q]-a[q])*t+(2*a[q]-5*b[q]+4*c[q]-d[q])*t*t+(3*b[q]-a[q]-3*c[q]+d[q])*t**3) for q in(0,1)))
    return o if closed else o+[p[-1]]
P=lambda p:[(x*S,y*S) for x,y in p]
def mask(p,soft=0):
    m=Image.new('L',(N*S,N*S));ImageDraw.Draw(m).polygon(P(p),fill=255);m=m.resize((N,N),Image.BOX)
    return m.filter(ImageFilter.GaussianBlur(soft)) if soft else m
CL=[(-2,236),(20,225),(56,214),(56,203),(66,186),(78,182),(82,198),(100,219),(122,243),(140,256),(170,269),(200,279),(225,281),(245,273),(255,258),(253,245),(246,234),(262,210),(305,232),(305,305),(-2,305)]
TEE=[(122,240),(140,256),(170,269),(200,279),(225,281),(245,273),(255,258),(253,245),(262,250),(280,278),(290,305),(152,305),(140,280)]
SKINEDGE=[(82,198),(100,219),(122,243),(140,256),(170,269),(200,279),(225,281),(245,273),(255,258),(253,246)]
class Pic:
    def __init__(s,base): s.b=base.resize((N*S,N*S),Image.BICUBIC);s.d=ImageDraw.Draw(s.b)
    def poly(s,p,c): s.d.polygon(P(p),fill=c)
    def line(s,p,w,c=INK,taper=True):
        q=P(sm(p));m=len(q)
        for i in range(m-1):
            k=(math.sin(math.pi*(i+.7)/m)**.5 if taper else 1)*w*S
            x,y=q[i];s.d.line([q[i],q[i+1]],fill=c,width=max(2,int(k)));s.d.ellipse([x-k/2,y-k/2,x+k/2,y+k/2],fill=c)
    def clip(s,p,fn):
        "whatever fn draws, only inside p"
        lay=s.b.copy();old=s.b;s.b=lay;s.d=ImageDraw.Draw(lay);fn()
        m=Image.new('L',old.size);ImageDraw.Draw(m).polygon(P(p),fill=255);old.paste(lay,(0,0),m);s.b=old;s.d=ImageDraw.Draw(old)
    def out(s):return s.b.resize((N,N),Image.BOX)
def grain(im,m,amt=9,seed=3):
    r=np.random.default_rng(seed);a=np.asarray(im).astype(float);g=np.zeros((N,N))
    for k,w in((1,.8),(3,1),(7,.8)):
        q=Image.fromarray(r.normal(128,50,(N//k+1,N//k+1)).clip(0,255).astype('uint8')).resize((N,N),Image.BICUBIC);g+=(np.asarray(q)/128.-1)*w
    a+=(g*amt*(np.asarray(m)/255.))[...,None]*(a.mean(-1,keepdims=True)>28);return Image.fromarray(a.clip(0,255).astype('uint8'))
def tint(im,m,col,gain=1.0):
    a=np.asarray(im).astype(float);l=a.mean(-1,keepdims=True)/82.*gain;c=np.array(col,float)
    t=np.where(l<1,c*l**1.1,c+(255-c)*(l-1)*.35);k=(np.asarray(m)/255.)[...,None]
    return Image.fromarray((a*(1-k)+t*k).clip(0,255).astype('uint8'))
hexc=lambda h:tuple(int(h[i:i+2],16) for i in(0,2,4))
mix=lambda a,b,t:tuple(int(a[i]+(b[i]-a[i])*t) for i in range(3))
# ---- clothes
def brown(base): return tint(base,ImageChops.subtract(mask(CL),mask(TEE)),hexc('9a6236'),1.05)
BODY=sm([(-4,243),(22,229),(48,217),(66,207),(80,196)])+sm(SKINEDGE)+sm([(248,238),(257,223),(270,218),(286,225),(307,239)])+[(307,307),(-4,307)]
def wall(im,m):
    a=np.asarray(im).astype(float);yy,xx=np.mgrid[0:N,0:N]/N
    src=np.asarray(fed).astype(float);w=(src[:,:,0]<45)&(src[:,:,1]>45)&(src[:,:,1]>src[:,:,0]*1.8)
    f=np.stack([np.ones_like(xx),xx,yy,xx*xx,yy*yy,xx*yy],-1);co,*_=np.linalg.lstsq(f[w],src[w],rcond=None);k=(np.asarray(m)/255.)[...,None]
    return Image.fromarray((a*(1-k)+(f@co)*k).clip(0,255).astype('uint8'))
def strip(base):
    im=wall(base,mask(CL));p=Pic(im)
    p.poly(sm([(50,216),(58,200),(66,184),(80,172),(84,184),(84,200),(70,214)],True),INK) # the dark behind his neck
    return p
def folds(p,c):
    dk=mix(c,(0,0,20),.45);md=mix(c,(0,0,20),.25);lt=mix(c,(255,250,235),.22)
    p.poly(sm([(84,206),(104,232),(128,252),(152,266),(142,276),(112,262),(90,236)],True),md)
    p.poly(sm([(150,268),(196,284),(232,286),(256,266),(264,280),(236,300),(190,298),(158,284)],True),md)
    for l in([(20,240),(46,230),(70,220)],[(270,228),(284,234),(298,245)]): p.line(l,5,lt)
    return dk,md,lt
def ink(p):
    for l,w in(([(60,222),(56,250),(62,280),(58,306)],3),([(74,232),(88,256),(92,280)],2.2),([(20,250),(30,268),(32,290)],2),([(276,246),(270,268),(276,300)],3),([(290,250),(288,268)],1.8),([(104,262),(122,284),(126,304)],2.2),([(236,300),(250,290),(262,274)],1.8)): p.line(l,w)
def tee(base,col='b0483a'):
    c=hexc(col);p=strip(base);p.poly(BODY,c)
    p.clip(BODY,lambda:folds(p,c));p.clip(BODY,lambda:ink(p))
    rib=[(x-5*(x<170)-0,y+9) for x,y in SKINEDGE[1:-1]];
    band=sm(SKINEDGE[1:])+sm([(262,250),(264,264),(250,284),(226,293),(198,291),(166,281),(134,267),(114,250),(92,224)])
    p.poly(band,mix(c,(255,240,220),.12))
    q=sm(SKINEDGE[1:]);r=sm([(264,264),(250,284),(226,293),(198,291),(166,281),(134,267),(114,250),(92,224)])[::-1]
    for i in range(3,len(q)-3,4): p.line([q[i],r[min(len(r)-1,int(i*len(r)/len(q)))]],.9,mix(c,(0,0,0),.5))
    edge(p);p.line([(92,224),(114,250),(134,267),(166,281),(198,291),(226,293),(250,284),(264,264),(261,246)],2.2)
    return grain(p.out(),mask(BODY))
def edge(p):
    p.line([(-6,244),(22,229),(48,217),(66,207),(80,196)],3.6,taper=False);p.line([(249,238),(257,223),(270,218),(286,225),(309,240)],3.6,taper=False);p.line(SKINEDGE,3,taper=False)
BLUE=hexc('5a78b0')
def stripes(p,c,lines,w=5):
    for l in lines: p.line(l,w,mix(c,(255,255,250),.42),False);
def pajamas(base):
    c=BLUE;p=strip(base);p.poly(BODY,c)
    def f():
        folds(p,c);stripes(p,c,[[(x0+60*0,190),(x0-6,240),(x0-16,310)] for x0 in range(14,150,17)]+[[(x0,240),(x0+3,310)] for x0 in range(150,260,17)]+[[(x0,205),(x0+9,250),(x0+14,310)] for x0 in range(262,320,16)],4.2)
        ink(p)
        p.poly([(196,281),(218,281),(222,310),(190,310)],mix(c,(255,255,250),.1));p.line([(196,281),(190,310)],2.4);p.d.ellipse([(203)*S,(293)*S,(212)*S,(302)*S],fill=(240,234,220),outline=INK,width=6)
    p.clip(BODY,f)
    for flap in([(80,192),(98,217),(122,242),(142,257),(172,270),(203,281),(176,303),(150,284),(118,276),(92,254),(74,228),(68,206)],[(254,244),(262,216),(276,232),(286,262),(272,284),(240,303),(212,282),(232,280),(247,272),(256,258)]):
        q=[t for i in range(len(flap)) for t in[flap[i]]]
        p.poly(q,mix(c,(255,255,250),.16));p.line(q+[q[0]],6.4,INK,False);p.line(q+[q[0]],3,(238,232,218),False)
    edge(p);return grain(p.out(),mask(BODY))
def cap(im):
    c=BLUE;p=Pic(im)
    body=sm([(56,92),(66,56),(98,24),(146,8),(200,6),(248,20),(276,44),(287,66),(276,72),(262,56),(250,58),(247,70)])+[(247,76),(150,72),(60,104)]
    p.poly(body,c)
    def f():
        p.poly(sm([(50,100),(62,58),(92,28),(120,14),(100,46),(92,84)],True),mix(c,(0,0,20),.4))
        stripes(p,c,[[(80+x,96-x*.2),(92+x*.95,50-x*.06),(150+x*.62,0+x*.05)] for x in range(0,170,20)],5)
        p.poly(sm([(238,16),(262,34),(284,70),(270,70),(254,48),(236,40)],True),mix(c,(0,0,20),.35))
        for l,w in(([(236,18),(244,34),(256,46)],2.4),([(214,8),(224,24),(240,36)],2),([(70,60),(88,46),(96,30)],2.2),([(150,10),(140,24),(142,38)],1.8)):p.line(l,w)
    p.clip(body,f);p.line(body+[body[0]],3.6,INK,False)
    cuff=sm([(54,86),(84,66),(126,51),(176,43),(222,42),(250,49),(257,60),(250,74),(222,68),(180,69),(130,77),(92,91),(66,107),(55,100)],True)
    p.poly(cuff,(236,230,214));
    def g():
        p.line([(58,104),(92,88),(130,74),(180,66),(222,65),(252,72)],7,(196,186,172))
        random.seed(2)
        for i in range(90):
            x=random.uniform(60,250);y=np.interp(x,[54,92,130,180,222,252],[96,78,64,56,55,62])+random.uniform(-11,11);p.line([(x,y),(x+random.uniform(1,3),y+random.uniform(2,5))],.9,(120,108,100))
    p.clip(cuff,g);p.line(cuff+[cuff[0]],3.4,INK,False)
    b=[(284+13*math.cos(t/16*6.283)*(1+.1*(t%2)),76+13*math.sin(t/16*6.283)*(1+.1*(t%2))) for t in range(16)]
    p.poly(b,(240,234,220));p.poly(sm([(274,80),(284,90),(296,80),(290,84),(282,84)],True),(196,186,172));p.line(b+[b[0]],2.8,INK,False)
    return grain(p.out(),mask(body),7)
# ---- disguises (Dec 27 2026): what he puts on so that people take him for somebody else. Hats are put on by ui.gd, but for the veil, which is painted
def shirt(base,col,over=None,under=None):
    "an ordinary shirt with a collar, open at the neck. over(p,c) paints what goes on top of it"
    c=hexc(col);p=strip(base);p.poly(BODY,c)
    def f():
        folds(p,c)
        if under: under(p,c)
        ink(p)
        p.poly([(203,279),(226,280),(229,310),(200,310)],mix(c,(255,255,250),.1));p.line([(203,279),(200,310)],2.4)
        p.d.ellipse([210*S,291*S,219*S,300*S],fill=mix(c,(255,250,235),.6),outline=INK,width=5)
        if over: over(p,c)
    p.clip(BODY,f);return p,c
def collar(p,c,k=.14):
    for flap in([(80,192),(98,217),(122,242),(146,259),(176,272),(205,280),(180,304),(152,288),(118,276),(92,254),(74,228),(68,206)],[(254,244),(262,216),(276,232),(286,262),(272,284),(240,304),(214,281),(232,279),(247,272),(256,258)]):
        p.poly(flap,mix(c,(255,255,250),k));p.line(flap+[flap[0]],3,INK,False)
def badge(p,x,y,c=(216,184,58)):
    b=[(x-9,y-9),(x,y-12),(x+9,y-9),(x+8,y+3),(x,y+12),(x-8,y+3)];p.poly(b,c);p.line(b+[b[0]],2.6,INK,False);p.line([(x-4,y-5),(x+3,y-6)],2,mix(c,(255,255,255),.6))
def done(p): edge(p);return grain(p.out(),mask(BODY))
def works(base): # orange, over a blue shirt
    o=(240,122,40);w=(240,240,216)
    def f(p,c):
        for side in([(30,215),(70,196),(96,226),(130,262),(150,310),(24,310)],[(262,216),(290,222),(300,240),(296,310),(244,310),(262,268)]):
            p.poly(side,o)
        for a,b in(([(58,206),(80,250),(88,310)],[(58,206)]),([(280,216),(280,262),(274,310)],[(280,216)])):p.line(a,15,w,False)
        p.line([(24,292),(90,290),(146,296)],13,w,False);p.line([(246,296),(300,290)],13,w,False)
        for l in([(96,226),(130,262),(150,310)],[(262,268),(244,310)],[(30,215),(24,310)]):p.line(l,3.4,INK,False)
        for l in([(58,232),(62,262)],[(112,262),(116,288)]):p.line(l,2)
    p,c=shirt(base,'4a6a8a',f);collar(p,c);return done(p)
def clerk(base): # the name on it isn't his
    g=(58,122,74)
    def f(p,c):
        p.poly([(108,274),(268,276),(276,310),(96,310)],g);p.line([(96,310),(108,274),(268,276),(276,310)],3.4,INK,False)
        p.line([(84,214),(104,250),(120,276)],13,INK,False);p.line([(84,214),(104,250),(120,276)],8,g,False)
        p.line([(266,226),(264,250),(256,278)],12,INK,False);p.line([(266,226),(264,250),(256,278)],7,g,False)
    p,c=shirt(base,'f0ece0',f);collar(p,c,.3)
    t=[(118,284),(168,287),(167,303),(117,300)];p.poly(t,(248,244,234));p.line(t+[t[0]],2.6,INK,False)
    p.line([(125,293),(133,290),(139,296),(147,291),(158,296)],2.2,(40,40,70));return done(p)
def parcels(base):
    p,c=shirt(base,'a07040');collar(p,c,-.0);badge(p,92,282,(244,228,190));p.line([(86,281),(97,282)],1.8);return done(p)
def tourist(base): # it's a loud shirt
    def f(p,c):
        random.seed(5)
        for x,y in((26,262),(62,240),(48,292),(92,280),(128,296),(282,246),(290,288),(264,300),(12,236),(170,300)):
            for i in range(5):
                a=i*1.257+x;q=(x+7*math.cos(a),y+7*math.sin(a));p.d.ellipse([(q[0]-5.4)*S,(q[1]-5.4)*S,(q[0]+5.4)*S,(q[1]+5.4)*S],fill=(250,236,206),outline=mix(c,(0,0,0),.55),width=3)
            p.d.ellipse([(x-4)*S,(y-4)*S,(x+4)*S,(y+4)*S],fill=(240,190,60))
        for l in([(38,270),(52,262),(58,272)],[(104,250),(112,262),(108,272)],[(276,268),(284,264),(292,270)]):p.line(l,7,(74,140,90))
    p,c=shirt(base,'d8503f',under=f);collar(p,c,.08)
    for l in([(74,204),(92,240),(118,274),(140,310)],[(268,222),(266,262),(252,310)]):p.line(l,8,INK,False);p.line(l,4.5,(92,64,44),False)
    return done(p)
def guard(base):
    def f(p,c):p.line([(40,224),(56,214),(70,214)],2)
    p,c=shirt(base,'4a6498',f)
    t=[(200,282),(224,283),(230,310),(196,310)];p.poly(t,(24,26,38));p.line(t+[t[0]],2.6,INK,False);collar(p,c);badge(p,88,284);return done(p)
def doctor(base): # the coat, and pajamas that are allowed at work
    w=(236,238,236);t=hexc('4aa8a0');p=strip(base);p.poly(BODY,t)
    def f():
        folds(p,t)
        for side,l in(([(-6,200),(70,190),(92,228),(128,268),(166,310),(-6,310)],[(84,206),(96,232),(130,268),(168,310)]),([(262,206),(310,206),(310,310),(252,310),(268,270)],[(262,220),(268,266),(250,310)])):
            p.poly(side,w);p.line(l,3.4,INK,False)
        for l in([(20,250),(30,268),(32,290)],[(56,232),(58,262),(50,300)],[(290,250),(288,284)]):p.line(l,2.2)
        p.poly([(6,262),(24,250),(26,306),(4,306)],mix(w,(60,80,110),.25))
        for l in([(78,200),(92,232),(140,280),(150,310)],[(264,222),(262,262),(238,292),(232,310)]):p.line(l,9,INK,False);p.line(l,3,(90,96,112),False)
    p.clip(BODY,f)
    lap=[(80,194),(66,212),(84,244),(74,258),(118,292),(128,270),(100,240)];p.poly(lap,mix(w,(255,255,255),.4));p.line(lap+[lap[0]],3,INK,False)
    return done(p)
def evening(base):
    k=(30,30,40);w=(244,242,234);p=strip(base);p.poly(BODY,w)
    def f():
        folds(p,w)
        for x in(176,190,204,218,232,246):p.line([(x,274),(x-2,310)],1.6,(150,146,140),False)
        for side in([(-6,200),(70,190),(92,228),(132,272),(164,310),(-6,310)],[(262,206),(310,206),(310,310),(250,310),(268,270)]):p.poly(side,k)
        for l in([(20,250),(30,268),(32,290)],[(60,226),(56,250),(60,290)],[(290,250),(288,284)]):p.line(l,3,(70,72,90))
    p.clip(BODY,f)
    for lap in([(80,194),(64,212),(82,246),(70,260),(150,310),(166,310),(130,270),(100,236)],[(262,218),(284,232),(276,254),(286,266),(262,310),(248,310),(266,268)]):p.poly(lap,(16,16,22));p.line(lap,2.6,(84,86,108),False)
    for x,m in((188,-1),(236,1)):
        b=[(212,287),(212+m*30,274),(212+m*33,303),(212,294)];p.poly(b,(20,20,28));p.line(b+[b[0]],2.4,(84,86,108),False)
    kn=[(204,282),(220,282),(221,298),(203,298)];p.poly(kn,(40,40,54));p.line(kn+[kn[0]],2,(100,102,124),False);return done(p)
def bees(base): # nobody can see in
    c=hexc('f4f0e0');p,_=shirt(base,'e8e2cc');collar(p,c);im=done(p);v=[(40,96),(66,82),(150,74),(240,74),(276,88),(284,150),(276,216),(262,262),(222,284),(160,276),(96,244),(54,210),(38,150)];v=sm(v,True)
    m=mask(v);a=np.asarray(im).astype(float);k=(np.asarray(m)/255.)[...,None]*.42;im=Image.fromarray((a*(1-k)+np.array([24,28,24.])*k).clip(0,255).astype('uint8'));p=Pic(im)
    def net():
        for i in range(-24,64):
            for a,b in(((i*8,60),(i*8+26,300)),((i*8+26,60),(i*8,300))):p.d.line([(a[0]*S,a[1]*S),(b[0]*S,b[1]*S)],fill=(22,24,22),width=3)
    p.clip(v,net);p.line(v+[v[0]],3.4,INK,False);p.line([(54,210),(96,244),(160,276),(222,284),(262,262)],7,INK,False);p.line([(54,210),(96,244),(160,276),(222,284),(262,262)],3,(214,196,140),False)
    straw=(232,212,150);crown=sm([(84,78),(92,34),(130,10),(178,4),(222,14),(246,42),(250,74)])+[(250,84),(84,88)];p.poly(crown,straw)
    brim=sm([(6,104),(40,80),(100,66),(170,60),(240,62),(288,76),(301,90),(284,100),(230,92),(160,92),(90,102),(36,116),(12,114)],True)
    def weave(q,n=26):
        def f():
            for i in range(-6,n):p.line([(-10,i*9-20),(150,i*9-44),(310,i*9-20)],1.1,(176,148,86),False)
        p.clip(q,f)
    weave(crown);p.clip(crown,lambda:(p.line([(80,76),(160,58),(254,64)],15,(116,84,48),False),p.poly(sm([(84,80),(90,36),(116,16),(104,50),(104,84)],True),mix(straw,(60,30,0),.3))));p.line(crown,3.4,INK,False)
    p.poly(brim,straw);weave(brim);p.clip(brim,lambda:p.line([(10,112),(90,99),(160,90),(232,90),(290,98)],7,mix(straw,(60,30,0),.35),False));p.line(brim+[brim[0]],3.6,INK,False)
    return p.out()
DISGUISES={'hv':works,'st':clerk,'dl':parcels,'tr':tourist,'gu':guard,'sc':doctor,'tx':evening}
# ---- all of them
if __name__=='__main__':
    top=mask(TEE);coat=ImageChops.subtract(mask(CL),top)
    save=lambda im,n:im.save(ART/('face-norb-%s.webp'%n),quality=90,method=6)
    save(cap(pajamas(bare)),'pajamas')
    for base,end in((fed,''),(bare,'-bare')):
        save(tint(base,coat,hexc('b8a684')),'beige'+end)
        save(tint(tint(base,coat,hexc('1c1c24')),top,hexc('1a1a20')),'black'+end)
        save(tee(base,'3a5a8a'),'shower'+end)
    for n,c in(('foil','c8d0d8'),('cone','f08030'),('box','a87a4a'),('tree','5aa860')):save(tee(bare,c),n+'-bare')
    for n,f in DISGUISES.items():save(f(bare),n+'-bare')
    save(bees(bare),'bw')
