10 rem petscii panic! v05 autumn loader - https://m0nde.itch.io
20 poke53280,0:poke53281,0:poke53269,0
30 ifpeek(40709)=82thenpoke40709,0:poke45,peek(174):poke46,peek(175)
40 poke55,0:poke56,135:clr:dv=peek(186):ifdv<8thendv=8
50 ifpeek(36864)=76then80
60 printchr$(147)chr$(5)"loading petscii panic! ..."
70 load"panicmusic",dv,1
80 ifpeek(34816)<>76thenload"panicleaves",dv,1
90 rem ** most used variables first **
100 i=0:j=0:x=0:b=0:e=0:m=0:qx=0:pa=0:pf=0:zn=0:sp=40:wh=30:wr=0:k$="":tz=0
110 v1=54272:v2=54279:v3=54286
120 dimzx(2),za(2),zh(2),zy(2),zc(2),fa(2),fb(2),fc(2),hp(2),zl(2),bt(2),px(3)
130 w$=chr$(5):l$=chr$(153):g$=chr$(30)
140 fori=0to2:readfa(i),fb(i),fc(i),hp(i),zl(i),bt(i):next
150 data 9,10,11,4,7,16,12,13,14,7,1,32,15,56,57,11,3,64
160 fori=0to3:readpx(i):next:data 24,64,108,174
170 rem ** sid: use the saved setting, or detect a 2nd sid at $d420 **
180 ifpeek(40704)=80thens2=peek(40705):goto200
190 gosub1320
200 mv=peek(40706)-1:ev=peek(40707)-1:ifmv<0ormv>15thenmv=9
210 ifev<0orev>15thenev=15
220 gosub750
230 rem ** charset at $c800 (font copy trick by eyvind ebsen), then sprites **
240 c=peek(52223)<>99:ifc=0andpeek(52863)=80then340
250 ifc=0then290
260 poke56334,peek(56334)and254:poke1,peek(1)and251
270 poke88,0:poke89,208:poke90,0:poke91,216:poke781,9:poke782,0:sys41964
280 poke1,peek(1)or4:poke56334,peek(56334)or1
290 readn:fori=1ton:readb:a=49152+64*b:forj=0to20:x=0:y=0:ifj<16thenreadx,y
300 pokea+3*j,x:pokea+3*j+1,y:pokea+3*j+2,0:nextj,i:poke52863,80
310 ifc=0then340
320 readn:fori=1ton:readb:a=51200+8*b:forj=0to7:readx:pokea+j,x:nextj,i
330 poke52223,99
340 rem ** white mower handle: hires chars 240-243 behind the mower sprite **
350 fori=0to7:v=peek(52160+i):x=-240*((vand192)>0)-15*((vand48)>0)
360 y=-240*((vand12)>0)-15*((vand3)>0):a=53120-16*(i>3)+2*(iand3)
370 pokea,x:pokea+1,x:pokea+8,y:pokea+9,y:next
380 x=rnd(-(ti*(peek(53266)+ti)))
390 poke56578,peek(56578)or3:poke56576,peek(56576)and252
400 poke53272,18:poke648,196:poke53270,200:printchr$(8);
410 poke53285,13:poke53286,8:poke53276,255:poke53277,255:poke53271,255
420 fori=0to7:poke53249+2*i,58:next:poke53264,0
430 poke51192,7:poke51193,3:poke51194,1:poke51195,4
440 poke53287,2:poke53288,7:poke53289,5:poke53290,7:poke53294,5
450 fori=0to3:poke53248+2*i,px(i):next
460 rem ** music starts only now, after all the loading and setup **
470 sys34822:ifpeek(789)<>144thenpoke36879,mv:poke36870,s2:sys36864
480 gosub1140:e=15-8*(wh<1)+16*za(0)+32*za(1)+64*za(2)+128*pa:poke53269,e
490 sp=sp-1:ifsp<1thengosub920
500 tz=-1:mx=999:fori=0to2:ifza(i)thengosub800
510 ifza(i)thenifzx(i)<mxthenmx=zx(i):tz=i
520 next
530 ifpa=0thenifzn>0thenifpf<-20then970
540 ifpathen990
550 pf=pf-1:ifpf=0thenpoke51194,1
560 m=-16*(zx(0)>255)-32*(zx(1)>255)-64*(zx(2)>255)-128*(qx>255):poke53264,m
570 ifwh<1thenwr=wr-1:ifwr=0thenwh=30:poke51195,4:e=eor8:poke53269,e:gosub740
580 getk$:ifk$=""then490
590 f$="":ifk$="m"thenf$="panicmc":n$="multicolor graphics"
600 ifk$="o"thenf$="panicpetscii":n$="original petscii version"
610 ifk$="t"thenf$="panicautumn":n$="autumn trailer"
620 iff$<>""then1050
630 ifk$="i"thensys34822:poke53269,0:gosub1360:goto480
640 ifk$="c"thensys34822:poke53269,0:gosub1540:goto480
650 ifk$="s"thensys34822:poke53269,0:gosub1620:goto480
660 ifk$="q"then1090
670 goto490
680 pokev1+1,40:pokev1+5,7:pokev1+4,128:pokev1+4,129
690 pokev1+1,12:pokev1+4,17:return
700 pokev1+1,20:pokev1+5,7:pokev1+4,128:pokev1+4,129
710 pokev1+1,6:pokev1+4,65:return
720 pokev3+5,5:pokev3+1,70:pokev3+4,128:pokev3+4,129:pokev3+1,30
730 pokev3+1,60:pokev3+1,24:pokev3+1,45:return
740 pokev2+1,200:pokev2+5,115:pokev2+4,128:pokev2+4,129:return
750 fori=54272to54295:pokei,0:next:poke54294,100:poke54295,241
760 poke54275,8:poke54277,7:poke54280,20:poke54284,9:poke54287,12:poke54291,9
770 v2=54279:v3=54286:ifs2=0thenv2=v1:v3=v1
780 poke54296,16+ev:ifs2thenpoke54328,mv
790 return
800 b=0:x=zx(i):ifx<=200+66*(wh<1)thenb=1
810 forj=0to2:ifj<>ithenifza(j)thenifzx(j)<xthenifx-zx(j)<20thenb=2
820 next:ifbthen860
830 x=x-1:zx(i)=x:poke53256+2*i,xand255:j=fa(zy(i))
840 if(xand4)thenj=fb(zy(i))
850 poke51196+i,j:return
860 ifb=2thenpoke51196+i,fa(zy(i)):return
870 zc(i)=zc(i)+1:ifzc(i)<4thenreturn
880 zc(i)=0:j=peek(51196+i):ifj=fc(zy(i))thenpoke51196+i,fa(zy(i)):return
890 poke51196+i,fc(zy(i)):gosub720:ifwh<1thenreturn
900 wh=wh-1:poke51195,4-(wh<21)-(wh<11):ifwh>0thenreturn
910 e=eand247:poke53269,e:wr=150:return
920 sp=60+int(rnd(1)*140):forj=0to2:ifza(j)=0then940
930 next:return
940 x=rnd(1)*10:k=-(x>=5)-(x>=8):zy(j)=k:zh(j)=hp(k):zx(j)=344:za(j)=1
950 zn=zn+1:poke53287+4+j,zl(k):poke51196+j,fa(k):poke53256+2*j,88
960 e=eorbt(j):poke53264,peek(53264)orbt(j):poke53269,e:j=2:next:return
970 pa=1:qx=136:poke53262,qx:poke51199,8:poke51194,2:pf=4:e=eor128
980 poke53269,e:gosub680:goto550
990 qx=qx+6:ifqx>340then1040
1000 iftz>=0thenifqx+10>=zx(tz)then1020
1010 poke53262,qxand255:goto550
1020 gosub700:zh(tz)=zh(tz)-1:ifzh(tz)>0then1040
1030 za(tz)=0:zn=zn-1:e=eand(255-bt(tz)):zx(tz)=0
1040 pa=0:qx=0:e=eand127:poke53269,e:goto550
1050 poke53269,0:sys34822:sys36867:poke53277,0:poke53271,0:poke53276,0
1060 poke56576,peek(56576)or3:poke53272,21:poke648,4
1070 poke53270,200:printchr$(147)w$"loading "n$" ..."
1080 poke40709,82:loadf$,dv
1090 r=21:c=9:gosub1130:printw$"quit petscii panic!? y/n";
1100 getk$:ifk$=""then1100
1110 ifk$<>"y"thengosub1140:goto490
1120 sys34822:sys36867:poke53269,0:sys64738
1130 poke214,r:poke211,c:sys58732:return
1140 sys34822
1150 printchr$(147);:fori=0to39:poke50176+i,64:poke55296+i,5:poke50376+i,64
1160 poke55496+i,5:next
1170 poke50216,240:poke50217,241:poke50256,242:poke50257,243
1180 poke55336,1:poke55337,1:poke55376,1:poke55377,1
1190 r=8:c=7:gosub1130:printw$"petscii panic! v05 "chr$(158)"autumn"
1200 r=9:c=16:gosub1130:printl$"by m0nde"
1210 r=11:c=9:gosub1130:printl$"m "g$"- "w$"multicolor graphics"
1220 r=12:c=9:gosub1130:printl$"o "g$"- "w$"original petscii version"
1230 r=13:c=9:gosub1130:printl$"t "g$"- "w$"autumn trailer"
1240 r=14:c=9:gosub1130:printl$"i "g$"- "w$"instructions"
1250 r=15:c=9:gosub1130:printl$"c "g$"- "w$"credits"
1260 r=16:c=9:gosub1130:printl$"s "g$"- "w$"sid setup (";
1270 printmid$(str$(peek(40710)),2);
1280 printleft$(" sids",4-(peek(40710)>1))" found)"
1290 r=17:c=9:gosub1130:printl$"q "g$"- "w$"quit"
1300 r=21:c=18:gosub1130:printg$mid$("ntsc pal",1+5*peek(678),4)
1310 r=22:c=9:gosub1130:printg$"https://m0nde.itch.io";:sys34816:return
1320 sys36867:poke54290,8:poke54318,0:poke54319,1:poke54322,33:u=peek(54331)
1330 t=0:fori=1to20:t=t+peek(54299):next:s2=-(t=0andpeek(54331)<>u)
1340 poke54322,0:poke54290,0:poke40705,s2:poke40710,s2+1:poke40704,80
1350 poke40708,0:return
1360 printchr$(147)w$"petscii panic! v05 autumn - how to play":print
1370 printl$"hold the lawn against 6 zombie waves":print
1380 printw$"joystick (port 2)   keyboard"
1390 printl$"stick "g$"... "w$"move      "l$"w a s d "g$". "w$"move"
1400 printl$"fire  "g$"... "w$"plant     "l$"space   "g$". "w$"plant"
1410 printl$"keys 1-4 "w$"choose seed":print
1420 printw$"1 peashooter  "l$"100  "g$"shoots its lane"
1430 printw$"2 sunflower    "l$"50  "g$"makes more sun"
1440 printw$"3 wall-nut     "l$"50  "g$"blocks zombies"
1450 printw$"4 cherry bomb "l$"150+ "g$"clears a 3x3 area":print
1460 printl$"each lane has one lawnmower. if a zombie"
1470 printl$"gets past it again, "w$"game over!":print
1480 ifs2thenprintl$"m "g$"- "w$"music  "l$"e "g$"- "w$"sound effects volume"
1490 ifs2=0thenprintl$"v "g$"- "w$"volume"
1500 printl$"q "g$"- "w$"quit to the menu (asks to confirm)":print
1510 printw$"press any key";
1520 getk$:ifk$=""then1520
1530 return
1540 printchr$(147)w$"petscii panic! v05 autumn":print
1550 printw$"design, code and graphics by m0nde":print
1560 printl$"music: "w$"backyard panic by m0nde":print
1570 printl$"leaves based on "w$"eyvind ebsen's snow":print
1580 printl$"thanks to "w$"eyvind ebsen (font copy)":print
1590 printg$"https://m0nde.itch.io":print
1600 printg$"(c)2026 m0nde - cc by-nc-sa 4.0":print:print
1610 printw$"press any key";:goto1520
1620 printchr$(147)w$"sid configuration":print
1630 n=peek(40710):printl$"found: "w$mid$(str$(n),2)left$(" sids",4-(n>1))
1640 printg$"  $d400"left$("  $d420",-7*(n=2)):print
1650 o=peek(40708):fori=0to2:printg$mid$(" >",1-(i=o),1)l$mid$(str$(i+1),2)" ";
1660 x$="auto detect     one sid         two sids, music on $d420"
1670 printw$mid$(x$,i*16+1,24)
1680 next:print
1690 ifs2thenprintl$"m "g$"- "w$"music volume  "l$"e "g$"- "w$"sound fx volume"
1700 ifs2=0thenprintl$"v "g$"- "w$"volume"
1710 printl$"return "g$"- "w$"back"
1720 getk$:ifk$=""then1720
1730 ifk$=chr$(13)thenreturn
1740 ifk$>="1"andk$<="3"then1770
1750 ifk$="m"ork$="e"ork$="v"thengosub1820
1760 goto1720
1770 o=val(k$)-1:poke40708,o:ifo=0thengosub1320:poke40708,0
1780 ifo=1thens2=0
1790 ifo=2thens2=1
1800 sys36867:poke40705,s2:gosub750
1810 poke36879,mv:poke36870,s2:sys36864:goto1620
1820 ifs2=0andk$<>"v"thenreturn
1830 ifs2andk$="v"thenreturn
1840 ifk$="m"thenmv=(mv+3)*-(mv<15):poke54328,mv:poke36879,mv:poke40706,mv+1
1850 ifk$<>"m"thenev=(ev+3)*-(ev<15):poke54296,16+ev:poke40707,ev+1
1860 r=20:c=0:gosub1130:x=mv:ifk$<>"m"thenx=ev
1870 x=int(x/3+.5):printw$mid$("music   sound fx",1-8*(k$<>"m"),8)" ";
1880 printchr$(18)left$("     ",x)chr$(146)left$(".....",5-x)" ";:return
1890 rem ** sprites: count, then block + 16 rows of 2 bytes **
1900 data 17,1,0,64,15,240,63,252,21,80,81,82,85,90,85,84,85,86,21,80,5,64,2,0
1910 data 2,0,82,0,22,20,2,80,2,0,2,0,64,15,240,63,252,21,82,81,90,85,80,85,80
1920 data 85,90,21,82,5,64,2,0,2,0,82,0,22,20,2,80,2,0,3,34,136,170,170,175
1930 data 250,179,206,191,254,188,62,175,250,42,168,33,72,1,64,81,69,21,84,1
1940 data 64,1,64,1,64,0,0,4,1,64,0,64,63,252,255,255,255,255,251,239,235,235
1950 data 255,255,254,191,255,255,234,171,251,239,255,255,255,255,63,252,15
1960 data 240,5,1,64,0,64,63,252,255,63,255,207,251,239,235,227,255,255,254
1970 data 191,207,255,234,171,251,239,243,255,252,255,63,252,15,240,6,0,0,0,64
1980 data 63,192,255,48,255,204,251,227,235,195,255,207,254,63,207,63,234,43
1990 data 251,47,243,63,252,255,63,60,15,48,7,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
2000 data 0,170,42,170,170,170,170,170,190,190,60,60,0,0,0,0,8,0,0,0,0,0,0,0,0
2010 data 20,0,86,0,90,0,40,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,9,4,0,60,0,255,0
2020 data 187,0,255,0,171,0,255,0,60,0,95,0,63,0,95,0,63,0,60,0,51,0,51,0,81,0
2030 data 10,4,0,60,0,255,0,187,0,255,0,171,0,255,0,60,0,63,0,95,0,63,0,95,0
2040 data 60,0,195,0,195,0,65,0,11,4,0,60,0,255,0,187,0,255,0,255,0,171,0,60,0
2050 data 95,0,63,0,95,0,63,0,60,0,51,0,51,0,81,0,12,12,0,60,0,63,0,255,0,133
2060 data 0,85,0,17,0,60,0,95,0,63,0,95,0,63,0,60,0,51,0,51,0,81,0,13,12,0,60
2070 data 0,63,0,255,0,133,0,85,0,17,0,60,0,63,0,95,0,63,0,95,0,60,0,195,0,195
2080 data 0,65,0,14,12,0,60,0,63,0,255,0,5,0,1,0,81,0,60,0,95,0,63,0,95,0,63,0
2090 data 60,0,51,0,51,0,81,0,15,40,0,170,0,170,0,170,0,69,0,85,0,17,0,60,0,95
2100 data 0,63,0,95,0,63,0,60,0,51,0,51,0,81,0,56,40,0,170,0,170,0,170,0,69,0
2110 data 85,0,17,0,60,0,63,0,95,0,63,0,95,0,60,0,195,0,195,0,65,0,57,40,0,170
2120 data 0,170,0,170,0,5,0,1,0,81,0,60,0,95,0,63,0,95,0,63,0,60,0,51,0,51,0
2130 data 81,0
2140 rem ** custom chars: count, then code + 8 bytes **
2150 data 56,65,0,10,42,21,81,85,85,85,66,64,160,168,80,83,95,84,87,67,21,5,3
2160 data 3,83,23,3,3,68,80,64,0,0,0,20,80,0,69,64,160,168,83,95,80,80,95,70
2170 data 51,255,250,226,234,232,250,63,71,204,255,175,139,171,43,175,252,72
2180 data 49,1,81,21,1,1,1,0,73,76,64,69,84,64,64,64,0,74,0,20,84,196,84,20,0
2190 data 0,75,32,32,168,196,84,20,0,0,76,252,252,252,68,84,20,0,0,77,0,60,252
2200 data 204,252,60,0,0,78,48,48,252,204,252,60,0,0,79,252,252,252,204,252,60
2210 data 0,0,81,0,0,0,0,20,87,95,60,87,4,40,170,238,170,254,170,40,88,8,40,42
2220 data 170,197,85,17,40,89,60,255,255,255,69,85,17,40,90,4,40,170,238,170
2230 data 170,254,40,91,8,40,42,170,5,1,81,40,92,60,255,255,255,5,1,81,40,94
2240 data 90,42,90,42,40,34,34,81,95,42,90,42,90,40,130,130,65,96,1,0,42,170
2250 data 170,174,190,170,97,64,64,168,170,170,186,190,170,98,171,170,191,174
2260 data 170,170,42,10,99,234,170,254,186,170,170,168,160,100,1,0,42,170,170
2270 data 174,190,170,101,64,64,168,42,138,186,178,170,102,171,138,191,174,162
2280 data 168,42,10,103,234,170,254,186,170,170,168,160,104,0,0,42,170,170,174
2290 data 190,170,105,0,64,128,32,136,178,130,138,106,171,138,191,174,162,168
2300 data 42,10,107,42,42,62,58,42,170,40,32,108,0,1,4,16,16,16,255,255,109,84
2310 data 64,16,4,4,1,4,63,110,204,255,255,60,0,0,0,0,111,255,51,255,255,255
2320 data 60,0,0,112,0,1,4,60,255,195,255,243,113,84,16,4,60,255,195,255,207
2330 data 114,255,255,63,15,0,0,0,0,115,255,255,252,240,0,0,0,0,116,195,51,14
2340 data 250,58,235,43,235,117,3,12,188,172,171,235,232,235,118,58,250,58,51
2350 data 195,3,0,0,119,172,175,172,204,12,3,0,0,120,192,48,48,12,12,3,3,3,121
2360 data 0,0,0,0,0,0,0,0,122,0,63,255,255,235,40,0,0,123,255,255,255,255,235
2370 data 40,0,0,250,206,200,51,240,184,168,175,238,251,194,12,51,186,172,251
2380 data 191,190,252,48,206,138,200,3,187,170,175,253,60,188,168,60,12,44,239
2390 data 234
