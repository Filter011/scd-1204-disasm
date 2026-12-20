action:
	lea	actwk,a0
	moveq	#(actwk_end-actwk)/actfree-1,d7
	moveq	#0,d0

action0:
	move.b	actno(a0),d0
	beq.s	.jump
	add.w	d0,d0
	add.w	d0,d0
	lea	act_tbl.l,a1
	movea.l	-4(a1,d0.w),a1
	jsr	(a1)
	moveq	#0,d0

.jump:
	lea	actfree(a0),a0
	dbra	d7,action0
	rts

	moveq	#(actwk20-actwk)/actfree-1,d7
	bsr.s	action0
	moveq	#(actwk_end-actwk20)/actfree-1,d7

loc_203120:
	moveq	#0,d0
	move.b	actno(a0),d0
	beq.s	.jump
	tst.b	actflg(a0)
	bpl.s	.jump
	bsr.w	actionsub

.jump:
	lea	actfree(a0),a0
	dbra	d7,loc_203120
	rts

speedset:
	move.l	xposi(a0),d2
	move.l	yposi(a0),d3
	move.w	xspeed(a0),d0
	ext.l	d0
	asl.l	#8,d0
	add.l	d0,d2
	move.w	yspeed(a0),d0
	addi.w	#$38,yspeed(a0)
	ext.l	d0
	asl.l	#8,d0
	add.l	d0,d3
	move.l	d2,xposi(a0)
	move.l	d3,yposi(a0)
	rts

speedset2:
	move.l	xposi(a0),d2
	move.l	yposi(a0),d3
	move.w	xspeed(a0),d0
	btst	#cd_rideon,cddat(a0)
	beq.s	loc_2031A2
	moveq	#0,d1
	move.b	off3D(a0),d1
	lsl.w	#6,d1
	addi.l	#actwk&$FFFFFF,d1
	movea.l	d1,a1
	_cmpi.b	#objid_1E,actno(a1)
	bne.s	loc_2031A2
	move.w	#-$100,d1
	btst	#cd_right,cddat(a1)
	beq.s	loc_2031A0
	neg.w	d1

loc_2031A0:
	add.w	d1,d0

loc_2031A2:
	ext.l	d0
	asl.l	#8,d0
	add.l	d0,d2
	move.w	yspeed(a0),d0
	ext.l	d0
	asl.l	#8,d0
	add.l	d0,d3
	move.l	d2,xposi(a0)
	move.l	d3,yposi(a0)
	rts

actionsub:
	bclr	#af_screen,actflg(a0)
	move.b	actflg(a0),d0
	andi.w	#af_scra|af_scrb,d0
	beq.s	loc_203204
	move.b	sprhsize(a0),d0
	move.w	xposi(a0),d3
	sub.w	scra_h_posit,d3
	move.w	d3,d1
	add.w	d0,d1
	bmi.s	locret_203220
	move.w	d3,d1
	sub.w	d0,d1
	cmpi.w	#320,d1
	bge.s	locret_203220
	move.b	sprvsize(a0),d0
	move.w	yposi(a0),d3
	sub.w	scra_v_posit,d3
	move.w	d3,d1
	add.w	d0,d1
	bmi.s	locret_203220
	move.w	d3,d1
	sub.w	d0,d1
	cmpi.w	#224,d1
	bge.s	locret_203220

loc_203204:
	lea	pbuffer,a1
	move.w	sprpri(a0),d0
	lsr.w	#1,d0
	andi.w	#$380,d0
	adda.w	d0,a1
	cmpi.w	#$80-2,(a1)
	bhs.s	locret_203220
	addq.w	#2,(a1)
	adda.w	(a1),a1
	move.w	a0,(a1)

locret_203220:
	rts

actionsub2:
	lea	pbuffer,a2
	move.w	sprpri(a1),d0
	lsr.w	#1,d0
	andi.w	#$380,d0
	adda.w	d0,a2
	cmpi.w	#$80-2,(a2)
	bhs.s	locret_20323E
	addq.w	#2,(a2)
	adda.w	(a2),a2
	move.w	a1,(a2)

