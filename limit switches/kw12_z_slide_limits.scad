// Z-axis top + bottom limit switches for the Onefinity Journeyman (80 mm spindle slide).
//
//   * clamp     bracket bolted to the four tapped holes on the FRONT face of the spindle clamp, with a side
//               wall reaching back that carries TWO KW12-3 switches (bottom + top). The spindle clamp's own
//               side screws are left alone; windows in the front plate give hex-key access to them.
//   * template  2 mm copy of the front plate: print it first to check the hole pattern
//   * striker_bottom / striker_top   fixed ramp bars that clamp the back plate's LEFT EDGE STRIP (the 6.3 mm
//               of plate between its left edge and the slot) -- nothing goes behind the plate. An outer jaw
//               carries two M6 screws that press the plate edge; a tab in the slot pushes back on the slot's
//               left wall, squeezing the strip. Loosen the screws to slide a striker to a new height.
//               The roller rides a 45-degree ramp onto a flat, so there is overtravel and nothing is crushed.
//
// Frame = Z_Assembly.stl frame (mm). The slide STL is offset by (+14.69, +6.52) from it; the preview
// shifts it back. Slide Z heights are assumed to match the assembly (verify on the machine).
//
// Lever logic: each roller trails behind its hinge (stable, lever in tension), the roller is pushed
// toward the switch body (-> +Y face of the body points at the back plate).
//
// !! KW12-3 dims are typical values; measure yours. The edge jaw needs ~10 mm of free space to the LEFT of
// !! the back plate's left edge (x < 86.4); the mesh shows nothing there, but check on the machine.

use <bed_relief.scad>

part = "all";            // "all" | "clamp" | "template" | "striker_bottom" | "striker_top"
show_switch = true;      // preview only
show_ref    = true;      // preview only: slide + assembly
slide_dz    = 0;         // preview: raise the slide by this much (hard stops: -5.3 .. +142.1)

/* [Slide block (measured)] */
blk_x  = 101.6;                 // left flat face
blk_y0 = -11.0;  blk_y1 = 16.9; // block width (27.9)
blk_z0 = 137.9;  blk_z1 = 188.7;
blk_yc = (blk_y0 + blk_y1)/2;

/* [Back plate (measured)] */
plate_y = 84.1;                 // front face of back plate
plate_t = 6.4;
slot_x  = 96.15;                // left slot centre
slot_w  = 6.84;
slot_z0 = 140.0;  slot_z1 = 343.1;   // slot ends

/* [KW12-3] */
// Omron SS-5GL2 drawing (the pattern KW12-3 copies)
sw_l = 19.8;  sw_w = 10.2;  sw_t = 6.4;
sw_hole_sp = 9.5;
sw_hole_up = 2.5;               // hole centres above the terminal face
sw_screw_d = 2.0;  sw_nut_af = 4.0;  sw_nut_h = 3.1;   // M2 x 10; deep pocket recesses the nut
lever_out = 9.2;                // roller centre past the body's lever face at rest
op_out    = 4.4;                // roller centre past the lever face at the click
roller_r  = 2.4;
roller_dz = 9.75;               // roller centre from mid-length, toward the free end

/* [Front mounts] */
// From the slide mesh. CHECK ALL OF THESE ON THE MACHINE (print part = "template"): the real clamp differs
// from the mesh (it has side screws the mesh lacks).
front_y  = -42.8;               // front face of the spindle clamp
face_x0  = 130.8;               // left edge of that face
hole_x0  = 137.15;              // left hole column
hole_z0  = 144.25;              // bottom hole row
hole_dx  = 38.1;  hole_dz = 38.1;
mnt_d    = 5.2;                 // #10 clearance
mnt_head_d = 9.2;  mnt_head_h = 5;   // socket-head counterbore
front_t  = 8;                   // leaves 3 mm under the head: #10-24 x 1/2"

/* [Bracket] */
bridge_t = 5;   gap = 0.2;
gusset   = 12;
access_x0 = 103;  access_x1 = 116;   // hex-key window for the spindle clamp screws
access_z  = [[143, 157], [169, 185]];
clamp_z0 = 137.9;               // bracket bottom (bottom of the clamp face)
bot_sw_z0 = 143;                // bottom switch body: z 143..162.8 (hinge low, roller at the TOP end)
top_sw_z0 = 180;                // top switch body:    z 180..199.8 (hinge high, roller at the BOTTOM end)
clamp_z1 = top_sw_z0 + sw_l;    // bracket top

/* [Print-bed relief (anti-warp)] */
corner_r    = 3;       // radius on the vertical corners of the face that sits on the print bed
bed_chamfer = 0.5;     // chamfer around that face

