// =============================================================================
// Stemfie Threaded Rod Connectors / Spojky na závitové tyče pro Stemfie
// =============================================================================
// Parametrický model spojek v rastru Stemfie (BU = 12.5 mm) pro vyztužení
// menších krabiček a vnitřních montáží pomocí závitových tyčí M4/M5/M6.
//
// Vlastnosti:
// - Vodorovné osy (X, Y) leží v jedné rovině (horní/spodní plocha lícující)
// - Svislá osa (Z) průchozí středem uzlu:
//   - 3D_CORNER: středicí výstupek na +Z (univerzální pro spodní i horní roh)
//   - 3D_T_FLOOR / 3D_5WAY: středicí výstupky na +Z i -Z (pro patra)
// - Vkládání matice z vnějšího boku s prostorem pro otočení plochým klíčem
// - Volitelná boční zpevňovací kostka na ramenech (se Stemfie Ø 7 mm otvorem)
// - Generátor středicích vložek (BUSHING) do Ø 7 mm otvorů nosníků
// =============================================================================

/* [Typ spojky] */

// Typ spojky nebo dílu
connector_type = "3D_CORNER"; // [3D_CORNER: 3D roh (X+ Y+ průchozí Z + horní čep), 3D_T_FLOOR: 3D T-spojka pro patra (X+ Y+ průchozí Z + čepy nahoře i dole), 3D_5WAY: 5-cestná hrana (X+ X- Y+ průchozí Z), 3D_6WAY: 6-cestný kříž (X+ X- Y+ Y- průchozí Z), L_FLAT: Plochá rohová (L), T_FLAT: Plochá (T), X_FLAT: Plochá křížová (X), I_STRAIGHT: Rovná spojka (I), BUSHING: Středicí vložka do nosníku, CUSTOM: Vlastní kombinace ramen]

// Délka ramen od středu uzlu v násobcích BU (1 = 12.5 mm, standardní rastr)
arm_length_bu = 1; // [1:1:4]

/* [Závitová tyč a matice] */

// Velikost závitové tyče
rod_size = "M5"; // [M4: M4 (tyč 4 mm / matice 7 mm), M5: M5 (tyč 5 mm / matice 8 mm - doporučeno), M6: M6 (tyč 6 mm / matice 10 mm)]

// Způsob uložení matice v rameni (WRENCH = boční výřez pro otočení klíčem, CAPTIVE = těsný šestihran proti protočení)
nut_slot_mode = "WRENCH"; // [WRENCH: Boční výřez pro klíč (doporučeno pro M4/M5), CAPTIVE: Šestihranná kapsa z boku]

// Vůle otvoru pro závitovou tyč (mm, přičítá se k nominálnímu průměru)
rod_clearance = 0.4; // [0.1:0.05:1.0]

// Vůle šestihranu matice přes plochy (mm, přičítá se k rozměru klíče)
nut_af_clearance = 0.3; // [0.1:0.05:0.8]

// Vůle tloušťky matice pro režim CAPTIVE (mm)
nut_h_clearance = 0.6; // [0.2:0.1:2.0]

// Zvětšení šířky výřezu pro klíč podél osy tyče v režimu WRENCH (mm)
wrench_extra_width = 2.5; // [0.0:0.5:10.0]

// Minimální tloušťka stěny nad/pod výřezem pro klíč v režimu WRENCH (mm, menší = vyšší výřez)
wrench_min_wall = 0.8; // [0.4:0.1:2.5]

// Otevřít výřez pro klíč i směrem nahoru (+Z) pro snazší nasazení a otáčení klíče
wrench_open_top = false;

/* [Středicí čepy a osa Z] */

// Středicí osazení na koncích vodorovných ramen (Ø 6.8 mm do otvoru nosníku)
arm_centering_boss = true;

// Délka středicího osazení (mm)
boss_length = 2.0; // [1.0:0.5:5.0]

// Vůle průměru středicího osazení proti Ø 7.0 mm otvoru (mm)
boss_clearance = 0.2; // [0.05:0.05:0.5]

