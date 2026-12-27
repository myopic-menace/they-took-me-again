"""Mends the painted faces that showed somebody else than their words do (a woman for a man, a cook's hat for hair like a swan):
each is put together from two or three of the paintings on the branch town-faces, so they needn't be painted again.
    git archive origin/town-faces astra | tar x -C /tmp/faces
    python art/src/build_mended_faces.py /tmp/faces/astra
Run it after build_town_faces.py, which would put the first ones back.
"""
import pathlib,sys
import numpy as np
from PIL import Image,ImageDraw,ImageFilter,ImageChops
SRC=pathlib.Path(sys.argv[1]);OUT=pathlib.Path(__file__).resolve().parents[2]/'game/art'
def L(f): return Image.open(sorted(SRC.glob(f'*/{f}.png'))[-1]).convert('RGB')
def sh(im,dx,dy,s=1):
    if s!=1: im=im.resize((round(1024*s),)*2,Image.LANCZOS)
    b=Image.new('RGB',(1024,1024),(1,45,52));b.paste(im,(dx,dy));return b
def M(p,soft=3):
    m=Image.new('L',(1024,1024));ImageDraw.Draw(m).polygon(p,fill=255);return m.filter(ImageFilter.GaussianBlur(soft)) if soft else m
def P(a,b,p,soft=3): return Image.composite(b,a,M(p,soft))
def gain(im,g): return Image.fromarray(np.clip(np.asarray(im)*np.array(g),0,255).astype('uint8'))
def fill(s,c,x0):
    n=np.asarray(s).astype(int).copy();t=(n[...,2]>n[...,0]+5)&(n[...,1]>n[...,0]+3);t[:,:x0]=False
    m=Image.fromarray((t*255).astype('uint8')).filter(ImageFilter.MaxFilter(5)).filter(ImageFilter.GaussianBlur(1))
    return Image.composite(Image.new('RGB',s.size,c),s,m)
def tyler():
    a=L('tyler');s=fill(sh(L('stu'),18,18),(30,18,16),640)
    return P(a,s,[(436,250),(470,240),(560,215),(615,185),(660,178),(700,215),(724,280),(728,330),(745,370),(756,420),(757,520),(735,600),(700,612),(640,612),(560,600),(470,560),(425,500),(425,420),(445,380),(440,300)],3)
def lars():
    a=L('lars');g=np.asarray(L('greg')).astype(float)
    # fair eyebrows
    m=M([(462,300),(480,262),(520,240),(605,240),(612,272),(560,280),(500,282)],3);m2=M([(652,300),(660,262),(710,258),(732,290),(725,302),(690,286)],2)
    k=np.maximum(np.asarray(m),np.asarray(m2))[...,None]/255
    br=g*.62+np.array([92,62,22]);s=sh(Image.fromarray(np.clip(g*(1-k)+br*k,0,255).astype('uint8')),10,-15)
    s=fill(s,(96,62,30),640)
    a=P(a,s,[(432,262),(470,222),(500,200),(600,205),(690,200),(712,222),(722,270),(730,330),(741,370),(741,450),(734,540),(715,590),(670,615),(560,590),(470,550),(415,490),(420,420),(425,300)],3)
    return a
