# Squish'em - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Squish'em** (ASCII, 1984) for the MSX, a 16 KB cartridge.

- **100 %** of the binary explained: 4,543 bytes of code and 11,841 of named data; not one byte unassigned.
- **49.9 %** of the instructions commented, 212 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- How the building rises dot by dot on a computer that cannot do it: [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).
- The enemies, level by level: [THE LEVELS](docs/THE-LEVELS.md).
- Every picture and sound comes from reading the ROM or running it on an MSX emulated by us.

The site: <https://antxiko.github.io/Squishem-disassembly/>
(in Spanish: <https://antxiko.github.io/Squishem-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `squishem.rom` (sha1 `7bf7bd13...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