// Průchozí otvor ve svislé ose Z (pro průběžnou svislou tyč)
z_through_hole = true;

// Vyhloubit na spodní straně (-Z) středu kapsu pro Z matici (pouze když není spodní Z čep)
z_nut_recess = false;

/* [Částečné Stemfie otvory z vnějších stran (pro krycí pláty)] */

// Vytvořit částečné Stemfie otvory (Ø 7.0 mm) v kompletním rastru BU přes celý uzel i ramena (včetně místa pro klíč)
outer_stemfie_holes = false;

// Přidat Stemfie otvory na ramenech i shora (+Z) a zdola (-Z) pro horní/spodní krycí pláty
outer_stemfie_holes_tb = true;

// Hloubka částečného Stemfie otvoru (mm, 2.75 mm = bezpečná hloubka pro 2.5mm piny ze stemfie-connector)
outer_hole_depth = 2.75; // [1.5:0.05:3.5]

// Vnější sražení hrany Stemfie otvoru pro snadné zasunutí pinu (mm)
outer_hole_chamfer = 0.4; // [0.0:0.1:1.0]

/* [Zpevnění ramen (volitelné)] */

// Přidat 1×1 BU zpevňovací kostku do vnitřního rohu mezi ramena +X a +Y (se Stemfie Ø 7 mm otvory)
inner_corner_block = false;

// Přidat vnitřní rohovou výztuhu (žebro) mezi rameny +X a +Y
gusset_xy = false;

/* [Středicí vložka (BUSHING)] */

// Délka středicí vložky do nosníku v násobcích BU (1 = 12.5 mm)
bushing_length_bu = 1; // [0.5:0.5:4]

// Vnější průměr vložky do Ø 7.0 mm otvoru nosníku (mm)
bushing_od = 6.8; // [6.4:0.05:7.1]

/* [Vlastní ramena a čepy (pouze pro CUSTOM)] */

custom_arm_px = true;
custom_arm_nx = false;
custom_arm_py = true;
custom_arm_ny = false;
custom_z_boss_top = true;
custom_z_boss_bottom = false;

/* [Kvalita a kontrola] */

// Automaticky otočit díly se spodním Z čepem na bok pro tisk bez podpor (vypnout jen pro kontrolu sestavy)
auto_print_orientation = true;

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
rod_nom_d  = (rod_size == "M4") ? 4.0 : (rod_size == "M5") ? 5.0 : 6.0;
nut_nom_af = (rod_size == "M4") ? 7.0 : (rod_size == "M5") ? 8.0 : 10.0;
nut_nom_h  = (rod_size == "M4") ? 3.2 : (rod_size == "M5") ? 4.4 : 5.0;

rod_hole_d = rod_nom_d + rod_clearance;
nut_af     = nut_nom_af + nut_af_clearance;
nut_h      = nut_nom_h + nut_h_clearance;
nut_peak_d = nut_af / sqrt(3) * 2;
boss_d     = 2 * HoleRadius - boss_clearance;

// Pro režim WRENCH musí mít kruhová kapsa průměr větší než rohy matice (nut_peak_d),
// aby se matice dala volně otáčet klíčem z boku
wrench_bore_d = max(nut_peak_d + 0.8, BU - 2 * wrench_min_wall);
wrench_slot_w = nut_h + wrench_extra_width;

assert(nut_af < BU - 1.2, "Matice je prilis siroka pro 12.5mm profil Stemfie!");
assert(nut_peak_d < BU + 0.5, "Spicka sestihranu matice presahuje vysku profilu!");
assert(wrench_slot_w <= arm_length_bu * BU - 3.0, "Vyrez pro klic je prilis siroky pro delku ramene (zvys arm_length_bu)!");

// Aktivní ramena a Z čepy podle zvoleného typu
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

has_z_boss_top = (connector_type == "3D_CORNER" || connector_type == "3D_T_FLOOR" ||
                  connector_type == "3D_5WAY"   ||
                  (connector_type == "CUSTOM" && custom_z_boss_top));

