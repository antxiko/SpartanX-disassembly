#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Spartan X'
EDITOR = 'Pony'
ANIO = 1985
REPOSITORIO = 'https://github.com/antxiko/SpartanX-disassembly'
SHA1 = '473dbe1dc843f4c43576c401399e47b8738982dd'
TAM = 27984
CODIGO = 6771
DATOS = 21213
RUTINAS = 387
INSTRUCCIONES = 3319
COMENTARIOS = 1876


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Spartan X</em> es un juego de Pony de 1985, con la marca Ponyca, para MSX. Todos los derechos sobre el juego siguen '
       'siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>Spartan X</em> is a 1985 Pony (Ponyca) game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Spartan X - desensamblado comentado',
        'claim': 'Jackie Chan en Barcelona: una calle llena de motos y tres peleas para rescatar a Silvia. Aqu&iacute; '
                 'est&aacute; entero y comentado, con <b>lo que quita y lo que cansa cada golpe</b>. Y sus secretos: <b>Jackie '
                 'se puede matar solo, de cansancio</b>, en la cinta qued&oacute; grabada <b>la &uacute;ltima partida de quien '
                 'la hizo</b>, y en el nivel 11 las motos salen en cadena por un fallo.',
        'ficha': ['Pony, marca Ponyca - <b>1985</b>',
                  'por <b>T. Otsuka</b>',
                  'cinta de <b>28.854 bytes</b>',
                  '<b>MSX</b>',
                  'Volcado <b>473dbe1d...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro. Donde hemos tocado algo para ense&ntilde;arlo, est&aacute; dicho.'},
 'en': {'titulo': 'Spartan X - commented disassembly',
        'claim': 'Jackie Chan in Barcelona: a street full of motorbikes and three fights to rescue Silvia. Here it is whole and '
                 'commented, with <b>what each blow takes and what it costs</b>. And its secrets: <b>Jackie can kill himself, '
                 'out of tiredness</b>, the tape still holds <b>the last game played by whoever made it</b>, and on level 11 the '
                 'motorbikes come out in a chain because of a bug.',
        'ficha': ['Pony, Ponyca label - <b>1985</b>',
                  'by <b>T. Otsuka</b>',
                  '<b>28,854-byte</b> tape',
                  '<b>MSX</b>',
                  'Dump <b>473dbe1d...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's data</b> or "
                 'from <b>running it</b> on an emulator of ours. Where we changed something to show it, it says so.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the street, the floors, the controls and every blow',
   'la calle, los pisos, los controles y cada golpe'),
  ('THE-ENEMIES.html',
   'LOS-ENEMIGOS.html',
   'The enemies',
   'Los enemigos',
   'the three of them, how they fight and how to beat them',
   'los tres, c&oacute;mo pelean y c&oacute;mo se les gana'),
  ('THE-LEVELS.html',
   'LOS-NIVELES.html',
   'The levels',
   'Los niveles',
   'what changes in each one, and five levels played',
   'qu&eacute; cambia en cada uno, y cinco niveles jugados'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the screens, Jackie, Silvia, the motorbikes and the rooms',
   'las pantallas, Jackie, Silvia, las motos y las salas'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'the tunes, the effects and the language they are written in',
   'las melod&iacute;as, los efectos y el lenguaje en que est&aacute;n escritos'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'all of them, translated', 'todos, traducidos')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the recorded game, the chain of motorbikes, scene 256 and the Italian copy',
   'la partida grabada, las motos en cadena, la escena 256 y la copia italiana')],
 [('THE-BASIC.html',
   'EL-BASIC.html',
   'The BASIC program',
   'El programa en BASIC',
   'the 11 lines, explained',
   'las 11 l&iacute;neas, explicadas'),
  ('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'rebuilding the tape, the figures and the memory',
   'rehacer la cinta, las cifras y la memoria')]]

VIEJAS = {}

LOGOTIPO = 'titulo.png'
