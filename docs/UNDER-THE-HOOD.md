# Under the hood

| | |
|---|---|
| Bytes explained | 16,384, 100% |
| Code | 4,543 bytes |
| Data | 11,841 bytes |
| Instructions | 2,153 |
| Commented | 1,075, 49.9% |
| Routines and labels | 212 |
| sha1 of the dump | `7bf7bd134ddf9ed5b489f7f2eb0aa26bb2428fc9` |

The listing reassembles into **the same cartridge, byte for byte**. Of the comments, 168 are written by hand, besides the names of the routines; the rest say which variable, which data or which BIOS routine each thing is. Names and comments in the listing are in Spanish.

## A building that rises dot by dot

The MSX cannot move the screen: the usual thing is to go in jumps of eight dots. Here the building slides smoothly, and the trick is a lovely one.

On starting, the game draws **the same character set eight times**, each one dot lower than the last (`prepara_los_ocho_juegos`, 0x84D5). Then, to go up one dot, it moves nothing: **it tells the chip to use the next set** (`sube_el_edificio`, 0x84C9). Only every eight does it have to write a new row.

## Animating them all at once

It does the same with the enemies. Their pictures are **twice in the video chip's memory**, once per pose, and every eight frames it switches tables: they all move their legs at once, by writing a single number (`mueve_las_piernas_de_todos`, 0x8645). There is a third, with the parachute.

## Who touches whom

To know whether something has hit you, the game asks **the video chip**, which warns when two sprites touch. It does not say which, so the game then looks for an enemy within 14 dots.

## Six floors, six enemies

Each floor in view has one enemy or one prize, and nothing else. Everything about them is in columns of six bytes: row, column, picture, colour, direction, kind and count. When a new floor comes in, **it is all shifted by one byte** (`piso_nuevo`, 0x8B98), and the lowest one disappears.

## Half a mirror

The cartridge holds only one picture of each enemy that faces a side: the game makes the other on starting, by flipping it (`dale_la_vuelta`, 0x86E2).

## What has been checked

- The scenes were set up by putting the level, the floor or the enemy in memory and then letting the game run on our emulator. Squishing, falling, taking the suitcase and parachuting down are done by the cartridge.
- The separate sounds, likewise: each is asked for through its variable.
- The asterisk we have read, not tried.
- It has not been tried on a real MSX.
