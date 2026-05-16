// =====================================================
// MOSQUITO LASER ZAPPER
// PRINT JOB 2: TILT CRADLE + CABLE CLIPS
// Fits on 220x220mm bed
// =====================================================

$fn = 64;

// =====================================================
// SHARED DIMENSIONS
// =====================================================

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
// LAYOUT
// Tilt cradle: origin (0,0)
// Clips: right side
// =====================================================

translate([0, 0, 0])
    tilt_cradle();

// 5 cable clips
translate([100, 20, 0])  rotate([0, 0, 180]) cable_clip();
translate([100, 45, 0])  rotate([0, 0, 180]) cable_clip();
translate([100, 70, 0])  rotate([0, 0, 180]) cable_clip();
translate([100, 95, 0])  rotate([0, 0, 180]) cable_clip();
translate([100, 120, 0]) rotate([0, 0, 180]) cable_clip();


// =====================================================
// MODULE: TILT CRADLE
// =====================================================
// Suspended between left bearing and right motor
// Contains:
//   - laser clamp (12mm bore, built in)
//   - camera mount (OV2640)
//   - IR LED mounts (2x 5mm)
//   - axle stubs for bearing and motor shaft

module tilt_cradle() {

    // Cradle body
    cw  = 70;     // width (fits inside 76mm fork gap)
    cd  = 40;     // depth
    ch  = 90;     // height

    // Feature positions
    laser_z   = 30;
    camera_z  = 65;

    // Axle dimensions
    // Left side: 8mm axle goes into 608 bearing
    axle_dia_left  = 8.0;   // matches bearing ID
    axle_len_left  = 12;

    // Right side: receives 5mm motor D-shaft
    coupler_dia    = 18;
    coupler_depth  = 15;

