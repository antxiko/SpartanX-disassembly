# The sound

The MP3s come from running the tape's engine and synthesising what it writes to the sound chip: they are not recorded from an MSX.

## The music

| | |
|---|---|
| The fight | <audio controls src="audio/musica_pelea.mp3"></audio> |
| Before each street and each fight | <audio controls src="audio/melodia_empieza.mp3"></audio> |
| You clear a floor, or the street | <audio controls src="audio/melodia_piso.mp3"></audio> |
| You clear the level | <audio controls src="audio/melodia_nivel.mp3"></audio> |
| Game over | <audio controls src="audio/melodia_game_over.mp3"></audio> |
| The man in blue comes for Silvia | <audio controls src="audio/melodia_raptor.mp3"></audio> |
| HELP! | <audio controls src="audio/melodia_socorro.mp3"></audio> |

We have not identified any of them.

## A language for writing music

The tunes are written with **pairs of a letter and a number** (`toca_melodia`, 0x89A5). The one before a fight is this:

    A2B2D4D4D4C2B2A6@2A2B2C4C4C4B2A2C6

The letter is the note: A is C, B is D, C is E, and so on for two octaves. The `@` is a silence. The number is how long it lasts, from 0 to 6. It is not BASIC's language: the author made it up.

While one of these plays, the game stops. The one for the fight is separate, in two voices, and is **the same engine as in The Protector**, by the same author.

## The effects

| | |
|---|---|
| Punch | <audio controls src="audio/fx_punetazo.mp3"></audio> |
| Kick | <audio controls src="audio/fx_patada.mp3"></audio> |
| A blow that lands | <audio controls src="audio/fx_golpe_dado.mp3"></audio> |
| He grabs you | <audio controls src="audio/fx_agarre.mp3"></audio> |
| Stamp | <audio controls src="audio/fx_pisoton.mp3"></audio> |
| Through the air | <audio controls src="audio/fx_por_los_aires.mp3"></audio> |
| Fall | <audio controls src="audio/fx_caida.mp3"></audio> |
| Jump | <audio controls src="audio/fx_salto.mp3"></audio> |
| You lose | <audio controls src="audio/fx_derrota.mp3"></audio> |
| You win | <audio controls src="audio/fx_victoria.mp3"></audio> |
| Extra life | <audio controls src="audio/fx_vida_extra.mp3"></audio> |
| Steps on the street | <audio controls src="audio/fx_calle_pisadas.mp3"></audio> |
| The jump on the street | <audio controls src="audio/fx_calle_salto.mp3"></audio> |
| A motorbike | <audio controls src="audio/fx_moto.mp3"></audio> |
