// =====================================================
// MOSQUITO LASER ZAPPER
// PRINT JOB 1: PAN TURRET WITH U-FORK
// Fits on 220x220mm bed
// Matches already printed base plate
// =====================================================

$fn = 64;

// =====================================================
// SHARED DIMENSIONS (match base plate exactly)
// =====================================================

nema17_hole_spacing = 31;
nema17_shaft_boss   = 22;
nema17_bolt_dia     = 3.2;
nema17_body_dia     = 42.3;

shaft_dia           = 5.0;
shaft_hole          = 5.2;
shaft_flat          = 4.5;

wall                = 4;
m3_bolt             = 3.2;
m3_nut              = 5.8;
m3_nut_h            = 4;

// 608 bearing for tilt support
bearing_od          = 22;
bearing_id          = 8;
bearing_width       = 7;

// =====================================================
// LAYOUT
// =====================================================

translate([0, 0, 0])
    pan_turret_with_fork();


// =====================================================
// MODULE: PAN TURRET WITH U-FORK
// =====================================================

module pan_turret_with_fork() {

    // Base box dimensions
    tw  = 120;    // turret width
    td  = 100;    // turret depth
    th  = 45;     // turret height (shorter than before)
    cr  = 5;      // corner radius

    // Fork dimensions
    fork_height    = 80;     // how tall the fork arms are
    fork_thickness = 12;     // thickness of each arm
    fork_gap       = 76;     // inside gap between arms
    fork_total_w   = fork_gap + 2 * fork_thickness;

    // Fork starts from center of turret top
    fork_start_x   = tw/2 - fork_total_w/2;

    // Coupler
    coupler_dia    = 22;
    coupler_height = 20;

    // Tilt axis height from turret top
    tilt_axis_z    = th + fork_height - 20;

