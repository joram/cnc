# Stepper plug bracket

Holds 5 x GX16 4-pin aviation panel sockets, each with a Molex 39100-1804 screw terminal strip behind it,
and screws to plywood.

- `plug_bracket.scad` - source (`n` = socket count). F5 previews the bracket with transparent sockets and
  strips; F6 / export gives the bracket alone in print orientation
- `stl/fit_test_x1.stl` - single-socket test piece (`n=1`, `terminals=false`); print this first
- `stl/plug_bracket_x5.stl` - the bracket, 195 mm wide, 70 mm deep, 30 mm tall

Print as exported (front face on the bed), no supports. PETG is a reasonable choice.

**The GX16 dimensions are typical listing values, not measured.** Check on the fit test:

- thread passes the 16.2 mm hole (`hole_d`); if your thread has a flat, set `hole_flat` / `flat_angle`
- the nut gets enough thread through the 2.5 mm wall (`panel_t`) and fits the 23.5 mm recess
- the socket and solder cups reach no more than 18 mm behind the front face (`sock_back`)

Sockets: push through from the front, tighten the nut from behind. Solder before or after.

Terminal strips: screw towers up, two M2.5 x 16 screws each, through the outer mounting holes into the
bracket. Don't overtighten into the printed pilots.

Mount with 4 x #8 pan-head wood screws (set `csk_d` for flat heads), no longer than your plywood plus the
4 mm base.

The strip dimensions come from the TraceParts mesh of 0391001804, and nothing is test printed. That mesh
is not committed; for the preview, download it and save it as `reference/molex_0391001804.stl`.
