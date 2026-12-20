# JIMNY JB74 RC-10 — Phase C design decisions

Status definitions: `VERIFIED` is directly sourced or calculated from a
verified dimension; `ESTIMATED` is interpreted from reference imagery;
`ASSUMPTION` is a packaging proposal; `TBD` has no defensible value yet.

## Decisions and constraints

| ID | Topic | Current decision | Status | Basis / consequence |
|---|---|---|---|---|
| DD-C-001 | Coordinate origin | Rear axle centre is `[0,0,0]`; +X forward, +Y vehicle-left, +Z up | VERIFIED | Explicit Phase C instruction. Scene transforms legacy coordinates by `[+112.5, 0, -34.65]`; existing v0.3 values are not rewritten. |
| DD-C-002 | Scale and body dimensions | 1:10; bumper length 355 mm; width 164.5 mm; height 173 mm | VERIFIED | User-approved Japanese catalogue basis. The body is a bounding envelope only. |
| DD-C-003 | Wheel layout | Wheelbase 225 mm; front/rear track 139.5/140.5 mm; nominal tyre 69.3 x 19.5 mm | VERIFIED / ESTIMATED | Catalogue labels and nominal 195/80 R15 calculation. Actual RC tyres, rims, offsets and loaded radius remain TBD. |
| DD-C-004 | Body envelope location | Centre the 355 mm bumper envelope on the wheelbase midpoint; use legacy floor datum Z=48 mm | ASSUMPTION | No confirmed body-to-axle datum or body-floor measurement. These values place the envelope only. |
| DD-C-005 | Metal-frame envelope | Retain the prior 285 x 80 mm rail layout and 4 crossmember stations for review | ASSUMPTION | Existing concept values; clash report identifies conflicts. No frame section or final rail geometry is designed. |
| DD-C-006 | Axle/differential proxies | Show axle centrelines and provisional 40 x 42 x 26 mm differential envelopes | ASSUMPTION | No axle or differential model selected. Proxies are not functional bridges or mounts. |
| DD-C-007 | Powertrain arrangement | Reuse existing motor, gearbox and transfer bounding boxes in the shared parameter library | ASSUMPTION | Component make/model and interfaces are unknown; blocks are not mechanical parts. |
| DD-C-008 | Battery and electronics | Candidate battery `[80,40,15.35]`; ESC `[110,-35,15.35]`; receiver `[70,-38,17.35]` | ASSUMPTION | New packaging candidates intended to avoid current drivetrain envelopes. Battery is laterally offset; CG and retention require review. |
| DD-C-009 | Steering | Show a servo envelope at `[190,-35,30.35]`; use +/-25 degrees only for a display sweep | ASSUMPTION | Servo, steering knuckles, linkage and actual lock are unselected. No linkage geometry is claimed. |
| DD-C-010 | Suspension motion | Show +/-12 mm vertical wheel-centre ghosts and inherited candidate link centre-lines | ASSUMPTION | Illustrative review range only. It is not a spring/shock stroke or validated axle trajectory. |
| DD-C-011 | Spare wheel | Show a separate 69.3 x 19.5 mm proxy at estimated centre `[-70,0,75.35]` | ESTIMATED | Interpreted from the approved side/rear reference. Do not treat its placement or resulting total vehicle length as confirmed. Legacy UK `overall_length_with_spare=364.5` is not used by the Phase C scene. |
| DD-C-012 | Body and suspension mounts | Retain four body-mount axes and inherited suspension-point candidates as markers | ASSUMPTION | No brackets, fasteners, mating surfaces, lateral links or load paths are designed. |

## Open decisions for engineering review

1. Approve or revise the body envelope position relative to the rear axle, especially the assumed floor level.
2. Select actual tyre/rim and axle assemblies; confirm hub centre, offset, axle width and differential location.
3. Approve the frame envelope and move crossmembers clear of the axle/differential proxies.
4. Approve the candidate motor/gearbox/transfer positions only after real hardware CAD is available.
5. Approve or revise the battery location and body-off extraction direction; select its actual type and mass.
6. Define the axle-locating architecture, including lateral location, shock/spring locations and travel.
7. Select steering hardware and confirm steering lock, kingpin axis, linkage path and wheel/body clearance.
8. Confirm the spare-wheel mount position and full length with spare; this dimension remains explicitly TBD.
9. Define real body-to-frame interfaces only after the body floor and frame hardware are agreed.

## Gate

This package is for review of layout, not release for construction. Do not proceed
to detailed frame, axle, suspension, steering or body-mount design until the
user approves the items listed in the Phase C control point in `MASTER_LAYOUT.md`.
