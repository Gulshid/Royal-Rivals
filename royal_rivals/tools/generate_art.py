from PIL import Image,ImageDraw,ImageFilter
import random, math
from pathlib import Path
out=Path(__file__).resolve().parents[1]/'assets/art';out.mkdir(parents=True,exist_ok=True)
W,H=1000,480
for name in ['city','mansion','auction','jet','island','car','sheru','sampawa']:
 r=random.Random(name); im=Image.new('RGB',(W,H)); d=ImageDraw.Draw(im)
 for y in range(H):
  t=y/H; d.line((0,y,W,y),fill=(int(12+35*t),int(24+25*t),int(32+18*t)))
 glow=Image.new('RGB',(W,H));g=ImageDraw.Draw(glow);g.ellipse((550,-160,1150,440),fill=(82,55,24));glow=glow.filter(ImageFilter.GaussianBlur(100));from PIL import ImageChops
 im=ImageChops.add(im,glow);d=ImageDraw.Draw(im)
 for i in range(90):
  x=r.randrange(W);y=r.randrange(240);d.point((x,y),fill=(180,159,110))
 for i in range(28):
  x=i*40+r.randint(-10,10);h=r.randint(40,230);d.rectangle((x,320-h,x+34,320),fill=(19,32,40));
  for yy in range(330-h,310,16):
   for xx in range(x+5,x+30,10):
    if r.random()>.45:d.rectangle((xx,yy,xx+3,yy+5),fill=(143,111,64))
 d.polygon([(0,320),(1000,320),(1000,480),(0,480)],fill=(22,32,36))
 for i in range(10):d.line((500+i*30,320,100+i*100,480),fill=(46,54,53),width=1)
 gold=(215,175,100); dark=(39,43,44); ivory=(219,213,190)
 if name in ['mansion','auction']:
  d.rectangle((220,130,850,345),fill=(124,110,83));d.polygon([(190,140),(535,55),(880,140)],fill=(gold));d.rectangle((245,155,825,325),fill=(49,51,47))
  for x in range(250,830,95):
   d.rectangle((x,145,x+17,337),fill=ivory);d.rectangle((x+28,178,x+75,290),fill=(160,132,72));d.line((x+50,178,x+50,290),fill=dark,width=4)
  d.rectangle((195,337,875,350),fill=gold)
 elif name=='island':
  d.rectangle((0,295,W,H),fill=(20,82,88));d.ellipse((160,270,900,440),fill=(163,139,85));d.ellipse((195,260,870,405),fill=(43,94,72));
  for x in [300,420,730,810]:
   d.line((x,330,x+15,170),fill=(125,91,52),width=11)
   for dx,dy in [(-80,-15),(-55,-45),(0,-65),(60,-40),(80,5)]:d.line((x+15,170,x+15+dx,170+dy),fill=(61,137,91),width=15)
 elif name=='jet':
  d.polygon([(240,285),(675,205),(895,253),(920,274),(660,302),(270,310)],fill=ivory);d.polygon([(480,270),(600,370),(730,360),(620,263)],fill=gold);d.polygon([(280,285),(225,190),(280,190),(360,275)],fill=gold)
  for x in range(390,800,45):d.ellipse((x,258,x+18,270),fill=dark)
 elif name=='car':
  d.polygon([(180,345),(220,290),(350,274),(455,210),(650,210),(760,270),(870,300),(900,350)],fill=gold);d.polygon([(385,272),(468,222),(635,222),(710,272)],fill=(32,56,67));d.line((210,313,860,313),fill=(255,217,143),width=4)
  for x in [320,765]:d.ellipse((x-55,307,x+55,417),fill=(10,16,18));d.ellipse((x-32,330,x+32,394),fill=(110,119,116));d.ellipse((x-14,348,x+14,376),fill=gold)
 elif name in ['sheru','sampawa']:
  x=760;d.polygon([(x-200,480),(x-155,280),(x-65,240),(x+65,240),(x+155,280),(x+200,480)],fill=(37,42,44));d.polygon([(x-65,240),(x,400),(x+65,240)],fill=ivory);d.polygon([(x-13,270),(x+13,270),(x+22,360),(x,386),(x-22,360)],fill=gold)
  if name=='sheru':
   for a in range(0,360,20):
    q=math.radians(a);xx=x+94*math.cos(q);yy=155+94*math.sin(q);d.ellipse((xx-45,yy-45,xx+45,yy+45),fill=(174,150,110),outline=(204,183,142),width=2)
   d.ellipse((x-86,65,x+86,245),fill=ivory);d.ellipse((x-53,150,x+53,220),fill=(238,224,195));d.polygon([(x-22,153),(x+22,153),(x,175)],fill=dark);d.line((x,175,x,195),fill=dark,width=3)
  else:
   d.polygon([(x,40),(x-118,85),(x-132,165),(x-70,245),(x+70,245),(x+132,165),(x+118,85)],fill=(45,105,76),outline=gold,width=3);d.ellipse((x-67,60,x+67,245),fill=(103,153,101));d.ellipse((x-42,153,x+42,224),fill=(169,183,113));d.line((x-28,198,x+28,198),fill=dark,width=3)
  for xx in [x-50,x+12]:d.rounded_rectangle((xx,118,xx+42,145),radius=6,fill=(9,17,19),outline=gold,width=2)
  d.line((x-8,127,x+12,127),fill=gold,width=4);d.line((x-65,245,x,400,x+65,245),fill=gold,width=3)
 d.rectangle((0,0,W-1,H-1),outline=(112,91,59),width=2);im.save(out/f'{name}.png',optimize=True)
