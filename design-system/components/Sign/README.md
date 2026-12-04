# Sign

The sign of the facility, for a wall of things to look after: instances, services, backups, the phases of a plan. A large light numeral with its total, the state, the name with what it is, a few rows of measures and the row of pictograms at its foot. A wall of signs stands in a window, where a list of rows would say too little.

- Top to bottom: `ap-sign-top` with the numeral (`ap-sign-number`), its total (`ap-sign-total`, `/08`) and the state at the right (`ap-state` with its mark); the name in mono (`ap-sign-name`); what it is (`ap-sign-role`); rows (`ap-row`) with a meter and a value; the row of pictograms (`ap-pictograms`), which stands at the foot whatever the height.
- The numeral says the place in a series that stays the same: the order of the networks, of the menu, of the phases. It is never coloured and never an id nobody can read.
- A wall: `<div class="ap-signs">` lays signs out four cells wide or more. Every sign of a wall carries the same pictograms in the same order.
- At most one sign of a wall runs: `data-running` gives it the orange line, and its state turns. It is the one orange of the view.
- A sign is not a button. What can be done with the thing stands in the window around it, or the whole sign opens something: then nothing else on it is pressed.
- On a desk the small form of a sign is a plate: the numeral beside two short lines, a rule, the row of pictograms. Its window then shows the wall.

## In Quickshell

`import Aperture`, then `Sign`, with `Entry` rows on it.

```qml
Sign {
    number: 3; total: 8; name: "ci-01"; role: "Builds and tests"; status: "Building"; tone: "go"; running: true
    names: networks; lit: ["development"]; near: ["core"]
    Entry { text: "Memory"; end: "4.5 of 8 GiB"; endCode: true; endWidth: 92; Meter { value: 0.56; width: 88 } }
}
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
