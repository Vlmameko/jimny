// Parametric body geometry for JIMNY JB74 RC-10, concept v0.3.
// This is an estimate-driven segmented concept; printability is not verified.
include <JIMNY_JB74_RC10_body_parameters_v03.scad>

$fn = 48;

assert(scale_ratio > 0, "scale_ratio must be positive");
assert(body_shell_width < body_max_width,
       "Base body width must remain inside the master maximum width");
assert(body_arch_radius > tyre_diameter / 2,
       "Static tyre clearance at the arch must be positive");
assert(body_front_panel_joint_x > body_rear_panel_joint_x,
       "Door panel limits are reversed");

module body_side_prism(side, points, thickness=body_wall_thickness) {
    translate([0, side > 0
                  ? body_shell_width / 2
                  : -body_shell_width / 2 + thickness, 0])
        rotate([90, 0, 0])
            linear_extrude(height=thickness)
                polygon(points);
}

module body_xz_cut(points, width=body_shell_width + 4) {
    rotate([90, 0, 0])
        linear_extrude(height=width, center=true)
            polygon(points);
}

module body_x_clip(x_min, x_max) {
    translate([(x_min + x_max) / 2, 0, body_max_height / 2])
        cube([x_max - x_min, body_shell_width + 8, body_max_height + 20],
             center=true);
}

module body_wheel_arch_cut(x) {
    translate([x, 0, ground_z + tyre_diameter / 2])
        body_xz_cut(body_arch_profile_points);
}

module body_front_fender(side=1) {
    union() {
        difference() {
            intersection() {
                body_side_prism(side, body_side_profile_points);
                body_xz_cut(body_front_panel_region_points);
            }
            body_wheel_arch_cut(front_axle_x);
        }
        body_front_fender_deck(side);
        body_windshield_pillar(side);
    }
}

module body_rear_quarter(side=1) {
    difference() {
        intersection() {
            body_side_prism(side, body_side_profile_points);
            body_x_clip(body_rear_end_x - 2,
                        body_rear_panel_joint_x - body_panel_clearance / 2);
        }
        body_wheel_arch_cut(rear_axle_x);
        body_xz_cut(body_rear_quarter_window_points);
    }
}

module body_door(side=1) {
    difference() {
        body_side_prism(side, body_door_outline_points);
        body_xz_cut(body_front_door_window_points);
    }
}

module body_roof() {
    union() {
        translate([0, 0, body_max_height - body_roof_thickness])
            linear_extrude(height=body_roof_thickness)
                polygon([
                    [body_roof_rear_x, -body_roof_width / 2],
                    [body_roof_rear_x + 4, -body_roof_width / 2],
                    [body_roof_front_x - body_roof_front_corner_cut,
                     -body_roof_width / 2],
                    [body_roof_front_x,
                     -body_roof_width / 2 + body_roof_front_corner_cut],
                    [body_roof_front_x,
                     body_roof_width / 2 - body_roof_front_corner_cut],
                    [body_roof_front_x - body_roof_front_corner_cut,
                     body_roof_width / 2],
                    [body_roof_rear_x + 4, body_roof_width / 2],
                    [body_roof_rear_x, body_roof_width / 2 - 4]
                ]);
        translate([body_roof_front_x - 0.5, 0,
                   body_windshield_top_z - body_roof_thickness / 2
                   + body_joint_overlap])
            cube([2, 2 * body_windshield_half_width, body_roof_thickness],
                 center=true);
        for (x=body_roof_support_x_positions,
             y=body_roof_support_y_positions)
            translate([x, y,
                       body_max_height - body_roof_thickness - 1.3])
                cube(body_roof_support_size, center=true);
        for (side=[-1, 1])
            translate([(body_roof_front_x + body_roof_rear_x) / 2,
                       side * (body_shell_width / 2 - 1),
                       body_max_height - body_roof_thickness - 0.7])
                cube(body_roof_bonder_size, center=true);
    }
}

