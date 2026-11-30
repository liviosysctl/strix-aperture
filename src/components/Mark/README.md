# Mark

The mark of a state: a small oval of eight segments around a faint tint, next to its word. It is the only status sign and the only loader.

- Markup: `<span class="ap-state"><i class="ap-mark" data-tone="success"></i>Online</span>`. The mark never stands without its word, except as the mark of Desktop 0 in the bar (`data-size="lg"`, with a label for screen readers).
- Tones: `success` ("Online", "Stored"), `accent` ("Now", where you are), `go` ("Running"), `warning` ("Due"), `error` ("Failed"), none ("Waiting", "Off").
- Running: add `data-running` to the mark and `data-tone="go"` to the `ap-state` around it. The segments travel round the oval, one turn in `dur-turn`, and the tint is gone. Nothing else in the system spins.
- A state is a word first. Do not show a row of marks as a legend, do not use the mark as a bullet, and do not use green, yellow and red together as a code.

## In Quickshell

`import Aperture`, then `Mark`.

```qml
Mark { tone: "success" }
Mark { tone: "go"; running: true }
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
