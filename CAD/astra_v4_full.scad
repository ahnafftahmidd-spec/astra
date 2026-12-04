// ASTRA V4 - FULL ASSEMBLY (Step B+C). Keep next to astra_v4_stepA.scad.
// UNTESTED in OpenSCAD by the author. Items marked ASSUMED must be checked against your real boards.
//
// Preview states (Customizer or -D):
//   deployed : root_fold=0   fold=0
//   half     : root_fold=45  fold=90
//   stowed   : root_fold=90  fold=180  show_stow=true
//   tracking : azim=-90..90, elev=-25..25
// Print parts: part = bus_shell | bus_lid | tray_a | tray_b | tracking_head | base | stow_clip | lock_bar | bezel
//   plus from Step A: panel_root / panel_mid / panel_tip / hinge_test (set part in THIS file)
include <astra_v4_stepA.scad>
part = "full";

azim = 0; elev = 0; root_fold = 0;
show_electronics = true; show_stow = false; show_lock = false;

/* [Bus] */
BX = 150; BY = 130; BZ = 130;      // outer; BZ set by 4-panel stack length (~123 mm)
wall = 2.5; bus_r = 6; lid_t = 3; tray_t = 3;
trayA_z = 30; trayB_z = 80;
/* [Tracking head] ASSUMED MG996R envelope 40.7 x 19.7 x 42.9, shaft 10 mm from one end */
base_w = 170; base_h = 46; tt = 5; tz = base_h + tt;
pivot_off = 30; pivot_z = tz + 34;
sv_l = 40.7; sv_t = 19.7; sv_h = 42.9; sv_c = 0.5;

// wing root hinge placement (bus frame)
z_w = BZ - 3.5;  z_a = z_w - za;  x_a = BX/2 + rk + 1.5;  x_w = x_a + ax;
stack_t = (n_panels - 1) * 2 * za + T;
pxo = BX/2 - wall - 4;  pyo = BY/2 - wall - 4;           // corner post centres
pillars = [[-28,52],[-28,8],[0,-14],[66,-14],[62,56]];
cam_x = -22; cam_z = trayA_z + tray_t + 4 + 8;            // camera axis
// [w(x), d(y), h(z), cx, cy, tray 0/1]  ASSUMED sizes except Pico
elec = [[28,55,12,-22,-32,0],[21,51,4,-58,25,0],[62,25,10,35,-35,0],
        [70,45,12,30,30,1],[25,22,5,32,-7,1],[25,22,5,58,-7,1]];

module rrc(l, w, r) { offset(r = r) offset(delta = -r) square([l, w], center = true); }

// ---------- BUS ----------
module bus_shell() {
  union() {
    difference() {
      union() {
        difference() {
          linear_extrude(BZ) rrc(BX, BY, bus_r);
          translate([0, 0, wall]) linear_extrude(BZ) rrc(BX - 2*wall, BY - 2*wall, bus_r - wall/2);
        }
        for (sx = [-1, 1], sy = [-1, 1]) translate([sx*pxo, sy*pyo, 0]) {
          cylinder(d = 8, h = BZ);
          for (zl = [trayA_z - 2]) translate([-6, -6, zl]) cube([12, 12, 2]);   // tray A ledge
        }
      }
      for (sx = [-1, 1], sy = [-1, 1]) translate([sx*pxo, sy*pyo, BZ - 12]) cylinder(d = 2.5, h = 13); // lid M3 pilots
      translate([cam_x, -BY/2 - 1, cam_z]) rotate([-90, 0, 0]) cylinder(d = 12, h = wall + 2);      // camera
      translate([-58, BY/2 - wall - 1, trayA_z + tray_t + 6]) cube([12, wall + 2, 7], center = false); // Pico USB (verify)
      for (k = [-3 : 3]) translate([k*14 + 20, BY/2 - wall - 1, 60]) cube([3, wall + 2, 26]);         // vents
    }
    for (sx = [-1, 1]) {                                          // elevation ears (under floor)
      difference() {
        translate([sx*54.5 - 3.5, -22, -pivot_off]) cube([7, 44, pivot_off + 2]);
        translate([sx*54.5 - 5, 0, -pivot_off]) rotate([0, 90, 0]) cylinder(d = 3.4, h = 10);
      }
      translate([sx*(BX/2 - 1), 0, 7]) rotate([0, sx*90, 0]) difference() {      // stow-clip wall boss
        cylinder(d = 8, h = 5); translate([0, 0, 1]) cylinder(d = 2.5, h = 5);
      }
      if (sx > 0) root_knuckles(); else mirror([1, 0, 0]) root_knuckles();
    }
  }
}
module root_knuckles() translate([x_w, 0, z_w]) for (j = [0 : 2 : n_k - 1]) knuckle(-ax, -za, j, -2*ax - rim);

module bus_lid() difference() {
  translate([0, 0, BZ]) linear_extrude(lid_t) rrc(BX, BY, bus_r);
  for (sx = [-1, 1], sy = [-1, 1]) translate([sx*pxo, sy*pyo, BZ - 1]) cylinder(d = 3.4, h = lid_t + 2);
  translate([55, 45, BZ - 1]) cylinder(d = 6, h = lid_t + 2);                  // BH1750 window
  translate([0, -50, BZ + lid_t - 0.6]) linear_extrude(1) text("ASTRA", size = 6, halign = "center");
}

