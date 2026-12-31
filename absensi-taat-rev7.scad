// ABSENSI TAAT Rev 7 — PETG prototype for review, dimensions in mm.
// X right, Y rearward, Z up; origin at the front lower-left corner.
// Export body and cover separately (F6); hardware is preview-only (F5).
// Print body front-down; inspect the nut pockets and bridge spans in the slicer.
// The inward guide lips offset the cover from the bed in inner-face-down orientation;
// support the plate as needed or evaluate an edge-down orientation with a brim.
// LCD 1602A and ESP32 expansion board on front standoffs.
// Slide M3 nuts into the ESP32 side pockets from outside the PCB outline before fitting screws.
// MFRC522 on blind M2.5 standoffs behind the intact lower front; verify the PCB hole coordinates before printing.
// W5500 near LAN.
// Load M3 nuts from the cavity. For service, remove four rear screws and pull the
// body forward along -Y, leaving the clamped cover on the pole.

/* [Output] */
output = "assembly"; // [body,cover,assembly,exploded]
show_hardware = true;
show_esp32_pcb = false;
show_rfid_pcb = false;
exploded_gap = 78;

/* [Enclosure] */
case_width = 150;
case_height = 210;
case_depth = 70;
wall = 3;
cover_thickness = 4;
lcd_width = 72.5;
lcd_height = 27;
lcd_top_gap = 15;
power_diameter = 12;
power_left_offset = 19;
lan_width = 22;
lan_depth = 18;
lan_right_offset = 19;
port_center_y = 27;

/* [LCD standoffs] */
lcd_pcb_height = 36;
lcd_mount_pitch_x = 75;
lcd_mount_pitch_z = 31;
lcd_mount_offset_z = 0.7;
lcd_standoff_d = 5.5;
lcd_standoff_height = 6.5;
lcd_pilot_d = 2.2; // M2.5 self-tapping screw.
lcd_pilot_depth = 5;

/* [ESP32 expansion board] */
esp32_pcb_width = 82;
esp32_pcb_height = 82;
esp32_mount_pitch_x = 76;
esp32_mount_pitch_z = 76.5;
esp32_lcd_gap = 10;
esp32_standoff_height = 7;
esp32_slot_width = 3.4;
esp32_slot_length = 5;
esp32_standoff_width = 12;
esp32_standoff_span_z = 10;
esp32_nut_channel_width = 5.8; // M3 flats, oriented to prevent rotation.
esp32_nut_channel_height = 2.8;
esp32_nut_seat_thickness = 2;
esp32_pcb_preview_thickness = 1.6;
esp32_pcb_hole_d = 3;

/* [MFRC522 RFID] */
rfid_pcb_width = 59.44;
rfid_pcb_height = 39.89;
rfid_pcb_thickness = 1.6;
rfid_pcb_hole_d = 3;
// Estimated [X, Z] from the lower-left PCB corner with the header at local left.
rfid_mount_lower_left = [16.9, 1.5];
rfid_mount_upper_left = [16.4, 37.3];
rfid_mount_lower_right = [54, 5.9];
rfid_mount_upper_right = [53.3, 33.6];
rfid_esp32_gap = 8;
rfid_standoff_d = 5.5;
rfid_standoff_height = 4.5;
rfid_pilot_d = 2.2;
rfid_pilot_depth = 3.5;

/* [Cover guides] */
guide_clearance = 0.35; // Per side.
guide_depth = 3;
guide_thickness = 2.4;
guide_tip_chamfer = 0.6;
guide_end_offset = 17;

/* [Fasteners] */
screw_edge_offset = 8;
screw_clearance_d = 3.3;
boss_diameter = 12;
boss_length = 18;
boss_corner_embed = 1.5; // Gusset overlap into both adjacent walls.
nut_slot_af = 5.8;
nut_slot_depth = 2.8;
nut_rear_web = 2.4;
nut_retention = 0.45; // Rib projection at entry; set to 0 for a slip-fit trial.
nut_rib_x = 4.45;
nut_rib_run = 0.85;

