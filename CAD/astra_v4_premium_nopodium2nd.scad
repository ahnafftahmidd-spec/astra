// =====================================================================
// ASTRA V4 PREMIUM - no podium, bus sits flat on the table
// SELF-CONTAINED: no include files needed. Units mm. FDM PLA/PETG.
// =====================================================================
//
//  SWITCH 1 (the one you asked for):
//     print_layout = true;   -> shows every part laid out on 220x220 beds
//     print_layout = false;  -> shows the assembled satellite
//
//  SWITCH 2 (assembled view only):
//     stowed = true;   -> panels fold + wings hang down against the bus
//     stowed = false;  -> wings open to full length
//
//  PRINT LAYOUT: plate = 0 shows all 5 beds side by side.
//     plate = 1..5 shows ONE bed -> F6, Export STL, print it.
//     1 = bus shell     2 = lid     3 = tray + lilac ring
//     4 = small parts (camera cradle, 2 horn plates, 2 root brackets,
//                      6 lock plates, bezel, camera plate)
//     5 = the 8 solar-panel carriers (printed standing on edge, use brim)
//  The red frame is the 220x220 bed.
// =====================================================================
print_layout = true;
plate        = 0;
export_part  = ""; // set by scripts/export_stl.sh for one-part exports
stowed       = false;
tilt         = 0;          // wing tilt angle (deg), assembled view
show_electronics = true;   // ghost boards/servos, assembled view only
$fn = 32;

// ---------------- CONFIRMED hardware dimensions ----------------------
PL = 110; PW = 60; PT = 3.5;     // solar panel (PT thickness provisional)
pico = [51, 21];                 // Pico 2 compatible
esp  = [57, 28];                 // ESP32-S3 CAM N16R8
srv  = [40.7, 19.7, 42.9];       // MG996R body: length, width, height
pca  = [62, 25];                 // PCA9685
ina  = [25.6, 20.4];             // INA219 STEMMA QT
// ---------------- UNCONFIRMED - verify, edit here --------------------
spm       = [60, 45];            // Solar Power Manager D (placeholder)
shaft_off = 10.5;                // MG996R shaft distance from body end
ear_len   = 54;                  // MG996R ear overall length
ear_from_out = 12;               // ear plane distance from output end
ear_hole  = 49.5;                // ear screw spacing
pad_inset = 2.5;                 // standoff inset (hole pattern unknown)

// ---------------- bus -------------------------------------------------
BX = 175; BY = 175; BH = 195;    // bus size (front = -Y)
wl = 3.2; lid_t = 6;
bus_r = 14; accent = "#b9a7e8";
pxo = BX/2 - wl - 7; pyo = BY/2 - wl - 7;   // corner screw posts
tray_z = 45;
z_a = BH - 30;                   // wing / servo shaft height
yc_s = -shaft_off + srv[0]/2;    // servo body centre Y (shaft at Y=0)
cam_x = 0; cam_zr = 22.2; cam_z = tray_z + 3 + cam_zr;

// ---------------- panel carrier / hinges -----------------------------
Lo = 120; Wc = 70; T = 7;
kr = 4.5; pinD = 3.3; hx = Lo/2 + 2;
HPL = 26; BL = 30;               // horn-plate and root-bracket lengths
RHx = HPL + 3;                   // root hinge axis (wing frame)
BHx = RHx + 3 + BL + 3;          // bracket -> panel hinge axis

fold_deg = stowed ? 180 : 0;
root_fold = stowed ? 90 : 0;

echo("Deployed span (mm):", 2*(BX/2 + 2 + BHx + 3*2*hx + hx + Lo/2));
echo("Stowed wing lowest point above table (mm, must be > 0):",
     z_a - T/2 - (BHx + hx + Lo/2 - RHx));

module rrc(x, y, r) { hull() for (sx = [-1, 1], sy = [-1, 1]) translate([sx*(x/2 - r), sy*(y/2 - r)]) circle(r = r); }

// =====================================================================
//  SOLAR PANEL CARRIERS + HINGES
// =====================================================================
module knuckle_at(xa, sd, zl, pat) {
  for (k = [0:2]) if ((pat == 0 && k != 1) || (pat == 1 && k == 1))
    difference() {
      hull() {
        translate([xa, -Wc/2 + k*Wc/3 + 0.4, zl]) rotate([-90, 0, 0]) cylinder(r = kr, h = Wc/3 - 0.8);
        translate([xa - sd*3, -Wc/2 + k*Wc/3 + 0.4, 0]) cube([0.01, Wc/3 - 0.8, T]);
      }
      translate([xa, -Wc/2 - 1, zl]) rotate([-90, 0, 0]) cylinder(d = pinD, h = Wc + 2);
    }
}

