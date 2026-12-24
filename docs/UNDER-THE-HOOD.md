# Under the hood

## Rebuilding the tape

The tape is not distributed. With yours in the root as `spartanx.cas` (28,854 bytes, sha1 `473dbe1dc843f4c43576c401399e47b8738982dd`):

    make comprueba    # the sha256 of the dump
    make              # tracing, listings, the tape put together byte for byte and checks
    make test         # the tests (the ones on the game need gcc and an MSX BIOS)
    make web          # the pages, with Jekyll

The listing, the names and the comments are in Spanish.

## The figures

| | |
|---|---|
| bytes of the game | 27,984 |
| of which, code | 6,771 |
| and data, named | 21,213 |
| unidentified bytes | 0 |
| instructions | 3,319 |
| commented instructions | 1,876 (56.5%) |
| routines and labels | 387 |

## The checks

- **2,480 screens** of the five-level game and **3,709** from the GIFs, painted from the tape and compared with it running: 0 pixels of difference.
- The whole game, repeated from switching on.

The pace is measured on our emulator, not on an MSX. The joystick we have only read in the listing.

## The drawings

There are 134, 32 by 32 pixels and a single colour. Jackie faces right in the first 60 and left in the next 60, which are nearly all their mirror image.

The one with the sword is special: **he is not a sprite**. He is drawn over the background, saving first what he covers. Only the blade is a sprite.

## The relatives

T. Otsuka also signs The Protector, The Police Story and Project A. They share the letters, the chance, the scoreboard and little else: of the program, 9.0% with the first, 5.3% with the second and 4.6% with the third.

With ASCII's Kung-Fu Master it does not share a single byte.

## The memory

| Address | What is there |
|---|---|
| 0x8580 | the lists of points: the lettering, the rooms, the road |
| 0x8FF0 | the note for BASIC: where to go on |
| 0x9003 | the scene |
| 0x93AF | the high score |
| 0x93B1 | the points |
| 0x93B6 | the lives |
| 0x93B9 | Jackie's energy |
| 0x93E0 | the enemy's |
| 0xA360 | the kilometres |
| 0xAA00 | the drawings |
