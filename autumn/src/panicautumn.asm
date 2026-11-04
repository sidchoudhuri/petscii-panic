tsc     = 7168
tco     = 7317
bsc     = 7466
bco     = 8185
hch     = 8904
hck     = 8920
patch   = 8936
hstart  = 9036
flakech = 9876
rnd     = 10004
qbit    = 10260
fcol    = 10264
fx0     = 10280
fy0     = 10328
mlo     = 10376
mhi     = 10397
slo     = 10418
shi     = 10439
chi     = 10460
strips  = 10481
script  = 18219
loop    = 18226
cmds    = 20070
cmdloop = 20070
mcgrid  = 0
mcpalc  = 0
mcpalk  = 0
mcstream= 0
petgrid = 0
petpalc = 0
petpalk = 0
petstream= 0
tlen    = 109
blen    = 679
end     = 20075
skipon  = 37528
skipcnt = 37529
s2      = $02
; zero page: BASIC's floating point work area $57-$6e, free while SYS runs
src     = $57
dst     = $59
sdst    = $5b
sp      = $5d
ip      = $5f
gp      = $61
pc      = $63
pk      = $65
fp      = $67
bp2     = $69
sx      = $6b
cp      = $6d
        .org 3072
start:  sei
        ldx #25
sv0:    lda $57,x
        sta zpsave,x
        dex
        bpl sv0
        lda #$7f
        sta $dc0d
        lda $dc0d
        lda $02a6
        eor #1
        sta skipon
        lda #0
        sta skipcnt
        ldx #varend-varbase
st0:    sta varbase-1,x
        dex
        bne st0
        lda #6
        sta botx
        lda #16
        sta midmc
        lda #$02
        sta midd018
        lda #>$c000
        sta front
        lda s2
        beq st1
        lda #7
        sta v2o
        lda #14
        sta v3o
st1:    lda $dd02
        ora #3
        sta $dd02
        lda $dd00
        and #$fc
        sta $dd00
        lda #$02
        sta $d018
        lda #0
        sta $d020
        sta $d021
        lda #13
        sta $d022
        lda #8
        sta $d023
        lda #$c8
        sta $d016
        jsr mkmid
        ldx #0
pt0:    lda patch,x
        sta ip
        lda patch+1,x
        sta ip+1
        ldy #0
pt1:    lda patch+2,x
        sta (ip),y
        inx
        iny
        cpy #8
        bne pt1
        inx
        inx
        cpx #100
        bne pt0
        jsr scrinit
        jsr snowinit
        lda #<irq
        sta $0314
        lda #>irq
        sta $0315
        lda #20
        sta $d012
        lda $d011
        and #$7f
        sta $d011
        lda #1
        sta $d01a
        sta $d019
        lda #<script
        sta sp
        lda #>script
        sta sp+1
        cli
        jsr dotick
        lda #<cmds
        sta cp
        lda #>cmds
        sta cp+1
        jsr nextcmd

; ------------------------------------------------ main loop: once per frame
main:   lda fc
wf:     cmp fc
        beq wf
        jsr $ffe4
        cmp #81
        bne m1
        jmp quit
m1:     lda mode
        cmp #1
        bne m2
        inc cnt
        lda cnt
        cmp #4
        bcc m1a
        lda #0
        sta cnt
        jsr dotick
m1a:    jsr snow
        jsr countdown
        jmp main
m2:     cmp #2
        bne m2w
        jsr panframe
        jmp main
m2w:    cmp #4
        bne m3
        jsr wipeframe
        jmp main
m3:     inc cnt
        lda cnt
        cmp #6
        bcc main
        lda #0
        sta cnt
        jsr gametick
        jsr countdown
        jmp main

countdown: lda left
        bne cd1
        dec left+1
cd1:    dec left
        lda left
        ora left+1
        bne cd2
        jmp nextcmd
cd2:    rts

; ------------------------------------------------ director
nextcmd: ldy #0
        lda (cp),y
        cmp #255
        bne nc1
        lda #<cmdloop
        sta cp
        lda #>cmdloop
        sta cp+1
        jmp nextcmd