module body_floor() {
    difference() {
        union() {
            translate([0, 0, body_reference_floor_z + body_floor_thickness / 2])
                cube([body_floor_length, body_floor_width,
                      body_floor_thickness], center=true);
            for (x=body_mount_x_positions, y=body_mount_y_positions)
                translate([x, y,
                           body_reference_floor_z + body_floor_thickness / 2
                           + body_mount_pad_thickness / 2])
                    cube([body_mount_pad_size, body_mount_pad_size,
                          body_mount_pad_thickness], center=true);
        }
        for (x=body_mount_x_positions, y=body_mount_y_positions)
            translate([x, y, body_reference_floor_z + 3])
                cylinder(d=body_mount_hole_diameter, h=12, center=true);
    }
}

module body_hood() {
    hull()
        for (p=[
            [body_hood_rear_x, -body_hood_half_width, body_hood_rear_z],
            [body_hood_rear_x,  body_hood_half_width, body_hood_rear_z],
            [body_hood_front_x, -body_hood_half_width, body_hood_front_z],
            [body_hood_front_x,  body_hood_half_width, body_hood_front_z]
        ])
            translate(p) cube([1.2, 1.2, 1.2], center=true);
}

module body_front_fender_deck(side=1) {
    hull()
        for (p=[
            [body_hood_rear_x,
             side * (body_hood_half_width - body_joint_overlap),
             body_hood_rear_z],
            [body_hood_rear_x, side * body_fender_deck_outer_y,
             body_hood_rear_z],
            [body_hood_front_x,
             side * (body_hood_half_width - body_joint_overlap),
             body_hood_front_z],
            [body_hood_front_x, side * body_fender_deck_outer_y,
             body_hood_front_z]
        ])
            translate(p) cube([1.2, 1.2, 1.2], center=true);
}

module body_windshield_pillar(side=1) {
    hull()
        for (p=[
            [body_windshield_top_x, side * body_windshield_half_width,
             body_windshield_top_z],
            [body_windshield_top_x, side * body_fender_deck_outer_y,
             body_windshield_top_z],
            [body_windshield_bottom_x, side * body_windshield_half_width,
             body_windshield_bottom_z],
            [body_windshield_bottom_x, side * body_fender_deck_outer_y,
             body_windshield_bottom_z]
        ])
            translate(p) cube(body_windshield_pillar_bead_size, center=true);
}

module body_tailgate() {
    difference() {
        union() {
            translate([body_rear_end_x, 0,
                       (body_reference_floor_z + body_tailgate_lower_top_z) / 2])
                cube([body_tailgate_thickness, body_tailgate_width,
                      body_tailgate_lower_top_z - body_reference_floor_z],
                     center=true);
            translate([body_tailgate_upper_center_x, 0,
                       body_tailgate_upper_center_z])
                rotate([0, body_tailgate_upper_angle, 0])
                    cube([body_tailgate_thickness, body_tailgate_width,
                          body_tailgate_upper_length], center=true);
        }
        translate([body_tailgate_window_center_x, 0,
                   body_tailgate_window_center_z])
            rotate([0, body_tailgate_upper_angle, 0])
                cube([body_tailgate_thickness + 4,
                      body_tailgate_window_width,
                      body_tailgate_window_height], center=true);
    }
}

module body_front_bumper() {
    hull() {
        for (y=[-body_front_bumper_width / 2, body_front_bumper_width / 2])
            translate([body_length_to_bumpers / 2 - 7, y, 61])
                cube([8, 12, 22], center=true);
        for (y=[-body_front_bumper_width / 2 + 8,
                 body_front_bumper_width / 2 - 8])
            translate([body_length_to_bumpers / 2 - 2, y, 57])
                cube([4, 10, 14], center=true);
    }
}

module body_rear_bumper() {
    hull() {
        for (y=[-body_rear_bumper_width / 2, body_rear_bumper_width / 2])
            translate([-body_length_to_bumpers / 2 + 7, y, 61])
                cube([8, 12, 22], center=true);
        for (y=[-body_rear_bumper_width / 2 + 8,
                 body_rear_bumper_width / 2 - 8])
            translate([-body_length_to_bumpers / 2 + 2, y, 57])
                cube([4, 10, 14], center=true);
    }
}

