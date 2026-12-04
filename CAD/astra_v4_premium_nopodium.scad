// ASTRA V4 PREMIUM - no podium, bus sits flat on the table
// Keep next to astra_v4_stepA.scad and astra_v4_full.scad. UNTESTED in OpenSCAD by the author.
include <astra_v4_full.scad>

// =====================================================================
//  STOW SWITCH  -  change ONE word on the next line:
//     stowed = true;    -> wings fold up and hang against the bus
//     stowed = false;   -> wings open to their full length
//  Then press F5 to re-render.
// =====================================================================
stowed = true;

fold      = stowed ? 180 : 0;    // panels stack (180) or lie flat (0)
root_fold = stowed ? 90  : 0;    // wing hangs down (90) or sticks out (0)
show_stow = stowed;              // stow clips only appear when stowed

// --- proportions / colour ---
bus_r    = 14;
corner_r = 5;
accent   = "#b9a7e8";

module bus_lid() difference() {
  hull() {
    translate([0, 0, BZ]) linear_extrude(lid_t - 1.5) rrc(BX, BY, bus_r);
    translate([0, 0, BZ + lid_t - 0.01]) linear_extrude(0.01) rrc(BX - 3, BY - 3, bus_r - 1.5);
  }
  for (sx = [-1, 1], sy = [-1, 1]) translate([sx*pxo, sy*pyo, BZ - 1]) cylinder(d = 3.4, h = lid_t + 2);
  translate([55, 45, BZ - 1]) cylinder(d = 6, h = lid_t + 2);
  translate([0, -48, BZ + lid_t - 0.6]) linear_extrude(1) text("ASTRA", size = 5, halign = "center", spacing = 1.25);
}

module bezel() translate([cam_x, -BY/2 - 3, cam_z]) rotate([-90, 0, 0]) difference() {
  union() { cylinder(d1 = 18, d2 = 22, h = 1.5); translate([0, 0, 1.5]) cylinder(d = 22, h = 1.5); }
  translate([0, 0, -1]) cylinder(d = 12.4, h = 6);
}

module accent_band() color(accent) translate([0, 0, BZ - 14]) linear_extrude(1.2) difference() {
  rrc(BX + 1.2, BY + 1.2, bus_r + 0.6); rrc(BX - 1, BY - 1, bus_r);
}
module instrument_plate() color("#2b2d33") difference() {
  hull() for (dx = [-13, 13], dz = [-6, 6])
    translate([cam_x + dx, -BY/2 - 0.6, cam_z + dz]) rotate([-90, 0, 0]) cylinder(r = 5, h = 0.6);
  translate([cam_x, -BY/2 - 2, cam_z]) rotate([-90, 0, 0]) cylinder(d = 12, h = 4);
}
module status_light() color(accent) translate([cam_x + 24, -BY/2 - 0.6, cam_z]) rotate([-90, 0, 0]) cylinder(d = 3, h = 0.7);

module bus_full() {
  color("#f4f4f2") bus_shell();
  color("#e2e2e0") bus_lid();
  color("#c9cbd1") bezel();
  accent_band(); instrument_plate(); status_light();
  color("#999") translate([0, 0, trayA_z]) tray(0);
  color("#999") translate([0, 0, trayB_z]) tray(1);
  if (show_electronics) { electronics(0); electronics(1); }
  for (sx = [-1, 1]) {
    color("silver") translate([sx*x_a, -FW/2 - 1, z_a]) rotate([-90, 0, 0]) cylinder(d = pin_d, h = FW + 2);
    if (sx > 0) wing_R(); else mirror([1, 0, 0]) wing_R();
    if (show_stow) color("#bbb") translate([sx*BX/2, 0, 0]) mirror([sx < 0 ? 1 : 0, 0, 0]) stow_clip();
  }
}

// --- final assembly: bus only. Anything below z=0 (old pivot ears) is trimmed off. ---
module full() {
  intersection() {
    bus_full();
    translate([-1000, -1000, 0]) cube([2000, 2000, 1000]);
  }
}
