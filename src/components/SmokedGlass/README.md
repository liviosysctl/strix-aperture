# SmokedGlass

The one dark plate: what a core slips in when it asks, announces or answers. It stands further out than a clear plate and may cover one.

- Markup: `<div class="ap-smoke" data-asks role="alertdialog">` with `ap-who` (who speaks and why), `ap-title` (one headline), at most one line in `ap-code`, and `ap-actions` with its buttons. In a desk it stands at the upper right; set `right`, `top` and `width` to move it.
- `data-asks` adds the short orange bar at its left edge, which breathes while it waits. Use it only when the person has to answer. An announcement or an answer has no bar and usually no buttons.
- Buttons: the plain one declines, `ap-go` is the one action. The action names what happens ("Approve", "Move files"), never "OK".
- A core that answers in a sentence uses `<p class="ap-voice">` in place of the title. When it also speaks aloud, its wave stands after its name: `<span class="ap-wave" data-on role="img" aria-label="Speaking"></span>`.
- A question with details carries the expand button at the end of its `ap-who` line and `data-opens` with the id of the plate that holds them (see Window). Keep the `ap-who` line short enough for one line; it is cut with an ellipsis.
- At most one piece of smoked glass on a desk at a time. A second one waits until the first is answered or gone.
- It comes with the arrival of the desk, or by itself from the right; `Aperture.dismiss(el)` slides it back out.
- Roles: `alertdialog` with `aria-labelledby` on the title when it asks, `status` when it only tells.
- Nothing else in the system is dark. Do not use smoked glass for a menu, a tooltip or a window.

## In Quickshell

`import Aperture`, then `SmokedGlass`, with `Pill` for its buttons.

```qml
SmokedGlass {
    who: "GLaDOS asks for approval"; title: "Deploy to git-01"; code: "server-base, 3 commits"; asks: true
    Pill { text: "Deny"; onGlass: true; onClicked: deny() }
    Pill { text: "Approve"; go: true; onClicked: approve() }
}
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
