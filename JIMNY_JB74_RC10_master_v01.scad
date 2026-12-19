// JIMNY JB74 RC-10 - European LHD, factory appearance, concept v0.2
// OpenSCAD; millimetres. This is a preliminary model, not production tooling.
//
// References:
// https://autocatalogarchive.com/wp-content/uploads/2019/01/Suzuki-Jimny-2018-UK.pdf
//   PDF page 15: four views and UK dimensions, including the spare wheel cover.
// https://www.suzuki.co.jp/suzuki_digital_library/pdf/1_auto/jimnysmall/195.pdf
//   Japanese JB74W specification; dimensions differ from the UK catalogue.
//
// UK catalogue: 3480 mm to rear bumper, 3645 mm to spare cover,
// 1645 mm wide, 1725 mm high, 2250 mm wheelbase, 1395/1405 mm tracks.
// Surfaces, panel boundaries, interior and mounts are estimates from the views,
// not measured factory CAD. Validate fit, strength and clearances before printing.
//
// Coordinates: +X forward, +Y vehicle left, +Z up; Z=0 is tyre contact plane.
// X=0 is the wheelbase midpoint. The geometry below is dimensioned at 1:10;
// scale_ratio scales the COMPLETE model, including mounts and clearances.
//
// Select part, render (F6), then export STL. Parts retain assembly coordinates;
// orient and place them on the build plate in the slicer. Build volume is unknown.
// body_front and body_cabin meet at X=35; roof meets them at Z=159. These are
// provisional flat joints for bonding; add alignment/fastening after test fits.
// The interior is an insert; the tailgate and hood are separate glue-on panels.
// The bumper and roof holes are provisional accessory interfaces, not threads.
// At 1:10, body-to-frame slots: X=+/-65, Y=+/-36; 7 x 3.2 mm.
// Rail tops are 0.5 mm below the tabs: use shims and verify hardware clearance.
// Bumper holes: Y=+/-50, Z=58, along X, 3.2 mm; roof holes: X=-120/-30,
// Y=+/-45, vertical, 2.5 mm. Check wall strength and screw sizes on prototypes.
// Stock bumpers and spare wheel use these preliminary mounting provisions;
// future accessories require matching mating parts and separate engineering.

/* [Project] */
scale_ratio = 10;
part = "assembly"; // [assembly,body_front,body_cabin,roof,hood,tailgate,bumper_front,bumper_rear,interior,spare_wheel]

/* [Display - assembly only] */
show_wheels = true;
show_chassis_rails = true;
show_axle_centres = true;
show_ground_plane = true;
show_interior = true;
show_roof = true;
show_spare_wheel = true;

/* [1:10 reference dimensions] */
overall_length_bumpers = 348;
overall_length_spare = 364.5;
overall_width = 164.5;
overall_height = 172.5;
wheelbase = 225;
front_track = 139.5;
rear_track = 140.5;
tire_diameter = (15 * 25.4 + 2 * 195 * 0.80) / 10;
tire_width = 19.5;
wheel_diameter = 15 * 25.4 / 10;

/* [Preliminary construction - 1:10 mm] */
body_width = 146;
wall = 2;
wheel_arch_radius = 40;
rail_spacing = 72;
rail_length = 285;
rail_width = 8;
rail_height = 3;
rail_z = 35;
mount_x = 65;
mount_slot_length = 7;
mount_hole_diameter = 3.2;
accessory_hole_diameter = 3.2;
roof_hole_diameter = 2.5;

$fn = 48;
wheel_x = wheelbase / 2;
wheel_z = tire_diameter / 2;
body_split_x = 35;
roof_split_z = 159;
bumper_end_x = overall_length_bumpers / 2;
spare_back_x = bumper_end_x - overall_length_spare;
flare_thickness = (overall_width-body_width)/2+1;
flare_y = body_width/2-1+flare_thickness/2;

assert(scale_ratio > 0, "scale_ratio must be positive");
assert(wall >= 1 && wall < 4, "wall must be between 1 and 4 mm");
assert(mount_slot_length >= mount_hole_diameter, "mount slot must fit the hole");
assert(overall_length_spare > overall_length_bumpers, "spare must extend beyond the bumper");
assert(part == "assembly" || part == "body_front" || part == "body_cabin" ||
       part == "roof" || part == "hood" || part == "tailgate" ||
       part == "bumper_front" || part == "bumper_rear" ||
       part == "interior" || part == "spare_wheel",
       "Unknown part selector");

// Side silhouette and openings are estimated from the UK catalogue drawing.
module side_profile(inset=0) {
    rotate([90,0,0])
        linear_extrude(height=body_width - 2*inset, center=true, convexity=10)
            offset(delta=-inset)
                polygon([[-165,48],[-165,145],[-161,164],[-155,overall_height],
                         [14,overall_height],[24,168.5],[50,116],[157,113],
                         [166,108],[166,48]]);
}