    difference() {

        union() {

            // ==============================
            // MAIN CRADLE BODY
            // ==============================
            cube([cw, cd, ch]);

            // ==============================
            // LEFT AXLE STUB
            // ==============================
            // 8mm diameter stub that goes into 608 bearing
            translate([-axle_len_left, cd/2, ch/2])
                rotate([0, 90, 0])
                    cylinder(d=axle_dia_left - 0.2,
                             h=axle_len_left);

            // Left side flange (keeps cradle from sliding)
            translate([-2, cd/2, ch/2])
                rotate([0, 90, 0])
                    cylinder(d=bearing_od - 2, h=3);

            // ==============================
            // RIGHT COUPLER BOSS
            // ==============================
            // Receives tilt motor 5mm D-shaft
            translate([cw, cd/2, ch/2])
                rotate([0, 90, 0])
                    cylinder(d=coupler_dia,
                             h=coupler_depth);

            // ==============================
            // BUILT-IN LASER CLAMP
            // ==============================
            translate([cw/2, cd/2, laser_z])
                rotate([90, 0, 0])
                    difference() {
                        cylinder(d=laser_bore + 14,
                                 h=cd);
                        translate([0, 0, -0.1])
                            cylinder(d=laser_bore,
                                     h=cd + 0.2);
                        translate([-0.8, laser_bore/2, -0.1])
                            cube([1.6, laser_bore + 8,
                                  cd + 0.2]);
                    }

            // ==============================
            // CAMERA PLATFORM
            // ==============================
            translate([cw/2 - 22, cd/2 - 8, camera_z])
                cube([44, 16, 20]);

            // ==============================
            // IR LED MOUNTS
            // ==============================
            translate([5, cd/2, camera_z + 25])
                cylinder(d=14, h=10);

            translate([cw - 5, cd/2, camera_z + 25])
                cylinder(d=14, h=10);

            // ==============================
            // CABLE TAB
            // ==============================
            translate([cw/2 - 4, cd - wall, laser_z/2 - 3])
                cube([8, wall + 6, 8]);

        } // end union


        // ==============================
        // LEFT AXLE THROUGH HOLE
        // ==============================
        // Hollow center for wire routing
        translate([-axle_len_left - 0.1, cd/2, ch/2])
            rotate([0, 90, 0])
                cylinder(d=4, h=axle_len_left + 5);

        // ==============================
        // RIGHT COUPLER D-SHAFT HOLE
        // ==============================
        translate([cw - 0.1, cd/2, ch/2])
            rotate([0, 90, 0])
                cylinder(d=shaft_hole,
                         h=coupler_depth + 2);

        // D-flat cut
        translate([cw - 0.1,
                   cd/2 + shaft_flat/2 - shaft_dia/2 + 0.15,
                   ch/2 - shaft_hole])
            cube([coupler_depth + 2,
                  shaft_hole,
                  shaft_hole * 2]);

        // Set screw M3
        translate([cw + coupler_depth/2,
                   cd/2 - coupler_dia/2 - 1,
                   ch/2])
            rotate([90, 0, 0])
                cylinder(d=m3_bolt, h=12);

        // Set screw nut trap
        translate([cw + coupler_depth/2,
                   cd/2 - coupler_dia/2 - 8,
                   ch/2])
            rotate([90, 0, 0])
                cylinder(d=m3_nut, h=m3_nut_h, $fn=6);

        // ==============================
        // LASER CLAMP BOLT M3
        // ==============================
        translate([cw/2 + laser_bore/2 + 9,
                   cd/2,
                   laser_z])
            rotate([0, 90, 0])
                cylinder(d=m3_bolt, h=20);

        // Laser clamp nut trap
        translate([cw/2 + laser_bore/2 + 18,
                   cd/2,
                   laser_z])
            rotate([0, 90, 0])
                cylinder(d=m3_nut, h=m3_nut_h + 1, $fn=6);

        // ==============================
        // CAMERA SLOT
        // ==============================
        translate([cw/2 - 20, cd/2 - 7, camera_z + 2])
            cube([40, 14, 18]);

        // Lens hole
        translate([cw/2, -0.1, camera_z + 11])
            rotate([-90, 0, 0])
                cylinder(d=10, h=cd + 0.2);

        // Camera retention M2 holes
        translate([cw/2 - 17, cd/2, camera_z + 3])
            cylinder(d=2.2, h=18);

        translate([cw/2 + 17, cd/2, camera_z + 3])
            cylinder(d=2.2, h=18);

        // ==============================
        // IR LED HOLES
        // ==============================
        translate([5, cd/2, camera_z + 25 - 0.1])
            cylinder(d=5.3, h=11);

        translate([cw - 5, cd/2, camera_z + 25 - 0.1])
            cylinder(d=5.3, h=11);

        // Wire channels for IR LEDs
        translate([3, cd/2 - 2, camera_z + 30])
            cube([4, 4, 10]);

        translate([cw - 7, cd/2 - 2, camera_z + 30])
            cube([4, 4, 10]);

        // ==============================
        // WEIGHT REDUCTION
        // ==============================
        translate([5, -0.1, 3])
            cube([20, cd + 0.2, 18]);

        translate([45, -0.1, 3])
            cube([20, cd + 0.2, 18]);

        // ==============================
        // CABLE CHANNEL
        // ==============================
        translate([cw/2 - 4, cd/2 - 4, -0.1])
            cube([8, 8, laser_z - 2]);

        // Cable exit bottom
        translate([cw/2 - 4, -0.1, 0])
            cube([8, cd/2 + 0.2, 6]);

        // ==============================
        // ENDSTOP MOUNT (tilt axis)
        // ==============================
        translate([cw - wall - 0.1, cd/2 - 7, ch - 20])
            cube([wall + 2, 14, 10]);

    } // end difference

} // end tilt_cradle


// =====================================================
// MODULE: CABLE CLIP
// =====================================================

module cable_clip() {

    arm_d  = 5.2;
    n      = 5;
    cd     = 2.3;
    cw     = 24;
    wt     = 2.0;
    gap    = 1.8;
    row_h  = arm_d + wt*2 + n * (cd + gap);

    difference() {
        hull() {
            cylinder(d = arm_d + wt*2, h=cw);
            translate([0,
                       row_h - (arm_d/2 + wt),
                       0])
                cylinder(d = cd + wt*2, h=cw);
        }

        translate([0, 0, -0.1])
            cylinder(d=arm_d, h=cw + 0.2);

        translate([-(arm_d/2 + 0.1),
                   arm_d/2 + 0.3,
                   -0.1])
            cube([arm_d + 0.2, arm_d, cw + 0.2]);

        for (i = [0 : n-1]) {
            translate([0,
                       arm_d/2 + wt + cd/2 + 0.5 +
                       i * (cd + gap),
                       -0.1])
                cylinder(d=cd, h=cw + 0.2);
        }
    }
}