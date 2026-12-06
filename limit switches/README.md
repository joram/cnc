# KW12-3 limit-switch mounts — Onefinity Journeyman X-50

Parametric OpenSCAD mounts for KW12-3 roller-lever microswitches. **None of this has been printed or
test-fitted yet.** Dimensions come from the Onefinity reference meshes in `reference/` (in metres — scale by 1000)
plus typical KW12-3 specs; verify with calipers before printing.

## Status
| Axis | Status |
|---|---|
| **X** | Designed (end-block clip) — goes on the **idle** X end block only |
| **Z top + bottom** | Designed (slide clamp with two switches + two edge-clamp strikers) |
| **Y1, Y2** | **Not designed yet.** The Y end blocks are a smaller, different shape (143.5 mm tall, ~31 mm bores) and the X clip does not fit them. See below. |

## Print plate: `stl/print_plate_bambu_x1.stl`
One Bambu Lab X1 plate (256 × 256 mm) with the five parts that exist: the X clip in both lateral variants (pick the
side with more room), the Z slide clamp, and the two Z strikers (printed standing, tallest 75.5 mm).
Regenerate or trim with `python3 make_print_plate.py` (edit `PARTS`). PETG or ASA rather than PLA near a spindle.

| File | What it is |
|---|---|
| `kw12_x50_endblock_mount.scad` | X end-block clip (`end_dir` / `side` pick the corner; use `end_dir = -1` on the idle block) |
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

## Y axis — not done
The two Y rails have a motor on the front end block of each, so a switch has to go on the far (idle) end blocks.
Those blocks are **not** the X block's shape: 101.6 wide × 58.4 deep like it, but 143.5 mm tall with ~31 mm bores
(35 mm shafts), and the carriage they work against is a 52 × 52 mm housing, not the 88 mm X carriage. I have not
measured them yet, so the X clip must not be used on Y. (An earlier version of this README said it could — that was wrong.)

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
