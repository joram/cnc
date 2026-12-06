# KW12-3 limit-switch mounts — Onefinity Journeyman X-50

Parametric OpenSCAD mounts for KW12-3 roller-lever microswitches. **None of this has been printed or
test-fitted yet.** Dimensions come from the Onefinity reference meshes in `reference/` (in metres — scale by 1000)
plus typical KW12-3 specs; verify with calipers before printing.

## Status
| Axis | Status |
|---|---|
| **X** | Designed (end-block clip) — goes on the **idle** X end block only |
| **Z top + bottom** | Designed (slide clamp with two switches + two edge-clamp strikers) |
| **Y1, Y2** | Designed (`kw12_y_endblock_mount.scad`): inner clip on each rail's idle end block, one per side (either fits either rail). The X clip does **not** fit Y. |

## Print plate: `stl/print_plate_bambu_x1.stl`
One Bambu Lab X1 plate (256 × 256 mm), 134 × 169 mm used: the X clip in both lateral variants (pick the side with
more room), the Z slide clamp, the two Z strikers (printed standing, tallest 75.5 mm), and the two Y clips (printed on
their outer wall face, plate standing up).
Regenerate or trim with `python3 make_print_plate.py` (edit `PARTS`). PETG or ASA rather than PLA near a spindle.

| File | What it is |
|---|---|
| `kw12_x50_endblock_mount.scad` | X end-block clip (`end_dir` / `side` pick the corner; use `end_dir = -1` on the idle block) |
| `kw12_y_endblock_mount.scad` | Y idle-end clip (`side` = ±1) |
| `kw12_z_slide_limits.scad` | Z top + bottom limits: slide clamp carrying two switches + two ramp strikers |
| `make_print_plate.py` | builds the combined plate STL from `stl/` |
| `render_on_machine.scad` + `renders/` | the parts placed on the full machine model (see below) |
| `stl/` | exported STLs |
| `reference/` | Onefinity part meshes and the full machine (not mine; see note) |

## Parts on the full machine
`renders/machine_overview.png`, `z_axis_closeup.png`, `x_idle_end_closeup.png` (from `render_on_machine.scad`).
Placements were found by matching the reference meshes inside `reference/onefinity_full_machine.stl`:
the X end blocks at x = 0 and x = −1423.7 (rotated 90°), the Z assembly (no rotation), and the slide, which sits
5.45 mm below its position in its reference file — i.e. at the bottom hard stop.
The parts do not intersect any machine hardware (checked by testing machine vertices against each part).

## X end-block clip
- The block's 5.08 mm through-holes at x = ±23.57, z = 73.2 / 120.35 (47.15 mm apart) are the **NEMA 23 motor mounting
  holes**. The clip bolts through them, so it only fits the **idle** end block; the motor end is occupied by the motor
  (on the machine model: motor on the x = 0 block, idle block at x = −1423.7).
- Switch on the wall's outer face, lever facing the carriage. Raised to z = 134.8 so the lever meets the carriage where it
  is full width (88 mm; only ~56 mm at its waist). You supply long screws (~M5 / #10).
- Block shoulder width (x = ±28.6) is from a render, good to about ±0.2 mm.

## Y idle-end clip
Measured from `reference/onefinity_y_rail_assembly.stl` (rail frame, mm; the idle end is at high y):
- **Idle end block:** y 994.33 to 1052.75 (58.4 deep), 101.6 wide, **143.5 tall**, with 35 mm bores (centres z = −20.1
  and −112.75) and a 31.8 mm ball-screw bearing that sticks out a further 12.7 mm toward the carriage. Both Y rails
  are the same part, the second one shifted −1423.67 mm in x.
- Same waist recess (x 21.03 at the floor, 28.26 at the shoulders) and same 47.14 mm spacing between the side screw
  channels as X, but the channels are **6.15 mm, open to the side**, at x = ±24.65, z = −42.86 and −90.0 (M6 here).
- **Carriage:** bearing housings only **52 × 52 mm** (x ±26, z −46.1 to 5.9 and −138.8 to −86.8, leading edge
  y = 504.2) and a **ball-nut flange 54 mm wide** (x ±27, z −86.4 to −46.4) whose end is 9 mm behind the housings'.
  The X clip puts its lever at x ≈ ±39, outside all of that, so it can't be used on Y.
- **The design:** a plate on the carriage-facing end face, bolted into the two side channels with M6 screws, with a
  window in the waist; an outer wall (x 28.6 to 33.6) hugs the shoulders and carries the switch on its **inner** face.
  The switch body sits in the waist, thickness along x, lever pointing at the carriage, roller at x ≈ 23.5 (inside
  both housings and the flange) and z ≈ −51. The **ball-nut flange** presses the lever (the housings are above and
  below it in z, so they miss it).
- **Travel:** the switch front is 16.2 mm in front of the end face. The flange hits it at full lever deflection, which
  stops the carriage with the housings 7.2 mm from the face, about 2 mm before the plate. Without any clip the
  machine's own limit (flange against the bearing boss) is about 3.7 mm from the face, so this costs roughly 3.5 mm of Y
  travel at the idle end. The lever clicks at about 4 mm of deflection, so the home position is about 11 mm from the face.
- **Checked:** each clip against the Y rail mesh (block, boss, shafts) and against the carriage moved to 12.7, 7.2 and
  5.5 mm from the face: no intersections. That is geometry only; lever travel was not simulated.
- **Needs checking on the machine:** that the nut flange really is the first thing to reach the lever; the plate and
  wall are free of other fittings on the outboard side (`side = -1` is the mirror image, for the other side); and that
  the M6 channels are open all the way through.

## Z top + bottom limits (switches ride on the slide)
The slide covers the whole bottom cap and rides on the rods, so nothing fixed can sit under it or on a rod.
Instead the switches ride **on the slide** and fixed ramp bars press them:
- **Clamp** (`z_slide_clamp`): C-clamp on the slide's plain left spindle-clamp block (x = 101.6, 27.9 × 50.8 mm,
  no holes). Two M4 pressure screws (nut pockets on the outside of the front leg). It slides on from the left, so
  no rod or slide disassembly. Carries two switches (bottom: roller at the top end; top: roller at the bottom end),
  so each roller trails its hinge.
- **Strikers** (`z_slide_striker_bottom/top`): ramp bars that **clamp the back plate's left edge strip** (the 6.3 mm of
  plate between its left edge, x = 86.36, and the slot, x = 92.68) — nothing goes behind the plate. An outer jaw
  carries two **M6** screws (nuts captured on the outside) that press the plate edge; a tab in the slot pushes back
  on the slot's left wall, so the strip is squeezed. Loosen the screws to slide a striker to a new height. The roller
  rides a 45° ramp onto a flat, so there is overtravel and nothing is crushed.
- Defaults: bottom switch clicks at slide −2.5 mm (hard stop −5.3); top switch clicks at +135 mm (hard stop +142.1).
- **Needs checking:** the edge jaw needs ~10 mm free to the **left of the plate's left edge** (nothing there in the
  mesh, but verify on the machine); holding relies on clamp friction, so snug the screws well.

## Checks run
Each exported STL was intersected against the reference meshes, and tested against the full machine. Only flat face
contact remains. That is geometry only — lever travel and real carriage motion were not simulated.

## Reference meshes
`reference/*.stl` are Onefinity Journeyman part models and the full machine, downloaded for measuring; they are not
part of this work's design. Remove them (the scad previews will just show no ghost) if redistribution is a concern.
