// Z-axis top + bottom limit switches for the Onefinity Journeyman (80 mm spindle slide).
//
//   * clamp     C-clamp on the slide's left spindle-clamp block carrying TWO KW12-3 switches
//               (bottom switch + top switch). Two M4 pressure screws hold it on the plain block.
//   * striker_bottom / striker_top   fixed ramp bars that clamp the back plate's LEFT EDGE STRIP (the 6.3 mm
//               of plate between its left edge and the slot). An outer jaw carries two M6 screws (in brass
//               heat-set inserts) that press the plate edge; the jaw and tab stand 4.1 mm past the plate back; a tab in the slot pushes back on the slot's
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

part = "all";            // "all" | "clamp" | "striker_bottom" | "striker_top" | "inserts" | "screws" (last two: renders only)
show_switch = true;      // preview only
show_ref    = true;      // preview only: slide + assembly
show_hardware = true;    // preview only: heat-set inserts + pressure screws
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
sw_screw_d = 2.0;      // M2 x 10 through the switch
sw_insert_hole = 3.0;  // CAD hole for the M2 x 4 brass heat-set insert (measured: 2.7 pilot, 3.2 over the knurls; 2.9 finished);
                       // +0.1 because these holes print vertical
sw_insert_len  = 4;    // pressed in from the bridge's inner face, flush; an M2 x 10 stops 1.4 mm short of that face
lever_out = 9.2;                // roller centre past the body's lever face at rest
op_out    = 4.4;                // roller centre past the lever face at the click
roller_r  = 2.4;
roller_dz = 9.75;               // roller centre from mid-length, toward the free end

/* [Clamp] */
bridge_t = 5;   gap = 0.2;
leg_front_t = 6;  leg_back_t = 4;  leg_len = 9;   // legs run along the block faces, +X (longer hits the slide ring body)
m4 = 4.0;
m4_insert_hole = 5.8;           // CAD hole for the M4 x 6 brass heat-set insert (measured: 5.4 pilot, 6.0 over the knurls):
                                // 5.6 finished, +0.2 because horizontal printed holes come out small
clamp_z0 = 143;                 // bridge bottom
bot_sw_z0 = 143;                // bottom switch body: z 143..171  (hinge low, roller at the TOP end)
top_sw_z0 = 180;                // top switch body:    z 180..208  (hinge high, roller at the BOTTOM end)
clamp_z1 = top_sw_z0 + sw_l;    // bridge top
leg_z0 = 145;  leg_z1 = blk_z1 - 1;

/* [Print-bed relief (anti-warp)] */
corner_r    = 3;       // radius on the vertical corners of the face that sits on the print bed
bed_chamfer = 0.5;     // chamfer around that face

/* [Strikers] */
bar_w = 8;  bar_h = 24;  ramp = 7;
base_y_len = 12;                // base block depth in front of the plate
base_x1 = blk_x - 0.4;
plate_edge_x = 86.36;           // back plate's left edge (straight, measured)
slot_x0 = 92.68;  slot_x1 = 99.52;   // slot walls (measured)
jaw_t = 10;                     // edge jaw thickness (holds the M6 inserts)
jaw_h = 28;                     // jaw height along z: taller than the bar so the two M6 inserts keep >= 3.3 mm of wall
jaw_screw_dz = 6.5;             // M6 screws at +/- this from the striker's mid-height
jaw_back = 4.1;                 // jaw + tab run this far past the plate's back face: 3.3 mm of wall behind the inserts
jaw_gap = 0.3;                  // jaw to plate-edge clearance before the screws are tightened
tab_w = 6.0;                    // tab in the slot (slot is 6.84 wide)
tab_len = bar_h;                // tab length along z: full striker height (stiffer tab, bigger foot on the bed)
tab_r   = 1;                    // bed-corner radius on the jaw and tab feet (small: the tab's side bears on the slot wall)
m6 = 6.0;
m6_insert_hole = 7.5;           // CAD hole for the M6 x 8 brass heat-set insert (measured: 7.0 pilot, 8.0 over the knurls):
                                // 7.3 finished, +0.2 because horizontal printed holes come out small
jaw_y1 = plate_y + plate_t + jaw_back;   // back end of the jaw and tab = the two feet the striker prints on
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