nc1:    sta mode
        lda #0
        sta cnt
        lda mode
        cmp #1
        bne nc3
        iny
        lda (cp),y
        beq nc2
        lda #<loop
        sta sp
        lda #>loop
        sta sp+1
nc2:    iny
        lda (cp),y
        sta left
        iny
        lda (cp),y
        sta left+1
        lda #4
        jmp advcp
nc3:    cmp #3
        bne nc5
        iny
        lda (cp),y
        bne nc4
        lda #<mcstream
        sta gp
        lda #>mcstream
        sta gp+1
        lda #<mcpalc
        sta pc
        lda #>mcpalc
        sta pc+1
        lda #<mcpalk
        sta pk
        lda #>mcpalk
        sta pk+1
        jmp nc4b
nc4:    lda #<petstream
        sta gp
        lda #>petstream
        sta gp+1
        lda #<petpalc
        sta pc
        lda #>petpalc
        sta pc+1
        lda #<petpalk
        sta pk
        lda #>petpalk
        sta pk+1
nc4b:   iny
        lda (cp),y
        sta left
        iny
        lda (cp),y
        sta left+1
        lda #4
        jmp advcp
nc5:    cmp #4
        bne nc6
        iny
        lda (cp),y
        sta kind
        iny
        lda (cp),y
        sta newmc
        lda #0
        sta wk
        lda #3
        jmp advcp
nc6:    iny
        lda (cp),y
        sta npan
        iny
        lda (cp),y
        sta src1
        iny
        lda (cp),y
        sta src2
        iny
        lda (cp),y
        sta mc2
        lda #0
        sta shifts
        sta xs
        lda #1
        sta panning
        jsr mkmid
        jsr prep
        lda #5
advcp:  clc
        adc cp
        sta cp
        bcc ac1
        inc cp+1
ac1:    rts

; ------------------------------------------------ middle-region $d016 value
mkmid:  lda panning
        bne mk1
        lda midmc
        ora #8
        sta midd016
        rts
mk1:    lda midmc
        ora xs
        sta midd016
        rts

; ------------------------------------------------ pans
panframe: lda $d012
        cmp #140
        bcc panframe
        lda xs
        sec
        sbc #2
        bmi pf1
        sta xs
        jmp mkmid
pf1:    lda shifts
        cmp total
        bne pf2
        lda #0
        sta xs
        sta panning
        jsr mkmid
        jmp nextcmd
pf2:    jsr colshift
        lda front
        eor #4
        sta front
        lda midd018
        eor #$10
        sta midd018
        lda #6
        sta xs
        inc shifts
        lda shifts
        cmp #40
        bne pf3
        lda npan
        cmp #2
        bne pf3
        lda mc2
        asl
        asl
        asl
        asl
        sta midmc
pf3:    jsr mkmid
        lda shifts
        cmp total
        beq pf4
        jmp prep
pf4:    rts

; back buffer = front shifted left one, plus column 'shifts' of the incoming picture
prep:   lda npan
        asl
        asl
        asl
        sta total
        asl
        asl
        clc
        adc total
        sta total
        lda shifts
        ldx src1
        cmp #40
        bcc pr0
        sbc #40
        ldx src2
pr0:    sta col
        stx kind
        lda #80
        sta fp
        lda front
        sta fp+1
        lda #80
        sta bp2
        lda front
        eor #4
        sta bp2+1
        lda col
        sta sx
        lda #0
        sta sx+1
        lda kind
        cmp #1
        bne pr1
        lda #<hstart
        ldx #>hstart
        jmp pr4
pr1:    cmp #2
        bne pr2
        lda #<mcgrid
        ldx #>mcgrid
        jmp pr4
pr2:    lda #<petgrid
        ldx #>petgrid
pr4:    clc
        adc sx
        sta sx
        txa
        adc #0
        sta sx+1
        ldx #0
