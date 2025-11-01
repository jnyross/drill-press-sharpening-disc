// Disc Hub for 250mm MDF Disc
// Mounts MDF disc to 12mm horizontal shaft
// Features: Pin indexing for quick disc changes
// Material: Carbon Fiber Nylon
// Print settings: 0.2mm layers, 50% infill

include <BOSL2/std.scad>

module disc_hub() {
    shaft_dia = 12;
    hub_dia = 80;
    hub_height = 12;
    disc_thickness = 6;

    difference() {
        union() {
            // Main hub body
            cylinder(h = hub_height, d = hub_dia, $fn=80);

            // Disc mounting plate
            translate([0, 0, hub_height])
                cylinder(h = 3, d = 140, $fn=80);

            // Center boss for disc alignment
            translate([0, 0, hub_height + 3])
                cylinder(h = disc_thickness - 1, d = 25, $fn=60);

            // Reinforcement ribs (8 ribs)
            for(angle = [0:45:315]) {
                rotate([0, 0, angle])
                    hull() {
                        translate([hub_dia/2, 0, hub_height/2])
                            cube([55, 3, hub_height], center=true);
                        translate([25, 0, hub_height + 1.5])
                            cube([1, 3, 3], center=true);
                    }
            }

            // Index pin posts (4 pins at 90°)
            for(angle = [45:90:315]) {
                rotate([0, 0, angle])
                    translate([60, 0, hub_height + 3])
                        cylinder(h = disc_thickness + 2, d = 8, $fn=30);
            }
        }

        // Shaft bore with keyway
        translate([0, 0, -1]) {
            cylinder(h = hub_height + 2, d = shaft_dia, $fn=60);

            // Keyway
            translate([shaft_dia/2 - 2, -2, 0])
                cube([4, 4, hub_height + 2]);
        }

        // Set screw holes (M4) - three at 120°
        for(angle = [0:120:240]) {
            rotate([0, 0, angle])
                translate([shaft_dia/2 + 3, 0, hub_height/2])
                    rotate([0, 90, 0])
                        cylinder(h = 15, d = 4.2, $fn=30);
        }

        // Index pin holes (4mm dowel pins)
        for(angle = [45:90:315]) {
            rotate([0, 0, angle])
                translate([60, 0, hub_height + 2.5])
                    cylinder(h = disc_thickness + 3, d = 4.2, $fn=30);
        }

        // Mounting screw holes (M4) - 8 holes in disc plate
        for(angle = [22.5:45:337.5]) {
            rotate([0, 0, angle])
                translate([100, 0, hub_height])
                    cylinder(h = 5, d = 4.5, $fn=30);
        }

        // Weight reduction - circular pocket pattern
        for(angle = [0:30:330]) {
            rotate([0, 0, angle])
                translate([40, 0, hub_height + 1])
                    cylinder(h = 4, d = 12, $fn=30);
        }
    }

    // Helper text for orientation
    translate([0, 0, hub_height + 3])
        linear_extrude(0.5)
            text("TOP", size=8, halign="center", valign="center", font="Arial:style=Bold");
}

// === MDF DISC TEMPLATE ===
// Print this to use as a drilling template for the MDF disc
module disc_template() {
    disc_dia = 250;

    difference() {
        cylinder(h = 2, d = disc_dia, $fn=200);

        // Center hole
        translate([0, 0, -1])
            cylinder(h = 4, d = 25.5, $fn=60);

        // Index pin holes
        for(angle = [45:90:315]) {
            rotate([0, 0, angle])
                translate([60, 0, -1])
                    cylinder(h = 4, d = 4.5, $fn=30);
        }

        // Mounting screw holes
        for(angle = [22.5:45:337.5]) {
            rotate([0, 0, angle])
                translate([100, 0, -1])
                    cylinder(h = 4, d = 4.5, $fn=30);
        }

        // Cut most of template away - just leave alignment rings
        translate([0, 0, -1])
            cylinder(h = 4, d = disc_dia - 10, $fn=200);

        difference() {
            translate([0, 0, -1])
                cylinder(h = 4, d = 115, $fn=100);
            translate([0, 0, -1])
                cylinder(h = 4, d = 105, $fn=100);
        }
    }

    // Radius markers
    for(angle = [0:45:315]) {
        rotate([0, 0, angle])
            translate([disc_dia/2 - 3, 0, 0])
                cube([6, 1, 2], center=true);
    }
}

// === RENDER SELECTION ===
render_part = "hub"; // Options: "hub", "template", "both"

if (render_part == "hub") {
    disc_hub();
}
else if (render_part == "template") {
    disc_template();
}
else if (render_part == "both") {
    disc_hub();

    translate([0, 180, 0])
        disc_template();
}
