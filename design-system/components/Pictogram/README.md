# Pictogram

A pictogram on its tile, as on the signs of the facility. The pictograms are drawings of the system itself, each one filled path on a grid of 24: `management` (a key), `clients` (a screen), `development` (a branch), `media` (a strip of film), `aperture` (a lens), `core` (one middle that four others hang on), `monitoring` (three measures) and `dmz` (a shield with one slot). They name the networks of the facility.

- Markup: `<span class="ap-pictogram" data-pictogram="development" data-lamp="lit" role="img" aria-label="development"></span>`. `Aperture.hydrate` draws it; `Aperture.pictogram(name)` gives the SVG, `Aperture.pictograms` the names.
- Three states, told apart by form and not by colour: `data-lamp="lit"` is a dark tile, where the thing applies; `data-lamp="near"` a pale tile, where it is within reach; without the attribute only the faint drawing stands there.
- A row: `<ul class="ap-pictograms">` with one `<li class="ap-pictogram" …>` each. The same pictograms stand in the same order in every row of a wall, so their columns line up; say in a legend what lit and near mean there.
- Size: `--size` on the tile, `--pictogram` (26px) by default. The drawing takes five eighths of it.
- A pictogram names a kind of thing on a sign or in a legend. In buttons, rows and the bar the Lucide symbols stand (`data-icon`).
- A new pictogram is a file in `src/pictograms/`: filled shapes on the grid of 24, outer shapes clockwise and holes counter-clockwise, rounded, no line thinner than 1.6.

## In Quickshell

`import Aperture`, then `Pictogram` and `PictogramRow`.

```qml
Pictogram { name: "development"; lamp: "lit" }
PictogramRow { names: ["management", "clients", "development"]; lit: ["development"]; near: ["management"] }
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