module body_front_fascia() {
    translate([body_front_end_x - 1, 0, body_front_face_center_z])
        cube([2, body_shell_width, body_front_face_height], center=true);
}

module body_fender_flare(x, side) {
    intersection() {
        translate([x, side * body_flare_y,
                   ground_z + tyre_diameter / 2])
            rotate([90, 0, 0])
                linear_extrude(height=body_flare_thickness, center=true)
                    difference() {
                        offset(delta=body_flare_radial_width)
                            polygon(body_arch_profile_points);
                        polygon(body_arch_profile_points);
                    }
        translate([x, side * body_flare_y,
                   (body_flare_clip_min_z + body_flare_clip_max_z) / 2])
            cube([2 * (body_arch_radius + body_flare_radial_width) + 2,
                  body_flare_thickness + 2,
                  body_flare_clip_max_z - body_flare_clip_min_z],
                 center=true);
    }
}

module body_fender_flares() {
    for (x=[front_axle_x, rear_axle_x], side=[-1, 1])
        body_fender_flare(x, side);
}

module body_front_grille() {
    difference() {
        translate([body_front_grille_x, 0, body_front_face_center_z])
            cube([1.2, 88, 37], center=true);
        for (y=[-34, -17, 0, 17, 34])
            translate([body_front_grille_x, y, body_front_face_center_z])
                hull()
                    for (z=[-12, 12])
                        translate([0, 0, z])
                            cube([4, 10, 1.2], center=true);
    }
}

module body_front_lamps() {
    body_front_headlights();
    body_front_indicators();
}

module body_front_headlights() {
    for (y=[-53, 53]) {
        translate([body_front_end_x + 1.4, y, body_front_face_center_z])
            rotate([0, 90, 0])
                difference() {
                    cylinder(d=27, h=3, center=true);
                    cylinder(d=21, h=3.2, center=true);
                }
        translate([body_front_end_x + 3.1, y, body_front_face_center_z])
            rotate([0, 90, 0])
                cylinder(d=20, h=0.8, center=true);
    }
}

module body_front_indicators() {
    for (y=[-70, 70])
        translate([body_front_end_x + 1, y, body_front_face_center_z + 3])
            rotate([0, 90, 0])
                cylinder(d=9, h=2, center=true);
}

module body_front_mask() {
    body_front_fascia();
    body_front_grille();
    body_front_badge();
    body_front_lamps();
}

module body_front_badge() {
    translate([body_front_end_x + 1.6, 0, body_front_face_center_z])
        rotate([0, 90, 0])
            cylinder(d=11, h=1.6, center=true);
}

module body_rear_lamps() {
    body_rear_lamp_housings();
    body_rear_lamp_lenses();
}

module body_rear_lamp_housings() {
    for (y=[-59, 59])
        translate([body_rear_end_x - 1.5, y, 69])
            cube([3, 22, 21], center=true);
}

module body_rear_lamp_lenses() {
    for (y=[-59, 59]) {
        translate([body_rear_end_x - 3.2, y, 74])
            cube([0.8, 15, 8], center=true);
        translate([body_rear_end_x - 3.2, y, 64])
            cube([0.8, 15, 7], center=true);
    }
}

module body_side_glass(side, points) {
    translate([0, side > 0
                  ? body_shell_width / 2
                  : -body_shell_width / 2 + body_glazing_thickness, 0])
        rotate([90, 0, 0])
            linear_extrude(height=body_glazing_thickness)
                offset(delta=-body_glazing_fit_clearance)
                    polygon(points);
}

module body_side_joint_backers() {
    for (side=[-1, 1],
         x=[body_front_panel_joint_x - 1, body_rear_panel_joint_x],
         z=[59, 83, 107])
        translate([x, side * (body_shell_width / 2
                              - body_wall_thickness - 0.8), z])
            cube(body_seam_backer_size, center=true);
}

module body_windshield_glass() {
    hull()
        for (p=[
            [body_windshield_bottom_x, -body_windshield_half_width,
             body_windshield_bottom_z],
            [body_windshield_bottom_x, body_windshield_half_width,
             body_windshield_bottom_z],
            [body_windshield_top_x, -body_windshield_half_width,
             body_windshield_top_z],
            [body_windshield_top_x, body_windshield_half_width,
             body_windshield_top_z]
        ])
            translate(p) cube([body_glazing_thickness, 1, 1], center=true);
}

