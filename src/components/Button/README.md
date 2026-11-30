# Button

A pill of the height of `control`. The plain one is a hair line; the one action of a view is filled orange.

- Markup: `<button class="ap-btn">Deny</button>` and `<button class="ap-btn ap-go">Approve</button>`. A symbol may stand before the word: `<i data-icon="refresh-cw"></i>`.
- `ap-go` appears at most once in a view. It is where you go: the action the view is for. Its text is near-black on orange, never white.
- Labels are verbs in sentence case. The action of a question says what happens ("Approve", "Move files"); the other one says what does not ("Deny", "Leave them"). Never "OK", "Yes" or "Cancel" as the action.
- Disabled: the `disabled` attribute. Never hide a button that will come back.
- On smoked glass the plain button takes a light hair line by itself.
- There is no blue button. Blue marks where you are, and a button is where you go.

## In Quickshell

`import Aperture`, then `Pill`.

```qml
Pill { text: "Deny"; onClicked: deny() }
Pill { text: "Approve"; go: true; onClicked: approve() }
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
