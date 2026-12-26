// Lists the Angular Material colour tokens that Super Productivity leaves a
// neutral grey, white or black in both of its modes, each with the Omarchy
// palette colour that plays the same part. Its output is the last block of
// themes/omarchy.css.
//
// Run it when a Super Productivity update brings Material components the theme
// does not colour yet:
//   1. In Super Productivity, choose the Default theme
//      (the measurement needs the app's own colours).
//   2. Open Super Productivity's developer tools, and paste this file into
//      the Console.
//   3. Replace the block in themes/omarchy.css with what it prints, run
//      tools/build.sh, then install both theme files in the app again.
(() => {
  const names = new Set();
  const collect = (rules) => {
    for (const rule of rules) {
      if (rule instanceof CSSStyleRule) {
        for (let i = 0; i < rule.style.length; i++) {
          if (/^--(mat|mdc)-/.test(rule.style[i])) names.add(rule.style[i]);
        }
      } else if (rule.cssRules) {
        try { collect(rule.cssRules); } catch (e) { /* a sheet from another origin */ }
      }
    }
  };
  for (const sheet of document.styleSheets) {
    try { collect(sheet.cssRules); } catch (e) { /* a sheet from another origin */ }
  }

  // What each token computes to, as a colour, in the app's current mode.
  const probe = document.createElement('div');
  document.body.appendChild(probe);
  const colour = (name) => {
    probe.style.color = '';
    probe.style.color = 'var(' + name + ')';
    return probe.style.color ? getComputedStyle(probe).color : null;
  };
  const looksLikeColour = /^(#|rgb|hsl|white|black|color-mix|var\(|transparent|[a-z]+$)/i;
  const keyword = /^(none|normal|inherit|unset|solid|auto|hidden|visible)$/i;
  const read = () => {
    const found = {};
    const style = getComputedStyle(document.body);
    for (const name of names) {
      const raw = style.getPropertyValue(name).trim();
      if (!raw || !looksLikeColour.test(raw) || keyword.test(raw)) continue;
      found[name] = colour(name);
    }
    return found;
  };

  const wasDark = document.body.classList.contains('isDarkTheme');
  document.body.classList.add('isDarkTheme');
  const dark = read();
  document.body.classList.remove('isDarkTheme');
  const light = read();
  document.body.classList.toggle('isDarkTheme', wasDark);
  probe.remove();

  const parse = (value) => {
    const m = value && value.match(/rgba?\(([\d.]+),\s*([\d.]+),\s*([\d.]+)(?:,\s*([\d.]+))?\)/);
    return m ? { r: +m[1], g: +m[2], b: +m[3], a: m[4] === undefined ? 1 : +m[4] } : null;
  };
  const neutral = (c) => Math.abs(c.r - c.g) < 4 && Math.abs(c.g - c.b) < 4;
  const isDark = (c) => c.r / 255 < 0.5;
  const ink = (alpha) =>
    alpha >= 0.8 ? 'var(--ink)' : alpha >= 0.5 ? 'var(--ink-muted)' : 'rgba(var(--om-fg-rgb), ' + alpha + ')';

  // The palette colour for a token, from what it is in light and in dark mode.
  const paletteFor = (name, l, d) => {
    if (/tooltip-supporting-text|slider-label-label-text|snack-bar-supporting-text/.test(name)) return 'var(--om-bg)';
    if (/select-disabled-option-text/.test(name)) return 'rgba(var(--om-fg-rgb), 0.38)';
    if (name === '--mat-sidenav-scrim-color') return 'var(--scrim)';
    if (name === '--mat-chip-outline-color') return 'var(--chip-outline-color)';
    if (name === '--mat-sidenav-content-background-color') return 'var(--surface-1)';
    if (/^--mat-(button|fab)-.*container-color$/.test(name)) return 'var(--surface-3)';

    // Dark on light and light on dark: text, icons and lines. A solid grey
    // container that flips is an inverse bubble, such as a tooltip.
    if (isDark(l) && !isDark(d)) {
      const solid = l.a === 1 && d.a === 1 && l.r / 255 > 0.1;
      if (solid && /container|background|track|handle/.test(name)) return 'var(--ink)';
      return ink(l.a);
    }
    // Light on light and dark on dark: surfaces, and marks drawn on a fill.
    if (!isDark(l) && isDark(d)) {
      if (d.a < 1 || l.a < 1) return 'rgba(var(--om-bg-rgb), ' + Math.max(d.a, l.a) + ')';
      if (/tooltip|snack/.test(name)) return 'var(--om-bg)';
      if (/app-background/.test(name)) return 'var(--surface-1)';
      if (/checkmark|-icon-color$|selected-icon|handle-surface/.test(name)) return 'var(--om-bg)';
      if (/menu|select-panel|autocomplete|dialog|datepicker|bottom-sheet|timepicker|option/.test(name)) return 'var(--surface-floating)';
      if (/form-field|input/.test(name)) return 'var(--input-bg)';
      return 'var(--surface-2)';
    }
    // The same in both modes: a mark on the accent colour.
    return 'var(--om-bg)';
  };

  const lines = [];
  for (const name of names) {
    if (!/color/.test(name)) continue;
    const l = parse(light[name]);
    const d = parse(dark[name]);
    if (!l || !d || !neutral(l) || !neutral(d)) continue;
    if (l.a === 0 && d.a === 0) continue;
    lines.push('  ' + name + ': ' + paletteFor(name, l, d) + ';');
  }

  const text = lines.join('\n');
  console.log(text);
  return text;
})();
