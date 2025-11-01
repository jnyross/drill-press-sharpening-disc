# Quick Visual Reference Guide
## At-a-Glance Assembly Overview

---

## COMPLETE SYSTEM IN ONE VIEW

```
                    YOUR BOSCH PBD 40 DRILL PRESS
                    ═══════════════════════════
                              ║
                        [DRILL CHUCK]
                        Grips 10mm shaft
                        40mm insertion
                              ↓
                    ══════════╪══════════
                         VERTICAL
                         10mm shaft
                         180mm long
                              ↓
            ╔═════════════════╧═════════════════╗
            ║       GEAR HOUSING BOX            ║
            ║    (Protects from dust)           ║
            ║                                   ║
            ║      PINION ╱╲   90° angle       ║
            ║       30T   ╱  ╲                 ║
            ║            ╱ ⚡ ╲ MESH            ║
            ║           ╱    ╱╲                ║
            ║  ←───────╱────╱──╲──────────→    ║
            ║         WHEEL 60T   2:1 RATIO    ║
            ║                                   ║
            ╚═══════════════╤═══════════════════╝
                    HORIZONTAL 12mm shaft
                         320mm long
                            ↓
            ●───────────────┼───────────────●
         BEARING         DISC HUB        BEARING
         6001-2RS      (with pins)      6001-2RS
            ↓               ↓               ↓
    ┌───────────────────────────────────────────┐
    │           PLYWOOD BASE                    │
    │          350mm × 280mm                    │
    │                                           │
    │    ═══════════  ← Tool rest (adjustable)  │
    │         ↓                                 │
    │    ╭─────────╮                           │
    │   ╱  250mm   ╲  MDF Disc                │
    │  │  SANDING   │  with hook & loop       │
    │   ╲  DISC    ╱   sandpaper              │
    │    ╰─────────╯                           │
    │                                           │
    └───────────────────────────────────────────┘
                    ↓
        Clamps to drill press table
            250mm × 250mm
```

---

## CRITICAL MEASUREMENTS CHEAT SHEET

```
SHAFT DIMENSIONS:
┌──────────────────────────────┐
│ Horizontal: 12mm ⌀, 320mm L │
│ Vertical:   10mm ⌀, 180mm L │
└──────────────────────────────┘

GEAR SPECIFICATIONS:
┌──────────────────────────────┐
│ Pinion:  30 teeth, 90mm PD  │
│ Wheel:   60 teeth, 180mm PD │
│ Module:  3.0                 │
│ Ratio:   2:1 (1 input = 0.5 │
│          output speed)       │
└──────────────────────────────┘

BEARING TYPES:
┌──────────────────────────────┐
│ Horizontal: 6001-2RS × 4    │
│   (12mm ID, 28mm OD, 8mm W) │
│ Vertical:   6000-2RS × 2    │
│   (10mm ID, 26mm OD, 8mm W) │
└──────────────────────────────┘

BASE DIMENSIONS:
┌──────────────────────────────┐
│ Plywood:  350 × 280 × 15mm  │
│ MDF Disc: 250mm ⌀ × 6mm     │
└──────────────────────────────┘
```

---

## SPEED REFERENCE CARD

```
╔═══════════════════════════════════════╗
║  DRILL PRESS  │  DISC SPEED │  USE   ║
╠═══════════════════════════════════════╣
║    200 RPM    │   100 RPM   │ Honing ║
║    400 RPM    │   200 RPM   │ ⭐ BEST ║
║    600 RPM    │   300 RPM   │ Medium ║
║    850 RPM    │   425 RPM   │ Fast   ║
╚═══════════════════════════════════════╝

START LOW - WORK UP TO HIGHER SPEEDS
```

---

## ASSEMBLY CHECKLIST (Use as you build)