prrow:  ldy #1
pr5:    lda (fp),y
        dey
        sta (bp2),y
        iny
        iny
        cpy #40
        bne pr5
        lda kind
        bne pr6
        lda #32
        sta newc
        lda #0
        sta newk
        jmp pr9
pr6:    ldy #0
        lda (sx),y
        tay
        lda kind
        cmp #1
        bne pr7
        lda hch,y
        sta newc
        lda hck,y
        sta newk
        jmp pr9
pr7:    cmp #2
        bne pr8
        lda mcpalc,y
        sta newc
        lda mcpalk,y
        sta newk
        jmp pr9
pr8:    lda petpalc,y
        sta newc
        lda petpalk,y
        sta newk
pr9:    ldy #39
        lda newc
        sta (bp2),y
        lda newk
        sta colbuf,x
        lda fp
        clc
        adc #40
        sta fp
        sta bp2
        bcc pr10
        inc fp+1
        inc bp2+1
pr10:   lda sx
        clc
        adc #40
        sta sx
        bcc pr11
        inc sx+1
pr11:   inx
        cpx #21
        beq pr12
        jmp prrow
pr12:   rts

colshift: lda #<$d850
        sta fp
        lda #>$d850
        sta fp+1
        ldx #0
cs1:    ldy #1
cs2:    lda (fp),y
        dey
        sta (fp),y
        iny
        iny
        cpy #40
        bne cs2
        ldy #39
        lda colbuf,x
        sta (fp),y
        lda fp
        clc
        adc #40
        sta fp
        bcc cs3
        inc fp+1
cs3:    inx
        cpx #21
        bne cs1
        rts

; ------------------------------------------------ wipe: one row every 2 frames, top to bottom
; rows above the bar are the new picture (new mode), the bar row is a green line
; (looks the same in both modes, so the mode can change inside it), rows below are old
wipeframe: lda $d012
        cmp #240
        bcc wipeframe
        inc cnt
        lda cnt
        cmp #2
        bcs wp0
        rts
wp0:    lda #0
        sta cnt
        lda midmc
        ora #8
        sta oldd016
        ldx wk
        jsr newrow
        inc wk
        lda wk
        cmp #21
        bne wp1
        lda #0
        sta wiping
        lda newmc
        sta midmc
        jsr mkmid
        jmp nextcmd
wp1:    ldx wk
        jsr barrow
        lda wk
        asl
        asl
        asl
        clc
        adc #71
        sta wline
        lda newmc
        ora #8
        sta midd016
        lda #1
        sta wiping
        rts

; screen/colour row pointers for middle row x (0-20)
rowptr: lda #80
        sta fp
        lda front
        sta fp+1
        lda #<$d850
        sta bp2
        lda #>$d850
        sta bp2+1
        cpx #0
        beq rp2
rp1:    lda fp
        clc
        adc #40
        sta fp
        sta bp2
        bcc rp1b
        inc fp+1
        inc bp2+1
rp1b:   dex
        bne rp1
rp2:    rts

barrow: jsr rowptr
        ldy #39
br1:    lda #64
        sta (fp),y
        lda #5
        sta (bp2),y
        dey
        bpl br1
        rts

newrow: stx wrow
        jsr rowptr
        lda kind
        cmp #1
        bne nw1
        lda #<hstart
        ldx #>hstart
        jmp nw3
nw1:    cmp #2
        bne nw2
        lda #<mcgrid
        ldx #>mcgrid
        jmp nw3
nw2:    lda #<petgrid
        ldx #>petgrid
nw3:    sta sx
        stx sx+1
        ldx wrow
        beq nw5
nw4:    lda sx
        clc
        adc #40
        sta sx
        bcc nw4b
        inc sx+1
nw4b:   dex
        bne nw4
nw5:    ldy #39
nw6:    lda (sx),y
        tax
        lda kind
        cmp #1
        bne nw7
        lda hch,x
        sta (fp),y
        lda hck,x
        sta (bp2),y
        jmp nw9
nw7:    cmp #2
        bne nw8
        lda mcpalc,x
        sta (fp),y
        lda mcpalk,x
        sta (bp2),y
        jmp nw9
