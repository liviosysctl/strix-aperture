# Plate

A clear plate in front of the wall, a whole number of cells wide and high, held by a pin in each corner. Everything that is read on Desktop 0 stands on one.

- Markup: `<div class="ap-plate" style="--x:1;--y:2;--w:3;--h:3">` inside an `ap-desk`. `--x` and `--y` are the cell it stands on, `--w` and `--h` its size in cells. It leaves `plate-gap` free inside its cells, so two neighbours stand 12px apart.
- The head is one line: `<div class="ap-head"><span class="ap-index">01</span><b>To-dos</b><span class="ap-state">4 open</span></div>`. The index is a running number in mono, the title is sentence case, the state at the right is optional.
- Under the head come rows (see Row). One `ap-rule` may part the rows from a last line. No second title and no frame inside a plate.
- Sizes with a name: 1 by 1 is one number with its unit (`<b class="ap-numeral">17%</b><span class="ap-unit">CPU</span>`); 3 by 2 a short list of three rows; 3 by 3 a list of five rows with a last line; 6 by 1 a field (add the class `ap-single`).
- What fits: a plate of `h` cells holds `(h * 68 - 56) / 20` rows under its head, rounded down: four at 2 cells, seven at 3. A rule with a last line takes the room of two rows. Text that is too long for its row is cut with an ellipsis; a plate never scrolls.
- More than fits: a plate with more to show carries the expand button at the right end of its head and opens to the size of a window (see Window). Do not shrink the text or add a scroll bar to make more fit.
- A plate of one cell has no pins and no head.
- Outside a desk, for a window or a preview, add `ap-free`: the plate then takes the size of its content.
- A plate is never dark, never tinted and never nested in another plate.

## In Quickshell

`import Aperture`, then `Plate`, with `Entry`, `Rule` and `Numeral` on it.

```qml
Plate {
    cellX: 1; cellY: 2; cellW: 3; cellH: 3
    index: "01"; title: "To-dos"; status: "4 open"
    Entry { checkable: true; text: "Answer the letter" }
    Rule {}
    Entry { quiet: true; text: "Due this week"; end: "2"; endCode: true }
}
Plate { cellX: 4; cellY: 4; cellW: 1; cellH: 1; Numeral { value: "17%"; unit: "CPU" } }
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
