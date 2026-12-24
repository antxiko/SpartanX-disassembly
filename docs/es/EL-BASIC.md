# El programa en BASIC

El juego son **dos programas que se pasan el turno**. El BASIC pinta los fondos; el código máquina, todo lo demás.

Cuando el juego necesita un fondo nuevo, apunta por dónde quiere seguir y **vuelve al BASIC** (`deja_y_vuelve`, 0x9093). El BASIC pinta, lee el apunte y lo llama ahí.

Son 11 líneas. Los dibujos no están en ellas: son listas de puntos que vienen con el juego.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>100</b> KEYOFF:COLOR15,0,0:SCREEN0,2,0,1,1:CLEAR100,&amp;HCFFF:FORI=&amp;HF200TO&amp;HF32F:POKEI,0:NEXT:CLEAR10,&amp;H868F:STOPON:AA=&amp;H8580:LOCATE10,11:PRINT"LOADING  SPARTAN X":BLOAD"CAS:SP.BIN"</pre>

Prepara la pantalla y la memoria y carga el juego. Fondo negro, SCREEN 0 sin clic de teclado; con el límite en &amp;HCFFF pone a 0 de &amp;HF200 a &amp;HF32F, que es donde acabará el juego y el sitio del fondo del tercer enemigo; después baja el límite a &amp;H868F, por debajo de casi todo el binario. STOP ON sin ON STOP: CTRL+STOP ya no para el programa. AA es la dirección de los dibujos de puntos. BLOAD sin ,R: solo carga

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>110</b> SCREEN2,2:CLS:AD=AA:CO=8:GOSUB180:RESTORE:FORI=0TO8:READX:PAINT(X,43),8:NEXT:RF=&amp;H8FF0:EF=RF+15:DEFUSR1=&amp;HB580:DEFUSR2=&amp;HB59F:A=USR1(0):IFPEEK(EF)=0THENCLS:LINE(0,16)-(255,136),7,BF:LINE-(0,191),11,BF:A=USR2(0):GOTO110</pre>

La portada. Dibuja el rótulo SPARTAN X (AA) de rojo, rellena sus nueve letras con PAINT por los puntos (X,43) y llama a &amp;HB580, que pone los letreros y espera. RF, &amp;H8FF0, es el buzón por donde el juego dice dónde seguir; EF, &amp;H8FFF, el recado. Si nadie ha apretado la barra, pinta cielo y campo, enseña la escena de Barcelona (&amp;HB59F) y vuelta a empezar

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>120</b> DEFUSR=&amp;H9000:SCREEN0:LOCATE7,11:PRINT"CURSOR or JOYSTICK (0 or 1)"</pre>

Empieza una partida: la próxima llamada irá a &amp;H9000. Pregunta el mando

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>130</b> A$=INKEY$:IFA$&lt;&gt;"0"ANDA$&lt;&gt;"1"GOTO130ELSEPOKE&amp;H9072,SGN(VAL(A$)):SCREEN2</pre>

Espera un 0 o un 1 y lo guarda en &amp;H9072: es el número que el juego pasa a GTSTCK y GTTRIG

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>140</b> POKEEF,255:A=USR(0):SS=(PEEK(&amp;H9003)-1)MOD4:A=PEEK(EF):IFA=0GOTO110ELSEIFA=1GOTO120</pre>

El bucle de todo el juego. Llama al código máquina, que vuelve cada vez que hace falta un fondo nuevo. SS es la escena, 0 a 3: la calle y los tres pisos. El recado: 0, a la portada; 1, otra partida; 255, seguir

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>150</b> CLS:IFSS=0THENLINE(0,0)-(255,63),7,BF:LINE(0,64)-(255,191),3,BF:CO=11:AD=AA+&amp;H276:GOSUB180:PAINT(128,65),11:GOTO170</pre>

La calle: cielo azul claro, campo verde y la carretera (AA+&amp;H276), de amarillo claro y rellena con PAINT

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>160</b> AD=AA+&amp;H134:CO=15:GOSUB180:IFSS&lt;3THENCO=0:GOSUB180:CO=15:GOSUB180:IFSS=2THENCO=0:GOSUB180:CO=10:GOSUB180</pre>

Los pisos. La sala (AA+&amp;H134), de blanco. En el 1 y el 2 borra una esquina y dibuja la escalera. En el 2, además, borra un trozo de raya y dibuja la mesa de amarillo. No hay que decir las direcciones: AD queda siempre al principio del dibujo siguiente

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>170</b> DEFUSR=PEEK(RF)*256+PEEK(RF+1):GOTO140</pre>

Lee el buzón, primero el byte alto, y hace que la próxima llamada vaya ahí

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>180</b> X=PEEK(AD):Y=PEEK(AD+1):AD=AD+2</pre>

Dibuja una lista de puntos con LINE. Aquí, el primer punto de cada trazo

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>190</b> X1=PEEK(AD):Y1=PEEK(AD+1):AD=AD+2:IFY1=&amp;HF0GOTO180ELSEIFY1=255THENRETURNELSELINE(X,Y)-(X1,Y1),CO:X=X1:Y=Y1:GOTO190</pre>

El punto siguiente. Y = &amp;HF0 levanta el lápiz; 255, se acabó; lo demás, una raya hasta él

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>200</b> DATA 20,60,80,95,105,130,165,180,200</pre>

Un punto de dentro de cada letra de SPARTAN X, para el PAINT de la línea 110
