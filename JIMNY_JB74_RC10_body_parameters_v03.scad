// Body-specific parameters for JIMNY JB74 RC-10, concept v0.3.
// Global dimensions and wheel datums are inherited from the master library.
// Surface control points and print fits are estimates from supplied references.
include <JIMNY_JB74_RC10_parameters.scad>

body_shell_width = 146; // estimate; base body width excluding arch flares
body_wall_thickness = 1.6; // print trial required
body_panel_clearance = 0.35; // print/material dependent
body_arch_radius = 40; // estimate from supplied orthographic view
body_flare_radial_width = 6;
body_flare_thickness = body_max_width / 2 - (body_shell_width / 2 - 1);
body_flare_y = body_shell_width / 2 - 1 + body_flare_thickness / 2;
body_flare_clip_min_z = body_reference_floor_z - 1; // estimated lower edge at rocker
body_flare_clip_max_z = ground_z + tyre_diameter / 2
                        + body_arch_radius + body_flare_radial_width + 1;
body_front_panel_joint_x = 58; // estimated seam at lower A-pillar datum
body_rear_panel_joint_x = -70; // estimated door/rear-quarter seam
body_mirror_center_x = body_front_panel_joint_x - 15; // estimated at A-pillar
body_mirror_center_z = 137; // estimated from side reference
body_front_end_x = body_length_to_bumpers / 2 - 9;
body_rear_end_x = -body_length_to_bumpers / 2 + 9;
body_joint_overlap = 0.5; // boolean overlap at adjoining CAD surfaces, not print clearance
body_hood_half_width = 63; // estimate from the supplied top view
body_hood_rear_x = body_front_panel_joint_x;
body_hood_front_x = body_front_end_x;
body_hood_rear_z = 115.5; // estimated cowl/hood contact datum
body_hood_front_z = 112.5; // estimated hood/front-fascia contact datum
body_fender_deck_outer_y = body_shell_width / 2 - body_wall_thickness / 2;
body_front_grille_x = body_front_end_x + 0.6 - body_joint_overlap;
body_roof_width = body_shell_width;
body_roof_front_x = 18;
body_roof_rear_x = -151;
body_roof_thickness = 1.6;
body_roof_front_corner_cut = 1;
body_door_top_z = body_max_height - body_roof_thickness + body_joint_overlap;
body_door_window_top_z = body_door_top_z - 3;
body_front_face_center_z = 95; // estimated from front orthographic reference
body_front_face_height = 40;
body_tailgate_lower_top_z = 140; // estimated rear-side profile break
body_tailgate_bottom_x = body_rear_end_x;
body_tailgate_bottom_z = body_reference_floor_z;
body_tailgate_roof_overlap = 2; // CAD engagement under roof, not a print clearance
body_tailgate_top_x = body_roof_rear_x + body_tailgate_roof_overlap;
body_tailgate_top_z = body_max_height - body_roof_thickness / 2;
body_tailgate_upper_dx = body_tailgate_top_x - body_tailgate_bottom_x;
body_tailgate_upper_dz = body_tailgate_top_z - body_tailgate_lower_top_z;
body_tailgate_upper_length = sqrt(body_tailgate_upper_dx * body_tailgate_upper_dx
                                  + body_tailgate_upper_dz * body_tailgate_upper_dz);
body_tailgate_upper_angle = atan(body_tailgate_upper_dx / body_tailgate_upper_dz);
body_tailgate_upper_center_x = (body_tailgate_bottom_x + body_tailgate_top_x) / 2;
body_tailgate_upper_center_z = (body_tailgate_lower_top_z + body_tailgate_top_z) / 2;
function body_tailgate_x_at_z(z) =
    body_tailgate_bottom_x
    + body_tailgate_upper_dx
      * (z - body_tailgate_lower_top_z) / body_tailgate_upper_dz;
