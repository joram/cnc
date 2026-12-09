// Panel bracket for Molex Mini-Fit Jr 39-01-2046 (4-pos plug housing with panel-mount ears), screwed to plywood.
// Connector dims measured from reference/molex_0039012046.stl (TraceParts model).
//
// Connector frame (also used here): X along the row, Y up (0 = underside of the rear flange),
// Z along the connector (0 = mating face, -23.9 = wire end).
//   nose 9.6 x 9.6 (y 1..10.6), latch bump on top to y 12; rear flange 11.6 x 11.6 starting at z -12;
//   snap ears 5 tall (y 3.3..8.3), barbs 18 across, stepped catch faces z -10.9 .. -10.05.
// Insert from the WIRE side: flange stops on the pocket floor, barbs snap out on the front face.

n           = 5;        // number of plugs (n = 1 prints a quick fit-test piece)
view        = "print";  // "print" (front face on the bed) or "mounted" (preview with plugs)

/* [Fit] */
panel_t     = 1.6;      // thickness the ears snap over
nose_w      = 10.0;     // cutout for the 9.6 nose
ear_slot_w  = 15.3;     // overall width across the two ear slots
ear_slot_h  = 5.6;
latch_w     = 4.0;      // notch for the 3.4 wide latch bump

/* [Bracket] */
pitch       = 21;       // plug spacing (barbs are 18 across)
wall_t      = 4;
base_t      = 4;
base_d      = 30;       // base depth, toward the wire side
lift        = 4;        // flange underside above the base
top_margin  = 3.5;
gusset_t    = 3;
tab_w       = 12;       // screw tab beyond each gusset

/* [Wood screws] */
screw_d     = 4.5;      // #8 clearance
csk_d       = 0;        // countersink diameter for flat-head screws (e.g. 8.6); 0 = pan head
screw_pos   = [9, 23];  // distance back from the front face
$fn = 48;

front   = -12 + panel_t;              // z of the front face
row_h   = n*pitch/2;
width   = 2*(row_h + gusset_t + tab_w);
y_base  = -lift - base_t;
y_top   = 12.3 + top_margin;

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
                    box(-gusset_t/2, gusset_t/2, -lift - 0.1, -lift, front - base_d, front - base_d + 0.1);
                }
        }
        for (i = [0 : n - 1]) translate([(i - (n - 1)/2)*pitch, 0, 0]) cutout();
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

if (view == "print") translate([0, 0, front]) rotate([0, 180, 0]) bracket();
else if (view == "mounted") rotate([90, 0, 0]) { color("steelblue") bracket(); plugs(); }
