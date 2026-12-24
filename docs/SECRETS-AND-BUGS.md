# Secrets and bugs

## The last game of whoever recorded the tape

The game was saved just as it was in memory, **with a freshly lost game inside** (`DATA_record`, 0x93AF, and what follows): level 1, second floor, **3,120 points**, no lives, and playing with a joystick. The enemy had 55 out of 124 energy left, and was in the pose of having just thrown Jackie through the air.

## Dying of tiredness

Blows at the air are tiring too. **Stamping without stopping, Jackie dies on his own**: after 40, without anybody touching him.

## Level 11

![a chain of motorbikes](imagenes/nivel_11_motos.gif)

*With the level set by us in memory.*

To decide whether a motorbike comes out, the game draws lots among "four times the kilometres, plus twenty". The sum does not fit in a byte: with 59 kilometres it gives **zero**, and out of zero it always comes up. **From 17 to 19 motorbikes per kilometre** come out, where the usual is one to three.

## Scene 256

![the extra stairs](imagenes/piso_3_escena_256.png)

The game counts scenes in a byte. On level 64, the counter goes back to zero:

- The difficulty **goes back to the beginning**.
- **The one with the sword never attacks.**
- BASIC gets muddled and paints, on the third floor, stairs that do not belong there.

*Also tested by changing memory. Nobody has got that far by playing, as far as we know.*

## The program among the drawings

![two routines painted](imagenes/programa_en_las_figuras.png)

Two of the figures are not drawings: they are **two pieces of the program**, the ones for the title, tucked into the gap. Painted as if they were figures they look like this.

## Others

- **The typo**: CONGRAULATIONS!
- **The points roll over** at 655,360. Tested by changing memory.
- **Chance is always the same after loading.** With the same keys at the same moments, the same game comes out.
- **Two drawings have a stray dot** in the air: the punch in the air, and a somersault.
- **CTRL+STOP does not stop the program.**
- **Leftovers of the author's text**: only six bytes, an "H" and an "L", "CL". In The Protector, by the same author, whole lines were left.
- **Six bytes of program nobody uses** (`DATA_sin_uso_espera_barra`, 0x90A2).

We have found no codes or cheats: the game only looks at the arrows, the space bar and the joystick.

## The Italian copy

![Missione](imagenes/version_missione.png)

*Top, the Japanese one; bottom, the Italian one.*

**"Missione"**, in an Edigamma magazine. They translated the texts and removed Jackie Chan, Pony, Toho-Towa and T. Otsuka. They touched nothing of the program. **They translated the typo too: CONGRAULAZIONI!** And they left BARCELONA IN SPAIN, SILVIA and HELP!

The Japanese disk holds the same game, byte for byte.