module panel(t) {          // A: left hinge bottom, right hinge top. B: reverse.
  zl = (t == "A") ? 0 : T;
  zr = (t == "A") ? T : 0;
  difference() {
    union() {
      translate([-Lo/2, -Wc/2, 0]) cube([Lo, Wc, T]);
      knuckle_at(-hx, -1, zl, 1);
      knuckle_at( hx,  1, zr, 0);
    }
    translate([-PL/2 - 0.3, -PW/2 - 0.3, T - PT - 0.4]) cube([PL + 0.6, PW + 0.6, PT + 1]);   // panel pocket
    translate([-(PL - 10)/2, -(PW - 10)/2, -0.01]) cube([PL - 10, PW - 10, 1.5]);               // back relief
    translate([PL/2 - 8, -PW/2 + 6, -1]) cylinder(d = 5, h = T + 2);                            // wire hole
    translate([PL/2 - 8, -PW/2 + 4.5, -0.01]) cube([17, 3, 1.5]);                               // wire groove
    for (sx = [-1, 1], sy = [-1, 1]) {                                                          // lock-plate pilots
      translate([sx*(Lo/2 - 2.3), sy*15, -1]) cylinder(d = 1.8, h = 6);
      translate([sx*(Lo/2 - 2.3), sy*15, T - 5]) cylinder(d = 1.8, h = 6);
    }
  }
}

module horn_plate() {      // bolts to the MG996R horn, hinge to root bracket
  difference() {
    union() {
      translate([0, -Wc/2, 0]) cube([HPL, Wc, T]);
      translate([0, 0, T/2]) rotate([0, 90, 0]) cylinder(d = 30, h = 4);
      knuckle_at(RHx, 1, 0, 0);
    }
    translate([-1, 0, T/2]) rotate([0, 90, 0]) cylinder(d = 6, h = HPL + 2);
    for (a = [0:90:270]) translate([-1, 8*cos(a), T/2 + 8*sin(a)]) rotate([0, 90, 0]) cylinder(d = 2.2, h = 8);   // horn screws (verify)
  }
}

module root_bracket() {    // hinge to horn plate (left) and to panel A (right)
  translate([RHx + 3, -Wc/2, 0]) cube([BL, Wc, T]);
  knuckle_at(RHx, -1, 0, 1);
  knuckle_at(BHx,  1, 0, 0);
}

module lock_plate() {      // 24x6x2 bar, 2x M2 screws
  difference() {
    translate([-12, -3, 0]) cube([24, 6, 2]);
    for (sx = [-1, 1]) translate([sx*9.6, 0, -1]) cylinder(d = 2.4, h = 4);
  }
}

module panel_ghost() { color("midnightblue") translate([-PL/2, -PW/2, T - PT]) cube([PL, PW, PT]); }

module chain(i, n) {
  t  = (i % 2 == 0) ? "A" : "B";
  zr = (t == "A") ? T : 0;
  sg = (t == "A") ? -1 : 1;
  color("gainsboro") panel(t);
  panel_ghost();
  if (i < n - 1)
    translate([hx, 0, zr]) rotate([0, sg*fold_deg, 0]) translate([hx, 0, -zr]) chain(i + 1, n);
}

module wing_plane() {
  color("slategray") horn_plate();
  translate([RHx, 0, 0]) rotate([0, root_fold, 0]) translate([-RHx, 0, 0]) {
    color("dimgray") root_bracket();
    translate([BHx + hx, 0, 0]) chain(0, 4);
  }
}

// =====================================================================
//  BUS
// =====================================================================
module servo_boss() {      // right-side coordinates (mirrored for left)
  xi = BX/2 - wl;
  hull() {
    translate([xi - 46, yc_s - 33, z_a - 16]) cube([46, 66, 32]);
    translate([xi - 0.01, yc_s - 33, z_a - 16 - 46]) cube([0.01, 66, 32 + 46]);   // 45 deg underside, no support
  }
}

module servo_cut() {
  xi = BX/2 - wl;
  translate([xi - ear_from_out, yc_s - srv[0]/2 - 0.3, z_a - srv[1]/2 - 0.3]) cube([ear_from_out + 0.01, srv[0] + 0.6, srv[1] + 0.6]);       // body pocket
  translate([xi - srv[2] - 1, yc_s - ear_len/2 - 0.3, z_a - srv[1]/2 - 0.3]) cube([srv[2] - ear_from_out + 1, ear_len + 0.6, srv[1] + 0.6]); // wide ear zone, open inward
  translate([xi - 5, 0, z_a]) rotate([0, 90, 0]) cylinder(d = 9, h = wl + 10);                                                                // shaft hole
  for (s = [-1, 1]) translate([xi - ear_from_out - 0.01, yc_s + s*ear_hole/2, z_a]) rotate([0, 90, 0]) cylinder(d = 3, h = 14);              // ear screw pilots
}