has_z_boss_bottom = (connector_type == "3D_T_FLOOR" || connector_type == "3D_5WAY" ||
                     (connector_type == "CUSTOM" && custom_z_boss_bottom));

// =============================================================================
// Pomocné moduly
// =============================================================================

// Svislý šestihran pro matici (osa Z)
module hex_prism_z(af, h) {
  cylinder(d = af / sqrt(3) * 2, h = h, $fn = 6);
}

// Středicí čep směrem +Z ze základny z=0
module z_boss_cone() {
  lead = min(0.5, boss_length * 0.4);
  cylinder(d = boss_d, h = boss_length - lead + epsilon);
  translate([0, 0, boss_length - lead])
    cylinder(d1 = boss_d, d2 = boss_d - 2 * lead, h = lead + epsilon);
}

// Kapsa na matici v rameni +X otevírající se do boku (-Y = vnější bok u 3D rohu)
// side_dir = -1 (otevřeno do -Y) nebo +1 (otevřeno do +Y)
module nut_pocket_side_x(arm_center_x, side_dir = -1) {
  translate([arm_center_x, 0, BU / 2]) {
    if (nut_slot_mode == "WRENCH") {
      // Válcový prostor, ve kterém se matice může volně otáčet klíčem + boční průchod ven
      rotate([0, 90, 0])
        cylinder(d = wrench_bore_d, h = wrench_slot_w, center = true);
      translate([0, side_dir * (BU / 4 + epsilon), 0])
        cube([wrench_slot_w, BU / 2 + 2 * epsilon, wrench_bore_d], center = true);
      if (wrench_open_top) {
        translate([0, side_dir * (BU / 4 + epsilon) * 0.5, BU / 4 + epsilon])
          cube([wrench_slot_w, BU / 2 + BU / 2 + 2 * epsilon, BU / 2 + 2 * epsilon], center = true);
      }
    } else {
      // Těsný šestihran otevírající se do boku pro zasunutí matice
      rotate([0, 90, 0])
        cylinder(d = nut_peak_d, h = nut_h, center = true, $fn = 6);
      translate([0, side_dir * (BU / 4 + epsilon), 0])
        cube([nut_h, BU / 2 + 2 * epsilon, nut_af], center = true);
    }
  }
}

// Rameno spojky podél +X (od x = BU/2 do x = BU/2 + arm_len)
module arm_px_solid(arm_len) {
  translate([BU / 2 - epsilon, -BU / 2, 0])
    cube([arm_len + epsilon, BU, BU]);

  if (arm_centering_boss) {
    translate([BU / 2 + arm_len - epsilon, 0, BU / 2])
      rotate([0, 90, 0])
        z_boss_cone();
  }
}

// Odčítací geometrie ramene podél +X (otvor pro tyč + boční kapsa na matici)
// side_dir = -1 otevírá kapsu směrem -Y (vnější bok)
module arm_px_cut(arm_len, side_dir = -1) {
  total_len = arm_len + (arm_centering_boss ? boss_length : 0);
  hole_start = BU / 2 - 1.5;
  translate([hole_start, 0, BU / 2])
    rotate([0, 90, 0])
      cylinder(d = rod_hole_d, h = total_len + 2.0 + 2 * epsilon);

  nut_x = BU / 2 + arm_len - BU / 2;
  nut_pocket_side_x(nut_x, side_dir);
}

// Částečný Stemfie otvor (Ø 7.0 mm) z vnější stěny do hloubky outer_hole_depth
// Orientace: osa díry podél +X od x = 0 směrem dovnitř
module outer_stemfie_hole_cut() {
  cylinder(r = HoleRadius, h = outer_hole_depth + epsilon);
  if (outer_hole_chamfer > 0) {
    cylinder(r1 = HoleRadius + outer_hole_chamfer, r2 = HoleRadius, h = outer_hole_chamfer + epsilon);
  }
}

