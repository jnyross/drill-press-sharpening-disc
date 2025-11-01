# Assembly Diagrams - Drill Press Sharpening Disc

Visual guides for understanding the complete assembly process.

---

## 1. OVERALL SYSTEM VIEW

### Complete Assembly - Side View

```
                    DRILL PRESS SPINDLE
                           ↓
                    [DRILL CHUCK]
                           |
                           | 10mm Vertical Shaft
                           |
        ╔═══════════════════╪═══════════════════╗
        ║  GEAR HOUSING     |                   ║
        ║                   ↓                   ║
        ║         ┌─────────────────┐          ║
        ║         │   PINION GEAR   │          ║
        ║         │     (30 teeth)  │          ║
        ║         └────────┬────────┘          ║
        ║                  │ mesh              ║
        ║         ┌────────┴────────┐          ║
        ║    ←────│   WHEEL GEAR    │────→     ║
        ║         │    (60 teeth)   │  12mm    ║
        ║         └─────────────────┘  Horiz   ║
        ╚════════════════════════════════Shaft═╝
                                         ↓
        ┌────────────────────────────────────┐
        │     BEARING    BEARING    BEARING  │
        │     HOUSING    HOUSING    HOUSING  │
        └────────────────────────────────────┘
                          ↓
                   ┌─────────────┐
                   │  DISC  HUB  │
                   └──────┬──────┘
                          ↓
                    ╭─────────╮
                   ╱           ╲
                  │  250mm MDF │
                  │    DISC    │
                   ╲           ╱
                    ╰─────────╯
                          ↑
                    [TOOL REST]
```

### Top View - Component Layout

```
                        FRONT
                          ↑

    ┌─────────────────────────────────────────┐
    │                                         │
    │    [GEAR HOUSING]     [VERTICAL]       │
    │         BOX           BEARING           │
    │          ●                ●             │
    │          ╱                               │
    │         ╱  ┌────────────────────┐      │
    │        ╱   │                    │      │
    │   PINION  │   BEVEL GEAR      │      │
    │    GEAR   │     MESH ZONE     │      │
    │        ╲   │                    │      │
    │         ╲  └────────────────────┘      │
    │          ╲                               │
    │           ●─────────────────────●       │
    │      [LEFT BEARING]      [RIGHT BEARING]│
    │           ↑                     ↑        │
    │           └─────────────────────┘        │
    │           12mm HORIZONTAL SHAFT          │
    │                    ↓                     │
    │               ┌─────────┐               │
    │               │ DISC HUB│               │
    │               └─────────┘               │
    │                    ↓                     │
    │              ╭───────────╮              │
    │             ╱             ╲             │
    │            │   250mm DISC │            │
    │             ╲             ╱             │
    │              ╰───────────╯              │
    │                                         │
    │    [TOOL REST]                          │
    │        ═══                              │
    │                                         │
    └─────────────────────────────────────────┘
              PLYWOOD BASE 350×280mm
```

---

## 2. GEAR SYSTEM DETAIL

### Bevel Gear Mesh - 3D View

```
        VERTICAL SHAFT (10mm)
               ↓
        ═══════╪═══════
               │
         ╱─────┴─────╲
        │   PINION    │  ← 30 teeth
        │    GEAR     │     90mm pitch dia
         ╲─────┬─────╱      Module 3.0
               │
               │ 90° ANGLE
               │
        ───────┼───────
               ↓
         ╱─────┴─────╲
        │    WHEEL    │  ← 60 teeth
        │    GEAR     │     180mm pitch dia
         ╲─────┬─────╱      Module 3.0
               │
        ═══════╪═══════
               ↓
        HORIZONTAL SHAFT (12mm)


RATIO: 30:60 = 1:2
Input 400 RPM → Output 200 RPM
```

### Gear Tooth Engagement

```
Side View of Mesh:

        PINION (vertical)
             ╱╲
            ╱  ╲
           ╱    ╲
          ╱  ⚡  ╲  ← Mesh zone
         ╱    ╱  ╲
        ╱    ╱    ╲
       ╱────╱──────╲
      WHEEL (horizontal)

⚡ = Contact point (pressure angle 20°)
Backlash: 0.3mm for printed gears
```