nw8:    lda petpalc,x
        sta (fp),y
        lda petpalk,x
        sta (bp2),y
nw9:    dey
        bpl nw6
        rts

; ------------------------------------------------ one game sweep from the footage
gametick: ldy #0
        lda (gp),y
        sta nops
        inc gp
        bne gt0
        inc gp+1
gt0:    lda nops
        bne gt1
        rts
gt1:    ldy #1
        lda (gp),y
        and #3
        sta dst+1
        lda (gp),y
        lsr
        lsr
        sta pidx
        dey
        lda (gp),y
        sta dst
        lda #2
        ldx pidx
        cpx #63
        bne gt1b
        ldy #2
        lda (gp),y
        sta pidx
        lda #3
gt1b:   clc
        adc gp
        sta gp
        bcc gt2
        inc gp+1
gt2:    lda dst+1
        cmp #3
        bne gt3
        lda dst
        cmp #72
        bcc gt3
        sbc #72
        sta ht
        cmp #100
        bcc gt2b
        sbc #100
        sta $d020
        jmp gtn
gt2b:   jsr event
        jmp gtn
gt3:    lda dst
        clc
        adc #80
        sta sdst
        sta dst
        lda dst+1
        adc #0
        sta dst+1
        adc front
        sta sdst+1
        lda dst+1
        clc
        adc #$d8
        sta dst+1
        ldy pidx
        lda (pc),y
        ldy #0
        sta (sdst),y
        ldy pidx
        lda (pk),y
        ldy #0
        sta (dst),y
gtn:    dec nops
        jmp gt0

; ------------------------------------------------ one huge-lane tick
dotick: ldy #0
        lda (sp),y
        cmp #255
        bne dt1
        lda #<loop
        sta sp
        lda #>loop
        sta sp+1
        jmp dotick
dt1:    sta nops
        inc sp
        bne dtl
        inc sp+1
dtl:    lda nops
        bne dt0
        rts
dt0:    ldy #0
        lda (sp),y
        sta src
        iny
        lda (sp),y
        sta src+1
        iny
        lda (sp),y
        sta dst
        iny
        lda (sp),y
        sta dst+1
        iny
        lda (sp),y
        sta wd
        iny
        lda (sp),y
        sta ht
        lda sp
        clc
        adc #6
        sta sp
        bcc dt2
        inc sp+1
dt2:    lda wd
        bne blit
        lda ht
        cmp #16
        bcc dt3
        and #15
        sta $d021
        jmp dtn
dt3:    jsr event
        jmp dtn
blit:   lda dst
        sta sdst
        sec
        sbc #$50
        sta fp
        lda dst+1
        sbc #$58
        sta fp+1
        lda dst+1
        sec
        sbc #$d8
        clc
        adc front
        sta sdst+1
        ldy wd
        dey
bc:     lda (src),y
        beq bsnow
        tax
        lda hck,x
        sta (dst),y
        lda hch,x
        sta (sdst),y
        dey
        bpl bc
        jmp bce
bsnow:  lda (fp),y
        tax
        lda fcol,x
        sta (dst),y
        txa
        clc
        adc #202
        sta (sdst),y
        dey
        bpl bc
bce:
        lda src
        clc
        adc wd
        sta src
        bcc b1
        inc src+1
b1:     lda dst
        clc
        adc #40
        sta dst
        bcc b2
        inc dst+1
b2:     dec ht
        bne blit
dtn:    dec nops
        jmp dtl

; ------------------------------------------------ sounds (same as the game)
event:  lda ht
        cmp #1
        bne ev2
        ldx #0
        lda #40
        sta $d401,x
        lda #7
        sta $d405,x
        jsr gate
        lda #12
        sta $d401,x
        lda #17
        sta $d404,x
        rts
ev2:    cmp #2
        bne ev3
        ldx #0
        lda #20
        sta $d401,x
        lda #7
        sta $d405,x
        jsr gate
        lda #6
        sta $d401,x
        lda #65
        sta $d404,x
        rts
