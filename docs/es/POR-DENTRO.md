# Por dentro

## Rehacer la cinta

La cinta no se distribuye. Con la tuya en la raíz como `spartanx.cas` (28.854 bytes, sha1 `473dbe1dc843f4c43576c401399e47b8738982dd`):

    make comprueba    # el sha256 del volcado
    make              # trazado, listados, la cinta montada byte a byte y comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y una BIOS de MSX)
    make web          # las páginas, con Jekyll

## Las cifras

| | |
|---|---|
| bytes del juego | 27.984 |
| de ellos, código | 6.771 |
| y datos, con nombre | 21.213 |
| bytes sin identificar | 0 |
| instrucciones | 3.319 |
| instrucciones comentadas | 1.876 (56,5 %) |
| rutinas y etiquetas | 387 |

## Las comprobaciones

- **2.480 pantallas** de la partida de cinco niveles y **3.709** de los GIF, pintadas desde la cinta y comparadas con ella en marcha: 0 puntos distintos.
- La partida entera, repetida desde encender.

El ritmo está medido en nuestro emulador, no en un MSX. El joystick solo lo hemos leído en el listado.

## Las figuras

Son 134, de 32 por 32 puntos y un solo color. Jackie mira a la derecha en las 60 primeras y a la izquierda en las 60 siguientes, que son casi todas su espejo.

El de la espada es especial: **no es un sprite**. Se dibuja sobre el fondo, guardando antes lo que tapa. Solo la hoja de la espada es un sprite.

## Los parientes

T. Otsuka firma también The Protector, The Police Story y Project A. Comparten las letras, el azar, el marcador y poco más: del programa, un 9,0 % con el primero, un 5,3 % con el segundo y un 4,6 % con el tercero.

Con Kung-Fu Master, de ASCII, no tiene ni un byte en común.

## La memoria

| Dirección | Qué hay |
|---|---|
| 0x8580 | las listas de puntos: el rótulo, las salas, la carretera |
| 0x8FF0 | el apunte para el BASIC: por dónde seguir |
| 0x9003 | la escena |
| 0x93AF | el récord |
| 0x93B1 | los puntos |
| 0x93B6 | las vidas |
| 0x93B9 | la energía de Jackie |
| 0x93E0 | la del enemigo |
| 0xA360 | los kilómetros |
| 0xAA00 | las figuras |
