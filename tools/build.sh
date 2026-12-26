#!/bin/bash

# Builds themes/omarchy-minimal.css: the Omarchy theme with the minimal layer
# after it. Super Productivity themes cannot import one another, so the
# minimal theme carries its own copy. Run this after changing
# themes/omarchy.css or src/minimal.css.

set -euo pipefail

here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
{
  cat "$here/themes/omarchy.css"
  printf '\n'
  cat "$here/src/minimal.css"
} >"$here/themes/omarchy-minimal.css"
echo "Built themes/omarchy-minimal.css"
