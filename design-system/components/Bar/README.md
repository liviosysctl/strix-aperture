# Bar

The bar of Desktop 0: single pieces standing on the wall at the left, each a small clear plate, in the first column of cells.

- Markup: `<nav class="ap-bar">` with `ap-piece` elements. What belongs together shares one piece and is parted by a hair line: put several children in the same `ap-piece`.
- From the top: the mark of Desktop 0 with Search; the desktops as dots (`ap-dots`, the active one `data-on`, a blue pill); a gap (`<span class="ap-gap">`); the clock, hours over minutes (`ap-clock`); a gap; the network with the sound; the bell; power.
- The bell and power stand closer together: add `ap-near` to the lower one.
- A piece that is pressed is a `button` with an `aria-label`; a symbol stands alone here because its meaning is certain. What only shows (the mark, the dots, the clock) is a `span` or a `div`.
- Symbols: `<i data-icon="wifi"></i>` with a Lucide name; `Aperture.icons` lists the set.
- The bar has no band and no background of its own, and it does not grow wider than `control`. Text other than the clock does not belong in it.

## In Quickshell

`import Aperture`, then `Piece` and `PieceKey`.

```qml
Piece {
    PieceKey { pressable: true; onClicked: network.toggle(); Symbol { name: "wifi" } }
    PieceKey { pressable: true; open: sound.visible; onClicked: sound.toggle(); Symbol { name: "volume-2" } }
}
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
