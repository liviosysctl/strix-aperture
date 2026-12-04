// The bundle is plain CSS classes (prefix ap-) plus a small script, window.Aperture. No framework.
// Markup for every component is in its README and preview.

export type CoreId = 'glados' | 'alerts' | 'news' | 'backup' | 'deploy' | 'monitor' | 'watchdog';
export type CoreState = 'idle' | 'loading' | 'speaking' | 'fault' | 'off';
export type CoreFace = 'sceptical' | 'pleased' | 'alarmed';

export interface CoreInfo { id: CoreId; name: string; temperament: string; eye: 'light' | 'ring' }
export interface CoreOptions { state?: CoreState; face?: CoreFace; size?: number; still?: boolean }

/** Where a plate stands on the grid, in whole cells. */
export interface Cells { x: number; y: number; w: number; h: number }

export interface ApertureApi {
  /** Wires every component inside root: desks and walls, symbols, pictograms, marks, cores, waves, plates, tick boxes, expand buttons. Safe to call again. */
  hydrate(root?: ParentNode): void;
  /** Names of the bundled symbols (Lucide). */
  icons: string[];
  /** SVG markup for one symbol (24px grid, 1.25 stroke, currentColor). */
  icon(name: string): string;
  /** Names of the pictograms (own drawings). */
  pictograms: string[];
  /** SVG markup for one pictogram (24px grid, one filled path, currentColor). */
  pictogram(name: string): string;
  /** SVG markup of the oval of a state; its colour and its turning come from the ap-mark element around it. */
  mark(): string;
  /** The staff, in order. The colour of a core is the token core-<id>. */
  cores: CoreInfo[];
  states: CoreState[];
  faces: CoreFace[];
  /** SVG markup of a core. */
  core(id: CoreId, options?: CoreOptions): string;
  /** Changes what a core shows. el is the core or an element around it. face: null clears the expression. */
  set(el: Element, to: { state?: CoreState; face?: CoreFace | null }): void;
  /** Shows the loudness of a voice on an ap-wave: one level from 0 to 1 for each bar. Without levels it moves by itself again. */
  wave(el: HTMLElement, levels?: number[]): void;
  /** Fills an element with the wall: the field of panels, repeated over its whole size. */
  wall(el: HTMLElement): void;
  /** Plays the arrival on a desk: lights, bar pieces, lens, greeting, plates, smoked glass. */
  enter(desk: HTMLElement): void;
  /** Puts a plate on other cells; it travels there. Any of x, y, w, h. */
  place(plate: HTMLElement, cells: Partial<Cells>): void;
  /** Builds a plate while you watch: its cells turn from wall to plate one by one. Returns the plate. */
  build(desk: HTMLElement, cells: Cells, html?: string): HTMLElement;
  /**
   * Opens a plate to the size of a window. A plate with an ap-more part opens in its place; smoked glass
   * opens the hidden plate its data-opens attribute names. Returns the open plate. The button ap-expand
   * calls it by itself after the cancelable event ap-expand; cancel that to hand the plate to a real window.
   */
  expand(el: HTMLElement): HTMLElement | null;
  /** Closes an open plate; it sends the event ap-collapsed when it has shrunk back. */
  collapse(plate: HTMLElement): void;
  /** Takes a plate or a piece of smoked glass away with its motion, then removes it. */
  dismiss(el: HTMLElement): void;
  /** True when motion should be reduced (system setting, or data-motion="reduced" on the html element). */
  reduced(): boolean;
}
declare global { interface Window { Aperture: ApertureApi } }
