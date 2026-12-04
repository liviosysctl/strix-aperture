# Motion

Everything that can move, moves. Nothing invents its own timing: every transition uses a duration and a curve from the tokens, and every moving thing is listed in the catalogue below. If it is not in the catalogue, it does not move; if it is in the catalogue, it must not appear or change without its motion.

The desk is moved by direct manipulation: it moves when you move. Everything that moves is built from the same few parts (below), so a plate, a sign, a key and the wall answer you in one language.

The curves, the durations, the spring and the speed of a wave are those of StrixUI, so a plate of Aperture and a panel of Strix move alike when they meet. Both are moved by the same parts (lift, wave, a thing cut or resolved in from where you acted, a turn, a fold into light); Aperture resolves from dots, Strix cuts in like an engraving.

## Tokens

| Duration | Value | For |
|---|---|---|
| `dur-instant` | 80ms | Press feedback |
| `dur-fast` | 140ms | Hover, focus, a border colour |
| `dur-base` | 220ms | A switch, a row entering, a symbol changing |
| `dur-slow` | 360ms | A plate arriving, a bar piece arriving |
| `dur-move` | 520ms | A plate travelling or resizing on the grid; a panel turning |
| `dur-reveal` | 640ms | A meter filling, the lids of a core opening on arrival |
| `dur-flip` | 460ms | A panel or a figure turning over: half of it to the edge, half to its other face |
| `dur-resolve` | 760ms | Something resolving from dots, from where you acted until they close |
| `dur-rift` | 380ms | Something going: it folds into a crack of light and the crack closes |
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

| Motion | Value | For |
|---|---|---|
| `reach` | 260px | How far the pointer reaches: within it pieces lean and the wall lifts; a plate lifts within a quarter of it, a small thing gives way within a fifth |
| `lift` | 5px | How far a plate or a sign rises off the wall under the pointer |
| `lean` | 3px | How far a piece, a button or the lens of a core leans towards the pointer |
| `give` | 5px | How far a small thing (a pictogram, a lamp) right beside the pointer moves out of its way |
| `wave` | 1.8px/ms | The speed of every wave: what it reaches starts when it arrives there |
| `spring` | 3.6 | The one spring: everything that follows the pointer moves and settles on it |
| `damping` | 0.3 | Its damping: a small overshoot, then rest |
| `dot` | 7px | The pitch of the dots something resolves from |

## Direct manipulation

The desk knows where the pointer is and where you last acted. Every motion on it is one of these parts, and each part is the same wherever it is used.

| Part | What it does | Used by |
|---|---|---|
| Lift (`Lift`) | Follows the pointer on the one spring, within `reach`: a plate or a sign rises by `lift` and its shadow falls further, a piece or a button leans by `lean` towards it, a small thing gives way by `give`. A light band follows the pointer across lifted glass. | Plate, sign, smoked glass, button, bar piece, lens, pictogram, lamp, the key card |
| Wave (`Desk.wave`) | Runs out from where you acted at `wave` px per ms. What it reaches starts when it arrives there, so every motion runs out from one point at one speed. A pulse lights the wall panels it passes; a turn shows their backs; a face turns them to the room again. | A press anywhere on the desk, a plate opening or closing, a key of the desk, a plate named by a key |
| Dots (`Dots`) | Something resolves from a field of dots, brightest in their middles, that grow from the origin until they close: `dur-resolve`, `ease-out`. | Plates and signs arriving, smoked glass slipping in, the key card |
| Flip (`Flip`) | A figure turns over like a flap of a departure board: half `dur-flip` to its edge with `ease-in`, the new face from it with `ease-spring`. | Numerals, the clock, the number of a sign, the words of the key card, a tick box, a wall panel |
| Rift | Something goes by folding into a crack of light at the pointer, `dur-rift` with `ease-in`, then the crack closes. | Smoked glass, the key card |
| Zoom | What a window shows is laid out once at its full size and drawn closer and back with the sheet, in view from 30% to 80% of the way. | A plate opening to a window and closing again |

A press is a wave too: it starts at the key or the point you pressed, and what is named by it (the plate of a key, the field of the question) rises for a moment as under the pointer.

What it costs: the dots are a shader on the graphics card (`dots.frag`, compiled to `dots.frag.qsb` with `qsb --qt6`), so nothing is painted for them beforehand. The desk hands the pointer on once a frame, however often the mouse reports. The wall is drawn into a picture of its own and only again when a panel on it moves, so a lamp or a lens moving on a plate costs that plate, not the wall.

