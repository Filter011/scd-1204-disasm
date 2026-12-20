	include	"Sound/ver11/mdeq11.lib"

	phase	$FFFF0000
	ds.b	$580
ta_flag			ds.b	1
	ds.b	$A7F
	dephase
	phase	$FF1000
stacksave		ds.b	$200
stacksave_end
play_status		ds.b	1	; unused
	ds.b	1
gameflag		ds.w	1
gametimer		ds.w	1
editno			ds.w	1
editmode		ds.w	1
edittimer		ds.w	1	; unused
systemtimer		ds.l	1
stageno			ds.w	1
pl_suu			ds.b	1
	ds.b	1
pl_air			ds.w	1
spstageno		ds.w	1	; unused
continue_suu		ds.b	1	; unused
main_play		ds.b	1
pltimeover_f		ds.b	1
plring_f2		ds.b	1
pl_suu_f		ds.b	1
plring_f		ds.b	1
pltime_f		ds.b	1
plscore_f		ds.b	1
plring			ds.w	1
pltime			ds.l	1
plscore			ds.l	1
play_start		ds.b	1
	ds.b	1
plpower_b		ds.b	1
plpower_m		ds.b	1
plpower_s		ds.b	1
plpower_a		ds.b	1
plflag			ds.b	1
plflag_s		ds.b	1
plxposi_s		ds.w	1
plyposi_s		ds.w	1
plring_s		ds.w	1
pltime_s		ds.l	1
zone_flag_s		ds.b	1
time_flag		ds.b	1
scralim_down_s		ds.w	1
scra_h_posit_s		ds.w	1
scra_v_posit_s		ds.w	1
scrb_h_posit_s		ds.w	1
scrb_v_posit_s		ds.w	1
scrc_h_posit_s		ds.w	1
scrc_v_posit_s		ds.w	1
scrz_h_posit_s		ds.w	1
scrz_v_posit_s		ds.w	1
waterposi_m_s		ds.w	1
water_flag_s		ds.b	1
waterflag_s		ds.b	1
plring_f2_s		ds.b	1
plflag_sb		ds.b	1
plxposi_sb		ds.w	1
plyposi_sb		ds.w	1
zone_flag_sb		ds.b	1
	ds.b	1
scralim_down_sb		ds.w	1
scra_h_posit_sb		ds.w	1
scra_v_posit_sb		ds.w	1
scrb_h_posit_sb		ds.w	1
scrb_v_posit_sb		ds.w	1
scrc_h_posit_sb		ds.w	1
scrc_v_posit_sb		ds.w	1
scrz_h_posit_sb		ds.w	1
scrz_v_posit_sb		ds.w	1
waterposi_m_sb		ds.w	1
water_flag_sb		ds.b	1
waterflag_sb		ds.b	1
	ds.b	6
time_stop		ds.w	1
generate_flag		ds.b	1
plsubchg_flag		ds.b	1
	ds.b	$44
sys_pattim		ds.b	1
sys_patno		ds.b	1
sys_pattim2		ds.b	1
sys_patno2		ds.b	1
sys_pattim3		ds.b	1
sys_patno3		ds.b	1
sys_pattim4		ds.b	1
sys_patno4		ds.b	1
sys_ringtimer		ds.w	1
	ds.b	$26
editstack		ds.w	1	; unused
editstack2		ds.w	1	; unused
enecgpnt		ds.b	1
enecgflg		ds.b	1
	ds.b	$A
mapcheck		ds.w	1	; unused
	ds.b	$E
scra_h_posiw		ds.l	1
scra_v_posiw		ds.l	1	; unused
scrb_h_posiw		ds.l	1
scrb_v_posiw		ds.l	1	; unused
scrc_h_posiw		ds.l	1
scrc_v_posiw		ds.l	1	; unused
scrz_h_posiw		ds.l	1
scrz_v_posiw		ds.l	1	; unused
scrflagaw		ds.w	1
scrflagbw		ds.w	1
scrflagcw		ds.w	1
scrflagzw		ds.w	1
	ds.b	$48
advatimer		ds.w	1	; unused
advacnt			ds.w	1	; unused
soundcnt		ds.w	1	; unused
	ds.b	$3A
extrascore		ds.l	1	; unused
	ds.b	$24
dualmode		ds.w	1	; unused
yu2			ds.w	1	; unused
debugwork		ds.l	1
demoflag		ds.w	1
demono			ds.w	1	; unused
enddemono		ds.w	1
	ds.b	2
mdstatus		ds.b	1
	ds.b	1
