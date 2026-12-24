; Spartan X (Pony Canyon, 1985) para MSX, en cinta: el cargador, programa en BASIC SP, 11 lineas
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0.
; El mismo programa, solo en texto: src/cargador.bas. El juego: src/spartanx.asm
; Generado por tools/programa.py

	org 08001h

; Prepara la pantalla y la memoria y carga el juego. Fondo negro, SCREEN 0 sin clic de teclado; con el limite en &HCFFF pone a 0 de &HF200 a &HF32F, que es donde acabara el juego y el sitio del fondo del tercer enemigo; despues baja el limite a &H868F, por debajo de casi todo el binario. STOP ON sin ON STOP: CTRL+STOP ya no para el programa. AA es la direccion de los dibujos de puntos. BLOAD sin ,R: solo carga
l100:	defw l100_fin,100		;8001   100
	defb 0cch,0ebh,03ah	;8005   KEYOFF:
	defb 0bdh,00fh,00fh,02ch,011h,02ch,011h,03ah	;8008   COLOR15,0,0:
	defb 0c5h,011h,02ch,013h,02ch,011h,02ch,012h,02ch,012h,03ah	;8010   SCREEN0,2,0,1,1:
	defb 092h,00fh,064h,02ch,00ch,0ffh,0cfh,03ah	;801b   CLEAR100,&HCFFF:
	defb 082h,049h,0efh,00ch,000h,0f2h,0d9h,00ch,02fh,0f3h,03ah	;8023   FORI=&HF200TO&HF32F:
	defb 098h,049h,02ch,011h,03ah	;802e   POKEI,0:
	defb 083h,03ah	;8033   NEXT:
	defb 092h,00fh,00ah,02ch,00ch,08fh,086h,03ah	;8035   CLEAR10,&H868F:
	defb 090h,095h,03ah	;803d   STOPON:
	defb 041h,041h,0efh,00ch,080h,085h,03ah	;8040   AA=&H8580:
	defb 0d8h,00fh,00ah,02ch,00fh,00bh,03ah	;8047   LOCATE10,11:
	defb 091h,022h,04ch,04fh,041h,044h,049h,04eh,047h,020h,020h,053h,050h,041h,052h,054h,041h,04eh,020h,058h,022h,03ah	;804e   PRINT"LOADING  SPARTAN X":
	defb 0cfh,022h,043h,041h,053h,03ah,053h,050h,02eh,042h,049h,04eh,022h	;8064   BLOAD"CAS:SP.BIN"
	defb 000h
l100_fin:

; La portada. Dibuja el rotulo SPARTAN X (AA) de rojo, rellena sus nueve letras con PAINT por los puntos (X,43) y llama a &HB580, que pone los letreros y espera. RF, &H8FF0, es el buzon por donde el juego dice donde seguir; EF, &H8FFF, el recado. Si nadie ha apretado la barra, pinta cielo y campo, ensena la escena de Barcelona (&HB59F) y vuelta a empezar
l110:	defw l110_fin,110		;8072   110
	defb 0c5h,013h,02ch,013h,03ah	;8076   SCREEN2,2:
	defb 09fh,03ah	;807b   CLS:
	defb 041h,044h,0efh,041h,041h,03ah	;807d   AD=AA:
	defb 043h,04fh,0efh,019h,03ah	;8083   CO=8:
	defb 08dh,00eh,0b4h,000h,03ah	;8088   GOSUB180:
	defb 08ch,03ah	;808d   RESTORE:
	defb 082h,049h,0efh,011h,0d9h,019h,03ah	;808f   FORI=0TO8:
	defb 087h,058h,03ah	;8096   READX:
	defb 0bfh,028h,058h,02ch,00fh,02bh,029h,02ch,019h,03ah	;8099   PAINT(X,43),8:
	defb 083h,03ah	;80a3   NEXT:
	defb 052h,046h,0efh,00ch,0f0h,08fh,03ah	;80a5   RF=&H8FF0:
	defb 045h,046h,0efh,052h,046h,0f1h,00fh,00fh,03ah	;80ac   EF=RF+15:
	defb 097h,0ddh,012h,0efh,00ch,080h,0b5h,03ah	;80b5   DEFUSR1=&HB580:
	defb 097h,0ddh,013h,0efh,00ch,09fh,0b5h,03ah	;80bd   DEFUSR2=&HB59F:
	defb 041h,0efh,0ddh,012h,028h,011h,029h,03ah	;80c5   A=USR1(0):
	defb 08bh,0ffh,097h,028h,045h,046h,029h,0efh,011h,0dah	;80cd   IFPEEK(EF)=0THEN
	defb 09fh,03ah	;80d7   CLS:
	defb 0afh,028h,011h,02ch,00fh,010h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,088h,029h,02ch,018h,02ch,042h,046h,03ah	;80d9   LINE(0,16)-(255,136),7,BF:
	defb 0afh,0f2h,028h,011h,02ch,00fh,0bfh,029h,02ch,00fh,00bh,02ch,042h,046h,03ah	;80ee   LINE-(0,191),11,BF:
	defb 041h,0efh,0ddh,013h,028h,011h,029h,03ah	;80fd   A=USR2(0):
	defb 089h,00eh,06eh,000h	;8105   GOTO110
	defb 000h
