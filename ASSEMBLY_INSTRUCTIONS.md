# Assembly Instructions
## Drill Press Sharpening Disc

**Estimated Assembly Time**: 6-8 hours (spread over 2-3 sessions)
**Skill Level**: Intermediate (mechanical assembly, basic tools)

---

## Pre-Assembly Checklist

Before starting, ensure you have:
- [ ] All 3D printed parts (17 components)
- [ ] All bearings and shafts
- [ ] Complete fastener kit
- [ ] Wood base and panels (cut and finished)
- [ ] MDF discs (cut and drilled)
- [ ] Tools: Allen keys (2mm, 2.5mm, 3mm, 4mm, 5mm), screwdrivers, pliers, rubber mallet
- [ ] Work surface with adequate lighting
- [ ] Optional: PTFE dry lubricant for gears

---

## PHASE 1: Shaft Preparation (30 minutes)

### Step 1.1: Prepare Horizontal Shaft (12mm)

1. **Inspect the steel rod** - should be straight, 320mm length
2. **Mark flat spots** for set screws:
   - 40mm from each end
   - 2mm deep × 10mm wide
3. **File flat spots** using a bench vise and flat file
   - OR: Use a bench grinder carefully
   - Ensure flatness for secure set screw grip
4. **Deburr ends** with fine file or sandpaper
5. **Clean with alcohol** to remove oils

### Step 1.2: Prepare Vertical Shaft (10mm)

1. **Cut to 180mm length** if not pre-cut
2. **File one flat spot** on bottom end (for drill chuck)
   - 15mm from bottom
   - 1.5mm deep × 8mm wide
3. **Deburr and clean**

### Step 1.3: Tool Rest Rod (8mm)

1. **Cut to 220mm length**
2. **Deburr both ends**
3. **Optional**: Apply clear coat to prevent corrosion

---

## PHASE 2: Bearing Installation (45 minutes)

### Step 2.1: Horizontal Bearing Housings (×2)

**For EACH of the two horizontal bearing housings:**

1. **Clean bearing bores** with cloth - remove any print strings
2. **Test fit 6001-2RS bearing** - should be snug but not forced
3. **Warm bearing housing** (optional):
   - Place in warm water (50°C) for 2 minutes
   - Bearings install easier into warm plastic
4. **Install bearing**:
   - Orient bearing with seal facing OUT
   - Press in gently using flat surface or press
   - Should sit flush with boss face
5. **Install thrust washer** on one side (outboard bearing only)
6. **Verify bearing rotates smoothly**

### Step 2.2: Vertical Bearing Housing

1. **Test fit 6000-2RS bearing** into housing
2. **Install bearing**:
   - Seal facing UP (toward gear)
   - Press until seated (about 1mm below top)
3. **Check rotation**

---

## PHASE 3: Gear Assembly (1 hour)

### Step 3.1: Install Bevel Pinion (Vertical Gear - 30T)

1. **Inspect gear teeth** - no print defects, remove strings
2. **Slide onto vertical shaft** (10mm)
   - Hub should be facing DOWN
   - Flat spot should align with gear's flat
3. **Position gear**: 50mm from bottom of shaft
4. **Install set screws** (2× M4):
   - Apply threadlocker (blue Loctite 243)
   - Tighten against flat spots
   - Alternate tightening for even pressure
   - Torque: hand-tight + 1/4 turn

### Step 3.2: Install Bevel Wheel (Horizontal Gear - 60T)

1. **Inspect gear teeth**
2. **Prepare keyway** (if using):
   - Cut 4mm × 4mm key from steel
   - 20mm length
   - File to fit snugly
3. **Slide gear onto horizontal shaft**:
   - Extended hub facing OUTBOARD (toward disc)
   - Align keyway (if using)
4. **Position gear**: 140mm from disc end
5. **Install set screws** (3× M4):
   - Apply threadlocker
   - Tighten in star pattern
   - Verify gear doesn't wobble

### Step 3.3: Test Gear Mesh

**CRITICAL STEP** - Do this before final assembly!

1. **Hand-hold both shafts** at 90° angle
2. **Bring gears together slowly**
3. **Check mesh**:
   - Teeth should engage smoothly
   - No binding or tight spots
   - Small amount of backlash is normal (0.3mm)
   - Rotate through full revolution