// Boční zpevňovací kostka 1x1x1 BU (v rastru Stemfie, se sraženými Ø 7 mm otvory ve všech osách)
module side_reinforce_block(cx, cy) {
  difference() {
    translate([cx - BU / 2, cy - BU / 2, 0])
      cube([BU, BU, BU]);
    translate([cx, cy, -epsilon])
      cylinder(r = HoleRadius, h = BU + 2 * epsilon);
    translate([cx, cy, BU / 2])
      rotate([90, 0, 0])
        cylinder(r = HoleRadius, h = BU + 2 * epsilon, center = true);
    translate([cx, cy, BU / 2])
      rotate([0, 90, 0])
        cylinder(r = HoleRadius, h = BU + 2 * epsilon, center = true);

    if (outer_hole_chamfer > 0) {
      // Sražení všech 6 ústí otvorů stejně jako u obvodových Stemfie děr
      translate([cx, cy, -epsilon])
        cylinder(r1 = HoleRadius + outer_hole_chamfer, r2 = HoleRadius, h = outer_hole_chamfer + epsilon);
      translate([cx, cy, BU + epsilon])
        rotate([180, 0, 0])
          cylinder(r1 = HoleRadius + outer_hole_chamfer, r2 = HoleRadius, h = outer_hole_chamfer + epsilon);
      translate([cx - BU / 2 - epsilon, cy, BU / 2])
        rotate([0, 90, 0])
          cylinder(r1 = HoleRadius + outer_hole_chamfer, r2 = HoleRadius, h = outer_hole_chamfer + epsilon);
      translate([cx + BU / 2 + epsilon, cy, BU / 2])
        rotate([0, -90, 0])
          cylinder(r1 = HoleRadius + outer_hole_chamfer, r2 = HoleRadius, h = outer_hole_chamfer + epsilon);
      translate([cx, cy - BU / 2 - epsilon, BU / 2])
        rotate([-90, 0, 0])
          cylinder(r1 = HoleRadius + outer_hole_chamfer, r2 = HoleRadius, h = outer_hole_chamfer + epsilon);
      translate([cx, cy + BU / 2 + epsilon, BU / 2])
        rotate([90, 0, 0])
          cylinder(r1 = HoleRadius + outer_hole_chamfer, r2 = HoleRadius, h = outer_hole_chamfer + epsilon);
    }
  }
}

// Hlavní tělo spojky (základna leží na Z = 0 .. BU)
module rod_connector() {
  arm_len = arm_length_bu * BU;

