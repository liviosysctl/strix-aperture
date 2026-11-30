# Lamps

The steps of something that takes a while, one short lamp for each: done in ink, the current one in orange, the rest unlit.

- Markup: `<span class="ap-lamps" role="img" aria-label="Step 2 of 4"><i data-s="done"></i><i data-s="now"></i><i></i><i></i></span>`, at the end of a row that names what runs. The label for screen readers says the step in words.
- Two to six lamps. More steps than that are a Meter.
- The row of something that runs carries the turning mark before its words and `data-tone="go"`; when it is done, all lamps are `done` and the row is a plain row again.
- A lamp does not blink and does not glow.

## In Quickshell

`import Aperture`, then `Lamps`.

```qml
Entry { running: true; tone: "go"; text: "Building"; Lamps { count: 4; step: 2 } }
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