4. **Adjust if needed**:
   - Loosen set screws
   - Reposition gears
   - Re-tighten and test again

**If gears bind**: Check for print defects, ensure correct module/teeth count, verify BOSL2 library version

---

## PHASE 4: Base Assembly (1 hour)

### Step 4.1: Mount Bearing Housings to Base

1. **Position horizontal bearing housings** on base:
   - Left housing: 140mm from left edge, centered front-to-back
   - Right housing: 140mm from right edge, centered front-to-back
   - Verify 280mm center-to-center spacing
2. **Mark mounting holes** through housing holes
3. **Drill pilot holes** if needed (3mm)
4. **Secure with M5 × 20mm bolts**:
   - Use washers under bolt heads
   - Hex nuts on bottom (or threaded inserts)
   - Tighten evenly
   - Don't over-tighten (strip risk in wood)

5. **Mount vertical bearing housing**:
   - Position: 100mm from front edge, 140mm from left edge
   - Align with horizontal shaft axis
   - Secure with M4 × 16mm bolts

### Step 4.2: Install Horizontal Shaft Assembly

1. **Apply PTFE lubricant** to bearing surfaces (optional)
2. **Slide shaft through left bearing housing**:
   - Thread through bearing carefully
   - Slide bevel wheel to center position
3. **Thread through right bearing housing**
4. **Center the shaft** - equal overhang both sides
5. **Check rotation** - should spin freely by hand
6. **Verify gear position** - bevel wheel at correct height

---

## PHASE 5: Gear Housing Installation (45 minutes)

### Step 5.1: Install Labyrinth Seals

1. **4× labyrinth seals** (2× 12mm, 2× 10mm)
2. **Position 12mm seals** on horizontal shaft:
   - One on each side of gear housing
   - Against bearing housing faces
3. **Secure with M3 screws** (4 per seal)
4. **Install 10mm seal** on vertical shaft
5. **Test rotation** - seals shouldn't drag

### Step 5.2: Mount Gear Housing Base

1. **Position gear housing base** over gears:
   - Ensure gears align with internal cavity
   - Vertical shaft passes through top hole
   - Horizontal shaft passages align
2. **Install bearing mount bosses**:
   - Housings bolt to internal bosses
   - Use M4 × 12mm bolts
   - 4 bolts per bearing housing
3. **Secure housing to base**:
   - 6× M5 × 20mm bolts through bottom
   - Evenly spaced around perimeter
4. **Verify gear clearance** - gears shouldn't touch housing walls

### Step 5.3: Install Gear Housing Cover

1. **Align cover** with base:
   - Match alignment pin holes
   - Pins should slide in easily
2. **Install PETG inspection window** (optional):
   - 3mm PETG sheet, 58mm × 8mm
   - Clear silicone adhesive
3. **Secure cover**:
   - 8× M4 × 10mm bolts around perimeter
   - Tighten in criss-cross pattern
   - Don't over-tighten (crack risk)

---

## PHASE 6: Disc Assembly (30 minutes)

### Step 6.1: Prepare MDF Disc

1. **Select one MDF disc** (250mm diameter)
2. **Apply hook & loop backing pad**:
   - Peel adhesive backing
   - Center carefully on disc
   - Press firmly, work out bubbles
   - Let cure 24 hours (or per instructions)

### Step 6.2: Install Disc Hub

1. **Slide disc hub onto horizontal shaft**:
   - Extended boss facing OUTWARD
   - Keyway aligned (if using)
2. **Position hub**: End of shaft flush with hub face
3. **Install set screws** (3× M4):
   - Threadlocker on screws
   - Tighten in triangular pattern

### Step 6.3: Mount MDF Disc to Hub

1. **Insert 4× dowel pins** (4mm × 12mm) into hub posts
   - Pins should protrude 6mm
   - Use small hammer to tap in
2. **Align disc** with hub:
   - Match index pin holes
   - Center boss fits into disc center hole
3. **Press disc onto pins**
4. **Secure with screws** (8× M4 × 10mm):
   - Through disc into hub mounting plate
   - Tighten in star pattern
   - Don't over-tighten (MDF crushes easily)