debugflag		ds.w	1
resetflg		ds.l	1
flagwork		ds.b	$180
flagwork_end
flowwk			ds.b	$300
flowercnt		ds.b	3
tv_flag			ds.b	1
editblkno		ds.w	1
byte_FF1886		ds.b	1
	ds.b	3
edituserflag2		ds.b	1
	ds.b	$75
bariacgwk		ds.b	tile_size*$24
bariacgwk_end
	ds.b	$6280
	dephase
	phase	$FFFF8000
	ds.b	$2400
mapwka			ds.b	$400
mapwkb			equ	mapwka+$40
mapwka_end
hscrollwork		ds.b	$200
bitdevwk		ds.b	$200
pbuffer			ds.b	$400
pbuffer_end
blockwk			ds.b	$300*8
playcgwk		ds.b	tile_size*$17
playcgwk_end
	ds.b	$20
playposiwk		ds.b	$100
hscrollbuff		ds.b	$380
hscrollbuff_end
	ds.b	$80
hscrollbuff_end_padded
actwk
actwk00
playerwk		ds.b	actfree
actwk01
player2wk		ds.b	actfree
actwk02
scorewk			ds.b	actfree
actwk03
score2wk		ds.b	actfree
actwk04			ds.b	actfree
actwk05			ds.b	actfree
actwk06
bariawk			ds.b	actfree
actwk07			ds.b	actfree
actwk08
mutekiwk		ds.b	actfree
actwk09
muteki2wk		ds.b	actfree
actwk0a
muteki3wk		ds.b	actfree
actwk0b
muteki4wk		ds.b	actfree
actwk0c
mutekiawk		ds.b	actfree
actwk0d
mutekia2wk		ds.b	actfree
actwk0e
mutekia3wk		ds.b	actfree
actwk0f
mutekia4wk		ds.b	actfree
actwk10			ds.b	actfree
actwk11			ds.b	actfree
actwk12			ds.b	actfree
actwk13			ds.b	actfree
actwk14			ds.b	actfree
actwk15			ds.b	actfree
actwk16			ds.b	actfree
actwk17			ds.b	actfree
actwk18			ds.b	actfree
actwk19			ds.b	actfree
actwk1a			ds.b	actfree
actwk1b			ds.b	actfree
actwk1c			ds.b	actfree
actwk1d			ds.b	actfree
actwk1e			ds.b	actfree
actwk1f			ds.b	actfree
actwk20			ds.b	actfree*96
actwk_end

sound_ram		ds.b	$5C0
	ds.b	$40
gmmode			ds.b	1
	ds.b	1
swdata			ds.w	1
swdata1			ds.w	1
swdata2			ds.w	1
	ds.b	4
reg1			ds.w	1
	ds.b	6
waittimer		ds.w	1
vscroll			ds.l	1
hscroll			ds.l	1
vscroll3		ds.w	1	; unused
hscroll3		ds.w	1	; unused
vscroll3stk		ds.w	1	; unused
hintposi		ds.w	1
startcolor		ds.b	1
colorcnt		ds.b	1
intcnt			ds.b	1
	ds.b	1
int_flg			ds.b	1
	ds.b	1
linkdata		ds.b	1
	ds.b	1
cltbladr		ds.l	1	; unused
clchgcnt		ds.w	1
	ds.b	2
ranum			ds.l	1
pauseflag		ds.w	1
	ds.b	4
dmastack		ds.w	1
	ds.b	2
hintflag		ds.w	1
waterposi		ds.w	1	; unused
waterposi_m		ds.w	1
watermoveposi		ds.w	1	; unused
waterspeed		ds.b	1	; unused
water_flag		ds.b	1
waterflag		ds.b	1
waterflag2		ds.b	1
	ds.b	$C
clchgtim		ds.w	1
	ds.b	$22
divdevwk		ds.b	6*15
divdevwk_end
	ds.b	6
bitdev_a0	equ	divdevwk
bitdevadr	equ	divdevwk+4
bitdev_a3		ds.l	1
bitdev_d0		ds.l	1
bitdev_d1		ds.l	1
bitdev_d2		ds.l	1
bitdev_d5		ds.l	1
bitdev_d6		ds.l	1
bitdevcnt		ds.w	1
bitdevcnt2		ds.w	1
	ds.b	4
