; VRAM Location Equates
windbase	equ	$A000
scrabase	equ	$C000
scrbbase	equ	$E000
sprbbase	equ	$F800
hscrbase	equ	$FC00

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
wordram		equ	$200000

; Mega CD Main CPU Equates
mcpu_int2	equ	$A12000
mcpu_comcmd	equ	$A12010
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

; Actor Equates
byte		equ	1
word		equ	2
actwide		equ	$40
	phase	0
actno		ds.b	1
actflg		ds.b	1
sproffset	ds.w	1
patbase		ds.l	1
hposi
xposi		ds.w	1
vposi		ds.w	1
yposi		ds.l	1
xspeed		ds.w	1
yspeed		ds.w	1
mspeed		ds.w	1
sprvs
sprvsize	ds.b	1
sprhs		ds.b	1
sprpri		ds.b	1
sprhsize	ds.b	1
patno		ds.b	1
patcnt		ds.b	1
mstno		ds.w	1
pattim		ds.b	1
pattimm		ds.b	1
colino		ds.b	1
colicnt		ds.b	1
cddat		ds.b	1
cdsts		ds.b	1
r_no0		ds.b	1
r_no1		ds.b	1
direc		ds.w	1
userflag	ds.b	1
off29
userflag2	ds.b	1
off2A		ds.b	1
off2B		ds.b	1
off2C		ds.b	1
off2D		ds.b	1
off2E		ds.b	1
off2F		ds.b	1
off30		ds.b	1
off31		ds.b	1
off32		ds.b	1
off33		ds.b	1
off34		ds.b	1
off35		ds.b	1
off36		ds.b	1
off37		ds.b	1
off38		ds.b	1
off39		ds.b	1
off3A		ds.b	1
off3B		ds.b	1
off3C		ds.b	1
off3D		ds.b	1
off3E		ds.b	1
off3F		ds.b	1
actfree		ds.b	0
	dephase

; Player Structs
playframe	struct dots
empty		ds.b	1
stand		ds.b	1
wait1		ds.b	1
wait2		ds.b	1
wait3		ds.b	1
lookup		ds.b	1
lookback	ds.b	1
sneeze1		ds.b	1
sneeze2		ds.b	1
sneeze3		ds.b	1
sneeze4		ds.b	1
walkwater1	ds.b	1
walkwater2	ds.b	1
walkwater3	ds.b	1
walkwater4	ds.b	1
walkwater5	ds.b	1
walkwater6	ds.b	1
outofhere1	ds.b	1
outofhere2	ds.b	1
outofhere3	ds.b	1
outofhere4	ds.b	1
outofhere5	ds.b	1
outofhere6	ds.b	1
outofhere7	ds.b	1
hang1		ds.b	1
hang2		ds.b	1
spin1		ds.b	1
spin2		ds.b	1
spin3		ds.b	1
spin4		ds.b	1
spin5		ds.b	1
spin6		ds.b	1
rollfront1	ds.b	1
rollfront2	ds.b	1
rollfront3	ds.b	1
rollball1	ds.b	1
rollback1	ds.b	1
rollback2	ds.b	1
rollback3	ds.b	1
rollleft1	ds.b	1
rollleft2	ds.b	1
rollleft3	ds.b	1
rollright1	ds.b	1
rollright2	ds.b	1
rollright3	ds.b	1
roll1		ds.b	1
roll2		ds.b	1
roll3		ds.b	1
roll4		ds.b	1
rollball2	ds.b	1
spring		ds.b	1
walk1		ds.b	1
walk2		ds.b	1
walk3		ds.b	1
walk4		ds.b	1
walk5		ds.b	1
walk6		ds.b	1
walk45_1	ds.b	1
walk45_2	ds.b	1
walk45_3	ds.b	1
walk45_4	ds.b	1
walk45_5	ds.b	1
walk45_6	ds.b	1
walk90_1	ds.b	1
walk90_2	ds.b	1
walk90_3	ds.b	1
walk90_4	ds.b	1
walk90_5	ds.b	1
walk90_6	ds.b	1
walk135_1	ds.b	1
walk135_2	ds.b	1
walk135_3	ds.b	1
walk135_4	ds.b	1
walk135_5	ds.b	1
walk135_6	ds.b	1
run1		ds.b	1
run2		ds.b	1
run3		ds.b	1
run4		ds.b	1
run45_1		ds.b	1
run45_2		ds.b	1
run45_3		ds.b	1
run45_4		ds.b	1
run90_1		ds.b	1
run90_2		ds.b	1
run90_3		ds.b	1
run90_4		ds.b	1
run135_1	ds.b	1
run135_2	ds.b	1
run135_3	ds.b	1
run135_4	ds.b	1
skid1		ds.b	1
skid2		ds.b	1
hurt		ds.b	1
waterfall	ds.b	1
getair		ds.b	1
duck		ds.b	1
watertunnel1	ds.b	1
watertunnel2	ds.b	1
watertunnel3	ds.b	1
push1		ds.b	1
push2		ds.b	1
push3		ds.b	1
push4		ds.b	1
burnt		ds.b	1
drown		ds.b	1
death		ds.b	1
polehang1	ds.b	1
polehang2	ds.b	1
balance1	ds.b	1
balance2	ds.b	1
chibistand	ds.b	1
chibiwait1	ds.b	1
chibiwait2	ds.b	1
chibiduck	ds.b	1
chibiwalk1	ds.b	1
chibiwalk2	ds.b	1
chibiwalk3	ds.b	1
chibirun1	ds.b	1
chibirun2	ds.b	1
chibiskid	ds.b	1
chibihurt	ds.b	1
chibibalance1	ds.b	1
chibibalance2	ds.b	1
chibirollball	ds.b	1
chibiroll1	ds.b	1
chibiroll2	ds.b	1
	endstruct