/* [Pole mounting] */
lower_bracket_z = 50;
upper_bracket_z = 160;
pole_diameter = 25;
band_width = 12;
channel_height = 16;
channel_depth = 4;
bracket_wall = 5.5;
bridge_span = 16; // X length per slot; shorter slots reduce the band loop length.
bridge_gap = 30;
bridge_base_height = 34;
mouth_radius = 1;
support_center_gap = 13;
support_join_overlap = 2;
support_extra_depth = 3.7;
support_ramp_run = 3;
support_band_gap = 1;

/* [Preview hardware] */
pole_end_margin = 12;
band_thickness = 0.5;
band_guide_radius = 0.9;
band_side_gap = 1.3;
worm_housing = [8, 5, 14];
screw_d = 3;
screw_length = 12;
screw_head_d = 5.6;
screw_head_height = 3;
nut_af = 5.5;
nut_height = 2.4;
exploded_screw_gap = 18;
exploded_nut_shift = 18;
exploded_nut_forward = 16;

/* [Hidden] */
$fn = 96;
eps = 0.02;
body_depth = case_depth - cover_thickness;
roof_y = channel_depth + bracket_wall;
pole_y = roof_y + pole_diameter / 2;
roof_half_height = channel_height / 2 + bracket_wall;
bridge_half_span = bridge_span / 2;
bridge_outer_x = bridge_gap / 2 + bridge_span;
support_top_y = roof_y + support_extra_depth;
support_z0 = channel_height / 2 + support_band_gap;
support_z1 = support_z0 + support_ramp_run;
lcd_x = (case_width - lcd_width) / 2;
lcd_z = case_height - lcd_top_gap - lcd_height;
lcd_mount_center_z = lcd_z + lcd_height / 2 + lcd_mount_offset_z;
esp32_pcb_top_z = lcd_mount_center_z - lcd_pcb_height / 2 - esp32_lcd_gap;
esp32_pcb_bottom_z = esp32_pcb_top_z - esp32_pcb_height;
esp32_mount_center_z = esp32_pcb_top_z - esp32_pcb_height / 2;
esp32_seat_y = wall + esp32_standoff_height;
esp32_slot_travel = (esp32_slot_length - esp32_slot_width) / 2;
esp32_channel_top_y = esp32_seat_y - esp32_nut_seat_thickness;
esp32_channel_start_x = -esp32_slot_travel - esp32_nut_channel_width / sqrt(3);
rfid_mount_points = [rfid_mount_lower_left, rfid_mount_upper_left,
                     rfid_mount_lower_right, rfid_mount_upper_right];
rfid_pcb_top_z = esp32_pcb_bottom_z - rfid_esp32_gap;
rfid_pcb_bottom_z = rfid_pcb_top_z - rfid_pcb_height;
rfid_seat_y = wall + rfid_standoff_height;
rfid_header_inset = 2.54;
rfid_header_pitch = 2.54;
rfid_header_pin_count = 8;
rfid_header_pin_size = 0.64;
rfid_header_base = 2.5;
rfid_header_pin_exposed = 6;
rfid_jumper_allowance = 15; // Provisional rearward clearance beyond the pin tips.
lan_x = case_width - lan_right_offset - lan_width / 2;
slot_x = case_width / 2;
bracket_heights = [lower_bracket_z, upper_bracket_z];
nut_slot_end = body_depth - nut_rear_web;
nut_tip_x = nut_slot_af / sqrt(3);
body_color = [0.22, 0.24, 0.27];
cover_color = [0.32, 0.35, 0.39];
pole_color = [0.60, 0.67, 0.72];
clamp_color = [0.88, 0.62, 0.24];
fastener_color = [0.76, 0.82, 0.87];
nut_color = [0.79, 0.64, 0.41];