ev3:    cmp #3
        bne ev4
        ldx v3o
        lda #5
        sta $d405,x
        lda #70
        sta $d401,x
        jsr gate
        lda #30
        sta $d401,x
        jsr dly
        lda #60
        sta $d401,x
        jsr dly
        lda #24
        sta $d401,x
        jsr dly
        lda #45
        sta $d401,x
        rts
ev4:    cmp #4
        bne ev5
        ldx v2o
        lda #200
        sta $d401,x
        lda #115
        sta $d405,x
        jmp gate
ev5:    ldx v3o
        lda #12
        sta $d401,x
        lda #9
        sta $d405,x
gate:   lda #128
        sta $d404,x
        jsr dly
        lda #129
        sta $d404,x
dly:    ldy #200
dl1:    dey
        bne dl1
        rts

; ------------------------------------------------ screen and text rows
scrinit: ldx #0
si1:    lda #32
        sta $c000,x
        sta $c100,x
        sta $c200,x
        sta $c2e8,x
        sta $c400,x
        sta $c500,x
        sta $c600,x
        sta $c6e8,x
        lda #0
        sta $d800,x
        sta $d900,x
        sta $da00,x
        sta $dae8,x
        inx
        bne si1
        jsr cptop
        jmp cpbot

cptop:  lda #<tsc
        clc
        adc tp
        sta ip
        lda #>tsc
        adc tp+1
        sta ip+1
        ldy #39
ct1:    lda (ip),y
        sta $c000,y
        dey
        bpl ct1
        lda #<tco
        clc
        adc tp
        sta ip
        lda #>tco
        adc tp+1
        sta ip+1
        ldy #39
ct2:    lda (ip),y
        sta $d800,y
        dey
        bpl ct2
        rts

cpbot:  lda #<bsc
        clc
        adc bp
        sta ip
        lda #>bsc
        adc bp+1
        sta ip+1
        ldy #39
cb1:    lda (ip),y
        sta $c3c0,y
        dey
        bpl cb1
        lda #<bco
        clc
        adc bp
        sta ip
        lda #>bco
        adc bp+1
        sta ip+1
        ldy #39
cb2:    lda (ip),y
        sta $dbc0,y
        dey
        bpl cb2
        rts

; ------------------------------------------------ quit back to BASIC
quit:   sei
        lda #0
        sta $d01a
        lda #$ff
        sta $d019
        lda #$81
        sta $dc0d
        lda #$31
        sta $0314
        lda #$ea
        sta $0315
        lda $dd00
        ora #3
        sta $dd00
        lda #$15
        sta $d018
        lda #$c8
        sta $d016
        lda #0
        sta $d020
        sta $d021
        sta $ce7f
        ldx #25
rs0:    lda zpsave,x
        sta $57,x
        dex
        bpl rs0
        cli
        rts

; ------------------------------------------------ raster IRQs: A line 20, B line 60, C line 236
irq:    lda $d019
        sta $d019
        lda irqn
        beq irqa
        cmp #1
        beq irqb
        cmp #3
        bne irqc
        lda oldd016
        sta $d016
        lda #2
        sta irqn
        lda #236
        sta $d012
        jmp $ea81
irqc:   lda #$02
        sta $d018
        lda botx
        sta $d016
        lda #0
        sta irqn
        lda #20
        sta $d012
        jmp $ea81
irqb:   lda midd016
        sta $d016
        lda midd018
        sta $d018
        lda wiping
        beq ib9
        lda #3
        sta irqn
        lda wline
        sta $d012
        jmp $ea81
ib9:    lda #2
        sta irqn
        lda #236
        sta $d012
        jmp $ea81
irqa:   inc fc
        inc topx
        lda topx
        cmp #8
        bne ia3
        lda #0
        sta topx
        lda tp
        ora tp+1
        bne ia1
        lda #<(tlen-1)
        sta tp
        lda #>(tlen-1)
        sta tp+1
        jmp ia2
