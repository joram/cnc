# KW12-3 limit-switch mounts — Onefinity Journeyman X-50

Parametric OpenSCAD mounts for KW12-3 roller-lever microswitches. **Not yet test-fitted on the machine.** A first print showed the switch
holes were for the wrong (larger) switch; this has been corrected. Dimensions come from the Onefinity reference meshes
in `reference/` (in metres — scale by 1000) and the Omron SS-5GL2 drawing, the pattern KW12-3 switches copy: body
19.8 × 10.2 × 6.4 mm, 2.35 mm holes 9.5 mm apart, 2.5 mm above the terminal face. Each switch takes two **M2 × 10**
screws into M2 × 4 brass heat-set inserts (3.2 mm over the knurls), pressed in from the far side of the 5 mm wall.

## Status
| Axis | Status |
|---|---|
| **X** | Designed (end-block clip) — goes on the **idle** X end block only |
| **Z top + bottom** | Designed (slide clamp with two switches + two edge-clamp strikers) |
| **Y1, Y2** | Designed (`kw12_y_endblock_mount.scad`): inner clip on each rail's idle end block, one per side (either fits either rail). The X clip does **not** fit Y. |

## Print plate: `stl/print_plate_bambu_x1.stl`
One plate (fits a 256 × 256 mm bed; printed on a Bambu H2D), 134 × 164 mm used: the X clip in both lateral variants (pick the side with
more room; printed with the face plate's front on the bed), the Z slide clamp, the two Z strikers (printed standing on the jaw/tab end, 81 mm tall), and the two Y clips (printed on
their outer wall face, plate standing up).
`stl/print_plate_bambu_x1_rev2_fixed.stl` is the reprint plate after the switch-size fix: the same parts without the two
strikers (`python3 make_print_plate.py rev2_fixed`); `stl/print_plate_bambu_x1_strikers.stl` is only the two strikers
(`python3 make_print_plate.py strikers`) and `stl/print_plate_bambu_x1_clips.stl` only the X and Y clips (`... clips`);
`stl/print_plate_bambu_x1_one_each.stl` is a test plate with one X clip, the Z clamp and one Y clip (`... one_each`).
Regenerate or trim with `python3 make_print_plate.py` (edit `PARTS`). PETG or ASA rather than PLA near a spindle.

