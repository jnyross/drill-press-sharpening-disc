# Drill Press Sharpening Disc - Complete Project Specifications

## Equipment Specifications

### Bosch PBD 40 Drill Press
- Speed Range (1st gear): 200-850 RPM (IDEAL for our application)
- Speed Range (2nd gear): 600-2500 RPM
- Table Size: 250 x 250 mm
- Base Plate: 330 x 350 x 30 mm
- Chuck Capacity: 1.5-13 mm
- Motor: 710W

### Bambu Lab H2D 3D Printer
- Build Volume (single nozzle): 325 x 320 x 325 mm
- Build Volume (dual nozzle): 300 x 320 x 325 mm
- Material: Carbon Fiber Nylon (PPA/PA6) - EXCELLENT for gears!

## Design Parameters

### Gear System - Bevel Gears (2:1 Ratio)
Based on expert consensus, using bevel gears instead of worm gears for:
- Higher efficiency (>90% vs 30-60%)
- Lower heat generation
- Better durability with printed materials
- Works perfectly with drill press speed range

**Speed Calculations:**
- 200 RPM input → 100 RPM disc (ultra-fine honing)
- 400 RPM input → 200 RPM disc (ideal sharpening)
- 600 RPM input → 300 RPM disc (moderate work)
- 850 RPM input → 425 RPM disc (fast removal)

### Gear Specifications
- **Pinion (vertical)**: 30 teeth, module 3.0, 10mm bore
- **Gear wheel (horizontal)**: 60 teeth, module 3.0, 12mm bore
- **Ratio**: 2:1
- **Material**: Carbon fiber nylon (PPA/PA6)
- **Pitch diameter**: Pinion 90mm, Wheel 180mm
- **Pressure angle**: 20°
- **Bevel angle**: 90° (for right-angle drive)

### Disc Assembly
- **Disc diameter**: 250mm (10 inches) - maximizes work surface
- **Disc material**: 6mm MDF with hook-and-loop backing
- **Disc height above base**: 60mm (comfortable working height)
- **Sandpaper attachment**: Hook-and-loop (Velcro) system

### Structural Dimensions
- **Overall base**: 350mm L x 280mm W x 15mm H (plywood)
- **Side panels**: 200mm H x 280mm W x 12mm thick
- **Gear housing**: Enclosed box 180mm x 180mm x 120mm
- **Horizontal shaft**: 12mm diameter, 320mm length
- **Vertical shaft**: 10mm diameter, 180mm length

## Critical Design Features

### Safety Features
1. Full gear enclosure with dust seals
2. Transparent disc guard (PETG or acrylic)
3. Emergency stop access
4. Secure clamping to drill press table
5. Balanced disc design

### Bearing System
- Horizontal shaft: 2× 6001-2RS (12mm ID, 28mm OD, 8mm W) - sealed
- Vertical shaft: 2× 6000-2RS (10mm ID, 26mm OD, 8mm W) - sealed
- Thrust washers: 12mm ID for axial load management

### Tool Rest System
- Adjustable angle: 0-45°
- Fixed detents at: 20°, 25°, 30° (common chisel/plane blade angles)
- Rod diameter: 8mm aluminum or steel
- Length: 220mm
- Height adjustment range: 40-80mm above disc

## Mounting Strategy
The unit will clamp to the Bosch PBD 40's 250x250mm table using:
- 4× M6 bolts through base plate
- 2× Quick-release clamps for easy removal
- Anti-vibration rubber pads

## Next Steps
1. Generate OpenSCAD code for all 3D printed parts
2. Create detailed wood cutting list
3. Compile complete bill of materials
4. Generate assembly instructions with diagrams
