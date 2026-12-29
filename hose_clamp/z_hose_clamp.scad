// 2.5" vacuum hose clamp for the Onefinity Journeyman Z back plate (the part that does not move with Z).
// It grips the plate's RIGHT edge strip (between the right slot and the edge), the same way the Z strikers
// grip the left one: a tab in the slot, and an outer jaw with two M5 screws pressing the plate edge.
// Slide it up or down the slot, then tighten. A split ring holds the hose; one M4 screw closes it.
//
// Frame = Z_Assembly.stl (mm): X right, -Y toward the front, Z up. Plate measured from that mesh.
//
// !! hose_od, hose_x and hose_y are GUESSES: measure your hose and where your dust boot's port sits.

part     = "clamp";     // "clamp" (print orientation) | "preview" (with the Z assembly)

/* [Hose] */
hose_od  = 72;          // outside of the hose or cuff where it is clamped (ring closes down about 2 mm)
hose_x   = 265;         // hose centre: 39 mm right of the plate's right edge
hose_y   = 30;          // hose centre: 54 mm in front of the plate
clamp_z  = 300;         // preview height (the slot allows about 165 .. 318)

/* [Plate (measured)] */
plate_y  = 84.1;        // front face
edge_x   = 226.06;      // right edge
slot_x1  = 219.67;      // outer wall of the right slot (slot is 6.84 wide)

/* [Clamp] */
base_h   = 50;          // height of the plate grip
ring_h   = 25;
ring_t   = 5;
split    = 6;           // gap in the ring
jaw_t    = 10;  jaw_gap = 0.3;
tab_w    = 6.0;  tab_h = 40;
m5 = 5.4;  m5_nut_af = 8.0;  m5_nut_h = 4;
m4 = 4.4;  m4_nut_af = 7.0;  m4_nut_h = 3.2;
$fn = 96;

ri = (hose_od + 0.5)/2;  ro = ri + ring_t;
jaw_x0 = edge_x + jaw_gap;  jaw_x1 = jaw_x0 + jaw_t;
jaw_y1 = plate_y + 6.1;            // flush with the back of the 6.4 plate
screw_y = plate_y + 2.4;           // on the plate edge, keeping the nut from sticking out behind
base_y0 = plate_y - 12;

module nut(af, h) { cylinder(d = (af + 0.25)/cos(30), h = h, $fn = 6); }

// Everything stands on z = 0, so it prints as modelled with no supports.
module clamp() {
    ear_y = hose_y - ro - 11;
    difference() {
        union() {
            // arm from the plate grip to the ring
            linear_extrude(ring_h) hull() {
                translate([222, base_y0]) square([jaw_x1 - 222, plate_y - base_y0]);
                translate([hose_x, hose_y]) circle(ro);
            }
            // grip: block in front of the plate, jaw outside the edge, tab in the slot
            translate([213, base_y0, 0]) cube([jaw_x1 - 213, plate_y - base_y0, base_h]);
            translate([jaw_x0, plate_y - 0.01, 0]) cube([jaw_t, jaw_y1 - plate_y, base_h]);
            translate([slot_x1 - 0.4 - tab_w, plate_y - 0.01, (base_h - tab_h)/2])
                cube([tab_w, jaw_y1 - plate_y, tab_h]);
            // ears for the closing screw
            translate([hose_x - split/2 - 8, ear_y, 0]) cube([split + 16, hose_y - ear_y - ri, ring_h]);
        }
        translate([hose_x, hose_y, -1]) cylinder(r = ri, h = base_h + 2);
        translate([hose_x - split/2, ear_y - 1, -1]) cube([split, hose_y - ear_y + 1, ring_h + 2]);
        // M4 closing screw, nut on the far ear's outer face
        translate([hose_x - split/2 - 9, ear_y + 5.5, ring_h/2]) rotate([0, 90, 0]) cylinder(d = m4, h = split + 18);
        translate([hose_x + split/2 + 8 - m4_nut_h, ear_y + 5.5, ring_h/2]) rotate([0, 90, 0]) nut(m4_nut_af, m4_nut_h + 1);
        // M5 screws through the jaw; nuts on its INNER face, so tightening pulls them into the plastic
        for (z = [10, base_h - 10]) translate([jaw_x0 - 0.01, screw_y, z]) rotate([0, 90, 0]) {
            cylinder(d = m5, h = jaw_t + 1);
            nut(m5_nut_af, m5_nut_h + 0.3);
        }
    }
}

if (part == "clamp") clamp();
else {
    translate([0, 0, clamp_z - base_h/2]) {
        clamp();
        %translate([hose_x, hose_y, -100]) cylinder(d = hose_od, h = 250);
    }
    %scale(1000) import("../limit switches/reference/onefinity_z_assembly.stl");
}