ia1:    lda tp
        bne ia0
        dec tp+1
ia0:    dec tp
ia2:    jsr cptop
ia3:    lda topx
        sta $d016
        lda #1
        sta irqn
        lda #60
        sta $d012
        lda botx
        sec
        sbc #2
        bpl ib2
        clc
        adc #8
        sta botx
        inc bp
        bne ib0
        inc bp+1
ib0:    lda bp
        cmp #<blen
        bne ib1
        lda bp+1
        cmp #>blen
        bne ib1
        lda #0
        sta bp
        sta bp+1
ib1:    jsr cpbot
        jmp ib3
ib2:    sta botx
ib3:    jsr $900c
        jmp $ea31

varbase:
irqn:   .byte 0
topx:   .byte 0
botx:   .byte 0
fc:     .byte 0
tp:     .word 0
bp:     .word 0
nops:   .byte 0
wd:     .byte 0
ht:     .byte 0
v2o:    .byte 0
v3o:    .byte 0
mode:   .byte 0
cnt:    .byte 0
left:   .word 0
npan:   .byte 0
src1:   .byte 0
src2:   .byte 0
mc2:    .byte 0
shifts: .byte 0
total:  .byte 0
xs:     .byte 0
panning: .byte 0
midmc:  .byte 0
midd016: .byte 0
midd018: .byte 0
front:  .byte 0
col:    .byte 0
kind:   .byte 0
newc:   .byte 0
newk:   .byte 0
pidx:   .byte 0
wiping: .byte 0
wline:  .byte 0
wk:     .byte 0
wrow:   .byte 0
newmc:  .byte 0
oldd016: .byte 0
colbuf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
varend:
zpsave: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

; ================================================ autumn: falling leaves
; after Eyvind Ebsen's snow: flakes move on an 80x42 grid (2x2 per character cell);
; the mask at $8000 says which quarters of each cell hold snow, and every empty cell
; of the lane shows flake character 202+mask
NF      = 48
NT      = 56
NB0     = 48
GUST    = 12
mnote   = 37551
mframe  = 37545
GROUNDY = 36
CAP     = 32
fxs     = $8400
fys     = $8480

snowinit: lda #0
        tax
sw0:    sta $8000,x
        sta $8100,x
        sta $8200,x
        sta $8300,x
        inx
        bne sw0
        ldx #127
sw1:    lda flakech,x
        sta $ce50,x
        dex
        bpl sw1
        lda #0
        sta fi
sw2:    ldx fi
        lda fx0,x
        sta fxv
        sta fxs,x
        lda fy0,x
        sta fyv
        sta fys,x
        jsr flset
        inc fi
        lda fi
        cmp #NF
        bne sw2
        lda #255
        ldx #NB0
sw3:    sta fys,x
        inx
        cpx #NT
        bne sw3
        ldx #1
        lda s2
        beq sw4
        ldx #2
sw4:    stx bch
        rts

; a quarter of the flakes each frame
snow:   jsr drum
        inc phase
        lda phase
        and #3
        sta fi
sn0:    ldx fi
        lda fys,x
        cmp #255
        bne sn0b
        jmp snnext
sn0b:   sta oy
        lda fxs,x
        sta ox
; in a gust the leaf goes down and to the right
        lda gust
        beq nd0
        lda ox
        cmp #79
        beq nd0
        lda oy
        clc
        adc #1
        cmp #GROUNDY
        beq nd0
        sta ny
        sta fyv
        lda ox
        clc
        adc #1
        sta fxv
        sta nx
        jsr fltest
        bne nd0
        lda nx
        jmp snmove
nd0:    lda oy
        clc
        adc #1
        cmp #GROUNDY
        bne nd0b
        jmp snset
nd0b:   sta ny
        sta fyv
        lda ox
        sta fxv
        jsr fltest
        bne sn1
; free below: now and then the leaf flutters sideways as it falls
        inc rq
        ldx rq
        lda rnd,x
        and #3
        bne nd2
        lda rnd,x
        and #4
        beq nd1
        lda ox
        beq nd2
        sec
        sbc #1
        jmp nd3
