# El sonido

Los MP3 salen de ejecutar el motor de la cinta y sintetizar lo que escribe en el chip de sonido: no están grabados de un MSX.

## La música

| | |
|---|---|
| La pelea | <audio controls src="../audio/musica_pelea.mp3"></audio> |
| Antes de cada calle y de cada pelea | <audio controls src="../audio/melodia_empieza.mp3"></audio> |
| Pasas un piso, o la calle | <audio controls src="../audio/melodia_piso.mp3"></audio> |
| Pasas el nivel | <audio controls src="../audio/melodia_nivel.mp3"></audio> |
| Fin de la partida | <audio controls src="../audio/melodia_game_over.mp3"></audio> |
| El hombre de azul llega a por Silvia | <audio controls src="../audio/melodia_raptor.mp3"></audio> |
| HELP! | <audio controls src="../audio/melodia_socorro.mp3"></audio> |

No hemos identificado ninguna.

## Un lenguaje para escribir música

Las melodías están escritas con **parejas de letra y número** (`toca_melodia`, 0x89A5). La que suena antes de pelear es esta:

    A2B2D4D4D4C2B2A6@2A2B2C4C4C4B2A2C6

La letra es la nota: la A es do, la B re, la C mi, y así dos octavas. La `@` es un silencio. El número es lo que dura, de 0 a 6. No es el lenguaje del BASIC: lo inventó el autor.

Mientras suena una de estas, el juego se para. La de la pelea va aparte, a dos voces, y es **el mismo motor que en The Protector**, del mismo autor.

## Los efectos

| | |
|---|---|
| Puñetazo | <audio controls src="../audio/fx_punetazo.mp3"></audio> |
| Patada | <audio controls src="../audio/fx_patada.mp3"></audio> |
| Golpe que da | <audio controls src="../audio/fx_golpe_dado.mp3"></audio> |
| Te agarra | <audio controls src="../audio/fx_agarre.mp3"></audio> |
| Pisotón | <audio controls src="../audio/fx_pisoton.mp3"></audio> |
| Por los aires | <audio controls src="../audio/fx_por_los_aires.mp3"></audio> |
| Caída | <audio controls src="../audio/fx_caida.mp3"></audio> |
| Salto | <audio controls src="../audio/fx_salto.mp3"></audio> |
| Pierdes | <audio controls src="../audio/fx_derrota.mp3"></audio> |
| Ganas | <audio controls src="../audio/fx_victoria.mp3"></audio> |
| Vida extra | <audio controls src="../audio/fx_vida_extra.mp3"></audio> |
| Los pasos en la calle | <audio controls src="../audio/fx_calle_pisadas.mp3"></audio> |
| El salto en la calle | <audio controls src="../audio/fx_calle_salto.mp3"></audio> |
| Una moto | <audio controls src="../audio/fx_moto.mp3"></audio> |