/* [Strikers] */
bar_w = 8;  bar_h = 24;  ramp = 7;
base_y_len = 12;                // base block depth in front of the plate
base_x1 = blk_x - 0.4;
plate_edge_x = 86.36;           // back plate's left edge (straight, measured)
slot_x0 = 92.68;  slot_x1 = 99.52;   // slot walls (measured)
jaw_t = 10;                     // edge jaw thickness (holds the M6 nuts)
jaw_gap = 0.3;                  // jaw to plate-edge clearance before the screws are tightened
tab_w = 6.0;                    // tab in the slot (slot is 6.84 wide)
tab_len = bar_h;                // tab length along z: full striker height, so it prints lying down with no overhang
tab_r   = 1;                    // bed-corner radius on the tab (small: its side face bears on the slot wall)
m6 = 6.0;  m6_nut_af = 10;  m6_nut_h = 5;
jaw_x0 = plate_edge_x - jaw_gap - jaw_t;
base_x0 = jaw_x0;
bot_click_dz = -2.5;            // bottom switch clicks here (hard stop is -5.3)
top_click_dz = 135;             // top switch clicks here (hard stop is +142.1)
tol = 0.25;
$fn = 64;

// ---- derived ----
bridge_x1 = blk_x - gap;                 // bridge inner face (against the block)
bridge_x0 = bridge_x1 - bridge_t;        // bridge outer face (switches mount here)
roller_x  = bridge_x0 - sw_t/2;          // roller centre x
sw_y0 = blk_yc - sw_w/2;  sw_y1 = blk_yc + sw_w/2;   // switch body y range; lever face at sw_y1
roller_rest_y = sw_y1 + lever_out;
// bottom switch: hinge low, roller at top end; top switch: hinge high, roller at bottom end
bot_roller_z = bot_sw_z0 + sw_l/2 + roller_dz;
top_roller_z = top_sw_z0 + sw_l/2 - roller_dz;
// bar front face: pressed-roller contact. On the flat the roller is 0.8 past the nominal click (overtravel 1.2).
bar_yf = sw_y1 + op_out - 0.8 + roller_r;
// ramp geometry from roller-centre analysis: click when the roller centre reaches op_out
c45 = roller_r/sqrt(2);
dz_off = (sw_y1 + op_out - bar_yf) + 2*c45;     // ramp start offset relative to roller z at click
bot_zB = (bot_roller_z + bot_click_dz) - dz_off;        // top-of-flat start for the bottom bar
top_zA = (top_roller_z + top_click_dz) + dz_off;        // bottom-of-flat start for the top bar

module hexnut(af, h) { cylinder(d = (af + tol)/cos(30), h = h, $fn = 6); }

// ---------------- clamp ----------------
module front_plate(t) {
    x1 = face_x0 + 50.8;
    difference() {
        translate([bridge_x0, front_y - t, clamp_z0]) cube([x1 - bridge_x0, t, blk_z1 - clamp_z0]);
        for (x = [hole_x0, hole_x0 + hole_dx], z = [hole_z0, hole_z0 + hole_dz])
            translate([x, front_y + 0.1, z]) rotate([90, 0, 0]) {
                cylinder(d = mnt_d, h = t + 0.2);
                if (t > mnt_head_h) translate([0, 0, t - mnt_head_h + 0.1]) cylinder(d = mnt_head_d, h = mnt_head_h + 0.1);
            }
        for (w = access_z) translate([access_x0, front_y - t - 1, w[0]]) cube([access_x1 - access_x0, t + 2, w[1] - w[0]]);
    }
}

module clamp() {
    x1 = face_x0 + 50.8;
    // bed footprint = the front plate's outer face (printed face down), rounded and chamfered
    intersection() {
    translate([0, front_y - front_t, 0]) rotate([-90, 0, 0])
        bed_column(sw_y1 + 3 - front_y + front_t + 1, bed_chamfer)
            offset(r = corner_r) offset(r = -corner_r)
                polygon([[bridge_x0, -clamp_z0], [x1, -clamp_z0], [x1, -blk_z1],
                         [bridge_x1 + gusset, -blk_z1], [bridge_x1 + gusset, -clamp_z1], [bridge_x0, -clamp_z1]]);
    difference() {
        union() {
            front_plate(front_t);
            // side wall running back to the switches
            translate([bridge_x0, front_y - 0.01, clamp_z0]) cube([bridge_t, sw_y1 + 3 - front_y, clamp_z1 - clamp_z0]);
            // corner gusset
            translate([bridge_x1 - 0.01, front_y - 0.01, clamp_z0]) linear_extrude(blk_z1 - clamp_z0)
                polygon([[0, 0], [gusset, 0], [0, gusset]]);
        }
        // switch screw holes along X, nut pockets on the inner face
        for (zc = [bot_sw_z0 + sw_l/2, top_sw_z0 + sw_l/2], s = [-1, 1])
            translate([bridge_x0 - 0.1, sw_y0 + sw_hole_up, zc + s*sw_hole_sp/2]) rotate([0, 90, 0]) {
                cylinder(d = sw_screw_d + tol, h = bridge_t + 0.2);
                translate([0, 0, bridge_t - sw_nut_h - 0.5 + 0.1]) hexnut(sw_nut_af, sw_nut_h + 0.6);
            }
    }
    }
}

