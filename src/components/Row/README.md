# Row

One line on a plate, 20px high: a task with its tick box, a time with what happens then, a name with its value.

- Markup: `<div class="ap-row">` with its parts as `span` elements. A `span` with `ap-code` is set in mono (times, host names, numbers); a `span` with `ap-end` goes to the right edge, smaller and muted.
- A task: `<button class="ap-tick" aria-pressed="false" aria-label="Answer the letter"></button><span>Answer the letter</span>`. Ticking it sets `data-done` on the row, which turns its text faint. A done row is never struck through. A tick box that is an option, not a task, carries `data-option` and leaves its row as it is.
- The current row: `data-now` sets its text in weight 600 and its time in blue. One current row on a plate.
- The last line: after an `ap-rule`, a row with `data-quiet` (smaller, muted) sums up, or a row with `data-tone="go"` says what runs right now, with the turning mark before it.
- A label with its value outside a list: `<div class="ap-pair"><b>Move</b><i>::</i><span>214 files</span></div>`.
- A row is one line. Text that is too long is cut with an ellipsis. No second line, no icon at the start of every row, no stripes.

## In Quickshell

`import Aperture`, then `Entry`, `Rule` and `Pair`.

```qml
Entry { checkable: true; text: "Answer the letter" }
Entry { code: "13:00"; text: "Class"; end: "until 16:30"; now: true }
Rule {}
Entry { running: true; tone: "go"; text: "Building"; Lamps { count: 4; step: 2 } }
Pair { label: "Move"; value: "214 files" }
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
