# Spartan X - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Spartan X** (Pony / Ponyca, 1985) for the MSX, a 28,854-byte tape with 11 lines of BASIC and a 27,984-byte game.

- **100 %** of the binary explained: 6,771 bytes of code and 21,213 of named data; not one byte unassigned.
- **56.5 %** of the instructions commented, 387 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- What each blow takes and what it costs: [THE GAME](docs/THE-GAME.md). How each of the three fights: [THE ENEMIES](docs/THE-ENEMIES.md).
- The BASIC that paints the backgrounds, line by line: [THE BASIC PROGRAM](docs/THE-BASIC.md). Jackie can kill himself, and other finds: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the tape or running it on an MSX emulated by us.

The site: <https://antxiko.github.io/SpartanX-disassembly/>
(in Spanish: <https://antxiko.github.io/SpartanX-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `spartanx.cas` (sha1 `473dbe1d...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