module body_rear_glass() {
    translate([body_tailgate_window_center_x, 0,
               body_tailgate_window_center_z])
        rotate([0, body_tailgate_upper_angle, 0])
            cube([body_glazing_thickness, body_rear_glass_width,
                  body_rear_glass_height], center=true);
}

module body_glazing() {
    color([0.16, 0.23, 0.28, 0.38]) {
        body_windshield_glass();
        body_rear_glass();
        for (side=[-1, 1]) {
            body_side_glass(side, body_front_door_window_points);
            body_side_glass(side, body_rear_quarter_window_points);
        }
    }
}

module body_side_trim(side) {
    // Thin raised body line and window surrounds; estimate from supplied photos.
    for (x=[-44, 13])
        translate([x, side * (body_shell_width / 2 + 0.25), 78])
            cube([0.65, 0.5, 1.0], center=true);
    for (z=[115.5, 158.5])
        translate([-110, side * (body_shell_width / 2 + 0.25), z])
            cube([72, 0.5, 0.6], center=true);
    translate([74, side * (body_shell_width / 2 + 0.25), 106])
        rotate([0, 0, 0])
            cube([1, 0.5, 5], center=true);
}

module body_exterior_handles() {
    for (side=[-1, 1]) {
        translate([-7, side * (body_shell_width / 2 + 0.3), 103])
            hull()
                for (x=[-5, 5])
                    translate([x, 0, 0])
                        cylinder(d=4, h=1.2, center=true);
        for (x=[-62, -53])
            for (z=[67, 151])
                translate([x, side * (body_shell_width / 2 + 0.3), z])
                    cube([3, 0.8, 7], center=true);
        translate([body_mirror_center_x,
                   side * (body_shell_width / 2 + 1.5),
                   body_mirror_center_z])
            cube([4, 5, 3], center=true);
        translate([body_mirror_center_x,
                   side * (body_shell_width / 2 + 4),
                   body_mirror_center_z])
            hull()
                for (z=[132, 140])
                    translate([0, 0, z - body_mirror_center_z])
                        cube([12, 7, 5], center=true);
    }
    translate([body_rear_end_x - 1.2, 0, 107])
        cube([1.2, 18, 5], center=true);
}

module body_wipers() {
    for (y=[-30, 30])
        hull() {
            translate([55, y, 115.3]) cube([1.2, 2, 1], center=true);
            translate([45, y + (y > 0 ? -12 : 12), 116.8])
                cube([1.2, 2, 1], center=true);
        }
}

module body_side_markers() {
    for (side=[-1, 1])
        translate([93, side * (body_shell_width / 2 + 0.5), 104])
            cube([9, 1, 4], center=true);
}

module body_cowl_vents() {
    for (side=[-1, 1], z=[121, 123, 125])
        translate([49, side * (body_shell_width / 2 + 0.25), z])
            cube([7, 0.5, 0.7], center=true);
}

module body_windshield_upper_seal() {
    translate([body_windshield_top_x + 1,
               0,
               body_windshield_top_z - 0.8])
        cube([1.2, 2 * body_windshield_half_width, 0.8], center=true);
}

module body_exterior_trim() {
    for (side=[-1, 1]) body_side_trim(side);
    body_exterior_handles();
    body_wipers();
    body_side_markers();
    body_cowl_vents();
    body_windshield_upper_seal();
}

module body_interior_floor() {
    body_floor();
    translate([-25, 0, body_reference_floor_z + 7])
        hull() {
            translate([0, 0, 0]) cube([210, 26, 10], center=true);
            translate([-45, 0, -2]) cube([70, 34, 7], center=true);
        }
}