body_windshield_half_width = body_hood_half_width;
body_windshield_top_x = body_roof_front_x;
body_windshield_top_z = body_max_height - body_roof_thickness;
body_windshield_bottom_x = body_hood_rear_x;
body_windshield_bottom_z = body_hood_rear_z;
body_windshield_pillar_bead_size = [2, 1, body_roof_thickness];
body_floor_length = 300; // packaging estimate
body_floor_thickness = 2;
body_floor_width = body_shell_width - 2 * body_wall_thickness;
body_mount_pad_size = 12; // candidate interface; verify against metal frame
body_mount_pad_thickness = 4;
body_mount_hole_diameter = 3.2; // inherited provisional concept value
body_roof_support_x_positions = [-120, -30]; // candidate, inherited from v0.1
body_roof_support_y_positions = [-45, 45]; // candidate, inherited from v0.1
body_roof_support_size = [12, 12, 3]; // hidden reinforcement only; no holes
body_roof_bonder_size = [157, 2, 3]; // hidden adhesive rail; print-fit trial required
body_seam_backer_size = [8, 2, 12]; // adhesive backer, print-fit trial required
body_front_bumper_width = 145; // estimate, bounded by master body envelope
body_rear_bumper_width = 145; // estimate, bounded by master body envelope
body_glazing_thickness = 0.5; // material/process trial required
body_glazing_fit_clearance = 0.25; // estimated; verify with selected glazing process
body_tailgate_thickness = 2.4; // estimate
body_tailgate_width = 126;
body_tailgate_window_width = 82; // opening dimensions; estimate
body_tailgate_window_height = 28; // fitted to the sloped upper door section
body_tailgate_window_upper_margin = 1.5;
body_tailgate_window_center_x =
    body_tailgate_top_x
    - sin(body_tailgate_upper_angle)
      * (body_tailgate_window_upper_margin + body_tailgate_window_height / 2);
body_tailgate_window_center_z =
    body_tailgate_top_z
    - cos(body_tailgate_upper_angle)
      * (body_tailgate_window_upper_margin + body_tailgate_window_height / 2);
body_rear_glass_width = body_tailgate_window_width
                        - 2 * body_glazing_fit_clearance;
body_rear_glass_height = body_tailgate_window_height
                         - 2 * body_glazing_fit_clearance;

// Side outline traced approximately from the supplied orthographic view.
// Points are [X,Z] in vehicle coordinates; +X is forward.
body_side_profile_points = [
    [body_front_end_x, body_reference_floor_z],
    [body_front_end_x, 104],
    [body_front_end_x - 3, 110],
    [58, 115],
    [25, 164],
    [18, body_max_height],
    [-150, body_max_height],
    [body_tailgate_x_at_z(166), 166],
    [body_rear_end_x, body_tailgate_lower_top_z],
    [body_rear_end_x, body_reference_floor_z]
];

// Front-fender region follows the angled front edge of the static door.
body_front_panel_region_points = [
    [body_front_panel_joint_x - 3 + body_panel_clearance / 2,
     body_reference_floor_z],
    [body_front_end_x + 3, body_reference_floor_z],
    [body_front_end_x + 3, body_max_height + 8],
    [body_front_panel_joint_x - 32 + body_panel_clearance / 2,
     body_max_height + 8],
    [body_front_panel_joint_x - 32 + body_panel_clearance / 2, 161],
    [body_front_panel_joint_x - 28 + body_panel_clearance / 2,
     body_door_top_z - 3],
    [body_front_panel_joint_x + body_panel_clearance / 2, 114]
];

// Squared-round wheel arch contour relative to the wheel centre [X,Z].
// The lower points extend below the body floor so the arch remains open.
body_arch_profile_points = [
    [-body_arch_radius, -(body_arch_radius + 10)],
    [-body_arch_radius, -8],
    [-body_arch_radius * 0.95, body_arch_radius * 0.325],
    [-body_arch_radius * 0.825, body_arch_radius * 0.675],
    [-body_arch_radius * 0.625, body_arch_radius * 0.875],
    [-body_arch_radius * 0.375, body_arch_radius * 0.975],
    [-body_arch_radius * 0.2, body_arch_radius],
    [body_arch_radius * 0.2, body_arch_radius],
    [body_arch_radius * 0.375, body_arch_radius * 0.975],
    [body_arch_radius * 0.625, body_arch_radius * 0.875],
    [body_arch_radius * 0.825, body_arch_radius * 0.675],
    [body_arch_radius * 0.95, body_arch_radius * 0.325],
    [body_arch_radius, -8],
    [body_arch_radius, -(body_arch_radius + 10)]
];

body_door_outline_points = [
    [body_front_panel_joint_x - 3 - body_panel_clearance / 2,
     body_reference_floor_z],
    [body_front_panel_joint_x - body_panel_clearance / 2, 114],
    [body_front_panel_joint_x - 28 - body_panel_clearance / 2,
     body_door_top_z - 3],
    [body_front_panel_joint_x - 32 - body_panel_clearance / 2,
     body_door_top_z],
    [-66, body_door_top_z],
    [body_rear_panel_joint_x + body_panel_clearance / 2,
     body_door_top_z - 3],
    [body_rear_panel_joint_x + body_panel_clearance / 2, 56],
    [-63, body_reference_floor_z]
];

body_front_door_window_points = [
    [25, body_door_window_top_z - 2],
    [53, 121],
    [-63, 121],
    [-63, body_door_window_top_z - 2],
    [-60, body_door_window_top_z],
    [20, body_door_window_top_z]
];

body_rear_quarter_window_points = [
    [-76, 157],
    [-145, 157],
    [-149, 122],
    [-77, 120]
];

