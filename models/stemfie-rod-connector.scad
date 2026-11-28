// =============================================================================
// Stemfie Threaded Rod Connectors / Spojky na závitové tyče pro Stemfie
// =============================================================================
// Parametrický model spojek v rastru Stemfie (BU = 12.5 mm) pro vyztužení
// konstrukcí (racky, poličky, boxy, PC case) pomocí závitových tyčí M4/M5/M6.
//
// Vlastnosti:
// - Vodorovné osy (X, Y) leží v jedné rovině (horní plocha lícující pro desky/patra)
// - Svislá osa (Z) je průchozí středem uzlu pro stavbu více pater nad sebou
// - Každé vodorovné rameno má vlastní kapsu na šestihrannou matici (shora)
// - Volitelný středicí osazovací čep (Ø 6.8 mm) do otvoru nosníku
// - Generátor středicích vložek (BUSHING) do Ø 7 mm otvorů nosníků
// =============================================================================

/* [Typ spojky] */

// Typ spojky nebo dílu
connector_type = "3D_CORNER"; // [3D_CORNER: 3D roh (X+ Y+ průchozí Z), 3D_T_FLOOR: 3D T-spojka pro patra (X+ Y+ průchozí Z), 3D_5WAY: 5-cestná hrana (X+ X- Y+ průchozí Z), 3D_6WAY: 6-cestný kříž (X+ X- Y+ Y- průchozí Z), L_FLAT: Plochá rohová (L), T_FLAT: Plochá (T), X_FLAT: Plochá křížová (X), I_STRAIGHT: Rovná spojka (I), BUSHING: Středicí vložka do nosníku, CUSTOM: Vlastní kombinace ramen]

// Délka ramen od středu uzlu v násobcích BU (1 = 12.5 mm, standardní rastr)
arm_length_bu = 1; // [1:1:4]

/* [Závitová tyč a matice] */

// Velikost závitové tyče
rod_size = "M5"; // [M4: M4 (tyč 4 mm / matice 7 mm), M5: M5 (tyč 5 mm / matice 8 mm - doporučeno), M6: M6 (tyč 6 mm / matice 10 mm)]

// Vůle otvoru pro závitovou tyč (mm, přičítá se k nominálnímu průměru)
rod_clearance = 0.4; // [0.1:0.05:1.0]

// Vůle šestihranu matice přes plochy (mm, přičítá se k rozměru klíče)
nut_af_clearance = 0.3; // [0.1:0.05:0.8]

// Vůle tloušťky matice (mm)
nut_h_clearance = 0.6; // [0.2:0.1:1.5]

/* [Detaily ramen a Z osy] */

// Středicí osazení na konci ramene (zapadne do Ø 7 mm otvoru nosníku a vystředí ho)
arm_centering_boss = true;

// Délka středicího osazení (mm)
boss_length = 2.0; // [1.0:0.5:5.0]

// Vůle průměru středicího osazení proti Ø 7.0 mm otvoru (mm)
boss_clearance = 0.2; // [0.05:0.05:0.5]

// Průchozí otvor ve svislé ose Z (pro průběžnou svislou tyč)
z_through_hole = true;

// Vyhloubit na horní straně středu kapsu pro Z matici (užitečné pro horní/spodní roh, aby matice lícovala)
z_nut_recess = false;

/* [Středicí vložka (BUSHING)] */

// Délka středicí vložky do nosníku v násobcích BU (1 = 12.5 mm)
bushing_length_bu = 1; // [0.5:0.5:4]

// Vnější průměr vložky do Ø 7.0 mm otvoru nosníku (mm)
bushing_od = 6.8; // [6.4:0.05:7.1]

/* [Vlastní ramena (pouze pro CUSTOM)] */

custom_arm_px = true;
custom_arm_nx = false;
custom_arm_py = true;
custom_arm_ny = false;

/* [Kvalita a kontrola] */

