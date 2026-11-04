; PANICLEAVES - PETSCII Panic! v05 autumn - by m0nde
; falling leaves based on the snow routine by Eyvind Ebsen (snowasm v4, 2026)
cm      = $fb          ; zero page used only while setting up or inside the IRQ
cs      = $fd
cmask   = $8f00        ; 160 bytes: leaf quarters of each lawn cell
mnote   = 37551
mframe  = 37545
fxs     = $8fa0        ; flake x (32)
fys     = $8fc0        ; flake y (32)
        .org 34688
sprdat: .byte 0,0,0,0,0,0,12,0,96,24,1,176,36,3,192,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,0,24,6,0,108,9,0,240,0,0,0,0,0,0,0,0,0,0,0,0,0,24,0,0,108,0,0,240,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,192,0,0,144,0,0,0,0,0,0,0,36,0,0,54,0,0,12,9,0,0,13,128,0,3,0,0,0,0,0,0,0,0,0,0,0
        jmp charon
        jmp spron3
        jmp snowoff
        jmp spron0

; ------------------------------------------------ chain into the IRQ vector
install: lda $0315
        cmp #>irq
        beq in1
        lda $0314
        sta oldirq
        lda $0315
        sta oldirq+1
        lda #<irq
        sta $0314
        lda #>irq
        sta $0315
in1:    rts

snowoff: sei
        lda $0315
        cmp #>irq
        bne of1
        lda oldirq
        sta $0314
        lda oldirq+1
        sta $0315
of1:    lda mode
        cmp #2
        bne of2
        lda #0
        sta $d01a
        lda #$0f
        sta $d019
        lda $d015
        and #1
        sta $d015
        lda $d017
        and #1
        sta $d017
of2:    lda #0
        sta mode
        cli
        rts

irq:    lda $d019
        and #1
        beq ciairq
        sta $d019
        jmp rirq
ciairq: lda mode
        cmp #1
        bne ci1
        jsr drum
        jsr cstep
ci1:    jmp (oldirq)

; ================================================ character snow (loader)
charon: jsr snowoff
        sei
        ldx #159
        lda #0
co1:    sta cmask,x
        dex
        bne co1
        sta cmask
        ldx #119
co2:    lda fchars,x
        sta $ce88,x
        dex
        bpl co2
        lda #0
        sta fi
co3:    ldx fi
        lda rnd,x
        sta fxv
        sta fxs,x
        txa
co4:    cmp #6
        bcc co5
        sbc #6
        jmp co4
co5:    sta fyv
        sta fys,x
        jsr flset
        inc fi
        lda fi
        cmp #32
        bne co3
        jsr wset
        jsr install
        lda #1
        sta mode
        cli
        rts

; a sixteenth of the flakes every IRQ
cstep:  inc phase
        lda phase
        and #15
        sta fi
sn0:    ldx fi
        lda fxs,x
        sta ox
        lda fys,x
        sta oy
        lda gust
        beq nd0
        lda ox
        cmp #79
        beq nd0
        lda oy
        clc
        adc #1
        cmp #8
        beq nd0
        sta fyv
        sta ny
        lda ox
        clc
        adc #1
        sta fxv
        jsr fltest
        bne nd0
        lda ox
        clc
        adc #1
        jmp snmove
nd0:    lda oy
        clc
        adc #1
        cmp #8
        bne nd0b
        jmp snset
nd0b:
        sta ny
        sta fyv
        lda ox
        sta fxv
        jsr fltest
        bne sn1
; free below: now and then a leaf flutters sideways as it falls
        inc rq
        lda rq
        and #63
        tax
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
sn2y:
        lda ox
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
snset:  lda oy
        cmp #6
        bcs sn3
        lda ox
        sta fxv
        lda oy
        sta fyv
        jsr flclr
sn3:    jsr spawn
snnext: lda fi
        clc
        adc #16
        sta fi
        cmp #32
        bcs sn4
        jmp sn0
sn4:    rts

spawn:  inc rp
        lda rp
        and #63
        tax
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

; flake place fxv,fyv -> cm mask row, cs screen row, y column, qb bit
flcell: lda fyv
        lsr
        tax
        lda mlo,x
        sta cm
        lda mhi,x
        sta cm+1
        lda slo,x
        sta cs
        lda shi,x
        sta cs+1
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
        lda (cm),y
        and qb
        rts

flset:  jsr flcell
        lda (cm),y
        ora qb
        sta (cm),y
        jmp fldraw

