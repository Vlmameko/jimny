// BODY-032: transparent glazing inserts
include <../JIMNY_JB74_RC10_body_geometry_v03.scad>
scale([10 / scale_ratio, 10 / scale_ratio, 10 / scale_ratio])
    body_glazing();
