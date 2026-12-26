# omarchy-superproductivity-theme

[Super Productivity](https://super-productivity.com) in the colours of your
[Omarchy](https://omarchy.org) theme. Switch the Omarchy theme and the app
follows at once, without a restart.

It adds two entries to Super Productivity's own Theme list:

- **Omarchy**: the Omarchy palette (background, text, accent, red, green and
  yellow) on Super Productivity's own shapes.
- **Omarchy Minimal**: the same palette with square corners, Omarchy's
  monospace font, no shadows and hairline borders, like Omarchy's own apps.

![Omarchy and Omarchy Minimal in the Theme list](docs/theme-list.png)

| Omarchy | Omarchy Minimal |
|---|---|
| ![The Omarchy theme with Gruvbox](docs/color.png) | ![The Omarchy Minimal theme with Gruvbox](docs/minimal.png) |

Light themes work the same way:

![The Omarchy theme with Catppuccin Latte](docs/light.png)

## Install

```bash
git clone https://github.com/popovoleksandr/omarchy-superproductivity-theme.git
cd omarchy-superproductivity-theme
./install.sh
```

Everything goes into your home folder and nothing needs root.

Then, once, in Super Productivity:

1. Open **Settings → General → Appearance** and press **Install theme**.
2. Choose `~/.local/share/omarchy-superproductivity-theme/themes/omarchy.css`.
   The folder is hidden, so type or paste the path into the file dialog.
3. Press **Install theme** again and choose `omarchy-minimal.css` from the
   same folder.

Both now stay in the Theme list. Pick either one, or any other theme to get
Super Productivity's own colours back.

It needs Omarchy and the desktop version of Super Productivity (native package,
Flatpak or Snap). It was built and tested with Omarchy 4.6.3 and Super
Productivity 20.2.0. An older Super Productivity that does not reload
`styles.css` while running picks new colours up at its next start.

## Update

```bash
git pull
./install.sh
```

Then install the two theme files in Super Productivity again. A file with the
same name replaces the theme already in the list.

## How it works

1. A template lives in `~/.config/omarchy/themed/`. Omarchy renders every
   template there from the theme's `colors.toml` on each theme switch. This one
   becomes a list of colour variables, `--omarchy-background` and so on.
2. A `theme-set` hook copies that list into `styles.css` in Super
   Productivity's data folder, which the app watches and reloads.
3. The two themes hold no colours of their own. They map Super Productivity's
   design tokens to those variables, so they change when the variables do.

The variables colour nothing by themselves, so every other theme in the list
looks exactly as it did. Nothing in Super Productivity or Omarchy is patched.

Without the variables, for instance on a machine without Omarchy, the two
themes still work: each falls back to the colours of Tokyo Night.

## Make it yours

- Edit `~/.config/omarchy/themed/superproductivity.css.tpl`, then run
  `omarchy-superproductivity-theme apply`. Omarchy's template syntax
  (`{{ accent }}`, `{{ mix background foreground 10% }}`) is described in its
  manual.
- A theme can ship its own `superproductivity.css`. Omarchy then leaves that
  file alone and it is used as it is.
- If Super Productivity keeps its data somewhere unusual, set
  `SUPERPRODUCTIVITY_DATA_DIR` to that folder.
- `omarchy-superproductivity-theme status` shows what is installed and where
  the colours are written.

## Good to know

- Leave *Dark Mode* on **System**, so the window buttons Super Productivity
  draws in its header match a light or dark Omarchy theme. They are painted by
  Electron, not by the page, and keep their own colours.
- The accent of the Omarchy theme replaces the colour of the open project as
  the app's primary colour. The colours you gave projects and tags still mark
  their labels.
- A `styles.css` of your own is kept as `styles.css.before-omarchy` and put
  back by `uninstall.sh`.
- Omarchy Minimal uses the system's `monospace` font, which is the one
  `omarchy font set` chooses. After changing the font, restart Super
  Productivity.

## Uninstall

```bash
./uninstall.sh
```

Then delete the two themes in Super Productivity's Theme list, with the bin
icon beside each.

## Working on the themes

`themes/omarchy.css` is the source of the mapping, and `src/minimal.css` the
layer Omarchy Minimal adds. `tools/build.sh` joins them into
`themes/omarchy-minimal.css`, since Super Productivity themes cannot import
one another. When a Super Productivity update brings Material components that
still show a grey or white of their own, `tools/material-tokens.js` lists the
tokens to add. Its header says how to run it.

## Related

- [omarchy-superproductivity](https://github.com/PatrickFanella/omarchy-superproductivity):
  a bar widget for the Omarchy shell that shows the current task.

## License

MIT
