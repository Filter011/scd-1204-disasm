di	macro
	move.w	#$2700,sr
	endm

ei	macro
	move.w	#$2300,sr
	endm

tv_on	macro
	move.w	reg1,d0
	ori.b	#%01000000,d0
	move.w	d0,vdp_cmd
	endm

tv_off	macro
	move.w	reg1,d0
	andi.b	#%10111111,d0
	move.w	d0,vdp_cmd
	endm

memclr	macro	xx,yy
	lea	xx,a1
	moveq	#0,d0
	move.w	#yy,d1
.loop
	move.l	d0,(a1)+
	dbra	d1,.loop
	endm

ravdma	macro	xx,yy,zz,nn
	lea	vdp_cmd,a5
	move.l	#($9400|(((yy)/2)&$FF00)>>8)<<16|$9300|((yy)/2)&$FF,(a5)
	move.l	#($9600|((xx/2)&$FF00)>>8)<<16|$9500|(xx/2)&$FF,(a5)
	move.w	#$9700|((xx/2)&$7F0000)>>16,(a5)
	move.w	#$4000|(zz)&$3FFF,(a5)
	move.w	#$80|((zz)&$C000)>>14,dmastack
	move.w	dmastack,(a5)
	endm

racdma	macro	xx
	lea	vdp_cmd,a5
	move.l	#($9400|(($80/2)&$FF00)>>8)<<16|$9300|($80/2)&$FF,(a5)
	move.l	#($9600|((xx/2)&$FF00)>>8)<<16|$9500|(xx/2)&$FF,(a5)
	move.w	#$9700|((xx/2)&$7F0000)>>16,(a5)
	move.w	#$c000,(a5)
	move.w	#$80,dmastack
	move.w	dmastack,(a5)
	endm

svram	macro	xx
	move.l	#($4000+(xx)&$3FFF)<<16+((xx)&$C000)>>14,vdp_cmd
	endm

svreg	macro	xx,yy
	move.l	#($4000+(xx)&$3FFF)<<16+((xx)&$C000)>>14,yy
	endm

scram	macro	xx
	move.l	#($c000+xx)<<16,vdp_cmd
	endm

svsram	macro	xx
	move.l	#($4000+xx)<<16+$10,vdp_cmd
	endm

filldma	macro	xx,yy,zz,nn
	lea	vdp_cmd,a5
	move.w	#$8F00|%00000001,(a5)
	move.l	#($9400|((xx-1)&$FF00)>>8)<<16|$9300|(xx-1)&$FF,(a5)
	move.w	#$9700|%10000000,(a5)
	move.l	#(4<<28)|(((yy)&$3FFF)<<16)|(((yy)&$C000)>>14)|%10000000,(a5)
	move.w	#0,vdp_data
.loop
	move.w	(a5),d1
	btst	#1,d1
	bne.s	.loop
	move.w	#$8F00|%00000010,(a5)
	endm

; ---------------------------------------------------------------------------
; incbin compatibility macro for AS
; ---------------------------------------------------------------------------

incbin	macro path
	binclude path
	endm