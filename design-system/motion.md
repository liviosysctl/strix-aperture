# Motion

Everything that can move, moves. Nothing invents its own timing: every transition uses a duration and a curve from the tokens, and every moving thing is listed in the catalogue below. If it is not in the catalogue, it does not move; if it is in the catalogue, it must not appear or change without its motion.

The curves and the durations up to `dur-reveal` are those of StrixUI, so a plate of Aperture and a panel of Strix move alike when they meet.

## Tokens

| Duration | Value | For |
|---|---|---|
| `dur-instant` | 80ms | Press feedback |
| `dur-fast` | 140ms | Hover, focus, a border colour |
| `dur-base` | 220ms | A switch, a row entering, a symbol changing |
| `dur-slow` | 360ms | A plate arriving, a bar piece arriving |
| `dur-move` | 520ms | A plate travelling or resizing on the grid; a panel turning |
| `dur-reveal` | 640ms | A meter filling, the lids of a core opening on arrival |
| `dur-lights` | 550ms | One light switching on with its flicker |
| `dur-loop` | 1400ms | One pass of an unknown wait |
| `dur-turn` | 4000ms | One turn of the mark of a running state |
| `dur-breath` | 3400ms | One breath of a core at rest |
| `stagger` | 30ms | Between two rows entering |
| `stagger-plate` | 70ms | Between two plates arriving, and between two bar pieces |
| `stagger-light` | 150ms | Between two lights switching on |

| Curve | Value | For |
|---|---|---|
| `ease-out` | cubic-bezier(0.2, 0.8, 0.2, 1) | Arriving |
| `ease-in` | cubic-bezier(0.5, 0, 0.9, 0.3) | Leaving |
| `ease-in-out` | cubic-bezier(0.65, 0, 0.35, 1) | Travelling from one place to another |
| `ease-spring` | cubic-bezier(0.3, 1.4, 0.5, 1) | A small overshoot: the lids of a core, smoked glass slipping in |

## Rules

- Arriving is slower than leaving. Leaving is the same motion in reverse, one duration step faster, with `ease-in`.
- Animate transform and opacity. Position and size change only where a plate takes another place on the grid.
- Every motion can be interrupted: a new trigger starts from the current position, never from the start.
- Light comes on in steps, like a tube that starts. Everything else is smooth.
- One large motion at a time. While the lights come on nothing else moves; while a plate is built the others only travel aside.
- A core moves by its temperament, and only one core moves in an area.
- Reduced motion: movement, scaling and flicker are removed, and what remains is a fade of at most `dur-fast`. Loops stop: the mark stands still, the lens does not breathe.

## Coming to Desktop 0

The one large motion of the system. Times are from the moment the desktop comes to the front.

| At | Element | What happens | Duration | Curve |
|---|---|---|---|---|
| 0ms | The room | starts dimmed by `dim-lights` and brightens in steps with the lights | 800ms | twelve steps |
| 50ms | The lights | each flickers on, left to right, `stagger-light` apart | `dur-lights` | eight steps |
| 500ms | The bar pieces | each comes in 40px from the left and fades in, top to bottom, `stagger-plate` apart | `dur-slow` | `ease-out` |
| 750ms | The lens | fades in, lids closed | 300ms | `ease-out` |
| 1050ms | The lids | open, with a small overshoot | 460ms | `ease-spring` |
| 1250ms | The plates | each rises 14px and fades in, `stagger-plate` apart, in reading order | `dur-slow` | `ease-out` |
| 1450ms | The greeting | writes itself from the left, line by line, 350ms apart | 500ms a line | linear |
| 2200ms | The date | fades in under the greeting | 300ms | `ease-out` |
| 2700ms | Smoked glass | slips in 44px from the right, with a small overshoot, if a core has something to ask | 500ms | `ease-spring` |

Going back to Desktop 1 takes none of this: the plates and the bar pieces fade in `dur-fast`, the god comes back, the top bar returns.

## Catalogue