A screen that shows something moving is drawn again every frame, all of it: a breathing lens is a whole desk sixty times a second. So what moves on its own, the breath and the blink of a core, a running mark, the asking line of smoked glass, does so only while someone uses the desk. When the host sets `Ap.resting` (the shell of Strix does some seconds after the last movement of the pointer or key), each ends its round and holds still, and the screen is not drawn again until something answers a person. What answers the pointer, a key or the assistant itself (speaking, thinking, a lens that loads) is not held.

## Rules

- Arriving is slower than leaving. Leaving is the same motion in reverse, one duration step faster, with `ease-in`.
- Animate transform and opacity. Position and size change only where a plate takes another place on the grid.
- Every motion can be interrupted: a new trigger starts from the current position, never from the start.
- Light comes on in steps, like a tube that starts. Everything else is smooth.
- One large motion at a time. While the lights come on nothing else moves; while a plate is built the others only travel aside.
- A core moves by its temperament, and only one core moves in an area.
- Reduced motion: movement, scaling and flicker are removed, and what remains is a fade of at most `dur-fast`. Loops stop: the mark stands still, the lens does not breathe. Nothing follows the pointer, no wave runs, nothing resolves from dots.
- Nothing moves by itself to look alive. A motion answers you, the assistant or the clock; the loops are the waits, the mark of a running state and the breath of a core.

## Coming to Desktop 0

The one large motion of the system. Times are from the moment the desktop comes to the front.

| At | Element | What happens | Duration | Curve |
|---|---|---|---|---|
| 0ms | The room | starts dimmed by `dim-lights` and brightens in steps with the lights | 800ms | twelve steps |
| 50ms | The lights | each flickers on, left to right, `stagger-light` apart | `dur-lights` | eight steps |
| 320ms | The wall panels | turn from their backs to the room, in a wave that runs out from the bar | `dur-flip` each | `ease-in`, then `ease-spring` |
| 500ms | The bar pieces | each comes in 40px from the left and fades in, top to bottom, `stagger-plate` apart | `dur-slow` | `ease-out` |
| 750ms | The lens | fades in, lids closed | 300ms | `ease-out` |
| 1050ms | The lids | open, with a small overshoot | 460ms | `ease-spring` |
| 1250ms | The plates | each resolves from dots and rises 14px once the wave of the panels has passed behind it | `dur-resolve`, rise `dur-slow` | `ease-out` |
| 1450ms | The greeting | writes itself from the left, line by line, 350ms apart | 500ms a line | linear |
| 2200ms | The date | fades in under the greeting | 300ms | `ease-out` |
| 2700ms | Smoked glass | slips in 44px from the right and resolves from dots at its corner, with a small overshoot, if a core has something to ask | 500ms | `ease-spring` |

Going back to Desktop 1 takes none of this: the plates and the bar pieces fade in `dur-fast`, the god comes back, the top bar returns.

## Catalogue

