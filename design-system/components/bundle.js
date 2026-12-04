/* @ds-bundle: {"format": 4, "namespace": "Aperture", "components": [{"name": "Wall"}, {"name": "Desk"}, {"name": "Plate"}, {"name": "Window"}, {"name": "SmokedGlass"}, {"name": "Bar"}, {"name": "Greeting"}, {"name": "Core"}, {"name": "Row"}, {"name": "Mark"}, {"name": "Meter"}, {"name": "Lamps"}, {"name": "Pictogram"}, {"name": "Sign"}, {"name": "Button"}, {"name": "Field"}]} */
(function () {
  'use strict';

  // The Lucide symbols (ISC licence) and the wall; the build writes them in from src/
  var ICONS = {"activity":"<path d=\"M22 12h-2.48a2 2 0 0 0-1.93 1.46l-2.35 8.36a.25.25 0 0 1-.48 0L9.24 2.18a.25.25 0 0 0-.48 0l-2.35 8.36A2 2 0 0 1 4.49 12H2\"/>","archive":"<rect width=\"20\" height=\"5\" x=\"2\" y=\"3\" rx=\"1\"/> <path d=\"M4 8v11a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8\"/> <path d=\"M10 12h4\"/>","arrow-right":"<path d=\"M5 12h14\"/> <path d=\"m12 5 7 7-7 7\"/>","arrow-up-right":"<path d=\"M7 7h10v10\"/> <path d=\"M7 17 17 7\"/>","battery-charging":"<path d=\"m11 7-3 5h4l-3 5\"/> <path d=\"M14.856 6H16a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2h-2.935\"/> <path d=\"M22 14v-4\"/> <path d=\"M5.14 18H4a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h2.936\"/>","battery-medium":"<path d=\"M10 14v-4\"/> <path d=\"M22 14v-4\"/> <path d=\"M6 14v-4\"/> <rect x=\"2\" y=\"6\" width=\"16\" height=\"12\" rx=\"2\"/>","bell":"<path d=\"M10.268 21a2 2 0 0 0 3.464 0\"/> <path d=\"M3.262 15.326A1 1 0 0 0 4 17h16a1 1 0 0 0 .74-1.673C19.41 13.956 18 12.499 18 8A6 6 0 0 0 6 8c0 4.499-1.411 5.956-2.738 7.326\"/>","bell-off":"<path d=\"M10.268 21a2 2 0 0 0 3.464 0\"/> <path d=\"M17 17H4a1 1 0 0 1-.74-1.673C4.59 13.956 6 12.499 6 8a6 6 0 0 1 .258-1.742\"/> <path d=\"m2 2 20 20\"/> <path d=\"M8.668 3.01A6 6 0 0 1 18 8c0 2.687.77 4.653 1.707 6.05\"/>","bluetooth":"<path d=\"m7 7 10 10-5 5V2l5 5L7 17\"/>","bug":"<path d=\"M12 20v-9\"/> <path d=\"M14 7a4 4 0 0 1 4 4v3a6 6 0 0 1-12 0v-3a4 4 0 0 1 4-4z\"/> <path d=\"M14.12 3.88 16 2\"/> <path d=\"M21 21a4 4 0 0 0-3.81-4\"/> <path d=\"M21 5a4 4 0 0 1-3.55 3.97\"/> <path d=\"M22 13h-4\"/> <path d=\"M3 21a4 4 0 0 1 3.81-4\"/> <path d=\"M3 5a4 4 0 0 0 3.55 3.97\"/> <path d=\"M6 13H2\"/> <path d=\"m8 2 1.88 1.88\"/> <path d=\"M9 7.13V6a3 3 0 1 1 6 0v1.13\"/>","calendar":"<path d=\"M8 2v3\"/> <path d=\"M16 2v3\"/> <rect x=\"3\" y=\"3\" width=\"18\" height=\"18\" rx=\"2\"/> <path d=\"M3 9h18\"/>","check":"<path d=\"M20 6 9 17l-5-5\"/>","chevron-down":"<path d=\"m6 9 6 6 6-6\"/>","chevron-right":"<path d=\"m9 18 6-6-6-6\"/>","circle-question-mark":"<circle cx=\"12\" cy=\"12\" r=\"10\"/> <path d=\"M9 9.5a3 2.5 0 016 0c0 2-2 2-3 3.5\"/> <path d=\"M12 17h.01\"/>","clock":"<circle cx=\"12\" cy=\"12\" r=\"10\"/> <path d=\"M12 6v6l4 2\"/>","cloud":"<path d=\"M17.5 19H9a7 7 0 1 1 6.71-9h1.79a4.5 4.5 0 1 1 0 9Z\"/>","cloud-rain":"<path d=\"M4 14.899A7 7 0 1 1 15.71 8h1.79a4.5 4.5 0 0 1 2.5 8.242\"/> <path d=\"M16 14v6\"/> <path d=\"M8 14v6\"/> <path d=\"M12 16v6\"/>","copy":"<rect width=\"14\" height=\"14\" x=\"8\" y=\"8\" rx=\"2\" ry=\"2\"/> <path d=\"M4 16c-1.1 0-2-.9-2-2V4c0-1.1.9-2 2-2h10c1.1 0 2 .9 2 2\"/>","corner-down-left":"<path d=\"M20 4v7a4 4 0 0 1-4 4H4\"/> <path d=\"m9 10-5 5 5 5\"/>","cpu":"<path d=\"M12 20v2\"/> <path d=\"M12 2v2\"/> <path d=\"M17 20v2\"/> <path d=\"M17 2v2\"/> <path d=\"M2 12h2\"/> <path d=\"M2 17h2\"/> <path d=\"M2 7h2\"/> <path d=\"M20 12h2\"/> <path d=\"M20 17h2\"/> <path d=\"M20 7h2\"/> <path d=\"M7 20v2\"/> <path d=\"M7 2v2\"/> <rect x=\"4\" y=\"4\" width=\"16\" height=\"16\" rx=\"2\"/> <rect x=\"8\" y=\"8\" width=\"8\" height=\"8\" rx=\"1\"/>","database":"<ellipse cx=\"12\" cy=\"5\" rx=\"9\" ry=\"3\"/> <path d=\"M3 5V19A9 3 0 0 0 21 19V5\"/> <path d=\"M3 12A9 3 0 0 0 21 12\"/>","download":"<path d=\"M12 15V3\"/> <path d=\"M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4\"/> <path d=\"m7 10 5 5 5-5\"/>","external-link":"<path d=\"M15 3h6v6\"/> <path d=\"M10 14 21 3\"/> <path d=\"M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6\"/>","eye":"<path d=\"M2.062 12.348a1 1 0 0 1 0-.696 10.75 10.75 0 0 1 19.876 0 1 1 0 0 1 0 .696 10.75 10.75 0 0 1-19.876 0\"/> <circle cx=\"12\" cy=\"12\" r=\"3\"/>","eye-off":"<path d=\"M10.733 5.076a10.744 10.744 0 0 1 11.205 6.575 1 1 0 0 1 0 .696 10.747 10.747 0 0 1-1.444 2.49\"/> <path d=\"M14.084 14.158a3 3 0 0 1-4.242-4.242\"/> <path d=\"M17.479 17.499a10.75 10.75 0 0 1-15.417-5.151 1 1 0 0 1 0-.696 10.75 10.75 0 0 1 4.446-5.143\"/> <path d=\"m2 2 20 20\"/>","file-text":"<path d=\"M6 22a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h8a2.4 2.4 0 0 1 1.704.706l3.588 3.588A2.4 2.4 0 0 1 20 8v12a2 2 0 0 1-2 2z\"/> <path d=\"M14 2v5a1 1 0 0 0 1 1h5\"/> <path d=\"M10 9H8\"/> <path d=\"M16 13H8\"/> <path d=\"M16 17H8\"/>","folder":"<path d=\"M20 20a2 2 0 0 0 2-2V8a2 2 0 0 0-2-2h-7.9a2 2 0 0 1-1.69-.9L9.6 3.9A2 2 0 0 0 7.93 3H4a2 2 0 0 0-2 2v13a2 2 0 0 0 2 2Z\"/>","git-branch":"<path d=\"M15 6a9 9 0 0 0-9 9V3\"/> <circle cx=\"18\" cy=\"6\" r=\"3\"/> <circle cx=\"6\" cy=\"18\" r=\"3\"/>","hard-drive":"<path d=\"M10 16h.01\"/> <path d=\"M2.212 11.577a2 2 0 0 0-.212.896V18a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2v-5.527a2 2 0 0 0-.212-.896L18.55 5.11A2 2 0 0 0 16.76 4H7.24a2 2 0 0 0-1.79 1.11z\"/> <path d=\"M21.946 12.013H2.054\"/> <path d=\"M6 16h.01\"/>","house":"<path d=\"M15 21v-8a1 1 0 0 0-1-1h-4a1 1 0 0 0-1 1v8\"/> <path d=\"M3 10a2 2 0 0 1 .709-1.528l7-6a2 2 0 0 1 2.582 0l7 6A2 2 0 0 1 21 10v9a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z\"/>","info":"<circle cx=\"12\" cy=\"12\" r=\"10\"/> <path d=\"M12 16v-4\"/> <path d=\"M12 8h.01\"/>","key-round":"<path d=\"M2.586 17.414A2 2 0 0 0 2 18.828V21a1 1 0 0 0 1 1h3a1 1 0 0 0 1-1v-1a1 1 0 0 1 1-1h1a1 1 0 0 0 1-1v-1a1 1 0 0 1 1-1h.172a2 2 0 0 0 1.414-.586l.814-.814a6.5 6.5 0 1 0-4-4z\"/> <circle cx=\"16.5\" cy=\"7.5\" r=\".5\" fill=\"currentColor\"/>","link":"<path d=\"M10 13a5 5 0 0 0 7.54.54l3-3a5 5 0 0 0-7.07-7.07l-1.72 1.71\"/> <path d=\"M14 11a5 5 0 0 0-7.54-.54l-3 3a5 5 0 0 0 7.07 7.07l1.71-1.71\"/>","list-checks":"<path d=\"M13 5h8\"/> <path d=\"M13 12h8\"/> <path d=\"M13 19h8\"/> <path d=\"m3 17 2 2 4-4\"/> <path d=\"m3 7 2 2 4-4\"/>","lock":"<rect width=\"18\" height=\"11\" x=\"3\" y=\"11\" rx=\"2\" ry=\"2\"/> <path d=\"M7 11V7a5 5 0 0 1 10 0v4\"/>","mail":"<path d=\"m22 7-8.991 5.727a2 2 0 0 1-2.009 0L2 7\"/> <rect x=\"2\" y=\"4\" width=\"20\" height=\"16\" rx=\"2\"/>","maximize-2":"<path d=\"M15 3h6v6\"/> <path d=\"m21 3-7 7\"/> <path d=\"m3 21 7-7\"/> <path d=\"M9 21H3v-6\"/>","memory-stick":"<path d=\"M12 12v-2\"/> <path d=\"M12 18v-2\"/> <path d=\"M16 12v-2\"/> <path d=\"M16 18v-2\"/> <path d=\"M2 11h1.5\"/> <path d=\"M20 18v-2\"/> <path d=\"M20.5 11H22\"/> <path d=\"M4 18v-2\"/> <path d=\"M8 12v-2\"/> <path d=\"M8 18v-2\"/> <rect x=\"2\" y=\"6\" width=\"20\" height=\"10\" rx=\"2\"/>","message-square":"<path d=\"M22 17a2 2 0 0 1-2 2H6.828a2 2 0 0 0-1.414.586l-2.202 2.202A.71.71 0 0 1 2 21.286V5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2z\"/>","mic":"<path d=\"M12 19v3\"/> <path d=\"M19 10v2a7 7 0 0 1-14 0v-2\"/> <rect x=\"9\" y=\"2\" width=\"6\" height=\"13\" rx=\"3\"/>","minimize-2":"<path d=\"m14 10 7-7\"/> <path d=\"M20 10h-6V4\"/> <path d=\"m3 21 7-7\"/> <path d=\"M4 14h6v6\"/>","minus":"<path d=\"M5 12h14\"/>","network":"<rect x=\"16\" y=\"16\" width=\"6\" height=\"6\" rx=\"1\"/> <rect x=\"2\" y=\"16\" width=\"6\" height=\"6\" rx=\"1\"/> <rect x=\"9\" y=\"2\" width=\"6\" height=\"6\" rx=\"1\"/> <path d=\"M5 16v-3a1 1 0 0 1 1-1h12a1 1 0 0 1 1 1v3\"/> <path d=\"M12 12V8\"/>","newspaper":"<path d=\"M15 18h-5\"/> <path d=\"M18 14h-8\"/> <path d=\"M4 22h16a2 2 0 0 0 2-2V4a2 2 0 0 0-2-2H8a2 2 0 0 0-2 2v16a2 2 0 0 1-4 0v-9a2 2 0 0 1 2-2h2\"/> <rect width=\"8\" height=\"4\" x=\"10\" y=\"6\" rx=\"1\"/>","package":"<path d=\"M11 21.73a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73z\"/> <path d=\"M12 22V12\"/> <polyline points=\"3.29 7 12 12 20.71 7\"/> <path d=\"m7.5 4.27 9 5.15\"/>","pause":"<rect x=\"14\" y=\"3\" width=\"5\" height=\"18\" rx=\"1\"/> <rect x=\"5\" y=\"3\" width=\"5\" height=\"18\" rx=\"1\"/>","pencil":"<path d=\"M21.174 6.812a1 1 0 0 0-3.986-3.987L3.842 16.174a2 2 0 0 0-.5.83l-1.321 4.352a.5.5 0 0 0 .623.622l4.353-1.32a2 2 0 0 0 .83-.497z\"/> <path d=\"m15 5 4 4\"/>","play":"<path d=\"M5 5a2 2 0 0 1 3.008-1.728l11.997 6.998a2 2 0 0 1 .003 3.458l-12 7A2 2 0 0 1 5 19z\"/>","plus":"<path d=\"M5 12h14\"/> <path d=\"M12 5v14\"/>","power":"<path d=\"M12 2v10\"/> <path d=\"M18.4 6.6a9 9 0 1 1-12.77.04\"/>","refresh-cw":"<path d=\"M3 12a9 9 0 0 1 9-9 9.75 9.75 0 0 1 6.74 2.74L21 8\"/> <path d=\"M21 3v5h-5\"/> <path d=\"M21 12a9 9 0 0 1-9 9 9.75 9.75 0 0 1-6.74-2.74L3 16\"/> <path d=\"M8 16H3v5\"/>","rocket":"<path d=\"M12 15v5s3.03-.55 4-2c1.08-1.62 0-5 0-5\"/> <path d=\"M4.5 16.5c-1.5 1.26-2 5-2 5s3.74-.5 5-2c.71-.84.7-2.13-.09-2.91a2.18 2.18 0 0 0-2.91-.09\"/> <path d=\"M9 12a22 22 0 0 1 2-3.95A12.88 12.88 0 0 1 22 2c0 2.72-.78 7.5-6 11a22.4 22.4 0 0 1-4 2z\"/> <path d=\"M9 12H4s.55-3.03 2-4c1.62-1.08 5 .05 5 .05\"/>","search":"<path d=\"m21 21-4.34-4.34\"/> <circle cx=\"11\" cy=\"11\" r=\"8\"/>","send":"<path d=\"M14.536 21.686a.5.5 0 0 0 .937-.024l6.5-19a.496.496 0 0 0-.635-.635l-19 6.5a.5.5 0 0 0-.024.937l7.93 3.18a2 2 0 0 1 1.112 1.11z\"/> <path d=\"m21.854 2.147-10.94 10.939\"/>","server":"<rect width=\"20\" height=\"8\" x=\"2\" y=\"2\" rx=\"2\" ry=\"2\"/> <rect width=\"20\" height=\"8\" x=\"2\" y=\"14\" rx=\"2\" ry=\"2\"/> <line x1=\"6\" x2=\"6.01\" y1=\"6\" y2=\"6\"/> <line x1=\"6\" x2=\"6.01\" y1=\"18\" y2=\"18\"/>","settings":"<path d=\"M9.671 4.136a2.34 2.34 0 0 1 4.659 0 2.34 2.34 0 0 0 3.319 1.915 2.34 2.34 0 0 1 2.33 4.033 2.34 2.34 0 0 0 0 3.831 2.34 2.34 0 0 1-2.33 4.033 2.34 2.34 0 0 0-3.319 1.915 2.34 2.34 0 0 1-4.659 0 2.34 2.34 0 0 0-3.32-1.915 2.34 2.34 0 0 1-2.33-4.033 2.34 2.34 0 0 0 0-3.831A2.34 2.34 0 0 1 6.35 6.051a2.34 2.34 0 0 0 3.319-1.915\"/> <circle cx=\"12\" cy=\"12\" r=\"3\"/>","shield-check":"<path d=\"M20 13c0 5-3.5 7.5-7.66 8.95a1 1 0 0 1-.67-.01C7.5 20.5 4 18 4 13V6a1 1 0 0 1 1-1c2 0 4.5-1.2 6.24-2.72a1.17 1.17 0 0 1 1.52 0C14.51 3.81 17 5 19 5a1 1 0 0 1 1 1z\"/> <path d=\"m9 12 2 2 4-4\"/>","sun":"<circle cx=\"12\" cy=\"12\" r=\"4\"/> <path d=\"M12 2v2\"/> <path d=\"M12 20v2\"/> <path d=\"m4.93 4.93 1.41 1.41\"/> <path d=\"m17.66 17.66 1.41 1.41\"/> <path d=\"M2 12h2\"/> <path d=\"M20 12h2\"/> <path d=\"m6.34 17.66-1.41 1.41\"/> <path d=\"m19.07 4.93-1.41 1.41\"/>","terminal":"<path d=\"M12 19h8\"/> <path d=\"m4 17 6-6-6-6\"/>","thermometer":"<path d=\"M14 4v10.54a4 4 0 1 1-4 0V4a2 2 0 0 1 4 0Z\"/>","timer":"<line x1=\"10\" x2=\"14\" y1=\"2\" y2=\"2\"/> <line x1=\"12\" x2=\"15\" y1=\"14\" y2=\"11\"/> <circle cx=\"12\" cy=\"14\" r=\"8\"/>","trash-2":"<path d=\"M10 11v6\"/> <path d=\"M14 11v6\"/> <path d=\"M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6\"/> <path d=\"M3 6h18\"/> <path d=\"M8 6V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2\"/>","triangle-alert":"<path d=\"m21.73 18-8-14a2 2 0 0 0-3.48 0l-8 14A2 2 0 0 0 4 21h16a2 2 0 0 0 1.73-3\"/> <path d=\"M12 9v4\"/> <path d=\"M12 17h.01\"/>","undo-2":"<path d=\"M9 14 4 9l5-5\"/> <path d=\"M4 9h10.5a5.5 5.5 0 0 1 5.5 5.5a5.5 5.5 0 0 1-5.5 5.5H11\"/>","upload":"<path d=\"M12 3v12\"/> <path d=\"m17 8-5-5-5 5\"/> <path d=\"M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4\"/>","user":"<path d=\"M19 21v-2a4 4 0 0 0-4-4H9a4 4 0 0 0-4 4v2\"/> <circle cx=\"12\" cy=\"7\" r=\"4\"/>","volume-2":"<path d=\"M11 4.702a.705.705 0 0 0-1.203-.498L6.413 7.587A1.4 1.4 0 0 1 5.416 8H3a1 1 0 0 0-1 1v6a1 1 0 0 0 1 1h2.416a1.4 1.4 0 0 1 .997.413l3.383 3.384A.705.705 0 0 0 11 19.298z\"/> <path d=\"M16 9a5 5 0 0 1 0 6\"/> <path d=\"M19.364 18.364a9 9 0 0 0 0-12.728\"/>","volume-x":"<path d=\"M11 4.702a.7.7 0 0 0-1.203-.498L6.413 7.587A1.4 1.4 0 0 1 5.416 8H3a1 1 0 0 0-1 1v6a1 1 0 0 0 1 1h2.416a1.4 1.4 0 0 1 .997.413l3.383 3.384A.7.7 0 0 0 11 19.298z\"/> <path d=\"m16.5 14.5 5-5\"/> <path d=\"m16.5 9.5 5 5\"/>","wifi":"<path d=\"M12 20h.01\"/> <path d=\"M2 8.82a15 15 0 0 1 20 0\"/> <path d=\"M5 12.859a10 10 0 0 1 14 0\"/> <path d=\"M8.5 16.429a5 5 0 0 1 7 0\"/>","wifi-off":"<path d=\"M12 20h.01\"/> <path d=\"M8.5 16.429a5 5 0 0 1 7 0\"/> <path d=\"M5 12.859a10 10 0 0 1 5.17-2.69\"/> <path d=\"M19 12.859a10 10 0 0 0-2.007-1.523\"/> <path d=\"M2 8.82a15 15 0 0 1 4.177-2.643\"/> <path d=\"M22 8.82a15 15 0 0 0-11.288-3.764\"/> <path d=\"m2 2 20 20\"/>","x":"<path d=\"M18 6 6 18\"/> <path d=\"m6 6 12 12\"/>"};
  // The pictograms, own drawings: each one filled path on a grid of 24
  var PICTOGRAMS = {"aperture":"M3.2 12a8.8 8.8 0 1 1 17.6 0a8.8 8.8 0 1 1 -17.6 0z M6 12a6 6 0 1 0 12 0a6 6 0 1 0 -12 0z M8.7 12a3.3 3.3 0 1 1 6.6 0a3.3 3.3 0 1 1 -6.6 0z M12.25 10.8a0.95 0.95 0 1 0 1.9 0a0.95 0.95 0 1 0 -1.9 0z","clients":"M4.9 4h14.2a2.4 2.4 0 0 1 2.4 2.4v7.7a2.4 2.4 0 0 1 -2.4 2.4h-14.2a2.4 2.4 0 0 1 -2.4 -2.4v-7.7a2.4 2.4 0 0 1 2.4 -2.4z M5.7 6.3a0.9 0.9 0 0 0 -0.9 0.9v6.1a0.9 0.9 0 0 0 0.9 0.9h12.6a0.9 0.9 0 0 0 0.9 -0.9v-6.1a0.9 0.9 0 0 0 -0.9 -0.9z M10.4 16.5h3.2v2.1h-3.2z M8.05 18.4h7.9a1.05 1.05 0 0 1 1.05 1.05v0a1.05 1.05 0 0 1 -1.05 1.05h-7.9a1.05 1.05 0 0 1 -1.05 -1.05v0a1.05 1.05 0 0 1 1.05 -1.05z","core":"M8.6 12a3.4 3.4 0 1 1 6.8 0a3.4 3.4 0 1 1 -6.8 0z M9.9 4.4a2.1 2.1 0 1 1 4.2 0a2.1 2.1 0 1 1 -4.2 0z M17.5 12a2.1 2.1 0 1 1 4.2 0a2.1 2.1 0 1 1 -4.2 0z M9.9 19.6a2.1 2.1 0 1 1 4.2 0a2.1 2.1 0 1 1 -4.2 0z M2.3 12a2.1 2.1 0 1 1 4.2 0a2.1 2.1 0 1 1 -4.2 0z M11.15 4.4h1.7v15.2h-1.7z M4.4 11.15h15.2v1.7H4.4z","development":"M4.3 5.8a2.7 2.7 0 1 1 5.4 0a2.7 2.7 0 1 1 -5.4 0z M4.3 18.2a2.7 2.7 0 1 1 5.4 0a2.7 2.7 0 1 1 -5.4 0z M14.3 7.8a2.7 2.7 0 1 1 5.4 0a2.7 2.7 0 1 1 -5.4 0z M6.05 7.5h1.9v9h-1.9z M16.05 9.8h1.9c0 4.6-3.6 6.2-10 6.9v-1.9c5.4-.6 8.1-1.7 8.1-5z","dmz":"M12.75 3.1l5.9 2.2a1.4 1.4 0 0 1 .9 1.3v4.7c0 4.3-2.6 7.6-6.9 9.5a1.6 1.6 0 0 1-1.3 0c-4.3-1.9-6.9-5.2-6.9-9.5V6.6a1.4 1.4 0 0 1 .9-1.3l5.9-2.2a2.1 2.1 0 0 1 1.5 0z M12 8.2a1.15 1.15 0 0 0 -1.15 1.15v4.7a1.15 1.15 0 0 0 1.15 1.15h0a1.15 1.15 0 0 0 1.15 -1.15v-4.7a1.15 1.15 0 0 0 -1.15 -1.15z","management":"M2 12a5.5 5.5 0 1 1 11 0a5.5 5.5 0 1 1 -11 0z M5.4 12a2.1 2.1 0 1 0 4.2 0a2.1 2.1 0 1 0 -4.2 0z M12 10.6h8.6a1.4 1.4 0 0 1 1.4 1.4v3a.9.9 0 0 1-.9.9h-.6a.9.9 0 0 1-.9-.9v-1.6h-.9v2.5a.9.9 0 0 1-.9.9h-.6a.9.9 0 0 1-.9-.9v-2.5H12z","media":"M5.8 4h12.4a2.8 2.8 0 0 1 2.8 2.8v10.4a2.8 2.8 0 0 1 -2.8 2.8h-12.4a2.8 2.8 0 0 1 -2.8 -2.8v-10.4a2.8 2.8 0 0 1 2.8 -2.8z M5.8 6.5a0.7 0.7 0 0 0 -0.7 0.7v1a0.7 0.7 0 0 0 0.7 0.7h0.7a0.7 0.7 0 0 0 0.7 -0.7v-1a0.7 0.7 0 0 0 -0.7 -0.7z M5.8 10.8a0.7 0.7 0 0 0 -0.7 0.7v1a0.7 0.7 0 0 0 0.7 0.7h0.7a0.7 0.7 0 0 0 0.7 -0.7v-1a0.7 0.7 0 0 0 -0.7 -0.7z M5.8 15.1a0.7 0.7 0 0 0 -0.7 0.7v1a0.7 0.7 0 0 0 0.7 0.7h0.7a0.7 0.7 0 0 0 0.7 -0.7v-1a0.7 0.7 0 0 0 -0.7 -0.7z M17.5 6.5a0.7 0.7 0 0 0 -0.7 0.7v1a0.7 0.7 0 0 0 0.7 0.7h0.7a0.7 0.7 0 0 0 0.7 -0.7v-1a0.7 0.7 0 0 0 -0.7 -0.7z M17.5 10.8a0.7 0.7 0 0 0 -0.7 0.7v1a0.7 0.7 0 0 0 0.7 0.7h0.7a0.7 0.7 0 0 0 0.7 -0.7v-1a0.7 0.7 0 0 0 -0.7 -0.7z M17.5 15.1a0.7 0.7 0 0 0 -0.7 0.7v1a0.7 0.7 0 0 0 0.7 0.7h0.7a0.7 0.7 0 0 0 0.7 -0.7v-1a0.7 0.7 0 0 0 -0.7 -0.7z M10.5 9.8v4.4a.75.75 0 0 0 1.14.64l3.6-2.2a.75.75 0 0 0 0-1.28l-3.6-2.2a.75.75 0 0 0-1.14.64z","monitoring":"M5.3 12h1.4a1.3 1.3 0 0 1 1.3 1.3v5.4a1.3 1.3 0 0 1 -1.3 1.3h-1.4a1.3 1.3 0 0 1 -1.3 -1.3v-5.4a1.3 1.3 0 0 1 1.3 -1.3z M11.3 5h1.4a1.3 1.3 0 0 1 1.3 1.3v12.4a1.3 1.3 0 0 1 -1.3 1.3h-1.4a1.3 1.3 0 0 1 -1.3 -1.3v-12.4a1.3 1.3 0 0 1 1.3 -1.3z M17.3 9h1.4a1.3 1.3 0 0 1 1.3 1.3v8.4a1.3 1.3 0 0 1 -1.3 1.3h-1.4a1.3 1.3 0 0 1 -1.3 -1.3v-8.4a1.3 1.3 0 0 1 1.3 -1.3z"};
  var WALL = {"about":"The wall of Desktop 0: one field of panels, 10 cells wide and 6 high, repeated across the screen. Each panel is x, y, width, height in cells.","columns":10,"rows":6,"panels":[[0,0,2,2],[2,0,3,2],[5,0,2,1],[7,0,3,2],[5,1,2,1],[0,2,1,2],[1,2,3,2],[4,2,2,2],[6,2,2,1],[6,3,2,1],[8,2,2,2],[0,4,3,2],[3,4,2,1],[3,5,2,1],[5,4,3,2],[8,4,1,2],[9,4,1,2]]};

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
