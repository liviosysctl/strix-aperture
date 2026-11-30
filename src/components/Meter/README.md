# Meter

A share of a whole as a line 2px high with round ends: the filled part in ink, the rest sunken.

- Markup: `<span class="ap-meter" role="meter" aria-label="hv-01" aria-valuemin="0" aria-valuemax="100" aria-valuenow="17"><i style="--v:17%"></i></span>`. Set `--v` and `aria-valuenow` together.
- At the end of a row it is 44px wide. With `ap-wide` it fills a row of its own, under a row that names it and gives the number.
- The fill is always `line`, whatever the value. A meter does not turn orange or red when it is high: say that in words on the last line of the plate.
- A meter is for a share that changes slowly: load, disk, a quota. For steps use Lamps, for an unknown wait the turning Mark.

## In Quickshell

`import Aperture`, then `Meter`.

```qml
Entry { code: "hv-01"; Meter { value: 0.17 } }
Meter { value: 0.62; width: parent.width }
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
