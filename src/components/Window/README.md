# Window

A plate opened to the size of a window of Hyprland: more to read, or something to do, where a plate of a few cells is too small. The assistant decides which plates can be opened and what stands in them.

- The button: `<button class="ap-expand" aria-label="Expand" aria-expanded="false"><i data-icon="maximize-2"></i></button>` at the right end of the head of a plate, or of the `ap-who` line of smoked glass. Only what has more to show carries it. A plate whose whole content fits has none.
- A plate that opens in its place: put the larger view in `<div class="ap-more">` on the plate. Opened, the plate grows from its cells to the window, its rows go and `ap-more` fades in; closed, it shrinks back.
- Smoked glass that opens a window: give the glass `data-opens="id"` and put a hidden plate with that id on the desk (`<div class="ap-plate" id="deploy" hidden role="dialog" aria-labelledby="…">`, its button already saying "Collapse"). Opened, the glass goes and the window grows from its place, carrying the same question and the same buttons; closed without an answer, the glass stands there again.
- Size: every cell beside the bar, so its edges stand where the edges of the plates stand, like a tiled window. It may also be handed to Hyprland as a real window: listen for the event `ap-expand` on the plate or the glass and cancel it. Both look the same.
- Material: a solid sheet of `surface` on its four pins, lighter at its head, the hair line in `border-active` like every focused window, rounded by `radius-lg`.
- The head grows with the window: the running number as a large light numeral, the title large, and in Quickshell one line under it (`note`) on what the window shows.
- A window that has less to show takes fewer cells, in the middle of the desk, and the room behind it dims; a click into the room closes it. In Quickshell: `windowW` and `windowH` on the plate. The pages for the web open every window to all cells.
- For things to look after, the window is a wall of signs (see Sign).
- Inside `ap-more`: an `ap-cols` grid of `section` elements, each with a label (`<b class="ap-label">`) and rows, pairs, meters, lamps, tick boxes or a field; then an `ap-foot` with who asks or when it was checked at the left and the buttons at the right. A tick box that is an option, not a task, carries `data-option`.
- At most one action in orange, and it is the same one the small view had.
- One open plate at a time. Escape or the button closes it. `Aperture.expand(el)` and `Aperture.collapse(plate)` do the same from code; the plate sends `ap-collapsed` when it has shrunk back.
- Do not open a plate to show the same rows larger. Open it for what the small plate has no room for: the numbers behind a state, the steps of what runs, the details of a question, something to set before answering.

## In Quickshell

`import Aperture`, then `Plate` with `more`, and `origin` for the window of smoked glass.

```qml
Plate {
    cellX: 7; cellY: 2; cellW: 3; cellH: 3; index: "03"; title: "Facility"
    Entry { code: "hv-01"; Meter { value: 0.17 } }
    more: Column { Type { style: "label"; text: "Processor" } Entry { code: "hv-01"; end: "17%"; endCode: true } }
}
SmokedGlass { id: glass; who: "GLaDOS asks for approval"; title: "Deploy to git-01"; asks: true; opens: details }
Plate { id: details; origin: glass; title: "Deploy to git-01"; more: Column { Pair { label: "Target"; value: "git-01"; code: true } } }
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
