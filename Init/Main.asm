	cpu	68000

ZeroOffsetOptimization = 0

	include	"MacroSetup.asm"
	include	"Equates.asm"
	include	"WorkRAM.asm"

	phase	workram

byte_FF0000:
	dc.b	0
	dc.b	0
	dc.l	byte_FF0000
	dc.w	$400-1
	dc.l	byte_FF0000

	align	$100

	move.l	#loc_FF0212,$FFFFFD08
	bset	#1,mcpu_memmd
	moveq	#mcpu_mdinit,d0
	bsr.w	sub_FF0286

loc_FF0116:
	moveq	#mcpu_unk5,d0
	bsr.w	sub_FF0286
	tst.b	d1
	beq.w	loc_FF01A4
	tst.w	d0
	beq.w	loc_FF01AE
	bra.w	loc_FF0254

	moveq	#mcpu_unk0,d0
	bsr.w	sub_FF0286
	mulu.w	#6,d0
	move.w	word_FF0164(pc,d0.w),stageno
	move.b	byte_FF0166(pc,d0.w),time_flag
	move.b	byte_FF0167(pc,d0.w),generate_flag
	move.w	word_FF0162(pc,d0.w),d0
	move.b	#0,ta_flag
	bsr.w	sub_FF0286
	bra.w	loc_FF0116

word_FF0162:
	dc.w	mcpu_r11aload

word_FF0164:
	dc.w	0

byte_FF0166:
	dc.b	1

byte_FF0167:
	dc.b	0
	dc.w	mcpu_r11bload
	dc.w	0
	dc.b	0
	dc.b	0
	dc.w	mcpu_r11cload
	dc.w	0
	dc.b	2
	dc.b	1
	dc.w	mcpu_r11dload
	dc.w	0
	dc.b	2
	dc.b	0
	dc.w	mcpu_unk1
	dc.w	1
	dc.b	1
	dc.b	0
	dc.w	mcpu_unk2
	dc.w	1
	dc.b	0
	dc.b	0
	dc.w	mcpu_unk3
	dc.w	1
	dc.b	2
	dc.b	1
	dc.w	mcpu_unk4
	dc.w	1
	dc.b	2
	dc.b	0
	dc.w	mcpu_unk6
	dc.w	0
	dc.b	0
	dc.b	0
	dc.w	$24
	dc.w	0
	dc.b	0
	dc.b	0
	dc.w	$25
	dc.w	0
	dc.b	0
	dc.b	0

loc_FF01A4:
	moveq	#$24,d0
	bsr.w	sub_FF0286
	bra.w	loc_FF0116

loc_FF01AE:
	move.b	#1,time_flag
	move.b	#0,ta_flag
	bsr.w	sub_FF01D8
	tst.b	pl_suu
	beq.s	loc_FF01CE
	bsr.w	sub_FF01E8

loc_FF01CE:
	moveq	#$25,d0
	bsr.w	sub_FF0286
	bra.w	loc_FF0116

sub_FF01D8:
	lea	word_FF0244(pc),a0
	move.w	#0,stageno
	bra.w	loc_FF01F8

sub_FF01E8:
	lea	word_FF024C(pc),a0
	move.w	#1,stageno
	bra.w	loc_FF01F8

loc_FF01F8:
	_move.w	0(a0),d0

loc_FF01FC:
	bsr.w	sub_FF0286
	tst.b	pl_suu
	beq.s	locret_FF0242
	btst	#7,time_flag
	beq.s	locret_FF0242

loc_FF0212:
	moveq	#mcpu_unk6,d0
	bsr.w	sub_FF0286
	move.b	time_flag,d1
	move.w	2(a0),d0
	andi.b	#$7F,d1
	beq.s	loc_FF01FC
	_move.w	0(a0),d0
	subq.b	#1,d1
	beq.s	loc_FF01FC
	move.w	6(a0),d0
	tst.b	generate_flag
	beq.s	loc_FF01FC
	move.w	4(a0),d0
	bra.s	loc_FF01FC

locret_FF0242:
	rts

word_FF0244:
	dc.w	mcpu_r11aload
	dc.w	mcpu_r11bload
	dc.w	mcpu_r11cload
	dc.w	mcpu_r11dload

word_FF024C:
	dc.w	mcpu_unk1
	dc.w	mcpu_unk2
	dc.w	mcpu_unk3
	dc.w	mcpu_unk4

loc_FF0254:
	moveq	#mcpu_unk7,d0
	bsr.w	sub_FF0286
	move.w	d0,$FF0594
	beq.w	loc_FF0116
	add.w	d0,d0
	move.w	word_FF0282-2(pc,d0.w),d0
	move.b	#1,ta_flag
	bsr.w	sub_FF0286
	move.l	pltime,$FF0590
	bra.s	loc_FF0254

word_FF0282:
	dc.w	mcpu_r11aload
	dc.w	mcpu_unk1

sub_FF0286:
	move.l	a0,-(sp)
	bsr.w	sub_sync
	move.l	wordram+8,d0
	beq.s	loc_FF030E
	movea.l	d0,a0
	move.l	wordram+2,d0
	beq.s	loc_FF02B2
	movea.l	d0,a2
	lea	wordram+$100,a1
	move.w	wordram+6,d7

loc_FF02AC:
	move.l	(a1)+,(a2)+
	dbra	d7,loc_FF02AC

loc_FF02B2:
	move.l	wordram+$E,d0
	beq.s	loc_FF02BE
	move.l	d0,$FFFFFD0E

loc_FF02BE:
	move.l	wordram+$10,d0
	beq.s	loc_FF02CA
	move.l	d0,$FFFFFD08

loc_FF02CA:
	btst	#6,wordram
	beq.s	loc_FF02DC
	bset	#1,mcpu_memmd

loc_FF02DC:
	jsr	(a0)
	move.b	#0,$FF0583
	move.l	#$FF021A,$FFFFFD0E
	move.l	#loc_FF0212,$FFFFFD08
	move.w	#$8100+%00110100,$FF0596
	move.w	#$8100+%00110100,vdp_cmd
	bset	#1,mcpu_memmd

loc_FF030E:
	movea.l	(sp)+,a0
	rts

vint:
	bset	#0,mcpu_int2
	rte

sub_sync:
	move.w	d0,mcpu_comcmd

.loop:
	tst.w	mcpu_comsts
	beq.s	.loop
	move.w	#0,mcpu_comcmd

.loop1:
	tst.w	mcpu_comsts
	bne.s	.loop1
	rts