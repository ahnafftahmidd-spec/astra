#!/usr/bin/env bash
# Export the no-podium assembly and every separately modeled component.
# Requires OpenSCAD on PATH.
set -euo pipefail
cd "$(dirname "$0")/.."

mkdir -p STL
SRC="CAD/astra_v4_premium_nopodium2nd.scad"

echo "Exporting final ASTRA assembly"
openscad -q -D "print_layout=false" -D "show_electronics=false" \
  -o "STL/astra_v4_premium_nopodium_FINAL.stl" "$SRC"

PARTS=(
  bus_shell bus_lid accent_ring tray cam_cradle
  horn_plate_01 horn_plate_02
  root_bracket_01 root_bracket_02
  lock_plate_01 lock_plate_02 lock_plate_03 lock_plate_04 lock_plate_05 lock_plate_06
  bezel instrument_plate
  panel_A_01 panel_A_02 panel_A_03 panel_A_04
  panel_B_01 panel_B_02 panel_B_03 panel_B_04
)

for part in "${PARTS[@]}"; do
  echo "Exporting ${part}"
  openscad -q -D "export_part=\"${part}\"" -D "print_layout=false" \
    -o "STL/${part}.stl" "$SRC"
done

echo "All 25 individual component STL exports completed."