assert(output == "body" || output == "cover" || output == "assembly" || output == "exploded");
assert(wall > 0 && cover_thickness > eps && body_depth > wall + boss_length);
assert(lcd_x > wall && lcd_z > wall && lcd_top_gap > wall);
assert(lcd_pilot_d > 0 && lcd_pilot_d < lcd_standoff_d);
assert(lcd_pilot_depth > 0 && lcd_pilot_depth < lcd_standoff_height);
assert(lcd_mount_pitch_x + lcd_standoff_d < case_width - 2 * wall);
assert(abs(lcd_mount_offset_z) + lcd_mount_pitch_z / 2 + lcd_standoff_d / 2
       < min(lcd_z + lcd_height / 2, lcd_top_gap + lcd_height / 2) - wall);
assert(esp32_slot_width > screw_d && esp32_slot_length >= esp32_slot_width);
assert(esp32_mount_pitch_x + esp32_pcb_hole_d <= esp32_pcb_width &&
       esp32_mount_pitch_z + esp32_pcb_hole_d <= esp32_pcb_height);
assert(esp32_nut_channel_width > nut_af && esp32_nut_channel_width < 2 * nut_af / sqrt(3));
assert(esp32_nut_channel_height > nut_height && esp32_nut_seat_thickness > eps);
assert(esp32_channel_top_y - esp32_nut_channel_height > wall);
assert(esp32_standoff_width / 2 > -esp32_channel_start_x &&
       esp32_standoff_span_z > esp32_nut_channel_width);
assert(esp32_mount_pitch_x + esp32_standoff_width < case_width - 2 * wall &&
       esp32_pcb_width + 2 * esp32_slot_travel < case_width - 2 * wall);
assert(min(esp32_pcb_bottom_z, esp32_mount_center_z - (esp32_mount_pitch_z + esp32_standoff_span_z) / 2) > wall);
assert(esp32_lcd_gap > 0 && esp32_mount_center_z + (esp32_mount_pitch_z + esp32_standoff_span_z) / 2
       < lcd_mount_center_z - max(lcd_pcb_height, lcd_mount_pitch_z + lcd_standoff_d) / 2);
assert(esp32_seat_y + esp32_pcb_preview_thickness < body_depth - boss_length);
assert(rfid_pcb_thickness > 0 && rfid_pilot_d > 0 &&
       rfid_pilot_d < rfid_pcb_hole_d && rfid_pcb_hole_d < rfid_standoff_d);
assert(rfid_pilot_depth > 0 && rfid_pilot_depth < rfid_standoff_height);
assert(rfid_esp32_gap > 0 && rfid_pcb_bottom_z > wall && rfid_pcb_width < case_width - 2 * wall);
assert(rfid_header_inset >= rfid_header_base / 2 &&
       (rfid_header_pin_count - 1) * rfid_header_pitch + rfid_header_base < rfid_pcb_height);
assert(rfid_seat_y + rfid_pcb_thickness + rfid_header_base + rfid_header_pin_exposed +
       rfid_jumper_allowance < body_depth - guide_depth);
