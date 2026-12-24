# Secretos y fallos

## La última partida de quien grabó la cinta

El juego se guardó tal como estaba en la memoria, **con una partida recién perdida dentro** (`DATA_record`, 0x93AF, y lo que sigue): nivel 1, segundo piso, **3.120 puntos**, sin vidas, y jugando con joystick. Al enemigo le quedaban 55 de 124 de energía, y estaba en la postura de acabar de lanzar a Jackie por los aires.

## Morirse de cansancio

Los golpes al aire también cansan. **Dando pisotones sin parar, Jackie se muere solo**: a los 40, sin que nadie le toque.

## El nivel 11

![motos en cadena](../imagenes/nivel_11_motos.gif)

*Con el nivel puesto por nosotros en la memoria.*

Para decidir si sale una moto, el juego sortea entre «cuatro por los kilómetros, más veinte». La cuenta no le cabe en un byte: con 59 kilómetros da **cero**, y entre cero siempre toca. Salen **de 17 a 19 motos por kilómetro**, donde lo normal son de una a tres.

## La escena 256

![la escalera de más](../imagenes/piso_3_escena_256.png)

El juego cuenta las escenas en un byte. En el nivel 64, el contador vuelve a cero:

- La dificultad **vuelve a la del principio**.
- **El de la espada no ataca nunca.**
- El BASIC se lía y pinta en el tercer piso una escalera que no le toca.

*También probado cambiando la memoria. Nadie ha llegado hasta ahí jugando, que sepamos.*

## El programa entre los dibujos

![dos rutinas pintadas](../imagenes/programa_en_las_figuras.png)

Dos de las figuras no son dibujos: son **dos trozos del programa**, los de la portada, metidos en el hueco. Pintados como si fueran figuras salen así.

## Otros

- **La errata**: CONGRAULATIONS!
- **Los puntos dan la vuelta** a los 655.360. Probado cambiando la memoria.
- **El azar es siempre el mismo al cargar.** Con las mismas teclas en los mismos momentos, sale la misma partida.
- **Dos dibujos tienen un punto suelto** en el aire: el puñetazo en el aire, y una voltereta.
- **CTRL+STOP no para el programa.**
- **Restos del texto del autor**: solo seis bytes, un «H» y un «L», «CL». En The Protector, del mismo autor, quedaron líneas enteras.
- **Seis bytes de programa que nadie usa** (`DATA_sin_uso_espera_barra`, 0x90A2).

No hemos encontrado claves ni trucos: el juego solo mira las flechas, la barra y el joystick.

## La copia italiana

![Missione](../imagenes/version_missione.png)

*Arriba, la japonesa; debajo, la italiana.*

**«Missione»**, en una revista de Edigamma. Tradujeron los textos y quitaron a Jackie Chan, a Pony, a Toho-Towa y a T. Otsuka. Del programa no tocaron nada. **La errata la tradujeron también: CONGRAULAZIONI!** Y se dejaron BARCELONA IN SPAIN, SILVIA y HELP!

El disquete japonés lleva el mismo juego, byte a byte.
