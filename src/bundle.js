/* @ds-bundle: {"format": 4, "namespace": "Aperture", "components": [{"name": "Wall"}, {"name": "Desk"}, {"name": "Plate"}, {"name": "Window"}, {"name": "SmokedGlass"}, {"name": "Bar"}, {"name": "Greeting"}, {"name": "Core"}, {"name": "Row"}, {"name": "Mark"}, {"name": "Meter"}, {"name": "Lamps"}, {"name": "Pictogram"}, {"name": "Sign"}, {"name": "Button"}, {"name": "Field"}]} */
(function () {
  'use strict';

  // The Lucide symbols (ISC licence) and the wall; the build writes them in from src/
  var ICONS = __ICONS__;
  // The pictograms, own drawings: each one filled path on a grid of 24
  var PICTOGRAMS = __PICTOGRAMS__;
  var WALL = __WALL__;

  // The staff. The colour of a core is the token core-<id>.
  var CORES = [
    { id: 'glados', name: 'GLaDOS', temperament: 'cold', eye: 'light' },
    { id: 'alerts', name: 'Alerts', temperament: 'nervous', eye: 'ring' },
    { id: 'news', name: 'News', temperament: 'chatty', eye: 'ring' },
    { id: 'backup', name: 'Backup', temperament: 'steady', eye: 'ring' },
    { id: 'deploy', name: 'Deploy', temperament: 'eager', eye: 'ring' },
    { id: 'monitor', name: 'Monitor', temperament: 'watchful', eye: 'ring' },
    { id: 'watchdog', name: 'Watchdog', temperament: 'outsider', eye: 'ring' }
  ];
  var STATES = ['idle', 'loading', 'speaking', 'fault', 'off'];
  var FACES = ['sceptical', 'pleased', 'alarmed'];
  var lenses = 0;

  // The number of a token: 68 for 68px, 520 for 520ms
  function px(el, name) {
    return parseFloat(getComputedStyle(el).getPropertyValue(name)) || 0;
  }

  /// True when motion should be reduced: the system setting, or data-motion="reduced" on the html element
  function reduced() {
    return document.documentElement.getAttribute('data-motion') === 'reduced' ||
      (window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches);
  }

  /// A symbol by its Lucide name, as SVG text
  /// SVG markup of a pictogram: one filled path in currentColor
  function pictogram(name) {
    return '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="' + (PICTOGRAMS[name] || '') + '"/></svg>';
  }

  function icon(name) {
    return '<svg class="ap-icon" viewBox="0 0 24 24" aria-hidden="true">' + (ICONS[name] || '') + '</svg>';
  }

  /// The oval of a state, as SVG text; its colour and its turning come from the element around it
  function mark() {
    return '<svg viewBox="0 0 12 20" aria-hidden="true"><ellipse cx="6" cy="10" rx="4.6" ry="8.6" pathLength="8" stroke-dasharray=".72 .28"/></svg>';
  }

  /// A core as SVG text: core('glados', { state: 'speaking', face: 'sceptical', size: 56 }).
  /// still: true keeps it from breathing and blinking, for a list of the staff where nobody speaks.
  function core(id, options) {
    var o = options || {};
    var who = CORES.filter(function (c) { return c.id === id; })[0] || CORES[0];
    var state = STATES.indexOf(o.state) < 0 ? 'idle' : o.state;
    var face = FACES.indexOf(o.face) < 0 ? '' : o.face;
    var size = o.size || 48;
    var still = o.still ? ' data-still' : '';
    var clip = 'ap-lens-' + (++lenses);
    var eye = who.eye === 'light'
      ? '<circle class="c" cx="24" cy="24" r="11.5" opacity=".16"/><circle class="c led" cx="24" cy="24" r="7.4"/><circle class="hi" cx="21.6" cy="21.4" r="1.6"/>'
      : '<circle class="c" cx="24" cy="24" r="14.4" opacity=".12"/><circle class="cs" cx="24" cy="24" r="11.4" stroke-width="3" opacity=".2"/><circle class="cs led" cx="24" cy="24" r="11.4" stroke-width="3" stroke-linecap="round" pathLength="100" stroke-dasharray="55 45"/><circle class="c" cx="24" cy="24" r="1.55"/>';
    return '<svg class="ap-core" data-core-id="' + who.id + '" data-state="' + state + '"' + (face ? ' data-face="' + face + '"' : '') + still +
      ' width="' + size + '" height="' + size + '" viewBox="0 0 48 48" style="--c:var(--core-' + who.id + ')" role="img" aria-label="' + who.name + ', ' + (face || state) + '">' +
      '<g class="t"><rect class="sh" x=".5" y=".5" width="47" height="47" rx="14"/><circle class="rg" cx="24" cy="24" r="18"/>' +
      '<clipPath id="' + clip + '"><circle cx="24" cy="24" r="16.3"/></clipPath><g clip-path="url(#' + clip + ')"><circle class="gl" cx="24" cy="24" r="16.3"/>' + eye +
      '<circle class="cs dots" cx="24" cy="24" r="14.2" stroke-width="2" stroke-linecap="round" pathLength="8" stroke-dasharray=".001 .999"/>' +
      '<g class="lid lt"><rect x="-4" y="-10" width="56" height="34"/><rect class="sm" x="-4" y="23.5" width="56" height="1"/></g>' +
      '<g class="lid lb"><rect x="-4" y="24" width="56" height="34"/><rect class="sm" x="-4" y="23.5" width="56" height="1"/></g></g>' +
      '<circle class="ol" cx="24" cy="24" r="16.3"/><circle class="sc" cx="39.4" cy="39.4" r="1.3"/><circle class="sc" cx="8.6" cy="8.6" r="1.3"/></g></svg>';
  }

  /// Changes what a core shows: set(element, { state: 'speaking', face: 'pleased' }); face: null clears it
  function set(el, to) {
    var svg = el.matches('.ap-core') ? el : el.querySelector('.ap-core');
    if (!svg) return;
    if (to.state !== undefined) svg.setAttribute('data-state', STATES.indexOf(to.state) < 0 ? 'idle' : to.state);
    if (to.face !== undefined) {
      if (FACES.indexOf(to.face) < 0) svg.removeAttribute('data-face');
      else svg.setAttribute('data-face', to.face);
    }
    var who = CORES.filter(function (c) { return c.id === svg.getAttribute('data-core-id'); })[0] || CORES[0];
    svg.setAttribute('aria-label', who.name + ', ' + (svg.getAttribute('data-face') || svg.getAttribute('data-state')));
  }

  /// Shows the loudness of a voice on a wave: wave(el, [0.2, 0.9, 0.5, 1, 0.3]) with one level from 0 to 1
  /// for each bar. Without levels the wave moves by itself again.
  function wave(el, levels) {
    var bars = el.children;
    el.toggleAttribute('data-live', !!levels);
    for (var n = 0; n < bars.length; n++) {
      bars[n].style.height = levels ? (2 + 12 * Math.max(0, Math.min(1, levels[n % levels.length] || 0))) + 'px' : '';
    }
  }

  // A core at rest blinks every 6 to 12 seconds
  function blink(svg) {
    if (svg.apBlinks) return;
    svg.apBlinks = true;
    (function next() {
      setTimeout(function () {
        if (!svg.isConnected) return;
        if (svg.getAttribute('data-state') === 'idle' && !svg.hasAttribute('data-still') && !reduced()) {
          svg.setAttribute('data-blink', '');
          setTimeout(function () { svg.removeAttribute('data-blink'); }, 160);
        }
        next();
      }, 6000 + Math.random() * 6000);
    })();
  }

  /// Fills an element with the wall: the field of panels, repeated over its whole size
  function wall(el) {
    var cell = px(el, '--cell') || 68;
    var columns = Math.ceil(el.clientWidth / cell);
    var rows = Math.ceil(el.clientHeight / cell);
    var html = '';
    for (var oy = 0; oy < rows; oy += WALL.rows) {
      for (var ox = 0; ox < columns; ox += WALL.columns) {
        for (var n = 0; n < WALL.panels.length; n++) {
          var p = WALL.panels[n];
          if (ox + p[0] >= columns || oy + p[1] >= rows) continue;
          html += '<b style="left:' + ((ox + p[0]) * cell + 1) + 'px;top:' + ((oy + p[1]) * cell + 1) + 'px;width:' + (p[2] * cell - 2) + 'px;height:' + (p[3] * cell - 2) + 'px"></b>';
        }
      }
    }
    el.innerHTML = html;
  }

  // The lights along the top of a desk: two cells wide, one every three cells
  function lights(desk) {
    var cell = px(desk, '--cell') || 68;
    var columns = Math.floor(desk.clientWidth / cell);
    var old = desk.querySelectorAll(':scope > .ap-light');
    for (var k = 0; k < old.length; k++) old[k].remove();
    for (var col = 2, n = 0; col + 2 <= columns; col += 3, n++) {
      var light = document.createElement('i');
      light.className = 'ap-light';
      light.style.cssText = 'left:' + (col * cell + 1) + 'px;width:' + (2 * cell - 2) + 'px;--i:' + n;
      desk.appendChild(light);
    }
  }

  function number(list, name) {
    for (var n = 0; n < list.length; n++) list[n].style.setProperty(name, n);
  }

  function desk(el) {
    var ground = el.querySelector(':scope > .ap-wall');
    if (!ground) {
      ground = document.createElement('div');
      ground.className = 'ap-wall';
      el.insertBefore(ground, el.firstChild);
    }
    if (!el.querySelector(':scope > .ap-dim')) {
      var dim = document.createElement('div');
      dim.className = 'ap-dim';
      el.appendChild(dim);
    }
    var draw = function () {
      var cell = px(el, '--cell') || 68;
      var cells = Math.ceil(el.clientWidth / cell) + 'x' + Math.ceil(el.clientHeight / cell);
      if (cells === el.apCells) return;
      el.apCells = cells;
      wall(ground);
      lights(el);
    };
    draw();
    if (!el.apWatch && window.ResizeObserver) {
      el.apWatch = new ResizeObserver(draw);
      el.apWatch.observe(el);
    }
    // What arrives in turn gets its place in the turn
    number(el.querySelectorAll('.ap-piece'), '--i');
    number(el.querySelectorAll('.ap-plate:not([hidden])'), '--i');
    number(el.querySelectorAll('.ap-greeting span'), '--i');
  }

  /// Wires a piece of markup: desks and walls, symbols, marks, cores, waves, plates, tick boxes and the
  /// buttons that open a plate. Safe to call again.
  function hydrate(root) {
    root = root || document;
    var each = function (selector, fn) {
      if (root.matches && root.matches(selector)) fn(root);
      var list = root.querySelectorAll(selector);
      for (var n = 0; n < list.length; n++) fn(list[n]);
    };
    each('[data-pictogram]', function (el) {
      if (!el.firstChild) el.innerHTML = pictogram(el.getAttribute('data-pictogram'));
    });
    each('[data-icon]', function (el) {
      if (!el.firstChild) el.innerHTML = icon(el.getAttribute('data-icon'));
    });
    each('.ap-mark', function (el) {
      if (!el.firstChild) el.innerHTML = mark();
    });
    each('.ap-wave', function (el) {
      if (!el.firstChild) el.innerHTML = '<i></i><i></i><i></i><i></i><i></i>';
    });
    each('[data-core]', function (el) {
      if (!el.querySelector('.ap-core')) {
        el.innerHTML = core(el.getAttribute('data-core'), {
          state: el.getAttribute('data-state'), face: el.getAttribute('data-face'), size: Number(el.getAttribute('data-size')) || 48,
          still: el.hasAttribute('data-still')
        });
      }
      blink(el.querySelector('.ap-core'));
    });
    each('.ap-plate', function (el) {
      var style = el.style;
      el.classList.toggle('ap-one', style.getPropertyValue('--w').trim() === '1' && style.getPropertyValue('--h').trim() === '1');
      number(el.querySelectorAll('.ap-row, .ap-rule'), '--r');
    });
    each('.ap-tick', function (el) {
      if (el.apWired) return;
      el.apWired = true;
      el.addEventListener('click', function () {
        var on = el.getAttribute('aria-pressed') !== 'true';
        el.setAttribute('aria-pressed', on ? 'true' : 'false');
        var row = el.closest('.ap-row');
        // A task that is ticked is done; an option that is ticked is only chosen
        if (row && !el.hasAttribute('data-option')) row.toggleAttribute('data-done', on);
      });
    });
    each('.ap-expand', function (el) {
      if (el.apWired) return;
      el.apWired = true;
      el.addEventListener('click', function () {
        var host = el.closest('.ap-plate, .ap-smoke');
        if (!host) return;
        var open = host.classList.contains('ap-open');
        // A listener that hands the plate to a real window instead cancels the event
        if (!host.dispatchEvent(new CustomEvent(open ? 'ap-collapse' : 'ap-expand', { bubbles: true, cancelable: true }))) return;
        if (open) collapse(host);
        else expand(host);
      });
    });
    each('.ap-plate', function (el) {
      if (el.apKeys) return;
      el.apKeys = true;
      el.addEventListener('keydown', function (e) {
        if (e.key === 'Escape' && el.classList.contains('ap-open') && !el.classList.contains('ap-closing')) collapse(el);
      });
    });
    each('.ap-desk', desk);
    each('.ap-wall[data-fill]', wall);
  }

  /// Plays the arrival on a desk: lights, bar pieces, lens, greeting, plates, smoked glass
  function enter(el) {
    clearTimeout(el.apEntered);
    el.classList.remove('ap-enter');
    void el.offsetWidth;
    el.classList.add('ap-enter');
    el.apEntered = setTimeout(function () { el.classList.remove('ap-enter'); }, 3600);
  }

  /// Puts a plate on other cells; it travels there: place(plate, { x: 1, y: 2, w: 3, h: 3 })
  function place(plate, cells) {
    ['x', 'y', 'w', 'h'].forEach(function (key) {
      if (cells[key] !== undefined) plate.style.setProperty('--' + key, cells[key]);
    });
    var style = plate.style;
    plate.classList.toggle('ap-one', style.getPropertyValue('--w').trim() === '1' && style.getPropertyValue('--h').trim() === '1');
  }

  /// Builds a plate while you watch: the cells are outlined, turn from wall to plate one by one, then
  /// the plate stands there. build(desk, { x: 5, y: 2, w: 3, h: 2 }, '<div class="ap-head">…') returns the plate.
  function build(deskEl, cells, html) {
    var plate = document.createElement('div');
    plate.className = 'ap-plate';
    place(plate, cells);
    plate.innerHTML = html || '';
    hydrate(plate);
    var show = function () {
      plate.classList.add('ap-arrive');
      deskEl.appendChild(plate);
      setTimeout(function () { plate.classList.remove('ap-arrive'); }, 1200);
    };
    if (reduced()) {
      deskEl.appendChild(plate);
      return plate;
    }
    var frame = document.createElement('div');
    frame.className = 'ap-build';
    ['x', 'y', 'w', 'h'].forEach(function (key) { frame.style.setProperty('--' + key, cells[key]); });
    var count = cells.w * cells.h;
    for (var n = 0; n < count; n++) frame.appendChild(document.createElement('i')).style.setProperty('--i', n);
    deskEl.appendChild(frame);
    setTimeout(function () {
      frame.style.opacity = '0';
      show();
      setTimeout(function () { frame.remove(); }, px(deskEl, '--dur-fast') || 140);
    }, (count - 1) * 200 + (px(deskEl, '--dur-move') || 520));
    return plate;
  }

  function opener(el) {
    return el.querySelector(':scope > .ap-head .ap-expand, :scope > .ap-who .ap-expand');
  }

  function turned(el, open) {
    var button = opener(el);
    if (!button) return;
    button.setAttribute('aria-expanded', open ? 'true' : 'false');
    button.setAttribute('aria-label', open ? 'Collapse' : 'Expand');
    button.innerHTML = '<i data-icon="' + (open ? 'minimize-2' : 'maximize-2') + '">' + icon(open ? 'minimize-2' : 'maximize-2') + '</i>';
  }

  // Where an element stands on its desk, written onto another one; without numbers the other one is let go
  function stand(el, on) {
    var style = el.style;
    if (!on) {
      style.left = style.top = style.width = style.height = '';
      return;
    }
    var desk = el.closest('.ap-desk').getBoundingClientRect(), r = on.getBoundingClientRect();
    style.left = (r.left - desk.left) + 'px';
    style.top = (r.top - desk.top) + 'px';
    style.width = r.width + 'px';
    style.height = r.height + 'px';
  }

  /// Opens a plate to the size of a window. A plate with an ap-more part opens in its place; anything
  /// else, such as smoked glass, opens the hidden plate its data-opens names, which grows from its
  /// place. Returns the open plate.
  function expand(el) {
    var win = el.classList.contains('ap-plate') ? el : document.getElementById(el.getAttribute('data-opens'));
    if (!win || (win.classList.contains('ap-open') && !win.classList.contains('ap-closing'))) return win;
    // Focus follows only when it was on what is opened, so a plate opened from code takes none
    var follow = el.contains(document.activeElement);
    clearTimeout(win.apClosing);
    if (win !== el && win.hidden) {
      win.apOrigin = el;
      win.hidden = false;
      stand(win, el);
      el.style.visibility = 'hidden';
      void win.offsetWidth;
    }
    win.classList.remove('ap-closing', 'ap-shown');
    win.classList.add('ap-open');
    stand(win, null);
    turned(win, true);
    var button = opener(win);
    if (follow && button) button.focus();
    return win;
  }

  /// Closes an open plate: it shrinks back to its cells, or to what it was opened from, which then
  /// stands there again. The plate tells with the event ap-collapsed when it is done.
  function collapse(win) {
    if (!win.classList.contains('ap-open') || win.classList.contains('ap-closing')) return;
    var origin = win.apOrigin;
    win.classList.add('ap-closing');
    if (origin) {
      stand(win, origin);
    } else {
      win.classList.remove('ap-open');
      turned(win, false);
    }
    win.apClosing = setTimeout(function () {
      win.classList.remove('ap-closing');
      if (origin) {
        win.classList.remove('ap-open');
        win.hidden = true;
        win.apOrigin = null;
        stand(win, null);
        origin.style.visibility = '';
        var button = opener(origin);
        if (button) button.focus();
      } else {
        win.classList.add('ap-shown');
        setTimeout(function () { win.classList.remove('ap-shown'); }, 400);
      }
      win.dispatchEvent(new CustomEvent('ap-collapsed', { bubbles: true }));
    }, reduced() ? 0 : px(win, '--dur-move'));
  }

  /// Takes a plate or a piece of smoked glass away with its motion
  function dismiss(el) {
    if (reduced()) {
      el.remove();
      return;
    }
    el.classList.add('ap-leave');
    el.addEventListener('animationend', function (e) {
      if (e.target === el) el.remove();
    });
  }

  window.Aperture = {
    hydrate: hydrate, icon: icon, pictogram: pictogram, pictograms: Object.keys(PICTOGRAMS), mark: mark, core: core, set: set, wave: wave, wall: wall, enter: enter, place: place, build: build,
    expand: expand, collapse: collapse, dismiss: dismiss, reduced: reduced, cores: CORES, states: STATES, faces: FACES, icons: Object.keys(ICONS)
  };
})();
