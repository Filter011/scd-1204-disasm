dcn	macro	dev1,cg,dev2,blk,dev3,map,bgm1,bgm2,col1,col2
	dc.l	dev1<<24|cg
	dc.l	dev2<<24|blk
	dc.l	dev3<<24|map
	dc.b	bgm1
	dc.b	bgm2
	dc.b	col1
	dc.b	col2
	endm

mapinittbl:
	dcn	ddevid_03,zone1cg,ddevid_02,zone1blk,0,zone1map,0,bgm_81,colorzone1,colorzone1

ddev_header:	macro	{INTLABEL}
__LABEL__:	label	*
	dc.w	((__LABEL___end-__LABEL__-2)/6)-1
	endm

dco:	macro	cg,vram
	dc.l	cg
	dc.w	vram*tile_size
	endm

divdevtbl:

ddev_ptr:	macro	ptr,{INTLABEL}
__LABEL__:	label	(*-divdevtbl)/2
	dc.w	ptr-divdevtbl
	endm

ddevid_00:	ddev_ptr	ddev_00
ddevid_01:	ddev_ptr	ddev_01
ddevid_02:	ddev_ptr	ddev_02
ddevid_03:	ddev_ptr	ddev_00
ddevid_04:	ddev_ptr	ddev_04
ddevid_05:	ddev_ptr	ddev_05
ddevid_06:	ddev_ptr	ddev_06
ddevid_07:	ddev_ptr	ddev_07
ddevid_08:	ddev_ptr	ddev_08
ddevid_09:	ddev_ptr	ddev_09
ddevid_0A:	ddev_ptr	ddev_0A
ddevid_0B:	ddev_ptr	ddev_0B
ddevid_0C:	ddev_ptr	ddev_0C
ddevid_0D:	ddev_ptr	ddev_0C
ddevid_0E:	ddev_ptr	ddev_0E
ddevid_0F:	ddev_ptr	ddev_0F

ddev_00:	ddev_header
	dco	zone1cg,0
ddev_00_end:

ddev_01:	ddev_header
	dco	iwacg,iwa_vram
	dco	togecg,toge_vram
	dco	polecg,$342
	dco	futacg,futa_vram
	dco	blockcg,block_vram
	dco	daikcg,dai_k_vram
	dco	komacg,koma_vram
	dco	spring45cg,spring45_vram
	dco	springcg,spring_vram
	dco	scorecg,score_vram
	dco	itemcg,item_vram
	dco	bakuhacg,bakuha_vram
	dco	flowcg,flow_vram
	dco	ringcg,ring_vram
ddev_01_end:

ddev_02:	ddev_header
	dco	hashicg,hashi_vram
	dco	friendcg,$3CF
	dco	kacg,$3E7
	dco	tagamecg,$431
	dco	aricg,$45F
	dco	exit2cg,exit2_vram
	dco	choucg,$4DC
ddev_02_end:

ddev_04:	ddev_header
	dco	kacg,$3E7
	dco	tagamecg,$431
ddev_04_end:

ddev_05:	ddev_header
	dco	hashicg,hashi_vram
	dco	kamemusicg,$3E7
	dco	aricg,$45F
	dco	exit2cg,exit2_vram
ddev_05_end:

ddev_06:	ddev_header
	dco	exitcg,$422
	dco	cardcg,$495
ddev_06_end:

ddev_07:	ddev_header
	dco	kamemusicg,$3E7
	dco	exitcg,$422
ddev_07_end:

ddev_08:	ddev_header
	dco	hashicg,hashi_vram
	dco	friendcg,$3CF
	dco	kacg,$3E7
	dco	tagamecg,$431
	dco	aricg,$45F
	dco	goalcg,goal_vram
ddev_08_end:

ddev_09:	ddev_header
	dco	goalcg,goal_vram
ddev_09_end:

ddev_0A:	ddev_header
	dco	hashicg,hashi_vram
	dco	iwacg,iwa_vram
	dco	togecg,toge_vram
	dco	polecg,$342
	dco	futacg,futa_vram
	dco	blockcg,block_vram
	dco	daikcg,dai_k_vram
	dco	komacg,koma_vram
	dco	spring45cg,spring45_vram
	dco	friendcg,$3CF
	dco	kacg,$3E7
	dco	tagamecg,$431
	dco	aricg,$45F
	dco	exit2cg,exit2_vram
	dco	choucg,$4DC
