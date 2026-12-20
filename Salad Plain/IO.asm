;*******< port initial  >******;
ioinit:				;port initial
	bsr.w	z80bus_on
	moveq	#$40,d0			;set TH out
	move.b	d0,cont_a
	move.b	d0,cont_b
	move.b	d0,cont_c
	bra.w	z80bus_off

swread:
	lea	swdata1,a0		;switch data store address
	lea	port_a,a1		;port for p1
	bsr.s	.rs_0
	addq.w	#2,a1			;a1 = port_b

;
.rs_0:
	move.b	#$0,(a1)		;set TH = 0
	nop				;wait
	nop
	move.b	(a1),d0			;input data when TH = 0
	lsl.b	#2,d0			;chane data when TH = 0 & wait
	andi.b	#%11000000,d0		;chane data when TH = 0 & wait
	move.b	#$40,(a1)		;set TH = 1
	nop				;wait
	nop
	move.b	(a1),d1			;input data when TH = 1
	andi.b	#%00111111,d1
	or.b	d1,d0
	not.b	d0			;push -> 1
	move.b	(a0),d1			;copy
	eor.b	d0,d1
	move.b	d0,(a0)+		; switch data
	and.b	d0,d1
	move.b	d1,(a0)+		;switch edge data
	rts

vdpinit:
	lea	vdp_cmd,a0
	lea	vdp_data,a1
	lea	vdptbl.l,a2
	moveq	#(vdptbl_end-vdptbl)/2-1,d7

.loop:
	move.w	(a2)+,(a0)
	dbra	d7,.loop

	move.w	vdptbl+2.l,d0
	move.w	d0,reg1
	move.w	#$8A00|224-1,hintposi
	moveq	#$000,d0
	scram	0
	move.w	#(64*2)/2-1,d7

.loop1:
	move.w	d0,(a1)
	dbra	d7,.loop1

	clr.l	vscroll
	clr.l	hscroll

	move.l	d1,-(sp)
	filldma	$10000,0
	move.l	(sp)+,d1
	rts

vdptbl:
	dc.w	$8000|%00000100
	dc.w	$8100|%00110100
	dc.w	$8200|scrabase>>10
	dc.w	$8300|windbase>>10
	dc.w	$8400|scrbbase>>13
	dc.w	$8500|sprbbase>>9
	dc.w	$8600|%00000000
	dc.w	$8700|%00000000
	dc.w	$8800|%00000000
	dc.w	$8900|%00000000
	dc.w	$8A00|%00000000
	dc.w	$8B00|%00000000
	dc.w	$8C00|%10000001
	dc.w	$8D00|hscrbase>>10
	dc.w	$8E00|%00000000
	dc.w	$8F00|%00000010
	dc.w	$9000|%00000001
	dc.w	$9100|%00000000
	dc.w	$9200|%00000000
vdptbl_end:

scrinit:
	filldma	$1000,scrabase
	filldma	$1000,scrbbase

	clr.l	vscroll
	clr.l	hscroll

	memclr	sprdat,(sprdat_end-sprdat)/4
	memclr	hscrollbuff,(hscrollbuff_end_padded-hscrollbuff)/4

	rts

z80bus_on:
	move.w	sr,int_status
	di
	move.w	#$100,z80busreq

.wait:
	btst	#0,z80busreq
	bne.s	.wait
	rts

z80bus_off:
	move.w	#$000,z80busreq
	move.w	int_status,sr
	rts

soundinit:
	move.w	#$100,z80reset
	jsr	z80bus_on(pc)
	lea	z80ram,a1
	lea	soundint.l,a2
	move.w	#(soundint_end-soundint)-1,d0

.loop:
	move.b	(a2)+,(a1)+
	dbra	d0,.loop

	lea	z80ram+SETB,a1
	lea	soundsetb.l,a2
	move.w	#(soundsetb_end-soundsetb)-1,d0

.loop1:
	move.b	(a2)+,(a1)+
	dbra	d0,.loop1

	lea	z80ram+adrtb_bnk_adr,a1
	lea	soundadrtb.l,a2
	move.w	#(soundadrtb_end-soundadrtb)-1,d0

.loop2:
	move.b	(a2)+,(a1)+
	dbra	d0,.loop2

	move.w	#$000,z80reset
	ror.b	#8,d0
	move.w	#$100,z80reset
	jmp	z80bus_off(pc)

bgmset:
;	move.b	d0,sound_ram+buf1
	rts

soundset:
	move.b	d0,sound_ram+buf2
	rts

soundset2:
	move.b	d0,sound_ram+buf3
	rts

sound:
	jsr	z80bus_on.l
	tst.b	sound_ram+buf2
	beq.s	.jump
	move.b	sound_ram+buf2,z80ram+KYFLAG0
	move.b	#0,sound_ram+buf2
	bra.s	.jump1

.jump:
	tst.b	sound_ram+buf3
	beq.s	.jump1
	move.b	sound_ram+buf3,z80ram+KYFLAG0
	move.b	#0,sound_ram+buf3

.jump1:
	jmp	z80bus_off.l

boxwrt:
	lea	vdp_data,a6
	move.l	#$800000,d4

.loop:
	move.l	d0,vdp_cmd-vdp_data(a6)
	move.w	d1,d3

.loop1:
	move.w	(a1)+,(a6)
	dbra	d3,.loop1
	add.l	d4,d0
	dbra	d2,.loop
	rts

	include	"Decompression/BitDev.asm"
	include	"Decompression/MapDev.asm"
	include	"Decompression/UnLZE.asm"