#!/usr/bin/env bash
# Export each printable part to STL. Requires openscad on PATH.
set -e
cd "$(dirname "$0")/.."
SRC=CAD/astra_v4_premium.scad
mkdir -p STL
for p in panel_root panel_mid panel_tip hinge_test bus_shell bus_lid tray_a tray_b \
         tracking_head base stow_clip lock_bar bezel; do
  echo "exporting $p"
  openscad -q -D "part=\"$p\"" -D fold=0 -D root_fold=0 -D show_panels=false -o "STL/$p.stl" "$SRC"
done
echo "done. now run: python3 scripts/validate_stl.py"
