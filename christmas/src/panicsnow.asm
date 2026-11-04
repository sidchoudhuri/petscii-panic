; PANICSNOW - PETSCII Panic! v05 christmas - by m0nde
; snow routine by Eyvind Ebsen (snowasm v4, 2026), adapted for the loader and games
cm      = $fb          ; zero page used only while setting up or inside the IRQ
cs      = $fd
cmask   = $8f00        ; 160 bytes: snow quarters of each lawn cell
fxs     = $8fa0        ; flake x (32)
fys     = $8fc0        ; flake y (32)
        .org 34816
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
        lda sx0,x
        sta fxv
        sta fxs,x
        lda sy0,x
        sta fyv
        sta fys,x
        jsr flset
        inc fi
        lda fi
        cmp #32
        bne co3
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
        clc
        adc #1
        cmp #8
        beq snset
        sta ny
        sta fyv
        lda ox
        sta fxv
        jsr fltest
        bne sn1
        lda ox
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
        beq snset
        clc
        adc #1
        sta fxv
        jsr fltest
        bne snset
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
        and #127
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
        lda #1
        sta (cs),y
fd1:    rts

; ================================================ sprite snow (games)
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
        lda #1
        sta $d028,x
        dex
        bpl sp2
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
        and #1
        sta $d01c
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
        sta $d002
        lda xs2,x
        sta $d006
        lda xs4,x
        sta $d00a
        lda xs6,x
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
        sta $d004
        lda xs3,x
        sta $d008
        lda xs5,x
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
xs0:    .byte 36,30,57,40,39,48,35,52
xs1:    .byte 78,92,77,83,91,93,99,86
xs2:    .byte 119,127,148,137,144,124,146,126
xs3:    .byte 160,186,162,167,178,174,175,187
xs4:    .byte 198,203,229,209,224,202,229,198
xs5:    .byte 7,18,33,18,21,27,38,35
xs6:    .byte 58,56,53,74,51,74,49,64
irql:   .byte 28,49,70,91,112,133,154,175,196,217,238
qbit:   .byte 1,2,4,8
fcode:  .byte 32,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223
mlo:    .byte <cmask,<cmask+40,<cmask+80,<cmask+120
mhi:    .byte >cmask,>cmask+40,>cmask+80,>cmask+120
slo:    .byte <$c428,<$c450,<$c478,<$c4a0
shi:    .byte >$c428,>$c450,>$c478,>$c4a0
sx0:    .byte 61,63,10,31,41,53,55,23,2,18,55,9,37,75,49,51,53,28,70,71,27,26,0,66,3,59,43,27,47,9,68,16
sy0:    .byte 3,2,0,1,0,4,0,5,5,4,1,4,3,1,2,2,1,2,4,5,4,0,1,0,2,3,0,0,0,5,2,5
rnd:    .byte 61,11,55,19,45,47,26,4,67,43,25,26,72,31,50,64,3,21,42,71,12,1,50,23,39,9,43,52,65,78,38,71,0,75,35,22,69,27,32,6,2,32,5,49,66,56,67,31,51,37,16,65,17,67,6,15,60,63,1,27,22,35,19,1,18,37,39,15,38,19,3,3,61,50,64,49,1,43,77,32,11,23,67,70,39,18,45,70,72,0,54,8,46,70,3,31,36,17,29,56,64,74,36,75,35,30,19,49,59,60,20,13,4,58,38,22,73,24,53,53,56,29,29,23,24,70,24,41
fchars: .byte 240,240,240,240,0,0,0,0,15,15,15,15,0,0,0,0,255,255,255,255,0,0,0,0,0,0,0,0,240,240,240,240,240,240,240,240,240,240,240,240,15,15,15,15,240,240,240,240,255,255,255,255,240,240,240,240,0,0,0,0,15,15,15,15,240,240,240,240,15,15,15,15,15,15,15,15,15,15,15,15,255,255,255,255,15,15,15,15,0,0,0,0,255,255,255,255,240,240,240,240,255,255,255,255,15,15,15,15,255,255,255,255,255,255,255,255,255,255,255,255
sprdat: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,192,0,0,0,48,0,0,0,0,0,0,0,0,0,0,192,0,0,0,3,0,0,0,0,0,0,192,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,48,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0,0,0,192,0,0,0,0,0,0,0,0,0,0
