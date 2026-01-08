# Usage Examples for Measurement Device Model

## Example 1: Basic Device with Standard Dimensions

This is the default configuration suitable for most applications.

**Specifications:**
- Cylinder diameter: 40mm
- Cylinder height: 120mm
- Display size: 30mm x 20mm
- FSR sensor: 15mm diameter
- Arrow tip length: 40mm

**To use:**
1. Open `measurement-device.scad` in OpenSCAD
2. Keep all default values
3. Press F5 to preview or F6 to render
4. Export as STL for printing

## Example 2: Compact Handheld Version

For a smaller, more portable device.

**Modify these parameters:**
```scad
cylinder_diameter = 30;        // Smaller grip
cylinder_height = 90;          // Shorter overall length
display_width = 25;
display_height = 15;
arrow_length = 30;
```

## Example 3: Large Professional Version

For a more robust device with bigger display and sensors.

**Modify these parameters:**
```scad
cylinder_diameter = 50;        // Larger body
cylinder_height = 150;         // Taller device
wall_thickness = 4;            // Stronger walls
display_width = 40;
display_height = 30;           // Bigger display
fsr_diameter = 20;             // Larger sensor
arrow_length = 50;
arrow_width = 40;
```

## Example 4: Extra Durable Version

For industrial or outdoor use requiring more strength.

**Modify these parameters:**
```scad
wall_thickness = 5;            // Much thicker walls
movable_side_thickness = 3;    // Stronger movable parts
arrow_thickness = 10;          // Thicker arrow
```

## Example 5: Multiple FSR Sensors

To add multiple FSR sensors at different positions, duplicate the FSR cutout section:

```scad
// In the main_body() module, add multiple FSR recesses:
// First FSR
rotate([0, 90, 0])
    translate([-(fsr_position), 0, cylinder_diameter/2 - fsr_depth])
        cylinder(h=fsr_depth + 1, d=fsr_diameter, center=false);

// Second FSR at different height
rotate([0, 90, 0])
    translate([-(fsr_position + 20), 0, cylinder_diameter/2 - fsr_depth])
        cylinder(h=fsr_depth + 1, d=fsr_diameter, center=false);
```

## Print Time Estimates

**Estimated print times based on the following printer settings:**
- Layer height: 0.2mm
- Infill: 20%
- Print speed: 50mm/s
- Nozzle: 0.4mm
- Material: PLA

*Note: Times may vary significantly based on your specific printer, settings, and chosen print speed. High quality settings (0.1mm layer height, 30% infill) may double these times.*

| Component | Estimated Print Time | Material Used |
|-----------|---------------------|---------------|
| Main body | 4-6 hours | ~40-50g |
| Arrow tip | 1-2 hours | ~10-15g |
| Movable sides (both) | 30-60 minutes | ~5-8g |
| **Total** | **5.5-8.5 hours** | **~55-73g** |

## Assembly Time

- Electronic installation: 15-30 minutes
- Mechanical assembly: 10-20 minutes
- Testing and calibration: 10-15 minutes
- **Total: 35-65 minutes**

## Bill of Materials (BOM)

### Electronics
- Small LCD/OLED display (e.g., 0.96" OLED)
- FSR sensor (Force Sensing Resistor)
- Microcontroller (Arduino Nano, ESP32, etc.)
- Wiring and connectors
- Battery (optional, for portable use)

### Hardware
- 2x small pins or screws (3mm diameter) for movable side pivots
- Optional: small springs for auto-retraction
- Optional: small screws for securing display
- Adhesive or glue for permanent assembly

### 3D Printing
- PLA or PETG filament (~60-80g)
- Support material (if needed)

## Customization Tips

### Adjusting Display Position
```scad
display_position = 80;  // Increase for higher position
```

### Changing Arrow Style
For a blunter tip (safety):
```scad
// In arrow_tip() module, change sphere diameter
translate([0, 0, -arrow_length + 5])
    sphere(d=15);  // Increase from 8 to 15
```

### Adding Grip Texture
Add this module and call it on the exterior:
```scad
module grip_texture() {
    for (z = [10:5:110]) {
        for (angle = [0:20:360]) {
            rotate([0, 0, angle])
                translate([cylinder_diameter/2 - 0.5, 0, z])
                    sphere(d=1, $fn=10);
        }
    }
}
```

### Adding Battery Compartment
```scad
// Add to main_body() difference section:
translate([0, 0, 5])
    cylinder(h=30, d=cylinder_diameter - 2*wall_thickness - 2);
```

## Troubleshooting

### Model Won't Render
- Reduce $fn value from 100 to 50 or 30
- Simplify complex features
- Check for syntax errors in modifications

### Print Fails or Poor Quality
- Increase wall thickness
- Add more support material
- Reduce print speed
- Check bed leveling

### Parts Don't Fit Together
- Adjust tolerances (add 0.2-0.5mm clearance)
- Sand or file parts for better fit
- Check printer calibration

### Movable Sides Too Tight/Loose
- Adjust `movable_side_gap` parameter
- For tighter fit: decrease gap to 0.5mm
- For looser fit: increase gap to 1.5mm or 2mm

## Advanced Modifications

### Adding LED Indicators
Create small holes for LEDs:
```scad
// Add to main_body() difference section:
for (angle = [0:120:360]) {
    rotate([0, 0, angle])
        translate([cylinder_diameter/2 - wall_thickness, 0, 100])
            rotate([0, 90, 0])
                cylinder(h=wall_thickness + 1, d=5);
}
```

### Water-Resistant Version
- Increase wall_thickness to 4-5mm
- Add O-ring grooves
- Print with PETG or ABS
- Apply sealant to seams

### Modular Design
Print multiple arrow tips with different configurations and make them swappable:
```scad
// Add threads or snap-fit connector to base of arrow and bottom of cylinder
```

## Performance Notes

- Higher $fn (100-150): Smoother curves, longer render time
- Lower $fn (30-50): Faster preview, rougher curves
- For final exports, use $fn = 100 or higher
- For quick previews, use `quick-preview.scad`

## Next Steps

1. Customize the parameters for your needs
2. Render and export to STL
3. Slice for your 3D printer
4. Print and assemble
5. Install electronics
6. Test and calibrate
7. Iterate and improve based on real-world use

## Community Contributions

Feel free to create variants and share your modifications!