### Step 6.4: Balance Check

**CRITICAL FOR SMOOTH OPERATION**

1. **Hand-spin disc** - should rotate freely
2. **Watch for wobble**:
   - Side-to-side runout < 1mm acceptable
   - Up-down runout < 0.5mm acceptable
3. **If disc wobbles**:
   - Check hub mounting - reseat if needed
   - Verify shaft isn't bent
   - Check bearing installation
4. **Mark heavy spot** if imbalanced:
   - Spin disc, let it stop
   - Mark lowest point
   - Add small weights opposite (hot glue + washers)
   - Re-test until balanced

---

## PHASE 7: Tool Rest Installation (30 minutes)

### Step 7.1: Mount Tool Rest Holder

1. **Position tool rest holder** on base:
   - 60mm from disc edge
   - Centered on disc axis
   - Height: pivot at disc centerline
2. **Secure with M5 bolts** (4×)
3. **Check clamp mechanism** - should open/close smoothly

### Step 7.2: Install Tool Rest Arm

1. **Insert 8mm tool rest rod** through holder
2. **Slide tool rest arm** onto rod
3. **Position arm** - rest surface 2-3mm below disc surface
4. **Test angle adjustment**:
   - Should move smoothly 0-45°
   - Detents click at 20°, 25°, 30°
5. **Tighten clamp bolt** to lock position

### Step 7.3: Test Tool Rest

1. **Place scrap chisel** on rest
2. **Adjust to 25° angle**
3. **Verify chisel can contact disc surface**
4. **Check stability** - no flex or movement

---

## PHASE 8: Mounting to Drill Press (30 minutes)

### Step 8.1: Prepare Drill Press

1. **Clean drill press table** - remove dust/oil
2. **Adjust table height** - comfortable working height
3. **Ensure table is level**
4. **Lower chuck** to lowest position initially

### Step 8.2: Position Assembly

1. **Place assembly on drill press table**:
   - Vertical shaft centered under chuck
   - Registration blocks against table edges
   - Front-to-back position for access
2. **Mark mounting hole locations**
3. **Install clamps or bolts**:
   - Option A: 4× M6 bolts through table slots
   - Option B: 4× quick-release clamps
   - Don't fully tighten yet

### Step 8.3: Install Vertical Shaft to Chuck

1. **Insert vertical shaft** into drill chuck:
   - 40mm insertion depth
   - Flat spot toward chuck jaws
2. **Hand-tighten chuck** on flat
3. **Lower and raise chuck** - verify clearance
4. **Final position adjustment**:
   - Gears should mesh properly
   - No binding throughout travel
5. **Tighten table clamps/bolts** firmly
6. **Tighten drill chuck** with chuck key

---

## PHASE 9: Testing & Adjustment (1 hour)

### Step 9.1: Initial Power Test

**SAFETY FIRST:**
- Wear safety glasses
- No loose clothing
- Hair tied back
- Stand to side, not in line with disc

1. **Set drill press to LOWEST speed** (200 RPM)
2. **Start drill press**
3. **Listen for unusual noises**:
   - Gear whine is normal
   - Grinding = problem (STOP)
   - Clicking = problem (STOP)
4. **Watch for vibration**:
   - Slight vibration normal
   - Excessive vibration = stop and rebalance
5. **Run for 2 minutes** at low speed
6. **Check temperature**:
   - Gears should be warm, not hot
   - Bearings should be cool

### Step 9.2: Speed Testing

1. **Increase to 400 RPM** (medium speed)
2. **Run for 5 minutes**
3. **Test at various speeds**:
   - 200 RPM - fine honing
   - 400 RPM - general sharpening
   - 600 RPM - fast removal
   - 850 RPM - maximum (use sparingly)
4. **Note optimal speed** for your work

### Step 9.3: Load Testing

1. **Attach 120-grit sandpaper** to disc
2. **Start at 200 RPM**
3. **Gently press scrap wood** against disc
4. **Verify**:
   - No gear skipping
   - Smooth operation
   - Adequate torque
5. **Test with chisel**:
   - Light pressure only
   - Move chisel side-to-side
   - Check sharpening action

