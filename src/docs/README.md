ApertureUI is the look of Aperture, the part of the homelab that talks and thinks: GLaDOS and her staff of cores, the assistant, the channels. On the desktop of Strix it is the look of Desktop 0, the desktop left of the first one, where the assistant builds. In the Strix app it is the layer the staff slips over a row when one of them speaks or acts. Strix is the serious one and Aperture the funny one, but Aperture is built just as carefully: small, exact, quiet, with one thing at a time that asks for attention.

It should be recognised at once by anyone who has stood in a test chamber: a wall of pale panels, clear plates in front of it, lights that flicker on, a lens that watches, a blue and an orange. Nothing in it is taken from a game. Every form, line and sentence is our own.

## Principles

- A wall, and plates in front of it. The ground is a wall of pale panels of mixed sizes. What you read stands on clear plates a finger in front of it, held by a pin in each corner. Nothing is printed on the wall, and nothing floats without pins.
- A grid nobody has to see. Every plate is a whole number of cells wide and high and stands on a whole cell. That is what lets the assistant build and rebuild without anything overlapping or sitting askew.
- Blue is where you are, orange is where you go. Blue marks the place: the active desktop, the current row, a selection, focus. Orange marks the one action of a view and what runs right now. At most one orange fill in a view.
- Small first, a window when it is needed. A plate shows what fits its cells. Where there is more to read or something to do, it carries a button that opens it to the size of a window. The assistant decides which plates can be opened.
- Smoked glass is the staff. The one dark plate is what a core slips in: an approval, an announcement, an answer. It comes, asks, and goes or shrinks to a mark. Nothing else is dark.
- Round, never sharp. Every plate, panel, field and mark is rounded. There is no cut corner and no square end in the system.
- Fine, not heavy. Text is 12px, what is pressed is 30px high, lines are one pixel, a meter is two. When in doubt, make it thinner and leave more room.
- State is a mark and a word. A state is never a colour alone: the oval mark stands next to its word.
- Everything that can move, moves, and every motion uses the tokens in the Motion section.

## Content

- Interface text is English, in sentence case: "To-dos", "Ask GLaDOS", "Move files". A conversation is in the language of the person: German by default, English as soon as they write English.
- Be plain and short. Say what happened, then what to do.
- Buttons are verbs. The button of a question repeats the verb of its title: "Move files", "Approve", never "OK".
- Pair a label with its value using `::` with a space on each side: `Move :: 214 files`. The label is `label`, the value `body`, the `::` is `text-faint`.
- Numbers carry their unit with a space, in binary units for storage: `7.4 GiB`. Percent has no space: `17%`. Time is 24-hour: `13:00`. Dates read "Monday, 30 November".
- Host names, times, index numbers and everything typed are set in mono.
- A core speaks in its own voice, in sentences of our own. No line is quoted from a game or a film. The voice colours the tone, never the facts: numbers, names and states read the same whoever says them.
- No voice on a critical alarm and on a question that destroys something (restore, rollback, delete). There the system speaks, as in Strix.
- Never use emoji. Never set labels in capitals with letter-spacing, never separate items with a middle dot, never draw a coloured box around a statement, never stripe rows, and never use green, yellow and red together as a status code.

## Colour

- Ground: `background` is the wall as one colour, for everything that cannot draw the panels (a terminal, a GTK app, the splash). `surface` is a plate as it reads over the wall, and every window. `surface-raised` is a row under the pointer, `surface-sunken` a well: the track of a meter, an unlit lamp.
- Text: `text` for what must be read, `text-muted` for secondary text, values in mono and resting symbols, `text-faint` for index numbers, placeholders and done rows.
- Blue: `accent` as a fill with `on-accent` on it, `accent-text` as text or a symbol, `accent-soft` behind a selected row, `border-active` around the focused window, `focus` for the ring. Blue is the colour other programs take as their accent through the theme engine.
- Orange: `go` as a fill with `on-go` on it (near-black, never white), `go-hover` and `go-pressed` for its states, `go-pressed` as a line or a lamp on a plate, `go-text` as the word of a running state, `go-soft` behind a row that runs. Orange is never the accent of another program.
- Lines: `border` for decorative hair lines, `border-strong` for outlines that carry meaning, `line` for ink: the filled part of a meter, a lit lamp, a ticked box.
- Status is a word or the mark first. `error`, `warning`, `success` and `info` are text or a hair line, never a filled area. Red is failure and destruction only.
- The wall: `wall-panel` to `wall-panel-shade` across a panel, `wall-edge` as the hair of light on its upper and left edge, `wall-seam` between two panels.
- Smoked glass: `smoke-top` to `smoke` from top to bottom at the `smoke-glass` opacity, `smoke-line` around it, `on-smoke` and `on-smoke-muted` on it.
- Cores: the `core-` colours of the housing are the same everywhere, like a thing. A persona colour (`core-glados`, `core-alerts` and the others) is used for the lens of its core and for nothing else. A fault is `core-fault` in every core.
- Code uses the `syntax-` tokens, charts `chart-1` to `chart-5` in order, the terminal the `term-` tokens.
- `cargo apertureui check` in the repository checks every pair: text 4.5:1 on its grounds, also on a plate over the darkest and the lightest part of the wall and on smoked glass over the wall; focus, fills and control outlines 3:1.