// ---------------- clamp ----------------
module clamp() {
    ytot0 = blk_y0 - gap - leg_front_t;  ytot1 = blk_y1 + gap + leg_back_t;
    // bed footprint = the bridge's outer face (printed face down); the legs stand up inside it
    intersection() {
    translate([bridge_x0, 0, 0]) rotate([0, 90, 0])
        bed_prism(-clamp_z1, -clamp_z0, ytot0, ytot1, bridge_t + leg_len + 1, corner_r, bed_chamfer);
    difference() {
        union() {
            // bridge
            translate([bridge_x0, ytot0, clamp_z0]) cube([bridge_t, ytot1 - ytot0, clamp_z1 - clamp_z0]);
            // legs along the block faces
            translate([bridge_x1 - 0.01, ytot0, leg_z0]) cube([leg_len + 0.01, leg_front_t, leg_z1 - leg_z0]);
            translate([bridge_x1 - 0.01, blk_y1 + gap, leg_z0]) cube([leg_len + 0.01, leg_back_t, leg_z1 - leg_z0]);
        }
        // M4 pressure screws through the front leg (push the block against the back leg)
        for (z = [leg_z0 + 11, leg_z1 - 11]) translate([bridge_x1 + leg_len - 6, ytot0 - 1, z]) rotate([-90, 0, 0]) {
            cylinder(d = m4 + tol, h = leg_front_t + 2);
            cylinder(d = m4_insert_hole, h = leg_front_t + 2);                    // heat-set insert, pressed in from the outside
            translate([0, 0, 0.4]) cylinder(d1 = m4_insert_hole + 1.2, d2 = m4_insert_hole, h = 0.6);   // lead-in
        }
        // switch screw holes along X, heat-set insert pockets on the inner face (closed by the block when mounted)
        for (zc = [bot_sw_z0 + sw_l/2, top_sw_z0 + sw_l/2], s = [-1, 1])
            translate([bridge_x0 - 0.1, sw_y0 + sw_hole_up, zc + s*sw_hole_sp/2]) rotate([0, 90, 0]) {
                cylinder(d = sw_screw_d + tol, h = bridge_t + 0.2);
                translate([0, 0, 0.1 + bridge_t - sw_insert_len - 0.2]) cylinder(d = sw_insert_hole, h = sw_insert_len + 0.3);
                translate([0, 0, 0.1 + bridge_t - 0.4]) cylinder(d1 = sw_insert_hole, d2 = sw_insert_hole + 0.8, h = 0.5);   // lead-in
            }
    }
    }
}