---

## 3. SHAFT & BEARING ASSEMBLY

### Horizontal Shaft Assembly - Exploded View

```
LEFT SIDE                CENTER               RIGHT SIDE

[BEARING]    [SEAL]  [WHEEL GEAR]  [SEAL]    [BEARING]    [HUB]    [DISC]
  6001-2RS     12mm      60T         12mm      6001-2RS     ●        ⊙
     ●          ◯      ╱─────╲       ◯          ●        ╱───╲   ╭─────╮
     │          │     │       │      │          │       │     │  │     │
═════╪══════════╪═════╪═══════╪══════╪══════════╪═══════╪═════╪══╪═════╪═════
     └──────────┘     └───────┘      └──────────┘       └─────┘  └─────┘

     ← 70mm →  ← spacing →  ← spacing →  ← 70mm →    ← 40mm →   ← flush →

    TOTAL SHAFT LENGTH: 320mm (12mm diameter)

● = Bearing position (28mm OD)
◯ = Labyrinth seal (prevents dust ingress)
╱─╲ = Gear hub with set screws
⊙ = MDF disc 250mm diameter
```

### Vertical Shaft Assembly - Exploded View

```
        DRILL CHUCK
            ↓
      ══════╪══════  ← 40mm insertion
            │
      [SEAL] ◯       ← Labyrinth seal
            │
            │
            │ 180mm total length
            │
      [BEARING]      ← 6000-2RS bearing
          ●          ← At housing level
            │
            │
      [PINION]       ← 30T bevel gear
      ╱─────╲        ← Positioned 50mm from bottom
     │       │
     └───────┘
            │
      ══════╪══════  ← Bottom of shaft (flat spot)
```

---

## 4. BEARING HOUSING DETAILS

### Horizontal Bearing Housing - Cross Section

```
        TOP VIEW:               SIDE VIEW:

    ╔═══════════╗           ╔═══════════╗
    ║           ║           ║    ┌─┐    ║
    ║     ●     ║           ║    │●│    ║ ← Bearing boss
    ║   (12mm)  ║           ║    │ │    ║
    ║           ║           ║    └─┘    ║
    ╚═══════════╝           ║           ║
    └───────────┘           ║           ║
      Mounting              ╚═══════════╝
      flange                └───────────┘
                              Base mount

BEARING INSTALLATION:
    Step 1: Press bearing into housing
    ┌─────────┐
    │  ●   ●  │ ← Bearing seats
    │ (28mm)  │    against shoulder
    │  ●   ●  │
    └─────────┘

    Step 2: Shaft passes through
    ═══╪═══════
       │
    Shaft clearance: 12.5mm (0.5mm clearance)
```

### Vertical Bearing Housing - Cross Section

```
        TOP VIEW:                FRONT VIEW:

         ╭───╮                     ┌───┐
        ╱     ╲                    │   │
       │   ●   │                   │ ● │ ← Bearing
       │ (10mm)│                   │   │
        ╲     ╱                    ├───┤
         ╰───╯                     │   │
      ┌───────────┐                │   │
      │  Mounting │                │   │
      │   Flange  │                └───┘
      └───────────┘                 Base

4× M4 mounting holes at 45°, 90°, 135°, 270°
```

---

## 5. DISC HUB & MDF DISC

### Disc Hub Assembly - Exploded View

```
                  MDF DISC (250mm × 6mm)
                  ╭─────────────────────╮
                 ╱                       ╲
                │    ●           ●       │ ← Mounting screws (8×)
                │                        │
                │  ●    ┌─────┐    ●    │ ← Index pins (4×)
                │       │ 25mm│         │    4mm dowel pins
                │       │hole │         │
                │    ●  └─────┘  ●      │
                 ╲                       ╱
                  ╰─────────────────────╯
                           ↓
                     [Hook & Loop
                      Backing Pad]
                           ↓
                    ┌──────────────┐
                    │   DISC HUB   │
                    │              │
                    │   ╭─────╮   │ ← Center boss
                    │   │ 25mm│   │    fits disc hole
                    │   ╰─────╯   │
                    │              │
                    │  ● ● ● ●    │ ← Index pin posts
                    │              │
                    └──────┬───────┘
                           │
                    ═══════╪═══════ ← 12mm shaft
                           │           with keyway
                    [Set Screws × 3]

ASSEMBLY SEQUENCE:
1. Install hub on shaft (align keyway)
2. Tighten 3× M4 set screws
3. Insert 4× dowel pins in posts
4. Apply hook & loop pad to disc
5. Align disc holes with pins
6. Secure with 8× M4 screws
```

