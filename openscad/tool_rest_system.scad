// Tool Rest System with Angle Adjustment
// Adjustable 0-45° with detents at 20°, 25°, 30°
// Rod diameter: 8mm
// Material: PETG or Carbon Fiber Nylon
// Print settings: 0.2mm layers, 40% infill

include <BOSL2/std.scad>

// === TOOL REST HOLDER (Base Mount) ===
module tool_rest_holder() {
    holder_width = 60;
    holder_height = 100;
    holder_depth = 50;
    rod_dia = 8;

    difference() {
        union() {
            // Main body
            cuboid([holder_width, holder_depth, holder_height],
                   rounding=4, edges=[FRONT+LEFT, FRONT+RIGHT, BACK+LEFT, BACK+RIGHT],
                   anchor=BOTTOM);

            // Base mounting flange
            cuboid([holder_width + 20, holder_depth + 10, 8],
                   rounding=3, edges=[FRONT+LEFT, FRONT+RIGHT, BACK+LEFT, BACK+RIGHT],
                   anchor=BOTTOM);

            // Pivot reinforcement
            translate([0, 0, 60])
                rotate([0, 90, 0])
                    cylinder(h = holder_width, d = 20, center=true, $fn=60);
        }

        // Pivot hole for adjustment rod
        translate([0, 0, 60])
            rotate([0, 90, 0])
                cylinder(h = holder_width + 2, d = rod_dia + 0.3, center=true, $fn=60);

        // Clamp split
        translate([0, holder_depth/2 - 5, 40])
            cube([holder_width + 2, 12, 50], center=true);

        // Clamp bolt hole (M5)
        translate([0, holder_depth/2 + 2, 60])
            rotate([90, 0, 0])
                cylinder(h = 15, d = 5.2, $fn=30);

        // Nut trap for clamp bolt
        translate([0, holder_depth/2 - 10, 60])
            rotate([90, 0, 0])
                cylinder(h = 5, d = 9, $fn=6);

        // Base mounting holes (M5) - 4 holes
        for(x = [-(holder_width + 20)/2 + 8, (holder_width + 20)/2 - 8]) {
            for(y = [-(holder_depth + 10)/2 + 5, (holder_depth + 10)/2 - 5]) {
                translate([x, y, -1])
                    cylinder(h = 10, d = 5.2, $fn=30);
            }
        }

        // Height adjustment slots
        for(z = [25, 85]) {
            translate([holder_width/2 - 2, 0, z])
                hull() {
                    cylinder(h = 15, d = 5.2, $fn=30);
                    translate([0, 0, 20])
                        cylinder(h = 15, d = 5.2, $fn=30);
                }
        }
    }

    // Angle indicators
    for(angle = [0, 20, 25, 30, 45]) {
        rotate([angle, 0, 0])
            translate([holder_width/2 - 1, 40, 60])
                linear_extrude(1)
                    text(str(angle, "°"), size=5, halign="center", font="Arial:style=Bold");
    }
}

// === TOOL REST ARM ===
module tool_rest_arm() {
    arm_length = 220;
    rod_dia = 8;
    pivot_block_width = 45;
    pivot_block_height = 30;

    difference() {
        union() {
            // Pivot block
            cuboid([pivot_block_width, pivot_block_height, pivot_block_width],
                   rounding=3, edges="Z");

            // Rest surface arm
            translate([arm_length/2 + pivot_block_width/2, 0, 0])
                cuboid([arm_length, 18, 12], rounding=2, edges="Z");

            // Vertical support ribs
            for(x = [pivot_block_width/2 + 30 : 40 : arm_length + pivot_block_width/2 - 20]) {
                translate([x, 0, -pivot_block_width/2 + 6])
                    cube([3, 16, 25], center=true);
            }

            // Front lip (prevents tool from sliding off)
            translate([arm_length + pivot_block_width/2 - 3, 0, 3])
                cuboid([6, 18, 18], rounding=2, edges="Z");
        }

        // Pivot rod hole
        rotate([0, 90, 0])
            cylinder(h = pivot_block_width + 2, d = rod_dia + 0.2, center=true, $fn=60);

        // Detent notches for angle stops (20°, 25°, 30°)
        for(angle = [20, 25, 30]) {
            rotate([angle, 0, 0])
                translate([0, pivot_block_height/2 - 2, 0])
                    cylinder(h = 10, d = 8, $fn=30);
        }

        // Locking bolt hole
        translate([0, 0, pivot_block_width/2 - 8])
            cylinder(h = 10, d = 5.2, $fn=30);

        // Nut trap for locking bolt
        translate([0, 0, pivot_block_width/2 - 2])
            cylinder(h = 5, d = 9, $fn=6);
    }

    // Anti-slip serrations on rest surface
    for(x = [pivot_block_width/2 + 15 : 5 : arm_length + pivot_block_width/2 - 10]) {
        translate([x, 0, 6.5])
            cube([1, 16, 1], center=true);
    }
}

// === ANGLE GAUGE BLOCKS ===
module angle_block(angle) {
    block_width = 30;
    block_length = 50;
    block_height = tan(angle) * block_length;

    difference() {
        // Angled wedge
        hull() {
            translate([0, 0, 0])
                cube([block_width, block_length, 1], center=true);
            translate([0, 0, block_height])
                cube([block_width, 1, 1], center=true);
        }

        // Finger grip
        translate([0, -block_length/2 + 8, block_height/2])
            rotate([90, 0, 0])
                cylinder(h = 6, d = 20, $fn=40);
    }

    // Label
    translate([0, block_length/4, 1])
        linear_extrude(1)
            text(str(angle, "°"), size=8, halign="center", valign="center", font="Arial:style=Bold");

    // Reference edge
    translate([0, block_length/2 - 0.5, block_height/2])
        cube([block_width + 2, 1, block_height + 2], center=true);
}

// === RENDER SELECTION ===
render_part = "holder"; // Options: "holder", "arm", "angle_20", "angle_25", "angle_30", "all"

if (render_part == "holder") {
    tool_rest_holder();
}
else if (render_part == "arm") {
    tool_rest_arm();
}
else if (render_part == "angle_20") {
    angle_block(20);
}
else if (render_part == "angle_25") {
    angle_block(25);
}
else if (render_part == "angle_30") {
    angle_block(30);
}
else if (render_part == "all") {
    tool_rest_holder();

    translate([0, 100, 0])
        tool_rest_arm();

    translate([80, -40, 0])
        angle_block(20);

    translate([120, -40, 0])
        angle_block(25);

    translate([160, -40, 0])
        angle_block(30);
}