// ---------------- strikers ----------------
// profile in (y,z): bar from the back (y_back) to the front face y = bar_yf, with a 45-deg ramp on the
// edge that faces the approaching roller.  up = true: ramp on the LOWER front edge (slide rising).
// Prints standing on the jaw + tab end faces (y = jaw_y1), bar pointing up: two small feet instead of a
// 76 mm long face on the bed (lying down, the long bar curled off the bed in ASA and in PLA).
module striker(up, z_ramp) {
    y_back = plate_y - base_y_len;
    zl = up ? z_ramp - ramp : z_ramp + ramp - bar_h;
    jy1 = jaw_y1;
    tab_x1 = slot_x0 + 0.4 + tab_w;
    intersection() {
        union() {
            // the two feet on the bed: rounded corners + chamfered bed edge
            for (f = [[jaw_x0, jaw_x0 + jaw_t, jaw_h], [slot_x0 + 0.4, tab_x1, tab_len]])
                translate([0, jy1, 0]) rotate([90, 0, 0])
                    bed_prism(f[0], f[1], zl + bar_h/2 - f[2]/2, zl + bar_h/2 + f[2]/2, jy1 - plate_y + 0.02, tab_r, bed_chamfer);
            // everything above the feet; the base's 2.1 mm ledge past the tab is cut at 45 deg so it
            // prints without support and cannot sag onto the face that seats on the plate
            translate([0, 0, zl - 1]) linear_extrude(bar_h + 2) polygon([
                [base_x0 - 1, bar_yf - 1], [base_x1 + 1, bar_yf - 1],
                [base_x1 + 1, plate_y - (base_x1 + 1 - tab_x1)], [tab_x1, plate_y], [base_x0 - 1, plate_y]]);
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
    difference() {
        union() {
            translate([87.3, 0, 0]) rotate([90, 0, 90]) linear_extrude(bar_w) polygon(pts);
            translate([base_x0, y_back, bz0]) cube([base_x1 - base_x0, base_y_len, bz1 - bz0]);
            // edge jaw: runs back along the plate edge
            translate([jaw_x0, plate_y - 0.01, zc - jaw_h/2]) cube([jaw_t, jaw_y1 - plate_y + 0.01, jaw_h]);
            // tab in the slot (left face just clear of the slot's left wall until the screws pull it on)
            translate([slot_x0 + 0.4, plate_y - 0.01, zc - tab_len/2]) cube([tab_w, jaw_y1 - plate_y + 0.01, tab_len]);
        }
        // two M6 screws through the jaw along +X, tips press the plate edge; they thread into heat-set inserts in the jaw
        for (dz = [-jaw_screw_dz, jaw_screw_dz]) translate([jaw_x0 - 1, plate_y + plate_t/2, zc + dz]) rotate([0, 90, 0]) {
            cylinder(d = m6_insert_hole, h = jaw_t + 2);                          // heat-set insert, pressed in from the outside
            translate([0, 0, 0.4]) cylinder(d1 = m6_insert_hole + 1.2, d2 = m6_insert_hole, h = 0.6);   // lead-in
        }
    }
}

// ---------------- hardware (preview / renders only, not printed) ----------------
// brass heat-set insert: axis +z, flush face at z = 0, pilot end at z = len. [knurl OD, pilot OD, length, thread]
m6_ins = [8.0, 7.0, 8, 6];      // measured
m4_ins = [6.0, 5.4, 6, 4];      // measured
module insert(i) {
    od = i[0];  pd = i[1];  len = i[2];
    module knurl(h, tw) linear_extrude(h, twist = tw, slices = 8)
        polygon([for (k = [0 : 47]) let (r = k % 2 ? od/2 : od/2 - 0.3) [r*cos(k*7.5), r*sin(k*7.5)]]);
    difference() {
        union() {
            knurl(len*0.36, 25);
            translate([0, 0, len*0.36]) cylinder(d = pd - 0.3, h = len*0.12 + 0.01, $fn = 48);
            translate([0, 0, len*0.48]) knurl(len*0.36, -25);
            translate([0, 0, len*0.84 - 0.01]) cylinder(d = pd, h = len*0.16 + 0.01, $fn = 48);
        }
        translate([0, 0, -1]) cylinder(d = i[3]*0.85, h = len + 2, $fn = 32);
    }
}
// socket-head pressure screw: axis +z, tip at z = 0, pointing back along -z
module screw(d, len) translate([0, 0, -len]) {
    cylinder(d = d, h = len, $fn = 32);
    translate([0, 0, -d]) difference() { cylinder(d = d*1.6, h = d, $fn = 32); translate([0, 0, -1]) cylinder(d = d*0.85, h = d*0.6 + 1, $fn = 6); }
}
function striker_zc(up, z_ramp) = (up ? z_ramp - ramp : z_ramp + ramp - bar_h) + bar_h/2;
module at_striker_screws() for (zc = [striker_zc(false, bot_zB), striker_zc(true, top_zA)], dz = [-jaw_screw_dz, jaw_screw_dz])
    translate([0, plate_y + plate_t/2, zc + dz]) rotate([0, 90, 0]) children();
module at_clamp_screws() for (z = [leg_z0 + 11, leg_z1 - 11])
    translate([bridge_x1 + leg_len - 6, 0, z]) rotate([-90, 0, 0]) children();
module inserts() {
    at_striker_screws() translate([0, 0, jaw_x0]) insert(m6_ins);
    at_clamp_screws() translate([0, 0, blk_y0 - gap - leg_front_t]) insert(m4_ins);
}
module screws() {
    at_striker_screws() translate([0, 0, plate_edge_x]) screw(m6, 16);      // M6 x 16, tip on the plate edge
    at_clamp_screws() translate([0, 0, blk_y0]) screw(m4, 12);              // M4 x 12, tip on the block
}

// ---------------- ghosts ----------------
module switch_ghost(zc, roller_z) {
    color("red", 0.45) {
        translate([bridge_x0 - sw_t, sw_y0, zc - sw_l/2]) cube([sw_t, sw_w, sw_l]);
        translate([roller_x, roller_rest_y, roller_z]) rotate([0, 90, 0]) cylinder(r = roller_r, h = 3, center = true);
    }
}

if (part == "all" || part == "clamp") clamp();
if (part == "all" || part == "striker_bottom") striker(false, bot_zB);
if (part == "all" || part == "striker_top") striker(true, top_zA);
if (part == "inserts") inserts();
if (part == "screws") screws();
if (part == "all" && show_hardware) { color("goldenrod") inserts(); color("silver") screws(); }
if (part == "all" && show_switch) {
    %switch_ghost(bot_sw_z0 + sw_l/2, bot_roller_z);
    %switch_ghost(top_sw_z0 + sw_l/2, top_roller_z);
}
if (part == "all" && show_ref) {
    %color("gray", 0.25) scale(1000) import("reference/onefinity_z_assembly.stl");
    %color("blue", 0.2) translate([-14.69, -6.52, slide_dz]) scale(1000) import("reference/onefinity_z_slide_80mm.stl");
}
echo("bottom bar ramp edge z =", bot_zB, " top bar ramp edge z =", top_zA, " roller z (dz=0): bottom", bot_roller_z, "top", top_roller_z);