### MDF Disc - Hole Pattern (Top View)

```
                     ╭─────────────────────╮
                    ╱         TOP          ╲
                   │                        │
                   │    ○           ○       │ ← Mounting screws
        Reference  │                        │    100mm radius
        Mark  →  ◄─┤  ○       ●       ○    │    8× @ 45° spacing
                   │           ⊕            │
                   │  ○       ●       ○    │ ← Index pins
                   │                        │    60mm radius
                   │    ○           ○       │    4× @ 90° spacing
                    ╲                       ╱
                     ╰─────────────────────╯
                          250mm diameter

LEGEND:
⊕ = Center hole (25mm diameter)
● = Index pin holes (4mm diameter) - at 45°, 135°, 225°, 315°
○ = Mounting screw holes (4mm) - at 22.5°, 67.5°, 112.5°, etc.

CRITICAL: All holes must be centered accurately!
Use printed template from disc_hub.scad
```

---

## 6. GEAR HOUSING ASSEMBLY

### Gear Housing - Exploded View

```
                    [COVER]
                  ╔═══════════╗
                  ║  □  □  □  ║ ← Inspection window
                  ║           ║
                  ║  ●     ●  ║ ← Alignment pins
                  ╚═══════════╝
                        ↓
                  ═══════╪═══════ Vertical shaft
                        │
        ┌───────────────┼───────────────┐
        │   GEAR HOUSING BASE           │
        │                               │
        │    [PINION]      [WHEEL]     │
        │       ╱╲           ╱──╲      │
        │      ╱  ╲         │    │     │
        │     ╱ ⚡ ╲        └────┘     │
        │    ╱    ╱╲                   │
        │   ╱────╱──╲                  │
        │                               │
        │  ●─────────────────────●     │ ← Horizontal shaft
        │  └──bearing bosses────┘     │
        │                               │
        └───────────────────────────────┘
                    ↓
            [MOUNTING HOLES]
            on plywood base

ASSEMBLY ORDER:
1. Install gears on shafts first
2. Test mesh outside housing
3. Position base over gears
4. Bolt bearing housings to internal bosses
5. Verify smooth rotation
6. Install labyrinth seals
7. Add cover with alignment pins
8. Secure with 8× M4 screws
```

### Gear Housing Interior - Top View

```
    ┌─────────────────────────────────┐
    │                                 │
    │        VERTICAL SHAFT           │
    │              ↓                  │
    │          [PINION]               │
    │         ╱       ╲               │
    │        ╱    ⚡    ╲              │
    │       ╱           ╲             │
    │      ╱      ┌──────╲───[WHEEL] │
    │     ╱       │       ╲          │
    │ ●──────────────────────────● │
    │ BEARING    GEAR MESH   BEARING │
    │  BOSS    (allow 5mm     BOSS  │
    │          clearance)            │
    │                                 │
    │  [Ventilation Slots]           │
    │      ║  ║  ║                   │
    │                                 │
    │  Access Window →  □            │
    │                                 │
    └─────────────────────────────────┘

CRITICAL CLEARANCES:
- Gears to housing walls: 5mm minimum
- Shaft to housing: 1mm clearance
- Ventilation for heat dissipation
```

---

## 7. TOOL REST SYSTEM

### Tool Rest Assembly - Side View

```
            [LEVER - Hand pressure]
                   ↓
            ╔══════╧═══════╗
            ║   TOOL REST  ║
            ║      ARM     ║ ← 8mm pivot rod
            ╚═══════╤══════╝
                    │
                    ○ Pivot point
                    │
            ╔═══════╧═══════╗
            ║  TOOL REST    ║
            ║    HOLDER     ║ ← Clamp mechanism
            ╚═══════╤═══════╝
                    │
            ┌───────┴───────┐
            │  MOUNTING TO  │
            │   PLYWOOD     │
            └───────────────┘

ANGLE ADJUSTMENT:
    45° ═════════════
                      ╲
    30° ═══════════════╲  ← Detent positions
                        ╲
    25° ═════════════════╲
                          ╲
    20° ═══════════════════╲
                            ╲
     0° ════════════════════════

        Position arm at desired angle
        Tighten clamp bolt to lock
```

