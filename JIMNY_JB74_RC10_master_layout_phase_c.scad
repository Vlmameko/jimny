// JIMNY JB74 RC-10 - Phase C master layout, packaging model only.
// Proxies and candidate links are not production geometry or selected hardware.

include <JIMNY_JB74_RC10_parameters.scad>

$fn = layout_circle_resolution;

assert(scale_ratio > 0, "scale_ratio must be positive");
assert(phase_c_body_length_to_bumpers > wheelbase,
       "Body bumper length must exceed the wheelbase");
assert(phase_c_body_max_height > body_reference_floor_z,
       "Body envelope height must exceed its assumed floor datum");
assert(phase_c_x_datum_shift == wheelbase / 2,
       "Phase C X transform must place the rear axle at X=0");
assert(phase_c_z_datum_shift == -tyre_diameter / 2,
       "Phase C Z transform must place the rear axle at Z=0");

module layout_label(id, position) {
    if (show_id_labels)
        translate(position)
            linear_extrude(height=layout_label_height)
                text(id, size=layout_label_size, halign="center", valign="center");
}

module solid_box(id, centre, size, tint) {
    color(tint)
        translate(centre)
            cube(size, center=true);
    layout_label(id, [centre[0], centre[1], centre[2] + size[2] / 2
                      + layout_label_offset]);
}

module wire_box(id, centre, size, tint, edge=body_envelope_edge_thickness) {
    color(tint) {
        for (y=[-1,1], z=[-1,1])
            translate([centre[0], centre[1] + y*(size[1]/2-edge/2),
                       centre[2] + z*(size[2]/2-edge/2)])
                cube([size[0], edge, edge], center=true);
        for (x=[-1,1], z=[-1,1])
            translate([centre[0] + x*(size[0]/2-edge/2), centre[1],
                       centre[2] + z*(size[2]/2-edge/2)])
                cube([edge, size[1], edge], center=true);
        for (x=[-1,1], y=[-1,1])
            translate([centre[0] + x*(size[0]/2-edge/2),
                       centre[1] + y*(size[1]/2-edge/2), centre[2]])
                cube([edge, edge, size[2]], center=true);
    }
    layout_label(id, [centre[0], centre[1], centre[2] + size[2] / 2
                      + layout_label_offset]);
}

module rod_between(p1, p2, diameter, tint) {
    delta = [p2[0]-p1[0], p2[1]-p1[1], p2[2]-p1[2]];
    rod_length = sqrt(delta[0]*delta[0] + delta[1]*delta[1]
                      + delta[2]*delta[2]);
    axis = [-delta[1], delta[0], 0];
    axis_length = sqrt(axis[0]*axis[0] + axis[1]*axis[1]);
    if (rod_length > 0) {
        color(tint)
            translate(p1)
                if (axis_length > 0.0001)
                    rotate(a=acos(delta[2]/rod_length), v=axis)
                        cylinder(d=diameter, h=rod_length);
                else if (delta[2] >= 0)
                    cylinder(d=diameter, h=rod_length);
                else
                    rotate([180,0,0]) cylinder(d=diameter, h=rod_length);
    }
}

module wheel_proxy(id, x, y, z, tint=[0.08,0.08,0.08,1], heading=0) {
    translate([x,y,z])
        rotate([0,0,heading])
            rotate([90,0,0]) {
                color(tint)
                    cylinder(d=tyre_diameter, h=tyre_width, center=true);
                color([0.55,0.55,0.58,tint[3]])
                    cylinder(d=rim_diameter, h=rim_visual_width, center=true);
            }
    layout_label(id, [x, y, z + tyre_diameter/2 + wheel_label_offset]);
}

module body_envelope() {
    body_length = phase_c_body_length_to_bumpers;
    body_height = phase_c_body_max_height - body_reference_floor_z;
    body_centre = [origin_x, origin_y,
                   (phase_c_body_max_height + body_reference_floor_z)/2];
    wire_box(id_body_envelope, body_centre,
             [body_length, body_max_width, body_height], [0.12,0.42,0.78,0.42]);
}