```
PHASE 1: PREPARATION
[ ] BOSL2 library installed
[ ] All STL files generated
[ ] Parts ordered and received
[ ] Wood cut to size
[ ] MDF discs prepared

PHASE 2: 3D PRINTING (68-82 hours)
[ ] Bevel pinion gear (30T)
[ ] Bevel wheel gear (60T)
[ ] 2× Horizontal bearing housings
[ ] 1× Vertical bearing housing
[ ] Disc hub
[ ] Gear housing base
[ ] Gear housing cover
[ ] 4× Labyrinth seals
[ ] Tool rest holder
[ ] Tool rest arm
[ ] 3× Angle blocks
[ ] Mounting base (optional)
[ ] 4× Quick clamps (optional)

PHASE 3: SHAFT PREPARATION
[ ] File flat spots on shafts
[ ] Deburr all edges
[ ] Clean with alcohol

PHASE 4: BEARING INSTALLATION
[ ] 4× bearings in horizontal housings
[ ] 2× bearings in vertical housing
[ ] Test rotation (should spin freely)

PHASE 5: GEAR ASSEMBLY
[ ] Mount pinion on vertical shaft
[ ] Mount wheel on horizontal shaft
[ ] TEST GEAR MESH BY HAND ⚠️
[ ] Adjust if needed
[ ] Tighten all set screws

PHASE 6: BASE ASSEMBLY
[ ] Mount bearing housings to base
[ ] Install horizontal shaft
[ ] Install vertical shaft
[ ] Verify smooth rotation

PHASE 7: GEAR HOUSING
[ ] Install labyrinth seals
[ ] Position housing over gears
[ ] Bolt bearing bosses
[ ] Mount housing to base
[ ] Install cover

PHASE 8: DISC ASSEMBLY
[ ] Apply hook & loop to MDF
[ ] Mount hub to shaft
[ ] Install dowel pins
[ ] Attach disc to hub
[ ] BALANCE TEST ⚠️

PHASE 9: TOOL REST
[ ] Mount holder to base
[ ] Install arm on pivot
[ ] Test angle adjustment
[ ] Position 2-3mm below disc

PHASE 10: MOUNT TO DRILL PRESS
[ ] Position on table
[ ] Insert vertical shaft in chuck
[ ] Align and secure base
[ ] Tighten chuck

PHASE 11: TESTING
[ ] Test at 200 RPM (no load)
[ ] Listen for unusual sounds
[ ] Check for vibration
[ ] Test with sandpaper
[ ] Final adjustments

PHASE 12: SAFETY & FINISHING
[ ] Install guards (if made)
[ ] Position dust collection
[ ] Label speed settings
[ ] Create quick reference card
[ ] READY TO SHARPEN! ✓
```

---

## PARTS IDENTIFICATION GUIDE

```
GEARS (Print in Carbon Fiber Nylon):

PINION (Small, Vertical)     WHEEL (Large, Horizontal)
      ╱─╲                          ╱────╲
     ╱   ╲                        ╱      ╲
    │ 30T │                      │  60T  │
     ╲   ╱                        ╲      ╱
      ╲─╱                          ╲────╱
    90mm PD                      180mm PD
    10mm bore                    12mm bore
    Set screws × 2               Set screws × 3


BEARINGS (Buy sealed versions):

  6001-2RS (×4)              6000-2RS (×2)
  ┌─────────┐               ┌────────┐
  │    ●    │               │   ●    │
  │ 12mm ID │               │ 10mm ID│
  │ 28mm OD │               │ 26mm OD│
  │  8mm W  │               │  8mm W │
  └─────────┘               └────────┘


SHAFTS (Silver steel or drill rod):

  Horizontal                 Vertical
  ════════════              ═══════
  12mm × 320mm              10mm × 180mm
  Flat spots × 2            Flat spot × 1


HOUSINGS (Print in Nylon or PETG):

  Horizontal (×2)            Vertical (×1)
  ┌─────────┐               ╭────────╮
  │    ●    │               │   ●    │
  │ Bearing │               │Bearing │
  │  mount  │               │ mount  │
  └─────────┘               ╰────────╯
  Split design              Cylindrical


DISC COMPONENTS:

     MDF Disc                  Disc Hub
    ╭─────────╮              ┌────────┐
   ╱ 250mm ⌀  ╲             │  Mount │
  │  6mm thick │            │ to shaft│
   ╲ 8 holes  ╱             │ 4 pins │
    ╰─────────╯              └────────┘


TOOL REST SYSTEM:

  Holder          Arm           Angle Blocks
  ┌────┐       ═══════════      ╱────╲
  │ ●  │       Rest surface    ╱ 20°  ╲
  │Clamp│                      ╱ 25°   ╲
  └────┘                      ╱  30°    ╲
```

---

## MOST COMMON MISTAKES (AVOID THESE!)

```
❌ WRONG:                    ✓ CORRECT:

1. GEAR ORIENTATION
   ╱─╲                       ╱─╲
  │Hub│ ← Up                │   │
   ╲─╱                      │Hub│ ← Down
   Wrong way!               Correct orientation

2. BEARING DIRECTION
  ┌───────┐                 ┌───────┐
  │ Seal→ │                 │ ←Seal │
  └───────┘                 └───────┘
  Seal facing in            Seal facing OUT

3. DISC BALANCE
     ●                           ●
    ╱ ╲    ← Wobbles      Balanced ← Smooth
   Heavy                  Add weight
   spot                   opposite

4. TOOL REST HEIGHT
   ════════               ════════
     5mm too high          2-3mm below
     Won't contact         Perfect!

5. SHAFT FLATS
   ═══════                ═══════╪═══
   No flat = slips        Flat aligned
                          with set screw

6. GEAR MESH
   ╱╲ Binding            ╱─╲
  ╱  Too tight           ╱ ⚡╲ Just right
                         0.3mm backlash

7. SPEED
   850 RPM on            200 RPM to
   first test!           start - safe
```

---

## SAFETY REMINDERS

