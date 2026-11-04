10 rem petscii panic! v05 - christmas trailer - https://m0nde.itch.io
20 ifpeek(40709)=82thenpoke40709,0:poke45,peek(174):poke46,peek(175):clr
30 ifpeek(40704)=80andpeek(36864)=76and(peek(52223)=77orpeek(52223)=88)then50
40 print"please load petsciipanic first":end
50 dv=peek(186):ifdv<8thendv=8
60 poke53280,0:poke53281,0:poke53269,0:printchr$(147)chr$(142)chr$(8)
70 rem ** 2 sids: music at the lowest notch. 1 sid: loudest **
80 s2=peek(40705):ev=peek(40707)-1:ifev<0orev>15thenev=15
90 mv=3:ifs2=0thenev=15
100 fori=54272to54295:pokei,0:next:poke54294,100:poke54295,241
110 poke54275,8:poke54277,7:poke54280,20:poke54284,9:poke54287,12:poke54291,9
120 poke54296,16+ev:ifs2thenpoke54328,mv
130 ifpeek(789)<>144thenpoke36879,mv:poke36870,s2:sys36864
140 rem ** machine code at $0c00 (3072), data from $1c00. q quits **
150 poke2,s2:sys3072
160 sys36867:printchr$(147)chr$(5)"loading petscii panic! ..."
170 poke40709,82:load"petsciipanic",dv
