; ==========================================================================
; Squish'em - ROM de 16 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_8F4C:	equ 0x08f4c

; ----------------------------------------------------------------------
; DATOS cabecera: "AB" y la direccion de INIT, 9EC2h
;   0x8000..0x8004  (4 bytes)
DATA_cabecera:
	defb 041h,042h,0c2h,09eh	; 8000

; ======================================================================
; CODIGO 0x8004..0x83f2  (1006 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ARRIBA DEL TODO =====
; ----------------------------------------------------------------------
ha_llegado:		; Ha cogido el maletin: suena la musica y baja en paracaidas
	call espera_un_cuadro		;8004   ; a la interrupcion
	call musica_de_una_voz		;8007   ; la de empezar, o la de llegar
	call toca_los_sonidos		;800a   ; los que se hayan pedido
	ld a,(0c181h)		;800d   ; lo que queda de la musica de llegar o de empezar
	or a			;8010   ; ¿suena la musica?
	jr nz,ha_llegado		;8011   ; hasta que acabe la musica
	call silencio		;8013   ; Los tres sonidos a cero
	call toca_los_sonidos		;8016   ; los que se hayan pedido
	call espera_un_cuadro		;8019   ; a la interrupcion
	call quita_los_bichos		;801c   ; ningun bicho
	call coloca_los_bichos		;801f   ; y que no se vean
	call manda_los_sprites		;8022   ; los 23
	ld bc,00306h		;8025   ; los dibujos del paracaidas
	call 00047h		;8028   ; BIOS WRTVDP - Writes data in the VDP-register
	ld hl,0c160h		;802b   ; la linea del ladrillo que cae; E0h, no hay
	ld (hl),0e0h		;802e   ; ningun ladrillo
	inc hl			;8030
	ld (hl),0ffh		;8031
	xor a			;8033
	ld (0c1d7h),a		;8034   ; que gesto hace si esta quieto
	ld a,008h		;8037   ; de pie
	ld (0c197h),a		;8039   ; que postura tiene
	ld a,004h		;803c   ; piernas encogidas
	ld (0c193h),a		;803e   ; las piernas: 0, abajo; 4, encogidas
	ld hl,08df4h		;8041   ; el maletin y el paracaidas
	ld de,0c14ah		;8044   ; los sprites de los seis bichos, o del paracaidas
	call pon_los_seis		;8047   ; Uno de cada cuatro bytes
	ld hl,08dfeh		;804a   ; sus colores
	ld de,0c14bh		;804d   ; los sprites de los seis bichos, o del paracaidas
	call pon_los_seis		;8050   ; Uno de cada cuatro bytes
	ld hl,0c194h		;8053   ; la linea del escalador
	ld a,(hl)			;8056   ; la linea del escalador
	sub 010h		;8057   ; 16 puntos mas arriba
	ld (hl),a			;8059   ; la linea del escalador
	ld b,003h		;805a
	ld hl,0c1dbh		;805c   ; para montar algo
	ld a,(0c195h)		;805f   ; la columna del escalador
	sub 008h		;8062   ; medio paracaidas a cada lado
	ld c,a			;8064
	add a,010h		;8065
	ld d,a			;8067
otra_pareja:
	ld (hl),c			;8068   ; para montar algo
	inc hl			;8069
	ld (hl),d			;806a
	inc hl			;806b
	djnz otra_pareja		;806c
	ld hl,0c1dbh		;806e   ; para montar algo
	ld de,0c149h		;8071   ; los sprites de los seis bichos, o del paracaidas
	call pon_los_seis		;8074   ; Uno de cada cuatro bytes
	ld a,(0c194h)		;8077   ; la linea del escalador
	sub 020h		;807a   ; y 32 por encima de el
	ld (0c1dah),a		;807c   ; la linea del paracaidas
	call coloca_el_paracaidas		;807f   ; Seis sprites
	call pon_la_postura		;8082   ; sus cuatro dibujos
sube_un_poco:		; Salta del tejado
	call espera_un_cuadro		;8085   ; a la interrupcion
	call manda_los_sprites		;8088   ; los 23
	call un_punto_hacia_arriba		;808b
	call coloca_al_escalador		;808e   ; Cuatro sprites, uno por color
	call coloca_el_paracaidas		;8091   ; Seis sprites
	call pon_la_postura		;8094   ; sus cuatro dibujos
	call toca_los_sonidos		;8097   ; los que se hayan pedido
	jp sube_un_poco		;809a   ; Salta del tejado
baja_en_paracaidas:
	call espera_un_cuadro		;809d   ; a la interrupcion
	call manda_los_sprites		;80a0   ; los 23
	call un_punto_hacia_abajo		;80a3
	call coloca_al_escalador		;80a6   ; Cuatro sprites, uno por color
	call pon_la_postura		;80a9   ; sus cuatro dibujos
	call coloca_el_paracaidas		;80ac   ; Seis sprites
	call toca_los_sonidos		;80af   ; los que se hayan pedido
	jp baja_en_paracaidas		;80b2
coloca_el_paracaidas:		; Seis sprites
	ld a,(0c1dah)		;80b5   ; la linea del paracaidas
	ld ix,0c148h		;80b8   ; los sprites de los seis bichos, o del paracaidas
	ld (ix+000h),a		;80bc
	ld (ix+004h),a		;80bf
	inc a			;80c2   ; los de abajo, una linea mas
	ld (ix+010h),a		;80c3
	ld (ix+014h),a		;80c6
	add a,00fh		;80c9
	ld (ix+008h),a		;80cb
	ld (ix+00ch),a		;80ce
	ret			;80d1
espera_un_cuadro:
	ld hl,0c102h		;80d2   ; cuadros que han pasado
espera:
	ld a,(hl)			;80d5   ; cuadros que han pasado
	or a			;80d6
	jr z,espera		;80d7
	ld (hl),000h		;80d9   ; cuadros que han pasado
	ret			;80db
pon_los_seis:		; Uno de cada cuatro bytes
	ld b,006h		;80dc
otro_de_los_seis:
	ld a,(hl)			;80de   ; un dato
	ld (de),a			;80df   ; en el mismo sitio de cada sprite
	inc hl			;80e0
	inc de			;80e1
	inc de			;80e2
	inc de			;80e3
	inc de			;80e4
	djnz otro_de_los_seis		;80e5
	ret			;80e7
un_punto_hacia_abajo:
	ld hl,0c194h		;80e8   ; la linea del escalador
	ld a,(hl)			;80eb   ; la linea del escalador
	cp 0b7h		;80ec   ; en el suelo?
	jr nc,mira_si_ha_caido_la_tela		;80ee
	inc (hl)			;80f0   ; la linea del escalador
	ld a,(hl)			;80f1   ; la linea del escalador
	cp 05fh		;80f2   ; al principio, mas deprisa
	jr nc,mira_si_se_abre		;80f4
	push af			;80f6
	inc (hl)			;80f7
	ld hl,0c1dah		;80f8   ; la linea del paracaidas
	inc (hl)			;80fb   ; la linea del paracaidas
	pop af			;80fc
mira_si_se_abre:
	jr nz,mira_si_ha_caido_la_tela		;80fd
	ld hl,08dfah		;80ff   ; ya se ve
	ld de,0c14bh		;8102   ; los sprites de los seis bichos, o del paracaidas
	call pon_los_seis		;8105   ; Uno de cada cuatro bytes
	ld a,(0c171h)		;8108   ; el azar
	and 00fh		;810b   ; de un color al azar
	ld c,a			;810d
	ld b,000h		;810e
	ld hl,091c5h		;8110   ; colores de los bichos
	add hl,bc			;8113
	ld a,(hl)			;8114
	ld ix,0c158h		;8115   ; los sprites de los seis bichos, o del paracaidas
	ld (ix+003h),a		;8119
	ld (ix+007h),a		;811c
	ld hl,0c17ch		;811f   ; su volumen
	ld (hl),007h		;8122   ; un ruidito
	xor a			;8124   ; estira las piernas
	ld (0c193h),a		;8125   ; las piernas: 0, abajo; 4, encogidas
	inc a			;8128
	ld (0c197h),a		;8129   ; que postura tiene
mira_si_ha_caido_la_tela:
	ld hl,0c1dah		;812c   ; la linea del paracaidas
	ld a,(hl)			;812f   ; la linea del paracaidas
	cp 0b7h		;8130
	jr nz,sigue_bajando		;8132
	pop de			;8134
	call silencio		;8135   ; Los tres sonidos a cero
	call toca_los_sonidos		;8138   ; los que se hayan pedido
	call quita_los_bichos		;813b   ; los seis
	ld bc,00604h		;813e   ; las letras, en su sitio
	call 00047h		;8141   ; BIOS WRTVDP - Writes data in the VDP-register
	xor a			;8144
	ld (0c189h),a		;8145   ; 80h, ya esta puesto lo que cae
	ld (0c185h),a		;8148   ; en que piso del grupo va
	ld a,005h		;814b   ; el edificio siguiente, desde el piso 5
	ld (0c187h),a		;814d   ; el piso que asoma por arriba
	ld hl,0c186h		;8150   ; el nivel, de 0 a 15
	ld a,(hl)			;8153   ; el nivel, de 0 a 15
	cp 00fh		;8154   ; el ultimo nivel es el 15
	jr nc,espera_medio_segundo		;8156
	inc (hl)			;8158   ; el nivel, de 0 a 15
espera_medio_segundo:
	ld de,00000h		;8159
gasta_tiempo:
	dec de			;815c
	ld a,e			;815d
	or d			;815e
	jr nz,gasta_tiempo		;815f
	jp empieza_otra_vida		;8161
sigue_bajando:
	inc (hl)			;8164
	ld a,(hl)			;8165
	ld hl,0c177h		;8166   ; el tono de la voz A, entre dieciseis
	add a,038h		;8169
	cpl			;816b   ; cuanto mas abajo, mas grave
	srl a		;816c   ; entre 4
	srl a		;816e
	ld (hl),a			;8170   ; el tono de la voz A, entre dieciseis
	inc hl			;8171
	ld (hl),0b0h		;8172
	ret			;8174
un_punto_hacia_arriba:
	ld hl,0c194h		;8175   ; la linea del escalador
	ld a,(hl)			;8178   ; la linea del escalador
	cp 058h		;8179   ; ya ha saltado bastante
	jr nz,sigue_subiendo		;817b
	pop de			;817d   ; no vuelve: a bajar
	jp baja_en_paracaidas		;817e
sigue_subiendo:
	dec (hl)			;8181
	ld hl,0c1dah		;8182   ; la linea del paracaidas
	dec (hl)			;8185   ; la linea del paracaidas
	ld a,(hl)			;8186   ; la linea del paracaidas
	srl a		;8187   ; entre 4
	srl a		;8189
	ld hl,0c177h		;818b   ; el tono de la voz A, entre dieciseis
	ld (hl),a			;818e   ; el tono de la voz A, entre dieciseis
	inc hl			;818f
	ld (hl),0b0h		;8190
	ret			;8192

; ----------------------------------------------------------------------
; ===== PREPARATIVOS =====
; ----------------------------------------------------------------------
copia_a_la_VRAM:		; De HL a DE, BC bytes, sin usar la BIOS
	push hl			;8193
	push de			;8194
	pop hl			;8195
	push bc			;8196
	ld de,04000h		;8197   ; el bit de escribir
	add hl,de			;819a
	ld a,(0c100h)		;819b   ; el puerto de ordenes del chip de video
	ld c,a			;819e
	ld a,l			;819f
	out (c),a		;81a0   ; parte baja
	ld a,h			;81a2
	out (c),a		;81a3   ; y alta
	pop de			;81a5
	pop hl			;81a6
	ld a,(0c101h)		;81a7   ; el puerto de datos del chip de video
	ld c,a			;81aa
	ld b,e			;81ab
otro_byte:
	outi		;81ac   ; de la memoria a la pantalla
	nop			;81ae   ; le da tiempo al chip
	jr nz,otro_byte		;81af
	dec d			;81b1
	jp m,ya_esta_copiado		;81b2
	jr nz,otro_byte		;81b5
ya_esta_copiado:
	ret			;81b7
prepara_todo:
	di			;81b8
	ld a,0c3h		;81b9   ; un JP en el gancho
	ld (0fd9fh),a		;81bb   ; el gancho de la interrupcion
	ld hl,09fceh		;81be   ; la interrupcion
	ld (0fda0h),hl		;81c1
	xor a			;81c4
	ld (0f3dbh),a		;81c5
	ld bc,08001h		;81c8   ; pantalla apagada
	call 00047h		;81cb   ; BIOS WRTVDP - Writes data in the VDP-register
	call 0003bh		;81ce   ; BIOS INITIO - Initialises the device | letras de 32 por linea
	call 00072h		;81d1   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels)
	ld a,007h		;81d4
	call 00096h		;81d6   ; BIOS RDPSG - Reads value from PSG-register
	and 0f8h		;81d9
	or 038h		;81db   ; solo tonos
	ld e,a			;81dd
	ld a,007h		;81de   ; que voces suenan, y cual lleva ruido
	call 00093h		;81e0   ; BIOS WRTPSG - Writes data to PSG-register
	ld hl,0c000h		;81e3   ; el mapa, 72 por 78
	ld de,0c001h		;81e6
	ld bc,00400h		;81e9
	ld (hl),000h		;81ec
	ldir		;81ee   ; 1024 bytes
	ld a,008h		;81f0   ; los tres volumenes
calla_otra_voz:
	ld e,000h		;81f2
	call 00093h		;81f4   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;81f7
	cp 00bh		;81f8
	jr c,calla_otra_voz		;81fa
	call registros_del_video		;81fc
	ld hl,00000h		;81ff
	ld bc,04000h		;8202
	xor a			;8205
	call 00056h		;8206   ; BIOS FILVRM - Fills VRAM with value
	ld a,008h		;8209   ; para mover los bichos
	ld (0c188h),a		;820b   ; lo que falta para mover los bichos
	ld a,r		;820e   ; el azar empieza donde le pille
	or 001h		;8210
	ld (0c171h),a		;8212   ; el azar
	ld a,005h		;8215   ; empieza por el piso 5
	ld (0c187h),a		;8217   ; el piso que asoma por arriba
	ld a,003h		;821a   ; tres vidas
	ld (0c17eh),a		;821c   ; las vidas
	ld ix,00006h		;821f   ; que puertos usa el chip de video de este ordenador
	ld a,(ix+000h)		;8223
	ld c,(ix+001h)		;8226
	cp c			;8229
	jr nz,apunta_los_puertos		;822a
	inc c			;822c   ; el de las ordenes es el siguiente
apunta_los_puertos:
	ld (0c101h),a		;822d   ; el puerto de datos del chip de video
	ld a,c			;8230
	ld (0c100h),a		;8231   ; el puerto de ordenes del chip de video
	call empieza_el_edificio		;8234   ; Sin bichos, y el escalador en medio
	call sprites_de_serie		;8237
	call colores_de_serie		;823a
	call prepara_los_ocho_juegos		;823d
	call carga_los_dibujos_de_los_sprites		;8240   ; En tres tablas: una postura, la otra y la del paracaidas
	call pinta_la_pantalla_vacia		;8243
	xor a			;8246
	ld (0c18eh),a		;8247   ; lo que ha subido del piso, de 0 a 31 puntos
	ld (0c18bh),a		;824a   ; que trozos del edificio estan ya pintados
	cpl			;824d   ; empieza en la demostracion
	ld (0c17fh),a		;824e   ; cero, jugando; 1, la demostracion; FFh y bajando, se acabo
	call pinta_lo_que_asoma		;8251   ; Una fila nueva cada ocho puntos
	call sube_el_edificio		;8254   ; Cambia de juego de letras: cada uno esta dibujado un punto mas abajo
	call manda_los_colores		;8257   ; pueden haber cambiado
	ld hl,0c102h		;825a   ; cuadros que han pasado
	ld (hl),000h		;825d   ; cuadros que han pasado
	ld bc,0e201h		;825f   ; pantalla encendida
	call 00047h		;8262   ; BIOS WRTVDP - Writes data in the VDP-register
	jp vuelta		;8265
por_dieciseis:
	ld b,004h		;8268
	ld e,a			;826a
	ld d,000h		;826b
otra_vez_por_dos:
	sla e		;826d
	rl d		;826f
	djnz otra_vez_por_dos		;8271
	ret			;8273
empieza_el_edificio:		; Sin bichos, y el escalador en medio
	ld b,006h		;8274   ; seis pisos
	ld hl,0c1c4h		;8276   ; por donde se puede trepar en cada piso
otro_piso:
	ld (hl),01fh		;8279   ; las cinco vigas enteras
	inc hl			;827b
	djnz otro_piso		;827c
	call silencio		;827e   ; Los tres sonidos a cero
	call quita_los_bichos		;8281   ; los seis
	ld a,0e0h		;8284   ; ningun ladrillo
	ld (0c160h),a		;8286   ; la linea del ladrillo que cae; E0h, no hay
	ld a,0ffh		;8289
	ld (0c161h),a		;828b   ; su columna
	ld a,06eh		;828e   ; linea 110
	ld (0c194h),a		;8290   ; la linea del escalador
	ld a,07ch		;8293   ; en medio
	ld (0c195h),a		;8295   ; la columna del escalador
	ld a,008h		;8298   ; de pie
	ld (0c197h),a		;829a   ; que postura tiene
	ld hl,0c187h		;829d   ; el piso que asoma por arriba
	ld a,(hl)			;82a0   ; el piso que asoma por arriba
	cp 035h		;82a1   ; por encima del tejado no se empieza
	ret c			;82a3
	ld a,034h		;82a4
	ld (hl),a			;82a6   ; el piso que asoma por arriba
	ret			;82a7
silencio:		; Los tres sonidos a cero
	ld hl,00000h		;82a8
	ld (0c177h),hl		;82ab   ; el tono de la voz A, entre dieciseis
	ld (0c179h),hl		;82ae   ; el tono de la voz B, entre dieciseis
	ld (0c17bh),hl		;82b1   ; el periodo del ruido
	ret			;82b4
mira_la_pausa:		; ESC
	ld a,(0c1d4h)		;82b5   ; 80h, en pausa
	or a			;82b8   ; en pausa?
	jr z,no_estaba_en_pausa		;82b9
	ld hl,0c1d5h		;82bb   ; 80h, ya ha soltado la pausa
	ld a,(hl)			;82be   ; 80h, ya ha soltado la pausa
	or a			;82bf
	jr z,sigue_en_pausa		;82c0
	ld a,(0c166h)		;82c2   ; los mandos: la tecla y el boton
	and 00fh		;82c5
	cp 000h		;82c7   ; ESC?
	jr z,no_hagas_nada		;82c9
	res 7,(hl)		;82cb   ; ya la ha soltado
	jr no_hagas_nada		;82cd
sigue_en_pausa:
	ld a,(0c166h)		;82cf   ; los mandos: la tecla y el boton
	and 00fh		;82d2
	cp 000h		;82d4
	jr nz,no_hagas_nada		;82d6   ; no la pulsa
	xor a			;82d8
	ld (0c1d4h),a		;82d9   ; 80h, en pausa
	ld (0c1cbh),a		;82dc   ; cuadros sin hacer nada, entre 256; negativo, pantalla apagada
	set 7,(hl)		;82df
	ld bc,0e201h		;82e1   ; pantalla encendida
	call 00047h		;82e4   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;82e7
no_hagas_nada:
	pop de			;82e8   ; no vuelve al juego
	jp fin_de_la_vuelta		;82e9   ; y acaba la vuelta
no_estaba_en_pausa:
	ld hl,0c1d5h		;82ec   ; 80h, ya ha soltado la pausa
	ld a,(hl)			;82ef   ; 80h, ya ha soltado la pausa
	or a			;82f0
	jr z,acaba_de_pulsarla		;82f1
	ld a,(0c166h)		;82f3   ; los mandos: la tecla y el boton
	and 00fh		;82f6
	cp 000h		;82f8
	ret z			;82fa
	res 7,(hl)		;82fb
	ret			;82fd
acaba_de_pulsarla:
	ld a,(0c166h)		;82fe   ; los mandos: la tecla y el boton
	and 00fh		;8301
	cp 000h		;8303
	ret nz			;8305
	set 7,(hl)		;8306
	ld hl,0c1d4h		;8308   ; 80h, en pausa
	set 7,(hl)		;830b   ; 80h, en pausa
	ret			;830d

; ----------------------------------------------------------------------
; ===== LA DEMOSTRACION Y EL FINAL =====
; ----------------------------------------------------------------------
no_se_esta_jugando:
	cp 001h		;830e
	jr z,mueve_la_demostracion		;8310
	dec (hl)			;8312
	ld a,001h		;8313   ; el muro numero 1
	cp (hl)			;8315
	jp nz,fin_de_la_vuelta		;8316
	ld hl,0c180h		;8319   ; lo que queda de la musiquilla de una vida o del final
	ld de,0c181h		;831c   ; lo que queda de la musica de llegar o de empezar
	ld bc,00073h		;831f
	ld (hl),000h		;8322   ; todo a cero
	ldir		;8324   ; 115 bytes
	ld hl,0c17eh		;8326   ; las vidas
	ld (hl),003h		;8329   ; las vidas
	ld a,(0c171h)		;832b   ; el azar
	and 00fh		;832e   ; un nivel al azar
	ld (0c186h),a		;8330   ; el nivel, de 0 a 15
	ld a,005h		;8333   ; el muro numero 5
	ld (0c187h),a		;8335   ; el piso que asoma por arriba
	ld a,008h		;8338   ; el muro numero 8
	ld (0c188h),a		;833a   ; lo que falta para mover los bichos
	call empieza_el_edificio		;833d   ; Sin bichos, y el escalador en medio
	ld bc,0e201h		;8340   ; pantalla encendida
	call 00047h		;8343   ; BIOS WRTVDP - Writes data in the VDP-register
	call silencio		;8346   ; Los tres sonidos a cero
	jp fin_de_la_vuelta		;8349   ; y acaba la vuelta
mueve_la_demostracion:
	ld hl,0c165h		;834c   ; los mandos: direcciones y boton
	ld (hl),0feh		;834f   ; siempre hacia arriba
	push hl			;8351
	ld a,(0c173h)		;8352   ; cuenta cuadros
	and 03fh		;8355   ; cada 64 cuadros, otra cosa
	jr nz,sin_boton_ni_teclas		;8357
	ld a,(0c171h)		;8359   ; el azar
	ld (hl),a			;835c
	and 00fh		;835d
	ld c,a			;835f
	ld b,000h		;8360
	ld ix,091c5h		;8362   ; colores de los bichos
	add ix,bc		;8366
	ld a,(ix+000h)		;8368
	push af			;836b
	add a,002h		;836c   ; el fondo, dos mas que la letra
	rlca			;836e   ; los bits altos, abajo
	rlca			;836f
	rlca			;8370
	rlca			;8371
	and 0f0h		;8372
	ld c,a			;8374
	pop af			;8375
	or c			;8376
	ld hl,00c00h		;8377   ; los colores, desde el caracter 00h
	ld bc,00004h		;837a
	call 00056h		;837d   ; BIOS FILVRM - Fills VRAM with value
sin_boton_ni_teclas:
	pop hl			;8380
	inc hl			;8381
	ld a,0f0h		;8382   ; el muro numero 240
	or (hl)			;8384
	ld (hl),a			;8385
	call que_le_pasa_al_escalador		;8386   ; choques y movimientos
	call mueve_los_bichos		;8389   ; los seis
	call mueve_lo_que_cae		;838c   ; por la direccion de C174
	call silencio		;838f   ; Los tres sonidos a cero
	jp fin_de_la_vuelta		;8392   ; y acaba la vuelta

; ----------------------------------------------------------------------
; ===== EL EDIFICIO SUBE =====
; ----------------------------------------------------------------------
pinta_lo_que_asoma:		; Una fila nueva cada ocho puntos
	ld hl,0c18bh		;8395   ; que trozos del edificio estan ya pintados
	bit 0,(hl)		;8398   ; que trozos del edificio estan ya pintados
	jr nz,a_los_ocho_puntos		;839a
	set 0,(hl)		;839c   ; que trozos del edificio estan ya pintados
	ld a,005h		;839e   ; la fila entera
	ld (0c18ch),a		;83a0   ; que fila del edificio se pinta
	ld a,004h		;83a3   ; el muro numero 4
	ld (0c18dh),a		;83a5   ; que raya de la fila
	ld a,(0c187h)		;83a8   ; el piso que asoma por arriba
	dec a			;83ab
	ld (0c18fh),a		;83ac   ; para apuntar
	jr $+128		;83af
a_los_ocho_puntos:
	ld a,(0c18eh)		;83b1   ; lo que ha subido del piso, de 0 a 31 puntos
	cp 008h		;83b4
	jr nz,a_los_dieciseis		;83b6
	bit 1,(hl)		;83b8
	ret nz			;83ba
	set 1,(hl)		;83bb
	ld a,006h		;83bd   ; el muro numero 6
	ld (0c18ch),a		;83bf   ; que fila del edificio se pinta
	ld a,001h		;83c2   ; el muro numero 1
	ld (0c18dh),a		;83c4   ; que raya de la fila
	jr $+98		;83c7
