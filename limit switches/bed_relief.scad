// Print-bed relief shared by the limit-switch mounts (anti-warp for ASA).
//
// bed_prism() is a column standing on z = 0 over the rectangle [x0,x1] x [y0,y1]: its four vertical
// corners are rounded to radius r and the edge on the bed has a ch x ch chamfer. Each part is
// intersected with the column(s) covering its bed footprint, rotated so z = 0 is the face it prints on.
// That only ever removes material, so the fit and the clearance checks are unchanged.
module bed_prism(x0, x1, y0, y1, h, r, ch) {
    module outline(inset)
        translate([x0, y0]) offset(r = r - inset) offset(delta = -r) square([x1 - x0, y1 - y0]);
    hull() {
        linear_extrude(0.01) outline(ch);
        translate([0, 0, ch]) linear_extrude(h - ch) outline(0);
    }
}

// Same idea for any 2D footprint (children), which need not be convex: a column of height h standing on
// z = 0 whose bed edge is chamfered ch x ch in `steps` terraces (finer than a print layer, so it prints as
// a chamfer). Round the footprint's corners yourself before passing it in.
module bed_column(h, ch, steps = 5) {
    for (i = [0 : steps - 1])
        translate([0, 0, i*ch/steps]) linear_extrude(ch/steps + 0.001) offset(delta = -ch*(steps - i)/steps) children();
    translate([0, 0, ch]) linear_extrude(h - ch) children();
}
