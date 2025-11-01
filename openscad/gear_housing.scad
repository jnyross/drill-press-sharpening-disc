// Gear Housing with Dust Seals
// Fully encloses bevel gears to prevent dust contamination
// Split design for assembly
// Material: PETG or Carbon Fiber Nylon
// Print settings: 0.2mm layers, 30% infill

include <BOSL2/std.scad>

// === MAIN GEAR HOUSING BASE ===
module gear_housing_base() {
    housing_length = 200;
    housing_width = 200;
    housing_height = 130;
    wall_thickness = 4;

    difference() {
        // Outer shell
        cuboid([housing_length, housing_width, housing_height],
               rounding=4, edges=[FRONT+LEFT, FRONT+RIGHT, BACK+LEFT, BACK+RIGHT],
               anchor=BOTTOM);

        // Inner cavity
        translate([0, 0, wall_thickness])
            cuboid([housing_length - 2*wall_thickness,
                    housing_width - 2*wall_thickness,
                    housing_height],
                   rounding=2,
                   anchor=BOTTOM);

        // Horizontal shaft passage (12mm + clearance)
        translate([-housing_length/2 - 1, 0, 65])
            rotate([0, 90, 0])
                cylinder(h = housing_length + 2, d = 13, $fn=60);

        // Vertical shaft passage (10mm + clearance)
        translate([40, 0, -1])
            cylinder(h = housing_height + 2, d = 11, $fn=60);

        // Access window for gear mesh inspection
        translate([housing_length/2 - wall_thickness - 1, 0, 50])
            cuboid([wall_thickness + 2, 60, 60], rounding=5);

        // Mounting holes on base (M5) - 6 holes
        for(x = [-housing_length/2 + 20 : (housing_length - 40)/4 : housing_length/2 - 20]) {
            for(y = [-housing_width/2 + 15, housing_width/2 - 15]) {
                translate([x, y, -1])
                    cylinder(h = wall_thickness + 2, d = 5.2, $fn=30);
            }
        }

        // Ventilation slots (prevents heat buildup)
        for(i = [-2:2]) {
            translate([housing_length/2 - wall_thickness - 1, i * 15, 90])
                cuboid([wall_thickness + 2, 8, 30]);
        }
    }

    // Bearing mounting bosses
    // Horizontal shaft bearing mounts
    for(x = [-70, 70]) {
        translate([x, 0, 65])
            rotate([0, 90, 0])
                difference() {
                    cylinder(h = 12, d = 40, $fn=60, center=true);
                    cylinder(h = 14, d = 13, $fn=60, center=true);

                    // Mounting screw holes (M4)
                    for(angle = [45:90:315]) {
                        rotate([0, 0, angle])
                            translate([16, 0, 0])
                                cylinder(h = 14, d = 4.2, $fn=30, center=true);
                    }
                }
    }

    // Vertical shaft bearing mount
    translate([40, 0, wall_thickness])
        difference() {
            cylinder(h = 8, d = 42, $fn=60);
            translate([0, 0, -1])
                cylinder(h = 10, d = 11, $fn=60);

            // Mounting screw holes (M4)
            for(angle = [45:90:315]) {
                rotate([0, 0, angle])
                    translate([18, 0, -1])
                        cylinder(h = 10, d = 4.2, $fn=30);
            }
        }

    // Cover alignment pins (4 pins)
    for(x = [-housing_length/2 + 10, housing_length/2 - 10]) {
        for(y = [-housing_width/2 + 10, housing_width/2 - 10]) {
            translate([x, y, housing_height - 2])
                cylinder(h = 4, d = 6, $fn=30);
        }
    }
}

// === GEAR HOUSING COVER ===
module gear_housing_cover() {
    housing_length = 200;
    housing_width = 200;
    wall_thickness = 4;
    cover_height = 8;

    difference() {
        union() {
            // Main cover plate
            cuboid([housing_length, housing_width, cover_height],
                   rounding=4, edges=[FRONT+LEFT, FRONT+RIGHT, BACK+LEFT, BACK+RIGHT],
                   anchor=BOTTOM);

            // Inspection window frame
            translate([housing_length/2 - wall_thickness - 10, 0, cover_height])
                difference() {
                    cuboid([20, 70, 3], rounding=2);
                    cuboid([10, 60, 4], rounding=2);
                }
        }

        // Alignment pin holes
        for(x = [-housing_length/2 + 10, housing_length/2 - 10]) {
            for(y = [-housing_width/2 + 10, housing_width/2 - 10]) {
                translate([x, y, -1])
                    cylinder(h = cover_height + 2, d = 6.2, $fn=30);
            }
        }

        // Mounting screw holes (M4) - 8 holes around perimeter
        for(x = [-housing_length/2 + 20, -housing_length/2 + 60, housing_length/2 - 60, housing_length/2 - 20]) {
            for(y = [-housing_width/2 + 20, housing_width/2 - 20]) {
                translate([x, y, -1])
                    cylinder(h = cover_height + 2, d = 4.5, $fn=30);
            }
        }

        // Inspection window (PETG insert will go here)
        translate([housing_length/2 - wall_thickness - 10, 0, -1])
            cuboid([8, 58, cover_height + 2], rounding=2);

        // Handle grip
        translate([0, housing_width/2 - 5, cover_height/2])
            rotate([90, 0, 0])
                cylinder(h = 6, d = 25, $fn=40, center=true);
    }

    // Text label
    translate([0, 0, cover_height - 0.5])
        linear_extrude(1)
            text("GEARS", size=12, halign="center", valign="center", font="Arial:style=Bold");
}

// === LABYRINTH SEAL (fits around shafts) ===
module labyrinth_seal(shaft_dia) {
    seal_od = shaft_dia + 8;
    seal_height = 12;

    difference() {
        union() {
            cylinder(h = seal_height, d = seal_od, $fn=60);

            // Outer mounting flange
            cylinder(h = 2, d = seal_od + 8, $fn=60);

            // Labyrinth grooves
            for(z = [3, 6, 9]) {
                translate([0, 0, z])
                    cylinder(h = 2, d = seal_od - 2, $fn=60);
            }
        }

        // Shaft clearance
        translate([0, 0, -1])
            cylinder(h = seal_height + 2, d = shaft_dia + 0.5, $fn=60);

        // Mounting screw holes (M3) - 4 holes
        for(angle = [45:90:315]) {
            rotate([0, 0, angle])
                translate([seal_od/2 + 2, 0, -1])
                    cylinder(h = 4, d = 3.2, $fn=20);
        }
    }
}

// === RENDER SELECTION ===
render_part = "base"; // Options: "base", "cover", "seal_12mm", "seal_10mm", "all"

if (render_part == "base") {
    gear_housing_base();
}
else if (render_part == "cover") {
    gear_housing_cover();
}
else if (render_part == "seal_12mm") {
    labyrinth_seal(12);
}
else if (render_part == "seal_10mm") {
    labyrinth_seal(10);
}
else if (render_part == "all") {
    gear_housing_base();

    translate([0, 0, 130])
        gear_housing_cover();

    translate([120, 0, 0])
        labyrinth_seal(12);

    translate([150, 0, 0])
        labyrinth_seal(10);
}
