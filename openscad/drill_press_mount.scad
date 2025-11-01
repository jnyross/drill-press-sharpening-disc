// Drill Press Mounting Bracket
// Clamps to Bosch PBD 40 table (250 x 250mm)
// Material: PETG or Carbon Fiber Nylon
// Print settings: 0.2mm layers, 40% infill

include <BOSL2/std.scad>

// === MAIN MOUNTING BASE ===
module drill_press_mount_base() {
    base_length = 350;
    base_width = 280;
    base_thickness = 15;

    difference() {
        union() {
            // Main base plate
            cuboid([base_length, base_width, base_thickness],
                   rounding=5, edges=[FRONT+LEFT, FRONT+RIGHT, BACK+LEFT, BACK+RIGHT],
                   anchor=BOTTOM);

            // Reinforcement ribs (cross pattern)
            for(x = [-base_length/2 + 60 : 60 : base_length/2 - 60]) {
                translate([x, 0, base_thickness])
                    cube([4, base_width - 20, 12], center=true);
            }
            for(y = [-base_width/2 + 60 : 60 : base_width/2 - 60]) {
                translate([0, y, base_thickness])
                    cube([base_length - 20, 4, 12], center=true);
            }

            // Drill press table registration blocks (fit against table edges)
            // Front edge
            translate([0, base_width/2 - 8, base_thickness])
                cube([200, 16, 20], center=true);

            // Left edge
            translate([-base_length/2 + 8, 0, base_thickness])
                cube([16, 200, 20], center=true);
        }

        // Central clearance for drill chuck
        translate([0, 50, -1])
            cylinder(h = base_thickness + 2, d = 100, $fn=80);

        // Mounting holes for components (M5) - Grid pattern
        for(x = [-base_length/2 + 40 : 50 : base_length/2 - 40]) {
            for(y = [-base_width/2 + 40 : 50 : base_width/2 - 40]) {
                // Skip holes in central clearance area
                if (sqrt(pow(x, 2) + pow(y - 50, 2)) > 55) {
                    translate([x, y, -1])
                        cylinder(h = base_thickness + 2, d = 5.2, $fn=30);

                    // Hex nut traps on bottom
                    translate([x, y, -1])
                        cylinder(h = 6, d = 9, $fn=6);
                }
            }
        }

        // Clamp bolt holes (M6) - 4 corners
        for(x = [-base_length/2 + 20, base_length/2 - 20]) {
            for(y = [-base_width/2 + 20, base_width/2 - 20]) {
                translate([x, y, -1])
                    cylinder(h = base_thickness + 2, d = 6.5, $fn=30);
            }
        }

        // Cable management channels
        translate([-base_length/2 + 30, base_width/2 - 25, base_thickness - 5])
            cuboid([40, 15, 6], rounding=2);

        translate([base_length/2 - 30, -base_width/2 + 25, base_thickness - 5])
            cuboid([40, 15, 6], rounding=2);
    }

    // Anti-slip pads (TPU inserts or rubber pads go here)
    for(x = [-base_length/2 + 40, 0, base_length/2 - 40]) {
        for(y = [-base_width/2 + 40, base_width/2 - 40]) {
            translate([x, y, 1.5])
                cylinder(h = 3, d = 20, $fn=40);
        }
    }
}

// === QUICK RELEASE CLAMP ===
module quick_release_clamp() {
    clamp_length = 80;
    clamp_width = 30;
    clamp_thickness = 8;

    difference() {
        union() {
            // Main clamp body
            cuboid([clamp_length, clamp_width, clamp_thickness],
                   rounding=3, edges="Z");

            // Lever arm
            translate([clamp_length/2 - 10, 0, 0])
                rotate([0, 0, -30])
                    cuboid([60, 15, clamp_thickness],
                           rounding=2, edges="Z");

            // Cam lobe
            translate([clamp_length/2 + 20, 0, 0])
                rotate([0, 0, -30])
                    cylinder(h = clamp_thickness, d = 25, $fn=60, center=true);
        }

        // Pivot bolt hole (M6)
        translate([0, 0, 0])
            cylinder(h = clamp_thickness + 2, d = 6.5, $fn=30, center=true);

        // Table edge slot
        translate([-clamp_length/2 + 15, 0, 0])
            cuboid([15, 20, clamp_thickness + 2]);

        // Finger grip cutouts
        translate([clamp_length/2 + 20, 0, 0])
            for(angle = [-30:120:330]) {
                rotate([0, 0, angle])
                    translate([10, 0, 0])
                        cylinder(h = clamp_thickness + 2, d = 6, $fn=30, center=true);
            }
    }

    // Grip serrations on lever
    for(x = [clamp_length/2 : 4 : clamp_length/2 + 40]) {
        translate([x, 0, clamp_thickness/2 - 0.5])
            rotate([0, 0, -30])
                cube([1, 14, 1], center=true);
    }
}

// === RENDER SELECTION ===
render_part = "base"; // Options: "base", "clamp", "both"

if (render_part == "base") {
    drill_press_mount_base();
}
else if (render_part == "clamp") {
    quick_release_clamp();
}
else if (render_part == "both") {
    drill_press_mount_base();

    translate([200, 0, 20])
        rotate([0, 0, 90])
            quick_release_clamp();
}
