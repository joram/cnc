// KW12-3 limit-switch mount for the Onefinity Journeyman X-50 shaft end block
// (onefinity_mount50.stl, measured from the mesh; mesh is in metres -> scale 1000).
//
// Coordinates: block centred on x=0,y=0; bores run along Y; z up (z=0 is block bottom).
// The mount is an L-clip:
//   * face plate on the end face (y = +29.21), bolted with the block's long 5.08 mm holes
//     (x=+-23.57, z=73.2 / 120.35) -- you supply the long screws
//   * side wall running back along the block's side, hugging the shoulders above and
//     below the waist recess (locks rotation about the screws)
//   * a small tongue that rides in the waist recess for extra location
//   * switch on the wall's outer face, long axis along Y, lever pointing out past the end face
//
// Defaults build the +Y end, +X side. Use end_dir / side to get the other 3 corners
// (the block has an end at each Y and a hole pair on each X side).
//
// !! Switch dims are typical KW12-3; calipers beat my numbers.

use <bed_relief.scad>

end_dir = 1;      // +1 = +Y end face, -1 = -Y end face
side    = 1;      // +1 = +X side, -1 = -X side
show_block  = true;   // translucent reference only (preview, not exported)
show_switch = true;   // preview only

/* [Measured from the block mesh (mm)] */
face_y      = 29.21;    // end-face position (block is 58.42 deep)
hole_x      = 23.57;    // long hole centre x
hole_z1     = 73.2;     // lower hole
hole_z2     = 120.35;   // upper hole
hole_d      = 5.08;
shoulder_x  = 28.6;     // outer side of the block above/below the recess (from render, +-0.2)
recess_x    = 21.07;    // recess floor x
recess_z1   = 84.4;     // vertical part of the recess
recess_z2   = 109.2;
mid_bore_r  = 15;       // ball-screw bore radius (centre x=0, z=96.77)
mid_z       = 96.8;

/* [Carriage (measured from X50_Carriage_Assembly.stl)] */
// Carriage is 88 mm wide at the shaft levels but only ~56 mm wide in its waist
// (straight for +-17 mm about mid_z, then ~19 mm chamfers). A lever ~38 mm off-centre
// misses the waist, so the switch rides up at the full-width shoulder.
sw_z        = 134.8;    // switch centre height (mid_z + 38). Use mid_z - 38 = 58.8 for the lower shoulder

/* [Fasteners] */
screw_d  = 5.0;        // long screw through plate into block holes (M5 / #10)
head_d   = 9.6;        // counterbore for screw head
head_h   = 11.8;      // deep counterbore: leaves 1.5 mm under the head, so screw length ignores plate_t
sw_screw_d = 2.0;      // M2 x 10 through the switch (its holes are 2.35)
sw_insert_hole = 3.1; // CAD hole for the M2 x 4 brass heat-set insert (measured: 2.7 pilot, 3.2 over the knurls; 2.9 finished);
                       // +0.2 because these holes print horizontal
sw_insert_len  = 4;    // pressed in from the wall's inner face, flush; an M2 x 10 stops 1.4 mm short of that face
tol        = 0.25;

/* [KW12-3 switch] */
// Omron SS-5GL2 drawing (the pattern KW12-3 copies)
sw_l = 19.8;  sw_w = 10.2;  sw_h = 6.4;
sw_hole_sp = 9.5;
sw_hole_up = 2.5;      // hole centres above the terminal face (NOT centred on the width)
roller_dz  = 9.75;     // roller centre from mid-length, toward the free end
// Orientation: switch LENGTH runs along Z, WIDTH along Y (toward the carriage), THICKNESS along X
// (mounting screws go through the thickness into the wall). The button / roller-lever side is the
// long edge facing +Y, so the carriage pushing along -Y deflects the lever the way it is meant to
// move. The solder-terminal edge faces back toward the block.
lever_out   = 9.2;     // roller centre past the body's button face at rest
lever_up    = true;    // true = lever hinge at the bottom, roller at the TOP end (carriage is
                       // full width up there; at the waist it is only ~56 mm wide)

/* [Clip] */
plate_t = 13.3;        // face plate thickness. Sets the switch position: the Z back plate hits this end block
                       // with the carriage 19.1 mm from the face, so the click has to come just before that
wall_t  = 5;           // side wall thickness
plate_x0 = 16.5;       // inner edge of plate (clear of ball-screw bore at x=15)
gap     = 0.35;        // gap between block and wall
tongue_len = 14;       // how far the tongue rides back into the recess
tongue_t   = 3.2;

/* [Print-bed relief (anti-warp)] */
corner_r    = 3;       // radius on the vertical corners of the face that sits on the print bed
bed_chamfer = 0.5;     // chamfer around that face
$fn = 64;

