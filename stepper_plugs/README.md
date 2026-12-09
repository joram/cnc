# Stepper plug bracket

Holds 5 x Molex Mini-Fit Jr 39-01-2046 (DigiKey 23-0039012046-ND), each with a Molex 39100-1804 screw
terminal strip behind it, and screws to plywood.

- `plug_bracket.scad` - source (`n` = plug count, `view="mounted"` to preview with plugs)
- `stl/fit_test_x1.stl` - single-plug test piece without terminals (`n=1`, `terminals=false`); print this first
- `stl/plug_bracket_x5.stl` - the bracket, 195 mm wide, 76 mm deep, 24 mm tall

Print as exported (front face on the bed), no supports. PETG is a reasonable choice.

Terminal strips: screw towers up, two M2.5 x 16 screws each, through the outer mounting holes into the
bracket. Don't overtighten into the printed pilots.

Insert each plug from the wire (gusset) side, latch bump up, until the ears snap out.
Pins can be crimped and loaded before or after. Mount with 4 x #8 pan-head wood screws
(set `csk_d` for flat heads), no longer than your plywood plus the 4 mm base.

Fit tuning: ears don't click -> lower `panel_t` (1.4); plug rattles -> raise it (1.8);
nose is tight -> raise `nose_w` by 0.2.

Dimensions come from the TraceParts meshes of 0039012046 and 0391001804, not Molex drawings, and are
untested in print.
Those meshes are not committed; for `view="mounted"`, download them and save them as
`reference/molex_0039012046.stl` and `reference/molex_0391001804.stl`.
