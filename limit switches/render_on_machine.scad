// The limit-switch parts placed on the full Onefinity machine (reference/onefinity_full_machine.stl, metres).
// Placements were found by matching vertices of the reference part meshes inside the full machine:
//   X end block (idle end, the motor is on the other one): rotation Rz(+90deg), t = (-1423.67, 429.35, 8.37)
//   Z assembly: no rotation, t = (-236.63, 294.95, -144.02)
//   Z slide: no rotation; it sits 5.45 mm below its position in the reference file (= the bottom hard stop),
//            so the clamp (modelled with the slide at dz = 0) is shifted -5.45 mm in z relative to the strikers.
// Open in OpenSCAD and Render (F6) is slow (21 MB mesh); F5 preview is fine.
machine_alpha = 0.35;
color("gray", machine_alpha) scale(1000) import("reference/onefinity_full_machine.stl");
// X clip: minusY end face = the face that looks toward the carriage on the idle (x = -1423) block
multmatrix([[0,-1,0,-1423.67],[1,0,0,429.35],[0,0,1,8.37],[0,0,0,1]]) color("red") import("stl/x50_endblock_minusY_plusX.stl");
translate([-236.63, 294.95, -144.02]) {
    color("lime") import("stl/z_slide_striker_bottom.stl");
    color("lime") import("stl/z_slide_striker_top.stl");
}
translate([-236.62, 294.95, -149.47]) color("deepskyblue") import("stl/z_slide_clamp.stl");

// Y idle-end clips. Both Y rails are the same part, the second shifted -1423.67 mm in x; the idle end is at high y.
// The clips are exported in block-local coordinates (block centre y = 1023.54).
translate([0, 1023.54, 0]) color("orange") import("stl/y_idle_endblock_plusX.stl");
translate([-1423.67, 1023.54, 0]) color("orange") import("stl/y_idle_endblock_plusX.stl");

// Switch bodies and rollers (dark), Omron SS-5GL2 size. Same coordinates as the clips they sit on.
module sw(body, size, roller) {
    color([0.15,0.15,0.15]) translate(body) cube(size);
    color("magenta") translate(roller) rotate([0,90,0]) cylinder(r = 2.4, h = 3.2, center = true, $fn = 32);
}
multmatrix([[0,-1,0,-1423.67],[1,0,0,429.35],[0,0,1,8.37],[0,0,0,1]]) mirror([0,1,0])
    sw([33.95, 32.31, 124.9], [6.4, 10.2, 19.8], [37.15, 51.71, 144.55]);
for (dx = [0, -1423.67]) translate([dx, 1023.54, 0]) mirror([0,1,0])
    sw([22.21, 33.91, -76.33], [6.4, 10.2, 19.8], [25.41, 53.31, -56.68]);
translate([-236.62, 294.95, -149.47]) {
    sw([90, -2.15, 143], [6.4, 10.2, 19.8], [93.2, 17.25, 162.65]);
    sw([90, -2.15, 180], [6.4, 10.2, 19.8], [93.2, 17.25, 180.15]);
}