// Řez modelem v rovině Z pro kontrolu vnitřních kapes
cutaway_view = false;

preview_fn = 24;
render_fn = 64;
$fn = $preview ? preview_fn : render_fn;

// =============================================================================
// Stemfie konstanty a odvozené rozměry
// =============================================================================
BU = 12.5;
HoleRadius = 3.5;
epsilon = 0.01;

// Rozměry dle zvolené závitové tyče (DIN 934)
rod_nom_d = (rod_size == "M4") ? 4.0 : (rod_size == "M5") ? 5.0 : 6.0;
nut_nom_af = (rod_size == "M4") ? 7.0 : (rod_size == "M5") ? 8.0 : 10.0;
nut_nom_h  = (rod_size == "M4") ? 3.2 : (rod_size == "M5") ? 4.4 : 5.0;

rod_hole_d = rod_nom_d + rod_clearance;
nut_af = nut_nom_af + nut_af_clearance;
nut_h  = nut_nom_h + nut_h_clearance;
nut_peak_d = nut_af / sqrt(3) * 2;
boss_d = 2 * HoleRadius - boss_clearance;

assert(nut_af < BU - 1.2, "Matice je prilis siroka pro 12.5mm profil Stemfie!");
assert(nut_peak_d < BU + 0.5, "Spicka sestihranu matice presahuje vysku profilu!");

// Aktivní ramena podle zvoleného typu
has_px = (connector_type == "3D_CORNER" || connector_type == "3D_T_FLOOR" ||
          connector_type == "3D_5WAY"   || connector_type == "3D_6WAY"    ||
          connector_type == "L_FLAT"    || connector_type == "T_FLAT"     ||
          connector_type == "X_FLAT"    || connector_type == "I_STRAIGHT" ||
          (connector_type == "CUSTOM" && custom_arm_px));

has_nx = (connector_type == "3D_5WAY"   || connector_type == "3D_6WAY"    ||
          connector_type == "T_FLAT"    || connector_type == "X_FLAT"     ||
          connector_type == "I_STRAIGHT"||
          (connector_type == "CUSTOM" && custom_arm_nx));

has_py = (connector_type == "3D_CORNER" || connector_type == "3D_T_FLOOR" ||
          connector_type == "3D_5WAY"   || connector_type == "3D_6WAY"    ||
          connector_type == "L_FLAT"    || connector_type == "T_FLAT"     ||
          connector_type == "X_FLAT"    ||
          (connector_type == "CUSTOM" && custom_arm_py));

has_ny = (connector_type == "3D_6WAY"   || connector_type == "X_FLAT"     ||
          (connector_type == "CUSTOM" && custom_arm_ny));

has_z  = (connector_type == "3D_CORNER" || connector_type == "3D_T_FLOOR" ||
          connector_type == "3D_5WAY"   || connector_type == "3D_6WAY"    ||
          (connector_type == "CUSTOM" && z_through_hole));

// =============================================================================
// Pomocné moduly
// =============================================================================

// Svislý šestihran pro matici (osa Z), plochy rovnoběžné s osou X
module hex_prism_z(af, h) {
  cylinder(d = af / sqrt(3) * 2, h = h, $fn = 6);
}

// Vodorovná kapsa na matici v rameni podél +X (otevřená shora pro snadný tisk bez podpor)
// Střed kapsy leží na [arm_center_x, 0, BU/2]
module nut_pocket_x(arm_center_x) {
  // Šestihran otočený osou podél X, plochy kolmé na Y (největší tloušťka bočních stěn)
  translate([arm_center_x, 0, BU / 2]) {
    rotate([0, 90, 0])
      rotate([0, 0, 30])
        cylinder(d = nut_peak_d, h = nut_h, center = true, $fn = 6);
    // Horní vyústění kapsy pro vložení matice shora (šířka = nut_af)
    translate([0, 0, BU / 4 + epsilon])
      cube([nut_h, nut_af, BU / 2 + 2 * epsilon], center = true);
  }
}