### The theme engine

In the repository `strix-aperture` the build writes `themes/aperture/theme.toml`, the theme in format 1 of the theme engine of StrixOS, with one variant, `light`. The ten required colours have the names of StrixUI, every other token is an extra colour under its own name, so the engine passes all of them on in `tokens.json`. There is no dark variant. `layout.toml` beside it puts the bar at the left, opens Search beside it and keeps forms round.

## Type

- Two families. `sans` (Archivo, a variable grotesque with a width axis) is the interface and the voice. `mono` (IBM Plex Mono, the same as in Strix) is what is typed and what is measured. Both are licensed under the SIL Open Font License and shipped with the system.
- Use the styles by name: `greeting` and `voice` for what a core says, `numeral` for the one number of a small plate, `heading`, `body`, `label` and `caption` for the interface, `code` and `clock` in mono.
- The voice is set light and a little narrow: `greeting` at weight 300 and width 88, `voice` at 400 and 92. A core never speaks in bold.
- Numerals are light and narrow (weight 300, width 72), with tabular figures.
- Emphasis is weight 600 in the interface. Do not underline, do not set a word in italic and do not colour text for emphasis.
- There is no wordmark and no logo. The lens of GLaDOS stands for the system wherever a mark is needed.

## The wall

- The wall is one field of 17 panels, 10 cells wide and 6 high, repeated across the screen (`wall.json` in the repository; the bundle carries it). Its panels are 1 to 3 cells wide and 1 or 2 high and never line up into one long seam.
- What is mounted on the wall stands on a panel of its own: under every plate, under the greeting and under the bar lies one panel of exactly their cells, and the field fills what is left. No seam runs behind a plate. (In Quickshell; the pages for the web still draw the plain field.)
- A panel leaves 1px free on every side, so a seam is 2px of `wall-seam`. It is rounded by `radius-lg`, runs from `wall-panel` top left to `wall-panel-shade` bottom right and carries a hair of `wall-edge` on its upper and left edge.
- Light comes from above: the wall is brightest under the lights and falls off by a tenth towards the floor.
- Along the top edge sit the lights: bars of light two cells wide, one every three cells. They are the first thing to come on.
- The wall is the wallpaper of Desktop 0. Windows, terminals and other programs get `background` as one flat colour.

## Plates and the grid

- One cell is `cell` (68px). A plate is a whole number of cells wide and high and stands on a whole cell. It leaves `plate-gap` (6px) free on every side inside its cells, so two neighbours stand 12px apart whatever their size.
- A plate is clear acrylic: white at the `plate-glass` opacity with a little more light on its upper half, a white hair line around it, rounded by `radius-lg`, with `shadow-plate` under it. The compositor blurs the wall behind it.
- A plate carries a pin (`standoff-size`, 6px, in `standoff` with a washer in `standoff-ring`) in each corner, 9px in from both edges. A plate of one cell has none.
- Sizes that have a name: 1 by 1 is a number with its unit; 3 by 2 a short list; 3 by 3 a list with a last line; 6 by 1 a field.
- The head of a plate is one line: an index in `code` and `text-faint`, the title in `heading`, and at the right its state in `caption`, with the mark where there is one. Rows are `body` at 20px. One hair line in `border` may part the rows from a last line. No second title and no frame inside a plate.
- A plate pads by `space-2` above and below and by `space-4` at the sides, a plate of one cell by `space-2` all round.
- What a core says first stands directly on the wall, on a panel kept free for it: the lens, then the greeting, then the date. It is the only text on the wall.
- A window on Desktop 0 is framed by Hyprland like any other: 1px, rounded, `border-active` when focused.

