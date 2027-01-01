# Por dentro

| | |
|---|---|
| Bytes explicados | 16.384, el 100 % |
| Código | 4.543 bytes |
| Datos | 11.841 bytes |
| Instrucciones | 2.153 |
| Comentadas | 1.075, el 49,9 % |
| Rutinas y etiquetas | 212 |
| sha1 del volcado | `7bf7bd134ddf9ed5b489f7f2eb0aa26bb2428fc9` |

El listado reensambla en **el mismo cartucho, byte a byte**. De los comentarios, 168 están escritos a mano, además de los nombres de las rutinas; el resto dicen qué variable, qué dato o qué rutina de la BIOS es cada cosa.

## Un edificio que sube de punto en punto

El MSX no sabe mover la pantalla: lo normal es ir a saltos de ocho puntos. Aquí el edificio se desliza suave, y el truco es bonito.

Al arrancar, el juego dibuja **ocho veces el mismo juego de letras**, cada una un punto más abajo que la anterior (`prepara_los_ocho_juegos`, 0x84D5). Luego, para subir un punto, no mueve nada: **le dice al chip que use el juego siguiente** (`sube_el_edificio`, 0x84C9). Solo cada ocho hay que escribir una fila nueva.

## Animarlos a todos de golpe

Con los bichos hace lo mismo. Sus dibujos están **dos veces en la memoria del chip de vídeo**, una por postura, y cada ocho cuadros cambia de tabla: todos mueven las patas a la vez, escribiendo un solo número (`mueve_las_piernas_de_todos`, 0x8645). Hay una tercera, con el paracaídas.

## Quién toca a quién

Para saber si algo te ha dado, el juego se lo pregunta **al chip de vídeo**, que avisa cuando dos sprites se tocan. No dice cuáles, así que luego mira si hay un bicho a menos de 14 puntos.

## Seis pisos, seis bichos

Cada piso a la vista tiene un bicho o un premio, y nada más. Todo lo de cada uno está en columnas de seis bytes: línea, columna, dibujo, color, dirección, clase y cuenta. Cuando entra un piso nuevo, **se corre todo un byte** (`piso_nuevo`, 0x8B98), y el de más abajo desaparece.

## Medio espejo

De cada bicho que mira a un lado solo hay un dibujo en el cartucho: el otro lo saca el juego al empezar, dándole la vuelta (`dale_la_vuelta`, 0x86E2).

## Qué se ha comprobado

- Las escenas se han montado poniendo en la memoria el nivel, el piso o el bicho, y dejando luego correr el juego en nuestro emulador. Aplastar, caerse, coger el maletín y bajar en paracaídas los hace el cartucho.
- Los sonidos sueltos, igual: se pide cada uno por su variable.
- El asterisco lo hemos leído, no probado.
- No está probado en un MSX de verdad.
