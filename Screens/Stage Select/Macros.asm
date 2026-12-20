ravdma	macro	xx,yy,zz,nn
	lea	vdp_cmd,a6
	move.l	#($9300|(yy/2)&$FF)<<16|$9400|(((yy)/2)>>8)&$FF,(a6)
	move.l	#($9500|(xx/2)&$FF)<<16|$9600|((xx/2)>>8)&$FF,(a6)
	move.w	#$9700|((xx/2)&$7F0000)>>16,(a6)
	move.w	#$4000|((zz)&$3FFF),(a6)
	move.w	#$80|(((zz)&$C000)>>14),-(sp)
	move.w	(sp)+,(a6)
	endm

racdma	macro	xx
	lea	vdp_cmd,a6
	move.l	#($9300|($80/2)&$FF)<<16|$9400|(($80/2)>>8)&$FF,(a6)
	move.l	#($9500|(xx/2)&$FF)<<16|$9600|((xx/2)>>8)&$FF,(a6)
	move.w	#$9700|((xx/2)&$7F0000)>>16,(a6)
	move.w	#$c000,(a6)
	move.w	#$80,-(sp)
	move.w	(sp)+,(a6)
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

screg	macro	xx,yy
	move.l	#($c000+xx)<<16,yy
	endm

; ---------------------------------------------------------------------------
; incbin compatibility macro for AS
; ---------------------------------------------------------------------------

incbin:	macro path
	binclude path
	endm