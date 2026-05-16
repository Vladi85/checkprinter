// =====================================================
// ASSEMBLY PREVIEW - visual check only
// DO NOT EXPORT FOR PRINTING
// =====================================================

$fn = 64;

// Shared dimensions
nema17_hole_spacing = 31;
nema17_shaft_boss   = 22;
nema17_bolt_dia     = 3.2;
nema17_body_dia     = 42.3;
shaft_dia           = 5.0;
shaft_hole          = 5.2;
shaft_flat          = 4.5;
laser_bore          = 12.2;
wall                = 4;
m3_bolt             = 3.2;
m3_nut              = 5.8;
m3_nut_h            = 4;
bearing_od          = 22;
bearing_id          = 8;
bearing_width       = 7;

// =====================================================
// ASSEMBLY
// =====================================================

// BASE PLATE (already printed)
color("DimGray", 0.9)
    translate([0, 0, 0])
        base_plate_ghost();

// PAN TURRET WITH FORK
// Turret center aligns with base motor center (70,60)
// Turret motor hole is at (tw/2, td/2) = (60,50)
// So offset = (70-60, 60-50) = (10, 10)
color("SlateGray", 0.85)
    translate([10, 10, 8])
        pan_turret_with_fork_ghost();

// TILT CRADLE
// Suspended between fork arms
// Fork inner gap starts at turret X = 10 + fork_start_x + fork_thickness
// Fork gap center = turret center = 10 + 60 = 70
// Cradle width = 70mm
// Cradle origin X = 70 - 70/2 = 35
// Y = 10 + 50 - 20 = 40
// Z = 8 + 45 + 80 - 20 - 45 = tilt_axis_z - ch/2
// tilt_axis_z = 8 + 45 + 80 - 20 = 113
// cradle ch = 90, so Z = 113 - 45 = 68

color("LightSlateGray", 0.8)
    translate([35, 30, 68])
        tilt_cradle_ghost();

// 608 BEARING (visual only)
color("Silver", 0.5)
    translate([35, 50, 113])
        rotate([0, -90, 0])
            difference() {
                cylinder(d=bearing_od, h=bearing_width);
                translate([0, 0, -0.1])
                    cylinder(d=bearing_id, h=bearing_width + 0.2);
            }

// CABLE CLIPS (2 shown as example)
color("Teal", 0.7) {
    translate([70, 15, 50])
        rotate([90, 0, 0])
            cable_clip_ghost();

    translate([70, 15, 90])
        rotate([90, 0, 0])
            cable_clip_ghost();
}


// =====================================================
// GHOST MODULES (simplified for preview speed)
// =====================================================

module base_plate_ghost() {
    pw = 140; pd = 120; ph = 8; cr = 6;
    difference() {
        hull() {
            translate([cr, cr, 0]) cylinder(r=cr, h=ph);
            translate([pw-cr, cr, 0]) cylinder(r=cr, h=ph);
            translate([cr, pd-cr, 0]) cylinder(r=cr, h=ph);
            translate([pw-cr, pd-cr, 0]) cylinder(r=cr, h=ph);
        }
        translate([pw/2, pd/2, -0.1]) cylinder(d=22, h=ph+2);
        translate([pw/2, pd/2, ph-2]) cylinder(d=43, h=3);
    }
}

module pan_turret_with_fork_ghost() {
    tw = 120; td = 100; th = 45; cr = 5;
    fh = 80; ft = 12; fg = 76; ftw = fg + 2*ft;
    fsx = tw/2 - ftw/2;
    taz = th + fh - 20;

    // Base box
    hull() {
        translate([cr, cr, 0]) cylinder(r=cr, h=th);
        translate([tw-cr, cr, 0]) cylinder(r=cr, h=th);
        translate([cr, td-cr, 0]) cylinder(r=cr, h=th);
        translate([tw-cr, td-cr, 0]) cylinder(r=cr, h=th);
    }
    // Left fork
    translate([fsx, td/2-20, th-1]) cube([ft, 40, fh]);
    // Right fork
    translate([fsx+ft+fg, td/2-20, th-1]) cube([ft, 40, fh]);
    // Cross brace
    translate([fsx, td/2-3, th + fh*0.3]) cube([ftw, 6, 8]);
    // Coupler boss
    translate([tw/2, td/2, 0]) cylinder(d=22, h=20);
}

module tilt_cradle_ghost() {
    cw = 70; cd = 40; ch = 90;
    cube([cw, cd, ch]);
    // Left axle
    translate([-12, cd/2, ch/2]) rotate([0,90,0]) cylinder(d=7.8, h=12);
    // Right coupler
    translate([cw, cd/2, ch/2]) rotate([0,90,0]) cylinder(d=18, h=15);
    // Laser ring
    translate([cw/2, cd/2, 30]) rotate([90,0,0]) cylinder(d=26, h=cd);
    // Camera platform
    translate([cw/2-22, cd/2-8, 65]) cube([44, 16, 20]);
}

module cable_clip_ghost() {
    cylinder(d=9, h=24);
}