a_los_dieciseis:
	cp 010h		;83c9
	jr nz,a_los_veinticuatro		;83cb
	bit 2,(hl)		;83cd
	ret nz			;83cf
	set 2,(hl)		;83d0
	ld a,006h		;83d2   ; el muro numero 6
	ld (0c18ch),a		;83d4   ; que fila del edificio se pinta
	ld a,002h		;83d7   ; el muro numero 2
	ld (0c18dh),a		;83d9   ; que raya de la fila
	jr $+77		;83dc
a_los_veinticuatro:
	cp 018h		;83de
	ret nz			;83e0
	bit 3,(hl)		;83e1
	ret nz			;83e3
	set 3,(hl)		;83e4
	ld a,006h		;83e6   ; el muro numero 6
	ld (0c18ch),a		;83e8   ; que fila del edificio se pinta
	ld a,003h		;83eb   ; el muro numero 3
	ld (0c18dh),a		;83ed   ; que raya de la fila
	jr $+57		;83f0

; ----------------------------------------------------------------------
; DATOS fila_del_edificio_normal: Cuatro rayas de cinco caracteres
;   0x83f2..0x8406  (20 bytes)
DATA_fila_del_edificio_normal:
	defb 03eh,038h,03bh,036h,033h,03dh,03dh,03ah,035h,032h,03dh,03dh,03ah,035h,032h,03fh	; 83f2  >8;63==:52==:52?
	defb 03ch,039h,034h,031h	; 8402

; ----------------------------------------------------------------------
; DATOS fila_del_tejado
;   0x8406..0x8415  (15 bytes)
DATA_fila_del_tejado:
	defb 03eh,038h,038h,036h,033h,042h,042h,042h,02bh,029h,041h,041h,041h,041h,041h	; 8406  >8863BBB+)AAAAA

; ----------------------------------------------------------------------
; DATOS fila_por_encima_del_tejado
;   0x8415..0x8429  (20 bytes)
DATA_fila_por_encima_del_tejado:
	defb 03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh	; 8415  ================
	defb 03dh,03dh,03dh,03dh	; 8425

; ======================================================================
; CODIGO 0x8429..0x8809  (992 bytes)
; ======================================================================


apunta_el_piso:
	ld a,(0c187h)		;8429   ; el piso que asoma por arriba
	ld (0c18fh),a		;842c   ; para apuntar
pinta_filas:
	ld iy,0c1c3h		;842f   ; que vigas hay
	ld b,000h		;8433
	ld hl,0c18ch		;8435   ; que fila del edificio se pinta
	ld c,(hl)			;8438   ; que fila del edificio se pinta
	add iy,bc		;8439   ; la siguiente
	ld de,00464h		;843b   ; quinta linea de la pantalla
otra_fila:
	push de			;843e
	ld hl,0c18dh		;843f   ; que raya de la fila
	ld a,(hl)			;8442   ; que raya de la fila
	or a			;8443
	jr nz,que_clase_de_piso		;8444
	dec iy		;8446
	ld hl,0c18fh		;8448   ; para apuntar
	dec (hl)			;844b   ; para apuntar
	ld hl,0c18dh		;844c   ; que raya de la fila
	ld (hl),004h		;844f   ; cuatro rayas por piso
que_clase_de_piso:
	ld b,(hl)			;8451   ; que raya de la fila
	ld de,00005h		;8452   ; su ultimo byte: como va
	ld a,(0c18fh)		;8455   ; para apuntar
	cp 036h		;8458   ; el 54 es el tejado
	jr c,es_un_piso		;845a
	jr nz,es_el_tejado		;845c
	ld ix,08406h		;845e   ; fila del tejado
	jr otra_raya		;8462
es_el_tejado:
	ld ix,08415h		;8464   ; fila por encima del tejado
	jr otra_raya		;8468
es_un_piso:
	ld ix,083f2h		;846a   ; fila del edificio normal
	jr otra_raya		;846e
busca_la_raya:
	add ix,de		;8470   ; la siguiente
otra_raya:
	djnz busca_la_raya		;8472
	ld hl,0c1dbh		;8474   ; para montar algo
	ld d,(ix+000h)		;8477
	ld e,(ix+001h)		;847a
	ld a,(ix+004h)		;847d   ; la pared
	ld (hl),a			;8480   ; para montar algo
	ld a,(ix+003h)		;8481   ; su borde
	inc hl			;8484
	ld (hl),a			;8485
	inc hl			;8486
	ld (hl),d			;8487
	ld b,005h		;8488   ; cinco vigas
	ld c,(iy+000h)		;848a
otra_viga:
	inc hl			;848d
	ld (hl),d			;848e
	ld a,e			;848f
	srl c		;8490   ; hay viga?
	jr nc,pon_la_viga		;8492
	ld a,(ix+002h)		;8494   ; no: hueco
pon_la_viga:
	inc hl			;8497
	ld (hl),a			;8498
	inc hl			;8499
	ld (hl),d			;849a
	inc hl			;849b
	ld (hl),d			;849c
	djnz otra_viga		;849d
	ld a,(ix+004h)		;849f
	inc hl			;84a2
	ld (hl),a			;84a3
	ld a,(ix+003h)		;84a4
	inc hl			;84a7
	ld (hl),a			;84a8
	pop de			;84a9
	push de			;84aa
	ld bc,00019h		;84ab   ; 25 caracteres
	ld hl,0c1dbh		;84ae   ; para montar algo
	call copia_a_la_VRAM		;84b1   ; De HL a DE, BC bytes, sin usar la BIOS
	ld hl,0c18dh		;84b4   ; que raya de la fila
	dec (hl)			;84b7   ; que raya de la fila
	pop de			;84b8
	ld hl,00020h		;84b9   ; la linea de abajo
	add hl,de			;84bc
	push hl			;84bd
	pop de			;84be
	or a			;84bf
	ld bc,006e4h		;84c0   ; la ultima
	sbc hl,bc		;84c3
	jp nz,otra_fila		;84c5
	ret			;84c8
sube_el_edificio:		; Cambia de juego de letras: cada uno esta dibujado un punto mas abajo
	ld a,(0c18eh)		;84c9   ; lo que ha subido del piso, de 0 a 31 puntos
	and 007h		;84cc   ; ¿justo en una casilla?
	ld b,a			;84ce
	ld c,004h		;84cf   ; registro 4: donde estan los dibujos
	call 00047h		;84d1   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;84d4
prepara_los_ocho_juegos:
	ld de,00000h		;84d5
	ld (0c18fh),de		;84d8   ; para apuntar
	ld bc,00240h		;84dc
	ld hl,0c191h		;84df   ; para apuntar
	ld (hl),008h		;84e2   ; ocho
otro_juego:
	ld hl,09834h		;84e4   ; dibujos de los caracteres
	push hl			;84e7
	push bc			;84e8
	push de			;84e9
	call copia_a_la_VRAM		;84ea   ; De HL a DE, BC bytes, sin usar la BIOS
	pop hl			;84ed
	pop bc			;84ee
	add hl,bc			;84ef
	dec h			;84f0   ; 256 bytes menos
	pop de			;84f1
	ex de,hl			;84f2
	push bc			;84f3
	ld bc,00140h		;84f4
	add hl,bc			;84f7
	ld bc,00100h		;84f8
	call copia_a_la_VRAM		;84fb   ; De HL a DE, BC bytes, sin usar la BIOS
	pop bc			;84fe
	inc bc			;84ff   ; un byte mas: un punto mas abajo
	ld hl,0c190h		;8500   ; para apuntar
	ld a,008h		;8503   ; el siguiente, 2.048 mas alla
	add a,(hl)			;8505   ; para apuntar
	ld (hl),a			;8506   ; para apuntar
	ld de,(0c18fh)		;8507   ; para apuntar
	ld hl,0c191h		;850b   ; para apuntar
	dec (hl)			;850e   ; para apuntar
	jr nz,otro_juego		;850f
	ret			;8511
registros_del_video:
	ld bc,00000h		;8512   ; registro 0 del chip de video
	call 00047h		;8515   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00102h		;8518   ; la pantalla, en 0400
	call 00047h		;851b   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,03003h		;851e   ; los colores, en 0C00
	call 00047h		;8521   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00004h		;8524   ; los dibujos, en 0000
	call 00047h		;8527   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,02805h		;852a   ; los sprites, en 1400
	call 00047h		;852d   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00506h		;8530   ; y sus dibujos, en 2800
	call 00047h		;8533   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00007h		;8536   ; registro 7 del chip de video
	call 00047h		;8539   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,08001h		;853c   ; pantalla apagada
	call 00047h		;853f   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;8542
manda_los_colores:
	ld a,(0c17fh)		;8543   ; cero, jugando; 1, la demostracion; FFh y bajando, se acabo
	cp 001h		;8546
	jr z,solo_los_del_edificio		;8548   ; Con la partida acabada, el resto parpadea
	ld hl,0c167h		;854a   ; los colores del marcador y del edificio
	ld bc,00009h		;854d
	ld de,00c00h		;8550   ; los colores, desde el caracter 00h
	jr solo_los_del_edificio_p1		;8553
solo_los_del_edificio:		; Con la partida acabada, el resto parpadea
	ld hl,0c16bh		;8555   ; los colores del marcador y del edificio
	ld bc,00005h		;8558
	ld de,00c04h		;855b   ; los colores, desde el caracter 20h
solo_los_del_edificio_p1:
	jp copia_a_la_VRAM		;855e   ; De HL a DE, BC bytes, sin usar la BIOS
colores_de_serie:
	ld hl,0982bh		;8561   ; colores de los caracteres
	ld de,0c167h		;8564   ; los colores del marcador y del edificio
	ld bc,0000ah		;8567
	ldir		;856a   ; 10 bytes
	ret			;856c
rellena_la_linea:
	ld bc,0001bh		;856d
	jp 00056h		;8570   ; BIOS FILVRM - Fills VRAM with value
escribe_el_marcador:
	ld a,(0c17fh)		;8573   ; cero, jugando; 1, la demostracion; FFh y bajando, se acabo
	or a			;8576   ; ¿jugando?
	jr nz,vidas_y_nivel		;8577
	ld de,0c1dbh		;8579   ; para montar algo
	ld hl,0c182h		;857c   ; los puntos, en decimal: los dos primeros
	ld b,003h		;857f
	xor a			;8581
otras_dos_cifras:
	rld		;8582
	ld (de),a			;8584
	inc de			;8585
	rld		;8586
	ld (de),a			;8588
	inc de			;8589
	rld		;858a
	inc hl			;858c
	djnz otras_dos_cifras		;858d
	ld hl,0c1dbh		;858f   ; para montar algo
	ld de,00437h		;8592   ; en la pantalla: linea 1, columna 23
	ld bc,00006h		;8595
	call copia_a_la_VRAM		;8598   ; De HL a DE, BC bytes, sin usar la BIOS
vidas_y_nivel:
	ld de,006e9h		;859b
	ld hl,08dbah		;859e   ; cifras de vidas y nivel
	ld a,(0c17eh)		;85a1   ; las vidas
	or a			;85a4
	jp m,el_nivel		;85a5
	cp 00bh		;85a8   ; no caben mas
	jr nc,el_nivel		;85aa
	call escribe_dos_cifras		;85ac
el_nivel:
	ld de,006fbh		;85af
	ld hl,08dbbh		;85b2
	ld a,(0c186h)		;85b5   ; el nivel, de 0 a 15
escribe_dos_cifras:
	ld c,a			;85b8
	ld b,000h		;85b9
	add hl,bc			;85bb
	ld a,(hl)			;85bc
	ld hl,0c18fh		;85bd   ; para apuntar
	ld (hl),a			;85c0   ; para apuntar
	ld bc,0c1dbh		;85c1   ; para montar algo
	xor a			;85c4
	rld		;85c5
	ld (bc),a			;85c7
	inc bc			;85c8
	rld		;85c9
	ld (bc),a			;85cb
	ld hl,0c1dbh		;85cc   ; para montar algo
	ld bc,00002h		;85cf
	jp copia_a_la_VRAM		;85d2   ; De HL a DE, BC bytes, sin usar la BIOS
pinta_la_pantalla_vacia:
	ld hl,00400h		;85d5   ; en la pantalla: linea 0, columna 0
	ld bc,00300h		;85d8
	ld a,03dh		;85db
	call 00056h		;85dd   ; BIOS FILVRM - Fills VRAM with value
	ld hl,00403h		;85e0   ; en la pantalla: linea 0, columna 3
	ld a,010h		;85e3
	call rellena_la_linea		;85e5   ; 27 caracteres
	ld hl,00443h		;85e8   ; en la pantalla: linea 2, columna 3
	ld a,011h		;85eb
	call rellena_la_linea		;85ed   ; 27 caracteres
	ld hl,00423h		;85f0   ; en la pantalla: linea 1, columna 3
	ld a,00ah		;85f3
	call rellena_la_linea		;85f5   ; 27 caracteres
	ld hl,006e3h		;85f8   ; en la pantalla: linea 23, columna 3
	ld a,00ah		;85fb
	call rellena_la_linea		;85fd   ; 27 caracteres
	ld hl,09822h		;8600   ; letrero del titulo en el marcador
	ld de,00424h		;8603   ; en la pantalla: linea 1, columna 4
	ld bc,00009h		;8606
	call copia_a_la_VRAM		;8609   ; De HL a DE, BC bytes, sin usar la BIOS
	ld hl,08db5h		;860c   ; letrero de nivel
	ld de,006f5h		;860f   ; en la pantalla: linea 23, columna 21
	ld bc,00005h		;8612
	call copia_a_la_VRAM		;8615   ; De HL a DE, BC bytes, sin usar la BIOS
	ld hl,006e7h		;8618   ; en la pantalla: linea 23, columna 7
	ld bc,00001h		;861b
	ld a,013h		;861e
	call 00056h		;8620   ; BIOS FILVRM - Fills VRAM with value
	ld b,003h		;8623
	xor a			;8625
	ld hl,0c182h		;8626   ; los puntos, en decimal: los dos primeros
puntos_a_cero:
	ld (hl),a			;8629   ; los puntos, en decimal: los dos primeros
	inc hl			;862a
	djnz puntos_a_cero		;862b
	call escribe_el_marcador		;862d   ; puntos, vidas y nivel
	ret			;8630
cuenta_cuadros:
	ld hl,0c173h		;8631   ; cuenta cuadros
	inc (hl)			;8634   ; cuenta cuadros
	jr nz,mueve_las_piernas_de_todos		;8635   ; Cambia de tabla de dibujos: los sprites, de golpe, en su otra postura
	ld ix,0c1cbh		;8637   ; cuadros sin hacer nada, entre 256; negativo, pantalla apagada
	inc (ix+000h)		;863b
	jp p,mueve_las_piernas_de_todos		;863e   ; Cambia de tabla de dibujos: los sprites, de golpe, en su otra postura
	ld (ix+000h),0feh		;8641   ; lleva demasiado: se apaga
mueve_las_piernas_de_todos:		; Cambia de tabla de dibujos: los sprites, de golpe, en su otra postura
	ld a,(hl)			;8645
	and 008h		;8646
	rra			;8648   ; entre 8
	rra			;8649
	rra			;864a
	or 004h		;864b
	ld b,a			;864d
	ld c,006h		;864e   ; registro 6: los dibujos de los sprites
	jp 00047h		;8650   ; BIOS WRTVDP - Writes data in the VDP-register
sprites_de_serie:
	ld hl,091deh		;8653   ; sprites al empezar
	ld de,0c108h		;8656   ; los sprites
	ld bc,00040h		;8659
	ldir		;865c   ; 64 bytes
	ld a,0d0h		;865e
	ld (0c164h),a		;8660   ; D0h: detras no hay mas sprites
	ret			;8663
manda_los_sprites:
	ld hl,0c108h		;8664   ; los sprites
	ld de,01400h		;8667   ; donde mira los sprites el chip de video
	ld bc,0005dh		;866a
	jp copia_a_la_VRAM		;866d   ; De HL a DE, BC bytes, sin usar la BIOS
carga_los_dibujos_de_los_sprites:		; En tres tablas: una postura, la otra y la del paracaidas
	ld hl,09262h		;8670   ; dibujos de los sprites
	ld de,01a40h		;8673   ; el dibujo 72 de los sprites, en la tabla de 1800h
	ld bc,00440h		;8676
	call copia_a_la_VRAM		;8679   ; De HL a DE, BC bytes, sin usar la BIOS
	ld hl,08e04h		;867c   ; dibujos del paracaidas
	ld de,01d80h		;867f   ; el dibujo 176 de los sprites, en la tabla de 1800h
	ld bc,000c0h		;8682
	call copia_a_la_VRAM		;8685   ; De HL a DE, BC bytes, sin usar la BIOS
	ld hl,09262h		;8688   ; dibujos de los sprites
	ld de,02240h		;868b   ; el dibujo 72 de los sprites, en la tabla de 2000h
	ld bc,006c0h		;868e
	call copia_a_la_VRAM		;8691   ; De HL a DE, BC bytes, sin usar la BIOS
	ld hl,09262h		;8694   ; dibujos de los sprites
	ld de,02a40h		;8697   ; el dibujo 72 de los sprites, en la tabla de 2800h
	ld bc,00440h		;869a
	call copia_a_la_VRAM		;869d   ; De HL a DE, BC bytes, sin usar la BIOS
	ld hl,095a2h		;86a0
	ld de,02d80h		;86a3
	ld (0c18fh),de		;86a6   ; para apuntar
otro_sprite_y_su_espejo:
	push hl			;86aa
	ld de,00010h		;86ab
	add hl,de			;86ae
	ld ix,0c1dbh		;86af   ; para montar algo
	call dale_la_vuelta		;86b3   ; como en un espejo
	pop hl			;86b6
	call dale_la_vuelta		;86b7   ; como en un espejo
	ld de,00010h		;86ba
	add hl,de			;86bd
	push hl			;86be
	ld hl,0c1dbh		;86bf   ; para montar algo
	ld de,(0c18fh)		;86c2   ; para apuntar
	ld bc,00020h		;86c6   ; 32 bytes
	call copia_a_la_VRAM		;86c9   ; De HL a DE, BC bytes, sin usar la BIOS
	ld hl,(0c18fh)		;86cc   ; para apuntar
	ld de,00020h		;86cf   ; un renglon de la pantalla
	add hl,de			;86d2
	ld (0c18fh),hl		;86d3   ; para apuntar
	pop hl			;86d6
	push hl			;86d7
	ld de,09822h		;86d8   ; letrero del titulo en el marcador
	or a			;86db   ; sin acarreo, para restar
	sbc hl,de		;86dc
	pop hl			;86de
	jr c,otro_sprite_y_su_espejo		;86df
	ret			;86e1
dale_la_vuelta:
	ld d,010h		;86e2
otra_linea:
	ld b,008h		;86e4
	ld c,(hl)			;86e6
otro_punto:
	sla c		;86e7   ; por 2
	rra			;86e9   ; entre 2
	djnz otro_punto		;86ea
	ld (ix+000h),a		;86ec
	inc ix		;86ef
	inc hl			;86f1
	dec d			;86f2
	jr nz,otra_linea		;86f3
	ret			;86f5

; ----------------------------------------------------------------------
; ===== LOS SPRITES =====
; ----------------------------------------------------------------------
quita_los_bichos:
	ld ix,0c19ah		;86f6   ; la linea de cada bicho
	ld a,050h		;86fa   ; uno en cada piso
	ld b,006h		;86fc
quita_otro:
	ld (ix+006h),0ffh		;86fe   ; fuera de la pantalla
	ld (ix+000h),a		;8702
	ld (ix+012h),000h		;8705   ; y quieto
	inc ix		;8709
	sub 010h		;870b
	djnz quita_otro		;870d
	ret			;870f
coloca_los_bichos:
	ld hl,0c148h		;8710   ; los sprites de los seis bichos, o del paracaidas
	ld b,006h		;8713
	ld ix,0c19ah		;8715   ; la linea de cada bicho
otro_bicho:
	ld a,(ix+000h)		;8719   ; linea
	ld (hl),a			;871c   ; los sprites de los seis bichos, o del paracaidas
	inc hl			;871d
	ld a,(ix+006h)		;871e   ; columna
	ld (hl),a			;8721
	inc hl			;8722
	ld a,(ix+00ch)		;8723   ; dibujo
	ld (hl),a			;8726
	inc hl			;8727
	ld a,(ix+012h)		;8728   ; color
	ld (hl),a			;872b
	inc hl			;872c
	inc ix		;872d
	djnz otro_bicho		;872f
	ret			;8731
coloca_al_escalador:		; Cuatro sprites, uno por color
	ld a,(0c194h)		;8732   ; la linea del escalador
	ld (0c138h),a		;8735   ; la linea del de la cabeza
	inc a			;8738
	ld (0c13ch),a		;8739   ; la linea del tronco
	add a,010h		;873c   ; los pantalones, 16 puntos mas abajo
	ld (0c140h),a		;873e   ; la linea del pantalon
	dec a			;8741
	ld (0c144h),a		;8742   ; la linea de los pies
	ld a,(0c195h)		;8745   ; la columna del escalador
	ld (0c139h),a		;8748   ; su columna
	ld (0c13dh),a		;874b   ; su columna
	ld (0c141h),a		;874e   ; su columna
	ld (0c145h),a		;8751   ; su columna
	ret			;8754
pon_la_postura:
	ld a,(0c197h)		;8755   ; que postura tiene
	ld hl,0c193h		;8758   ; las piernas: 0, abajo; 4, encogidas
	add a,(hl)			;875b   ; las piernas: 0, abajo; 4, encogidas
	ld c,a			;875c
	ld hl,0c1d6h		;875d   ; cuadros quieto
	cp 008h		;8760   ; de pie, sin moverse
	jr nz,se_mueve		;8762
	inc (hl)			;8764   ; cuadros quieto
	ld a,(hl)			;8765   ; cuadros quieto
	and 07fh		;8766   ; cada 128 cuadros hace un gesto
	jr nz,el_mismo_gesto		;8768
	ld hl,0c1d8h		;876a   ; lo que queda del ruido del gesto
	ld (hl),009h		;876d   ; y suena
	ld a,(0c171h)		;876f   ; el azar
	and 003h		;8772
	add a,005h		;8774
	ld (0c1d7h),a		;8776   ; que gesto hace si esta quieto
	add a,c			;8779
	ld c,a			;877a
	jr sus_cuatro_dibujos		;877b
el_mismo_gesto:
	ld a,(0c1d7h)		;877d   ; que gesto hace si esta quieto
	add a,c			;8780
	ld c,a			;8781
	jr sus_cuatro_dibujos		;8782
se_mueve:
	ld (hl),000h		;8784
	xor a			;8786
	ld (0c1d7h),a		;8787   ; que gesto hace si esta quieto
sus_cuatro_dibujos:
	ld hl,0921eh		;878a   ; posturas del escalador
	ld b,000h		;878d
	add hl,bc			;878f
	ld a,(hl)			;8790
	ld (0c13ah),a		;8791   ; su dibujo
	ld c,011h		;8794   ; 17 posturas
	add hl,bc			;8796
	ld a,(hl)			;8797
	ld (0c13eh),a		;8798   ; su dibujo
	add hl,bc			;879b
	ld a,(hl)			;879c
	ld (0c142h),a		;879d   ; su dibujo
	add hl,bc			;87a0
	ld a,(hl)			;87a1
	ld (0c146h),a		;87a2   ; su dibujo
	ret			;87a5

; ----------------------------------------------------------------------
; ===== LOS MANDOS =====
; ----------------------------------------------------------------------
lee_los_mandos:
	ld ix,0c165h		;87a6   ; los mandos: direcciones y boton
	xor a			;87aa
	call 000d8h		;87ab   ; BIOS GTTRIG - Returns current trigger status
	and 040h		;87ae   ; el boton 1
	push af			;87b0
	ld a,001h		;87b1   ; el boton de la palanca 1
	call 000d8h		;87b3   ; BIOS GTTRIG - Returns current trigger status
	pop de			;87b6
	or d			;87b7
	cpl			;87b8
	and 040h		;87b9
	ld (ix+000h),a		;87bb
	ld (ix+001h),a		;87be
	call 0009ch		;87c1   ; BIOS CHSNS - Tests the status of the keyboard buffer
	jr z,ninguna_tecla		;87c4
	call 0009fh		;87c6   ; BIOS CHGET - One character input (waiting)
	ld c,00ah		;87c9
	cp 00dh		;87cb   ; INTRO
	jr z,apunta_la_tecla		;87cd
	ld c,00bh		;87cf
	cp 018h		;87d1   ; SELECT
	jr z,apunta_la_tecla		;87d3
	ld c,000h		;87d5
	cp 01bh		;87d7   ; ESC
	jr z,apunta_la_tecla		;87d9
ninguna_tecla:
	ld c,00fh		;87db
apunta_la_tecla:
	ld a,c			;87dd
	or (ix+001h)		;87de
	ld (ix+001h),a		;87e1
	xor a			;87e4
	call 000d5h		;87e5   ; BIOS GTSTCK - Returns the joystick status
	push af			;87e8
	ld a,001h		;87e9
	call 000d5h		;87eb   ; BIOS GTSTCK - Returns the joystick status
	pop de			;87ee
	or d			;87ef
	ld hl,08809h		;87f0   ; palancas a bits
	ld c,a			;87f3
	ld b,000h		;87f4
	add hl,bc			;87f6
	ld a,(hl)			;87f7
	cpl			;87f8
	and 00fh		;87f9
	ld l,a			;87fb
	ld a,(ix+001h)		;87fc
	and 040h		;87ff
	or l			;8801
	or (ix+000h)		;8802
	ld (ix+000h),a		;8805
	ret			;8808