  difference() {
    // 1. Kladné těleso
    union() {
      translate([-BU / 2, -BU / 2, 0])
        cube([BU, BU, BU]);

      if (has_px) arm_px_solid(arm_len);
      if (has_nx) rotate([0, 0, 180]) arm_px_solid(arm_len);
      if (has_py) rotate([0, 0, 90])  arm_px_solid(arm_len);
      if (has_ny) rotate([0, 0, -90]) arm_px_solid(arm_len);

      // Volitelná 1×1×1 BU zpevňovací kostka ve vnitřním rohu (neblokuje vnější kapsy na matice)
      if (inner_corner_block && has_px && has_py)
        side_reinforce_block(BU, BU);

      // Vnitřní rohová výztuha mezi +X a +Y
      if (gusset_xy && has_px && has_py) {
        linear_extrude(height = BU)
          polygon([
            [BU / 2 - epsilon, BU / 2 - epsilon],
            [BU / 2 + arm_len * 0.75, BU / 2 - epsilon],
            [BU / 2 - epsilon, BU / 2 + arm_len * 0.75]
          ]);
      }

      // Horní a spodní Z středicí čepy
      if (has_z_boss_top) {
        translate([0, 0, BU - epsilon])
          z_boss_cone();
      }
      if (has_z_boss_bottom) {
        translate([0, 0, epsilon])
          mirror([0, 0, 1])
            z_boss_cone();
      }
    }

    // 2. Odčítané otvory a kapsy (všechny z vnější strany: -Y pro +X, -X pro +Y)
    if (has_px) arm_px_cut(arm_len, side_dir = -1);
    if (has_nx) rotate([0, 0, 180]) arm_px_cut(arm_len, side_dir = 1);  // otevřeno do -Y
    if (has_py) rotate([0, 0, 90])  arm_px_cut(arm_len, side_dir = 1);  // otevřeno do -X
    if (has_ny) rotate([0, 0, -90]) arm_px_cut(arm_len, side_dir = -1); // otevřeno do -X

    // Průchozí otvor ve svislé ose Z (včetně případných Z čepů)
    if (has_z) {
      z_bot = has_z_boss_bottom ? -boss_length - epsilon : -epsilon;
      z_top = BU + (has_z_boss_top ? boss_length + epsilon : epsilon);
      translate([0, 0, z_bot])
        cylinder(d = rod_hole_d, h = z_top - z_bot);

      if (z_nut_recess && !has_z_boss_bottom) {
        translate([0, 0, -epsilon])
          hex_prism_z(nut_af, nut_h + epsilon);
      }
    }

    // Částečné Stemfie otvory v kompletním rastru BU přes celý střed i všechna ramena
    if (outer_stemfie_holes) {
      // Středový uzel (0, 0) - volné boční stěny
      if (!has_nx)
        translate([-BU / 2 - epsilon, 0, BU / 2])
          rotate([0, 90, 0])
            outer_stemfie_hole_cut();
      if (!has_px)
        translate([BU / 2 + epsilon, 0, BU / 2])
          rotate([0, -90, 0])
            outer_stemfie_hole_cut();
      if (!has_ny)
        translate([0, -BU / 2 - epsilon, BU / 2])
          rotate([-90, 0, 0])
            outer_stemfie_hole_cut();
      if (!has_py)
        translate([0, BU / 2 + epsilon, BU / 2])
          rotate([90, 0, 0])
            outer_stemfie_hole_cut();

      // Všechny voxely ramen v rastru i * BU (včetně pozice s výřezem pro matici/klíč)
      for (i = [1 : arm_length_bu]) {
        if (has_px) arm_stemfie_holes_x(i * BU);
        if (has_nx) rotate([0, 0, 180]) arm_stemfie_holes_x(i * BU);
        if (has_py) rotate([0, 0, 90])  arm_stemfie_holes_x(i * BU);
        if (has_ny) rotate([0, 0, -90]) arm_stemfie_holes_x(i * BU);
      }
    }
  }
}

// Stemfie otvory na jednom BU voxelu ramene +X na pozici [cx, 0, BU/2]
module arm_stemfie_holes_x(cx) {
  // Boční stěny (-Y a +Y)
  translate([cx, -BU / 2 - epsilon, BU / 2])
    rotate([-90, 0, 0])
      outer_stemfie_hole_cut();
  translate([cx, BU / 2 + epsilon, BU / 2])
    rotate([90, 0, 0])
      outer_stemfie_hole_cut();

  // Horní (+Z) a spodní (-Z) stěna
  if (outer_stemfie_holes_tb) {
    translate([cx, 0, BU + epsilon])
      rotate([180, 0, 0])
        outer_stemfie_hole_cut();
    translate([cx, 0, -epsilon])
      outer_stemfie_hole_cut();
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
// Hlavní sestava a orientace pro tisk
// =============================================================================
module final_part() {
  if (connector_type == "BUSHING") {
    rod_bushing();
  } else {
    rod_connector();
  }
}

// Pokud má díl spodní Z čep a zároveň nemá -Y rameno, při exportu ho položíme
// na rovnou stěnu -Y (Z=0), aby se tiskl bez podpor
flip_to_side = auto_print_orientation && !$preview &&
               connector_type != "BUSHING" && has_z_boss_bottom && !has_ny;

difference() {
  if (flip_to_side) {
    translate([0, 0, BU / 2])
      rotate([90, 0, 0])
        final_part();
  } else {
    final_part();
  }

  if (cutaway_view && $preview) {
    translate([-100, -100, BU / 2])
      cube([200, 200, 100]);
  }
}
