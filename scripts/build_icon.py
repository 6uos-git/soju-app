import os,subprocess
from PIL import Image, ImageDraw
import numpy as np
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BUILD=os.path.join(ROOT,"build"); os.makedirs(BUILD,exist_ok=True)
S=1024; W=S*2
def squircle(top,bot):
    g=np.zeros((W,3))
    for i in range(3): g[:,i]=np.linspace(top[i],bot[i],W)
    grad=Image.fromarray(np.tile(g[:,None,:],(1,W,1)).astype('uint8')).convert("RGBA")
    m=Image.new("L",(W,W),0); ImageDraw.Draw(m).rounded_rectangle([0,0,W-1,W-1],radius=int(0.225*W),fill=255)
    bg=Image.new("RGBA",(W,W),(0,0,0,0)); bg.paste(grad,(0,0),m); return bg,m
soju=Image.open(os.path.join(ROOT,"assets","soju.png")).convert("RGBA")
def save_icns(img,name):
    p=os.path.join(BUILD,name+".iconset"); os.makedirs(p,exist_ok=True)
    img.save(os.path.join(BUILD,name+"_1024.png"))
    for sz in [16,32,128,256,512]:
        for suf,dd in [("",sz),("@2x",sz*2)]:
            img.resize((dd,dd),Image.LANCZOS).save(os.path.join(p,f"icon_{sz}x{sz}{suf}.png"))
    img.resize((1024,1024)).save(os.path.join(p,"icon_512x512@2x.png"))
    subprocess.run(["iconutil","-c","icns",p,"-o",os.path.join(BUILD,name+".icns")],check=True)
# 앱 아이콘: soju 그대로
bg,m=squircle((250,251,250),(236,240,237))
im=soju.copy(); r=int(W*0.88)/max(im.width,im.height); im=im.resize((int(im.width*r),int(im.height*r)),Image.LANCZOS)
cv=Image.new("RGBA",(W,W),(0,0,0,0)); cv.paste(im,((W-im.width)//2,(W-im.height)//2),im)
cv=Image.composite(cv,Image.new("RGBA",(W,W),(0,0,0,0)),m)
save_icns(Image.alpha_composite(bg,cv).resize((S,S),Image.LANCZOS),"appicon")
# DMG 아이콘: soju + 다운로드 배지
bg2,m2=squircle((238,246,240),(214,232,220))
b=soju.split()[3].getbbox(); bot=soju.crop(b); r2=int(W*0.62)/bot.height; bot=bot.resize((int(bot.width*r2),int(W*0.62)),Image.LANCZOS)
cv2=Image.new("RGBA",(W,W),(0,0,0,0)); cv2.paste(bot,((W-bot.width)//2,int(W*0.10)),bot)
bd=ImageDraw.Draw(cv2); bx,by,br=int(W*0.72),int(W*0.74),int(W*0.15)
bd.ellipse([bx-br,by-br,bx+br,by+br],fill=(56,150,66,255),outline=(255,255,255,255),width=int(W*0.012))
aw=int(br*0.42); bd.rectangle([bx-aw*0.35,by-br*0.5,bx+aw*0.35,by+br*0.1],fill=(255,255,255,255))
bd.polygon([(bx-aw,by),(bx+aw,by),(bx,by+br*0.55)],fill=(255,255,255,255))
cv2=Image.composite(cv2,Image.new("RGBA",(W,W),(0,0,0,0)),m2)
save_icns(Image.alpha_composite(bg2,cv2).resize((S,S),Image.LANCZOS),"dmgicon")
print("아이콘 생성 완료")