; ----------------------------------------------------------------------
; DATOS palancas_a_bits: Arriba, derecha, abajo e izquierda
;   0x8809..0x8812  (9 bytes)
DATA_palancas_a_bits:
	defb 000h,001h,003h,002h,006h,004h,00ch,008h,009h	; 8809  .........

; ======================================================================
; CODIGO 0x8812..0x8cba  (1192 bytes)
; ======================================================================


que_le_pasa_al_escalador:
	ld a,(0c198h)		;8812   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	bit 0,a		;8815   ; ya esta cayendo
	jr z,acaba_de_bajar_las_piernas		;8817
	jp cayendo		;8819
acaba_de_bajar_las_piernas:
	ld hl,0c1cch		;881c   ; negativo: acaba de bajar las piernas, y aplasta
	ld a,(hl)			;881f   ; negativo: acaba de bajar las piernas, y aplasta
	or a			;8820
	jp p,le_ha_dado_el_ladrillo		;8821
	inc (hl)			;8824
le_ha_dado_el_ladrillo:
	ld a,(0c1d1h)		;8825   ; el estado del chip de video
	bit 5,a		;8828   ; el chip dice si dos sprites se tocan
	jp z,que_esta_haciendo		;882a
	ld a,(0c160h)		;882d   ; la linea del ladrillo que cae; E0h, no hay
	cp 062h		;8830
	jr c,le_ha_tocado_un_bicho		;8832
	cp 07eh		;8834
	jr nc,le_ha_tocado_un_bicho		;8836
	ld hl,0c161h		;8838   ; su columna
	ld a,(0c195h)		;883b   ; la columna del escalador
	sub 00eh		;883e
	cp (hl)			;8840   ; su columna
	jr nc,le_ha_tocado_un_bicho		;8841
	add a,01ch		;8843
	cp (hl)			;8845   ; su columna
	jr c,le_ha_tocado_un_bicho		;8846
	ld a,00ah		;8848
	ld (0c1ceh),a		;884a   ; lo que queda de apartarse el ladrillo
	jp a_caer		;884d
le_ha_tocado_un_bicho:
	ld a,(0c198h)		;8850   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	bit 4,a		;8853   ; con las piernas encogidas, no
	jp nz,que_esta_haciendo		;8855
	ld a,(0c18eh)		;8858   ; lo que ha subido del piso, de 0 a 31 puntos
	or a			;885b   ; ¿esta a mitad de un piso?
	jr z,mira_el_de_abajo		;885c
	ld de,00002h		;885e
	call esta_a_su_altura		;8861   ; con acarreo, no lo toca
	jr nc,le_ha_tocado		;8864
mira_el_de_abajo:
	ld de,00001h		;8866
	call esta_a_su_altura		;8869   ; con acarreo, no lo toca
	jp c,que_esta_haciendo		;886c
le_ha_tocado:
	ld hl,0c1b8h		;886f   ; como se mueve; con el bit 7, aplastado; con el 6, ha revivido
	add hl,de			;8872
	ld a,(hl)			;8873   ; como se mueve; con el bit 7, aplastado; con el 6, ha revivido
	and 00fh		;8874
	cp 004h		;8876   ; un premio
	jr nz,es_un_bicho		;8878
	ld a,(0c187h)		;887a   ; el piso que asoma por arriba
	cp 035h		;887d   ; en el tejado, el maletin
	jr c,es_una_vida		;887f
	ld a,088h		;8881   ; la musica de llegar
	ld (0c181h),a		;8883   ; lo que queda de la musica de llegar o de empezar
	ld hl,0c183h		;8886   ; los puntos: los de en medio
	ld a,(hl)			;8889   ; los puntos: los de en medio
	add a,010h		;888a   ; mil puntos
	daa			;888c   ; en decimal
	ld (hl),a			;888d   ; los puntos: los de en medio
	dec hl			;888e
	ld a,(hl)			;888f
	adc a,000h		;8890
	daa			;8892   ; en decimal
	ld (hl),a			;8893
	pop de			;8894
	jp ha_llegado		;8895   ; Ha cogido el maletin: suena la musica y baja en paracaidas
es_una_vida:
	ld hl,0c1a0h		;8898   ; la columna de cada bicho
	add hl,de			;889b
	ld a,0ffh		;889c
	ld (hl),a			;889e   ; la quita de la pantalla
	xor a			;889f
	ld hl,0c1ach		;88a0   ; el color de cada bicho
	add hl,de			;88a3
	ld (hl),a			;88a4   ; el color de cada bicho
	ld a,01fh		;88a5
	ld (0c180h),a		;88a7   ; lo que queda de la musiquilla de una vida o del final
	ld hl,0c17eh		;88aa   ; las vidas
	bit 7,(hl)		;88ad   ; las vidas
	jr nz,vuelve_al_principio		;88af
	inc (hl)			;88b1   ; una vida mas
vuelve_al_principio:
	pop de			;88b2
	jp fin_de_la_vuelta		;88b3   ; y acaba la vuelta
es_un_bicho:
	ld hl,0c1b8h		;88b6   ; como se mueve; con el bit 7, aplastado; con el 6, ha revivido
	add hl,de			;88b9
	bit 6,(hl)		;88ba   ; ha revivido: a ese no se le aplasta
	jr nz,a_caer		;88bc
	bit 7,(hl)		;88be   ; ya esta aplastado
	jp nz,que_esta_haciendo		;88c0
	ld a,(0c1cch)		;88c3   ; negativo: acaba de bajar las piernas, y aplasta
	or a			;88c6   ; no acaba de bajar las piernas: lo matan
	jp p,a_caer		;88c7
	set 7,(hl)		;88ca   ; aplastado
	ld hl,0c1a6h		;88cc   ; el dibujo de cada bicho
	add hl,de			;88cf
	ld b,(hl)			;88d0   ; el dibujo de cada bicho
	ld a,0ech		;88d1   ; su dibujo de tortilla
	ld (hl),a			;88d3   ; el dibujo de cada bicho
	xor a			;88d4
	ld (0c1cch),a		;88d5   ; negativo: acaba de bajar las piernas, y aplasta
	ld hl,0c1b2h		;88d8   ; hacia donde va, o el dibujo que tenia
	add hl,de			;88db
	ld (hl),b			;88dc   ; hacia donde va, o el dibujo que tenia
	ld a,010h		;88dd
	ld (0c1cdh),a		;88df   ; lo que queda del ruido de aplastar
	ld a,028h		;88e2
	ld (0c1d9h),a		;88e4   ; hacia donde va el tono de aplastar
	ld a,(0c186h)		;88e7   ; el nivel, de 0 a 15
	ld c,a			;88ea
	ld b,000h		;88eb
	ld hl,09181h		;88ed   ; velocidad por nivel
	add hl,bc			;88f0
	ld a,(hl)			;88f1
	add a,018h		;88f2   ; cuanto tarda en revivir
	ld hl,0c1beh		;88f4   ; lo que le falta
	add hl,de			;88f7
	ld (hl),a			;88f8   ; lo que le falta
	ld hl,0c183h		;88f9   ; los puntos: los de en medio
	ld a,(hl)			;88fc   ; los puntos: los de en medio
	add a,001h		;88fd   ; cien puntos
	daa			;88ff   ; en decimal
	ld (hl),a			;8900   ; los puntos: los de en medio
	dec hl			;8901
	ld a,(hl)			;8902
	adc a,000h		;8903
	daa			;8905   ; en decimal
	ld (hl),a			;8906
	jr que_esta_haciendo		;8907
a_caer:
	ld a,001h		;8909
	ld (0c198h),a		;890b   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	ld a,009h		;890e
	ld (0c197h),a		;8910   ; que postura tiene
	ld a,004h		;8913
	ld (0c173h),a		;8915   ; cuenta cuadros
	xor a			;8918
	ld (0c1d2h),a		;8919   ; lo que falta para saber si le queda otra vida
	ld (0c193h),a		;891c   ; las piernas: 0, abajo; 4, encogidas
	ret			;891f
esta_a_su_altura:
	ld hl,0c19ah		;8920   ; la linea de cada bicho
	add hl,de			;8923
	ld a,(hl)			;8924   ; la linea de cada bicho
	cp 062h		;8925   ; su linea
	ret c			;8927
	ld hl,0c1a0h		;8928   ; la columna de cada bicho
	add hl,de			;892b
	ld a,(0c195h)		;892c   ; la columna del escalador
	sub 00eh		;892f   ; 14 puntos a cada lado
	cp (hl)			;8931   ; la columna de cada bicho
	jr c,por_el_otro_lado		;8932
	scf			;8934
	ret			;8935
por_el_otro_lado:
	add a,01ch		;8936
	cp (hl)			;8938
	ret			;8939

; ----------------------------------------------------------------------
; ===== LO QUE HACE EL ESCALADOR =====
; ----------------------------------------------------------------------
que_esta_haciendo:
	ld a,(0c198h)		;893a   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	bit 7,a		;893d   ; trepando
	jr z,mira_la_derecha		;893f
	jp sube_un_punto		;8941
mira_la_derecha:
	bit 6,a		;8944
	jr z,mira_la_izquierda		;8946
	jp hacia_la_derecha		;8948
mira_la_izquierda:
	bit 5,a		;894b
	jr z,mira_las_piernas		;894d
	jp hacia_la_izquierda		;894f
mira_las_piernas:
	bit 4,a		;8952
	jr z,mira_el_boton		;8954
	jp otro_cuadro_con_ellas		;8956
mira_el_boton:
	ld hl,0c192h		;8959   ; 80h, el boton estaba apretado
	ld a,(0c166h)		;895c   ; los mandos: la tecla y el boton
	ld ix,0c165h		;895f   ; los mandos: direcciones y boton
	and (ix+000h)		;8963
	bit 7,(hl)		;8966   ; 80h, el boton estaba apretado
	jr z,estaba_suelto		;8968
	bit 6,a		;896a
	jr z,mira_las_direcciones		;896c
	res 7,(hl)		;896e
	jr mira_las_direcciones		;8970
estaba_suelto:
	bit 6,a		;8972
	jr nz,mira_las_direcciones		;8974
	set 7,(hl)		;8976
	xor a			;8978
	ld (0c1cah),a		;8979   ; ha pasado por encima de alguien
	ld (0c1cbh),a		;897c   ; cuadros sin hacer nada, entre 256; negativo, pantalla apagada
	ld (0c1d7h),a		;897f   ; que gesto hace si esta quieto
	ld hl,0c198h		;8982   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	set 4,(hl)		;8985   ; encoge las piernas
	ld a,01fh		;8987   ; 31 cuadros, como mucho
	ld (0c199h),a		;8989   ; lo que queda de tener las piernas encogidas
	ld a,004h		;898c
	ld (0c193h),a		;898e   ; las piernas: 0, abajo; 4, encogidas
sigue_con_ellas:
	call ruido_de_las_piernas		;8991
	jr mira_las_direcciones		;8994
otro_cuadro_con_ellas:
	ld hl,0c199h		;8996   ; lo que queda de tener las piernas encogidas
	dec (hl)			;8999   ; lo que queda de tener las piernas encogidas
	jp p,sigue_con_ellas		;899a
baja_las_piernas:
	ld hl,0c198h		;899d   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	res 4,(hl)		;89a0   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	xor a			;89a2
	ld (0c193h),a		;89a3   ; las piernas: 0, abajo; 4, encogidas
	ld a,0fah		;89a6   ; seis cuadros para aplastar
	ld (0c1cch),a		;89a8   ; negativo: acaba de bajar las piernas, y aplasta
	ld a,(0c1cah)		;89ab   ; ha pasado por encima de alguien
	or a			;89ae
	ret z			;89af
	ld hl,0c183h		;89b0   ; los puntos: los de en medio
	ld a,(hl)			;89b3   ; los puntos: los de en medio
	add a,002h		;89b4   ; 200 puntos por dejar pasar a uno por debajo
	daa			;89b6   ; en decimal
	ld (hl),a			;89b7   ; los puntos: los de en medio
	dec hl			;89b8
	ld a,(hl)			;89b9
	adc a,000h		;89ba
	daa			;89bc   ; en decimal
	ld (hl),a			;89bd
	ret			;89be
mira_las_direcciones:
	ld a,(0c165h)		;89bf   ; los mandos: direcciones y boton
	bit 1,a		;89c2   ; derecha o izquierda
	jr nz,mira_la_otra		;89c4
	jp empieza_a_la_derecha		;89c6
mira_la_otra:
	bit 3,a		;89c9
	jr nz,mira_arriba		;89cb
	jp empieza_a_la_izquierda		;89cd
mira_arriba:
	bit 0,a		;89d0
	ret nz			;89d2
	jp trepa		;89d3
cayendo:
	ld hl,0c1d2h		;89d6   ; lo que falta para saber si le queda otra vida
	ld a,(hl)			;89d9   ; lo que falta para saber si le queda otra vida
	or a			;89da
	jr z,cae_un_punto		;89db
	dec (hl)			;89dd   ; una vida menos
	ret nz			;89de
	pop de			;89df
	ld hl,0c17eh		;89e0   ; las vidas
	dec (hl)			;89e3   ; las vidas
	jp p,otra_vida		;89e4
	ld a,(0c17fh)		;89e7   ; cero, jugando; 1, la demostracion; FFh y bajando, se acabo
	cp 001h		;89ea
	jr z,a_la_demostracion		;89ec
	ld a,078h		;89ee
	ld (0c180h),a		;89f0   ; lo que queda de la musiquilla de una vida o del final
	call letrero_de_fin		;89f3   ; "GAME OVER"
a_la_demostracion:
	ld a,0ffh		;89f6
	ld (0c17fh),a		;89f8   ; cero, jugando; 1, la demostracion; FFh y bajando, se acabo
	jp fin_de_la_vuelta		;89fb   ; y acaba la vuelta
otra_vida:
	ld a,020h		;89fe
	ld (0c181h),a		;8a00   ; lo que queda de la musica de llegar o de empezar
	jp empieza_otra_vida		;8a03
cae_un_punto:
	ld hl,0c194h		;8a06   ; la linea del escalador
	inc (hl)			;8a09   ; la linea del escalador
	ld a,(hl)			;8a0a   ; la linea del escalador
	cp 0b7h		;8a0b   ; ya esta abajo
	jr c,patalea		;8a0d
	ld a,080h		;8a0f
	ld (0c1d2h),a		;8a11   ; lo que falta para saber si le queda otra vida
patalea:
	ld hl,0c173h		;8a14   ; cuenta cuadros
	ld a,(hl)			;8a17   ; cuenta cuadros
	and 008h		;8a18
	rra			;8a1a   ; entre 4
	rra			;8a1b
	or 009h		;8a1c
	ld (0c197h),a		;8a1e   ; que postura tiene
	ld a,(hl)			;8a21
	and 07fh		;8a22
	ld hl,0c177h		;8a24   ; el tono de la voz A, entre dieciseis
	ld (hl),a			;8a27   ; el tono de la voz A, entre dieciseis
	inc hl			;8a28
	ld (hl),0b0h		;8a29
	ret			;8a2b
hacia_la_izquierda:
	ld hl,0c195h		;8a2c   ; la columna del escalador
	ld a,(0c196h)		;8a2f   ; a que columna va
	cp (hl)			;8a32   ; la columna del escalador
	jr nz,un_punto_a_la_izquierda		;8a33
	jp otro_paso		;8a35
un_punto_a_la_izquierda:
	dec (hl)			;8a38
	jr y_las_piernas		;8a39
empieza_a_la_izquierda:
	xor a			;8a3b
	ld (0c1cbh),a		;8a3c   ; cuadros sin hacer nada, entre 256; negativo, pantalla apagada
	ld a,(0c195h)		;8a3f   ; la columna del escalador
	cp 03ch		;8a42   ; en la pared
	ret z			;8a44
	ld hl,0c198h		;8a45   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	set 5,(hl)		;8a48   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	ld a,004h		;8a4a
	ld (0c197h),a		;8a4c   ; que postura tiene
otro_paso:
	ld hl,0c197h		;8a4f   ; que postura tiene
	dec (hl)			;8a52   ; que postura tiene
	jp p,un_trozo_mas		;8a53
	ld hl,0c198h		;8a56   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	res 5,(hl)		;8a59   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	ld a,008h		;8a5b
	ld (0c197h),a		;8a5d   ; que postura tiene
	jr y_las_piernas		;8a60
un_trozo_mas:
	ld a,(0c195h)		;8a62   ; la columna del escalador
	sub 008h		;8a65
	ld (0c196h),a		;8a67   ; a que columna va
suena_el_paso:
	ld hl,091dah		;8a6a   ; tono de cada paso
	ld a,(0c197h)		;8a6d   ; que postura tiene
	ld c,a			;8a70
	ld b,000h		;8a71
	add hl,bc			;8a73
	ld a,(hl)			;8a74
	ld hl,0c177h		;8a75   ; el tono de la voz A, entre dieciseis
	ld (hl),a			;8a78   ; el tono de la voz A, entre dieciseis
	inc hl			;8a79
	ld (hl),0b0h		;8a7a
y_las_piernas:
	ld a,(0c198h)		;8a7c   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	bit 4,a		;8a7f
	jr nz,un_cuadro_mas		;8a81
	ld hl,0c192h		;8a83   ; 80h, el boton estaba apretado
	ld a,(0c166h)		;8a86   ; los mandos: la tecla y el boton
	ld ix,0c165h		;8a89   ; los mandos: direcciones y boton
	and (ix+000h)		;8a8d
	bit 7,(hl)		;8a90   ; 80h, el boton estaba apretado
	jr z,acaba_de_pulsar		;8a92
	bit 6,a		;8a94
	ret z			;8a96
	res 7,(hl)		;8a97
	ret			;8a99
acaba_de_pulsar:
	bit 6,a		;8a9a
	ret nz			;8a9c
	set 7,(hl)		;8a9d
	xor a			;8a9f
	ld (0c1cah),a		;8aa0   ; ha pasado por encima de alguien
	ld hl,0c198h		;8aa3   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	set 4,(hl)		;8aa6   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	ld a,01fh		;8aa8
	ld (0c199h),a		;8aaa   ; lo que queda de tener las piernas encogidas
	ld a,004h		;8aad
	ld (0c193h),a		;8aaf   ; las piernas: 0, abajo; 4, encogidas
	ret			;8ab2
un_cuadro_mas:
	ld hl,0c199h		;8ab3   ; lo que queda de tener las piernas encogidas
	dec (hl)			;8ab6   ; lo que queda de tener las piernas encogidas
	jp m,baja_las_piernas		;8ab7
ruido_de_las_piernas:
	ld a,(0c199h)		;8aba   ; lo que queda de tener las piernas encogidas
	add a,002h		;8abd
	srl a		;8abf   ; entre 2
	ld hl,0c177h		;8ac1   ; el tono de la voz A, entre dieciseis
	ld (hl),a			;8ac4   ; el tono de la voz A, entre dieciseis
	inc hl			;8ac5
	ld (hl),0b0h		;8ac6
	ld a,(0c195h)		;8ac8   ; la columna del escalador
	ld hl,0c1a1h		;8acb   ; la columna de cada bicho
	cp (hl)			;8ace   ; justo encima de un bicho
	ret nz			;8acf
	ld hl,0c1cah		;8ad0   ; ha pasado por encima de alguien
	inc (hl)			;8ad3   ; ha pasado por encima de alguien
	ret			;8ad4
hacia_la_derecha:
	ld hl,0c195h		;8ad5   ; la columna del escalador
	ld a,(0c196h)		;8ad8   ; a que columna va
	cp (hl)			;8adb   ; la columna del escalador
	jr nz,un_punto_a_la_derecha		;8adc
	jr otro_paso_2		;8ade
un_punto_a_la_derecha:
	inc (hl)			;8ae0   ; la columna del escalador
	jr y_las_piernas		;8ae1
empieza_a_la_derecha:
	xor a			;8ae3
	ld (0c1cbh),a		;8ae4   ; cuadros sin hacer nada, entre 256; negativo, pantalla apagada
	ld a,(0c195h)		;8ae7   ; la columna del escalador
	cp 0bch		;8aea   ; en la otra pared
	ret z			;8aec
	ld hl,0c198h		;8aed   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	set 6,(hl)		;8af0   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	ld a,004h		;8af2
	ld (0c197h),a		;8af4   ; que postura tiene
otro_paso_2:
	ld hl,0c197h		;8af7   ; que postura tiene
	dec (hl)			;8afa   ; que postura tiene
	jp p,un_trozo_mas_2		;8afb
	ld hl,0c198h		;8afe   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	res 6,(hl)		;8b01   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	ld a,008h		;8b03
	ld (0c197h),a		;8b05   ; que postura tiene
	jp y_las_piernas		;8b08
un_trozo_mas_2:
	ld a,(0c195h)		;8b0b   ; la columna del escalador
	add a,008h		;8b0e
	ld (0c196h),a		;8b10   ; a que columna va
	jp suena_el_paso		;8b13
baja_todo_un_punto:		; Los bichos y el ladrillo: el que sube es el edificio
	ld hl,0c19ah		;8b16   ; la linea de cada bicho
	ld b,006h		;8b19
baja_otro:
	inc (hl)			;8b1b   ; la linea de cada bicho
	inc hl			;8b1c
	djnz baja_otro		;8b1d
	ld hl,0c160h		;8b1f   ; la linea del ladrillo que cae; E0h, no hay
	ld a,(hl)			;8b22   ; la linea del ladrillo que cae; E0h, no hay
	cp 0e0h		;8b23
	ret z			;8b25
	inc (hl)			;8b26   ; la linea del ladrillo que cae; E0h, no hay
	ret			;8b27
trepa:
	xor a			;8b28
	ld (0c1cbh),a		;8b29   ; cuadros sin hacer nada, entre 256; negativo, pantalla apagada
	ld (0c1d7h),a		;8b2c   ; que gesto hace si esta quieto
	ld a,(0c195h)		;8b2f   ; la columna del escalador
	and 0e0h		;8b32   ; en que viga esta: una cada 32 puntos
	rra			;8b34   ; entre 32
	rra			;8b35
	rra			;8b36
	rra			;8b37
	rra			;8b38
	ld hl,091d4h		;8b39   ; bit de cada viga
	ld c,a			;8b3c
	ld b,000h		;8b3d
	add hl,bc			;8b3f
	ld a,(0c1c6h)		;8b40   ; por donde se puede trepar en cada piso
	and (hl)			;8b43   ; hay viga en este piso?
	ret z			;8b44
	ld a,080h		;8b45
	ld (0c198h),a		;8b47   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	ld (0c199h),a		;8b4a   ; lo que queda de tener las piernas encogidas
	ld hl,0c193h		;8b4d   ; las piernas: 0, abajo; 4, encogidas
	ld a,(hl)			;8b50   ; las piernas: 0, abajo; 4, encogidas
	cp 004h		;8b51
	jr nz,empieza_a_trepar		;8b53
	ld a,0fah		;8b55
	ld (0c1cch),a		;8b57   ; negativo: acaba de bajar las piernas, y aplasta
empieza_a_trepar:
	xor a			;8b5a
	ld (hl),a			;8b5b
	ld a,008h		;8b5c
	ld (0c197h),a		;8b5e   ; que postura tiene
sube_un_punto:
	call baja_todo_un_punto		;8b61   ; Los bichos y el ladrillo: el que sube es el edificio
	ld hl,0c18eh		;8b64   ; lo que ha subido del piso, de 0 a 31 puntos
	inc (hl)			;8b67   ; lo que ha subido del piso, de 0 a 31 puntos
	ld a,(hl)			;8b68   ; lo que ha subido del piso, de 0 a 31 puntos
	cp 008h		;8b69
	jr nz,a_los_dieciseis_2		;8b6b
	ld a,009h		;8b6d
	ld (0c197h),a		;8b6f   ; que postura tiene
	ld b,008h		;8b72
con_ese_ruido:
	ld hl,0c177h		;8b74   ; el tono de la voz A, entre dieciseis
	ld (hl),b			;8b77   ; el tono de la voz A, entre dieciseis
	inc hl			;8b78
	ld (hl),0b0h		;8b79
	ret			;8b7b
a_los_dieciseis_2:
	cp 010h		;8b7c
	jr nz,a_los_veinticuatro_2		;8b7e
	ld a,00ah		;8b80
	ld (0c197h),a		;8b82   ; que postura tiene
	ld b,018h		;8b85
	jp con_ese_ruido		;8b87   ; el ruido de trepar
a_los_veinticuatro_2:
	cp 018h		;8b8a
	jr nz,piso_nuevo		;8b8c
	ld a,00bh		;8b8e
	ld (0c197h),a		;8b90   ; que postura tiene
	ld b,008h		;8b93
	jp con_ese_ruido		;8b95   ; el ruido de trepar