l110_fin:

; Empieza una partida: la proxima llamada ira a &H9000. Pregunta el mando
l120:	defw l120_fin,120		;810a   120
	defb 097h,0ddh,0efh,00ch,000h,090h,03ah	;810e   DEFUSR=&H9000:
	defb 0c5h,011h,03ah	;8115   SCREEN0:
	defb 0d8h,018h,02ch,00fh,00bh,03ah	;8118   LOCATE7,11:
	defb 091h,022h,043h,055h,052h,053h,04fh,052h,020h,06fh,072h,020h,04ah,04fh,059h,053h,054h,049h,043h,04bh,020h,028h,030h,020h	;811e   PRINT"CURSOR or JOYSTICK (0 or 1)"
	defb 06fh,072h,020h,031h,029h,022h	;8136
	defb 000h
l120_fin:

; Espera un 0 o un 1 y lo guarda en &H9072: es el numero que el juego pasa a GTSTCK y GTTRIG
l130:	defw l130_fin,130		;813d   130
	defb 041h,024h,0efh,0ech,03ah	;8141   A$=INKEY$:
	defb 08bh,041h,024h,0f0h,0eeh,022h,030h,022h,0f6h,041h,024h,0f0h,0eeh,022h,031h,022h,089h,00eh,082h,000h	;8146   IFA$<>"0"ANDA$<>"1"GOTO130
	defb 03ah,0a1h,098h,00ch,072h,090h,02ch,0ffh,084h,028h,0ffh,094h,028h,041h,024h,029h,029h,03ah	;815a   ELSEPOKE&H9072,SGN(VAL(A$)):
	defb 0c5h,013h	;816c   SCREEN2
	defb 000h
l130_fin:

; El bucle de todo el juego. Llama al codigo maquina, que vuelve cada vez que hace falta un fondo nuevo. SS es la escena, 0 a 3: la calle y los tres pisos. El recado: 0, a la portada; 1, otra partida; 255, seguir
l140:	defw l140_fin,140		;816f   140
	defb 098h,045h,046h,02ch,00fh,0ffh,03ah	;8173   POKEEF,255:
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;817a   A=USR(0):
	defb 053h,053h,0efh,028h,0ffh,097h,028h,00ch,003h,090h,029h,0f2h,012h,029h,0fbh,015h,03ah	;8181   SS=(PEEK(&H9003)-1)MOD4:
	defb 041h,0efh,0ffh,097h,028h,045h,046h,029h,03ah	;8192   A=PEEK(EF):
	defb 08bh,041h,0efh,011h,089h,00eh,06eh,000h	;819b   IFA=0GOTO110
	defb 03ah,0a1h,08bh,041h,0efh,012h,089h,00eh,078h,000h	;81a3   ELSEIFA=1GOTO120
	defb 000h
l140_fin:

; La calle: cielo azul claro, campo verde y la carretera (AA+&H276), de amarillo claro y rellena con PAINT
l150:	defw l150_fin,150		;81ae   150
	defb 09fh,03ah	;81b2   CLS:
	defb 08bh,053h,053h,0efh,011h,0dah	;81b4   IFSS=0THEN
	defb 0afh,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,03fh,029h,02ch,018h,02ch,042h,046h,03ah	;81ba   LINE(0,0)-(255,63),7,BF:
	defb 0afh,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,014h,02ch,042h,046h,03ah	;81ce   LINE(0,64)-(255,191),3,BF:
	defb 043h,04fh,0efh,00fh,00bh,03ah	;81e3   CO=11:
	defb 041h,044h,0efh,041h,041h,0f1h,00ch,076h,002h,03ah	;81e9   AD=AA+&H276:
	defb 08dh,00eh,0b4h,000h,03ah	;81f3   GOSUB180:
	defb 0bfh,028h,00fh,080h,02ch,00fh,041h,029h,02ch,00fh,00bh,03ah	;81f8   PAINT(128,65),11:
	defb 089h,00eh,0aah,000h	;8204   GOTO170
	defb 000h
l150_fin:

; Los pisos. La sala (AA+&H134), de blanco. En el 1 y el 2 borra una esquina y dibuja la escalera. En el 2, ademas, borra un trozo de raya y dibuja la mesa de amarillo. No hay que decir las direcciones: AD queda siempre al principio del dibujo siguiente
l160:	defw l160_fin,160		;8209   160
	defb 041h,044h,0efh,041h,041h,0f1h,00ch,034h,001h,03ah	;820d   AD=AA+&H134:
	defb 043h,04fh,0efh,00fh,00fh,03ah	;8217   CO=15:
	defb 08dh,00eh,0b4h,000h,03ah	;821d   GOSUB180:
	defb 08bh,053h,053h,0f0h,014h,0dah	;8222   IFSS<3THEN
	defb 043h,04fh,0efh,011h,03ah	;8228   CO=0:
	defb 08dh,00eh,0b4h,000h,03ah	;822d   GOSUB180:
	defb 043h,04fh,0efh,00fh,00fh,03ah	;8232   CO=15:
	defb 08dh,00eh,0b4h,000h,03ah	;8238   GOSUB180:
	defb 08bh,053h,053h,0efh,013h,0dah	;823d   IFSS=2THEN
	defb 043h,04fh,0efh,011h,03ah	;8243   CO=0:
	defb 08dh,00eh,0b4h,000h,03ah	;8248   GOSUB180:
	defb 043h,04fh,0efh,00fh,00ah,03ah	;824d   CO=10:
	defb 08dh,00eh,0b4h,000h	;8253   GOSUB180
	defb 000h
l160_fin:

; Lee el buzon, primero el byte alto, y hace que la proxima llamada vaya ahi
l170:	defw l170_fin,170		;8258   170
	defb 097h,0ddh,0efh,0ffh,097h,028h,052h,046h,029h,0f3h,01ch,000h,001h,0f1h,0ffh,097h,028h,052h,046h,0f1h,012h,029h,03ah	;825c   DEFUSR=PEEK(RF)*256+PEEK(RF+1):
	defb 089h,00eh,08ch,000h	;8273   GOTO140
	defb 000h
l170_fin:

; Dibuja una lista de puntos con LINE. Aqui, el primer punto de cada trazo
l180:	defw l180_fin,180		;8278   180
	defb 058h,0efh,0ffh,097h,028h,041h,044h,029h,03ah	;827c   X=PEEK(AD):
	defb 059h,0efh,0ffh,097h,028h,041h,044h,0f1h,012h,029h,03ah	;8285   Y=PEEK(AD+1):
	defb 041h,044h,0efh,041h,044h,0f1h,013h	;8290   AD=AD+2
	defb 000h
l180_fin:

; El punto siguiente. Y = &HF0 levanta el lapiz; 255, se acabo; lo demas, una raya hasta el
l190:	defw l190_fin,190		;8298   190
	defb 058h,031h,0efh,0ffh,097h,028h,041h,044h,029h,03ah	;829c   X1=PEEK(AD):
	defb 059h,031h,0efh,0ffh,097h,028h,041h,044h,0f1h,012h,029h,03ah	;82a6   Y1=PEEK(AD+1):
	defb 041h,044h,0efh,041h,044h,0f1h,013h,03ah	;82b2   AD=AD+2:
	defb 08bh,059h,031h,0efh,00ch,0f0h,000h,089h,00eh,0b4h,000h	;82ba   IFY1=&HF0GOTO180
	defb 03ah,0a1h,08bh,059h,031h,0efh,00fh,0ffh,0dah	;82c5   ELSEIFY1=255THEN
	defb 08eh	;82ce   RETURN
	defb 03ah,0a1h,0afh,028h,058h,02ch,059h,029h,0f2h,028h,058h,031h,02ch,059h,031h,029h,02ch,043h,04fh,03ah	;82cf   ELSELINE(X,Y)-(X1,Y1),CO:
	defb 058h,0efh,058h,031h,03ah	;82e3   X=X1:
	defb 059h,0efh,059h,031h,03ah	;82e8   Y=Y1:
	defb 089h,00eh,0beh,000h	;82ed   GOTO190
	defb 000h
l190_fin:

; Un punto de dentro de cada letra de SPARTAN X, para el PAINT de la linea 110
l200:	defw l200_fin,200		;82f2   200
	defb 084h,020h,032h,030h,02ch,036h,030h,02ch,038h,030h,02ch,039h,035h,02ch,031h,030h,035h,02ch,031h,033h,030h,02ch,031h,036h	;82f6   DATA 20,60,80,95,105,130,165,180,200
	defb 035h,02ch,031h,038h,030h,02ch,032h,030h,030h	;830e
	defb 000h
l200_fin:

; No hay mas lineas
	defw 00000h		;8318
