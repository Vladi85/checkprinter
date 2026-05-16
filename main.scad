// ================================================
// MOSQUITO LASER ZAPPER - Complete Mount Assembly
// OpenSCAD - tested syntax
// ================================================

// Global settings
$fn = 48;

// ================================================
// RENDER CONTROL
// Comment/uncomment what you want to see/export
// ================================================

render_base_plate    = true;
render_pan_turret    = false;
render_tilt_bracket  = false;
render_laser_holder  = false;
render_cable_clip    = false;
render_all_assembled = false;

// ================================================
// MAIN RENDER
// ================================================

if (render_base_plate)    base_plate();
if (render_pan_turret)    pan_turret();
if (render_tilt_bracket)  tilt_bracket();
if (render_laser_holder)  laser_holder();
if (render_cable_clip)    cable_clip();

if (render_all_assembled) {
    base_plate();
    translate([10, 10, 8])
        pan_turret();
    translate([50, 20, 70])
        tilt_bracket();
}

// ================================================
// MODULE 1 - BASE PLATE
// ================================================

module base_plate() {

    // Parameters
    pw  = 140;   // plate width
    pd  = 120;   // plate depth
    ph  = 8;     // plate height
    cr  = 6;     // corner radius
    nhs = 31;    // nema17 hole spacing
    nsd = 22;    // nema17 shaft boss diameter
    nbd = 3.2;   // nema17 bolt diameter M3
    mhd = 4.5;   // mount hole diameter M4
    mho = 8;     // mount hole offset from edge

    difference() {

        // --- BODY ---
        union() {
            // Main plate with rounded corners
            hull() {
                translate([cr, cr, 0])
                    cylinder(r=cr, h=ph);
                translate([pw-cr, cr, 0])
                    cylinder(r=cr, h=ph);
                translate([cr, pd-cr, 0])
                    cylinder(r=cr, h=ph);
                translate([pw-cr, pd-cr, 0])
                    cylinder(r=cr, h=ph);
            }

            // Reinforcement ring around motor
            translate([pw/2, pd/2, 0])
                cylinder(d=55, h=ph+3);
        }

        // --- CUTS ---

        // NEMA17 shaft hole
        translate([pw/2, pd/2, -0.1])
            cylinder(d=nsd, h=ph+4);

        // NEMA17 bolt holes (4x M3)
        translate([pw/2, pd/2, -0.1]) {
            translate([ nhs/2,  nhs/2, 0])
                cylinder(d=nbd, h=ph+4);
            translate([-nhs/2,  nhs/2, 0])
                cylinder(d=nbd, h=ph+4);
            translate([ nhs/2, -nhs/2, 0])
                cylinder(d=nbd, h=ph+4);
            translate([-nhs/2, -nhs/2, 0])
                cylinder(d=nbd, h=ph+4);
        }

        // Motor body pocket 3mm deep
        translate([pw/2, pd/2, ph-2])
            cylinder(d=43, h=3);

        // Wall mount holes (4x M4)
        translate([mho, mho, -0.1])
            cylinder(d=mhd, h=ph+4);
        translate([pw-mho, mho, -0.1])
            cylinder(d=mhd, h=ph+4);
        translate([mho, pd-mho, -0.1])
            cylinder(d=mhd, h=ph+4);
        translate([pw-mho, pd-mho, -0.1])
            cylinder(d=mhd, h=ph+4);

        // Countersink M4 (all 4 corners)
        translate([mho, mho, ph-3])
            cylinder(d1=mhd, d2=9, h=3.5);
        translate([pw-mho, mho, ph-3])
            cylinder(d1=mhd, d2=9, h=3.5);
        translate([mho, pd-mho, ph-3])
            cylinder(d1=mhd, d2=9, h=3.5);
        translate([pw-mho, pd-mho, ph-3])
            cylinder(d1=mhd, d2=9, h=3.5);

        // Cable slot in center bottom
        translate([pw/2-8, -0.1, 1])
            cube([16, pd/2, ph]);

        // Ventilation slots
        translate([15,  pd-20, -0.1]) cube([20, 8, ph+4]);
        translate([60,  pd-20, -0.1]) cube([20, 8, ph+4]);
        translate([105, pd-20, -0.1]) cube([20, 8, ph+4]);

    } // end difference

} // end base_plate


// ================================================
// MODULE 2 - PAN TURRET
// ================================================

module pan_turret() {