### Step 9.4: Final Adjustments

1. **Adjust tool rest height** - perfect disc contact
2. **Set angle stops** - verify with digital gauge
3. **Check all fasteners** - re-tighten if needed
4. **Apply PTFE lubricant** to gears (spray through vent slots)
5. **Document your settings**:
   - Optimal speeds for different tasks
   - Tool rest angles for your chisels
   - Any peculiarities noted

---

## PHASE 10: Safety & Finishing Touches (30 minutes)

### Step 10.1: Install Safety Guards

1. **Disc guard** (if fabricated):
   - Transparent PETG or acrylic
   - Covers top half of disc
   - Leaves work area open
   - Mount to base with hinges for access
2. **Gear housing cover** - verify secure
3. **Emergency stop access** - within easy reach

### Step 10.2: Dust Management

1. **Shop vacuum hose** - position near disc edge
2. **Optional**: 3D print dust shroud attachment
3. **Test dust collection** while running

### Step 10.3: Documentation & Labeling

1. **Label speed settings** on drill press
2. **Create quick reference card**:
   - Recommended speeds
   - Grit progression
   - Safety reminders
3. **Take photos** of final assembly
4. **Store angle blocks** in accessible location

---

## Troubleshooting Guide

### Problem: Gears Bind or Skip

**Causes:**
- Misaligned gears
- Too much backlash removed
- Print defects in teeth

**Solutions:**
- Re-check gear mesh (PHASE 3.3)
- Adjust gear positions slightly
- Inspect teeth for damage
- Reduce pressure if skipping under load

### Problem: Excessive Vibration

**Causes:**
- Unbalanced disc
- Bent shaft
- Loose bearings
- Loose mounting

**Solutions:**
- Rebalance disc (PHASE 6.4)
- Check shaft straightness
- Verify bearing installation
- Tighten all fasteners

### Problem: Overheating Gears

**Causes:**
- Insufficient clearance
- Dirt/debris in mesh
- Running too fast for too long

**Solutions:**
- Check gear housing clearances
- Clean gears thoroughly
- Apply PTFE dry lubricant
- Reduce speed or duty cycle
- Allow cooling between sessions

### Problem: Disc Wobble

**Causes:**
- Disc not centered
- Hub not tight on shaft
- MDF disc warped

**Solutions:**
- Remount disc, check alignment
- Tighten hub set screws
- Replace disc if warped
- Store discs flat when not in use

### Problem: Tool Rest Unstable

**Causes:**
- Loose mounting
- Clamp bolt not tight
- Pivot wear

**Solutions:**
- Tighten mounting bolts
- Replace lock bolt if stripped
- Add friction washer to pivot

---

## Maintenance Schedule

### After Each Use:
- [ ] Brush away dust/debris from disc and gears
- [ ] Check for loose fasteners
- [ ] Store in dry location

### Weekly (or every 10 hours use):
- [ ] Check bearing smoothness
- [ ] Inspect gear teeth for wear
- [ ] Clean gear housing interior
- [ ] Tighten any loose bolts

### Monthly:
- [ ] Deep clean entire assembly
- [ ] Re-lubricate gears (PTFE spray)
- [ ] Check shaft alignment
- [ ] Inspect MDF discs for damage
- [ ] Test balance

### Every 6 Months:
- [ ] Inspect all bearings - replace if rough
- [ ] Check for gear wear - replace if significant
- [ ] Refinish wooden base if needed
- [ ] Replace worn sandpaper discs

---

## Spare Parts to Keep

- 2× extra MDF discs (pre-cut and drilled)
- Assorted sandpaper discs (all grits)
- Set of replacement set screws (M4)
- Spare bearings (6001-2RS, 6000-2RS)
- Extra hook & loop backing pads

---

## Congratulations!

Your drill press sharpening disc is now complete and ready for use!

**Remember:**
- Start slow (200 RPM) for learning
- Light pressure - let the abrasive do the work
- Progress through grits (120 → 220 → 400 → 800 → 1500 → 2000)
- Strop on leather disc for mirror finish
- Keep tools cool - water or Windex as lubricant
- Safety first - always wear eye protection

**Enjoy razor-sharp tools!**