scra_h_posit		ds.l	1
scra_v_posit		ds.l	1
scrb_h_posit		ds.l	1
scrb_v_posit		ds.l	1
scrc_h_posit		ds.l	1
scrc_v_posit		ds.l	1
scrz_h_posit		ds.l	1
scrz_v_posit		ds.l	1
scralim_n_left		ds.w	1
scralim_n_right		ds.w	1
scralim_n_up		ds.w	1
scralim_n_down		ds.w	1
scralim_left		ds.w	1
scralim_right		ds.w	1
scralim_up		ds.w	1
scralim_down		ds.w	1
scrar_no		ds.w	1
scra_h_keep		ds.w	1
scra_v_keep		ds.w	1	; unused
scra_v_moving		ds.w	1	; unused
scra_v_speed		ds.w	1	; unused
scra_hz			ds.w	1
scra_vz			ds.w	1
scra_vline		ds.w	1
scrh_flag		ds.b	1
scrv_flag		ds.b	1
zone_flag		ds.b	1
	ds.b	1
scroll_start		ds.b	1
	ds.b	1
scr_die			ds.b	1
	ds.b	1
scr_timer		ds.b	1
	ds.b	1
scra_h_count		ds.b	1
scra_v_count		ds.b	1
scrb_h_count		ds.b	1
scrb_v_count		ds.b	1
scrc_h_count		ds.b	1
scrc_v_count		ds.b	1	; unused
scrz_h_count		ds.b	1
scrz_v_count		ds.b	1	; unused
	ds.b	2
scrflaga		ds.w	1
scrflagb		ds.w	1
scrflagc		ds.w	1
scrflagz		ds.w	1
limmoveflag		ds.b	1
playpatno1		ds.b	1
chibi_flag		ds.b	1
kusya_flag		ds.b	1
plmaxspdwk		ds.w	1
pladdspdwk		ds.w	1
plretspdwk		ds.w	1
playpatno		ds.b	1
playwrtflag		ds.b	1
dirstk			ds.l	1
actset_rno		ds.b	1
	ds.b	1
asetposi		ds.w	1
asetadr			ds.l	1
asetadr2		ds.l	1
asetadrz		ds.l	1
asetadrz2		ds.l	1
byecnt0			ds.w	1
byecnt1			ds.w	1
time_item		ds.b	1
	ds.b	1
backto_cnt		ds.w	1
scr_cnt			ds.b	1
demo_adr		ds.l	1	; unused
demo_cnt		ds.w	1	; unused
	ds.b	1
swbufcnt		ds.w	1
replaycnt		ds.w	1	; unused
fouttimer
fintimer		ds.w	1	; unused
scdadr			ds.l	1
spbgno			ds.w	1	; unused
spbgtim			ds.w	1	; unused
spbgcol			ds.w	1	; unused
spbgflag		ds.w	1	; unused
photoflag		ds.w	1	; unused
rideposi		ds.w	1	; unused
clearflag		ds.b	1	; unused
bossflag		ds.b	1	; unused
plposiwkadr		ds.w	1
bossstart		ds.b	1
	ds.b	1
loopmapno		ds.b	1
loopmapno2		ds.b	1
ballmapno		ds.b	1
ballmapno2		ds.b	1
yogancnt
takicnt			ds.b	1	; unused
yogantimer
takitimer		ds.b	1	; unused
yoganposi
himacnt			ds.b	1	; unused
yogantimer2
himatimer		ds.b	1	; unused
bakyuracnt
hanacnt			ds.b	1	; unused
bakyuratimer
hanatimer		ds.b	1	; unused
efirecnt		ds.b	1	; unused
efiretimer		ds.b	1	; unused
hanabcnt		ds.b	1	; unused
hanabtimer		ds.b	1	; unused
hanaccnt		ds.b	1	; unused
hanactimer		ds.b	1	; unused
	ds.b	2
bigringcnt		ds.w	1	; unused
beltcflag
kassyaflag		ds.b	1	; unused
beltcflag0
kassyaflag0		ds.b	6	; unused
watercoliflag		ds.b	1
playerflag		ds.b	1	; unused
waterstop		ds.b	1	; unused
mizuflag		ds.b	1
sekichyuflag		ds.b	1	; unused
plautoflag		ds.b	1
specflag		ds.b	1	; unused
dai2rmvflag		ds.b	1	; unused
	ds.b	1
emyscorecnt		ds.w	1
timebonus		ds.w	1	; unused
ringbonus		ds.w	1	; unused
bonus_f			ds.b	1	; unused
edplayflag		ds.b	1	; unused
waterdirec		ds.w	1	; unused
int_status		ds.w	1
hashi_flag		ds.b	1
	ds.b	$23
sprdat			ds.b	$280
sprdat_end
colorwk4		equ	sprdat_end-64*2
colorwk4_end
colorwk3		ds.w	64
colorwk3_end
colorwk			ds.w	64
colorwk_end
colorwk2		ds.w	64
colorwk2_end
	ds.b	$400
	dephase
	!org 0