    // Parameters
    tw  = 120;   // turret width
    td  = 100;   // turret depth
    th  = 65;    // turret height
    wt  = 4;     // wall thickness
    cr  = 5;     // corner radius
    nhs = 31;    // nema17 hole spacing
    nbd = 3.2;   // nema17 bolt dia
    nsd = 22;    // nema17 shaft boss dia
    psd = 5.2;   // pan shaft hole dia (5mm + 0.2 clearance)
    cd  = 22;    // coupler outer dia
    ch  = 25;    // coupler height

    difference() {

        union() {

            // Main turret body (hollow box)
            difference() {
                // Outer shell
                hull() {
                    translate([cr, cr, 0])
                        cylinder(r=cr, h=th);
                    translate([tw-cr, cr, 0])
                        cylinder(r=cr, h=th);
                    translate([cr, td-cr, 0])
                        cylinder(r=cr, h=th);
                    translate([tw-cr, td-cr, 0])
                        cylinder(r=cr, h=th);
                }
                // Inner hollow
                translate([wt, wt, wt])
                    hull() {
                        translate([cr, cr, 0])
                            cylinder(r=cr, h=th);
                        translate([tw-cr-2*wt, cr, 0])
                            cylinder(r=cr, h=th);
                        translate([cr, td-cr-2*wt, 0])
                            cylinder(r=cr, h=th);
                        translate([tw-cr-2*wt, td-cr-2*wt, 0])
                            cylinder(r=cr, h=th);
                    }
            }

            // Pan shaft coupler boss (bottom center)
            translate([tw/2, td/2, 0])
                cylinder(d=cd, h=ch);

            // Tilt motor side plate (right side)
            translate([tw, 0, 0])
                cube([25, td, th]);

        } // end union

        // Pan shaft D-hole (bottom)
        translate([tw/2, td/2, -0.1])
            cylinder(d=psd, h=ch+2);

        // D-flat cut on shaft hole
        translate([tw/2 - psd, td/2 + psd/2 - 0.8, -0.1])
            cube([psd*2, psd, ch+2]);

        // Set screw hole M3 on coupler
        translate([tw/2, td/2 - cd/2 - 1, ch/2])
            rotate([90, 0, 0])
                cylinder(d=2.5, h=10);

        // Tilt NEMA17 holes on right plate
        translate([tw + 25/2, td/2, th/2]) {
            rotate([0, 90, 0]) {
                // Shaft boss
                translate([0, 0, -13])
                    cylinder(d=nsd, h=30);
                // 4x M3 bolt holes
                translate([ nhs/2,  nhs/2, -13])
                    cylinder(d=nbd, h=30);
                translate([-nhs/2,  nhs/2, -13])
                    cylinder(d=nbd, h=30);
                translate([ nhs/2, -nhs/2, -13])
                    cylinder(d=nbd, h=30);
                translate([-nhs/2, -nhs/2, -13])
                    cylinder(d=nbd, h=30);
            }
        }

        // Tilt motor body pocket
        translate([tw + 25, td/2, th/2])
            rotate([0, 90, 0])
                cylinder(d=43, h=6);

        // Cable routing hole top center
        translate([tw/2 - 6, td/2 - 6, ch])
            cube([12, 12, th - ch + 1]);

        // Label
        translate([10, 5, th - 1])
            linear_extrude(1.5)
                text("PAN", size=8,
                     font="Liberation Sans:style=Bold");

    } // end difference

} // end pan_turret


// ================================================
// MODULE 3 - TILT BRACKET
// ================================================

module tilt_bracket() {

    // Parameters
    bw  = 80;    // bracket width
    bh  = 110;   // bracket height
    bd  = 35;    // bracket depth
    wt  = 4;     // wall thickness
    ld  = 12.2;  // laser bore diameter
    lz  = 35;    // laser height from base
    cz  = 80;    // camera height from base
    tsd = 5.2;   // tilt shaft hole dia
    cd  = 22;    // coupler dia
    cdp = 22;    // coupler depth

