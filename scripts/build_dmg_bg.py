import sys,os
from PIL import Image, ImageDraw, ImageFont
import numpy as np
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
out=sys.argv[1]; Wd,Hd=1280,800
g=np.zeros((Hd,3)); top=np.array([244,248,245]); bot=np.array([228,238,231])
for i in range(3): g[:,i]=np.linspace(top[i],bot[i],Hd)
bg=Image.fromarray(np.tile(g[:,None,:],(1,Wd,1)).astype('uint8')).convert("RGBA")
d=ImageDraw.Draw(bg)
def f(sz):
    for p in ["/Library/Fonts/Arial Bold.ttf","/System/Library/Fonts/Supplemental/Arial Bold.ttf","/System/Library/Fonts/HelveticaNeue.ttc"]:
        try: return ImageFont.truetype(p,sz)
        except: pass
    return ImageFont.load_default()
im=Image.open(os.path.join(ROOT,"assets","soju.png")).convert("RGBA"); b=im.split()[3].getbbox(); im=im.crop(b)
r=260/im.height; im=im.resize((int(im.width*r),260),Image.LANCZOS); bg.alpha_composite(im,(Wd//2-im.width//2,60))
d.text((Wd//2-90,350),"SOJU",font=f(72),fill=(45,120,55,255))
d.line([(430,620),(840,620)],fill=(150,180,150,255),width=10); d.polygon([(840,594),(890,620),(840,646)],fill=(150,180,150,255))
bg.convert("RGB").save(out); print("bg 생성")
