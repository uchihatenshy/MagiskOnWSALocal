// OpenSCAD Prototype Model for Measurement Device
// Main body is cylindrical with space for display and FSR sensor
// Arrow-like end with movable sides for measurement

// ===== PARAMETERS =====
// You can customize these values for your specific needs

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
gap_clearance = 1;             // Additional clearance for cuts (mm)

// General parameters
$fn = 100;                     // Resolution (higher = smoother, slower)

// ===== MAIN ASSEMBLY =====
module measurement_device() {
    union() {
        // Main cylindrical body
        main_body();
        
        // Arrow tip at the end
        translate([0, 0, -arrow_length]) 
            arrow_tip();
    }
}

// ===== MAIN BODY MODULE =====
module main_body() {
    difference() {
        // Outer cylinder
        cylinder(h=cylinder_height, d=cylinder_diameter, center=false);
        
        // Inner hollow space
        translate([0, 0, wall_thickness])
            cylinder(h=cylinder_height, d=cylinder_diameter - 2*wall_thickness, center=false);
        
        // Display window cutout
        translate([cylinder_diameter/2 - wall_thickness - 0.5, -display_width/2, display_position])
            cube([wall_thickness + 1, display_width, display_height]);
        
        // FSR sensor recess (circular indentation)
        rotate([0, 90, 0])
            translate([-(fsr_position), 0, cylinder_diameter/2 - fsr_depth])
                cylinder(h=fsr_depth + 1, d=fsr_diameter, center=false);
        
        // Small access hole for FSR wiring
        rotate([0, 90, 0])
            translate([-(fsr_position), 0, cylinder_diameter/2 - wall_thickness - 1])
                cylinder(h=wall_thickness + 2, d=5, center=false);
    }
    
    // Internal support ribs for display
    translate([0, 0, display_position - 2]) {
        for (angle = [0, 90, 180, 270]) {
            rotate([0, 0, angle])
                translate([0, -1, 0])
                    cube([cylinder_diameter/2 - wall_thickness - 1, 2, 2]);
        }
    }
}

// ===== ARROW TIP MODULE =====
module arrow_tip() {
    difference() {
        union() {
            // Main arrow body - pointed cone
            hull() {
                // Base of arrow (connects to cylinder)
                translate([0, 0, 0])
                    cylinder(h=2, d=cylinder_diameter, center=false);
                
                // Tip of arrow (pointed)
                translate([0, 0, -arrow_length + 5])
                    sphere(d=8);
            }
            
            // Side measurement wings
            movable_side_left();
            movable_side_right();
        }
        
        // Create gaps for movable sides
        // Left gap
        translate([-arrow_width/2 - gap_clearance, -movable_side_gap/2, -arrow_length + 5])
            cube([arrow_width + 2*gap_clearance, movable_side_gap, arrow_length]);
        
        // Right gap  
        translate([-arrow_width/2 - gap_clearance, movable_side_gap/2, -arrow_length + 5])
            cube([arrow_width + 2*gap_clearance, movable_side_gap, arrow_length]);
    }
}

// ===== MOVABLE SIDE MODULES =====
module movable_side_left() {
    // Left extending wing for measurement
    translate([0, arrow_width/4, -arrow_length/2]) {
        difference() {
            hull() {
                // Base attachment
                translate([0, 0, arrow_length/2 - 5])
                    rotate([0, 90, 0])
                        cylinder(h=movable_side_thickness, d=10, center=true);
                
                // Extended measurement tip
                translate([0, arrow_width/4, -arrow_length/4])
                    sphere(d=6);
            }
            
            // Pivot hole for hinge mechanism
            translate([0, -5, arrow_length/2 - 5])
                rotate([0, 90, 0])
                    cylinder(h=movable_side_thickness + 2, d=3, center=true);
        }
    }
}

module movable_side_right() {
    // Right extending wing for measurement (mirror of left)
    mirror([0, 1, 0])
        movable_side_left();
}

// ===== SEPARATE COMPONENTS FOR PRINTING =====
module print_layout() {
    // Main body
    main_body();
    
    // Arrow tip (separate for easier printing)
    translate([cylinder_diameter + 10, 0, arrow_length])
        rotate([180, 0, 0])
            arrow_tip();
    
    // Movable sides (printed separately)
    translate([cylinder_diameter + 10, -30, 0])
        movable_side_component(false);
    
    translate([cylinder_diameter + 10, 30, 0])
        movable_side_component(true);
}

module movable_side_component(is_right=false) {
    if (is_right) {
        movable_side_right();
    } else {
        movable_side_left();
    }
}

// ===== RENDER SELECTION =====
// Uncomment the version you want to render:

// Full assembled view (default)
measurement_device();

// Print layout (all parts separated for 3D printing)
// print_layout();

// Individual components
// main_body();
// arrow_tip();
// movable_side_left();
// movable_side_right();