module side_window(points) {
    rotate([90,0,0])
        linear_extrude(height=body_width+4, center=true, convexity=10)
            polygon(points);
}

module wheel_arches() {
    for (x=[-wheel_x,wheel_x])
        translate([x,0,wheel_z])
            rotate([90,0,0])
                cylinder(r=wheel_arch_radius, h=overall_width+12, center=true);
}

module accessory_bumper_holes() {
    for (x=[-160,160], y=[-50,50])
        translate([x,y,58])
            rotate([0,90,0])
                cylinder(d=accessory_hole_diameter, h=40, center=true);
}

module roof_accessory_holes() {
    for (x=[-120,-30], y=[-45,45])
        translate([x,y,165])
            cylinder(d=roof_hole_diameter, h=30, center=true);
}

module mount_slots() {
    for (x=[-mount_x,mount_x], y=[-rail_spacing/2,rail_spacing/2])
        hull()
            for (dx=[-(mount_slot_length-mount_hole_diameter)/2,
                      (mount_slot_length-mount_hole_diameter)/2])
                translate([x+dx,y,49])
                    cylinder(d=mount_hole_diameter, h=35, center=true);
}

module mount_structure() {
    for (x=[-mount_x,mount_x]) {
        translate([x,0,57])
            cube([12,body_width-2*wall+1,3],center=true);
        for (y=[-rail_spacing/2,rail_spacing/2])
            translate([x,y,47])
                cube([12,12,20],center=true);
    }
}

module door_seams() {
    points = [[44,115],[44,64],[40,54],[-65,54],[-68,115]];
    for (side=[-1,1], i=[0:len(points)-2])
        hull()
            for (p=[points[i],points[i+1]])
                translate([p[0],side*(body_width/2-0.1),p[1]])
                    rotate([90,0,0])
                        cylinder(d=0.8,h=1.2,center=true);
}

module front_openings() {
    for (y=[-52,52])
        translate([164,y,96])
            rotate([0,90,0])
                cylinder(d=19,h=14,center=true);
    for (y=[-26,-13,0,13,26])
        translate([164,y,96])
            cube([14,4,16],center=true);
}

module flares() {
    for (x=[-wheel_x,wheel_x], side=[-1,1])
        intersection() {
            translate([x,side*flare_y,wheel_z])
                rotate([90,0,0])
                    difference() {
                        cylinder(r=wheel_arch_radius+7,h=flare_thickness,center=true);
                        cylinder(r=wheel_arch_radius,h=flare_thickness+2,center=true);
                    }
            translate([x,side*flare_y,wheel_z+28])
                cube([100,flare_thickness+2,56],center=true);
        }
}

module shell_complete() {
    difference() {
        union() {
            difference() {
                side_profile();
                side_profile(wall);
                // Door and quarter windows, common to both sides.
                side_window([[30,119],[12,157],[-65,157],[-65,119]]);
                side_window([[-76,119],[-76,157],[-148,157],[-151,119]]);
                // Windscreen opening leaves side pillars and a top rail.
                rotate([90,0,0])
                    linear_extrude(height=body_width-14,center=true)
                        polygon([[37,113],[57,113],[30,166],[10,166]]);
                // Rear window.
                translate([-162,0,137])
                    cube([18,110,30],center=true);
            }
            flares();
            mount_structure();
            for (side=[-1,1])
                translate([-48,side*(body_width/2),98])
                    cube([12,2,4],center=true);
        }
        wheel_arches();
        door_seams();
        front_openings();
        mount_slots();
        accessory_bumper_holes();
        roof_accessory_holes();
    }
}

// The rear hatch opening is removed from the body and reused as the hatch part.
module tailgate_region() {
    translate([-162,0,112])
        cube([22,122,92],center=true);
}

module without_tailgate() {
    difference() {
        shell_complete();
        tailgate_region();
    }
}

module front_body() {
    intersection() {
        without_tailgate();
        translate([body_split_x,-120,0])
            cube([200,240,roof_split_z]);
    }
}

module cabin_body() {
    intersection() {
        without_tailgate();
        translate([-200,-120,0])
            cube([200+body_split_x,240,roof_split_z]);
    }
}

module roof_part() {
    intersection() {
        without_tailgate();
        translate([-200,-120,roof_split_z])
            cube([400,240,40]);
    }
}

module tailgate_part() {
    difference() {
        union() {
            intersection() {
                shell_complete();
                tailgate_region();
            }
            translate([-166.5,0,110])
                rotate([0,90,0])
                    cylinder(d=10,h=9,center=true);
        }
        translate([-169,0,110])
            rotate([0,90,0])
                cylinder(d=3.2,h=25,center=true);
    }
}