for (p = rfid_mount_points) {
    assert(min(p[0], rfid_pcb_width - p[0], p[1], rfid_pcb_height - p[1]) >= rfid_pcb_hole_d / 2);
    assert(abs(p[0] - rfid_pcb_width / 2) + rfid_standoff_d / 2 < case_width / 2 - wall);
    assert(rfid_pcb_top_z - p[1] - rfid_standoff_d / 2 > wall &&
           rfid_pcb_top_z - p[1] + rfid_standoff_d / 2 <
               min(esp32_pcb_bottom_z, esp32_mount_center_z - (esp32_mount_pitch_z + esp32_standoff_span_z) / 2));
}
assert(port_center_y - max(power_diameter, lan_depth) / 2 > wall);
assert(port_center_y + max(power_diameter, lan_depth) / 2 < body_depth - boss_length);
assert(power_left_offset - power_diameter / 2 > wall && lan_x + lan_width < case_width - wall);
assert(power_left_offset + power_diameter / 2 < lan_x);
assert(boss_diameter / 2 > screw_edge_offset - wall && screw_edge_offset > boss_diameter / 2);
assert(screw_d < screw_clearance_d && screw_clearance_d < nut_slot_af);
assert(nut_slot_af > nut_af && nut_slot_depth >= nut_height && nut_rear_web > 0);
assert(nut_rear_web + nut_slot_depth + screw_edge_offset + boss_diameter / 2 - wall <= boss_length);
assert(nut_tip_x < nut_rib_x && nut_rib_x + nut_rib_run < boss_diameter / 2);
assert(nut_retention >= 0 && nut_retention < nut_slot_af - screw_clearance_d);
assert(screw_length > cover_thickness + nut_rear_web + nut_slot_depth);
assert(screw_length < cover_thickness + boss_length);
assert(guide_clearance > eps && guide_tip_chamfer > 0 && guide_tip_chamfer < min(guide_depth, guide_thickness));
assert(guide_end_offset > screw_edge_offset + boss_diameter / 2 + guide_clearance && guide_end_offset * 2 < min(case_width, case_height));
assert(upper_bracket_z - lower_bracket_z > bridge_base_height);
assert(slot_x - bridge_outer_x > screw_edge_offset + screw_head_d / 2);
assert(bridge_gap > pole_diameter + 2 * band_thickness);
assert(support_center_gap > 0 && support_center_gap < pole_diameter);
assert(support_join_overlap > mouth_radius && support_join_overlap < bridge_span);
assert(channel_height > band_width && channel_depth > 2 * band_thickness && mouth_radius > eps);
assert(bridge_half_span > mouth_radius && bracket_wall > mouth_radius && bridge_base_height / 2 > roof_half_height);
assert(support_band_gap > 0 && support_ramp_run > 0 && support_z1 < bridge_base_height / 2 - support_ramp_run);
assert(support_extra_depth > pole_diameter/2 - sqrt(pow(pole_diameter/2,2) - pow(support_center_gap/2,2)));
for (z = bracket_heights)
    assert(z - bridge_base_height / 2 > 0 && z + bridge_base_height / 2 < case_height);

module lcd_cutout() {
    translate([lcd_x, -eps, lcd_z]) cube([lcd_width, wall + 2 * eps, lcd_height]);
}

module bottom_port_cutouts() {
    translate([power_left_offset, port_center_y, -eps])
        cylinder(d = power_diameter, h = wall + 2 * eps);
    translate([lan_x, port_center_y - lan_depth / 2, -eps])
        cube([lan_width, lan_depth, wall + 2 * eps]);
}

module at_screw_centers() {
    for (sx = [1, -1], sz = [1, -1])
        translate([sx == 1 ? screw_edge_offset : case_width - screw_edge_offset, 0,
                   sz == 1 ? screw_edge_offset : case_height - screw_edge_offset])
            scale([sx, 1, sz]) children();
}

module y_bore(y, diameter, length, facets = $fn) {
    translate([0, y, 0]) rotate([90, 0, 0]) cylinder(d = diameter, h = length, $fn = facets);
}

module lcd_standoffs() {
    tip_y = wall + lcd_standoff_height;
    for (dx = [-lcd_mount_pitch_x / 2, lcd_mount_pitch_x / 2],
         dz = [-lcd_mount_pitch_z / 2, lcd_mount_pitch_z / 2])
        translate([lcd_x + lcd_width / 2 + dx, 0,
                   lcd_z + lcd_height / 2 + lcd_mount_offset_z + dz])
            difference() {
                y_bore(tip_y, lcd_standoff_d, lcd_standoff_height + eps);
                y_bore(tip_y + eps, lcd_pilot_d, lcd_pilot_depth + eps);
            }
}

