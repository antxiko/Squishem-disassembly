#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = "Squish'em"
EDITOR = 'ASCII'
ANIO = 1984
REPOSITORIO = 'https://github.com/antxiko/Squishem-disassembly'
SHA1 = '7bf7bd134ddf9ed5b489f7f2eb0aa26bb2428fc9'
TAM = 16384
CODIGO = 4543
DATOS = 11841
RUTINAS = 212
INSTRUCCIONES = 2153
COMENTARIOS = 1075


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': "<em>Squish'em</em> es un juego de ASCII de 1984 para MSX. Todos los derechos sobre el juego siguen siendo de sus "
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': "<em>Squish'em</em> is a 1984 ASCII game for the MSX. All rights in the game remain with their holders. This is "
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': "Squish'em - desensamblado comentado",
        'claim': 'Trepar 48 pisos de vigas pisando bichos, mientras te tiran ruedas, espadas y retretes. Aqu&iacute; '
                 'est&aacute;n <b>los bichos de cada nivel</b>, <b>lo que pasa al llegar arriba</b> y el truco con el que <b>el '
                 'edificio sube suave</b> en un ordenador que no sabe mover la pantalla.',
        'ficha': ['<b>ASCII, 1984</b>',
                  '<b>Sirius Software, de Tony Ngo</b>',
                  '<b>MSX: Uriah Barnett</b>',
                  '<b>16 KB</b>',
                  'Volcado <b>7bf7bd13...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': "Squish'em - commented disassembly",
        'claim': 'Climb 48 floors of girders, stepping on enemies, while wheels, swords and toilets are thrown at you. Here are '
                 '<b>the enemies of each level</b>, <b>what happens at the top</b>, and the trick that makes <b>the building '
                 'rise smoothly</b> on a computer that cannot move its screen.',
        'ficha': ['<b>ASCII, 1984</b>',
                  '<b>Sirius Software, by Tony Ngo</b>',
                  '<b>MSX: Uriah Barnett</b>',
                  '<b>16 KB</b>',
                  'Dump <b>7bf7bd13...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'girders, boots and a suitcase', 'vigas, botas y un malet&iacute;n'),
  ('THE-LEVELS.html',
   'LOS-NIVELES.html',
   'The levels',
   'Los niveles',
   'sixteen, each with its enemy',
   'diecis&eacute;is, cada uno con su bicho'),
  ('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'nine, in MP3', 'nueve, en MP3')],
 [('SECRETS.html',
   'SECRETOS.html',
   'Secrets',
   'Secretos',
   'the initials on the falling computer',
   'las iniciales del ordenador que cae')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'eight character sets to scroll smoothly',
   'ocho juegos de letras para subir suave')]]

VIEJAS = {}

LOGOTIPO = 'rotulo.png'
