// JIMNY JB74 RC-10 — parametric dimensional master model
// Version: 0.1 / concept layout, NOT a production-ready body shell
// Units: millimetres
// Coordinate system: X longitudinal (+ front), Y transverse, Z vertical
// Origin: vehicle plan centre; wheelbase midpoint on centreline.
// Source dimensions: Suzuki official JB74W specifications.
// All dimensions are editable in the parameter section.

$fn = 72;

// ---------- MASTER PARAMETERS ----------
scale_ratio = 10;              // original : model
overall_length = 3550/scale_ratio; // 355.0
overall_width  = 1645/scale_ratio; // 164.5 (maximum incl. flares)
overall_height = 1730/scale_ratio; // 173.0
wheelbase      = 2250/scale_ratio; // 225.0
front_track    = 1395/scale_ratio; // 139.5
rear_track     = 1405/scale_ratio; // 140.5

// RC packaging assumptions — to be validated against selected hardware
tire_diameter  = 70;       // scale reference: 195/80R15 ≈ 69.3 mm
tire_width     = 19.5;     // scale reference: 195 mm
wheel_diameter = 38.1;     // 15-inch rim at 1:10
wheelbase_x    = wheelbase/2;
wheel_z        = tire_diameter/2;
rail_spacing   = 72;
rail_length    = 285;
rail_width     = 8;
rail_height    = 3;
rail_z         = 35;

// Body envelope is only a reference volume at this stage.
// Do not use it as an STL body for printing.
body_floor_z   = 57;
body_top_z     = overall_height;
body_width     = overall_width;
body_length    = overall_length;

// ---------- DISPLAY SWITCHES ----------
show_body_envelope = true;
show_wheels        = true;
show_chassis_rails = true;
show_axle_centres  = true;
show_dimensions    = true;
show_ground_plane  = true;

// ---------- HELPERS ----------
module wheel_at(x, y, z=wheel_z) {
    // Cylinder axis along Y
    color("black")
    translate([x,y,z])
        rotate([90,0,0])
            cylinder(d=tire_diameter, h=tire_width, center=true);
    color("dimgray")
    translate([x,y,z])
        rotate([90,0,0])
            cylinder(d=wheel_diameter, h=tire_width+0.6, center=true);
}

module dimension_line_x(x1,x2,y,z,label_text) {
    color("red") {
        translate([x1,y,z]) sphere(d=1.5);
        translate([x2,y,z]) sphere(d=1.5);
        translate([(x1+x2)/2,y,z+3])
            linear_extrude(0.5)
                text(label_text, size=5, halign="center");
    }
}

module body_envelope() {
    // Simplified bounding box; detailed body surfacing is next revision.
    color([0.15,0.45,0.75,0.20])
    translate([0,0,(body_floor_z+body_top_z)/2])
        cube([body_length,body_width,body_top_z-body_floor_z], center=true);
}

module chassis_rails() {
    color("silver")
    for (side=[-1,1]) {
        translate([0,side*rail_spacing/2,rail_z])
            cube([rail_length,rail_width,rail_height],center=true);
    }
    // Crossmembers
    color("silver")
    for (xpos=[-105,-35,35,105]) {
        translate([xpos,0,rail_z])
            cube([6,rail_spacing+rail_width,rail_height],center=true);
    }
}

module axle_centres() {
    color("orange")
    for (xpos=[-wheelbase_x,wheelbase_x]) {
        translate([xpos,0,wheel_z])
            rotate([90,0,0])
                cylinder(d=5,h=front_track+20,center=true);
    }
    color("red")
    translate([0,0,0])
        cube([1.2,1.2,overall_height],center=true);
}

module ground_plane() {
    color([0.7,0.7,0.7,0.18])
    translate([0,0,-1])
        cube([overall_length+50,overall_width+50,1],center=true);
}

// ---------- ASSEMBLY ----------
if (show_ground_plane) ground_plane();
if (show_body_envelope) body_envelope();
if (show_chassis_rails) chassis_rails();

if (show_wheels) {
    wheel_at( wheelbase_x,  front_track/2);
    wheel_at( wheelbase_x, -front_track/2);
    wheel_at(-wheelbase_x,  rear_track/2);
    wheel_at(-wheelbase_x, -rear_track/2);
}
if (show_axle_centres) axle_centres();

// ---------- DIMENSION NOTES ----------
// Overall length: 355.0 mm
// Overall max width: 164.5 mm
// Overall height: 173.0 mm
// Wheelbase: 225.0 mm
// Front track: 139.5 mm
// Rear track: 140.5 mm
// Track values are vehicle track dimensions, NOT outside tyre width.
// Tire/rim dimensions are derived from factory 195/80R15 nominal size.
// Actual tyre profile varies by manufacturer; validate against chosen RC tyre.
// Rail dimensions remain preliminary RC design assumptions.