module at_esp32_mount_centers() {
    for (side = [-1, 1], row = [-1, 1])
        translate([(case_width + side * esp32_mount_pitch_x) / 2, 0,
                   esp32_mount_center_z + row * esp32_mount_pitch_z / 2])
            scale([side, 1, 1]) children();
}

module esp32_standoffs() {
    at_esp32_mount_centers()
        difference() {
            translate([-esp32_standoff_width / 2, wall - eps, -esp32_standoff_span_z / 2])
                cube([esp32_standoff_width, esp32_standoff_height + eps, esp32_standoff_span_z]);
            hull()
                for (x = [-esp32_slot_travel, esp32_slot_travel])
                    translate([x, 0, 0])
                        y_bore(esp32_seat_y + eps, esp32_slot_width,
                               esp32_nut_seat_thickness + esp32_nut_channel_height + eps);
            translate([esp32_channel_start_x, esp32_channel_top_y - esp32_nut_channel_height,
                       -esp32_nut_channel_width / 2])
                cube([esp32_standoff_width / 2 - esp32_channel_start_x + eps,
                      esp32_nut_channel_height, esp32_nut_channel_width]);
        }
}

module esp32_header_preview(pitch, count, base_height, pin_height = 0, base_color = [0.08, 0.08, 0.08]) {
    pin_size = 0.64;
    row_start = -pitch * count / 2;
    color(base_color) difference() {
        translate([-pitch / 2, -eps, row_start])
            cube([pitch, base_height + eps, pitch * count]);
        if (pin_height == 0)
            for (i = [0 : count - 1])
                translate([-0.55, base_height / 2, row_start + (i + 0.5) * pitch - 0.55])
                    cube([1.1, base_height / 2 + eps, 1.1]);
    }
    if (pin_height > 0)
        color("gold")
            for (i = [0 : count - 1])
                translate([-pin_size / 2, base_height - eps, row_start + (i + 0.5) * pitch - pin_size / 2])
                    cube([pin_size, pin_height + eps, pin_size]);
}

module esp32_dc_jack_preview() {
    jack_size = [9, 11, 14];
    bore_depth = 8;
    color([0.08, 0.08, 0.08]) difference() {
        translate([-jack_size[0] / 2, -eps, 0])
            cube([jack_size[0], jack_size[1] + eps, jack_size[2]]);
        translate([0, jack_size[1] / 2, -eps])
            cylinder(d = 6, h = bore_depth + eps);
    }
    color(fastener_color)
        translate([0, jack_size[1] / 2, 1.5])
            cylinder(d = 2.1, h = bore_depth - 1.5 + eps);
}

module esp32_pcb_preview() {
    // Connector sizes and spacing are visual estimates from the reference photo.
    pitch = 2.54;
    row_count = 22;
    main_row_z = esp32_pcb_height * 0.63;
    gpio_top_z = esp32_pcb_height * 0.895;
    face_y = esp32_seat_y + esp32_pcb_preview_thickness;
    gpio_colors = [[0.95, 0.75, 0.05], [0.78, 0.08, 0.06], [0.08, 0.08, 0.08]];
    color([0.04, 0.04, 0.045]) difference() {
        translate([(case_width - esp32_pcb_width) / 2, esp32_seat_y, esp32_pcb_bottom_z])
            cube([esp32_pcb_width, esp32_pcb_preview_thickness, esp32_pcb_height]);
        at_esp32_mount_centers()
            y_bore(esp32_seat_y + esp32_pcb_preview_thickness + eps, esp32_pcb_hole_d,
                   esp32_pcb_preview_thickness + 2 * eps);
    }
    translate([case_width / 2, face_y, esp32_pcb_bottom_z]) {
        for (side = [-1, 1]) {
            gpio_count = side > 0 ? 16 : 19; // Positive X is left in the rear view.
            for (offset = [0.163, 0.213])
                translate([side * esp32_pcb_width * offset, 0, main_row_z])
                    esp32_header_preview(pitch, row_count, 8.5);
            translate([side * esp32_pcb_width * 0.252, 0, main_row_z])
                esp32_header_preview(pitch, row_count, 2.5, 6, gpio_colors[0]);
            for (row = [0 : len(gpio_colors) - 1])
                translate([side * (esp32_pcb_width * 0.363 + row * pitch), 0,
                           gpio_top_z - (gpio_count - 1) * pitch / 2])
                    esp32_header_preview(pitch, gpio_count, 2.5, 6, gpio_colors[row]);
        }
        translate([-esp32_pcb_width * 0.355, 0, -1.5]) esp32_dc_jack_preview();
        for (z_ratio = [0.125, 0.28], row = [0, 1])
            translate([esp32_pcb_width * 0.377 + row * pitch, 0, esp32_pcb_height * z_ratio])
                esp32_header_preview(pitch, 4, 2.5, 6, gpio_colors[row + 1]);
        color("white")
            translate([0, eps, esp32_pcb_height * 0.21])
                rotate([90, 0, 180])
                    linear_extrude(height = eps)
                        text("ESP32 S3 + Expansion Board", size = esp32_pcb_width / 32,
                             halign = "center", valign = "center");
    }
}

