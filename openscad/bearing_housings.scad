// Bearing Housings for Drill Press Sharpening Disc
// Horizontal shaft: 6001-2RS bearings (12mm ID, 28mm OD, 8mm W)
// Vertical shaft: 6000-2RS bearings (10mm ID, 26mm OD, 8mm W)
// Material: Carbon Fiber Nylon or PETG
// Print settings: 0.2mm layers, 40% infill, no supports needed

include <BOSL2/std.scad>

// === HORIZONTAL BEARING HOUSING (for 6001-2RS) ===
module horizontal_bearing_housing() {
    bearing_od = 28;
    bearing_id = 12;
    bearing_width = 8;
    bearing_clearance = 0.2;

    housing_width = bearing_width + 4;
    housing_height = 50;
    housing_depth = 45;

    difference() {
        union() {
            // Main body
            cuboid([housing_depth, housing_width + 10, housing_height],
                   rounding=3, edges=[FRONT+LEFT, FRONT+RIGHT, BACK+LEFT, BACK+RIGHT],
                   anchor=BOTTOM);

            // Base mounting flange
            translate([0, 0, 0])
                cuboid([housing_depth + 10, housing_width + 20, 8],
                       rounding=2, edges=[FRONT+LEFT, FRONT+RIGHT, BACK+LEFT, BACK+RIGHT],
                       anchor=BOTTOM);

            // Bearing seat boss
            translate([0, 0, housing_height - 20])
                rotate([0, 90, 0])
                    cylinder(h = housing_depth, d = bearing_od + 6, center=true, $fn=60);
        }

        // Bearing bore
        translate([0, 0, housing_height - 20])
            rotate([0, 90, 0])
                cylinder(h = housing_depth + 2, d = bearing_od + bearing_clearance, center=true, $fn=60);

        // Shaft passage
        translate([0, 0, housing_height - 20])
            rotate([0, 90, 0])
                cylinder(h = housing_depth + 4, d = bearing_id + 0.5, center=true, $fn=60);

        // Bearing retention lip (split design for bearing installation)
        translate([housing_depth/2 - 3, 0, housing_height - 20])
            rotate([0, 90, 0])
                cylinder(h = 4, d = bearing_od + 3, $fn=60);

        // Mounting holes (M5) - 4 holes on base flange
        for(x = [-housing_depth/2 - 3, housing_depth/2 + 3]) {
            for(y = [-housing_width/2 - 6, housing_width/2 + 6]) {
                translate([x, y, -1])
                    cylinder(h = 10, d = 5.2, $fn=30);

                // Counterbore for bolt heads
                translate([x, y, 3])
                    cylinder(h = 6, d = 10, $fn=30);
            }
        }

        // Cable management slot
        translate([-housing_depth/2 - 1, 0, 5])
            cuboid([2, 8, 15]);
    }
}

// === VERTICAL BEARING HOUSING (for 6000-2RS) ===
module vertical_bearing_housing() {
    bearing_od = 26;
    bearing_id = 10;
    bearing_width = 8;
    bearing_clearance = 0.2;

    housing_dia = bearing_od + 12;
    housing_height = 25;

    difference() {
        union() {
            // Main cylindrical body
            cylinder(h = housing_height, d = housing_dia, $fn=60);

            // Mounting flange
            cylinder(h = 6, d = housing_dia + 16, $fn=60);

            // Reinforcement ribs
            for(angle = [0:90:270]) {
                rotate([0, 0, angle])
                    translate([housing_dia/2, 0, housing_height/2])
                        cube([8, 3, housing_height], center=true);
            }
        }

        // Bearing bore
        translate([0, 0, housing_height - bearing_width - 1])
            cylinder(h = bearing_width + 2, d = bearing_od + bearing_clearance, $fn=60);

        // Shaft passage
        translate([0, 0, -1])
            cylinder(h = housing_height + 2, d = bearing_id + 0.5, $fn=60);

        // Bearing retention groove
        translate([0, 0, housing_height - 2])
            cylinder(h = 3, d = bearing_od + 1, $fn=60);

        // Mounting holes (M4) - 4 holes on flange
        for(angle = [45:90:315]) {
            rotate([0, 0, angle])
                translate([housing_dia/2 + 5, 0, -1])
                    cylinder(h = 8, d = 4.2, $fn=30);
        }

        // Set screw access for shaft collar
        translate([housing_dia/2 - 2, 0, housing_height/2])
            rotate([0, 90, 0])
                cylinder(h = 6, d = 5, $fn=30);
    }
}

// === RENDER SELECTION ===
render_part = "horizontal"; // Options: "horizontal", "vertical", "both"

if (render_part == "horizontal") {
    horizontal_bearing_housing();
}
else if (render_part == "vertical") {
    vertical_bearing_housing();
}
else if (render_part == "both") {
    horizontal_bearing_housing();

    translate([0, 80, 0])
        vertical_bearing_housing();
}
