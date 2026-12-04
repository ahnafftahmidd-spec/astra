#!/usr/bin/env bash
# Export the preferred no-podium assembly and individual printable parts.
# Requires OpenSCAD on PATH.
set -euo pipefail
cd "$(dirname "$0")/.."

mkdir -p STL

echo "Exporting final no-podium assembly"
openscad -q -o "STL/astra_v4_premium_nopodium_FINAL.stl" "CAD/astra_v4_premium_nopodium.scad"

SRC="CAD/astra_v4_premium.scad"
for part in panel_root panel_mid panel_tip hinge_test bus_shell bus_lid tray_a tray_b \
            tracking_head base stow_clip lock_bar bezel; do
  echo "Exporting ${part}"
  openscad -q -D "part=\"${part}\"" -D fold=0 -D root_fold=0 \
    -D show_panels=false -o "STL/${part}.stl" "$SRC"
done

echo "All requested STL exports completed."