piso_nuevo:
	cp 020h		;8b98   ; treinta y dos puntos
	ret nz			;8b9a
	xor a			;8b9b
	ld (0c198h),a		;8b9c   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	ld (0c1cbh),a		;8b9f   ; cuadros sin hacer nada, entre 256; negativo, pantalla apagada
	ld (0c18bh),a		;8ba2   ; que trozos del edificio estan ya pintados
	ld (0c18eh),a		;8ba5   ; lo que ha subido del piso, de 0 a 31 puntos
	ld hl,0c19bh		;8ba8   ; la linea de cada bicho
	ld de,0c19ah		;8bab   ; la linea de cada bicho
	ld bc,00030h		;8bae   ; todo lo de cada piso, uno hacia abajo
	ldir		;8bb1   ; 48 bytes
	ld a,(0c171h)		;8bb3   ; el azar
	and 007h		;8bb6   ; un dibujo de vigas al azar
	ld hl,08cbah		;8bb8   ; vigas de un piso
	ld c,a			;8bbb
	ld b,000h		;8bbc
	add hl,bc			;8bbe
	ld a,(hl)			;8bbf
	ld (0c1c9h),a		;8bc0   ; las vigas del piso nuevo
	ld hl,0c187h		;8bc3   ; el piso que asoma por arriba
	inc (hl)			;8bc6   ; el piso que asoma por arriba
	ld a,(hl)			;8bc7   ; el piso que asoma por arriba
	cp 035h		;8bc8   ; el tejado
	jr c,piso_normal		;8bca
	jr nz,por_encima_del_tejado		;8bcc
	ld a,014h		;8bce   ; el maletin
	ld (0c1abh),a		;8bd0   ; el dibujo de cada bicho
	jr en_que_columna		;8bd3
por_encima_del_tejado:
	ld a,004h		;8bd5
	ld (0c1bdh),a		;8bd7   ; como se mueve; con el bit 7, aplastado; con el 6, ha revivido
	ld a,0ffh		;8bda
	ld (0c1a5h),a		;8bdc   ; la columna de cada bicho
	xor a			;8bdf
	ld (0c1c9h),a		;8be0   ; las vigas del piso nuevo
	ld (0c1b1h),a		;8be3   ; el color de cada bicho
	jp acaba_el_piso		;8be6
piso_normal:
	ld hl,0c185h		;8be9   ; en que piso del grupo va
	inc (hl)			;8bec   ; en que piso del grupo va
	ld a,(hl)			;8bed   ; en que piso del grupo va
	and 00fh		;8bee   ; cada 16 pisos
	jr nz,mira_que_nivel		;8bf0
	ld hl,0c17dh		;8bf2   ; que colores tocan
	inc (hl)			;8bf5   ; cambian los colores
	ld a,(hl)			;8bf6   ; que colores tocan
	and 007h		;8bf7   ; ¿justo en una casilla?
	ld hl,09191h		;8bf9   ; colores del marco
	ld c,a			;8bfc
	ld b,000h		;8bfd
	add hl,bc			;8bff
	ld a,(hl)			;8c00
	ld hl,0c16ch		;8c01   ; los colores del marcador y del edificio
	ld (hl),a			;8c04   ; los colores del marcador y del edificio
	inc hl			;8c05
	ld (hl),a			;8c06
	ld hl,09199h		;8c07   ; colores del marcador
	add hl,bc			;8c0a
	ld a,(hl)			;8c0b
	ld (0c16eh),a		;8c0c   ; los colores del marcador y del edificio
	ld a,070h		;8c0f
	ld (0c1cdh),a		;8c11   ; lo que queda del ruido de aplastar
	xor a			;8c14
	ld (0c1d9h),a		;8c15   ; hacia donde va el tono de aplastar
	ld hl,0c186h		;8c18   ; el nivel, de 0 a 15
	ld a,(hl)			;8c1b   ; el nivel, de 0 a 15
	cp 00fh		;8c1c
	jr nc,uno_al_azar		;8c1e
	inc (hl)			;8c20   ; el nivel, de 0 a 15
	ld a,(hl)			;8c21   ; el nivel, de 0 a 15
	cp 00fh		;8c22
	jr c,bicho_de_ese_nivel		;8c24
uno_al_azar:
	ld a,(0c172h)		;8c26   ; el azar
	and 00fh		;8c29
	ld c,a			;8c2b
	jr mira_si_toca_premio		;8c2c
mira_que_nivel:
	ld a,(0c186h)		;8c2e   ; el nivel, de 0 a 15
	cp 00fh		;8c31
	jr nc,uno_al_azar		;8c33
bicho_de_ese_nivel:
	ld c,a			;8c35
mira_si_toca_premio:
	ld a,(0c185h)		;8c36   ; en que piso del grupo va
	cp 020h		;8c39   ; cada 32 pisos
	jr c,pon_el_bicho		;8c3b
	xor a			;8c3d
	ld (0c185h),a		;8c3e   ; en que piso del grupo va
	ld a,(0c171h)		;8c41   ; el azar
	and 003h		;8c44
	ld c,a			;8c46
	ld b,000h		;8c47
	ld hl,091c1h		;8c49   ; dibujo de cada premio
	add hl,bc			;8c4c
	ld a,(hl)			;8c4d
	ld (0c1abh),a		;8c4e   ; el dibujo de cada bicho
en_que_columna:
	ld a,(0c171h)		;8c51   ; el azar
	and 003h		;8c54
	ld c,a			;8c56
	ld hl,08df0h		;8c57   ; columnas de los premios
	add hl,bc			;8c5a
	ld a,(hl)			;8c5b
	ld (0c1a5h),a		;8c5c   ; la columna de cada bicho
	ld a,004h		;8c5f
	jr apunta_como_se_mueve		;8c61
pon_el_bicho:
	ld b,000h		;8c63
	ld hl,091b1h		;8c65   ; dibujo de cada bicho
	add hl,bc			;8c68
	ld a,(hl)			;8c69
	ld (0c1abh),a		;8c6a   ; el dibujo de cada bicho
	ld a,(0c171h)		;8c6d   ; el azar
	or 001h		;8c70
	ld (0c1b7h),a		;8c72   ; hacia donde va, o el dibujo que tenia
	and 097h		;8c75   ; de que lado sale
	add a,030h		;8c77
	ld (0c1a5h),a		;8c79   ; la columna de cada bicho
	ld hl,091a1h		;8c7c   ; como se mueve cada uno
	add hl,bc			;8c7f
	ld a,(hl)			;8c80
apunta_como_se_mueve:
	ld (0c1bdh),a		;8c81   ; como se mueve; con el bit 7, aplastado; con el 6, ha revivido
	ld a,(0c171h)		;8c84   ; el azar
	and 00fh		;8c87
	ld hl,091c5h		;8c89   ; colores de los bichos
	ld c,a			;8c8c
	add hl,bc			;8c8d
	ld a,(hl)			;8c8e
	ld (0c1b1h),a		;8c8f   ; el color de cada bicho
acaba_el_piso:
	ld a,0ffh		;8c92   ; por encima de la pantalla
	ld (0c19fh),a		;8c94   ; la linea de cada bicho
	ld a,001h		;8c97
	ld (0c1c3h),a		;8c99   ; lo que le falta
	ld hl,0c184h		;8c9c   ; los puntos: los dos ultimos
	ld a,(hl)			;8c9f   ; los puntos: los dos ultimos
	add a,010h		;8ca0   ; diez puntos
	daa			;8ca2   ; en decimal
	ld (hl),a			;8ca3   ; los puntos: los dos ultimos
	dec hl			;8ca4
	ld a,(hl)			;8ca5
	adc a,000h		;8ca6
	daa			;8ca8   ; en decimal
	ld (hl),a			;8ca9
	dec hl			;8caa
	ld a,(hl)			;8cab
	adc a,000h		;8cac
	daa			;8cae   ; en decimal
	ld (hl),a			;8caf
	ld a,008h		;8cb0
	ld (0c197h),a		;8cb2   ; que postura tiene
	ld b,018h		;8cb5
	jp con_ese_ruido		;8cb7   ; el ruido de trepar

; ----------------------------------------------------------------------
; DATOS vigas_de_un_piso: Ocho, cada una por donde se puede trepar
;   0x8cba..0x8cc2  (8 bytes)
DATA_vigas_de_un_piso:
	defb 015h,011h,01bh,00ah,00eh,004h,015h,00ah	; 8cba  ........

; ======================================================================
; CODIGO 0x8cc2..0x8db5  (243 bytes)
; ======================================================================


azar:		; Dos bytes que se mezclan
	ld hl,0c172h		;8cc2   ; el azar
	ld a,(hl)			;8cc5   ; el azar
	srl a		;8cc6   ; entre 2
	ld a,(0c171h)		;8cc8   ; el azar
	rra			;8ccb   ; entre 2
	xor (hl)			;8ccc   ; el azar
	dec hl			;8ccd
	ld b,(hl)			;8cce
	ld (hl),a			;8ccf
	inc hl			;8cd0
	ld (hl),b			;8cd1
	ret			;8cd2

; ----------------------------------------------------------------------
; ===== LOS BICHOS =====
; ----------------------------------------------------------------------
mueve_los_bichos:
	ld hl,0c188h		;8cd3   ; lo que falta para mover los bichos
	dec (hl)			;8cd6   ; todavia no
	ret p			;8cd7
	ld a,(0c186h)		;8cd8   ; el nivel, de 0 a 15
	ld c,a			;8cdb
	ld b,000h		;8cdc
	ld hl,09181h		;8cde   ; velocidad por nivel
	add hl,bc			;8ce1
	ld a,(hl)			;8ce2
	ld (0c188h),a		;8ce3   ; lo que falta para mover los bichos
	ld bc,00006h		;8ce6
otro_de_los_seis_2:
	ld hl,0c1b7h		;8ce9   ; hacia donde va, o el dibujo que tenia
	add hl,bc			;8cec
	ld a,(hl)			;8ced   ; hacia donde va, o el dibujo que tenia
	or a			;8cee
	jp p,segun_su_clase		;8cef
	call revive		;8cf2   ; esta aplastado
	jr el_siguiente		;8cf5
segun_su_clase:
	and 00fh		;8cf7
	sla a		;8cf9
	ld e,a			;8cfb
	ld d,000h		;8cfc
	ld hl,09177h		;8cfe   ; como se mueven
	add hl,de			;8d01
	ld e,(hl)			;8d02
	inc hl			;8d03
	ld d,(hl)			;8d04
	ex de,hl			;8d05
	call salta_a_HL		;8d06   ; segun su clase
el_siguiente:
	dec c			;8d09
	jr nz,otro_de_los_seis_2		;8d0a
quieto:		; El premio
	ret			;8d0c
salta_a_HL:
	ld (0c1f4h),hl		;8d0d   ; a donde salta
	jp (hl)			;8d10
va_y_viene:		; Y cada rato se lo piensa
	ld hl,0c1b1h		;8d11   ; el color de cada bicho
	add hl,bc			;8d14
	dec (hl)			;8d15   ; el color de cada bicho
	ld a,(hl)			;8d16   ; el color de cada bicho
	and 03fh		;8d17
	jr nz,a_donde_mira		;8d19
cambia_de_lado:
	ld a,(hl)			;8d1b   ; el color de cada bicho
	xor 080h		;8d1c
	ld d,a			;8d1e
	ld a,(0c171h)		;8d1f   ; el azar
	and 03fh		;8d22
	or 001h		;8d24
	or d			;8d26
	ld (hl),a			;8d27
a_donde_mira:
	ld a,(hl)			;8d28
	or a			;8d29
	jp p,a_la_derecha		;8d2a
a_donde_mira_p1:
	ld hl,0c19fh		;8d2d   ; la linea de cada bicho
	add hl,bc			;8d30
	dec (hl)			;8d31   ; la linea de cada bicho
	ld a,(hl)			;8d32   ; la linea de cada bicho
	cp 030h		;8d33   ; en la pared
	ret nc			;8d35
da_la_vuelta:
	ld hl,0c1b1h		;8d36   ; el color de cada bicho
	add hl,bc			;8d39
	jr cambia_de_lado		;8d3a
a_la_derecha:
	ld hl,0c19fh		;8d3c   ; la linea de cada bicho
	add hl,bc			;8d3f
	inc (hl)			;8d40   ; la linea de cada bicho
	ld a,(hl)			;8d41   ; la linea de cada bicho
	cp 0c8h		;8d42
	ret c			;8d44
	jr da_la_vuelta		;8d45
de_pared_a_pared:
	ld hl,0c1b1h		;8d47   ; el color de cada bicho
	add hl,bc			;8d4a
	ld a,(hl)			;8d4b   ; el color de cada bicho
	or a			;8d4c
	jp p,a_la_derecha		;8d4d
	jr a_donde_mira_p1		;8d50
te_sigue:
	ld hl,0c1bdh		;8d52   ; como se mueve; con el bit 7, aplastado; con el 6, ha revivido
	add hl,bc			;8d55
	dec (hl)			;8d56   ; como se mueve; con el bit 7, aplastado; con el 6, ha revivido
	ret p			;8d57
	ld (hl),001h		;8d58   ; como se mueve; con el bit 7, aplastado; con el 6, ha revivido
	ld a,(0c195h)		;8d5a   ; la columna del escalador
	ld hl,0c19fh		;8d5d   ; la linea de cada bicho
	add hl,bc			;8d60
	cp (hl)			;8d61   ; por que lado estas
	jr c,a_donde_mira_p1		;8d62
	jr a_la_derecha		;8d64
revive:
	ld hl,0c1bdh		;8d66   ; como se mueve; con el bit 7, aplastado; con el 6, ha revivido
	add hl,bc			;8d69
	dec (hl)			;8d6a   ; como se mueve; con el bit 7, aplastado; con el 6, ha revivido
	ret p			;8d6b
	ld hl,0c1b1h		;8d6c   ; el color de cada bicho
	add hl,bc			;8d6f
	ld a,(hl)			;8d70   ; el color de cada bicho
	push hl			;8d71
	ld hl,0c1a5h		;8d72   ; la columna de cada bicho
	add hl,bc			;8d75
	ld (hl),a			;8d76   ; la columna de cada bicho
	ld a,(0c171h)		;8d77   ; el azar
	pop hl			;8d7a
	ld (hl),a			;8d7b
	ld a,00fh		;8d7c   ; blanco
	ld hl,0c1abh		;8d7e   ; el dibujo de cada bicho
	add hl,bc			;8d81
	ld (hl),a			;8d82   ; el dibujo de cada bicho
	ld hl,0c1b7h		;8d83   ; hacia donde va, o el dibujo que tenia
	add hl,bc			;8d86
	res 7,(hl)		;8d87   ; hacia donde va, o el dibujo que tenia
	set 6,(hl)		;8d89   ; y ya no se le puede aplastar
	ld a,00bh		;8d8b
	ld (0c1cdh),a		;8d8d   ; lo que queda del ruido de aplastar
	xor a			;8d90
	ld (0c1d9h),a		;8d91   ; hacia donde va el tono de aplastar
	ret			;8d94
letrero_de_fin:
	call quita_los_bichos		;8d95   ; los seis
	ld hl,0054bh		;8d98   ; en la pantalla: linea 10, columna 11
	call un_renglon_de_marco		;8d9b
	ld hl,08dcbh		;8d9e   ; letrero de fin de la partida
	ld de,0056bh		;8da1   ; en la pantalla: linea 11, columna 11
	ld bc,0000bh		;8da4
	call copia_a_la_VRAM		;8da7   ; De HL a DE, BC bytes, sin usar la BIOS
	ld hl,0058bh		;8daa   ; en la pantalla: linea 12, columna 11
un_renglon_de_marco:
	ld bc,0000bh		;8dad
	ld a,024h		;8db0
	jp 00056h		;8db2   ; BIOS FILVRM - Fills VRAM with value

; ----------------------------------------------------------------------
; DATOS letrero_de_nivel: "Level"
;   0x8db5..0x8dba  (5 bytes)
DATA_letrero_de_nivel:
	defb 01ch,01ah,01dh,01ah,01eh	; 8db5

; ----------------------------------------------------------------------
; DATOS cifras_de_vidas_y_nivel: Del 0 al 16, en decimal
;   0x8dba..0x8dcb  (17 bytes)
DATA_cifras_de_vidas_y_nivel:
	defb 00ah,01ah,02ah,03ah,04ah,05ah,06ah,07ah,08ah,09ah,010h,011h,012h,013h,014h,015h	; 8dba  ..*:JZjz........
	defb 016h	; 8dca

; ----------------------------------------------------------------------
; DATOS letrero_de_fin_de_la_partida: "GAME OVER"
;   0x8dcb..0x8dd6  (11 bytes)
DATA_letrero_de_fin_de_la_partida:
	defb 024h,020h,021h,022h,023h,024h,025h,026h,023h,027h,024h	; 8dcb  $ !"#$%&#'$

; ----------------------------------------------------------------------
; DATOS tonos_del_gesto
;   0x8dd6..0x8ddf  (9 bytes)
DATA_tonos_del_gesto:
	defb 00fh,035h,010h,009h,04bh,007h,014h,02bh,008h	; 8dd6  .5..K..+.

; ----------------------------------------------------------------------
; DATOS musica_de_empezar_y_de_llegar
;   0x8ddf..0x8df0  (17 bytes)
DATA_musica_de_empezar_y_de_llegar:
	defb 00bh,009h,00bh,010h,000h,00bh,010h,00bh,009h,00bh,010h,00bh,006h,000h,001h,000h	; 8ddf  ................
	defb 004h	; 8def

; ----------------------------------------------------------------------
; DATOS columnas_de_los_premios
;   0x8df0..0x8df4  (4 bytes)
DATA_columnas_de_los_premios:
	defb 04ch,06ch,08ch,0ach	; 8df0

; ----------------------------------------------------------------------
; DATOS dibujos_del_maletin_y_del_paracaidas
;   0x8df4..0x8dfa  (6 bytes)
DATA_dibujos_del_maletin_y_del_paracaidas:
	defb 0b0h,0b4h,0b8h,0bch,0c0h,0c4h	; 8df4

; ----------------------------------------------------------------------
; DATOS colores_del_paracaidas
;   0x8dfa..0x8e04  (10 bytes)
DATA_colores_del_paracaidas:
	defb 00fh,00fh,00fh,00fh,000h,000h,000h,000h,000h,000h	; 8dfa  ..........