// Rameno spojky podél +X (od x = BU/2 do x = BU/2 + arm_len)
module arm_px_solid(arm_len) {
  translate([BU / 2 - epsilon, -BU / 2, 0])
    cube([arm_len + epsilon, BU, BU]);

  if (arm_centering_boss) {
    lead = min(0.5, boss_length * 0.4);
    translate([BU / 2 + arm_len - epsilon, 0, BU / 2])
      rotate([0, 90, 0])
        union() {
          cylinder(d = boss_d, h = boss_length - lead + epsilon);
          translate([0, 0, boss_length - lead])
            cylinder(d1 = boss_d, d2 = boss_d - 2 * lead, h = lead + epsilon);
        }
  }
}

// Odčítací geometrie ramene podél +X (otvor pro tyč + kapsa na matici)
module arm_px_cut(arm_len) {
  total_len = arm_len + (arm_centering_boss ? boss_length : 0);
  // Otvor pro tyč: začíná až za středem (od x = BU/2 - 1.5 mm), aby nezasahoval do Z tyče
  hole_start = BU / 2 - 1.5;
  translate([hole_start, 0, BU / 2])
    rotate([0, 90, 0])
      cylinder(d = rod_hole_d, h = total_len + 2.0 + 2 * epsilon);

  // Kapsa na matici uprostřed posledního BU ramene
  nut_x = BU / 2 + arm_len - BU / 2;
  nut_pocket_x(nut_x);
}

// Spojka (hlavní tělo leží na Z = 0 .. BU)
module rod_connector() {
  arm_len = arm_length_bu * BU;

  difference() {
    // 1. Kladné těleso: středová kostka + aktivní ramena
    union() {
      translate([-BU / 2, -BU / 2, 0])
        cube([BU, BU, BU]);

      if (has_px) arm_px_solid(arm_len);
      if (has_nx) rotate([0, 0, 180]) arm_px_solid(arm_len);
      if (has_py) rotate([0, 0, 90])  arm_px_solid(arm_len);
      if (has_ny) rotate([0, 0, -90]) arm_px_solid(arm_len);
    }

    // 2. Odčítané otvory a kapsy
    if (has_px) arm_px_cut(arm_len);
    if (has_nx) rotate([0, 0, 180]) arm_px_cut(arm_len);
    if (has_py) rotate([0, 0, 90])  arm_px_cut(arm_len);
    if (has_ny) rotate([0, 0, -90]) arm_px_cut(arm_len);

    // Průchozí otvor ve svislé ose Z
    if (has_z) {
      translate([0, 0, -epsilon])
        cylinder(d = rod_hole_d, h = BU + 2 * epsilon);

      if (z_nut_recess) {
        translate([0, 0, BU - nut_h])
          hex_prism_z(nut_af, nut_h + epsilon);
      }
    }
  }
}

// Středicí vložka do Ø 7 mm otvoru nosníku Stemfie
module rod_bushing() {
  len_mm = bushing_length_bu * BU;
  chamfer = 0.6;

  difference() {
    union() {
      cylinder(d1 = bushing_od - 2 * chamfer, d2 = bushing_od, h = chamfer);
      translate([0, 0, chamfer - epsilon])
        cylinder(d = bushing_od, h = len_mm - 2 * chamfer + 2 * epsilon);
      translate([0, 0, len_mm - chamfer])
        cylinder(d1 = bushing_od, d2 = bushing_od - 2 * chamfer, h = chamfer);
    }
    translate([0, 0, -epsilon])
      cylinder(d = rod_hole_d, h = len_mm + 2 * epsilon);
  }
}

// =============================================================================
// Hlavní sestava
// =============================================================================
difference() {
  if (connector_type == "BUSHING") {
    rod_bushing();
  } else {
    rod_connector();
  }

  if (cutaway_view && $preview) {
    translate([-100, -100, BU / 2])
      cube([200, 200, 100]);
  }
}