module tray(b) difference() {
  union() {
    linear_extrude(tray_t) rrc(BX - 2*wall - 1.6, BY - 2*wall - 1.6, 3);
    if (b == 0) for (p = pillars) translate([p[0], p[1], tray_t]) cylinder(d = 8, h = trayB_z - trayA_z - tray_t);
  }
  for (sx = [-1, 1], sy = [-1, 1]) translate([sx*pxo, sy*pyo, -1]) cylinder(d = 9, h = tray_t + 2);
  if (b == 0) for (p = pillars) translate([p[0], p[1], tray_t + 4]) cylinder(d = 2.5, h = 60);
  if (b == 1) for (p = pillars) translate([p[0], p[1], -1]) cylinder(d = 3.4, h = tray_t + 2);
  for (y = [-30, 30]) translate([-10, y, -1]) cube([20, 6, tray_t + 2]);          // cable slots
}

module bezel() translate([cam_x, -BY/2 - 3, cam_z]) rotate([-90, 0, 0])
  difference() { cylinder(d = 20, h = 3); translate([0, 0, -1]) cylinder(d = 12.4, h = 5); }

module stow_clip() {                       // U-clip, opening up; screws into wall boss (M3 self-tap)
  cw = stack_t + 0.4; gap = x_a + za - T/2 - BX/2;
  difference() {
    translate([0, -10, -3]) cube([gap + cw + 3 - 0.2, 20, 15]);
    translate([gap - 0.2, -11, 0]) cube([cw, 22, 16]);
    translate([-1, 0, 7]) rotate([0, 90, 0]) cylinder(d = 3.4, h = gap);
  }
}
module lock_bar() difference() {            // removable M2 lock strap across a hinge (bolts to frame rims)
  cube([2*12 + 2*ax, 4, 2]);
  for (x = [6, 2*12 + 2*ax - 6]) translate([x, 2, -1]) cylinder(d = 2.4, h = 4);
}

module electronics(b) for (e = elec) if (e[5] == b)
  color("#2a6", 0.5) translate([e[3] - e[0]/2, e[4] - e[1]/2, (b == 0 ? trayA_z : trayB_z) + tray_t + 4]) cube([e[0], e[1], e[2]]);

module wing_R() translate([x_a, 0, z_a]) rotate([0, root_fold, 0]) translate([ax, 0, za]) chain(0, n_panels, fold);

module bus_full() {
  color("#f2f2f2") bus_shell();
  color("#d8d8d8") bus_lid();
  color("#c8c8cc") bezel();
  color("#999") translate([0, 0, trayA_z]) tray(0);
  color("#999") translate([0, 0, trayB_z]) tray(1);
  if (show_electronics) { electronics(0); electronics(1); }
  for (sx = [-1, 1]) {
    color("silver") translate([sx*x_a, -FW/2 - 1, z_a]) rotate([-90, 0, 0]) cylinder(d = pin_d, h = FW + 2);
    if (sx > 0) wing_R(); else mirror([1, 0, 0]) wing_R();
    if (show_stow) color("#bbb") translate([sx*BX/2, 0, 0]) mirror([sx < 0 ? 1 : 0, 0, 0]) stow_clip();
  }
}

// ---------- TRACKING HEAD (world frame, z=0 is table) ----------
module base() difference() {
  linear_extrude(base_h) rrc(base_w, base_w, 10);
  translate([10.35 - sv_l/2 - sv_c, -sv_t/2 - sv_c, 3]) cube([sv_l + 2*sv_c, sv_t + 2*sv_c, base_h]);  // azimuth servo (ASSUMED)
  translate([-20, base_w/2 - 10, 3]) cube([40, 12, 12]);                                                // cable exit
}
module tracking_head() {
  translate([0, 0, base_h]) cylinder(d = 130, h = tt);                           // turntable (horn on shaft axis)
  difference() {                                                                  // left post
    translate([-47.5, -22, tz]) cube([7.5, 44, pivot_z + 12 - tz]);
    translate([-50, 0, pivot_z]) rotate([0, 90, 0]) cylinder(d = 3.4, h = 12);
  }
  difference() {                                                                  // right post + elevation servo cradle
    translate([-6, -15, tz]) cube([53.5, 50, pivot_z + 13 - tz]);
    translate([40 - sv_h - sv_c, -10.3, pivot_z - sv_t/2 - sv_c]) cube([sv_h + 2*sv_c, sv_l + 0.6, 40]);
    translate([39, 0, pivot_z]) rotate([0, 90, 0]) cylinder(d = 8, h = 10);
  }
}

module full() {
  color("#eee") base();
  rotate([0, 0, azim]) {
    color("#ddd") tracking_head();
    translate([0, 0, pivot_z]) rotate([elev, 0, 0]) translate([0, 0, pivot_off]) bus_full();
  }
}

if (part == "full") full();
else if (part == "bus_shell") bus_shell();
else if (part == "bus_lid") bus_lid();
else if (part == "tray_a") tray(0);
else if (part == "tray_b") tray(1);
else if (part == "tracking_head") tracking_head();
else if (part == "base") base();
else if (part == "stow_clip") stow_clip();
else if (part == "lock_bar") lock_bar();
else if (part == "bezel") bezel();
