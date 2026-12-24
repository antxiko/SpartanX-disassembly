; ==========================================================================
; Spartan X (Pony Canyon, 1985)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08580


; ----------------------------------------------------------------------
; DATOS rotulo_spartanx: El rotulo スパルタンX en puntos (x, y), nueve trazos
;   cerrados; lo lee la linea 180 del BASIC. Y = F0 levanta el lapiz, FF acaba
;   0x8580..0x86b4  (308 bytes)

; ----------------------------------------------------------------------
; ===== DIBUJOS PARA EL BASIC =====
; ----------------------------------------------------------------------
DATA_rotulo_spartanx:
	defb 012h,024h,00fh,02fh,025h,02fh,021h,03ch,019h,045h,010h,04ah,006h,04bh,000h,05ch,012h,057h,01dh,050h,029h,05ch,02bh,04dh	; 8580  .$./%/!<.E.J.K.\.W.P)\+M
	defb 026h,047h,02fh,036h,032h,024h,012h,024h,0ffh,0f0h,039h,024h,035h,042h,033h,048h,02eh,04bh,02bh,05ch,033h,059h,039h,053h	; 8598  &G/62$.$..9$5B3H.K+\3Y9S
	defb 03eh,048h,043h,024h,039h,024h,0ffh,0f0h,04dh,02dh,047h,02dh,044h,047h,046h,050h,04bh,057h,051h,05ch,052h,04dh,04eh,047h	; 85b0  >HC$9$..M-G-DGFPKWQ\RMNG
	defb 04dh,042h,050h,02eh,053h,02ch,056h,02ah,057h,025h,056h,020h,053h,01dh,050h,01dh,04ch,01dh,049h,020h,048h,025h,049h,02ah	; 85c8  MBP.S,V*W%V S.P.L.I H%I*
	defb 04dh,02dh,0ffh,0f0h,04dh,025h,050h,028h,052h,025h,050h,022h,04dh,025h,0ffh,0f0h,05bh,024h,05ah,042h,057h,04ah,054h,04dh	; 85e0  M-..M%P(R%P"M%..[$ZBWJTM
	defb 053h,05ch,05bh,057h,060h,051h,062h,048h,065h,024h,05bh,024h,0ffh,0f0h,067h,024h,063h,05ch,06fh,057h,077h,04dh,078h,03ch	; 85f8  S\[W`QbHe$[$..g$c\oWwMx<
	defb 06fh,047h,070h,024h,067h,024h,0ffh,0f0h,07eh,024h,07dh,035h,07ah,038h,079h,04ah,07fh,047h,083h,042h,087h,039h,087h,032h	; 8610  oGp$g$..~$}5z8yJ.G.B.9.2
	defb 091h,032h,091h,039h,08ah,036h,086h,041h,08fh,046h,08ch,04bh,087h,04dh,07eh,04bh,07eh,05ch,08ah,05ch,091h,059h,097h,053h	; 8628  .2.9.6.A.F.K.M~K~\.\.Y.S
	defb 09bh,048h,09bh,027h,087h,027h,087h,024h,07eh,024h,0ffh,0f0h,09dh,024h,09dh,032h,0a8h,039h,0aeh,03eh,0aeh,02fh,0a8h,02ah	; 8640  .H.'.'.$~$...$.2.9.>./.*
	defb 09ch,024h,0ffh,0f0h,0b1h,024h,0b2h,03fh,0b1h,047h,0ach,04bh,0a7h,04dh,09dh,04bh,0a1h,05ch,0adh,05ch,0b6h,056h,0bbh,050h	; 8658  .$...$.?.G.K.M.K.\.\.V.P
	defb 0beh,047h,0bbh,024h,0b1h,024h,0ffh,0f0h,0b5h,014h,0b6h,020h,0bbh,020h,0ceh,036h,0c4h,04eh,0bch,04eh,0beh,05ch,0dbh,05ch	; 8670  .G.$.$..... . .6.N.N.\.\
	defb 0d9h,04eh,0d2h,04eh,0d8h,041h,0e3h,04eh,0ddh,04eh,0dfh,05ch,0ffh,05ch,0fbh,04eh,0f7h,04eh,0deh,033h,0e7h,020h,0eeh,020h	; 8688  .N.N.A.N.N.\.\.N.N.3. . 
	defb 0ebh,014h,0d2h,014h,0d3h,020h,0d9h,020h,0d5h,029h,0cdh,020h,0d0h,020h,0cfh,014h,0b5h,014h,0ffh,0ffh	; 86a0  ..... . .). . ......

; ----------------------------------------------------------------------
; DATOS sala: Las rayas de la sala de los tres pisos: techo, paredes, suelo y
;   el borde de abajo (y = 143)
;   0x86b4..0x86dc  (40 bytes)
DATA_sala:
	defb 000h,000h,0ffh,000h,0ffh,0f0h,000h,007h,00dh,009h,0f2h,009h,0ffh,007h,0f2h,009h	; 86b4  ................
	defb 0f2h,070h,00dh,070h,00dh,009h,0ffh,0f0h,000h,07ah,00dh,070h,0f2h,070h,0ffh,07ah	; 86c4  .p.p.....z.p.p.z
	defb 0ffh,0f0h,000h,08fh,0ffh,08fh,0ffh,0ffh	; 86d4  ........

; ----------------------------------------------------------------------
; DATOS esquina_fuera: Lo que se borra de la sala, pintandolo de negro, donde
;   va la escalera: pisos 1 y 2
;   0x86dc..0x86e8  (12 bytes)
DATA_esquina_fuera:
	defb 0ffh,07ah,0f2h,070h,09ch,070h,0f2h,070h,0f2h,03eh,0ffh,0ffh	; 86dc  .z.p.p.p.>..

; ----------------------------------------------------------------------
; DATOS escalera: La escalera de la derecha: pisos 1 y 2
;   0x86e8..0x8762  (122 bytes)
DATA_escalera:
	defb 0feh,041h,0f2h,03eh,0cah,03eh,0cah,045h,0c3h,045h,0c3h,04ch,0bbh,04ch,0bbh,054h	; 86e8  .A.>.>.E.E.L.L.T
	defb 0b4h,054h,0b4h,05ah,0ach,05ah,0ach,061h,0a4h,061h,0a4h,068h,09ch,068h,09ch,070h	; 86f8  .T.Z.Z.a.a.h.h.p
	defb 0a2h,080h,0a2h,077h,0ach,077h,0ach,06fh,0b4h,06fh,0b4h,066h,0bdh,066h,0bdh,05dh	; 8708  ...w.w.o.o.f.f.]
	defb 0c6h,05dh,0c6h,054h,0cfh,054h,0cfh,04ch,0d7h,04ch,0d7h,043h,0feh,043h,0d7h,043h	; 8718  .].T.T.L.L.C.C.C
	defb 0cah,03eh,0cah,045h,0d7h,04ch,0cfh,04ch,0c3h,045h,0c3h,04ch,0cfh,054h,0c6h,054h	; 8728  .>.E.L.L.E.L.T.T
	defb 0bbh,04ch,0bbh,054h,0c6h,05dh,0bdh,05dh,0b4h,054h,0b4h,05ah,0bdh,066h,0b4h,066h	; 8738  .L.T.].].T.Z.f.f
	defb 0ach,05ah,0ach,061h,0b4h,06fh,0ach,06fh,0a4h,061h,0a4h,068h,0ach,077h,0a2h,077h	; 8748  .Z.a.o.o.a.h.w.w
	defb 09ch,068h,09ch,070h,0a2h,080h,0feh,080h,0ffh,0ffh	; 8758  .h.p......

; ----------------------------------------------------------------------
; DATOS zocalo_fuera: El trozo de raya que tapa la mesa, borrado: solo en el
;   piso 2
;   0x8762..0x8768  (6 bytes)
DATA_zocalo_fuera:
	defb 044h,070h,08eh,070h,0ffh,0ffh	; 8762

; ----------------------------------------------------------------------
; DATOS mesa: La mesa con sus dos sillas, de amarillo: solo en el piso 2
;   0x8768..0x87f6  (142 bytes)
DATA_mesa:
	defb 040h,075h,050h,075h,050h,078h,040h,078h,040h,075h,04eh,061h,08ch,061h,090h,075h	; 8768  @uPuPx@x@uNa.a.u
	defb 081h,075h,081h,078h,090h,078h,090h,075h,0ffh,0f0h,05bh,061h,05bh,059h,05dh,059h	; 8778  .u.x.x.u..[a[Y]Y
	defb 05dh,05bh,066h,05bh,066h,059h,068h,059h,068h,061h,073h,061h,073h,059h,075h,059h	; 8788  ][f[fYhYhasasYuY
	defb 075h,05bh,07eh,05bh,07eh,059h,080h,059h,080h,061h,0ffh,0f0h,083h,078h,083h,081h	; 8798  u[~[~Y.Y.a...x..
	defb 089h,081h,089h,078h,081h,078h,081h,085h,07eh,085h,07eh,07dh,073h,07dh,073h,085h	; 87a8  ...x.x..~.~}s}s.
	defb 070h,085h,070h,06dh,073h,06dh,073h,06eh,07eh,06eh,07eh,06dh,081h,06dh,081h,085h	; 87b8  p.pmsmsn~n~m.m..
	defb 0ffh,0f0h,04bh,078h,04bh,081h,050h,081h,050h,06dh,053h,06dh,053h,06eh,05eh,06eh	; 87c8  ..KxK.P.PmSmSn^n
	defb 05eh,06dh,061h,06dh,061h,085h,05eh,085h,05eh,07dh,053h,07dh,053h,085h,050h,085h	; 87d8  ^mama.^.^}S}S.P.
	defb 050h,081h,0ffh,0f0h,061h,075h,070h,075h,070h,078h,061h,078h,0ffh,0ffh	; 87e8  P...aupupxax..

; ----------------------------------------------------------------------
; DATOS carretera: La carretera de la calle: un trapecio que la linea 150
;   rellena con PAINT
;   0x87f6..0x8800  (10 bytes)
DATA_carretera:
	defb 010h,0bfh,078h,040h,088h,040h,0f0h,0bfh,0ffh,0ffh	; 87f6  ..x@.@....

; ======================================================================
; CODIGO 0x8800..0x89df  (479 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== CUENTAS Y AZAR =====
; ----------------------------------------------------------------------
multiplica:		; HL = HL x BC, a fuerza de sumas
	push de			;8800   ; guarda lo que toca
	push bc			;8801
	push af			;8802
	ld a,b			;8803   ; por cero?
	or c			;8804   ; B y C a cero a la vez
	jr nz,L_880E		;8805   ; no: hay que sumar
	ld hl,00000h		;8807   ; entonces, 0
L_880A:
	pop af			;880a
	pop bc			;880b
	pop de			;880c
	ret			;880d
L_880E:
	ld d,h			;880e   ; DE = lo que se suma
	ld e,l			;880f
L_8810:
	dec bc			;8810   ; una menos
	ld a,b			;8811   ; cuenta en BC
	or c			;8812
	jr z,L_880A		;8813   ; ya estan todas
	add hl,de			;8815   ; otra vez
	jr L_8810		;8816   ; hasta agotar BC
divide:		; BC = HL / DE, a fuerza de restas; en HL, lo que sobra
	push af			;8818   ; guarda A y DE
	push de			;8819
	ld a,d			;881a   ; entre cero: no hace nada, y BC se queda como estuviera
	or e			;881b   ; los 16 bits de una vez
	jr z,L_883D		;881c   ; divisor 0: a la salida
	ld a,e			;881e   ; entre 1?
	dec a			;881f   ; E = 1...
	or d			;8820   ; ...y D = 0
	jr nz,L_882A		;8821   ; no es 1
	ld b,h			;8823   ; entonces el cociente es el mismo numero
	ld c,l			;8824
	ld hl,00000h		;8825   ; no sobra nada
	jr L_883D		;8828   ; y a la salida
L_882A:
	ld bc,00000h		;882a   ; cuenta de cero
	ld a,h			;882d   ; 0 entre lo que sea, 0
	or l			;882e   ; el dividendo a cero
	jr z,L_883D		;882f
L_8831:
	inc bc			;8831   ; una resta mas
	or a			;8832   ; sin acarreo para el sbc
	sbc hl,de		;8833   ; quita DE
	jr z,L_883D		;8835   ; justo: acabado
	jr nc,L_8831		;8837   ; aun cabe
	dec bc			;8839   ; se ha pasado: devuelve la ultima
	add hl,de			;883a   ; en HL queda el resto
	jr L_883D		;883b   ; salta a la instruccion siguiente
L_883D:
	pop de			;883d   ; repone
	pop af			;883e
	ret			;883f
azar:		; HL = un numero de 0 a HL-1. Con HL = 0 reinicia la semilla y da 0
	push af			;8840   ; guarda todo menos HL
	push de			;8841
	push bc			;8842
	push hl			;8843
	ld hl,(08ac6h)		;8844   ; la semilla de la vez anterior
	ld de,03d09h		;8847   ; por 15625
	call por_de		;884a   ; semilla x 15625
	dec hl			;884d   ; menos 1
	ld (08ac6h),hl		;884e   ; y es la semilla nueva
	ld l,h			;8851   ; se usa solo su byte alto
	ld h,000h		;8852   ; 0 a 255
	pop de			;8854   ; el tope que pedian
	ld a,d			;8855   ; DE = tope
	or e			;8856
	jr nz,L_885D		;8857   ; no es cero
	ld (08ac6h),de		;8859   ; azar(0): semilla a cero
L_885D:
	call por_de		;885d   ; byte alto x tope
	ld l,h			;8860   ; y otra vez el byte alto: queda entre 0 y tope-1
	ld h,000h		;8861
	pop bc			;8863
	pop de			;8864
	pop af			;8865
	ret			;8866
por_de:		; HL = HL x DE, bit a bit
	ld b,h			;8867   ; BC = lo que se suma
	ld c,l			;8868
	ld hl,00000h		;8869   ; empieza en cero
	ld a,d			;886c   ; los ocho bits altos, si hay
	or a			;886d   ; si D es cero, se ahorra ocho pasos
	call nz,por_a		;886e   ; la parte alta del multiplicador
	ld a,e			;8871   ; y los ocho bajos
por_a:		; Ocho pasos de la multiplicacion, desplegados, uno por cada bit de A
	add hl,hl			;8872   ; bit 7
	rla			;8873
	jr nc,L_8877		;8874   ; con el bit a cero, no se suma
	add hl,bc			;8876   ; con el bit a uno, si
L_8877:
	add hl,hl			;8877   ; bit 6
	rla			;8878
	jr nc,L_887C		;8879
	add hl,bc			;887b
L_887C:
	add hl,hl			;887c   ; bit 5
	rla			;887d
	jr nc,L_8881		;887e
	add hl,bc			;8880
L_8881:
	add hl,hl			;8881   ; bit 4
	rla			;8882
	jr nc,L_8886		;8883
	add hl,bc			;8885
L_8886:
	add hl,hl			;8886   ; bit 3
	rla			;8887
	jr nc,L_888B		;8888
	add hl,bc			;888a
L_888B:
	add hl,hl			;888b   ; bit 2
	rla			;888c
	jr nc,L_8890		;888d
	add hl,bc			;888f
L_8890:
	add hl,hl			;8890   ; bit 1
	rla			;8891
	jr nc,L_8895		;8892
	add hl,bc			;8894
L_8895:
	add hl,hl			;8895   ; bit 0
	rla			;8896
	ret nc			;8897   ; el ultimo bit a cero
	add hl,bc			;8898
	ret			;8899

; ----------------------------------------------------------------------
; ===== LETRAS =====
; ----------------------------------------------------------------------
letrero:		; Escribe letreros desde DE: color, x, y y las letras; C2, sigue otro; B5, se acabo
	push hl			;889a
	push bc			;889b
	dec de			;889c   ; el bucle empieza sumando 1
L_889D:
	inc de			;889d
	ex de,hl			;889e   ; el color
	ld a,(hl)			;889f   ; 0xF370 es de este juego; el BASIC la puso a cero
	ld (0f370h),a		;88a0   ; el color con que se dibuja
	inc hl			;88a3
	ld b,(hl)			;88a4   ; B = x, en medias casillas
	inc hl			;88a5
	ld c,(hl)			;88a6   ; C = y, en medias casillas
	inc hl			;88a7
	ex de,hl			;88a8   ; DE vuelve a ser el texto
L_88A9:
	ld a,(de)			;88a9   ; la letra
	ld h,000h		;88aa
	ld l,a			;88ac
	ld a,(0f370h)		;88ad   ; el color con que se dibuja
	call letra		;88b0   ; la pinta y avanza
	inc de			;88b3
	ld a,(de)			;88b4
	cp 0c2h		;88b5   ; C2: empieza otro letrero
	jr z,L_889D		;88b7   ; color, x e y de otro
	cp 0b5h		;88b9   ; B5: el ultimo
	jr nz,L_88A9		;88bb   ; otra letra
	pop bc			;88bd
	pop hl			;88be
	ret			;88bf
letra:		; Pinta la letra L en (B, C), en medias casillas, de color A. Suma 2 a B
	push af			;88c0   ; guarda todo; el color, dos veces
	push hl			;88c1
	push de			;88c2
	push bc			;88c3
	push af			;88c4
	add hl,hl			;88c5   ; ocho bytes por letra
	add hl,hl			;88c6
	add hl,hl			;88c7
	ld de,08c10h		;88c8   ; 0x8C10 + 8 x 0x20 = 0x8D10: las letras empiezan en el espacio
	add hl,de			;88cb
	push hl			;88cc
	ld a,c			;88cd   ; C / 2: la fila
	srl a		;88ce
	ld h,000h		;88d0
	ld l,a			;88d2
	call por_256		;88d3   ; 256 bytes por fila de casillas
	push hl			;88d6
	ld a,b			;88d7
	srl a		;88d8   ; B / 2: la columna
	ld h,000h		;88da
	ld l,a			;88dc
	add hl,hl			;88dd   ; ocho bytes por casilla
	add hl,hl			;88de
	add hl,hl			;88df
	pop de			;88e0
	add hl,de			;88e1   ; HL = donde cae en los dibujos de la VRAM
	pop de			;88e2
	ex de,hl			;88e3
	bit 0,b		;88e4   ; en x impar cae entre dos casillas
	jr nz,L_8930		;88e6
	bit 0,c		;88e8   ; en y impar, entre dos filas
	jr nz,L_8900		;88ea
	push de			;88ec   ; en su sitio justo: ocho bytes seguidos
	ld bc,00008h		;88ed
	call 0005ch		;88f0   ; BIOS LDIRVM - Block transfers to VRAM from memory | el dibujo
	pop hl			;88f3
	call a_colores		;88f4   ; y a la tabla de colores
	ld bc,00008h		;88f7
	pop af			;88fa
	call 00056h		;88fb   ; BIOS FILVRM - Fills VRAM with value | el color, de una vez
	jr L_8971		;88fe
L_8900:
	inc de			;8900   ; A MEDIA CASILLA DE ALTO: media letra abajo de una casilla
	inc de			;8901
	inc de			;8902
	inc de			;8903
	push de			;8904
	push de			;8905
	ld bc,00004h		;8906   ; las cuatro filas de arriba
	push hl			;8909
	call 0005ch		;890a   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;890d
	pop hl			;890e
	call baja_fila_menos_4		;890f   ; la casilla de debajo
	ex de,hl			;8912
	ld bc,00004h		;8913   ; las otras cuatro filas de la letra
	add hl,bc			;8916
	call 0005ch		;8917   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;891a
	call a_colores		;891b   ; ahora los colores de las dos mitades
	pop af			;891e
	ld bc,00004h		;891f
	call 00056h		;8922   ; BIOS FILVRM - Fills VRAM with value
	call baja_fila_menos_4		;8925   ; la mitad de abajo
	ld bc,00004h		;8928
	call 00056h		;892b   ; BIOS FILVRM - Fills VRAM with value
	jr L_8971		;892e
L_8930:
	ex de,hl			;8930   ; A MEDIA CASILLA DE LADO
	bit 0,c		;8931
	jr nz,L_8948		;8933
	push hl			;8935   ; ocho filas partidas entre dos casillas vecinas
	ld a,008h		;8936
	call media_casilla		;8938
	pop hl			;893b
	pop af			;893c
	call a_colores		;893d   ; 16 bytes de color: las dos casillas
	ld bc,00010h		;8940
	call 00056h		;8943   ; BIOS FILVRM - Fills VRAM with value
	jr L_8971		;8946
L_8948:
	inc hl			;8948   ; A MEDIA CASILLA DE LADO Y DE ALTO: cuatro casillas
	inc hl			;8949
	inc hl			;894a
	inc hl			;894b
	push hl			;894c
	push hl			;894d
	ld a,004h		;894e   ; cuatro filas arriba
	call media_casilla		;8950
	pop hl			;8953
	call baja_fila_menos_4		;8954
	ld a,004h		;8957   ; y cuatro abajo
	call media_casilla		;8959
	pop hl			;895c
	call a_colores		;895d   ; los colores de las cuatro
	pop af			;8960
	call color_4		;8961
	call color_4		;8964
	ld bc,000ech		;8967   ; 0xEC = de vuelta a la fila de abajo
	add hl,bc			;896a
	call color_4		;896b
	call color_4		;896e
L_8971:
	pop bc			;8971   ; repone, y B avanza una letra
	pop de			;8972
	pop hl			;8973
	pop af			;8974
	inc b			;8975
	inc b			;8976
	ret			;8977
color_4:		; Cuatro bytes de color en HL y pasa a la casilla de al lado
	ld bc,00004h		;8978
	push hl			;897b
	call 00056h		;897c   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;897f
	call suma_8		;8980   ; ocho bytes mas alla
	ret			;8983
media_casilla:		; Pinta A filas de DE corridas cuatro puntos: medio byte en cada casilla
	ex af,af'			;8984   ; A pasa al otro juego de registros: es la cuenta
	call 0004ah		;8985   ; BIOS RDVRM - Reads the content of VRAM | lo que ya habia a la izquierda
	and 0f0h		;8988   ; se conserva su mitad
	ex de,hl			;898a
	ld b,(hl)			;898b   ; guarda el byte del dibujo para reponerlo
	rld		;898c   ; gira medio byte: entra la mitad izquierda
	ld c,(hl)			;898e   ; C = la otra mitad, para la casilla de al lado
	ld (hl),b			;898f   ; el dibujo, como estaba
	ex de,hl			;8990
	call 0004dh		;8991   ; BIOS WRTVRM - Writes data in VRAM | la casilla de la izquierda
	ld a,c			;8994
	call suma_8		;8995   ; ocho bytes mas alla
	call 0004dh		;8998   ; BIOS WRTVRM - Writes data in VRAM | la de la derecha: lo que hubiera ahi se pierde
	dec bc			;899b   ; BC valia 8: vuelve atras 7
	or a			;899c
	sbc hl,bc		;899d
	inc de			;899f   ; la fila siguiente
	ex af,af'			;89a0   ; una menos
	dec a			;89a1
	jr nz,media_casilla		;89a2
	ret			;89a4

; ----------------------------------------------------------------------
; ===== MELODIAS ESCRITAS CON LETRAS =====
; ----------------------------------------------------------------------
toca_melodia:		; Toca el texto de DE: parejas de letra (nota) y cifra (duracion), hasta B5. El juego espera a que acabe
	push af			;89a5
	push hl			;89a6
	push de			;89a7
	push bc			;89a8
L_89A9:
	ld a,(de)			;89a9   ; la nota
	cp 0b5h		;89aa   ; B5: fin
	jr nz,L_89B3		;89ac
L_89AE:
	pop bc			;89ae   ; salida que comparten muchas rutinas: repone BC, DE, HL y A
	pop de			;89af
	pop hl			;89b0
	pop af			;89b1
	ret			;89b2
L_89B3:
	sub 040h		;89b3   ; @ es 0, A es 1, B es 2...
	add a,a			;89b5   ; dos bytes por nota
	ld b,000h		;89b6
	ld c,a			;89b8
	ld hl,089dfh		;89b9   ; la tabla de tonos
	add hl,bc			;89bc
	ld c,(hl)			;89bd   ; BC = el periodo para el PSG
	inc hl			;89be
	ld b,(hl)			;89bf
	inc de			;89c0
	push de			;89c1
	push bc			;89c2
	ld a,(de)			;89c3   ; la cifra
	sub 030h		;89c4   ; 0 a 6
	add a,a			;89c6
	ld b,000h		;89c7
	ld c,a			;89c9
	ld hl,089fdh		;89ca   ; la tabla de duraciones
	add hl,bc			;89cd
	ld e,(hl)			;89ce
	inc hl			;89cf
	ld d,(hl)			;89d0
	ex de,hl			;89d1
	pop de			;89d2   ; DE = el periodo
	call nota		;89d3   ; la nota, ese rato
	ld h,002h		;89d6   ; un silencio de 0x200 vueltas entre nota y nota
	call espera		;89d8
	pop de			;89db
	inc de			;89dc   ; la pareja siguiente
	jr L_89A9		;89dd

; ----------------------------------------------------------------------
; DATOS tonos: Los periodos de @ (silencio) y de A a N: dos octavas de do a
;   si, sin sostenidos. A es el do central
;   0x89df..0x89fd  (30 bytes)
DATA_tonos:
	defw 00000h,001ach,0017dh,00153h,00140h,0011dh,000feh,000e2h,000d6h,000beh,000a9h,000a0h,0008fh,0007fh,00071h	; 89df

; ----------------------------------------------------------------------
; DATOS duraciones: Las siete duraciones, en vueltas de espera
;   0x89fd..0x8a0b  (14 bytes)
DATA_duraciones:
	defw 01388h,01d4ch,02710h,03a98h,04e20h,07530h,09c40h	; 89fd

; ======================================================================
; CODIGO 0x8a0b..0x8ac6  (187 bytes)
; ======================================================================


nota:		; Suena el periodo DE por el canal A mientras espera HL vueltas
	push af			;8a0b   ; guarda lo que toca
	push hl			;8a0c
	push de			;8a0d
	xor a			;8a0e   ; registro 0: el tono, byte bajo
	call 00093h		;8a0f   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,d			;8a12   ; registro 1: el alto
	inc a			;8a13
	call 00093h		;8a14   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,0beh		;8a17   ; registro 7 = BE: solo tono, y solo el canal A
	ld a,007h		;8a19
	call 00093h		;8a1b   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,00fh		;8a1e   ; registro 8: a todo volumen
	inc a			;8a20
	call 00093h		;8a21   ; BIOS WRTPSG - Writes data to PSG-register
	call espera		;8a24   ; mientras, el programa parado
	ld a,008h		;8a27   ; y calla
	ld e,000h		;8a29
	call 00093h		;8a2b   ; BIOS WRTPSG - Writes data to PSG-register
	pop de			;8a2e
	pop hl			;8a2f
	pop af			;8a30
	ret			;8a31
espera:		; HL vueltas en balde, leyendo la memoria hacia abajo
	ld a,(hl)			;8a32   ; lee por perder tiempo
	dec hl			;8a33
	ld a,h			;8a34
	or l			;8a35
	jr nz,espera		;8a36
	ret			;8a38

; ----------------------------------------------------------------------
; ===== FIGURAS EN CASILLAS =====
; ----------------------------------------------------------------------
dibujo_suelto:		; Pinta en la columna B y la fila C el dibujo de HL, de color A: ancho, alto y sus casillas
	push af			;8a39
	push hl			;8a3a
	push de			;8a3b
	push bc			;8a3c
	call mide_dibujo		;8a3d   ; lee el ancho y el alto y calcula el sitio
L_8A40:
	push bc			;8a40
	push de			;8a41
	push hl			;8a42
	ld bc,(0f374h)		;8a43   ; una fila de casillas
	call 0005ch		;8a47   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;8a4a
	pop hl			;8a4b
	push hl			;8a4c
	call a_colores		;8a4d   ; la tabla de colores
	ld a,(0f370h)		;8a50   ; toda la fila de un color
	ld bc,(0f374h)		;8a53   ; los bytes de cada fila
	call 00056h		;8a57   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;8a5a
	call baja_fila		;8a5b   ; una fila mas abajo
	ex de,hl			;8a5e
	ld bc,(0f374h)		;8a5f   ; el dibujo avanza
	add hl,bc			;8a63
	pop bc			;8a64
	djnz L_8A40		;8a65
	jp L_89AE		;8a67   ; repone y vuelve
tapa_dibujo:		; Borra el hueco de ese mismo dibujo y le pone el color A
	push af			;8a6a
	push hl			;8a6b
	push de			;8a6c
	push bc			;8a6d
	call mide_dibujo		;8a6e
	ex de,hl			;8a71   ; HL = el sitio en la VRAM
L_8A72:
	push bc			;8a72
	push hl			;8a73
	push hl			;8a74
	ld bc,(0f374h)		;8a75   ; los bytes de cada fila
	xor a			;8a79   ; a cero
	call 00056h		;8a7a   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;8a7d
	call a_colores		;8a7e
	ld bc,(0f374h)		;8a81   ; los bytes de cada fila
	ld a,(0f370h)		;8a85   ; el color con que se dibuja
	call 00056h		;8a88   ; BIOS FILVRM - Fills VRAM with value | y el color
	pop hl			;8a8b
	call baja_fila		;8a8c   ; la fila de debajo
	pop bc			;8a8f
	djnz L_8A72		;8a90   ; las filas que tenga
	jp L_89AE		;8a92
por_256:		; HL = HL x 256
	add hl,hl			;8a95   ; ocho doblados
	add hl,hl			;8a96
	add hl,hl			;8a97
	add hl,hl			;8a98
	add hl,hl			;8a99
	add hl,hl			;8a9a
	add hl,hl			;8a9b
	add hl,hl			;8a9c
	ret			;8a9d   ; y vuelve
mide_dibujo:		; Saca de HL el ancho y el alto (B), y pone en DE el sitio de la VRAM
	ld (0f370h),a		;8a9e   ; el color con que se dibuja
	push hl			;8aa1
	ld h,000h		;8aa2
	ld l,c			;8aa4   ; 256 bytes por fila
	call por_256		;8aa5   ; fila x 256
	push hl			;8aa8
	ld h,000h		;8aa9
	ld l,b			;8aab
	add hl,hl			;8aac   ; ocho por columna
	add hl,hl			;8aad
	add hl,hl			;8aae
	pop de			;8aaf
	add hl,de			;8ab0   ; fila y columna juntas
	ex de,hl			;8ab1   ; DE = el sitio en los dibujos
	pop hl			;8ab2
	ld c,(hl)			;8ab3   ; el ancho
	inc hl			;8ab4
	ld b,(hl)			;8ab5   ; el alto
	inc hl			;8ab6
	push hl			;8ab7
	ld h,000h		;8ab8
	ld l,c			;8aba
	ld (0f372h),hl		;8abb   ; las casillas de ancho
	add hl,hl			;8abe   ; por ocho: los bytes de cada fila
	add hl,hl			;8abf
	add hl,hl			;8ac0
	ld (0f374h),hl		;8ac1   ; los bytes de cada fila
	pop hl			;8ac4
	ret			;8ac5

; ----------------------------------------------------------------------
; DATOS semilla: La semilla del azar
;   0x8ac6..0x8ac8  (2 bytes)
DATA_semilla:
	defb 062h,082h	; 8ac6

; ======================================================================
; CODIGO 0x8ac8..0x8d0c  (580 bytes)
; ======================================================================


figura:		; Pinta en casillas la figura L, de 4 x 4, en (B, C) medias casillas, de color A
	push af			;8ac8
	push hl			;8ac9
	push de			;8aca
	push bc			;8acb
	ld (0f370h),a		;8acc   ; el color con que se dibuja
	call dir_figura		;8acf   ; HL = 0xAA00 + 128 x figura
	push hl			;8ad2
	ld a,c			;8ad3   ; la fila
	srl a		;8ad4
	ld h,000h		;8ad6
	ld l,a			;8ad8
	call por_256		;8ad9   ; C / 2 filas, por 256
	push hl			;8adc
	ld a,b			;8add   ; B / 2 columnas, por 8
	srl a		;8ade   ; la columna
	ld h,000h		;8ae0
	ld l,a			;8ae2
	add hl,hl			;8ae3
	add hl,hl			;8ae4
	add hl,hl			;8ae5
	pop de			;8ae6
	add hl,de			;8ae7   ; HL = el sitio en los dibujos
	pop de			;8ae8
	ex de,hl			;8ae9   ; DE = el sitio, HL = la figura
	bit 0,b		;8aea   ; en x impar?
	jp nz,figura_corrida		;8aec   ; a media casilla de lado: aparte
	bit 0,c		;8aef   ; en y impar?
	jr nz,L_8B1B		;8af1   ; y a media de alto, tambien
	ld b,004h		;8af3   ; en su sitio: cuatro filas de 32 bytes
L_8AF5:
	push bc			;8af5
	push hl			;8af6
	push de			;8af7
	push de			;8af8
	ld bc,00020h		;8af9   ; cuatro casillas de golpe
	call 0005ch		;8afc   ; BIOS LDIRVM - Block transfers to VRAM from memory | los puntos
	pop hl			;8aff
	call a_colores		;8b00   ; y su color
	ld bc,00020h		;8b03
	ld a,(0f370h)		;8b06   ; el color con que se dibuja
	call 00056h		;8b09   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;8b0c
	call baja_fila		;8b0d   ; 256 mas: la fila de abajo
	ex de,hl			;8b10
	pop hl			;8b11
	call suma_32		;8b12   ; la fila siguiente del dibujo
	pop bc			;8b15
	djnz L_8AF5		;8b16   ; cuatro veces
	jp L_89AE		;8b18   ; repone los registros y vuelve
L_8B1B:
	inc de			;8b1b   ; A MEDIA CASILLA DE ALTO
	inc de			;8b1c
	inc de			;8b1d
	inc de			;8b1e
	ld b,004h		;8b1f   ; cuatro filas
L_8B21:
	push bc			;8b21
	push de			;8b22
	ld b,004h		;8b23   ; de cuatro casillas
L_8B25:
	push bc			;8b25
	push hl			;8b26
	push de			;8b27
	push de			;8b28
	push de			;8b29
	push hl			;8b2a
	ld bc,00004h		;8b2b   ; cuatro bytes
	call 0005ch		;8b2e   ; BIOS LDIRVM - Block transfers to VRAM from memory | la mitad de arriba
	pop de			;8b31
	pop hl			;8b32
	call baja_fila_menos_4		;8b33   ; y la de abajo, una fila mas alla
	ex de,hl			;8b36   ; HL = la figura
	ld bc,00004h		;8b37
	add hl,bc			;8b3a   ; sus otros cuatro bytes
	call 0005ch		;8b3b   ; BIOS LDIRVM - Block transfers to VRAM from memory | en la casilla de abajo
	pop hl			;8b3e
	call a_colores		;8b3f   ; los colores de las dos mitades
	ld a,(0f370h)		;8b42   ; sus colores
	ld bc,00004h		;8b45
	call 00056h		;8b48   ; BIOS FILVRM - Fills VRAM with value
	call baja_fila_menos_4		;8b4b   ; 252 mas alla: la parte de arriba de la casilla de abajo
	ld bc,00004h		;8b4e
	call 00056h		;8b51   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;8b54
	call suma_8		;8b55   ; la casilla de al lado
	ex de,hl			;8b58
	pop hl			;8b59
	call suma_8		;8b5a   ; ocho bytes: la casilla siguiente
	pop bc			;8b5d
	djnz L_8B25		;8b5e   ; cuatro casillas
	ex de,hl			;8b60
	pop hl			;8b61
	call baja_fila		;8b62   ; cuatro casillas atras y una fila abajo
	ex de,hl			;8b65
	pop bc			;8b66
	djnz L_8B21		;8b67   ; cuatro filas
	jp L_89AE		;8b69
a_colores:		; HL + 0x2000: de los dibujos a los colores
	ld bc,02000h		;8b6c
	add hl,bc			;8b6f
	ret			;8b70
baja_fila:		; HL + 0x100: la fila siguiente
	ld bc,00004h		;8b71
	add hl,bc			;8b74
baja_fila_menos_4:		; HL + 0xFC: la fila siguiente, cuatro bytes atras
	ld bc,000dch		;8b75
	add hl,bc			;8b78
suma_32:		; HL + 32: cuatro casillas
	ld bc,00018h		;8b79
	add hl,bc			;8b7c
suma_8:		; HL + 8: la casilla de al lado
	ld bc,00008h		;8b7d
	add hl,bc			;8b80
	ret			;8b81
cuarto:		; Una casilla partida en cuatro: media fila arriba y media abajo
	push hl			;8b82
	push hl			;8b83
	ld a,004h		;8b84
	call media_casilla		;8b86   ; cuatro filas de puntos, partidas
	pop hl			;8b89
	call baja_fila_menos_4		;8b8a   ; la fila de debajo
	ld a,004h		;8b8d
	call media_casilla		;8b8f   ; las otras cuatro
	pop hl			;8b92
	call suma_8		;8b93   ; y la casilla siguiente
	ret			;8b96
colores_5:		; Cinco casillas de color a media altura
	ld b,005h		;8b97
L_8B99:
	push bc			;8b99
	call color_4		;8b9a
	pop bc			;8b9d
	djnz L_8B99		;8b9e   ; cinco: la figura corrida ocupa una mas
	ret			;8ba0
figura_corrida:		; A media casilla de lado
	ex de,hl			;8ba1
	bit 0,c		;8ba2   ; y de alto?
	jr nz,L_8BC7		;8ba4   ; las dos cosas
	ld b,004h		;8ba6   ; cuatro filas
L_8BA8:
	push bc			;8ba8
	push hl			;8ba9
	push hl			;8baa
	ld a,020h		;8bab   ; 32 bytes corridos medio byte
	call media_casilla		;8bad   ; 32 filas de puntos: cuatro casillas
	pop hl			;8bb0
	ld a,(0f370h)		;8bb1   ; el color con que se dibuja
	call a_colores		;8bb4   ; los colores
	ld bc,00028h		;8bb7   ; 40 bytes de color: cinco casillas
	call 00056h		;8bba   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;8bbd
	call baja_fila		;8bbe   ; la fila de abajo
	pop bc			;8bc1
	djnz L_8BA8		;8bc2   ; cuatro filas de casillas
	jp L_89AE		;8bc4
L_8BC7:
	inc hl			;8bc7   ; y tambien a media altura
	inc hl			;8bc8
	inc hl			;8bc9
	inc hl			;8bca
	ld b,004h		;8bcb
L_8BCD:
	push bc			;8bcd   ; cuatro filas de cuatro casillas partidas en cuatro
	push hl			;8bce
	push hl			;8bcf
	call cuarto		;8bd0   ; primera casilla
	call cuarto		;8bd3   ; segunda
	call cuarto		;8bd6   ; tercera
	call cuarto		;8bd9   ; cuarta
	pop hl			;8bdc
	call a_colores		;8bdd
	ld a,(0f370h)		;8be0   ; el color con que se dibuja
	call colores_5		;8be3   ; los colores de arriba
	ld bc,000d4h		;8be6   ; vuelve a la fila de debajo
	add hl,bc			;8be9
	call colores_5		;8bea   ; y los de abajo
	pop hl			;8bed
	call baja_fila		;8bee   ; la fila de abajo
	pop bc			;8bf1
	djnz L_8BCD		;8bf2   ; cuatro
L_8BF4:
	jp L_89AE		;8bf4   ; a la salida comun

; ----------------------------------------------------------------------
; ===== FIGURAS EN SPRITES =====
; ----------------------------------------------------------------------
figura_sprites:		; Pone la figura L con cuatro sprites de 16 x 16: grupo DE (0, el de Jackie; 1, el otro...), en (B, C) puntos, de color A
	push af			;8bf7
	push hl			;8bf8
	push de			;8bf9
	push bc			;8bfa
	push af			;8bfb
	push bc			;8bfc
	ex de,hl			;8bfd   ; 16 dibujos por grupo
	add hl,hl			;8bfe
	add hl,hl			;8bff
	add hl,hl			;8c00
	add hl,hl			;8c01
	ex de,hl			;8c02   ; DE = 16 x grupo
	push de			;8c03
	push de			;8c04
	call dir_figura		;8c05   ; HL = la figura
	pop de			;8c08
	push hl			;8c09
	ld a,e			;8c0a
	ld hl,01b02h		;8c0b   ; los numeros de dibujo, en la tabla de sprites
	add hl,de			;8c0e
	ex de,hl			;8c0f   ; DE = donde va el numero de dibujo
	add hl,hl			;8c10   ; ocho bytes por dibujo
	add hl,hl			;8c11
	add hl,hl			;8c12
	ld b,h			;8c13
	ld c,l			;8c14
	ld hl,03800h		;8c15   ; 0x3800: los dibujos de los sprites
	add hl,bc			;8c18
	ex de,hl			;8c19   ; DE = donde van los puntos
	ld bc,00004h		;8c1a
	call numeros_sprite		;8c1d   ; apunta los cuatro numeros: n, n+4, n+8 y n+12
	pop hl			;8c20
	ld bc,00000h		;8c21   ; el cuarto de arriba a la izquierda
	call cuarto_sprite		;8c24   ; cuarto 0
	ld bc,00008h		;8c27   ; su mitad derecha, una casilla mas alla
	call cuarto_sprite		;8c2a   ; cuarto 1
	ld bc,00040h		;8c2d   ; el de abajo a la izquierda
	call cuarto_sprite		;8c30   ; cuarto 2
	ld bc,00048h		;8c33   ; y su mitad derecha
	call cuarto_sprite		;8c36   ; cuarto 3
	pop bc			;8c39
	ld hl,01b00h		;8c3a   ; la tabla de sprites
	add hl,bc			;8c3d
	pop bc			;8c3e
	pop af			;8c3f
	call dos_sprites		;8c40   ; los dos de arriba
	call dos_sprites		;8c43   ; y los dos de abajo, 16 puntos mas abajo
	jr L_8BF4		;8c46   ; a la salida comun
dos_sprites:		; Y, X y color de dos sprites seguidos, en la fila C
	push af			;8c48   ; tres copias del color
	push af			;8c49
	push af			;8c4a
	ld a,c			;8c4b   ; la Y
	call 0004dh		;8c4c   ; BIOS WRTVRM - Writes data in VRAM | el primero de los dos
	inc hl			;8c4f
	ld a,b			;8c50   ; la X
	call 0004dh		;8c51   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;8c54   ; el dibujo ya esta puesto
	inc hl			;8c55
	pop af			;8c56
	call 0004dh		;8c57   ; BIOS WRTVRM - Writes data in VRAM | el color
	inc hl			;8c5a
	ld a,c			;8c5b   ; el de al lado: la misma Y
	call 0004dh		;8c5c   ; BIOS WRTVRM - Writes data in VRAM | el segundo
	inc hl			;8c5f
	ld a,b			;8c60   ; 16 puntos a la derecha
	add a,010h		;8c61   ; 16 puntos mas a la derecha
	call 0004dh		;8c63   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;8c66
	inc hl			;8c67
	pop af			;8c68
	call 0004dh		;8c69   ; BIOS WRTVRM - Writes data in VRAM | y el color
	inc hl			;8c6c
	ld a,c			;8c6d   ; la fila de abajo, para la proxima
	add a,010h		;8c6e   ; 16 puntos mas abajo
	ld c,a			;8c70
	pop af			;8c71
	ret			;8c72
cuarto_sprite:		; Copia cuatro medias columnas de la figura al dibujo del sprite
	push de			;8c73
	call suma_a_de		;8c74   ; DE + BC: el cuarto que toca
	ld b,004h		;8c77   ; dos casillas de la columna, y las dos de la de al lado
L_8C79:
	push bc			;8c79
	push hl			;8c7a
	push de			;8c7b
	ld bc,00008h		;8c7c
	call 0005ch		;8c7f   ; BIOS LDIRVM - Block transfers to VRAM from memory | ocho bytes
	pop de			;8c82
	pop hl			;8c83
	call suma_8		;8c84   ; ocho bytes mas alla en la VRAM
	ld bc,00010h		;8c87   ; en el sprite va por columnas
	call suma_a_de		;8c8a   ; 16 mas alla en la figura: dos casillas
	pop bc			;8c8d
	djnz L_8C79		;8c8e   ; cuatro trozos
	pop de			;8c90
	ret			;8c91
suma_a_de:		; DE = DE + BC
	ex de,hl			;8c92
	add hl,bc			;8c93
	ex de,hl			;8c94
	ret			;8c95
numeros_sprite:		; Escribe A, A+4, A+8 y A+12 cada cuatro bytes
	push af			;8c96
	call 0004dh		;8c97   ; BIOS WRTVRM - Writes data in VRAM | el numero de dibujo
	pop af			;8c9a
	add hl,bc			;8c9b
	add a,004h		;8c9c
	ld b,a			;8c9e
	and 00fh		;8c9f   ; al acabar el grupo
	ret z			;8ca1   ; multiplo de 16: los cuatro puestos
	ld a,b			;8ca2
	ld b,000h		;8ca3
	jr numeros_sprite		;8ca5
dir_figura:		; HL = 0xAA00 + 128 x HL
	add hl,hl			;8ca7   ; siete doblados: por 128
	add hl,hl			;8ca8
	add hl,hl			;8ca9
	add hl,hl			;8caa
	add hl,hl			;8cab
	add hl,hl			;8cac
	add hl,hl			;8cad
	ld de,0aa00h		;8cae   ; la figura 0
	add hl,de			;8cb1
	ret			;8cb2

; ----------------------------------------------------------------------
; ===== EL FONDO DE DETRAS DEL TERCER ENEMIGO =====
; ----------------------------------------------------------------------
guarda_fondo:		; Copia a 0xF2D0 las 4 filas de 5 casillas que va a tapar: el tercer enemigo no es un sprite
	push af			;8cb3
	push hl			;8cb4
	push de			;8cb5
	push bc			;8cb6
	call sitio_fondo		;8cb7   ; el sitio en la VRAM y en la memoria
L_8CBA:
	push bc			;8cba
	push hl			;8cbb
	push de			;8cbc
	ld bc,00028h		;8cbd   ; 40 bytes: cinco casillas
	call 00059h		;8cc0   ; BIOS LDIRMV - Block transfers to memory from VRAM | de la VRAM a la memoria
	pop hl			;8cc3
	ld bc,00028h		;8cc4
	add hl,bc			;8cc7
	ex de,hl			;8cc8
	pop hl			;8cc9
	call baja_fila		;8cca
	pop bc			;8ccd   ; cuatro filas
	djnz L_8CBA		;8cce   ; cuatro filas de casillas
	jp L_89AE		;8cd0
repone_fondo:		; Lo contrario: vuelve a poner el fondo
	push af			;8cd3
	push hl			;8cd4
	push de			;8cd5
	push bc			;8cd6
	call sitio_fondo		;8cd7
	ex de,hl			;8cda   ; HL = lo guardado
L_8CDB:
	push bc			;8cdb
	push hl			;8cdc
	push de			;8cdd
	ld bc,00028h		;8cde
	call 0005ch		;8ce1   ; BIOS LDIRVM - Block transfers to VRAM from memory | de la memoria a la VRAM
	pop hl			;8ce4
	call baja_fila		;8ce5   ; la fila siguiente
	ex de,hl			;8ce8
	pop hl			;8ce9
	ld bc,00028h		;8cea
	add hl,bc			;8ced
	pop bc			;8cee
	djnz L_8CDB		;8cef   ; las cuatro
	jp L_89AE		;8cf1
sitio_fondo:		; DE = la columna B (en medias casillas) y la fila C en la VRAM; HL queda en 0xF2D0
	ld h,000h		;8cf4
	ld l,c			;8cf6   ; fila x 256
	call por_256		;8cf7   ; 256 por fila
	push hl			;8cfa
	ld a,b			;8cfb   ; columna x 8
	srl a		;8cfc
	ld h,000h		;8cfe
	ld l,a			;8d00
	add hl,hl			;8d01
	add hl,hl			;8d02
	add hl,hl			;8d03
	pop de			;8d04
	add hl,de			;8d05
	ld de,0f2d0h		;8d06   ; justo donde acaba el programa
	ld b,004h		;8d09   ; cuatro filas
	ret			;8d0b

; ----------------------------------------------------------------------
; DATOS letras: Las letras, 8 bytes cada una, desde el espacio (0x8D10). De la
;   b a la e, los cuatro trozos de la X grande de SPARTAN X; de la f a la i,
;   cuatro hombrecitos
;   0x8d0c..0x8f70  (612 bytes)
DATA_letras:
	defb 000h,000h,000h,000h	; 8d0c
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8d10  ........
	defb 000h,018h,018h,018h,018h,018h,000h,018h	; 8d18  ........
	defb 000h,06ch,06ch,06ch,000h,000h,000h,000h	; 8d20  .lll....
	defb 000h,06ch,0feh,06ch,06ch,06ch,0feh,06ch	; 8d28  .l.lll.l
	defb 000h,010h,07ch,090h,07ch,012h,07ch,010h	; 8d30  ..|.|.|.
	defb 000h,0c2h,0c4h,008h,010h,020h,046h,086h	; 8d38  ..... F.
	defb 000h,078h,084h,048h,030h,07ah,084h,07ah	; 8d40  .x.H0z.z
	defb 000h,018h,018h,030h,000h,000h,000h,000h	; 8d48  ...0....
	defb 000h,00ch,018h,030h,030h,030h,018h,00ch	; 8d50  ...000..
	defb 000h,060h,030h,018h,018h,018h,030h,060h	; 8d58  .`0...0`
	defb 000h,010h,054h,038h,0feh,038h,054h,010h	; 8d60  ..T8.8T.
	defb 000h,010h,010h,010h,0feh,010h,010h,010h	; 8d68  ........
	defb 000h,000h,000h,000h,000h,010h,010h,020h	; 8d70  ....... 
	defb 000h,000h,000h,000h,0feh,000h,000h,000h	; 8d78  ........
	defb 000h,000h,000h,000h,000h,000h,018h,018h	; 8d80  ........
	defb 000h,002h,004h,008h,010h,020h,040h,080h	; 8d88  ..... @.
	defb 000h,07ch,0c6h,0ceh,0d6h,0e6h,0c6h,07ch	; 8d90  .|.....|
	defb 000h,018h,038h,078h,018h,018h,018h,07eh	; 8d98  ..8x...~
	defb 000h,07ch,0c6h,006h,03ch,060h,0c0h,0feh	; 8da0  .|..<`..
	defb 000h,07ch,0c6h,006h,01ch,006h,0c6h,07ch	; 8da8  .|.....|
	defb 000h,03ch,06ch,0cch,0cch,0cch,0feh,00ch	; 8db0  .<l.....
	defb 000h,0feh,0c0h,0fch,006h,0c6h,0c6h,07ch	; 8db8  .......|
	defb 000h,07ch,0c0h,0c0h,0fch,0c6h,0c6h,07ch	; 8dc0  .|.....|
	defb 000h,0feh,006h,00ch,018h,018h,018h,018h	; 8dc8  ........
	defb 000h,07ch,0c6h,0c6h,07ch,0c6h,0c6h,07ch	; 8dd0  .|..|..|
	defb 000h,07ch,0c6h,0c6h,07eh,006h,006h,07ch	; 8dd8  .|..~..|
	defb 000h,000h,018h,000h,000h,000h,018h,000h	; 8de0  ........
	defb 000h,000h,018h,000h,000h,018h,018h,030h	; 8de8  .......0
	defb 000h,00eh,018h,030h,060h,030h,018h,00eh	; 8df0  ...0`0..
	defb 000h,000h,000h,0feh,000h,0feh,000h,000h	; 8df8  ........
	defb 000h,060h,030h,018h,00ch,018h,030h,060h	; 8e00  .`0...0`
	defb 000h,07ch,0c6h,00ch,018h,018h,000h,018h	; 8e08  .|......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8e10  ........
	defb 000h,07ch,0c6h,0c6h,0c6h,0feh,0c6h,0c6h	; 8e18  .|......
	defb 000h,0fch,0c6h,0c6h,0fch,0c6h,0c6h,0fch	; 8e20  ........
	defb 000h,07ch,0c6h,0c6h,0c0h,0c6h,0c6h,07ch	; 8e28  .|.....|
	defb 000h,0fch,0c6h,0c6h,0c6h,0c6h,0c6h,0fch	; 8e30  ........
	defb 000h,0feh,0c0h,0c0h,0f8h,0c0h,0c0h,0feh	; 8e38  ........
	defb 000h,0feh,0c0h,0c0h,0f8h,0c0h,0c0h,0c0h	; 8e40  ........
	defb 000h,07ch,0c6h,0c0h,0deh,0c6h,0c6h,07eh	; 8e48  .|.....~
	defb 000h,0c6h,0c6h,0c6h,0feh,0c6h,0c6h,0c6h	; 8e50  ........
	defb 000h,03ch,018h,018h,018h,018h,018h,03ch	; 8e58  .<.....<
	defb 000h,01eh,00ch,00ch,00ch,00ch,0cch,078h	; 8e60  .......x
	defb 000h,0c6h,0cch,0d8h,0f0h,0f8h,0cch,0c6h	; 8e68  ........
	defb 000h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0feh	; 8e70  ........
	defb 000h,082h,0c6h,0eeh,0feh,0d6h,0c6h,0c6h	; 8e78  ........
	defb 000h,0c6h,0e6h,0f6h,0deh,0ceh,0c6h,0c6h	; 8e80  ........
	defb 000h,07ch,0c6h,0c6h,0c6h,0c6h,0c6h,07ch	; 8e88  .|.....|
	defb 000h,0fch,0c6h,0c6h,0c6h,0fch,0c0h,0c0h	; 8e90  ........
	defb 000h,07ch,0c6h,0c6h,0c6h,0deh,0e6h,07fh	; 8e98  .|......
	defb 000h,0fch,0c6h,0c6h,0c6h,0fch,0cch,0c6h	; 8ea0  ........
	defb 000h,07ch,0c6h,0c0h,07ch,006h,0c6h,07ch	; 8ea8  .|..|..|
	defb 000h,0ffh,018h,018h,018h,018h,018h,018h	; 8eb0  ........
	defb 000h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,07ch	; 8eb8  .......|
	defb 000h,0c6h,0c6h,0c6h,0c6h,06ch,038h,010h	; 8ec0  .....l8.
	defb 000h,0c6h,0c6h,0c6h,0d6h,0feh,0eeh,044h	; 8ec8  .......D
	defb 000h,0c6h,06ch,038h,010h,038h,06ch,0c6h	; 8ed0  ..l8.8l.
	defb 000h,0c3h,066h,03ch,018h,018h,018h,018h	; 8ed8  ..f<....
	defb 000h,0feh,00ch,018h,030h,060h,0c0h,0feh	; 8ee0  ....0`..
	defb 000h,07ch,060h,060h,060h,060h,060h,07ch	; 8ee8  .|`````|
	defb 000h,080h,040h,020h,010h,008h,004h,002h	; 8ef0  ..@ ....
	defb 000h,07ch,00ch,00ch,00ch,00ch,00ch,07ch	; 8ef8  .|.....|
	defb 010h,028h,044h,000h,000h,000h,000h,000h	; 8f00  .(D.....
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h	; 8f08  ........
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h	; 8f10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh	; 8f18  ........
	defb 000h,0fch,0fch,0fch,038h,01ch,00eh,007h	; 8f20  ....8...
	defb 000h,07eh,07eh,07eh,038h,070h,0e0h,0c0h	; 8f28  .~~~8p..
	defb 003h,007h,00eh,01ch,038h,0fch,0fch,0fch	; 8f30  ....8...
	defb 080h,0c0h,0e0h,070h,038h,07eh,07eh,07eh	; 8f38  ...p8~~~
	defb 05ah,05ah,03ch,018h,018h,024h,024h,024h	; 8f40  ZZ<..$$$
	defb 030h,036h,078h,0b0h,030h,048h,044h,044h	; 8f48  06x.0HDD
	defb 010h,0d0h,0e6h,078h,0a0h,0a0h,020h,020h	; 8f50  ...x..  
	defb 034h,034h,078h,0b0h,078h,024h,024h,020h	; 8f58  44x.x$$ 
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f68  ........

; ----------------------------------------------------------------------
; DATOS textos_portada: JACKIE CHAN / IN / SPARTAN (con la X grande, bc encima
;   de de) / COMPUTER DESIGN BY T.OTSUKA / COPYRIGHT / KIKAKU TOHO-TOWA
;   0x8f70..0x8fee  (126 bytes)
DATA_textos_portada:
	defb 030h,010h,018h	; 8f70
	defb 04ah,041h,043h,04bh,049h,045h,020h,043h,048h,041h,04eh	; 8f73  JACKIE CHAN
	defb 0c2h	; 8f7e
	defb 0b0h,01eh,01bh	; 8f7f
	defb 049h,04eh	; 8f82
	defb 0c2h	; 8f84
	defb 090h,02ah,01ch	; 8f85
	defb 062h,063h	; 8f88
	defb 0c2h	; 8f8a
	defb 090h,01ah,01eh	; 8f8b
	defb 053h,050h,041h,052h,054h,041h,04eh,020h,064h,065h	; 8f8e  SPARTAN de
	defb 0c2h	; 8f98
	defb 020h,005h,025h	; 8f99
	defb 043h,04fh,04dh,050h,055h,054h,045h,052h,020h,044h,045h,053h,049h,047h,04eh,020h,042h,059h,020h,054h,02eh,04fh,054h,053h,055h,04bh,041h	; 8f9c  COMPUTER DESIGN BY T.OTSUKA
	defb 0c2h	; 8fb7
	defb 070h,002h,02ah	; 8fb8
	defb 043h,04fh,050h,059h,052h,049h,047h,048h,054h,020h,028h,043h,029h,031h,039h,038h,035h,020h,042h,059h,020h,050h,04fh,04eh,059h,020h,049h,04eh,043h,02eh	; 8fbb  COPYRIGHT (C)1985 BY PONY INC.
	defb 0c2h	; 8fd9
	defb 0a0h,018h,02dh	; 8fda
	defb 04bh,049h,04bh,041h,04bh,055h,020h,054h,04fh,048h,04fh,02dh,054h,04fh,057h,041h	; 8fdd  KIKAKU TOHO-TOWA
	defb 0b5h	; 8fed

; ----------------------------------------------------------------------
; DATOS resto_8fee: Dos ceros
;   0x8fee..0x8ff0  (2 bytes)
DATA_resto_8fee:
	defb 000h,000h	; 8fee

; ----------------------------------------------------------------------
; DATOS siguiente_alto: El tramo por donde se seguira, byte alto: lo lee el
;   BASIC con PEEK(RF)
;   0x8ff0..0x8ff1  (1 bytes)
DATA_siguiente_alto:
	defb 093h	; 8ff0

; ----------------------------------------------------------------------
; DATOS siguiente_bajo: El tramo por donde se seguira, byte bajo
;   0x8ff1..0x8ff2  (1 bytes)
DATA_siguiente_bajo:
	defb 0fdh	; 8ff1

; ----------------------------------------------------------------------
; DATOS resto_8ff2: Ceros
;   0x8ff2..0x8fff  (13 bytes)
DATA_resto_8ff2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ff2  .............

; ----------------------------------------------------------------------
; DATOS recado: El recado para el BASIC: 255 seguir, 1 el disparo, 0 volver a
;   la portada
;   0x8fff..0x9000  (1 bytes)
DATA_recado:
	defb 001h	; 8fff

; ======================================================================
; CODIGO 0x9000..0x9003  (3 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA ENTRADA Y EL BUZON DEL BASIC =====
; ----------------------------------------------------------------------
entrada:		; USR(0) del BASIC: DEFUSR=&H9000, en la linea 120
	jp empieza		;9000   ; a empezar una partida

; ----------------------------------------------------------------------
; DATOS escena: Cuantas escenas van, contando las calles: 1 calle, 2 a 4
;   pisos, 5 calle...
;   0x9003..0x9004  (1 bytes)
DATA_escena:
	defb 000h	; 9003

; ----------------------------------------------------------------------
; DATOS texto_good: GOOD!
;   0x9004..0x900d  (9 bytes)
DATA_texto_good:
	defb 070h,01bh,00eh	; 9004
	defb 047h,04fh,04fh,044h,021h	; 9007
	defb 0b5h	; 900c

; ----------------------------------------------------------------------
; DATOS texto_very_good: VERY GOOD!
;   0x900d..0x901b  (14 bytes)
DATA_texto_very_good:
	defb 070h,016h,00eh	; 900d
	defb 056h,045h,052h,059h,020h,047h,04fh,04fh,044h,021h	; 9010  VERY GOOD!
	defb 0b5h	; 901a

; ----------------------------------------------------------------------
; DATOS texto_congraulations: CONGRAULATIONS!, con esa errata
;   0x901b..0x902e  (19 bytes)
DATA_texto_congraulations:
	defb 0c0h,012h,00dh	; 901b
	defb 043h,04fh,04eh,047h,052h,041h,055h,04ch,041h,054h,049h,04fh,04eh,053h,021h	; 901e  CONGRAULATIONS!
	defb 0b5h	; 902d

; ----------------------------------------------------------------------
; DATOS texto_bonus: BONUS
;   0x902e..0x9038  (10 bytes)
DATA_texto_bonus:
	defb 080h,014h,011h	; 902e
	defb 042h,04fh,04eh,055h,053h,020h	; 9031
	defb 0b5h	; 9037

; ----------------------------------------------------------------------
; DATOS textos_marcador: ENERGY, F y E (lleno y vacio, los extremos de la
;   barra), SCORE, HI-SCORE, FLOOR y CHAN
;   0x9038..0x9072  (58 bytes)
DATA_textos_marcador:
	defb 070h,003h,024h	; 9038
	defb 045h,04eh,045h,052h,047h,059h	; 903b
	defb 0c2h	; 9041
	defb 0f0h,00fh,026h	; 9042
	defb 046h	; 9045
	defb 0c2h	; 9046
	defb 0f0h,00fh,02eh	; 9047
	defb 045h	; 904a
	defb 0c2h	; 904b
	defb 080h,014h,025h	; 904c
	defb 053h,043h,04fh,052h,045h	; 904f
	defb 0c2h	; 9054
	defb 080h,02ch,025h	; 9055
	defb 048h,049h,02dh,053h,043h,04fh,052h,045h	; 9058  HI-SCORE
	defb 0c2h	; 9060
	defb 080h,014h,02bh	; 9061
	defb 046h,04ch,04fh,04fh,052h	; 9064
	defb 0c2h	; 9069
	defb 020h,024h,02bh	; 906a
	defb 043h,048h,041h,04eh	; 906d
	defb 0b5h	; 9071

; ----------------------------------------------------------------------
; DATOS mando: 0 cursores y barra, 1 joystick: lo pone la linea 130 del BASIC
;   0x9072..0x9073  (1 bytes)
DATA_mando:
	defb 001h	; 9072

; ----------------------------------------------------------------------
; DATOS efectos: Cuatro golpes de sonido de ocho bytes: periodo (2), ruido,
;   mezcla, volumen (10: envolvente), envolvente (2); el ultimo byte, su forma
;   0x9073..0x9093  (32 bytes)
DATA_efectos:
	defb 000h,000h,01eh,0b0h,010h,000h,003h,00fh	; 9073  ........
	defb 000h,00ah,019h,0b0h,010h,000h,006h,009h	; 907b  ........
	defb 000h,000h,01eh,0b0h,010h,000h,004h,00fh	; 9083  ........
	defb 000h,00fh,014h,0b0h,010h,000h,008h,00fh	; 908b  ........

; ======================================================================
; CODIGO 0x9093..0x90a2  (15 bytes)
; ======================================================================


deja_y_vuelve:		; Apunta en el buzon por donde seguir (DE) y vuelve al BASIC, que pinta el fondo y llama ahi
	ld hl,08ff0h		;9093   ; 0x8FF0: RF en el BASIC
	ld (hl),d			;9096   ; primero el byte alto, que es como lo junta la linea 170
	inc hl			;9097
	ld (hl),e			;9098
	ret			;9099
barra:		; NZ si esta apretada la barra espaciadora
	xor a			;909a   ; sobra: lo pisa la siguiente
	ld a,000h		;909b   ; 0: la barra
	call 000d8h		;909d   ; BIOS GTTRIG - Returns current trigger status | la BIOS: GTTRIG
	or a			;90a0   ; Z si no esta apretada
	ret			;90a1

; ----------------------------------------------------------------------
; DATOS sin_uso_espera_barra: call 0x909A / jr z,-5 / ret. No hay ni un salto
;   ni un puntero a 0x90A2
;   0x90a2..0x90a8  (6 bytes)

; ----------------------------------------------------------------------
; ----- Seis bytes que nadie llama: esperar a que se apriete la barra -----
; ----------------------------------------------------------------------
DATA_sin_uso_espera_barra:
	defb 0cdh,09ah,090h,028h,0fbh,0c9h	; 90a2

; ----------------------------------------------------------------------
; DATOS melodia_piso: Piso superado, o calle: nota y duracion
;   0x90a8..0x90e1  (57 bytes)

; ----------------------------------------------------------------------
; ===== PARTITURAS =====
; ----------------------------------------------------------------------
DATA_melodia_piso:
	defb 041h,032h,042h,032h,043h,032h,044h,032h,042h,032h,043h,032h,044h,032h,045h,032h,043h,032h,044h,032h,045h,032h,046h,032h,045h,032h,044h,032h	; 90a8  A2B2C2D2B2C2D2E2C2D2E2F2E2D2
	defb 043h,033h,041h,032h,042h,032h,043h,032h,044h,032h,042h,032h,043h,032h,044h,032h,045h,032h,043h,032h,044h,032h,045h,032h,047h,032h,046h,033h	; 90c4  C3A2B2C2D2B2C2D2E2C2D2E2G2F3
	defb 0b5h	; 90e0

; ----------------------------------------------------------------------
; DATOS melodia_empieza: Antes de cada pelea y de cada calle
;   0x90e1..0x9104  (35 bytes)
DATA_melodia_empieza:
	defb 041h,032h,042h,032h,044h,034h,044h,034h,044h,034h,043h,032h,042h,032h,041h,036h,040h,032h,041h,032h,042h,032h,043h,034h,043h,034h,043h,034h,042h,032h,041h,032h,043h,036h	; 90e1  A2B2D4D4D4C2B2A6@2A2B2C4C4C4B2A2C6
	defb 0b5h	; 9103

; ----------------------------------------------------------------------
; DATOS melodia_game_over: Fin de la partida
;   0x9104..0x911b  (23 bytes)
DATA_melodia_game_over:
	defb 040h,036h,04bh,034h,04ah,032h,049h,032h,048h,032h,047h,032h,046h,032h,045h,032h,044h,034h,044h,034h,040h,034h	; 9104  @6K4J2I2H2G2F2E2D4D4@4
	defb 0b5h	; 911a

; ----------------------------------------------------------------------
; DATOS melodia_nivel: El tercer piso superado: la mas larga
;   0x911b..0x919a  (127 bytes)
DATA_melodia_nivel:
	defb 044h,034h,044h,034h,044h,034h,044h,034h,046h,032h,045h,032h,045h,032h,044h,032h,043h,036h,043h,034h,043h,034h,044h,034h,045h,034h,046h,036h,049h,034h,040h,034h	; 911b  D4D4D4D4F2E2E2D2C6C4C4D4E4F6I4@4
	defb 044h,034h,044h,034h,044h,034h,044h,034h,046h,032h,045h,032h,045h,032h,044h,032h,043h,036h,046h,034h,046h,034h,047h,035h,046h,032h,045h,032h,046h,032h,047h,032h	; 913b  D4D4D4D4F2E2E2D2C6F4F4G5F2E2F2G2
	defb 048h,032h,046h,036h,046h,032h,048h,032h,047h,032h,046h,032h,045h,032h,044h,032h,043h,032h,044h,032h,049h,035h,045h,032h,046h,036h,043h,034h,043h,034h,044h,034h	; 915b  H2F6F2H2G2F2E2D2C2D2I5E2F6C4C4D4
	defb 045h,034h,046h,034h,047h,032h,048h,032h,049h,036h,047h,034h,049h,034h,045h,034h,047h,034h,042h,034h,044h,032h,043h,032h,042h,036h,040h,036h,040h,036h,0b5h	; 917b  E4F4G2H2I6G4I4E4G4B4D2C2B6@6@6.

; ======================================================================
; CODIGO 0x919a..0x91cb  (49 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== GAME OVER =====
; ----------------------------------------------------------------------
game_over:
	xor a			;919a
	ld (09003h),a		;919b   ; las escenas, a cero
	nop			;919e   ; tres huecos
	nop			;919f
	nop			;91a0
	ld de,09104h		;91a1   ; la melodia, entera
	call toca_melodia		;91a4   ; suena y espera
	ld de,091cbh		;91a7   ; GAME OVER
	call letrero		;91aa   ; y el letrero
	ld a,001h		;91ad   ; 1 en el recado: si se aprieta la barra...
	ld (08fffh),a		;91af   ; el recado para el BASIC: 255 seguir, 1 el disparo, 0 volver a la portada
	ld b,0ffh		;91b2   ; 255 esperas
L_91B4:
	call barra		;91b4   ; el disparo solo vale con la barra
	jr nz,L_91C5		;91b7   ; ...el BASIC vuelve a preguntar el mando y empieza otra
	ld hl,01f40h		;91b9
	call espera_a		;91bc   ; un rato
	djnz L_91B4		;91bf   ; hasta 255
	xor a			;91c1   ; nadie: 0, y a la portada
	ld (08fffh),a		;91c2   ; el recado para el BASIC: 255 seguir, 1 el disparo, 0 volver a la portada
L_91C5:
	ld de,093fdh		;91c5   ; la proxima vez, desde el principio
	jp deja_y_vuelve		;91c8   ; vuelve al BASIC

; ----------------------------------------------------------------------
; DATOS texto_game_over: GAME OVER
;   0x91cb..0x91d8  (13 bytes)
DATA_texto_game_over:
	defb 080h,017h,00fh	; 91cb
	defb 047h,041h,04dh,045h,020h,04fh,056h,045h,052h	; 91ce  GAME OVER
	defb 0b5h	; 91d7

; ======================================================================
; CODIGO 0x91d8..0x93af  (471 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== MANDOS Y SPRITES =====
; ----------------------------------------------------------------------
direccion:		; A = hacia donde se aprieta, de 0 a 8, por el mando elegido
	ld a,(09072h)		;91d8   ; 0 cursores y barra, 1 joystick: lo pone la linea 130 del BASIC
	jp 000d5h		;91db   ; BIOS GTSTCK - Returns the joystick status | la BIOS: GTSTCK
disparo:		; A = FF si se aprieta la barra o el boton 1
	ld a,(09072h)		;91de   ; 0 cursores y barra, 1 joystick: lo pone la linea 130 del BASIC
	jp 000d8h		;91e1   ; BIOS GTTRIG - Returns current trigger status | la BIOS: GTTRIG
sprite_nada:		; La figura L del grupo 1 sin color
	xor a			;91e4   ; color 0: no se ve
sprite_enemigo:		; La figura HL en el grupo 1, de color A
	ld de,00001h		;91e5   ; el grupo 1: sprites 4 a 7
	jr L_91F2		;91e8   ; comparte lo que sigue
sprite_jackie:		; La figura A en el grupo 0, siempre de color verde (2)
	ld de,00000h		;91ea   ; el grupo 0: sprites 0 a 3
	ld h,000h		;91ed   ; la figura
	ld l,a			;91ef
	ld a,002h		;91f0   ; verde
L_91F2:
	push bc			;91f2
	call por_cuatro		;91f3   ; B, de medias casillas a puntos
	call figura_sprites		;91f6   ; cuatro sprites
	pop bc			;91f9
	ret			;91fa
por_cuatro:		; B = 4 x B
	push af			;91fb
	ld a,b			;91fc
	add a,a			;91fd
	add a,a			;91fe
	ld b,a			;91ff
	pop af			;9200
	ret			;9201
pitido:		; Suena el periodo HL un rato de DE vueltas
	ex de,hl			;9202
	call nota		;9203   ; suena por el canal A
	ex de,hl			;9206
	ret			;9207

; ----------------------------------------------------------------------
; ===== EFECTOS DE SONIDO =====
; ----------------------------------------------------------------------
suena_punetazo:		; Un golpe al aire corto
	ld hl,09073h		;9208   ; el primer efecto de la tabla
	jr efecto		;920b
suena_patada:		; Un golpe al aire mas largo
	push af			;920d
	ld hl,09083h		;920e   ; respeta A
	call efecto		;9211   ; el tercero
	pop af			;9214
	ret			;9215
suena_golpe:		; Uno de los dos ha dado
	ld hl,0907bh		;9216   ; el segundo
	jr efecto		;9219
suena_pisoton:		; Un silbido que baja y otro que sube a la vez
	ld hl,005dch		;921b   ; empieza en 1500
L_921E:
	push hl			;921e
	ld de,00005h		;921f   ; cinco vueltas nada mas
	call pitido		;9222   ; el que va hacia el grave
	ex de,hl			;9225
	ld hl,00bb8h		;9226   ; y su espejo: 3000 menos ese
	sbc hl,de		;9229   ; el espejo
	ld de,0000ah		;922b
	call pitido		;922e   ; un poco mas largo
	pop hl			;9231
	inc hl			;9232
	ld a,h			;9233   ; hasta 2048
	cp 008h		;9234
	jr nz,L_921E		;9236   ; otra pareja de notas
	ret			;9238
suena_caida:		; Una nota grave: algo cae al suelo
	ld hl,00bb8h		;9239   ; periodo 3000...
	ld de,00bb8h		;923c   ; ...3000 vueltas
	jp nota		;923f
suena_brinco:		; El de la patada y una espera
	call suena_patada		;9242   ; primero, el soplido
	ld hl,009c4h		;9245   ; el turno en que se arranca dura mas
	jp espera_a		;9248
suena_agarre:
	ld hl,0908bh		;924b   ; el cuarto efecto
efecto:		; Ocho registros del PSG de una vez, de los que hay en HL
	xor a			;924e   ; 0 y 1: el tono del canal A
	call un_registro		;924f   ; canal A, byte bajo
	inc a			;9252
	call un_registro		;9253   ; byte alto
	ld a,006h		;9256   ; 6 a 8: el ruido, la mezcla y el volumen
	call un_registro		;9258   ; periodo del ruido
	inc a			;925b
	call un_registro		;925c   ; mezcla de tono y ruido
	inc a			;925f
	call un_registro		;9260   ; volumen del canal A
	ld a,00bh		;9263   ; 11 y 12: lo que dura la envolvente
	call un_registro		;9265   ; envolvente, byte bajo
	inc a			;9268
	call un_registro		;9269   ; byte alto
	inc a			;926c   ; 13: su forma, y ahi arranca
un_registro:
	ld e,(hl)			;926d
	inc hl			;926e
	jp 00093h		;926f   ; BIOS WRTPSG - Writes data to PSG-register | A = el registro, E = el valor
suena_por_los_aires:		; Veinte notas cada vez mas graves: Jackie sale lanzado
	ld b,014h		;9272   ; veinte
	ld hl,000fah		;9274   ; desde el periodo 250
L_9277:
	ld de,0012ch		;9277   ; 300 vueltas cada nota
	call pitido		;927a
	ld de,0000ah		;927d   ; de 10 en 10
	add hl,de			;9280   ; mas grave
	djnz L_9277		;9281   ; las veinte
	ret			;9283
suena_espada:		; La del tercer enemigo: el mismo que la patada
	jr suena_patada		;9284   ; no tiene uno suyo
suena_derrota:		; Tres barridos seguidos: Jackie cae
	ld hl,00032h		;9286   ; del periodo 50 al 149
L_9289:
	ld de,001f4h		;9289   ; 500 vueltas cada nota
	call pitido		;928c
	inc hl			;928f
	ld a,l			;9290
	cp 096h		;9291   ; hasta 150
	jr nz,L_9289		;9293   ; sube el periodo: baja la nota
	ld hl,00064h		;9295   ; del 100 al 199
L_9298:
	ld de,001f4h		;9298
	call pitido		;929b
	inc hl			;929e
	ld a,l			;929f
	cp 0c8h		;92a0   ; hasta 200
	jr nz,L_9298		;92a2
	ld hl,00096h		;92a4   ; del 150 al 249
L_92A7:
	ld de,001f4h		;92a7
	call pitido		;92aa
	inc hl			;92ad
	ld a,l			;92ae
	cp 0fah		;92af   ; hasta 250
	jr nz,L_92A7		;92b1
	ret			;92b3
suena_victoria:		; Tres barridos del grave al agudo: el enemigo cae
	ld b,003h		;92b4   ; tres veces
L_92B6:
	ld hl,003e8h		;92b6   ; del periodo 1000 al 255
L_92B9:
	ld de,0001eh		;92b9   ; 30 vueltas: muy deprisa
	call pitido		;92bc
	dec hl			;92bf
	ld a,h			;92c0   ; mientras quede byte alto
	or a			;92c1
	jr nz,L_92B9		;92c2
	djnz L_92B6		;92c4   ; tres barridos
	ret			;92c6
azar_a:		; A = un numero de 0 a A-1; Z si es 0
	push hl			;92c7
	ld h,000h		;92c8   ; el tope
	ld l,a			;92ca   ; HL = el tope
	call azar		;92cb   ; sorteo
	ld a,l			;92ce   ; cabe en un byte
	pop hl			;92cf
	or a			;92d0   ; Z: ha salido cero
	ret			;92d1

; ----------------------------------------------------------------------
; ===== EL MARCADOR =====
; ----------------------------------------------------------------------
suma_puntos:		; Suma BC decenas y repinta
	ld hl,(093b1h)		;92d2   ; los puntos, en decenas
	add hl,bc			;92d5   ; cada decena es un 10 en pantalla
	ld (093b1h),hl		;92d6   ; los puntos, en decenas
marcador:		; Vida extra, record, puntos, piso y vidas
	ld a,(093b5h)		;92d9   ; si ya se ha dado la vida extra
	or a			;92dc   ; solo hay una vida extra en la partida
	jr nz,L_92FF		;92dd   ; ya esta dada
	ld hl,(093b1h)		;92df   ; los puntos, en decenas
	ld de,003e8h		;92e2   ; 1000 decenas: 10.000 puntos
	or a			;92e5
	sbc hl,de		;92e6
	jr c,L_92FF		;92e8   ; no llega
	ld a,001h		;92ea   ; solo una vez
	ld (093b5h),a		;92ec   ; si ya se ha dado la vida extra
	ld a,(093b6h)		;92ef   ; las vidas que quedan, contando la que se juega
	inc a			;92f2   ; una vida mas
	ld (093b6h),a		;92f3   ; las vidas que quedan, contando la que se juega
	ld hl,003e8h		;92f6   ; un pitido largo
	ld de,000feh		;92f9
	call nota		;92fc   ; suena
L_92FF:
	ld hl,(093b1h)		;92ff   ; los puntos, en decenas
	ld de,(093afh)		;9302   ; el record, en decenas
	or a			;9306
	sbc hl,de		;9307   ; mas que el record?
	ld hl,(093b1h)		;9309   ; los puntos, en decenas
	jr c,L_9311		;930c   ; no se ha batido
	ld (093afh),hl		;930e   ; entonces es el record
L_9311:
	ld bc,01828h		;9311   ; los puntos
	ld a,0b0h		;9314   ; amarillo claro
	call numero_5		;9316   ; cinco cifras y el cero
	ld hl,(093afh)		;9319   ; y el record, 48 medias casillas a la derecha
	ld b,030h		;931c
	call numero_5		;931e
	ld a,(093b4h)		;9321   ; el piso: 0 la calle, 1 a 3 las peleas (FLOOR)
	ld h,000h		;9324
	ld l,a			;9326
	ld bc,0182eh		;9327   ; el piso
	ld a,0f0h		;932a   ; blanco
	call numero_2		;932c   ; con dos cifras
	ld a,(093b6h)		;932f   ; las vidas que quedan, contando la que se juega
	ld e,a			;9332   ; E = las vidas
	xor a			;9333   ; las vidas: cuatro huecos
	ld b,028h		;9334
L_9336:
	push af			;9336
	cp e			;9337   ; le toca a una vida?
	ld d,000h		;9338   ; los que sobran, en blanco (color 0)
	jr nc,L_933E		;933a   ; esta ya no la tiene
	ld d,070h		;933c   ; los demas, en azul claro (7)
L_933E:
	ld h,000h		;933e
	add a,066h		;9340   ; 0x66 a 0x69: cuatro hombrecitos distintos
	ld l,a			;9342
	ld a,d			;9343
	call letra		;9344   ; un hombrecito
	pop af			;9347
	inc a			;9348
	cp 004h		;9349   ; cuatro
	jr c,L_9336		;934b   ; los cuatro huecos
	ret			;934d
quita_musica:		; Desengancha la musica y la deja lista para empezar
	di			;934e   ; sin interrupciones mientras
	ld a,0c9h		;934f   ; un ret en el gancho H.TIMI (0xFD9F)
	ld (0fd9fh),a		;9351
	ei			;9354   ; y otra vez con interrupciones
	jp musica_al_principio		;9355   ; la proxima vez, desde el primer compas
contrario:		; A = el lado contrario: 1 da FF, FF da 1; 0 se queda en 0
	cp 001h		;9358
	ret c			;935a   ; 0: ninguno
	ld a,0ffh		;935b
	ret z			;935d   ; 1 da FF
	ld a,001h		;935e   ; y FF, 1
	ret			;9360
numero_5:		; Escribe HL con cinco cifras y un 0 detras, desde la columna B
	push hl			;9361
	push bc			;9362
	push af			;9363
	ld a,00ah		;9364   ; el 0 fijo, diez medias casillas mas alla
	add a,b			;9366   ; diez medias casillas: cinco letras
	ld b,a			;9367
	pop af			;9368
	ld hl,00030h		;9369   ; "0"
	call letra		;936c   ; siempre un cero: los puntos van de diez en diez
	pop bc			;936f
	pop hl			;9370
	ld de,02710h		;9371   ; decenas de millar
	call cifra		;9374   ; la primera cifra
	ld de,003e8h		;9377   ; millares
	call cifra		;937a   ; la segunda
	ld de,00064h		;937d   ; centenas
	call cifra		;9380   ; la tercera
numero_2:		; Dos cifras
	ld de,0000ah		;9383
	call cifra		;9386   ; las decenas
	ld de,00001h		;9389   ; unidades
cifra:		; La cifra de HL que toca a DE
	push hl			;938c
	push bc			;938d
	call divide		;938e   ; entre DE
	ld h,b			;9391   ; HL = el cociente
	ld l,c			;9392
	ld de,0000ah		;9393   ; el resto de dividir entre 10
	call divide		;9396   ; y su resto
	ld bc,00030h		;9399   ; 0x30: de numero a letra
	add hl,bc			;939c   ; el codigo de la letra
	pop bc			;939d
	call letra		;939e   ; la pinta
	pop hl			;93a1
	ret			;93a2
espera_paso:		; La espera de cada paso en los paseos
	ld hl,04e20h		;93a3   ; la espera de los paseos: 20.000 vueltas
espera_a:		; HL vueltas, sin perder A
	push af			;93a6
L_93A7:
	ld a,(hl)			;93a7   ; lee por perder tiempo
	dec hl			;93a8
	ld a,h			;93a9
	or l			;93aa
	jr nz,L_93A7		;93ab   ; hasta cero
	pop af			;93ad
	ret			;93ae

; ----------------------------------------------------------------------
; DATOS record: El record, en decenas
;   0x93af..0x93b1  (2 bytes)

; ----------------------------------------------------------------------
; VARIABLES DE LA PELEA. En la cinta llevan los valores de la ultima partida del que la grabo
; ----------------------------------------------------------------------
DATA_record:
	defb 0e8h,003h	; 93af

; ----------------------------------------------------------------------
; DATOS puntos: Los puntos, en decenas
;   0x93b1..0x93b3  (2 bytes)
DATA_puntos:
	defb 038h,001h	; 93b1

; ----------------------------------------------------------------------
; DATOS nivel: La vuelta: sube en cada calle (LEVEL)
;   0x93b3..0x93b4  (1 bytes)
DATA_nivel:
	defb 001h	; 93b3

; ----------------------------------------------------------------------
; DATOS piso: El piso: 0 la calle, 1 a 3 las peleas (FLOOR)
;   0x93b4..0x93b5  (1 bytes)
DATA_piso:
	defb 002h	; 93b4

; ----------------------------------------------------------------------
; DATOS extra_dada: Si ya se ha dado la vida extra
;   0x93b5..0x93b6  (1 bytes)
DATA_extra_dada:
	defb 000h	; 93b5

; ----------------------------------------------------------------------
; DATOS vidas: Las vidas que quedan, contando la que se juega
;   0x93b6..0x93b7  (1 bytes)
DATA_vidas:
	defb 000h	; 93b6

; ----------------------------------------------------------------------
; DATOS jackie_x: La X de Jackie, en medias casillas
;   0x93b7..0x93b8  (1 bytes)
DATA_jackie_x:
	defb 01fh	; 93b7

; ----------------------------------------------------------------------
; DATOS jackie_y: La Y de Jackie; 0x68 es el suelo
;   0x93b8..0x93b9  (1 bytes)
DATA_jackie_y:
	defb 068h	; 93b8

; ----------------------------------------------------------------------
; DATOS jackie_energia: La energia de Jackie, de 0 a 0xC7
;   0x93b9..0x93ba  (1 bytes)
DATA_jackie_energia:
	defb 000h	; 93b9

; ----------------------------------------------------------------------
; DATOS golpe_enemigo: Lo que quita el golpe que tira el enemigo en este turno
;   0x93ba..0x93bb  (1 bytes)
DATA_golpe_enemigo:
	defb 000h	; 93ba

; ----------------------------------------------------------------------
; DATOS jackie_lado: Hacia donde mira Jackie: 1 derecha, FF izquierda
;   0x93bb..0x93bc  (1 bytes)
DATA_jackie_lado:
	defb 001h	; 93bb

; ----------------------------------------------------------------------
; DATOS jackie_espalda: El lado contrario al que mira
;   0x93bc..0x93bd  (1 bytes)
DATA_jackie_espalda:
	defb 0ffh	; 93bc

; ----------------------------------------------------------------------
; DATOS turnos: Cuantos turnos van
;   0x93bd..0x93be  (1 bytes)
DATA_turnos:
	defb 0a0h	; 93bd

; ----------------------------------------------------------------------
; DATOS ganada: 0 pelea, 1 el enemigo acaba de caer, 2 Jackie sale
;   0x93be..0x93bf  (1 bytes)
DATA_ganada:
	defb 000h	; 93be

; ----------------------------------------------------------------------
; DATOS paso_x: Hacia donde iba andando: el salto sigue por ahi
;   0x93bf..0x93c0  (1 bytes)
DATA_paso_x:
	defb 000h	; 93bf

; ----------------------------------------------------------------------
; DATOS jackie_postura: La figura de Jackie, sin contar el lado
;   0x93c0..0x93c1  (1 bytes)
DATA_jackie_postura:
	defb 00dh	; 93c0

; ----------------------------------------------------------------------
; DATOS espada_baja: La espada del tercero: 0 levantada, 1 horizontal
;   0x93c1..0x93c2  (1 bytes)
DATA_espada_baja:
	defb 000h	; 93c1

; ----------------------------------------------------------------------
; DATOS jackie_figura: La figura con el lado ya sumado
;   0x93c2..0x93c3  (1 bytes)
DATA_jackie_figura:
	defb 00dh	; 93c2

; ----------------------------------------------------------------------
; DATOS salto: Por donde va el salto; 0, no salta
;   0x93c3..0x93c4  (1 bytes)
DATA_salto:
	defb 000h	; 93c3

; ----------------------------------------------------------------------
; DATOS salto_pegado: Si ya ha pegado en este salto
;   0x93c4..0x93c5  (1 bytes)
DATA_salto_pegado:
	defb 000h	; 93c4

; ----------------------------------------------------------------------
; DATOS jackie_tumbado: Si Jackie esta en el suelo
;   0x93c5..0x93c6  (1 bytes)
DATA_jackie_tumbado:
	defb 001h	; 93c5

; ----------------------------------------------------------------------
; DATOS andar: Por donde va el paso, de 0 a 3
;   0x93c6..0x93c7  (1 bytes)
DATA_andar:
	defb 000h	; 93c6

; ----------------------------------------------------------------------
; DATOS serie_punos: Por donde va la serie de punetazos
;   0x93c7..0x93c8  (1 bytes)
DATA_serie_punos:
	defb 001h	; 93c7

; ----------------------------------------------------------------------
; DATOS voltereta: Por donde va la voltereta; 0, no da ninguna
;   0x93c8..0x93c9  (1 bytes)
DATA_voltereta:
	defb 000h	; 93c8

; ----------------------------------------------------------------------
; DATOS agarrado: 0 suelto, 1 cogido por el cuello, 2 levantado en vilo
;   0x93c9..0x93ca  (1 bytes)
DATA_agarrado:
	defb 000h	; 93c9

; ----------------------------------------------------------------------
; DATOS golpe_jackie: El golpe de Jackie en este turno: 1 punetazo, 2 patada,
;   3 patada atras, 4 punetazo en el aire, 5 patada en el aire
;   0x93ca..0x93cb  (1 bytes)
DATA_golpe_jackie:
	defb 000h	; 93ca

; ----------------------------------------------------------------------
; DATOS enemigo_postura: La figura del enemigo, sin contar el lado
;   0x93cb..0x93cc  (1 bytes)
DATA_enemigo_postura:
	defb 02dh	; 93cb

; ----------------------------------------------------------------------
; DATOS sin_uso_93cc: Un byte que nadie toca
;   0x93cc..0x93cd  (1 bytes)
DATA_sin_uso_93cc:
	defb 000h	; 93cc

; ----------------------------------------------------------------------
; DATOS enemigo_andar: Por donde va el paso del enemigo, de 0 a 3
;   0x93cd..0x93ce  (1 bytes)
DATA_enemigo_andar:
	defb 002h	; 93cd

; ----------------------------------------------------------------------
; DATOS alturas_salto: Lo que cambia la Y en cada uno de los ocho turnos del
;   salto: -20, -8, -3, -1, 1, 3, 8, 20
;   0x93ce..0x93d6  (8 bytes)
DATA_alturas_salto:
	defb 0ech,0f8h,0fdh,0ffh,001h,003h,008h,014h	; 93ce  ........

; ----------------------------------------------------------------------
; DATOS alturas_voltereta: Los seis turnos de la voltereta: -18, -6, -2, 2, 6,
;   18
;   0x93d6..0x93dc  (6 bytes)
DATA_alturas_voltereta:
	defb 0eeh,0fah,0feh,002h,006h,012h	; 93d6

; ----------------------------------------------------------------------
; DATOS enemigo_x: La X del enemigo, en medias casillas
;   0x93dc..0x93dd  (1 bytes)
DATA_enemigo_x:
	defb 01bh	; 93dc

; ----------------------------------------------------------------------
; DATOS enemigo_y: La Y del enemigo
;   0x93dd..0x93de  (1 bytes)
DATA_enemigo_y:
	defb 068h	; 93dd

; ----------------------------------------------------------------------
; DATOS bravura: La fiereza: la mitad de la escena, mas 1
;   0x93de..0x93df  (1 bytes)
DATA_bravura:
	defb 002h	; 93de

; ----------------------------------------------------------------------
; DATOS enemigo_lado: Hacia donde mira el enemigo
;   0x93df..0x93e0  (1 bytes)
DATA_enemigo_lado:
	defb 001h	; 93df

; ----------------------------------------------------------------------
; DATOS enemigo_energia: La energia del enemigo
;   0x93e0..0x93e1  (1 bytes)
DATA_enemigo_energia:
	defb 037h	; 93e0

; ----------------------------------------------------------------------
; DATOS enemigo_tope: La energia con que empieza, y su tope
;   0x93e1..0x93e2  (1 bytes)
DATA_enemigo_tope:
	defb 07ch	; 93e1

; ----------------------------------------------------------------------
; DATOS distancia: Lo que hay entre los dos, en medias casillas
;   0x93e2..0x93e3  (1 bytes)
DATA_distancia:
	defb 000h	; 93e2

; ----------------------------------------------------------------------
; DATOS de_cara: 1 si Jackie mira al enemigo
;   0x93e3..0x93e4  (1 bytes)
DATA_de_cara:
	defb 000h	; 93e3

; ----------------------------------------------------------------------
; DATOS tipo: Que enemigo es: 0, 1 o 2, el piso menos 1
;   0x93e4..0x93e5  (1 bytes)
DATA_tipo:
	defb 001h	; 93e4

; ----------------------------------------------------------------------
; DATOS tumbado_por_tipo: La figura de cada enemigo en el suelo
;   0x93e5..0x93e8  (3 bytes)
DATA_tumbado_por_tipo:
	defb 00dh,032h,025h	; 93e5

; ----------------------------------------------------------------------
; DATOS recupera_por_tipo: Lo que recupera en el suelo cada turno: 3, 4 y 3
;   0x93e8..0x93eb  (3 bytes)
DATA_recupera_por_tipo:
	defb 003h,004h,003h	; 93e8

; ----------------------------------------------------------------------
; DATOS danos: Lo que quita cada golpe de Jackie a cada enemigo: cinco golpes
;   por tres enemigos
;   0x93eb..0x93fa  (15 bytes)
DATA_danos:
	defb 0eeh,0f4h,0ech	; 93eb
	defb 0e2h,0e7h,0ddh	; 93ee
	defb 0d8h,0e0h,0d3h	; 93f1
	defb 0d8h,0e2h,0ceh	; 93f4
	defb 0c4h,0ceh,0bah	; 93f7

; ----------------------------------------------------------------------
; DATOS dano_pisoton: Lo que quita pisarlo en el suelo
;   0x93fa..0x93fd  (3 bytes)
DATA_dano_pisoton:
	defb 0e2h,0e7h,0ddh	; 93fa

; ======================================================================
; CODIGO 0x93fd..0xa16c  (3439 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EMPIEZA UNA PARTIDA =====
; ----------------------------------------------------------------------
empieza:		; Se llega con cada partida nueva
	call 00072h		;93fd   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels) | SCREEN 2, en blanco
	call 00069h		;9400   ; BIOS CLRSPR - Initialises all sprites | sin sprites
	call 00090h		;9403   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | y en silencio
	ld hl,00000h		;9406   ; cero puntos
	ld (093b1h),hl		;9409   ; los puntos, en decenas
	xor a			;940c   ; sin vida extra
	ld (093b5h),a		;940d   ; si ya se ha dado la vida extra
	ld (09003h),a		;9410   ; la escena 0: la siguiente sera la primera calle
	ld (093b3h),a		;9413   ; nivel 0: la calle lo sube a 1
	ld a,003h		;9416   ; tres vidas
	ld (093b6h),a		;9418   ; las vidas que quedan, contando la que se juega
otra_escena:		; A la calle o al piso que toque
	ld a,(09003h)		;941b   ; cuantas escenas van, contando las calles: 1 calle, 2 a 4 pisos, 5 calle...
	inc a			;941e   ; una mas
	ld (09003h),a		;941f   ; cuantas escenas van, contando las calles: 1 calle, 2 a 4 pisos, 5 calle...
	dec a			;9422   ; las escenas van de cuatro en cuatro
	and 003h		;9423   ; A = 0 a 3
	or a			;9425
	ld (093b4h),a		;9426   ; 0, la calle; 1 a 3, los pisos
	jr nz,prepara_piso		;9429   ; es un piso
	ld a,(093b3h)		;942b   ; en cada calle...
	inc a			;942e   ; ...sube el nivel
	ld (093b3h),a		;942f   ; la vuelta: sube en cada calle (LEVEL)
	jp calle		;9432   ; a la calle
prepara_piso:
	dec a			;9435   ; del piso 1, 2 o 3...
	ld (093e4h),a		;9436   ; ...al enemigo 0, 1 o 2
	ld a,(09003h)		;9439   ; cuantas escenas van, contando las calles: 1 calle, 2 a 4 pisos, 5 calle...
	srl a		;943c   ; la mitad de la escena
	inc a			;943e   ; mas 1: cuanto mas alta, menos perdona
	ld (093deh),a		;943f   ; la fiereza: la mitad de la escena, mas 1
	ld a,(09003h)		;9442   ; cuantas escenas van, contando las calles: 1 calle, 2 a 4 pisos, 5 calle...
	cp 00fh		;9445   ; desde la escena 15...
	jr nc,L_9452		;9447   ; ...la energia ya es la maxima
	add a,a			;9449   ; 8 por cada escena
	add a,a			;944a
	add a,a			;944b
	add a,064h		;944c   ; mas 100
	cp 0c8h		;944e   ; hasta 200
	jr c,L_9454		;9450   ; no llega a 200
L_9452:
	ld a,0c8h		;9452   ; 200
L_9454:
	ld (093e1h),a		;9454   ; la energia con que empieza, y su tope
	ld de,empieza_pelea		;9457   ; seguira en 0x945D, cuando el BASIC haya pintado la sala
	jp deja_y_vuelve		;945a   ; al BASIC, a que pinte la sala

; ----------------------------------------------------------------------
; ===== UNA PELEA =====
; ----------------------------------------------------------------------
empieza_pelea:		; Tambien se vuelve aqui al perder una vida, con la misma sala
	ld a,0c7h		;945d   ; energia al maximo: 199
	ld (093b9h),a		;945f   ; la energia de Jackie, de 0 a 0xC7
	ld a,068h		;9462   ; los dos, con los pies en el suelo
	ld (093b8h),a		;9464   ; la Y de Jackie; 0x68 es el suelo
	ld (093ddh),a		;9467   ; la Y del enemigo
	ld a,003h		;946a   ; Jackie, a la izquierda, junto a la puerta
	ld (093b7h),a		;946c   ; la X de Jackie, en medias casillas
	ld a,001h		;946f   ; mirando a la derecha
	ld (093bbh),a		;9471   ; hacia donde mira Jackie: 1 derecha, FF izquierda
	ld a,0ffh		;9474   ; y el enemigo, hacia la izquierda
	ld (093bch),a		;9476   ; el lado contrario al que mira
	ld (093dfh),a		;9479   ; hacia donde mira el enemigo
	xor a			;947c
	ld hl,093bdh		;947d   ; de los turnos (0x93BD) en adelante...
	ld b,011h		;9480   ; ...diecisiete variables a cero
L_9482:
	ld (hl),000h		;9482   ; una a una
	inc hl			;9484
	djnz L_9482		;9485   ; las diecisiete
	ld a,035h		;9487   ; el enemigo, en la otra punta
	ld (093dch),a		;9489   ; la X del enemigo, en medias casillas
	ld a,(093e1h)		;948c   ; con toda su energia
	ld (093e0h),a		;948f   ; la energia del enemigo
	ld bc,00614h		;9492   ; la puerta por la que se ha entrado
	ld hl,00053h		;9495   ; la figura 53: cerrada
	call figura_blanca		;9498   ; la pinta
	ld a,(093b4h)		;949b   ; el piso: 0 la calle, 1 a 3 las peleas (FLOOR)
	cp 003h		;949e   ; el 3 lleva otros adornos
	jr z,adornos_piso_3		;94a0   ; el piso 3 no tiene escalera
	ld bc,03207h		;94a2   ; la puerta de arriba, al final de la escalera
	call figura_blanca		;94a5   ; la puerta de arriba
	ld a,(093b4h)		;94a8   ; el piso: 0 la calle, 1 a 3 las peleas (FLOOR)
	cp 001h		;94ab
	jr z,pinta_marcador		;94ad   ; en el piso 1 no hay lampara
	ld bc,01c01h		;94af   ; en el 2 cuelga una
	ld hl,00082h		;94b2   ; la figura 82, la lampara
	call figura_blanca		;94b5   ; la lampara
	jr pinta_marcador		;94b8
figura_blanca:		; La figura L en (B, C), de blanco
	ld a,0f0h		;94ba   ; F0: blanco sobre transparente
	jp figura		;94bc   ; en casillas, no en sprites
adornos_piso_3:
	ld hl,00080h		;94bf   ; el cuadro de la pared
	ld bc,01c10h		;94c2
	call figura_blanca		;94c5   ; el cuadro
	inc hl			;94c8   ; la figura 81: una armadura
	ld bc,01215h		;94c9
	call figura_blanca		;94cc   ; a la izquierda
	ld b,026h		;94cf   ; y otra a la derecha
	call figura_blanca		;94d1   ; la segunda armadura
	inc hl			;94d4   ; la figura 82
	ld bc,00e01h		;94d5
	call figura_blanca		;94d8   ; una lampara
	ld b,02ch		;94db   ; y otra
	call figura_blanca		;94dd   ; la segunda lampara
pinta_marcador:
	ld hl,03300h		;94e0   ; filas 19 a 23, la tabla de colores
	ld bc,00500h		;94e3
	ld a,020h		;94e6   ; verde: la barra de energia
	call 00056h		;94e8   ; BIOS FILVRM - Fills VRAM with value | color: verde sobre transparente
	ld hl,03700h		;94eb   ; y la fila 23
	ld bc,00100h		;94ee
	ld a,080h		;94f1   ; en rojo: por debajo de 40 se cae al suelo
	call 00056h		;94f3   ; BIOS FILVRM - Fills VRAM with value | color: rojo sobre transparente
	ld bc,03428h		;94f6   ; abajo a la derecha
	ld hl,00083h		;94f9   ; la figura 83, con PONYCA
	call figura		;94fc   ; se dibuja con el A que quede: 80, rojo
	ld de,09038h		;94ff   ; los letreros
	call letrero		;9502   ; ENERGY, SCORE, HI-SCORE, FLOOR y CHAN
	call marcador		;9505   ; las cifras
	call barra_energia		;9508   ; la barra
	xor a			;950b   ; Jackie, en guardia
	call pinta_jackie		;950c   ; la figura 0, y la barra llena
	ld de,090e1h		;950f   ; la melodia de empezar
	call toca_melodia		;9512   ; para el juego mientras suena
	di			;9515   ; y ahora la musica de la pelea
	ld a,0c3h		;9516   ; C3: un salto en el gancho H.TIMI
	ld (0fd9fh),a		;9518
	ld hl,0a800h		;951b   ; a la rutina que toca cada interrupcion
	ld (0fda0h),hl		;951e
	ei			;9521   ; empieza la musica
	ld a,(093b4h)		;9522   ; el piso: 0 la calle, 1 a 3 las peleas (FLOOR)
	cp 003h		;9525   ; el tercer enemigo no es un sprite
	jr nz,turno		;9527   ; los otros dos se pintan en su turno
	ld a,01bh		;9529   ; empieza con las rodillas dobladas
	ld (093cbh),a		;952b   ; la figura del enemigo, sin contar el lado
	call pinta_enemigo3		;952e   ; y se dibuja en la pantalla

; ----------------------------------------------------------------------
; ===== UN TURNO DE LA PELEA =====
; ----------------------------------------------------------------------
turno:
	ld a,(09003h)		;9531   ; cuantas escenas van, contando las calles: 1 calle, 2 a 4 pisos, 5 calle...
	cp 00fh		;9534   ; hasta la escena 14, una espera que mengua
	jr nc,turno_sin_espera		;9536   ; desde la 15, a toda velocidad
	ld hl,00258h		;9538   ; 600 vueltas menos por escena
	ld b,000h		;953b
	ld c,a			;953d
	call multiplica		;953e   ; lo que se ahorra
	ex de,hl			;9541
	ld hl,02328h		;9542   ; de 9000
	or a			;9545
	sbc hl,de		;9546
	call espera_a		;9548   ; el resto es lo que se espera
turno_sin_espera:
	ld hl,01770h		;954b   ; y esto, siempre
	call espera_a		;954e   ; 6000 vueltas fijas
	ld a,(093bdh)		;9551   ; un turno mas
	inc a			;9554
	ld (093bdh),a		;9555   ; cuantos turnos van
	xor a			;9558   ; de momento Jackie no pega
	ld (093cah),a		;9559   ; el golpe de Jackie en este turno: 1 punetazo, 2 patada, 3 patada atras, 4 punetazo en el aire, 5 patada en el aire
	ld a,(093bbh)		;955c   ; su lado contrario
	call contrario		;955f
	ld (093bch),a		;9562   ; el lado contrario al que mira
	ld a,(093c9h)		;9565   ; le tienen cogido?
	or a			;9568
	jp nz,turno_enemigo		;9569   ; entonces no manda
	ld a,(093c3h)		;956c   ; esta en el aire?
	or a			;956f
	jp z,mira_voltereta		;9570   ; no salta
	cp 001h		;9573   ; acaba de despegar
	call z,suena_brinco		;9575   ; el turno del despegue
	ld hl,093cdh		;9578   ; 0x93CD + 1..8: la tabla del salto
	ld b,000h		;957b
	ld c,a			;957d
	add hl,bc			;957e
	inc a			;957f   ; el paso siguiente
	cp 009h		;9580   ; ocho pasos
	jr c,L_9585		;9582
	xor a			;9584   ; y al suelo
L_9585:
	ld (093c3h),a		;9585   ; por donde va el salto; 0, no salta
	call suena_vuelo		;9588   ; el sonido, mas grave en cada paso
	ld a,(093bfh)		;958b   ; sigue hacia donde iba
	ld b,a			;958e
	call mueve_jackie		;958f   ; si no se sale de la sala
	ld b,(hl)			;9592   ; sube o baja
	ld a,(093b8h)		;9593   ; la Y de Jackie; 0x68 es el suelo
	add a,b			;9596
	ld (093b8h),a		;9597   ; la Y de Jackie; 0x68 es el suelo
	ld a,(093c4h)		;959a   ; un solo golpe por salto
	or a			;959d
	jr nz,L_95DB		;959e   ; ya ha pegado: solo cae
	call direccion		;95a0   ; en el aire, con la direccion:
	cp 006h		;95a3   ; abajo e izquierda...
	jr z,L_95AB		;95a5
	cp 004h		;95a7   ; ...o abajo y derecha: patada
	jr nz,L_95B9		;95a9
L_95AB:
	ld a,006h		;95ab   ; la figura de la patada en el aire
	call pinta_jackie		;95ad   ; la pinta
	call suena_patada		;95b0
	ld b,0f1h		;95b3   ; cuesta 15 de energia
	ld a,005h		;95b5   ; golpe 5
	jr L_95CD		;95b7
L_95B9:
	cp 008h		;95b9   ; arriba e izquierda...
	jr z,L_95C1		;95bb
	cp 002h		;95bd   ; ...o arriba y derecha: punetazo
	jr nz,L_95DB		;95bf
L_95C1:
	ld a,007h		;95c1   ; la figura del punetazo en el aire
	call pinta_jackie		;95c3   ; la pinta
	call suena_punetazo		;95c6
	ld b,0f6h		;95c9   ; cuesta 10
	ld a,004h		;95cb   ; golpe 4
L_95CD:
	ld (093cah),a		;95cd   ; el golpe de Jackie en este turno: 1 punetazo, 2 patada, 3 patada atras, 4 punetazo en el aire, 5 patada en el aire
	call suma_energia		;95d0
	ld a,001h		;95d3   ; ya ha pegado
	ld (093c4h),a		;95d5   ; si ya ha pegado en este salto
	jp turno_enemigo		;95d8   ; le toca al enemigo
L_95DB:
	ld a,005h		;95db   ; encogido en el aire
	jp pinta_y_enemigo		;95dd   ; y le toca al enemigo

; ----------------------------------------------------------------------
; ===== LA VOLTERETA HACIA ATRAS =====
; ----------------------------------------------------------------------
mira_voltereta:
	ld a,(093c8h)		;95e0   ; por donde va la voltereta; 0, no da ninguna
	or a			;95e3
	jr z,mira_mandos		;95e4   ; no la da
	cp 001h		;95e6   ; acaba de empezar
	call z,suena_brinco		;95e8   ; el turno del despegue
	ld hl,093d5h		;95eb   ; 0x93D5 + 1..6
	ld b,000h		;95ee
	ld c,a			;95f0
	add hl,bc			;95f1
	inc a			;95f2
	cp 007h		;95f3   ; seis pasos
	jr c,L_95F8		;95f5
	xor a			;95f7   ; se acabo
L_95F8:
	ld (093c8h),a		;95f8   ; por donde va la voltereta; 0, no da ninguna
	call suena_vuelo		;95fb
	ld a,(093bch)		;95fe   ; hacia la espalda
	ld b,a			;9601
	call mueve_jackie		;9602   ; si no se sale de la sala
	ld b,(hl)			;9605   ; sube o baja
	ld a,(093b8h)		;9606   ; la Y de Jackie; 0x68 es el suelo
	add a,b			;9609
	ld (093b8h),a		;960a   ; la Y de Jackie; 0x68 es el suelo
	ld a,(093c8h)		;960d   ; por donde va la voltereta; 0, no da ninguna
	or a			;9610
	jr nz,L_9618		;9611   ; aun en el aire
	ld a,00bh		;9613   ; cae agachado
	jp pinta_y_enemigo		;9615   ; y se acabo
L_9618:
	dec a			;9618   ; las figuras 13, 14 y 15: dos turnos cada una
	srl a		;9619
	add a,013h		;961b   ; a partir de la 13
	jp pinta_y_enemigo		;961d

; ----------------------------------------------------------------------
; ===== EN EL SUELO =====
; ----------------------------------------------------------------------
mira_mandos:
	ld a,(093beh)		;9620   ; 0 pelea, 1 el enemigo acaba de caer, 2 Jackie sale
	cp 001h		;9623   ; el enemigo acaba de caer
	jr nz,L_962E		;9625   ; no
	inc a			;9627   ; al turno siguiente, a salir
	ld (093beh),a		;9628   ; 0 pelea, 1 el enemigo acaba de caer, 2 Jackie sale
	jp turno_enemigo		;962b
L_962E:
	ld a,(093b9h)		;962e   ; queda energia?
	or a			;9631
	jp z,pierde_vida		;9632   ; no: una vida menos
	ld a,(093c5h)		;9635   ; en el suelo?
	or a			;9638
	jr z,L_9657		;9639   ; no
	ld a,(093b9h)		;963b   ; ya tiene 40
	cp 028h		;963e
	jr nc,L_9657		;9640   ; ya se tiene en pie
	cp 023h		;9642   ; menos de 35: tendido
	ld c,00dh		;9644   ; la figura 0D
	jr c,L_964E		;9646   ; y no puede hacer nada
	ld c,00bh		;9648   ; de 35 a 39, incorporandose
	xor a			;964a
	ld (093c5h),a		;964b   ; ya no esta tendido
L_964E:
	ld b,004h		;964e   ; descansar le da 4 por turno
	call suma_energia		;9650   ; descansa
	ld a,c			;9653
	jp pinta_y_enemigo		;9654
L_9657:
	call direccion		;9657   ; ya puede moverse:
	cp 001h		;965a   ; ARRIBA: salta
	jr nz,L_966B		;965c   ; no aprieta arriba
	xor a			;965e   ; puede pegar una vez
	ld (093c4h),a		;965f   ; si ya ha pegado en este salto
	ld a,001h		;9662   ; el primer paso del salto
	ld (093c3h),a		;9664   ; por donde va el salto; 0, no salta
	ld b,0ech		;9667   ; cuesta 20
	jr paga_y_agacha		;9669   ; y se encoge antes de saltar
L_966B:
	cp 007h		;966b   ; IZQUIERDA
	jr nz,L_969D		;966d   ; no
	ld a,(093b7h)		;966f   ; sin pasar de la puerta
	cp 004h		;9672
	jr c,L_969D		;9674   ; ya esta en el borde
	ld b,0ffh		;9676   ; un paso atras
anda:		; A = la X y B = el paso, 1 o FF
	add a,b			;9678   ; suma el paso
	ld (093b7h),a		;9679   ; la X de Jackie, en medias casillas
	ld a,b			;967c
	ld (093bfh),a		;967d   ; si salta, seguira hacia ahi
	ld (093bbh),a		;9680   ; y mira hacia ahi
	call contrario		;9683   ; su espalda, al otro lado
	ld (093bch),a		;9686   ; el lado contrario al que mira
	ld a,(093c6h)		;9689   ; el paso siguiente
	inc a			;968c
	cp 004h		;968d   ; de cuatro
	jr c,L_9692		;968f
	xor a			;9691
L_9692:
	ld (093c6h),a		;9692   ; por donde va el paso, de 0 a 3
	inc a			;9695   ; figuras 1 a 4
	ld b,002h		;9696   ; andar da 2 de energia
	call suma_energia		;9698   ; descansa andando
	jr pinta_y_enemigo		;969b
L_969D:
	call direccion		;969d   ; DERECHA
	cp 003h		;96a0
	jr nz,L_96AF		;96a2   ; no
	ld a,(093b7h)		;96a4   ; sin salirse
	cp 035h		;96a7
	jr nc,L_96AF		;96a9   ; ya esta en el borde
	ld b,001h		;96ab   ; un paso adelante
	jr anda		;96ad
L_96AF:
	cp 005h		;96af   ; ABAJO
	jr nz,L_96BC		;96b1   ; no
	ld b,0feh		;96b3   ; agacharse cuesta 2 por turno
paga_y_agacha:
	call suma_energia		;96b5
	ld a,00bh		;96b8   ; la figura agachada
	jr pinta_y_enemigo		;96ba
L_96BC:
	xor a			;96bc   ; parado: si salta, saltara derecho
	ld (093bfh),a		;96bd   ; hacia donde iba andando: el salto sigue por ahi
	call direccion		;96c0   ; ARRIBA Y DERECHA
	cp 002h		;96c3
	jr nz,L_9703		;96c5   ; no
	ld a,(093bbh)		;96c7   ; mirando a la derecha, es hacia delante
	cp 001h		;96ca
	jp nz,voltereta_atras		;96cc   ; mirando a la izquierda, es hacia atras
punetazo:		; Un brazo, guardia, el otro brazo, guardia: pega en un turno si y otro no
	ld a,(093c7h)		;96cf   ; por donde iba
	inc a			;96d2
	ld b,a			;96d3
	cp 003h		;96d4   ; tras el segundo brazo...
	jr nz,L_96DA		;96d6   ; no es el tercero
	ld b,001h		;96d8   ; ...otra vez en guardia
L_96DA:
	cp 004h		;96da
	jr c,L_96E0		;96dc   ; un ciclo de cuatro turnos: A, 9, 8, 9
	xor a			;96de
	ld b,a			;96df
L_96E0:
	ld (093c7h),a		;96e0   ; por donde va la serie de punetazos
	ld a,b			;96e3
	add a,008h		;96e4   ; figuras 8, 9 y A
	cp 009h		;96e6   ; la 9 es solo la guardia
	jr z,pinta_y_enemigo		;96e8   ; en guardia no se pega
	ld b,0fbh		;96ea   ; cuesta 5
	call suma_energia		;96ec   ; paga
	call pinta_jackie		;96ef   ; la pinta
	call suena_punetazo		;96f2
	ld a,001h		;96f5   ; golpe 1
	ld (093cah),a		;96f7   ; el golpe de Jackie en este turno: 1 punetazo, 2 patada, 3 patada atras, 4 punetazo en el aire, 5 patada en el aire
	jp turno_enemigo		;96fa   ; le toca al enemigo
pinta_y_enemigo:		; Pinta a Jackie con la figura A y le toca al enemigo
	call pinta_jackie		;96fd   ; con lo que pida A
	jp turno_enemigo		;9700
L_9703:
	call direccion		;9703   ; ABAJO Y DERECHA
	cp 004h		;9706
	jr nz,L_9736		;9708   ; no
	ld a,(093bbh)		;970a   ; mirando a la derecha: patada
	cp 001h		;970d
	jr nz,patada_atras		;970f   ; mirando a la izquierda: patada hacia atras
patada:
	ld a,(093c0h)		;9711   ; solo desde la guardia
	or a			;9714
	jr z,L_971A		;9715   ; estaba en guardia
	xor a			;9717   ; si no, este turno vuelve a ella
	jr pinta_y_enemigo		;9718
L_971A:
	ld a,(093bbh)		;971a   ; un paso adelante
	ld b,a			;971d
	call mueve_jackie		;971e   ; avanza al pegar
	ld b,0f4h		;9721   ; cuesta 12
	call suma_energia		;9723
	ld a,01ah		;9726   ; la pierna estirada
	call pinta_jackie		;9728   ; la pinta
	call suena_patada		;972b
	ld a,002h		;972e   ; golpe 2
	ld (093cah),a		;9730   ; el golpe de Jackie en este turno: 1 punetazo, 2 patada, 3 patada atras, 4 punetazo en el aire, 5 patada en el aire
	jp turno_enemigo		;9733
L_9736:
	cp 006h		;9736   ; ABAJO E IZQUIERDA
	jr nz,L_9775		;9738   ; no
	ld a,(093bbh)		;973a   ; lo mismo, al reves
	cp 001h		;973d
	jr nz,patada		;973f   ; mirando a la izquierda, es hacia delante
patada_atras:		; En dos turnos: se vuelve y pega
	ld a,(093c0h)		;9741   ; la figura de Jackie, sin contar el lado
	cp 011h		;9744   ; ya se ha vuelto
	jr z,L_9759		;9746   ; pega ya
	or a			;9748   ; o esta en guardia
	jr z,L_974E		;9749   ; empieza
	xor a			;974b   ; si no, a la guardia
	jr pinta_y_enemigo		;974c
L_974E:
	ld a,011h		;974e   ; el primer turno, solo se vuelve
	call pinta_jackie		;9750   ; la figura 11
	call suena_patada		;9753
	jp turno_enemigo		;9756   ; el enemigo tiene un turno para verlo
L_9759:
	ld a,(093bch)		;9759   ; el segundo: un paso hacia atras
	ld b,a			;975c
	call mueve_jackie		;975d   ; retrocede al pegar
	ld b,0f1h		;9760   ; cuesta 15
	call suma_energia		;9762
	ld a,012h		;9765   ; y la pierna; queda mirando al otro lado
	call pinta_jackie		;9767   ; la pinta y se vuelve
	call suena_patada		;976a
	ld a,003h		;976d   ; golpe 3
	ld (093cah),a		;976f   ; el golpe de Jackie en este turno: 1 punetazo, 2 patada, 3 patada atras, 4 punetazo en el aire, 5 patada en el aire
	jp turno_enemigo		;9772
L_9775:
	cp 008h		;9775   ; ARRIBA E IZQUIERDA
	jr nz,L_978B		;9777   ; no
	ld a,(093bbh)		;9779   ; mirando a la izquierda, punetazo
	cp 001h		;977c
	jp nz,punetazo		;977e   ; mirando a la derecha, voltereta
voltereta_atras:		; Hacia el lado contrario al que mira
	ld a,001h		;9781
	ld (093c8h),a		;9783   ; por donde va la voltereta; 0, no da ninguna
	ld b,0ech		;9786   ; cuesta 20
	jp paga_y_agacha		;9788   ; agachado, para tomar impulso
L_978B:
	ld a,001h		;978b   ; NADA de eso:
	ld (093c7h),a		;978d   ; la serie de punetazos, desde el principio
	call disparo		;9790   ; el disparo?
	cp 0ffh		;9793
	jr nz,L_97D9		;9795   ; nada de nada
	ld a,(093c0h)		;9797   ; solo desde la guardia
	or a			;979a   ; que es la figura 0
	jr z,L_97A1		;979b   ; esta en guardia
	xor a			;979d
	jp pinta_y_enemigo		;979e
L_97A1:
	ld b,0f6h		;97a1   ; PISOTON: cuesta 10
	call suma_energia		;97a3   ; paga
	ld a,010h		;97a6   ; agachado, mirando al suelo
	call pinta_jackie		;97a8
	call suena_punetazo		;97ab
	ld a,(093e0h)		;97ae   ; el enemigo esta tendido?
	cp 025h		;97b1   ; 37 o mas: no
	jr nc,L_97D6		;97b3   ; el enemigo esta en pie: pisa el suelo
	call mide		;97b5   ; y a menos de cuatro medias casillas
	or a			;97b8   ; encima justo tampoco vale
	jr z,L_97D6		;97b9
	cp 004h		;97bb
	jr nc,L_97D6		;97bd   ; demasiado lejos
	ld hl,093fah		;97bf   ; 30, 25 o 35, segun quien sea
	call por_tipo		;97c2   ; lo que quita
	ld b,a			;97c5
	call hiere_enemigo		;97c6   ; se lo quita
	ld hl,093e5h		;97c9   ; la figura del enemigo tendido, encogido
	call por_tipo		;97cc
	inc a			;97cf   ; la siguiente
	call pinta_enemigo		;97d0   ; el enemigo se encoge
	call suena_pisoton		;97d3   ; el silbido
L_97D6:
	jp turno_enemigo		;97d6
L_97D9:
	ld b,003h		;97d9   ; quieto y en guardia se recuperan 3
	call suma_energia		;97db
	xor a			;97de   ; el paso, desde el principio
	ld (093c6h),a		;97df   ; por donde va el paso, de 0 a 3
	jp pinta_y_enemigo		;97e2   ; en guardia, y le toca al enemigo

; ----------------------------------------------------------------------
; ===== JACKIE CAE =====
; ----------------------------------------------------------------------
pierde_vida:
	ld a,00dh		;97e5   ; tendido
	call pinta_jackie		;97e7   ; la pinta, con la barra vacia
	call quita_musica		;97ea   ; sin musica
	call suena_derrota		;97ed   ; tres barridos hacia el grave
	ld a,(093b6h)		;97f0   ; una vida menos
	dec a			;97f3
	ld (093b6h),a		;97f4   ; las vidas que quedan, contando la que se juega
	call marcador		;97f7
	ld a,(093b6h)		;97fa   ; las vidas que quedan, contando la que se juega
	or a			;97fd
	jp z,game_over		;97fe   ; era la ultima
	call jackie_fuera		;9801   ; los dos, fuera de la pantalla
	call enemigo_fuera		;9804   ; y al enemigo
	call fondo_si_enemigo3		;9807   ; y el fondo, si lo tapaba el tercero
	jp empieza_pelea		;980a   ; la misma pelea desde el principio

; ----------------------------------------------------------------------
; ===== AHORA EL ENEMIGO =====
; ----------------------------------------------------------------------
turno_enemigo:
	call golpe_de_jackie		;980d   ; si Jackie ha pegado, que se note
	ld a,(093beh)		;9810   ; 0 pelea, 1 el enemigo acaba de caer, 2 Jackie sale
	cp 002h		;9813   ; el enemigo sigue en pie
	jp c,enemigo_actua		;9815   ; aun no
	ld hl,04650h		;9818   ; un rato
	call espera_a		;981b
	ld a,(093e4h)		;981e   ; que enemigo es: 0, 1 o 2, el piso menos 1
	ld b,023h		;9821   ; a la columna 0x23, al pie de la escalera
	cp 002h		;9823
	jr nz,L_9829		;9825   ; en el piso 3...
	ld b,01ch		;9827   ; ...a la 0x1C, el centro
L_9829:
	ld a,(093b7h)		;9829   ; la X de Jackie, en medias casillas
	cp b			;982c   ; Jackie va solo hasta alli
	jr z,L_9839		;982d
	ld b,0ffh		;982f   ; hacia la izquierda
	jp nc,anda		;9831   ; esta a la derecha: vuelve
	ld b,001h		;9834   ; o hacia la derecha
	jp anda		;9836
L_9839:
	ld a,(093e4h)		;9839   ; ha llegado
	cp 002h		;983c   ; el tercero?
	jr nz,L_9877		;983e   ; en los pisos 1 y 2 sube la escalera

; ----------------------------------------------------------------------
; ----- Piso 3: sale la muchacha y se acercan -----
; ----------------------------------------------------------------------
	dec a			;9840   ; 1: Jackie mira a la derecha
	ld (093bbh),a		;9841   ; hacia donde mira Jackie: 1 derecha, FF izquierda
	call pinta_jackie		;9844   ; y va en guardia
	ld bc,03568h		;9847   ; ella sale por la derecha
L_984A:
	ld a,b			;984a
	cp 01ch		;984b   ; hasta donde esta el
	jr z,L_9867		;984d   ; ha llegado
	and 003h		;984f   ; cuatro pasos
	cp 003h		;9851
	jr nz,L_9857		;9853   ; el 3 repite el 1
	ld a,001h		;9855
L_9857:
	add a,07ah		;9857   ; figuras 7A, 7B y 7C
	ld h,000h		;9859
	ld l,a			;985b
	ld a,00fh		;985c   ; blanca
	call sprite_enemigo		;985e   ; en los sprites del enemigo
	call espera_paso		;9861
	dec b			;9864
	jr L_984A		;9865
L_9867:
	ld hl,0007dh		;9867   ; la figura 7D: parada
	ld a,00fh		;986a
	call sprite_enemigo		;986c
	ld a,07eh		;986f   ; Jackie, con el brazo tendido
	call pinta_jackie		;9871
	jp premio		;9874   ; a cobrar

; ----------------------------------------------------------------------
; ----- Pisos 1 y 2: escaleras arriba -----
; ----------------------------------------------------------------------
L_9877:
	ld a,078h		;9877   ; de espaldas
	ld bc,02258h		;9879   ; al pie de la escalera
	call sprite_jackie		;987c   ; los sprites de Jackie
	call espera_paso		;987f
L_9882:
	ld a,b			;9882
	cp 030h		;9883   ; hasta arriba
	jr z,L_98A0		;9885   ; arriba del todo
	inc b			;9887
	bit 0,a		;9888   ; un paso si y otro no...
	jr z,L_9892		;988a   ; paso impar: sigue en el mismo escalon
	ex af,af'			;988c
	ld a,c			;988d
	sub 008h		;988e   ; ...sube un escalon
	ld c,a			;9890
	ex af,af'			;9891
L_9892:
	sub 022h		;9892   ; figuras 36 a 39, mas pequenas: se aleja
	and 003h		;9894   ; cuatro figuras
	add a,036h		;9896
	call sprite_jackie		;9898   ; la pinta
	call espera_paso		;989b
	jr L_9882		;989e   ; otro paso
L_98A0:
	ld a,b			;98a0   ; y por el rellano
	cp 034h		;98a1   ; hasta la puerta
	jr z,L_98B6		;98a3   ; delante de la puerta
	inc b			;98a5
	bit 0,a		;98a6
	ld a,037h		;98a8   ; figuras 37 y 39
	jr nz,L_98AE		;98aa   ; una y una
	ld a,039h		;98ac
L_98AE:
	call sprite_jackie		;98ae   ; la pinta
	call espera_paso		;98b1
	jr L_98A0		;98b4
L_98B6:
	ld a,078h		;98b6   ; se para, de espaldas
	call sprite_jackie		;98b8   ; de espaldas
	call espera_paso		;98bb
	ld a,079h		;98be   ; tiende el brazo
	call sprite_jackie		;98c0   ; la figura 79
	ld bc,03207h		;98c3   ; la puerta
	ld hl,00054h		;98c6   ; la figura 54: abierta
	call figura_blanca		;98c9   ; la pinta en la pared
	call espera_paso		;98cc
premio:
	call quita_musica		;98cf   ; sin musica
	ld hl,00064h		;98d2   ; 100
	ld a,(093b4h)		;98d5   ; por el piso
	ld b,000h		;98d8
	ld c,a			;98da
	call multiplica		;98db   ; 100 x piso
	ld a,(093b3h)		;98de   ; y por el nivel
	ld b,000h		;98e1
	ld c,a			;98e3
	call multiplica		;98e4   ; por el nivel
	ld de,09004h		;98e7   ; piso 1: GOOD!
	ld a,(093b4h)		;98ea   ; el piso: 0 la calle, 1 a 3 las peleas (FLOOR)
	cp 002h		;98ed   ; piso 2...
	jr c,L_98F9		;98ef
	ld de,0900dh		;98f1   ; ...VERY GOOD!
	jr z,L_98F9		;98f4
	ld de,0901bh		;98f6   ; piso 3: CONGRAULATIONS!
L_98F9:
	call letrero		;98f9   ; lo escribe
	ld de,0902eh		;98fc   ; BONUS
	call letrero		;98ff
	ld a,0b0h		;9902
	ld bc,02011h		;9904   ; y la cifra
	call numero_5		;9907   ; las cinco cifras y el cero
	ld de,090a8h		;990a   ; la melodia corta
	ld a,(093b4h)		;990d   ; el piso: 0 la calle, 1 a 3 las peleas (FLOOR)
	cp 003h		;9910   ; en el piso 3...
	jr nz,L_9917		;9912
	ld de,0911bh		;9914   ; ...la larga
L_9917:
	call toca_melodia		;9917   ; mientras, todo parado
	ld b,h			;991a
	ld c,l			;991b
	call suma_puntos		;991c   ; al marcador
	ld h,0fah		;991f   ; un rato mas
	call espera_a		;9921
	call jackie_fuera		;9924   ; fuera los dos
	call enemigo_fuera		;9927
	jp otra_escena		;992a   ; al piso siguiente, o a la calle

; ----------------------------------------------------------------------
; ----- El enemigo, tendido o levantandose -----
; ----------------------------------------------------------------------
enemigo_actua:
	xor a			;992d   ; de momento no pega
	ld (093bah),a		;992e   ; lo que quita el golpe que tira el enemigo en este turno
	ld a,(093e0h)		;9931   ; la energia del enemigo
	cp 028h		;9934   ; con 40 o mas, esta en pie
	jr nc,enemigo_en_pie		;9936   ; si
	call fondo_si_enemigo3		;9938   ; el fondo, si es el tercero
	ld hl,093e5h		;993b   ; su figura en el suelo
	call por_tipo		;993e   ; 0D, 32 o 25
	ld c,a			;9941
	ld a,(093e0h)		;9942   ; la energia del enemigo
	cp 025h		;9945   ; menos de 37: tendido
	jr c,L_9951		;9947   ; tendido
	dec c			;9949   ; de 37 a 39: incorporandose, la figura anterior
	ld a,(093e4h)		;994a   ; que enemigo es: 0, 1 o 2, el piso menos 1
	or a			;994d
	jr nz,L_9969		;994e   ; el primero, dos figuras antes
	dec c			;9950
L_9951:
	ld a,(093e0h)		;9951   ; la energia del enemigo
	or a			;9954   ; le queda algo?
	jr nz,L_9969		;9955   ; aun respira
	ld a,c			;9957
	call pinta_enemigo		;9958   ; no: cae
	call suena_victoria		;995b   ; los barridos de victoria
	call enemigo_fuera		;995e
	ld a,001h		;9961   ; se acabo la pelea
	ld (093beh),a		;9963   ; 0 pelea, 1 el enemigo acaba de caer, 2 Jackie sale
	jp turno		;9966   ; ultimo turno
L_9969:
	ld hl,093e8h		;9969   ; lo que recupera: 3, 4 o 3
	call por_tipo		;996c
	ld b,a			;996f
	call hiere_enemigo		;9970   ; sin pasar de su tope
	ld a,c			;9973   ; y se queda donde esta
	jp pinta_y_cobra		;9974   ; tendido no pega

; ----------------------------------------------------------------------
; ----- En pie: se vuelve hacia Jackie y mide la distancia -----
; ----------------------------------------------------------------------
enemigo_en_pie:
	ld a,(093b7h)		;9977   ; la X de Jackie, en medias casillas
	ld b,a			;997a
	ld a,(093dch)		;997b   ; el enemigo menos Jackie
	cp b			;997e
	jr c,L_999E		;997f   ; Jackie esta a su derecha
	sub b			;9981
	ld (093e2h),a		;9982   ; la distancia
	ld a,005h		;9985   ; una de cada cinco veces...
	call azar_a		;9987   ; por eso tarda en volverse si se le salta por encima
	jr nz,L_9991		;998a
	ld a,0ffh		;998c   ; ...se vuelve hacia el
	ld (093dfh),a		;998e   ; hacia donde mira el enemigo
L_9991:
	ld a,(093bbh)		;9991   ; hacia donde mira Jackie: 1 derecha, FF izquierda
L_9994:
	cp 001h		;9994   ; mira Jackie hacia el enemigo?
	ld b,000h		;9996
	jr nz,L_99B6		;9998   ; no: esta de espaldas
	ld b,001h		;999a
	jr L_99B6		;999c
L_999E:
	ld c,b			;999e   ; lo mismo por el otro lado
	ld b,a			;999f
	ld a,c			;99a0
	sub b			;99a1
	ld (093e2h),a		;99a2   ; lo que hay entre los dos, en medias casillas
	ld a,005h		;99a5   ; una de cada cinco
	call azar_a		;99a7
	jr nz,L_99B1		;99aa
	ld a,001h		;99ac
	ld (093dfh),a		;99ae   ; hacia donde mira el enemigo
L_99B1:
	ld a,(093bch)		;99b1   ; el lado contrario al que mira
	jr L_9994		;99b4
L_99B6:
	ld a,b			;99b6   ; 1: Jackie le tiene de frente
	ld (093e3h),a		;99b7   ; 1 si Jackie mira al enemigo
	ld b,002h		;99ba   ; recupera 2 por turno
	call hiere_enemigo		;99bc   ; sin pasar de su tope
	ld a,(093e4h)		;99bf   ; el tercero va aparte
	cp 002h		;99c2
	jp z,enemigo3		;99c4   ; su propio programa
	ld a,(093c0h)		;99c7   ; Jackie se prepara para un punetazo...
	cp 009h		;99ca
	jr z,L_99D2		;99cc   ; se prepara
	cp 01ah		;99ce   ; ...o esta dando una patada
	jr nz,L_9A08		;99d0   ; ni una cosa ni la otra
L_99D2:
	ld a,(093e3h)		;99d2   ; hacia aqui?
	or a			;99d5
	jr z,L_9A08		;99d6   ; mira para otro lado
	ld a,(093e2h)		;99d8   ; a tiro: tres o cuatro medias casillas
	cp 003h		;99db
	jr c,L_9A08		;99dd   ; muy cerca
	cp 005h		;99df
	jr nc,L_9A08		;99e1   ; muy lejos
	ld a,(093c0h)		;99e3   ; la figura de Jackie, sin contar el lado
	cp 01ah		;99e6   ; si es la patada...
	jp z,enemigo_anda		;99e8   ; ...recula
	ld a,(093deh)		;99eb   ; si es el punetazo, casi siempre...
	call azar_a		;99ee   ; mas fiero cuanto mas alta la escena
	jr z,L_9A08		;99f1   ; no lo ve venir
	ld a,002h		;99f3   ; ...una de cada dos...
	call azar_a		;99f5
	jr z,L_9A08		;99f8   ; no se cubre
	ld a,(093e4h)		;99fa   ; que enemigo es: 0, 1 o 2, el piso menos 1
	or a			;99fd
	ld b,00bh		;99fe   ; ...se agacha: el punetazo pasa por encima
	jr z,L_9A04		;9a00
	ld b,031h		;9a02   ; el segundo, la figura 31
L_9A04:
	ld a,b			;9a04
	jp pinta_y_cobra		;9a05   ; y este turno no hace mas
L_9A08:
	ld a,(093e4h)		;9a08   ; el primero sigue aqui; el segundo, en 0x9AF5
	or a			;9a0b
	jp nz,enemigo2		;9a0c   ; por su lado

; ----------------------------------------------------------------------
; ----- El primero: punos y patadas -----
; ----------------------------------------------------------------------
	ld a,(093cbh)		;9a0f   ; estaba con el puno atras?
	cp 016h		;9a12
	jr nz,enemigo1_piensa		;9a14   ; no
	ld a,002h		;9a16   ; mitad y mitad:
	call azar_a		;9a18   ; cara o cruz
	jr z,enemigo1_punetazo		;9a1b
	ld a,0ech		;9a1d   ; PATADA: quita 20
	ld (093bah),a		;9a1f   ; lo que quita el golpe que tira el enemigo en este turno
	ld a,019h		;9a22   ; la figura 19
	call pinta_enemigo		;9a24   ; la pinta
	call suena_patada		;9a27
	jp cobra_golpe		;9a2a   ; si llega
enemigo1_punetazo:
	ld a,0f4h		;9a2d   ; PUNETAZO: quita 12
	ld (093bah),a		;9a2f   ; lo que quita el golpe que tira el enemigo en este turno
	ld a,002h		;9a32   ; con un brazo o con el otro
	call azar_a		;9a34
	add a,a			;9a37
	add a,008h		;9a38   ; figuras 8 y A
	call pinta_enemigo		;9a3a   ; la pinta
	call suena_punetazo		;9a3d
	jp cobra_golpe		;9a40   ; si llega
enemigo1_piensa:
	ld a,(093c5h)		;9a43   ; Jackie en el suelo?
	or a			;9a46
	jr z,enemigo1_distancia		;9a47   ; no: Jackie esta en pie
	ld a,(093e2h)		;9a49   ; si: va hacia el
	or a			;9a4c   ; hasta ponerse encima
	jr nz,enemigo_se_mueve		;9a4d   ; aun no ha llegado
	ld a,(093cbh)		;9a4f   ; primero se para
	or a			;9a52
	jp nz,L_9A6B		;9a53
	ld a,010h		;9a56   ; y le pisa
	call pinta_enemigo		;9a58   ; la figura 10: agachado
	ld a,00eh		;9a5b   ; Jackie se encoge
	call pinta_jackie		;9a5d   ; la figura 0E
	call suena_pisoton		;9a60
	ld b,0e7h		;9a63   ; quita 25
	call le_duele		;9a65   ; y puede ser lo ultimo
	jp turno		;9a68
L_9A6B:
	xor a			;9a6b   ; se para
	jp pinta_y_cobra		;9a6c
enemigo1_distancia:
	ld a,(093e2h)		;9a6f   ; lo que hay entre los dos, en medias casillas
	cp 005h		;9a72   ; a cinco o mas: se acerca
	jr nc,enemigo_se_mueve		;9a74   ; lejos
	cp 003h		;9a76   ; a tres o cuatro: a tiro
	jr nc,enemigo_a_tiro		;9a78   ; a tiro
	ld a,(093b8h)		;9a7a   ; pegados: si Jackie esta en el suelo
	cp 068h		;9a7d
	jr nz,enemigo_se_mueve		;9a7f   ; esta saltando
	ld a,(093bdh)		;9a81   ; cuantos turnos van
	bit 5,a		;9a84   ; 32 turnos adelante y 32 atras
	xor a			;9a86   ; 0: recula
	jr z,enemigo_anda		;9a87
	ld a,0ffh		;9a89   ; FF: avanza
	jr enemigo_anda		;9a8b
enemigo_a_tiro:		; Vale para el primero y el segundo
	ld a,(093deh)		;9a8d   ; casi siempre, y mas cuanto mas arriba
	call azar_a		;9a90
	jr z,enemigo_se_mueve		;9a93   ; no se decide
	ld a,003h		;9a95   ; y dos de cada tres veces
	call azar_a		;9a97
	jr z,enemigo_se_mueve		;9a9a   ; tampoco
	call enemigo_encara		;9a9c   ; si mira hacia Jackie
	or a			;9a9f
	jr z,enemigo_se_mueve		;9aa0   ; le da la espalda
	ld a,(093e4h)		;9aa2   ; el primero...
	or a			;9aa5
	jr nz,L_9AAC		;9aa6
	ld a,016h		;9aa8   ; ...echa el puno atras: pegara en el turno siguiente
	jr pinta_y_cobra		;9aaa   ; preparado
L_9AAC:
	ld a,02fh		;9aac   ; el segundo, la figura 2F
	jr pinta_y_cobra		;9aae   ; preparado
enemigo_se_mueve:
	ld a,(093e0h)		;9ab0   ; un sorteo hasta su energia: cuanta menos, mas se para
	call azar_a		;9ab3
	cp 00ah		;9ab6
	jr nc,enemigo_anda		;9ab8   ; de 10 a 29 recula; de 30 en adelante, avanza
	ld a,(093e4h)		;9aba   ; que enemigo es: 0, 1 o 2, el piso menos 1
	or a			;9abd
	ld a,0ffh		;9abe   ; el segundo no se para nunca: avanza
	jr nz,enemigo_anda		;9ac0   ; siempre adelante
	xor a			;9ac2   ; el primero se queda en guardia
	jr pinta_y_cobra		;9ac3   ; descansa
enemigo_anda:		; A de 0x1E en adelante, hacia donde mira; menos, hacia atras
	cp 01eh		;9ac5
	ld a,(093dfh)		;9ac7   ; hacia donde mira el enemigo
	ld b,a			;9aca
	jr nc,L_9AD1		;9acb   ; adelante
	call contrario		;9acd   ; del reves
	ld b,a			;9ad0
L_9AD1:
	ld a,(093cdh)		;9ad1   ; por donde va el paso del enemigo, de 0 a 3
	inc a			;9ad4   ; el paso siguiente
	cp 004h		;9ad5
	jr c,L_9ADA		;9ad7   ; cuatro pasos
	xor a			;9ad9
L_9ADA:
	ld (093cdh),a		;9ada   ; por donde va el paso del enemigo, de 0 a 3
	call mueve_enemigo		;9add   ; si no se sale de la sala
	ld b,001h		;9ae0   ; el primero, figuras 1 a 4
	ld a,(093e4h)		;9ae2   ; que enemigo es: 0, 1 o 2, el piso menos 1
	cp 001h		;9ae5
	jr nz,L_9AEB		;9ae7   ; el primero
	ld b,028h		;9ae9   ; el segundo, 28 a 2B
L_9AEB:
	ld a,(093cdh)		;9aeb   ; por donde va el paso del enemigo, de 0 a 3
	add a,b			;9aee
pinta_y_cobra:		; Pinta al enemigo con la figura A y mira si su golpe llega
	call pinta_enemigo		;9aef   ; la pinta
	jp cobra_golpe		;9af2   ; y si pega, que se note

; ----------------------------------------------------------------------
; ----- El segundo: agarra a Jackie -----
; ----------------------------------------------------------------------
enemigo2:
	ld a,(093c9h)		;9af5   ; ya le tiene cogido
	or a			;9af8
	jp nz,agarra		;9af9   ; sigue con lo que hacia
	ld a,(093cbh)		;9afc   ; la figura del enemigo, sin contar el lado
	cp 02fh		;9aff   ; estaba preparado?
	jr nz,enemigo2_piensa		;9b01   ; no
	ld a,003h		;9b03   ; dos de cada tres, patada
	call azar_a		;9b05
	jr z,enemigo2_punetazo		;9b08   ; punetazo
	ld a,0e7h		;9b0a   ; PATADA: quita 25
	ld (093bah),a		;9b0c   ; lo que quita el golpe que tira el enemigo en este turno
	ld a,034h		;9b0f   ; la figura 34
	call pinta_enemigo		;9b11   ; la pinta
	call suena_patada		;9b14
	jp cobra_golpe		;9b17   ; si llega
enemigo2_punetazo:
	ld a,0f1h		;9b1a   ; PUNETAZO: quita 15
	ld (093bah),a		;9b1c   ; lo que quita el golpe que tira el enemigo en este turno
	ld a,02eh		;9b1f   ; la figura 2E
	call pinta_enemigo		;9b21   ; la pinta
	call suena_punetazo		;9b24
	jp cobra_golpe		;9b27   ; si llega
enemigo2_piensa:
	ld a,(093c5h)		;9b2a   ; Jackie en el suelo?
	or a			;9b2d
	jr z,enemigo2_distancia		;9b2e   ; no: Jackie esta en pie
	ld a,(093e2h)		;9b30   ; lo que hay entre los dos, en medias casillas
	or a			;9b33
	jp nz,enemigo_se_mueve		;9b34   ; hacia el
	ld a,(093cbh)		;9b37   ; la figura del enemigo, sin contar el lado
	cp 02ah		;9b3a   ; encima
	jr nz,L_9B53		;9b3c   ; aun no se ha parado
	ld a,035h		;9b3e   ; y le pisa
	call pinta_enemigo		;9b40
	ld a,00eh		;9b43
	call pinta_jackie		;9b45   ; Jackie, encogido
	call suena_pisoton		;9b48
	ld b,0e2h		;9b4b   ; quita 30
	call le_duele		;9b4d   ; y puede ser lo ultimo
	jp turno		;9b50
L_9B53:
	ld a,02ah		;9b53   ; se para
	jr pinta_y_cobra		;9b55
enemigo2_distancia:
	ld a,(093e2h)		;9b57   ; lo que hay entre los dos, en medias casillas
	cp 005h		;9b5a
	jp nc,enemigo_se_mueve		;9b5c   ; lejos: se acerca
	cp 003h		;9b5f
	jp nc,enemigo_a_tiro		;9b61   ; a tiro: igual que el primero
	ld a,(093b8h)		;9b64   ; pegados, y Jackie en el suelo
	cp 068h		;9b67
	jp nz,enemigo_se_mueve		;9b69   ; esta saltando
agarra:
	ld a,(093c9h)		;9b6c   ; 0 suelto, 1 cogido por el cuello, 2 levantado en vilo
	cp 001h		;9b6f   ; cogido por el cuello
	jr z,por_el_cuello		;9b71   ; sigue apretando
	jp nc,en_vilo		;9b73   ; levantado en vilo
	ld a,(093bdh)		;9b76   ; cuantos turnos van
	bit 3,a		;9b79   ; ocho turnos si y ocho no
	jp z,vaiven		;9b7b   ; todavia no toca
	inc a			;9b7e   ; ni en el ultimo de los ocho
	bit 3,a		;9b7f
	jp z,vaiven		;9b81   ; no le daria tiempo
	ld a,002h		;9b84   ; mitad y mitad
	call azar_a		;9b86
	jp z,en_vilo		;9b89   ; en vilo
por_el_cuello:
	ld a,001h		;9b8c
	ld (093c9h),a		;9b8e   ; 0 suelto, 1 cogido por el cuello, 2 levantado en vilo
	ld a,(093dch)		;9b91   ; Jackie, justo delante
	ld b,a			;9b94
	ld a,(093dfh)		;9b95   ; hacia donde mira el enemigo
	add a,b			;9b98   ; una media casilla delante
	ld (093b7h),a		;9b99   ; la X de Jackie, en medias casillas
	ld a,(093dfh)		;9b9c   ; y de cara a el
	call contrario		;9b9f
	ld (093bbh),a		;9ba2   ; hacia donde mira Jackie: 1 derecha, FF izquierda
	ld a,063h		;9ba5   ; un poco levantado
	ld (093b8h),a		;9ba7   ; la Y de Jackie; 0x68 es el suelo
	ld a,(093bdh)		;9baa   ; en el ultimo turno de los ocho...
	inc a			;9bad
	bit 3,a		;9bae
	jr nz,aprieta		;9bb0   ; ...le lanza
lanza:
	ld a,(093dfh)		;9bb2   ; hacia donde mira el enemigo
	ld c,a			;9bb5
	ld a,(093b7h)		;9bb6   ; la X de Jackie, en medias casillas
	ld b,004h		;9bb9   ; cuatro pasos hacia donde mira
L_9BBB:
	add a,c			;9bbb
	cp 003h		;9bbc   ; sin salirse por la izquierda
	jr nc,L_9BC2		;9bbe   ; sin tocar la pared
	ld a,003h		;9bc0
L_9BC2:
	cp 035h		;9bc2   ; ni por la derecha
	jr c,L_9BC8		;9bc4
	ld a,035h		;9bc6
L_9BC8:
	djnz L_9BBB		;9bc8   ; cuatro medias casillas
	ld (093b7h),a		;9bca   ; la X de Jackie, en medias casillas
	ld a,068h		;9bcd   ; al suelo
	ld (093b8h),a		;9bcf   ; la Y de Jackie; 0x68 es el suelo
	ld a,02dh		;9bd2   ; la figura del que ha lanzado
	call pinta_enemigo		;9bd4   ; la figura 2D
	call suena_por_los_aires		;9bd7   ; la caida
	ld a,00dh		;9bda
	call pinta_jackie		;9bdc   ; tendido
	ld b,0ech		;9bdf   ; quita 20
	call le_duele		;9be1
	call suena_caida		;9be4   ; el golpe
	ld a,00ch		;9be7   ; rebota
	call pinta_jackie		;9be9   ; arqueado: rebota
	ld hl,03a98h		;9bec   ; un rato
	call espera_a		;9bef
	ld a,00dh		;9bf2
	call pinta_jackie		;9bf4   ; tendido otra vez
	call suena_caida		;9bf7   ; y otro golpe
	xor a			;9bfa   ; suelto
	ld (093c9h),a		;9bfb   ; 0 suelto, 1 cogido por el cuello, 2 levantado en vilo
	ld (093c8h),a		;9bfe   ; y si saltaba o daba la voltereta, ya no
	ld (093c3h),a		;9c01   ; por donde va el salto; 0, no salta
	jp turno		;9c04   ; el turno se acaba ahi
aprieta:
	ld a,009h		;9c07   ; Jackie, con los brazos encogidos
	call pinta_jackie		;9c09
	ld b,0fbh		;9c0c   ; quita 5 cada turno
	call le_duele		;9c0e
	ld a,027h		;9c11   ; el, con los brazos arriba
	call pinta_enemigo		;9c13   ; la figura 27
	call suena_agarre		;9c16
	jp turno		;9c19
en_vilo:
	ld a,002h		;9c1c
	ld (093c9h),a		;9c1e   ; 0 suelto, 1 cogido por el cuello, 2 levantado en vilo
	ld a,(093dch)		;9c21   ; Jackie, encima de su cabeza
	ld (093b7h),a		;9c24   ; la X de Jackie, en medias casillas
	ld a,057h		;9c27   ; 17 puntos mas arriba
	ld (093b8h),a		;9c29   ; la Y de Jackie; 0x68 es el suelo
	ld a,(093dfh)		;9c2c   ; hacia donde mira el enemigo
	call contrario		;9c2f
	ld (093bbh),a		;9c32   ; hacia donde mira Jackie: 1 derecha, FF izquierda
	ld a,(093bdh)		;9c35   ; cuantos turnos van
	inc a			;9c38
	bit 3,a		;9c39   ; en el ultimo de los ocho...
	jr nz,en_vilo_sigue		;9c3b   ; todavia no
	ld a,(093dfh)		;9c3d   ; hacia donde mira el enemigo
	ld (093bbh),a		;9c40   ; hacia donde mira Jackie: 1 derecha, FF izquierda
	ld b,0e2h		;9c43   ; ...quita 30
	call le_duele		;9c45
	jp lanza		;9c48   ; y ademas le lanza: otros 20
en_vilo_sigue:
	ld a,00fh		;9c4b   ; Jackie, arqueado
	call pinta_jackie		;9c4d   ; la figura 0F
	ld a,02ch		;9c50   ; los brazos arriba
	call pinta_enemigo		;9c52   ; la figura 2C
	jp turno		;9c55
vaiven:
	bit 4,a		;9c58   ; ocho turnos hacia atras
	ld a,000h		;9c5a
	jp z,enemigo_anda		;9c5c   ; hacia atras
	ld a,0ffh		;9c5f   ; y ocho hacia delante
	jp enemigo_anda		;9c61   ; hacia delante

; ----------------------------------------------------------------------
; ----- El tercero: la espada. Se dibuja en casillas, y la hoja es un sprite -----
; ----------------------------------------------------------------------
enemigo3:
	call fondo_si_enemigo3		;9c64   ; lo primero, el fondo que tapaba
	ld b,000h		;9c67
	ld a,(093e0h)		;9c69   ; la energia del enemigo
	cp 03ch		;9c6c   ; con menos de 60, huye
	jr c,enemigo3_huye		;9c6e   ; y no pelea hasta recuperarse
	ld a,(093cbh)		;9c70   ; acaba de tirar una estocada
	cp 01fh		;9c73
	jp z,enemigo3_mueve		;9c75   ; ahora se recoge
	cp 03ah		;9c78   ; estaba con la espada en alto?
	jp nz,enemigo3_distancia		;9c7a   ; no
	inc a			;9c7d   ; baja la espada: figura 3B
	call pinta_enemigo		;9c7e   ; la figura 3B
	call suena_espada		;9c81
	call enemigo_encara		;9c84   ; si mira hacia Jackie
	jp z,turno		;9c87   ; no: tajo al aire
	ld a,(093e2h)		;9c8a   ; lo que hay entre los dos, en medias casillas
	cp 002h		;9c8d   ; a dos medias casillas...
	jr z,L_9C96		;9c8f   ; a tiro
	cp 003h		;9c91   ; ...o a tres
	jp nz,turno		;9c93   ; no llega
L_9C96:
	ld a,(093b8h)		;9c96   ; y Jackie en el suelo
	cp 068h		;9c99
	jp nz,turno		;9c9b   ; esta saltando
	ld a,(093c0h)		;9c9e   ; y ni tumbado ni arqueado
	cp 00ch		;9ca1
	jr c,L_9CAA		;9ca3
	cp 010h		;9ca5
	jp c,turno		;9ca7   ; le pasa por encima
L_9CAA:
	call suena_golpe		;9caa   ; le da
	jp L_9DB8		;9cad   ; quita 40
enemigo3_cerca:		; A dos o tres
	ld a,002h		;9cb0   ; una de cada dos veces
	call azar_a		;9cb2
	jr z,enemigo3_pegado		;9cb5   ; no: como si estuviera pegado
	call enemigo_encara		;9cb7   ; si le tiene delante
	jr z,enemigo3_pegado		;9cba   ; no
	ld a,(093b8h)		;9cbc   ; la Y de Jackie; 0x68 es el suelo
	cp 068h		;9cbf
	jr nz,enemigo3_pegado		;9cc1   ; esta en el aire
	ld a,(093c0h)		;9cc3   ; la figura de Jackie, sin contar el lado
	cp 00ch		;9cc6
	jr c,L_9CCE		;9cc8
	cp 010h		;9cca
	jr c,enemigo3_pegado		;9ccc   ; agachado: no se molesta
L_9CCE:
	ld a,03ah		;9cce   ; levanta la espada: caera en el turno siguiente
	call pinta_enemigo		;9cd0   ; el aviso
	jp turno		;9cd3
enemigo3_huye:
	call enemigo_encara		;9cd6
	ld a,(093dfh)		;9cd9   ; hacia donde mira el enemigo
	jr nz,L_9CE4		;9cdc   ; le tiene delante
	call contrario		;9cde   ; si no, se vuelve
	ld (093dfh),a		;9ce1   ; hacia donde mira el enemigo
L_9CE4:
	call contrario		;9ce4   ; y anda hacia atras
	ld b,a			;9ce7
	call mueve_enemigo		;9ce8   ; si no se sale
	ld a,(093bdh)		;9ceb   ; figuras 22 y 23, la espada en alto
	bit 0,a		;9cee
	ld b,022h		;9cf0
	jr z,L_9CF5		;9cf2   ; una y otra
	inc b			;9cf4
L_9CF5:
	ld a,b			;9cf5
	ld (093cbh),a		;9cf6   ; la figura del enemigo, sin contar el lado
	call sprite_nada		;9cf9   ; la hoja no se ve: va en la figura
	call pinta_enemigo3		;9cfc   ; guarda el fondo y la pinta
	jp turno		;9cff
enemigo3_distancia:
	ld a,(093b8h)		;9d02   ; la Y de Jackie; 0x68 es el suelo
	cp 068h		;9d05   ; si Jackie esta en el aire, cuenta una mas
	ld a,(093e2h)		;9d07   ; lo que hay entre los dos, en medias casillas
	jr z,L_9D0D		;9d0a
	inc a			;9d0c
L_9D0D:
	cp 00eh		;9d0d   ; a catorce o mas
	jp nc,enemigo3_lejos		;9d0f   ; lejos
	cp 00ah		;9d12   ; de diez a trece: a tiro de estocada
	jr nc,estocada_o_no		;9d14   ; a tiro de estocada
	cp 002h		;9d16
	jr c,enemigo3_pegado		;9d18   ; pegados
	cp 004h		;9d1a
	jr c,enemigo3_cerca		;9d1c   ; a dos o tres, el tajo
	jr z,enemigo3_pegado		;9d1e   ; a cuatro
	call enemigo_encara		;9d20   ; de cinco a nueve
	jr z,enemigo3_se_vuelve		;9d23   ; le da la espalda: se vuelve
	ld a,(093bdh)		;9d25   ; cuantos turnos van
	bit 4,a		;9d28   ; 16 turnos se acerca y 16 se aparta
	jp z,enemigo3_recula		;9d2a   ; se aparta
	jr enemigo3_avanza		;9d2d   ; se acerca
enemigo3_pegado:
	ld a,(093dch)		;9d2f   ; la X del enemigo, en medias casillas
	cp 035h		;9d32   ; contra la pared de la derecha...
	ld b,0ffh		;9d34   ; ...se vuelve a la izquierda
	jr nc,L_9D3E		;9d36   ; si
	cp 004h		;9d38   ; contra la de la izquierda...
	ld b,001h		;9d3a   ; ...a la derecha
	jr nc,L_9D49		;9d3c
L_9D3E:
	ld a,b			;9d3e
	call fondo_si_enemigo3		;9d3f
	ld (093dfh),a		;9d42   ; hacia donde mira el enemigo
	ld b,a			;9d45
	jp enemigo3_mueve		;9d46   ; y anda un paso
L_9D49:
	ld a,(093bdh)		;9d49   ; ocho turnos si y ocho no
	bit 3,a		;9d4c
	jp z,enemigo3_recula		;9d4e   ; se aparta
enemigo3_avanza:
	ld a,(093dfh)		;9d51   ; hacia donde mira el enemigo
	ld b,a			;9d54
	jp enemigo3_mueve		;9d55
enemigo3_lejos:
	call enemigo_encara		;9d58   ; si mira hacia Jackie, se acerca
	jp nz,enemigo3_ronda		;9d5b   ; si no, se vuelve
enemigo3_se_vuelve:
	call fondo_si_enemigo3		;9d5e
	ld a,(093dfh)		;9d61   ; hacia donde mira el enemigo
	call contrario		;9d64
	ld (093dfh),a		;9d67   ; hacia donde mira el enemigo
	ld b,000h		;9d6a   ; sin moverse
	jp enemigo3_mueve		;9d6c
estocada_o_no:
	call enemigo_encara		;9d6f
	jr z,enemigo3_se_vuelve		;9d72   ; si le da la espalda, se vuelve
	ld a,(093b8h)		;9d74   ; la Y de Jackie; 0x68 es el suelo
	cp 068h		;9d77   ; Jackie en el aire: otra cuenta
	jr nz,estocada_arriba		;9d79   ; en el aire
	ld a,(093c0h)		;9d7b   ; la figura de Jackie, sin contar el lado
	cp 00bh		;9d7e   ; agachado o tendido, la espada pasa por encima...
	jp c,L_9D92		;9d80
	cp 011h		;9d83
	jr nc,L_9D92		;9d85   ; ni agachado ni tendido
	ld a,002h		;9d87   ; ...y la mitad de las veces espera
	call azar_a		;9d89
	jp z,turno		;9d8c   ; espera
	jp enemigo3_ronda		;9d8f   ; o se mueve
L_9D92:
	ld a,(093c1h)		;9d92   ; la espada tiene que estar horizontal
	or a			;9d95
	jp nz,L_9D9F		;9d96   ; ya lo esta
	inc a			;9d99   ; si no, este turno la baja
L_9D9A:
	ld b,000h		;9d9a
	jp enemigo3_pinta		;9d9c
L_9D9F:
	ld a,(093deh)		;9d9f   ; casi siempre
	call azar_a		;9da2
	jp z,enemigo3_ronda		;9da5   ; no se decide
	ld a,01fh		;9da8   ; ESTOCADA: a fondo, con la figura 1F
	ld (093cbh),a		;9daa   ; la figura del enemigo, sin contar el lado
	call pinta_enemigo3		;9dad   ; la figura 1F y la hoja 21
	call suena_espada		;9db0
L_9DB3:
	ld b,0d8h		;9db3   ; quita 40...
	call le_duele		;9db5   ; ochenta en total
L_9DB8:
	ld b,0d8h		;9db8   ; ...y otros 40
	call le_duele		;9dba
	call suena_golpe		;9dbd
	ld hl,02710h		;9dc0   ; un rato
	call espera_a		;9dc3
	jp turno		;9dc6   ; al turno siguiente se recoge
estocada_arriba:		; Jackie esta en el aire
	ld a,(093c1h)		;9dc9   ; la espada del tercero: 0 levantada, 1 horizontal
	or a			;9dcc   ; la espada tiene que estar levantada
	jr z,L_9DD2		;9dcd   ; ya lo esta
	xor a			;9dcf   ; si no, la levanta
	jr L_9D9A		;9dd0
L_9DD2:
	ld a,(093deh)		;9dd2   ; la fiereza: la mitad de la escena, mas 1
	call azar_a		;9dd5
	jp z,enemigo3_ronda		;9dd8   ; no se decide
	ld a,01fh		;9ddb   ; la misma figura, con la hoja hacia arriba
	ld (093cbh),a		;9ddd   ; la figura del enemigo, sin contar el lado
	call pinta_enemigo3		;9de0   ; la figura 1F y la hoja 20
	call suena_espada		;9de3
	ld a,(093c0h)		;9de6   ; en plena voltereta...
	cp 014h		;9de9
	jp z,turno		;9deb
	cp 015h		;9dee   ; ...no le da
	jp z,turno		;9df0
	ld a,(093b8h)		;9df3   ; ni si va muy alto
	cp 050h		;9df6
	jp c,turno		;9df8   ; por debajo de 80 en pantalla, por encima de el
	jp L_9DB3		;9dfb   ; ochenta
enemigo3_ronda:
	ld a,(093e2h)		;9dfe   ; lo que hay entre los dos, en medias casillas
	cp 00ah		;9e01   ; lejos
	jr nc,enemigo3_acomete		;9e03
enemigo3_recula:
	ld a,(093dfh)		;9e05   ; hacia donde mira el enemigo
	call contrario		;9e08
	ld b,a			;9e0b
	ld a,(093e2h)		;9e0c   ; lo que hay entre los dos, en medias casillas
	call azar_a		;9e0f   ; cuanto mas cerca...
	jr nz,enemigo3_mueve		;9e12   ; un paso
	ld a,b			;9e14   ; ...mas a menudo da dos pasos en vez de uno
	add a,a			;9e15
	ld b,a			;9e16
	jr enemigo3_mueve		;9e17
enemigo3_acomete:
	ld a,(093e0h)		;9e19   ; cuanta menos energia, mas recula
	call azar_a		;9e1c
	cp 014h		;9e1f
	jr c,enemigo3_recula		;9e21   ; recula
	ld a,(093dfh)		;9e23   ; hacia donde mira el enemigo
	ld b,a			;9e26
enemigo3_mueve:		; B, lo que se mueve
	ld a,(093bdh)		;9e27   ; cuantos turnos van
	bit 3,a		;9e2a   ; la espada, ocho turnos arriba y ocho abajo
	ld a,001h		;9e2c
	jr nz,enemigo3_pinta		;9e2e   ; baja
	xor a			;9e30
enemigo3_pinta:		; A, como lleva la espada
	ld (093c1h),a		;9e31   ; la espada del tercero: 0 levantada, 1 horizontal
	ld a,(093bdh)		;9e34   ; cuantos turnos van
	bit 0,a		;9e37   ; figuras 1B y 1C, una y una
	ld a,01bh		;9e39
	jr z,L_9E3E		;9e3b
	inc a			;9e3d
L_9E3E:
	ld (093cbh),a		;9e3e   ; la figura del enemigo, sin contar el lado
	call pasea_enemigo3		;9e41   ; se mueve
	call pinta_enemigo3		;9e44   ; guarda el fondo y la pinta
	jp turno		;9e47

; ----------------------------------------------------------------------
; ----- El golpe del enemigo, a cobrar -----
; ----------------------------------------------------------------------
cobra_golpe:
	ld a,(093b8h)		;9e4a   ; la Y de Jackie; 0x68 es el suelo
	cp 068h		;9e4d   ; saltando no le da
	jp nz,turno		;9e4f   ; saltando: no hay golpe
	ld a,(093c0h)		;9e52   ; la figura de Jackie, sin contar el lado
	cp 00bh		;9e55   ; de la figura B a la 10 esta agachado...
	jr c,L_9E5E		;9e57
	cp 011h		;9e59
	jp c,turno		;9e5b   ; ...y tampoco
L_9E5E:
	ld a,(093bah)		;9e5e   ; lo que quita el golpe que tira el enemigo en este turno
	or a			;9e61   ; no ha pegado
	jp z,turno		;9e62   ; nada que cobrar
	ld b,a			;9e65
	call cobra_si_llega		;9e66   ; si esta a tiro
	call suena_golpe		;9e69   ; suena aunque no llegue
	jp turno		;9e6c

; ----------------------------------------------------------------------
; ===== PINTAR A JACKIE =====
; ----------------------------------------------------------------------
jackie_fuera:		; Le saca de la pantalla. Cae en pinta_jackie con A = 208: pide la figura 208, que esta fuera de las figuras (0x1200, en la BIOS); no se ve
	ld a,0d0h		;9e6f   ; 208: por debajo, y ademas corta la lista de sprites
	ld (093b8h),a		;9e71   ; la Y de Jackie; 0x68 es el suelo
pinta_jackie:		; Con la figura A; hacia la izquierda, 60 mas alla
	ld b,a			;9e74
	ld a,(093bbh)		;9e75   ; hacia donde mira Jackie: 1 derecha, FF izquierda
	cp 001h		;9e78   ; mira a la derecha?
	ld a,b			;9e7a
	ld (093c0h),a		;9e7b   ; la figura de Jackie, sin contar el lado
	push af			;9e7e
	jr z,L_9E83		;9e7f
	add a,03ch		;9e81   ; las mismas figuras, del reves
L_9E83:
	ld (093c2h),a		;9e83   ; la figura con el lado ya sumado
	push af			;9e86
	ld a,(093b7h)		;9e87   ; la X de Jackie, en medias casillas
	ld b,a			;9e8a
	ld a,(093b8h)		;9e8b   ; la Y de Jackie; 0x68 es el suelo
	ld c,a			;9e8e
	pop af			;9e8f
	call sprite_jackie		;9e90   ; cuatro sprites, en verde
	pop af			;9e93
	cp 012h		;9e94   ; la patada hacia atras...
	jr nz,L_9EA4		;9e96   ; no era esa
	ld a,(093bbh)		;9e98   ; ...le deja mirando al otro lado
	ld (093bch),a		;9e9b   ; el lado contrario al que mira
	call contrario		;9e9e
	ld (093bbh),a		;9ea1   ; hacia donde mira Jackie: 1 derecha, FF izquierda
L_9EA4:
	ld a,(093b9h)		;9ea4   ; y de paso, la barra
	jp barra_energia		;9ea7   ; y vuelve
suma_energia:		; Energia de Jackie + B, sin pasar de 199 ni bajar de 0
	push af			;9eaa
	ld a,(093b9h)		;9eab   ; la energia de Jackie, de 0 a 0xC7
	add a,b			;9eae
	cp 0c7h		;9eaf   ; hasta 199 vale
	jr c,L_9EBC		;9eb1   ; vale
	cp 0d2h		;9eb3   ; de 199 a 209 es que se ha pasado
	jr nc,L_9EBB		;9eb5   ; por debajo de cero
	ld a,0c7h		;9eb7
	jr L_9EBC		;9eb9
L_9EBB:
	xor a			;9ebb   ; y mas, que ha bajado de cero
L_9EBC:
	ld (093b9h),a		;9ebc   ; la energia de Jackie, de 0 a 0xC7
	pop af			;9ebf
	ret			;9ec0
le_duele:		; Lo mismo, y con menos de 40 se cae
	call suma_energia		;9ec1
	ld a,(093b9h)		;9ec4   ; la energia de Jackie, de 0 a 0xC7
	cp 028h		;9ec7
	ret nc			;9ec9   ; sigue en pie
	ld a,001h		;9eca   ; al suelo
	ld (093c5h),a		;9ecc   ; si Jackie esta en el suelo
	ret			;9ecf
mueve_jackie:		; X + B, si no se sale: de 3 a 0x35
	ld a,(093b7h)		;9ed0   ; la X de Jackie, en medias casillas
	add a,b			;9ed3
	cp 003h		;9ed4
	ret c			;9ed6   ; pared de la izquierda
	cp 036h		;9ed7
	ret nc			;9ed9   ; pared de la derecha
	ld (093b7h),a		;9eda   ; la X de Jackie, en medias casillas
	ret			;9edd
mide:		; La distancia entre los dos
	ld a,(093b7h)		;9ede   ; la X de Jackie, en medias casillas
	ld b,a			;9ee1
	ld a,(093dch)		;9ee2   ; la X del enemigo, en medias casillas
	cp b			;9ee5
	jr c,L_9EED		;9ee6
L_9EE8:
	sub b			;9ee8
	ld (093e2h),a		;9ee9   ; siempre positiva
	ret			;9eec
L_9EED:
	ld c,b			;9eed   ; al reves
	ld b,a			;9eee
	ld a,c			;9eef
	jr L_9EE8		;9ef0
encara:		; NZ si Jackie mira hacia el enemigo
	ld a,(093bbh)		;9ef2   ; hacia donde mira Jackie: 1 derecha, FF izquierda
	ld b,a			;9ef5
	ld a,(093dch)		;9ef6   ; la X del enemigo, en medias casillas
	ld c,a			;9ef9
	ld a,(093b7h)		;9efa   ; la X de Jackie, en medias casillas
recorre:		; Va casilla a casilla
	add a,b			;9efd
	cp 040h		;9efe
	jr nc,L_9F09		;9f00   ; se ha salido: no esta por ahi
	cp c			;9f02
	jr nz,recorre		;9f03
	ld a,001h		;9f05   ; esta
	or a			;9f07
	ret			;9f08
L_9F09:
	xor a			;9f09
	ret			;9f0a   ; Z: no le encuentra

; ----------------------------------------------------------------------
; ===== EL GOLPE DE JACKIE, A COBRAR =====
; ----------------------------------------------------------------------
golpe_de_jackie:
	ld a,(093cah)		;9f0b   ; el golpe de Jackie en este turno: 1 punetazo, 2 patada, 3 patada atras, 4 punetazo en el aire, 5 patada en el aire
	or a			;9f0e
	ret z			;9f0f   ; no ha pegado
	ld a,(093b8h)		;9f10   ; la Y de Jackie; 0x68 es el suelo
	cp 068h		;9f13
	ret nz			;9f15   ; solo con los pies a la altura del suelo
	ld a,(093dch)		;9f16   ; guarda la X y el lado
	push af			;9f19
	ld a,(093bbh)		;9f1a   ; hacia donde mira Jackie: 1 derecha, FF izquierda
	push af			;9f1d
	call encara		;9f1e
	jp z,L_9FA5		;9f21   ; no mira hacia el
	ld a,(093c0h)		;9f24   ; los dos punetazos...
	cp 008h		;9f27
	jr z,L_9F2F		;9f29   ; el de un brazo
	cp 00ah		;9f2b
	jr nz,L_9F3E		;9f2d   ; ni el del otro
L_9F2F:
	ld a,(093cbh)		;9f2f   ; ...pasan por encima del que esta agachado
	cp 00bh		;9f32
	jr z,L_9FA5		;9f34   ; el primero, agachado
	cp 024h		;9f36
	jr z,L_9FA5		;9f38   ; el tercero, de rodillas
	cp 031h		;9f3a
	jr z,L_9FA5		;9f3c   ; el segundo, agachado
L_9F3E:
	ld a,(093cbh)		;9f3e   ; y en el suelo no hay golpe que valga, salvo pisarle
	cp 00dh		;9f41
	jr z,L_9FA5		;9f43   ; el primero, tendido
	cp 025h		;9f45
	jr z,L_9FA5		;9f47   ; el tercero, tendido
	cp 032h		;9f49
	jr z,L_9FA5		;9f4b   ; el segundo, tendido
	cp 01bh		;9f4d   ; la espada en guardia...
	jr z,L_9F61		;9f4f
	cp 01ch		;9f51
	jr z,L_9F61		;9f53
	cp 034h		;9f55   ; ...o la patada del segundo
	jr nz,L_9F6C		;9f57   ; le ponen mas lejos o mas cerca
	ld a,(093dfh)		;9f59   ; hacia donde mira el enemigo
	call contrario		;9f5c
	jr L_9F64		;9f5f
L_9F61:
	ld a,(093dfh)		;9f61   ; un paso hacia donde mira
L_9F64:
	ld b,a			;9f64
	ld a,(093dch)		;9f65   ; solo para esta cuenta
	add a,b			;9f68
	ld (093dch),a		;9f69   ; la X del enemigo, en medias casillas
L_9F6C:
	call mide		;9f6c
	cp 003h		;9f6f   ; a menos de tres, nada
	jr c,L_9FA5		;9f71   ; pegados no hay golpe
	cp 005h		;9f73   ; a cinco o mas, tampoco
	jr nc,L_9FA5		;9f75   ; no llega
	ld a,(093cah)		;9f77   ; el golpe de Jackie en este turno: 1 punetazo, 2 patada, 3 patada atras, 4 punetazo en el aire, 5 patada en el aire
	dec a			;9f7a
	ld b,a			;9f7b   ; golpe - 1
	add a,a			;9f7c   ; por tres
	add a,b			;9f7d
	ld b,000h		;9f7e
	ld c,a			;9f80
	ld a,(093e4h)		;9f81   ; que enemigo es: 0, 1 o 2, el piso menos 1
	add a,c			;9f84   ; y el enemigo: que casilla de la tabla
	ld c,a			;9f85
	ld hl,093ebh		;9f86   ; la tabla de lo que quita cada golpe
	add hl,bc			;9f89
	ld b,(hl)			;9f8a
	call hiere_enemigo		;9f8b   ; se lo quita
	call suena_golpe		;9f8e   ; ha dado
	ld bc,00003h		;9f91   ; punetazo: 3 decenas
	ld a,(093cah)		;9f94   ; el golpe de Jackie en este turno: 1 punetazo, 2 patada, 3 patada atras, 4 punetazo en el aire, 5 patada en el aire
	cp 001h		;9f97   ; el normal...
	jr z,L_9FA2		;9f99   ; tres
	cp 004h		;9f9b   ; ...y el del aire
	jr z,L_9FA2		;9f9d
	ld bc,00005h		;9f9f   ; las patadas, 5
L_9FA2:
	call suma_puntos		;9fa2
L_9FA5:
	pop af			;9fa5   ; repone la X y el lado
	ld (093bbh),a		;9fa6   ; hacia donde mira Jackie: 1 derecha, FF izquierda
	pop af			;9fa9
	ld (093dch),a		;9faa   ; la X del enemigo, en medias casillas
	xor a			;9fad   ; gastado
	ld (093cah),a		;9fae   ; el golpe de Jackie en este turno: 1 punetazo, 2 patada, 3 patada atras, 4 punetazo en el aire, 5 patada en el aire
	ret			;9fb1
cobra_si_llega:		; El golpe del enemigo: Jackie, en el suelo, sin agachar y a tres o cuatro
	ld a,(093b8h)		;9fb2   ; la Y de Jackie; 0x68 es el suelo
	cp 068h		;9fb5
	ret nz			;9fb7   ; esta saltando
	ld a,(093c0h)		;9fb8   ; la figura de Jackie, sin contar el lado
	cp 00bh		;9fbb
	jr c,L_9FC2		;9fbd
	cp 011h		;9fbf
	ret c			;9fc1   ; agachado
L_9FC2:
	ld a,(093e2h)		;9fc2   ; lo que hay entre los dos, en medias casillas
	cp 003h		;9fc5
	ret c			;9fc7   ; pegados no hay golpe
	cp 005h		;9fc8
	ret nc			;9fca   ; agachado
	jp le_duele		;9fcb   ; y si se queda con poco, al suelo
enemigo_fuera:
	ld a,0d0h		;9fce
	ld (093ddh),a		;9fd0   ; la Y del enemigo
pinta_enemigo:		; Con la figura A
	ld b,a			;9fd3
	ld a,(093dfh)		;9fd4   ; hacia donde mira el enemigo
	cp 001h		;9fd7   ; mira a la derecha?
	ld a,b			;9fd9
	ld (093cbh),a		;9fda   ; la figura del enemigo, sin contar el lado
	jr z,L_9FE1		;9fdd
	add a,03ch		;9fdf   ; la del reves
L_9FE1:
	push af			;9fe1
	ld a,(093dch)		;9fe2   ; la X del enemigo, en medias casillas
	ld b,a			;9fe5
	ld a,(093ddh)		;9fe6   ; la Y del enemigo
	ld c,a			;9fe9
	pop af			;9fea
	ld h,000h		;9feb
	ld l,a			;9fed
	ld a,(093b4h)		;9fee   ; el piso: 0 la calle, 1 a 3 las peleas (FLOOR)
	cp 001h		;9ff1   ; en el piso 1...
	ld a,004h		;9ff3   ; ...azul
	jp z,sprite_enemigo		;9ff5   ; lo pinta
	ld a,00fh		;9ff8   ; en los otros, blanco
	jp sprite_enemigo		;9ffa
hiere_enemigo:		; Energia del enemigo + B, entre 0 y su tope
	push af			;9ffd
	push bc			;9ffe
	ld a,(093e1h)		;9fff   ; la energia con que empieza, y su tope
	ld c,a			;a002
	ld a,(093e0h)		;a003   ; la energia del enemigo
	add a,b			;a006
	cp 0d2h		;a007
	jr nc,L_A017		;a009   ; ha bajado de cero
	cp c			;a00b
	jr c,L_A018		;a00c   ; cabe
	cp 0d2h		;a00e
	jr nc,L_A017		;a010
	ld a,(093e1h)		;a012   ; su tope
	jr L_A018		;a015
L_A017:
	xor a			;a017
L_A018:
	ld (093e0h),a		;a018   ; la energia del enemigo
	pop bc			;a01b
	pop af			;a01c
	ret			;a01d
mueve_enemigo:		; X + B, si no se sale: de 3 a 0x35
	ld a,(093dch)		;a01e   ; la X del enemigo, en medias casillas
	add a,b			;a021
	cp 003h		;a022
	ret c			;a024   ; pared
	cp 036h		;a025
	ret nc			;a027   ; pared
	ld (093dch),a		;a028   ; la X del enemigo, en medias casillas
	ret			;a02b
por_tipo:		; A = la casilla de la tabla HL que toca a este enemigo
	push bc			;a02c
	ld a,(093e4h)		;a02d   ; que enemigo es: 0, 1 o 2, el piso menos 1
	ld b,000h		;a030
	ld c,a			;a032
	add hl,bc			;a033
	ld a,(hl)			;a034
	pop bc			;a035
	ret			;a036
enemigo_encara:		; NZ si el enemigo mira hacia Jackie
	push bc			;a037
	ld a,(093dfh)		;a038   ; hacia donde mira el enemigo
	ld b,a			;a03b
	ld a,(093b7h)		;a03c   ; la X de Jackie, en medias casillas
	ld c,a			;a03f
	ld a,(093dch)		;a040   ; la X del enemigo, en medias casillas
L_A043:
	add a,b			;a043   ; casilla a casilla
	cp 040h		;a044   ; fuera
	jr nc,L_A050		;a046   ; hasta el borde de la pantalla
	cp c			;a048
	jr nz,L_A043		;a049   ; sigue mirando
	ld a,001h		;a04b   ; esta
	pop bc			;a04d
	or a			;a04e
	ret			;a04f
L_A050:
	pop bc			;a050
	xor a			;a051
	ret			;a052
pinta_enemigo3:		; Guarda el fondo y le dibuja en casillas; aparte, la hoja de la espada
	ld a,(093dch)		;a053   ; la X del enemigo, en medias casillas
	ld b,a			;a056
	ld c,068h		;a057
	push bc			;a059
	ld c,00dh		;a05a   ; la fila 13
	call guarda_fondo		;a05c   ; lo que va a tapar
	ld a,(093cbh)		;a05f   ; la figura del enemigo, sin contar el lado
	push af			;a062
	push af			;a063
	ld d,a			;a064
	ld a,(093dfh)		;a065   ; hacia donde mira el enemigo
	cp 001h		;a068   ; mira a la derecha?
	ld a,d			;a06a
	jr z,L_A06F		;a06b
	add a,03ch		;a06d   ; la del reves
L_A06F:
	ld h,000h		;a06f
	ld l,a			;a071
	ld c,01ah		;a072   ; 26 medias casillas de alto
	call figura_blanca		;a074   ; blanco
	pop af			;a077
	cp 022h		;a078   ; las que llevan la espada en la figura
	jr nc,L_A09E		;a07a   ; las figuras 22 en adelante no llevan hoja
	ld a,(093dfh)		;a07c   ; cuatro casillas delante...
	add a,a			;a07f
	add a,a			;a080
	add a,a			;a081
	add a,b			;a082
	ld (093dch),a		;a083   ; la X del enemigo, en medias casillas
	ld a,(093cbh)		;a086   ; en la estocada...
	cp 01fh		;a089
	ld d,01dh		;a08b
	jr c,L_A091		;a08d
	ld d,020h		;a08f   ; ...la hoja mas larga: 20 y 21
L_A091:
	ld a,(093c1h)		;a091   ; la espada del tercero: 0 levantada, 1 horizontal
	add a,d			;a094   ; levantada u horizontal
	ex af,af'			;a095
	ld a,(093ddh)		;a096   ; la Y del enemigo
	ld c,a			;a099
	ex af,af'			;a09a
	call pinta_enemigo		;a09b   ; el sprite
L_A09E:
	pop af			;a09e
	ld (093cbh),a		;a09f   ; la figura del enemigo, sin contar el lado
	pop bc			;a0a2
	ld a,b			;a0a3
	ld (093dch),a		;a0a4   ; la X del enemigo, en medias casillas
	ret			;a0a7
fondo_si_enemigo3:		; Repone el fondo, solo en el piso 3
	push af			;a0a8
	ld a,(093b4h)		;a0a9   ; el piso: 0 la calle, 1 a 3 las peleas (FLOOR)
	cp 003h		;a0ac
	jr nz,L_A0BD		;a0ae   ; en los otros no hay nada que reponer
	ld a,(093dch)		;a0b0   ; la X del enemigo, en medias casillas
	ld b,a			;a0b3
	ld c,00dh		;a0b4
	push bc			;a0b6
	call repone_fondo		;a0b7   ; cuatro filas de cinco casillas
	pop bc			;a0ba
	ld c,068h		;a0bb
L_A0BD:
	pop af			;a0bd
	ret			;a0be
pasea_enemigo3:		; X + B
	ld a,b			;a0bf
	or a			;a0c0
	ret z			;a0c1
	cp 001h		;a0c2   ; un paso a la derecha llega hasta la 0x2D
	jr z,L_A0D9		;a0c4
	ld a,(093dch)		;a0c6   ; los demas, de 10 a 0x35
	add a,b			;a0c9
	cp 00ah		;a0ca
	ret c			;a0cc   ; pared
	cp 036h		;a0cd
	ret nc			;a0cf   ; pared
L_A0D0:
	ld a,b			;a0d0
	call fondo_si_enemigo3		;a0d1   ; borra donde estaba
	add a,b			;a0d4
	ld (093dch),a		;a0d5   ; la X del enemigo, en medias casillas
	ret			;a0d8
L_A0D9:
	ld a,(093dch)		;a0d9   ; la X del enemigo, en medias casillas
	add a,b			;a0dc
	cp 003h		;a0dd
	ret c			;a0df   ; pared
	cp 02eh		;a0e0
	ret nc			;a0e2   ; pared
	jr L_A0D0		;a0e3

; ----------------------------------------------------------------------
; ===== SONIDO DEL VUELO Y BARRA DE ENERGIA =====
; ----------------------------------------------------------------------
suena_vuelo:		; A, el paso; 0 lo calla
	or a			;a0e5
	jr nz,suena_paso		;a0e6   ; suena
	ld a,008h		;a0e8   ; volumen 0
	ld e,000h		;a0ea
	jp 00093h		;a0ec   ; BIOS WRTPSG - Writes data to PSG-register | y vuelve
suena_paso:
	push hl			;a0ef
	ld h,000h		;a0f0
	ld l,a			;a0f2
	ld bc,00032h		;a0f3   ; 50 x paso
	call multiplica		;a0f6   ; un paso, 50
	inc h			;a0f9   ; mas 256
	ex de,hl			;a0fa
	ld hl,0a16ch		;a0fb   ; a la propia tabla del efecto
	ld (hl),e			;a0fe
	inc hl			;a0ff
	ld (hl),d			;a100
	dec hl			;a101
	call efecto		;a102   ; y suena
	pop hl			;a105
	ret			;a106
barra_energia:		; El recuadro de abajo a la izquierda: 40 rayas de alto, una por cada 5
	ld hl,01318h		;a107   ; cinco casillas de alto, desde la fila 19
L_A10A:
	push hl			;a10a
	xor a			;a10b
	ld bc,00020h		;a10c
	call 00056h		;a10f   ; BIOS FILVRM - Fills VRAM with value | se vacia
	pop hl			;a112
	inc h			;a113
	ld a,h			;a114
	cp 018h		;a115
	jr nz,L_A10A		;a117   ; cinco filas
	ld a,(093b9h)		;a119   ; cero: vacia
	or a			;a11c
	ret z			;a11d   ; y se queda vacia
	ld h,000h		;a11e
	ld l,a			;a120
	ld de,00005h		;a121   ; entre 5
	call divide		;a124   ; rayas, de 0 a 39
	ld h,b			;a127
	ld l,c			;a128
	ld de,00008h		;a129   ; y entre 8: filas llenas y resto
	call divide		;a12c
	ld a,l			;a12f
	ld d,c			;a130   ; las filas llenas
	ld e,000h		;a131
	ld hl,01718h		;a133   ; se llena desde abajo, la fila 23
	or a			;a136
	sbc hl,de		;a137
	or a			;a139
	jr z,L_A158		;a13a   ; justa
	ld b,000h		;a13c
	ld c,a			;a13e
	push bc			;a13f
	ld a,008h		;a140   ; la fila de encima, a medias
	sub c			;a142
	ld c,a			;a143
	add hl,bc			;a144
	pop bc			;a145
	ld de,00008h		;a146   ; cuatro casillas de ancho
L_A149:
	push hl			;a149
	push bc			;a14a
	ld a,0ffh		;a14b
	call 00056h		;a14d   ; BIOS FILVRM - Fills VRAM with value | de esa raya para abajo
	pop bc			;a150
	pop hl			;a151
	add hl,de			;a152
	ld a,l			;a153
	cp 038h		;a154
	jr c,L_A149		;a156   ; las cuatro
L_A158:
	inc h			;a158   ; y las de abajo
	ld l,018h		;a159
L_A15B:
	ld a,h			;a15b
	cp 018h		;a15c
	ret z			;a15e   ; hasta el final
	push hl			;a15f
	ld bc,00020h		;a160
	ld a,0ffh		;a163   ; llenas
	call 00056h		;a165   ; BIOS FILVRM - Fills VRAM with value | llena entera
	pop hl			;a168
	inc h			;a169
	jr L_A15B		;a16a

; ----------------------------------------------------------------------
; DATOS vuelo: El efecto del vuelo: el tono lo cambia el programa
;   0xa16c..0xa174  (8 bytes)
DATA_vuelo:
	defb 02ch,002h,000h,0b8h,00ch,000h,000h,000h	; a16c  ,.......

; ======================================================================
; CODIGO 0xa174..0xa17b  (7 bytes)
; ======================================================================


musica_al_principio:		; La proxima interrupcion empezara la partitura desde el primer compas
	ld hl,0a804h		;a174
	ld (0a858h),hl		;a177   ; por donde sigue la musica en la proxima interrupcion
	ret			;a17a

; ----------------------------------------------------------------------
; DATOS ceros_a17b: Cinco ceros
;   0xa17b..0xa180  (5 bytes)
DATA_ceros_a17b:
	defb 000h,000h,000h,000h,000h	; a17b

; ======================================================================
; CODIGO 0xa180..0xa183  (3 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA CALLE: LLEGAR SIN QUE LE ATROPELLEN =====
; ----------------------------------------------------------------------
calle:
	jp teclas_calle		;a180

; ----------------------------------------------------------------------
; DATOS textos_calle: SCORE / HI-SCORE, SPARTAN X, LEVEL, DISTANCE, KM y
;   JACKIE
;   0xa183..0xa1d9  (86 bytes)
DATA_textos_calle:
	defb 090h,000h,000h	; a183
	defb 020h,053h,043h,04fh,052h,045h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,048h,049h,02dh,053h,043h,04fh,052h,045h,020h,020h,020h,020h,020h,020h,020h,020h	; a186   SCORE          HI-SCORE        
	defb 0c2h	; a1a6
	defb 0f7h,003h,003h	; a1a7
	defb 053h,050h,041h,052h,054h,041h,04eh,020h,058h	; a1aa  SPARTAN X
	defb 0c2h	; a1b3
	defb 0f7h,004h,006h	; a1b4
	defb 04ch,045h,056h,045h,04ch	; a1b7
	defb 0c2h	; a1bc
	defb 017h,003h,009h	; a1bd
	defb 044h,049h,053h,054h,041h,04eh,043h,045h	; a1c0  DISTANCE
	defb 0c2h	; a1c8
	defb 017h,00dh,00bh	; a1c9
	defb 04bh,04dh	; a1cc
	defb 0c2h	; a1ce
	defb 0f7h,02dh,003h	; a1cf
	defb 04ah,041h,043h,04bh,049h,045h	; a1d2
	defb 0b5h	; a1d8

; ----------------------------------------------------------------------
; DATOS textos_teclas_calle: SPARTAN X (la X, con las letras bc encima de de)
;   entre hombrecitos, y ### KEY FUNCTION ###: SPACE=JUMP, LEFT, RIGHT
;   0xa1d9..0xa230  (87 bytes)
DATA_textos_teclas_calle:
	defb 080h,026h,003h	; a1d9
	defb 062h,063h	; a1dc
	defb 0c2h	; a1de
	defb 080h,00ah,005h	; a1df
	defb 066h,067h,068h,069h,020h,020h,053h,050h,041h,052h,054h,041h,04eh,020h,064h,065h,020h,020h,069h,068h,067h,066h	; a1e2  fghi  SPARTAN de  ihgf
	defb 0c2h	; a1f8
	defb 0d0h,00ch,00ah	; a1f9
	defb 023h,023h,023h,020h,04bh,045h,059h,020h,046h,055h,04eh,043h,054h,049h,04fh,04eh,020h,023h,023h,023h	; a1fc  ### KEY FUNCTION ###
	defb 0c2h	; a210
	defb 0b0h,016h,014h	; a211
	defb 053h,050h,041h,043h,045h,03dh,04ah,055h,04dh,050h	; a214  SPACE=JUMP
	defb 0c2h	; a21e
	defb 0b0h,014h,023h	; a21f
	defb 04ch,045h,046h,054h,020h,020h,020h,020h,052h,049h,047h,048h,054h	; a222  LEFT    RIGHT
	defb 0b5h	; a22f

; ----------------------------------------------------------------------
; DATOS textos_teclas_pelea: La pantalla de los golpes de la pelea; sigue con
;   el letrero de detras
;   0xa230..0xa2f0  (192 bytes)
DATA_textos_teclas_pelea:
	defb 0d0h,00ch,002h	; a230
	defb 02ah,02ah,02ah,020h,04bh,045h,059h,020h,046h,055h,04eh,043h,054h,049h,04fh,04eh,020h,02ah,02ah,02ah	; a233  *** KEY FUNCTION ***
	defb 0c2h	; a247
	defb 0b0h,003h,007h	; a248
	defb 055h,026h,04ch,020h,020h,020h,055h,050h,020h,020h,020h,020h,055h,026h,052h	; a24b  U&L   UP    U&R
	defb 0c2h	; a25a
	defb 0b0h,003h,013h	; a25b
	defb 04ch,045h,046h,054h,020h,020h,020h,020h,020h,020h,020h,020h,052h,049h,047h,048h,054h	; a25e  LEFT        RIGHT
	defb 0c2h	; a26f
	defb 0b0h,003h,01fh	; a270
	defb 044h,026h,04ch,020h,020h,020h,044h,04fh,057h,04eh,020h,020h,044h,026h,052h,020h,020h,020h,053h,050h,041h,043h,045h	; a273  D&L   DOWN  D&R   SPACE
	defb 0c2h	; a28a
	defb 070h,029h,008h	; a28b
	defb 050h,055h,04eh,043h,048h,020h,048h,049h,054h	; a28e  PUNCH HIT
	defb 0c2h	; a297
	defb 0b0h,02bh,00ah	; a298
	defb 033h,030h,020h,050h,054h,053h,02eh	; a29b
	defb 0c2h	; a2a2
	defb 080h,029h,00dh	; a2a3
	defb 04bh,049h,043h,04bh,020h,020h,048h,049h,054h	; a2a6  KICK  HIT
	defb 0c2h	; a2af
	defb 0b0h,02bh,00fh	; a2b0
	defb 035h,030h,020h,050h,054h,053h,02eh	; a2b3
	defb 0c2h	; a2ba
	defb 0b0h,027h,013h	; a2bb
	defb 055h,02bh,055h,026h,04ch,02ch,055h,026h,052h	; a2be  U+U&L,U&R
	defb 0c2h	; a2c7
	defb 070h,029h,015h	; a2c8
	defb 04ah,055h,04dh,050h,020h,050h,055h,04eh,043h,048h	; a2cb  JUMP PUNCH
	defb 0c2h	; a2d5
	defb 0b0h,027h,018h	; a2d6
	defb 055h,02bh,044h,026h,04ch,02ch,044h,026h,052h	; a2d9  U+D&L,D&R
	defb 0c2h	; a2e2
	defb 080h,029h,01ah	; a2e3
	defb 04ah,055h,04dh,050h,020h,04bh,049h,043h,04bh	; a2e6  JUMP KICK
	defb 0c2h	; a2ef

; ----------------------------------------------------------------------
; DATOS texto_hit_space: HIT SPACE TO START
;   0xa2f0..0xa306  (22 bytes)
DATA_texto_hit_space:
	defb 0f0h,00dh,02eh	; a2f0
	defb 048h,049h,054h,020h,053h,050h,041h,043h,045h,020h,054h,04fh,020h,053h,054h,041h,052h,054h	; a2f3  HIT SPACE TO START
	defb 0b5h	; a305

; ----------------------------------------------------------------------
; DATOS texto_complete: COMPLETE.
;   0xa306..0xa313  (13 bytes)
DATA_texto_complete:
	defb 070h,017h,01ch	; a306
	defb 043h,04fh,04dh,050h,04ch,045h,054h,045h,02eh	; a309  COMPLETE.
	defb 0b5h	; a312

; ======================================================================
; CODIGO 0xa313..0xa360  (77 bytes)
; ======================================================================


letreros_calle:
	ld hl,00083h		;a313   ; el rotulo de PONYCA
	ld bc,03404h		;a316   ; abajo a la derecha
	ld a,087h		;a319   ; rojo sobre azul claro
	call figura		;a31b   ; el rotulo
	ld de,0a183h		;a31e   ; los letreros
	call letrero		;a321   ; todos seguidos
cifras_calle:		; Puntos, record, nivel, vidas y kilometros
	ld bc,00e00h		;a324   ; los puntos
	ld hl,(093b1h)		;a327   ; los puntos, en decenas
	ld a,0f0h		;a32a
	call numero_5		;a32c
	ld bc,03200h		;a32f   ; el record
	ld hl,(093afh)		;a332   ; el record, en decenas
	call numero_5		;a335
	ld a,(093b3h)		;a338   ; el nivel
	ld bc,01006h		;a33b
	ld h,000h		;a33e
	ld l,a			;a340
	ld a,0f7h		;a341
	call numero_2		;a343   ; dos cifras
	ld bc,03a03h		;a346
	ld a,(093b6h)		;a349   ; las vidas
	ld h,000h		;a34c
	ld l,a			;a34e
	ld a,0f7h		;a34f
	call numero_2		;a351
	ld bc,0080bh		;a354   ; y lo que falta
	ld a,(0a360h)		;a357   ; lo que falta para llegar (DISTANCE)
	ld l,a			;a35a   ; un byte: hasta 255
	ld a,017h		;a35b
	jp numero_2		;a35d

; ----------------------------------------------------------------------
; DATOS km: Lo que falta para llegar (DISTANCE)
;   0xa360..0xa361  (1 bytes)
DATA_km:
	defb 0ffh	; a360

; ----------------------------------------------------------------------
; DATOS pasos: Los pasos de la calle
;   0xa361..0xa362  (1 bytes)
DATA_pasos:
	defb 0c0h	; a361

; ----------------------------------------------------------------------
; DATOS pasos_medios: La mitad de los pasos: se cuenta y nadie lo lee
;   0xa362..0xa363  (1 bytes)
DATA_pasos_medios:
	defb 060h	; a362

; ----------------------------------------------------------------------
; DATOS arbol_dir: El hueco del arbol que se mira
;   0xa363..0xa365  (2 bytes)
DATA_arbol_dir:
	defb 087h,0a3h	; a363

; ----------------------------------------------------------------------
; DATOS indice: El arbol, o la moto, que se mira
;   0xa365..0xa366  (1 bytes)
DATA_indice:
	defb 004h	; a365

; ----------------------------------------------------------------------
; DATOS barra_puesta: Para que el disparo no se repita sin soltarlo
;   0xa366..0xa367  (1 bytes)
DATA_barra_puesta:
	defb 000h	; a366

; ----------------------------------------------------------------------
; DATOS pausa_motos: Turnos hasta que pueda salir otra moto
;   0xa367..0xa368  (1 bytes)
DATA_pausa_motos:
	defb 000h	; a367

; ----------------------------------------------------------------------
; DATOS motos_fase: Las seis motos que caben, de 0 (libre) a 16; solo se usan
;   cinco
;   0xa368..0xa36e  (6 bytes)
DATA_motos_fase:
	defb 000h,000h,000h,000h,000h,000h	; a368

; ----------------------------------------------------------------------
; DATOS motos_x: La X de cada una
;   0xa36e..0xa374  (6 bytes)
DATA_motos_x:
	defb 02eh,057h,0c1h,066h,055h,000h	; a36e

; ----------------------------------------------------------------------
; DATOS motos_abre: Lo que se abre cada una hacia un lado al acercarse
;   0xa374..0xa37a  (6 bytes)
DATA_motos_abre:
	defb 005h,002h,006h,001h,002h,000h	; a374

; ----------------------------------------------------------------------
; DATOS motos_lado: Hacia que lado: 0 izquierda, 1 derecha
;   0xa37a..0xa380  (6 bytes)
DATA_motos_lado:
	defb 000h,000h,001h,000h,000h,000h	; a37a

; ----------------------------------------------------------------------
; DATOS arboles: Ocho huecos, en dos filas de cuatro: 0 vacio, 1 a 4 un arbol
;   de la izquierda cada vez mas cerca, 5 a 8 uno de la derecha
;   0xa380..0xa388  (8 bytes)
DATA_arboles:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a380  ........

; ----------------------------------------------------------------------
; DATOS motos_y: La Y de cada una de las dieciseis fases de una moto
;   0xa388..0xa398  (16 bytes)
DATA_motos_y:
	defb 020h,021h,024h,027h,02ah,02eh,033h,039h,040h,048h,051h,05eh,06ch,087h,091h,0a7h	; a388   !$'*.39@HQ^l...

; ----------------------------------------------------------------------
; DATOS salto_calle: La Y de Jackie en los cuatro pasos del salto
;   0xa398..0xa39c  (4 bytes)
DATA_salto_calle:
	defb 080h,068h,060h,06ch	; a398

; ----------------------------------------------------------------------
; DATOS resto_a39c: El 0x80 que cerraria el salto: nadie lo lee, porque el
;   paso 5 lo acaba
;   0xa39c..0xa39d  (1 bytes)
DATA_resto_a39c:
	defb 080h	; a39c

; ----------------------------------------------------------------------
; DATOS arboles_dibujo: Los ocho pasos de los arboles: byte bajo del dibujo
;   (0xEE00 y pico), columna y fila
;   0xa39d..0xa3b5  (24 bytes)
DATA_arboles_dibujo:
	defb 000h,00eh,007h	; a39d
	defb 00ah,00dh,007h	; a3a0
	defb 01ch,00ah,008h	; a3a3
	defb 04eh,005h,009h	; a3a6
	defb 000h,011h,007h	; a3a9
	defb 00ah,012h,007h	; a3ac
	defb 01ch,014h,008h	; a3af
	defb 04eh,017h,009h	; a3b2

; ----------------------------------------------------------------------
; DATOS posturas_derecha: Las ocho figuras de la pantalla de los golpes,
;   mirando a la derecha: figura, x + 9 e y - 1
;   0xa3b5..0xa3cd  (24 bytes)
DATA_posturas_derecha:
	defb 008h,025h,009h	; a3b5
	defb 005h,019h,009h	; a3b8
	defb 014h,00dh,009h	; a3bb
	defb 012h,00dh,021h	; a3be
	defb 00bh,019h,021h	; a3c1
	defb 01ah,025h,021h	; a3c4
	defb 010h,031h,021h	; a3c7
	defb 000h,019h,015h	; a3ca

; ----------------------------------------------------------------------
; DATOS posturas_izquierda: Las mismas, mirando a la izquierda
;   0xa3cd..0xa3e5  (24 bytes)
DATA_posturas_izquierda:
	defb 050h,025h,009h	; a3cd
	defb 041h,019h,009h	; a3d0
	defb 044h,00dh,009h	; a3d3
	defb 056h,00dh,021h	; a3d6
	defb 047h,019h,021h	; a3d9
	defb 04eh,025h,021h	; a3dc
	defb 04ch,031h,021h	; a3df
	defb 03ch,019h,015h	; a3e2

; ----------------------------------------------------------------------
; DATOS motor: El sonido de la moto que se acerca: el programa cambia el tono
;   y el volumen
;   0xa3e5..0xa3ed  (8 bytes)
DATA_motor:
	defb 000h,00ch,000h,0b6h,000h,000h,000h,000h	; a3e5  ........

; ======================================================================
; CODIGO 0xa3ed..0xa7fe  (1041 bytes)
; ======================================================================


ruido_canal_c:		; Un ruido por el canal C: el ruido D, durante HL vueltas
	push af			;a3ed
	ld a,004h		;a3ee   ; registro 4: tono, byte bajo
	call 00093h		;a3f0   ; BIOS WRTPSG - Writes data to PSG-register | siempre 4
	inc a			;a3f3   ; registro 5: el alto
	ld e,d			;a3f4
	call 00093h		;a3f5   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;a3f8   ; registro 6: el ruido
	ld e,0a9h		;a3f9   ; A9: solo quedan los cinco bits bajos
	call 00093h		;a3fb   ; BIOS WRTPSG - Writes data to PSG-register | pasa de 31: el PSG se queda con 9
	ld a,00ah		;a3fe   ; registro 10: a todo volumen
	ld e,00fh		;a400
	call 00093h		;a402   ; BIOS WRTPSG - Writes data to PSG-register
	call espera_a		;a405   ; ese rato
	ld e,000h		;a408   ; y calla
	call 00093h		;a40a   ; BIOS WRTPSG - Writes data to PSG-register
	pop af			;a40d
	ret			;a40e
ficha_arbol:		; HL = la ficha de tres bytes numero A
	ld hl,0a39ah		;a40f   ; 0xA39A + 3 x A
	ld b,a			;a412
	add a,a			;a413
	add a,b			;a414
	ld b,000h		;a415
	ld c,a			;a417
	add hl,bc			;a418
	ret			;a419
pinta_arbol:
	push af			;a41a
	call ficha_arbol		;a41b   ; la fila de la tabla
	ld a,0c3h		;a41e   ; C3: verde oscuro sobre el verde claro del campo
	call lee_ficha		;a420
	call dibujo_suelto		;a423   ; y al campo
	pop af			;a426
	ret			;a427
lee_ficha:		; HL = el dibujo; B, la columna; C, la fila
	ld d,0eeh		;a428   ; todos estan entre 0xEE00 y 0xEEFF
	ld e,(hl)			;a42a
	inc hl			;a42b
	ld b,(hl)			;a42c
	inc hl			;a42d
	ld c,(hl)			;a42e
	ex de,hl			;a42f
	ret			;a430
borra_arbol:
	push af			;a431
	call ficha_arbol		;a432
	ld a,033h		;a435   ; 33: verde claro liso, el del campo
	call lee_ficha		;a437
	call tapa_dibujo		;a43a   ; lo borra
	pop af			;a43d
	ret			;a43e
suma_indice:		; HL + el numero de la moto
	ld a,(0a365h)		;a43f   ; el arbol, o la moto, que se mira
	ld b,000h		;a442
	ld c,a			;a444
	add hl,bc			;a445
	ret			;a446
pinta_moto:
	ld a,(0a365h)		;a447   ; el arbol, o la moto, que se mira
	ld d,000h		;a44a
	ld e,a			;a44c
	ld hl,0a36eh		;a44d   ; su X
	add hl,de			;a450
	ld b,(hl)			;a451
	ld hl,0a368h		;a452   ; su fase, de 1 a 16
	add hl,de			;a455
	ld a,(hl)			;a456
	dec a			;a457
	ld e,a			;a458
	ld hl,0a388h		;a459   ; la Y, segun la fase
	add hl,de			;a45c
	ld c,(hl)			;a45d
	push bc			;a45e
	ld h,000h		;a45f
	ld l,a			;a461
	ld de,00005h		;a462   ; cinco fases por tamano
	call divide		;a465   ; A / 5
	ld a,c			;a468
	ld h,000h		;a469
	add a,072h		;a46b   ; figuras 72 a 75: cuatro tamanos
	ld l,a			;a46d
	pop bc			;a46e
	ld a,(0a365h)		;a46f   ; el arbol, o la moto, que se mira
	inc a			;a472   ; el grupo de sprites, detras del de Jackie
	ld d,000h		;a473
	ld e,a			;a475
	srl a		;a476
	add a,004h		;a478   ; y el color, uno por moto: 4, 5, 5, 6, 6
	jp figura_sprites		;a47a   ; y vuelve

; ----------------------------------------------------------------------
; ----- La pantalla de las teclas de la calle -----
; ----------------------------------------------------------------------
teclas_calle:
	call 00072h		;a47d   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels)
	ld de,0a1d9h		;a480   ; las teclas
	call letrero		;a483
	ld de,0a2f0h		;a486   ; HIT SPACE TO START
	call letrero		;a489
	ld d,000h		;a48c
baila_teclas:		; Jackie corre de espaldas y salta, para ensenar
	inc d			;a48e
	ld a,d			;a48f   ; de 1 a 4 y vuelta a 0
	cp 005h		;a490
	jr nz,L_A496		;a492   ; no
	ld d,000h		;a494
L_A496:
	ld bc,01c5ch		;a496
	push de			;a499   ; guarda la cuenta
	ld a,d			;a49a
	cp 004h		;a49b   ; el paso 4...
	ld a,030h		;a49d   ; ...es el salto, figura 30
	jr z,L_A4A6		;a49f   ; si
	ld a,d			;a4a1
	add a,084h		;a4a2   ; los demas, corriendo: 84 a 87
	ld c,07ch		;a4a4
L_A4A6:
	call sprite_jackie		;a4a6   ; los sprites de Jackie
	call barra		;a4a9   ; la barra (aunque se haya elegido joystick)
	pop de			;a4ac
	jr nz,L_A4B7		;a4ad   ; ya
	ld hl,0c350h		;a4af   ; un rato
	call espera_a		;a4b2
	jr baila_teclas		;a4b5   ; el paso siguiente
L_A4B7:
	call 00069h		;a4b7   ; BIOS CLRSPR - Initialises all sprites | fuera el muneco
	ld de,empieza_calle		;a4ba   ; seguira en 0xA4C0, con la calle ya pintada por el BASIC
	jp deja_y_vuelve		;a4bd   ; al BASIC, a que pinte la calle

; ----------------------------------------------------------------------
; ----- La calle -----
; ----------------------------------------------------------------------
empieza_calle:
	ld hl,0a380h		;a4c0
	ld b,008h		;a4c3   ; los ocho arboles, fuera
	xor a			;a4c5
L_A4C6:
	ld (hl),a			;a4c6
	inc hl			;a4c7
	djnz L_A4C6		;a4c8   ; los ocho huecos
	ld (0a361h),a		;a4ca   ; los pasos de la calle
	ld (0a362h),a		;a4cd   ; la mitad de los pasos: se cuenta y nadie lo lee
	ld a,(093b3h)		;a4d0   ; 5 x nivel...
	ld b,a			;a4d3
	add a,a			;a4d4
	add a,a			;a4d5
	add a,b			;a4d6
	add a,005h		;a4d7   ; ...mas 5: 10 en el nivel 1
	ld (0a360h),a		;a4d9   ; lo que falta para llegar (DISTANCE)
sigue_calle:		; Tambien al perder una vida: los kilometros no se pierden
	ld a,01ch		;a4dc   ; Jackie, en el centro
	ld (093b7h),a		;a4de   ; la X de Jackie, en medias casillas
	call 00090h		;a4e1   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement
	call 00069h		;a4e4   ; BIOS CLRSPR - Initialises all sprites
	ld hl,0a368h		;a4e7
	ld b,00ch		;a4ea   ; las seis motos y sus X, a cero
	xor a			;a4ec
L_A4ED:
	ld (hl),a			;a4ed
	inc hl			;a4ee
	djnz L_A4ED		;a4ef   ; las doce
	ld (093c3h),a		;a4f1   ; en el suelo
	call letreros_calle		;a4f4
	ld de,090e1h		;a4f7   ; la melodia de empezar
	call toca_melodia		;a4fa   ; y a correr
paso_calle:
	ld a,(0a361h)		;a4fd   ; los pasos de la calle
	inc a			;a500
	ld (0a361h),a		;a501   ; los pasos de la calle
	bit 0,a		;a504   ; uno si y otro no...
	jr z,L_A50F		;a506   ; par
	ld a,(0a362h)		;a508   ; ...otra cuenta, que nadie mira
	inc a			;a50b
	ld (0a362h),a		;a50c   ; la mitad de los pasos: se cuenta y nadie lo lee
L_A50F:
	ld a,(0a361h)		;a50f   ; los pasos de la calle
	and 03fh		;a512   ; cada 64 pasos...
	or a			;a514
	jp nz,paso_calle_2		;a515   ; el kilometro sigue
	ld a,(0a360h)		;a518   ; lo que falta para llegar (DISTANCE)
	sub 001h		;a51b   ; ...un kilometro menos
	ld (0a360h),a		;a51d   ; lo que falta para llegar (DISTANCE)
	jp nc,paso_calle_2		;a520   ; el de despues de cero acaba la calle
	ld de,0a306h		;a523   ; COMPLETE.
	call letrero		;a526   ; COMPLETE.
	ld de,090a8h		;a529   ; y la melodia corta
	call toca_melodia		;a52c

; ----------------------------------------------------------------------
; ----- La pantalla de los golpes de la pelea -----
; ----------------------------------------------------------------------
	call 00072h		;a52f   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels)
	ld de,0a230h		;a532   ; los letreros
	call letrero		;a535
	ld a,020h		;a538   ; en verde
	ld hl,0003dh		;a53a   ; la figura 3D: andando hacia la izquierda
	ld bc,00416h		;a53d   ; arriba a la izquierda
	call figura		;a540   ; la pinta
	ld hl,00001h		;a543   ; y la 1, hacia la derecha
	ld b,01ch		;a546
	call figura		;a548   ; y la otra
L_A54B:
	ld hl,0a3b5h		;a54b   ; ocho figuras hacia la derecha...
	inc d			;a54e
	push de			;a54f
	bit 0,d		;a550   ; ...y las mismas hacia la izquierda, por turnos
	jr z,L_A557		;a552
	ld hl,0a3cdh		;a554
L_A557:
	ld b,008h		;a557
L_A559:
	push bc			;a559   ; figura, x e y
	ld a,(hl)			;a55a
	inc hl			;a55b
	ld b,(hl)			;a55c
	inc hl			;a55d
	ld c,(hl)			;a55e
	inc hl			;a55f
	ex de,hl			;a560
	ld h,000h		;a561
	ld l,a			;a563
	ld a,b			;a564   ; la x lleva 9 de mas
	sub 009h		;a565
	ld b,a			;a567
	inc c			;a568   ; y la y, uno de menos
	ld a,020h		;a569
	call figura		;a56b   ; en verde (color 2)
	ex de,hl			;a56e
	pop bc			;a56f
	djnz L_A559		;a570   ; las ocho
	pop de			;a572
espera_golpes:
	call barra		;a573   ; la barra
	jp nz,otra_escena		;a576   ; a la escena siguiente
	ld hl,00bb8h		;a579
	call espera_a		;a57c
	djnz espera_golpes		;a57f   ; unos segundos con cada juego
	jr L_A54B		;a581   ; las otras ocho

; ----------------------------------------------------------------------
; ----- Un paso de la calle -----
; ----------------------------------------------------------------------
paso_calle_2:
	ld hl,007d0h		;a583   ; un rato
	call espera_a		;a586
	call cifras_calle		;a589
	ld a,(0a361h)		;a58c   ; cada 16 pasos, los arboles
	and 00fh		;a58f   ; entre 16
	or a			;a591
	jr z,llega_edificio		;a592   ; le toca
	ld hl,00fa0h		;a594   ; los otros 15, a cambio, esperan lo mismo que cuesta moverlos
	call espera_a		;a597
	jp mueve_jackie_calle		;a59a
llega_edificio:
	ld a,(0a360h)		;a59d   ; solo en el ultimo kilometro aparece el edificio
	or a			;a5a0
	jr nz,mueve_arboles		;a5a1   ; queda camino
	ld c,001h		;a5a3
	ld a,(0a361h)		;a5a5   ; en cuatro pasos
	and 03fh		;a5a8
	jr z,L_A5C3		;a5aa   ; al empezarlo, el pequeno
	cp 020h		;a5ac   ; a la mitad y a los tres cuartos...
	jr c,L_A5B7		;a5ae
	ld b,00ch		;a5b0   ; ...el grande: 8 x 11 casillas
	ld hl,0f004h		;a5b2
	jr L_A5C9		;a5b5
L_A5B7:
	cp 010h		;a5b7   ; al cuarto...
	jr nz,mueve_arboles		;a5b9   ; en el cuarto justo
	ld bc,00e03h		;a5bb   ; ...el mediano
	ld hl,0ef42h		;a5be
	jr L_A5C9		;a5c1
L_A5C3:
	ld bc,00f05h		;a5c3   ; dos casillas por tres
	ld hl,0ef10h		;a5c6
L_A5C9:
	ld a,0a7h		;a5c9   ; A7: amarillo oscuro sobre el azul claro del cielo
	call dibujo_suelto		;a5cb   ; a la vista
mueve_arboles:
	ld hl,0a380h		;a5ce
	xor a			;a5d1
L_A5D2:
	ld (0a363h),hl		;a5d2   ; el hueco del arbol que se mira
	ld (0a365h),a		;a5d5   ; el arbol, o la moto, que se mira
	ld a,(hl)			;a5d8   ; el hueco
	or a			;a5d9
	jr nz,L_A609		;a5da   ; ya hay arbol
	ld a,(0a360h)		;a5dc   ; en el ultimo kilometro no salen mas
	or a			;a5df
	jr z,L_A640		;a5e0   ; queda libre
	ld a,005h		;a5e2   ; si no, uno de cada cinco
	call azar_a		;a5e4
	jr nz,L_A640		;a5e7   ; no
	ld a,(0a365h)		;a5e9   ; el arbol, o la moto, que se mira
	or a			;a5ec   ; solo salen arboles si...
	jr z,L_A5FB		;a5ed
	cp 004h		;a5ef
	jr z,L_A5FB		;a5f1
	ld hl,(0a363h)		;a5f3   ; el hueco del arbol que se mira
	dec hl			;a5f6   ; ...el hueco de antes esta ocupado
	ld a,(hl)			;a5f7
	or a			;a5f8
	jr z,L_A640		;a5f9   ; no: que salgan en fila
L_A5FB:
	ld a,002h		;a5fb   ; a un lado o al otro
	call azar_a		;a5fd
	or a			;a600
	ld a,001h		;a601   ; el primero de la izquierda
	jr z,L_A639		;a603
	ld a,005h		;a605   ; o el primero de la derecha
	jr L_A639		;a607
L_A609:
	ld hl,(0a363h)		;a609   ; borra el de antes
	ld a,(hl)			;a60c
	call borra_arbol		;a60d   ; con el verde del campo
	inc a			;a610   ; un paso mas cerca
	cp 005h		;a611   ; el 5 ya es de la otra fila...
	jr z,L_A619		;a613   ; sale por el borde
	cp 009h		;a615   ; ...y el 9 no existe: ha pasado de largo
	jr nz,L_A639		;a617
L_A619:
	ld a,(0a365h)		;a619   ; quita ese hueco
	ld hl,(0a363h)		;a61c   ; el hueco del arbol que se mira
	ld d,h			;a61f
	ld e,l			;a620
	inc hl			;a621
L_A622:
	cp 003h		;a622   ; y corre los demas de su fila
	jr z,L_A62F		;a624
	cp 007h		;a626
	jr z,L_A62F		;a628
	ldi		;a62a   ; corre uno
	inc a			;a62c
	jr L_A622		;a62d
L_A62F:
	xor a			;a62f   ; el ultimo queda libre
	ld (de),a			;a630
	ld hl,(0a363h)		;a631   ; y mira otra vez el mismo sitio
	ld a,(0a365h)		;a634   ; el arbol, o la moto, que se mira
	jr L_A5D2		;a637
L_A639:
	ld hl,(0a363h)		;a639   ; apunta la fase
	ld (hl),a			;a63c
	call pinta_arbol		;a63d   ; y lo pinta
L_A640:
	ld hl,(0a363h)		;a640   ; el hueco del arbol que se mira
	ld a,(0a365h)		;a643   ; el arbol, o la moto, que se mira
	inc hl			;a646
	inc a			;a647
	cp 008h		;a648   ; los ocho
	jr nz,L_A5D2		;a64a   ; otro
	ld a,(0a360h)		;a64c   ; la fila 7, el horizonte:
	or a			;a64f
	ld a,0c7h		;a650   ; C7: verde oscuro sobre azul claro
	jr nz,L_A656		;a652   ; en camino
	ld a,0a7h		;a654   ; o amarillo oscuro, cuando ya se ve el edificio
L_A656:
	ld hl,02700h		;a656
	ld bc,00100h		;a659   ; la fila entera
	call 00056h		;a65c   ; BIOS FILVRM - Fills VRAM with value

; ----------------------------------------------------------------------
; ----- Jackie en la calle -----
; ----------------------------------------------------------------------
mueve_jackie_calle:
	ld hl,093c3h		;a65f   ; esta saltando?
	ld a,(hl)			;a662
	or a			;a663
	jr z,anda_calle		;a664   ; no
	inc a			;a666   ; el paso siguiente
	ld (hl),a			;a667
	cp 005h		;a668   ; cuatro
	jr c,salta_calle		;a66a   ; sigue en el aire
	xor a			;a66c   ; y al suelo
	ld (hl),a			;a66d
	jr anda_calle		;a66e
salta_calle:
	ld d,a			;a670
	ld e,000h		;a671
	ld hl,003e8h		;a673   ; el ruido del salto
	call ruido_canal_c		;a676
	ld hl,0a397h		;a679   ; su altura en este paso
	ld b,000h		;a67c
	ld c,a			;a67e
	add hl,bc			;a67f
	ld c,(hl)			;a680
	ld a,(093b7h)		;a681   ; la X de Jackie, en medias casillas
	ld b,a			;a684
	ld a,030h		;a685   ; la figura 30, en el aire
	call sprite_jackie		;a687   ; los sprites de Jackie
	jr motos		;a68a
anda_calle:
	call direccion		;a68c
	cp 007h		;a68f   ; izquierda
	jr nz,L_A69E		;a691   ; no
	ld a,(093b7h)		;a693   ; la X de Jackie, en medias casillas
	cp 009h		;a696   ; hasta la 9
	jr z,L_A69E		;a698   ; en el borde
	dec a			;a69a
	ld (093b7h),a		;a69b   ; la X de Jackie, en medias casillas
L_A69E:
	call direccion		;a69e
	cp 003h		;a6a1   ; derecha
	jr nz,L_A6B0		;a6a3   ; no
	ld a,(093b7h)		;a6a5   ; la X de Jackie, en medias casillas
	cp 02fh		;a6a8   ; hasta la 0x2F
	jr z,L_A6B0		;a6aa   ; en el borde
	inc a			;a6ac
	ld (093b7h),a		;a6ad   ; la X de Jackie, en medias casillas
L_A6B0:
	call disparo		;a6b0   ; el disparo
	jr z,L_A6CC		;a6b3   ; no
	ld a,(0a366h)		;a6b5   ; para que el disparo no se repita sin soltarlo
	or a			;a6b8   ; hay que soltarlo entre salto y salto
	jr nz,L_A6CC		;a6b9   ; sin soltar no vale
	ld a,(0a361h)		;a6bb   ; los pasos de la calle
	bit 0,a		;a6be   ; y solo en los pasos pares
	jr z,L_A6CC		;a6c0   ; en el impar no: habra que esperar al siguiente
	ld a,001h		;a6c2
	ld (0a366h),a		;a6c4   ; apunta que esta apretado
	ld (093c3h),a		;a6c7   ; por donde va el salto; 0, no salta
	jr salta_calle		;a6ca
L_A6CC:
	call disparo		;a6cc   ; suelto
	jr nz,L_A6D5		;a6cf   ; sigue apretado
	xor a			;a6d1
	ld (0a366h),a		;a6d2   ; para que el disparo no se repita sin soltarlo
L_A6D5:
	ld a,(093b7h)		;a6d5   ; corriendo
	ld b,a			;a6d8
	ld c,080h		;a6d9
	ld a,(0a361h)		;a6db   ; los pasos de la calle
	and 003h		;a6de   ; cuatro figuras: 84 a 87
	add a,084h		;a6e0
	call sprite_jackie		;a6e2   ; corriendo
	bit 0,a		;a6e5   ; en los pasos pares...
	jr nz,motos		;a6e7   ; en los impares, nada
	ld hl,0012ch		;a6e9   ; ...se oye la pisada
	ld de,009c4h		;a6ec
	call ruido_canal_c		;a6ef   ; un chasquido

; ----------------------------------------------------------------------
; ----- Las motos -----
; ----------------------------------------------------------------------
motos:
	ld a,(0a367h)		;a6f2   ; turnos hasta que pueda salir otra moto
	or a			;a6f5
	jr z,moto		;a6f6   ; ya puede
	dec a			;a6f8   ; falta uno menos para que pueda salir otra
	ld (0a367h),a		;a6f9   ; turnos hasta que pueda salir otra moto
	xor a			;a6fc
moto:
	ld (0a365h),a		;a6fd   ; el arbol, o la moto, que se mira
	ld hl,0a368h		;a700
	call suma_indice		;a703   ; la fase de esta
	ld a,(hl)			;a706
	or a			;a707
	jr nz,moto_avanza		;a708   ; ya corre
	ld a,(0a367h)		;a70a   ; no toca todavia
	or a			;a70d
	jp nz,moto_siguiente		;a70e   ; la siguiente
	ld a,(0a360h)		;a711   ; en el ultimo kilometro ya no salen
	or a			;a714
	jp z,moto_siguiente		;a715   ; no salen mas
	add a,a			;a718   ; cuatro veces los kilometros...
	add a,a			;a719
	add a,014h		;a71a   ; ...mas 20: cuanto menos falta, mas motos. En un byte: con 59 km da 0, y sale siempre
	call azar_a		;a71c
	jp nz,moto_siguiente		;a71f   ; esta vez no
	ld hl,0a374h		;a722
	call suma_indice		;a725
	ld a,003h		;a728   ; tres pasos hasta la siguiente
	ld (0a367h),a		;a72a   ; turnos hasta que pueda salir otra moto
	ld a,008h		;a72d   ; de 0 a 7: lo que se abrira
	call azar_a		;a72f
	ld (hl),a			;a732   ; cuanto se abre
	ld a,008h		;a733   ; de 0 a 7...
	call azar_a		;a735
	ld hl,0a36eh		;a738
	add hl,bc			;a73b
	add a,06ch		;a73c   ; ...mas 108: sale por el centro del horizonte
	ld (hl),a			;a73e   ; la X
	ld a,002h		;a73f   ; a un lado o al otro
	call azar_a		;a741
	ld hl,0a37ah		;a744
	add hl,bc			;a747
	ld (hl),a			;a748   ; y el lado
moto_avanza:
	ld hl,0a368h		;a749
	call suma_indice		;a74c
	ld a,(hl)			;a74f
	inc a			;a750   ; una fase mas
	ld (hl),a			;a751
	cp 011h		;a752   ; dieciseis
	jr nz,L_A76C		;a754   ; sigue
	ld (hl),000h		;a756   ; ha pasado
	ld a,008h		;a758   ; calla el motor
	ld e,000h		;a75a
	call 00093h		;a75c   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(0a365h)		;a75f   ; y esconde sus sprites
	inc a			;a762
	ld d,000h		;a763
	ld e,a			;a765
	xor a			;a766
	call figura_sprites		;a767   ; la figura 0 sin color: no se ve
	jr moto_siguiente		;a76a
L_A76C:
	push hl			;a76c   ; el ruido del motor:
	push af			;a76d
	and 00fh		;a76e
	ld (0a3e9h),a		;a770   ; mas volumen cuanto mas cerca
	add a,a			;a773   ; y mas grave
	ld (0a3e7h),a		;a774
	ld hl,0a3e5h		;a777
	call efecto		;a77a   ; cada moto pisa a la anterior: suena la ultima
	pop af			;a77d   ; la fase
	pop hl			;a77e
	ld hl,0a36eh		;a77f
	add hl,bc			;a782
	ld d,(hl)			;a783
	push hl			;a784
	push bc			;a785
	push de			;a786
	ld hl,0a374h		;a787   ; lo que se abre...
	add hl,bc			;a78a
	ld c,(hl)			;a78b
	ld h,000h		;a78c
	ld l,a			;a78e
	ld b,000h		;a78f
	call multiplica		;a791   ; ...por la fase
	ld de,00009h		;a794   ; entre nueve
	call divide		;a797   ; X = centro mas o menos fase x apertura / 9
	pop de			;a79a
	ld e,c			;a79b
	pop bc			;a79c
	ld hl,0a37ah		;a79d
	add hl,bc			;a7a0
	ld a,(hl)			;a7a1
	or a			;a7a2   ; a la izquierda...
	ld a,d			;a7a3
	jr z,L_A7A9		;a7a4   ; 0: izquierda
	add a,e			;a7a6   ; ...o a la derecha
	jr L_A7AA		;a7a7
L_A7A9:
	sub e			;a7a9
L_A7AA:
	pop hl			;a7aa
	ld (hl),a			;a7ab
	call pinta_moto		;a7ac
	ld a,(0a365h)		;a7af   ; el arbol, o la moto, que se mira
	ld d,000h		;a7b2
	ld e,a			;a7b4
	ld hl,0a368h		;a7b5
	add hl,de			;a7b8
	ld a,(hl)			;a7b9
	cp 00fh		;a7ba   ; en la fase 15 esta a la altura de Jackie
	jr nz,moto_siguiente		;a7bc   ; no
	ld a,(093c3h)		;a7be   ; si va saltando, le pasa por debajo
	or a			;a7c1
	jr nz,moto_siguiente		;a7c2   ; se libra
	ld a,(093b7h)		;a7c4   ; la X de Jackie en puntos
	add a,a			;a7c7
	add a,a			;a7c8
	sub b			;a7c9   ; menos la de la moto
	add a,008h		;a7ca   ; a menos de 8 puntos por un lado y otro
	cp 010h		;a7cc
	jr c,atropello		;a7ce   ; le da
moto_siguiente:
	ld a,(0a365h)		;a7d0   ; el arbol, o la moto, que se mira
	inc a			;a7d3
	cp 005h		;a7d4   ; cinco motos
	jp nz,moto		;a7d6
	jp paso_calle		;a7d9

; ----------------------------------------------------------------------
; ----- Atropellado -----
; ----------------------------------------------------------------------
atropello:
	ld a,(093b7h)		;a7dc   ; la X de Jackie, en medias casillas
	ld b,a			;a7df
	ld c,0a0h		;a7e0
	ld a,06ch		;a7e2   ; la figura 6C: de cabeza
	call sprite_jackie		;a7e4   ; en el sitio, un poco mas abajo
	call suena_derrota		;a7e7
	ld a,(093b6h)		;a7ea   ; una vida menos
	dec a			;a7ed
	ld (093b6h),a		;a7ee   ; las vidas que quedan, contando la que se juega
	call cifras_calle		;a7f1
	ld a,(093b6h)		;a7f4   ; las vidas que quedan, contando la que se juega
	or a			;a7f7
	jp z,game_over		;a7f8   ; la ultima
	jp sigue_calle		;a7fb   ; sigue donde estaba

; ----------------------------------------------------------------------
; DATOS resto_fuente_1: "H" y un retorno de carro: un resto del texto del
;   programa
;   0xa7fe..0xa800  (2 bytes)

; ----------------------------------------------------------------------
; ===== LA MUSICA DE LA PELEA =====
; ----------------------------------------------------------------------
DATA_resto_fuente_1:
	defb 048h,00dh	; a7fe

; ======================================================================
; CODIGO 0xa800..0xa84f  (79 bytes)
; ======================================================================


cada_cuadro:		; La llama la BIOS en cada interrupcion, desde H.TIMI
	ld hl,(0a858h)		;a800   ; por donde sigue la musica en la proxima interrupcion
	jp (hl)			;a803   ; a 0xA804 la primera vez, y despues a 0xA888
partitura:		; Trozo a trozo. Cada llamada no vuelve hasta que el trozo se acaba, muchas interrupciones despues
	xor a			;a804   ; 0: una octava mas grave
	ld (0a857h),a		;a805   ; 0, las notas suenan una octava mas graves
	ld hl,0a91bh		;a808
	call trozo		;a80b   ; trozo A
	ld hl,0a91bh		;a80e
	call trozo		;a811   ; otra vez
	ld hl,0a943h		;a814   ; el segundo trozo
	call trozo		;a817   ; trozo B
	ld hl,0a96bh		;a81a   ; y su final
	call trozo		;a81d   ; trozo C
	ld hl,0a91bh		;a820   ; otra vez
	call trozo		;a823   ; A
	ld hl,0a91bh		;a826
	call trozo		;a829   ; y A
	ld hl,0a943h		;a82c
	call trozo		;a82f   ; B
	ld hl,0a977h		;a832   ; con otro final
	call trozo		;a835   ; trozo D
	ld (0a857h),a		;a838   ; A no es cero: la segunda parte suena una octava mas aguda
	ld hl,0a983h		;a83b
	call trozo		;a83e   ; dos veces
	ld hl,0a983h		;a841   ; E, otra vez
	call trozo		;a844
	ld hl,0a9dfh		;a847   ; el cierre
	call trozo		;a84a   ; trozo F
	jr partitura		;a84d   ; y vuelta a empezar

; ----------------------------------------------------------------------
; DATOS voz1_dir: Por donde va la voz 1
;   0xa84f..0xa851  (2 bytes)
DATA_voz1_dir:
	defb 027h,0a9h	; a84f

; ----------------------------------------------------------------------
; DATOS voz1_tono: La nota de la voz 1
;   0xa851..0xa852  (1 bytes)
DATA_voz1_tono:
	defb 07fh	; a851

; ----------------------------------------------------------------------
; DATOS voz1_queda: Cuadros que le quedan
;   0xa852..0xa853  (1 bytes)
DATA_voz1_queda:
	defb 004h	; a852

; ----------------------------------------------------------------------
; DATOS voz2_dir: Por donde va la voz 2
;   0xa853..0xa855  (2 bytes)
DATA_voz2_dir:
	defb 03ch,0a9h	; a853

; ----------------------------------------------------------------------
; DATOS voz2_tono: La nota de la voz 2
;   0xa855..0xa856  (1 bytes)
DATA_voz2_tono:
	defb 000h	; a855

; ----------------------------------------------------------------------
; DATOS voz2_queda: Cuadros que le quedan
;   0xa856..0xa857  (1 bytes)
DATA_voz2_queda:
	defb 00ch	; a856

; ----------------------------------------------------------------------
; DATOS una_octava: 0, las notas suenan una octava mas graves
;   0xa857..0xa858  (1 bytes)
DATA_una_octava:
	defb 000h	; a857

; ----------------------------------------------------------------------
; DATOS musica_sigue: Por donde sigue la musica en la proxima interrupcion
;   0xa858..0xa85a  (2 bytes)
DATA_musica_sigue:
	defb 004h,0a8h	; a858

; ----------------------------------------------------------------------
; DATOS musica_vuelta: A que trozo de la partitura se vuelve
;   0xa85a..0xa85c  (2 bytes)
DATA_musica_vuelta:
	defb 026h,0a8h	; a85a

; ======================================================================
; CODIGO 0xa85c..0xa91b  (191 bytes)
; ======================================================================


detras_del_ff:		; HL = el byte que sigue al FF
	ld a,(hl)			;a85c
	inc hl			;a85d
	cp 0ffh		;a85e   ; el FF?
	ret z			;a860
	jr detras_del_ff		;a861
apunta_nota:		; Mete en la ficha de la voz su nota y su duracion
	ld e,(hl)			;a863   ; DE = por donde va
	inc hl			;a864
	ld d,(hl)			;a865
	inc hl			;a866
	ld a,(de)			;a867   ; la nota
	ld (hl),a			;a868
	inc hl			;a869
	inc de			;a86a
	ld a,(de)			;a86b   ; y los cuadros que dura
	ld (hl),a			;a86c
	ret			;a86d
trozo:		; Toca a dos voces lo que hay en HL: voz 1 hasta FF, voz 2 hasta FF
	pop de			;a86e   ; guarda a donde hay que volver
	ld (0a85ah),de		;a86f   ; a que trozo de la partitura se vuelve
	ld (0a84fh),hl		;a873   ; la voz 1
	call detras_del_ff		;a876   ; la 2 empieza detras del FF
	ld (0a853h),hl		;a879   ; por donde va la voz 2
	ld hl,0a84fh		;a87c   ; la primera nota de cada una
	call apunta_nota		;a87f   ; nota y duracion
	ld hl,0a853h		;a882
	call apunta_nota		;a885   ; las de la otra
cuadro_musica:
	ld a,(0a852h)		;a888   ; un cuadro menos para la voz 1
	dec a			;a88b
	ld (0a852h),a		;a88c   ; cuadros que le quedan
	jr nz,L_A8AD		;a88f   ; aun suena
	ld hl,(0a84fh)		;a891   ; la nota siguiente
	inc hl			;a894
	inc hl			;a895
	ld a,(hl)			;a896
	cp 0ffh		;a897   ; FF: se queda callada hasta que acabe la otra
	jr z,cuadro_voz2		;a899
	ld a,009h		;a89b   ; calla un cuadro, para separar las notas
	ld e,000h		;a89d
	call 00093h		;a89f   ; BIOS WRTPSG - Writes data to PSG-register | volumen 0 en el canal B
	ld (0a84fh),hl		;a8a2   ; por donde va la voz 1
	ld hl,0a84fh		;a8a5
	call apunta_nota		;a8a8   ; la nota nueva
	jr cuadro_voz2		;a8ab
L_A8AD:
	ld a,(0a851h)		;a8ad   ; la nota de la voz 1
	ld d,002h		;a8b0   ; registros 2 y 3: canal B
	call suena_voz		;a8b2
cuadro_voz2:
	ld a,(0a856h)		;a8b5   ; cuadros que le quedan
	dec a			;a8b8
	ld (0a856h),a		;a8b9   ; cuadros que le quedan
	jr nz,L_A8DA		;a8bc   ; aun suena
	ld hl,(0a853h)		;a8be   ; por donde va la voz 2
	inc hl			;a8c1
	inc hl			;a8c2
	ld a,(hl)			;a8c3
	cp 0ffh		;a8c4   ; FF: el trozo se ha acabado
	jr z,trozo_acabado		;a8c6
	ld a,00ah		;a8c8   ; calla un cuadro
	ld e,000h		;a8ca
	call 00093h		;a8cc   ; BIOS WRTPSG - Writes data to PSG-register | volumen 0 en el canal C
	ld (0a853h),hl		;a8cf   ; por donde va la voz 2
	ld hl,0a853h		;a8d2
	call apunta_nota		;a8d5   ; la nota nueva
	jr hasta_el_proximo		;a8d8
L_A8DA:
	ld a,(0a855h)		;a8da   ; la nota de la voz 2
	ld d,004h		;a8dd   ; registros 4 y 5: canal C
	call suena_voz		;a8df
hasta_el_proximo:
	ld hl,cuadro_musica		;a8e2   ; la proxima interrupcion entrara por aqui
	ld (0a858h),hl		;a8e5   ; por donde sigue la musica en la proxima interrupcion
	ret			;a8e8
trozo_acabado:		; A la instruccion que sigue a la llamada
	ld hl,(0a85ah)		;a8e9   ; a que trozo de la partitura se vuelve
	jp (hl)			;a8ec   ; a la llamada siguiente de 0xA804
suena_voz:		; La nota A en los registros D y D+1
	ld h,000h		;a8ed
	ld l,a			;a8ef
	ld a,(0a857h)		;a8f0   ; la octava
	or a			;a8f3
	jr nz,L_A8F7		;a8f4
	add hl,hl			;a8f6   ; el doble de periodo: una octava mas grave
L_A8F7:
	ld a,d			;a8f7
	ld e,l			;a8f8
	call 00093h		;a8f9   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;a8fc
	ld e,h			;a8fd
	call 00093h		;a8fe   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,007h		;a901   ; la mezcla que haya
	call 00096h		;a903   ; BIOS RDPSG - Reads value from PSG-register
	or 0b0h		;a906   ; no toca el canal A ni el ruido C, que son de los efectos
	and 0b9h		;a908   ; abre los tonos B y C
	ld e,a			;a90a
	ld a,007h		;a90b
	call 00093h		;a90d   ; BIOS WRTPSG - Writes data to PSG-register | abre los dos canales
	ld a,009h		;a910   ; volumen 10 para los dos
	ld e,00ah		;a912
	call 00093h		;a914   ; BIOS WRTPSG - Writes data to PSG-register | el canal B
	inc a			;a917
	jp 00093h		;a918   ; BIOS WRTPSG - Writes data to PSG-register | y el C

; ----------------------------------------------------------------------
; DATOS musica_a: Voz 1 y voz 2, en parejas (periodo, cuadros)
;   0xa91b..0xa943  (40 bytes)
DATA_musica_a:
	defb 0a0h,012h,0a0h,006h,0b4h,008h,0a0h,008h,08eh,008h,071h,008h,07fh,008h,08eh,008h,07fh,008h	; a91b  ..........q.......
	defb 08eh	; a92d
	defb 008h,0a0h,008h,0ffh,0d6h,012h,000h,006h,0a0h,008h,000h,010h,0a0h,008h,000h,010h,0a0h,008h,000h,010h	; a92e  ....................
	defb 0ffh	; a942

; ----------------------------------------------------------------------
; DATOS musica_b
;   0xa943..0xa96b  (40 bytes)
DATA_musica_b:
	defb 0a0h,012h,0a0h,006h,0b4h,008h,0a0h,008h,08eh,008h,071h,008h,07fh,008h,071h,008h,08eh,007h,07fh,008h,071h,008h	; a943  ..........q...q.....q.
	defb 0ffh	; a959
	defb 0d6h,012h,000h,006h,0a0h,008h,000h,010h,0a0h,008h,000h,010h,0beh,008h,000h,010h	; a95a  ................
	defb 0ffh	; a96a

; ----------------------------------------------------------------------
; DATOS musica_c: El primer final
;   0xa96b..0xa977  (12 bytes)
DATA_musica_c:
	defb 06bh,018h,05fh,018h,06bh,018h,071h,018h	; a96b  k._.k.q.
	defb 0ffh	; a973
	defb 086h,060h	; a974
	defb 0ffh	; a976

; ----------------------------------------------------------------------
; DATOS musica_d: El segundo
;   0xa977..0xa983  (12 bytes)
DATA_musica_d:
	defb 06bh,018h,05fh,018h,06bh,018h,059h,018h	; a977  k._.k.Y.
	defb 0ffh	; a97f
	defb 086h,060h	; a980
	defb 0ffh	; a982

; ----------------------------------------------------------------------
; DATOS musica_e: La segunda parte
;   0xa983..0xa9df  (92 bytes)
DATA_musica_e:
	defb 071h,006h,000h,006h,071h,006h,071h,006h,071h,006h,000h,006h,071h,006h,071h,006h,071h,006h,000h,006h,071h,006h,071h,006h,071h,006h,000h,006h,071h,006h,06bh,006h,06bh,006h,000h,006h,06bh,006h,06bh,006h,06bh,006h,000h,006h,06bh,006h,06bh,006h,06bh,006h,000h,006h,06bh,006h,06bh,006h,05fh,00ch,06bh,006h,000h,006h	; a983  q...q.q.q...q.q.q...q.q.q...q.k.k...k.k.k...k.k.k...k.k._.k...
	defb 0ffh	; a9c1
	defb 0a9h,030h,0a9h,00ch,0beh,003h,0a9h,003h,0beh,003h,000h,003h,0d6h,00ch,0beh,00ch,0a0h,048h,08eh,003h,07fh,003h,08eh,003h,000h,003h,0a0h,00ch	; a9c2  .0...............H..........
	defb 0ffh	; a9de

; ----------------------------------------------------------------------
; DATOS musica_f: El cierre
;   0xa9df..0xa9f3  (20 bytes)
DATA_musica_f:
	defb 086h,018h,071h,006h,000h,006h,071h,00ch,054h,00ch,000h,00ch,000h,030h	; a9df  ..q...q.T....0
	defb 0ffh	; a9ed
	defb 071h,030h,000h,03ch	; a9ee
	defb 0ffh	; a9f2

; ----------------------------------------------------------------------
; DATOS ceros_a9f3: Trece ceros, hasta la primera figura
;   0xa9f3..0xaa00  (13 bytes)
DATA_ceros_a9f3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9f3  .............

; ----------------------------------------------------------------------
; DATOS figuras_jackie: Figuras 00 a 16: Jackie mirando a la derecha
;   0xaa00..0xb580  (2944 bytes)

; ----------------------------------------------------------------------
; FIGURAS: 128 bytes cada una, 32 x 32 puntos en 4 x 4 casillas, por filas
; ----------------------------------------------------------------------
DATA_figuras_jackie:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,00eh,00fh,007h,007h,01fh,03fh,000h,080h,080h,0c0h,080h,000h,0c3h,0e3h,000h,000h,000h,000h,000h,000h,000h,000h	; aa00  ...............?................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,03ch,07bh,063h,05eh,079h,067h,00fh,01fh,0e6h,06ch,07ch,0f8h,0d8h,0d0h,0c0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; aa20  ........<{c^yg...l|.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,01fh,01eh,01eh,01eh,01ch,01ch,03ch,0e0h,0e0h,0f0h,0f0h,070h,070h,038h,038h,000h,000h,000h,000h,000h,000h,000h,000h	; aa40  ...............<....pp88........
	defb 000h,000h,000h,000h,000h,001h,001h,000h,078h,070h,070h,0e0h,0c0h,080h,0e0h,0f0h,070h,070h,030h,030h,030h,030h,078h,03ch,000h,000h,000h,000h,000h,000h,000h,000h	; aa60  ........xpp.....pp0000x<........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,003h,003h,007h,00fh,080h,0c0h,040h,0e0h,0c0h,080h,080h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; aa80  ..................@.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,01dh,01bh,03bh,037h,037h,037h,037h,0c0h,0c0h,0a0h,0a0h,0b0h,0b8h,08eh,086h,000h,000h,000h,000h,000h,000h,000h,000h	; aaa0  ...........;7777................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,017h,01bh,01bh,003h,005h,006h,007h,00fh,080h,0c0h,0c0h,0e0h,0f0h,070h,038h,018h,000h,000h,000h,000h,000h,000h,000h,000h	; aac0  .....................p8.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,00eh,01ch,018h,030h,070h,03ch,000h,038h,038h,018h,018h,018h,010h,038h,03eh,000h,000h,000h,000h,000h,000h,000h,000h	; aae0  ............0p<.88....8>........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,003h,003h,007h,00fh,080h,0c0h,040h,0e0h,0c0h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; ab00  ..................@.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00eh,00eh,006h,006h,006h,007h,00bh,0c0h,0c0h,0c0h,0c0h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab20  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00bh,005h,002h,003h,003h,001h,001h,003h,080h,0c0h,0c0h,000h,080h,080h,0a0h,0a0h,000h,000h,000h,000h,000h,000h,000h,000h	; ab40  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,017h,016h,004h,00eh,00fh,080h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; ab60  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,003h,003h,007h,00fh,080h,0c0h,040h,0e0h,0c0h,080h,080h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; ab80  ..................@.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,01dh,016h,036h,037h,037h,017h,017h,0c0h,0c0h,0e0h,0e0h,070h,0b8h,08eh,086h,000h,000h,000h,000h,000h,000h,000h,000h	; aba0  ...........677......p...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,017h,007h,007h,007h,00fh,00eh,080h,080h,040h,060h,070h,070h,038h,018h,000h,000h,000h,000h,000h,000h,000h,000h	; abc0  ..................@`pp8.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01eh,01ch,018h,038h,030h,060h,0f0h,038h,038h,038h,018h,018h,010h,038h,03eh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abe0  ...........80`.888...8>.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,003h,003h,007h,00fh,080h,0c0h,040h,0e0h,0c0h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; ac00  ..................@.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00eh,006h,006h,006h,006h,007h,003h,0c0h,0c0h,0c0h,0c0h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac20  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,005h,005h,002h,003h,001h,000h,002h,000h,080h,080h,040h,0c0h,0c0h,0c0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; ac40  ...................@............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,007h,01ch,019h,00ch,006h,0e0h,0c0h,080h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac60  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,003h,003h,007h,000h,080h,0c0h,040h,0e0h,0c0h,080h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; ac80  ...................@............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,01dh,01eh,01fh,01fh,01fh,00fh,0a2h,0d3h,0cfh,0fch,032h,00ch,080h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; aca0  ....................2..`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,007h,001h,000h,000h,000h,00dh,00dh,0b0h,0d8h,0c8h,0ech,06ch,0e8h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; acc0  ....................l...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00bh,00bh,002h,007h,003h,000h,000h,000h,080h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ace0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,003h,038h,07ch,074h,07eh,03ch,038h,07ch,0feh,000h,000h,000h,000h,000h,004h,00ch,00ch,000h,000h,000h,000h,000h,000h,000h,000h	; ad00  ........8|t~<8|.................
	defb 003h,007h,006h,007h,007h,007h,000h,000h,0feh,04fh,037h,0f7h,0cch,038h,0fch,0ffh,00ch,0b8h,0f0h,0e0h,0c0h,00eh,07fh,0ffh,000h,000h,000h,000h,000h,001h,0e7h,0feh	; ad20  .........O7..8..................
	defb 000h,000h,001h,001h,003h,003h,003h,003h,0ffh,0ffh,0eeh,0e0h,0e8h,0d8h,0d0h,090h,0f0h,0c0h,000h,000h,000h,000h,000h,000h,00ch,000h,000h,000h,000h,000h,000h,000h	; ad40  ................................
	defb 003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad60  ................................
	defb 000h,004h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,003h,003h,00fh,01fh,080h,0c0h,040h,0e0h,0c0h,080h,080h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; ad80  ..................@.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,037h,02fh,06fh,00fh,00fh,007h,007h,00fh,0f8h,0feh,0ffh,0c7h,080h,080h,000h,000h,000h,000h,000h,0e0h,0feh,00eh,004h,000h	; ada0  ........7/o.....................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,007h,007h,006h,00eh,00ch,01ch,000h,040h,040h,060h,0e0h,060h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; adc0  .................@@`.`..........
	defb 000h,000h,000h,001h,000h,000h,000h,000h,038h,031h,063h,0c3h,081h,080h,080h,000h,080h,080h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ade0  ........81c.....................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,003h,003h,00fh,00fh,080h,0c0h,040h,0e0h,0c0h,0b0h,0ffh,0ffh,000h,000h,000h,000h,000h,004h,0feh,0feh	; ae00  ..................@.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01dh,018h,01fh,01eh,019h,007h,007h,00fh,020h,0c0h,0c0h,000h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae20  ................ ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,007h,007h,00bh,00dh,00dh,006h,000h,080h,080h,080h,080h,0c0h,0c0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; ae40  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,005h,00dh,00ch,00ch,018h,038h,01dh,001h,0e0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; ae60  .............8..................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,003h,003h,007h,00fh,080h,0c0h,040h,0e0h,0c6h,086h,09ah,0dch,000h,000h,000h,000h,000h,000h,000h,000h	; ae80  ..................@.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,007h,005h,006h,007h,007h,00fh,05ah,0b4h,0f4h,0e8h,060h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; aea0  ................Z...`...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,007h,007h,00bh,00dh,00dh,006h,080h,080h,080h,0c0h,0c0h,0c0h,0c0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; aec0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,005h,00dh,00ch,00ch,018h,038h,01dh,001h,0e0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; aee0  .............8..................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,003h,003h,007h,00fh,080h,0c0h,040h,0e0h,0c0h,080h,0f0h,0ffh,000h,000h,000h,000h,000h,006h,0feh,0feh	; af00  ..................@.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,01fh,01fh,01fh,00fh,00fh,00fh,00fh,0ffh,0c0h,0c0h,080h,080h,080h,080h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h	; af20  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,01fh,01dh,00dh,00dh,00eh,006h,007h,0c0h,0c0h,0c0h,0e0h,0e0h,0e0h,0e0h,070h,000h,000h,000h,000h,000h,000h,000h,000h	; af40  .......................p........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,00eh,00ch,00ch,018h,038h,01ch,000h,0f0h,0f0h,060h,060h,060h,060h,0e0h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h	; af60  .............8....````..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af80  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,000h,001h,007h,000h,0e0h,0f0h,0d0h,0f8h,0f0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; afa0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,00bh,00bh,00bh,01dh,01eh,01fh,00fh,0c1h,0d9h,086h,0feh,0e0h,000h,030h,0dch,080h,080h,000h,000h,000h,000h,000h,000h	; afc0  ......................0.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,000h,003h,00fh,01ch,018h,00ch,00eh,0ech,0f4h,0e8h,098h,018h,030h,03ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afe0  .....................0<.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b000  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,000h,000h,000h,000h,070h,0ffh,0f1h,0feh,000h,000h,000h,000h,000h,000h,0c0h,070h	; b020  ....................p..........p
	defb 001h,003h,01fh,01fh,02fh,03fh,03eh,01ch,0ffh,0feh,0fch,0feh,09fh,017h,00dh,007h,0ffh,07fh,003h,000h,000h,0c0h,0f8h,018h,0b8h,0dch,0ech,0f6h,073h,038h,018h,00eh	; b040  ..../?>.....................s8..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b060  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b080  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0a0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,07fh,000h,000h,000h,000h,000h,000h,040h,0e3h,000h,000h,000h,000h,000h,000h,002h,086h	; b0c0  ......................@.........
	defb 079h,0dfh,0ffh,0ffh,079h,000h,000h,000h,0e0h,0ffh,0ffh,0ffh,0f3h,0fch,01fh,007h,01fh,0fch,0ffh,0ffh,0e0h,010h,0f8h,098h,0fdh,003h,0feh,0feh,0c4h,000h,000h,000h	; b0e0  y...y...........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b100  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b120  ................................
	defb 000h,000h,000h,000h,000h,010h,078h,0ddh,003h,007h,003h,003h,003h,007h,03eh,0fch,000h,000h,000h,000h,000h,000h,001h,0c7h,000h,000h,000h,002h,002h,07eh,0fdh,0f1h	; b140  ......x.......>..............~..
	defb 0ffh,0ffh,07bh,001h,001h,000h,000h,000h,0f1h,0fdh,0bbh,0c7h,0feh,0f9h,000h,000h,0dfh,0b8h,0bfh,07fh,0feh,0e0h,000h,000h,083h,07fh,0fdh,060h,000h,000h,000h,000h	; b160  ..{........................`....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b180  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1a0  ................................
	defb 000h,000h,000h,000h,000h,000h,001h,001h,003h,00fh,01fh,07fh,0ffh,0fch,0f0h,0f8h,0c0h,0f0h,0f8h,0fch,0feh,05fh,02fh,033h,000h,000h,000h,000h,000h,000h,0c0h,0e0h	; b1c0  ....................._/3........
	defb 001h,003h,007h,007h,007h,003h,00ch,00ch,0fch,09ch,0eeh,046h,0c6h,08ch,01ch,018h,01ch,007h,001h,000h,000h,000h,000h,000h,0f8h,018h,0d8h,0c8h,068h,060h,040h,000h	; b1e0  ...........F................h`@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b200  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,000h,000h,000h,000h,000h,000h,0c0h,000h,0f3h,000h,000h,000h,000h,000h,000h,000h,080h	; b220  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,01fh,03fh,07fh,07fh,03ah,03bh,01dh,0ffh,0ffh,0feh,0ffh,0fah,078h,038h,09ch,0c0h,0c0h,0c0h,080h,000h,000h,000h,000h	; b240  ..........?..:;......x8.........
	defb 000h,000h,000h,000h,000h,000h,001h,001h,01dh,00ch,01ch,038h,070h,0c0h,080h,0e0h,0dch,0cch,0c6h,0c6h,043h,0e3h,070h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b260  ...........8p.......C.p.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,000h,003h,007h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0f0h,0f8h,000h,000h,000h,000h,040h,060h,060h,0e0h	; b280  ............................@``.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,01bh,01bh,003h,001h,001h,001h,0fdh,0ffh,0e7h,0e0h,0c0h,0c0h,0c0h,0c0h,0c0h,080h,000h,000h,000h,000h,000h,000h	; b2a0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,001h,001h,001h,000h,000h,0c0h,0d0h,0d8h,0d8h,0ech,0ech,0ech,0ech,000h,000h,000h,000h,000h,000h,000h,000h	; b2c0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,0dch,0c8h,0d8h,0d8h,0dch,086h,0c0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; b2e0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,030h,00eh,01fh,017h,03fh,01eh,00eh,01fh,03fh,000h,000h,000h,000h,000h,000h,000h,000h	; b300  ..............00...?...?........
	defb 000h,000h,000h,000h,000h,040h,073h,03fh,03ch,00eh,007h,000h,000h,038h,0ffh,0ffh,07fh,0ffh,0ceh,01eh,01eh,01fh,0ffh,0fdh,040h,040h,080h,000h,000h,000h,000h,000h	; b320  .....@s?<....8..........@@......
	defb 018h,000h,000h,000h,000h,000h,000h,000h,061h,000h,000h,000h,000h,000h,000h,000h,0fbh,006h,00eh,00eh,00eh,00eh,00eh,00eh,000h,000h,000h,000h,000h,000h,000h,000h	; b340  ........a.......................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00eh,00eh,00ch,004h,004h,00ch,01eh,01eh,000h,000h,000h,000h,000h,000h,000h,000h	; b360  ................................
	defb 000h,000h,000h,000h,000h,001h,003h,003h,000h,000h,000h,000h,040h,0e0h,070h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b380  ............@.p.................
	defb 001h,000h,000h,000h,000h,000h,000h,000h,0f0h,07ch,03dh,03eh,02eh,037h,01bh,004h,000h,020h,040h,0b0h,070h,0e0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3a0  .........|=>.7... @.p...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,007h,003h,001h,000h,000h,000h,000h,080h,0c0h,0c0h,0d0h,0e0h,0e8h,0e8h,06ch,000h,000h,000h,000h,000h,000h,000h,000h	; b3c0  .......................l........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,06ch,0ech,0ech,064h,066h,046h,0e3h,039h,000h,000h,000h,000h,000h,000h,000h,000h	; b3e0  ................l..dfF.9........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b400  ................................
	defb 001h,001h,000h,000h,000h,000h,008h,00eh,018h,0ech,02eh,00eh,03ch,07bh,077h,0ffh,000h,000h,000h,000h,000h,0f9h,0feh,0ffh,000h,000h,000h,000h,000h,000h,060h,0b0h	; b420  ............<{w...............`.
	defb 01fh,037h,03fh,01eh,000h,000h,000h,000h,0ffh,0f8h,000h,000h,000h,000h,000h,000h,0c7h,000h,000h,000h,000h,000h,000h,000h,0c8h,0f7h,03ah,018h,00ch,00eh,003h,000h	; b440  .7?.......................:.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b460  ................................
	defb 000h,000h,000h,000h,000h,000h,002h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b480  ................................
	defb 00fh,009h,015h,036h,003h,000h,000h,000h,000h,0c0h,0e0h,0e0h,07fh,03fh,01fh,007h,000h,000h,000h,000h,000h,0c0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; b4a0  ...6.........?..................
	defb 000h,000h,000h,01fh,03fh,033h,061h,0c7h,001h,003h,00fh,03fh,0ceh,0fch,0fch,0f8h,0e0h,0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4c0  ....?3a....?....................
	defb 0dfh,00bh,00fh,006h,000h,000h,000h,000h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4e0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,003h,003h,007h,007h,080h,0c0h,040h,0e0h,0c0h,080h,080h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; b500  ..................@.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,00eh,01ch,01fh,01fh,000h,00fh,040h,040h,080h,080h,060h,0e0h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; b520  ................@@..`...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,00fh,007h,007h,007h,003h,003h,000h,000h,000h,000h,000h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; b540  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,007h,00bh,01bh,03bh,032h,017h,007h,080h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; b560  ............;2..................

; ======================================================================
; CODIGO 0xb580..0xb608  (136 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; LA PORTADA. Ocupa el sitio de las figuras 17 y 18
; ----------------------------------------------------------------------
portada:		; USR1 del BASIC
	ld de,08f70h		;b580   ; los letreros de la portada
	call letrero		;b583   ; todos
	xor a			;b586   ; 0 en el recado: nadie ha apretado la barra
	ld (08fffh),a		;b587   ; el recado para el BASIC: 255 seguir, 1 el disparo, 0 volver a la portada
	ld b,a			;b58a   ; 256 vueltas
L_B58B:
	call barra		;b58b
	jr z,L_B596		;b58e   ; la barra
	ld a,001h		;b590   ; 1: a jugar
	ld (08fffh),a		;b592   ; el recado para el BASIC: 255 seguir, 1 el disparo, 0 volver a la portada
	ret			;b595
L_B596:
	ld hl,02710h		;b596   ; cada una, un rato
	call espera_a		;b599
	djnz L_B58B		;b59c   ; 256 veces
	ret			;b59e
escena_barcelona:		; USR2 del BASIC: la escena que sale si nadie aprieta la barra
	ld de,0b612h		;b59f   ; SPARTAN X, BARCELONA IN SPAIN y SILVIA
	call letrero		;b5a2   ; los tres
	ld hl,0ee4eh		;b5a5   ; el arbol grande, 0xEE4E
	ld bc,0060bh		;b5a8   ; columna 6, fila 11
	ld a,027h		;b5ab   ; verde sobre azul claro
	call dibujo_suelto		;b5ad   ; un arbol
	ld b,016h		;b5b0   ; y otro en la columna 22
	call dibujo_suelto		;b5b2   ; y otro
	ld hl,0007ah		;b5b5   ; ella, de pie: figura 7A
	ld bc,01c78h		;b5b8   ; hacia el centro
	call pinta_silvia		;b5bb   ; quieta
	ld b,009h		;b5be   ; el sale por la izquierda
anda_el_raptor:
	ld a,b			;b5c0
	and 003h		;b5c1   ; figuras 1 a 4
	inc a			;b5c3
	ld h,000h		;b5c4
	ld l,a			;b5c6
	ld c,078h		;b5c7
	ld a,004h		;b5c9   ; de azul
	call sprite_enemigo		;b5cb   ; en los sprites del enemigo
	ld a,b			;b5ce
	cp 01ch		;b5cf   ; ha llegado hasta ella
	jr c,L_B5DF		;b5d1   ; todavia no
	ld hl,0007fh		;b5d3   ; se la lleva: figura 7F, en brazos
	call pinta_silvia		;b5d6   ; encima de el
	ld de,0b608h		;b5d9   ; y borra el letrero
	call letrero		;b5dc
L_B5DF:
	ld a,b			;b5df
	cp 030h		;b5e0
	jr z,grita		;b5e2   ; el final del paseo
	cp 009h		;b5e4
	jr nz,L_B5F0		;b5e6   ; al dar el primer paso...
	push bc			;b5e8
	ld de,0b648h		;b5e9
	call toca_melodia		;b5ec   ; ...la melodia
	pop bc			;b5ef
L_B5F0:
	inc b			;b5f0   ; un paso mas
	ld hl,03a98h		;b5f1
	call espera_a		;b5f4   ; un rato
	jr anda_el_raptor		;b5f7
grita:
	ld de,0b63fh		;b5f9   ; HELP!
	call letrero		;b5fc
	ld de,0b65fh		;b5ff   ; y otra melodia
	call toca_melodia		;b602   ; y se queda ahi
	jp 00069h		;b605   ; BIOS CLRSPR - Initialises all sprites | fuera los sprites

; ----------------------------------------------------------------------
; DATOS texto_borra: Seis espacios, para tapar SILVIA
;   0xb608..0xb612  (10 bytes)
DATA_texto_borra:
	defb 0bbh,01ch,028h	; b608
	defb 020h,020h,020h,020h,020h,020h	; b60b
	defb 0b5h	; b611

; ----------------------------------------------------------------------
; DATOS textos_barcelona: SPARTAN X / BARCELONA IN SPAIN / SILVIA, y HELP!
;   0xb612..0xb648  (54 bytes)
DATA_textos_barcelona:
	defb 090h,00ah,000h	; b612
	defb 053h,050h,041h,052h,054h,041h,04eh,020h,058h	; b615  SPARTAN X
	defb 0c2h	; b61e
	defb 0f0h,012h,002h	; b61f
	defb 042h,041h,052h,043h,045h,04ch,04fh,04eh,041h,020h,049h,04eh,020h,053h,050h,041h,049h,04eh	; b622  BARCELONA IN SPAIN
	defb 0c2h	; b634
	defb 0f0h,01ch,028h	; b635
	defb 053h,049h,04ch,056h,049h,041h	; b638
	defb 0b5h	; b63e
	defb 0f0h,032h,028h	; b63f
	defb 048h,045h,04ch,050h,021h	; b642
	defb 0b5h	; b647

; ----------------------------------------------------------------------
; DATOS melodia_raptor
;   0xb648..0xb65f  (23 bytes)
DATA_melodia_raptor:
	defb 045h,032h,046h,032h,047h,032h,048h,034h,045h,032h,048h,034h,045h,032h,048h,034h,045h,032h,048h,036h,040h,032h,0b5h	; b648  E2F2G2H4E2H4E2H4E2H6@2.

; ----------------------------------------------------------------------
; DATOS melodia_socorro
;   0xb65f..0xb66e  (15 bytes)
DATA_melodia_socorro:
	defb 048h,032h,049h,032h,04ah,036h,047h,032h,049h,034h,048h,036h,040h,032h,0b5h	; b65f  H2I2J6G2I4H6@2.

; ======================================================================
; CODIGO 0xb66e..0xb67c  (14 bytes)
; ======================================================================


pinta_silvia:		; La figura L en el grupo 0, blanca
	push bc			;b66e
	call por_cuatro		;b66f
	ld de,00000h		;b672   ; grupo 0
	ld a,00fh		;b675
	call figura_sprites		;b677   ; sin perder B
	pop bc			;b67a
	ret			;b67b

; ----------------------------------------------------------------------
; DATOS resto_fuente_2: "L", retorno de carro y "CL": otro resto del texto del
;   programa
;   0xb67c..0xb680  (4 bytes)
DATA_resto_fuente_2:
	defb 04ch,00dh,043h,04ch	; b67c

; ----------------------------------------------------------------------
; DATOS figuras_enemigos: Figuras 19 a 3B: patadas de Jackie y los tres
;   enemigos, mirando a la derecha
;   0xb680..0xcc00  (5504 bytes)
DATA_figuras_enemigos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,001h,007h,00fh,000h,0e0h,0e0h,0a0h,0f0h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; b680  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,01dh,01bh,03bh,01bh,01dh,00dh,006h,0c0h,0c2h,0cfh,0beh,0b1h,007h,01fh,0fch,002h,002h,00eh,03ch,0f0h,0e0h,080h,000h	; b6a0  ...........;...............<....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,009h,007h,008h,00fh,007h,007h,007h,0f8h,0f0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6c0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,007h,006h,006h,006h,00fh,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; b6e0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,00fh,00eh,019h,000h,0e0h,0a0h,0e0h,0c0h,000h,082h,086h,000h,000h,000h,000h,000h,000h,000h,000h	; b700  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,01eh,03dh,003h,00fh,00fh,00fh,00eh,046h,0dch,0d8h,0b0h,0a0h,080h,080h,07fh,000h,000h,000h,000h,000h,000h,000h,0e3h	; b720  ..........=.....F...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,017h,019h,00eh,00fh,007h,007h,003h,0ffh,0fch,0c0h,000h,000h,000h,000h,000h,0feh,0cch,000h,000h,000h,000h,000h,000h	; b740  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,007h,006h,006h,00ch,00ch,01eh,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b760  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,00eh,00ch,018h,018h,030h,000h,000h,000h,01ch,03eh,03ah,03fh,01eh,000h,000h,000h,000h,000h,000h,000h,000h	; b780  ...............0....>:?.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,03eh,03fh,007h,000h,000h,000h,000h,000h,01ch,0ebh,0f7h,0fbh,077h,03bh,037h,03bh,000h,000h,0c0h,0e0h,0e0h,0f7h,0bfh,01ch	; b7a0  ........>?..........w;7;........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,003h,037h,03bh,07fh,0ffh,0fbh,0f1h,0e0h,080h,000h,000h,080h,0e0h,0f8h,0fch,03ch,00ch	; b7c0  ................7;............<.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,001h,001h,001h,003h,006h,000h,080h,080h,080h,080h,080h,000h,000h,01eh,00eh,00ch,00ch,00ch,01eh,007h,000h	; b7e0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,01ch,018h,018h,038h,030h,000h,000h,000h,01ch,03eh,03ah,03fh,01eh,000h,000h,000h,000h,000h,000h,000h,000h	; b800  ..............80....>:?.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,03eh,03fh,007h,000h,000h,000h,000h,000h,01ch,0ebh,0f7h,0fbh,077h,03bh,037h,03bh,000h,000h,0c0h,0e0h,0e0h,0f7h,0bfh,01ch	; b820  ........>?..........w;7;........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,003h,037h,03bh,07fh,0ffh,0fbh,0f1h,0e0h,080h,000h,000h,080h,0e0h,0f8h,0fch,03ch,00ch	; b840  ................7;............<.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,001h,001h,000h,000h,000h,000h,000h,080h,0c0h,0c0h,0e0h,060h,030h,030h,060h,01eh,00eh,00ch,00ch,00ch,01eh,007h,000h	; b860  ....................`00`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,00ch,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b880  ................................
	defb 000h,000h,003h,02ch,0f0h,0d0h,000h,000h,030h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8a0  ...,....0.......................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8c0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8e0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b900  ................................
	defb 000h,000h,000h,000h,010h,0ffh,0d0h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b920  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b940  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b960  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,03eh,03ah,03fh,01eh,01ch	; b980  ...........................>:?..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,001h,000h,000h,000h,000h,000h,000h,000h,083h,0efh,07eh,038h,000h,000h,000h,0ebh,0f7h,0fbh,0f7h,07bh,076h,06eh,074h	; b9a0  ...................~8.......{vnt
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,00fh,06ch,0fch,0ffh,0ffh,0ffh,0c7h,080h,000h	; b9c0  ........................l.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,01eh,038h,078h,070h,0e0h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9e0  .................8xp............
	defb 000h,000h,000h,000h,000h,000h,003h,07fh,000h,000h,000h,000h,009h,07eh,0f4h,0a0h,000h,000h,007h,038h,0c0h,000h,000h,000h,01ch,0e0h,000h,000h,000h,000h,000h,000h	; ba00  .............~.....8............
	defb 0feh,0f8h,0e0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba20  ................................
	defb 000h,000h,000h,0e0h,0f0h,0f8h,018h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba40  .......8........................
	defb 038h,038h,018h,010h,018h,03ch,00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba60  88...<..........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba80  ................................
	defb 080h,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,0fah,0ffh,01ah,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h	; baa0  ................................
	defb 000h,000h,000h,0e0h,0f0h,0f8h,018h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bac0  .......8........................
	defb 038h,038h,018h,010h,018h,03ch,00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bae0  88...<..........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,00eh,00fh,007h,007h,00fh,010h,010h,090h,088h,0cch,088h,018h,02dh,000h,000h,000h,020h,020h,030h,0e0h,0e0h	; bb00  .......................-...  0..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,00fh,00eh,00fh,007h,007h,007h,0adh,0cch,0ech,0fch,01ch,080h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; bb20  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,00fh,007h,00bh,003h,005h,005h,080h,080h,0c0h,0c0h,0c0h,0e0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; bb40  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,00dh,00dh,00ch,018h,038h,01dh,001h,0c0h,0c0h,0c0h,0c0h,080h,080h,0c0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; bb60  .............8..................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,00eh,00fh,007h,007h,00fh,010h,010h,090h,088h,0cch,088h,019h,02dh,000h,000h,000h,080h,080h,0c0h,080h,080h	; bb80  .......................-........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,00fh,00eh,00fh,007h,007h,007h,0adh,0cdh,0ech,0fch,01ch,0c0h,080h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h	; bba0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,00fh,00fh,007h,007h,007h,007h,080h,080h,0c0h,040h,040h,060h,060h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; bbc0  ...................@@```........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,006h,00eh,00eh,00ch,019h,039h,01ch,040h,0c0h,0c0h,0c0h,080h,0c0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbe0  ..............9.@...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc00  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,00eh,00fh,007h,000h,000h,000h,000h,080h,080h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; bc20  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,01bh,03ch,03bh,03ah,01ch,01fh,00fh,000h,000h,0c1h,066h,0d9h,026h,0f8h,0f4h,000h,000h,08eh,030h,0c0h,000h,000h,000h	; bc40  ..........<;:......f.&.....0....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,010h,01fh,00fh,013h,03ch,03fh,011h,00ch,02ch,08ch,0ech,0f6h,07ah,0bbh,0fbh,070h,000h,000h,000h,000h,000h,000h,080h,000h	; bc60  ............<?..,...z..p........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc80  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bca0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,03eh,078h,000h,000h,000h,000h,018h,03ch,07eh,0f7h,000h,000h,000h,000h,000h,001h,006h,008h	; bcc0  ..............>x.....<~.........
	defb 069h,0feh,0deh,0fdh,07bh,001h,000h,000h,0c1h,0f5h,0ffh,0dfh,0ech,0f3h,03fh,00ch,0e1h,0e0h,0fdh,0c2h,03dh,0f4h,0b0h,000h,0b1h,043h,0beh,07eh,0c4h,000h,000h,000h	; bce0  i...{.........?.....=....C.~....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd00  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,010h,008h,004h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd20  ........... ....................
	defb 000h,000h,000h,000h,000h,000h,034h,07eh,001h,002h,001h,003h,007h,00eh,03ch,0f8h,000h,0a0h,040h,0b0h,033h,077h,06dh,0ech,000h,000h,000h,002h,086h,0feh,0f6h,001h	; bd40  ......4~......<...@.3wm.........
	defb 06eh,07eh,03dh,003h,001h,000h,000h,000h,0e0h,0f9h,0e7h,09fh,0feh,078h,000h,000h,0d8h,0c1h,0bfh,07fh,078h,000h,000h,000h,003h,0ffh,0ffh,0c6h,000h,000h,000h,000h	; bd60  n~=..........x......x...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00eh,01dh,01fh,00fh,006h,001h,007h,017h,02eh,02ch,09ch,038h,0f8h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; bd80  ...................,.8..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,00bh,00bh,00bh,00bh,005h,005h,007h,0c0h,080h,040h,080h,080h,040h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; bda0  ..................@..@..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,007h,007h,00bh,00bh,00bh,00dh,01dh,080h,080h,080h,080h,080h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; bdc0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01dh,039h,039h,019h,011h,038h,01dh,001h,0c0h,0c0h,0c0h,0c0h,0c0h,080h,0c0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; bde0  .........99..8..................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,003h,003h,000h,000h,080h,0c0h,040h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; be00  ....................@...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,00fh,00fh,01dh,01bh,03bh,036h,036h,080h,040h,040h,040h,060h,060h,0b0h,0b0h,000h,000h,000h,000h,000h,000h,000h,000h	; be20  .............;66.@@@``..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,037h,037h,01bh,01bh,003h,005h,006h,007h,09ch,08ch,0c0h,0c0h,0e0h,0f0h,070h,038h,000h,000h,000h,000h,000h,000h,000h,000h	; be40  ........77............p8........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00eh,01eh,03ch,018h,030h,01ch,000h,038h,038h,038h,038h,038h,010h,030h,03eh,000h,000h,000h,000h,000h,000h,000h,000h	; be60  ...........<.0..88888.0>........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,003h,003h,000h,000h,080h,0c0h,040h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; be80  ....................@...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,00bh,00bh,00ah,006h,006h,006h,007h,080h,000h,040h,040h,0c0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bea0  ..................@@............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,00bh,005h,006h,003h,003h,003h,003h,000h,080h,0c0h,0c0h,000h,080h,0a0h,0a0h,000h,000h,000h,000h,000h,000h,000h,000h	; bec0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,007h,017h,017h,00ah,007h,007h,0a0h,080h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; bee0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,003h,003h,000h,000h,080h,0c0h,040h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; bf00  ....................@...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,00bh,00bh,00dh,016h,016h,033h,037h,080h,0c0h,0c0h,0c0h,0e0h,0e0h,070h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; bf20  ..............37......p0........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,037h,02fh,00fh,017h,007h,007h,007h,007h,09ch,08ch,0c0h,0c0h,060h,070h,070h,038h,000h,000h,000h,000h,000h,000h,000h,000h	; bf40  ........7/..........`pp8........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00eh,01eh,01ch,03ch,018h,030h,01ch,038h,038h,038h,038h,010h,038h,03eh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf60  ............<.0.8888.8>.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,003h,003h,000h,000h,080h,0c0h,040h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; bf80  ....................@...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,00bh,00bh,00ah,006h,006h,006h,007h,080h,000h,040h,040h,0c0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfa0  ..................@@............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,005h,002h,003h,001h,002h,002h,000h,080h,0c0h,0c0h,000h,0c0h,0c0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; bfc0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,007h,01eh,019h,00ch,006h,0e0h,0c0h,080h,000h,080h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfe0  ................................
	defb 000h,000h,000h,000h,010h,014h,018h,018h,000h,000h,003h,007h,007h,007h,003h,003h,000h,000h,080h,0c0h,040h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; c000  ....................@...........
	defb 00ch,00fh,007h,003h,000h,000h,000h,000h,07bh,0fbh,0fbh,00dh,00dh,005h,005h,00dh,080h,0d0h,0d8h,0deh,0bfh,0a7h,0c1h,0c0h,000h,000h,000h,014h,03ch,0f8h,0c0h,000h	; c020  ........{...................<...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,01fh,01fh,01eh,01eh,01ch,01ch,01ch,0c0h,0c0h,0e0h,0e0h,0e0h,0e0h,0e0h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; c040  .......................`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01ch,038h,038h,078h,030h,020h,070h,07ch,060h,0e0h,0e0h,0e0h,0e0h,040h,060h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h	; c060  .........88x0 p|`....@`.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,003h,003h,000h,000h,0e0h,0e0h,0a0h,0f0h,0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; c080  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,00bh,01bh,016h,016h,016h,006h,006h,080h,060h,070h,0f8h,0f8h,0dch,08eh,087h,000h,000h,000h,000h,000h,000h,000h,000h	; c0a0  .................`p.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,00fh,007h,007h,007h,007h,006h,083h,080h,080h,080h,000h,040h,040h,0e0h,080h,0e0h,0a0h,020h,000h,000h,000h,000h	; c0c0  .....................@@.... ....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,01ch,01ch,038h,010h,020h,070h,01ch,0e0h,0e0h,0e0h,040h,040h,0e0h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0e0  ...........8. p....@@...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,002h,002h,000h,000h,080h,0c0h,040h,020h,0c0h,0d8h,000h,000h,000h,000h,000h,000h,000h,006h	; c100  ....................@ ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,01ah,01ch,01eh,01fh,009h,00ah,00bh,05fh,0dfh,0d0h,0c0h,0c0h,0c0h,000h,040h,0feh,0fch,000h,000h,000h,000h,000h,000h	; c120  ................_......@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,01fh,01fh,01eh,01eh,01eh,00eh,00eh,0c0h,0c0h,0e0h,0e0h,0e0h,0f0h,070h,070h,000h,000h,000h,000h,000h,000h,000h,000h	; c140  ......................pp........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01ch,01ch,01ch,038h,038h,010h,030h,01eh,030h,030h,070h,070h,070h,020h,060h,078h,000h,000h,000h,000h,000h,000h,000h,000h	; c160  ...........88.0.00ppp `x........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,003h,003h,000h,000h,080h,0c0h,040h,0e0h,0c0h,081h,000h,000h,000h,000h,000h,000h,000h,080h	; c180  ....................@...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00bh,01ah,01dh,01bh,01fh,01ch,003h,003h,0a1h,078h,0b9h,0bfh,05fh,0c6h,040h,040h,0c0h,0c0h,080h,080h,000h,000h,000h,000h	; c1a0  .................x.._.@@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,00fh,00eh,00eh,00eh,00eh,00eh,0c0h,0c0h,0e0h,0e0h,0e0h,0e0h,0e0h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; c1c0  .......................`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,01ch,01ch,03ch,038h,010h,038h,01ch,060h,070h,070h,070h,070h,020h,060h,078h,000h,000h,000h,000h,000h,000h,000h,000h	; c1e0  ...........<8.8.`pppp `x........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,007h,003h,01fh,03fh,080h,0c0h,0c0h,0c0h,0c0h,080h,0f0h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h	; c200  ...............?................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07fh,07fh,0efh,0efh,0efh,0cfh,00fh,00fh,0f8h,0fch,0fch,0eeh,0eeh,0eeh,0e4h,0d0h,000h,000h,000h,000h,000h,000h,000h,000h	; c220  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,01fh,01fh,03ch,038h,038h,03ch,01ch,0f8h,0f8h,038h,070h,0f0h,068h,0f8h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; c240  ...........<88<...8p.h..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,00ch,00eh,01ch,030h,000h,000h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c260  ............0...@...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c280  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,003h,001h,005h,00dh,000h,0c0h,0e0h,0a0h,0f0h,0e0h,0c0h,0a0h,000h,000h,000h,000h,000h,000h,000h,000h	; c2a0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00dh,00eh,00dh,01dh,01dh,01bh,02dh,02dh,0a0h,0e0h,0a1h,0a7h,0beh,078h,080h,0f8h,000h,0c0h,0c0h,080h,000h,000h,000h,000h	; c2c0  ..............--.....x..........
	defb 000h,000h,000h,001h,001h,003h,002h,001h,036h,03bh,01bh,05ch,0efh,077h,01fh,006h,0f8h,038h,038h,038h,010h,038h,03eh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2e0  ........6;.\.w...888.8>.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c300  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c320  ................................
	defb 000h,000h,000h,000h,000h,000h,037h,04ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,000h,000h,000h,000h,000h,000h,004h,0c4h	; c340  ......7J........................
	defb 03dh,06fh,07eh,07dh,03bh,000h,000h,000h,0e3h,01fh,0e3h,0dfh,0e0h,0ffh,03fh,000h,0e0h,0dfh,0ffh,0bfh,040h,0f0h,0f0h,060h,035h,0c5h,0fbh,0ffh,01ah,000h,000h,000h	; c360  =o~};.........?.....@..`5.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c380  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3a0  ................................
	defb 01eh,01fh,019h,000h,000h,008h,03dh,06eh,000h,080h,0c0h,0c0h,0c0h,0c0h,020h,0ddh,000h,000h,000h,000h,000h,001h,007h,09fh,000h,000h,000h,000h,002h,0f2h,0feh,0f4h	; c3c0  ......=n...... .................
	defb 07fh,07eh,03dh,001h,000h,000h,000h,000h,0fbh,01dh,0e3h,0ffh,0fch,000h,000h,000h,0b8h,0bfh,0bfh,07fh,0e0h,000h,000h,000h,001h,0c1h,0fbh,0ffh,01ah,000h,000h,000h	; c3e0  .~=.............................
	defb 000h,000h,000h,000h,001h,003h,007h,007h,000h,000h,000h,000h,080h,0c0h,060h,0cch,000h,000h,000h,000h,018h,078h,038h,070h,000h,000h,000h,000h,000h,000h,000h,000h	; c400  ..............`......x8p........
	defb 003h,001h,000h,001h,001h,003h,002h,003h,0dfh,0efh,0ech,010h,06dh,06fh,0dfh,0dfh,0e0h,0c0h,00fh,07fh,0feh,0f0h,0c0h,000h,00eh,0fch,0f8h,0d0h,000h,000h,000h,000h	; c420  ............mo..................
	defb 003h,003h,000h,000h,000h,000h,000h,000h,0beh,07ch,07ch,038h,038h,038h,038h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c440  .........||88888................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,038h,038h,038h,070h,070h,020h,070h,07ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c460  ........888pp p|................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c480  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,033h,000h,000h,000h,000h,000h,000h,000h,0ceh,000h,000h,000h,000h,000h,000h,000h,000h	; c4a0  ...............3................
	defb 000h,000h,000h,001h,001h,000h,000h,000h,00fh,07fh,0f8h,0f7h,0e9h,0ech,0f6h,076h,0ffh,0ffh,03bh,0deh,0e8h,0e0h,070h,070h,000h,000h,000h,000h,000h,000h,000h,000h	; c4c0  ...............v..;...pp........
	defb 000h,000h,000h,001h,003h,003h,006h,007h,077h,077h,0f3h,0e3h,0c1h,083h,001h,080h,030h,038h,098h,09ch,00ch,08ch,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4e0  ........ww......08..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,003h,000h,000h,000h,000h,080h,0c0h,060h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; c500  ......................`.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,007h,007h,007h,00bh,00bh,080h,080h,0c0h,0c0h,0e0h,0b8h,09eh,086h,000h,000h,000h,000h,000h,000h,000h,000h	; c520  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,007h,007h,003h,003h,003h,001h,080h,0bch,0beh,0b6h,08eh,084h,084h,087h,000h,000h,000h,000h,000h,000h,000h,000h	; c540  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,003h,003h,003h,006h,007h,080h,080h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; c560  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,003h,000h,000h,000h,000h,080h,0c0h,060h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; c580  ......................`.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,007h,007h,005h,001h,001h,080h,080h,0c0h,0c0h,0c0h,0c0h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; c5a0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,002h,007h,007h,003h,003h,003h,003h,0c0h,0c0h,040h,060h,060h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5c0  ..................@``...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,006h,006h,00dh,00dh,019h,031h,00ch,080h,080h,080h,080h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5e0  ..............1.................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,003h,000h,000h,000h,000h,080h,0c0h,060h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; c600  ......................`.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,007h,00eh,00dh,00dh,00dh,080h,080h,0c0h,0c0h,0c0h,098h,0beh,086h,000h,000h,000h,000h,000h,000h,000h,000h	; c620  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,003h,005h,006h,003h,000h,003h,003h,000h,0bch,0beh,076h,0ceh,006h,086h,087h,000h,000h,000h,000h,000h,000h,000h,080h	; c640  ...................v............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,006h,007h,080h,080h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; c660  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,003h,000h,000h,000h,000h,080h,0c0h,060h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; c680  ......................`.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,007h,007h,005h,001h,001h,080h,080h,0c0h,0c0h,0c0h,0c0h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; c6a0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,002h,007h,007h,003h,003h,001h,001h,0c0h,0c0h,040h,060h,060h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c6c0  ..................@``...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,005h,005h,003h,00bh,009h,019h,031h,00ch,080h,080h,080h,080h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c6e0  ..............1.................
	defb 000h,000h,000h,000h,000h,001h,001h,000h,034h,07fh,037h,067h,0c7h,0c3h,0e7h,0fdh,000h,0e0h,0dfh,040h,0e0h,0c0h,080h,060h,000h,000h,080h,000h,000h,000h,000h,000h	; c700  ........4.7g.......@...`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,03eh,01fh,00eh,00fh,006h,007h,006h,006h,0f0h,070h,0f0h,058h,098h,01ch,08fh,0c7h,000h,000h,000h,000h,000h,000h,000h,000h	; c720  ........>........p.X............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,00eh,00eh,00eh,00eh,006h,006h,0c0h,0c0h,0c0h,060h,060h,060h,030h,070h,000h,000h,000h,000h,000h,000h,000h,000h	; c740  ...................```0p........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,006h,006h,00eh,00ch,00ch,01ch,00eh,070h,060h,060h,060h,060h,020h,020h,078h,000h,000h,000h,000h,000h,000h,000h,000h	; c760  ................p````  x........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,003h,003h,007h,000h,080h,0c0h,040h,0e8h,0ceh,09eh,0fch,000h,000h,000h,000h,000h,000h,000h,000h	; c780  ...................@............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,00eh,00fh,007h,007h,007h,007h,0f6h,00ah,0c2h,0c1h,021h,0b0h,030h,0c0h,000h,000h,000h,000h,000h,080h,080h,040h	; c7a0  ....................!.0........@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,00eh,00eh,00eh,00eh,006h,006h,0c0h,0c0h,0c0h,060h,060h,060h,030h,070h,040h,020h,020h,000h,000h,000h,000h,000h	; c7c0  ...................```0p@  .....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,006h,006h,00eh,00ch,00ch,01ch,00eh,070h,060h,060h,060h,060h,020h,020h,078h,000h,000h,000h,000h,000h,000h,000h,000h	; c7e0  ................p````  x........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,001h,000h,0c3h,0c7h,0e0h,0f0h,070h,0f0h,0e0h,0e0h,0f8h,0fch,000h,000h,000h,000h,000h,000h,000h,000h	; c800  ..................p.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,067h,036h,03eh,01fh,01bh,00bh,003h,007h,03ch,0deh,0c6h,07ah,09eh,0e6h,0f0h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h	; c820  ........g6>.....<..z............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,007h,00fh,00fh,00eh,00eh,01ch,01ch,0f8h,0f8h,078h,078h,078h,038h,038h,03ch,000h,000h,000h,000h,000h,000h,000h,000h	; c840  ..................xxx88<........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,00eh,00ch,00ch,00ch,00ch,01eh,03ch,01eh,00eh,00eh,007h,003h,001h,007h,00fh,000h,000h,080h,000h,000h,080h,080h,000h	; c860  ...............<................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,002h,007h,003h,001h,001h,003h,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,0e0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; c880  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,005h,005h,00dh,01dh,071h,061h,0f0h,0b8h,0d8h,0dch,0ech,0ech,0ech,0ech,000h,000h,000h,000h,000h,000h,000h,000h	; c8a0  ..............qa................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,007h,00fh,00eh,01ch,018h,0e8h,0d8h,0d8h,0c0h,0a0h,060h,0e0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; c8c0  .....................`..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01ch,01ch,018h,018h,018h,008h,01ch,07ch,070h,070h,038h,018h,00ch,00eh,03ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c8e0  ...............|pp8...<.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,002h,007h,003h,001h,001h,001h,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,0e0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; c900  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,001h,001h,000h,000h,0f0h,070h,070h,060h,060h,060h,0e0h,0d0h,000h,000h,000h,000h,000h,000h,000h,000h	; c920  .................pp```..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,000h,001h,001h,005h,005h,0d0h,0a0h,040h,0c0h,0c0h,080h,080h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; c940  ..................@.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,001h,0c0h,0c0h,0c0h,0e8h,068h,020h,070h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; c960  ....................h p.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,002h,007h,003h,001h,001h,003h,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,0e0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; c980  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,007h,007h,00eh,01dh,071h,061h,0f0h,0b8h,068h,06ch,0ech,0ech,0e8h,0e8h,000h,000h,000h,000h,000h,000h,000h,000h	; c9a0  ..............qa..hl............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,002h,006h,00eh,00eh,01ch,018h,0f0h,0f0h,0e8h,0e0h,0e0h,0e0h,0f0h,070h,000h,000h,000h,000h,000h,000h,000h,000h	; c9c0  .......................p........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01ch,01ch,018h,018h,008h,01ch,07ch,000h,078h,038h,018h,01ch,00ch,006h,00fh,01ch,000h,000h,000h,000h,000h,000h,000h,000h	; c9e0  ..............|.x8..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,002h,007h,003h,001h,001h,001h,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,0e0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; ca00  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,001h,001h,000h,000h,0f0h,070h,060h,060h,060h,060h,0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; ca20  .................p````..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,002h,003h,003h,003h,007h,0c0h,0a0h,0a0h,040h,0c0h,080h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; ca40  ...................@...@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,003h,001h,000h,000h,001h,000h,000h,080h,080h,0c0h,0e0h,038h,098h,030h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; ca60  ....................8.0`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,002h,007h,003h,001h,003h,000h,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; ca80  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,045h,0cbh,0f3h,03fh,04ch,030h,001h,006h,0f0h,0f0h,0b8h,078h,0f8h,0f8h,0f8h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; caa0  ........E..?L0.....x............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00dh,01bh,013h,037h,036h,017h,003h,001h,0f0h,0e0h,080h,000h,000h,000h,0b0h,0b0h,000h,000h,000h,000h,000h,000h,000h,000h	; cac0  ...........76...................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,001h,000h,000h,0d0h,0d0h,040h,0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cae0  ..................@.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,030h,030h,01ch,03eh,02eh,07eh,03ch,01ch,03eh,07fh,000h,000h,000h,000h,000h,000h,000h,0c0h	; cb00  ............. 00.>.~<.>.........
	defb 000h,000h,000h,000h,000h,080h,0e7h,07fh,030h,01dh,00fh,007h,003h,070h,0feh,0ffh,07fh,0f2h,0ech,0efh,033h,01ch,03fh,0ffh,0c0h,0e0h,060h,0e0h,0e0h,0e0h,000h,000h	; cb20  ........0....p......3.?...`.....
	defb 030h,000h,000h,000h,000h,000h,000h,000h,00fh,003h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,077h,007h,017h,01bh,00bh,009h,000h,000h,080h,080h,0c0h,0c0h,0c0h,0c0h	; cb40  0.................w.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h	; cb60  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,002h,007h,003h,001h,001h,007h,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,0f0h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h	; cb80  ................................
	defb 000h,000h,000h,007h,07fh,070h,020h,000h,01fh,07fh,0ffh,0e3h,001h,001h,000h,000h,0ech,0f4h,0f6h,0f0h,0f0h,0e0h,0e0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; cba0  .....p .........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,002h,006h,007h,006h,003h,003h,0f0h,0f0h,0e0h,0e0h,060h,070h,030h,038h,000h,000h,000h,000h,000h,000h,000h,000h	; cbc0  ....................`p08........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,001h,000h,000h,000h,01ch,08ch,0c6h,0c3h,081h,001h,001h,000h,000h,000h,000h,080h,000h,000h,000h,000h	; cbe0  ................................

; ----------------------------------------------------------------------
; DATOS figuras_izquierda: Figuras 3C a 77: las mismas del reves, y en el
;   sitio de las que no van al reves, la puerta (53 y 54), Jackie atropellado
;   (6C) y las motos (72 a 75)
;   0xcc00..0xe800  (7168 bytes)
DATA_figuras_izquierda:
	defb 000h,000h,000h,000h,000h,020h,07fh,07fh,001h,003h,002h,007h,003h,00dh,0ffh,0ffh,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,0f0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; cc00  ..... ..........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,003h,003h,000h,001h,001h,001h,000h,0b8h,018h,0f8h,078h,098h,0e0h,0e0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; cc20  ...................x............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,003h,003h,007h,0f0h,0f0h,0e0h,0e0h,0d0h,0b0h,0b0h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; cc40  .......................`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,003h,003h,003h,003h,003h,003h,00fh,0a0h,0b0h,030h,030h,018h,01ch,0b8h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; cc60  ..................00............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,002h,007h,063h,061h,059h,03bh,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,0e0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; cc80  ............caY;................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,05ah,02dh,02fh,017h,006h,001h,001h,001h,0f0h,0f0h,0e0h,0a0h,060h,0e0h,0e0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; cca0  ........Z-/.........`...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,003h,003h,003h,003h,007h,0f0h,0f0h,0e0h,0e0h,0d0h,0b0h,0b0h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; ccc0  .......................`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,003h,003h,003h,003h,003h,003h,00fh,0a0h,0b0h,030h,030h,018h,01ch,0b8h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; cce0  ..................00............
	defb 000h,000h,000h,000h,000h,060h,07fh,07fh,001h,003h,002h,007h,003h,001h,00fh,0ffh,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,0e0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; cd00  .....`..........................
	defb 001h,000h,000h,000h,000h,000h,000h,000h,0ffh,003h,003h,001h,001h,001h,001h,003h,0f0h,0f8h,0f8h,0f8h,0f0h,0f0h,0f0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; cd20  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,007h,007h,007h,007h,00eh,0f8h,0f8h,0b8h,0b0h,0b0h,070h,060h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; cd40  .....................p`.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,006h,006h,006h,006h,007h,01fh,060h,070h,030h,030h,018h,01ch,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cd60  ................`p00..8.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cd80  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,00bh,01fh,00fh,007h,007h,000h,000h,080h,080h,080h,000h,080h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; cda0  ................................
	defb 001h,001h,000h,000h,000h,000h,000h,000h,083h,09bh,061h,07fh,007h,000h,00ch,03bh,0e0h,0d0h,0d0h,0d0h,0b8h,078h,0f8h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; cdc0  ..........a....;.....x..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,037h,02fh,017h,019h,018h,00ch,03ch,000h,0e0h,000h,0c0h,0f0h,038h,018h,030h,070h,000h,000h,000h,000h,000h,000h,000h,000h	; cde0  ........7/....<.....8.0p........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce00  ................................
	defb 000h,000h,000h,000h,000h,000h,003h,00eh,000h,000h,000h,000h,00eh,0ffh,08fh,07fh,000h,000h,000h,000h,000h,0f8h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,080h	; ce20  ................................
	defb 01dh,03bh,037h,06fh,0ceh,01ch,018h,070h,0ffh,0feh,0c0h,000h,000h,003h,01fh,018h,0ffh,07fh,03fh,07fh,0f9h,0e8h,0b0h,0e0h,080h,0c0h,0f8h,0f8h,0f4h,0fch,07ch,038h	; ce40  .;7o...p..........?...........|8
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce60  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ce80  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cea0  ................................
	defb 000h,000h,000h,000h,000h,000h,040h,061h,000h,000h,000h,000h,000h,000h,002h,0c7h,000h,000h,000h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,000h,000h,000h,008h	; cec0  ......@a........................
	defb 0bfh,0c0h,07fh,07fh,023h,000h,000h,000h,0f8h,03fh,0ffh,0ffh,007h,008h,01fh,019h,007h,0ffh,0ffh,0ffh,0cfh,03fh,0f8h,0e0h,09eh,0fbh,0ffh,0ffh,09eh,000h,000h,000h	; cee0  ....#....?...........?..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf00  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf20  ................................
	defb 000h,000h,000h,040h,040h,07eh,0bfh,08fh,000h,000h,000h,000h,000h,000h,080h,0e3h,0c0h,0e0h,0c0h,0c0h,0c0h,0e0h,07ch,03fh,000h,000h,000h,000h,000h,008h,01eh,0bbh	; cf40  ...@@~................|?........
	defb 0c1h,0feh,0bfh,006h,000h,000h,000h,000h,0fbh,01dh,0fdh,0feh,07fh,007h,000h,000h,08fh,0bfh,0ddh,0e3h,07fh,09fh,000h,000h,0ffh,0ffh,0deh,080h,080h,000h,000h,000h	; cf60  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf80  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cfa0  ................................
	defb 000h,000h,000h,000h,000h,000h,003h,007h,003h,00fh,01fh,03fh,07fh,0fah,0f4h,0cch,0c0h,0f0h,0f8h,0feh,0ffh,03fh,00fh,01fh,000h,000h,000h,000h,000h,000h,080h,080h	; cfc0  ...........?.........?..........
	defb 01fh,018h,01bh,013h,016h,006h,002h,000h,038h,0e0h,080h,000h,000h,000h,000h,000h,03fh,039h,077h,062h,063h,031h,038h,018h,080h,0c0h,0e0h,0e0h,0e0h,0c0h,030h,030h	; cfe0  ........8.......?9wbc18.......00
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d000  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,003h,000h,0cfh,000h,000h,000h,000h,000h,080h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d020  ................................
	defb 003h,003h,003h,001h,000h,000h,000h,000h,0ffh,0ffh,07fh,0ffh,05fh,01eh,01ch,039h,0c0h,0f8h,0fch,0feh,0feh,05ch,0dch,0b8h,000h,000h,000h,000h,000h,000h,000h,000h	; d040  ............_..9.....\..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,03bh,033h,063h,063h,0c2h,0c7h,00eh,000h,0b8h,030h,038h,01ch,00eh,003h,001h,007h,000h,000h,000h,000h,000h,000h,080h,080h	; d060  ........;3cc.....08.............
	defb 000h,000h,000h,000h,002h,006h,006h,007h,007h,00fh,00fh,00fh,00fh,007h,00fh,01fh,000h,080h,080h,080h,080h,000h,0c0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; d080  ................................
	defb 003h,001h,000h,000h,000h,000h,000h,000h,0bfh,0ffh,0e7h,007h,003h,003h,003h,003h,0e0h,0f0h,0d8h,0d8h,0c0h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; d0a0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,00bh,01bh,01bh,037h,037h,037h,037h,0c0h,0c0h,0c0h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0c0  ............7777................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,03bh,013h,01bh,01bh,03bh,061h,003h,00fh,000h,080h,080h,000h,000h,000h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; d0e0  ........;...;a..................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,070h,0f8h,0e8h,0fch,078h,070h,0f8h,0fch,000h,000h,000h,000h,000h,000h,00ch,00ch,000h,000h,000h,000h,000h,000h,000h,000h	; d100  ........p...xp..................
	defb 002h,002h,001h,000h,000h,000h,000h,000h,0feh,0ffh,073h,078h,078h,0f8h,0ffh,0bfh,03ch,070h,0e0h,000h,000h,01ch,0ffh,0ffh,000h,000h,000h,000h,000h,002h,0ceh,0fch	; d120  ..........sxx...<p..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0dfh,060h,070h,070h,070h,070h,070h,070h,086h,000h,000h,000h,000h,000h,000h,000h,018h,000h,000h,000h,000h,000h,000h,000h	; d140  .........`pppppp................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,070h,070h,030h,020h,020h,030h,078h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d160  ........pp0  0xx................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,007h,00eh,00fh,000h,000h,000h,000h,000h,080h,0c0h,0c0h	; d180  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,002h,00dh,00eh,007h,001h,000h,00fh,03eh,0bch,07ch,074h,0ech,0d8h,020h,080h,000h,000h,000h,000h,000h,000h,000h	; d1a0  .................>.|t.. ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,00bh,007h,017h,017h,036h,0e0h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d1c0  ...............6................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,036h,037h,037h,026h,066h,062h,0c7h,09ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d1e0  ........677&fb..................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,000h,000h,000h,000h,000h,000h,000h,000h	; d200  ................................
	defb 000h,000h,000h,000h,000h,000h,006h,00dh,000h,000h,000h,000h,000h,09fh,07fh,0ffh,018h,037h,074h,070h,03ch,0deh,0eeh,0ffh,080h,080h,000h,000h,000h,000h,010h,070h	; d220  .................7tp<..........p
	defb 013h,0efh,05ch,018h,030h,070h,0c0h,000h,0e3h,000h,000h,000h,000h,000h,000h,000h,0ffh,01fh,000h,000h,000h,000h,000h,000h,0f8h,0ech,0fch,078h,000h,000h,000h,000h	; d240  ..\.0p.....................x....
	defb 000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d260  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,060h	; d280  ..............................@`
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,000h,003h,007h,007h,0feh,0fch,0f8h,0e0h,0f0h,090h,0a8h,06ch,0c0h,000h,000h,000h	; d2a0  ...........................l....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,007h,003h,000h,000h,000h,000h,000h,080h,0c0h,0f0h,0fch,073h,03fh,03fh,01fh,000h,000h,000h,0f8h,0fch,0cch,086h,0e3h	; d2c0  ....................s??.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h,0fbh,0d0h,0f0h,060h,000h,000h,000h,000h	; d2e0  ...........................`....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,002h,007h,003h,001h,001h,003h,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; d300  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,002h,001h,001h,006h,007h,000h,001h,0f0h,0f0h,070h,038h,0f8h,0f8h,000h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; d320  ..................p8............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; d340  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,003h,0e0h,0e0h,0d0h,0d8h,0dch,04ch,0e8h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; d360  .....................L..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,080h,0bfh,0b0h,0afh,0a8h,0a8h,0a8h,0ffh,001h,0fdh,00dh,0f5h,015h,015h,015h	; d380  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0a8h,0afh,0b0h,0bfh,080h,0bfh,0a0h,0a0h,015h,0f5h,00dh,0fdh,001h,0fdh,005h,035h	; d3a0  ...............................5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0a0h,0a0h,0bfh,080h,0bfh,0b0h,0afh,0a8h,035h,005h,0fdh,001h,0fdh,00dh,0f5h,015h	; d3c0  ........................5.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0a8h,0a8h,0a8h,0afh,0b0h,0bfh,080h,0ffh,015h,015h,015h,0f5h,00dh,0fdh,001h,0ffh	; d3e0  ................................
	defb 0ffh,080h,0bfh,0b0h,0afh,0a8h,0a8h,0a8h,0ffh,001h,0fdh,00dh,0f5h,015h,015h,015h,0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,001h,001h,001h,001h,001h,001h,001h	; d400  ................................
	defb 0a8h,0afh,0b0h,0bfh,080h,0bfh,0a0h,0ach,015h,0f5h,00dh,0fdh,001h,0fdh,005h,005h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; d420  ................................
	defb 0ach,0a0h,0bfh,080h,0bfh,0b0h,0afh,0a8h,005h,005h,0fdh,001h,0fdh,00dh,0f5h,015h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; d440  ................................
	defb 0a8h,0a8h,0a8h,0afh,0b0h,0bfh,080h,0ffh,015h,015h,015h,0f5h,00dh,0fdh,001h,0ffh,000h,000h,0e0h,01eh,001h,000h,000h,0ffh,001h,001h,001h,001h,0e1h,01fh,001h,0ffh	; d460  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,007h,005h,00fh,007h,003h,001h,000h,000h,080h,0c0h,0c0h,080h,0e0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; d480  ................................
	defb 040h,040h,070h,03ch,00fh,007h,001h,000h,003h,043h,0f3h,07dh,08dh,0e0h,0f8h,03fh,0f0h,0b8h,0d8h,0dch,0d8h,0b8h,0b0h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; d4a0  @@p<.....C.}...?.......`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,00fh,003h,000h,000h,000h,000h,000h,060h,090h,0e0h,010h,0f0h,0e0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; d4c0  ................`...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0c0h,0c0h,0c0h,0e0h,060h,060h,060h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; d4e0  ....................```.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,005h,007h,003h,000h,041h,061h,000h,000h,080h,080h,0c0h,0f0h,070h,098h,000h,000h,000h,000h,000h,000h,000h,000h	; d500  ..............Aa......p.........
	defb 000h,000h,000h,000h,000h,000h,000h,0c7h,062h,03bh,01bh,00dh,005h,001h,001h,0feh,0f8h,078h,0bch,0c0h,0f0h,0f0h,0f0h,070h,000h,000h,000h,000h,000h,000h,000h,000h	; d520  ........b;.......x.....p........
	defb 07fh,033h,000h,000h,000h,000h,000h,000h,0ffh,03fh,003h,000h,000h,000h,000h,000h,0f0h,0e8h,098h,070h,0f0h,0e0h,0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; d540  .3.......?.........p............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e0h,0e0h,060h,060h,030h,030h,078h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; d560  ..................``00x.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,038h,07ch,05ch,0fch,078h,000h,000h,020h,070h,030h,018h,018h,00ch,000h,000h,000h,000h,000h,000h,000h,000h	; d580  ...........8|\.x.. p0...........
	defb 000h,000h,003h,007h,007h,0efh,0fdh,038h,038h,0d7h,0efh,0dfh,0eeh,0dch,0ech,0dch,07ch,0fch,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5a0  .......88.......|...............
	defb 000h,000h,001h,007h,01fh,03fh,03ch,030h,0ech,0dch,0feh,0ffh,0dfh,08fh,007h,001h,000h,000h,000h,000h,080h,080h,080h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; d5c0  .....?<0........................
	defb 078h,070h,030h,030h,030h,078h,0e0h,000h,000h,001h,001h,001h,001h,001h,000h,000h,0c0h,0c0h,0c0h,080h,080h,080h,0c0h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; d5e0  xp000x.................`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,038h,07ch,05ch,0fch,078h,000h,000h,010h,038h,018h,018h,01ch,00ch,000h,000h,000h,000h,000h,000h,000h,000h	; d600  ...........8|\.x...8............
	defb 000h,000h,003h,007h,007h,0efh,0fdh,038h,038h,0d7h,0efh,0dfh,0eeh,0dch,0ech,0dch,07ch,0fch,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d620  .......88.......|...............
	defb 000h,000h,001h,007h,01fh,03fh,03ch,030h,0ech,0dch,0feh,0ffh,0dfh,08fh,007h,001h,000h,000h,000h,000h,080h,080h,080h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; d640  .....?<0........................
	defb 078h,070h,030h,030h,030h,078h,0e0h,000h,001h,003h,003h,007h,006h,00ch,00ch,006h,0c0h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d660  xp000x..........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; d680  .......................0........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,003h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,034h,00fh,00bh,000h,000h	; d6a0  ...........................4....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d6c0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d6e0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d700  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,008h,0ffh,00bh,000h	; d720  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d740  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d760  ................................
	defb 000h,000h,038h,07ch,05ch,0fch,078h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,060h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; d780  ..8|\.x8..............`.........
	defb 0d7h,0efh,0dfh,0efh,0deh,06eh,076h,02eh,000h,0c1h,0f7h,07eh,01ch,000h,000h,000h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d7a0  .....nv....~....................
	defb 036h,03fh,0ffh,0ffh,0ffh,0e3h,001h,000h,000h,000h,000h,080h,0c0h,0e0h,0f0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d7c0  6?..............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,078h,01ch,01eh,00eh,007h,001h,001h,000h,000h,000h,000h,000h,000h,080h,0c0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; d7e0  ........x.......................
	defb 038h,007h,000h,000h,000h,000h,000h,000h,000h,000h,0e0h,01ch,003h,000h,000h,000h,000h,000h,000h,000h,090h,07eh,02fh,005h,000h,000h,000h,000h,000h,000h,0c0h,0feh	; d800  8....................~/.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,01fh,007h,001h,000h,000h,000h,000h	; d820  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,01fh,018h,01ch	; d840  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,01ch,018h,008h,018h,03ch,070h,000h	; d860  .............................<p.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d880  ................................
	defb 000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,05fh,0ffh,058h,000h,000h,000h,000h,001h,0ffh,0ffh,00fh,000h,000h,000h,000h	; d8a0  ................._.X............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,01fh,018h,01ch	; d8c0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,01ch,018h,008h,018h,03ch,070h,000h	; d8e0  .............................<p.
	defb 000h,000h,000h,004h,004h,00ch,007h,007h,008h,008h,009h,011h,033h,011h,018h,0b4h,000h,0e0h,0f0h,070h,0f0h,0e0h,0e0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; d900  ............3......p............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0b5h,033h,037h,03fh,038h,001h,003h,001h,0f0h,0f0h,0f0h,070h,0f0h,0e0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; d920  .........37?8......p............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,003h,003h,007h,007h,007h,0f0h,0f0h,0f0h,0e0h,0d0h,0c0h,0a0h,0a0h,000h,000h,000h,000h,000h,000h,000h,000h	; d940  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,001h,001h,003h,00fh,060h,0b0h,0b0h,030h,018h,01ch,0b8h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; d960  ................`..0............
	defb 000h,000h,000h,001h,001h,003h,001h,001h,008h,008h,009h,011h,033h,011h,098h,0b4h,000h,0e0h,0f0h,070h,0f0h,0e0h,0e0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; d980  ............3......p............
	defb 001h,000h,000h,000h,000h,000h,000h,000h,0b5h,0b3h,037h,03fh,038h,003h,001h,003h,0f0h,0f0h,0f0h,070h,0f0h,0e0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; d9a0  ..........7?8......p............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,002h,002h,006h,006h,006h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; d9c0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,003h,003h,003h,001h,003h,00fh,000h,0e0h,060h,070h,070h,030h,098h,09ch,038h,000h,000h,000h,000h,000h,000h,000h,000h	; d9e0  .................`pp0..8........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da00  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,001h,000h,000h,000h,0e0h,0f0h,070h,0f0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; da20  .....................p..........
	defb 000h,000h,071h,00ch,003h,000h,000h,000h,000h,000h,083h,066h,09bh,064h,01fh,02fh,0e0h,0d8h,03ch,0dch,05ch,038h,0f8h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; da40  ..q........f.d./..<.\8..........
	defb 000h,000h,000h,000h,000h,000h,001h,000h,034h,031h,037h,06fh,05eh,0ddh,0dfh,00eh,008h,0f8h,0f0h,0c8h,03ch,0fch,088h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; da60  ........417o^.......<..0........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da80  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; daa0  ................................
	defb 000h,000h,000h,000h,000h,080h,060h,010h,000h,000h,000h,000h,018h,03ch,07eh,0efh,000h,000h,000h,000h,000h,080h,07ch,01eh,000h,000h,000h,000h,000h,000h,000h,000h	; dac0  ......`......<~.......|.........
	defb 08dh,0c2h,07dh,07eh,023h,000h,000h,000h,087h,007h,0bfh,043h,0bch,02fh,00dh,000h,083h,0afh,0ffh,0fbh,037h,0cfh,0fch,030h,096h,07fh,07bh,0bfh,0deh,080h,000h,000h	; dae0  ..}~#......C./......7..0..{.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db00  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,008h,010h,020h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; db20  ...................... @........
	defb 000h,000h,000h,040h,061h,07fh,06fh,080h,000h,005h,002h,00dh,0cch,0eeh,0b6h,037h,080h,040h,080h,0c0h,0e0h,070h,03ch,01fh,000h,000h,000h,000h,000h,000h,02ch,07eh	; db40  ...@a.o........7.@...p<.......,~
	defb 0c0h,0ffh,0ffh,063h,000h,000h,000h,000h,01bh,083h,0fdh,0feh,01eh,000h,000h,000h,007h,09fh,0e7h,0f9h,07fh,01eh,000h,000h,076h,07eh,0bch,0c0h,080h,000h,000h,000h	; db60  ...c....................v~......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0e0h,0e8h,074h,034h,039h,01ch,01fh,00fh,000h,000h,070h,0b8h,0f8h,0f0h,060h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; db80  ..........t49.....p...`.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,001h,002h,001h,001h,002h,000h,001h,0e0h,0d0h,0d0h,0d0h,0d0h,0a0h,0a0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; dba0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,003h,003h,003h,0e0h,0e0h,0e0h,0d0h,0d0h,0d0h,0b0h,0b8h,000h,000h,000h,000h,000h,000h,000h,000h	; dbc0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,001h,003h,00fh,0b8h,09ch,09ch,098h,088h,01ch,0b8h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; dbe0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,002h,007h,003h,001h,000h,000h,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; dc00  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,002h,002h,006h,006h,00dh,00dh,020h,0f0h,0f0h,0b8h,0d8h,0dch,06ch,06ch,000h,000h,000h,000h,000h,000h,000h,000h	; dc20  ................ .....ll........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,039h,031h,003h,003h,007h,00fh,00eh,01ch,0ech,0ech,0d8h,0d8h,0c0h,0a0h,060h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; dc40  ........91............`.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01ch,01ch,01ch,01ch,01ch,008h,00ch,07ch,0f0h,070h,078h,03ch,018h,00ch,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc60  ...............|.px<..8.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,002h,007h,003h,001h,000h,000h,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; dc80  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,002h,002h,003h,003h,001h,000h,020h,0d0h,0d0h,050h,060h,060h,060h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; dca0  ................ ..P```.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,000h,001h,005h,005h,0c0h,0d0h,0a0h,060h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; dcc0  ...................`............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,005h,001h,000h,000h,000h,000h,000h,003h,0c0h,0c0h,0e0h,0e8h,0e8h,050h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; dce0  .....................P..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,002h,007h,003h,001h,000h,000h,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; dd00  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,003h,007h,007h,00eh,00ch,020h,0d0h,0d0h,0b0h,068h,068h,0cch,0ech,000h,000h,000h,000h,000h,000h,000h,000h	; dd20  ................ ...hh..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,039h,031h,003h,003h,006h,00eh,00eh,01ch,0ech,0f4h,0f0h,0e8h,0e0h,0e0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; dd40  ........91......................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01ch,01dh,01ch,01ch,008h,01ch,07ch,000h,0f0h,070h,078h,038h,03ch,018h,00ch,038h,000h,000h,000h,000h,000h,000h,000h,000h	; dd60  ..............|..px8<..8........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,002h,007h,003h,001h,000h,000h,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; dd80  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,002h,002h,003h,003h,001h,000h,020h,0d0h,0d0h,050h,060h,060h,060h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; dda0  ................ ..P```.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,000h,003h,003h,007h,0c0h,0c0h,0a0h,040h,0c0h,080h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; ddc0  ...................@..@@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,003h,001h,000h,001h,000h,003h,000h,080h,0c0h,0e0h,0e0h,078h,098h,030h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; dde0  ....................x.0`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,002h,007h,003h,001h,000h,000h,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,000h,000h,000h,000h,008h,028h,018h,018h	; de00  .............................(..
	defb 000h,000h,000h,028h,03ch,01fh,003h,000h,001h,00bh,01bh,07bh,0fdh,0e5h,083h,003h,0deh,0dfh,0dfh,0b0h,0b0h,0a0h,0a0h,0b0h,030h,0f0h,0e0h,0c0h,000h,000h,000h,000h	; de20  ...(<......{............0.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,007h,007h,007h,007h,007h,006h,0f0h,0f8h,0f8h,078h,078h,038h,038h,038h,000h,000h,000h,000h,000h,000h,000h,000h	; de40  ...................xx888........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,007h,007h,007h,007h,002h,006h,01fh,038h,01ch,01ch,01eh,00ch,004h,00eh,03eh,000h,000h,000h,000h,000h,000h,000h,000h	; de60  ................8......>........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,007h,005h,00fh,007h,003h,000h,000h,000h,080h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; de80  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,006h,00eh,01fh,01fh,03bh,071h,0e1h,0c0h,0d0h,0d8h,068h,068h,068h,060h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; dea0  .............;q....hhh``........
	defb 001h,007h,005h,004h,000h,000h,000h,000h,0c1h,001h,001h,001h,000h,002h,002h,007h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; dec0  .......................`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,007h,007h,002h,002h,007h,01fh,000h,070h,038h,038h,01ch,008h,004h,00eh,038h,000h,000h,000h,000h,000h,000h,000h,000h	; dee0  ................p88....8........
	defb 000h,000h,000h,000h,000h,000h,000h,060h,000h,000h,001h,003h,002h,004h,003h,01bh,000h,000h,0c0h,0e0h,0e0h,0e0h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; df00  .......`..............@@........
	defb 07fh,03fh,000h,000h,000h,000h,000h,000h,0fah,0fbh,00bh,003h,003h,003h,000h,002h,0f0h,058h,038h,078h,0f8h,090h,050h,0d0h,000h,000h,000h,000h,000h,000h,000h,000h	; df20  .?...............X8x..P.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,007h,007h,007h,00fh,00eh,00eh,0f8h,0f8h,0f8h,078h,078h,078h,070h,070h,000h,000h,000h,000h,000h,000h,000h,000h	; df40  ...................xxxpp........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,00ch,00eh,00eh,00eh,004h,006h,01eh,038h,038h,038h,01ch,01ch,008h,00ch,078h,000h,000h,000h,000h,000h,000h,000h,000h	; df60  ................888....x........
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,001h,003h,002h,007h,003h,081h,000h,000h,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; df80  ................................
	defb 003h,003h,001h,001h,000h,000h,000h,000h,085h,01eh,09dh,0fdh,0fah,063h,002h,002h,0d0h,058h,0b8h,0d8h,0f8h,038h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; dfa0  .............c...X...8..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,007h,007h,007h,007h,007h,006h,0f0h,0f0h,0f0h,070h,070h,070h,070h,070h,000h,000h,000h,000h,000h,000h,000h,000h	; dfc0  ...................ppppp........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,00eh,00eh,00eh,00eh,004h,006h,01eh,070h,038h,038h,03ch,01ch,008h,01ch,038h,000h,000h,000h,000h,000h,000h,000h,000h	; dfe0  ................p88<...8........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e000  ................................
	defb 000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0e0h,000h,000h,000h,000h,003h,003h,003h,007h,000h,000h,000h,000h,080h,000h,000h,000h	; e020  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0e0h,070h,07eh,01fh,007h,007h,00fh,01fh,007h,00eh,07eh,0f8h,0e0h,0e0h,0f0h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h	; e040  .........p~.......~.............
	defb 000h,000h,001h,001h,001h,003h,003h,003h,07fh,0ffh,0e3h,086h,087h,085h,0c3h,080h,0feh,0ffh,0c7h,061h,0e1h,0a1h,0c3h,001h,000h,000h,080h,080h,080h,0c0h,0c0h,0c0h	; e060  ...................a............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e080  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,005h,00fh,007h,003h,005h,000h,080h,0c0h,0c0h,0c0h,080h,0a0h,0b0h,000h,000h,000h,000h,000h,000h,000h,000h	; e0a0  ................................
	defb 000h,003h,003h,001h,000h,000h,000h,000h,005h,007h,085h,0e5h,07dh,01eh,001h,01fh,0b0h,070h,0b0h,0b8h,0b8h,0d8h,0b4h,0b4h,000h,000h,000h,000h,000h,000h,000h,000h	; e0c0  ............}....p..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,01ch,01ch,01ch,008h,01ch,07ch,000h,06ch,0dch,0d8h,03ah,0f7h,0eeh,0f8h,060h,000h,000h,000h,080h,080h,0c0h,040h,080h	; e0e0  ..............|.l..:...`......@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e100  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e120  ................................
	defb 000h,000h,000h,000h,000h,000h,020h,023h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ech,052h	; e140  ...... #.......................R
	defb 0ach,0a3h,0dfh,0ffh,058h,000h,000h,000h,007h,0fbh,0ffh,0fdh,002h,00fh,00fh,006h,0c7h,0f8h,0c7h,0fbh,007h,0ffh,0fch,000h,0bch,0f6h,07eh,0beh,0dch,000h,000h,000h	; e160  ....X.....................~.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e180  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e1a0  ................................
	defb 000h,000h,000h,000h,040h,04fh,07fh,02fh,000h,000h,000h,000h,000h,080h,0e0h,0f9h,000h,001h,003h,003h,003h,003h,004h,0bbh,078h,0f8h,098h,000h,000h,010h,0bch,076h	; e1c0  ....@O./................x......v
	defb 080h,083h,0dfh,0ffh,058h,000h,000h,000h,01dh,0fdh,0fdh,0feh,007h,000h,000h,000h,0dfh,0b8h,0c7h,0ffh,03fh,000h,000h,000h,0feh,07eh,0bch,080h,000h,000h,000h,000h	; e1e0  ....X...............?....~......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,01eh,01ch,00eh,000h,000h,000h,000h,001h,003h,006h,033h,000h,000h,000h,000h,080h,0c0h,0e0h,0e0h	; e200  .......................3........
	defb 070h,03fh,01fh,00bh,000h,000h,000h,000h,007h,003h,0f0h,0feh,07fh,00fh,003h,000h,0fbh,0f7h,037h,008h,0b6h,0f6h,0fbh,0fbh,0c0h,080h,000h,080h,080h,0c0h,040h,0c0h	; e220  p?................7...........@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07dh,03eh,03eh,01ch,01ch,01ch,01ch,01ch,0c0h,0c0h,000h,000h,000h,000h,000h,000h	; e240  ................}>>.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,01ch,01ch,00eh,00eh,004h,00eh,03eh,000h,000h,000h,000h,000h,000h,000h,000h	; e260  .......................>........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e280  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,073h,000h,000h,000h,000h,000h,000h,038h,0cch,000h,000h,000h,000h,000h,000h,000h,000h	; e2a0  ...............s......8.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0dch,07bh,017h,007h,00eh,00eh,0f0h,0feh,01fh,0efh,097h,037h,06fh,06eh,000h,000h,000h,080h,080h,000h,000h,000h	; e2c0  ...........{.........7on........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,01ch,019h,039h,030h,031h,003h,000h,0eeh,0eeh,0cfh,0c7h,083h,0c1h,080h,001h,000h,000h,000h,080h,0c0h,0c0h,060h,0e0h	; e2e0  ...........901................`.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e300  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e320  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e340  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,007h,003h,001h,001h,001h,080h,080h,0c0h,0e0h,0c0h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; e360  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e380  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e3a0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,007h,005h,00fh,000h,000h,080h,080h,0c0h,0e0h,0a0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; e3c0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,002h,003h,000h,001h,001h,0c0h,0e0h,060h,0c0h,040h,080h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; e3e0  ..................`.@...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,001h,000h,000h,000h,000h,080h,0c0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; e400  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,00fh,01bh,012h,031h,07fh,007h,0e0h,0f0h,0f0h,0d8h,048h,08ch,0feh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; e420  .............1......H...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,00dh,00dh,00bh,00ch,00eh,005h,006h,060h,0b0h,0b0h,0d0h,030h,0b0h,060h,0a0h,000h,000h,000h,000h,000h,000h,000h,000h	; e440  ................`...0.`.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,001h,002h,001h,002h,001h,001h,040h,080h,040h,080h,040h,080h,040h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; e460  ................@.@.@.@.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,005h,007h,007h,003h,003h,003h,0c0h,0e0h,0a0h,0e0h,0e0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; e480  ................................
	defb 000h,000h,000h,000h,001h,001h,003h,007h,01fh,07fh,07fh,0ffh,0ffh,0cfh,0cfh,08fh,0f8h,0feh,0feh,0feh,0ffh,0f3h,0f3h,0f1h,000h,000h,000h,000h,000h,080h,080h,0c0h	; e4a0  ................................
	defb 007h,007h,006h,01eh,01eh,00eh,000h,000h,00fh,00ch,00bh,0f6h,0f4h,034h,077h,074h,0f0h,030h,0d0h,06fh,02fh,02ch,0eeh,02eh,0e0h,0e0h,060h,078h,078h,070h,000h,000h	; e4c0  .............4wt.0.o/,....`xxp..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07bh,0ebh,0dbh,0dbh,057h,057h,057h,018h,0deh,0d7h,0dbh,0dbh,0eah,0eah,0eah,018h,000h,000h,000h,000h,000h,000h,000h,000h	; e4e0  ........{...WWW.................
	defb 000h,000h,001h,000h,000h,000h,000h,000h,000h,007h,0fbh,002h,007h,003h,001h,006h,02ch,0feh,0ech,0e6h,0e3h,0c3h,0e7h,0bfh,000h,000h,000h,000h,000h,080h,080h,000h	; e500  ................,...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00eh,00fh,01ah,019h,038h,0f1h,0e3h,07ch,0f8h,070h,0f0h,060h,0e0h,060h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; e520  .............8..|.p.`.``........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,003h,006h,006h,006h,00ch,00eh,0e0h,0f0h,070h,070h,070h,070h,060h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; e540  ..................pppp``........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,006h,006h,006h,006h,004h,004h,01eh,060h,060h,060h,070h,030h,030h,038h,070h,000h,000h,000h,000h,000h,000h,000h,000h	; e560  ................```p008p........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,002h,017h,073h,079h,03fh,000h,0c0h,0e0h,0e0h,0e0h,0c0h,0c0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; e580  .............sy?................
	defb 000h,000h,000h,000h,000h,001h,001h,002h,06fh,050h,043h,083h,084h,00dh,00ch,003h,0f0h,0f0h,070h,0f0h,0e0h,0e0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; e5a0  ........oPC.......p.............
	defb 002h,004h,004h,000h,000h,000h,000h,000h,003h,003h,003h,006h,006h,006h,00ch,00eh,0e0h,0f0h,070h,070h,070h,070h,060h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; e5c0  ..................pppp``........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,006h,006h,006h,006h,004h,004h,01eh,060h,060h,060h,070h,030h,030h,038h,070h,000h,000h,000h,000h,000h,000h,000h,000h	; e5e0  ................```p008p........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,003h,001h,001h,000h,000h,080h,0c0h,0c0h,0c0h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; e600  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,00fh,00fh,007h,003h,003h,003h,0e0h,0f0h,0f0h,0f0h,0f0h,0f8h,0d8h,0d8h,000h,000h,000h,000h,000h,000h,000h,000h	; e620  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,006h,006h,006h,006h,006h,0d8h,0e8h,0e8h,068h,060h,060h,060h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; e640  ...................h````........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,006h,004h,006h,006h,004h,00ch,00ch,060h,060h,020h,060h,060h,020h,030h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; e660  ................`` `` 00........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,003h,001h,001h,000h,000h,080h,0c0h,0c0h,0c0h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; e680  ................................
	defb 000h,000h,003h,03fh,030h,000h,000h,000h,007h,03fh,0ffh,0efh,007h,003h,003h,003h,0e0h,0f0h,0f0h,0f0h,0f0h,0f8h,0d8h,0d8h,000h,000h,000h,000h,000h,000h,000h,000h	; e6a0  ...?0....?......................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,006h,006h,006h,006h,006h,0d8h,0e8h,0e8h,068h,060h,060h,060h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; e6c0  ...................h````........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,006h,004h,006h,006h,004h,00ch,00ch,060h,060h,020h,060h,060h,020h,030h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; e6e0  ................`` `` 00........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,001h,000h,001h,000h,0e0h,0e0h,070h,0f0h,0f0h,0f8h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h	; e700  ...................p............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,003h,003h,001h,001h,005h,003h,0f8h,0d8h,0c0h,060h,060h,060h,0a0h,0b0h,000h,000h,000h,000h,000h,000h,000h,000h	; e720  ...................```..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01bh,01bh,007h,007h,007h,00fh,00fh,00fh,0b0h,0b0h,0c0h,0f0h,0f8h,0f8h,0f0h,008h,000h,000h,000h,000h,000h,000h,000h,000h	; e740  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,006h,006h,006h,002h,002h,006h,00dh,038h,01ch,00ch,007h,003h,002h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e760  ................8...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,001h,000h,001h,000h,0e0h,0e0h,070h,0f0h,0f0h,0f8h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h	; e780  ...................p............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,002h,002h,000h,001h,001h,001h,0f8h,0d8h,0c0h,0c0h,0c0h,0a0h,0a0h,0a0h,000h,000h,000h,000h,000h,000h,000h,000h	; e7a0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,002h,003h,007h,007h,007h,003h,060h,060h,070h,0f0h,0f0h,0f8h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e7c0  ................``p.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,001h,080h,0c0h,0c0h,0c0h,040h,040h,0e0h,0a0h,000h,000h,000h,000h,000h,000h,000h,000h	; e7e0  ....................@@..........

; ----------------------------------------------------------------------
; DATOS figuras_otras: Figuras 78 a 83: Jackie de espaldas, Silvia, el cuadro,
;   la armadura, la lampara y PONYCA; y 84 a 87, Jackie corriendo de espaldas
;   0xe800..0xee00  (1536 bytes)
DATA_figuras_otras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,001h,000h,001h,000h,0e0h,0e0h,070h,0f0h,0f0h,0f8h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h	; e800  ...................p............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,003h,003h,003h,003h,006h,006h,0f8h,0d8h,0c0h,060h,060h,060h,0e0h,0d0h,000h,000h,000h,000h,000h,000h,000h,000h	; e820  ...................```..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01dh,01bh,007h,007h,007h,00fh,00fh,00fh,0d0h,0e0h,0f0h,0f0h,0f8h,0f8h,0f0h,008h,000h,000h,000h,000h,000h,000h,000h,000h	; e840  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,006h,006h,006h,002h,002h,006h,00dh,038h,01ch,00ch,007h,003h,002h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e860  ................8...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,006h,000h,01ch,03eh,02eh,07eh,03eh,01fh,03fh,000h,000h,000h,000h,000h,000h,000h,000h	; e880  ..................>.~>.?........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,003h,003h,001h,000h,000h,000h,000h,07fh,0feh,0dch,03ch,078h,038h,038h,03ch,000h,000h,000h,000h,000h,000h,000h,000h	; e8a0  ...................<x88<........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03ch,03ch,07ch,07eh,07eh,07eh,07fh,060h,000h,000h,000h,000h,000h,000h,000h,000h	; e8c0  ................<<|~~~.`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,014h,034h,034h,034h,014h,014h,07ah,0dah,000h,000h,000h,000h,000h,000h,000h,000h	; e8e0  .................444..z.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,038h,07ch,074h,07eh,03ch,038h,038h,07ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e900  ........8|t~<88|................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07fh,07fh,061h,078h,038h,038h,038h,078h,003h,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e920  ..........ax888x................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,078h,078h,038h,038h,038h,018h,018h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e940  ........xx888..8................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,038h,038h,018h,010h,010h,010h,038h,03eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e960  ........88....8>................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e980  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,001h,01fh,07fh,000h,000h,000h,000h,003h,0efh,0ffh,0dfh,000h,000h,000h,000h,0f8h,0feh,0feh,0f6h	; e9a0  ................................
	defb 07fh,0ceh,080h,000h,001h,037h,01ch,020h,07fh,0ffh,0feh,0f8h,0f0h,040h,000h,000h,0b9h,077h,062h,061h,060h,030h,030h,000h,0bch,010h,080h,080h,0c0h,060h,020h,000h	; e9c0  .....7. .....@...wba`00......` .
	defb 020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e9e0   ...............................
	defb 007h,007h,006h,006h,006h,006h,006h,006h,0ffh,0ffh,000h,002h,002h,00ah,00fh,00dh,0ffh,0ffh,000h,020h,020h,028h,078h,058h,0f0h,0f0h,030h,030h,030h,030h,030h,030h	; ea00  ...................  (xX..000000
	defb 006h,006h,006h,006h,006h,006h,006h,006h,01bh,015h,01bh,015h,01bh,016h,03eh,036h,0ech,054h,0ech,054h,06ch,096h,0beh,0b6h,030h,030h,030h,030h,030h,030h,030h,030h	; ea20  ..............>6.T.Tl...00000000
	defb 006h,006h,006h,006h,006h,006h,006h,006h,02bh,02bh,02ah,02ah,02ah,036h,034h,036h,06ah,06ah,0aah,0aah,0aah,026h,096h,0b6h,030h,030h,030h,030h,030h,030h,030h,030h	; ea40  ........++***646jj...&..00000000
	defb 006h,006h,006h,006h,006h,006h,007h,007h,076h,06eh,0eeh,0e1h,0dbh,000h,0ffh,0ffh,0b7h,0bbh,03bh,0c3h,0edh,000h,0ffh,0ffh,030h,030h,0b0h,0b0h,0b0h,030h,0f0h,0f0h	; ea60  ........vn........;.....00...0..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,004h,007h,003h,003h,06dh,002h,002h,082h,042h,0c2h,087h,087h,067h,000h,000h,000h,000h,000h,000h,000h,000h	; ea80  ...............m...B...g........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0feh,0feh,06eh,06eh,0f6h,0f5h,06ah,06ah,0f7h,0f7h,0ffh,0ebh,0cfh,047h,0a3h,0a3h,000h,000h,000h,080h,080h,000h,000h,080h	; eaa0  ..........nn..jj.....G..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,06ah,0d6h,0d6h,0dfh,04ch,00eh,01eh,01eh,0a7h,0d7h,0d3h,0f2h,062h,0e2h,0f2h,0f2h,080h,000h,000h,000h,000h,000h,000h,000h	; eac0  ........j...L.......b...........
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,01ch,00ch,00ch,01eh,0deh,01ch,00ch,01eh,072h,062h,062h,0f2h,0f2h,072h,062h,0f7h,000h,000h,000h,000h,0ffh,000h,000h,000h	; eae0  ................rbb..rb.........
	defb 000h,000h,000h,000h,000h,0ffh,000h,000h,003h,001h,003h,003h,001h,0fbh,005h,007h,080h,000h,080h,080h,000h,0bfh,040h,0c0h,000h,000h,000h,000h,000h,0ffh,000h,000h	; eb00  ......................@.........
	defb 000h,000h,000h,000h,000h,002h,006h,017h,011h,03bh,053h,02dh,045h,0eeh,0eeh,045h,010h,0b8h,094h,068h,044h,0eeh,0eeh,045h,000h,000h,000h,000h,000h,080h,0c0h,0d0h	; eb20  .........;S-E..E...hD..E........
	defb 01ah,00ah,009h,006h,001h,000h,000h,000h,045h,023h,09fh,07fh,0ffh,000h,000h,000h,044h,088h,0f3h,0fch,0ffh,000h,000h,000h,0b0h,0a0h,020h,0c0h,000h,000h,000h,000h	; eb40  ........E#......D......... .....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; eb60  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; eb80  ................................
	defb 000h,000h,000h,000h,007h,01fh,03fh,07fh,000h,000h,000h,000h,0c0h,0f0h,0f8h,0fch,000h,000h,000h,000h,007h,01fh,03fh,07fh,000h,000h,000h,000h,0c0h,0f0h,0f8h,0fch	; eba0  ......?...............?.........
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0feh,0feh,0feh,0fch,0fch,0f8h,0f0h,07fh,0ffh,0ffh,0ffh,07fh,07fh,03fh,01fh,0fch,0feh,000h,0feh,0fch,0fch,0f8h,0f0h	; ebc0  ......................?.........
	defb 0ffh,000h,071h,04ah,04ah,072h,041h,000h,0c0h,000h,092h,05ah,056h,052h,092h,000h,007h,000h,089h,052h,022h,022h,021h,000h,0c0h,000h,08ch,052h,012h,05eh,092h,000h	; ebe0  ..qJJrA....ZVR.....R""!....R.^..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,007h,063h,07fh,0dfh,080h,0c0h,0c0h,0c0h,0c0h,080h,0f0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; ec00  .............c..................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0afh,0efh,0efh,0dfh,05fh,01fh,00fh,00fh,0f0h,0b8h,0b8h,0b8h,0d8h,0ech,0ech,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; ec20  ............_...................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,01fh,00fh,00eh,00eh,00eh,00eh,00eh,0f0h,0e0h,0e0h,0e0h,0f0h,0f0h,070h,050h,000h,000h,000h,000h,000h,000h,000h,000h	; ec40  ......................pP........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01eh,01eh,01ch,01ch,014h,018h,03ch,018h,030h,030h,030h,030h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ec60  ..............<.00008...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,007h,003h,01fh,03fh,080h,0c0h,0c0h,0c0h,0c0h,080h,0f0h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h	; ec80  ...............?................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,03fh,037h,037h,077h,06fh,02fh,01fh,01fh,0f8h,0dch,0dch,0dch,0ech,0e8h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; eca0  ........?77wo/..................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,017h,008h,00eh,012h,00ch,01eh,00eh,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,0e0h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; ecc0  .......................`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h,060h,070h,070h,070h,030h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ece0  ................`ppp0x..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,007h,003h,01fh,01fh,080h,0c0h,0c0h,0c0h,0c0h,08ch,0fch,0f6h,000h,000h,000h,000h,000h,000h,000h,000h	; ed00  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,03bh,03bh,03bh,037h,06fh,06fh,01fh,0eah,0eeh,0eeh,0f6h,0f4h,0f0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; ed20  .........;;;7oo.................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,00fh,00fh,00eh,01eh,01eh,01ch,014h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; ed40  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,018h,018h,018h,018h,038h,000h,000h,000h,0f0h,0f0h,070h,070h,050h,030h,078h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; ed60  ............8.....ppP0x0........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,007h,003h,01fh,03fh,080h,0c0h,0c0h,0c0h,0c0h,080h,0f0h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h	; ed80  ...............?................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,03fh,077h,077h,077h,06fh,02fh,00fh,00fh,0f8h,0d8h,0d8h,0dch,0ech,0e8h,0f0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; eda0  ........?wwwo/..................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,01fh,00eh,00eh,00eh,00eh,00eh,00ch,0f0h,0d0h,020h,0e0h,090h,060h,0f0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; edc0  .................. ..`..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,01ch,01ch,01ch,018h,03ch,000h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ede0  .............<..@...............

; ----------------------------------------------------------------------
; DATOS arbol_1: 1 x 1
;   0xee00..0xee0a  (10 bytes)

; ----------------------------------------------------------------------
; DIBUJOS SUELTOS EN CASILLAS: ancho, alto y ocho bytes por casilla
; ----------------------------------------------------------------------
DATA_arbol_1:
	defb 001h,001h	; ee00
	defb 008h,01ch,03eh,03ch,008h,008h,008h,008h	; ee02  ..><....

; ----------------------------------------------------------------------
; DATOS arbol_2: 1 x 2
;   0xee0a..0xee1c  (18 bytes)
DATA_arbol_2:
	defb 001h,002h	; ee0a
	defb 000h,000h,000h,000h,01ch,03eh,05eh,07bh	; ee0c  .....>^{
	defb 0beh,0ech,078h,018h,018h,018h,018h,018h	; ee14  ..x.....

; ----------------------------------------------------------------------
; DATOS arbol_3: 2 x 3
;   0xee1c..0xee4e  (50 bytes)
DATA_arbol_3:
	defb 002h,003h	; ee1c
	defb 000h,001h,001h,007h,00fh,00fh,01bh,02fh,0c0h,0e0h,0f0h,0f0h,0f0h,078h,0b8h,0f8h	; ee1e  ......./.....x..
	defb 03bh,01ch,017h,00eh,001h,000h,001h,000h,058h,0f0h,060h,0c0h,000h,080h,000h,080h	; ee2e  ;.......X.`.....
	defb 001h,000h,001h,000h,001h,000h,001h,002h,000h,080h,000h,080h,000h,080h,000h,0c0h	; ee3e  ................

; ----------------------------------------------------------------------
; DATOS arbol_4: 4 x 6
;   0xee4e..0xef10  (194 bytes)
DATA_arbol_4:
	defb 004h,006h	; ee4e
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,007h,007h,00fh,03fh,07eh,0feh,0ffh,0efh,0ffh,0ffh,07fh,0dfh,000h,000h,000h,080h,080h,080h,0c0h,0e0h	; ee50  ...............?~...............
	defb 000h,000h,001h,001h,000h,001h,007h,00fh,077h,0dfh,0f7h,0ffh,0feh,0efh,0fdh,07fh,0ffh,0ffh,07fh,0ffh,0ffh,0dfh,0fdh,0bbh,0e0h,0f0h,0f0h,0f0h,0f8h,078h,0f8h,0f0h	; ee70  ........w....................x..
	defb 00eh,00bh,007h,002h,001h,001h,001h,000h,0ffh,0dfh,0b5h,0fah,0afh,0f7h,0bfh,0fch,0dfh,0bfh,05fh,0afh,05fh,0a8h,050h,0a0h,0f0h,0e0h,0c0h,040h,080h,000h,000h,000h	; ee90  .................._._.P....@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0d0h,000h,000h,000h,000h,000h,000h,000h,060h,0a0h,060h,0a0h,060h,0a0h,060h,0a0h,000h,000h,000h,000h,000h,000h,000h,000h	; eeb0  ................`.`.`.`.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,060h,0a0h,060h,0a0h,060h,0a0h,060h,0a0h,000h,000h,000h,000h,000h,000h,000h,000h	; eed0  ................`.`.`.`.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,001h,000h,001h,000h,060h,0a0h,060h,0a0h,060h,0a0h,060h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; eef0  ................`.`.`.`.........

; ----------------------------------------------------------------------
; DATOS edificio_1: 2 x 3
;   0xef10..0xef42  (50 bytes)
DATA_edificio_1:
	defb 002h,003h	; ef10
	defb 002h,002h,002h,012h,012h,012h,017h,01bh,040h,040h,040h,048h,048h,048h,0e8h,0d8h	; ef12  ........@@@HHH..
	defb 016h,01ah,036h,02bh,036h,029h,029h,02ah,068h,058h,06ch,0d4h,06ch,094h,094h,054h	; ef22  ..6+6))*hXl.l..T
	defb 035h,02dh,02ah,02bh,01bh,05ah,05ah,0f7h,0ach,0b4h,054h,0d4h,0d8h,05ah,05ah,0efh	; ef32  5-*+.ZZ...T..ZZ.

; ----------------------------------------------------------------------
; DATOS edificio_2: 4 x 6
;   0xef42..0xf004  (194 bytes)
DATA_edificio_2:
	defb 004h,006h	; ef42
	defb 000h,000h,000h,000h,002h,002h,002h,002h,018h,018h,018h,018h,018h,018h,018h,034h,018h,018h,018h,018h,018h,018h,018h,02ch,000h,000h,000h,000h,040h,040h,040h,040h	; ef44  ...............4.......,....@@@@
	defb 002h,002h,002h,007h,005h,007h,005h,007h,02ch,034h,02ch,034h,02ch,034h,06bh,057h,034h,02ch,034h,02ch,034h,02ch,0d6h,0eah,040h,040h,040h,0e0h,0a0h,0e0h,0a0h,0e0h	; ef64  ........,4,4,4kW4,4,4,..@@@.....
	defb 005h,007h,00dh,00bh,00eh,00fh,00fh,00fh,06ah,056h,0fah,07fh,0fdh,0f5h,0edh,053h,056h,06ah,05fh,0feh,0bfh,0afh,0b7h,0cah,0a0h,0e0h,0b0h,0d0h,070h,0f0h,0f0h,0f0h	; ef84  ........jV.....SVj_.........p...
	defb 00fh,00ah,00eh,00ah,00eh,00ah,00eh,00ah,06bh,0bbh,0abh,0b5h,0adh,0b5h,0abh,0bah,0d6h,0ddh,0d5h,0adh,0b5h,0adh,0d5h,05dh,0f0h,050h,070h,050h,070h,050h,070h,050h	; efa4  ........k..............].PpPpPpP
	defb 00fh,00bh,00bh,014h,016h,015h,015h,015h,064h,0b4h,057h,0cdh,0adh,02dh,0eah,02bh,026h,02dh,0eah,0b3h,0b5h,0b4h,057h,0d4h,0f0h,0d0h,0d0h,028h,068h,0a8h,0a8h,0a8h	; efc4  ........d.W..-.+&-....W....(h...
	defb 013h,01ah,01ah,01fh,03fh,020h,07fh,080h,0abh,0abh,02bh,0fch,0f7h,028h,0efh,010h,0d5h,0d5h,0d4h,07fh,0dfh,028h,0efh,014h,0c8h,058h,058h,0f8h,0fch,004h,0feh,003h	; efe4  ....? ....+..(.......(...XX.....

; ----------------------------------------------------------------------
; DATOS edificio_3: 8 x 11
;   0xf004..0xf2c6  (706 bytes)
DATA_edificio_3:
	defb 008h,00bh	; f004
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ah,00eh,00ah,00eh,01bh,01fh,01bh,01fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,050h,070h,050h,070h,0d8h,0f8h,0d8h,0f8h,030h,030h,030h,030h,030h,030h,030h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; f006  ........................................PpPp....00000000........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,016h,01eh,016h,01eh,037h,03dh,037h,03bh,02eh,03bh,02eh,03bh,02eh,05bh,02eh,080h,080h,080h,080h,080h,080h,040h,080h,001h,001h,001h,001h,001h,001h,002h,001h,0dch,074h,0dch,074h,0dch,074h,0dah,074h,030h,068h,078h,068h,078h,0ech,0bch,0ech,000h,000h,000h,000h,000h,000h,000h,000h	; f046  .............7=7;.;.;.[.......@..........t.t.t.t0hxhx...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,03dh,037h,03dh,076h,05dh,076h,05dh,076h,05bh,02eh,05bh,0aeh,05bh,0aeh,05bh,0aeh,041h,081h,047h,09dh,07bh,0b3h,043h,081h,082h,081h,0e2h,0b9h,0deh,0cdh,0c2h,081h,0dah,074h,0dah,075h,0dah,075h,0dah,075h,0bch,0ech,0bch,06eh,0bah,06eh,0bah,06eh,000h,000h,000h,000h,000h,000h,000h,000h	; f086  ........=7=v]v]v[.[.[.[.A.G.{.C..........t.u.u.u...n.n.n........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,05dh,076h,05dh,036h,05dh,0b7h,05fh,0b5h,05bh,0afh,05fh,0b5h,0ffh,0d5h,03eh,03ah,043h,0f3h,0ffh,05bh,0fbh,0bbh,0b6h,0b6h,0c2h,0cfh,0ffh,0dah,0dfh,0ddh,06dh,06dh,0dah,0f5h,0fah,0adh,0ffh,0abh,07ch,05ch,0bah,06eh,0bah,06ch,0bah,0edh,0fah,0adh,000h,000h,000h,000h,000h,000h,000h,000h	; f0c6  ........]v]6]._.[._...>:C..[..........mm......|\.n.l............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07fh,0d5h,0ffh,0bdh,0f5h,0d5h,0d5h,0d4h,02ah,02ah,02ah,02ah,02ah,02ah,06ah,0abh,0b6h,0b6h,0b6h,0b5h,0b5h,0adh,0edh,0ebh,06dh,06dh,06dh,0adh,0adh,0b5h,0b7h,0d7h,054h,054h,054h,054h,054h,054h,056h,0d5h,0feh,0abh,0ffh,0bdh,0afh,0abh,0abh,02bh,000h,000h,000h,000h,000h,000h,000h,000h	; f106  ................******j.........mmm.....TTTTTTV........+........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0d6h,0d6h,0d6h,0deh,0fdh,0d5h,0fdh,0b4h,0afh,0bdh,0bdh,0b2h,05ah,0cah,0dah,092h,0abh,0ebh,0aah,0ebh,0aah,0edh,0b5h,0f6h,0d5h,0d7h,055h,0d7h,055h,0b7h,0adh,06fh,0f5h,0bdh,0bdh,04dh,05ah,053h,05bh,049h,06bh,06bh,06bh,07bh,0bfh,0abh,0bfh,02dh,000h,000h,000h,000h,000h,000h,000h,000h	; f146  ....................Z.............U.U..o...MZS[Ikkk{...-........
	defb 000h,000h,000h,001h,001h,001h,001h,001h,0edh,0adh,0d4h,0d5h,055h,0d6h,055h,0d5h,05ah,0cah,09ah,052h,0dah,0aah,0ddh,0b5h,0b7h,0fbh,0b5h,0efh,0d6h,0ddh,0a8h,034h,0edh,0dfh,0adh,0f7h,06bh,0bbh,015h,02ch,05ah,053h,059h,04ah,05bh,055h,0bbh,0adh,0b7h,0b5h,02bh,0abh,0aah,06bh,0aah,0abh,000h,000h,000h,080h,080h,080h,080h,080h	; f186  ............U.U.Z..R...........4....k..,ZSYJ[U....+..k..........
	defb 001h,001h,001h,001h,001h,001h,001h,001h,056h,0d5h,055h,0ebh,06bh,0fbh,056h,0f6h,03dh,0d7h,0deh,0eah,0eeh,06dh,035h,035h,050h,068h,0a0h,0d5h,083h,0efh,055h,0ffh,00ah,016h,005h,0abh,0c1h,0f7h,0aah,0ffh,0beh,0ebh,07bh,057h,077h,0b6h,0ach,0ach,06ah,0abh,0aah,0d7h,0d6h,0dfh,06ah,06fh,080h,080h,080h,080h,080h,080h,080h,080h	; f1c6  ........V.U.k.V.=....m55Ph....U...........{Ww...j.....jo........
	defb 003h,003h,002h,003h,002h,003h,003h,003h,056h,0f6h,0afh,0efh,0afh,0eeh,06fh,0ddh,035h,0b5h,0fah,07bh,0fah,0bah,0fah,05ah,055h,0f7h,0aah,05dh,09dh,0b6h,0aah,0b6h,0aah,0efh,055h,0bah,0b9h,06dh,055h,06dh,0ach,0adh,05fh,0deh,05fh,05dh,05fh,05ah,06ah,06fh,0f5h,0f7h,0f5h,077h,0f6h,0bbh,0c0h,0c0h,040h,0c0h,040h,0c0h,0c0h,0c0h	; f206  ........V.....o.5..{...ZU..]......U..mUm.._._]_Zjo...w....@.@...
	defb 003h,003h,003h,003h,003h,003h,003h,007h,05fh,0dbh,05fh,0dah,05eh,0dah,0beh,0bah,0fah,06ah,0fah,02dh,03bh,02bh,03bh,02bh,0aah,0b6h,06bh,07fh,05dh,07fh,06bh,05dh,055h,06dh,0d6h,0feh,0bah,0feh,0d6h,0bah,05fh,056h,05fh,0b4h,0dch,0d4h,0dch,0d4h,0fah,0dbh,0fah,05bh,07ah,05bh,07dh,05dh,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0e0h	; f246  ........_._.^....j.-;+;+..k.].k]Um......_V_........[z[}]........
	defb 007h,007h,00ch,00fh,010h,03fh,040h,0ffh,0beh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,03bh,0ffh,001h,0fdh,001h,0fbh,003h,0fbh,07fh,0d0h,0bfh,0a0h,0bfh,020h,07fh,040h,0feh,00bh,0fdh,005h,0fdh,004h,0feh,002h,0dch,0ffh,080h,0bfh,080h,0dfh,0c0h,0dfh,07dh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0e0h,0e0h,030h,0f0h,008h,0fch,002h,0ffh	; f286  .....?@.........;............ .@................}.........0.....

; ----------------------------------------------------------------------
; DATOS resto_f2c6: Diez ceros. Justo detras, en 0xF2D0, se guarda el fondo
;   que tapa el tercer enemigo
;   0xf2c6..0xf2d0  (10 bytes)
DATA_resto_f2c6:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f2c6  ..........
