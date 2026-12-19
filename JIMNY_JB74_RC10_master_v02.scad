// JIMNY JB74 RC-10 - unified 1:10 master layout, concept v0.3
// This is an envelope/layout assembly, not detailed body, frame, axle or suspension CAD.
// All shared dimensions and interface candidates are loaded from one library.

include <JIMNY_JB74_RC10_parameters.scad>

$fn = layout_circle_resolution;

assert(scale_ratio > 0, "scale_ratio must be positive");
assert(body_length_to_bumpers < overall_length_with_spare,
       "Spare-wheel overall length must exceed bumper length");
assert(front_track > 0 && rear_track > 0 && wheelbase > 0,
       "Wheelbase and tracks must be positive");
assert(frame_rail_bottom_z >= factory_ground_clearance,
       "Frame lower face is below the selected ground-clearance reference");

module layout_label(id, position) {
    if (show_id_labels)
        translate(position)
            linear_extrude(height=layout_label_height)
                text(id, size=layout_label_size, halign="center", valign="center");
}

module envelope_box(id, centre, size, tint) {
    color(tint)
        translate(centre)
            cube(size, center=true);
    layout_label(id, [centre[0], centre[1],
                      centre[2] + size[2] / 2 + layout_label_offset]);
}

module wheel_proxy(id, x, y, z) {
    translate([x, y, z])
        rotate([90, 0, 0]) {
            color([0.08, 0.08, 0.08])
                cylinder(d=tyre_diameter, h=tyre_width, center=true);
            color([0.55, 0.55, 0.58])
                cylinder(d=rim_diameter, h=rim_visual_width, center=true);
        }
    layout_label(id, [x, y, z + tyre_diameter / 2 + wheel_label_offset]);
}

module axle_axis_proxy(id, x, track, z) {
    color([1, 0.55, 0.05, 0.65])
        translate([x, origin_y, z])
            rotate([90, 0, 0])
                cylinder(d=wheel_axis_marker_diameter, h=track, center=true);
    layout_label(id, [x, 0, z + axle_label_offset]);
}

module frame_layout() {
    color([0.68, 0.72, 0.76, 0.9]) {
        for (i = [0:len(frame_rail_side_signs) - 1]) {
            side = frame_rail_side_signs[i];
            translate([origin_x, origin_y + side * frame_rail_spacing / 2,
                       frame_rail_centre_z])
                cube([frame_length, frame_rail_width, frame_rail_height],
                     center=true);
            layout_label(id_frame_rails[i],
                         [origin_x, origin_y + side * frame_rail_spacing / 2,
                          frame_rail_centre_z + frame_rail_height / 2
                          + layout_label_offset]);
        }
        for (i = [0:len(frame_crossmember_positions_x) - 1]) {
            x = frame_crossmember_positions_x[i];
            translate([x, origin_y, frame_rail_centre_z])
                cube([frame_crossmember_width_x, frame_outer_width,
                      frame_rail_height], center=true);
            layout_label(id_frame_crossmembers[i],
                         [x, origin_y, frame_rail_centre_z + frame_rail_height / 2
                          + layout_label_offset]);
        }
    }
}

module body_envelope() {
    color([0.12, 0.42, 0.78, 0.75]) {
        for (y = [-body_max_width / 2 + body_envelope_edge_thickness / 2,
                   body_max_width / 2 - body_envelope_edge_thickness / 2],
             z = [body_reference_floor_z + body_envelope_edge_thickness / 2,
                  body_max_height - body_envelope_edge_thickness / 2])
            translate([origin_x, y, z])
                cube([body_length_to_bumpers, body_envelope_edge_thickness,
                      body_envelope_edge_thickness], center=true);
        for (x = [-body_length_to_bumpers / 2 + body_envelope_edge_thickness / 2,
                   body_length_to_bumpers / 2 - body_envelope_edge_thickness / 2],
             z = [body_reference_floor_z + body_envelope_edge_thickness / 2,
                  body_max_height - body_envelope_edge_thickness / 2])
            translate([x, origin_y, z])
                cube([body_envelope_edge_thickness, body_max_width,
                      body_envelope_edge_thickness], center=true);
        for (x = [-body_length_to_bumpers / 2 + body_envelope_edge_thickness / 2,
                   body_length_to_bumpers / 2 - body_envelope_edge_thickness / 2],
             y = [-body_max_width / 2 + body_envelope_edge_thickness / 2,
                   body_max_width / 2 - body_envelope_edge_thickness / 2])
            translate([x, y, body_centre_z])
                cube([body_envelope_edge_thickness, body_envelope_edge_thickness,
                      body_envelope_height - body_envelope_edge_thickness], center=true);
    }
    layout_label(id_body_envelope,
                 [origin_x, origin_y, body_max_height + body_label_offset]);
}

