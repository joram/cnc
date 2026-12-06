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
