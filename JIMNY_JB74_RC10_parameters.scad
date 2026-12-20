// JIMNY JB74 RC-10 - shared master-layout parameters, concept v0.3
// Units: millimetres at the 1:10 baseline. One source of truth for the layout.
// The assembly scales this baseline by 10/scale_ratio.
// Values marked "assumption" are packaging placeholders, not approved interfaces.
// Sources: Suzuki UK 2018 catalogue, exterior dimensions page;
// Suzuki Japan JB74W specification PDF (comparison only; dimensions differ).

/* [Project] */
scale_ratio = 10;

/* [Coordinate system] */
// +X forward, +Y vehicle left, +Z upward; ground contact plane Z=0.
origin_x = 0;
origin_y = 0;
ground_z = 0;

/* [Vehicle reference dimensions - UK specification scaled 1:10] */
body_length_to_bumpers = 348;
overall_length_with_spare = 364.5;
body_max_width = 164.5;
body_max_height = 172.5;
wheelbase = 225;
front_track = 139.5;
rear_track = 140.5;
factory_ground_clearance = 210 / 10;

/* [Tyre and wheel - nominal scaled 195/80 R15] */
tyre_section_width_full_size = 195;
tyre_aspect_ratio = 80;
rim_diameter_full_size_in = 15;
tyre_diameter = (rim_diameter_full_size_in * 25.4
                 + 2 * tyre_section_width_full_size * tyre_aspect_ratio / 100)
                / 10;
tyre_width = tyre_section_width_full_size / 10;
rim_diameter = rim_diameter_full_size_in * 25.4 / 10;
rim_visual_width = 8; // assumption; display envelope only
wheel_axis_marker_diameter = 3; // visual marker only; not an axle component

/* [Wheel datums] */
wheelbase_half = wheelbase / 2;
front_axle_x = origin_x + wheelbase_half;
rear_axle_x = origin_x - wheelbase_half;
front_wheel_z = ground_z + tyre_diameter / 2;
rear_wheel_z = ground_z + tyre_diameter / 2;
front_wheel_centres_y = [-front_track / 2, front_track / 2];
rear_wheel_centres_y = [-rear_track / 2, rear_track / 2];

/* [Body envelope - packaging reference, not body surfaces] */
body_reference_floor_z = 48; // assumption carried from the concept side profile
body_centre_z = (body_reference_floor_z + body_max_height) / 2;
body_envelope_height = body_max_height - body_reference_floor_z;
spare_tyre_centre_x = body_length_to_bumpers / 2
                      - overall_length_with_spare + tyre_width / 2;
spare_tyre_centre_z = 110; // assumption; spare-wheel position is not measured

/* [Frame envelope - concept only, not a designed chassis] */
frame_length = 285; // assumption
frame_rail_spacing = 72; // rail centre-to-centre; assumption
frame_rail_width = 8; // assumption
frame_rail_height = 3; // assumption
frame_rail_bottom_z = factory_ground_clearance + 6; // assumption: 6 mm above scaled factory clearance
frame_rail_centre_z = frame_rail_bottom_z + frame_rail_height / 2;
frame_crossmember_width_x = 6; // assumption
frame_crossmember_positions_x = [-105, -35, 35, 105]; // assumptions
frame_outer_width = frame_rail_spacing + frame_rail_width;
frame_rail_side_signs = [-1, 1];

/* [Body-to-frame candidate interfaces] */
body_mount_x_positions = [-65, 65]; // assumption inherited from concept v0.2
body_mount_y_positions = [-frame_rail_spacing / 2, frame_rail_spacing / 2];
body_mount_axis_bottom_z = frame_rail_bottom_z - 1;
body_mount_axis_top_z = 60; // assumption; axis marker only, no fastener model
body_mount_ids = ["BODY-MOUNT-RR", "BODY-MOUNT-RL",
                  "BODY-MOUNT-FR", "BODY-MOUNT-FL"];

/* [Suspension interface candidates - not approved pivot coordinates] */
// Two lower-link candidates and one upper-link candidate per axle.
// Lateral axle location/control links are intentionally not defined.
front_link_frame_candidates = [
    [78, -24, frame_rail_bottom_z + frame_rail_height],
    [78,  24, frame_rail_bottom_z + frame_rail_height],
    [94,   0, 40]
];
front_link_axle_candidates = [
    [front_axle_x, -24, 30],
    [front_axle_x,  24, 30],
    [front_axle_x,   0, 41]
];
rear_link_frame_candidates = [
    [-78, -24, frame_rail_bottom_z + frame_rail_height],
    [-78,  24, frame_rail_bottom_z + frame_rail_height],
    [-94,   0, 40]
];
rear_link_axle_candidates = [
    [rear_axle_x, -24, 30],
    [rear_axle_x,  24, 30],
    [rear_axle_x,   0, 41]
];
suspension_candidate_marker_diameter = 3;

/* [Powertrain and electronics envelopes - unselected hardware assumptions] */
motor_centre = [48, 0, 54];
motor_envelope = [30, 36, 34];
gearbox_centre = [6, 0, 41];
gearbox_envelope = [44, 36, 28];
transfer_centre = [-52, 0, 36];
transfer_envelope = [24, 30, 18];
battery_centre = [-104, 0, 50];
battery_envelope = [60, 34, 18];
esc_centre = [-20, 28, 50];
esc_envelope = [24, 20, 12];
receiver_centre = [-55, -26, 52];
receiver_envelope = [22, 18, 10];

