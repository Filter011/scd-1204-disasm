edit:
	move.b	swdata1,d0
	andi.b	#$F,d0
	bne.s	.jump
	move.l	#$4000,edit_spd.l
	bra.s	.jump1

.jump:
	addi.l	#$2000,edit_spd.l
	cmpi.l	#$80000,edit_spd.l
	bls.s	.jump1
	move.l	#$80000,edit_spd.l

.jump1:
	move.l	edit_spd.l,d0
	btst	#0,swdata1
	beq.s	.jump2
	sub.l	d0,yposi(a0)

.jump2:
	btst	#1,swdata1
	beq.s	.jump3
	add.l	d0,yposi(a0)

.jump3:
	btst	#2,swdata1
	beq.s	.jump4
	sub.l	d0,xposi(a0)

.jump4:
	btst	#3,swdata1
	beq.s	.jump5
	add.l	d0,xposi(a0)

.jump5:
	move.w	yposi(a0),d2
	move.b	sprvsize(a0),d0
	ext.w	d0
	add.w	d0,d2
	move.w	xposi(a0),d3
	jsr	scramapad.l
	move.w	(a1),word_FF1884
	lea	edit_tbl.l,a2
	btst	#6,swdata1+1
	beq.s	.jump77
	moveq	#0,d1
	move.b	editno,d1
	addq.b	#1,d1
	cmp.b	(a2),d1
	blo.s	.jump66
	move.b	#0,d1

.jump66:
	move.b	d1,editno

.jump77:
	btst	#7,swdata1+1
	beq.s	.jump7
	moveq	#0,d1
	move.b	editno,d1
	subq.b	#1,d1
	cmpi.b	#255,d1
	bne.s	.jump6
	move.b	(a2),d1

.jump6:
	move.b	d1,editno

.jump7:
	moveq	#0,d1
	move.b	editno,d1
	mulu.w	#12,d1
	move.l	4(a2,d1.w),patbase(a0)
	move.w	8(a2,d1.w),sproffset(a0)
	move.b	3(a2,d1.w),sprpri(a0)
	move.b	13(a2,d1.w),patno(a0)
	move.b	12(a2,d1.w),byte_FF188A
	move.b	11(a2,d1.w),d0
	ori.b	#af_scra,d0
	move.b	d0,actflg(a0)
	move.b	#0,mstno(a0)
	btst	#5,swdata1+1		; c button check
	beq.s	.jump8
	bsr.w	actwkchk
	bne.s	.worknai		;z=0:ok	z=1:no
	moveq	#0,d1
	move.b	editno,d1
	mulu.w	#12,d1
	_move.b	2(a2,d1.w),actno(a1)
	move.b	10(a2,d1.w),userflag(a1)
	move.b	12(a2,d1.w),userflag2(a1)
	move.b	13(a2,d1.w),patno(a1)
	move.w	xposi(a0),xposi(a1)
	move.w	yposi(a0),yposi(a1)
	move.b	actflg(a0),d0
	andi.b	#%00000011,d0
	move.b	d0,actflg(a1)
	move.b	d0,cddat(a1)

.worknai:
.jump8:
	btst	#4,swdata1+1		; b button check
	beq.s	.jump9
	move.b	#0,editmode
	move.l	#playpat,patbase(a0)
	move.w	#play00_vram,sproffset(a0)
	move.b	#2,sprpri(a0)
	move.b	#0,patno(a0)
	move.b	#af_scra,actflg(a0)

.jump9:
	jmp	actionsub.l

edit_spd:
	dc.l	$4000

dcblw	macro	p1,p2,p3,p4,p5,p6,p7,p8
	dc.b	p1
	dc.b	p2
	dc.l	p3
	dc.w	p4
	dc.b	p5
	dc.b	p6
	dc.b	p7
	dc.b	p8
	endm

edit_tbl:
	if act_number=0
	include	"EdTbl11A.asm"
	else
	include	"EdTbl12A.asm"
	endif