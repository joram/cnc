// KW12-3 top (Z+ home) limit-switch mount for the Onefinity Journeyman Z axis.
// A split collar clamps to one 16 mm Z rod; a side wall carries the switch, button face DOWN,
// roller lever pointing down at the slide's ball-nut plate. Slide rising pushes the lever up.
//
// Frame = Z_Assembly.stl frame (mm). Rods: (120.84, 65.71) and (191.58, 65.71), 16 mm dia.
// The slide STL (Z_Motion_Assembly-80mm.stl) is offset from this frame by (+14.69, +6.52);
// the preview below shifts it back. Z heights are assumed to match -- verify on the machine.
//
// !! Measured from the meshes; switch dims are typical KW12-3 values.

rod = "L";               // "L" (x=120.84) or "R" (x=191.58)
show_switch = true;      // preview only
show_assembly = true;    // preview only: Z_Assembly.stl
show_slide = true;       // preview only: slide at the position set by slide_dz
slide_dz = 0;            // preview: lift the slide by this much (stop test: see end of file)

/* [Measured from Z_Assembly.stl / slide] */
rod_d     = 16.0;
rod_y     = 65.71;
rod_x     = rod == "L" ? 120.84 : 191.58;
flange_r  = 12.4;        // slide bushing flange radius (top ring OD 24.8)
flange_top = 207.7;      // slide bushing top
plate_top = 196.7;       // slide ball-nut plate top (lever target)
plate_x0 = 133.7;  plate_x1 = 178.7;   // plate extents, assembly frame
plate_y0 = 60.3;   plate_y1 = 89.3;
cap_bottom = 349.8;      // underside of the top cap

/* [Switch trigger height] */
// maximize_travel = true packs the collar right up under the top cap, which keeps the most linear
// travel (the slide can rise until its flange top is ~0.5 mm below the collar).
// false uses trigger_z instead: slide nut-plate top height at which the roller first touches.
maximize_travel = true;
trigger_z = 312;
cap_gap   = 0.8;         // collar top to cap underside
flange_margin = 0.5;     // slide flange top to collar bottom at the hard stop

/* [KW12-3 switch] */
sw_l = 28.0;  sw_w = 15.8;  sw_h = 10.2;      // length (Y), width (Z, button face down), thickness (X)
sw_hole_sp = 20.3;
sw_screw_d = 2.5;  sw_nut_af = 5.0;  sw_nut_h = 2.0;
lever_out = 7;           // roller sticks this far below the body's button face at rest

/* [Collar] */
clamp_wall = 5;
collar_h   = 9;          // short = more travel; 9 still holds the M4 bolt and nut trap
clamp_d = 4.0;  clamp_nut_af = 7.0;  clamp_nut_h = 3.2;
split_gap = 1.2;
rod_clear = 0.2;         // snug but slidable when loose
wall_t = 4.5;
wall_gap = 0.8;          // flange-to-wall gap below the collar (leaves ~1.5 mm to the ball screw edge)
tol = 0.25;
$fn = 96;

collar_r = rod_d/2 + clamp_wall;
fl_off   = flange_top - plate_top;              // flange top sits this far above the nut plate (11 mm)
sw_b     = maximize_travel ? cap_bottom - cap_gap - collar_h - fl_off - flange_margin
                           : trigger_z + lever_out;     // z of switch body bottom (button face)
z_cb     = sw_b + fl_off + flange_margin;       // collar bottom clears the flange at the hard stop
z_ct     = z_cb + collar_h;
side_x   = rod == "L" ? 1 : -1;                 // switch sits toward the middle of the machine
wall_in  = flange_r + wall_gap;                 // wall inner face, distance from rod axis
wall_out = wall_in + wall_t;

module hexnut(af, h) { cylinder(d = (af + tol)/cos(30), h = h, $fn = 6); }

