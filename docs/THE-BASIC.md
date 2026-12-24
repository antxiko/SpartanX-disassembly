# The BASIC program

The game is **two programs that take turns**. BASIC paints the backgrounds; machine code does everything else.

When the game needs a new background, it notes where it wants to go on and **returns to BASIC** (`deja_y_vuelve`, 0x9093). BASIC paints, reads the note and calls it there.

It is 11 lines. The drawings are not in them: they are lists of points that come with the game.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>100</b> KEYOFF:COLOR15,0,0:SCREEN0,2,0,1,1:CLEAR100,&amp;HCFFF:FORI=&amp;HF200TO&amp;HF32F:POKEI,0:NEXT:CLEAR10,&amp;H868F:STOPON:AA=&amp;H8580:LOCATE10,11:PRINT"LOADING  SPARTAN X":BLOAD"CAS:SP.BIN"</pre>

Sets up screen and memory and loads the game. Black background, SCREEN 0 with no key click; with the limit at &amp;HCFFF it zeroes &amp;HF200 to &amp;HF32F, where the game will end and where the third enemy's background is saved; then it lowers the limit to &amp;H868F, below almost all of the binary. STOP ON with no ON STOP: CTRL+STOP no longer breaks the program. AA is the address of the point drawings. BLOAD without ,R: it only loads

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>110</b> SCREEN2,2:CLS:AD=AA:CO=8:GOSUB180:RESTORE:FORI=0TO8:READX:PAINT(X,43),8:NEXT:RF=&amp;H8FF0:EF=RF+15:DEFUSR1=&amp;HB580:DEFUSR2=&amp;HB59F:A=USR1(0):IFPEEK(EF)=0THENCLS:LINE(0,16)-(255,136),7,BF:LINE-(0,191),11,BF:A=USR2(0):GOTO110</pre>

The title. Draws the SPARTAN X lettering (AA) in red, fills its nine letters with PAINT from points (X,43) and calls &amp;HB580, which writes the texts and waits. RF, &amp;H8FF0, is the mailbox where the game says where to go on; EF, &amp;H8FFF, the message. If nobody has pressed the space bar, it paints sky and field, shows the Barcelona scene (&amp;HB59F) and starts again

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>120</b> DEFUSR=&amp;H9000:SCREEN0:LOCATE7,11:PRINT"CURSOR or JOYSTICK (0 or 1)"</pre>

Starts a game: the next call will go to &amp;H9000. Asks for the controller

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>130</b> A$=INKEY$:IFA$&lt;&gt;"0"ANDA$&lt;&gt;"1"GOTO130ELSEPOKE&amp;H9072,SGN(VAL(A$)):SCREEN2</pre>

Waits for a 0 or a 1 and stores it at &amp;H9072: the number the game hands to GTSTCK and GTTRIG

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>140</b> POKEEF,255:A=USR(0):SS=(PEEK(&amp;H9003)-1)MOD4:A=PEEK(EF):IFA=0GOTO110ELSEIFA=1GOTO120</pre>

The loop of the whole game. Calls the machine code, which returns every time a new background is needed. SS is the scene, 0 to 3: the street and the three floors. The message: 0, to the title; 1, another game; 255, go on

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>150</b> CLS:IFSS=0THENLINE(0,0)-(255,63),7,BF:LINE(0,64)-(255,191),3,BF:CO=11:AD=AA+&amp;H276:GOSUB180:PAINT(128,65),11:GOTO170</pre>

The street: light blue sky, green field and the road (AA+&amp;H276) filled with colour 11, light yellow

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>160</b> AD=AA+&amp;H134:CO=15:GOSUB180:IFSS&lt;3THENCO=0:GOSUB180:CO=15:GOSUB180:IFSS=2THENCO=0:GOSUB180:CO=10:GOSUB180</pre>

The floors. The room (AA+&amp;H134), in white. On 1 and 2 it erases a corner and draws the stairs. On 2 it also erases a stretch of line and draws the table in yellow. No addresses needed: AD is always left at the start of the next drawing

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>170</b> DEFUSR=PEEK(RF)*256+PEEK(RF+1):GOTO140</pre>

Reads the mailbox, high byte first, and makes the next call go there

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>180</b> X=PEEK(AD):Y=PEEK(AD+1):AD=AD+2</pre>

Draws a list of points with LINE. Here, the first point of each stroke

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>190</b> X1=PEEK(AD):Y1=PEEK(AD+1):AD=AD+2:IFY1=&amp;HF0GOTO180ELSEIFY1=255THENRETURNELSELINE(X,Y)-(X1,Y1),CO:X=X1:Y=Y1:GOTO190</pre>

The next point. Y = &amp;HF0 lifts the pencil; 255, finished; anything else, a line up to it

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:6px 0 6px 12px;margin:0"><b>200</b> DATA 20,60,80,95,105,130,165,180,200</pre>

A point inside each letter of SPARTAN X, for the PAINT on line 110
