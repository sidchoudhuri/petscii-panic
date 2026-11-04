10 rem petscii panic! v05 christmas loader - https://m0nde.itch.io
20 poke53280,0:poke53281,0:poke53269,0
30 ifpeek(40709)=82thenpoke40709,0:poke45,peek(174):poke46,peek(175)
40 poke55,0:poke56,136:clr:dv=peek(186):ifdv<8thendv=8
50 ifpeek(36864)=76then80
60 printchr$(147)chr$(5)"loading petscii panic! ..."
70 load"panicmusic",dv,1
80 ifpeek(34816)<>76thenload"panicsnow",dv,1
90 rem ** most used variables first **
100 i=0:j=0:x=0:b=0:e=0:m=0:qx=0:pa=0:pf=0:zn=0:sp=40:wh=30:wr=0:k$="":tz=0
110 v1=54272:v2=54279:v3=54286
120 dimzx(2),za(2),zh(2),zy(2),zc(2),fa(2),fb(2),fc(2),hp(2),zl(2),bt(2),px(3)
130 w$=chr$(5):l$=chr$(153):g$=chr$(30)
140 fori=0to2:readfa(i),fb(i),fc(i),hp(i),zl(i),bt(i):next
150 data 9,10,11,4,1,16,12,13,14,7,1,32,15,56,57,11,3,64
160 fori=0to3:readpx(i):next:data 24,64,108,174
170 rem ** sid: use the saved setting, or detect a 2nd sid at $d420 **
180 ifpeek(40704)=80thens2=peek(40705):goto200
190 gosub1410
200 mv=peek(40706)-1:ev=peek(40707)-1:ifmv<0ormv>15thenmv=9
210 ifev<0orev>15thenev=15
220 gosub770
230 rem ** charset at $c800 (font copy trick by eyvind ebsen), then sprites **
240 c=peek(52223)<>88:ifc=0andpeek(52863)=79then340
250 ifc=0then290
260 poke56334,peek(56334)and254:poke1,peek(1)and251
270 poke88,0:poke89,208:poke90,0:poke91,216:poke781,9:poke782,0:sys41964
280 poke1,peek(1)or4:poke56334,peek(56334)or1
290 readn:fori=1ton:readb:a=49152+64*b:forj=0to20:x=0:y=0:ifj<16thenreadx,y
300 pokea+3*j,x:pokea+3*j+1,y:pokea+3*j+2,0:nextj,i:poke52863,79
310 ifc=0then340
320 readn:fori=1ton:readb:a=51200+8*b:forj=0to7:readx:pokea+j,x:nextj,i
330 poke52223,88
340 rem ** white mower handle: hires chars 240-243 behind the mower sprite **
350 fori=0to7:v=peek(52160+i):x=-240*((vand192)>0)-15*((vand48)>0)
360 y=-240*((vand12)>0)-15*((vand3)>0):a=53120-16*(i>3)+2*(iand3)
370 pokea,x:pokea+1,x:pokea+8,y:pokea+9,y:next
380 x=rnd(-(ti*(peek(53266)+ti)))
390 poke56578,peek(56578)or3:poke56576,peek(56576)and252
400 poke53272,18:poke648,196:poke53270,200:printchr$(8);
410 poke53285,13:poke53286,8:poke53276,255:poke53277,255:poke53271,255
420 rem ** the peashooter (sprite 2) goes behind its hat characters **
430 poke53275,4
440 fori=0to7:poke53249+2*i,58:next:poke53264,0
450 poke51192,7:poke51193,3:poke51194,1:poke51195,4
460 poke53287,2:poke53288,7:poke53289,5:poke53290,1:poke53294,5
470 fori=0to3:poke53248+2*i,px(i):next
480 rem ** music starts only now, after all the loading and setup **
490 sys34822:ifpeek(789)<>144thenpoke36879,mv:poke36870,s2:sys36864
500 gosub1160:e=15-8*(wh<1)+16*za(0)+32*za(1)+64*za(2)+128*pa:poke53269,e
510 sp=sp-1:ifsp<1thengosub940
520 tz=-1:mx=999:fori=0to2:ifza(i)thengosub820
530 ifza(i)thenifzx(i)<mxthenmx=zx(i):tz=i
540 next
550 ifpa=0thenifzn>0thenifpf<-20then990
560 ifpathen1010
570 pf=pf-1:ifpf=0thenpoke51194,1
580 m=-16*(zx(0)>255)-32*(zx(1)>255)-64*(zx(2)>255)-128*(qx>255):poke53264,m
590 ifwh<1thenwr=wr-1:ifwr=0thenwh=30:poke51195,4:e=eor8:poke53269,e:gosub760
600 getk$:ifk$=""then510
610 f$="":ifk$="m"thenf$="panicmc":n$="multicolor graphics"
620 ifk$="o"thenf$="panicpetscii":n$="original petscii version"
630 ifk$="t"thenf$="panicxmas":n$="christmas trailer"
640 iff$<>""then1070
650 ifk$="i"thensys34822:poke53269,0:gosub1450:goto500
660 ifk$="c"thensys34822:poke53269,0:gosub1630:goto500
670 ifk$="s"thensys34822:poke53269,0:gosub1710:goto500
680 ifk$="q"then1110
690 goto510
700 pokev1+1,40:pokev1+5,7:pokev1+4,128:pokev1+4,129
710 pokev1+1,12:pokev1+4,17:return
720 pokev1+1,20:pokev1+5,7:pokev1+4,128:pokev1+4,129
730 pokev1+1,6:pokev1+4,65:return
740 pokev3+5,5:pokev3+1,70:pokev3+4,128:pokev3+4,129:pokev3+1,30
750 pokev3+1,60:pokev3+1,24:pokev3+1,45:return
760 pokev2+1,200:pokev2+5,115:pokev2+4,128:pokev2+4,129:return
770 fori=54272to54295:pokei,0:next:poke54294,100:poke54295,241
780 poke54275,8:poke54277,7:poke54280,20:poke54284,9:poke54287,12:poke54291,9
790 v2=54279:v3=54286:ifs2=0thenv2=v1:v3=v1
800 poke54296,16+ev:ifs2thenpoke54328,mv
810 return
820 b=0:x=zx(i):ifx<=200+66*(wh<1)thenb=1
830 forj=0to2:ifj<>ithenifza(j)thenifzx(j)<xthenifx-zx(j)<20thenb=2
840 next:ifbthen880
850 x=x-1:zx(i)=x:poke53256+2*i,xand255:j=fa(zy(i))
860 if(xand4)thenj=fb(zy(i))
870 poke51196+i,j:return
880 ifb=2thenpoke51196+i,fa(zy(i)):return
890 zc(i)=zc(i)+1:ifzc(i)<4thenreturn
900 zc(i)=0:j=peek(51196+i):ifj=fc(zy(i))thenpoke51196+i,fa(zy(i)):return
910 poke51196+i,fc(zy(i)):gosub740:ifwh<1thenreturn
920 wh=wh-1:poke51195,4-(wh<21)-(wh<11):ifwh>0thenreturn
930 e=eand247:poke53269,e:wr=150:return
940 sp=60+int(rnd(1)*140):forj=0to2:ifza(j)=0then960
950 next:return
960 x=rnd(1)*10:k=-(x>=5)-(x>=8):zy(j)=k:zh(j)=hp(k):zx(j)=344:za(j)=1
970 zn=zn+1:poke53287+4+j,zl(k):poke51196+j,fa(k):poke53256+2*j,88
980 e=eorbt(j):poke53264,peek(53264)orbt(j):poke53269,e:j=2:next:return
990 pa=1:qx=136:poke53262,qx:poke51199,8:poke51194,2:pf=4:e=eor128
1000 poke53269,e:gosub700:goto570
1010 qx=qx+6:ifqx>340then1060
1020 iftz>=0thenifqx+10>=zx(tz)then1040
1030 poke53262,qxand255:goto570
1040 gosub720:zh(tz)=zh(tz)-1:ifzh(tz)>0then1060
1050 za(tz)=0:zn=zn-1:e=eand(255-bt(tz)):zx(tz)=0
1060 pa=0:qx=0:e=eand127:poke53269,e:goto570
1070 poke53269,0:sys34822:sys36867:poke53277,0:poke53271,0:poke53276,0
1080 poke56576,peek(56576)or3:poke53272,21:poke648,4
1090 poke53270,200:printchr$(147)w$"loading "n$" ..."
1100 poke40709,82:loadf$,dv
1110 r=21:c=9:gosub1150:printw$"quit petscii panic!? y/n";
1120 getk$:ifk$=""then1120
1130 ifk$<>"y"thengosub1160:goto510
1140 sys34822:sys36867:poke53269,0:sys64738
1150 poke214,r:poke211,c:sys58732:return
1160 sys34822
1170 printchr$(147);:fori=0to39:poke50176+i,64:poke55296+i,5:poke50376+i,64
1180 poke55496+i,5:next
1190 poke50216,240:poke50217,241:poke50256,242:poke50257,243
1200 poke55336,1:poke55337,1:poke55376,1:poke55377,1
1210 r=8:c=6:gosub1150:printw$"petscii panic! v05 "chr$(150)"christmas"
1220 r=9:c=16:gosub1150:printl$"by m0nde"
1230 r=11:c=9:gosub1150:printl$"m "g$"- "w$"multicolor graphics"
1240 r=12:c=9:gosub1150:printl$"o "g$"- "w$"original petscii version"
1250 r=13:c=9:gosub1150:printl$"t "g$"- "w$"christmas trailer"
1260 r=14:c=9:gosub1150:printl$"i "g$"- "w$"instructions"
1270 r=15:c=9:gosub1150:printl$"c "g$"- "w$"credits"
1280 r=16:c=9:gosub1150:printl$"s "g$"- "w$"sid setup (";
1290 printmid$(str$(peek(40710)),2);
1300 printleft$(" sids",4-(peek(40710)>1))" found)"
1310 r=17:c=9:gosub1150:printl$"q "g$"- "w$"quit"
1320 r=21:c=18:gosub1150:printg$mid$("ntsc pal",1+5*peek(678),4)
1330 r=22:c=9:gosub1150:printg$"https://m0nde.itch.io";
1340 rem ** santa hat on the peashooter, no snow over it, then snow **
1350 poke50186,244:poke55306,1:poke50187,245:poke55307,2
1360 poke50188,246:poke55308,2:poke50227,247:poke55347,1
1370 poke50228,247:poke55348,1:poke50229,248:poke55349,1
1380 poke50226,249:poke50230,249:fori=50266to50270:pokei,249:next
1390 fori=50306to50309:pokei,249:next:fori=50348to50349:pokei,249:next
1400 sys34816:return
1410 sys36867:poke54290,8:poke54318,0:poke54319,1:poke54322,33:u=peek(54331)
1420 t=0:fori=1to20:t=t+peek(54299):next:s2=-(t=0andpeek(54331)<>u)
1430 poke54322,0:poke54290,0:poke40705,s2:poke40710,s2+1:poke40704,80
1440 poke40708,0:return
1450 printchr$(147)w$"petscii panic! v05 xmas - how to play":print
1460 printl$"hold the lawn against 6 zombie waves":print
1470 printw$"joystick (port 2)   keyboard"
1480 printl$"stick "g$"... "w$"move      "l$"w a s d "g$". "w$"move"
1490 printl$"fire  "g$"... "w$"plant     "l$"space   "g$". "w$"plant"
1500 printl$"keys 1-4 "w$"choose seed":print
1510 printw$"1 peashooter  "l$"100  "g$"shoots its lane"
1520 printw$"2 sunflower    "l$"50  "g$"makes more sun"
1530 printw$"3 wall-nut     "l$"50  "g$"blocks zombies"
1540 printw$"4 cherry bomb "l$"150+ "g$"clears a 3x3 area":print
1550 printl$"each lane has one lawnmower. if a zombie"
1560 printl$"gets past it again, "w$"game over!":print
1570 ifs2thenprintl$"m "g$"- "w$"music  "l$"e "g$"- "w$"sound effects volume"
1580 ifs2=0thenprintl$"v "g$"- "w$"volume"
1590 printl$"q "g$"- "w$"quit to the menu (asks to confirm)":print
1600 printw$"press any key";
1610 getk$:ifk$=""then1610
1620 return
1630 printchr$(147)w$"petscii panic! v05 christmas":print
1640 printw$"design, code and graphics by m0nde":print
1650 printl$"music: "w$"backyard panic by m0nde":print
1660 printl$"snow routine by "w$"eyvind ebsen":print
1670 printl$"thanks to "w$"eyvind ebsen (font copy)":print
1680 printg$"https://m0nde.itch.io":print
1690 printg$"(c)2026 m0nde - cc by-nc-sa 4.0":print:print
1700 printw$"press any key";:goto1610
1710 printchr$(147)w$"sid configuration":print
1720 n=peek(40710):printl$"found: "w$mid$(str$(n),2)left$(" sids",4-(n>1))
1730 printg$"  $d400"left$("  $d420",-7*(n=2)):print
1740 o=peek(40708):fori=0to2:printg$mid$(" >",1-(i=o),1)l$mid$(str$(i+1),2)" ";
1750 x$="auto detect     one sid         two sids, music on $d420"
1760 printw$mid$(x$,i*16+1,24)
1770 next:print
1780 ifs2thenprintl$"m "g$"- "w$"music volume  "l$"e "g$"- "w$"sound fx volume"
1790 ifs2=0thenprintl$"v "g$"- "w$"volume"
1800 printl$"return "g$"- "w$"back"
1810 getk$:ifk$=""then1810
1820 ifk$=chr$(13)thenreturn
1830 ifk$>="1"andk$<="3"then1860
1840 ifk$="m"ork$="e"ork$="v"thengosub1910
1850 goto1810
1860 o=val(k$)-1:poke40708,o:ifo=0thengosub1410:poke40708,0
1870 ifo=1thens2=0
1880 ifo=2thens2=1
1890 sys36867:poke40705,s2:gosub770
1900 poke36879,mv:poke36870,s2:sys36864:goto1710
1910 ifs2=0andk$<>"v"thenreturn
1920 ifs2andk$="v"thenreturn
1930 ifk$="m"thenmv=(mv+3)*-(mv<15):poke54328,mv:poke36879,mv:poke40706,mv+1
1940 ifk$<>"m"thenev=(ev+3)*-(ev<15):poke54296,16+ev:poke40707,ev+1
1950 r=20:c=0:gosub1150:x=mv:ifk$<>"m"thenx=ev
1960 x=int(x/3+.5):printw$mid$("music   sound fx",1-8*(k$<>"m"),8)" ";
1970 printchr$(18)left$("     ",x)chr$(146)left$(".....",5-x)" ";:return
1980 rem ** sprites: count, then block + 16 rows of 2 bytes **
1990 data 17,1,5,64,21,80,81,82,85,90,85,84,85,86,21,80,5,64,2,0,2,0,82,0,22
2000 data 20,2,80,2,0,2,0,0,0,2,5,64,21,82,81,90,85,80,85,80,85,90,21,82,5,64
2010 data 2,0,2,0,82,0,22,20,2,80,2,0,2,0,0,0,3,34,136,170,170,175,250,179,206
2020 data 191,254,188,62,175,250,42,168,33,72,1,64,81,69,21,84,1,64,1,64,1,64
2030 data 0,0,4,34,128,10,160,63,252,255,255,250,40,248,227,255,255,255,255
2040 data 255,255,255,255,252,63,255,255,255,243,63,252,63,252,15,240,5,34,128
2050 data 10,160,63,60,255,63,250,40,248,227,255,207,255,243,255,255,255,255
2060 data 252,63,255,255,255,243,63,252,63,252,15,240,6,34,128,10,160,60,192
2070 data 255,60,250,40,248,227,255,63,252,255,255,15,255,243,240,15,252,255
2080 data 243,243,60,252,63,204,15,240,7,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,170
2090 data 42,170,170,170,170,170,190,190,60,60,0,0,0,0,8,0,0,0,0,20,0,86,0,90
2100 data 0,40,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,9,62,0,170,0,85,0,133
2110 data 0,85,0,21,0,17,0,60,0,95,0,63,0,95,0,63,0,60,0,51,0,51,0,81,0,10,62
2120 data 0,170,0,85,0,133,0,85,0,21,0,17,0,60,0,63,0,95,0,63,0,95,0,60,0,195
2130 data 0,195,0,65,0,11,62,0,170,0,85,0,133,0,5,0,1,0,81,0,60,0,95,0,63,0,95
2140 data 0,63,0,60,0,51,0,51,0,81,0,12,12,0,60,0,63,0,255,0,133,0,85,0,17,0
2150 data 60,0,95,0,63,0,95,0,63,0,60,0,51,0,51,0,81,0,13,12,0,60,0,63,0,255,0
2160 data 133,0,85,0,17,0,60,0,63,0,95,0,63,0,95,0,60,0,195,0,195,0,65,0,14,12
2170 data 0,60,0,63,0,255,0,5,0,1,0,81,0,60,0,95,0,63,0,95,0,63,0,60,0,51,0,51
2180 data 0,81,0,15,40,0,170,0,170,0,170,0,69,0,85,0,17,0,60,0,95,0,63,0,95,0
2190 data 63,0,60,0,51,0,51,0,81,0,56,40,0,170,0,170,0,170,0,69,0,85,0,17,0,60
2200 data 0,63,0,95,0,63,0,95,0,60,0,195,0,195,0,65,0,57,40,0,170,0,170,0,170
2210 data 0,5,0,1,0,81,0,60,0,95,0,63,0,95,0,63,0,60,0,51,0,51,0,81,0
2220 rem ** custom chars: count, then code + 8 bytes **
2230 data 58,65,58,10,255,21,81,85,85,85,66,0,128,64,80,83,95,84,87,67,21,5,3
2240 data 3,83,23,3,3,68,80,64,0,0,0,20,80,0,69,0,128,64,83,95,80,80,95,70,51
2250 data 255,250,226,234,232,250,63,71,204,255,175,139,171,43,175,252,72,49,1
2260 data 81,21,1,1,1,0,73,76,64,69,84,64,64,64,0,74,0,20,84,196,84,20,0,0,75
2270 data 32,32,168,196,84,20,0,0,76,252,252,252,68,84,20,0,0,77,0,60,252,204
2280 data 252,60,0,0,78,48,48,252,204,252,60,0,0,79,252,252,252,204,252,60,0,0
2290 data 81,0,0,0,0,20,87,95,60,87,43,255,85,197,85,21,17,40,88,8,40,42,170
2300 data 197,85,17,40,89,60,255,255,255,69,85,17,40,90,43,255,85,197,5,1,81
2310 data 40,91,8,40,42,170,5,1,81,40,92,60,255,255,255,5,1,81,40,94,90,42,90
2320 data 42,40,34,34,81,95,42,90,42,90,40,130,130,65,96,51,15,42,170,175,172
2330 data 170,170,97,192,240,168,170,60,178,170,170,98,170,170,168,170,170,42
2340 data 42,10,99,170,170,42,170,162,168,168,160,100,51,15,42,170,175,172,170
2350 data 170,101,192,240,40,42,60,178,138,162,102,170,170,168,170,170,42,42
2360 data 10,103,170,170,42,170,162,168,168,160,104,51,15,40,170,175,172,170
2370 data 168,105,192,240,128,40,60,178,42,170,106,170,170,160,168,162,40,42
2380 data 10,107,10,162,10,170,162,168,136,160,108,0,1,4,16,16,16,255,255,109
2390 data 84,64,16,4,4,1,4,63,110,204,255,255,60,0,0,0,0,111,255,51,255,255
2400 data 255,60,0,0,112,0,1,4,60,255,195,255,243,113,84,16,4,60,255,195,255
2410 data 207,114,255,255,63,15,0,0,0,0,115,255,255,252,240,0,0,0,0,116,195,51
2420 data 14,250,58,235,43,235,117,3,12,188,172,171,235,232,235,118,58,250,58
2430 data 51,195,3,0,0,119,172,175,172,204,12,3,0,0,120,192,48,48,12,12,3,3,3
2440 data 121,0,0,0,0,0,0,0,0,122,0,63,255,255,235,40,0,0,123,255,255,255,255
2450 data 235,40,0,0,244,0,0,0,0,15,15,0,0,245,0,0,0,0,255,255,255,255,246,0,0
2460 data 0,0,0,0,240,240,247,255,255,0,0,0,0,0,0,248,240,240,0,0,0,0,0,0,249
2470 data 0,0,0,0,0,0,0,0
