# Wall

The ground of Desktop 0: a wall of pale panels of mixed sizes with lights along its top edge. Everything else stands in front of it.

- Markup: `<div class="ap ap-desk" style="height:408px"></div>`. `Aperture.hydrate` draws the panels and the lights and draws them again when the element changes size.
- The panels come from `wall.json`: one field of 17 panels, 10 cells wide and 6 high, repeated. A panel is 1 to 3 cells wide and 1 or 2 high, so no seam runs across the whole wall.
- A light is two cells wide and there is one every three cells, starting at the third. The lights are the first thing to come on when the desk arrives.
- The wall is only ever the ground of a desk. A window, a terminal and any other program get `background` as one flat colour.
- Nothing is printed on the wall but the greeting. Do not draw on it, tint it or put a picture behind it.
- A wall without lights, as the ground of something that is no desk: `<div class="ap-wall" data-fill></div>` inside a positioned element.

## In Quickshell

`import Aperture`, then `Wall`, or `Desk`, which holds one.

```qml
Wall { anchors.fill: parent }
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
