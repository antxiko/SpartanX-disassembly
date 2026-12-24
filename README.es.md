# Spartan X - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Spartan X** (Pony / Ponyca, 1985) para MSX, una cinta de 28.854 bytes con 11 líneas de BASIC y un juego de 27.984 bytes.

- **100 %** del binario explicado: 6.771 bytes de código y 21.213 de datos con nombre; ni un byte sin asignar.
- **56,5 %** de las instrucciones comentadas, 387 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Qué quita y qué cansa cada golpe: [EL JUEGO](docs/es/EL-JUEGO.md). Cómo pelea cada uno de los tres: [LOS ENEMIGOS](docs/es/LOS-ENEMIGOS.md).
- El BASIC que pinta los fondos, línea a línea: [EL PROGRAMA EN BASIC](docs/es/EL-BASIC.md). Jackie se puede matar solo, y otros hallazgos: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer la cinta o de ejecutarla en un MSX emulado por nosotros.

La web: <https://antxiko.github.io/SpartanX-disassembly/es/>
(en inglés: <https://antxiko.github.io/SpartanX-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `spartanx.cas` (sha1 `473dbe1d...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