### Tool Rest - Top View with Chisel

```
                    DISC ROTATION →

    ┌──────────────────────────────┐
    │     TOOL REST ARM            │
    │  ═══════════════════════      │
    │         ↓                     │
    │    [CHISEL]                   │
    │    placed here    ╭────────╮  │
    │         ↓        ╱          ╲ │
    │    ═════════    │   DISC    │ │
    │                 │            │ │
    │                  ╲          ╱  │
    │                   ╰────────╯   │
    │                                │
    └────────────────────────────────┘

POSITIONING:
- Tool rest 2-3mm below disc surface
- Chisel bevel DOWN (against rotation)
- Light pressure - let abrasive do work
- Move chisel side-to-side for even wear
```

### Angle Gauge Blocks

```
    20° BLOCK:        25° BLOCK:        30° BLOCK:

    ╱─────────╲      ╱──────────╲     ╱───────────╲
   ╱ 20°       ╲    ╱ 25°         ╲   ╱ 30°          ╲
  ╱_____________╲  ╱_______________╲ ╱________________╲

Place gauge block on tool rest
Adjust chisel angle to match
Lock tool rest position
Remove gauge block and sharpen
```

---

## 8. MOUNTING TO DRILL PRESS

### Drill Press Table Mounting - Top View

```
    DRILL PRESS COLUMN
            ║
            ║
    ╔═══════╬═══════╗
    ║       ║       ║
    ║   DRILL PRESS ║
    ║      TABLE    ║
    ║   250×250mm   ║
    ║               ║
    ║    ┌──────┐   ║
    ║    │ UNIT │   ║  ← Sharpening disc assembly
    ║    │ HERE │   ║     positioned on table
    ║    └──────┘   ║
    ║               ║
    ║  ●         ●  ║  ← Clamp points
    ║               ║     or bolt holes
    ║  ●         ●  ║
    ║               ║
    ╚═══════════════╝

MOUNTING OPTIONS:
Option A: Quick-release clamps (×4)
Option B: M6 bolts through table slots (×4)
Option C: Combination of both
```

### Side View - Chuck to Shaft Connection

```
    DRILL PRESS HEAD
    ┌─────────────┐
    │   MOTOR     │
    │   710W      │
    └──────┬──────┘
           │
    ┌──────┴──────┐
    │ CHUCK JAWS  │ ← Grip flat spot
    │  ╱╲  ╱╲  ╱╲ │    on shaft
    │ ╱  ╲╱  ╲╱  ╲│
    └─────┬───────┘
          │ 10mm shaft
          │ 40mm insertion
          │
    ═══════╪═══════ ← Top of gear housing
          │
     [ASSEMBLY]
          │
    ═══════╪═══════ ← Table level

CRITICAL:
- Shaft flat must align with chuck jaws
- 40mm insertion depth minimum
- Chuck tightened with key
- Verify clearance when raising/lowering
```

---

## 9. COMPLETE ASSEMBLY SEQUENCE

### Phase Progression

```
PHASE 1: SHAFT PREP          PHASE 2: BEARINGS
    ═══════                      ● ● ●
    File flats                   Install in
    Deburr ends                  housings

         ↓                            ↓

PHASE 3: GEAR MOUNTING       PHASE 4: BASE ASSEMBLY
     ╱─╲    ╱──╲                 ┌─────────┐
    Install Test                 │ Mount   │
    on shafts mesh               │ housings│
                                 └─────────┘
         ↓                            ↓

PHASE 5: GEAR HOUSING        PHASE 6: DISC MOUNTING
    ╔═══════╗                     ╭───────╮
    ║ Gears ║                    ╱ Attach ╲
    ║ inside║                   │  to hub  │
    ╚═══════╝                    ╰───────╯
         ↓                            ↓

PHASE 7: TOOL REST           PHASE 8: MOUNT TO PRESS
       ═══                        [COMPLETE]
    Install &                     Test all
    adjust                        functions
```

