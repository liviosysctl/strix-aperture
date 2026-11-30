# Desk

Desktop 0 as a whole: the wall, the bar in the first column of cells, the greeting on the wall, plates on the grid and, when a core asks something, one piece of smoked glass.

- Markup: `<div class="ap ap-desk">` with, in this order, the `ap-bar`, the `ap-greet`, the plates and at most one `ap-smoke`. The wall, the lights and the layer that dims the room are added by `Aperture.hydrate`.
- The grid: one cell is `cell` (68px). Column 0 belongs to the bar. The greeting takes rows 0 and 1. Plates start in column 1 and row 2.
- Arrival: `Aperture.enter(desk)` plays the one large motion: the room is dim, the lights flicker on from left to right, the bar pieces come in, the lens opens, the greeting writes itself, the plates rise in turn and smoked glass slips in last. Play it when the desk comes to the front, never for a single plate.
- Building: `Aperture.build(desk, { x, y, w, h }, html)` outlines the cells in orange, turns them from wall to plate one by one and then shows the plate. Use it when the assistant writes a plate while the person watches.
- Moving: `Aperture.place(plate, { x, y, w, h })` lets a plate travel to other cells. When a plate needs the place of another, move the other one first.
- Opening: a plate with an `ap-expand` button grows to the size of a window and back (see Window).
- Leaving: `Aperture.dismiss(plate)` lets a plate sink and fade, then removes it.
- The caller keeps plates from overlapping: every plate on whole cells, no two on the same cell.
- The four buttons under the desk in the preview only drive it. They are not part of a desk.

## In Quickshell

`import Aperture`, then `Desk`.

```qml
Desk {
    id: desk
    Component.onCompleted: arrive()
    Greeting { cellX: 1; lines: ["Good afternoon.", "Three things need you."]; date: "Monday, 30 November"; time: "14:28" }
    Plate { cellX: 1; cellY: 2; cellW: 3; cellH: 2; index: "01"; title: "Today"; Entry { code: "13:00"; text: "Class"; now: true } }
}
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
