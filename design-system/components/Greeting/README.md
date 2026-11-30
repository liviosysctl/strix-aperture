# Greeting

What a core says first on Desktop 0: its lens, one or two short lines, and the date. It is the only text that stands directly on the wall.

- Markup: `<div class="ap-greet" style="--x:1;--y:0">` with `<span data-core="glados" data-size="56"></span>`, then a `div` holding `ap-greeting` (each line a `span`) and `ap-date`.
- Two lines at most, each a full sentence with its full stop. The first greets, the second says the one thing that matters now ("Three things need you.").
- The greeting is in the language of the person. The date reads "Monday, 30 November", the time is 24-hour and in mono.
- It takes rows 0 and 1 of the grid, beginning in column 1. Keep the panel behind it free: no plate in those rows left of the smoked glass.
- On arrival the lens fades in closed, its lids open, then the lines write themselves from the left, one after the other, and the date fades in.
- Never set a label, a title or a number in `ap-greeting`.

## In Quickshell

`import Aperture`, then `Greeting`.

```qml
Greeting { cellX: 1; lines: ["Good afternoon.", "Three things need you."]; date: "Monday, 30 November"; time: "14:28" }
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