wall_in  = shoulder_x + gap;           // wall inner face x
wall_out = wall_in + wall_t;           // wall outer face x (switch seats here)
sw_front_y = face_y + plate_t;          // switch button face flush with the plate front
wall_y0    = face_y - 14.8;             // wall runs back along the block side (locates the clip)
plate_z0 = hole_z1 - 8;
plate_z1 = hole_z2 + 6;     // stays below the switch insert pockets
wall_z0  = min(hole_z1, sw_z - sw_l/2) - 3;
wall_z1  = max(hole_z2, sw_z + sw_l/2) + 3;

// Bed footprint (plate front, printed face down): the plate with r = corner_r corners plus the wall strip
// that runs on past it, whose 5 mm width only allows a smaller radius.
module print_envelope() {
    h = face_y + plate_t - wall_y0 + 1;
    translate([0, face_y + plate_t, 0]) rotate([90, 0, 0]) {
        bed_prism(plate_x0, wall_out, plate_z0, plate_z1, h, corner_r, bed_chamfer);
        bed_prism(wall_in, wall_out, wall_z0, wall_z1, h, min(corner_r, wall_t/2 - 0.5), bed_chamfer);
    }
}

module clip() {
    intersection() { print_envelope(); clip_body(); }
}

module clip_body() {
    difference() {
        union() {
            // face plate (sits on the end face, +Y side)
            translate([plate_x0, face_y, plate_z0])
                cube([wall_out - plate_x0, plate_t, plate_z1 - plate_z0]);
            // side wall along the block side + past the face
            translate([wall_in, wall_y0, wall_z0])
                cube([wall_t, face_y + plate_t - wall_y0, wall_z1 - wall_z0]);
            // tongue in the waist recess
            translate([recess_x + tol, face_y - tongue_len, recess_z1 + 0.5])
                cube([tongue_t, tongue_len + 0.01, recess_z2 - recess_z1 - 1]);
            // tie tongue to plate/wall
            translate([recess_x + tol, face_y - 0.01, recess_z1 + 0.5])
                cube([wall_out - recess_x - tol, 0.02 + plate_t, recess_z2 - recess_z1 - 1]);
        }
        // plate holes + counterbores for the long screws
        for (z = [hole_z1, hole_z2]) translate([hole_x, face_y - 0.1, z]) rotate([-90, 0, 0]) {
            cylinder(d = screw_d + tol, h = plate_t + 0.2);
            translate([0, 0, plate_t - head_h]) cylinder(d = head_d + tol, h = head_h + 0.2);
        }
        // switch screw holes through the wall + heat-set insert pockets open on the wall's inner face
        // (the screw pulls the insert against the 0.8 mm shoulder left at the switch side)
        for (s = [-1, 1]) translate([wall_in - 0.1, sw_front_y - sw_w + sw_hole_up, sw_z + s*sw_hole_sp/2]) rotate([0, 90, 0]) {
            cylinder(d = sw_screw_d + tol, h = wall_t + 0.2);
            cylinder(d = sw_insert_hole, h = 0.1 + sw_insert_len + 0.2);
            cylinder(d1 = sw_insert_hole + 0.8, d2 = sw_insert_hole, h = 0.5);   // lead-in
        }
    }
}

module switch_ghost() {
    color("red", 0.45) {
        // body: thickness X, width Y, length Z
        translate([wall_out, sw_front_y - sw_w, sw_z - sw_l/2]) cube([sw_h, sw_w, sw_l]);
        // roller lever lying along the button face, hinged at one end, angled out at rest
        z_h = lever_up ? sw_z - sw_l/2 + 2 : sw_z + sw_l/2 - 2;     // hinge
        z_t = lever_up ? sw_z + roller_dz : sw_z - roller_dz;        // roller end
        translate([wall_out + sw_h/2 - 0.6, 0, 0]) rotate([90, 0, 90])
            linear_extrude(1.2) polygon([[sw_front_y, z_h - 0.6], [sw_front_y, z_h + 0.6],
                                         [sw_front_y + lever_out, z_t + 0.6], [sw_front_y + lever_out, z_t - 0.6]]);
        translate([wall_out + sw_h/2, sw_front_y + lever_out, z_t]) rotate([0, 90, 0])
            cylinder(d = 4.8, h = 3.2, center = true);                    // roller
    }
}

module block_ref() {
    color("gray", 0.3) scale(1000) import("reference/onefinity_mount50.stl");
}

mirror([side < 0 ? 1 : 0, 0, 0]) mirror([0, end_dir < 0 ? 1 : 0, 0]) {
    clip();
    if (show_switch) %switch_ghost();
    if (show_block)  %block_ref();
}