flclr:  jsr flcell
        lda qb
        eor #$ff
        sta qt
        lda (cm),y
        and qt
        sta (cm),y
; show the cell's snow if the cell is empty (a space or a flake)
fldraw: lda (cs),y
        cmp #32
        beq fd0
        cmp #209
        bcc fd1
        cmp #224
        bcs fd1
fd0:    lda (cm),y
        tax
        lda fcode,x
        sta (cs),y
        lda cs+1
        clc
        adc #$14
        sta cs+1
        lda fyv
        lsr
        sta qt
        tya
        clc
        adc qt
        and #3
        tax
        lda lcol,x
        sta (cs),y
fd1:    rts

; ================================================ wind
; the drum channel (the bass with one SID) from the SID setting at $9f01
wset:   ldx #1
        lda $9f01
        beq ws1
        ldx #2
ws1:    stx bch
        lda #0
        sta gust
        sta wx
        rts

; a new note on that channel starts a gust
drum:   lda gust
        beq dm0
        dec gust
dm0:    ldx bch
        lda mnote,x
        beq dm1
        lda mframe,x
        bne dm1
        lda dhit
        bne dm2
        lda #1
        sta dhit
        lda #10
        sta gust
        rts
dm1:    lda #0
        sta dhit
dm2:    rts

; sprite x offset: a slow sway plus the gust
wind:   inc wt
        lda wt
        lsr
        lsr
        and #15
        tax
        lda sway,x
        sta qt
        lda gust
        beq wn1
        lda wg
        cmp #40
        bcs wn2
        adc #4
        sta wg
        jmp wn2
wn1:    lda wg
        beq wn2
        dec wg
        beq wn2
        dec wg
wn2:    lda wg
        clc
        adc qt
        sta wx
        rts

; ================================================ sprite leaves (games)
spron3: lda #<$c7f9
        ldx #>$c7f9
        ldy #128
        sta pptr
        stx pptr+1
        sty pblk
        lda #<$e000
        ldx #>$e000
        jmp spron
spron0: lda #<$07f9
        ldx #>$07f9
        ldy #14
        sta pptr
        stx pptr+1
        sty pblk
        lda #<$0380
        ldx #>$0380
spron:  sta cm
        stx cm+1
        jsr snowoff
        sei
        ldy #127
sp1:    lda sprdat,y
        sta (cm),y
        dey
        bpl sp1
        lda pptr
        sta ptrop+1
        lda pptr+1
        sta ptrop+2
        ldx #6
sp2:    lda pgrp,x
        clc
        adc pblk
        sta pval,x
        lda scol,x
        sta $d028,x
        dex
        bpl sp2
        jsr wset
        lda #255
        sta gy0
        sta gy1
        lda #11
        sta irqi
        lda #250
        sta $d012
        lda $d011
        and #$7f
        sta $d011
        lda #$0f
        sta $d019
        lda #1
        sta $d01a
        lda #2
        sta mode
        jsr install
        cli
        rts

rirq:   ldx irqi
        cpx #11
        bne band
        jmp frame
; a layer is due at the first band after its sprites started
band:   lda irql,x
        sta lcur
        lda gy0
        cmp lcur
        beq bd0
        bcs bn0
bd0:    jsr gnext0
bn0:    lda gy1
        cmp lcur
        beq bd1
        bcs bn1
bd1:    jsr gnext1
bn1:    inc irqi
        ldx irqi
        cpx #11
        beq bl2
        lda irql,x
        sta $d012
        jmp $ea81
bl2:    lda #250
        sta $d012
        jmp $ea81

frame:  lda $d015
        ora #$fe
        sta $d015
        lda $d017
        ora #$fe
        sta $d017
        lda $d01d
        and #1
        sta $d01d
        lda $d01c
        ora #$fe
        sta $d01c
        lda #8
        sta $d025
        lda #9
        sta $d026
        jsr drum
        jsr wind
        lda $d01b
        and #1
        sta $d01b
        lda $d010
        and #1
        ora #192
        sta $d010
        ldx #6
fr1:    lda pval,x
ptrop:  sta $c7f9,x
        dex
        bpl fr1
        jsr gfirst0
        jsr gfirst1
        lda #0
        sta irqi
        lda irql
        sta $d012
        jmp $ea81


; ---- layer 0
gfirst0: lda gacc0
        clc
        adc #2
        tax
        and #1
        sta gacc0
        txa
        lsr
        clc
        adc gph0
        cmp #42
        bcc gf0
        sbc #42
        dec gk00