module body_seat(x, y) {
    color([0.12, 0.12, 0.13]) {
        hull() {
            translate([x, y, 69]) cube([30, 27, 8], center=true);
            translate([x - 3, y, 75]) cube([26, 24, 7], center=true);
        }
        hull() {
            translate([x - 12, y, 88]) cube([8, 25, 28], center=true);
            translate([x - 8, y, 99]) cube([8, 22, 10], center=true);
        }
        hull() {
            translate([x - 13, y, 108]) cube([6, 15, 8], center=true);
            translate([x - 13, y, 112]) cube([5, 13, 4], center=true);
        }
    }
}

module body_dashboard() {
    color([0.10, 0.10, 0.11]) {
        hull() {
            translate([34, 0, 103]) cube([15, 132, 12], center=true);
            translate([24, 0, 96]) cube([18, 132, 5], center=true);
        }
        translate([26, 33, 110]) cube([13, 32, 7], center=true);
        translate([24, -4, 108]) cube([9, 29, 8], center=true);
        translate([18, 2, 101]) cube([24, 16, 5], center=true);
        translate([21, 0, 91]) cube([24, 14, 14], center=true);
    }
    // European LHD: the instrument cluster and steering wheel are on +Y.
    translate([13, 32, 102]) rotate([0, 90, 0])
        difference() {
            cylinder(d=19, h=2, center=true);
            cylinder(d=15, h=2.2, center=true);
        }
    translate([14, 32, 102]) rotate([0, 90, 0])
        cylinder(d=4, h=5, center=true);
    translate([19, 32, 102]) rotate([0, 90, 0])
        cylinder(d=3, h=10, center=true);
    for (y=[-19, -10, 0, 10, 19])
        translate([22, y, 107])
            cube([2, 3, 3], center=true);
}

module body_interior() {
    body_dashboard();
    body_seat(-10, 34);
    body_seat(-10, -34);
    body_seat(-103, 34);
    body_seat(-103, -34);
    for (y=[-8, 0, 8])
        translate([-39, y, body_reference_floor_z + 9])
            cube([9, 3, 12], center=true);
}

module body_spare_wheel() {
    translate([spare_tyre_centre_x, 0, spare_tyre_centre_z])
        rotate([0, 90, 0]) {
            difference() {
                cylinder(d=tyre_diameter, h=tyre_width, center=true);
                cylinder(d=tyre_diameter - 5, h=tyre_width + 1, center=true);
            }
            translate([0, 0, -tyre_width / 2 + 2])
                cylinder(d=rim_diameter, h=4, center=true);
        }
    translate([spare_tyre_centre_x - tyre_width / 2 + 1, 0,
               spare_tyre_centre_z])
        rotate([0, 90, 0]) {
            cylinder(d=tyre_diameter - 7, h=2, center=true);
            cylinder(d=8, h=2, center=true);
        }
    translate([spare_tyre_centre_x - tyre_width / 2 + 1.8, 0,
               spare_tyre_centre_z - 1])
        cube([1.2, 42, 2], center=true);
}

module body_spare_mount() {
    translate([body_rear_end_x - 5, 0, spare_tyre_centre_z])
        rotate([0, 90, 0])
            difference() {
                cylinder(d=18, h=8, center=true);
                cylinder(d=3.2, h=8.2, center=true);
            }
}

module body_assembly() {
    color([0.12, 0.38, 0.68]) {
        for (side=[-1, 1]) {
            body_front_fender(side);
            body_door(side);
            body_rear_quarter(side);
        }
        body_roof();
        body_hood();
        body_tailgate();
        body_front_fascia();
    }
    color([0.10, 0.10, 0.11]) {
        body_front_bumper();
        body_rear_bumper();
        body_fender_flares();
        body_front_grille();
        body_spare_mount();
        body_spare_wheel();
        body_interior_floor();
        body_side_joint_backers();
    }
    color([0.75, 0.75, 0.76]) body_front_badge();
    color([0.78, 0.78, 0.76]) body_front_headlights();
    color([1, 0.55, 0.05]) body_front_indicators();
    color([0.14, 0.14, 0.15]) body_rear_lamp_housings();
    color([0.82, 0.08, 0.04]) body_rear_lamp_lenses();
    color([0.20, 0.20, 0.21]) body_exterior_trim();
    body_glazing();
    body_interior();
}
