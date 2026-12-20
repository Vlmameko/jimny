# JIMNY JB74 RC-10 — Phase C clash and packaging report

**Scope:** axis-aligned envelope calculations and visual checks of the Phase C
OpenSCAD scene. This is not a full CSG collision test of selected hardware:
there are no purchased-part CAD models, detailed surfaces, or motion solver.
All coordinates are millimetres in the rear-axle-centred Phase C datum.

## Summary

| ID | Pair / condition | Result | Status |
|---|---|---|---|
| CL-C-001 | Axle centres and wheelbase | 225 mm base and 139.5/140.5 mm tracks are internally consistent | VERIFIED |
| CL-C-002 | Static tyres to body width envelope | Nominal side clearance is 2.75 mm front and 2.25 mm rear per side | CALCULATED from nominal tyre |
| CL-C-003 | Tyre sweep to body width at +/-25 degrees | Approximate swept lateral extent reaches about 93.2 mm from centreline, beyond the 82.25 mm body half-width by about 11 mm | ASSUMPTION; likely conflict |
| CL-C-004 | Axle/differential proxies to end crossmembers | Front and rear differential envelopes overlap the crossmember proxies at X=217.5 and X=7.5 | ASSUMPTION; proxy clash |
| CL-C-005 | Axle tubes to frame rails | Nominal vertical gap is only about 0.65 mm at rail crossings | ASSUMPTION; tolerance risk |
| CL-C-006 | Battery candidate to drivetrain | Current AABBs have no overlap; smallest lateral gap to transfer/gearbox region is 8/5 mm | ASSUMPTION; service access unverified |
| CL-C-007 | Battery extraction | 60 mm vertical display path is clear of current component proxies after body removal | ASSUMPTION; not a validated assembly path |
| CL-C-008 | Motor/gearbox/transfer to frame | No proxy collision with rails; nearby crossmember gaps are small and mounts are absent | ASSUMPTION; hardware CAD required |
| CL-C-009 | Spare wheel and total length | Spare proxy extends beyond the bumper envelope; full length with spare is not declared | ESTIMATED / TBD |
| CL-C-010 | Frame top to body-envelope lower plane | Nominal gap is about 18 mm | ASSUMPTION; body floor and mount stack are unverified |

## Calculations

### Datum and wheel layout

The legacy wheelbase-midpoint datum is transformed by `X_new=X_old+112.5`,
`Y_new=Y_old`, `Z_new=Z_old-34.65`. The rear axle centre is therefore
`[0,0,0]`; the front axle station is `X=225` and its `Z=0` placement assumes
a level static stance. The nominal road plane is `Z=-34.65`. Front and rear
wheel centres are at `Y=+/-69.75` and `+/-70.25`.

With nominal tyre width 19.5 mm, the front tyre outer width is
`139.5+19.5=159.0 mm`, leaving `(164.5-159.0)/2=2.75 mm` per side. Rear
outer width is `140.5+19.5=160.0 mm`, leaving 2.25 mm per side. Actual tyre
width, wheel offset, sidewall bulge and body surface position are unknown.

The +/-25 degree front-wheel display sweep uses a cylinder approximation.
Its projected half-width is approximately
`34.65*sin(25 deg)+9.75*cos(25 deg)=23.5 mm`. At a centre Y of 69.75 mm,
the outer extent is about 93.2 mm, versus the 82.25 mm body-envelope half-width.
This is a warning envelope only: kingpin offset and actual steering lock are TBD.

### Frame and axle proxies

The frame rails occupy X=-30…255, Y-centres +/-36, and Z=-7.65…-4.65.
The axle-tube display cylinders intersect those Y bands at each axle. Their
nominal lower surface is Z=-4.0, leaving only 0.65 mm to the top of each rail.
This margin is too small to accept without real tube/rail sections, suspension
movement, fasteners and manufacturing tolerances.

The assumed differential envelope is 40 x 42 x 26 mm, centred on each axle.
Crossmembers 01 and 04 have X ranges 4.5…10.5 and 214.5…220.5 mm and Z
range -7.65…-4.65 mm. Each overlaps the corresponding differential AABB in
X, Y and Z. These are not solved designs; move or redesign crossmembers only
after the axle and transmission hardware is selected and the user approves the
frame envelope.

The transfer proxy ends at legacy X=-40 mm, 2 mm from the adjacent
crossmember envelope; the gearbox proxy ends at X=28 mm, 4 mm from the next
crossmember. The motor proxy overlaps a crossmember in X/Y but is separated
by 7 mm in Z. These are envelope-only findings; real mounts, shafts and
clearance requirements are not included.

### Powertrain and electronics

The legacy motor, gearbox and transfer packages are reused as assumptions.
The chosen Phase C battery/ESC/receiver candidates are offset from the
drivetrain proxy volumes; the smallest planned lateral gaps are about 5 mm
from the battery to the gearbox envelope and 7 mm from the ESC to the
drivetrain envelopes. These margins do not include wires, connectors,
mounting trays, cooling or motion.

The 60 mm battery-lift ghost is free of current component AABBs, provided the
body is removed first. No battery retainer or actual access opening exists.
Motor/gearbox removal direction and tool access remain unverified.

### Body, spare and motion

The 355 mm body envelope is centred over the wheelbase midpoint only as a
packaging assumption. Its assumed lower plane comes from the legacy
`body_reference_floor_z=48 mm`; no verified body-floor datum is available.
The frame proxy top is Z=-4.65 mm, giving an 18 mm nominal gap to the lower
body envelope plane Z=13.35 mm. This is not a confirmed mount stack or fit.

The spare proxy is positioned from a visual estimate and is separate from the
355 mm bumper dimension. The resulting total overall length is not accepted
as a design dimension and remains TBD.

Wheel ghosts show +/-12 mm vertical centre travel and +/-25 degree steering.
These are display assumptions; they do not model axle arcs, shocks, links,
tyre deformation, wheel offset or collisions with real body panels. There is
no lateral axle-location link in the current candidate set.

## Required follow-up before detailed design

1. Select the real tyres, rims, front/rear axles and differentials.
2. Resolve the differential/crossmember overlaps and the 0.65 mm rail gap.
3. Confirm body envelope placement and obtain a body-floor datum.
4. Confirm battery, ESC, receiver and steering-servo models, retention and
   service routes.
5. Define complete suspension kinematics and steering sweep with actual hubs.
6. Confirm the spare mount and full vehicle length with the spare.

The corresponding assumptions and approval gate are recorded in
[`DESIGN_DECISIONS.md`](./DESIGN_DECISIONS.md).