ddev_0A_end:

ddev_0B:	ddev_header
	dco	hashicg,hashi_vram
	dco	iwacg,iwa_vram
	dco	togecg,toge_vram
	dco	polecg,$342
	dco	futacg,futa_vram
	dco	blockcg,block_vram
	dco	daikcg,dai_k_vram
	dco	komacg,koma_vram
	dco	spring45cg,spring45_vram
	dco	friendcg,$3CF
	dco	kamemusicg,$3E7
	dco	aricg,$45F
	dco	exit2cg,exit2_vram
	dco	choucg,$4DC
ddev_0B_end:

ddev_0C:	ddev_header
	dco	iwacg,iwa_vram
	dco	togecg,toge_vram
	dco	polecg,$342
	dco	futacg,futa_vram
	dco	blockcg,block_vram
	dco	daikcg,dai_k_vram
	dco	komacg,koma_vram
	dco	spring45cg,spring45_vram
	dco	friendcg,$3CF
	dco	kamemusicg,$3E7
	dco	exitcg,$422
	dco	cardcg,$495
	dco	choucg,$4DC
ddev_0C_end:

ddev_0E:	ddev_header
	dco	hashicg,hashi_vram
	dco	iwacg,iwa_vram
	dco	togecg,toge_vram
	dco	polecg,$342
	dco	futacg,futa_vram
	dco	blockcg,block_vram
	dco	daikcg,dai_k_vram
	dco	komacg,koma_vram
	dco	spring45cg,spring45_vram
	dco	friendcg,$3CF
	dco	kacg,$3E7
	dco	tagamecg,$431
	dco	aricg,$45F
	dco	choucg,$4DC
ddev_0E_end:

ddev_0F:	ddev_header
	dco	hashicg,hashi_vram
	dco	iwacg,iwa_vram
	dco	togecg,toge_vram
	dco	polecg,$342
	dco	futacg,futa_vram
	dco	blockcg,block_vram
	dco	daikcg,dai_k_vram
	dco	komacg,koma_vram
	dco	spring45cg,spring45_vram
	dco	kacg,$3E7
	dco	tagamecg,$431
	dco	aricg,$45F
	dco	choucg,$4DC
	dco	goalcg,goal_vram
ddev_0F_end:

; unused
	dco	spring45cg,$33F
	dco	komacg,$36D
	dco	futacg,$375
	dco	blockcg,$381
	dco	daikcg,$393
	dco	iwacg,$3A2
	dco	friendcg,$3B6
	dco	aricg,$3CE
	dco	kacg,$3E4
	dco	choucg,$42E
	dco	kamemusicg,$462

ddev_unused_0:	ddev_header
	dco	togecg,$31E
	dco	polecg,$32A
	dco	spring45cg,$33F
	dco	komacg,$36D
	dco	futacg,$375
	dco	blockcg,$381
	dco	daikcg,$393
	dco	iwacg,$3A2
	dco	friendcg,$3B6
	dco	aricg,$3CE
	dco	kacg,$3E4
	dco	exitcg,$469
ddev_unused_0_end:

ddev_unused_1:	ddev_header
	dco	togecg,$31E
	dco	polecg,$32A
	dco	spring45cg,$33F
	dco	komacg,$36D
	dco	futacg,$375
	dco	blockcg,$381
	dco	daikcg,$393
	dco	iwacg,$3A2
	dco	friendcg,$3B6
	dco	aricg,$3CE
	dco	kacg,$3E4
	dco	choucg,$42E
	dco	kamemusicg,$462
ddev_unused_1_end:

ddev_unused_2:	ddev_header
	dco	togecg,$31E
	dco	polecg,$32A
	dco	spring45cg,$33F
	dco	komacg,$36D
	dco	futacg,$375
	dco	blockcg,$381
	dco	daikcg,$393
	dco	iwacg,$3A2
	dco	aricg,$3CE
	dco	kacg,$3E4
	dco	choucg,$42E
	dco	kamemusicg,$462
ddev_unused_2_end:

	include	"Leftovers/R11A (Act 1).asm"