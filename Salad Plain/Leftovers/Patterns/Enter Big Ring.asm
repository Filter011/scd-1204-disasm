ebigringpat_tbl:
	dc.w	ebigringpatsp0-ebigringpat_tbl
	dc.w	ebigringpatsp1-ebigringpat_tbl
	dc.w	ebigringpatsp2-ebigringpat_tbl
	dc.w	ebigringpatsp3-ebigringpat_tbl
	dc.w	ebigringpatsp4-ebigringpat_tbl
	dc.w	ebigringpatsp5-ebigringpat_tbl
	dc.w	ebigringpatsp6-ebigringpat_tbl
	dc.w	ebigringpatsp7-ebigringpat_tbl
ebigringpatsp0:
	dc.b	2
	dc.b	$E0,$F,0,0,0
	dc.b	0,$F,$10,0,0
ebigringpatsp1:
	dc.b	4
	dc.b	$E0,$F,0,$10,$F0
	dc.b	$E0,7,0,$20,$10
	dc.b	0,$F,$10,$10,$F0
	dc.b	0,7,$10,$20,$10
ebigringpatsp2:
	dc.b	4
	dc.b	$E0,$F,0,$28,$E8
	dc.b	$E0,$B,0,$38,8
	dc.b	0,$F,$10,$28,$E8
	dc.b	0,$B,$10,$38,8
ebigringpatsp3:
	dc.b	4
	dc.b	$E0,$F,8,$34,$E0
	dc.b	$E0,$F,0,$34,0
	dc.b	0,$F,$18,$34,$E0
	dc.b	0,$F,$10,$34,0
ebigringpatsp4:
	dc.b	4
	dc.b	$E0,$B,8,$38,$E0
	dc.b	$E0,$F,8,$28,-8
	dc.b	0,$B,$18,$38,$E0
	dc.b	0,$F,$18,$28,-8
ebigringpatsp5:
	dc.b	4
	dc.b	$E0,7,8,$20,$E0
	dc.b	$E0,$F,8,$10,$F0
	dc.b	0,7,$18,$20,$E0
	dc.b	0,$F,$18,$10,$F0
ebigringpatsp6:
	dc.b	2
	dc.b	$E0,$F,8,0,$E0
	dc.b	0,$F,$18,0,$E0
ebigringpatsp7:
	dc.b	4
	dc.b	$E0,$F,0,$44,$E0
	dc.b	$E0,$F,8,$44,0
	dc.b	0,$F,$10,$44,$E0
	dc.b	0,$F,$18,$44,0