; ----------------------------------------------------------------------
; DATOS dibujos_del_paracaidas
;   0x8e04..0x8ec4  (192 bytes)
DATA_dibujos_del_paracaidas:
	defb 000h,000h,000h,001h,002h,004h,008h,013h,014h,023h,020h,047h,040h,040h,080h,09eh	; 8e04  .........# G@@..
	defb 007h,038h,040h,080h,000h,000h,000h,02eh,029h,0aeh,0a9h,029h,000h,000h,000h,03eh	; 8e14  .8@.....)..)...>
	defb 0e0h,01ch,002h,001h,000h,000h,000h,052h,052h,052h,052h,04ch,000h,000h,000h,03eh	; 8e24  .......RRRRL...>
	defb 000h,000h,000h,080h,040h,020h,010h,068h,088h,074h,014h,0e2h,002h,002h,001h,039h	; 8e34  ....@ .h.t.....9
	defb 0a1h,0c0h,080h,040h,020h,010h,008h,004h,002h,001h,000h,000h,000h,000h,000h,000h	; 8e44  ...@ ...........
	defb 041h,080h,040h,040h,020h,020h,020h,010h,010h,010h,088h,048h,028h,014h,00ch,007h	; 8e54  A.@@   ....H(...
	defb 041h,080h,081h,081h,082h,082h,082h,084h,084h,084h,089h,08ah,08ch,098h,090h,0f0h	; 8e64  A...............
	defb 045h,083h,001h,002h,004h,008h,010h,020h,040h,080h,000h,000h,000h,000h,000h,000h	; 8e74  E...... @.......
	defb 000h,000h,000h,001h,003h,007h,00fh,01fh,01fh,03fh,03fh,07fh,07fh,07fh,0ffh,0e0h	; 8e84  .........??.....
	defb 007h,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h	; 8e94  .?..............
	defb 0e0h,0fch,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h	; 8ea4  ................
	defb 000h,000h,000h,080h,0c0h,0e0h,0f0h,0f8h,0f8h,0fch,0fch,0feh,0feh,0feh,0ffh,082h	; 8eb4  ................

; ======================================================================
; CODIGO 0x8ec4..0x8f97  (211 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LO QUE CAE =====
; ----------------------------------------------------------------------
mueve_lo_que_cae:
	ld hl,0c189h		;8ec4   ; 80h, ya esta puesto lo que cae
	bit 7,(hl)		;8ec7   ; 80h, ya esta puesto lo que cae
	ret z			;8ec9
	ld hl,(0c174h)		;8eca   ; la rutina de lo que cae
	jp (hl)			;8ecd
elige_lo_que_cae:		; Segun el nivel
	ld hl,0c189h		;8ece   ; 80h, ya esta puesto lo que cae
	bit 7,(hl)		;8ed1   ; 80h, ya esta puesto lo que cae
	ret nz			;8ed3
	set 7,(hl)		;8ed4   ; 80h, ya esta puesto lo que cae
	ld a,(0c186h)		;8ed6   ; el nivel, de 0 a 15
	sla a		;8ed9
	ld c,a			;8edb
	ld b,000h		;8edc
	ld hl,08fb7h		;8ede   ; como cae en cada nivel
	add hl,bc			;8ee1
	ld a,(hl)			;8ee2
	ld (0c174h),a		;8ee3   ; la rutina de lo que cae
	inc hl			;8ee6
	ld a,(hl)			;8ee7
	ld (0c175h),a		;8ee8   ; la rutina de lo que cae
	ld a,02ch		;8eeb
	ld (0c162h),a		;8eed   ; su dibujo
	ld hl,08f97h		;8ef0   ; que cae en cada nivel
	add hl,bc			;8ef3
	ld e,(hl)			;8ef4
	inc hl			;8ef5
	ld d,(hl)			;8ef6
	ex de,hl			;8ef7
	push hl			;8ef8
	ld de,02160h		;8ef9   ; el dibujo 44 de los sprites, en la tabla de 2000h
	ld bc,00020h		;8efc   ; 32 bytes
	call copia_a_la_VRAM		;8eff   ; De HL a DE, BC bytes, sin usar la BIOS
	pop hl			;8f02
	ld bc,000c0h		;8f03
	add hl,bc			;8f06
	ld de,02960h		;8f07   ; el dibujo 44 de los sprites, en la tabla de 2800h
	ld bc,00020h		;8f0a   ; 32 bytes
	jp copia_a_la_VRAM		;8f0d   ; De HL a DE, BC bytes, sin usar la BIOS
cae_el_ladrillo:
	ld a,(0c186h)		;8f10   ; el nivel, de 0 a 15
	cp 002h		;8f13   ; en los dos primeros niveles, nada
	ret c			;8f15
	ld a,(0c160h)		;8f16   ; la linea del ladrillo que cae; E0h, no hay
	cp 0e0h		;8f19   ; no hay ninguno
	jr z,cuanto_falta_para_otro		;8f1b
	ld a,(0c1ceh)		;8f1d   ; lo que queda de apartarse el ladrillo
	or a			;8f20
	jr z,otro_punto_hacia_abajo		;8f21
	ld hl,0c1ceh		;8f23   ; lo que queda de apartarse el ladrillo
	dec (hl)			;8f26   ; lo que queda de apartarse el ladrillo
	ld hl,0c161h		;8f27   ; su columna
	ld a,(0c195h)		;8f2a   ; la columna del escalador
	cp (hl)			;8f2d   ; su columna
	jr c,se_aparta_a_la_derecha		;8f2e
	dec (hl)			;8f30   ; su columna
	ret			;8f31
se_aparta_a_la_derecha:
	inc (hl)			;8f32
	ret			;8f33
otro_punto_hacia_abajo:
	ld hl,0c160h		;8f34   ; la linea del ladrillo que cae; E0h, no hay
	inc (hl)			;8f37   ; la linea del ladrillo que cae; E0h, no hay
	ld hl,0c1d0h		;8f38   ; el tono del ladrillo que cae
	ld a,(hl)			;8f3b   ; el tono del ladrillo que cae
	or a			;8f3c
	ret z			;8f3d
	ld a,(hl)			;8f3e   ; el tono del ladrillo que cae
	inc (hl)			;8f3f   ; el tono del ladrillo que cae
	srl a		;8f40   ; entre 8
	srl a		;8f42
	srl a		;8f44
	ld hl,0c179h		;8f46   ; el tono de la voz B, entre dieciseis
	ld (hl),a			;8f49   ; el tono de la voz B, entre dieciseis
	inc hl			;8f4a
	ld (hl),080h		;8f4b
	ret			;8f4d
cuanto_falta_para_otro:
	ld a,(0c187h)		;8f4e   ; el piso que asoma por arriba
	cp 036h		;8f51   ; arriba del todo, ninguno
	ret nc			;8f53
	ld hl,0c1cfh		;8f54   ; lo que falta para otro ladrillo
	dec (hl)			;8f57   ; lo que falta para otro ladrillo
	ret nz			;8f58
	ld a,(0c186h)		;8f59   ; el nivel, de 0 a 15
	cp 006h		;8f5c   ; cuanto mas nivel, mas a menudo
	jr c,solo_si_esta_quieto		;8f5e
	ld (hl),0c0h		;8f60   ; lo que falta para otro ladrillo
	cp 009h		;8f62
	jr c,solo_si_esta_quieto		;8f64
	ld (hl),080h		;8f66
	cp 00ch		;8f68
	jr c,solo_si_esta_quieto		;8f6a
	ld (hl),050h		;8f6c
solo_si_esta_quieto:
	ld a,(0c198h)		;8f6e   ; que hace: bit 0 cae, 4 encoge las piernas, 5 izquierda, 6 derecha, 7 trepa
	and 061h		;8f71   ; moviendose o cayendo
	jr z,sale_uno		;8f73   ; Justo encima de el
	inc (hl)			;8f75
	ret			;8f76
sale_uno:		; Justo encima de el
	ld a,(0c195h)		;8f77   ; la columna del escalador
	ld (0c161h),a		;8f7a   ; su columna
	ld a,050h		;8f7d
	ld (0c1d0h),a		;8f7f   ; el tono del ladrillo que cae
	xor a			;8f82
	ld (0c160h),a		;8f83   ; la linea del ladrillo que cae; E0h, no hay
	ld a,(0c172h)		;8f86   ; el azar
	and 00fh		;8f89
	ld c,a			;8f8b
	ld b,000h		;8f8c
	ld hl,091c5h		;8f8e   ; colores de los bichos
	add hl,bc			;8f91
	ld a,(hl)			;8f92
	ld (0c163h),a		;8f93   ; su color
	ret			;8f96

; ----------------------------------------------------------------------
; DATOS que_cae_en_cada_nivel: Direcciones de su dibujo
;   0x8f97..0x8fb7  (32 bytes)
DATA_que_cae_en_cada_nivel:
	defb 0d7h,08fh,0d7h,08fh,0d7h,08fh,0f7h,08fh,0f7h,08fh,0f7h,08fh,017h,090h,017h,090h	; 8f97  ................
	defb 017h,090h,037h,090h,037h,090h,037h,090h,057h,090h,057h,090h,057h,090h,077h,090h	; 8fa7  ..7.7.7.W.W.W.w.

; ----------------------------------------------------------------------
; DATOS como_cae_en_cada_nivel: Dieciseis veces la misma rutina
;   0x8fb7..0x8fd7  (32 bytes)
DATA_como_cae_en_cada_nivel:
	defb 010h,08fh,010h,08fh,010h,08fh,010h,08fh,010h,08fh,010h,08fh,010h,08fh,010h,08fh	; 8fb7  ................
	defb 010h,08fh,010h,08fh,010h,08fh,010h,08fh,010h,08fh,010h,08fh,010h,08fh,010h,08fh	; 8fc7  ................

; ----------------------------------------------------------------------
; DATOS dibujos_de_lo_que_cae: Ladrillos, y en los niveles altos otras cosas;
;   dos posturas cada uno
;   0x8fd7..0x9157  (384 bytes)
DATA_dibujos_de_lo_que_cae:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,03fh,000h,0feh,0feh,0feh,0feh	; 8fd7  ..........?.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,030h,0f0h,0f0h,0f0h,0c0h,000h	; 8fe7  ..........0.....
	defb 000h,000h,000h,01eh,03dh,07bh,07ah,0f4h,0f4h,0f5h,0f7h,0f7h,07bh,07ah,03dh,01eh	; 8ff7  ....={z.....{z=.
	defb 000h,000h,000h,0e0h,0d0h,088h,0d8h,0dch,07ch,0f4h,0c4h,064h,068h,038h,070h,0e0h	; 9007  ........|..dh8p.
	defb 000h,000h,000h,000h,000h,000h,018h,039h,039h,00eh,00fh,007h,003h,000h,000h,000h	; 9017  .......99.......
	defb 000h,006h,00eh,01eh,03ch,078h,0f0h,0e0h,0c0h,000h,000h,060h,0c0h,000h,000h,000h	; 9027  ....<x.....`....
	defb 0ffh,040h,0bfh,0bfh,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0bfh,0bch,0b6h,0beh,07fh	; 9037  .@..............
	defb 0feh,001h,0ffh,0ffh,003h,003h,063h,01bh,003h,003h,003h,0ffh,04bh,0d3h,0dbh,0ffh	; 9047  ......c.....K...
	defb 07fh,0c2h,09fh,09fh,09eh,09fh,0c0h,0ffh,06fh,067h,03fh,007h,001h,03fh,037h,038h	; 9057  ........og?..?78
	defb 0feh,043h,0f9h,0f9h,079h,0f9h,003h,0ffh,0feh,0feh,0fch,0e0h,0c0h,040h,0c0h,000h	; 9067  .C..y........@..
	defb 003h,005h,005h,01bh,03bh,00fh,01fh,025h,05ah,05ah,025h,01fh,00fh,00fh,03eh,03fh	; 9077  ....;..%ZZ%...>?
	defb 0c0h,0e0h,0f0h,0f8h,0fch,0f0h,0f8h,0f4h,0f2h,0f2h,0f4h,0f8h,0f0h,0f0h,00ch,0fch	; 9087  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0feh,0feh,0feh,0feh,000h,03fh,00fh	; 9097  ..............?.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0f0h,0f0h,0f0h,030h,0c0h	; 90a7  ..............0.
	defb 000h,000h,000h,01eh,03dh,07ah,07bh,0f7h,0f7h,0f5h,0f4h,0f4h,07ah,07bh,03dh,01eh	; 90b7  ....=z{.....z{=.
	defb 000h,000h,000h,0e0h,030h,078h,068h,064h,0c4h,0f4h,07ch,0dch,0d8h,0c8h,090h,0d0h	; 90c7  ....0xhd..|.....
	defb 000h,070h,078h,03ch,01eh,00fh,007h,003h,001h,000h,000h,003h,003h,001h,000h,000h	; 90d7  .px<............
	defb 000h,000h,000h,000h,000h,010h,098h,088h,0b8h,070h,070h,0e0h,080h,080h,000h,000h	; 90e7  .........pp.....
	defb 0ffh,040h,0bfh,0bfh,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0b0h,0bfh,0bch,0b6h,0beh,07fh	; 90f7  .@..............
	defb 0feh,001h,0ffh,0ffh,003h,003h,01bh,063h,003h,003h,003h,0ffh,04bh,0d3h,0dbh,0ffh	; 9107  .......c....K...
	defb 07fh,0c2h,09fh,09fh,09eh,09fh,0c0h,0ffh,06fh,067h,03fh,007h,001h,03fh,037h,038h	; 9117  ........og?..?78
	defb 0feh,043h,0f9h,0f9h,079h,0f9h,003h,0ffh,0feh,0feh,0fch,0e0h,0c0h,040h,0c0h,000h	; 9127  .C..y........@..
	defb 003h,006h,00eh,01dh,03dh,00fh,00fh,012h,02dh,02dh,012h,00fh,00fh,00fh,03fh,03fh	; 9137  ....=...--....??
	defb 0c0h,0e0h,0f0h,0f8h,0fch,0f0h,0f0h,0f8h,074h,074h,0f8h,0f0h,0f0h,0f0h,00ch,0fch	; 9147  ........tt......

; ----------------------------------------------------------------------
; DATOS ruido_de_fondo: Sube y baja
;   0x9157..0x9177  (32 bytes)
DATA_ruido_de_fondo:
	defb 00dh,00dh,00eh,00eh,00fh,00fh,010h,010h,011h,011h,012h,012h,013h,013h,014h,014h	; 9157  ................
	defb 013h,013h,012h,012h,011h,011h,010h,010h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch	; 9167  ................

; ----------------------------------------------------------------------
; DATOS como_se_mueven: Cinco rutinas
;   0x9177..0x9181  (10 bytes)
DATA_como_se_mueven:
	defb 00ch,08dh,047h,08dh,011h,08dh,052h,08dh,00ch,08dh	; 9177  ..G...R...

; ----------------------------------------------------------------------
; DATOS velocidad_por_nivel: Cada cuantos cuadros: de 8 a 2
;   0x9181..0x9191  (16 bytes)
DATA_velocidad_por_nivel:
	defb 008h,007h,007h,006h,006h,005h,005h,004h,004h,003h,003h,002h,002h,002h,002h,002h	; 9181  ................

; ----------------------------------------------------------------------
; DATOS colores_del_marco
;   0x9191..0x9199  (8 bytes)
DATA_colores_del_marco:
	defb 06fh,04fh,0cfh,0afh,08fh,05fh,02fh,03fh	; 9191  oO..._/?

; ----------------------------------------------------------------------
; DATOS colores_del_marcador
;   0x9199..0x91a1  (8 bytes)
DATA_colores_del_marcador:
	defb 090h,050h,030h,080h,030h,060h,040h,070h	; 9199  .P0.0`@p

; ----------------------------------------------------------------------
; DATOS como_se_mueve_cada_uno: De 1 a 3
;   0x91a1..0x91b1  (16 bytes)
DATA_como_se_mueve_cada_uno:
	defb 001h,001h,001h,002h,002h,002h,002h,003h,003h,002h,003h,002h,002h,003h,003h,002h	; 91a1  ................

; ----------------------------------------------------------------------
; DATOS dibujo_de_cada_bicho
;   0x91b1..0x91c1  (16 bytes)
DATA_dibujo_de_cada_bicho:
	defb 0b0h,0b4h,0b8h,0bch,0c0h,0c4h,0c8h,0cch,0d0h,0d4h,0d8h,0dch,0e0h,0e4h,0e8h,0dch	; 91b1  ................

; ----------------------------------------------------------------------
; DATOS dibujo_de_cada_premio
;   0x91c1..0x91c5  (4 bytes)
DATA_dibujo_de_cada_premio:
	defb 0f0h,0f4h,0f8h,0fch	; 91c1

; ----------------------------------------------------------------------
; DATOS colores_de_los_bichos
;   0x91c5..0x91d4  (15 bytes)
DATA_colores_de_los_bichos:
	defb 002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,003h,005h,009h	; 91c5  ...............

; ----------------------------------------------------------------------
; DATOS bit_de_cada_viga
;   0x91d4..0x91da  (6 bytes)
DATA_bit_de_cada_viga:
	defb 00dh,001h,002h,004h,008h,010h	; 91d4

; ----------------------------------------------------------------------
; DATOS tono_de_cada_paso
;   0x91da..0x91de  (4 bytes)
DATA_tono_de_cada_paso:
	defb 010h,00ah,010h,00dh	; 91da

; ----------------------------------------------------------------------
; DATOS sprites_al_empezar
;   0x91de..0x921e  (64 bytes)
DATA_sprites_al_empezar:
	defb 0f6h,0dfh,000h,000h,0f6h,0efh,000h,000h,0f6h,000h,000h,000h,0f6h,010h,000h,000h	; 91de  ................
	defb 006h,0dfh,000h,000h,006h,0efh,000h,000h,006h,000h,000h,000h,006h,010h,000h,000h	; 91ee  ................
	defb 0b6h,0dfh,000h,000h,0b6h,0efh,000h,000h,0b6h,000h,000h,000h,0b6h,010h,000h,000h	; 91fe  ................
	defb 06fh,07ch,050h,00bh,06fh,07ch,054h,00dh,07fh,07ch,058h,00fh,07fh,07ch,05ch,007h	; 920e  o|P.o|T..|X..|\.

; ----------------------------------------------------------------------
; DATOS posturas_del_escalador: Diecisiete, con cuatro sprites cada una
;   0x921e..0x9262  (68 bytes)
DATA_posturas_del_escalador:
	defb 0a0h,090h,0a0h,090h,0a0h,090h,0a0h,090h,050h,060h,070h,080h,0a0h,050h,0a0h,050h	; 921e  ........P`p..P.P
	defb 050h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,054h,064h,074h,084h,0a4h,054h,0a4h	; 922e  P........Tdt..T.
	defb 054h,054h,0a8h,098h,0a8h,098h,048h,048h,048h,048h,058h,068h,078h,088h,048h,068h	; 923e  TT....HHHHXhx.Hh
	defb 0a8h,098h,058h,0ach,09ch,0ach,09ch,04ch,04ch,04ch,04ch,05ch,06ch,07ch,08ch,04ch	; 924e  ..X....LLLL\l|.L
	defb 06ch,0ach,09ch,05ch	; 925e

; ----------------------------------------------------------------------
; DATOS dibujos_de_los_sprites
;   0x9262..0x9822  (1472 bytes)
DATA_dibujos_de_los_sprites:
	defb 003h,000h,000h,040h,040h,020h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9262  ...@@ ..........
	defb 0e0h,000h,000h,001h,001h,002h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9272  ................
	defb 018h,01ch,03fh,03fh,03bh,039h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9282  ..??;9..........
	defb 00ch,01ch,0feh,0feh,0eeh,0ceh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9292  ................
	defb 000h,000h,000h,000h,001h,003h,003h,003h,003h,001h,000h,000h,000h,000h,000h,000h	; 92a2  ................
	defb 000h,018h,010h,000h,0c0h,0e0h,0e0h,0e0h,0e0h,0c0h,000h,000h,000h,000h,000h,000h	; 92b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,03fh,03fh,077h,073h,03fh,00fh	; 92c2  ..........??ws?.
	defb 000h,00ch,00ch,00ch,00eh,006h,006h,006h,00eh,0fch,0fch,0f8h,0f8h,0f0h,0f0h,0e0h	; 92d2  ................
	defb 003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01eh,03ch,000h	; 92e2  ..............<.
	defb 0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03ch,01eh,000h	; 92f2  .............<..
	defb 000h,000h,007h,007h,007h,00fh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,000h,000h	; 9302  ................
	defb 000h,000h,0f0h,0f0h,0f0h,078h,038h,038h,038h,038h,038h,038h,038h,038h,000h,000h	; 9312  .....x88888888..
	defb 000h,000h,000h,000h,031h,033h,003h,003h,003h,001h,000h,000h,000h,000h,000h,000h	; 9322  ....13..........
	defb 000h,000h,000h,000h,0c0h,0e0h,0e0h,0e0h,0f8h,0d8h,000h,000h,000h,000h,000h,000h	; 9332  ................
	defb 000h,000h,000h,000h,000h,060h,060h,0e0h,0e0h,07fh,03fh,00fh,00fh,007h,007h,003h	; 9342  .....``...?.....
	defb 000h,000h,000h,000h,000h,000h,000h,006h,007h,0ffh,0feh,0f8h,0f8h,0f0h,0f0h,0e0h	; 9352  ................
	defb 003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01eh,03ch,000h,000h	; 9362  .............<..
	defb 0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,078h,03ch,000h	; 9372  .............x<.
	defb 000h,000h,007h,01fh,03fh,03eh,038h,038h,01ch,01ch,01ch,01ch,00eh,000h,000h,000h	; 9382  ....?>88........
	defb 000h,000h,0f0h,0f0h,0f8h,078h,038h,038h,078h,070h,070h,070h,070h,070h,000h,000h	; 9392  .....x88xppppp..
	defb 000h,018h,008h,000h,003h,007h,007h,007h,007h,003h,000h,000h,000h,000h,000h,000h	; 93a2  ................
	defb 000h,000h,000h,000h,080h,0c0h,0c0h,0c0h,0c0h,080h,000h,000h,000h,000h,000h,000h	; 93b2  ................
	defb 000h,030h,030h,030h,070h,060h,060h,060h,070h,03fh,03fh,01fh,01fh,00fh,00fh,007h	; 93c2  .000p```p??.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0f8h,0fch,0fch,0eeh,0ceh,0fch,0f0h	; 93d2  ................
	defb 007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03ch,078h,000h	; 93e2  .............<x.
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,078h,03ch,000h	; 93f2  .............x<.
	defb 000h,000h,00fh,00fh,00fh,01eh,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,000h,000h	; 9402  ................
	defb 000h,000h,0e0h,0e0h,0e0h,0f0h,070h,070h,070h,070h,070h,070h,070h,070h,000h,000h	; 9412  ......pppppppp..
	defb 000h,000h,000h,000h,003h,007h,007h,007h,01fh,01bh,000h,000h,000h,000h,000h,000h	; 9422  ................
	defb 000h,000h,000h,000h,08ch,0cch,0c0h,0c0h,0c0h,080h,000h,000h,000h,000h,000h,000h	; 9432  ................
	defb 000h,000h,000h,000h,000h,000h,000h,060h,0e0h,0ffh,07fh,01fh,01fh,00fh,00fh,007h	; 9442  .......`........
	defb 000h,000h,000h,000h,000h,006h,006h,007h,007h,0feh,0fch,0f0h,0f0h,0e0h,0e0h,0c0h	; 9452  ................
	defb 007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01eh,03ch,000h	; 9462  ..............<.
	defb 0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,078h,03ch,000h,000h	; 9472  ............x<..
	defb 000h,000h,00fh,00fh,01fh,01eh,01ch,01ch,01eh,00eh,00eh,00eh,00eh,00eh,000h,000h	; 9482  ................
	defb 000h,000h,0e0h,0f8h,0fch,07ch,01ch,01ch,038h,038h,038h,038h,070h,000h,000h,000h	; 9492  .....|..8888p...
	defb 000h,00ch,004h,000h,001h,003h,003h,003h,003h,001h,000h,000h,000h,000h,000h,000h	; 94a2  ................
	defb 000h,018h,010h,000h,0c0h,0e0h,0e0h,0e0h,0e0h,0c0h,000h,000h,000h,000h,000h,000h	; 94b2  ................
	defb 000h,018h,018h,018h,038h,030h,030h,030h,038h,01fh,01fh,00fh,00fh,007h,007h,003h	; 94c2  ....80008.......
	defb 000h,00ch,00ch,00ch,00eh,006h,006h,006h,00eh,0fch,0fch,0f8h,0f8h,0f0h,0f0h,0e0h	; 94d2  ................
	defb 003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,01ch,018h,000h	; 94e2  ................
	defb 0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,078h,01ch,00ch,000h	; 94f2  ............x...
	defb 000h,000h,007h,007h,00fh,00fh,01eh,01ch,01eh,00eh,00eh,007h,007h,000h,000h,000h	; 9502  ................
	defb 000h,000h,0f0h,0f0h,0f8h,078h,03ch,01ch,03ch,038h,038h,070h,070h,000h,000h,000h	; 9512  .....x<.<88pp...
	defb 000h,060h,060h,000h,001h,003h,003h,003h,003h,001h,000h,000h,000h,000h,000h,000h	; 9522  .``.............
	defb 000h,003h,003h,000h,0c0h,0e0h,0e0h,0e0h,0e0h,0c0h,000h,000h,000h,000h,000h,000h	; 9532  ................
	defb 000h,000h,060h,060h,060h,070h,070h,030h,038h,03fh,01fh,00fh,007h,007h,007h,003h	; 9542  ..```pp08?......
	defb 000h,000h,003h,003h,003h,007h,007h,006h,00eh,0feh,0fch,0f8h,0f0h,0f0h,0f0h,0e0h	; 9552  ................
	defb 003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01eh,03ch,000h,000h	; 9562  .............<..
	defb 0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03ch,01eh,000h,000h	; 9572  ............<...
	defb 000h,000h,003h,007h,00fh,01fh,03eh,038h,03ch,01ch,01ch,00eh,00eh,000h,000h,000h	; 9582  ......>8<.......
	defb 000h,000h,0e0h,0f0h,0f8h,0fch,03eh,00eh,01eh,01ch,01ch,038h,038h,000h,000h,000h	; 9592  ......>....88...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,033h,0cfh,003h	; 95a2  .............3..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0cch,0f3h	; 95b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,00ch,03fh,0c3h,000h	; 95c2  .............?..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,030h,0f0h,0cch,003h	; 95d2  ............0...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,03ch,0cfh,0f0h,0ffh,00ch,030h	; 95e2  ..........<....0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0f0h,0fch,0f3h,00fh,0ffh,030h,0c0h	; 95f2  ..............0.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,030h,00fh,03fh,0ffh,0fch,03fh,00ch,00fh	; 9602  ........0.?..?..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,030h,0f0h,0fch,0cfh,00fh,0fch,030h,03ch	; 9612  ........0.....0<
	defb 000h,000h,000h,000h,000h,000h,000h,0f0h,00ch,003h,00fh,03fh,033h,0f3h,0f3h,03fh	; 9622  ...........?3..?
	defb 000h,000h,000h,000h,000h,000h,000h,00ch,033h,0c0h,0f0h,0cch,0cch,0cfh,0ffh,0fch	; 9632  ........3.......
	defb 000h,000h,000h,000h,000h,000h,000h,00fh,03fh,0f3h,0c3h,0ffh,03fh,00fh,03fh,0cch	; 9642  ........?...?.?.
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,0f0h,03ch,00ch,0fch,0c0h,000h,0fch,000h	; 9652  .........<......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,00ch,003h,03fh,0ffh,0c3h,0c0h	; 9662  ............?...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,0cch,0c3h,0ffh,0fch,0c0h,000h	; 9672  .........0......
	defb 000h,000h,000h,000h,000h,000h,000h,00fh,00fh,03fh,00ch,00ch,03fh,0ffh,0c3h,0f3h	; 9682  .........?..?...
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,030h,0f0h,000h,000h,0fch,0ffh,00ch,0cfh	; 9692  ........0.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,03fh,03fh,03ch,00fh,03fh,033h,0c3h	; 96a2  .........??<.?3.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0f0h,0fch,03ch,0fch,030h,0fch,030h,00ch	; 96b2  ..........<.0.0.
	defb 000h,000h,000h,000h,000h,000h,000h,003h,00ch,00fh,0c3h,0ffh,03fh,00fh,00fh,0ffh	; 96c2  ............?...
	defb 000h,000h,000h,000h,000h,000h,000h,0f0h,0cch,0fch,0f0h,0ffh,0f3h,0f0h,0f0h,0c0h	; 96d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,03fh,0ffh,0ffh,0cch,0cch	; 96e2  ...........?....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0f0h,0ffh,0cch,0cch	; 96f2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,00ch,00ch,003h,033h,0cfh,003h	; 9702  .............3..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0f0h,0f0h,0c0h,0c0h,0cch,0f3h	; 9712  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,003h,003h,00fh,03fh,0cch,0ffh,03fh	; 9722  ............?..?
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,030h,0fch,0cch,0ffh,0fch	; 9732  ...........0....
	defb 000h,000h,000h,000h,000h,000h,000h,003h,03fh,0cfh,0f3h,03fh,003h,033h,0cch,000h	; 9742  ........?..?.3..
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,0fch,03fh,0cfh,0fch,0c0h,0c0h,03ch,003h	; 9752  .........?....<.
	defb 000h,000h,000h,000h,000h,000h,000h,003h,03ch,00fh,003h,003h,00fh,033h,0c3h,033h	; 9762  ........<....3.3
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,03ch,030h,0c3h,0cch,0f0h,0c0h,0c0h,030h	; 9772  ........<0.....0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,0f0h	; 9782  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0cch,0fch	; 9792  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,00fh,03fh,03ch,03fh,000h	; 97a2  ............?<?.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0ffh,0f3h,0ffh,0fch,0fch,0fch	; 97b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,03fh,03fh,03fh,00fh,003h,00fh,03fh	; 97c2  .........???...?
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0f0h,00ch,00ch,00ch,030h,0c0h,0f0h,0fch	; 97d2  ............0...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,030h,003h,000h,00fh,03ch,0ffh	; 97e2  ..........0...<.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,00ch,030h,000h,0f0h,03ch,0ffh	; 97f2  ...........0..<.
	defb 000h,000h,000h,000h,000h,000h,000h,003h,0ffh,003h,03fh,0f0h,0c0h,0c3h,0f0h,03fh	; 9802  ..........?....?
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0c0h,0c0h,0fch,00fh,0c3h,003h,00fh,0fch	; 9812  ................

; ----------------------------------------------------------------------
; DATOS letrero_del_titulo_en_el_marcador: "Squish'em"
;   0x9822..0x982b  (9 bytes)
DATA_letrero_del_titulo_en_el_marcador:
	defb 00bh,00ch,00dh,00eh,00fh,018h,019h,01ah,01bh	; 9822  .........

; ----------------------------------------------------------------------
; DATOS colores_de_los_caracteres
;   0x982b..0x9834  (9 bytes)
DATA_colores_de_los_caracteres:
	defb 0f4h,0f4h,074h,0f4h,0f1h,06fh,06fh,090h,0f0h	; 982b  ..t..oo..

; ----------------------------------------------------------------------
; DATOS dibujos_de_los_caracteres
;   0x9834..0x9a54  (544 bytes)
DATA_dibujos_de_los_caracteres:
	defb 000h,07fh,041h,041h,043h,043h,043h,07fh,000h,004h,004h,004h,00ch,00ch,00ch,00ch	; 9834  ..AACCC.........
	defb 000h,07fh,041h,001h,07fh,060h,060h,07fh,000h,07eh,042h,002h,03fh,003h,043h,07fh	; 9844  ..A..``..~B.?.C.
	defb 000h,042h,042h,042h,07fh,006h,006h,006h,000h,07fh,040h,040h,07fh,003h,043h,07fh	; 9854  .BBB......@@..C.
	defb 000h,07fh,041h,040h,07fh,043h,043h,07fh,000h,03fh,001h,001h,003h,003h,003h,003h	; 9864  ..A@.CC..?......
	defb 000h,03eh,022h,022h,07fh,043h,043h,07fh,000h,07fh,041h,041h,07fh,003h,003h,003h	; 9874  .>"".CC...AA....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,078h,084h,080h,078h,004h,084h,078h	; 9884  .........x..x..x
	defb 000h,000h,000h,078h,084h,0b4h,0cch,07ah,000h,000h,000h,088h,088h,088h,088h,074h	; 9894  ...x...z.......t
	defb 000h,000h,000h,0f8h,020h,020h,020h,0f8h,000h,000h,000h,078h,080h,070h,008h,0f0h	; 98a4  ....   ....x.p..
	defb 0ffh,0ffh,000h,0ffh,000h,000h,0ffh,000h,000h,0ffh,000h,000h,0ffh,000h,0ffh,0ffh	; 98b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,018h,07eh,05ah,03ch,024h,024h	; 98c4  ...........~Z<$$
	defb 000h,003h,004h,004h,007h,00fh,03bh,029h,06ch,06ch,0eeh,0eeh,0eeh,0efh,0eeh,0ffh	; 98d4  ......;)ll......
	defb 000h,080h,040h,078h,0e4h,0e4h,0e2h,0c2h,001h,021h,001h,00fh,071h,08fh,070h,080h	; 98e4  ..@x.....!..q.p.
	defb 000h,080h,080h,080h,0f0h,088h,088h,088h,000h,060h,070h,010h,020h,000h,000h,000h	; 98f4  .........`p. ...
	defb 000h,000h,000h,078h,084h,0f8h,080h,07ch,000h,000h,000h,0a8h,054h,054h,054h,054h	; 9904  ...x...|....TTTT
	defb 000h,080h,080h,080h,080h,080h,080h,0fch,000h,000h,000h,084h,084h,084h,048h,030h	; 9914  ..............H0
	defb 000h,010h,010h,010h,010h,010h,010h,010h,000h,000h,000h,000h,000h,000h,000h,000h	; 9924  ................
	defb 078h,080h,080h,080h,09ch,084h,084h,078h,000h,000h,000h,078h,004h,07ch,084h,07ch	; 9934  x......x...x.|.|
	defb 000h,000h,000h,0a8h,054h,054h,054h,054h,000h,000h,000h,078h,084h,0f8h,080h,07ch	; 9944  ....TTTT...x...|
	defb 000h,000h,000h,000h,000h,000h,000h,000h,078h,084h,084h,084h,084h,084h,084h,078h	; 9954  ........x......x
	defb 000h,000h,000h,084h,084h,084h,048h,030h,000h,000h,000h,098h,0b4h,0e0h,0c0h,0c0h	; 9964  ......H0........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07fh,07fh,07fh,000h,0feh,0feh,0feh,000h	; 9974  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0feh,0feh,0feh,000h,07fh,07fh,07fh,000h	; 9984  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9994  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 99a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,07fh,07fh,07fh,000h,0feh,0feh,0feh,000h	; 99b4  ................
	defb 07fh,07fh,07fh,000h,0feh,0feh,0feh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 99c4  ................
	defb 0feh,0feh,0feh,000h,07fh,07fh,07fh,000h,0feh,0feh,0feh,000h,07fh,07fh,07fh,000h	; 99d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 99e4  ................
	defb 0ffh,0c1h,0c1h,0d9h,0d9h,0c1h,0c1h,0ffh,000h,062h,062h,062h,062h,062h,062h,062h	; 99f4  .........bbbbbbb
	defb 062h,062h,062h,062h,062h,062h,062h,062h,0ffh,0c1h,0c1h,0d9h,0d9h,0c1h,0c1h,0ffh	; 9a04  bbbbbbbb........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a14  ................
	defb 000h,0ffh,0ffh,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a44  ................

; ----------------------------------------------------------------------
; DATOS colores_del_titulo: Las cuatro franjas
;   0x9a54..0x9a72  (30 bytes)
DATA_colores_del_titulo:
	defb 000h,000h,000h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 9a54  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0d0h,050h,030h,060h	; 9a64  ...........P0`

; ----------------------------------------------------------------------
; DATOS caracteres_del_logotipo: El elefante de Sirius, seis por seis
;   0x9a72..0x9a96  (36 bytes)
DATA_caracteres_del_logotipo:
	defb 080h,081h,082h,083h,084h,085h,086h,087h,088h,089h,08ah,08bh,08ch,08dh,08eh,08fh	; 9a72  ................
	defb 090h,091h,092h,093h,094h,095h,096h,097h,098h,099h,09ah,09bh,09ch,09dh,09eh,09fh	; 9a82  ................
	defb 0a0h,0a1h,0a2h,0a3h	; 9a92

; ----------------------------------------------------------------------
; DATOS letreros_del_titulo: "ASCII CORPORATION PRESENTS", "SIRIUS'
;   SQUISH'EM", "ALL RIGHTS RESERVED", "1983 SIRIUS", "MSX VERSION BY URIAH
;   BARNETT" y "CREATED BY TONY NGO"
;   0x9a96..0x9b10  (122 bytes)
DATA_letreros_del_titulo:
	defb 041h,053h,043h,049h,049h,020h,043h,04fh,052h,050h,04fh,052h,041h,054h,049h,04fh	; 9a96  ASCII CORPORATIO
	defb 04eh,020h,050h,052h,045h,053h,045h,04eh,054h,053h,053h,049h,052h,049h,055h,053h	; 9aa6  N PRESENTSSIRIUS
	defb 05bh,020h,053h,051h,055h,049h,053h,048h,05bh,045h,04dh,041h,04ch,04ch,020h,052h	; 9ab6  [ SQUISH[EMALL R
	defb 049h,047h,048h,054h,053h,020h,052h,045h,053h,045h,052h,056h,045h,044h,05ch,020h	; 9ac6  IGHTS RESERVED\ 
	defb 031h,039h,038h,033h,020h,053h,049h,052h,049h,055h,053h,04dh,053h,058h,020h,056h	; 9ad6  1983 SIRIUSMSX V
	defb 045h,052h,053h,049h,04fh,04eh,020h,042h,059h,020h,055h,052h,049h,041h,048h,020h	; 9ae6  ERSION BY URIAH 
	defb 042h,041h,052h,04eh,045h,054h,054h,043h,052h,045h,041h,054h,045h,044h,020h,042h	; 9af6  BARNETTCREATED B
	defb 059h,020h,054h,04fh,04eh,059h,020h,04eh,047h,04fh	; 9b06  Y TONY NGO

; ----------------------------------------------------------------------
; DATOS dibujos_del_titulo: El logotipo y las letras
;   0x9b10..0x9e58  (840 bytes)
DATA_dibujos_del_titulo:
	defb 000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h,000h,080h	; 9b10  ................
	defb 001h,001h,001h,001h,002h,004h,078h,088h,080h,080h,080h,080h,040h,020h,01eh,011h	; 9b20  ......x.....@ ..
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,0f0h	; 9b30  ................
	defb 010h,020h,026h,029h,020h,020h,020h,010h,042h,02ch,030h,040h,0c0h,040h,048h,047h	; 9b40  . &)   .B,0@.@HG
	defb 024h,052h,074h,000h,000h,007h,078h,080h,024h,04ah,02eh,000h,000h,0e0h,01eh,001h	; 9b50  $Rt...x.$J......
	defb 0c2h,034h,00ch,002h,003h,002h,012h,0e2h,008h,004h,064h,094h,004h,004h,004h,008h	; 9b60  .4........d.....
	defb 010h,010h,008h,007h,000h,000h,001h,002h,030h,04eh,041h,080h,001h,0feh,000h,000h	; 9b70  ........0NA.....
	defb 00ch,003h,0c0h,020h,01eh,001h,080h,001h,030h,0c0h,003h,005h,078h,080h,000h,010h	; 9b80  ... ....0...x...
	defb 00ch,072h,082h,001h,080h,07eh,001h,004h,008h,008h,010h,0e0h,000h,000h,080h,040h	; 9b90  .r...~.........@
	defb 004h,005h,008h,008h,010h,010h,020h,010h,020h,00eh,008h,024h,004h,003h,000h,000h	; 9ba0  ...... . ..$....
	defb 008h,000h,040h,000h,000h,000h,0e0h,050h,001h,000h,000h,000h,000h,000h,000h,000h	; 9bb0  ..@....P........
	defb 009h,004h,002h,002h,001h,001h,000h,000h,020h,010h,010h,010h,008h,008h,090h,090h	; 9bc0  ........ .......
	defb 008h,007h,000h,000h,000h,000h,000h,000h,002h,0feh,081h,080h,040h,020h,010h,008h	; 9bd0  ............@ ..
	defb 030h,010h,010h,0e0h,000h,00dh,00ah,008h,000h,000h,000h,020h,0c0h,040h,040h,040h	; 9be0  0.......... .@@@
	defb 001h,011h,002h,00ch,010h,030h,049h,052h,010h,010h,020h,040h,040h,080h,000h,000h	; 9bf0  .....0IR.. @@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,002h,002h,002h,001h,002h,004h,003h	; 9c00  ................
	defb 008h,008h,008h,038h,010h,018h,0e8h,0f0h,040h,040h,045h,04ah,021h,020h,02eh,01fh	; 9c10  ...8....@@EJ! ..
	defb 09ch,080h,000h,000h,000h,087h,041h,0c1h,000h,000h,000h,000h,000h,0dfh,015h,015h	; 9c20  ......A.........
	defb 040h,020h,010h,000h,000h,000h,000h,000h,070h,088h,098h,0a8h,0c8h,088h,070h,000h	; 9c30  @ ......p.....p.
	defb 020h,060h,020h,020h,020h,020h,070h,000h,070h,088h,008h,030h,040h,080h,0f8h,000h	; 9c40   `    p.p..0@...
	defb 0f8h,008h,010h,030h,008h,088h,070h,000h,010h,030h,050h,090h,0f8h,010h,010h,000h	; 9c50  ...0..p..0P.....
	defb 0f8h,080h,0f0h,008h,008h,088h,070h,000h,038h,040h,080h,0f0h,088h,088h,070h,000h	; 9c60  ......p.8@....p.
	defb 0f8h,008h,010h,020h,040h,040h,040h,000h,070h,088h,088h,070h,088h,088h,070h,000h	; 9c70  ... @@@.p..p..p.
	defb 070h,088h,088h,078h,008h,010h,0e0h,000h,020h,050h,088h,088h,0f8h,088h,088h,000h	; 9c80  p..x.... P......
	defb 0f0h,088h,088h,0f0h,088h,088h,0f0h,000h,070h,088h,080h,080h,080h,088h,070h,000h	; 9c90  ........p.....p.
	defb 0f0h,088h,088h,088h,088h,088h,0f0h,000h,0f8h,080h,080h,0f0h,080h,080h,0f8h,000h	; 9ca0  ................
	defb 0f8h,080h,080h,0f0h,080h,080h,080h,000h,078h,080h,080h,080h,098h,088h,078h,000h	; 9cb0  ........x.....x.
	defb 088h,088h,088h,0f8h,088h,088h,088h,000h,070h,020h,020h,020h,020h,020h,070h,000h	; 9cc0  ........p     p.
	defb 008h,008h,008h,008h,008h,088h,070h,000h,088h,090h,0a0h,0c0h,0a0h,090h,088h,000h	; 9cd0  ......p.........
	defb 080h,080h,080h,080h,080h,080h,0f8h,000h,088h,0d8h,0a8h,0a8h,088h,088h,088h,000h	; 9ce0  ................
	defb 088h,088h,0c8h,0a8h,098h,088h,088h,000h,070h,088h,088h,088h,088h,088h,070h,000h	; 9cf0  ........p.....p.
	defb 0f0h,088h,088h,0f0h,080h,080h,080h,000h,070h,088h,088h,088h,0a8h,090h,068h,000h	; 9d00  ........p.....h.
	defb 0f0h,088h,088h,0f0h,0a0h,090h,088h,000h,070h,088h,080h,070h,008h,088h,070h,000h	; 9d10  ........p..p..p.
	defb 0f8h,020h,020h,020h,020h,020h,020h,000h,088h,088h,088h,088h,088h,088h,070h,000h	; 9d20  .      .......p.
	defb 088h,088h,088h,088h,088h,050h,020h,000h,088h,088h,088h,0a8h,0a8h,0d8h,088h,000h	; 9d30  .....P .........
	defb 088h,088h,050h,020h,050h,088h,088h,000h,088h,088h,050h,020h,020h,020h,020h,000h	; 9d40  ..P P.....P    .
	defb 0f8h,008h,010h,020h,040h,080h,0f8h,000h,010h,020h,040h,000h,000h,000h,000h,000h	; 9d50  ... @.... @.....
	defb 07eh,081h,0bdh,0a1h,0a1h,0bdh,081h,07eh,000h,000h,000h,000h,020h,020h,040h,000h	; 9d60  ~......~....  @.
	defb 005h,0ffh,000h,0ffh,000h,0ffh,08ah,0f7h,04ch,03fh,000h,0ffh,000h,0ffh,008h,0efh	; 9d70  ........L?......
	defb 011h,0ffh,000h,0ffh,000h,0ffh,030h,0ffh,03fh,0fbh,000h,0ffh,000h,0ffh,014h,0c1h	; 9d80  ......0.?.......
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,009h,0dfh,000h,0ffh,000h,0ffh,0dah,0ffh	; 9d90  ................
	defb 044h,0f5h,000h,0ffh,000h,0ffh,044h,0ffh,065h,0dfh,000h,0ffh,000h,0ffh,01fh,0f5h	; 9da0  D.....D.e.......
	defb 077h,0deh,000h,0ffh,000h,0ffh,09dh,0ffh,0e1h,0b2h,000h,0ffh,000h,0ffh,0edh,0ffh	; 9db0  w...............
	defb 006h,0f7h,000h,0ffh,000h,0ffh,058h,0bah,028h,0d7h,000h,0ffh,000h,0ffh,040h,0efh	; 9dc0  ......X.(.....@.
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,036h,0beh,000h,0ffh,000h,0ffh,049h,0ffh	; 9dd0  ........6.....I.
	defb 004h,0ffh,000h,0ffh,000h,0ffh,04dh,06fh,02fh,0b9h,000h,0ffh,000h,0ffh,05ah,0f3h	; 9de0  ......Mo/.....Z.
	defb 00dh,0fbh,000h,0ffh,000h,0ffh,06ch,0fbh,00bh,0feh,000h,0ffh,000h,0ffh,02fh,0efh	; 9df0  ......l......./.
	defb 017h,0ffh,000h,0ffh,000h,0ffh,0c2h,0ffh,0eah,053h,000h,0ffh,000h,0ffh,0dch,0ffh	; 9e00  .........S......
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,011h,0bbh,000h,0ffh,000h,0ffh,04bh,0ffh	; 9e10  ..............K.
	defb 0c5h,0ffh,000h,0ffh,000h,0ffh,089h,0efh,04ah,0ffh,000h,0ffh,000h,0ffh,04bh,0ffh	; 9e20  ........J.....K.
	defb 017h,0f7h,000h,0ffh,000h,0ffh,043h,0feh,0aah,0f7h,000h,0ffh,000h,0ffh,069h,0fbh	; 9e30  ......C.......i.
	defb 011h,0ffh,000h,0ffh,000h,0ffh,008h,0f7h,082h,0d7h,000h,0ffh,000h,0ffh,061h,0e8h	; 9e40  ..............a.
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	; 9e50  ........

; ======================================================================
; CODIGO 0x9e58..0xa109  (689 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL TITULO =====
; ----------------------------------------------------------------------
prepara_el_video_del_titulo:
	ld hl,00000h		;9e58
	ld bc,04000h		;9e5b
	xor a			;9e5e
	call 00056h		;9e5f   ; BIOS FILVRM - Fills VRAM with value
	ld bc,00000h		;9e62   ; registro 0 del chip de video
	call 00047h		;9e65   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,08001h		;9e68   ; pantalla apagada
	call 00047h		;9e6b   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00602h		;9e6e   ; registro 2 del chip de video
	call 00047h		;9e71   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,08003h		;9e74
	call 00047h		;9e77   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00004h		;9e7a   ; registro 4 del chip de video
	call 00047h		;9e7d   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,03605h		;9e80
	call 00047h		;9e83   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00706h		;9e86   ; registro 6 del chip de video
	call 00047h		;9e89   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00007h		;9e8c   ; registro 7 del chip de video
	jp 00047h		;9e8f   ; BIOS WRTVDP - Writes data in the VDP-register
otros_seis_caracteres:
	push hl			;9e92
	push de			;9e93
	ld bc,00006h		;9e94
	call 0005ch		;9e97   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;9e9a
	ld bc,00020h		;9e9b   ; un renglon de la pantalla
	add hl,bc			;9e9e
	pop de			;9e9f
	ex de,hl			;9ea0
	ld bc,00006h		;9ea1
	add hl,bc			;9ea4
	ret			;9ea5
espera_el_asterisco:		; O a que pase un rato
	ld b,014h		;9ea6
otra_ronda:
	ld de,01000h		;9ea8
mira_una_tecla:
	push de			;9eab
	push bc			;9eac
	call 0009ch		;9ead   ; BIOS CHSNS - Tests the status of the keyboard buffer
	jr z,es_el_asterisco		;9eb0
	call 0009fh		;9eb2   ; BIOS CHGET - One character input (waiting)
es_el_asterisco:
	cp 02ah		;9eb5
	pop bc			;9eb7
	pop de			;9eb8
	ret z			;9eb9
	dec de			;9eba   ; una espera mas
	ld a,d			;9ebb
	or e			;9ebc
	jr nz,mira_una_tecla		;9ebd
	djnz otra_ronda		;9ebf
	ret			;9ec1
inicio:
	call silencio		;9ec2   ; Los tres sonidos a cero
	ld hl,0c000h		;9ec5   ; el mapa, 72 por 78
	ld de,0c001h		;9ec8
	ld bc,003ffh		;9ecb
	ld (hl),000h		;9ece
	ldir		;9ed0   ; 1023 bytes
	call titulo		;9ed2
	jp prepara_todo		;9ed5
titulo:
	call prepara_el_video_del_titulo		;9ed8
	ld hl,09b10h		;9edb   ; dibujos del titulo
	ld de,00400h		;9ede
	ld bc,00378h		;9ee1
	call 0005ch		;9ee4   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,09a54h		;9ee7   ; colores del titulo
	ld de,02000h		;9eea
	ld bc,0001eh		;9eed
	call 0005ch		;9ef0   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld ix,0c100h		;9ef3   ; el puerto de ordenes del chip de video
	ld b,020h		;9ef7
las_cuatro_franjas:
	ld (ix+000h),0d0h		;9ef9
	ld (ix+020h),0d8h		;9efd
	ld (ix+040h),0e0h		;9f01
	ld (ix+060h),0e8h		;9f05
	inc ix		;9f09
	djnz las_cuatro_franjas		;9f0b
	ld hl,0c100h		;9f0d   ; el puerto de ordenes del chip de video
	ld de,018a0h		;9f10
	ld bc,00080h		;9f13
	call 0005ch		;9f16   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,09a72h		;9f19   ; caracteres del logotipo
	ld de,0186eh		;9f1c
	ld b,006h		;9f1f
otra_linea_del_logotipo:
	push bc			;9f21
	call otros_seis_caracteres		;9f22   ; del elefante
	pop bc			;9f25
	djnz otra_linea_del_logotipo		;9f26
	ld hl,09a96h		;9f28   ; letreros del titulo
	ld de,01943h		;9f2b
	ld bc,0001ah		;9f2e
	call escribe_con_sus_letras		;9f31   ; letra a letra
	ld hl,09ab0h		;9f34
	ld de,01988h		;9f37
	ld bc,00011h		;9f3a
	call escribe_con_sus_letras		;9f3d   ; letra a letra
	ld hl,09ac1h		;9f40
	ld de,01ae7h		;9f43
	ld bc,00013h		;9f46
	call escribe_con_sus_letras		;9f49   ; letra a letra
	ld hl,09ad4h		;9f4c
	ld de,019cah		;9f4f
	ld bc,0000dh		;9f52
	call escribe_con_sus_letras		;9f55   ; letra a letra
	ld hl,09ae1h		;9f58
	ld de,01a62h		;9f5b
	ld bc,0001ch		;9f5e
	call escribe_con_sus_letras		;9f61   ; letra a letra
	ld hl,09afdh		;9f64
	ld de,01a27h		;9f67
	ld bc,00014h		;9f6a
	call escribe_con_sus_letras		;9f6d   ; letra a letra
	ld bc,0c001h		;9f70
	call 00047h		;9f73   ; BIOS WRTVDP - Writes data in the VDP-register
	call espera_el_asterisco		;9f76   ; O a que pase un rato
	ld bc,08001h		;9f79   ; pantalla apagada
	call 00047h		;9f7c   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;9f7f
escribe_con_sus_letras:
	push bc			;9f80
	push de			;9f81
	ld b,c			;9f82
	ld de,0c000h		;9f83   ; el mapa, 72 por 78
otra_letra:
	ld a,(hl)			;9f86
	cp 020h		;9f87   ; el espacio se queda igual
	jr z,ponla		;9f89
	cp 03ah		;9f8b
	jr c,es_una_cifra		;9f8d
	add a,06eh		;9f8f
	jr ponla		;9f91
es_una_cifra:
	add a,075h		;9f93
ponla:
	ld (de),a			;9f95
	inc hl			;9f96
	inc de			;9f97
	djnz otra_letra		;9f98
	pop de			;9f9a
	pop bc			;9f9b
	ld hl,0c000h		;9f9c   ; el mapa, 72 por 78
	jp 0005ch		;9f9f   ; BIOS LDIRVM - Block transfers to VRAM from memory
otra_pantalla_sin_usar:		; Una version vieja de la pantalla del titulo. No la llama nadie
	call prepara_el_video_del_titulo		;9fa2
	ld hl,0c100h		;9fa5   ; el puerto de ordenes del chip de video
	ld de,0c101h		;9fa8   ; el puerto de datos del chip de video
	ld bc,0001fh		;9fab
	ld (hl),0f0h		;9fae   ; el puerto de ordenes del chip de video
	ldir		;9fb0   ; 31 bytes
	ld hl,0c100h		;9fb2   ; el puerto de ordenes del chip de video
	ld de,02000h		;9fb5
	ld bc,00100h		;9fb8
	call 0005ch		;9fbb   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld bc,0c001h		;9fbe
	call 00047h		;9fc1   ; BIOS WRTVDP - Writes data in the VDP-register
	call espera_el_asterisco		;9fc4   ; O a que pase un rato
	ld bc,08001h		;9fc7   ; pantalla apagada
	call 00047h		;9fca   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;9fcd

; ----------------------------------------------------------------------
; ===== UNA VUELTA DEL JUEGO =====
; ----------------------------------------------------------------------
interrupcion:		; Solo apunta el estado del chip y que ha pasado un cuadro
	ld (0c1d1h),a		;9fce   ; el estado del chip de video
	ld hl,0c102h		;9fd1   ; cuadros que han pasado
	inc (hl)			;9fd4   ; cuadros que han pasado
	ret			;9fd5
vuelta:
	call lee_los_mandos		;9fd6   ; las dos palancas y el teclado
	call elige_lo_que_cae		;9fd9   ; Segun el nivel
	call azar		;9fdc   ; Dos bytes que se mezclan
	ld hl,0c102h		;9fdf   ; cuadros que han pasado
espera_al_cuadro:
	ld a,(hl)			;9fe2   ; cuadros que han pasado
	or a			;9fe3
	jr z,espera_al_cuadro		;9fe4
	ld (hl),000h		;9fe6   ; cuadros que han pasado
	call sube_el_edificio		;9fe8   ; Cambia de juego de letras: cada uno esta dibujado un punto mas abajo
	call cuenta_cuadros		;9feb   ; y mueve las piernas
	call manda_los_sprites		;9fee   ; los 23
	call manda_los_colores		;9ff1   ; pueden haber cambiado
	ld hl,0c180h		;9ff4   ; lo que queda de la musiquilla de una vida o del final
	ld a,(hl)			;9ff7   ; lo que queda de la musiquilla de una vida o del final
	or a			;9ff8
	jr z,mira_INTRO		;9ff9
	dec (hl)			;9ffb   ; lo que queda de la musiquilla de una vida o del final
	ld hl,0c1d3h		;9ffc   ; el color de la musiquilla
	ld a,(hl)			;9fff   ; el color de la musiquilla
	sla a		;a000   ; por dieciseis: el volumen
	sla a		;a002   ; por ocho: de caracteres a puntos
	sla a		;a004
	sla a		;a006
	ld (0c17ch),a		;a008   ; su volumen
	ld a,(hl)			;a00b
	inc (hl)			;a00c
	inc (hl)			;a00d
	and 00fh		;a00e
	ld c,a			;a010
	ld b,000h		;a011
	ld hl,091c5h		;a013   ; colores de los bichos
	add hl,bc			;a016
	ld a,(hl)			;a017
	ld hl,00c04h		;a018
	ld bc,00001h		;a01b
	call 00056h		;a01e   ; BIOS FILVRM - Fills VRAM with value
	jp fin_de_la_vuelta		;a021   ; y acaba la vuelta
mira_INTRO:
	ld a,(0c166h)		;a024   ; los mandos: la tecla y el boton
	and 00fh		;a027
	cp 00ah		;a029
	jr nz,mira_SELECT		;a02b
	ld hl,0c17eh		;a02d   ; las vidas
	ld de,0c17fh		;a030   ; cero, jugando; 1, la demostracion; FFh y bajando, se acabo
	ld bc,00075h		;a033
	ld (hl),000h		;a036   ; las vidas
	ldir		;a038   ; 117 bytes
	ld a,060h		;a03a   ; la musica de empezar
	ld (0c181h),a		;a03c   ; lo que queda de la musica de llegar o de empezar
	ld a,(0c176h)		;a03f   ; el nivel elegido
	ld (0c186h),a		;a042   ; el nivel, de 0 a 15
	ld a,003h		;a045
	ld (0c17eh),a		;a047   ; las vidas
	ld a,005h		;a04a
	ld (0c187h),a		;a04c   ; el piso que asoma por arriba
	ld a,008h		;a04f
	ld (0c188h),a		;a051   ; lo que falta para mover los bichos
	jr a_jugar		;a054
mira_SELECT:
	ld hl,0c18ah		;a056   ; 80h, ya ha pulsado SELECT
	bit 7,(hl)		;a059   ; 80h, ya ha pulsado SELECT
	jr z,acaba_de_pulsar_SELECT		;a05b
	ld a,(0c166h)		;a05d   ; los mandos: la tecla y el boton
	and 00fh		;a060
	cp 00bh		;a062
	jr z,se_esta_jugando		;a064
	res 7,(hl)		;a066
	jr se_esta_jugando		;a068
acaba_de_pulsar_SELECT:
	ld a,(0c166h)		;a06a   ; los mandos: la tecla y el boton
	and 00fh		;a06d
	cp 00bh		;a06f
	jr nz,se_esta_jugando		;a071
	set 7,(hl)		;a073
	ld a,0ffh		;a075
	ld (0c17fh),a		;a077   ; cero, jugando; 1, la demostracion; FFh y bajando, se acabo
	ld hl,0c176h		;a07a   ; el nivel elegido
	inc (hl)			;a07d   ; el nivel elegido
	ld a,(hl)			;a07e   ; el nivel elegido
	cp 007h		;a07f   ; solo se puede elegir hasta el septimo
	jr c,apunta_el_nivel		;a081
	xor a			;a083
apunta_el_nivel:
	ld (hl),a			;a084   ; el nivel elegido
	ld (0c186h),a		;a085   ; el nivel, de 0 a 15
empieza_otra_vida:
	ld hl,0c18bh		;a088   ; que trozos del edificio estan ya pintados
	ld de,0c18ch		;a08b   ; que fila del edificio se pinta
	ld bc,00069h		;a08e
	ld (hl),000h		;a091   ; que trozos del edificio estan ya pintados
	ldir		;a093   ; 105 bytes
a_jugar:
	call empieza_el_edificio		;a095   ; Sin bichos, y el escalador en medio
	ld bc,0e201h		;a098   ; pantalla encendida
	call 00047h		;a09b   ; BIOS WRTVDP - Writes data in the VDP-register
	call silencio		;a09e   ; Los tres sonidos a cero
	jp fin_de_la_vuelta		;a0a1   ; y acaba la vuelta
se_esta_jugando:
	call pinta_lo_que_asoma		;a0a4   ; Una fila nueva cada ocho puntos
	ld hl,0c17fh		;a0a7   ; cero, jugando; 1, la demostracion; FFh y bajando, se acabo
	ld a,(hl)			;a0aa   ; cero, jugando; 1, la demostracion; FFh y bajando, se acabo
	or a			;a0ab
	jr z,una_partida		;a0ac
	jp no_se_esta_jugando		;a0ae
una_partida:
	call mira_la_pausa		;a0b1   ; ESC
	ld a,(0c173h)		;a0b4   ; cuenta cuadros
	and 01fh		;a0b7
	ld c,a			;a0b9
	ld b,000h		;a0ba
	ld hl,09157h		;a0bc   ; ruido de fondo
	add hl,bc			;a0bf
	ld a,(hl)			;a0c0
	ld hl,0c179h		;a0c1   ; el tono de la voz B, entre dieciseis
	ld (hl),a			;a0c4   ; el tono de la voz B, entre dieciseis
	inc hl			;a0c5
	ld (hl),050h		;a0c6   ; flojo
	call que_le_pasa_al_escalador		;a0c8   ; choques y movimientos
	call mueve_los_bichos		;a0cb   ; los seis
	call mueve_lo_que_cae		;a0ce   ; por la direccion de C174
	ld hl,0c1d8h		;a0d1   ; lo que queda del ruido del gesto
	ld a,(hl)			;a0d4   ; lo que queda del ruido del gesto
	or a			;a0d5
	jr z,ruido_de_aplastar		;a0d6
	ld c,a			;a0d8
	dec (hl)			;a0d9   ; lo que queda del ruido del gesto
	ld b,000h		;a0da
	ld hl,08dd6h		;a0dc   ; tonos del gesto
	add hl,bc			;a0df
	ld a,(hl)			;a0e0
	ld hl,0c177h		;a0e1   ; el tono de la voz A, entre dieciseis
	ld (hl),a			;a0e4   ; el tono de la voz A, entre dieciseis
	inc hl			;a0e5
	ld (hl),050h		;a0e6
ruido_de_aplastar:
	ld hl,0c1cdh		;a0e8   ; lo que queda del ruido de aplastar
	ld a,(hl)			;a0eb   ; lo que queda del ruido de aplastar
	or a			;a0ec
	jr z,$+52		;a0ed
	ld a,(0c1d9h)		;a0ef   ; hacia donde va el tono de aplastar
	add a,(hl)			;a0f2   ; lo que queda del ruido de aplastar
	dec (hl)			;a0f3   ; lo que queda del ruido de aplastar
	and 07fh		;a0f4
	ld (0c179h),a		;a0f6   ; el tono de la voz B, entre dieciseis
	and 00fh		;a0f9
	ld l,a			;a0fb
	ld h,000h		;a0fc
	ld de,0a109h		;a0fe
	add hl,de			;a101
	ld a,(hl)			;a102
	ld (0c17ah),a		;a103   ; su volumen
	ld (hl),a			;a106
	jr $+29		;a107

; ----------------------------------------------------------------------
; DATOS volumen_del_golpe
;   0xa109..0xa121  (24 bytes)
DATA_volumen_del_golpe:
	defb 000h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,070h,060h,050h,040h,030h,020h,010h,000h	; a109  ........p`P@0 ..
	defb 080h,090h,0a0h,0b0h,0c0h,0d0h,0e0h,000h	; a119  ........

; ======================================================================
; CODIGO 0xa121..0xa1f3  (210 bytes)
; ======================================================================


con_musica:
	call musica_de_una_voz		;a121   ; la de empezar, o la de llegar
fin_de_la_vuelta:
	ld hl,0c1cbh		;a124   ; cuadros sin hacer nada, entre 256; negativo, pantalla apagada
	bit 7,(hl)		;a127   ; lleva mucho rato sin hacer nada
	jr z,pantalla_encendida		;a129
	ld bc,0a201h		;a12b   ; pantalla apagada
	call 00047h		;a12e   ; BIOS WRTVDP - Writes data in the VDP-register
	call silencio		;a131   ; Los tres sonidos a cero
	jr coloca_y_pinta		;a134
pantalla_encendida:
	ld bc,0e201h		;a136   ; pantalla encendida
	call 00047h		;a139   ; BIOS WRTVDP - Writes data in the VDP-register
	call toca_los_sonidos		;a13c   ; los que se hayan pedido
coloca_y_pinta:
	call coloca_al_escalador		;a13f   ; Cuatro sprites, uno por color
	call pon_la_postura		;a142   ; sus cuatro dibujos
	call coloca_los_bichos		;a145   ; con su dibujo y color
	call escribe_el_marcador		;a148   ; puntos, vidas y nivel
	jp vuelta		;a14b
musica_de_una_voz:
	ld hl,0c181h		;a14e   ; lo que queda de la musica de llegar o de empezar
	ld a,(hl)			;a151   ; lo que queda de la musica de llegar o de empezar
	or a			;a152
	ret z			;a153
	dec (hl)			;a154   ; lo que queda de la musica de llegar o de empezar
	srl a		;a155   ; ocho cuadros por nota
	srl a		;a157
	srl a		;a159
	ld c,a			;a15b
	ld b,000h		;a15c
	ld hl,08ddfh		;a15e   ; musica de empezar y de llegar
	add hl,bc			;a161
	ld a,(hl)			;a162
	ld hl,0c179h		;a163   ; el tono de la voz B, entre dieciseis
	or a			;a166
	jr z,pon_el_volumen		;a167
	ld (hl),a			;a169   ; el tono de la voz B, entre dieciseis
	push hl			;a16a
	ld hl,00c02h		;a16b
	ld bc,00001h		;a16e
	ld a,c			;a171
	add a,002h		;a172   ; y las letras cambian de color
	rlca			;a174   ; los bits altos, abajo
	rlca			;a175
	rlca			;a176
	rlca			;a177
	or 004h		;a178
	call 00056h		;a17a   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;a17d
	ld a,0b0h		;a17e
pon_el_volumen:
	inc hl			;a180
	ld (hl),a			;a181
	ret			;a182
toca_los_sonidos:
	ld hl,0c177h		;a183   ; el tono de la voz A, entre dieciseis
	ld a,(hl)			;a186   ; el tono de la voz A, entre dieciseis
	call por_dieciseis		;a187   ; tono de doce bits
	xor a			;a18a   ; tono de la voz A, parte fina
	call 00093h		;a18b   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,d			;a18e
	ld a,001h		;a18f   ; tono de la voz A, parte gruesa
	call 00093h		;a191   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;a194
	ld a,(hl)			;a195
	srl a		;a196   ; entre 16
	srl a		;a198
	srl a		;a19a
	srl a		;a19c
	ld e,a			;a19e
	ld a,008h		;a19f   ; volumen de la voz A
	call 00093h		;a1a1   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;a1a4
	ld a,(hl)			;a1a5
	call por_dieciseis		;a1a6   ; tono de doce bits
	ld a,002h		;a1a9   ; tono de la voz B, parte fina
	call 00093h		;a1ab   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,d			;a1ae
	ld a,003h		;a1af   ; tono de la voz B, parte gruesa
	call 00093h		;a1b1   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;a1b4
	ld a,(hl)			;a1b5
	srl a		;a1b6   ; entre 16
	srl a		;a1b8
	srl a		;a1ba
	srl a		;a1bc
	ld e,a			;a1be
	ld a,009h		;a1bf   ; volumen de la voz B
	call 00093h		;a1c1   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;a1c4
	ld a,(hl)			;a1c5
	and 01fh		;a1c6
	ld e,a			;a1c8
	ld a,006h		;a1c9   ; periodo del ruido
	call 00093h		;a1cb   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;a1ce
	ld a,(hl)			;a1cf
	srl a		;a1d0   ; entre 16
	srl a		;a1d2
	srl a		;a1d4
	srl a		;a1d6
	push af			;a1d8
	or a			;a1d9
	jr z,sin_ruido		;a1da
	ld a,007h		;a1dc
	ld e,09ch		;a1de   ; la voz C, ruido
	jr manda_el_de_la_voz_C		;a1e0
sin_ruido:
	ld a,007h		;a1e2   ; que voces suenan, y cual lleva ruido
	ld e,0b8h		;a1e4   ; solo tonos
manda_el_de_la_voz_C:
	call 00093h		;a1e6   ; BIOS WRTPSG - Writes data to PSG-register
	pop af			;a1e9
	ld e,a			;a1ea
	ld a,00ah		;a1eb   ; volumen de la voz C
	call 00093h		;a1ed   ; BIOS WRTPSG - Writes data to PSG-register
	jp silencio		;a1f0   ; Los tres sonidos a cero

; ----------------------------------------------------------------------
; DATOS relleno: Casi todo ceros, con restos del Apple II
;   0xa1f3..0xb400  (4621 bytes)
DATA_relleno:
	defb 0ffh,000h,0ffh,043h,01fh,030h,04fh,000h,0ffh,000h,0ffh,030h,0bdh,012h,0ffh,000h	; a1f3  ...C.0O....0....
	defb 0ffh,000h,0ffh,0dch,0ffh,010h,0a7h,000h,0ffh,000h,0ffh,048h,05fh,0a0h,0bfh,000h	; a203  ...........H_...
	defb 0ffh,000h,0ffh,071h,03fh,008h,0ffh,000h,0ffh,000h,0ffh,022h,0e9h,09dh,0aeh,000h	; a213  ...q?......"....
	defb 0ffh,000h,0ffh,0afh,0ffh,090h,0f5h,000h,0ffh,000h,0ffh,006h,07fh,0f8h,0efh,000h	; a223  ................
	defb 0ffh,000h,0ffh,0e9h,0efh,053h,0fah,000h,0ffh,000h,0ffh,094h,0d7h,097h,0a7h,000h	; a233  .....S..........
	defb 0ffh,000h,0ffh,0f8h,04fh,05eh,07dh,000h,0ffh,000h,0ffh,0beh,0ffh,0e9h,06fh,000h	; a243  ....O^}.......o.
	defb 0ffh,000h,0ffh,0e9h,0ffh,0a1h,0fdh,000h,0ffh,000h,0ffh,0b8h,05fh,0a8h,08fh,000h	; a253  ............_...
	defb 0ffh,000h,0ffh,032h,07eh,06ch,0fdh,000h,0ffh,000h,0ffh,0e8h,05fh,0e8h,0efh,000h	; a263  ...2~l......_...
	defb 0ffh,000h,0ffh,02dh,06fh,03ch,0bfh,000h,0ffh,000h,0ffh,061h,0dbh,0f8h,06ch,000h	; a273  ...-o<.....a..l.
	defb 0ffh,000h,0ffh,0a6h,09fh,08fh,05fh,008h,0ffh,000h,0ffh,0d2h,0efh,033h,0dfh,000h	; a283  ......_......3..
	defb 0ffh,000h,0ffh,0c4h,0afh,095h,07fh,000h,0ffh,000h,0ffh,091h,08fh,0bfh,0f7h,000h	; a293  ................
	defb 0ffh,000h,0ffh,014h,09ch,079h,0fbh,000h,0ffh,000h,0ffh,05eh,09bh,0fbh,07dh,000h	; a2a3  .....y.....^..}.
	defb 0ffh,000h,0ffh,0cah,0e7h,0e4h,057h,000h,0ffh,000h,0ffh,073h,0e9h,0deh,0fbh,000h	; a2b3  ......W....s....
	defb 0ffh,000h,0ffh,0ceh,0a7h,0b0h,07fh,000h,0ffh,000h,0ffh,0f8h,03ch,0d7h,0f4h,000h	; a2c3  ............<...
	defb 0ffh,000h,0ffh,095h,0bfh,098h,0dfh,000h,0ffh,000h,0ffh,0beh,09fh,04ch,0bfh,000h	; a2d3  .............L..
	defb 0ffh,000h,0ffh,0e1h,08fh,0d1h,0ffh,000h,0ffh,000h,0ffh,077h,0f1h,06ah,0ffh,000h	; a2e3  ...........w.j..
	defb 0ffh,000h,0ffh,051h,0f6h,0b0h,0eeh,000h,0ffh,000h,0ffh,03fh,053h,0e1h,0bfh,000h	; a2f3  ...Q.......?S...
	defb 0ffh,000h,0ffh,0f1h,07fh,003h,03fh,000h,0ffh,000h,0ffh,0e3h,03eh,0c5h,0bdh,000h	; a303  ......?.....>...
	defb 0ffh,000h,0ffh,0d0h,027h,018h,07fh,000h,0ffh,000h,0ffh,0e5h,0bfh,003h,0fdh,000h	; a313  ....'...........
	defb 0ffh,000h,0ffh,0b0h,0feh,09ch,079h,000h,0ffh,000h,0ffh,0fah,0efh,0f9h,09fh,000h	; a323  ......y.........
	defb 0ffh,000h,0ffh,040h,0c7h,061h,0b7h,000h,0ffh,000h,0ffh,0f5h,0ffh,020h,0ffh,000h	; a333  ...@.a....... ..
	defb 0ffh,000h,0ffh,00ah,0bfh,031h,0fbh,000h,0ffh,000h,0ffh,0d3h,0ffh,0d3h,04fh,000h	; a343  .....1........O.
	defb 0ffh,000h,0ffh,0beh,0d7h,020h,07ah,000h,0ffh,000h,0ffh,0ffh,0dbh,0b7h,0fdh,000h	; a353  ..... z.........
	defb 0ffh,000h,0ffh,0e4h,0ffh,07eh,0ffh,000h,0ffh,000h,0ffh,0b0h,09eh,025h,04fh,000h	; a363  .....~.......%O.
	defb 0ffh,000h,0ffh,0b9h,05fh,09bh,0beh,000h,0ffh,000h,0ffh,0e2h,07fh,075h,0ffh,000h	; a373  ...._........u..
	defb 0ffh,000h,0ffh,0c6h,0feh,0a1h,0efh,000h,0ffh,000h,0ffh,0f5h,07fh,0ach,07fh,000h	; a383  ................
	defb 0ffh,000h,0ffh,06dh,0cfh,0c8h,0dfh,000h,0ffh,000h,0ffh,0f5h,0f7h,056h,0efh,000h	; a393  ...m.........V..
	defb 0ffh,000h,0ffh,0aah,0f5h,0f6h,0aeh,000h,0ffh,000h,0ffh,036h,0eeh,076h,04bh,000h	; a3a3  ...........6.vK.
	defb 0ffh,000h,0ffh,020h,01fh,07ch,0ffh,000h,0ffh,000h,0ffh,050h,0fah,098h,07fh,000h	; a3b3  ... .|.....P....
	defb 0ffh,000h,0ffh,0d2h,037h,07ch,0efh,000h,0ffh,000h,0ffh,0f0h,0ffh,0d8h,07fh,000h	; a3c3  ....7|..........
	defb 0ffh,000h,0ffh,0fbh,0ffh,032h,0ffh,000h,0ffh,000h,0ffh,069h,08fh,0a2h,0f7h,000h	; a3d3  .....2.....i....
	defb 0ffh,000h,0ffh,03bh,0dfh,0d0h,0ffh,000h,0ffh,000h,0ffh,0f0h,0fdh,0dah,0fdh,000h	; a3e3  ...;............
	defb 0ffh,000h,0ffh,02fh,0dfh,074h,02fh,000h,0ffh,000h,0ffh,0f8h,0bfh,000h,000h,000h	; a3f3  .../.t/.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a403  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a413  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a423  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a433  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a443  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a453  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a463  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a473  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a483  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a493  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a4a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a4b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a4c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a4d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a4e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a4f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a503  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a513  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a523  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a533  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a543  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a553  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a563  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a573  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a583  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a593  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a603  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a613  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a623  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a633  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a643  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a653  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a663  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a673  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a683  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a693  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a6a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a6b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a6c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a6d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a6e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a6f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a703  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a713  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a723  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a733  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a743  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a753  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a763  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a773  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a783  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a793  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a7a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a7b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a7c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a7d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a7e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,0ffh,000h	; a7f3  ................
	defb 0ffh,000h,0ffh,02fh,0dfh,072h,0bfh,000h,0ffh,000h,0ffh,0e3h,0dfh,023h,0ffh,000h	; a803  .../.r.......#..
	defb 0ffh,000h,0ffh,0f0h,0f7h,035h,0aeh,000h,0ffh,000h,0ffh,013h,0fbh,0e2h,07dh,000h	; a813  .....5........}.
	defb 0ffh,000h,0ffh,0a5h,0f9h,0f3h,0ffh,000h,0ffh,000h,0ffh,0f2h,0bfh,04ah,0f7h,000h	; a823  .............J..
	defb 0ffh,000h,0ffh,07bh,07fh,095h,0f7h,000h,0ffh,000h,0ffh,076h,0dbh,0aah,0ffh,000h	; a833  ...{.......v....
	defb 0ffh,000h,0ffh,0bdh,05eh,03ah,0ffh,000h,0ffh,000h,0ffh,0c8h,0afh,02eh,07fh,000h	; a843  ....^:..........
	defb 0ffh,000h,0ffh,039h,0efh,0cdh,0ffh,000h,0ffh,000h,0ffh,0b0h,0ffh,0b9h,0a9h,000h	; a853  ...9............
	defb 0ffh,000h,0ffh,0a2h,0ffh,0e5h,0f5h,000h,0ffh,000h,0ffh,0a3h,0efh,0c8h,099h,000h	; a863  ................
	defb 0ffh,000h,0ffh,0e5h,07fh,075h,0fdh,000h,0ffh,000h,0ffh,031h,0bfh,0deh,057h,000h	; a873  .....u.....1..W.
	defb 0ffh,000h,0ffh,079h,0fch,070h,07dh,050h,0ffh,000h,0ffh,0f3h,0ffh,0d4h,0e7h,000h	; a883  ...y.p}P........
	defb 0ffh,000h,0ffh,09dh,0dfh,07fh,03fh,000h,0ffh,000h,0ffh,070h,0beh,056h,0dfh,000h	; a893  ......?....p.V..
	defb 0ffh,000h,0ffh,061h,0e9h,09ch,0ffh,000h,0ffh,000h,0ffh,0e5h,0ffh,06dh,0afh,000h	; a8a3  ...a.........m..
	defb 0ffh,000h,0ffh,01ah,0fdh,0b8h,0ffh,000h,0ffh,000h,0ffh,0dbh,07fh,003h,07fh,000h	; a8b3  ................
	defb 0ffh,000h,0ffh,0bbh,0fbh,0fch,0fdh,000h,0ffh,000h,0ffh,0f5h,0ffh,097h,01fh,000h	; a8c3  ................
	defb 0ffh,000h,0ffh,017h,0dfh,07ah,0ebh,000h,0ffh,000h,0ffh,05eh,0bfh,06ah,0dfh,000h	; a8d3  .....z.....^.j..
	defb 0ffh,000h,0ffh,08dh,0ddh,018h,0bdh,000h,0ffh,000h,0ffh,037h,07dh,031h,0fbh,000h	; a8e3  ...........7}1..
	defb 0ffh,000h,0ffh,0e5h,0bch,04eh,0ffh,000h,0ffh,000h,0ffh,08eh,0f9h,060h,0abh,000h	; a8f3  .....N.......`..
	defb 0ffh,000h,0ffh,00ch,00fh,070h,0dbh,000h,0ffh,000h,0ffh,053h,0efh,069h,0beh,000h	; a903  .....p.....S.i..
	defb 0ffh,000h,0ffh,024h,0f7h,02fh,0bfh,000h,0ffh,000h,0ffh,0b4h,07dh,0d5h,077h,000h	; a913  ...$./......}.w.
	defb 0ffh,000h,0ffh,07dh,0e7h,0b1h,0dbh,000h,0ffh,000h,0ffh,030h,0efh,0d2h,03eh,000h	; a923  ...}.......0..>.
	defb 0ffh,000h,0ffh,090h,07fh,0e0h,0f7h,000h,0ffh,000h,0ffh,079h,0ffh,0ebh,06fh,000h	; a933  ...........y..o.
	defb 0ffh,000h,0ffh,0b3h,0efh,0e6h,0fdh,000h,0ffh,000h,0ffh,059h,0fbh,015h,0fch,000h	; a943  ...........Y....
	defb 0ffh,000h,0ffh,0c8h,07dh,0e6h,0bfh,000h,0ffh,000h,0ffh,01fh,05fh,046h,0efh,000h	; a953  ....}......._F..
	defb 0ffh,000h,0ffh,039h,0ffh,0ach,0f6h,000h,0ffh,000h,0ffh,0dah,03ch,0a6h,067h,000h	; a963  ...9........<.g.
	defb 0ffh,000h,0ffh,028h,0dfh,09bh,0dfh,000h,0ffh,000h,0ffh,076h,0c6h,08dh,0bfh,000h	; a973  ...(.......v....
	defb 0ffh,000h,0ffh,0feh,0cfh,0c4h,0ffh,040h,0ffh,008h,0ffh,0fdh,0ffh,010h,0ffh,000h	; a983  .......@........
	defb 0ffh,000h,0ffh,03bh,0deh,091h,0beh,000h,0ffh,000h,0ffh,074h,0efh,0b0h,0abh,000h	; a993  ...;.......t....
	defb 0ffh,000h,0ffh,071h,0ffh,0dah,0ffh,000h,0ffh,000h,0ffh,07fh,0b6h,045h,077h,000h	; a9a3  ...q.........Ew.
	defb 0ffh,000h,0ffh,0d0h,0fah,098h,02fh,000h,0ffh,000h,0ffh,064h,0bfh,0feh,0fbh,000h	; a9b3  ....../....d....
	defb 0ffh,000h,0ffh,0f2h,0ddh,0e9h,077h,000h,0ffh,000h,0ffh,0d8h,0fbh,0b8h,03bh,000h	; a9c3  ......w.......;.
	defb 0ffh,000h,0ffh,0d5h,04fh,047h,0f6h,000h,0ffh,000h,0ffh,06eh,072h,0dah,0dbh,000h	; a9d3  ....OG.....nr...
	defb 0ffh,000h,0ffh,0f0h,07dh,0a5h,0ffh,000h,0ffh,000h,0ffh,094h,06ch,086h,037h,000h	; a9e3  ....}.......l.7.
	defb 0ffh,000h,0ffh,098h,0dfh,042h,0ffh,000h,0ffh,000h,0ffh,0f5h,0ffh,030h,04fh,000h	; a9f3  .....B.......0O.
	defb 0ffh,000h,0ffh,063h,09fh,036h,0ffh,000h,0ffh,000h,0ffh,0efh,07fh,0e4h,05fh,000h	; aa03  ...c.6........_.
	defb 0ffh,000h,0ffh,059h,0ffh,092h,0f7h,000h,0ffh,000h,0ffh,098h,0dfh,0d0h,06fh,000h	; aa13  ...Y..........o.
	defb 0ffh,000h,0ffh,0cah,0efh,000h,0ddh,000h,0ffh,000h,0ffh,03eh,0bdh,065h,0ffh,000h	; aa23  ...........>.e..
	defb 0ffh,000h,0ffh,058h,07fh,079h,0dfh,000h,0ffh,000h,0ffh,0f6h,0f7h,0f2h,07fh,000h	; aa33  ...X.y..........
	defb 0ffh,000h,0ffh,0e0h,0cfh,096h,0ffh,000h,0ffh,000h,0ffh,0f4h,0ffh,0f5h,0eeh,000h	; aa43  ................
	defb 0ffh,000h,0ffh,0f1h,0fch,0eah,0efh,000h,0ffh,000h,0ffh,0e2h,02bh,0f1h,0fbh,000h	; aa53  ............+...
	defb 0ffh,000h,0ffh,0ceh,0f7h,0f0h,0f7h,000h,0ffh,000h,0ffh,0fbh,0ffh,08fh,0ffh,000h	; aa63  ................
	defb 0ffh,000h,0ffh,035h,079h,0bch,0ffh,000h,0ffh,000h,0ffh,0feh,077h,0feh,0ddh,000h	; aa73  ...5y.......w...
	defb 0ffh,000h,0ffh,05ch,0dfh,06dh,0bfh,024h,0ffh,010h,0ffh,01fh,0ffh,077h,0f7h,000h	; aa83  ...\.m.$.....w..
	defb 0ffh,000h,0ffh,086h,00bh,0a1h,0efh,000h,0ffh,000h,0ffh,0cdh,0bfh,0feh,0ffh,000h	; aa93  ................
	defb 0ffh,000h,0ffh,061h,0ffh,0a4h,0bfh,000h,0ffh,000h,0ffh,053h,0ffh,0bah,04fh,000h	; aaa3  ...a.......S..O.
	defb 0ffh,000h,0ffh,036h,0f7h,096h,0f9h,000h,0ffh,000h,0ffh,0e4h,0efh,0deh,0cfh,000h	; aab3  ...6............
	defb 0ffh,000h,0ffh,0d2h,0ddh,099h,0efh,000h,0ffh,000h,0ffh,061h,0efh,0d1h,06fh,000h	; aac3  ...........a..o.
	defb 0ffh,000h,0ffh,0fah,06fh,038h,05dh,000h,0ffh,000h,0ffh,030h,0bdh,006h,07dh,000h	; aad3  ....o8]....0..}.
	defb 0ffh,000h,0ffh,062h,0bfh,0b9h,0bdh,000h,0ffh,000h,0ffh,0ech,0f3h,06ch,0f7h,000h	; aae3  ...b.........l..
	defb 0ffh,000h,0ffh,092h,06eh,0e2h,0d7h,000h,0ffh,000h,0ffh,0f4h,02fh,082h,000h,000h	; aaf3  ....n......./...
	defb 002h,000h,054h,0aeh,000h,096h,000h,000h,009h,000h,000h,03ch,000h,0c3h,000h,000h	; ab03  ..T........<....
	defb 024h,000h,029h,090h,000h,08bh,000h,000h,000h,000h,018h,0ach,000h,07ah,000h,000h	; ab13  $.)..........z..
	defb 0c9h,000h,008h,063h,000h,027h,000h,000h,0c0h,000h,00ch,020h,000h,078h,000h,000h	; ab23  ...c.'..... .x..
	defb 042h,000h,049h,019h,000h,08fh,000h,000h,002h,000h,014h,0dch,000h,093h,000h,000h	; ab33  B.I.............
	defb 009h,000h,000h,007h,000h,057h,000h,000h,004h,000h,00ah,091h,000h,097h,000h,000h	; ab43  .....W..........
	defb 00fh,000h,002h,0b0h,000h,032h,000h,000h,000h,000h,091h,03ah,000h,0e6h,000h,000h	; ab53  .....2.....:....
	defb 00ah,000h,008h,0a4h,000h,0a8h,000h,000h,002h,000h,080h,0f3h,000h,0b1h,000h,000h	; ab63  ................
	defb 012h,000h,000h,0d0h,000h,098h,000h,000h,009h,000h,001h,095h,000h,0d8h,000h,000h	; ab73  ................
	defb 000h,000h,0a0h,054h,000h,0aah,000h,000h,000h,000h,011h,060h,000h,0a3h,000h,000h	; ab83  ...T.......`....
	defb 005h,000h,003h,045h,000h,00eh,000h,000h,080h,000h,048h,037h,000h,0e9h,000h,000h	; ab93  ...E......H7....
	defb 089h,000h,002h,0f1h,000h,079h,000h,000h,00ah,000h,080h,0c8h,000h,0e8h,000h,000h	; aba3  .....y..........
	defb 082h,000h,008h,0a2h,008h,084h,000h,000h,002h,000h,00ah,0c0h,000h,0c5h,000h,000h	; abb3  ................
	defb 006h,000h,044h,050h,000h,016h,000h,000h,008h,000h,082h,081h,000h,0b0h,000h,000h	; abc3  ..DP............
	defb 002h,000h,005h,05fh,000h,0c4h,000h,000h,090h,000h,014h,0a0h,000h,0e8h,000h,000h	; abd3  ..._............
	defb 091h,000h,000h,020h,000h,015h,000h,000h,003h,000h,08ah,015h,000h,050h,000h,000h	; abe3  ... .........P..
	defb 004h,000h,000h,086h,000h,071h,000h,000h,04ah,000h,000h,0a4h,000h,000h,000h,000h	; abf3  .....q..J.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac33  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac43  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac53  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac63  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac73  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac83  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac93  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aca3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acb3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acc3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acd3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ace3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acf3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad33  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad43  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad53  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad63  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad73  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad83  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad93  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ada3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adb3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adc3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; add3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ade3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adf3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae33  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae43  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae53  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae63  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae73  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae83  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae93  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aea3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aeb3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aec3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aed3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aee3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aef3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,00eh,000h,000h,000h,000h,000h	; af03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af23  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af33  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af43  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af53  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af63  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af73  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af83  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af93  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afa3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afb3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afc3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afd3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afe3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f1h,000h,08fh	; aff3  ................
	defb 0ffh,0c3h,0ffh,0cfh,008h,047h,0efh,0dfh,000h,000h,000h,000h,008h,0ffh,000h,000h	; b003  .....G..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f7h,085h,0ffh	; b013  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,0ffh,0dfh,03ch,000h,000h,000h,000h,000h,0ffh,000h,000h	; b023  .......<........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c3h,003h,0ffh	; b033  ................
	defb 0cfh,0ffh,0ffh,0ffh,002h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,0ffh,000h,000h	; b043  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0fbh,0c5h,0ffh	; b053  ................
	defb 0ffh,0ffh,087h,0ffh,002h,0ffh,0efh,0a8h,00ch,000h,000h,000h,000h,000h,000h,000h	; b063  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0fbh,000h	; b073  ................
	defb 008h,000h,000h,000h,008h,000h,06bh,000h,03ah,000h,000h,000h,008h,000h,000h,000h	; b083  ......k.:.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b093  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h	; b0c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07eh,001h,0ffh	; b0f3  .............~..
	defb 0dfh,0b7h,09fh,0ffh,01dh,027h,08fh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b103  .....'..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,013h,0ffh	; b113  ................
	defb 0bfh,0ffh,05fh,0ffh,0dfh,0ffh,08eh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; b123  .._.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e5h,010h,0ffh	; b133  ................
	defb 09fh,0ffh,0dfh,0ffh,04fh,0ffh,0dfh,0ffh,000h,03ch,000h,000h,000h,000h,000h,000h	; b143  ....O....<......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0d1h,095h,0ffh	; b153  ................
	defb 0bfh,0ffh,0dfh,0ffh,0dfh,0ffh,08fh,0ffh,00ch,000h,000h,000h,000h,000h,000h,000h	; b163  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0b2h,09fh,000h	; b173  ................
	defb 000h,000h,000h,000h,000h,000h,01fh,01ah,006h,000h,000h,000h,004h,000h,000h,000h	; b183  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b193  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1e3  ................
	defb 000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,000h	; b1f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b203  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b213  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b223  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b233  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b243  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b253  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b263  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b273  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b283  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h	; b293  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f1h,000h,000h	; b2f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b303  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b313  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b323  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b333  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b343  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b353  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b363  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b373  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b383  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b393  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f3  .............