module bus_shell() {
  difference() {
    union() {
      difference() {
        linear_extrude(BH) rrc(BX, BY, bus_r);
        translate([0, 0, wl]) linear_extrude(BH) rrc(BX - 2*wl, BY - 2*wl, bus_r - wl);
      }
      for (sx = [-1, 1], sy = [-1, 1]) {
        translate([sx*pxo, sy*pyo, wl - 0.01]) cylinder(d = 10, h = tray_z - wl);
        translate([sx*pxo, sy*pyo, BH - 14]) cylinder(d = 10, h = 14);
      }
      for (sx = [-1, 1]) scale([sx, 1, 1]) servo_boss();
    }
    for (sx = [-1, 1]) scale([sx, 1, 1]) servo_cut();
    for (sx = [-1, 1], sy = [-1, 1]) {
      translate([sx*pxo, sy*pyo, tray_z - 12]) cylinder(d = 2.8, h = 13);
      translate([sx*pxo, sy*pyo, BH - 12]) cylinder(d = 2.8, h = 13);
    }
    translate([cam_x, -BY/2 - 1, cam_z]) rotate([-90, 0, 0]) cylinder(d = 12.4, h = wl + 2);   // camera hole
    translate([-12, BY/2 - wl - 1, 25]) cube([24, wl + 2, 10]);                                // rear USB / cable slot
    translate([55, -70, -1]) cube([25, 10, wl + 2]);                                           // floor cable slot
  }
}

module bus_lid() {
  difference() {
    hull() {
      linear_extrude(lid_t - 1.5) rrc(BX, BY, bus_r);
      translate([0, 0, lid_t - 0.01]) linear_extrude(0.01) rrc(BX - 3, BY - 3, bus_r - 1.5);
    }
    for (sx = [-1, 1], sy = [-1, 1]) translate([sx*pxo, sy*pyo, -1]) cylinder(d = 3.4, h = lid_t + 2);
    translate([55, 45, -1]) cylinder(d = 6, h = lid_t + 2);          // future light-sensor window
    translate([0, -48, lid_t - 0.6]) linear_extrude(1) text("ASTRA", size = 5, halign = "center", spacing = 1.25);
  }
}

module accent_ring() {     // lilac band that slides over the shell top
  linear_extrude(6) difference() { rrc(BX + 3, BY + 3, bus_r + 1.5); rrc(BX + 0.3, BY + 0.3, bus_r + 0.15); }
}

module instrument_plate() {  // thin plate around the camera, local Z = thickness
  linear_extrude(1.2) difference() {
    hull() for (dx = [-13, 13], dy = [-6, 6]) translate([dx, dy]) circle(r = 5);
    circle(d = 12.4);
  }
}

module bezel_part() {
  difference() {
    union() { cylinder(d = 22, h = 1.5); translate([0, 0, 1.5]) cylinder(d1 = 22, d2 = 18, h = 1.5); }
    translate([0, 0, -1]) cylinder(d = 12.4, h = 6);
  }
}

// ---------------- electronics tray + camera cradle --------------------
boards = [   // name, cx, cy, L, W
  ["pico", -45, -35, pico[0], pico[1]],
  ["pca" , -40,  -5, pca[0],  pca[1]],
  ["ina1", -55,  25, ina[0],  ina[1]],
  ["ina2", -20,  25, ina[0],  ina[1]],
  ["spm" ,  40, -20, spm[0],  spm[1]]
];

module tray() {
  difference() {
    union() {
      translate([-80, -80, 0]) cube([160, 160, 3]);
      for (b = boards) for (sx = [-1, 1], sy = [-1, 1])
        translate([b[1] + sx*(b[3]/2 - pad_inset), b[2] + sy*(b[4]/2 - pad_inset), 3 - 0.01]) cylinder(d = 5, h = 5);
    }
    for (b = boards) for (sx = [-1, 1], sy = [-1, 1])
      translate([b[1] + sx*(b[3]/2 - pad_inset), b[2] + sy*(b[4]/2 - pad_inset), 3]) cylinder(d = 2.2, h = 6);
    for (sx = [-1, 1], sy = [-1, 1]) translate([sx*pxo, sy*pyo, -1]) cylinder(d = 3.4, h = 5);
    for (sx = [-1, 1]) translate([sx*26, -BY/2 + wl + 16 + 12, -1]) cylinder(d = 2.2, h = 5);   // cradle screws
    translate([15, 20, -1]) cube([30, 25, 5]);
    translate([-30, 38, -1]) cube([20, 25, 5]);
  }
}