| Element | Trigger | Property | Duration | Curve | If interrupted |
|---|---|---|---|---|---|
| Plate | the assistant puts it on the wall | rises 14px and fades in; its rows follow, `stagger` apart | `dur-slow`, rows `dur-base` | `ease-out` | finishes |
| Plate | the assistant takes it away | fades and sinks 8px; the neighbours do not move until it is gone | `dur-base` | `ease-in` | finishes |
| Plate | it takes another place or size on the grid | position and size, cell by cell; its content fades over at the halfway point | `dur-move` | `ease-in-out` | retargets |
| Plate | another plate needs its place | travels aside to its new cells | `dur-move` | `ease-in-out` | retargets |
| Plate | the assistant writes it while you watch | the cells it will take are outlined in `go-pressed`; one after the other turns from wall to plate, 200ms apart; then the head appears and the rows grow in | `dur-move` a cell, rows `dur-reveal` | `ease-in-out`, rows `ease-out` | finishes |
| Plate | it is opened | grows from its cells to the size of a window; its rows go at once, the glass turns solid, the details fade in from the halfway point | `dur-move`, details `dur-base` | `ease-in-out`, details `ease-out` | retargets |
| Plate | it is closed | shrinks back to its cells; its rows fade in when it stands | `dur-move`, rows `dur-base` | `ease-in-out`, rows `ease-out` | retargets |
| Expand button | hover, focus; press | background, symbol colour; scale to 0.94 | `dur-fast`; `dur-instant` | `ease-out` | reverses |
| Row | enter | 6px rise and fade, `stagger` apart, at most eight rows | `dur-base` | `ease-out` | finishes |
| Row | remove | fade and collapse | `dur-base` | `ease-in` | finishes |
| Row | hover, select | background to `surface-raised` or `accent-soft` | `dur-fast` | `ease-out` | reverses |
| Tick box | tick | the mark scales from 0, the box fills with `line`; the row turns to `text-faint` | `dur-fast`, row `dur-base` | `ease-spring`, row `ease-out` | reverses |
| Meter | value | width | `dur-reveal` on arrival, `dur-slow` after | `ease-out` | retargets |
| Lamp | its step begins or ends | colour | `dur-fast` | `ease-out` | retargets |
| Numeral | value | each digit column slides | `dur-slow` | `ease-in-out` | retargets |
| Mark of a state | running | the segments travel round the oval | `dur-turn`, repeating | linear | stops with the state |
| Mark of a state | the state changes | colour; the tint fades in or out | `dur-fast` | `ease-out` | retargets |
| Bar piece | hover, focus | background, symbol colour; its symbol plays its own motion once, as in StrixUI | `dur-fast` | `ease-out` | reverses |
| Bar piece | press | scale to 0.94 | `dur-instant` | `ease-out` | reverses |
| Desktop dots | switch | the blue pill moves by changing heights | `dur-base` | `ease-in-out` | retargets |
| Clock | the minute changes | the old minutes slide up and out, the new ones in | `dur-slow` | `ease-in-out` | retargets |
| Button | hover, focus | background, border | `dur-fast` | `ease-out` | reverses |
| Button | press | scale to 0.985, 1px down | `dur-instant` | `ease-out` | reverses |
| Field | focus | border to `accent`, ring | `dur-fast` | `ease-out` | reverses |
| Field | the assistant thinks | a third of the lower edge runs along it in `go-pressed` | `dur-loop`, repeating | `ease-in-out` | stops with the answer |
| Smoked glass | a core asks or announces | slips in 44px from the side it belongs to, with a small overshoot | 500ms | `ease-spring` | finishes |
| Smoked glass | answered, expired | slides back out; in the Strix app it shrinks into the mark of the core on its row | `dur-slow` | `ease-in` | finishes |
| Smoked glass | it is opened | the glass goes and the window grows from its place; closed without an answer, the window shrinks back to it | `dur-move` | `ease-in-out` | retargets |
| Smoked glass | it asks and waits | its orange bar breathes between 100% and 55% | `dur-loop` | `ease-in-out` | stops with the answer |
| Voice | a core speaks | the text appears word by word; what it speaks of is outlined in `accent` | about 24ms a character | linear | the newer line wins |
| Core | appears | the lids open from closed, with a small overshoot | `dur-reveal` | `ease-spring` | finishes |
| Core, idle | at rest | the light breathes between 100% and 60%; it blinks every 6 to 12s | `dur-breath`; blink 40ms, 120ms, 40ms | `ease-in-out`; steps | none |
| Core, loading | it works | the light dims and a ring of dots turns round it | `dur-turn` | linear | stops with the state |
| Core, speaking | it speaks | the light swells with the words | `dur-base` a swell | `ease-out` | stops with the voice |
| Voice wave | a core speaks aloud | the five bars rise and fall with the loudness of the voice; without a level each bar swings by itself, out of step with its neighbours | `dur-slow` a swing | `ease-in-out` | falls back to dots in `dur-fast` |
| Core, fault | something failed | the light turns to `core-fault` and blinks twice, then stands | `dur-base` a blink | steps | finishes |
| Core | its expression changes | lids and tilt move to the new expression | `dur-base` | `ease-spring` | retargets |
| Core, off | its service stops | the lids close, the ring turns to `core-off` | `dur-slow` | `ease-in` | finishes |
| Lights | the theme leaves Desktop 0 | go out together | `dur-fast` | `ease-in` | finishes |
| Wall | Desktop 0 comes in from the side | glides with the desktop, as Hyprland moves the workspace | `dur-slow` | `ease-in-out` | retargets |

## Compositor

Desktop 0 takes the animation block of StrixUI unchanged: the same curves, windows popping from 86%, workspaces sliding 20% with a fade. Window geometry while the theme is shown: border 1px, rounding 12, gaps in 6 and out 6, so a window stands on the same edges as the plates, active border `border-active`, inactive border `border`.
