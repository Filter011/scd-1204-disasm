	phase	$FF0000
	ds.b	$580
ta_flag:		ds.b	1
	dephase

	phase	$FFFF8000
	ds.b	$4000
bitdevwk:		ds.b	$200
	ds.b	$3700
colorwk:		ds.b	$80
colorwk_end:
colorwk2:		ds.b	$80
colorwk2_end:
fade_flag:		ds.b	1
	ds.b	$307
intmd:			ds.l	1
	dephase
	!org 0