/* [Component identifiers] */
id_origin_datum = "DAT-004";
id_body_envelope = "BODY-ENV";
id_spare_wheel = "WHL-SPARE";
id_wheels_front = ["WHL-FR", "WHL-FL"];
id_wheels_rear = ["WHL-RR", "WHL-RL"];
id_axle_front_axis = "AXL-001-AXIS";
id_axle_rear_axis = "AXL-002-AXIS";
id_frame_rails = ["CHS-001-R", "CHS-001-L"];
id_frame_crossmembers = ["CHS-002-01", "CHS-002-02",
                         "CHS-002-03", "CHS-002-04"];
id_front_link_frame_candidates = ["SUS-F-FRAME-1", "SUS-F-FRAME-2",
                                  "SUS-F-FRAME-3"];
id_front_link_axle_candidates = ["SUS-F-AXLE-1", "SUS-F-AXLE-2",
                                 "SUS-F-AXLE-3"];
id_rear_link_frame_candidates = ["SUS-R-FRAME-1", "SUS-R-FRAME-2",
                                 "SUS-R-FRAME-3"];
id_rear_link_axle_candidates = ["SUS-R-AXLE-1", "SUS-R-AXLE-2",
                                "SUS-R-AXLE-3"];
id_motor = "DRV-MOTOR";
id_gearbox = "DRV-GEARBOX";
id_transfer = "DRV-TRANSFER";
id_battery = "ELC-BATTERY";
id_esc = "ELC-ESC";
id_receiver = "ELC-RX";

/* [Display geometry - not vehicle part dimensions] */
layout_circle_resolution = 36;
layout_label_size = 3.2;
layout_label_height = 0.25;
layout_label_offset = 1.5;
wheel_label_offset = 2;
axle_label_offset = 4;
mount_label_offset = 2;
suspension_label_offset = 3;
body_label_offset = 4;
datum_label_offset = 2;
body_envelope_edge_thickness = 1.2;
body_mount_axis_marker_diameter = 1.5;
centreline_marker_width = 1;
ground_reference_thickness = 1;
ground_reference_margin = 20;
layout_scale_factor = 10 / scale_ratio;
show_body_envelope = true;
show_frame_envelope = true;
show_wheels = true;
show_axle_axis_markers = true;
show_body_mount_axes = true;
show_suspension_candidates = true;
show_powertrain_envelopes = true;
show_electronics_envelopes = true;
show_id_labels = false;
show_ground_reference = false;

/* [Phase C - reference basis and provisional packaging] */
// The v0.3 library remains in its wheelbase-midpoint coordinate frame.
// Phase C applies this derived transform so the rear axle centre is [0,0,0].
phase_c_x_datum_shift = -rear_axle_x;
phase_c_z_datum_shift = -rear_wheel_z;

// User-approved Japanese catalogue target for the Phase C body envelope.
// These do not replace the legacy UK values used by earlier body files.
// Phase C intentionally does not consume legacy overall_length_with_spare.
phase_c_body_length_to_bumpers = 355;
phase_c_body_max_height = 173;

// Display-only/provisional envelopes; no hardware model has been selected.
phase_c_differential_envelope = [40, 42, 26]; // ASSUMPTION
phase_c_axle_tube_diameter = 8; // ASSUMPTION
phase_c_driveshaft_display_diameter = 2; // visual centerline only
phase_c_servo_envelope = [35, 20, 20]; // ASSUMPTION
phase_c_servo_centre_legacy = [77.5, -35, 65]; // ASSUMPTION
phase_c_battery_centre_legacy = [-32.5, 40, 50]; // ASSUMPTION
phase_c_battery_service_lift = 60; // ASSUMPTION, body-off removal path
phase_c_esc_centre_legacy = [-2.5, -35, 50]; // ASSUMPTION
phase_c_receiver_centre_legacy = [-42.5, -38, 52]; // ASSUMPTION
phase_c_spare_tyre_centre_legacy = [-182.5, 0, 110]; // ESTIMATED from side/rear references
phase_c_steering_angle_assumption = 25; // degrees; sweep visualization only
phase_c_wheel_travel_assumption = 12; // mm each way; sweep visualization only
phase_c_link_display_diameter = 0.8; // visual centerline only

phase_c_id_origin = "DAT-REAR-AXLE";
phase_c_id_front_diff = "DIF-F-ENV";
phase_c_id_rear_diff = "DIF-R-ENV";
phase_c_id_front_axle_envelope = "AXL-F-ENV";
phase_c_id_rear_axle_envelope = "AXL-R-ENV";
phase_c_id_steering_servo = "STR-SERVO-ENV";
phase_c_id_battery_service = "BATTERY-BODY-OFF-LIFT";
phase_c_id_front_shaft_route = "DRV-SHAFT-F-CENTERLINE";
phase_c_id_rear_shaft_route = "DRV-SHAFT-R-CENTERLINE";
phase_c_id_front_steer_sweep = "MOT-F-STEER-SWEEP";
phase_c_id_front_travel_sweep = "MOT-F-TRAVEL-SWEEP";
phase_c_id_rear_travel_sweep = "MOT-R-TRAVEL-SWEEP";

/* [Phase C - display] */
phase_c_show_axle_envelopes = true;
phase_c_show_motion_envelopes = true;
phase_c_show_service_envelopes = true;
phase_c_show_spare_wheel = true;
