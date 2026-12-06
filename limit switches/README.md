# KW12-3 limit-switch mounts — Onefinity Journeyman X-50

Parametric OpenSCAD mounts for KW12-3 roller-lever microswitches. **None of this has been printed or
test-fitted yet.** Dimensions come from the Onefinity reference meshes in `reference/` (which are in
metres — scale by 1000) plus typical KW12-3 specs; verify with calipers before printing.

| File | What it is |
|---|---|
| `kw12_x50_endblock_mount.scad` | X-axis clip for the shaft end block (`end_dir` / `side` pick the corner) |
| `kw12_z_mount.scad` | Z-axis top (home) limit: collar on a 16 mm rod, switch beside it (`rod = "L"` or `"R"`) |
| `stl/` | Exported STLs (4 X-axis corners, 2 Z-axis rods) |
| `print_plate_bambu_x1.scad` / `stl/print_plate_bambu_x1.stl` | One 256 × 256 mm plate (Bambu X1) with all six parts in print orientation: 4 X/Y end-block clips (one per corner, no supports) and 2 Z top-limit collars (collar flat on the bed). Delete lines in the scad to print fewer. Largest part height is 20.5 mm. |
| `reference/` | Onefinity part meshes used for measuring and clearance checks (not mine; see note) |

## X-axis end-block clip
- Bolts through the block's long 5.08 mm holes (x = ±23.57, z = 73.2 / 120.35) — you supply long screws (~M5 / #10).
- Switch on the wall's outer face, button/lever side facing the carriage, so the carriage pushes the lever the way it is built to move.
- Raised to z = 134.8 so the lever meets the carriage where it is full width (88 mm; only ~56 mm at its waist).
- Block shoulder width (x = ±28.6) is from a render, good to about ±0.2 mm.

## Y axis
The Y end blocks are the same shape as the X ones, so the X end-block clip (`kw12_x50_endblock_mount.scad`,
`stl/x50_endblock_*`) mounts on them unchanged — use whichever of the four corners lands at the end you home to.
One thing is unverified: the lever height (`sw_z = 134.8`) assumes the carriage that pushes it has the X carriage's
profile (88 mm wide at the shaft levels, ~56 mm at its waist). If the Y carriage is narrower, change `sw_z` and re-export.

## Z-axis top limit
- Collar sits directly under the top cap and the switch hangs beside it, roller down onto the slide's ball-nut plate.
- Slide rises until its flange top is ~10 mm short of the cap at the hard stop (switch triggers ~7 mm earlier).
  `maximize_travel = false` + `trigger_z` lets you trade travel for a different trigger height.
- Assumes the slide STL's z heights match the Z assembly STL (x/y are offset by +14.69 / +6.52 and are corrected).
- Only the top (Z+) limit exists so far; there is no bottom (Z-) limit.

## Checks run
Each exported STL was intersected against the reference meshes (block / assembly / slide at its hard-stop
height). Only flat face contact remains. That is geometry only — carriage and lever travel were not simulated.

## Reference meshes
`reference/*.stl` are Onefinity Journeyman part models downloaded for measuring; they are not part of this
work's design. Remove them (the scad previews will just show no ghost) if redistribution is a concern.