module rfid_board_frame() {
    // Turn the reference board 180° in the rear view: the header lands at low X.
    translate([(case_width - rfid_pcb_width) / 2, rfid_seat_y, rfid_pcb_top_z])
        rotate([180, 0, 0]) children();
}

module at_rfid_mount_centers() {
    for (p = rfid_mount_points)
        translate([p[0], 0, p[1]]) children();
}

module rfid_standoffs() {
    rfid_board_frame() at_rfid_mount_centers()
        difference() {
            y_bore(rfid_standoff_height + eps, rfid_standoff_d, rfid_standoff_height + eps);
            y_bore(rfid_pilot_depth, rfid_pilot_d, rfid_pilot_depth + eps);
        }
}

module rfid_pcb_preview() {
    pin_row_z = (rfid_pcb_height - (rfid_header_pin_count - 1) * rfid_header_pitch) / 2;
    rfid_board_frame() {
        color([0.06, 0.27, 0.71]) difference() {
            translate([0, -rfid_pcb_thickness, 0])
                cube([rfid_pcb_width, rfid_pcb_thickness, rfid_pcb_height]);
            // Offset the facets so the nominally tangent hole has no vertex on the PCB edge.
            at_rfid_mount_centers()
                rotate([0, 180 / $fn, 0])
                    y_bore(eps, rfid_pcb_hole_d, rfid_pcb_thickness + 2 * eps);
        }
        color([0.08, 0.08, 0.08])
            translate([rfid_header_inset - rfid_header_base / 2, -rfid_pcb_thickness - rfid_header_base,
                       pin_row_z - rfid_header_base / 2])
                cube([rfid_header_base, rfid_header_base + eps,
                      (rfid_header_pin_count - 1) * rfid_header_pitch + rfid_header_base]);
        color("gold")
            for (i = [0 : rfid_header_pin_count - 1])
                translate([rfid_header_inset - rfid_header_pin_size / 2,
                           -rfid_pcb_thickness - rfid_header_base - rfid_header_pin_exposed,
                           pin_row_z + i * rfid_header_pitch - rfid_header_pin_size / 2])
                    cube([rfid_header_pin_size, rfid_header_pin_exposed + eps, rfid_header_pin_size]);
        color("white")
            translate([rfid_pcb_width / 2, -rfid_pcb_thickness - eps, rfid_pcb_height / 2])
                rotate([90, 0, 0]) rotate([0, 0, 180])
                    linear_extrude(height = eps)
                        text("MRFC-522 RFID", size = rfid_pcb_width / 17,
                             halign = "center", valign = "center");
    }
}