locret_20323E:
	rts

frameout:
	movea.l	a0,a1

frameout2:
	moveq	#0,d1
	moveq	#actfree/4-1,d0

.loop:
	move.l	d1,(a1)+
	dbra	d0,.loop
	rts

patsettbl:
	dc.l	0
	dc.l	scra_h_posit&$FFFFFF
	dc.l	scrb_h_posit&$FFFFFF
	dc.l	scrz_h_posit&$FFFFFF

patset:
	lea	sprdat,a2
	moveq	#0,d5
	lea	pbuffer,a4
	moveq	#(pbuffer_end-pbuffer)/$80-1,d7

loc_20326A:
	tst.w	(a4)
	beq.w	loc_203302
	moveq	#2,d6

loc_203272:
	movea.w	(a4,d6.w),a0
	tst.b	actno(a0)
	beq.w	loc_2032FA
	move.b	actflg(a0),d0
	move.b	d0,d4
	andi.w	#af_scra|af_scrb,d0
	beq.s	loc_2032B0
	movea.l	patsettbl(pc,d0.w),a1
	moveq	#0,d0
	move.b	sprhsize(a0),d0
	move.w	xposi(a0),d3
	sub.w	(a1),d3
	addi.w	#128,d3
	moveq	#0,d0
	move.b	sprvsize(a0),d0
	move.w	yposi(a0),d2
	sub.w	scra_v_posit-scra_h_posit(a1),d2
	addi.w	#128,d2
	bra.s	loc_2032D2

loc_2032B0:
	move.w	vposi(a0),d2
	move.w	hposi(a0),d3
	bra.s	loc_2032D2

	move.w	yposi(a0),d2
	sub.w	scra_v_posit-scra_h_posit(a1),d2
	addi.w	#128,d2
	cmpi.w	#128-32,d2
	blo.s	loc_2032FA
	cmpi.w	#128+224+32,d2
	bhs.s	loc_2032FA

loc_2032D2:
	movea.l	patbase(a0),a1
	moveq	#0,d1
	btst	#af_onespr,d4
	bne.s	loc_2032F0
	move.b	patno(a0),d1
	add.w	d1,d1
	adda.w	(a1,d1.w),a1
	moveq	#0,d1
	move.b	(a1)+,d1
	subq.b	#1,d1
	bmi.s	loc_2032F4

loc_2032F0:
	bsr.w	spatset

loc_2032F4:
	bset	#af_screen,actflg(a0)

loc_2032FA:
	addq.w	#2,d6
	subq.w	#2,(a4)
	bne.w	loc_203272

loc_203302:
	lea	$80(a4),a4
	dbra	d7,loc_20326A

	move.b	d5,linkdata
	cmpi.b	#80,d5
	beq.s	loc_20331C
	move.l	#0,(a2)
	rts

loc_20331C:
	move.b	#0,-5(a2)
	rts

spat:	macro	xflip,yflip
.loop:
	cmpi.b	#80,d5
	beq.s	.end
	move.b	(a1)+,d0
	if yflip
	move.b	(a1),d4
	ext.w	d0
	neg.w	d0
	lsl.b	#3,d4
	andi.w	#%00011000,d4
	addq.w	#8,d4
	sub.w	d4,d0
	else
	ext.w	d0
	endif
	add.w	d2,d0
	move.w	d0,(a2)+
	if xflip
	move.b	(a1)+,d4
	move.b	d4,(a2)+
	else
	move.b	(a1)+,(a2)+
	endif
	addq.b	#1,d5
	move.b	d5,(a2)+
	move.b	(a1)+,d0
	lsl.w	#8,d0
	move.b	(a1)+,d0
	add.w	a3,d0
	if xflip|yflip
	eori.w	#xflip<<11|yflip<<12,d0
	endif
	move.w	d0,(a2)+
	move.b	(a1)+,d0
	ext.w	d0
	if xflip
	neg.w	d0
	add.b	d4,d4
	andi.w	#%00011000,d4
	addq.w	#8,d4
	sub.w	d4,d0
	endif
	add.w	d3,d0
	andi.w	#$1FF,d0
	bne.s	.x
	addq.w	#1,d0

