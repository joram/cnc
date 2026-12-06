// Bambu Lab X1 print plate (256 x 256 mm): every limit-switch part, each in its print orientation.
// X clips lie face-plate-down (no supports); Z collars lie collar-down. Generated from stl/*.stl.
// Delete lines to print fewer parts. X clips also serve the Y axis (pick the corner you need).
show_bed = true;   // preview outline only, not exported
if (show_bed) %translate([0,0,-0.2]) square(256);

// x50_endblock_plusY_plusX: 17.5 x 86.6 x 19.8 mm
translate([64.600, -0.800, 34.220]) rotate([-90,0,0]) import("stl/x50_endblock_plusY_plusX.stl");
// x50_endblock_plusY_minusX: 17.5 x 86.6 x 19.8 mm
translate([140.500, -0.800, 34.220]) rotate([-90,0,0]) import("stl/x50_endblock_plusY_minusX.stl");
// x50_endblock_minusY_plusX: 17.5 x 86.6 x 19.8 mm
translate([115.500, -0.800, -14.410]) rotate([-90,0,0]) import("stl/x50_endblock_minusY_plusX.stl");
// x50_endblock_minusY_minusX: 17.5 x 86.6 x 19.8 mm
translate([191.400, -0.800, -14.410]) rotate([-90,0,0]) import("stl/x50_endblock_minusY_minusX.stl");
// z_top_limit_rod_L: 35.7 x 32.6 x 20.5 mm
translate([-21.740, 241.010, 349.000]) rotate([180,0,0]) import("stl/z_top_limit_rod_L.stl");
// z_top_limit_rod_R: 35.7 x 32.6 x 20.5 mm
translate([-49.080, 241.010, 349.000]) rotate([180,0,0]) import("stl/z_top_limit_rod_R.stl");