module screw_bosses() {
    r = boss_diameter / 2;
    start = body_depth - boss_length;
    wall_inner_x = wall - screw_edge_offset;
    ramp_end = start + r - wall_inner_x;
    embed = wall_inner_x - boss_corner_embed;
    assert(boss_corner_embed > eps && boss_corner_embed <= wall);
    at_screw_centers()
        intersection() {
            // Fill the corner behind the boss without widening its nut-entry side.
            hull() {
                y_bore(body_depth, boss_diameter, boss_length);
                translate([embed, start, embed])
                    cube([boss_corner_embed, boss_length, boss_corner_embed]);
            }
            translate([0, 0, min(embed, -r) - eps])
                linear_extrude(height = r - min(embed, -r) + 2 * eps)
                    polygon([[min(embed,-r)-eps, start], [wall_inner_x, start],
                             [r+eps, ramp_end+eps], [r+eps, body_depth+eps],
                             [min(embed,-r)-eps, body_depth+eps]]);
        }
}

module nut_trap() {
    r = boss_diameter / 2;
    h = nut_slot_af / 2;
    y_bore(nut_slot_end, 2 * nut_tip_x, nut_slot_depth, 6);
    // Load from the cavity (+local X); the asymmetric tapered rib retains the nut after seating.
    translate([0, nut_slot_end, 0]) rotate([90, 0, 0]) linear_extrude(height = nut_slot_depth)
        polygon([[0,-h], [r+eps,-h], [r+eps,h], [nut_rib_x+nut_rib_run,h],
                 [nut_rib_x,h-nut_retention], [nut_rib_x-nut_rib_run,h], [0,h]]);
}

module main_body() {
    difference() {
        union() {
            difference() {
                cube([case_width, body_depth, case_height]);
                translate([wall, wall, wall])
                    cube([case_width - 2 * wall, body_depth - wall + eps, case_height - 2 * wall]);
            }
            screw_bosses();
            lcd_standoffs();
            esp32_standoffs();
            rfid_standoffs();
        }
        lcd_cutout();
        bottom_port_cutouts();
        at_screw_centers() {
            y_bore(body_depth + eps, screw_clearance_d, screw_length - cover_thickness + 2 * eps);
            nut_trap();
        }
    }
}

// Extrude a local (Y,Z) profile across X.
module yz_prism(x0, width, profile) {
    translate([x0, 0, 0]) rotate([90, 0, 90])
        linear_extrude(height = width) polygon(profile);
}

module guide_rail(length) {
    yz_prism(0, length, [[eps,0], [eps,guide_thickness],
                         [-guide_depth+guide_tip_chamfer,guide_thickness],
                         [-guide_depth,guide_thickness-guide_tip_chamfer],
                         [-guide_depth,guide_tip_chamfer], [-guide_depth+guide_tip_chamfer,0]]);
}

module cover_guides() {
    offset = wall + guide_clearance;
    for (z = [offset, case_height - offset])
        translate([guide_end_offset, body_depth, z]) mirror_z(z > case_height / 2)
            guide_rail(case_width - 2 * guide_end_offset);
    for (x = [offset, case_width - offset])
        translate([x, body_depth, guide_end_offset]) rotate([0,-90,0]) mirror_z(x < case_width / 2)
            guide_rail(case_height - 2 * guide_end_offset);
}

module mirror_z(flip) {
    scale([1, 1, flip ? -1 : 1]) children();
}

module channel_end(x, flare) {
    translate([x - eps / 2, -eps, -channel_height / 2 - flare])
        cube([eps, channel_depth + flare + eps, channel_height + 2 * flare]);
}

module clamp_channel() {
    translate([-bridge_half_span - eps, -eps, -channel_height / 2])
        cube([bridge_span + 2 * eps, channel_depth + eps, channel_height]);
    for (direction = [-1, 1]) scale([direction, 1, 1])
        for (angle = [0:15:75]) hull()
            for (a = [angle, angle + 15])
                channel_end(bridge_half_span - mouth_radius + mouth_radius * sin(a),
                            mouth_radius * (1 - cos(a)));
}

