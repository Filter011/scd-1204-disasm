; VRAM Location Equates
windbase	equ	$0000
scrabase	equ	$C000
scrbbase	equ	$C000
sprbbase	equ	$E000
hscrbase	equ	$E400

; Z80 Equates
z80ram		equ	$A00000
z80busreq	equ	$A11100
z80reset	equ	$A11200

vdpstatus	equ	$A10001
port_a		equ	$A10003
port_b		equ	$A10005
port_c		equ	$A10007
cont_a		equ	$A10009
cont_b		equ	$A1000B
cont_c		equ	$A1000D

; Tile Equates
tile_size	equ	8*8/2

; VDP Equates
vdp_data	equ	$C00000		;read & write address of vram data
vdp_cmd		equ	$C00004		;address set,vdp reg.
v_read		equ	$C00008		;read h,v counter

; PSG Equates
psg68k		equ	$C00011

; Mega CD Equates
workram		equ	$FF1F00

; Mega CD Main CPU Equates
mcpu_int2	equ	$A12000
mcpu_memmode	equ	$A12003
mcpu_comflag	equ	$A1200F
mcpu_comcmd	equ	$A12010
swdata1		equ	$A1201E
mcpu_comsts	equ	$A12020

; Mega CD Main CPU Commands
	phase	1
mcpu_r11aload		ds.b	1	; $01
mcpu_r11bload		ds.b	1	; $02
mcpu_r11cload		ds.b	1	; $03
mcpu_r11dload		ds.b	1	; $04
mcpu_mdinit		ds.b	1	; $05
mcpu_unk0		ds.b	1	; $06
mcpu_unk1		ds.b	1	; $07
mcpu_unk2		ds.b	1	; $08
mcpu_unk3		ds.b	1	; $09
mcpu_unk4		ds.b	1	; $0A
mcpu_unk5		ds.b	1	; $0B
mcpu_unk6		ds.b	1	; $0C
mcpu_unk7		ds.b	1	; $0D
mcpu_fadeCDA		ds.b	1	; $0E Fade out CDA music
mcpu_r1aBGM		ds.b	1	; $0F Track 2 (Salad Plain Present)
mcpu_timeattackBGM	ds.b	1	; $10 Track 3 (Collision Chaos Present)
mcpu_titleBGM		ds.b	1	; $11 Track 4 (You Can Do Anything)
mcpu_r1dBGM		ds.b	1	; $12 Track 5 (Salad Plain Good Future)
mcpu_r1cBGM		ds.b	1	; $13 Track 6 (Salad Plain Bad Future)
mcpu_r1bBGM		ds.b	1	; $14 Track 7 (Salad Plain Past)
	dephase

; Tile flag equates
tile_pri	equ	1<<15
tile_xflip	equ	1<<11
tile_yflip	equ	1<<12
tile_col1	equ	0<<13
tile_col2	equ	1<<13
tile_col3	equ	2<<13
tile_col4	equ	3<<13