```
    ALWAYS:                    NEVER:

    ✓ Safety glasses          ✗ Loose clothing
    ✓ Hair tied back          ✗ Gloves near disc
    ✓ Stand to side           ✗ Stand in front
    ✓ Light pressure          ✗ Force the tool
    ✓ Start slow              ✗ Max speed first
    ✓ Keep tools sharp        ✗ Overheat tools
    ✓ Clean work area         ✗ Cluttered space
    ✓ Emergency stop near     ✗ Unattended running

         ⚠️ DANGER ZONE ⚠️
           KEEP CLEAR
              ↓
         ╭─────────╮
        ╱ ROTATING ╲
       │   DISC    │ → ROTATION
        ╲         ╱
         ╰───────╯
              ↑
         SAFE AREA
        (Tool rest)
```

---

## TROUBLESHOOTING QUICK REFERENCE

```
PROBLEM          LOOK HERE              FIX

Vibration   →    Disc balance      →    Add weight opposite
                 Bearings          →    Check installation
                 Mounting          →    Tighten bolts

Noise       →    Gear mesh         →    Adjust spacing
                 Bearings          →    Replace if rough
                 Loose parts       →    Tighten all screws

Won't spin  →    Gears binding     →    Increase clearance
                 Shaft alignment   →    Reposition housings
                 Bearing seized    →    Replace bearings

Overheating →    Speed too high    →    Reduce to 200-400 RPM
                 Pressure too much →    Use lighter touch
                 Gears dry         →    PTFE spray
                 Continuous use    →    Take breaks

Wobble      →    Disc not centered →    Remount disc
                 Hub loose         →    Tighten set screws
                 MDF warped        →    Replace disc

Tool rest   →    Loose clamp       →    Tighten bolt
unstable         Worn pivot        →    Add washer
                 Wrong height      →    Adjust to 2-3mm below
```

---

## SANDPAPER GRIT PROGRESSION

```
    START HERE              FINISH HERE

    120 Grit           →    2000 Grit + Strop
    ▓▓▓▓▓▓                  ░░░░ (mirror)
    Coarse                   Ultra-fine
    ↓                              ↑
    Repair chips               Final polish
    Establish bevel            Razor edge

    TYPICAL PROGRESSION:
    120 → 220 → 400 → 800 → 1500 → 2000 → Leather

    Check for burr after each grit!
    Remove burr on flat stone before next grit.
```

---

## MAINTENANCE QUICK CHECKLIST

```
AFTER EACH USE (5 min):
[ ] Brush away dust
[ ] Check for loose screws
[ ] Store in dry place

WEEKLY (10 min):
[ ] Spin bearings - check smoothness
[ ] Inspect gear teeth
[ ] Wipe down with cloth
[ ] Tighten any loose fasteners

MONTHLY (20 min):
[ ] Remove gear housing cover
[ ] Clean interior with brush
[ ] Apply PTFE dry spray to gears
[ ] Check shaft alignment
[ ] Test disc balance
[ ] Inspect sandpaper discs

EVERY 6 MONTHS (1 hour):
[ ] Full disassembly inspection
[ ] Replace rough bearings
[ ] Check for gear wear
[ ] Refinish wood if needed
[ ] Replace worn components
```

---

## PRINT THIS PAGE

```
╔═══════════════════════════════════════════════╗
║   EMERGENCY REFERENCE - KEEP AT WORKBENCH    ║
╠═══════════════════════════════════════════════╣
║                                               ║
║  Optimal Speed: 200-400 RPM                  ║
║  Light Pressure: Let abrasive do the work    ║
║  Side-to-side: Even wear on disc            ║
║  Check burr: After each grit change          ║
║                                               ║
║  GRIT PROGRESSION:                           ║
║  120 → 220 → 400 → 800 → 1500 → 2000        ║
║                                               ║
║  TOOL REST ANGLES:                           ║
║  20° (paring chisels)                        ║
║  25° (bench chisels) ⭐ MOST COMMON          ║
║  30° (heavy duty)                            ║
║                                               ║
║  SAFETY:                                     ║
║  • Glasses ON                                ║
║  • Hair tied back                            ║
║  • Stand to SIDE                             ║
║  • Light pressure ONLY                       ║
║                                               ║
╚═══════════════════════════════════════════════╝
```

---

## NEED HELP?

Refer to these detailed documents:

1. **ASSEMBLY_DIAGRAMS.md** - Complete visual assembly guide (13 sections)
2. **ASSEMBLY_INSTRUCTIONS.md** - Step-by-step written instructions
3. **COMPLETE_BOM.md** - Parts list and shopping links
4. **PROJECT_SPECIFICATIONS.md** - Technical details
5. **README.md** - Project overview and FAQ

---

**YOU'RE READY TO BUILD!**

Start with ordering bearings and shafts (longest lead time),
then begin 3D printing while waiting for parts to arrive.

Good luck with your build! 🛠️
