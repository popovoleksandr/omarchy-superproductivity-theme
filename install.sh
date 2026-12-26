#!/bin/bash

# Installs the Omarchy look for Super Productivity into your home folder: a
# template for Omarchy to render, a theme-set hook, the command the hook runs,
# and the two theme files to install in Super Productivity. Nothing needs
# root. Run it again to update.

set -euo pipefail

here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
name=omarchy-superproductivity-theme
themed="$HOME/.config/omarchy/themed"
themes="${XDG_DATA_HOME:-$HOME/.local/share}/$name/themes"
state="${XDG_CONFIG_HOME:-$HOME/.config}/$name"

if ! command -v omarchy >/dev/null 2>&1; then
  echo "This needs Omarchy: it relies on Omarchy's theme templates and hooks." >&2
  exit 1
fi

install -Dm644 "$here/themed/superproductivity.css.tpl" "$themed/superproductivity.css.tpl"
install -Dm644 "$here/themes/omarchy.css" "$themes/omarchy.css"
install -Dm644 "$here/themes/omarchy-minimal.css" "$themes/omarchy-minimal.css"
install -Dm755 "$here/bin/$name" "$HOME/.local/bin/$name"
omarchy hook install theme-set "$here/hooks/theme-set.d/50-superproductivity"

# What the first version left behind: a second template, and the chosen look.
old="$themed/superproductivity-minimal.css.tpl"
if [[ -f $old ]] && grep -qF "$name template" "$old"; then
  rm -f -- "$old"
fi
rm -f -- "$state/look"
rmdir -- "$state" 2>/dev/null || true

"$HOME/.local/bin/$name" apply

cat <<EOF

One step is left, in Super Productivity itself:
  Settings > General > Appearance > Install theme
Choose this file, then press the button again for the second one:
  $themes/omarchy.css
  $themes/omarchy-minimal.css
"Omarchy" and "Omarchy Minimal" then stay in the Theme list.
EOF
