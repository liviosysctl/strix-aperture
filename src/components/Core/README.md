# Core

A member of the staff: a lens in a white housing with two lids. The colour says who speaks; the lids, the tilt and the light say how.

- Markup: `<span data-core="glados" data-state="speaking" data-face="sceptical" data-size="48"></span>`, or `Aperture.core(id, options)` for the SVG as text. Change it later with `Aperture.set(el, { state, face })`.
- The seven cores: `glados` (cold), `alerts` (nervous), `news` (chatty), `backup` (steady), `deploy` (eager), `monitor` (watchful), `watchdog` (the outsider). GLaDOS has the one big light; the other six have a ring with an arc. The colour of a core is the token `core-<id>` and is used for its lens only.
- States: `idle` (the light breathes, the lids blink now and then), `loading` (the light dims, a ring of dots turns), `speaking` (the light swells), `fault` (red in every core, lids wide, two blinks), `off` (lids closed, the same for every core).
- Expressions, on top of a state: `sceptical` (the upper lid low and slanted, tilted back), `pleased` (the lower lid raised, tilted forward), `alarmed` (both lids wide, the light small). `face: null` clears it.
- A core has no body. It is the lens alone at every size, from 16px beside a name to 56px in the greeting.
- The wave: `<span class="ap-wave" data-on role="img" aria-label="Speaking"></span>` beside the lens or the name of a core that speaks aloud. Without `data-on` it is five dots. `Aperture.wave(el, levels)` sets the bars from the loudness of the voice, one level from 0 to 1 for each bar; without levels they swing by themselves.
- One moving core in an area. In a list of the staff, where nobody speaks, add `data-still`.
- Always a name or a word beside the lens. The lens of GLaDOS stands for the system wherever a mark is needed; there is no logo.

## In Quickshell

`import Aperture`, then `Core` and `Wave`.

```qml
Core { persona: "glados"; mode: "speaking"; face: "sceptical"; size: 56 }
Wave { on: assistant.speaking; levels: assistant.loudness }
```

## In HTML

The markup of the preview with `tokens.css`, `components/bundle.css` and `components/bundle.js`, inside an element that carries `data-theme="aperture"` and the class `ap`; call `Aperture.hydrate(root)` after adding it.
