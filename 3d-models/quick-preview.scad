// Simplified Preview Model - Faster rendering for quick checks
// This version has lower resolution for faster preview
// Use measurement-device.scad for final high-quality rendering

// ===== SIMPLIFIED PARAMETERS =====
cylinder_diameter = 40;
cylinder_height = 120;
wall_thickness = 3;
display_width = 30;
display_height = 20;
display_position = 80;
fsr_diameter = 15;
fsr_position = 50;
fsr_depth = 2;
arrow_length = 40;
arrow_width = 30;
arrow_thickness = 8;

// Lower resolution for faster preview
$fn = 30;

// ===== QUICK PREVIEW =====
union() {
    // Main body outline
    difference() {
        cylinder(h=cylinder_height, d=cylinder_diameter);
        translate([0, 0, wall_thickness])
            cylinder(h=cylinder_height, d=cylinder_diameter - 2*wall_thickness);
        
        // Display window
        translate([cylinder_diameter/2 - wall_thickness, -display_width/2, display_position])
            cube([wall_thickness + 1, display_width, display_height]);
        
        // FSR sensor
        rotate([0, 90, 0])
            translate([-(fsr_position), 0, cylinder_diameter/2 - fsr_depth])
                cylinder(h=fsr_depth + 1, d=fsr_diameter);
    }
    
    // Simple arrow tip
    translate([0, 0, -arrow_length]) {
        hull() {
            cylinder(h=2, d=cylinder_diameter);
            translate([0, 0, -arrow_length + 5])
                sphere(d=8);
        }
    }
}

// Labels (rendered as text on the model)
// NOTE: Text rendering requires font support in your OpenSCAD installation
// If text doesn't render, comment out this section - it's optional for visualization
color("blue") {
    translate([cylinder_diameter/2 + 5, 0, display_position + 10])
        rotate([90, 0, 90])
            linear_extrude(height=0.5)
                text("Display", size=4, halign="center");
    
    translate([cylinder_diameter/2 + 5, 0, fsr_position])
        rotate([90, 0, 90])
            linear_extrude(height=0.5)
                text("FSR", size=4, halign="center");
}