ROLL=[(0,0),(1024,0),(1024,402),(700,402),(660,398),(620,389),(550,394),(480,415),(420,445),(350,472),(300,500),(255,532),(243,560),(215,575),(180,570),(0,570)]
def ro(dx,dy): return [(x+dx if 0<x<1024 else x,y+dy if y else y) for x,y in ROLL]
def swanon(a,dx,dy,p): return P(a,sh(L('swan-lady'),dx,dy),p,1.5)
def wipe(a,p):
    t=L('swan-lady').crop((800,20,1000,220));b=Image.new('RGB',(1024,1024))
    for x in range(0,1024,200):
        for y in range(0,1024,200):
            q=t if (x//200)%2==0 else t.transpose(0)
            b.paste(q if (y//200)%2==0 else q.transpose(1),(x,y))
    return P(a,b,p,1.5),b
def hal():
    a=L('hal-brandt');up=110
    big=wipe(a,[(0,0)]*3)[1].resize((1140,1140));big=Image.fromarray(np.asarray(big))
    a,_=wipe(a,[(0,0),(1024,0),(1024,300),(690,295),(655,285),(560,230),(430,250),(294,330),(292,440),(0,440)])
    c=Image.new('RGB',(1140,1140));c.paste(big);c.paste(a.crop((0,0,1024,1024)),(58,116))
    s=L('swan-lady');dx,dy=-20+58,-80+116
    lay=Image.new('RGB',(1140,1140));lay.paste(s,(dx,dy));m=Image.new('L',(1140,1140));ImageDraw.Draw(m).polygon([(max(x,30)+dx if x<1000 else 960,(max(y,20))+dy) for x,y in ROLL],fill=255)
    c=Image.composite(lay,c,m.filter(ImageFilter.GaussianBlur(1.5)))
    return c.resize((1024,1024),Image.LANCZOS)
def cord():
    a=L('lady-cordelia');s=sh(L('swan-lady'),-10,30)
    a,_=wipe(a,[(0,0),(1024,0),(1024,425),(650,425),(560,400),(300,430),(250,480),(255,735),(0,735)])
    return P(a,s,[(0,0),(1024,0),(1024,520),(712,520),(690,470),(660,428),(610,419),(540,424),(470,445),(440,480),(430,530),(420,590),(385,600),(370,680),(385,745),(300,790),(0,790)],2)
def beem():
    a=L('mrs-beem');a=wipe(a,[(700,120),(860,120),(860,260),(790,265),(760,232),(735,225)])[0]
    a=wipe(a,[(775,305),(850,305),(850,370),(775,370),(772,330)])[0]
    s=L('nora')
    return P(a,s,[(150,0),(800,0),(800,232),(738,232),(712,225),(690,190),(600,175),(480,200),(430,260),(405,330),(400,385),(350,360),(310,380),(300,440),(320,500),(390,560),(380,590),(150,590)],3)
def ear(a,x,y):
    e=L('swan-lady');m=Image.new('L',(1024,1024));ImageDraw.Draw(m).ellipse((394,632,438,676),fill=255)
    return Image.composite(sh(e,x-416,y-654),a,ImageChops.offset(m.filter(ImageFilter.GaussianBlur(1)),x-416,y-654))
def mo():
    a=mo0();return ear(a,352,478)
def agent():
    a=np.asarray(L('tanya')).astype(float);
    m=np.asarray(M([(0,690),(330,690),(400,740),(500,800),(600,812),(660,770),(680,740),(1024,740),(1024,1024),(0,1024)],0))>0
    r=(a[...,0]>a[...,1]*2.1)&(a[...,0]>70)&m
    v=a.max(2);
    for c,k in enumerate((.86,.33,.38)): a[...,c]=np.where(r,v*k,a[...,c])
    # brown hair
    h=(v<75)&(a[...,0]>=a[...,2]-6)
    hm=np.asarray(M([(150,30),(800,30),(800,620),(700,620),(715,300),(600,190),(430,250),(400,330),(300,350),(300,460),(395,520),(400,630),(150,630)],2))[...,None]/255
    hair=a*np.array([1.75,1.3,1.1]);teal=(a[...,2]>a[...,0]+10)[...,None]
    hm=hm*np.clip((125-v)/45,0,1)[...,None];a=np.where(teal,a,a*(1-hm)+hair*hm)
    im=Image.fromarray(np.clip(a,0,255).astype('uint8'))
    return ear(im,362,478)
def mo0():
    a=L('mo');g=gain(sh(L('goldfish-winner'),0,0),(1.12,1.12,1.12))
    a=P(a,g,[(520,400),(700,395),(745,420),(740,500),(640,560),(530,520)],10)
    return a
def dad():
    a=L('dad');s=L('captain-drake');top=wipe(a,[(0,0)]*3)[1];top.paste(s.crop((0,16,1024,1024)),(0,74))
    return P(a,top,[(0,0),(0,440),(222,440),(236,405),(262,372),(300,345),(350,318),(396,300),(402,276),(480,256),(560,250),(640,246),(700,252),(716,274),(735,294),(755,315),(768,345),(1024,345),(1024,0)],3)
for name,f in {"tyler":tyler,"lars":lars,"hal-brandt":hal,"lady-cordelia":cord,"mrs-beem":beem,"mo":mo,"real-estate-agent":agent,"dad-hatless":dad}.items():
    f().resize((420,420),Image.LANCZOS,box=(72,0,952,880)).save(OUT/f"face-{name}.webp",quality=88,method=6)