### Opening a plate

- A plate that has more to show than fits its cells carries the expand button at the right end of its head; smoked glass carries it at the right end of its first line. A plate whose whole content fits has no button.
- Opened, it takes every cell beside the bar, like a tiled window, so its edges stand where the edges of the plates stand. The assistant may instead hand it to Hyprland as a real window. Both look the same.
- An open plate is no glass: a solid sheet of `surface` on its four pins, lighter at its head, the hair line in `border-active`, rounded by `radius-lg`. Its head grows with it: the running number as a numeral in the style `figure`, the title in the style `banner`, under it one line on what the window shows, and at the right the state and the button that closes it.
- A window that has less to show takes fewer cells, in the middle of the desk, and the room behind it dims by `dim-lights`; a click into the room closes it. (In Quickshell: `windowW` and `windowH`.)
- It holds what the small plate has no room for: the numbers behind a state, the steps of what runs, the details of a question, something to set before answering. Its content stands in sections with a label each, and its buttons at the foot, at the right. It never shows the same rows larger.
- Smoked glass that is opened hands its question to the window: the glass goes, the window carries who asks, the details and the same two buttons. Closed without an answer, the glass stands there again. The one orange fill moves with the question.
- One open plate at a time. Escape or the same button closes it.

## Signs and pictograms

- Where there are things to look after (instances, services, backups, the phases of a plan), a window shows them as a wall of signs: on each a large light numeral with its total, the state, the name with what it is, a few measures and a row of pictograms at its foot. This is the signage of the facility; a list of rows stays for what is only read.
- The numeral is the place in a series that stays the same. It is set in `figure`, light and narrow, never coloured.
- The pictograms are drawings of the system itself, filled and rounded, on tiles. A tile is lit (dark) where the thing applies, near (pale) where it is within reach, and off (the faint drawing alone) where it is neither: three states told apart by form. Every sign of a wall carries the same pictograms in the same order, and a legend says what lit and near mean there.
- The first set names the networks: management, clients, development, media, aperture, core, monitoring, dmz.
- On a desk the small form of a sign is a plate: the numeral beside two short lines, the one thing that runs, and the row of pictograms.
- At most one sign of a wall carries the orange line: the one that runs.

## Smoked glass

- Smoked glass is drawn from `smoke-top` to `smoke` at the `smoke-glass` opacity, with a hair of light on its upper edge, `smoke-line` around it, rounded by `radius-lg`, with `shadow-smoke`. It stands further out than a plate and may cover one.
- It carries who speaks in `caption`, one headline in `heading`, at most one line in mono, and its buttons. A short bar in orange at its left edge says that it asks something of you; without a question there is no bar.
- Buttons on smoked glass are pills of the height of `control`: the plain one a hair line, the one action a fill in `go` with `on-go`.
- At most one piece of smoked glass on a desktop at a time. A second one waits.
- In the Strix app the same glass slips over the row a core acts on and leaves the mark of the core behind when it goes.

## Shape

- `radius-lg` (12px) for every plate, clear or smoked, and every wall panel. `radius-md` (8px) for what is pressed or typed into: a field, a bar piece, a row under the pointer. `radius-sm` (4px) for marks: a tick box, a key cap. `radius-pill` for buttons, the switch, a meter and a lamp.
- No corner in the system is square and none is cut.
- Every border is `line-hair`. A meter, a lamp and the mark of a state are `line-bold`, with round ends.

## The bar

- The bar stands at the left and has no band of its own: its pieces stand on the wall one by one, each a small clear plate of the width of `control`, rounded by `radius-md`, with `shadow-piece`. Pieces that belong together share one plate, parted by a hair line.
- From the top: the mark of Desktop 0 with Search; the desktops as dots, the active one a blue pill; in the middle the clock, hours over minutes; at the foot the network with the sound, then the bell, then power.
- Pieces stand `space-2` apart and `space-2` from the top and the foot of the screen; the bell and power stand `space-1` apart. The bar takes one column of cells; the plates begin in the next.
- A piece opens the same quick panel as on the other desktops, beside the bar.

## The mark of a state

