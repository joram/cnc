// Panel bracket for GX16-4 "aviation" panel sockets, screwed to plywood,
// with a Molex 39100-1804 4-circuit screw terminal strip behind each socket.
//
// !! GX16 dimensions are typical values from vendor listings (which disagree), NOT measured.
//    Print the fit test and check it against your sockets before printing the full bracket.
//
// Frame: X along the row, Y up (0 = top of the base), Z depth (0 = front face of the wall, wires toward -Z).
// Socket flange sits on the front face; its nut tightens in a recess on the wire side.
//
// Terminal strip (from reference/molex_0391001804.stl): 29.6 long x 18.2 deep x 19.1 tall. It stands on its
// barrier fins, screw towers up, wire entries facing front and back, ~9 above the base.
// 3.0 mounting holes between circuits; we use the outer two (16 apart). Web 6 thick, 6.1 above the base,
// so an M2.5 x 16 screw gets ~3.9 of thread in the 4 mm base. (M3 heads would rub the screw towers.)

n           = 5;        // number of sockets
terminals   = true;     // false = sockets only, short base (use with n = 1 for the fit test)
view        = "auto";   // "auto": F5 = mounted with parts, F6/export = print. Or force "mounted" / "print"
part_alpha  = 0.35;     // opacity of the sockets and strips in the mounted view

/* [GX16 socket] */
hole_d      = 16.2;     // panel hole
hole_flat   = 0;        // for a D-shaped thread: flat-to-opposite-side distance (e.g. 15.0); 0 = round
flat_angle  = 0;        // where the flat is: 0 = bottom, 90 = right (seen from the front), ...
panel_t     = 2.5;      // wall thickness left under the nut
nut_recess_d = 23.5;    // room for the nut
flange_d    = 19;       // preview only
nut_d       = 20;       // preview only
sock_back   = 18;       // how far the socket and solder cups reach behind the front face

/* [Bracket] */
pitch       = 33;       // socket spacing (terminal strips are 29.6 long)
axis_h      = 13;       // socket centre above the base
wall_t      = 4;
base_t      = 4;
gusset_d    = 30;       // gusset reach back from the front face
gusset_t    = 3;
tab_w       = 12;       // screw tab beyond each gusset

/* [Wood screws] */
screw_d     = 4.5;      // #8 clearance
csk_d       = 0;        // countersink diameter for flat-head screws (e.g. 8.6); 0 = pan head

/* [Terminal strips] */
wire_gap    = 30;       // room between the socket's solder cups and the strip
term_len    = 29.6;
term_d      = 18.2;
term_foot   = 4.8;      // model z of the fin tips
term_holes  = [-8, 8];  // screw x offsets from the strip centre
term_pilot  = 2.1;      // M2.5 self-tapping into the printed base
back_margin = 4;        // base behind the strips
$fn = 64;

row_h   = n*pitch/2;
width   = 2*(row_h + gusset_t + tab_w);
y_top   = axis_h + 13;
term_z  = -sock_back - wire_gap - term_d;  // z of the strip's back face
base_d  = terminals ? back_margin - term_z : gusset_d;
screw_pos = terminals ? [9, base_d - 9] : [9, 23];  // wood screws, back from the front face

module box(x0, x1, y0, y1, z0, z1) { translate([x0, y0, z0]) cube([x1 - x0, y1 - y0, z1 - z0]); }

module at_sockets() { for (i = [0 : n - 1]) translate([(i - (n - 1)/2)*pitch, 0, 0]) children(); }

module cutout() {
    translate([0, axis_h, 0]) {
        translate([0, 0, -wall_t - 0.1]) linear_extrude(wall_t + 0.2) rotate(flat_angle)
            difference() {
                circle(d = hole_d);
                if (hole_flat > 0) translate([-hole_d, -hole_d - (hole_flat - hole_d/2)]) square([2*hole_d, hole_d]);
            }
        translate([0, 0, -wall_t - 0.1]) cylinder(d = nut_recess_d, h = wall_t - panel_t + 0.1);
    }
}

module bracket() {
    difference() {
        union() {
            box(-width/2, width/2, -base_t, y_top, -wall_t, 0);   // wall
            box(-width/2, width/2, -base_t, 0, -base_d, 0);       // base
            for (s = [-1, 1]) translate([s*(row_h + gusset_t/2), 0, 0])
                hull() {
                    box(-gusset_t/2, gusset_t/2, -0.1, y_top, -wall_t, -wall_t + 0.1);
                    box(-gusset_t/2, gusset_t/2, -0.1, 0, -gusset_d, -gusset_d + 0.1);
                }
        }
        at_sockets() cutout();
        if (terminals) at_sockets() for (x = term_holes)
            translate([x, -base_t - 0.1, term_z + term_d/2]) rotate([-90, 0, 0])
                cylinder(d = term_pilot, h = base_t + 0.2);
        for (s = [-1, 1], d = screw_pos)
            translate([s*(width/2 - tab_w/2), -base_t - 0.1, -d]) rotate([-90, 0, 0]) {
                cylinder(d = screw_d, h = base_t + 0.2);
                if (csk_d > 0) translate([0, 0, base_t + 0.1 - (csk_d - screw_d)/2])
                    cylinder(d1 = screw_d, d2 = csk_d + 0.2, h = (csk_d - screw_d)/2 + 0.1);
            }
    }
}

// Simplified stand-in for the socket (not a real model)
module sockets() {
    at_sockets() color("orange", part_alpha) translate([0, axis_h, 0]) {
        cylinder(d = flange_d, h = 3);
        translate([0, 0, 3]) cylinder(d = 15.5, h = 7);
        translate([0, 0, -12]) cylinder(d = 15.6, h = 12);
        translate([0, 0, -panel_t - 3]) cylinder(d = nut_d, h = 3);
        for (x = [-3, 3], y = [-3, 3]) translate([x, y, -sock_back]) cylinder(d = 2, h = sock_back - 12);
    }
}

module strips() {
    at_sockets() translate([-term_len/2, term_foot, term_z]) rotate([90, 0, 0])
        color("limegreen", part_alpha) import("reference/molex_0391001804.stl");
}

mode = view == "auto" ? ($preview ? "mounted" : "print") : view;

if (mode == "print") rotate([0, 180, 0]) bracket();
else if (mode == "mounted") rotate([90, 0, 0]) { color("steelblue") bracket(); sockets(); if (terminals) strips(); }