module cam_cradle() {      // camera faces local +Y; board drops in from the top
  difference() {
    union() {
      translate([-31.5, -2, 0]) cube([63, 10.5, 40]);
      translate([-31.5, -18, 0]) cube([63, 26.5, 3]);
    }
    translate([-esp[0]/2 - 0.3, 0.6, cam_zr - esp[1]/2 - 0.3]) cube([esp[0] + 0.6, 5.9, 40]);
    translate([-25, 5, cam_zr - 12]) cube([50, 5, 24]);
    for (sx = [-1, 1]) translate([sx*26, -12, -1]) cylinder(d = 2.6, h = 5);
  }
}

// ---------------- ghosts (assembled view only) ------------------------
module ghosts() {
  color("green") for (b = boards) translate([b[1] - b[3]/2, b[2] - b[4]/2, tray_z + 8]) cube([b[3], b[4], 2]);
  color("green") translate([-esp[0]/2, -BY/2 + wl + 16 - 6, cam_z - esp[1]/2]) cube([esp[0], 1.6, esp[1]]);
  color("black") for (sx = [-1, 1]) scale([sx, 1, 1])
    translate([BX/2 - wl - srv[2], yc_s - srv[0]/2, z_a - srv[1]/2]) cube([srv[2], srv[0], srv[1]]);
}

// =====================================================================
//  ASSEMBLED VIEW
// =====================================================================
module assembled() {
  color("#f4f4f2") bus_shell();
  color("#e2e2e0") translate([0, 0, BH]) bus_lid();
  color(accent) translate([0, 0, BH - 16]) accent_ring();
  color("#2b2d33") translate([cam_x, -BY/2, cam_z]) rotate([90, 0, 0]) instrument_plate();
  color("#c9cbd1") translate([cam_x, -BY/2 - 1.2, cam_z]) rotate([90, 0, 0]) bezel_part();
  color("#999") translate([0, 0, tray_z]) tray();
  color("steelblue") translate([0, -BY/2 + wl + 16, tray_z + 3]) rotate([0, 0, 180]) cam_cradle();
  if (show_electronics) ghosts();
  for (sx = [-1, 1]) scale([sx, 1, 1])
    translate([BX/2 + 2, 0, z_a]) rotate([tilt, 0, 0]) translate([0, 0, -T/2]) wing_plane();
}

// =====================================================================
//  PRINT LAYOUT (5 beds)
// =====================================================================
module stand() { translate([0, 0, 35]) rotate([90, 0, 0]) children(); }   // knuckles become vertical = no supports

module bed() {
  color("red", 0.35) translate([0, 0, -0.2]) linear_extrude(0.2)
    difference() { square(220, center = true); square(218, center = true); }
}

module small_parts() {
  translate([-70, 70, 0]) cam_cradle();
  for (i = [0:1]) translate([-95, -60 + i*40, 0]) stand() horn_plate();
  for (i = [0:1]) translate([-70, -60 + i*30, 0]) stand() root_bracket();
  for (i = [0:5]) translate([45, -90 + i*12, 0]) lock_plate();
  translate([60, 40, 0]) bezel_part();
  translate([60, 75, 0]) instrument_plate();
}

module panels_plate() {
  for (i = [0:7]) translate([0, -88 + i*24, 0]) stand() panel(i < 4 ? "A" : "B");
}

module plate_content(p) {
  if (p == 1) bus_shell();
  else if (p == 2) bus_lid();
  else if (p == 3) { tray(); accent_ring(); }
  else if (p == 4) small_parts();
  else if (p == 5) panels_plate();
}

module print_view() {
  if (plate == 0) for (p = [1:5]) translate([(p - 1)*250, 0, 0]) { bed(); plate_content(p); }
  else { bed(); plate_content(plate); }
}

// ---------------- the switch / individual-part export ----------------
if (export_part != "") {
  if      (export_part == "bus_shell") bus_shell();
  else if (export_part == "bus_lid") bus_lid();
  else if (export_part == "accent_ring") accent_ring();
  else if (export_part == "tray") tray();
  else if (export_part == "cam_cradle") cam_cradle();
  else if (export_part == "horn_plate_01" || export_part == "horn_plate_02") stand() horn_plate();
  else if (export_part == "root_bracket_01" || export_part == "root_bracket_02") stand() root_bracket();
  else if (export_part == "lock_plate_01" || export_part == "lock_plate_02" ||
           export_part == "lock_plate_03" || export_part == "lock_plate_04" ||
           export_part == "lock_plate_05" || export_part == "lock_plate_06") lock_plate();
  else if (export_part == "bezel") bezel_part();
  else if (export_part == "instrument_plate") instrument_plate();
  else if (export_part == "panel_A_01" || export_part == "panel_A_02" ||
           export_part == "panel_A_03" || export_part == "panel_A_04") stand() panel("A");
  else if (export_part == "panel_B_01" || export_part == "panel_B_02" ||
           export_part == "panel_B_03" || export_part == "panel_B_04") stand() panel("B");
  else assert(false, str("Unknown export_part: ", export_part));
} else if (print_layout) print_view();
else assembled();