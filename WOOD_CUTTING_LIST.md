# Wood Cutting List - Drill Press Sharpening Disc

## Plywood Components

### Main Base Plate
- **Material**: 15mm (3/4") Birch Plywood or Baltic Birch
- **Dimensions**: 350mm L x 280mm W x 15mm H (13.78" x 11.02" x 0.59")
- **Quantity**: 1
- **Notes**:
  - Round corners with 5mm radius
  - Central clearance hole: 100mm diameter, centered at [0, 50mm]
  - Grid of mounting holes: M5 (5.2mm drill), 50mm spacing
  - 4× corner clamp holes: M6 (6.5mm drill)
  - Finish: Polyurethane or Danish oil recommended

### Side Support Panels
- **Material**: 12mm (1/2") Birch Plywood
- **Dimensions**: 200mm H x 280mm W x 12mm thick (7.87" x 11.02" x 0.47")
- **Quantity**: 2 (left and right)
- **Notes**:
  - Used only if additional vertical support needed
  - Can be replaced with 3D printed components
  - Round top corners with 3mm radius

### Tool Rest Mounting Block (Optional wooden version)
- **Material**: 15mm Hardwood (Maple or Oak preferred)
- **Dimensions**: 80mm L x 50mm W x 50mm H
- **Quantity**: 1
- **Notes**:
  - Can be replaced with 3D printed version
  - If making wooden version: drill 8mm hole for pivot rod
  - Add M5 threaded insert for locking bolt

## MDF Components

### Sanding Disc
- **Material**: 6mm MDF (Medium Density Fiberboard)
- **Dimensions**: 250mm diameter x 6mm thick (10" diameter x 0.24")
- **Quantity**: 3-5 (make spares for different grit setups)
- **Cutting Instructions**:
  1. Mark center point accurately
  2. Use compass or trammel to draw 250mm diameter circle
  3. Cut with jigsaw or bandsaw
  4. Sand edge smooth and round over slightly
  5. Drill center hole: 25mm diameter
  6. Drill 4× index pin holes: 4mm diameter at 60mm radius, 90° apart (at 45°, 135°, 225°, 315°)
  7. Drill 8× mounting screw holes: 4mm diameter at 100mm radius, 45° spacing

### MDF Disc Drilling Template
- **Option 1**: Print the 3D template from `disc_hub.scad` (render_part = "template")
- **Option 2**: Create wooden template using these measurements:
  - 250mm diameter outer ring
  - 25mm center hole
  - 4× 4mm index pin holes at 60mm radius
  - 8× 4mm screw holes at 100mm radius
  - Use template as drill guide for all MDF discs

## Metal Components (NOT wood, but listed for completeness)

### Horizontal Shaft
- **Material**: 12mm diameter hardened steel rod
- **Length**: 320mm (12.60")
- **Quantity**: 1
- **Notes**:
  - Silver steel or drill rod preferred
  - Cut flat spots for set screws (2mm deep, 10mm wide)
  - Or cut 4mm deep × 4mm wide keyway for positive drive

### Vertical Drive Shaft
- **Material**: 10mm diameter steel rod
- **Length**: 180mm (7.09")
- **Quantity**: 1
- **Notes**:
  - Silver steel or drill rod
  - Must fit drill press chuck (typically 1.5-13mm capacity)
  - Cut flat spot on bottom for drill chuck set screw

### Tool Rest Rod
- **Material**: 8mm diameter aluminum or steel rod
- **Length**: 220mm (8.66")
- **Quantity**: 1
- **Notes**:
  - Aluminum is lighter and easier to work
  - Steel is more rigid
  - No machining required

## Cutting Diagram

```
Main Base Plate (350mm x 280mm):
╔════════════════════════════════════════╗
║  ○    ○    ○    ○    ○    ○    ○      ║
║                                        ║
║  ○    ○    ○    ⊗    ○    ○    ○      ║
║                ╱ ╲                    ║
║  ○    ○    ○ ⊗   ⊗ ○    ○    ○      ║
║              ╲ ⊗ ╱                   ║
║  ○    ○    ○    ⊗    ○    ○    ○      ║
║       (chuck clearance)                ║
║  ○    ○    ○    ○    ○    ○    ○      ║
╚════════════════════════════════════════╝
  ○ = M5 mounting holes (5.2mm)
  ⊗ = Central clearance (100mm dia)


MDF Disc (250mm diameter):
     ╭─────────────────────────────╮
    ╱     ○           ○            ╲
   │                               │
   │   ○       ●       ●       ○   │
   │            ⊕                  │
   │   ●       ●       ●       ●   │
   │                               │
    ╲     ●           ●            ╱
     ╰─────────────────────────────╯
  ⊕ = Center hole (25mm)
  ● = Index pin holes (4mm)
  ○ = Mounting screws (4mm)
```

## Material Shopping List

- 1× sheet 15mm Birch plywood (600mm x 600mm minimum)
- 1× sheet 12mm Birch plywood (400mm x 600mm) - optional
- 1× sheet 6mm MDF (300mm x 300mm minimum) - buy extra for multiple discs
- 12mm diameter steel rod (400mm length to allow for cutting)
- 10mm diameter steel rod (250mm length)
- 8mm diameter aluminum rod (250mm length)

## Tools Required for Wood Cutting

1. Table saw or circular saw (for plywood sheets)
2. Jigsaw or bandsaw (for curves)
3. Drill press (for accurate hole placement)
4. Drill bits: 4mm, 5mm, 6.5mm, 8mm, 25mm, 100mm (hole saw)
5. Compass or trammel for marking circles
6. Sanders: orbital sander and hand sanding blocks
7. Clamps for holding work
8. Measuring tools: ruler, square, calipers

## Finishing

- Sand all plywood edges smooth (80, 120, 220 grit progression)
- Round over all exposed edges slightly
- Apply polyurethane, Danish oil, or shellac finish
- Allow to dry completely before assembly
- MDF discs: seal with thin shellac or polyurethane before applying sandpaper

## Safety Notes

- Always wear safety glasses when cutting
- Use push sticks with table saw
- Secure workpieces firmly before drilling
- MDF creates fine dust - wear dust mask
- Check for accurate measurements before cutting - measure twice!
