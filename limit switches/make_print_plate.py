#!/usr/bin/env python3
"""Pack every limit-switch part onto one Bambu Lab X1 plate (256 x 256 mm) -> stl/print_plate_bambu_x1.stl

Parts are read from stl/ (exported from the .scad files), rotated into their print orientation,
dropped onto z = 0 and shelf-packed with an 8 mm gap, centred on the bed. No boolean ops: the vertices
are transformed directly, so it is exact and does not depend on OpenSCAD's CGAL.

    python3 make_print_plate.py            # from this folder: every part
    python3 make_print_plate.py rev2_fixed # only the parts with switch holes -> ..._rev2_fixed.stl
    python3 make_print_plate.py strikers   # only the two Z strikers -> ..._strikers.stl
    python3 make_print_plate.py clips      # only the X and Y end-block clips -> ..._clips.stl
    python3 make_print_plate.py one_each   # one X clip, the Z clamp, one Y clip -> ..._one_each.stl
Edit PARTS to print fewer / different parts.
"""
import math, os, re, struct, sys

HERE = os.path.dirname(os.path.abspath(__file__))
BED, GAP = 256.0, 8.0

# name, rotation (x,y,z)->(x',y',z').  All proper rotations (no mirroring).
X_FLAT = lambda p: (p[0], p[2], -p[1])      # end-block clips: face plate on the bed, wall/tongue point up (+Y end)
X_FLAT_NEG = lambda p: (p[0], -p[2], p[1])  # same for the -Y-end clips, whose plate front is at min y
Z_SIDE = lambda p: (-p[2], p[1], p[0])      # z clamp: min-x (switch-mounting) face on the bed
Z_STAND = lambda p: (p[0], p[2], -p[1])     # strikers: stand on the jaw/tab ends, bar pointing up
Y_PLUS  = lambda p: (p[2], p[1], -p[0])     # Y clips: wall's outer face (x = +33.6) on the bed
Y_MINUS = lambda p: (-p[2], p[1], p[0])     # mirror clip: outer face (x = -33.6) on the bed
PARTS = [
    # row 1: X-axis end-block clip for the IDLE end (the motor end's holes are taken by the NEMA 23 motor);
    # both lateral sides are printed so you can pick the one with more room
    [("x50_endblock_minusY_plusX", X_FLAT_NEG), ("x50_endblock_minusY_minusX", X_FLAT_NEG)],
    # row 2: Z slide clamp + the two back-plate strikers
    [("z_slide_clamp", Z_SIDE), ("z_slide_striker_bottom", Z_STAND), ("z_slide_striker_top", Z_STAND)],
    # row 3: Y-axis idle-end clips, one per side (either clip fits either rail; pick the side with room)
    [("y_idle_endblock_plusX", Y_PLUS), ("y_idle_endblock_minusX", Y_MINUS)],
]

SUFFIX = sys.argv[1] if len(sys.argv) > 1 else ""
if SUFFIX == "rev2_fixed":     # reprint after the switch-size fix: the strikers hold no switch and slide to adjust
    PARTS = [[p for p in row if "striker" not in p[0]] for row in PARTS]
elif SUFFIX == "clips":        # only the X and Y end-block clips
    PARTS = [[p for p in row if "endblock" in p[0]] for row in PARTS]; PARTS = [r for r in PARTS if r]
elif SUFFIX == "one_each":     # test print: one X clip, the Z clamp and one Y clip (no strikers)
    PARTS = [[("x50_endblock_minusY_plusX", X_FLAT_NEG), ("z_slide_clamp", Z_SIDE), ("y_idle_endblock_plusX", Y_PLUS)]]
elif SUFFIX == "strikers":     # just the two strikers
    PARTS = [[p for p in row if "striker" in p[0]] for row in PARTS]; PARTS = [r for r in PARTS if r]
elif SUFFIX:
    sys.exit(f"unknown plate {SUFFIX!r}")
NAME = "print_plate_bambu_x1" + ("_" + SUFFIX if SUFFIX else "")

def load_tris(path):
    d = open(path, "rb").read()
    if d[:5] == b"solid" and b"facet" in d[:400]:
        v = [tuple(map(float, m)) for m in re.findall(rb"vertex\s+(\S+)\s+(\S+)\s+(\S+)", d)]
    else:
        n = struct.unpack("<I", d[80:84])[0]; v = []
        for i in range(n):
            f = struct.unpack("<12fH", d[84 + i * 50:134 + i * 50]); v += [f[k:k + 3] for k in (3, 6, 9)]
    return [v[i:i + 3] for i in range(0, len(v), 3)]

def bbox(tris):
    pts = [p for t in tris for p in t]
    return [min(p[i] for p in pts) for i in range(3)], [max(p[i] for p in pts) for i in range(3)]

placed, y = [], 0.0
for row in PARTS:
    x, rh, items = 0.0, 0.0, []
    for name, rot in row:
        tris = [[rot(p) for p in t] for t in load_tris(os.path.join(HERE, "stl", name + ".stl"))]
        mn, mx = bbox(tris); size = [mx[i] - mn[i] for i in range(3)]
        items.append((name, tris, mn, size, x, y)); x += size[0] + GAP; rh = max(rh, size[1])
    placed += items; y += rh + GAP
W = max(max(i[4] + i[3][0] for i in placed), 0); H = y - GAP
assert W <= BED and H <= BED, f"layout {W:.0f} x {H:.0f} does not fit the {BED:.0f} mm bed"
ox, oy = (BED - W) / 2, (BED - H) / 2

out = [f"solid {NAME}"]
count = 0
for name, tris, mn, size, x, yy in placed:
    d = (ox + x - mn[0], oy + yy - mn[1], -mn[2])
    print(f"{name:28s} {size[0]:5.1f} x {size[1]:5.1f} x {size[2]:4.1f} mm at ({ox + x:5.1f}, {oy + yy:5.1f})")
    for t in tris:
        a, b, c = [(p[0] + d[0], p[1] + d[1], p[2] + d[2]) for p in t]
        u = (b[0] - a[0], b[1] - a[1], b[2] - a[2]); v = (c[0] - a[0], c[1] - a[1], c[2] - a[2])
        n = (u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0])
        l = math.sqrt(sum(k * k for k in n)) or 1.0
        out.append(f"facet normal {n[0]/l:.6f} {n[1]/l:.6f} {n[2]/l:.6f}\n outer loop")
        out += [f"  vertex {p[0]:.5f} {p[1]:.5f} {p[2]:.5f}" for p in (a, b, c)]
        out.append(" endloop\nendfacet"); count += 1
out.append(f"endsolid {NAME}")
open(os.path.join(HERE, "stl", NAME + ".stl"), "w").write("\n".join(out) + "\n")
print(f"layout {W:.1f} x {H:.1f} mm on a {BED:.0f} mm bed, {count} triangles")
