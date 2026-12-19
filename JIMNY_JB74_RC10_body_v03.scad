// JIMNY JB74 RC-10 body assembly, concept v0.3.
// Geometry uses shared master datums plus body-specific estimate parameters.
include <JIMNY_JB74_RC10_body_geometry_v03.scad>

/* [Export selection] */
body_part = "assembly"; // [assembly,front_fender_L,front_fender_R,door_L,door_R,rear_quarter_L,rear_quarter_R,roof,floor,hood,tailgate,front_bumper,rear_bumper,flares,front_mask,glazing,exterior_trim,interior,spare_wheel,joint_backers]

scale([10 / scale_ratio, 10 / scale_ratio, 10 / scale_ratio]) {
    if (body_part == "assembly") body_assembly();
    else if (body_part == "front_fender_L") body_front_fender(1);
    else if (body_part == "front_fender_R") body_front_fender(-1);
    else if (body_part == "door_L") body_door(1);
    else if (body_part == "door_R") body_door(-1);
    else if (body_part == "rear_quarter_L") body_rear_quarter(1);
    else if (body_part == "rear_quarter_R") body_rear_quarter(-1);
    else if (body_part == "roof") body_roof();
    else if (body_part == "floor") body_interior_floor();
    else if (body_part == "hood") body_hood();
    else if (body_part == "tailgate") body_tailgate();
    else if (body_part == "front_bumper") body_front_bumper();
    else if (body_part == "rear_bumper") body_rear_bumper();
    else if (body_part == "flares") body_fender_flares();
    else if (body_part == "front_mask") body_front_mask();
    else if (body_part == "glazing") body_glazing();
    else if (body_part == "exterior_trim") body_exterior_trim();
    else if (body_part == "interior") body_interior();
    else if (body_part == "spare_wheel") body_spare_wheel();
    else if (body_part == "joint_backers") body_side_joint_backers();
    else assert(false, "Unknown body_part selector");
}