module hose_clamp_bracket() {
    base = bridge_base_height / 2;
    difference() {
        yz_prism(-bridge_half_span, bridge_span,
                 [[-eps,-base], [0,-base], [roof_y,-roof_half_height],
                  [roof_y,roof_half_height], [0,base], [-eps,base]]);
        clamp_channel();
    }
}

module pole_side_supports() {
    base = bridge_base_height / 2;
    start_x = support_center_gap / 2;
    width = bridge_gap / 2 + support_join_overlap - start_x;
    // These lands grow from the inner bracket edges, above and below the tunnel mouths.
    difference() {
        for (side = [-1, 1], direction = [-1, 1]) scale([side, 1, direction])
            yz_prism(start_x, width,
                     [[-eps,support_z0], [0,support_z0], [support_top_y,support_z1],
                      [support_top_y,base-support_ramp_run], [0,base], [-eps,base]]);
        translate([0, pole_y, -base-eps]) cylinder(d = pole_diameter, h = 2 * (base+eps));
    }
}

module rear_cover() {
    difference() {
        union() {
            translate([0, body_depth, 0]) cube([case_width, cover_thickness, case_height]);
            cover_guides();
            for (z = bracket_heights) translate([slot_x, case_depth, z]) {
                for (side = [-1, 1])
                    translate([side*(bridge_gap/2+bridge_half_span), 0, 0]) hose_clamp_bracket();
                pole_side_supports();
            }
        }
        at_screw_centers() y_bore(case_depth + eps, screw_clearance_d, cover_thickness + 2 * eps);
    }
}

module band_inside_outline() {
    hull() {
        translate([0, pole_y]) circle(d = pole_diameter);
        for (x = [-1, 1], y = [channel_depth / 2 + band_guide_radius, roof_y])
            translate([x * (bridge_outer_x + band_side_gap), y]) circle(r = band_guide_radius);
    }
}

module pole_and_clamps() {
    color(pole_color) translate([slot_x, case_depth+pole_y, -pole_end_margin])
        cylinder(d = pole_diameter, h = case_height+2*pole_end_margin);
    for (z = bracket_heights) color(clamp_color) {
        translate([slot_x, case_depth, z-band_width/2])
            linear_extrude(height = band_width) difference() {
                offset(delta = band_thickness) band_inside_outline();
                band_inside_outline();
            }
        translate([slot_x-worm_housing.x/2, case_depth+pole_y+pole_diameter/2+band_thickness/2,
                   z-worm_housing.z/2]) cube(worm_housing);
    }
}

module screws_preview(extra_gap = 0) {
    color(fastener_color) at_screw_centers() {
        y_bore(case_depth + extra_gap + eps, screw_d, screw_length + eps);
        y_bore(case_depth + extra_gap + screw_head_height, screw_head_d, screw_head_height);
    }
}

module nuts_preview(exploded = false) {
    color(nut_color) at_screw_centers()
        translate([exploded ? exploded_nut_shift : 0,
                   exploded ? exploded_nut_forward : 0, 0])
            y_bore(nut_slot_end, 2*nut_af/sqrt(3), nut_height, 6);
}

module assembly_preview(exploded = false) {
    color(body_color) main_body();
    translate([0, exploded ? exploded_gap : 0, 0]) {
        color(cover_color) rear_cover();
        if ($preview && show_hardware) {
            pole_and_clamps();
            screws_preview(exploded ? exploded_screw_gap : 0);
        }
    }
    if ($preview && show_hardware) nuts_preview(exploded);
    if ($preview && show_esp32_pcb) esp32_pcb_preview();
    if ($preview && show_rfid_pcb) rfid_pcb_preview();
}

if (output == "body") {
    main_body();
    if ($preview && show_esp32_pcb) esp32_pcb_preview();
    if ($preview && show_rfid_pcb) rfid_pcb_preview();
}
else if (output == "cover") rear_cover();
else assembly_preview(exploded = output == "exploded");
