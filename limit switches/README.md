# KW12-3 limit-switch mounts — Onefinity Journeyman X-50

Parametric OpenSCAD mounts for KW12-3 roller-lever microswitches. **None of this has been printed or
test-fitted yet.** Dimensions come from the Onefinity reference meshes in `reference/` (in metres — scale by 1000)
plus typical KW12-3 specs; verify with calipers before printing.

## Print everything: `stl/print_plate_bambu_x1.stl`
One Bambu Lab X1 plate (256 × 256 mm; the parts use 131 × 133 mm, tallest 75.5 mm — the two strikers print standing) with all seven parts in print
orientation: 4 end-block clips (X and Y, one per corner), the Z slide clamp, and the two Z strikers.
Regenerate or trim with `python3 make_print_plate.py` (edit `PARTS`). PETG or ASA rather than PLA near a spindle.

| File | What it is |
|---|---|
| `kw12_x50_endblock_mount.scad` | X **and Y** end-block clip (`end_dir` / `side` pick the corner) |
| `kw12_z_slide_limits.scad` | Z top + bottom limits: slide clamp carrying two switches + two ramp strikers |
| `make_print_plate.py` | builds the combined plate STL from `stl/` |
| `stl/` | exported STLs (4 clips, clamp, 2 strikers, plate) |
| `reference/` | Onefinity part meshes used for measuring and clearance checks (not mine; see note) |

## X / Y end-block clip
- Bolts through the block's long 5.08 mm holes (x = ±23.57, z = 73.2 / 120.35) — you supply long screws (~M5 / #10).
- Switch on the wall's outer face, lever side facing the carriage, so the carriage deflects the lever the way it is built to move.
- Raised to z = 134.8 so the lever meets the carriage where it is full width (88 mm; only ~56 mm at its waist).
- The Y end blocks are the same shape, so the same clip fits; the Y carriage profile is **unverified**
  (if it is narrower, change `sw_z` and re-export).
- Block shoulder width (x = ±28.6) is from a render, good to about ±0.2 mm.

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
- Rod collars from an earlier iteration were dropped: they cost ~10 mm of Z travel and had to be threaded over a rod.
- **Needs checking:** the edge jaw needs ~10 mm free to the **left of the plate's left edge** (nothing there in the
  mesh, but verify on the machine); holding relies on clamp friction, so snug the screws well. Slide Z heights are
  assumed to match the Z assembly STL (the x/y offset of +14.69 / +6.52 is corrected).

## Checks run
Each exported STL was intersected against the reference meshes (X block; Z assembly; slide at −5.3 … +142.1 mm).
Only flat face contact remains. That is geometry only — lever travel and real carriage motion were not simulated.

## Reference meshes
`reference/*.stl` are Onefinity Journeyman part models downloaded for measuring; they are not part of this
work's design. Remove them (the scad previews will just show no ghost) if redistribution is a concern.