### Final Assembly - Isometric View

```
                DRILL PRESS
                     ║
                     ║
              ╔══════╬══════╗
              ║   CHUCK     ║
              ╚══════╪══════╝
                     │ Vertical shaft
              ╔══════╧══════╗
              ║  GEAR       ║
              ║ HOUSING     ║
              ╚══════╤══════╝
                     │ Horizontal shaft
          ●──────────┼──────────●
      BEARING               BEARING
                     │
               ┌─────┴─────┐
               │  DISC HUB │
               └─────┬─────┘
                     │
               ╭─────┴─────╮
              ╱             ╲
             │   250mm MDF  │
             │     DISC     │
              ╲             ╱
               ╰───────────╯
                     ↑
            ═════════╤═════════
               [TOOL REST]

         ┌──────────┴──────────┐
         │    PLYWOOD BASE     │
         │     350×280mm       │
         └─────────────────────┘
                     ║
         ╔═══════════╩═══════════╗
         ║  DRILL PRESS TABLE    ║
         ╚═══════════════════════╝
```

---

## 10. OPERATIONAL DIAGRAMS

### Power Flow Diagram

```
[DRILL PRESS MOTOR]
    710W, Variable Speed
          ↓
    [DRILL CHUCK]
    Grips 10mm shaft
          ↓
    [VERTICAL SHAFT]
    180mm length
          ↓
    [PINION GEAR - 30T]
    Input: 200-850 RPM
          ↓
      ⚡ MESH ⚡
    90° angle, 2:1 ratio
          ↓
    [WHEEL GEAR - 60T]
    Output: 100-425 RPM
          ↓
    [HORIZONTAL SHAFT]
    320mm, 12mm diameter
          ↓
    [DISC HUB]
    Positive drive
          ↓
    [250mm SANDING DISC]
    Effective sharpening speed

EFFICIENCY:
Bevel gears: >90%
Bearing losses: ~2%
Overall: ~88% efficiency
```

### Sharpening Action - Side View

```
              CHISEL MOTION
    ←─────────────────────────→

         [CHISEL BLADE]
              /  25° bevel
             /
    ═══════/════════════
      TOOL REST

           ↓ Light pressure

      ╭─────────────╮
     ╱  Sandpaper   ╲
    │   on disc      │ ← Rotation →
     ╲              ╱
      ╰───────────╯

TECHNIQUE:
1. Set angle (20°, 25°, or 30°)
2. Place chisel bevel-down
3. Apply light pressure
4. Move side-to-side
5. Progress through grits
6. Check for burr on back
7. Remove burr
8. Repeat with finer grit
```

### Speed vs. Application Chart

```
DISC SPEED (RPM)     APPLICATION
───────────────────────────────────
    100  │▓▓▓▓▓▓│ Ultra-fine honing
         │      │ Stropping
         │      │ Final polish
         │      │
    200  │▓▓▓▓▓▓▓▓▓▓│ ⭐ IDEAL GENERAL
         │          │    SHARPENING
         │          │    Most tasks
         │          │
    300  │▓▓▓▓▓▓▓▓▓▓▓▓│ Moderate removal
         │            │  Reshaping bevels
         │            │
    425  │▓▓▓▓▓▓▓▓▓▓▓▓▓▓│ Fast removal
         │              │  Repair chips
         │              │  (use sparingly)

RECOMMENDATION: Start at 200 RPM for learning
```

---

## 11. MAINTENANCE POINTS

### Inspection Points

```
        Check Points (Monthly)

    ╔═══════════════════════════╗
    ║  1. Chuck tightness       ║ ← Vertical shaft
    ╚═══════════╤═══════════════╝
                │
    ╔═══════════╧═══════════════╗
    ║  2. Gear mesh clearance   ║ ← Look through window
    ║  3. Gear tooth wear       ║
    ╚═══════════╤═══════════════╝
                │
         ●──────┼──────●
         │ 4. Bearing │  ← Spin by hand
         │  smoothness│     Check for rough spots
                │
         ┌──────┴──────┐
         │ 5. Hub set  │  ← Retighten if needed
         │    screws   │
         └──────┬──────┘
                │
          ╭─────┴─────╮
         ╱ 6. Disc    ╲  ← Check balance
        │   balance    │     Look for wear
         ╲            ╱
          ╰─────────╯
                │
         ═══════╤═══════
         │ 7. Tool rest│  ← Check stability
         │   tightness │
```

