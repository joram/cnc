# Stepper plug bracket

Holds 5 x Molex Mini-Fit Jr 39-01-2046 (DigiKey 23-0039012046-ND) and screws to plywood.

- `plug_bracket.scad` - source (`n` = plug count, `view="mounted"` to preview with plugs)
- `stl/fit_test_x1.stl` - single-plug test piece; print this first
- `stl/plug_bracket_x5.stl` - the bracket, 135 x 30 mm footprint

Print as exported (front face on the bed), no supports. PETG is a reasonable choice.

Insert each plug from the wire (gusset) side, latch bump up, until the ears snap out.
Pins can be crimped and loaded before or after. Mount with 4 x #8 pan-head wood screws
(set `csk_d` for flat heads), no longer than your plywood plus the 4 mm base.

Fit tuning: ears don't click -> lower `panel_t` (1.4); plug rattles -> raise it (1.8);
nose is tight -> raise `nose_w` by 0.2.

Dimensions come from the TraceParts mesh of 0039012046, not a Molex drawing, and are untested in print.
That mesh is not committed; for `view="mounted"`, download it and save it as `reference/molex_0039012046.stl`.
