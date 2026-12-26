#!/bin/bash

# Removes everything install.sh put in your home folder. The two themes stay
# in Super Productivity's Theme list until you delete them there, with the bin
# icon beside each. Without the colours from Omarchy they show Tokyo Night.

set -u

name=omarchy-superproductivity-theme
command="$HOME/.local/bin/$name"
data="${XDG_DATA_HOME:-$HOME/.local/share}/$name"
state="${XDG_CONFIG_HOME:-$HOME/.config}/$name"

[[ -x $command ]] && "$command" remove

rm -f -- \
  "$HOME/.config/omarchy/hooks/theme-set.d/50-superproductivity" \
  "$HOME/.config/omarchy/themed/superproductivity.css.tpl" \
  "$HOME/.config/omarchy/themed/superproductivity-minimal.css.tpl" \
  "$data/themes/omarchy.css" \
  "$data/themes/omarchy-minimal.css" \
  "$state/look" \
  "$command"
rmdir -- "$data/themes" "$data" "$state" 2>/dev/null

echo "Removed. In Super Productivity, choose another theme and delete Omarchy and Omarchy Minimal from the Theme list."