### Lubrication Points

```
    NEVER LUBRICATE:
    ✗ Gear teeth (use PTFE dry spray only)
    ✗ Inside sealed bearings (pre-lubricated)
    ✗ MDF disc surface
    ✗ Tool rest surface

    PTFE DRY SPRAY (every 20 hours):
    ↓
    ╔═══════════════╗
    ║ Spray through ║ ← Ventilation slots
    ║ housing vents ║    in gear housing
    ╚═══════════════╝

    WIPE DOWN (after each use):
    - Clean dust from all surfaces
    - Remove metal particles
    - Check for loose screws
```

---

## 12. TROUBLESHOOTING VISUAL GUIDE

### Problem: Vibration

```
CAUSE: Unbalanced disc

FIX:
    1. Mark heavy spot:
       Spin disc, mark where it stops (bottom)

        ╭─────────╮
       ╱     ●     ╲  ← Mark here
      │     ↓       │
       ╲           ╱
        ╰─────────╯

    2. Add weight opposite:
        ╭─────────╮
       ╱     ●     ╲
      │  ⊕     ↓   │ ← Add washer + hot glue
       ╲           ╱    on opposite side
        ╰─────────╯

    3. Re-test until balanced
```

### Problem: Gear Noise

```
CAUSES & FIXES:

Too tight (grinding):
    ╱─╲
   ╱ ⚡╲ ← Gears binding
  ╱───╱╲

  FIX: Adjust gear positions
       Add 0.5mm spacing

Too loose (clicking):
    ╱─╲
   ╱   ╲ ← Excessive backlash
  ╱ ⚡  ╱╲

  FIX: Move gears closer
       Check for worn teeth

Correct (smooth hum):
    ╱─╲
   ╱ ⚡╲ ← Light contact
  ╱───╱╲    0.3mm backlash

  NORMAL: Slight gear whine OK
```

---

## 13. SAFETY ZONES

### Danger Areas - Top View

```
    ┌─────────────────────────────────┐
    │                                 │
    │      ⚠️ DANGER ZONE ⚠️          │
    │     (Keep hands clear)          │
    │            ↓                    │
    │       ╭─────────╮               │
    │      ╱           ╲              │
    │     │   ROTATING  │ ← Disc      │
    │     │    DISC     │   rotation  │
    │      ╲           ╱              │
    │       ╰─────────╯               │
    │            ↑                    │
    │      ═══════════                │
    │      SAFE ZONE                  │
    │    (Tool rest area)             │
    │                                 │
    │    [Emergency Stop]             │
    │    within reach →  ●            │
    │                                 │
    └─────────────────────────────────┘

ALWAYS:
- Stand to the SIDE, not in front
- Keep loose clothing away
- Tie back long hair
- Wear safety glasses
- Use light pressure
```

---

## SUMMARY - Assembly Flowchart

```
START
  ↓
[Install BOSL2] → [Generate STL files] → [Print all parts]
  ↓                                            ↓
[Order parts] ────────────────────────→  [Cut wood]
  ↓                                            ↓
[Prepare shafts] → [Install bearings] → [Mount gears]
  ↓                                            ↓
[Test gear mesh] ← CRITICAL STEP
  ↓
[Assemble base] → [Install housings] → [Add gear case]
  ↓                                            ↓
[Mount disc hub] → [Attach MDF disc] → [Balance disc]
  ↓                                            ↓
[Install tool rest] → [Mount to drill press]
  ↓                                            ↓
[Test at low speed] → [Adjust & tune] → [Full speed test]
  ↓
[COMPLETE - Ready to sharpen!]
```

---

## NEED MORE DIAGRAMS?

Let me know if you want:
- Specific component close-ups
- Assembly jigs or fixtures
- Cutting templates
- Measurement guides
- Safety guard designs
- Additional troubleshooting visuals

All diagrams are ASCII art for easy printing and reference!