nd1:    lda ox
        cmp #79
        beq nd2
        clc
        adc #1
nd3:    sta fxv
        sta nx
        jsr fltest
        bne nd2
        lda nx
        jmp snmove
nd2:    lda ox
        jmp snmove
sn1:    lda ox
        beq sn2
        sec
        sbc #1
        sta fxv
        jsr fltest
        bne sn2
        lda ox
        sec
        sbc #1
        jmp snmove
sn2:    lda ox
        cmp #79
        beq sn2x
        clc
        adc #1
        sta fxv
        jsr fltest
        beq sn2y
sn2x:   jmp snset
sn2y:   lda ox
        clc
        adc #1
snmove: sta nx
        lda ox
        sta fxv
        lda oy
        sta fyv
        jsr flclr
        lda nx
        sta fxv
        lda ny
        sta fyv
        jsr flset
        ldx fi
        lda nx
        sta fxs,x
        lda ny
        sta fys,x
        jmp snnext
; can't fall: it stays on the pile, or melts if the pile is already deep enough
snset:  lda oy
        cmp #CAP
        bcs sn3
        lda ox
        sta fxv
        lda oy
        sta fyv
        jsr flclr
sn3:    lda fi
        cmp #NF
        bcs sn5
        jsr spawn
        jmp snnext
sn5:    tax
        lda #255
        sta fys,x
snnext: lda fi
        cmp #NF
        bcs sb1
        clc
        adc #4
        cmp #NF
        bcc snx
        lda phase
        and #1
        clc
        adc #NF
        jmp snx
sb1:    clc
        adc #2
snx:    sta fi
        cmp #NT
        bcs sn4
        jmp sn0
sn4:    rts

; a new flake at the top, in a free place
spawn:  inc rp
        ldx rp
        lda rnd,x
        sta fxv
        lda #0
        sta fyv
        jsr fltest
        bne spawn
        jsr flset
        ldx fi
        lda fxv
        sta fxs,x
        lda #0
        sta fys,x
        rts

; flake place fxv,fyv -> gp mask row, pc screen row, pk colour row, y column, qb bit
flcell: lda fyv
        lsr
        tax
        lda mlo,x
        sta gp
        lda mhi,x
        sta gp+1
        lda slo,x
        sta pc
        sta pk
        lda shi,x
        sta pc+1
        lda chi,x
        sta pk+1
        lda fyv
        and #1
        asl
        sta qt
        lda fxv
        and #1
        ora qt
        tax
        lda qbit,x
        sta qb
        lda fxv
        lsr
        tay
        rts

fltest: jsr flcell
        lda (gp),y
        and qb
        rts

flset:  jsr flcell
        lda (gp),y
        ora qb
        sta (gp),y
        jmp fldraw

flclr:  jsr flcell
        lda qb
        eor #$ff
        sta qt
        lda (gp),y
        and qt
        sta (gp),y
; show the cell's snow if nothing of the lane is there
fldraw: lda (pc),y
        cmp #202
        bcc fd1
        lda (gp),y
        tax
        lda fcol,x
        sta (pk),y
        txa
        clc
        adc #202
        sta (pc),y
fd1:    rts

; a new note on the drum channel (the bass with one SID): a burst of flakes
drum:   lda gust
        beq dr1
        dec gust
dr1:    ldx bch
        lda mnote,x
        beq dr0
        lda mframe,x
        bne dr0
        lda dhit
        bne dr9
        lda #1
        sta dhit
        lda #12
        sta gust
        rts
dr0:    lda #0
        sta dhit
dr9:    rts

bch:    .byte 1
dhit:   .byte 0
gust:   .byte 0
rq:     .byte 0
fi:     .byte 0
ox:     .byte 0
oy:     .byte 0
nx:     .byte 0
ny:     .byte 0
fxv:    .byte 0
fyv:    .byte 0
qb:     .byte 0
qt:     .byte 0
rp:     .byte 0
phase:  .byte 0