// ---------------- strikers ----------------
// profile in (y,z): bar from the back (y_back) to the front face y = bar_yf, with a 45-deg ramp on the
// edge that faces the approaching roller.  up = true: ramp on the LOWER front edge (slide rising).
// Prints lying on a z end face with the ramp end up: striker_bottom on its low-z face, striker_top on its
// high-z face. Every feature is a straight column off that face, so there are no overhangs.
module striker(up, z_ramp) {
    y_back = plate_y - base_y_len;
    zl0 = up ? z_ramp - ramp : z_ramp + ramp - bar_h;
    jy1 = plate_y + plate_t - 0.3;
    bar_r = min(corner_r, bar_w/2 - 0.5);
    intersection() {
        // bed footprint: bar + base + jaw with rounded outside corners, plus the tab (and the base corner
        // beside it) with only a small radius
        translate([0, 0, up ? zl0 + bar_h : zl0]) mirror([0, 0, up ? 1 : 0]) bed_column(bar_h, bed_chamfer)
            offset(r = tab_r) offset(r = -tab_r) {
                offset(r = bar_r) offset(r = -bar_r) {
                    translate([87.3, bar_yf]) square([bar_w, y_back - bar_yf + 0.01]);
                    translate([base_x0, y_back]) square([base_x1 - base_x0, base_y_len]);
                    translate([jaw_x0, plate_y - 0.01]) square([jaw_t, jy1 - plate_y + 0.01]);
                }
                translate([slot_x0 + 0.4, plate_y - 0.01]) square([tab_w, jy1 - plate_y + 0.01]);
                translate([base_x1 - bar_r, plate_y - bar_r]) square([bar_r, bar_r]);
            }
        striker_body(up, z_ramp);
    }
}

module striker_body(up, z_ramp) {
    y_back = plate_y - base_y_len;
    // bar polygon (y,z): extruded along X (width bar_w)
    zl = up ? z_ramp - ramp : z_ramp + ramp - bar_h;       // bar bottom
    zh = zl + bar_h;
    pts = up ? [[bar_yf, z_ramp], [bar_yf + ramp, z_ramp - ramp], [y_back + 0.01, z_ramp - ramp], [y_back + 0.01, zh], [bar_yf, zh]]
             : [[bar_yf, zl], [y_back + 0.01, zl], [y_back + 0.01, z_ramp + ramp], [bar_yf + ramp, z_ramp + ramp], [bar_yf, z_ramp]];
    // base block in front of the plate, edge jaw (outside the left edge) and slot tab
    bz0 = zl;  bz1 = zh;  zc = (bz0 + bz1)/2;
    jaw_y1 = plate_y + plate_t - 0.3;      // stay flush with the plate back, nothing behind it
    difference() {
        union() {
            translate([87.3, 0, 0]) rotate([90, 0, 90]) linear_extrude(bar_w) polygon(pts);
            translate([base_x0, y_back, bz0]) cube([base_x1 - base_x0, base_y_len, bz1 - bz0]);
            // edge jaw: runs back along the plate edge
            translate([jaw_x0, plate_y - 0.01, bz0]) cube([jaw_t, jaw_y1 - plate_y + 0.01, bz1 - bz0]);
            // tab in the slot (left face just clear of the slot's left wall until the screws pull it on)
            translate([slot_x0 + 0.4, plate_y - 0.01, zc - tab_len/2]) cube([tab_w, jaw_y1 - plate_y + 0.01, tab_len]);
        }
        // two M6 screws through the jaw along +X, tips press the plate edge; nuts captured on the outside face
        for (dz = [-6, 6]) translate([jaw_x0 - 1, plate_y + plate_t/2, zc + dz]) rotate([0, 90, 0]) {
            cylinder(d = m6 + 0.4, h = jaw_t + 2);
            cylinder(d = (m6_nut_af + tol)/cos(30), h = m6_nut_h + 2, $fn = 6);
        }
    }
}

// ---------------- ghosts ----------------
module switch_ghost(zc, roller_z) {
    color("red", 0.45) {
        translate([bridge_x0 - sw_t, sw_y0, zc - sw_l/2]) cube([sw_t, sw_w, sw_l]);
        translate([roller_x, roller_rest_y, roller_z]) rotate([0, 90, 0]) cylinder(r = roller_r, h = 3, center = true);
    }
}

if (part == "all" || part == "clamp") clamp();
if (part == "template") front_plate(2);
if (part == "all" || part == "striker_bottom") striker(false, bot_zB);
if (part == "all" || part == "striker_top") striker(true, top_zA);
if (part == "all" && show_switch) {
    %switch_ghost(bot_sw_z0 + sw_l/2, bot_roller_z);
    %switch_ghost(top_sw_z0 + sw_l/2, top_roller_z);
}
if (part == "all" && show_ref) {
    %color("gray", 0.25) scale(1000) import("reference/onefinity_z_assembly.stl");
    %color("blue", 0.2) translate([-14.69, -6.52, slide_dz]) scale(1000) import("reference/onefinity_z_slide_80mm.stl");
}
echo("bottom bar ramp edge z =", bot_zB, " top bar ramp edge z =", top_zA, " roller z (dz=0): bottom", bot_roller_z, "top", top_roller_z);
