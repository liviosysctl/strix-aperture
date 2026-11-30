# Field

One line to type into, of the height of `control`, rounded by `radius-md`.

- Markup: `<label class="ap-field"><input placeholder="Ask GLaDOS" aria-label="Ask GLaDOS"><i data-icon="corner-down-left"></i></label>`. A symbol may stand before the input (search) or after it (the key that sends).
- The placeholder says what to do in two or three words. It is no label: give the input an `aria-label`.
- Focus: the border turns blue and the focus ring appears.
- While the assistant thinks about what was typed, set `data-thinking` on the field: a third of its lower edge runs along it in orange until the answer is there.
- On a desk the field of the assistant stands on a plate of 6 by 1 cells with the class `ap-single`.
- On smoked glass the field darkens by itself.

## In Quickshell

`import Aperture`, then `Field`.

```qml
Field { placeholder: "Ask GLaDOS"; symbol: "corner-down-left"; thinking: assistant.thinking; onAccepted: text => assistant.ask(text) }
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
