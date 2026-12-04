// ASTRA V4 PREMIUM - minimal / aerospace-instrument look.
// Layers a refined skin over astra_v4_full.scad (keep all three .scad files together).
// UNTESTED in OpenSCAD by the author. Same states/parts/options as astra_v4_full.scad.
include <astra_v4_full.scad>

// --- softer, more architectural proportions (later assignments override earlier ones) ---
bus_r    = 14;      // large vertical-edge radius on the bus
corner_r = 5;       // rounder panel frames
accent   = "#b9a7e8";   // restrained lavender detail colour

// --- chamfered lid: crisp top edge, flush with bus sides ---
module bus_lid() difference() {
  hull() {
    translate([0, 0, BZ]) linear_extrude(lid_t - 1.5) rrc(BX, BY, bus_r);
    translate([0, 0, BZ + lid_t - 0.01]) linear_extrude(0.01) rrc(BX - 3, BY - 3, bus_r - 1.5);
  }
  for (sx = [-1, 1], sy = [-1, 1]) translate([sx*pxo, sy*pyo, BZ - 1]) cylinder(d = 3.4, h = lid_t + 2);
  translate([55, 45, BZ - 1]) cylinder(d = 6, h = lid_t + 2);                       // BH1750 window
  translate([0, -48, BZ + lid_t - 0.6]) linear_extrude(1) text("ASTRA", size = 5, halign = "center", spacing = 1.25);
}

// --- chamfered camera bezel ---
module bezel() translate([cam_x, -BY/2 - 3, cam_z]) rotate([-90, 0, 0]) difference() {
  union() { cylinder(d1 = 18, d2 = 22, h = 1.5); translate([0, 0, 1.5]) cylinder(d = 22, h = 1.5); }
  translate([0, 0, -1]) cylinder(d = 12.4, h = 6);
}

// --- round pedestal base with a thin accent ring ---
module base() difference() {
  union() {
    cylinder(d = base_w + 10, h = base_h - 4);
    translate([0, 0, base_h - 4]) cylinder(d1 = base_w + 10, d2 = base_w - 6, h = 4);   // chamfered top edge
  }
  translate([10.35 - sv_l/2 - sv_c, -sv_t/2 - sv_c, 3]) cube([sv_l + 2*sv_c, sv_t + 2*sv_c, base_h]);
  translate([-20, base_w/2 - 6, 3]) cube([40, 14, 12]);
  translate([0, 0, base_h - 1.2]) difference() {                                       // recessed ring groove
    cylinder(d = base_w - 14, h = 2); translate([0, 0, -1]) cylinder(d = base_w - 17, h = 4);
  }
}

// --- cosmetic inlays (separate pieces; print or paint) ---
module accent_band() color(accent) translate([0, 0, BZ - 14]) linear_extrude(1.2) difference() {
  rrc(BX + 1.2, BY + 1.2, bus_r + 0.6); rrc(BX - 1, BY - 1, bus_r);
}
module instrument_plate() color("#2b2d33") difference() {
  hull() for (dx = [-13, 13], dz = [-6, 6])
    translate([cam_x + dx, -BY/2 - 0.6, cam_z + dz]) rotate([-90, 0, 0]) cylinder(r = 5, h = 0.6);
  translate([cam_x, -BY/2 - 2, cam_z]) rotate([-90, 0, 0]) cylinder(d = 12, h = 4);
}
module status_light() color(accent) translate([cam_x + 24, -BY/2 - 0.6, cam_z]) rotate([-90, 0, 0]) cylinder(d = 3, h = 0.7);

// --- full assembly with the premium extras ---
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

module full() {
  color("#f4f4f2") base();
  color(accent) translate([0, 0, base_h - 1.0]) difference() {
    cylinder(d = base_w - 14.5, h = 0.8); translate([0, 0, -1]) cylinder(d = base_w - 16.5, h = 3);
  }
  rotate([0, 0, azim]) {
    color("#dcdcda") tracking_head();
    translate([0, 0, pivot_z]) rotate([elev, 0, 0]) translate([0, 0, pivot_off]) bus_full();
  }
}