// A thin separate bonnet cover sits on the approximate front shell.
function bonnet_z(x) = 116 - (x-50)*3/107;
module hood_part() {
    hull()
        for (x=[60,156])
            translate([x,-65,bonnet_z(x)])
                cube([0.1,130,1.2]);
}

module bumper(front=true) {
    bumper_depth = front ? bumper_end_x-166 : bumper_end_x-165;
    x = front ? 166+bumper_depth/2 : -165-bumper_depth/2;
    difference() {
        hull()
            for (y=[-69,69])
                translate([x,y,57])
                    cube([bumper_depth,12,19],center=true);
        accessory_bumper_holes();
    }
}

module wheel_at(x,y) {
    translate([x,y,wheel_z]) rotate([90,0,0]) {
        color("black") cylinder(d=tire_diameter,h=tire_width,center=true);
        color("dimgray") cylinder(d=wheel_diameter,h=tire_width+0.6,center=true);
    }
}

module spare_wheel_part() {
    // Outer cover reaches the UK catalogue's 364.5 mm overall length.
    translate([spare_back_x+tire_width/2,0,110])
        rotate([0,90,0]) {
            difference() {
                cylinder(d=tire_diameter,h=tire_width,center=true);
                cylinder(d=3.2,h=tire_width+1,center=true);
            }
        }
}

module chassis_rails() {
    color("silver")
        difference() {
            union() {
                for (y=[-rail_spacing/2,rail_spacing/2])
                    translate([0,y,rail_z])
                        cube([rail_length,rail_width,rail_height],center=true);
                for (x=[-105,-35,35,105])
                    translate([x,0,rail_z])
                        cube([6,rail_spacing+rail_width,rail_height],center=true);
            }
            mount_slots();
        }
}

module seat(x,y, rear=false) {
    // Connected blocks are placeholders for later interior detailing.
    translate([x,y,66]) cube([34,29,12],center=true);
    translate([x-13,y,83]) cube([8,29,36],center=true);
    if (!rear)
        translate([x-13,y,104]) cube([8,19,10],center=true);
}

module steering_wheel() {
    // +Y is the vehicle's left: this is the European left-hand-drive layout.
    translate([20,34,101]) rotate([0,90,0])
        difference() {
            cylinder(d=18,h=3,center=true);
            cylinder(d=14,h=5,center=true);
        }
    translate([21,34,101]) cube([5,3,16],center=true);
    translate([24,34,101]) rotate([0,90,0])
        cylinder(d=5,h=9,center=true);
}

module interior_part() {
    union() {
        translate([-48,0,60]) cube([180,132,3],center=true);
        translate([30,0,88]) cube([22,130,25],center=true);
        translate([34,0,75]) cube([10,130,30],center=true);
        for (y=[-35,35]) seat(-17,y);
        for (y=[-35,35]) seat(-104,y,true);
        translate([-10,0,65]) cube([65,12,10],center=true);
        steering_wheel();
    }
}

module axle_centres() {
    color("orange")
        for (x=[-wheel_x,wheel_x])
            translate([x,0,wheel_z])
                rotate([90,0,0])
                    cylinder(d=3,h=(x>0 ? front_track : rear_track),center=true);
    color("red")
        translate([0,0,overall_height/2])
            cube([1,1,overall_height],center=true);
}

module ground_plane() {
    color([0.7,0.7,0.7,0.18])
        translate([0,0,-0.5])
            cube([overall_length_spare+30,overall_width+30,1],center=true);
}

module assembly() {
    if (show_ground_plane) ground_plane();
    color("steelblue") {
        front_body();
        cabin_body();
        if (show_roof) roof_part();
        hood_part();
        tailgate_part();
    }
    color("dimgray") {
        bumper(true);
        bumper(false);
    }
    if (show_interior) color("saddlebrown") interior_part();
    if (show_chassis_rails) chassis_rails();
    if (show_wheels) {
        wheel_at(wheel_x,front_track/2);
        wheel_at(wheel_x,-front_track/2);
        wheel_at(-wheel_x,rear_track/2);
        wheel_at(-wheel_x,-rear_track/2);
    }
    if (show_spare_wheel) color("black") spare_wheel_part();
    if (show_axle_centres) axle_centres();
}

scale([10/scale_ratio,10/scale_ratio,10/scale_ratio]) {
    if (part == "assembly") assembly();
    else if (part == "body_front") front_body();
    else if (part == "body_cabin") cabin_body();
    else if (part == "roof") roof_part();
    else if (part == "hood") hood_part();
    else if (part == "tailgate") tailgate_part();
    else if (part == "bumper_front") bumper(true);
    else if (part == "bumper_rear") bumper(false);
    else if (part == "interior") interior_part();
    else if (part == "spare_wheel") spare_wheel_part();
}