module frame_envelope() {
    color([0.62,0.67,0.72,0.9]) {
        for (i=[0:len(frame_rail_side_signs)-1]) {
            side = frame_rail_side_signs[i];
            translate([origin_x, origin_y + side*frame_rail_spacing/2,
                       frame_rail_centre_z])
                cube([frame_length, frame_rail_width, frame_rail_height],
                     center=true);
            layout_label(id_frame_rails[i],
                         [origin_x, side*frame_rail_spacing/2,
                          frame_rail_centre_z + frame_rail_height/2
                          + layout_label_offset]);
        }
        for (i=[0:len(frame_crossmember_positions_x)-1]) {
            x = frame_crossmember_positions_x[i];
            translate([x,origin_y,frame_rail_centre_z])
                cube([frame_crossmember_width_x,frame_outer_width,
                      frame_rail_height],center=true);
            layout_label(id_frame_crossmembers[i],
                         [x,origin_y,frame_rail_centre_z
                          + frame_rail_height/2 + layout_label_offset]);
        }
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

module axle_envelope(id, diff_id, x, track, z) {
    color([0.95,0.52,0.12,0.62])
        translate([x,0,z])
            rotate([90,0,0])
                cylinder(d=phase_c_axle_tube_diameter, h=track, center=true);
    solid_box(diff_id, [x,0,z],
              phase_c_differential_envelope, [0.95,0.36,0.08,0.72]);
    layout_label(id, [x,0,z + phase_c_differential_envelope[2]/2
                      + layout_label_offset*2]);
}

module suspension_point(id, point, tint) {
    color(tint) translate(point)
        sphere(d=suspension_candidate_marker_diameter);
    layout_label(id, [point[0],point[1],point[2]+suspension_label_offset]);
}

module suspension_candidates() {
    for (i=[0:len(front_link_frame_candidates)-1]) {
        f_frame = front_link_frame_candidates[i];
        f_axle = front_link_axle_candidates[i];
        r_frame = rear_link_frame_candidates[i];
        r_axle = rear_link_axle_candidates[i];
        suspension_point(id_front_link_frame_candidates[i], f_frame,
                         [1,0.15,0.12,1]);
        suspension_point(id_front_link_axle_candidates[i], f_axle,
                         [1,0.55,0.08,1]);
        suspension_point(id_rear_link_frame_candidates[i], r_frame,
                         [0.85,0.1,0.2,1]);
        suspension_point(id_rear_link_axle_candidates[i], r_axle,
                         [0.95,0.45,0.1,1]);
        rod_between(f_frame,f_axle,phase_c_link_display_diameter,
                    [1,0.3,0.12,0.7]);
        rod_between(r_frame,r_axle,phase_c_link_display_diameter,
                    [0.9,0.18,0.24,0.7]);
    }
}

module body_mount_candidates() {
    for (i=[0:len(body_mount_x_positions)-1],
         j=[0:len(body_mount_y_positions)-1]) {
        x = body_mount_x_positions[i];
        y = body_mount_y_positions[j];
        color([0.98,0.82,0.05,0.85])
            translate([x,y,(body_mount_axis_bottom_z+body_mount_axis_top_z)/2])
                cylinder(d=body_mount_axis_marker_diameter,
                         h=body_mount_axis_top_z-body_mount_axis_bottom_z,
                         center=true);
        layout_label(body_mount_ids[i*len(body_mount_y_positions)+j],
                     [x,y,body_mount_axis_top_z+mount_label_offset]);
    }
}

module powertrain_layout() {
    solid_box(id_motor,motor_centre,motor_envelope,[0.88,0.32,0.12,0.84]);
    solid_box(id_gearbox,gearbox_centre,gearbox_envelope,[0.9,0.55,0.08,0.84]);
    solid_box(id_transfer,transfer_centre,transfer_envelope,[0.82,0.25,0.1,0.84]);
    front_diff = [front_axle_x,0,front_wheel_z];
    rear_diff = [rear_axle_x,0,rear_wheel_z];
    rod_between(transfer_centre,front_diff,
                phase_c_driveshaft_display_diameter,[0.78,0.78,0.8,0.72]);
    rod_between(transfer_centre,rear_diff,
                phase_c_driveshaft_display_diameter,[0.78,0.78,0.8,0.72]);
    layout_label(phase_c_id_front_shaft_route,
                 [(transfer_centre[0]+front_diff[0])/2,0,
                  (transfer_centre[2]+front_diff[2])/2]);
    layout_label(phase_c_id_rear_shaft_route,
                 [(transfer_centre[0]+rear_diff[0])/2,0,
                  (transfer_centre[2]+rear_diff[2])/2]);
}

module electronics_layout() {
    solid_box(id_battery,phase_c_battery_centre_legacy,
              battery_envelope,[0.15,0.72,0.28,0.88]);
    solid_box(id_esc,phase_c_esc_centre_legacy,
              esc_envelope,[0.1,0.7,0.75,0.88]);
    solid_box(id_receiver,phase_c_receiver_centre_legacy,
              receiver_envelope,[0.18,0.55,0.88,0.88]);
    solid_box(phase_c_id_steering_servo,phase_c_servo_centre_legacy,
              phase_c_servo_envelope,[0.72,0.22,0.68,0.86]);
}

module spare_wheel_proxy() {
    p = phase_c_spare_tyre_centre_legacy;
    translate(p)
        rotate([0,90,0]) {
            color([0.08,0.08,0.08,0.78])
                cylinder(d=tyre_diameter,h=tyre_width,center=true);
            color([0.55,0.55,0.58,0.78])
                cylinder(d=rim_diameter,h=rim_visual_width,center=true);
        }
    layout_label(id_spare_wheel,[p[0],p[1],p[2]+tyre_diameter/2]);
}

module motion_envelopes() {
    for (y=front_wheel_centres_y) {
        wheel_proxy(phase_c_id_front_steer_sweep,front_axle_x,y,front_wheel_z,
                    [0.12,0.65,0.95,0.18],phase_c_steering_angle_assumption);
        wheel_proxy(phase_c_id_front_steer_sweep,front_axle_x,y,front_wheel_z,
                    [0.12,0.65,0.95,0.18],-phase_c_steering_angle_assumption);
    }
    for (dz=[-phase_c_wheel_travel_assumption,phase_c_wheel_travel_assumption]) {
        for (y=front_wheel_centres_y)
            wheel_proxy(phase_c_id_front_travel_sweep,front_axle_x,y,
                        front_wheel_z+dz,[0.55,0.72,0.88,0.12]);
        for (y=rear_wheel_centres_y)
            wheel_proxy(phase_c_id_rear_travel_sweep,rear_axle_x,y,
                        rear_wheel_z+dz,[0.55,0.72,0.88,0.12]);
    }
}

module service_envelopes() {
    lifted_battery = [phase_c_battery_centre_legacy[0],
                      phase_c_battery_centre_legacy[1],
                      phase_c_battery_centre_legacy[2]
                      + phase_c_battery_service_lift];
    wire_box(phase_c_id_battery_service,lifted_battery,battery_envelope,
             [0.15,0.85,0.38,0.18],0.7);
    rod_between(phase_c_battery_centre_legacy,lifted_battery,1.2,
                [0.15,0.85,0.38,0.6]);
}

module visual_datums() {
    color([0.88,0.08,0.08,0.9])
        rod_between([rear_axle_x,0,rear_wheel_z],
                    [rear_axle_x+30,0,rear_wheel_z],1.2,[0.88,0.08,0.08,0.9]);
    color([0.08,0.55,0.12,0.9])
        rod_between([rear_axle_x,0,rear_wheel_z],
                    [rear_axle_x,30,rear_wheel_z],1.2,[0.08,0.55,0.12,0.9]);
    color([0.08,0.25,0.9,0.9])
        rod_between([rear_axle_x,0,rear_wheel_z],
                    [rear_axle_x,0,rear_wheel_z+30],1.2,[0.08,0.25,0.9,0.9]);
    color([1,0.8,0.05,1])
        translate([rear_axle_x,0,rear_wheel_z])
            sphere(d=3);
    layout_label(phase_c_id_origin,
                 [rear_axle_x,0,rear_wheel_z+4]);
}

module master_layout_assembly() {
    if (show_ground_reference)
        color([0.68,0.68,0.68,0.18])
            translate([origin_x,origin_y,ground_z-ground_reference_thickness/2])
                cube([phase_c_body_length_to_bumpers+120,
                      body_max_width+120,ground_reference_thickness],center=true);
    visual_datums();
    if (show_body_envelope) body_envelope();
    if (show_frame_envelope) frame_envelope();
    if (show_wheels) wheel_layout();
    if (phase_c_show_axle_envelopes) {
        axle_envelope(phase_c_id_front_axle_envelope,phase_c_id_front_diff,
                      front_axle_x,front_track,front_wheel_z);
        axle_envelope(phase_c_id_rear_axle_envelope,phase_c_id_rear_diff,
                      rear_axle_x,rear_track,rear_wheel_z);
    }
    if (show_suspension_candidates) suspension_candidates();
    if (show_body_mount_axes) body_mount_candidates();
    if (show_powertrain_envelopes) powertrain_layout();
    if (show_electronics_envelopes) electronics_layout();
    if (phase_c_show_motion_envelopes) motion_envelopes();
    if (phase_c_show_service_envelopes) service_envelopes();
    if (phase_c_show_spare_wheel) spare_wheel_proxy();
}

scale([layout_scale_factor,layout_scale_factor,layout_scale_factor])
    translate([phase_c_x_datum_shift,0,phase_c_z_datum_shift])
        master_layout_assembly();
