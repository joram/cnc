// Panel bracket for Molex Mini-Fit Jr 39-01-2046 (4-pos plug housing with panel-mount ears), screwed to plywood,
// with a Molex 39100-1804 4-circuit screw terminal strip behind each plug.
// Connector dims measured from reference/molex_0039012046.stl (TraceParts model).
//
// Connector frame (also used here): X along the row, Y up (0 = underside of the rear flange),
// Z along the connector (0 = mating face, -23.9 = wire end).
//   nose 9.6 x 9.6 (y 1..10.6), latch bump on top to y 12; rear flange 11.6 x 11.6 starting at z -12;
//   snap ears 5 tall (y 3.3..8.3), barbs 18 across, stepped catch faces z -10.9 .. -10.05.
// Insert from the WIRE side: flange stops on the pocket floor, barbs snap out on the front face.
//
// Terminal strip (from reference/molex_0391001804.stl): 29.6 long x 18.2 deep x 19.1 tall. It stands on its
// barrier fins, screw towers up, wire entries facing front and back, ~9 above the base (level with the plug).
// 3.0 mounting holes between circuits; we use the outer two (16 apart). Web 6 thick, 6.1 above the base,
// so an M2.5 x 16 screw gets ~3.9 of thread in the 4 mm base. (M3 heads would rub the screw towers.)

n           = 5;        // number of plugs
terminals   = true;     // false = plugs only, short base (use with n = 1 for the fit test)
view        = "print";  // "print" (front face on the bed) or "mounted" (preview with plugs)

/* [Fit] */
panel_t     = 1.6;      // thickness the ears snap over
nose_w      = 10.0;     // cutout for the 9.6 nose
ear_slot_w  = 15.3;     // overall width across the two ear slots
ear_slot_h  = 5.6;
latch_w     = 4.0;      // notch for the 3.4 wide latch bump

/* [Bracket] */
pitch       = 33;       // plug spacing (terminal strips are 29.6 long)
wall_t      = 4;
base_t      = 4;
gusset_d    = 30;       // gusset reach back from the front face
lift        = 4;        // flange underside above the base
top_margin  = 3.5;
gusset_t    = 3;
tab_w       = 12;       // screw tab beyond each gusset

/* [Wood screws] */
screw_d     = 4.5;      // #8 clearance
csk_d       = 0;        // countersink diameter for flat-head screws (e.g. 8.6); 0 = pan head

/* [Terminal strips] */
wire_gap    = 40;       // room between the plug's wire end and the strip, for the wires
term_len    = 29.6;
term_d      = 18.2;
term_foot   = 4.8;      // model z of the fin tips
term_holes  = [-8, 8];  // screw x offsets from the strip centre
term_pilot  = 2.1;      // M2.5 self-tapping into the printed base
back_margin = 4;        // base behind the strips
$fn = 48;

front   = -12 + panel_t;              // z of the front face
row_h   = n*pitch/2;
width   = 2*(row_h + gusset_t + tab_w);
y_base  = -lift - base_t;
y_top   = 12.3 + top_margin;
term_z  = -23.9 - wire_gap - term_d;  // z of the strip's back face
base_d  = terminals ? front - term_z + back_margin : gusset_d;
screw_pos = terminals ? [9, base_d - 9] : [9, 23];  // wood screws, back from the front face

module box(x0, x1, y0, y1, z0, z1) { translate([x0, y0, z0]) cube([x1 - x0, y1 - y0, z1 - z0]); }

module cutout() {
    z0 = front - panel_t - 0.1;  z1 = front + 0.1;
    box(-nose_w/2, nose_w/2, 0.75, 10.85, z0, z1);
    box(-ear_slot_w/2, ear_slot_w/2, 5.8 - ear_slot_h/2, 5.8 + ear_slot_h/2, z0, z1);
    box(-latch_w/2, latch_w/2, 10, 12.3, z0, z1);
    // rear pocket for the flange and ear roots
    box(-8.2, 8.2, -0.3, 11.9, front - wall_t - 0.1, front - panel_t);
}

module bracket() {
    difference() {
        union() {
            box(-width/2, width/2, y_base, y_top, front - wall_t, front);      // wall
            box(-width/2, width/2, y_base, -lift, front - base_d, front);      // base
            for (s = [-1, 1]) translate([s*(row_h + gusset_t/2), 0, 0])        // gussets
                hull() {
                    box(-gusset_t/2, gusset_t/2, -lift - 0.1, y_top, front - wall_t, front - wall_t + 0.1);
                    box(-gusset_t/2, gusset_t/2, -lift - 0.1, -lift, front - gusset_d, front - gusset_d + 0.1);
                }
        }
        for (i = [0 : n - 1]) translate([(i - (n - 1)/2)*pitch, 0, 0]) cutout();
        if (terminals) for (i = [0 : n - 1], x = term_holes)
            translate([(i - (n - 1)/2)*pitch + x, y_base - 0.1, term_z + term_d/2]) rotate([-90, 0, 0])
                cylinder(d = term_pilot, h = base_t + 0.2);
        for (s = [-1, 1], d = screw_pos)
            translate([s*(width/2 - tab_w/2), y_base - 0.1, front - d]) rotate([-90, 0, 0]) {
                cylinder(d = screw_d, h = base_t + 0.2);
                if (csk_d > 0) translate([0, 0, base_t + 0.1 - (csk_d - screw_d)/2])
                    cylinder(d1 = screw_d, d2 = csk_d + 0.2, h = (csk_d - screw_d)/2 + 0.1);
            }
    }
}

module plugs() {
    for (i = [0 : n - 1]) translate([(i - (n - 1)/2)*pitch, 0, 0])
        color("ivory") import("reference/molex_0039012046.stl");
}

module strips() {
    for (i = [0 : n - 1])
        translate([(i - (n - 1)/2)*pitch - term_len/2, -lift + term_foot, term_z]) rotate([90, 0, 0])
            color("white") import("reference/molex_0391001804.stl");
}

if (view == "print") translate([0, 0, front]) rotate([0, 180, 0]) bracket();
else if (view == "mounted") rotate([90, 0, 0]) { color("steelblue") bracket(); plugs(); if (terminals) strips(); }
