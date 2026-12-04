// ASTRA V4 - Step A: panel frame + real hinge + 4-panel accordion wing
// All units mm. Wing extends along +X. Hinge axes run along Y (the 60 mm chord edge).
//
// Usage:
//   openscad -D 'part="assembly"' -D fold=0   astra_v4_stepA.scad   // deployed
//   openscad -D 'part="assembly"' -D fold=180 astra_v4_stepA.scad   // stowed
//   openscad -D 'part="assembly"' -D fold=90  astra_v4_stepA.scad   // half
//   STL export (print parts): part = "panel_root" | "panel_mid" | "panel_tip" | "hinge_test"

part = "assembly";
fold = 0;              // 0 = flat/deployed, 180 = fully stowed
n_panels = 4;
show_panels = true;    // dark solar-cell stand-ins (visual only, not exported)

/* [MEASURE THESE - provisional] */
panel_l = 110;         // along wing span
panel_w = 60;          // chord
panel_t = 3.5;         // PROVISIONAL - measure with calipers

/* [Fit / tolerance - validate with hinge_test print] */
fit_clear  = 0.3;      // pocket clearance per side
move_clear = 0.4;      // hinge bore clearance over pin
knuckle_gap = 0.4;     // Y gap between interleaved knuckles
end_gap = 0.2;         // X gap between neighbouring panels' knuckles

/* [Frame] */
floor_t = 1.2;         // floor under panel
rim = 4;               // rim around pocket
lip = 3;               // floor lip supporting panel edge
corner_r = 2;

/* [Hinge] */
pin_d = 3;             // M3 rod / cut bolt
rk = 4;                // knuckle outer radius
n_k = 5;               // knuckles across chord (odd: 3 tip / 2 root)
stack_gap = 0.8;       // half of gap between stowed panels

$fn = 48;

test = (part == "hinge_test");
T  = floor_t + panel_t + fit_clear;                 // frame thickness
FL = test ? 25 : panel_l + 2*fit_clear + 2*rim;     // frame length (X)
FW = test ? 40 : panel_w + 2*fit_clear + 2*rim;     // frame width (Y)
za = T/2 + stack_gap;                               // hinge axis offset from frame mid-plane
bore_d = pin_d + move_clear;
ax = rk + end_gap;                                  // axis distance from frame end
pitch = FL + 2*ax;                                  // panel-to-panel origin spacing
kn = FW / n_k;

module rrect(l, w, r) { translate([0, -w/2]) offset(r = r) offset(delta = -r) square([l, w]); }

module frame_body() {
  difference() {
    translate([0, 0, -T/2]) linear_extrude(T) rrect(FL, FW, corner_r);
    if (!test) {
      pl = panel_l + 2*fit_clear; pw = panel_w + 2*fit_clear;
      translate([FL/2 - pl/2, -pw/2, -T/2 + floor_t]) cube([pl, pw, T]);              // pocket
      translate([FL/2, 0, 0]) cube([panel_l - 2*lip, panel_w - 2*lip, T + 2], center = true); // window
      translate([FL/2 - 3, -FW/2 - 1, -T/2 + floor_t]) cube([6, rim + 1.01, 2]);        // cable exit
      for (x = [-35, 35], sy = [-1, 1])                                                  // M2 clip screw holes
        translate([FL/2 + x, sy*(pw/2 + rim/2), -T/2 + 1]) cylinder(d = 1.8, h = T);
    }
  }
}

module knuckle(x_ax, z_ax, j, slab_x) {
  y0 = -FW/2 + j*kn + knuckle_gap/2;
  len = kn - knuckle_gap;
  difference() {
    hull() {
      translate([x_ax, y0, z_ax]) rotate([-90, 0, 0]) cylinder(r = rk, h = len);
      translate([slab_x, y0, -T/2]) cube([rim, len, T]);
    }
    translate([x_ax, y0 - 1, z_ax]) rotate([-90, 0, 0]) cylinder(d = bore_d, h = len + 2);
  }
}

module panel_frame(i, n) {
  s = (i % 2 == 0) ? 1 : -1;
  frame_body();
  if (i < n - 1) for (j = [0 : 2 : n_k - 1]) knuckle(FL + ax, s*za, j, FL - rim);   // tip knuckles
  if (i > 0)     for (j = [1 : 2 : n_k - 1]) knuckle(-ax, -s*za, j, 0);             // root knuckles
}

module hinge_pin(i) {
  s = (i % 2 == 0) ? 1 : -1;
  color("silver") translate([FL + ax, -FW/2 - 1, s*za]) rotate([-90, 0, 0]) cylinder(d = pin_d, h = FW + 2);
}

module cell() {
  color("#111") translate([FL/2 - panel_l/2, -panel_w/2, -T/2 + floor_t + 0.01]) cube([panel_l, panel_w, panel_t]);
}

// Recursive chain: each hinge rotates the remaining panels about its own axis.
// Alternating axis side (+z / -z) gives true accordion stacking.
module chain(i, n, a) {
  color("#eeeeee") panel_frame(i, n);
  if (show_panels && !test) cell();
  if (i < n - 1) {
    s = (i % 2 == 0) ? 1 : -1;
    hinge_pin(i);
    translate([FL + ax, 0, s*za]) rotate([0, -s*a, 0]) translate([-(FL + ax), 0, -s*za])
      translate([pitch, 0, 0]) chain(i + 1, n, a);
  }
}

if (part == "assembly")        chain(0, n_panels, fold);
else if (part == "panel_root") panel_frame(0, n_panels);
else if (part == "panel_mid")  panel_frame(1, n_panels);
else if (part == "panel_tip")  panel_frame(n_panels - 1, n_panels);
else if (part == "hinge_test") chain(0, 2, fold);