; Player Equates
walk_v		equ	38/2
walk_h		equ	18/2
roll_v		equ	28/2
roll_h		equ	14/2
chibi_v		equ	20/2
chibi_h		equ	10/2
mainplayflag	equ	off29
chargetimer	equ	off2A
lockcd		equ	off2C
nocolitimer	equ	off30
mutekitimer	equ	off32
speeduptimer	equ	off34
footdir		equ	off36
fcolflag	equ	off38
dietimer	equ	off3A
jumpflag	equ	off3C
hlocktimer	equ	off3E
pladdspd	equ	$C
plretspd	equ	$80
plstaspd	equ	$80
pljump_w	equ	$380
plmaxspd	equ	$600
pljump		equ	$680
jumpdotmax	equ	-8

; Player Bit Equates
cd_walk		equ	1
cd_jump		equ	1
cd_ball		equ	2
cd_ballj	equ	4
cd_water	equ	6

; Object Bit Equates
cd_right	equ	0
cd_left		equ	0
cd_down		equ	1
cd_up		equ	1
cd_rideon	equ	3
cd_push		equ	5
cd_die		equ	7

; Object Equates
rideactwkno	equ	off3D

; Action Flag Bit Equates
af_lrrev	equ	0
af_udrev	equ	1
af_sprvsize	equ	4
af_onespr	equ	5
af_loop		equ	6
af_screen	equ	7

; Action Flag Equates
af_nomal	equ	0
af_scra		equ	4
af_scrb		equ	8
af_scrz		equ	12
af_onespr_d	equ	32

; Foot Collision Equates
updotmax	equ	-14
downdotmax	equ	14

; Foot Collision Bit Equates
lrrevers	equ	11
udrevers	equ	12
rideonflag	equ	13
hitcolflag	equ	14

; Tile Flag Equates
tile_pri	equ	1<<15
tile_xflip	equ	1<<11
tile_yflip	equ	1<<12
tile_col1	equ	0<<13
tile_col2	equ	1<<13
tile_col3	equ	2<<13
tile_col4	equ	3<<13

; Object VRAM Equates
play00_vram	equ	$780
play01_vram	equ	$797
baria_vram	equ	$544
taki_vram	equ	$3BA
jisin_vram	equ	$541
	if act_number=0
dai_k_vram	equ	$375
exit2_vram	equ	$475
	else
dai_k_vram	equ	$475
exit2_vram	equ	$48A
	endif
spring_vram	equ	$520
	if act_number=0
spring45_vram	equ	$3A1
futa_vram	equ	$357
koma_vram	equ	$384
	else
spring45_vram	equ	$376
futa_vram	equ	$3BA
koma_vram	equ	$3A4
	endif
mizuki_vram	equ	$31E
ring_vram	equ	$7AE
	if act_number=0
block_vram	equ	$363
	else
block_vram	equ	$3C6
	endif
goal_vram	equ	$503
bakuha_vram	equ	$680
item_vram	equ	$5A8
	if act_number=0
iwa_vram	equ	$326
	else
iwa_vram	equ	$48A
	endif
score_vram	equ	$568
flow_vram	equ	$6D6
	if act_number=0
friend1_vram	equ	$3CF
friend2_vram	equ	$BCF
hashi_vram	equ	$31E
toge_vram	equ	$33A
	else
friend1_vram	equ	$45D
friend2_vram	equ	$C5D
hashi_vram	equ	$406
toge_vram	equ	$359
	endif
buranko_vram	equ	$49E

; Chunk Equates
map_size	equ	(16*2)*16	; (width*2) * height

; Stage Equates
stage_spz	equ	0

; Act Equates
act_1		equ	0
act_2		equ	1
act_3		equ	2
act_4		equ	3

; SE Equates
se_90		equ	$90
se_91		equ	$91
se_92		equ	$92
se_93		equ	$93
se_94		equ	$94
se_95		equ	$95
se_96		equ	$96
se_97		equ	$97
se_98		equ	$98
se_99		equ	$99
se_9A		equ	$9A
se_9B		equ	$9B
se_9C		equ	$9C
se_9D		equ	$9D
se_9E		equ	$9E
se_9F		equ	$9F
se_A0		equ	$A0
se_A1		equ	$A1
se_A2		equ	$A2
se_A3		equ	$A3
se_A4		equ	$A4
se_A5		equ	$A5
se_A6		equ	$A6
se_A7		equ	$A7
se_A8		equ	$A8
se_A9		equ	$A9
se_AA		equ	$AA

	include	"Leftovers/Equates.asm"