module clip_L() {   // built for rod L (switch toward +X) at the origin = rod axis (x=0,y=0)
    difference() {
        union() {
            // collar
            translate([0, 0, z_cb]) cylinder(r = collar_r, h = collar_h);
            // clamp ears on the far (-X) side
            translate([-collar_r - 5, -(clamp_nut_af + 6)/2, z_cb]) cube([collar_r + 5 - 3, clamp_nut_af + 6, collar_h]);
            // upper wall section: merges into the collar
            translate([collar_r - 3, -16.3, z_cb]) cube([wall_out - collar_r + 3, 32.6, collar_h]);
            // lower wall section: carries the switch, stays outside the slide flange
            translate([wall_in, -16.3, sw_b]) cube([wall_t, 32.6, z_cb - sw_b + 0.01]);
        }
        // rod bore
        translate([0, 0, z_cb - 1]) cylinder(d = rod_d + rod_clear, h = collar_h + 2);
        // split along -X
        translate([-collar_r - 6, -split_gap/2, z_cb - 1]) cube([collar_r + 6, split_gap, collar_h + 2]);
        // clamp bolt along Y through the ears, with nut trap on +Y and head recess on -Y
        translate([-collar_r - 1.5, 0, z_cb + collar_h/2]) rotate([90, 0, 0]) {
            cylinder(d = clamp_d + tol, h = 30, center = true);
            translate([0, 0, -(clamp_nut_af + 6)/2 + 0.01]) cylinder(d = 7.6, h = 4, center = false);
        }
        translate([-collar_r - 1.5, (clamp_nut_af + 6)/2 - clamp_nut_h - 0.9, z_cb + collar_h/2]) rotate([-90, 0, 0])
            hexnut(clamp_nut_af, clamp_nut_h + 1);
        // switch screw holes along X through the wall; nut pockets open on the wall's inner face
        for (s = [-1, 1]) translate([wall_in - 0.1, s*sw_hole_sp/2, sw_b + sw_w/2]) rotate([0, 90, 0]) {
            cylinder(d = sw_screw_d + tol, h = wall_t + 0.2);
            hexnut(sw_nut_af, sw_nut_h + 0.5);
        }
    }
}

module switch_ghost_L() {
    color("red", 0.45) {
        translate([wall_out, -sw_l/2, sw_b]) cube([sw_h, sw_l, sw_w]);          // body
        // lever hinged at -Y end, roller at +Y end, hanging below the button face
        translate([wall_out + sw_h/2 - 0.6, 0, 0]) rotate([90, 0, 90]) linear_extrude(1.2)
            polygon([[-sw_l/2 + 2, sw_b - 0.6], [-sw_l/2 + 2, sw_b + 0.6],
                     [sw_l/2 - 2, sw_b - lever_out + 0.6], [sw_l/2 - 2, sw_b - lever_out - 0.6]]);
        translate([wall_out + sw_h/2, sw_l/2 - 2, sw_b - lever_out]) rotate([0, 90, 0]) cylinder(d = 5, h = 3, center = true);
    }
}

module placed(sx) { translate([rod_x, rod_y, 0]) mirror([sx < 0 ? 1 : 0, 0, 0]) children(); }

placed(side_x) {
    clip_L();
    if (show_switch) %switch_ghost_L();
}
if (show_assembly) %color("gray", 0.3) scale(1000) import("reference/onefinity_z_assembly.stl");
if (show_slide) %color("blue", 0.25) translate([-14.69, -6.52, slide_dz]) scale(1000) import("reference/onefinity_z_slide_80mm.stl");

// Stop test: slide_dz = sw_b - plate_top  (plate top touches the body's button face).
echo("slide flange top at hard stop =", flange_top + (sw_b - plate_top), "(cap underside", cap_bottom, ") roller touches at flange top =", flange_top + (sw_b - lever_out - plate_top));
echo("switch body bottom z =", sw_b, " collar z =", z_cb, "..", z_ct, " cap underside =", cap_bottom,
     " hard-stop slide_dz =", sw_b - plate_top);