gf0:  sta gph0
        clc
        adc #8
        sta gy0
        lda #0
        sta gk0
        jmp gw0
gnext0: lda gy0
        clc
        adc #42
        bcs gs0
        cmp #248
        bcs gs0
        sta gy0
        inc gk0
gw0:  lda gy0
        sta $d003
        sta $d007
        sta $d00b
        sta $d00f
        lda gk0
        clc
        adc gk00
        and #7
        tax
        lda xs0,x
        clc
        adc wx
        sta $d002
        lda xs2,x
        clc
        adc wx
        sta $d006
        lda xs4,x
        clc
        adc wx
        sta $d00a
        lda xs6,x
        clc
        adc wx
        sta $d00e
        rts
gs0:  lda #255
        sta gy0
        rts

; ---- layer 1
gfirst1: lda gacc1
        clc
        adc #3
        tax
        and #1
        sta gacc1
        txa
        lsr
        clc
        adc gph1
        cmp #42
        bcc gf1
        sbc #42
        dec gk01
gf1:  sta gph1
        clc
        adc #8
        sta gy1
        lda #0
        sta gk1
        jmp gw1
gnext1: lda gy1
        clc
        adc #42
        bcs gs1
        cmp #248
        bcs gs1
        sta gy1
        inc gk1
gw1:  lda gy1
        sta $d005
        sta $d009
        sta $d00d
        lda gk1
        clc
        adc gk01
        and #7
        tax
        lda xs1,x
        clc
        adc wx
        sta $d004
        lda xs3,x
        clc
        adc wx
        sta $d008
        lda xs5,x
        clc
        adc wx
        sta $d00c
        rts
gs1:  lda #255
        sta gy1
        rts

; ------------------------------------------------ data
oldirq: .word $ea31
mode:   .byte 0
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
rq:     .byte 0
bch:    .byte 1
dhit:   .byte 0
gust:   .byte 0
wt:     .byte 0
wg:     .byte 0
wx:     .byte 0
pptr:   .word 0
pblk:   .byte 0
irqi:   .byte 0
lcur:   .byte 0
gy0:    .byte 255
gph0:   .byte 0
gacc0:  .byte 0
gk0:    .byte 0
gk00:   .byte 0
gy1:    .byte 255
gph1:   .byte 0
gacc1:  .byte 0
gk1:    .byte 0
gk01:   .byte 0
pgrp:   .byte 0,1,0,1,0,1,0
pval:   .byte 0,0,0,0,0,0,0
scol:   .byte 7,10,2,7,10,2,7
xs0:    .byte 45,29,26,31,40,24,42,24
xs1:    .byte 61,63,57,86,83,58,78,78
xs2:    .byte 92,100,121,123,97,117,111,115
xs3:    .byte 130,127,153,129,130,153,151,143
xs4:    .byte 164,178,186,197,165,162,178,195
xs5:    .byte 8,20,2,22,24,10,2,29
xs6:    .byte 37,44,24,44,26,30,40,35
irql:   .byte 28,49,70,91,112,133,154,175,196,217,238
qbit:   .byte 1,2,4,8
lcol:   .byte 8,9,10,7
sway:   .byte 4,6,7,8,8,8,7,6,4,2,1,0,0,0,1,2
fcode:  .byte 32,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223
mlo:    .byte <cmask,<cmask+40,<cmask+80,<cmask+120
mhi:    .byte >cmask,>cmask+40,>cmask+80,>cmask+120
slo:    .byte <$c428,<$c450,<$c478,<$c4a0
shi:    .byte >$c428,>$c450,>$c478,>$c4a0
rnd:    .byte 12,39,26,3,23,45,72,29,66,1,56,60,49,70,3,11,39,26,11,65,44,33,44,25,4,21,17,27,72,1,55,23,54,60,18,21,68,68,14,1,31,22,54,50,39,51,18,47,57,29,49,69,64,29,31,35,56,67,48,42,60,46,44,56
fchars: .byte 96,240,224,64,0,0,0,0,6,15,14,4,0,0,0,0,102,255,238,68,0,0,0,0,0,0,0,0,96,240,224,64,96,240,224,64,96,240,224,64,6,15,14,4,96,240,224,64,102,255,238,68,96,240,224,64,0,0,0,0,6,15,14,4,96,240,224,64,6,15,14,4,6,15,14,4,6,15,14,4,102,255,238,68,6,15,14,4,0,0,0,0,102,255,238,68,96,240,224,64,102,255,238,68,6,15,14,4,102,255,238,68,102,255,238,68,102,255,238,68
