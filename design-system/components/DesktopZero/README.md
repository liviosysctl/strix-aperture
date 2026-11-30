# DesktopZero

Desktop 0 at the size of a screen: the bar, the greeting of GLaDOS, the plates the assistant has built, and one question on smoked glass.

- It shows how much wall stays free: the plates stand in two groups under the greeting, and the lower half and the right of the wall are empty.
- One orange fill (the action on the smoked glass), one running state (the build on the Facility plate), one current row on each list.
- The Facility plate and the question of GLaDOS carry the expand button: the plate opens in its place, the question opens a window with its details.
- The arrival plays once when the screen opens.

## In Quickshell

`import Aperture`, then `Desk` with everything on it; `qml/gallery.qml` is this screen.

```qml
Desk { id: desk; Component.onCompleted: arrive() }
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