    difference() {

        union() {

            // Main bracket plate
            cube([bw, bd, bh]);

            // Shaft coupler boss (left side)
            translate([-cdp, bd/2, bh/2])
                rotate([0, 90, 0])
                    cylinder(d=cd, h=cdp);

            // Laser clamp ring
            translate([bw/2, bd/2, lz])
                rotate([90, 0, 0])
                    difference() {
                        cylinder(d=ld+12, h=bd);
                        translate([0, 0, -0.1])
                            cylinder(d=ld, h=bd+0.2);
                        // Clamp slot
                        translate([-0.8, ld/2, -0.1])
                            cube([1.6, ld, bd+0.2]);
                    }

            // Camera platform
            translate([bw/2 - 22, bd/2 - 8, cz])
                cube([44, 16, 20]);

            // IR LED mounts
            translate([bw/2 - 35, bd/2, cz + 25])
                cylinder(d=14, h=10);
            translate([bw/2 + 22, bd/2, cz + 25])
                cylinder(d=14, h=10);

        } // end union

        // Tilt shaft D-hole
        translate([-cdp - 0.1, bd/2, bh/2])
            rotate([0, 90, 0])
                cylinder(d=tsd, h=cdp+2);

        // D-flat
        translate([-cdp - 0.1, bd/2 + tsd/2 - 0.8, bh/2 - tsd])
            cube([cdp+2, tsd, tsd*2]);

        // Set screw M3
        translate([-cdp/2, bd/2 - cd/2 - 1, bh/2])
            rotate([90, 0, 0])
                cylinder(d=2.5, h=10);

        // Laser clamp bolt M3
        translate([bw/2 + ld/2 + 8, bd/2, lz])
            rotate([0, 90, 0])
                cylinder(d=3.2, h=20);

        // Camera slot
        translate([bw/2 - 20, bd/2 - 7, cz + 2])
            cube([40, 14, 18]);

        // Camera lens hole
        translate([bw/2, -0.1, cz + 10])
            rotate([-90, 0, 0])
                cylinder(d=9, h=bd+0.2);

        // IR LED holes
        translate([bw/2 - 35, bd/2, cz + 25 - 0.1])
            cylinder(d=5.2, h=11);
        translate([bw/2 + 22, bd/2, cz + 25 - 0.1])
            cylinder(d=5.2, h=11);

        // Weight reduction cutouts
        translate([5, -0.1, 5])
            cube([25, bd+0.2, 22]);
        translate([50, -0.1, 5])
            cube([25, bd+0.2, 22]);

        // Cable channel
        translate([bw/2 - 5, bd/2 - 5, -0.1])
            cube([10, 10, lz - 2]);

        // Label
        translate([5, -0.1, bh - 18])
            rotate([90, 0, 0])
                linear_extrude(1.5)
                    text("TILT", size=7,
                         font="Liberation Sans:style=Bold");

    } // end difference

} // end tilt_bracket


// ================================================
// MODULE 4 - LASER HOLDER
// ================================================

module laser_holder() {

    bore_d  = 12.2;  // laser module diameter
    body_d  = 26;    // clamp outer diameter
    length  = 32;    // clamp length

    difference() {

        union() {
            // Main cylinder
            cylinder(d=body_d, h=length);

            // Bolt ears
            translate([-body_d/2 - 6, -5, 0])
                cube([6, 10, length]);
            translate([body_d/2, -5, 0])
                cube([6, 10, length]);
        }

        // Laser bore
        translate([0, 0, -0.1])
            cylinder(d=bore_d, h=length+0.2);

        // Split slot
        translate([-0.8, -body_d/2, -0.1])
            cube([1.6, body_d/2 + bore_d/2, length+0.2]);

        // Clamp bolt M3 through ears
        translate([-body_d/2 - 7, 0, length/2])
            rotate([0, 90, 0])
                cylinder(d=3.2, h=body_d + 14);

        // Nut trap
        translate([body_d/2 + 2, 0, length/2])
            rotate([0, 90, 0])
                cylinder(d=5.8, h=5, $fn=6);

        // Focus set screw M3
        translate([0, body_d/2 + 2, length * 0.7])
            rotate([90, 0, 0])
                cylinder(d=2.5, h=10);

    } // end difference

} // end laser_holder


// ================================================
// MODULE 5 - CABLE CLIP
// ================================================

module cable_clip() {

    arm_d    = 5.0;   // arm diameter it clips onto
    n        = 5;     // number of cable channels
    cd       = 2.2;   // cable channel diameter
    cw       = 22;    // clip width
    wt       = 1.8;   // wall thickness

    total_h  = arm_d + wt*2 + n * (cd + 1.5);

    difference() {

        // Body
        hull() {
            cylinder(d = arm_d + wt*2, h=cw);
            translate([0, total_h - (arm_d/2 + wt), 0])
                cylinder(d=cd + wt*2, h=cw);
        }

        // Arm bore
        translate([0, 0, -0.1])
            cylinder(d=arm_d, h=cw+0.2);

        // Snap entry slot (open side)
        translate([-(arm_d/2), arm_d/2 + 0.5, -0.1])
            cube([arm_d, arm_d, cw+0.2]);

        // Cable channels
        for (i = [0 : n-1]) {
            translate([0,
                       arm_d/2 + wt + cd/2 + 0.5 +
                       i * (cd + 1.5),
                       -0.1])
                cylinder(d=cd, h=cw+0.2);
        }

    } // end difference

} // end cable_clip