.x:
	move.w	d0,(a2)+
	dbra	d1,.loop

.end:
	rts
	endm

spatset:
	movea.w	sproffset(a0),a3
	btst	#af_lrrev,d4
	bne.s	.xflip
	btst	#af_udrev,d4
	bne.w	.yflip

	spat	0,0

.xflip:
	btst	#af_udrev,d4
	bne.w	.xyflip

	spat	1,0

.yflip:
	spat	0,1

.xyflip:
	spat	1,1

scronchk:
	move.w	xposi(a0),d0
	sub.w	scra_h_posit,d0
	bmi.s	.off
	cmpi.w	#320,d0
	bge.s	.off
	move.w	yposi(a0),d1
	sub.w	scra_v_posit,d1
	bmi.s	.off
	cmpi.w	#224,d1
	bge.s	.off
	moveq	#0,d0
	rts

.off:
	moveq	#1,d0
	rts

scronchk2:
	moveq	#0,d1
	move.b	sprhsize(a0),d1
	move.w	xposi(a0),d0
	sub.w	scra_h_posit,d0
	add.w	d1,d0
	bmi.s	.off
	add.w	d1,d1
	sub.w	d1,d0
	cmpi.w	#320,d0
	bge.s	.off
	move.w	yposi(a0),d1
	sub.w	scra_v_posit,d1
	bmi.s	.off
	cmpi.w	#224,d1
	bge.s	.off
	moveq	#0,d0
	rts

.off:
	moveq	#1,d0
	rts

act_tbl:

act_ptr	macro	ptr,{INTLABEL}
__LABEL__:	label	(*-act_tbl+4)/4
	dc.l	ptr
	endm

act00_act:	equ	0
play00_act:	act_ptr	play00
play01_act:	act_ptr	play00
baria_act:	act_ptr	baria
taki_act:	act_ptr	taki
jisin_act:	act_ptr	jisin
act06_act:	act_ptr	test_act
shooter_act:	act_ptr	shooter
jisin_set_act:	act_ptr	jisin_set
dai_k_act:	act_ptr	dai_k
spring_act:	act_ptr	spring
exit2_act:	act_ptr	exit2
exit2_set_act:	act_ptr	exit2_set
futa_act:	act_ptr	futa
mizuki_act:	act_ptr	mizukiri
koma_act:	act_ptr	koma
ring_act:	act_ptr	ring
flyring_act:	act_ptr	flyring
block_act:	act_ptr	block
ka_act:		act_ptr	ene_ka
chou_act:	act_ptr	ene_chou
ari_act:	act_ptr	ene_ari
tagame_act:	act_ptr	ene_tagame_a
goal_act:	act_ptr	goal
bakuha_act:	act_ptr	bakuha
item_act:	act_ptr	item
item2_act:	act_ptr	item2
iwa_act:	act_ptr	iwa
score_act:	act_ptr	score
objid_1D:	act_ptr	noact
objid_1E:	act_ptr	noact
flow_act:	act_ptr	flower
kuzure_act:	act_ptr	kuzureru_tikei
dodai_act:	act_ptr	dodai
kamem_act:	act_ptr	ene_kamemusi
tama_act:	act_ptr	ene_tama
friend_act:	act_ptr	friend
hashi_act:	act_ptr	noact
toge_act:	act_ptr	toge
card_act:	act_ptr	card
pole_act:	act_ptr	pole
buranko_act:	act_ptr	buranko

noact:
	move.b	#act00_act,actno(a0)
	rts