| Element | Trigger | Property | Duration | Curve | If interrupted |
|---|---|---|---|---|---|
| Plate | the assistant puts it on the wall | rises 14px and fades in; its rows follow, `stagger` apart | `dur-slow`, rows `dur-base` | `ease-out` | finishes |
| Plate | the assistant takes it away | fades and sinks 8px; the neighbours do not move until it is gone | `dur-base` | `ease-in` | finishes |
| Plate | it takes another place or size on the grid | position and size, cell by cell; its content fades over at the halfway point | `dur-move` | `ease-in-out` | retargets |
| Plate | another plate needs its place | travels aside to its new cells | `dur-move` | `ease-in-out` | retargets |
| Plate | the assistant writes it while you watch | the cells it will take are outlined in `go-pressed`; one after the other turns from wall to plate, 200ms apart; then the head appears and the rows grow in | `dur-move` a cell, rows `dur-reveal` | `ease-in-out`, rows `ease-out` | finishes |
| Plate | the pointer comes onto it | lifts by `lift`, its shadow falls further, a light band follows the pointer across it | the spring | the spring | follows |
| Plate | it is opened | turns to its edge where it stands, then unfolds as the window while it grows to its size; the glass turns solid, the details zoom closer; the wall panels show their backs in a wave from it and the other plates sink back | half `dur-flip`, then `dur-move` | `ease-in`, then `ease-in-out` | retargets |
| Plate | it is closed | the details draw back with the sheet while it shrinks to its cells, then it turns over there; the panels face the room again and the plates rise, each when the wave arrives | `dur-move`, then `dur-flip` | `ease-in-out` | retargets |
| Plate | a key names it | rises toward you for a moment and sends a pulse through the wall | `dur-fast` up, `dur-slow` back | `ease-out`, back `ease-spring` | restarts |
| Expand button | hover, focus; press | background, symbol colour; scale to 0.94 | `dur-fast`; `dur-instant` | `ease-out` | reverses |
| Row | enter | 6px rise and fade, `stagger` apart, at most eight rows | `dur-base` | `ease-out` | finishes |
| Row | remove | fade and collapse | `dur-base` | `ease-in` | finishes |
| Row | hover, select | background to `surface-raised` or `accent-soft` | `dur-fast` | `ease-out` | reverses |
| Tick box | tick | turns over to its ticked face, the mark scales from 0; the row turns to `text-faint` | `dur-flip`, mark `dur-fast`, row `dur-base` | `ease-in-out`, mark `ease-spring` | reverses |
| Meter | value | width | `dur-reveal` on arrival, `dur-slow` after | `ease-out` | retargets |
| Lamp | its step begins or ends | colour | `dur-fast` | `ease-out` | retargets |
| Numeral | value | turns over like a flap (Flip) | `dur-flip` | `ease-in`, then `ease-spring` | the newer value wins |
| Mark of a state | running | the segments travel round the oval | `dur-turn`, repeating | linear | stops with the state |
| Mark of a state | the state changes | colour; the tint fades in or out | `dur-fast` | `ease-out` | retargets |
| Bar piece | hover, focus | background, symbol colour; its symbol plays its own motion once, as in StrixUI | `dur-fast` | `ease-out` | reverses |
| Bar piece | press | scale to 0.94 | `dur-instant` | `ease-out` | reverses |
| Desktop dots | switch | the blue pill moves by changing heights | `dur-base` | `ease-in-out` | retargets |
| Clock | the minute changes | turns over like a flap (Flip) | `dur-flip` | `ease-in`, then `ease-spring` | the newer time wins |
| Button | hover, focus | background, border | `dur-fast` | `ease-out` | reverses |
| Button | the pointer is near | leans by `lean` towards it | the spring | the spring | follows |
| Button | press | scale to 0.96, 1px down | `dur-instant` | `ease-out` | reverses |
| Field | focus | border to `accent`, ring | `dur-fast` | `ease-out` | reverses |
| Field | the assistant thinks | a third of the lower edge runs along it in `go-pressed` | `dur-loop`, repeating | `ease-in-out` | stops with the answer |
| Field | a key asks | takes the keyboard; its plate rises for a moment and a pulse runs from it | as a plate named by a key | | restarts |
| Key card | a key of the desk is pressed | resolves from dots at its first cap; the caps go down one after the other, `stagger-plate` apart, the last stays down longest; a pulse runs through the wall from it | `dur-resolve`, caps `dur-instant` down and `dur-slow` up | `ease-out`, caps up `ease-spring` | the newer key turns its words over |
| Key card | 2200ms after the last key | folds into a line of light | `dur-rift` | `ease-in` | finishes |
| Wall panel | a press anywhere on the desk | lights up for a moment when the pulse reaches it | `dur-fast` up, `dur-slow` back | `ease-out` | restarts |
| Wall panel | a plate opens; it closes | turns to its back when the wave reaches it; turns to the room again | `dur-flip` | `ease-in`, then `ease-spring` | retargets |
| Wall panel | the pointer is near | lifts toward it a little, its light rising | the spring | the spring | follows |
| Pictogram, lamp | the pointer is near | gives way by `give` | the spring | the spring | follows |
| Sign | the window of the facility opens | resolves from dots, one after the other; its number turns over | `dur-resolve`, `dur-flip` | `ease-out` | finishes |
| Smoked glass | a core asks or announces | slips in 44px from the side it belongs to, with a small overshoot | 500ms | `ease-spring` | finishes |
| Smoked glass | answered, expired | folds into a crack of light where the pointer last was; in the Strix app it shrinks into the mark of the core on its row | `dur-rift` | `ease-in` | finishes |
| Smoked glass | the assistant brings news (a key it added) | slips in and resolves from dots at its corner, as on arrival | 500ms | `ease-spring` | finishes |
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
