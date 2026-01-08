# 3D Measurement Device Prototype Model

## Overview

This directory contains OpenSCAD code for a prototype measurement device with the following features:

- **Cylindrical main body** that houses a small display and FSR (Force Sensing Resistor) sensor
- **Arrow-like tip** at the bottom with movable sides for measurement
- **Parametric design** that can be easily customized

## File Structure

- `measurement-device.scad` - Main OpenSCAD file with the complete device model

## Device Features

### Main Body (Cylinder)
- Hollow cylindrical design with customizable diameter and height
- Wall thickness can be adjusted for strength vs. weight
- Built-in compartment and viewing window for small display
- Dedicated circular recess for FSR sensor mounting
- Internal support ribs for display stability
- Access hole for sensor wiring

### Arrow Tip with Movable Sides
- Pointed arrow design for precision measurement
- Two movable side wings that can extend outward
- Pivot holes for hinge mechanism
- Gap spacing for movement
- Can be printed as separate components for assembly

## How to Use

### Prerequisites
- Install [OpenSCAD](https://openscad.org/downloads.html) (free and open-source)

### Opening the Model

1. Open OpenSCAD application
2. Go to File → Open
3. Navigate to this directory and select `measurement-device.scad`
4. The 3D preview will render automatically

### Customizing Parameters

You can modify the following parameters at the top of the file:

```scad
// Main cylinder parameters
cylinder_diameter = 40;        // Diameter of main body (mm)
cylinder_height = 120;         // Height of main body (mm)
wall_thickness = 3;            // Wall thickness (mm)

// Display compartment
display_width = 30;            // Width of display opening (mm)
display_height = 20;           // Height of display opening (mm)
display_position = 80;         // Position from bottom (mm)

// FSR sensor compartment
fsr_diameter = 15;             // Diameter of FSR sensor area (mm)
fsr_position = 50;             // Position from bottom (mm)
fsr_depth = 2;                 // Depth of FSR recess (mm)

// Arrow/measurement tip parameters
arrow_length = 40;             // Length of arrow tip (mm)
arrow_width = 30;              // Width at the widest point (mm)
arrow_thickness = 8;           // Thickness of arrow (mm)
movable_side_gap = 1;          // Gap for movable sides (mm)
movable_side_thickness = 2;    // Thickness of movable sides (mm)
```

### Viewing Options

The file includes several viewing modes. Uncomment the desired option at the bottom:

```scad
// Full assembled view (default)
measurement_device();

// Print layout (all parts separated for 3D printing)
// print_layout();

// Individual components
// main_body();
// arrow_tip();
// movable_side_left();
// movable_side_right();
```

### Exporting for 3D Printing

1. In OpenSCAD, press F6 to render (this may take a few moments)
2. Go to File → Export → Export as STL
3. Save the STL file
4. Open the STL in your 3D printer's slicing software (e.g., Cura, PrusaSlicer)
5. Slice and print

**Recommended Print Settings:**
- For the main body: Print upright with supports
- For the arrow tip: Print inverted (point up) for better stability
- For movable sides: Print flat on the bed
- Layer height: 0.2mm
- Infill: 20-30%
- Supports: Enable for overhangs

## Assembly Instructions

1. **Print all components:**
   - Main cylindrical body
   - Arrow tip
   - Left movable side
   - Right movable side

2. **Install electronics:**
   - Insert small display into the display window from inside
   - Secure with small supports or adhesive
   - Place FSR sensor in the circular recess
   - Route wiring through the access hole

3. **Attach arrow tip:**
   - The arrow tip can be glued or friction-fit to the bottom of the cylinder
   - Ensure proper alignment

4. **Install movable sides:**
   - Insert small pins (3mm diameter) through the pivot holes
   - The sides should be able to move/extend outward for measurement
   - Add small springs if you want automatic retraction

## Design Notes

- All measurements are in millimeters
- The design uses high resolution ($fn = 100) for smooth curves
- Internal support ribs help stabilize the display mounting
- The movable sides can be extended or retracted for measuring different sized objects
- The FSR sensor recess is designed for standard circular FSR sensors
- Pivot holes allow for hinged movement of the measurement wings

## Customization Ideas

- Adjust cylinder diameter to fit larger/smaller displays
- Modify arrow length for different measurement ranges
- Change wall thickness for different strength requirements
- Add mounting holes for additional sensors
- Create variants with different arrow tip shapes
- Add texture or grip patterns to the exterior

## License

This 3D model is provided as-is for prototyping purposes. Feel free to modify and adapt for your needs.

## Support

For questions or issues with the OpenSCAD model, please open an issue in the repository.