; ----------------------------------------------------------------------
; DATOS resto_del_Apple_II_buffers: Lo que habia en la memoria del Apple II:
;   el fichero "HELLO", tres veces
;   0xb400..0xb660  (608 bytes)
DATA_resto_del_Apple_II_buffers:
	defb 012h,00fh,012h,00fh,000h,000h,000h,001h,000h,07ah,000h,000h,000h,07ah,000h,0ffh	; b400  .........z...z..
	defb 0ffh,000h,001h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,002h,000h,000h	; b410  ................
	defb 000h,000h,000h,000h,000h,001h,060h,001h,001h,011h,000h,000h,000h,0c8h,0c5h,0cch	; b420  ......`.........
	defb 0cch,0cfh,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; b430  ................
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,000h,098h,000h,097h,000h	; b440  ................
	defb 096h,000h,000h,000h,000h,000h,000h,012h,00fh,012h,00fh,000h,000h,000h,001h,000h	; b450  ................
	defb 07ah,000h,000h,000h,07ah,000h,0ffh,0ffh,000h,001h,000h,000h,000h,000h,001h,000h	; b460  z...z...........
	defb 000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,001h,060h,001h,001h	; b470  .............`..
	defb 011h,000h,000h,000h,0c8h,0c5h,0cch,0cch,0cfh,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; b480  ................
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; b490  ................
	defb 0a0h,0a0h,000h,098h,000h,097h,000h,096h,000h,000h,000h,000h,000h,000h,012h,00fh	; b4a0  ................
	defb 012h,00fh,000h,000h,000h,001h,000h,07ah,000h,000h,000h,07ah,000h,0ffh,0ffh,000h	; b4b0  .......z...z....
	defb 001h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h	; b4c0  ................
	defb 000h,000h,000h,001h,060h,001h,001h,011h,000h,000h,000h,0c8h,0c5h,0cch,0cch,0cfh	; b4d0  ....`...........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; b4e0  ................
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,000h,098h,000h,097h,000h,000h,000h	; b4f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b500  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b510  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b520  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b530  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b540  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h	; b550  ................
	defb 00eh,005h,00dh,005h,00ch,005h,00bh,005h,00ah,005h,009h,005h,008h,005h,007h,005h	; b560  ................
	defb 006h,005h,005h,005h,004h,005h,003h,005h,002h,005h,001h,005h,000h,004h,00fh,004h	; b570  ................
	defb 00eh,004h,00dh,004h,00ch,004h,00bh,004h,00ah,004h,009h,004h,008h,004h,007h,004h	; b580  ................
	defb 006h,004h,005h,004h,004h,004h,003h,004h,002h,004h,001h,004h,000h,003h,00fh,003h	; b590  ................
	defb 00eh,003h,00dh,003h,00ch,003h,00bh,003h,00ah,003h,009h,003h,008h,003h,007h,003h	; b5a0  ................
	defb 006h,003h,005h,003h,004h,003h,003h,003h,002h,003h,001h,003h,000h,012h,007h,012h	; b5b0  ................
	defb 006h,012h,005h,012h,004h,012h,003h,012h,002h,012h,001h,012h,000h,016h,001h,016h	; b5c0  ................
	defb 000h,017h,00dh,017h,00ch,017h,00bh,017h,00ah,017h,009h,019h,00dh,019h,00ch,019h	; b5d0  ................
	defb 00ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b600  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b610  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b620  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b630  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b640  ................
	defb 000h,000h,000h,005h,00fh,005h,00fh,040h,005h,00eh,001h,08ch,07ah,000h,000h,000h	; b650  .......@....z...

; ----------------------------------------------------------------------
; DATOS resto_del_Apple_II_nombre: "MSX SQUISH", el fichero con el que se hizo
;   este cartucho
;   0xb660..0xbcf1  (1681 bytes)
DATA_resto_del_Apple_II_nombre:
	defb 07ah,000h,000h,000h,000h,001h,000h,000h,004h,000h,000h,040h,000h,000h,004h,000h	; b660  z..........@....
	defb 042h,000h,000h,000h,000h,000h,000h,000h,004h,060h,001h,0ffh,011h,000h,000h,000h	; b670  B........`......
	defb 0cdh,0d3h,0d8h,0a0h,0d3h,0d1h,0d5h,0c9h,0d3h,0c8h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; b680  ................
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,053h,09ah	; b690  ..............S.
	defb 053h,099h,053h,098h,02dh,098h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6a0  S.S.-...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b700  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b710  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b720  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b730  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b740  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b750  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b760  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b770  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b780  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b790  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7f0  ................
	defb 0f7h,008h,0ffh,000h,0ffh,008h,010h,000h,0e3h,000h,000h,000h,000h,000h,000h,000h	; b800  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b810  ................
	defb 0f7h,040h,0ffh,000h,0f7h,000h,000h,000h,072h,000h,000h,000h,000h,000h,000h,000h	; b820  .@......r.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b830  ................
	defb 0b7h,001h,0ffh,000h,0ffh,000h,022h,000h,010h,000h,000h,000h,000h,000h,000h,000h	; b840  ......".........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b850  ................
	defb 0f7h,000h,0f7h,000h,0f1h,000h,0b0h,000h,0f6h,000h,030h,000h,000h,000h,000h,000h	; b860  ..........0.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b870  ................
	defb 0e7h,000h,000h,000h,000h,000h,000h,000h,060h,000h,002h,008h,000h,000h,000h,000h	; b880  ........`.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b890  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8f0  ................
	defb 0f7h,003h,0ffh,0fbh,0b5h,00bh,020h,008h,0beh,00ah,000h,000h,000h,000h,000h,000h	; b900  ...... .........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b910  ................
	defb 0f7h,00bh,0ffh,0ffh,0beh,00ch,0ffh,000h,0ffh,008h,000h,000h,000h,000h,000h,000h	; b920  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b930  ................
	defb 0f3h,001h,0ffh,0ffh,0ffh,08fh,0ffh,00ch,0ffh,008h,000h,000h,000h,000h,000h,000h	; b940  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b950  ................
	defb 0ffh,003h,0ffh,0ffh,0ffh,0cfh,0ffh,0ffh,0ffh,008h,0ffh,008h,000h,000h,000h,000h	; b960  ................
	defb 03ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b970  <...............
	defb 0f3h,00bh,000h,000h,000h,000h,000h,000h,010h,00bh,006h,009h,000h,000h,000h,009h	; b980  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b990  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba70  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baa0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bab0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bac0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bad0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bae0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baf0  ................
	defb 0e2h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb70  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bba0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbc0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbd0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbe0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbf0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc70  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bca0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcc0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcd0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bce0  ................
	defb 000h	; bcf0

; ----------------------------------------------------------------------
; DATOS resto_del_Apple_II_DOS: Un trozo del sistema DOS 3.3, en codigo del
;   6502
;   0xbcf1..0xc000  (783 bytes)
DATA_resto_del_Apple_II_DOS:
	defb 0a6h,09ch,0a6h,09bh,0a6h,09ah,080h,09ah,000h,000h,000h,000h,000h,000h,000h,0d3h	; bcf1  ................
	defb 09ch,081h,09eh,0bdh,09eh,075h,0aah,093h,0aah,060h,0aah,000h,09dh,0bbh,0b5h,0eah	; bd01  .....u...`......
	defb 09eh,011h,09fh,022h,09fh,02eh,09fh,051h,09fh,060h,09fh,070h,09fh,04eh,0a5h,012h	; bd11  ..."...Q.`.p.N..
	defb 0a4h,096h,0a3h,0d0h,0a4h,0efh,0a4h,062h,0a2h,070h,0a2h,074h,0a2h,0e9h,0a2h,01ah	; bd21  .......b.p.t....
	defb 0a5h,0c5h,0a5h,00fh,0a5h,0dch,0a5h,0a2h,0a2h,097h,0a2h,080h,0a2h,06dh,0a5h,032h	; bd31  .............m.2
	defb 0a2h,03ch,0a2h,028h,0a2h,02dh,0a2h,050h,0a2h,079h,0a5h,09dh,0a5h,030h,0a3h,05ch	; bd41  .<.(.-.P.y...0.\
	defb 0a3h,08dh,0a3h,07ch,0a2h,0fch,0a4h,0fch,0a4h,065h,0d8h,000h,0e0h,03ch,0d4h,0f2h	; bd51  ...|.....e...<..
	defb 0d4h,036h,0e8h,0e5h,0a4h,0e3h,0e3h,000h,0e0h,003h,0e0h,0fch,0a4h,0fch,0a4h,065h	; bd61  .6.............e
	defb 0d8h,000h,0e0h,03ch,0d4h,0f2h,0d4h,006h,0a5h,006h,0a5h,067h,010h,084h,09dh,03ch	; bd71  ...<.......g...<
	defb 00ch,0f2h,00ch,0adh,0e9h,0b7h,04ah,04ah,04ah,04ah,08dh,06ah,0aah,0adh,0eah,0b7h	; bd81  ......JJJJ.j....
	defb 08dh,068h,0aah,0adh,000h,0e0h,049h,020h,0d0h,011h,08dh,0b6h,0aah,0a2h,00ah,0bdh	; bd91  .h....I ........
	defb 061h,09dh,09dh,055h,09dh,0cah,0d0h,0f7h,04ch,0bch,09dh,0a9h,040h,08dh,0b6h,0aah	; bda1  a..U....L...@...
	defb 0a2h,00ch,0bdh,06bh,09dh,09dh,055h,09dh,0cah,0d0h,0f7h,038h,0b0h,012h,0adh,0b6h	; bdb1  ...k..U....8....
	defb 0aah,0d0h,004h,0a9h,020h,0d0h,005h,00ah,010h,005h,0a9h,04ch,020h,0b2h,0a5h,018h	; bdc1  .... ......L ...
	defb 008h,020h,051h,0a8h,0a9h,000h,08dh,05eh,0aah,08dh,052h,0aah,028h,06ah,08dh,051h	; bdd1  . Q....^..R.(j.Q
	defb 0aah,030h,003h,06ch,05eh,09dh,06ch,05ch,09dh,00ah,010h,019h,08dh,0b6h,0aah,0a2h	; bde1  .0.l^.l\........
	defb 00ch,0bdh,077h,09dh,09dh,055h,09dh,0cah,0d0h,0f7h,0a2h,01dh,0bdh,093h,0aah,09dh	; bdf1  ..w..U..........
	defb 075h,0aah,0cah,010h,0f7h,0adh,0b1h,0aah,08dh,057h,0aah,020h,0d4h,0a7h,0adh,0b3h	; be01  u........W. ....
	defb 0aah,0f0h,009h,048h,020h,09dh,0a6h,068h,0a0h,000h,091h,040h,020h,05bh,0a7h,0adh	; be11  ...H ..h...@ [..
	defb 05fh,0aah,0d0h,020h,0a2h,02fh,0bdh,051h,09eh,09dh,0d0h,003h,0cah,010h,0f7h,0adh	; be21  _.. ./.Q........
	defb 053h,09eh,08dh,0f3h,003h,049h,0a5h,08dh,0f4h,003h,0adh,052h,09eh,08dh,0f2h,003h	; be31  S....I.....R....
	defb 0a9h,006h,0d0h,005h,0adh,062h,0aah,0f0h,006h,08dh,05fh,0aah,04ch,080h,0a1h,060h	; be41  .....b...._.L..`
	defb 04ch,0bfh,09dh,04ch,084h,09dh,04ch,0fdh,0aah,04ch,0b5h,0b7h,0adh,00fh,09dh,0ach	; be51  L..L..L..L......
	defb 00eh,09dh,060h,0adh,0c2h,0aah,0ach,0c1h,0aah,060h,04ch,051h,0a8h,0eah,0eah,04ch	; be61  ..`......`LQ...L
	defb 059h,0fah,04ch,065h,0ffh,04ch,058h,0ffh,04ch,065h,0ffh,04ch,065h,0ffh,065h,0ffh	; be71  Y.Le.LX.Le.Le.e.
	defb 020h,0d1h,09eh,0adh,051h,0aah,0f0h,015h,048h,0adh,05ch,0aah,091h,028h,068h,030h	; be81   ...Q...H.\..(h0
	defb 003h,04ch,026h,0a6h,020h,0eah,09dh,0a4h,024h,0a9h,060h,091h,028h,0adh,0b3h,0aah	; be91  .L&. ...$.`.(...
	defb 0f0h,003h,020h,082h,0a6h,0a9h,003h,08dh,052h,0aah,020h,0bah,09fh,020h,0bah,09eh	; bea1  .. .....R. .. ..
	defb 08dh,05ch,0aah,08eh,05ah,0aah,04ch,0b3h,09fh,06ch,038h,000h,020h,0d1h,09eh,0adh	; beb1  .\..Z.L..l8. ...
	defb 052h,0aah,00ah,0aah,0bdh,011h,09dh,048h,0bdh,010h,09dh,048h,0adh,05ch,0aah,060h	; bec1  R......H...H.\.`
	defb 08dh,05ch,0aah,08eh,05ah,0aah,08ch,05bh,0aah,0bah,0e8h,0e8h,08eh,059h,0aah,0a2h	; bed1  .\..Z..[.....Y..
	defb 003h,0bdh,053h,0aah,095h,036h,0cah,010h,0f8h,060h,0aeh,0b7h,0aah,0f0h,003h,04ch	; bee1  ..S..6...`.....L
	defb 078h,09fh,0aeh,051h,0aah,0f0h,008h,0c9h,0bfh,0f0h,075h,0c5h,033h,0f0h,027h,0a2h	; bef1  x..Q......u.3.'.
	defb 002h,08eh,052h,0aah,0cdh,0b2h,0aah,0d0h,019h,0cah,08eh,052h,0aah,0cah,08eh,05dh	; bf01  ..R........R...]
	defb 0aah,0aeh,05dh,0aah,09dh,000h,002h,0e8h,08eh,05dh,0aah,0c9h,08dh,0d0h,075h,04ch	; bf11  ..]......]....uL
	defb 0cdh,09fh,0c9h,08dh,0d0h,07dh,0a2h,000h,08eh,052h,0aah,04ch,0a4h,09fh,0a2h,000h	; bf21  .....}...R.L....
	defb 08eh,052h,0aah,0c9h,08dh,0f0h,007h,0adh,0b3h,0aah,0f0h,067h,0d0h,05eh,048h,038h	; bf31  .R.........g.^H8
	defb 0adh,0b3h,0aah,0d0h,003h,020h,05eh,0a6h,068h,090h,0ech,0aeh,05ah,0aah,04ch,015h	; bf41  ..... ^.h...Z.L.
	defb 09fh,0c9h,08dh,0d0h,005h,0a9h,005h,08dh,052h,0aah,020h,00eh,0a6h,04ch,099h,09fh	; bf51  ........R. ..L..
	defb 0cdh,0b2h,0aah,0f0h,085h,0c9h,08ah,0f0h,0f1h,0a2h,004h,08eh,052h,0aah,0d0h,0e1h	; bf61  ............R...
	defb 0a9h,000h,08dh,052h,0aah,0f0h,025h,0a9h,000h,08dh,0b7h,0aah,020h,051h,0a8h,04ch	; bf71  ...R..%..... Q.L
	defb 0dch,0a4h,0adh,000h,002h,0cdh,0b2h,0aah,0f0h,00ah,0a9h,08dh,08dh,000h,002h,0a2h	; bf81  ................
	defb 000h,08eh,05ah,0aah,0a9h,040h,0d0h,006h,0a9h,010h,0d0h,002h,0a9h,020h,02dh,05eh	; bf91  ..Z..@....... -^
	defb 0aah,0f0h,00fh,020h,0bah,09fh,020h,0c5h,09fh,08dh,05ch,0aah,08ch,05bh,0aah,08eh	; bfa1  ... .. ...\..[..
	defb 05ah,0aah,020h,051h,0a8h,0aeh,059h,0aah,09ah,0adh,05ch,0aah,0ach,05bh,0aah,0aeh	; bfb1  Z. Q..Y...\..[..
	defb 05ah,0aah,038h,060h,06ch,036h,000h,0a9h,08dh,04ch,0c5h,09fh,0a0h,0ffh,08ch,05fh	; bfc1  Z.8`l6...L....._
	defb 0aah,0c8h,08ch,062h,0aah,0eeh,05fh,0aah,0a2h,000h,008h,0bdh,000h,002h,0cdh,0b2h	; bfd1  ...b.._.........
	defb 0aah,0d0h,001h,0e8h,08eh,05dh,0aah,020h,0a4h,0a1h,029h,07fh,059h,084h,0a8h,0c8h	; bfe1  .....]. ..).Y...
	defb 00ah,0f0h,002h,068h,008h,090h,0f0h,028h,0f0h,020h,0b9h,084h,0a8h,0d0h,0d6h	; bff1  ...h...(. .....
