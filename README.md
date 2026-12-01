# PETSCII Panic! — Autumn Edition

A lawn-defense game for the Commodore 64, written in C64 BASIC V2, dressed up for autumn, Halloween and Thanksgiving. Hold the lawn against six waves of zombies while the leaves come down.

- Get it: https://m0nde.itch.io/petscii-panic (pay what you want)
- Watch the autumn trailer in your browser on the itch page

```
  PETSCII PANIC! V05 AUTUMN

  HOLD THE LAWN AGAINST 6 ZOMBIE WAVES

  JOYSTICK (PORT 2)   KEYBOARD
  STICK ... MOVE      W A S D . MOVE
  FIRE .... PLANT     SPACE ... PLANT
  KEYS 1-4 CHOOSE SEED (BOTH MODES)

  1 PEASHOOTER  100  SHOOTS ITS LANE
  2 SUNFLOWER    50  MAKES MORE SUN
  3 WALL-NUT     50  BLOCKS ZOMBIES
  4 CHERRY BOMB 150+ CLEARS A 3X3 AREA

  EACH LANE HAS ONE LAWNMOWER. IF A
  ZOMBIE GETS PAST IT AGAIN, GAME OVER!
```

## What's autumn about it

- **Jack-o'-lanterns.** The wall-nut is a big fat jack-o'-lantern with a glowing grin. It cracks and breaks apart as the zombies chew on it, just like the wall-nut did.
- **Pumpkin heads.** The basic zombie shambles in with a carved jack-o'-lantern for a head.
- **A leaf cap.** The peashooter wears an orange leaf with a little green stalk.
- **Falling leaves.** Orange, brown, red and yellow leaves fall all the time:
  - In the menu's lawn they flutter down behind the plants and zombies and pile up on the grass.
  - In both games two layers of leaves drift down over the lawn at different speeds, swaying as they go, with a strip of fallen leaves under the bottom lane.
- **Wind on the beat.** Every drum hit in the music is a gust that blows the leaves to the right, before they settle back. With one SID the music has no drums, so the gusts follow the bass instead.
- **The autumn trailer.** The huge lane from the PETSCII Panic! trailer with the costumes and the leaves, and a scroller wishing everyone a happy Halloween and a happy Thanksgiving.

The costumes are in the multicolor game, on the menu and in the trailer. The original PETSCII version keeps its stock characters and gets the falling leaves.

## Running

Attach `autumn/petscii-panic-autumn.d64` as drive 8 and load the first program on the disk, which is the menu:

```
LOAD"PETSCIIPANIC",8
RUN
```

The menu plays the game's music, with zombies, a jack-o'-lantern and a peashooter on screen and leaves falling in the lawn. Press a key:

| Key | |
| --- | --- |
| M | the game, with multicolor graphics |
| O | the original PETSCII version of the game |
| T | the autumn trailer |
| I | instructions |
| C | credits |
| S | SID setup: auto detect, one SID, or two with the music on the second at $D420 |
| Q | quit |

The games also load on their own (they load the music and the leaves themselves). The trailer needs the menu run first, and says so if it wasn't.

On the game's title screen, press **fire** for joystick or **space** for keyboard, then choose **Easy**, **Normal** or **Hard**.

## Keys in the game

- **M** / **E**: music and sound effects volume, with two SIDs. **V**: volume, with one SID.
- **Q**: back to the menu (asks to confirm).

With two SIDs the music starts at its lowest setting. With one SID, sound and music start at their loudest.

## Tips

- Sun arrives on its own. The meter on the top row fills up before each payout, and sunflowers make every payout bigger.
- In the seed bar, white means ready, gray means recharging and red means not enough sun.
- More peashooters in a lane means harder-hitting peas.
- A jack-o'-lantern in front of your peashooters buys them time, just like a wall-nut.
- The bottom row shows the zombies left in the wave: dim heads are still coming, bright ones are on the lawn.
- The cherry bomb costs more on Normal (175) and Hard (200).

## Files

- `autumn/petscii-panic-autumn.d64`: the autumn disk (disk ID `AU`).
- `autumn/src/`: the sources:

  | File | |
  | --- | --- |
  | `petsciipanic.bas` | the menu (loader) |
  | `panicmc.bas` | the game, multicolor graphics |
  | `panicpetscii.bas` | the game, original PETSCII |
  | `panicautumn.bas`, `panicautumn.asm` | the autumn trailer: a short BASIC start, then machine code at $0C00 |
  | `panicleaves.asm` | the falling leaves for the menu and the games, at $8780 |

- `autumn/prg/`: those programs, ready to load. The music (`PANICMUSIC`) is the same as v05's, in `prg/`.
- `autumn/itch-page.md`: the text of the itch.io page for the autumn edition, kept as a reference for future editions.
- `sid/`: the music, *Backyard Panic* by m0nde, as `.sid` files for PAL and NTSC.
- `devlog.md`: how the game was made, up to this edition.
- `roadmap.md`: what's done and what's next.

The regular v05 release is still here too: `petscii-panic.d64`, with its listings in `src/` and programs in `prg/`.

## Credits

- Design, code, graphics and music by m0nde.
- Falling leaves based on the snow routine by Eyvind Ebsen.
- Font copy trick by Eyvind Ebsen.

## License

PETSCII Panic! is © 2026 m0nde, licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/): you may share and adapt it for non-commercial use, with credit and under the same license. Selling it, or any part of it, needs m0nde's permission. See `LICENSE`.