module spare_wheel_envelope() {
    translate([spare_tyre_centre_x, origin_y, spare_tyre_centre_z])
        rotate([0, 90, 0]) {
            color([0.08, 0.08, 0.08, 0.85])
                cylinder(d=tyre_diameter, h=tyre_width, center=true);
            color([0.58, 0.58, 0.6, 0.85])
                cylinder(d=rim_diameter, h=rim_visual_width, center=true);
        }
    layout_label(id_spare_wheel, [spare_tyre_centre_x, origin_y,
                                  spare_tyre_centre_z + tyre_diameter / 2 + wheel_label_offset]);
}

module body_mount_axis(id, x, y) {
    color([0.95, 0.8, 0.05, 0.9])
        translate([x, y, (body_mount_axis_bottom_z + body_mount_axis_top_z) / 2])
            cylinder(d=body_mount_axis_marker_diameter,
                     h=body_mount_axis_top_z - body_mount_axis_bottom_z,
                     center=true);
    layout_label(id, [x, y, body_mount_axis_top_z + mount_label_offset]);
}

module candidate_point(id, point, tint=[1, 0.08, 0.08]) {
    color(tint)
        translate(point)
            sphere(d=suspension_candidate_marker_diameter);
    layout_label(id, [point[0], point[1], point[2] + suspension_label_offset]);
}

module suspension_layout_candidates() {
    for (i = [0:len(front_link_frame_candidates) - 1]) {
        candidate_point(id_front_link_frame_candidates[i],
                        front_link_frame_candidates[i], [1, 0.15, 0.12]);
        candidate_point(id_front_link_axle_candidates[i],
                        front_link_axle_candidates[i], [1, 0.55, 0.08]);
        candidate_point(id_rear_link_frame_candidates[i],
                        rear_link_frame_candidates[i], [0.85, 0.1, 0.2]);
        candidate_point(id_rear_link_axle_candidates[i],
                        rear_link_axle_candidates[i], [0.95, 0.45, 0.1]);
    }
}

module wheel_layout() {
    wheel_proxy(id_wheels_front[0], front_axle_x,
                front_wheel_centres_y[0], front_wheel_z);
    wheel_proxy(id_wheels_front[1], front_axle_x,
                front_wheel_centres_y[1], front_wheel_z);
    wheel_proxy(id_wheels_rear[0], rear_axle_x,
                rear_wheel_centres_y[0], rear_wheel_z);
    wheel_proxy(id_wheels_rear[1], rear_axle_x,
                rear_wheel_centres_y[1], rear_wheel_z);
}

module visual_references() {
    if (show_ground_reference)
        color([0.68, 0.68, 0.68, 0.22])
            translate([origin_x, origin_y, ground_z - ground_reference_thickness / 2])
            cube([overall_length_with_spare + ground_reference_margin,
                  body_max_width + ground_reference_margin,
                  ground_reference_thickness],
                     center=true);
    color([0.9, 0.08, 0.08, 0.65])
        translate([origin_x, origin_y, body_max_height / 2])
            cube([centreline_marker_width, centreline_marker_width, body_max_height],
                 center=true);
    layout_label(id_origin_datum, [origin_x, origin_y, ground_z + datum_label_offset]);
}

module master_layout_assembly() {
    visual_references();
    if (show_body_envelope) body_envelope();
    if (show_frame_envelope) frame_layout();
    if (show_wheels) wheel_layout();
    if (show_axle_axis_markers) {
        axle_axis_proxy(id_axle_front_axis, front_axle_x, front_track, front_wheel_z);
        axle_axis_proxy(id_axle_rear_axis, rear_axle_x, rear_track, rear_wheel_z);
    }
    if (show_body_mount_axes)
        for (i = [0:len(body_mount_x_positions) - 1],
             j = [0:len(body_mount_y_positions) - 1])
            body_mount_axis(body_mount_ids[i * len(body_mount_y_positions) + j],
                            body_mount_x_positions[i], body_mount_y_positions[j]);
    if (show_suspension_candidates) suspension_layout_candidates();
    if (show_powertrain_envelopes) {
        envelope_box(id_motor, motor_centre, motor_envelope, [0.88, 0.32, 0.12, 0.78]);
        envelope_box(id_gearbox, gearbox_centre, gearbox_envelope, [0.9, 0.55, 0.08, 0.75]);
        envelope_box(id_transfer, transfer_centre, transfer_envelope, [0.82, 0.25, 0.1, 0.78]);
    }
    if (show_electronics_envelopes) {
        envelope_box(id_battery, battery_centre, battery_envelope, [0.15, 0.72, 0.28, 0.8]);
        envelope_box(id_esc, esc_centre, esc_envelope, [0.1, 0.7, 0.75, 0.8]);
        envelope_box(id_receiver, receiver_centre, receiver_envelope, [0.18, 0.55, 0.88, 0.8]);
    }
    spare_wheel_envelope();
}

scale([layout_scale_factor, layout_scale_factor, layout_scale_factor])
    master_layout_assembly();