- A state is an oval, three fifths as wide as high, drawn as eight short segments around a faint tint of the same colour, next to its word: `Online` in `success`, `Now` in `accent`, `Running` in `go-pressed` with the word in `go-text`.
- While something runs, the segments travel round the oval, one turn in `dur-turn`, and the tint is gone. That is the only loader. A long wait gets a row of lamps beside it, one per step: done in `line`, the current one in `go-pressed`, the rest in `surface-sunken`.
- The mark is flat and has no glow. It never spins as a whole.

## Cores

- Each member of the staff is a core: a lens in a white housing with two lids. The colour says who speaks; the lids, the tilt and the light say how.
- The seven cores keep their colours and temperaments: GLaDOS `core-glados`, cold; Alerts `core-alerts`, nervous; News `core-news`, chatty; Backup `core-backup`, steady; Deploy `core-deploy`, eager; Monitor `core-monitor`, watchful; Watchdog `core-watchdog`, the outsider.
- A core has no body. It is the lens alone, at every size.
- States, as before: `idle`, `loading`, `speaking`, `fault` and `off`. Expressions, new: `sceptical` (the upper lid low and slanted, the housing tilted back), `pleased` (the lower lid raised, the housing tilted forward), `alarmed` (both lids wide, the light small). `off` is both lids closed and is the same for every core. A fault is red in every core.
- GLaDOS has the one big light. The other six have a ring with an arc.
- One moving core in an area. Always a name or a word beside the lens.
- When a core speaks aloud, a small wave stands beside its lens or its name: five dots in `border-strong` at rest, five bars in `line` that move with the voice while it speaks. On smoked glass they are `on-smoke-muted` and `on-smoke`. The wave is never in the colour of the core.
- A core is drawn by the bundle (`Aperture.core`), in every state and expression. In a list of the staff, where nobody speaks, the cores stand still.

## Motion

Every motion uses the tokens in `motion.md`, and every moving thing is listed in its catalogue.

- Coming to Desktop 0 is the one large motion: the room is dim, the lights flicker on from left to right, the bar pieces come in, the lens opens, the greeting writes itself, the plates rise in turn, and whatever a core has to ask slips in last.
- After that everything is small: a row enters, a meter fills, the mark turns, the lens breathes.
- The desk moves when you move (direct manipulation): plates lift toward the pointer, small things give way, a press sends a wave through the wall, and whatever opens, arrives or goes uses the same parts (lift, wave, dots, flip, rift, zoom), so every motion on the desk belongs to every other.
- A key of Desktop 0 (Super Alt and a key) shows itself for a moment on a key card at the foot of the desk, and what it names answers from where it stands.
- When the assistant builds, a plate takes its place on the grid and the others travel aside; nothing jumps.
- Reduced motion removes movement and flicker; what remains is a fade of at most `dur-fast`.

## Symbols

- Symbols are Lucide (ISC licence), as in Strix: 24px grid, drawn thin at a 1.25 stroke, round caps, in the current text colour, `icon` (16px) everywhere.
- A symbol stands alone only where its meaning is certain (search, network, sound, the bell, power). Otherwise it sits beside a word.
- No emoji, no coloured symbols, no symbols as decoration. The bundle carries the set in use; `Aperture.icons` lists it.

## Using the system in code

- HTML: load `tokens.css`, then `components/bundle.css` and `components/bundle.js`. Put `data-theme="aperture"` and the class `ap` on the element that shows Aperture and call `Aperture.hydrate(root)`. Every token is a custom property (`var(--go)`, `var(--radius-lg)`, `var(--dur-slow)`). The markup of each component is in its README and its preview.
- Type: the classes `ap-greeting`, `ap-voice`, `ap-numeral`, `ap-heading`, `ap-body`, `ap-label`, `ap-caption`, `ap-code` and `ap-clock` set a style together with its width. Use them in place of sizes and weights of your own.
- Quickshell: the QML module `Aperture` (`qml/Aperture`, in the repository) has the same components: `Desk`, `Plate`, `Entry`, `SmokedGlass`, `Core` and the others, and the tokens as the singleton `Ap` in camelCase (`Ap.go`, `Ap.cell`, `Ap.durSlow`). The shell of Strix draws Desktop 0 with it, and the assistant builds its plates from it. Each component's README shows both.
- A desk is built from the components in this order: Desk, Bar, Greeting, Plate with its Rows, and SmokedGlass for what a core asks. Start from the preview of Desk.
- StrixOS: the repository `strix-aperture` comes in as a flake input, so every installation carries the theme, the layout, the QML module and the typeface of Desktop 0.
- Do not add colours, radii, durations or curves that are not tokens.