    difference() {

        union() {

            // ==============================
            // BASE BOX (sits on base plate)
            // ==============================
            difference() {
                // Outer shell
                hull() {
                    translate([cr, cr, 0]) cylinder(r=cr, h=th);
                    translate([tw-cr, cr, 0]) cylinder(r=cr, h=th);
                    translate([cr, td-cr, 0]) cylinder(r=cr, h=th);
                    translate([tw-cr, td-cr, 0]) cylinder(r=cr, h=th);
                }

                // Inner hollow
                translate([wall, wall, wall])
                    hull() {
                        translate([cr, cr, 0]) cylinder(r=cr, h=th);
                        translate([tw-cr-2*wall, cr, 0]) cylinder(r=cr, h=th);
                        translate([cr, td-cr-2*wall, 0]) cylinder(r=cr, h=th);
                        translate([tw-cr-2*wall, td-cr-2*wall, 0]) cylinder(r=cr, h=th);
                    }
            }

            // ==============================
            // PAN SHAFT COUPLER BOSS
            // ==============================
            translate([tw/2, td/2, 0])
                cylinder(d=coupler_dia, h=coupler_height);

            // ==============================
            // LEFT FORK ARM
            // ==============================
            translate([fork_start_x, td/2 - 20, th - 1])
                cube([fork_thickness, 40, fork_height]);

            // Left arm top bearing seat (round)
            translate([fork_start_x + fork_thickness/2,
                       td/2,
                       tilt_axis_z])
                rotate([0, -90, 0])
                    cylinder(d=bearing_od + 8,
                             h=fork_thickness,
                             center=true);

            // ==============================
            // RIGHT FORK ARM
            // ==============================
            translate([fork_start_x + fork_thickness + fork_gap,
                       td/2 - 20,
                       th - 1])
                cube([fork_thickness, 40, fork_height]);

            // Right arm top motor seat (round)
            translate([fork_start_x + fork_thickness + fork_gap + fork_thickness/2,
                       td/2,
                       tilt_axis_z])
                rotate([0, 90, 0])
                    cylinder(d=nema17_body_dia + 10,
                             h=fork_thickness,
                             center=true);

            // ==============================
            // CROSS BRACE between arms
            // ==============================
            translate([fork_start_x,
                       td/2 - 3,
                       th + fork_height * 0.3])
                cube([fork_total_w, 6, 8]);

            // ==============================
            // INTERNAL RIBS
            // ==============================
            translate([wall, td/2 - 2, wall])
                cube([tw - 2*wall, 4, th - wall]);

            translate([tw/2 - 2, wall, wall])
                cube([4, td - 2*wall, th - wall]);

            // ==============================
            // GUSSETS (strengthen fork base)
            // ==============================
            // Left gusset
            translate([fork_start_x, td/2 - 15, th - 1])
                rotate([0, 0, 0])
                    linear_extrude(fork_thickness)
                        polygon([[0, 0],
                                 [0, 30],
                                 [-15, 0]]);

            // Right gusset
            translate([fork_start_x + fork_total_w,
                       td/2 - 15,
                       th - 1])
                rotate([0, 0, 0])
                    linear_extrude(fork_thickness)
                        polygon([[0, 0],
                                 [0, 30],
                                 [15, 0]]);

        } // end union


        // ==============================
        // PAN SHAFT D-HOLE
        // ==============================
        translate([tw/2, td/2, -0.1])
            cylinder(d=shaft_hole, h=coupler_height + 2);

        // D-flat cut
        translate([tw/2 - shaft_hole,
                   td/2 + shaft_flat/2 - shaft_dia/2 + 0.15,
                   -0.1])
            cube([shaft_hole * 2,
                  shaft_hole,
                  coupler_height + 2]);

        // Pan shaft set screw M3
        translate([tw/2,
                   td/2 - coupler_dia/2 - 1,
                   coupler_height/2])
            rotate([90, 0, 0])
                cylinder(d=m3_bolt, h=15);

        // Pan shaft nut trap
        translate([tw/2,
                   td/2 - coupler_dia/2 - 10,
                   coupler_height/2])
            rotate([90, 0, 0])
                cylinder(d=m3_nut, h=m3_nut_h, $fn=6);

        // ==============================
        // LEFT ARM: 608 BEARING SEAT
        // ==============================
        translate([fork_start_x + fork_thickness + 0.1,
                   td/2,
                   tilt_axis_z])
            rotate([0, -90, 0])
                cylinder(d=bearing_od + 0.3,
                         h=bearing_width + 0.5);

        // Bearing axle hole (8mm)
        translate([fork_start_x + fork_thickness + 0.1,
                   td/2,
                   tilt_axis_z])
            rotate([0, -90, 0])
                cylinder(d=bearing_id + 0.3,
                         h=fork_thickness + 2);

        // ==============================
        // RIGHT ARM: TILT NEMA17 MOUNT
        // ==============================

        // Motor shaft boss hole
        translate([fork_start_x + fork_thickness + fork_gap - 0.1,
                   td/2,
                   tilt_axis_z])
            rotate([0, 90, 0])
                cylinder(d=nema17_shaft_boss,
                         h=fork_thickness + 2);

        // NEMA17 4x M3 bolt holes
        translate([fork_start_x + fork_thickness + fork_gap - 0.1,
                   td/2,
                   tilt_axis_z])
            rotate([0, 90, 0]) {
                translate([ nema17_hole_spacing/2,
                            nema17_hole_spacing/2, -1])
                    cylinder(d=nema17_bolt_dia, h=fork_thickness + 4);

                translate([-nema17_hole_spacing/2,
                            nema17_hole_spacing/2, -1])
                    cylinder(d=nema17_bolt_dia, h=fork_thickness + 4);

                translate([ nema17_hole_spacing/2,
                           -nema17_hole_spacing/2, -1])
                    cylinder(d=nema17_bolt_dia, h=fork_thickness + 4);

                translate([-nema17_hole_spacing/2,
                           -nema17_hole_spacing/2, -1])
                    cylinder(d=nema17_bolt_dia, h=fork_thickness + 4);
            }

        // Motor body relief
        translate([fork_start_x + fork_thickness + fork_gap + fork_thickness - 4,
                   td/2,
                   tilt_axis_z])
            rotate([0, 90, 0])
                cylinder(d=nema17_body_dia + 0.5, h=5);

        // ==============================
        // CABLE ROUTING
        // ==============================

        // Vertical cable hole center
        translate([tw/2 - 6, td/2 - 6, coupler_height])
            cube([12, 12, th - coupler_height + 1]);

        // Cable path up left arm
        translate([fork_start_x + fork_thickness/2 - 4,
                   td/2 - 4,
                   th])
            cube([8, 8, fork_height - 10]);

        // Cable exit bottom
        translate([tw/2 - 6, -0.1, th/2 - 6])
            cube([12, wall + 0.2, 12]);

        // ==============================
        // ENDSTOP MOUNT (pan axis)
        // ==============================
        translate([tw - wall - 0.1, td/2 - 8, 15])
            cube([wall + 2, 16, 12]);

        // Endstop bolt holes M2
        translate([tw - 1, td/2 - 5, 18])
            rotate([0, 90, 0])
                cylinder(d=2.2, h=wall + 2);

        translate([tw - 1, td/2 + 5, 18])
            rotate([0, 90, 0])
                cylinder(d=2.2, h=wall + 2);

    } // end difference

} // end pan_turret_with_fork