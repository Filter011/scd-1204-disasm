mapinittbl:
	dc.l	ddevid_03<<24|zone1cg
	dc.l	ddevid_02<<24|zone1blk
	dc.l	zone1map
	dc.w	bgm_81
	dc.b	colorzone1,colorzone1

ddev_header:	macro	{INTLABEL}
__LABEL__:	label	*
	dc.w	((__LABEL___end-__LABEL__-2)/6)-1
	endm

ddev_entry:	macro	cg,vram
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
	ddev_entry	zone1cg,0
ddev_00_end:

ddev_01:	ddev_header
	ddev_entry	iwacg,iwa_vram
	ddev_entry	togecg,toge_vram
	ddev_entry	polecg,$342
	ddev_entry	futacg,futa_vram
	ddev_entry	blockcg,block_vram
	ddev_entry	daikcg,dai_k_vram
	ddev_entry	komacg,koma_vram
	ddev_entry	spring45cg,spring45_vram
	ddev_entry	springcg,spring_vram
	ddev_entry	scorecg,score_vram
	ddev_entry	itemcg,item_vram
	ddev_entry	bakuhacg,bakuha_vram
	ddev_entry	flowcg,flow_vram
	ddev_entry	ringcg,ring_vram
ddev_01_end:

ddev_02:	ddev_header
	ddev_entry	hashicg,hashi_vram
	ddev_entry	friendcg,$3CF
	ddev_entry	kacg,$3E7
	ddev_entry	tagamecg,$431
	ddev_entry	aricg,$45F
	ddev_entry	exit2cg,exit2_vram
	ddev_entry	choucg,$4DC
ddev_02_end:

ddev_04:	ddev_header
	ddev_entry	kacg,$3E7
	ddev_entry	tagamecg,$431
ddev_04_end:

ddev_05:	ddev_header
	ddev_entry	hashicg,hashi_vram
	ddev_entry	kamemusicg,$3E7
	ddev_entry	aricg,$45F
	ddev_entry	exit2cg,exit2_vram
ddev_05_end:

ddev_06:	ddev_header
	ddev_entry	exitcg,$422
	ddev_entry	cardcg,$495
ddev_06_end:

ddev_07:	ddev_header
	ddev_entry	kamemusicg,$3E7
	ddev_entry	exitcg,$422
ddev_07_end:

ddev_08:	ddev_header
	ddev_entry	hashicg,hashi_vram
	ddev_entry	friendcg,$3CF
	ddev_entry	kacg,$3E7
	ddev_entry	tagamecg,$431
	ddev_entry	aricg,$45F
	ddev_entry	goalcg,goal_vram
ddev_08_end:

ddev_09:	ddev_header
	ddev_entry	goalcg,goal_vram
ddev_09_end:

ddev_0A:	ddev_header
	ddev_entry	hashicg,hashi_vram
	ddev_entry	iwacg,iwa_vram
	ddev_entry	togecg,toge_vram
	ddev_entry	polecg,$342
	ddev_entry	futacg,futa_vram
	ddev_entry	blockcg,block_vram
	ddev_entry	daikcg,dai_k_vram
	ddev_entry	komacg,koma_vram
	ddev_entry	spring45cg,spring45_vram
	ddev_entry	friendcg,$3CF
	ddev_entry	kacg,$3E7
	ddev_entry	tagamecg,$431
	ddev_entry	aricg,$45F
	ddev_entry	exit2cg,exit2_vram
	ddev_entry	choucg,$4DC
ddev_0A_end:

ddev_0B:	ddev_header
	ddev_entry	hashicg,hashi_vram
	ddev_entry	iwacg,iwa_vram
	ddev_entry	togecg,toge_vram
	ddev_entry	polecg,$342
	ddev_entry	futacg,futa_vram
	ddev_entry	blockcg,block_vram
	ddev_entry	daikcg,dai_k_vram
	ddev_entry	komacg,koma_vram
	ddev_entry	spring45cg,spring45_vram
	ddev_entry	friendcg,$3CF
	ddev_entry	kamemusicg,$3E7
	ddev_entry	aricg,$45F
	ddev_entry	exit2cg,exit2_vram
	ddev_entry	choucg,$4DC
ddev_0B_end:

ddev_0C:	ddev_header
	ddev_entry	iwacg,iwa_vram
	ddev_entry	togecg,toge_vram
	ddev_entry	polecg,$342
	ddev_entry	futacg,futa_vram
	ddev_entry	blockcg,block_vram
	ddev_entry	daikcg,dai_k_vram
	ddev_entry	komacg,koma_vram
	ddev_entry	spring45cg,spring45_vram
	ddev_entry	friendcg,$3CF
	ddev_entry	kamemusicg,$3E7
	ddev_entry	exitcg,$422
	ddev_entry	cardcg,$495
	ddev_entry	choucg,$4DC
ddev_0C_end:

ddev_0E:	ddev_header
	ddev_entry	hashicg,hashi_vram
	ddev_entry	iwacg,iwa_vram
	ddev_entry	togecg,toge_vram
	ddev_entry	polecg,$342
	ddev_entry	futacg,futa_vram
	ddev_entry	blockcg,block_vram
	ddev_entry	daikcg,dai_k_vram
	ddev_entry	komacg,koma_vram
	ddev_entry	spring45cg,spring45_vram
	ddev_entry	friendcg,$3CF
	ddev_entry	kacg,$3E7
	ddev_entry	tagamecg,$431
	ddev_entry	aricg,$45F
	ddev_entry	choucg,$4DC
ddev_0E_end:

ddev_0F:	ddev_header
	ddev_entry	hashicg,hashi_vram
	ddev_entry	iwacg,iwa_vram
	ddev_entry	togecg,toge_vram
	ddev_entry	polecg,$342
	ddev_entry	futacg,futa_vram
	ddev_entry	blockcg,block_vram
	ddev_entry	daikcg,dai_k_vram
	ddev_entry	komacg,koma_vram
	ddev_entry	spring45cg,spring45_vram
	ddev_entry	kacg,$3E7
	ddev_entry	tagamecg,$431
	ddev_entry	aricg,$45F
	ddev_entry	choucg,$4DC
	ddev_entry	goalcg,goal_vram
ddev_0F_end:

; unused
	ddev_entry	spring45cg,$33F
	ddev_entry	komacg,$36D
	ddev_entry	futacg,$375
	ddev_entry	blockcg,$381
	ddev_entry	daikcg,$393
	ddev_entry	iwacg,$3A2
	ddev_entry	friendcg,$3B6
	ddev_entry	aricg,$3CE
	ddev_entry	kacg,$3E4
	ddev_entry	choucg,$42E
	ddev_entry	kamemusicg,$462

ddev_unused_0:	ddev_header
	ddev_entry	togecg,$31E
	ddev_entry	polecg,$32A
	ddev_entry	spring45cg,$33F
	ddev_entry	komacg,$36D
	ddev_entry	futacg,$375
	ddev_entry	blockcg,$381
	ddev_entry	daikcg,$393
	ddev_entry	iwacg,$3A2
	ddev_entry	friendcg,$3B6
	ddev_entry	aricg,$3CE
	ddev_entry	kacg,$3E4
	ddev_entry	exitcg,$469
ddev_unused_0_end:

ddev_unused_1:	ddev_header
	ddev_entry	togecg,$31E
	ddev_entry	polecg,$32A
	ddev_entry	spring45cg,$33F
	ddev_entry	komacg,$36D
	ddev_entry	futacg,$375
	ddev_entry	blockcg,$381
	ddev_entry	daikcg,$393
	ddev_entry	iwacg,$3A2
	ddev_entry	friendcg,$3B6
	ddev_entry	aricg,$3CE
	ddev_entry	kacg,$3E4
	ddev_entry	choucg,$42E
	ddev_entry	kamemusicg,$462
ddev_unused_1_end:

ddev_unused_2:	ddev_header
	ddev_entry	togecg,$31E
	ddev_entry	polecg,$32A
	ddev_entry	spring45cg,$33F
	ddev_entry	komacg,$36D
	ddev_entry	futacg,$375
	ddev_entry	blockcg,$381
	ddev_entry	daikcg,$393
	ddev_entry	iwacg,$3A2
	ddev_entry	aricg,$3CE
	ddev_entry	kacg,$3E4
	ddev_entry	choucg,$42E
	ddev_entry	kamemusicg,$462
ddev_unused_2_end:

	include	"Leftovers/R11A (Act 1).asm"