**Anti-warp relief (for ASA):** the X clips, Y clips and Z clamp have the vertical corners of their bed face rounded
(`corner_r` = 3 mm; 2 mm on the X clip's 5 mm wall strip) and a 0.5 mm chamfer around that face (`bed_chamfer`), from
`bed_relief.scad`. It only removes material at outside corners, so fits and the clearance checks are unchanged. The
strikers have the chamfer and a 1 mm corner radius on their two feet (jaw and tab ends).
Nothing on the plate needs supports. The strikers print standing on the jaw and tab ends: lying on a side face, the
76 mm bar curled off the bed in both ASA and PLA. Standing puts the jaw and tab roots on a layer line, so tighten the
M6 screws only until the striker stops sliding. The base's 2 mm ledge past the tab is cut at 45° so it prints
unsupported. The pressure screws thread into **brass heat-set inserts** (M6 × 8 in each striker jaw, M4 × 6 in the Z clamp's front
leg), pressed in from the outside face. Captive nuts in outside pockets would be pushed out by a pressure screw. For
at least 3.3 mm of wall around the 8 mm M6 inserts the jaw is 28 mm tall (`jaw_h`, 2 mm past the bar at each end, screws 13 mm
apart) and the jaw and tab stand 4.1 mm past the back plate's back face (`jaw_back`). The M6 hole (`m6_insert_hole` = 7.5) is sized for inserts measuring 7.0 mm on the pilot and 8.0 mm over the knurls;
the M4 hole (`m4_insert_hole` = 5.8) for inserts measuring 5.4 mm and 6.0 mm. The switch mounts take M2 × 4 inserts (2.7 / 3.2 mm; `sw_insert_hole` = 3.1 where the
hole prints horizontal, 3.0 where it prints vertical), pressed in from the side away from the switch so the screw
pulls them against a 0.8 mm shoulder. The hole sizes assume a printed hole comes out 0.1-0.2 mm small; none has been
fit-tested. The slot tab is the full 24 mm striker height (it was 16 mm), which leaves the bottom striker
about 2.3 mm of downward adjustment before the tab meets the slot's rounded end.
Export STLs with `flatpak run org.openscad.OpenSCAD -o stl/<name>.stl -D ... <file>.scad`.

| File | What it is |
|---|---|
| `kw12_x50_endblock_mount.scad` | X end-block clip (`end_dir` / `side` pick the corner; use `end_dir = -1` on the idle block) |
| `kw12_y_endblock_mount.scad` | Y idle-end clip (`side` = ±1) |
| `kw12_z_slide_limits.scad` | Z top + bottom limits: slide clamp carrying two switches + two ramp strikers |
| `make_print_plate.py` | builds the combined plate STL from `stl/` |
| `bed_relief.scad` | rounded-corner + chamfered print-bed footprint used by the three mount files |
| `render_on_machine.scad` + `renders/` | the parts placed on the full machine model (see below) |
| `stl/` | exported STLs |
| `reference/` | Onefinity part meshes and the full machine (not mine; see note) |

## Parts on the full machine
`renders/machine_overview.png`, `z_axis_closeup.png`, `x_idle_end_closeup.png`, `y_idle_end_closeup.png`. The placements are
the ones in `render_on_machine.scad`; the current images were rendered in Blender from the same STLs and transforms.
Placements were found by matching the reference meshes inside `reference/onefinity_full_machine.stl`:
the X end blocks at x = 0 and x = −1423.7 (rotated 90°), the Z assembly (no rotation), and the slide, which sits
5.45 mm below its position in its reference file — i.e. at the bottom hard stop.
The parts do not intersect any machine hardware (checked by testing machine vertices against each part).

## X end-block clip
- The block's 5.08 mm through-holes at x = ±23.57, z = 73.2 / 120.35 (47.15 mm apart) are the **NEMA 23 motor mounting
  holes**. The clip bolts through them, so it only fits the **idle** end block; the motor end is occupied by the motor
  (on the machine model: motor on the x = 0 block, idle block at x = −1423.7).
- **The face plate is 13.3 mm thick** so the switch reaches far enough. The left edge of the Z back plate hits the idle
  block while the carriage is still 19.1 mm from its face, so a switch near the face would never click. The margin
  between click and stop is only about 1 mm: **check on the machine** that it clicks before the axis stops.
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
  The switch body sits in the waist, thickness along x, lever pointing at the carriage, roller at x ≈ 25.4 (inside
  both housings and the flange) and z ≈ −57. The **ball-nut flange** presses the lever (the housings are above and
  below it in z, so they miss it).
- **Travel:** the switch front is 14.9 mm in front of the end face. The switch clicks with the housings about 12.7 mm
  from the face. It only has about 1.2 mm of overtravel after that, so homing must stop promptly; the switch body
  itself would stop the flange with the housings 5.9 mm from the face.
- **Checked:** each clip against the Y rail mesh (block, boss, shafts) and against the carriage moved to 12.7, 7.2 and
  5.5 mm (checked with the earlier, larger switch body) from the face: no intersections. That is geometry only; lever travel was not simulated.
- **Needs checking on the machine:** that the nut flange really is the first thing to reach the lever; the plate and
  wall are free of other fittings on the outboard side (`side = -1` is the mirror image, for the other side); and that
  the M6 channels are open all the way through.

## Z top + bottom limits (switches ride on the slide)
The slide covers the whole bottom cap and rides on the rods, so nothing fixed can sit under it or on a rod.
Instead the switches ride **on the slide** and fixed ramp bars press them:
- **Clamp** (`z_slide_clamp`): C-clamp on the slide's plain left spindle-clamp block (x = 101.6, 27.9 × 50.8 mm,
  no holes). Two M4 pressure screws (heat-set inserts in the front leg). It slides on from the left, so
  no rod or slide disassembly. Carries two switches (bottom: roller at the top end; top: roller at the bottom end),
  so each roller trails its hinge.
- **Strikers** (`z_slide_striker_bottom/top`): ramp bars that **clamp the back plate's left edge strip** (the 6.3 mm of
  plate between its left edge, x = 86.36, and the slot, x = 92.68). The jaw and tab stand 4.1 mm past the plate's back face. An outer jaw
  carries two **M6** screws (in heat-set inserts) that press the plate edge; a tab in the slot pushes back
  on the slot's left wall, so the strip is squeezed. Loosen the screws to slide a striker to a new height. The roller
  rides a 45° ramp onto a flat, so there is overtravel and nothing is crushed.
- Defaults: bottom switch clicks at slide −2.5 mm (hard stop −5.3); top switch clicks at +135 mm (hard stop +142.1).
- **Needs checking:** the edge jaw needs ~10 mm free to the **left of the plate's left edge** (nothing there in the
  mesh, but verify on the machine); holding relies on clamp friction, so snug the screws well.

## Checks run
Against `reference/onefinity_full_machine.stl`, using dense surface samples (penetration over 0.05 mm counts), with
switch bodies and terminals included. Levers are approximated as a roller moving straight in; wiring is not modelled.

- **In place:** every clip on the print plate, the Z parts and every switch are clear.
- **Z:** clear over -5.3 to +142.1 mm. Both switches click at the design heights (-2.5 and +135), with at most 5.6 mm
  of lever deflection (limit about 6.0).
- **X:** the carriage plate presses the lever. It clicks 1.1 mm before the machine's own stop (Z back plate against
  the idle block).
- **Y:** the ball-nut flange presses the lever. It clicks 9.1 mm before the machine's own stop (flange against the
  bearing boss).

## Reference meshes
`reference/*.stl` are Onefinity Journeyman part models and the full machine, downloaded for measuring; they are not
part of this work's design. Remove them (the scad previews will just show no ghost) if redistribution is a concern.
