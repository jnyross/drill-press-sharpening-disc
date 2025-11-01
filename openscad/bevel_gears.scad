// Bevel Gears for Drill Press Sharpening Disc
// Using BOSL2 library
// Material: Carbon Fiber Nylon (PPA/PA6)
// Print settings: 0.15mm layers, 100% infill on teeth, supports needed

include <BOSL2/std.scad>
include <BOSL2/gears.scad>

// === CONFIGURATION ===
module_size = 3.0;        // Module 3.0 for strong teeth
pressure_angle = 20;       // Standard pressure angle
pinion_teeth = 30;         // Vertical drive gear
wheel_teeth = 60;          // Horizontal disc gear (2:1 ratio)
pinion_bore = 10;          // 10mm shaft
wheel_bore = 12;           // 12mm shaft
face_width = 18;           // Tooth face width
gear_thickness = 20;       // Gear body thickness
backlash = 0.3;            // Backlash for printed gears

// Calculate pitch diameters
pinion_pitch_dia = pinion_teeth * module_size;
wheel_pitch_dia = wheel_teeth * module_size;

// Calculate cone distance for 90° bevel gears
cone_distance = sqrt(pinion_pitch_dia^2 + wheel_pitch_dia^2) / 2;

echo("=== Gear Specifications ===");
echo(str("Pinion teeth: ", pinion_teeth));
echo(str("Wheel teeth: ", wheel_teeth));
echo(str("Ratio: 1:", wheel_teeth/pinion_teeth));
echo(str("Pinion pitch diameter: ", pinion_pitch_dia, "mm"));
echo(str("Wheel pitch diameter: ", wheel_pitch_dia, "mm"));
echo(str("Cone distance: ", cone_distance, "mm"));
echo(str("Pinion cone angle: ", atan(pinion_teeth/wheel_teeth), "°"));
echo(str("Wheel cone angle: ", atan(wheel_teeth/pinion_teeth), "°"));

// === PINION (VERTICAL DRIVE GEAR) ===
module bevel_pinion() {
    difference() {
        union() {
            // Bevel gear teeth
            bevel_gear(
                teeth = pinion_teeth,
                mate_teeth = wheel_teeth,
                module = module_size,
                pressure_angle = pressure_angle,
                face_width = face_width,
                pitch_angle = atan(pinion_teeth/wheel_teeth),
                backing = gear_thickness,
                backlash = backlash,
                anchor = BOT
            );

            // Hub reinforcement
            cylinder(h = gear_thickness + 10, d = pinion_bore + 8, $fn=60);
        }

        // Central bore with flat for set screw
        translate([0, 0, -1]) {
            cylinder(h = gear_thickness + 12, d = pinion_bore, $fn=60);

            // Flat spot for set screw
            translate([pinion_bore/2 - 1.5, -5, gear_thickness/2])
                cube([3, 10, 8], center=true);
        }

        // Set screw holes (M4) - two at 180°
        for(angle = [0, 180]) {
            rotate([0, 0, angle])
                translate([pinion_bore/2 + 2, 0, gear_thickness/2])
                    rotate([0, 90, 0])
                        cylinder(h = 10, d = 4.2, $fn=30);
        }
    }
}

// === WHEEL (HORIZONTAL DISC GEAR) ===
module bevel_wheel() {
    difference() {
        union() {
            // Bevel gear teeth
            bevel_gear(
                teeth = wheel_teeth,
                mate_teeth = pinion_teeth,
                module = module_size,
                pressure_angle = pressure_angle,
                face_width = face_width,
                pitch_angle = atan(wheel_teeth/pinion_teeth),
                backing = gear_thickness,
                backlash = backlash,
                anchor = BOT
            );

            // Hub reinforcement
            cylinder(h = gear_thickness + 10, d = wheel_bore + 10, $fn=60);

            // Extended shaft mount
            translate([0, 0, -15])
                cylinder(h = 15, d = wheel_bore + 10, $fn=60);
        }

        // Central bore with keyway
        translate([0, 0, -16]) {
            cylinder(h = gear_thickness + 27, d = wheel_bore, $fn=60);

            // Keyway for positive drive
            translate([wheel_bore/2 - 2, -2, 0])
                cube([4, 4, gear_thickness + 27]);
        }

        // Set screw holes (M4) - three at 120°
        for(angle = [0, 120, 240]) {
            rotate([0, 0, angle])
                translate([wheel_bore/2 + 3, 0, 5])
                    rotate([0, 90, 0])
                        cylinder(h = 12, d = 4.2, $fn=30);
        }

        // Weight reduction pockets (8 pockets around hub)
        for(angle = [0:45:315]) {
            rotate([0, 0, angle])
                translate([wheel_bore/2 + 18, 0, -10])
                    cylinder(h = 25, d = 15, $fn=30);
        }
    }
}

// === RENDER SELECTION ===
// Uncomment the part you want to export

render_part = "both"; // Options: "pinion", "wheel", "both", "assembly"

if (render_part == "pinion") {
    bevel_pinion();
}
else if (render_part == "wheel") {
    bevel_wheel();
}
else if (render_part == "both") {
    // Pinion
    translate([-120, 0, 0])
        bevel_pinion();

    // Wheel
    translate([120, 0, 0])
        bevel_wheel();
}
else if (render_part == "assembly") {
    // Show both gears meshed together for verification
    bevel_pinion();

    translate([0, cone_distance * sin(atan(wheel_teeth/pinion_teeth)),
               cone_distance * cos(atan(wheel_teeth/pinion_teeth))])
        rotate([90 - atan(wheel_teeth/pinion_teeth), 0, 0])
            bevel_wheel();
}
