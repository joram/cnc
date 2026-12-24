// KW12-3 limit-switch mount for the Onefinity Journeyman Y-axis IDLE end block (the end without the motor).
// Measured from reference/onefinity_y_rail_assembly.stl (mm, rail frame; mesh is metres -> cropped copy in mm).
//
// Why it differs from the X clip: the Y carriage's bearing housings are only 52 mm wide (x +-26), so the lever
// has to sit INSIDE that, at x ~ +-23.5. The block's waist recess (x 21.03..28.26, z -90..-43) leaves room for the
// switch body, and the carriage's ball-nut flange (x +-27, z -86.4..-46.4, 9 mm behind the housings' leading
// edge) is what presses the lever.
//
//   * plate on the carriage-facing end face, bolted with M6 screws along the block's two side screw channels
//     (x = +-24.65, z = -42.86 / -90.0); a window in the plate leaves room for the switch body
//   * outer wall at x 28.6..33.6 (hugs the shoulders), carrying the switch on its INNER face
//   * switch body sits in the waist, thickness along X, lever pointing at the carriage
//
// Frame: block centred at x = 0, y = 0 (rail y 1023.54); z as in the rail frame (waist centre z = -66.43).
// The carriage is toward -Y. Use side = +-1 for the mirror image (either rail).
//
// !! KW12-3 dims are typical values; measure yours.

use <bed_relief.scad>

side        = 1;      // +1 = clip on the +X side, -1 = -X side
show_block  = true;   // translucent reference (preview only)
show_switch = true;   // preview only

/* [Measured] */
block_yc    = 1023.54;  // rail-frame y of the block centre
face        = 29.21;    // half depth (the carriage-facing face is y = -face in block-local coords)
notch_x     = 24.65;    // side screw channel centre x (6.15 mm channel, open to the side)
notch_z1    = -90.0;
notch_z2    = -42.86;
shoulder_x  = 28.26;    // outer side of the block beside the waist
boss_r      = 15.9;     // ball-screw bearing boss radius (sticks 12.7 mm out of the face)
mid_z       = -66.43;   // waist centre

/* [Fasteners] */
screw_d = 6.0;  head_d = 10.4;  head_h = 3.5;     // M6
sw_screw_d = 2.0;      // M2 x 10 through the switch
sw_insert_hole = 3.0;  // CAD hole for the M2 x 4 brass heat-set insert (measured: 2.7 pilot, 3.2 over the knurls; 2.9 finished);
                       // +0.1 because these holes print vertical
sw_insert_len  = 4;    // pressed in from the wall's outer face, flush; an M2 x 10 stops 1.4 mm short of that face
tol = 0.25;

/* [KW12-3 switch] */
// Omron SS-5GL2 drawing (the pattern KW12-3 copies)
sw_l = 19.8;  sw_w = 10.2;  sw_t = 6.4;  sw_hole_sp = 9.5;
sw_hole_up = 2.5;      // hole centres above the terminal face
lever_out = 9.2;  roller_r = 2.4;  roller_dz = 9.75;
sw_front_d = 14.9;     // switch button face, mm in front of the end face (see README)

/* [Clip] */
plate_t = 5;  wall_t = 5;  gap = 0.35;
plate_x0 = 16.8;       // inner plate edge: boss radius 15.9 + 0.9
win_margin = 1.5;
wall_back  = 12;       // how far the wall runs back along the block side

/* [Print-bed relief (anti-warp)] */
corner_r    = 3;       // radius on the vertical corners of the face that sits on the print bed
bed_chamfer = 0.5;     // chamfer around that face
$fn = 64;

wall_in  = shoulder_x + gap;           // 28.61
wall_out = wall_in + wall_t;
sw_x1 = wall_in;  sw_x0 = sw_x1 - sw_t;          // switch body x range (inside the wall)
sw_z0 = mid_z - sw_l/2;  sw_z1 = mid_z + sw_l/2;
plate_z0 = notch_z1 - 8;  plate_z1 = notch_z2 + 8;


// design frame: carriage toward +Y (mirrored at the end). d = distance in front of the end face.
module clip() {
    // bed footprint = the wall's outer face (printed face down); the plate stands up inside it
    intersection() {
        translate([wall_out, 0, 0]) rotate([0, -90, 0])
            bed_prism(plate_z0, plate_z1, face - wall_back, face + sw_front_d, wall_out - plate_x0 + 1, corner_r, bed_chamfer);
        clip_body();
    }
}

module clip_body() {
    difference() {
        union() {
            // face plate
            translate([plate_x0, face, plate_z0]) cube([wall_out - plate_x0, plate_t, plate_z1 - plate_z0]);
            // outer wall: from behind the face along the block side to the switch front
            translate([wall_in, face - wall_back, plate_z0])
                cube([wall_t, wall_back + sw_front_d, plate_z1 - plate_z0]);
        }
        // window for the switch body
        translate([plate_x0 - 1, face - 1, sw_z0 - win_margin])
            cube([wall_in - plate_x0 + 1, plate_t + 2, sw_l + 2*win_margin]);
        // M6 screws through the plate into the block's side channels
        for (z = [notch_z1, notch_z2]) translate([notch_x, face - 0.1, z]) rotate([-90, 0, 0]) {
            cylinder(d = screw_d + tol, h = plate_t + 0.2);
            translate([0, 0, plate_t - head_h]) cylinder(d = head_d + tol, h = head_h + 0.2);
        }
        // switch screws along X through the wall; heat-set insert pockets open on the wall's outer face
        for (s = [-1, 1]) translate([wall_in - 0.1, face + sw_front_d - sw_w + sw_hole_up, mid_z + s*sw_hole_sp/2])
            rotate([0, 90, 0]) {
                cylinder(d = sw_screw_d + tol, h = wall_t + 0.2);
                translate([0, 0, 0.1 + wall_t - sw_insert_len - 0.2]) cylinder(d = sw_insert_hole, h = sw_insert_len + 0.3);
                translate([0, 0, 0.1 + wall_t - 0.4]) cylinder(d1 = sw_insert_hole, d2 = sw_insert_hole + 0.8, h = 0.5);   // lead-in
            }
    }
}

module switch_ghost() {
    color("red", 0.45) {
        translate([sw_x0, face + sw_front_d - sw_w, sw_z0]) cube([sw_t, sw_w, sw_l]);
        // lever lies along the button face, hinged at the bottom, roller at the top, angled out at rest
        xm = (sw_x0 + sw_x1)/2;
        translate([xm - 0.6, 0, 0]) rotate([90, 0, 90]) linear_extrude(1.2)
            polygon([[face + sw_front_d, sw_z0 + 1.4], [face + sw_front_d, sw_z0 + 2.6],
                     [face + sw_front_d + lever_out, mid_z + roller_dz + 0.6], [face + sw_front_d + lever_out, mid_z + roller_dz - 0.6]]);
        translate([xm, face + sw_front_d + lever_out, mid_z + roller_dz]) rotate([0, 90, 0]) cylinder(r = roller_r, h = 3, center = true);
    }
}

mirror([side < 0 ? 1 : 0, 0, 0]) mirror([0, 1, 0]) { clip(); if (show_switch) %switch_ghost(); }
if (show_block) %color("gray", 0.3) translate([0, -block_yc, 0]) import("reference/onefinity_y_idle_block.stl");
