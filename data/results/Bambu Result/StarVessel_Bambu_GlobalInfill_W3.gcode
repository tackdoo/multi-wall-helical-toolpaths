; HEADER_BLOCK_START
; BambuStudio 02.02.02.56
; model printing time: 2h 6m 3s; total estimated time: 2h 12m 38s
; total layer number: 500
; total filament length [mm] : 9593.80
; total filament volume [cm^3] : 23075.79
; total filament weight [g] : 29.08
; filament_density: 1.26,1.04,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26
; filament_diameter: 1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75
; max_z_height: 100.00
; filament: 1
; HEADER_BLOCK_END

; CONFIG_BLOCK_START
; accel_to_decel_enable = 0
; accel_to_decel_factor = 50%
; activate_air_filtration = 0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; additional_cooling_fan_speed = 70,0,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70
; apply_scarf_seam_on_circles = 1
; apply_top_surface_compensation = 0
; auxiliary_fan = 1
; bed_custom_model = 
; bed_custom_texture = 
; bed_exclude_area = 0x0,18x0,18x28,0x28
; bed_temperature_formula = by_first_filament
; before_layer_change_gcode = 
; best_object_pos = 0.5,0.5
; bottom_color_penetration_layers = 3
; bottom_shell_layers = 3
; bottom_shell_thickness = 0
; bottom_surface_pattern = monotonic
; bridge_angle = 0
; bridge_flow = 1
; bridge_no_support = 0
; bridge_speed = 40
; brim_object_gap = 0.1
; brim_type = outer_and_inner
; brim_width = 5
; chamber_temperatures = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; change_filament_gcode = M620 S[next_extruder]A\nM204 S9000\nG1 Z{max_layer_z + 3.0} F1200\n\nG1 X70 F21000\nG1 Y245\nG1 Y265 F3000\nM400\nM106 P1 S0\nM106 P2 S0\n{if old_filament_temp > 142 && next_extruder < 255}\nM104 S[old_filament_temp]\n{endif}\n{if long_retractions_when_cut[previous_extruder]}\nM620.11 S1 I[previous_extruder] E-{retraction_distances_when_cut[previous_extruder]} F{old_filament_e_feedrate}\n{else}\nM620.11 S0\n{endif}\nM400\nG1 X90 F3000\nG1 Y255 F4000\nG1 X100 F5000\nG1 X120 F15000\nG1 X20 Y50 F21000\nG1 Y-3\n{if toolchange_count == 2}\n; get travel path for change filament\nM620.1 X[travel_point_1_x] Y[travel_point_1_y] F21000 P0\nM620.1 X[travel_point_2_x] Y[travel_point_2_y] F21000 P1\nM620.1 X[travel_point_3_x] Y[travel_point_3_y] F21000 P2\n{endif}\nM620.1 E F[old_filament_e_feedrate] T{nozzle_temperature_range_high[previous_extruder]}\nT[next_extruder]\nM620.1 E F[new_filament_e_feedrate] T{nozzle_temperature_range_high[next_extruder]}\n\n{if next_extruder < 255}\n{if long_retractions_when_cut[previous_extruder]}\nM620.11 S1 I[previous_extruder] E{retraction_distances_when_cut[previous_extruder]} F{old_filament_e_feedrate}\nM628 S1\nG92 E0\nG1 E{retraction_distances_when_cut[previous_extruder]} F[old_filament_e_feedrate]\nM400\nM629 S1\n{else}\nM620.11 S0\n{endif}\nG92 E0\n{if flush_length_1 > 1}\nM83\n; FLUSH_START\n; always use highest temperature to flush\nM400\n{if filament_type[next_extruder] == "PETG"}\nM109 S260\n{elsif filament_type[next_extruder] == "PVA"}\nM109 S210\n{else}\nM109 S[nozzle_temperature_range_high]\n{endif}\n{if flush_length_1 > 23.7}\nG1 E23.7 F{old_filament_e_feedrate} ; do not need pulsatile flushing for start part\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{old_filament_e_feedrate}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{new_filament_e_feedrate}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{new_filament_e_feedrate}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{new_filament_e_feedrate}\n{else}\nG1 E{flush_length_1} F{old_filament_e_feedrate}\n{endif}\n; FLUSH_END\nG1 E-[old_retract_length_toolchange] F2400\nG1 E[old_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_2 > 1}\n\nG91\nG1 X3 F12000; move aside to extrude\nG90\nM83\n\n; FLUSH_START\nG1 E{flush_length_2 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_2 * 0.02} F50\n; FLUSH_END\nG1 E-[new_retract_length_toolchange] F2400\nG1 E[new_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_3 > 1}\n\nG91\nG1 X3 F12000; move aside to extrude\nG90\nM83\n\n; FLUSH_START\nG1 E{flush_length_3 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_3 * 0.02} F50\n; FLUSH_END\nG1 E-[new_retract_length_toolchange] F2400\nG1 E[new_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_4 > 1}\n\nG91\nG1 X3 F12000; move aside to extrude\nG90\nM83\n\n; FLUSH_START\nG1 E{flush_length_4 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_4 * 0.02} F50\n; FLUSH_END\n{endif}\n; FLUSH_START\nM400\nM109 S[new_filament_temp]\nG1 E2 F{new_filament_e_feedrate} ;Compensate for filament spillage during waiting temperature\n; FLUSH_END\nM400\nG92 E0\nG1 E-[new_retract_length_toolchange] F2400\nM106 P1 S255\nM400 S3\n\nG1 X70 F5000\nG1 X90 F3000\nG1 Y255 F4000\nG1 X105 F5000\nG1 Y265 F5000\nG1 X70 F10000\nG1 X100 F5000\nG1 X70 F10000\nG1 X100 F5000\n\nG1 X70 F10000\nG1 X80 F15000\nG1 X60\nG1 X80\nG1 X60\nG1 X80 ; shake to put down garbage\nG1 X100 F5000\nG1 X165 F15000; wipe and shake\nG1 Y256 ; move Y to aside, prevent collision\nM400\nG1 Z{max_layer_z + 3.0} F3000\n{if layer_z <= (initial_layer_print_height + 0.001)}\nM204 S[initial_layer_acceleration]\n{else}\nM204 S[default_acceleration]\n{endif}\n{else}\nG1 X[x_after_toolchange] Y[y_after_toolchange] Z[z_after_toolchange] F12000\n{endif}\nM621 S[next_extruder]A\n
; circle_compensation_manual_offset = 0
; circle_compensation_speed = 200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200
; close_fan_the_first_x_layers = 1,3,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
; complete_print_exhaust_fan_speed = 70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70
; cool_plate_temp = 35,0,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35
; cool_plate_temp_initial_layer = 35,0,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35
; counter_coef_1 = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; counter_coef_2 = 0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008
; counter_coef_3 = -0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041,-0.041
; counter_limit_max = 0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033,0.033
; counter_limit_min = -0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035,-0.035
; curr_bed_type = Textured PEI Plate
; default_acceleration = 0
; default_filament_colour = ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; default_filament_profile = "Bambu PLA Basic @BBL X1C"
; default_jerk = 0
; default_nozzle_volume_type = Standard
; default_print_profile = 0.20mm Standard @BBL X1C
; deretraction_speed = 30
; detect_floating_vertical_shell = 1
; detect_narrow_internal_solid_infill = 0
; detect_overhang_wall = 1
; detect_thin_wall = 0
; diameter_limit = 50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50,50
; different_settings_to_system = bridge_speed;brim_type;default_acceleration;detect_narrow_internal_solid_infill;enable_arc_fitting;enable_overhang_speed;gap_infill_speed;infill_wall_overlap;initial_layer_acceleration;initial_layer_infill_speed;initial_layer_speed;initial_layer_travel_acceleration;inner_wall_speed;internal_solid_infill_speed;minimum_sparse_infill_area;outer_wall_acceleration;outer_wall_speed;skeleton_infill_density;skin_infill_density;small_perimeter_speed;smooth_speed_discontinuity_area;sparse_infill_acceleration;sparse_infill_density;sparse_infill_speed;support_interface_speed;support_speed;top_shell_layers;top_surface_acceleration;top_surface_speed;travel_acceleration;wall_loops;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; draft_shield = disabled
; during_print_exhaust_fan_speed = 70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70
; elefant_foot_compensation = 0.15
; enable_arc_fitting = 0
; enable_circle_compensation = 0
; enable_height_slowdown = 0
; enable_long_retraction_when_cut = 2
; enable_overhang_bridge_fan = 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
; enable_overhang_speed = 0
; enable_pre_heating = 0
; enable_pressure_advance = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; enable_prime_tower = 0
; enable_support = 0
; enable_wrapping_detection = 0
; enforce_support_layers = 0
; eng_plate_temp = 0,90,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; eng_plate_temp_initial_layer = 0,90,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; ensure_vertical_shell_thickness = enabled
; exclude_object = 1
; extruder_ams_count = 1#0|4#0;1#0|4#0
; extruder_clearance_dist_to_rod = 33
; extruder_clearance_height_to_lid = 90
; extruder_clearance_height_to_rod = 34
; extruder_clearance_max_radius = 68
; extruder_colour = #018001
; extruder_offset = 0x2
; extruder_printable_area = 
; extruder_type = Direct Drive
; extruder_variant_list = "Direct Drive Standard"
; fan_cooling_layer_time = 100,30,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100
; fan_max_speed = 100,60,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100
; fan_min_speed = 100,10,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100
; filament_adaptive_volumetric_speed = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; filament_adhesiveness_category = 100,200,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100
; filament_change_length = 5,10,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5
; filament_colour = #010101;#DD4646;#57CA5B;#DD4646;#FFFFFF;#CBC076;#E47AEB;#8AA9E8;#9E779E;#ADF0CD;#7FBDB7;#E68384;#A990E7;#A4D784;#AB8E8E;#78D59B;#F29EC4;#D5F1EB;#9DCFE1;#78F9C6;#BCB3C8;#708BDA;#E9D8DB;#B96EBB;#7E978E;#8F6B76;#75AB74;#84F089;#8075ED;#DD6A94;#75819C;#6CD8E6
; filament_colour_type = 1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1;1
; filament_cost = 24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99,24.99
; filament_density = 1.26,1.04,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.26
; filament_diameter = 1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75,1.75
; filament_end_gcode = "; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n"
; filament_extruder_variant = "Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard";"Direct Drive Standard"
; filament_flow_ratio = 0.98,0.95,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98,0.98
; filament_flush_temp = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; filament_flush_volumetric_speed = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; filament_ids = GFA00;GFB00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00;GFA00
; filament_is_support = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; filament_long_retractions_when_cut = 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
; filament_map = 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
; filament_map_mode = Auto For Flush
; filament_max_volumetric_speed = 21,16,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21
; filament_minimal_purge_on_wipe_tower = 15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15
; filament_multi_colour = #010101;#DD4646;#57CA5B;#DD4646;#FFFFFF;#CBC076;#E47AEB;#8AA9E8;#9E779E;#ADF0CD;#7FBDB7;#E68384;#A990E7;#A4D784;#AB8E8E;#78D59B;#F29EC4;#D5F1EB;#9DCFE1;#78F9C6;#BCB3C8;#708BDA;#E9D8DB;#B96EBB;#7E978E;#8F6B76;#75AB74;#84F089;#8075ED;#DD6A94;#75819C;#6CD8E6
; filament_notes = 
; filament_pre_cooling_temperature = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; filament_prime_volume = 30,45,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30
; filament_printable = 3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3
; filament_ramming_travel_time = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; filament_ramming_volumetric_speed = -1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1
; filament_retraction_distances_when_cut = 18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18
; filament_scarf_gap = 0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%,0%
; filament_scarf_height = 10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%
; filament_scarf_length = 10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10
; filament_scarf_seam_type = none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none,none
; filament_self_index = 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32
; filament_settings_id = "Bambu PLA Basic @BBL X1C";"Bambu ABS @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C"
; filament_shrink = 100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%,100%
; filament_soluble = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; filament_start_gcode = "; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; Filament gcode\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}"
; filament_type = PLA;ABS;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA;PLA
; filament_velocity_adaptation_factor = 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
; filament_vendor = "Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab";"Bambu Lab"
; filename_format = {input_filename_base}_{filament_type[0]}_{print_time}.gcode
; filter_out_gap_fill = 0
; first_layer_print_sequence = 0
; flush_into_infill = 0
; flush_into_objects = 0
; flush_into_support = 1
; flush_multiplier = 1
; flush_volumes_matrix = 0,467,517,467,621,555,535,525,438,592,513,518,511,559,462,545,554,598,557,609,516,484,576,470,445,406,472,583,481,499,426,572,152,0,379,123,514,362,333,401,250,484,393,258,357,412,280,427,340,490,446,510,379,347,441,264,301,185,324,459,324,222,271,471,157,263,0,263,416,267,305,246,205,301,199,254,254,232,183,192,327,358,284,280,271,221,355,238,151,199,123,222,253,258,182,270,152,123,379,0,514,362,333,401,250,484,393,258,357,412,280,427,340,490,446,510,379,347,441,264,301,185,324,459,324,222,271,471,142,225,185,225,0,152,181,164,126,130,136,170,159,149,123,161,151,123,135,187,123,180,123,155,123,128,135,170,194,187,127,185,166,183,173,183,331,0,218,226,167,257,182,142,218,138,133,178,162,287,221,273,156,242,246,193,156,148,142,200,255,181,184,236,169,200,256,200,393,280,0,181,135,353,218,164,128,309,158,285,201,358,276,370,212,183,314,123,186,153,217,346,158,139,168,295,168,274,207,274,380,287,178,0,154,296,140,227,123,278,171,213,263,322,203,286,200,123,315,165,143,176,172,289,123,228,123,193,129,188,266,188,412,309,235,251,0,371,256,228,213,326,162,306,277,379,312,387,251,176,340,127,151,123,199,358,155,182,123,330,173,271,131,271,250,170,227,158,170,0,123,216,185,127,158,123,203,167,123,123,139,176,162,201,123,173,123,123,207,238,140,141,157,261,147,261,355,238,203,124,150,247,0,209,155,219,148,150,251,288,183,244,179,142,290,178,123,159,123,229,173,225,123,180,166,123,233,123,395,227,186,249,144,355,241,0,196,277,127,284,202,365,308,379,233,237,313,148,176,129,186,327,233,123,186,332,166,242,232,242,387,293,151,141,125,329,188,193,0,301,152,257,244,342,244,335,206,123,317,123,150,152,185,325,123,185,123,252,170,239,123,239,322,123,241,207,180,214,149,191,218,0,152,127,196,264,182,215,157,224,245,213,138,169,123,135,249,225,173,196,127,178,202,178,376,247,212,225,123,330,212,168,191,269,0,258,240,343,281,349,217,180,297,126,123,123,129,308,187,143,124,300,166,270,123,270,354,209,245,170,187,222,123,230,202,173,173,0,253,287,189,200,181,187,288,219,131,188,123,170,221,254,156,167,176,153,241,153,330,160,127,200,123,286,195,123,161,210,123,223,0,295,216,308,134,210,238,123,168,123,189,262,201,123,167,241,150,244,164,244,181,161,194,147,138,123,123,189,158,140,130,134,171,0,123,159,123,165,123,168,123,144,123,150,187,207,123,157,168,272,174,272,305,195,195,123,151,195,123,217,141,167,157,133,191,234,0,184,123,124,231,174,123,166,140,173,156,227,123,123,183,286,137,286,321,219,274,179,221,167,134,271,222,166,212,123,257,244,144,0,190,194,250,250,167,226,155,128,233,280,183,126,131,213,187,213,301,171,152,138,123,240,124,159,126,184,123,159,150,255,163,254,0,153,221,125,123,123,135,220,162,169,123,177,158,265,270,265,441,361,262,186,156,366,237,298,195,353,219,296,334,388,283,357,280,0,381,172,166,180,216,362,123,251,125,273,140,203,189,203,206,139,166,167,123,138,143,148,154,149,123,168,130,150,143,197,123,183,0,139,123,123,137,175,191,165,128,193,149,187,283,187,421,316,193,245,123,382,264,215,192,340,165,320,258,388,316,399,257,164,348,0,159,123,212,374,150,150,135,335,123,224,197,224,390,284,258,223,123,318,200,235,214,278,148,245,294,334,272,331,239,152,330,151,0,123,129,301,173,201,123,283,123,169,299,169,440,329,287,306,157,403,300,257,274,351,199,341,310,412,356,422,296,245,367,196,204,0,238,386,230,224,161,375,146,234,147,234,394,258,271,230,150,299,192,227,227,240,140,214,296,339,273,308,245,183,331,183,123,144,0,264,208,209,133,276,178,281,123,281,325,166,266,205,206,189,143,233,231,123,184,123,231,258,162,163,178,222,252,239,152,201,123,0,254,263,183,175,161,270,315,270,461,384,257,226,163,401,278,309,202,386,242,338,339,415,319,400,301,132,399,180,207,181,257,401,0,256,141,316,160,123,295,123,436,297,211,291,143,404,295,167,237,341,167,342,238,409,351,428,280,230,358,130,189,138,224,386,218,0,189,376,128,229,262,229,424,336,277,241,139,362,243,279,229,335,202,296,324,376,297,371,269,169,365,183,157,123,204,354,163,243,0,311,172,276,182,276,359,245,239,126,199,238,123,265,178,218,204,141,251,290,152,196,171,139,295,220,161,214,171,214,178,271,156,0
; flush_volumes_vector = 140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140,140
; full_fan_speed_layer = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; fuzzy_skin = none
; fuzzy_skin_point_distance = 0.8
; fuzzy_skin_thickness = 0.3
; gap_infill_speed = 40
; gcode_add_line_number = 0
; gcode_flavor = marlin
; grab_length = 0
; has_scarf_joint_seam = 0
; head_wrap_detect_zone = 
; hole_coef_1 = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; hole_coef_2 = -0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008,-0.008
; hole_coef_3 = 0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415,0.23415
; hole_limit_max = 0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22
; hole_limit_min = 0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088,0.088
; host_type = octoprint
; hot_plate_temp = 55,90,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55
; hot_plate_temp_initial_layer = 55,90,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55
; hotend_cooling_rate = 2
; hotend_heating_rate = 2
; impact_strength_z = 13.8,7.4,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8,13.8
; independent_support_layer_height = 1
; infill_combination = 0
; infill_direction = 45
; infill_jerk = 9
; infill_lock_depth = 1
; infill_rotate_step = 0
; infill_shift_step = 0.4
; infill_wall_overlap = 0%
; initial_layer_acceleration = 0
; initial_layer_flow_ratio = 1
; initial_layer_infill_speed = 40
; initial_layer_jerk = 9
; initial_layer_line_width = 0.5
; initial_layer_print_height = 0.2
; initial_layer_speed = 40
; initial_layer_travel_acceleration = 0
; inner_wall_acceleration = 0
; inner_wall_jerk = 9
; inner_wall_line_width = 0.45
; inner_wall_speed = 40
; interface_shells = 0
; interlocking_beam = 0
; interlocking_beam_layer_count = 2
; interlocking_beam_width = 0.8
; interlocking_boundary_avoidance = 2
; interlocking_depth = 2
; interlocking_orientation = 22.5
; internal_bridge_support_thickness = 0.8
; internal_solid_infill_line_width = 0.42
; internal_solid_infill_pattern = zig-zag
; internal_solid_infill_speed = 40
; ironing_direction = 45
; ironing_flow = 10%
; ironing_inset = 0.21
; ironing_pattern = zig-zag
; ironing_spacing = 0.15
; ironing_speed = 30
; ironing_type = no ironing
; is_infill_first = 0
; layer_change_gcode = ; layer num/total_layer_count: {layer_num+1}/[total_layer_count]\n; update layer progress\nM73 L{layer_num+1}\nM991 S0 P{layer_num} ;notify layer change
; layer_height = 0.2
; line_width = 0.42
; locked_skeleton_infill_pattern = zigzag
; locked_skin_infill_pattern = crosszag
; long_retractions_when_cut = 0
; long_retractions_when_ec = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; machine_end_gcode = ;===== date: 20230428 =====================\nM400 ; wait for buffer to clear\nG92 E0 ; zero the extruder\nG1 E-0.8 F2400 ; retract\nG1 Z{max_layer_z + 0.5} F900 ; lower z a little\nG1 X65 Y245 F12000 ; move to safe pos \nG1 Y265 F3000\n\nG1 X65 Y245 F12000\nG1 Y265 F3000\nM140 S0 ; turn off bed\nM106 S0 ; turn off fan\nM106 P2 S0 ; turn off remote part cooling fan\nM106 P3 S0 ; turn off chamber cooling fan\n\nG1 X100 F12000 ; wipe\n; pull back filament to AMS\nM620 S255\nG1 X20 Y50 F12000\nG1 Y-3\nT255\nG1 X65 F12000\nG1 Y265\nG1 X100 F12000 ; wipe\nM621 S255\nM104 S0 ; turn off hotend\n\nM622.1 S1 ; for prev firmware, default turned on\nM1002 judge_flag timelapse_record_flag\nM622 J1\n    M400 ; wait all motion done\n    M991 S0 P-1 ;end smooth timelapse at safe pos\n    M400 S3 ;wait for last picture to be taken\nM623; end of "timelapse_record_flag"\n\nM400 ; wait all motion done\nM17 S\nM17 Z0.4 ; lower z motor current to reduce impact if there is something in the bottom\n{if (max_layer_z + 100.0) < 250}\n    G1 Z{max_layer_z + 100.0} F600\n    G1 Z{max_layer_z +98.0}\n{else}\n    G1 Z250 F600\n    G1 Z248\n{endif}\nM400 P100\nM17 R ; restore z current\n\nM220 S100  ; Reset feedrate magnitude\nM201.2 K1.0 ; Reset acc magnitude\nM73.2   R1.0 ;Reset left time magnitude\nM1002 set_gcode_claim_speed_level : 0\n\nM17 X0.8 Y0.8 Z0.5 ; lower motor current to 45% power\n
; machine_load_filament_time = 29
; machine_max_acceleration_e = 5000,5000
; machine_max_acceleration_extruding = 20000,20000
; machine_max_acceleration_retracting = 5000,5000
; machine_max_acceleration_travel = 9000,9000
; machine_max_acceleration_x = 20000,20000
; machine_max_acceleration_y = 20000,20000
; machine_max_acceleration_z = 500,200
; machine_max_jerk_e = 2.5,2.5
; machine_max_jerk_x = 9,9
; machine_max_jerk_y = 9,9
; machine_max_jerk_z = 3,3
; machine_max_speed_e = 30,30
; machine_max_speed_x = 500,200
; machine_max_speed_y = 500,200
; machine_max_speed_z = 20,20
; machine_min_extruding_rate = 0,0
; machine_min_travel_rate = 0,0
; machine_pause_gcode = M400 U1
; machine_prepare_compensation_time = 260
; machine_start_gcode = ;===== machine: P1S ========================\n;===== date: 20231107 =====================\n;===== turn on the HB fan & MC board fan =================\nM104 S75 ;set extruder temp to turn on the HB fan and prevent filament oozing from nozzle\nM710 A1 S255 ;turn on MC fan by default(P1S)\n;===== reset machine status =================\nM290 X40 Y40 Z2.6666666\nG91\nM17 Z0.4 ; lower the z-motor current\nG380 S2 Z30 F300 ; G380 is same as G38; lower the hotbed , to prevent the nozzle is below the hotbed\nG380 S2 Z-25 F300 ;\nG1 Z5 F300;\nG90\nM17 X1.2 Y1.2 Z0.75 ; reset motor current to default\nM960 S5 P1 ; turn on logo lamp\nG90\nM220 S100 ;Reset Feedrate\nM221 S100 ;Reset Flowrate\nM73.2   R1.0 ;Reset left time magnitude\nM1002 set_gcode_claim_speed_level : 5\nM221 X0 Y0 Z0 ; turn off soft endstop to prevent protential logic problem\nG29.1 Z{+0.0} ; clear z-trim value first\nM204 S10000 ; init ACC set to 10m/s^2\n\n;===== heatbed preheat ====================\nM1002 gcode_claim_action : 2\nM140 S[bed_temperature_initial_layer_single] ;set bed temp\nM190 S[bed_temperature_initial_layer_single] ;wait for bed temp\n\n\n\n;=============turn on fans to prevent PLA jamming=================\n{if filament_type[initial_extruder]=="PLA"}\n    {if (bed_temperature[initial_extruder] >45)||(bed_temperature_initial_layer[initial_extruder] >45)}\n    M106 P3 S180\n    {endif};Prevent PLA from jamming\n{endif}\nM106 P2 S100 ; turn on big fan ,to cool down toolhead\n\n;===== prepare print temperature and material ==========\nM104 S[nozzle_temperature_initial_layer] ;set extruder temp\nG91\nG0 Z10 F1200\nG90\nG28 X\nM975 S1 ; turn on\nG1 X60 F12000\nG1 Y245\nG1 Y265 F3000\nM620 M\nM620 S[initial_extruder]A   ; switch material if AMS exist\n    M109 S[nozzle_temperature_initial_layer]\n    G1 X120 F12000\n\n    G1 X20 Y50 F12000\n    G1 Y-3\n    T[initial_extruder]\n    G1 X54 F12000\n    G1 Y265\n    M400\nM621 S[initial_extruder]A\nM620.1 E F{filament_max_volumetric_speed[initial_extruder]/2.4053*60} T{nozzle_temperature_range_high[initial_extruder]}\n\n\nM412 S1 ; ===turn on filament runout detection===\n\nM109 S250 ;set nozzle to common flush temp\nM106 P1 S0\nG92 E0\nG1 E50 F200\nM400\nM104 S[nozzle_temperature_initial_layer]\nG92 E0\nG1 E50 F200\nM400\nM106 P1 S255\nG92 E0\nG1 E5 F300\nM109 S{nozzle_temperature_initial_layer[initial_extruder]-20} ; drop nozzle temp, make filament shink a bit\nG92 E0\nG1 E-0.5 F300\n\nG1 X70 F9000\nG1 X76 F15000\nG1 X65 F15000\nG1 X76 F15000\nG1 X65 F15000; shake to put down garbage\nG1 X80 F6000\nG1 X95 F15000\nG1 X80 F15000\nG1 X165 F15000; wipe and shake\nM400\nM106 P1 S0\n;===== prepare print temperature and material end =====\n\n\n;===== wipe nozzle ===============================\nM1002 gcode_claim_action : 14\nM975 S1\nM106 S255\nG1 X65 Y230 F24000\nG1 Y264 F6000\nM109 S{nozzle_temperature_initial_layer[initial_extruder]-20}\nG1 X100 F24000 ; first wipe mouth\n\nG0 X135 Y253 F20000  ; move to exposed steel surface edge\nG28 Z P0 T300; home z with low precision,permit 300deg temperature\nG29.2 S0 ; turn off ABL\nG0 Z5 F20000\n\nG1 X60 Y265\nG92 E0\nG1 E-0.5 F300 ; retrack more\nG1 X100 F5000; second wipe mouth\nG1 X70 F15000\nG1 X100 F5000\nG1 X70 F15000\nG1 X100 F5000\nG1 X70 F15000\nG1 X100 F5000\nG1 X70 F15000\nG1 X90 F5000\nG0 X128 Y261 Z-1.5 F20000  ; move to exposed steel surface and stop the nozzle\nM104 S140 ; set temp down to heatbed acceptable\nM106 S255 ; turn on fan (G28 has turn off fan)\n\nM221 S; push soft endstop status\nM221 Z0 ;turn off Z axis endstop\nG0 Z0.5 F20000\nG0 X125 Y259.5 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y262.5\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y260.0\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y262.0\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y260.5\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y261.5\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y261.0\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 X128\nG2 I0.5 J0 F300\nG2 I0.5 J0 F300\nG2 I0.5 J0 F300\nG2 I0.5 J0 F300\n\nM109 S140 ; wait nozzle temp down to heatbed acceptable\nG2 I0.5 J0 F3000\nG2 I0.5 J0 F3000\nG2 I0.5 J0 F3000\nG2 I0.5 J0 F3000\n\nM221 R; pop softend status\nG1 Z10 F1200\nM400\nG1 Z10\nG1 F20000\nG1 X230 Y15\nG29.2 S1 ; turn on ABL\n;G28 ; home again after hard wipe mouth\nM106 S0 ; turn off fan , too noisy\n;===== wipe nozzle end ================================\n\n\n;===== bed leveling ==================================\nM1002 judge_flag g29_before_print_flag\nM622 J1\n\n    M1002 gcode_claim_action : 1\n    G29 A X{first_layer_print_min[0]} Y{first_layer_print_min[1]} I{first_layer_print_size[0]} J{first_layer_print_size[1]}\n    M400\n    M500 ; save cali data\n\nM623\n;===== bed leveling end ================================\n\n;===== home after wipe mouth============================\nM1002 judge_flag g29_before_print_flag\nM622 J0\n\n    M1002 gcode_claim_action : 13\n    G28\n\nM623\n;===== home after wipe mouth end =======================\n\nM975 S1 ; turn on vibration supression\n\n\n;=============turn on fans to prevent PLA jamming=================\n{if filament_type[initial_extruder]=="PLA"}\n    {if (bed_temperature[initial_extruder] >45)||(bed_temperature_initial_layer[initial_extruder] >45)}\n    M106 P3 S180\n    {endif};Prevent PLA from jamming\n{endif}\nM106 P2 S100 ; turn on big fan ,to cool down toolhead\n\n\nM104 S{nozzle_temperature_initial_layer[initial_extruder]} ; set extrude temp earlier, to reduce wait time\n\n;===== mech mode fast check============================\nG1 X128 Y128 Z10 F20000\nM400 P200\nM970.3 Q1 A7 B30 C80  H15 K0\nM974 Q1 S2 P0\n\nG1 X128 Y128 Z10 F20000\nM400 P200\nM970.3 Q0 A7 B30 C90 Q0 H15 K0\nM974 Q0 S2 P0\n\nM975 S1\nG1 F20000\nG1 X230 Y15\nG28 X ; re-home XY\n;===== fmech mode fast check============================\n\n\n;===== nozzle load line ===============================\nM975 S1\nG90\nM83\nT1000\nG1 X18.0 Y1.0 Z0.8 F24000;Move to start position\nM109 S{nozzle_temperature_initial_layer[initial_extruder]}\nG1 Z0.2\nG0 E2 F300\nG0 X240 E15 F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\nG0 Y11 E0.700 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\nG0 X239.5\nG0 E0.2\nG0 Y1.5 E0.700\nG0 X18 E15 F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\nM400\n\n;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==\n;curr_bed_type={curr_bed_type}\n{if curr_bed_type=="Textured PEI Plate"}\nG29.1 Z{-0.04} ; for Textured PEI Plate\n{endif}\n;========turn off light and wait extrude temperature =============\nM1002 gcode_claim_action : 0\nM106 S0 ; turn off fan\nM106 P2 S0 ; turn off big fan\nM106 P3 S0 ; turn off chamber fan\n\nM975 S1 ; turn on mech mode supression\n
; machine_switch_extruder_time = 0
; machine_unload_filament_time = 28
; master_extruder_id = 1
; max_bridge_length = 0
; max_layer_height = 0.28
; max_travel_detour_distance = 0
; min_bead_width = 85%
; min_feature_size = 25%
; min_layer_height = 0.08
; minimum_sparse_infill_area = 0
; mmu_segmented_region_interlocking_depth = 0
; mmu_segmented_region_max_width = 0
; nozzle_diameter = 0.4
; nozzle_flush_dataset = 0
; nozzle_height = 4.2
; nozzle_temperature = 220,270,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220
; nozzle_temperature_initial_layer = 220,260,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220,220
; nozzle_temperature_range_high = 240,280,240,240,240,240,240,240,240,240,240,240,240,240,240,240,240,240,240,240,240,240,240,240,240,240,240,240,240,240,240,240
; nozzle_temperature_range_low = 190,240,190,190,190,190,190,190,190,190,190,190,190,190,190,190,190,190,190,190,190,190,190,190,190,190,190,190,190,190,190,190
; nozzle_type = stainless_steel
; nozzle_volume = 107
; nozzle_volume_type = Standard
; only_one_wall_first_layer = 0
; ooze_prevention = 0
; other_layers_print_sequence = 0
; other_layers_print_sequence_nums = 0
; outer_wall_acceleration = 0
; outer_wall_jerk = 9
; outer_wall_line_width = 0.42
; outer_wall_speed = 40
; overhang_1_4_speed = 0
; overhang_2_4_speed = 50
; overhang_3_4_speed = 30
; overhang_4_4_speed = 10
; overhang_fan_speed = 100,80,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100,100
; overhang_fan_threshold = 50%,25%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%,50%
; overhang_threshold_participating_cooling = 95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%,95%
; overhang_totally_speed = 10
; override_filament_scarf_seam_setting = 0
; physical_extruder_map = 0
; post_process = 
; pre_start_fan_time = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; precise_outer_wall = 0
; precise_z_height = 0
; pressure_advance = 0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02
; prime_tower_brim_width = 3
; prime_tower_enable_framework = 0
; prime_tower_extra_rib_length = 0
; prime_tower_fillet_wall = 1
; prime_tower_flat_ironing = 0
; prime_tower_infill_gap = 150%
; prime_tower_lift_height = -1
; prime_tower_lift_speed = 90
; prime_tower_max_speed = 90
; prime_tower_rib_wall = 1
; prime_tower_rib_width = 8
; prime_tower_skip_points = 1
; prime_tower_width = 35
; print_compatible_printers = "Bambu Lab X1 Carbon 0.4 nozzle";"Bambu Lab X1 0.4 nozzle";"Bambu Lab P1S 0.4 nozzle";"Bambu Lab X1E 0.4 nozzle"
; print_extruder_id = 1
; print_extruder_variant = "Direct Drive Standard"
; print_flow_ratio = 1
; print_sequence = by layer
; print_settings_id = 0.20mm Strength @BBL X1C
; printable_area = 0x0,256x0,256x256,0x256
; printable_height = 250
; printer_extruder_id = 1
; printer_extruder_variant = "Direct Drive Standard"
; printer_model = Bambu Lab P1S
; printer_notes = 
; printer_settings_id = Bambu Lab P1S 0.4 nozzle
; printer_structure = corexy
; printer_technology = FFF
; printer_variant = 0.4
; printhost_authorization_type = key
; printhost_ssl_ignore_revoke = 0
; printing_by_object_gcode = 
; process_notes = 
; raft_contact_distance = 0.1
; raft_expansion = 1.5
; raft_first_layer_density = 90%
; raft_first_layer_expansion = -1
; raft_layers = 0
; reduce_crossing_wall = 0
; reduce_fan_stop_start_freq = 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
; reduce_infill_retraction = 1
; required_nozzle_HRC = 3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3
; resolution = 0.012
; retract_before_wipe = 0%
; retract_length_toolchange = 2
; retract_lift_above = 0
; retract_lift_below = 249
; retract_restart_extra = 0
; retract_restart_extra_toolchange = 0
; retract_when_changing_layer = 1
; retraction_distances_when_cut = 18
; retraction_distances_when_ec = 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; retraction_length = 0.8
; retraction_minimum_travel = 1
; retraction_speed = 30
; role_base_wipe_speed = 1
; scan_first_layer = 0
; scarf_angle_threshold = 155
; seam_gap = 15%
; seam_placement_away_from_overhangs = 0
; seam_position = aligned
; seam_slope_conditional = 1
; seam_slope_entire_loop = 0
; seam_slope_gap = 0
; seam_slope_inner_walls = 1
; seam_slope_min_length = 10
; seam_slope_start_height = 10%
; seam_slope_steps = 10
; seam_slope_type = none
; silent_mode = 0
; single_extruder_multi_material = 1
; skeleton_infill_density = 0%
; skeleton_infill_line_width = 0.45
; skin_infill_density = 0%
; skin_infill_depth = 2
; skin_infill_line_width = 0.45
; skirt_distance = 2
; skirt_height = 1
; skirt_loops = 0
; slice_closing_radius = 0.049
; slicing_mode = regular
; slow_down_for_layer_cooling = 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
; slow_down_layer_time = 4,12,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4
; slow_down_min_speed = 20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20
; slowdown_end_acc = 100000
; slowdown_end_height = 400
; slowdown_end_speed = 1000
; slowdown_start_acc = 100000
; slowdown_start_height = 0
; slowdown_start_speed = 1000
; small_perimeter_speed = 40
; small_perimeter_threshold = 0
; smooth_coefficient = 150
; smooth_speed_discontinuity_area = 0
; solid_infill_filament = 1
; sparse_infill_acceleration = 0
; sparse_infill_anchor = 400%
; sparse_infill_anchor_max = 20
; sparse_infill_density = 0%
; sparse_infill_filament = 1
; sparse_infill_line_width = 0.45
; sparse_infill_pattern = grid
; sparse_infill_speed = 40
; spiral_mode = 0
; spiral_mode_max_xy_smoothing = 200%
; spiral_mode_smooth = 0
; standby_temperature_delta = -5
; start_end_points = 30x-3,54x245
; supertack_plate_temp = 45,0,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45
; supertack_plate_temp_initial_layer = 45,0,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45
; support_air_filtration = 0
; support_angle = 0
; support_base_pattern = default
; support_base_pattern_spacing = 2.5
; support_bottom_interface_spacing = 0.5
; support_bottom_z_distance = 0.2
; support_chamber_temp_control = 0
; support_critical_regions_only = 0
; support_expansion = 0
; support_filament = 0
; support_interface_bottom_layers = 2
; support_interface_filament = 0
; support_interface_loop_pattern = 0
; support_interface_not_for_body = 1
; support_interface_pattern = auto
; support_interface_spacing = 0.5
; support_interface_speed = 40
; support_interface_top_layers = 2
; support_line_width = 0.42
; support_object_first_layer_gap = 0.2
; support_object_xy_distance = 0.35
; support_on_build_plate_only = 0
; support_remove_small_overhang = 1
; support_speed = 40
; support_style = default
; support_threshold_angle = 30
; support_top_z_distance = 0.2
; support_type = tree(auto)
; symmetric_infill_y_axis = 0
; temperature_vitrification = 45,100,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45
; template_custom_gcode = 
; textured_plate_temp = 55,90,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55
; textured_plate_temp_initial_layer = 55,90,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55,55
; thick_bridges = 0
; thumbnail_size = 50x50
; time_lapse_gcode = ;========Date 20250206========\n; SKIPPABLE_START\n; SKIPTYPE: timelapse\nM622.1 S1 ; for prev firmware, default turned on\nM1002 judge_flag timelapse_record_flag\nM622 J1\n{if timelapse_type == 0} ; timelapse without wipe tower\nM971 S11 C10 O0\nM1004 S5 P1  ; external shutter\n{elsif timelapse_type == 1} ; timelapse with wipe tower\nG92 E0\nG1 X65 Y245 F20000 ; move to safe pos\nG17\nG2 Z{layer_z} I0.86 J0.86 P1 F20000\nG1 Y265 F3000\nM400\nM1004 S5 P1  ; external shutter\nM400 P300\nM971 S11 C11 O0\nG92 E0\nG1 X100 F5000\nG1 Y255 F20000\n{endif}\nM623\n; SKIPPABLE_END
; timelapse_type = 0
; top_area_threshold = 200%
; top_color_penetration_layers = 5
; top_one_wall_type = all top
; top_shell_layers = 0
; top_shell_thickness = 1
; top_solid_infill_flow_ratio = 1
; top_surface_acceleration = 0
; top_surface_jerk = 9
; top_surface_line_width = 0.42
; top_surface_pattern = monotonicline
; top_surface_speed = 40
; travel_acceleration = 0
; travel_jerk = 9
; travel_speed = 500
; travel_speed_z = 0
; tree_support_branch_angle = 45
; tree_support_branch_diameter = 2
; tree_support_branch_diameter_angle = 5
; tree_support_branch_distance = 5
; tree_support_wall_count = -1
; upward_compatible_machine = "Bambu Lab P1P 0.4 nozzle";"Bambu Lab X1 0.4 nozzle";"Bambu Lab X1 Carbon 0.4 nozzle";"Bambu Lab X1E 0.4 nozzle";"Bambu Lab A1 0.4 nozzle";"Bambu Lab H2D 0.4 nozzle";"Bambu Lab H2D Pro 0.4 nozzle";"Bambu Lab H2S 0.4 nozzle"
; use_firmware_retraction = 0
; use_relative_e_distances = 1
; vertical_shell_speed = 80%
; volumetric_speed_coefficients = "0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0"
; wall_distribution_count = 1
; wall_filament = 1
; wall_generator = classic
; wall_loops = 3
; wall_sequence = inner wall/outer wall
; wall_transition_angle = 10
; wall_transition_filter_deviation = 25%
; wall_transition_length = 100%
; wipe = 1
; wipe_distance = 2
; wipe_speed = 80%
; wipe_tower_no_sparse_layers = 0
; wipe_tower_rotation_angle = 0
; wipe_tower_x = 165
; wipe_tower_y = 216.972
; wrapping_detection_gcode = 
; wrapping_detection_layers = 20
; wrapping_exclude_area = 
; xy_contour_compensation = 0
; xy_hole_compensation = 0
; z_direction_outwall_speed_continuous = 0
; z_hop = 0.4
; z_hop_types = Auto Lift
; CONFIG_BLOCK_END

; EXECUTABLE_BLOCK_START
M73 P0 R132
M201 X20000 Y20000 Z500 E5000
M203 X500 Y500 Z20 E30
M204 P20000 R5000 T20000
M205 X9.00 Y9.00 Z3.00 E2.50
M106 S0
M106 P2 S0
; FEATURE: Custom
;===== machine: P1S ========================
;===== date: 20231107 =====================
;===== turn on the HB fan & MC board fan =================
M104 S75 ;set extruder temp to turn on the HB fan and prevent filament oozing from nozzle
M710 A1 S255 ;turn on MC fan by default(P1S)
;===== reset machine status =================
M290 X40 Y40 Z2.6666666
G91
M17 Z0.4 ; lower the z-motor current
G380 S2 Z30 F300 ; G380 is same as G38; lower the hotbed , to prevent the nozzle is below the hotbed
G380 S2 Z-25 F300 ;
G1 Z5 F300;
G90
M17 X1.2 Y1.2 Z0.75 ; reset motor current to default
M960 S5 P1 ; turn on logo lamp
G90
M220 S100 ;Reset Feedrate
M221 S100 ;Reset Flowrate
M73.2   R1.0 ;Reset left time magnitude
M1002 set_gcode_claim_speed_level : 5
M221 X0 Y0 Z0 ; turn off soft endstop to prevent protential logic problem
G29.1 Z0 ; clear z-trim value first
M204 S10000 ; init ACC set to 10m/s^2

;===== heatbed preheat ====================
M1002 gcode_claim_action : 2
M140 S55 ;set bed temp
M190 S55 ;wait for bed temp



;=============turn on fans to prevent PLA jamming=================

    
    M106 P3 S180
    ;Prevent PLA from jamming

M106 P2 S100 ; turn on big fan ,to cool down toolhead

;===== prepare print temperature and material ==========
M104 S220 ;set extruder temp
G91
G0 Z10 F1200
G90
G28 X
M975 S1 ; turn on
G1 X60 F12000
G1 Y245
G1 Y265 F3000
M620 M
M620 S0A   ; switch material if AMS exist
    M109 S220
    G1 X120 F12000

    G1 X20 Y50 F12000
    G1 Y-3
    T0
    G1 X54 F12000
    G1 Y265
    M400
M621 S0A
M620.1 E F523.843 T240


M412 S1 ; ===turn on filament runout detection===

M109 S250 ;set nozzle to common flush temp
M106 P1 S0
G92 E0
G1 E50 F200
M400
M104 S220
G92 E0
M73 P3 R127
G1 E50 F200
M400
M106 P1 S255
G92 E0
G1 E5 F300
M109 S200 ; drop nozzle temp, make filament shink a bit
G92 E0
G1 E-0.5 F300

M73 P4 R127
G1 X70 F9000
G1 X76 F15000
G1 X65 F15000
G1 X76 F15000
G1 X65 F15000; shake to put down garbage
G1 X80 F6000
G1 X95 F15000
G1 X80 F15000
G1 X165 F15000; wipe and shake
M400
M106 P1 S0
;===== prepare print temperature and material end =====


;===== wipe nozzle ===============================
M1002 gcode_claim_action : 14
M975 S1
M106 S255
G1 X65 Y230 F24000
G1 Y264 F6000
M109 S200
G1 X100 F24000 ; first wipe mouth

G0 X135 Y253 F20000  ; move to exposed steel surface edge
G28 Z P0 T300; home z with low precision,permit 300deg temperature
G29.2 S0 ; turn off ABL
G0 Z5 F20000

G1 X60 Y265
G92 E0
G1 E-0.5 F300 ; retrack more
G1 X100 F5000; second wipe mouth
G1 X70 F15000
G1 X100 F5000
G1 X70 F15000
G1 X100 F5000
G1 X70 F15000
G1 X100 F5000
G1 X70 F15000
G1 X90 F5000
G0 X128 Y261 Z-1.5 F20000  ; move to exposed steel surface and stop the nozzle
M104 S140 ; set temp down to heatbed acceptable
M106 S255 ; turn on fan (G28 has turn off fan)

M221 S; push soft endstop status
M221 Z0 ;turn off Z axis endstop
G0 Z0.5 F20000
G0 X125 Y259.5 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y262.5
G0 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y260.0
G0 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y262.0
G0 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y260.5
G0 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y261.5
G0 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y261.0
G0 Z-1.01
G0 X131 F211
G0 X124
G0 X128
G2 I0.5 J0 F300
G2 I0.5 J0 F300
G2 I0.5 J0 F300
G2 I0.5 J0 F300

M109 S140 ; wait nozzle temp down to heatbed acceptable
G2 I0.5 J0 F3000
G2 I0.5 J0 F3000
G2 I0.5 J0 F3000
G2 I0.5 J0 F3000

M221 R; pop softend status
G1 Z10 F1200
M400
G1 Z10
G1 F20000
G1 X230 Y15
G29.2 S1 ; turn on ABL
;G28 ; home again after hard wipe mouth
M106 S0 ; turn off fan , too noisy
;===== wipe nozzle end ================================


;===== bed leveling ==================================
M1002 judge_flag g29_before_print_flag
M622 J1

    M1002 gcode_claim_action : 1
    G29 A X94.8087 Y76.207 I66.3915 J63.5979
    M400
    M500 ; save cali data

M623
;===== bed leveling end ================================

;===== home after wipe mouth============================
M1002 judge_flag g29_before_print_flag
M622 J0

    M1002 gcode_claim_action : 13
    G28

M623
;===== home after wipe mouth end =======================

M975 S1 ; turn on vibration supression


;=============turn on fans to prevent PLA jamming=================

    
    M106 P3 S180
    ;Prevent PLA from jamming

M106 P2 S100 ; turn on big fan ,to cool down toolhead


M104 S220 ; set extrude temp earlier, to reduce wait time

;===== mech mode fast check============================
G1 X128 Y128 Z10 F20000
M400 P200
M970.3 Q1 A7 B30 C80  H15 K0
M974 Q1 S2 P0

G1 X128 Y128 Z10 F20000
M400 P200
M970.3 Q0 A7 B30 C90 Q0 H15 K0
M974 Q0 S2 P0

M975 S1
G1 F20000
M73 P4 R126
G1 X230 Y15
G28 X ; re-home XY
;===== fmech mode fast check============================


;===== nozzle load line ===============================
M975 S1
G90
M83
T1000
G1 X18.0 Y1.0 Z0.8 F24000;Move to start position
M109 S220
G1 Z0.2
G0 E2 F300
G0 X240 E15 F1206.65
G0 Y11 E0.700 F301.664
G0 X239.5
G0 E0.2
G0 Y1.5 E0.700
G0 X18 E15 F1206.65
M400

;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==
;curr_bed_type=Textured PEI Plate

G29.1 Z-0.04 ; for Textured PEI Plate

;========turn off light and wait extrude temperature =============
M1002 gcode_claim_action : 0
M106 S0 ; turn off fan
M106 P2 S0 ; turn off big fan
M106 P3 S0 ; turn off chamber fan

M975 S1 ; turn on mech mode supression
; MACHINE_START_GCODE_END
; filament start gcode
M106 P3 S150

M142 P1 R35 S40
;VT0
G90
G21
M83 ; use relative distances for extrusion
M981 S1 P20000 ;open spaghetti detector
; CHANGE_LAYER
; Z_HEIGHT: 0.2
; LAYER_HEIGHT: 0.2
G1 E-.8 F2400
; layer num/total_layer_count: 1/500
; update layer progress
M73 L1
M991 S0 P0 ;notify layer change
M106 S0
M106 P2 S0
G1 Z.4 F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X106.795 Y76.227
G1 Z.2
G1 E.8 F2400
; FEATURE: Brim
; LINE_WIDTH: 0.5
G1 F2400
G1 X107.211 Y75.739 E.0239
G1 X107.695 Y75.317 E.0239
G1 X108.235 Y74.971 E.0239
G1 X108.821 Y74.708 E.0239
G1 X109.443 Y74.534 E.02405
G1 X109.764 Y74.481 E.01214
G1 X110.523 Y74.436 E.02829
G1 X111.16 Y74.499 E.02386
G1 X111.781 Y74.656 E.02387
G1 X112.442 Y74.937 E.02673
G1 X127.894 Y83.061 E.65021
G1 X128.106 Y83.061 E.00792
G1 X143.559 Y74.937 E.65024
G1 X144.155 Y74.678 E.02422
G1 X144.771 Y74.512 E.02373
G1 X145.779 Y74.438 E.03765
G1 X146.415 Y74.499 E.02381
G1 X147.038 Y74.653 E.0239
G1 X147.631 Y74.898 E.0239
G1 X148.182 Y75.227 E.0239
G1 X148.678 Y75.634 E.0239
G1 X149.109 Y76.11 E.0239
G1 X149.466 Y76.647 E.02401
G1 X149.664 Y77.039 E.01636
G1 X149.893 Y77.644 E.0241
G1 X150.03 Y78.271 E.0239
G1 X150.074 Y78.91 E.02387
G1 X150.01 Y79.625 E.02672
G1 X147.059 Y96.831 E.65021
G1 X147.125 Y97.033 E.00792
G1 X159.626 Y109.219 E.65024
G1 X160.057 Y109.706 E.02422
G1 X160.405 Y110.241 E.02377
G1 X160.759 Y111.085 E.0341
G1 X160.926 Y111.801 E.02737
G1 X160.971 Y112.44 E.02386
G1 X160.922 Y113.08 E.0239
G1 X160.778 Y113.706 E.0239
G1 X160.545 Y114.303 E.0239
G1 X160.225 Y114.86 E.0239
G1 X159.825 Y115.366 E.02405
G1 X159.595 Y115.598 E.01214
G1 X159.008 Y116.08 E.02829
G1 X158.456 Y116.404 E.02386
G1 X157.861 Y116.642 E.02387
G1 X157.161 Y116.803 E.02674
G1 X139.886 Y119.313 E.65021
G1 X139.713 Y119.438 E.00792
G1 X131.987 Y135.094 E.65024
G1 X131.657 Y135.654 E.02422
G1 X131.256 Y136.15 E.02377
G1 X130.562 Y136.748 E.03412
G1 X129.933 Y137.127 E.02737
G1 X129.339 Y137.368 E.02386
G1 X128.715 Y137.519 E.0239
G1 X128.076 Y137.576 E.0239
G1 X127.435 Y137.538 E.0239
G1 X126.807 Y137.406 E.02391
G1 X126.202 Y137.182 E.02405
G1 X125.911 Y137.035 E.01213
G1 X125.271 Y136.626 E.02829
G1 X124.792 Y136.2 E.02386
G1 X124.382 Y135.709 E.02387
G1 X124.012 Y135.093 E.02674
G1 X116.287 Y119.438 E.65021
G1 X116.114 Y119.313 E.00792
G1 X98.838 Y116.803 E.65024
G1 X98.203 Y116.662 E.02422
G1 X97.607 Y116.434 E.02377
G1 X96.824 Y115.959 E.03411
G1 X96.269 Y115.478 E.02737
G1 X95.857 Y114.987 E.02386
G1 X95.52 Y114.441 E.0239
G1 X95.269 Y113.85 E.0239
G1 X95.107 Y113.229 E.0239
G1 X95.038 Y112.591 E.0239
G1 X95.064 Y111.946 E.02406
G1 X95.114 Y111.624 E.01214
G1 X95.305 Y110.889 E.02829
G1 X95.562 Y110.302 E.02386
G1 X95.903 Y109.759 E.02387
G1 X96.374 Y109.218 E.02673
G1 X108.875 Y97.033 E.65021
G1 X108.941 Y96.831 E.00792
G1 X105.99 Y79.624 E.65024
G1 X105.927 Y78.977 E.02422
G1 X105.961 Y78.339 E.02377
G1 X106.17 Y77.448 E.03412
G1 X106.456 Y76.771 E.02737
G1 X106.764 Y76.278 E.02163
G1 X107.152 Y76.522 F20000
G1 F2400
G1 X107.172 Y76.49 E.00139
G1 X107.531 Y76.069 E.02062
G1 X107.962 Y75.69 E.02137
G1 X108.463 Y75.37 E.02213
G1 X108.987 Y75.136 E.02138
M73 P5 R126
G1 X109.534 Y74.983 E.02117
G1 X109.808 Y74.937 E.01034
G1 X110.524 Y74.896 E.02673
G1 X111.071 Y74.95 E.02046
G1 X111.625 Y75.088 E.02126
G1 X112.251 Y75.353 E.02531
G1 X127.666 Y83.458 E.64868
G1 X127.91 Y83.518 E.00937
G1 X128.09 Y83.518 E.00668
G1 X128.334 Y83.458 E.00937
G1 X143.752 Y75.352 E.6488
G1 X144.297 Y75.114 E.02214
G1 X144.86 Y74.964 E.02171
G1 X145.762 Y74.898 E.03368
G1 X146.328 Y74.95 E.02116
G1 X146.885 Y75.086 E.02137
G1 X147.416 Y75.304 E.02137
G1 X147.926 Y75.609 E.02213
M73 P5 R125
G1 X148.369 Y75.974 E.02138
G1 X148.74 Y76.384 E.02062
G1 X149.074 Y76.884 E.0224
G1 X149.247 Y77.23 E.0144
G1 X149.456 Y77.784 E.02207
G1 X149.577 Y78.345 E.02138
G1 X149.614 Y78.916 E.0213
G1 X149.556 Y79.571 E.0245
G1 X146.611 Y96.737 E.64869
G1 X146.63 Y96.988 E.00936
G1 X146.685 Y97.158 E.00668
G1 X146.818 Y97.372 E.00936
G1 X159.292 Y109.531 E.6488
G1 X159.686 Y109.976 E.02214
G1 X159.993 Y110.445 E.0209
G1 X160.326 Y111.238 E.03201
G1 X160.47 Y111.859 E.02375
G1 X160.512 Y112.449 E.02203
G1 X160.466 Y113.021 E.02137
G1 X160.343 Y113.561 E.02062
G1 X160.126 Y114.114 E.02212
G1 X159.839 Y114.611 E.02138
G1 X159.487 Y115.057 E.02116
G1 X159.282 Y115.264 E.01087
G1 X158.737 Y115.71 E.02621
G1 X158.245 Y115.996 E.02121
G1 X157.734 Y116.201 E.02051
G1 X157.072 Y116.354 E.02531
G1 X139.836 Y118.859 E.64869
G1 X139.603 Y118.953 E.00937
G1 X139.458 Y119.059 E.00668
G1 X139.296 Y119.251 E.00937
G1 X131.582 Y134.881 E.64918
G1 X131.286 Y135.384 E.02176
G1 X130.934 Y135.821 E.0209
G1 X130.302 Y136.369 E.03116
G1 X129.737 Y136.712 E.02461
G1 X129.189 Y136.934 E.02203
G1 X128.63 Y137.067 E.02138
G1 X128.059 Y137.117 E.02137
G1 X127.486 Y137.082 E.02137
G1 X126.925 Y136.962 E.02138
G1 X126.392 Y136.765 E.02117
G1 X126.144 Y136.641 E.01033
G1 X125.557 Y136.267 E.02593
G1 X125.129 Y135.888 E.02127
G1 X124.762 Y135.451 E.02125
G1 X124.412 Y134.869 E.02532
G1 X116.704 Y119.251 E.64869
G1 X116.542 Y119.059 E.00937
G1 X116.397 Y118.953 E.00668
G1 X116.164 Y118.859 E.00937
G1 X98.925 Y116.354 E.64881
G1 X98.345 Y116.226 E.02213
G1 X97.799 Y116.015 E.02181
G1 X97.104 Y115.594 E.03025
G1 X96.604 Y115.163 E.0246
G1 X96.235 Y114.727 E.02128
G1 X95.933 Y114.239 E.02137
G1 X95.7 Y113.692 E.02213
G1 X95.556 Y113.137 E.02137
G1 X95.497 Y112.586 E.02063
G1 X95.519 Y111.998 E.02192
G1 X95.561 Y111.723 E.01035
G1 X95.742 Y111.029 E.02673
G1 X95.972 Y110.508 E.02121
G1 X96.278 Y110.025 E.02129
G1 X96.711 Y109.529 E.02452
G1 X109.182 Y97.372 E.64869
G1 X109.315 Y97.158 E.00936
G1 X109.37 Y96.988 E.00668
G1 X109.388 Y96.737 E.00936
G1 X106.444 Y79.568 E.64881
G1 X106.387 Y78.977 E.02213
G1 X106.414 Y78.416 E.0209
G1 X106.604 Y77.601 E.03116
G1 X106.869 Y76.973 E.0254
G1 X107.12 Y76.573 E.01761
G1 X107.508 Y76.817 F20000
G1 F2400
G1 X107.548 Y76.754 E.00281
G1 X107.865 Y76.384 E.01814
G1 X108.246 Y76.051 E.01886
G1 X108.671 Y75.779 E.01879
G1 X109.133 Y75.572 E.01886
G1 X109.626 Y75.432 E.01909
G1 X109.852 Y75.394 E.00851
G1 X110.526 Y75.355 E.02515
G1 X111.002 Y75.404 E.01784
G1 X111.469 Y75.52 E.01791
G1 X112.06 Y75.769 E.02388
G1 X127.441 Y83.856 E.64726
G1 X127.796 Y83.96 E.01375
G1 X127.915 Y83.974 E.00448
G1 X128.209 Y83.959 E.01096
G1 X128.559 Y83.856 E.01358
G1 X143.946 Y75.766 E.64748
G1 X144.439 Y75.551 E.02003
G1 X144.95 Y75.416 E.01969
G1 X145.747 Y75.357 E.02977
G1 X146.242 Y75.401 E.01852
G1 X146.733 Y75.52 E.01884
G1 X147.202 Y75.71 E.01882
G1 X147.67 Y75.99 E.02032
G1 X148.045 Y76.299 E.01809
G1 X148.372 Y76.659 E.01812
G1 X148.682 Y77.122 E.02077
G1 X148.83 Y77.42 E.0124
G1 X149.019 Y77.924 E.02003
G1 X149.124 Y78.419 E.01885
G1 X149.155 Y78.921 E.01873
G1 X149.101 Y79.518 E.02232
G1 X146.163 Y96.646 E.64729
G1 X146.174 Y97.011 E.01358
G1 X146.248 Y97.29 E.01076
G1 X146.427 Y97.609 E.01361
G1 X146.505 Y97.705 E.00461
G1 X158.957 Y109.843 E.64768
G1 X159.315 Y110.246 E.02009
G1 X159.581 Y110.65 E.01801
G1 X159.892 Y111.39 E.0299
G1 X160.014 Y111.917 E.02013
G1 X160.053 Y112.457 E.02018
G1 X160.014 Y112.941 E.01809
G1 X159.907 Y113.416 E.01811
G1 X159.708 Y113.924 E.02033
G1 X159.454 Y114.361 E.01884
G1 X159.149 Y114.747 E.01831
G1 X158.968 Y114.93 E.00958
G1 X158.466 Y115.338 E.0241
G1 X158.052 Y115.579 E.01784
G1 X157.606 Y115.76 E.01793
G1 X156.981 Y115.906 E.02389
G1 X139.784 Y118.404 E.64726
G1 X139.441 Y118.527 E.01358
G1 X139.194 Y118.687 E.01096
G1 X139.106 Y118.769 E.00447
G1 X138.88 Y119.061 E.01375
G1 X131.177 Y134.668 E.64823
G1 X130.914 Y135.115 E.01933
G1 X130.611 Y135.493 E.01804
G1 X130.04 Y135.991 E.02821
G1 X129.54 Y136.296 E.02182
G1 X129.039 Y136.5 E.02017
G1 X128.547 Y136.616 E.01882
G1 X128.043 Y136.658 E.01885
G1 X127.538 Y136.625 E.01885
G1 X127.043 Y136.519 E.01887
G1 X126.581 Y136.348 E.01835
G1 X126.376 Y136.246 E.00853
G1 X125.842 Y135.906 E.02357
G1 X125.451 Y135.561 E.01944
G1 X125.13 Y135.176 E.01867
G1 X124.81 Y134.644 E.02308
G1 X117.12 Y119.061 E.64726
G1 X116.897 Y118.772 E.01358
G1 X116.669 Y118.587 E.01096
G1 X116.564 Y118.528 E.00448
G1 X116.216 Y118.404 E.01375
G1 X99.012 Y115.905 E.64749
G1 X98.487 Y115.789 E.02003
G1 X97.99 Y115.597 E.01985
G1 X97.383 Y115.229 E.02643
G1 X96.938 Y114.847 E.02186
G1 X96.612 Y114.465 E.01869
G1 X96.345 Y114.036 E.01882
G1 X96.131 Y113.535 E.02032
G1 X96.01 Y113.064 E.01809
G1 X95.956 Y112.58 E.01815
G1 X95.975 Y112.049 E.01981
G1 X96.008 Y111.823 E.0085
G1 X96.18 Y111.17 E.02514
G1 X96.382 Y110.715 E.01855
G1 X96.652 Y110.291 E.01873
G1 X97.047 Y109.839 E.02234
G1 X109.495 Y97.705 E.64748
G1 X109.573 Y97.609 E.00461
G1 X109.752 Y97.29 E.01361
G1 X109.826 Y97.011 E.01076
G1 X109.837 Y96.646 E.01358
G1 X106.898 Y79.513 E.64748
G1 X106.845 Y78.956 E.02082
G1 X106.872 Y78.468 E.01821
G1 X107.044 Y77.732 E.02815
G1 X107.282 Y77.176 E.02253
G1 X107.476 Y76.868 E.01355
G1 X107.862 Y77.114 F20000
G1 F2400
G1 X107.923 Y77.018 E.00423
G1 X108.198 Y76.7 E.01566
G1 X108.53 Y76.412 E.01636
G1 X108.881 Y76.188 E.01552
G1 X109.281 Y76.006 E.01636
G1 X109.72 Y75.88 E.01701
G1 X109.895 Y75.85 E.00663
G1 X110.526 Y75.815 E.02354
G1 X110.933 Y75.858 E.01523
G1 X111.314 Y75.953 E.01462
G1 X111.87 Y76.186 E.02244
G1 X127.218 Y84.255 E.64587
G1 X127.657 Y84.395 E.01718
G1 X127.949 Y84.43 E.01093
G1 X128.349 Y84.393 E.01496
G1 X128.782 Y84.255 E.01693
G1 X144.139 Y76.181 E.64623
G1 X144.58 Y75.988 E.01791
G1 X145.038 Y75.868 E.01766
G1 X145.732 Y75.816 E.02592
G1 X146.157 Y75.852 E.01589
G1 X146.583 Y75.954 E.0163
G1 X146.987 Y76.116 E.01623
G1 X147.414 Y76.371 E.0185
G1 X147.735 Y76.638 E.01557
G1 X148.004 Y76.934 E.01489
G1 X148.29 Y77.36 E.01911
G1 X148.413 Y77.609 E.01037
G1 X148.581 Y78.062 E.01799
G1 X148.671 Y78.491 E.01631
G1 X148.696 Y78.925 E.01618
G1 X148.647 Y79.464 E.02017
G1 X145.715 Y96.557 E.64596
G1 X145.717 Y97.012 E.01694
G1 X145.805 Y97.402 E.01489
G1 X146.024 Y97.823 E.01768
G1 X146.192 Y98.039 E.01019
G1 X158.622 Y110.155 E.64653
G1 X158.944 Y110.518 E.01806
G1 X159.169 Y110.856 E.01511
G1 X159.458 Y111.543 E.02777
G1 X159.561 Y111.996 E.0173
G1 X159.593 Y112.466 E.01754
G1 X159.559 Y112.882 E.01557
G1 X159.471 Y113.271 E.01486
G1 X159.29 Y113.734 E.01851
G1 X159.069 Y114.111 E.01628
G1 X158.811 Y114.438 E.0155
G1 X158.655 Y114.596 E.00827
G1 X158.196 Y114.967 E.02197
G1 X157.842 Y115.171 E.01525
G1 X157.477 Y115.319 E.01464
G1 X156.891 Y115.457 E.02245
G1 X139.73 Y117.95 E.64588
G1 X139.293 Y118.094 E.01714
G1 X138.877 Y118.358 E.01835
G1 X138.74 Y118.495 E.00724
G1 X138.465 Y118.869 E.01728
G1 X130.772 Y134.454 E.64735
G1 X130.541 Y134.846 E.01693
G1 X130.288 Y135.166 E.0152
G1 X129.778 Y135.613 E.02527
G1 X129.343 Y135.881 E.019
G1 X128.889 Y136.066 E.01826
G1 X128.465 Y136.164 E.01622
G1 X128.028 Y136.199 E.01632
G1 X127.591 Y136.169 E.01632
G1 X127.162 Y136.075 E.01637
G1 X126.769 Y135.93 E.0156
G1 X126.607 Y135.85 E.00672
G1 X126.126 Y135.546 E.02119
G1 X125.787 Y135.248 E.0168
G1 X125.498 Y134.901 E.01684
G1 X125.209 Y134.42 E.02088
G1 X117.535 Y118.869 E.6459
G1 X117.266 Y118.503 E.01693
G1 X116.964 Y118.238 E.01496
G1 X116.708 Y118.095 E.01093
G1 X116.27 Y117.95 E.01717
G1 X99.099 Y115.455 E.64625
G1 X98.63 Y115.352 E.01791
G1 X98.182 Y115.179 E.01788
G1 X97.662 Y114.863 E.02266
G1 X97.27 Y114.531 E.01914
G1 X96.989 Y114.203 E.0161
G1 X96.757 Y113.834 E.01622
G1 X96.562 Y113.377 E.0185
G1 X96.459 Y112.972 E.01557
G1 X96.415 Y112.573 E.01495
G1 X96.43 Y112.098 E.01771
G1 X96.455 Y111.922 E.00661
G1 X96.617 Y111.312 E.0235
G1 X96.791 Y110.923 E.01587
G1 X97.026 Y110.558 E.01618
G1 X97.383 Y110.15 E.02019
G1 X109.808 Y98.039 E.64625
G1 X109.976 Y97.823 E.01019
G1 X110.195 Y97.402 E.01768
G1 X110.283 Y97.012 E.01489
G1 X110.285 Y96.557 E.01694
G1 X107.352 Y79.457 E.6462
G1 X107.304 Y78.937 E.01949
G1 X107.329 Y78.521 E.0155
G1 X107.485 Y77.864 E.02515
G1 X107.694 Y77.379 E.01967
G1 X107.83 Y77.165 E.00948
G1 X108.215 Y77.412 F20000
G1 F2400
G1 X108.298 Y77.284 E.00566
G1 X108.53 Y77.017 E.01317
G1 X108.797 Y76.786 E.01315
G1 X109.091 Y76.596 E.01306
G1 X109.43 Y76.441 E.01389
G1 X109.843 Y76.323 E.01599
G1 X110.526 Y76.274 E.0255
G1 X110.844 Y76.308 E.0119
G1 X111.159 Y76.385 E.0121
G1 X111.68 Y76.602 E.021
G1 X126.996 Y84.654 E.6445
G1 X127.506 Y84.827 E.02007
G1 X128.002 Y84.884 E.0186
G1 X128.5 Y84.825 E.01866
G1 X129.004 Y84.654 E.01983
G1 X144.333 Y76.595 E.64504
G1 X144.721 Y76.426 E.01577
G1 X145.127 Y76.319 E.01562
G1 X145.719 Y76.276 E.02213
G1 X146.074 Y76.304 E.01328
G1 X146.434 Y76.388 E.01376
G1 X146.773 Y76.523 E.0136
G1 X147.157 Y76.752 E.01664
G1 X147.411 Y76.963 E.01232
G1 X147.637 Y77.209 E.01241
G1 X147.897 Y77.597 E.01744
G1 X147.995 Y77.797 E.00829
G1 X148.143 Y78.199 E.01594
G1 X148.217 Y78.561 E.01377
G1 X148.236 Y78.927 E.01365
G1 X148.192 Y79.41 E.01806
G1 X145.266 Y96.469 E.64468
G1 X145.26 Y97.002 E.01983
G1 X145.358 Y97.496 E.01877
G1 X145.403 Y97.62 E.00491
G1 X145.612 Y98.023 E.01691
G1 X145.88 Y98.373 E.01643
G1 X158.288 Y110.467 E.64536
G1 X158.575 Y110.79 E.01608
G1 X158.757 Y111.062 E.0122
G1 X159.024 Y111.695 E.0256
G1 X159.109 Y112.074 E.01444
G1 X159.134 Y112.473 E.01489
G1 X159.107 Y112.803 E.01235
G1 X159.035 Y113.127 E.01235
G1 X158.872 Y113.543 E.01666
G1 X158.682 Y113.864 E.01389
G1 X158.342 Y114.261 E.01946
G1 X157.927 Y114.594 E.0198
G1 X157.632 Y114.763 E.01268
G1 X157.328 Y114.884 E.01218
G1 X156.799 Y115.008 E.02023
G1 X139.675 Y117.497 E.64451
G1 X139.157 Y117.658 E.02021
G1 X138.644 Y117.964 E.02224
G1 X138.365 Y118.234 E.01447
G1 X138.051 Y118.677 E.02024
G1 X130.367 Y134.241 E.6465
G1 X130.169 Y134.579 E.01458
G1 X129.963 Y134.84 E.01238
G1 X129.514 Y135.237 E.02233
G1 X129.146 Y135.466 E.01614
G1 X128.74 Y135.631 E.01631
G1 X128.385 Y135.712 E.01358
G1 X128.015 Y135.74 E.01379
G1 X127.646 Y135.713 E.01379
G1 X127.278 Y135.631 E.01403
G1 X126.824 Y135.447 E.01824
G1 X126.41 Y135.184 E.01827
G1 X126.109 Y134.92 E.01494
G1 X125.866 Y134.626 E.01418
G1 X125.609 Y134.196 E.01868
G1 X117.949 Y118.677 E.64459
G1 X117.642 Y118.242 E.01983
G1 X117.274 Y117.903 E.01865
G1 X116.839 Y117.657 E.0186
G1 X116.325 Y117.497 E.02006
G1 X99.186 Y115.006 E.64505
G1 X98.773 Y114.916 E.01578
G1 X98.375 Y114.761 E.0159
G1 X97.94 Y114.497 E.01895
G1 X97.602 Y114.213 E.01644
G1 X97.365 Y113.938 E.01351
G1 X97.169 Y113.63 E.01359
G1 X96.994 Y113.22 E.01663
G1 X96.912 Y112.899 E.01233
G1 X96.874 Y112.565 E.01253
G1 X96.906 Y112.005 E.02088
G1 X97.054 Y111.455 E.02122
G1 X97.2 Y111.133 E.01317
G1 X97.399 Y110.825 E.01365
G1 X97.719 Y110.461 E.01807
G1 X110.12 Y98.373 E.645
G1 X110.388 Y98.023 E.01643
G1 X110.597 Y97.62 E.01691
G1 X110.643 Y97.494 E.00497
G1 X110.727 Y97.12 E.01429
G1 X110.734 Y96.469 E.02425
G1 X107.807 Y79.403 E.64494
G1 X107.763 Y78.918 E.01812
G1 X107.785 Y78.576 E.01277
G1 X107.925 Y77.998 E.02218
G1 X108.105 Y77.584 E.01679
G1 X108.183 Y77.462 E.0054
G1 X108.572 Y77.713 F20000
G1 F2400
G1 X108.636 Y77.615 E.00434
G1 X109.073 Y77.159 E.02353
G1 X109.262 Y77.033 E.00844
G1 X109.544 Y76.9 E.01165
G1 X110.034 Y76.767 E.01888
G1 X110.243 Y76.74 E.00785
G1 X110.775 Y76.774 E.01986
G1 X110.896 Y76.798 E.00462
G1 X111.413 Y76.978 E.02039
G1 X127.936 Y85.665 E.69528
G1 X128.064 Y85.665 E.00475
G1 X144.594 Y76.975 E.69558
G1 X145.015 Y76.816 E.01675
G1 X145.377 Y76.744 E.01377
G1 X145.904 Y76.747 E.01961
G1 X146.399 Y76.866 E.01896
G1 X146.635 Y76.972 E.00967
G1 X146.829 Y77.086 E.00837
G1 X147.134 Y77.344 E.01486
G1 X147.429 Y77.729 E.01807
G1 X147.651 Y78.194 E.01921
G1 X147.753 Y78.622 E.01637
G1 X147.767 Y79.056 E.01617
G1 X144.595 Y97.676 E.70351
G1 X144.635 Y97.797 E.00475
G1 X158.007 Y110.832 E.69551
G1 X158.356 Y111.294 E.0216
G1 X158.417 Y111.402 E.00461
G1 X158.606 Y111.893 E.01959
G1 X158.654 Y112.172 E.01056
G1 X158.667 Y112.48 E.01147
G1 X158.64 Y112.779 E.01118
G1 X158.592 Y112.996 E.00827
G1 X158.373 Y113.481 E.01981
G1 X158.308 Y113.581 E.00444
G1 X157.998 Y113.944 E.01776
G1 X157.699 Y114.186 E.01435
G1 X157.419 Y114.344 E.01197
G1 X156.792 Y114.547 E.02455
G1 X138.32 Y117.232 E.69523
G1 X138.217 Y117.306 E.00475
G1 X129.879 Y134.182 E.70109
G1 X129.681 Y134.462 E.01277
G1 X129.428 Y134.725 E.0136
G1 X129.181 Y134.915 E.01162
G1 X128.854 Y135.092 E.01384
G1 X128.499 Y135.215 E.01398
G1 X128.193 Y135.263 E.01157
G1 X127.793 Y135.261 E.0149
G1 X127.406 Y135.186 E.01467
G1 X126.959 Y134.995 E.01812
G1 X126.612 Y134.756 E.01567
G1 X126.358 Y134.497 E.01354
G1 X126.044 Y134.046 E.02046
G1 X117.783 Y117.306 E.69528
G1 X117.68 Y117.231 E.00475
G1 X99.015 Y114.503 E.70257
G1 X98.658 Y114.385 E.01402
G1 X98.291 Y114.187 E.01554
G1 X97.87 Y113.817 E.02087
G1 X97.617 Y113.475 E.01583
G1 X97.421 Y113.033 E.01802
G1 X97.345 Y112.647 E.01464
G1 X97.348 Y112.228 E.0156
G1 X97.445 Y111.746 E.01833
G1 X97.671 Y111.257 E.02005
G1 X97.998 Y110.827 E.02012
G1 X111.365 Y97.797 E.69527
G1 X111.405 Y97.676 E.00475
G1 X108.248 Y79.271 E.69551
G1 X108.237 Y78.692 E.0216
G1 X108.252 Y78.569 E.00461
G1 X108.387 Y78.06 E.0196
G1 X108.513 Y77.806 E.01059
G1 X108.54 Y77.763 E.00187
G1 X108.924 Y78.011 F20000
G1 F2400
G1 X109.027 Y77.851 E.00707
G1 X109.334 Y77.533 E.01646
G1 X109.447 Y77.451 E.00521
G1 X109.75 Y77.308 E.01247
G1 X110.15 Y77.209 E.01534
G1 X110.298 Y77.194 E.00555
G1 X110.745 Y77.23 E.0167
G1 X111.192 Y77.378 E.01752
G1 X127.936 Y86.181 E.70461
G1 X128.064 Y86.181 E.00475
G1 X144.814 Y77.375 E.70485
G1 X145.18 Y77.242 E.01449
G1 X145.466 Y77.192 E.01084
G1 X145.898 Y77.204 E.01608
G1 X146.211 Y77.283 E.01202
G1 X146.397 Y77.362 E.00753
G1 X146.607 Y77.486 E.00909
G1 X146.838 Y77.692 E.01153
G1 X147.066 Y78.006 E.01445
G1 X147.239 Y78.392 E.01573
G1 X147.295 Y78.623 E.00888
G1 X147.31 Y79.085 E.0172
G1 X144.104 Y97.836 E.70853
G1 X144.144 Y97.957 E.00475
G1 X157.695 Y111.166 E.70485
G1 X157.992 Y111.571 E.01868
G1 X158.155 Y111.965 E.01591
G1 X158.197 Y112.191 E.00857
G1 X158.211 Y112.443 E.0094
G1 X158.196 Y112.671 E.00849
G1 X158.143 Y112.91 E.00913
G1 X157.959 Y113.285 E.01556
G1 X157.708 Y113.591 E.01472
G1 X157.485 Y113.782 E.01097
G1 X157.183 Y113.952 E.01291
G1 X156.738 Y114.093 E.01738
G1 X138.017 Y116.814 E.70461
G1 X137.914 Y116.889 E.00475
G1 X129.506 Y133.918 E.70739
G1 X129.352 Y134.145 E.01019
G1 X129.146 Y134.365 E.01122
G1 X128.963 Y134.513 E.00879
G1 X128.701 Y134.661 E.01119
G1 X128.426 Y134.764 E.01094
G1 X128.195 Y134.806 E.00875
G1 X127.87 Y134.811 E.01211
G1 X127.587 Y134.767 E.01067
G1 X127.217 Y134.619 E.01483
G1 X126.938 Y134.436 E.01244
G1 X126.735 Y134.238 E.01055
G1 X126.459 Y133.853 E.01766
G1 X118.086 Y116.889 E.70461
G1 X117.983 Y116.814 E.00475
G1 X99.17 Y114.073 E.70812
G1 X98.79 Y113.947 E.01492
G1 X98.51 Y113.785 E.01204
G1 X98.171 Y113.473 E.01716
G1 X97.987 Y113.207 E.01206
G1 X97.839 Y112.848 E.01446
G1 X97.794 Y112.567 E.01059
G1 X97.805 Y112.233 E.01245
G1 X97.892 Y111.839 E.01501
G1 X98.032 Y111.537 E.0124
G1 X98.31 Y111.162 E.01739
G1 X111.856 Y97.957 E.7046
G1 X111.896 Y97.836 E.00475
G1 X108.697 Y79.184 E.70485
G1 X108.694 Y78.682 E.01868
G1 X108.794 Y78.267 E.01591
G1 X108.892 Y78.061 E.00848
G1 X109.276 Y78.309 F20000
G1 F2400
G1 X109.419 Y78.087 E.00981
G1 X109.657 Y77.857 E.01236
G1 X109.847 Y77.755 E.00803
G1 X110.27 Y77.65 E.01621
G1 X110.603 Y77.664 E.01241
G1 X110.969 Y77.778 E.01429
G1 X127.936 Y86.698 E.71398
G1 X128.064 Y86.698 E.00475
G1 X145.035 Y77.775 E.71414
G1 X145.338 Y77.671 E.01192
G1 X145.46 Y77.649 E.00463
G1 X145.788 Y77.647 E.01223
G1 X146.021 Y77.699 E.00888
G1 X146.225 Y77.786 E.00826
G1 X146.373 Y77.879 E.00651
G1 X146.528 Y78.028 E.00803
G1 X146.694 Y78.272 E.01098
G1 X146.821 Y78.575 E.01224
G1 X146.849 Y78.718 E.00543
G1 X146.854 Y79.102 E.01429
G1 X143.613 Y97.995 E.71397
G1 X143.653 Y98.117 E.00475
G1 X157.383 Y111.5 E.71415
G1 X157.572 Y111.752 E.01174
G1 X157.706 Y112.052 E.01224
G1 X157.74 Y112.208 E.00597
G1 X157.755 Y112.478 E.01005
G1 X157.741 Y112.635 E.00587
G1 X157.698 Y112.805 E.00652
G1 X157.604 Y112.998 E.00802
G1 X157.421 Y113.235 E.01117
G1 X157.177 Y113.443 E.01192
G1 X157.047 Y113.516 E.00558
G1 X156.683 Y113.639 E.01429
G1 X137.713 Y116.396 E.71397
G1 X137.61 Y116.471 E.00475
G1 X129.121 Y133.671 E.71441
G1 X129.024 Y133.826 E.00679
G1 X128.805 Y134.061 E.01198
G1 X128.684 Y134.151 E.00561
G1 X128.477 Y134.263 E.00879
G1 X128.268 Y134.336 E.00822
G1 X128.128 Y134.355 E.00527
G1 X127.862 Y134.354 E.0099
G1 X127.659 Y134.316 E.00769
G1 X127.396 Y134.198 E.01074
G1 X127.192 Y134.056 E.00929
G1 X127.106 Y133.972 E.00444
G1 X126.873 Y133.661 E.0145
G1 X118.39 Y116.471 E.71397
G1 X118.287 Y116.396 E.00475
G1 X99.312 Y113.639 E.71415
G1 X99.004 Y113.545 E.01199
G1 X98.82 Y113.45 E.00774
G1 X98.541 Y113.206 E.01379
G1 X98.408 Y113.03 E.00822
G1 X98.287 Y112.759 E.01105
G1 X98.251 Y112.594 E.00627
G1 X98.262 Y112.234 E.01342
G1 X98.337 Y111.944 E.01118
G1 X98.399 Y111.81 E.00548
G1 X98.621 Y111.497 E.01429
G1 X112.347 Y98.116 E.71397
G1 X112.387 Y97.995 E.00475
G1 X109.145 Y79.097 E.71415
G1 X109.14 Y78.782 E.01174
G1 X109.208 Y78.461 E.01224
G1 X109.251 Y78.363 E.00398
G1 X109.651 Y78.571 F20000
G1 F2400
G1 X109.809 Y78.326 E.01083
G1 X109.962 Y78.198 E.00743
G1 X110.272 Y78.107 E.01203
G1 X110.475 Y78.102 E.00757
G1 X110.745 Y78.176 E.01044
G1 X127.936 Y87.214 E.72339
G1 X128.064 Y87.214 E.00475
G1 X145.257 Y78.175 E.72349
G1 X145.48 Y78.105 E.00871
G1 X145.692 Y78.094 E.00791
G1 X145.858 Y78.125 E.00627
G1 X145.974 Y78.168 E.0046
G1 X146.143 Y78.274 E.00743
G1 X146.325 Y78.541 E.01203
G1 X146.392 Y78.732 E.00757
G1 X146.405 Y79.012 E.01044
G1 X143.122 Y98.155 E.72339
G1 X143.162 Y98.276 E.00475
G1 X157.071 Y111.835 E.72348
G1 X157.207 Y112.025 E.00872
G1 X157.283 Y112.223 E.00791
G1 X157.3 Y112.514 E.01083
G1 X157.251 Y112.707 E.00744
G1 X157.054 Y112.963 E.01203
G1 X156.892 Y113.086 E.00757
G1 X156.63 Y113.185 E.01044
G1 X137.41 Y115.978 E.72339
G1 X137.307 Y116.053 E.00475
G1 X128.708 Y133.475 E.72363
G1 X128.638 Y133.581 E.00475
G1 X128.476 Y133.744 E.00856
G1 X128.25 Y133.867 E.00957
G1 X128.139 Y133.898 E.00427
G1 X127.852 Y133.897 E.01072
G1 X127.783 Y133.877 E.00264
G1 X127.584 Y133.782 E.00822
G1 X127.467 Y133.691 E.00554
G1 X127.289 Y133.47 E.01058
G1 X118.693 Y116.053 E.72339
G1 X118.59 Y115.978 E.00475
G1 X99.368 Y113.185 E.72349
G1 X99.143 Y113.109 E.00884
G1 X99.039 Y113.049 E.00446
G1 X98.85 Y112.869 E.00972
G1 X98.784 Y112.77 E.00446
G1 X98.707 Y112.58 E.00764
G1 X98.701 Y112.456 E.00461
G1 X98.718 Y112.266 E.00712
G1 X98.777 Y112.067 E.00771
G1 X98.931 Y111.833 E.01044
G1 X112.838 Y98.276 E.72339
G1 X112.878 Y98.155 E.00475
G1 X109.594 Y79.01 E.72349
G1 X109.597 Y78.776 E.00871
G1 X109.636 Y78.629 E.00567
G1 X110.062 Y78.777 F20000
G1 F2400
G1 X110.084 Y78.715 E.00246
G1 X110.176 Y78.598 E.00555
G1 X110.385 Y78.549 E.00798
G1 X110.519 Y78.574 E.00509
G1 X128 Y87.764 E.73559
G1 X145.481 Y78.574 E.73558
G1 X145.592 Y78.548 E.00426
G1 X145.689 Y78.55 E.00361
G1 X145.829 Y78.601 E.00555
G1 X145.939 Y78.785 E.00798
G1 X145.957 Y78.92 E.00509
G1 X142.619 Y98.385 E.73558
G1 X156.761 Y112.171 E.73558
G1 X156.82 Y112.268 E.00426
G1 X156.848 Y112.361 E.00361
G1 X156.842 Y112.51 E.00555
G1 X156.702 Y112.672 E.00798
G1 X156.579 Y112.731 E.00509
G1 X137.035 Y115.571 E.73558
G1 X128.295 Y133.281 E.73558
G1 X128.22 Y133.367 E.00426
G1 X128.14 Y133.422 E.00361
G1 X127.997 Y133.463 E.00555
G1 X127.899 Y133.435 E.00378
G1 X127.8 Y133.379 E.00425
G1 X127.705 Y133.281 E.00509
G1 X118.965 Y115.571 E.73558
G1 X99.421 Y112.731 E.73558
G1 X99.316 Y112.687 E.00426
G1 X99.239 Y112.628 E.00361
G1 X99.156 Y112.504 E.00555
G1 X99.174 Y112.291 E.00798
G1 X99.239 Y112.171 E.00509
G1 X113.381 Y98.385 E.73558
G1 X110.043 Y78.92 E.73559
G1 X110.05 Y78.835 E.00317
; WIPE_START
G1 X110.084 Y78.715 E-.04759
G1 X110.176 Y78.598 E-.05666
G1 X110.385 Y78.549 E-.0814
G1 X110.519 Y78.574 E-.05191
G1 X111.736 Y79.214 E-.52245
; WIPE_END
G1 E-.04 F2400
G1 X118.071 Y83.47 Z.6 F20000
G1 X140.882 Y98.797 Z.6
G1 Z.2
G1 E.8 F2400
; FEATURE: Inner wall
G1 F2400
G1 X140.854 Y98.959 E.00612
G1 X153.712 Y111.49 E.66874
G1 X135.944 Y114.069 E.66874
G1 X128 Y130.171 E.66874
G1 X120.056 Y114.069 E.66874
G1 X102.288 Y111.49 E.66874
G1 X115.146 Y98.959 E.66874
G1 X112.109 Y81.263 E.66874
G1 X128 Y89.62 E.66874
G1 X143.891 Y81.263 E.66872
G1 X140.892 Y98.738 E.66038
G1 X141.359 Y98.718 F20000
G1 F2400
G1 X141.345 Y98.799 E.00306
G1 X154.159 Y111.287 E.66641
G1 X154.742 Y111.824 E.02956
G1 X153.954 Y111.916 E.02956
G1 X136.248 Y114.487 E.66642
G1 X128.331 Y130.533 E.66642
G1 X128 Y131.254 E.02956
G1 X127.669 Y130.533 E.02956
G1 X119.752 Y114.487 E.66642
G1 X102.046 Y111.916 E.66642
G1 X101.258 Y111.824 E.02956
G1 X101.841 Y111.287 E.02956
G1 X114.655 Y98.799 E.66642
G1 X111.628 Y81.165 E.66642
G1 X111.472 Y80.387 E.02956
G1 X112.164 Y80.776 E.02955
G1 X128 Y89.104 E.66642
G1 X143.836 Y80.776 E.66642
G1 X144.526 Y80.388 E.02946
G1 X144.368 Y81.183 E.03018
G1 X141.369 Y98.659 E.66044
G1 X141.836 Y98.64 F20000
; FEATURE: Outer wall
G1 F2400
G1 X154.473 Y110.955 E.65723
G1 X154.848 Y111.301 E.019
G1 X155.252 Y111.625 E.0193
G1 X155.659 Y111.904 E.01838
G1 X155.994 Y112.231 E.01741
G1 X155.531 Y112.299 E.01741
G1 X155.038 Y112.285 E.01838
G1 X154.52 Y112.311 E.0193
G1 X154.014 Y112.37 E.019
G1 X136.551 Y114.905 E.65723
G1 X128.744 Y130.729 E.65723
G1 X128.531 Y131.193 E.019
G1 X128.347 Y131.677 E.0193
G1 X128.207 Y132.151 E.01838
G1 X128 Y132.57 E.0174
G1 X127.793 Y132.151 E.0174
G1 X127.653 Y131.677 E.01838
G1 X127.469 Y131.193 E.0193
G1 X127.256 Y130.729 E.019
G1 X119.449 Y114.905 E.65723
G1 X101.986 Y112.37 E.65723
G1 X101.48 Y112.311 E.019
G1 X100.962 Y112.285 E.0193
G1 X100.469 Y112.299 E.01838
G1 X100.006 Y112.231 E.01741
G1 X100.341 Y111.905 E.01741
G1 X100.748 Y111.625 E.01838
G1 X101.152 Y111.301 E.0193
G1 X101.527 Y110.955 E.019
G1 X114.164 Y98.64 E.65723
G1 X111.179 Y81.248 E.65723
G1 X111.079 Y80.748 E.019
G1 X110.943 Y80.248 E.0193
G1 X110.778 Y79.783 E.01838
G1 X110.702 Y79.324 E.01733
G1 X111.113 Y79.54 E.01727
G1 X111.504 Y79.84 E.01838
G1 X111.938 Y80.124 E.0193
G1 X112.382 Y80.374 E.019
G1 X128 Y88.587 E.65723
G1 X143.618 Y80.374 E.65723
G1 X144.062 Y80.124 E.019
G1 X144.496 Y79.84 E.0193
G1 X144.887 Y79.54 E.01838
G1 X145.298 Y79.324 E.01729
G1 X145.219 Y79.801 E.01802
G1 X145.051 Y80.265 E.01839
G1 X144.917 Y80.766 E.01932
G1 X144.818 Y81.266 E.01897
G1 X141.846 Y98.581 E.65433
; WIPE_START
G1 X143.275 Y99.98 E-.76
; WIPE_END
G1 E-.04 F2400
G1 X143.144 Y92.349 Z.6 F20000
G1 X142.969 Y82.032 Z.6
G1 Z.2
G1 E.8 F2400
; FEATURE: Bottom surface
; LINE_WIDTH: 0.49999
G1 F2400
G1 X143.247 Y82.311 E.01468
G1 X143.152 Y82.863 E.02085
G1 X142.697 Y82.407 E.02398
M73 P5 R124
G1 X142.274 Y82.63 E.01783
G1 X143.058 Y83.414 E.0413
G1 X142.963 Y83.966 E.02085
G1 X141.85 Y82.853 E.05863
G1 X141.426 Y83.076 E.01783
G1 X142.868 Y84.518 E.07596
G1 X142.774 Y85.069 E.02085
G1 X141.003 Y83.298 E.09328
G1 X140.579 Y83.521 E.01783
G1 X142.679 Y85.621 E.11061
G1 X142.584 Y86.173 E.02085
G1 X140.156 Y83.744 E.12793
G1 X139.732 Y83.967 E.01783
G1 X142.49 Y86.725 E.14526
G1 X142.395 Y87.276 E.02085
G1 X139.308 Y84.19 E.16259
G1 X138.885 Y84.412 E.01783
G1 X142.3 Y87.828 E.17991
G1 X142.206 Y88.38 E.02085
G1 X138.461 Y84.635 E.19724
G1 X138.037 Y84.858 E.01783
G1 X142.111 Y88.931 E.21456
G1 X142.016 Y89.483 E.02085
G1 X137.614 Y85.081 E.23189
G1 X137.19 Y85.303 E.01783
G1 X141.922 Y90.035 E.24922
G1 X141.827 Y90.586 E.02085
G1 X136.767 Y85.526 E.26654
G1 X136.343 Y85.749 E.01783
G1 X141.732 Y91.138 E.28387
G1 X141.638 Y91.69 E.02085
G1 X135.919 Y85.972 E.30119
G1 X135.496 Y86.195 E.01783
G1 X141.543 Y92.242 E.31852
G1 X141.448 Y92.793 E.02085
G1 X135.072 Y86.417 E.33584
G1 X134.648 Y86.64 E.01783
G1 X141.353 Y93.345 E.35317
G1 X141.259 Y93.897 E.02085
G1 X134.225 Y86.863 E.3705
G1 X133.801 Y87.086 E.01783
G1 X141.164 Y94.448 E.38782
G1 X141.069 Y95 E.02085
G1 X133.378 Y87.308 E.40515
G1 X132.954 Y87.531 E.01783
G1 X140.975 Y95.552 E.42247
G1 X140.88 Y96.104 E.02085
G1 X132.53 Y87.754 E.4398
G1 X132.107 Y87.977 E.01783
G1 X140.785 Y96.655 E.45713
G1 X140.691 Y97.207 E.02085
G1 X131.683 Y88.199 E.47445
G1 X131.26 Y88.422 E.01783
G1 X140.596 Y97.759 E.49178
G1 X140.501 Y98.31 E.02085
G1 X130.836 Y88.645 E.5091
G1 X130.412 Y88.868 E.01783
G1 X140.407 Y98.862 E.52643
G1 X140.363 Y99.118 E.00969
G1 X152.717 Y111.172 E.64287
G1 X152.152 Y111.254 E.02124
G1 X129.989 Y89.091 E1.16743
G1 X129.565 Y89.313 E.01783
G1 X151.588 Y111.336 E1.16001
G1 X151.024 Y111.418 E.02124
G1 X129.141 Y89.536 E1.15259
G1 X128.718 Y89.759 E.01783
G1 X150.459 Y111.5 E1.14517
G1 X149.895 Y111.582 E.02124
G1 X128.294 Y89.982 E1.13776
G1 X128 Y90.136 E.01238
G1 X127.584 Y89.917 E.01752
G1 X149.33 Y111.664 E1.14546
G1 X148.766 Y111.746 E.02124
G1 X126.22 Y89.2 E1.18754
G1 X124.857 Y88.483 E.05737
G1 X148.201 Y111.828 E1.22962
G1 X147.637 Y111.91 E.02124
G1 X123.493 Y87.766 E1.27171
G1 X122.13 Y87.049 E.05737
G1 X147.072 Y111.992 E1.31379
G1 X146.508 Y112.074 E.02124
G1 X120.767 Y86.332 E1.35587
G1 X119.403 Y85.615 E.05737
G1 X145.943 Y112.156 E1.39795
G1 X145.379 Y112.238 E.02124
G1 X118.04 Y84.899 E1.44004
G1 X116.676 Y84.182 E.05737
G1 X144.815 Y112.32 E1.48212
G1 X144.25 Y112.402 E.02124
G1 X115.313 Y83.465 E1.5242
G1 X113.95 Y82.748 E.05737
G1 X143.686 Y112.484 E1.56628
G1 X143.121 Y112.565 E.02124
G1 X112.729 Y82.173 E1.60086
G1 X112.863 Y82.953 E.02949
G1 X142.557 Y112.647 E1.56407
G1 X141.992 Y112.729 E.02124
G1 X112.997 Y83.734 E1.52729
G1 X113.131 Y84.514 E.02949
G1 X141.428 Y112.811 E1.4905
G1 X140.863 Y112.893 E.02124
G1 X113.265 Y85.294 E1.45371
G1 X113.399 Y86.075 E.02949
G1 X140.299 Y112.975 E1.41693
G1 X139.735 Y113.057 E.02124
G1 X113.532 Y86.855 E1.38014
G1 X113.666 Y87.635 E.02949
G1 X139.17 Y113.139 E1.34336
G1 X138.606 Y113.221 E.02124
G1 X113.8 Y88.416 E1.30657
G1 X113.934 Y89.196 E.02949
G1 X138.041 Y113.303 E1.26978
G1 X137.477 Y113.385 E.02124
G1 X114.068 Y89.976 E1.233
G1 X114.202 Y90.757 E.02949
G1 X136.912 Y113.467 E1.19621
G1 X136.348 Y113.549 E.02124
G1 X114.336 Y91.537 E1.15943
G1 X114.47 Y92.317 E.02949
G1 X135.783 Y113.631 E1.12264
G1 X135.641 Y113.652 E.00538
G1 X135.481 Y113.975 E.01342
G1 X114.604 Y93.098 E1.09966
G1 X114.738 Y93.878 E.02949
G1 X135.267 Y114.408 E1.08135
G1 X135.054 Y114.84 E.01798
G1 X114.872 Y94.658 E1.06305
G1 X115.006 Y95.439 E.02949
G1 X134.84 Y115.273 E1.04475
G1 X134.627 Y115.706 E.01798
M73 P6 R124
G1 X115.14 Y96.219 E1.02644
G1 X115.274 Y96.999 E.02949
G1 X134.413 Y116.139 E1.00814
G1 X134.2 Y116.572 E.01798
G1 X115.408 Y97.78 E.98984
G1 X115.542 Y98.56 E.02949
G1 X133.986 Y117.005 E.97153
G1 X133.773 Y117.437 E.01798
G1 X115.544 Y99.209 E.96014
G1 X115.217 Y99.528 E.01703
G1 X133.559 Y117.87 E.96614
G1 X133.346 Y118.303 E.01798
G1 X114.89 Y99.847 E.97213
G1 X114.562 Y100.166 E.01703
G1 X133.132 Y118.736 E.97813
G1 X132.918 Y119.169 E.01798
G1 X114.235 Y100.485 E.98412
G1 X113.907 Y100.804 E.01703
G1 X132.705 Y119.602 E.99012
G1 X132.491 Y120.035 E.01798
G1 X113.58 Y101.123 E.99611
G1 X113.253 Y101.442 E.01703
G1 X132.278 Y120.467 E1.00211
G1 X132.064 Y120.9 E.01798
G1 X112.925 Y101.761 E1.0081
G1 X112.598 Y102.08 E.01703
G1 X131.851 Y121.333 E1.0141
G1 X131.637 Y121.766 E.01798
G1 X112.271 Y102.399 E1.02009
G1 X111.943 Y102.718 E.01703
G1 X131.424 Y122.199 E1.02609
G1 X131.21 Y122.632 E.01798
G1 X111.616 Y103.037 E1.03208
G1 X111.288 Y103.356 E.01703
G1 X130.996 Y123.064 E1.03808
G1 X130.783 Y123.497 E.01798
G1 X110.961 Y103.676 E1.04407
G1 X110.634 Y103.995 E.01703
G1 X130.569 Y123.93 E1.05007
G1 X130.356 Y124.363 E.01798
G1 X121.056 Y115.063 E.48985
G1 X121.685 Y116.339 E.05299
G1 X130.142 Y124.796 E.44544
G1 X129.929 Y125.229 E.01798
G1 X122.315 Y117.615 E.40104
G1 X122.944 Y118.891 E.05299
G1 X129.715 Y125.661 E.35663
G1 X129.502 Y126.094 E.01798
G1 X123.574 Y120.167 E.31223
G1 X124.203 Y121.443 E.05299
G1 X129.288 Y126.527 E.26782
G1 X129.074 Y126.96 E.01798
G1 X124.833 Y122.718 E.22342
G1 X125.462 Y123.994 E.05299
G1 X128.861 Y127.393 E.17901
G1 X128.647 Y127.826 E.01798
G1 X126.092 Y125.27 E.1346
G1 X126.721 Y126.546 E.05299
G1 X128.434 Y128.259 E.0902
G1 X128.22 Y128.691 E.01798
G1 X127.351 Y127.822 E.04579
G1 X127.98 Y129.098 E.05299
G1 X128.16 Y129.278 E.00948
; WIPE_START
G1 X127.98 Y129.098 E-.0967
G1 X127.351 Y127.822 E-.54063
G1 X127.579 Y128.05 E-.12267
; WIPE_END
G1 E-.04 F2400
G1 X123.915 Y121.355 Z.6 F20000
G1 X119.766 Y113.773 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X110.306 Y104.314 E.49827
G1 X109.979 Y104.633 E.01703
G1 X118.767 Y113.42 E.46287
G1 X118.011 Y113.311 E.02846
G1 X109.652 Y104.952 E.44029
G1 X109.324 Y105.271 E.01703
G1 X117.254 Y113.201 E.4177
G1 X116.498 Y113.091 E.02846
G1 X108.997 Y105.59 E.39511
G1 X108.67 Y105.909 E.01703
G1 X115.742 Y112.981 E.37253
G1 X114.986 Y112.871 E.02846
G1 X108.342 Y106.228 E.34994
G1 X108.015 Y106.547 E.01703
G1 X114.23 Y112.762 E.32735
G1 X113.473 Y112.652 E.02846
G1 X107.687 Y106.866 E.30477
G1 X107.36 Y107.185 E.01703
G1 X112.717 Y112.542 E.28218
G1 X111.961 Y112.432 E.02846
G1 X107.033 Y107.504 E.2596
G1 X106.705 Y107.823 E.01703
G1 X111.205 Y112.322 E.23701
G1 X110.449 Y112.213 E.02846
G1 X106.378 Y108.142 E.21442
G1 X106.051 Y108.461 E.01703
G1 X109.693 Y112.103 E.19184
G1 X108.936 Y111.993 E.02846
G1 X105.723 Y108.78 E.16925
G1 X105.396 Y109.099 E.01702
G1 X108.18 Y111.883 E.14666
G1 X107.424 Y111.774 E.02846
G1 X105.068 Y109.418 E.12408
G1 X104.741 Y109.737 E.01703
G1 X106.668 Y111.664 E.10149
G1 X105.912 Y111.554 E.02846
G1 X104.414 Y110.056 E.0789
G1 X104.086 Y110.375 E.01702
G1 X105.155 Y111.444 E.05632
G1 X104.399 Y111.334 E.02846
G1 X103.759 Y110.694 E.03373
G1 X103.432 Y111.013 E.01703
G1 X103.886 Y111.468 E.02395
; WIPE_START
G1 X103.432 Y111.013 E-.24434
G1 X103.759 Y110.694 E-.1737
G1 X104.395 Y111.33 E-.34196
; WIPE_END
G1 E-.04 F2400
G1 X100.826 Y112.032 Z.6 F20000
G1 Z.2
G1 E.8 F2400
; FEATURE: Gap infill
; LINE_WIDTH: 0.115728
G1 F2400
G1 X100.685 Y112.01 E.00084
G1 X100.786 Y111.91 E.00084
; WIPE_START
G1 X100.685 Y112.01 E-.37985
G1 X100.826 Y112.032 E-.38015
; WIPE_END
G1 E-.04 F2400
G1 X103.168 Y104.768 Z.6 F20000
G1 X111.141 Y80.04 Z.6
G1 Z.2
G1 E.8 F2400
; LINE_WIDTH: 0.115729
G1 F2400
G1 X111.119 Y79.9 E.00084
G1 X111.245 Y79.965 E.00084
; WIPE_START
G1 X111.119 Y79.9 E-.38036
G1 X111.141 Y80.04 E-.37964
; WIPE_END
M73 P6 R123
G1 E-.04 F2400
G1 X118.774 Y80.023 Z.6 F20000
G1 X144.755 Y79.965 Z.6
G1 Z.2
G1 E.8 F2400
; LINE_WIDTH: 0.107187
G1 F2400
G1 X144.829 Y79.916 E.00047
; LINE_WIDTH: 0.133654
G1 X144.881 Y79.902 E.00039
G1 X144.882 Y79.953 E.00037
; LINE_WIDTH: 0.109722
G1 X144.85 Y80.068 E.00065
; WIPE_START
G1 X144.882 Y79.953 E-.76
; WIPE_END
G1 E-.04 F2400
G1 X147.23 Y87.215 Z.6 F20000
G1 X155.214 Y111.91 Z.6
G1 Z.2
G1 E.8 F2400
; LINE_WIDTH: 0.115728
G1 F2400
G1 X155.315 Y112.01 E.00084
G1 X155.174 Y112.032 E.00085
; WIPE_START
G1 X155.315 Y112.01 E-.38048
G1 X155.214 Y111.91 E-.37952
; WIPE_END
G1 E-.04 F2400
G1 X149.049 Y116.41 Z.6 F20000
G1 X128.064 Y131.729 Z.6
G1 Z.2
G1 E.8 F2400
; LINE_WIDTH: 0.11573
G1 F2400
G1 X128 Y131.856 E.00084
G1 X127.936 Y131.729 E.00084
; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X128 Y131.856 E-.38
G1 X128.064 Y131.729 E-.38
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 2/500
; update layer progress
M73 L2
M991 S0 P1 ;notify layer change
M106 S255
M106 P2 S178
; open powerlost recovery
M1003 S1
G17
G3 Z.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.314 Y98.082
G1 Z.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.02594
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.324 Y98.022 E.58269
G1 X141.684 Y98.332 F20000
G1 F2400
G1 X141.619 Y98.71 E.01273
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.694 Y98.273 E.61616
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.05 Y98.514 E.60062
; WIPE_START
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
G1 X148.253 Y105.869 Z.8 F20000
G1 X152.918 Y111.686 Z.8
G1 Z.4
G1 E.8 F2400
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42131
G1 F2400
G1 X153.346 Y111.258 E.0187
G1 X153.075 Y110.993 E.01167
G1 X152.492 Y111.577 E.02544
G1 X151.866 Y111.668 E.01951
G1 X152.804 Y110.729 E.04092
G1 X152.533 Y110.465 E.01167
G1 X151.24 Y111.759 E.05641
G1 X150.614 Y111.85 E.01951
G1 X152.262 Y110.201 E.07189
G1 X151.991 Y109.937 E.01167
G1 X149.988 Y111.941 E.08738
G1 X149.362 Y112.032 E.01951
G1 X151.721 Y109.673 E.10286
G1 X151.45 Y109.409 E.01167
G1 X148.735 Y112.123 E.11835
G1 X148.109 Y112.214 E.01951
G1 X151.179 Y109.144 E.13384
G1 X150.908 Y108.88 E.01167
G1 X147.483 Y112.305 E.14932
G1 X146.857 Y112.396 E.01951
G1 X150.637 Y108.616 E.16481
G1 X150.366 Y108.352 E.01167
G1 X146.231 Y112.487 E.18029
G1 X145.605 Y112.578 E.01951
G1 X150.095 Y108.088 E.19578
G1 X149.824 Y107.824 E.01167
G1 X144.979 Y112.669 E.21126
G1 X144.353 Y112.76 E.01951
G1 X149.553 Y107.56 E.22675
G1 X149.282 Y107.295 E.01167
G1 X143.727 Y112.851 E.24223
G1 X143.101 Y112.942 E.01951
G1 X149.011 Y107.031 E.25772
G1 X148.74 Y106.767 E.01167
G1 X142.474 Y113.033 E.2732
G1 X141.848 Y113.123 E.01951
G1 X148.469 Y106.503 E.28869
G1 X148.198 Y106.239 E.01167
G1 X141.222 Y113.214 E.30417
G1 X140.596 Y113.305 E.01951
G1 X147.927 Y105.975 E.31966
G1 X147.656 Y105.711 E.01167
G1 X139.97 Y113.396 E.33514
G1 X139.344 Y113.487 E.01951
G1 X147.385 Y105.446 E.35063
G1 X147.114 Y105.182 E.01167
G1 X138.718 Y113.578 E.36612
G1 X138.092 Y113.669 E.01951
G1 X146.843 Y104.918 E.3816
G1 X146.572 Y104.654 E.01167
G1 X137.466 Y113.76 E.39709
G1 X136.839 Y113.851 E.01951
G1 X146.301 Y104.39 E.41257
G1 X146.03 Y104.126 E.01167
G1 X136.213 Y113.942 E.42806
G1 X135.886 Y113.99 E.01019
G1 X135.614 Y114.542 E.01898
G1 X125.418 Y124.738 E.4446
G1 X125.241 Y124.379 E.01232
G1 X145.759 Y103.862 E.89469
G1 X145.488 Y103.598 E.01167
G1 X125.064 Y124.021 E.89059
G1 X124.888 Y123.663 E.01232
G1 X145.217 Y103.333 E.88648
G1 X144.946 Y103.069 E.01167
G1 X124.711 Y123.304 E.88237
G1 X124.534 Y122.946 E.01232
G1 X144.675 Y102.805 E.87827
G1 X144.404 Y102.541 E.01167
G1 X124.357 Y122.588 E.87416
G1 X124.18 Y122.23 E.01232
G1 X144.133 Y102.277 E.87006
G1 X143.862 Y102.013 E.01167
G1 X124.003 Y121.871 E.86595
G1 X123.827 Y121.513 E.01232
G1 X143.591 Y101.749 E.86185
G1 X143.32 Y101.484 E.01167
G1 X123.65 Y121.155 E.85774
G1 X123.473 Y120.796 E.01232
G1 X143.049 Y101.22 E.85363
G1 X142.778 Y100.956 E.01167
G1 X123.296 Y120.438 E.84953
G1 X123.119 Y120.08 E.01232
G1 X142.507 Y100.692 E.84542
G1 X142.236 Y100.428 E.01167
G1 X122.942 Y119.721 E.84132
G1 X122.766 Y119.363 E.01232
G1 X141.965 Y100.164 E.83721
G1 X141.694 Y99.9 E.01167
G1 X122.589 Y119.005 E.83311
G1 X122.412 Y118.647 E.01232
G1 X141.423 Y99.635 E.829
G1 X141.152 Y99.371 E.01167
G1 X122.235 Y118.288 E.82489
G1 X122.058 Y117.93 E.01232
G1 X140.881 Y99.107 E.82079
G1 X140.76 Y98.989 E.00521
G1 X140.822 Y98.632 E.01119
G1 X121.881 Y117.572 E.8259
G1 X121.705 Y117.213 E.01232
G1 X140.932 Y97.986 E.83844
G1 X141.043 Y97.34 E.02021
G1 X121.528 Y116.855 E.85098
G1 X121.351 Y116.497 E.01232
G1 X141.154 Y96.694 E.86353
G1 X141.265 Y96.048 E.02021
G1 X121.174 Y116.139 E.87607
G1 X120.997 Y115.78 E.01232
G1 X141.376 Y95.402 E.88861
G1 X141.486 Y94.756 E.02021
G1 X120.82 Y115.422 E.90115
G1 X120.644 Y115.064 E.01232
G1 X141.597 Y94.11 E.91369
G1 X141.708 Y93.464 E.02021
G1 X120.467 Y114.705 E.92623
G1 X120.29 Y114.347 E.01232
G1 X141.819 Y92.818 E.93878
G1 X141.929 Y92.172 E.02021
G1 X120.112 Y113.99 E.95135
G1 X119.645 Y113.922 E.01456
G1 X142.04 Y91.527 E.97656
G1 X142.151 Y90.881 E.02021
G1 X119.178 Y113.854 E1.00176
G1 X118.711 Y113.786 E.01456
G1 X142.262 Y90.235 E1.02697
G1 X142.373 Y89.589 E.02021
G1 X118.243 Y113.718 E1.05217
G1 X117.776 Y113.65 E.01456
G1 X142.483 Y88.943 E1.07738
G1 X142.594 Y88.297 E.02021
G1 X117.309 Y113.582 E1.10258
G1 X116.842 Y113.514 E.01456
G1 X142.705 Y87.651 E1.12779
G1 X142.816 Y87.005 E.02021
G1 X116.374 Y113.446 E1.15299
G1 X115.907 Y113.379 E.01456
G1 X142.926 Y86.359 E1.1782
G1 X143.037 Y85.713 E.02021
G1 X115.44 Y113.311 E1.2034
G1 X114.973 Y113.243 E.01456
G1 X143.148 Y85.068 E1.22861
G1 X143.259 Y84.422 E.02021
G1 X114.506 Y113.175 E1.25381
G1 X114.038 Y113.107 E.01456
G1 X143.37 Y83.776 E1.27902
G1 X143.48 Y83.13 E.02021
G1 X113.571 Y113.039 E1.30422
G1 X113.104 Y112.971 E.01456
G1 X143.591 Y82.484 E1.32943
G1 X143.702 Y81.838 E.02021
G1 X112.637 Y112.903 E1.35463
M73 P7 R123
G1 X112.169 Y112.835 E.01456
G1 X143.364 Y81.641 E1.36026
G1 X142.235 Y82.234 E.03931
G1 X111.702 Y112.768 E1.33143
G1 X111.235 Y112.7 E.01456
G1 X141.107 Y82.827 E1.3026
G1 X139.979 Y83.421 E.0393
G1 X110.768 Y112.632 E1.27378
G1 X110.3 Y112.564 E.01456
G1 X138.85 Y84.014 E1.24495
G1 X137.722 Y84.607 E.03931
G1 X109.833 Y112.496 E1.21612
G1 X109.366 Y112.428 E.01456
G1 X136.594 Y85.2 E1.18729
G1 X135.466 Y85.793 E.03931
G1 X108.899 Y112.36 E1.15847
G1 X108.432 Y112.292 E.01456
G1 X134.337 Y86.387 E1.12964
G1 X133.209 Y86.98 E.03931
G1 X107.964 Y112.224 E1.10081
G1 X107.497 Y112.157 E.01456
G1 X132.081 Y87.573 E1.07199
G1 X130.952 Y88.166 E.03931
G1 X107.03 Y112.089 E1.04316
G1 X106.563 Y112.021 E.01456
G1 X129.824 Y88.759 E1.01433
G1 X128.696 Y89.353 E.03931
G1 X106.095 Y111.953 E.9855
G1 X105.628 Y111.885 E.01456
G1 X127.865 Y89.648 E.96968
G1 X127.515 Y89.463 E.01222
G1 X105.161 Y111.817 E.97476
G1 X104.694 Y111.749 E.01456
G1 X127.164 Y89.279 E.97984
G1 X126.813 Y89.094 E.01222
G1 X104.226 Y111.681 E.98492
G1 X103.759 Y111.613 E.01456
G1 X126.463 Y88.91 E.99
G1 X126.112 Y88.726 E.01222
G1 X103.292 Y111.545 E.99508
G1 X102.825 Y111.478 E.01456
G1 X125.761 Y88.541 E1.00016
G1 X125.41 Y88.357 E.01222
G1 X115.172 Y98.595 E.44645
G1 X115.094 Y98.138 E.01429
G1 X125.06 Y88.172 E.43457
G1 X124.709 Y87.988 E.01222
G1 X115.015 Y97.682 E.42269
G1 X114.937 Y97.225 E.01429
G1 X124.358 Y87.804 E.41081
M73 P7 R122
G1 X124.007 Y87.619 E.01222
G1 X114.859 Y96.768 E.39894
G1 X114.78 Y96.311 E.01429
G1 X123.657 Y87.435 E.38706
G1 X123.306 Y87.25 E.01222
G1 X114.702 Y95.854 E.37518
G1 X114.624 Y95.398 E.01429
G1 X122.955 Y87.066 E.3633
G1 X122.605 Y86.882 E.01222
G1 X114.545 Y94.941 E.35143
G1 X114.467 Y94.484 E.01429
G1 X122.254 Y86.697 E.33955
G1 X121.903 Y86.513 E.01222
G1 X114.389 Y94.027 E.32767
G1 X114.31 Y93.571 E.01429
G1 X121.552 Y86.329 E.31579
G1 X121.202 Y86.144 E.01222
G1 X114.232 Y93.114 E.30391
G1 X114.154 Y92.657 E.01429
G1 X120.851 Y85.96 E.29204
G1 X120.5 Y85.775 E.01222
G1 X114.075 Y92.2 E.28016
G1 X113.997 Y91.743 E.01429
G1 X120.149 Y85.591 E.26828
G1 X119.799 Y85.407 E.01222
G1 X113.919 Y91.287 E.2564
G1 X113.84 Y90.83 E.01429
G1 X119.448 Y85.222 E.24453
G1 X119.097 Y85.038 E.01222
G1 X113.762 Y90.373 E.23265
G1 X113.684 Y89.916 E.01429
G1 X118.746 Y84.853 E.22077
G1 X118.396 Y84.669 E.01222
G1 X113.605 Y89.459 E.20889
G1 X113.527 Y89.003 E.01429
G1 X118.045 Y84.485 E.19702
G1 X117.694 Y84.3 E.01222
G1 X113.449 Y88.546 E.18514
G1 X113.37 Y88.089 E.01429
G1 X117.344 Y84.116 E.17326
G1 X116.993 Y83.931 E.01222
G1 X113.292 Y87.632 E.16138
G1 X113.214 Y87.176 E.01429
G1 X116.642 Y83.747 E.1495
G1 X116.291 Y83.563 E.01222
G1 X113.135 Y86.719 E.13763
G1 X113.057 Y86.262 E.01429
G1 X115.941 Y83.378 E.12575
G1 X115.59 Y83.194 E.01222
G1 X112.978 Y85.805 E.11387
G1 X112.9 Y85.348 E.01429
G1 X115.239 Y83.009 E.10199
G1 X114.888 Y82.825 E.01222
G1 X112.822 Y84.892 E.09012
G1 X112.743 Y84.435 E.01429
G1 X114.538 Y82.641 E.07824
G1 X114.187 Y82.456 E.01222
G1 X112.665 Y83.978 E.06636
G1 X112.587 Y83.521 E.01429
G1 X113.836 Y82.272 E.05448
G1 X113.485 Y82.088 E.01222
G1 X112.508 Y83.065 E.0426
G1 X112.43 Y82.608 E.01429
G1 X113.135 Y81.903 E.03073
G1 X112.784 Y81.719 E.01222
G1 X112.352 Y82.151 E.01885
G1 X112.273 Y81.694 E.01429
G1 X112.559 Y81.409 E.01245
; WIPE_START
G1 X112.273 Y81.694 E-.15344
G1 X112.352 Y82.151 E-.17611
G1 X112.784 Y81.719 E-.2323
G1 X113.135 Y81.903 E-.15057
G1 X113.046 Y81.992 E-.04757
; WIPE_END
G1 E-.04 F2400
G1 X115.154 Y89.327 Z.8 F20000
G1 X125.468 Y125.223 Z.8
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X135.092 Y115.598 E.41967
G1 X134.571 Y116.655 E.03633
G1 X125.772 Y125.454 E.3837
G1 X125.949 Y125.813 E.01232
G1 X134.05 Y117.712 E.35325
G1 X133.528 Y118.768 E.03633
G1 X126.125 Y126.171 E.3228
G1 X126.302 Y126.529 E.01232
G1 X133.007 Y119.825 E.29235
G1 X132.485 Y120.881 E.03633
G1 X126.479 Y126.887 E.2619
G1 X126.656 Y127.246 E.01232
G1 X131.964 Y121.938 E.23145
G1 X131.442 Y122.994 E.03633
G1 X126.833 Y127.604 E.20101
G1 X127.01 Y127.962 E.01232
G1 X130.921 Y124.051 E.17056
G1 X130.399 Y125.108 E.03633
G1 X127.186 Y128.321 E.14011
G1 X127.363 Y128.679 E.01232
G1 X129.878 Y126.164 E.10966
G1 X129.356 Y127.221 E.03633
G1 X127.54 Y129.037 E.07921
G1 X127.717 Y129.395 E.01232
G1 X128.835 Y128.277 E.04876
G1 X128.314 Y129.334 E.03633
G1 X127.767 Y129.88 E.02384
; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X128.314 Y129.334 E-.29375
G1 X128.835 Y128.277 E-.44773
G1 X128.801 Y128.312 E-.01852
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 3/500
; update layer progress
M73 L3
M991 S0 P2 ;notify layer change
G17
G3 Z.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.314 Y98.082
G1 Z.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.02594
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.324 Y98.022 E.58269
G1 X141.684 Y98.332 F20000
G1 F2400
G1 X141.619 Y98.71 E.01273
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.694 Y98.273 E.61616
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.05 Y98.514 E.60062
; WIPE_START
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
G1 X143.646 Y92.283 Z1 F20000
G1 X143.874 Y81.841 Z1
G1 Z.6
G1 E.8 F2400
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42131
G1 F2400
G1 X143.567 Y81.534 E.01338
G1 X143.216 Y81.719 E.01222
G1 X143.648 Y82.151 E.01885
G1 X143.57 Y82.608 E.01429
G1 X142.865 Y81.903 E.03073
G1 X142.515 Y82.088 E.01222
G1 X143.492 Y83.065 E.04261
G1 X143.413 Y83.521 E.01429
G1 X142.164 Y82.272 E.05448
G1 X141.813 Y82.456 E.01222
G1 X143.335 Y83.978 E.06636
G1 X143.257 Y84.435 E.01429
G1 X141.462 Y82.641 E.07824
G1 X141.112 Y82.825 E.01222
G1 X143.178 Y84.892 E.09012
G1 X143.1 Y85.349 E.01429
G1 X140.761 Y83.01 E.10199
G1 X140.41 Y83.194 E.01222
G1 X143.022 Y85.805 E.11387
G1 X142.943 Y86.262 E.01429
G1 X140.059 Y83.378 E.12575
G1 X139.709 Y83.563 E.01222
G1 X142.865 Y86.719 E.13763
G1 X142.786 Y87.176 E.01429
G1 X139.358 Y83.747 E.14951
G1 X139.007 Y83.931 E.01222
G1 X142.708 Y87.632 E.16138
G1 X142.63 Y88.089 E.01429
G1 X138.656 Y84.116 E.17326
G1 X138.306 Y84.3 E.01222
G1 X142.551 Y88.546 E.18514
G1 X142.473 Y89.003 E.01429
G1 X137.955 Y84.485 E.19702
G1 X137.604 Y84.669 E.01222
G1 X142.395 Y89.46 E.20889
G1 X142.316 Y89.916 E.01429
G1 X137.254 Y84.853 E.22077
G1 X136.903 Y85.038 E.01222
G1 X142.238 Y90.373 E.23265
G1 X142.16 Y90.83 E.01429
G1 X136.552 Y85.222 E.24453
G1 X136.201 Y85.407 E.01222
G1 X142.081 Y91.287 E.2564
G1 X142.003 Y91.743 E.01429
G1 X135.851 Y85.591 E.26828
G1 X135.5 Y85.775 E.01222
G1 X141.925 Y92.2 E.28016
G1 X141.846 Y92.657 E.01429
G1 X135.149 Y85.96 E.29204
G1 X134.798 Y86.144 E.01222
G1 X141.768 Y93.114 E.30392
G1 X141.69 Y93.571 E.01429
G1 X134.448 Y86.329 E.31579
G1 X134.097 Y86.513 E.01222
G1 X141.611 Y94.027 E.32767
G1 X141.533 Y94.484 E.01429
G1 X133.746 Y86.697 E.33955
G1 X133.395 Y86.882 E.01222
G1 X141.455 Y94.941 E.35143
G1 X141.376 Y95.398 E.01429
G1 X133.045 Y87.066 E.3633
G1 X132.694 Y87.251 E.01222
G1 X141.298 Y95.854 E.37518
G1 X141.22 Y96.311 E.01429
G1 X132.343 Y87.435 E.38706
G1 X131.993 Y87.619 E.01222
G1 X141.141 Y96.768 E.39894
G1 X141.063 Y97.225 E.01429
G1 X131.642 Y87.804 E.41082
G1 X131.291 Y87.988 E.01222
G1 X140.985 Y97.682 E.42269
G1 X140.906 Y98.138 E.01429
G1 X130.94 Y88.172 E.43457
G1 X130.59 Y88.357 E.01222
G1 X140.828 Y98.595 E.44645
G1 X140.76 Y98.989 E.01233
G1 X153.521 Y111.427 E.54945
G1 X153.175 Y111.478 E.01076
G1 X130.239 Y88.541 E1.00016
G1 X129.888 Y88.726 E.01222
G1 X152.708 Y111.545 E.99508
G1 X152.241 Y111.613 E.01456
G1 X129.537 Y88.91 E.99
G1 X129.187 Y89.094 E.01222
G1 X151.773 Y111.681 E.98492
G1 X151.306 Y111.749 E.01456
G1 X128.836 Y89.279 E.97984
G1 X128.485 Y89.463 E.01222
G1 X150.839 Y111.817 E.97476
G1 X150.372 Y111.885 E.01456
G1 X128.134 Y89.648 E.96968
G1 X128 Y89.718 E.00468
G1 X127.304 Y89.353 E.02424
G1 X149.905 Y111.953 E.98551
G1 X149.437 Y112.021 E.01456
G1 X126.176 Y88.759 E1.01433
G1 X125.048 Y88.166 E.03931
G1 X148.97 Y112.089 E1.04316
G1 X148.503 Y112.157 E.01456
G1 X123.919 Y87.573 E1.07199
G1 X122.791 Y86.98 E.03931
G1 X148.036 Y112.224 E1.10081
G1 X147.568 Y112.292 E.01456
G1 X121.663 Y86.387 E1.12964
G1 X120.534 Y85.793 E.03931
G1 X147.101 Y112.36 E1.15847
G1 X146.634 Y112.428 E.01456
G1 X119.406 Y85.2 E1.1873
G1 X118.278 Y84.607 E.03931
G1 X146.167 Y112.496 E1.21612
G1 X145.699 Y112.564 E.01456
G1 X117.149 Y84.014 E1.24495
G1 X116.021 Y83.421 E.03931
G1 X145.232 Y112.632 E1.27378
G1 X144.765 Y112.7 E.01456
G1 X114.893 Y82.827 E1.3026
G1 X113.764 Y82.234 E.03931
G1 X144.298 Y112.768 E1.33143
G1 X143.831 Y112.835 E.01456
G1 X112.636 Y81.641 E1.36026
G1 X112.227 Y81.426 E.01424
G1 X112.298 Y81.838 E.01289
G1 X143.363 Y112.903 E1.35463
G1 X142.896 Y112.971 E.01456
G1 X112.409 Y82.484 E1.32942
G1 X112.52 Y83.13 E.02021
G1 X142.429 Y113.039 E1.30422
G1 X141.962 Y113.107 E.01456
G1 X112.63 Y83.776 E1.27901
G1 X112.741 Y84.422 E.02021
G1 X141.494 Y113.175 E1.25381
G1 X141.027 Y113.243 E.01456
G1 X112.852 Y85.068 E1.2286
G1 X112.963 Y85.714 E.02021
G1 X140.56 Y113.311 E1.2034
G1 X140.093 Y113.379 E.01456
G1 X113.074 Y86.359 E1.17819
G1 X113.184 Y87.005 E.02021
G1 X139.625 Y113.446 E1.15299
M73 P8 R122
G1 X139.158 Y113.514 E.01456
G1 X113.295 Y87.651 E1.12778
G1 X113.406 Y88.297 E.02021
G1 X138.691 Y113.582 E1.10258
G1 X138.224 Y113.65 E.01456
M73 P8 R121
G1 X113.517 Y88.943 E1.07737
G1 X113.627 Y89.589 E.02021
G1 X137.757 Y113.718 E1.05217
G1 X137.289 Y113.786 E.01456
G1 X113.738 Y90.235 E1.02697
G1 X113.849 Y90.881 E.02021
G1 X136.822 Y113.854 E1.00176
G1 X136.355 Y113.922 E.01456
G1 X113.96 Y91.527 E.97656
G1 X114.071 Y92.173 E.02021
G1 X135.888 Y113.99 E.95135
G1 X135.71 Y114.347 E.01231
G1 X114.181 Y92.818 E.93877
G1 X114.292 Y93.464 E.02021
G1 X135.533 Y114.705 E.92623
G1 X135.356 Y115.064 E.01232
G1 X114.403 Y94.11 E.91369
G1 X114.514 Y94.756 E.02021
G1 X135.179 Y115.422 E.90115
G1 X135.003 Y115.78 E.01232
G1 X114.624 Y95.402 E.88861
G1 X114.735 Y96.048 E.02021
G1 X134.826 Y116.139 E.87607
G1 X134.649 Y116.497 E.01232
G1 X114.846 Y96.694 E.86352
G1 X114.957 Y97.34 E.02021
G1 X134.472 Y116.855 E.85098
G1 X134.295 Y117.213 E.01232
G1 X115.068 Y97.986 E.83844
G1 X115.178 Y98.632 E.02021
G1 X134.119 Y117.572 E.8259
G1 X133.942 Y117.93 E.01232
G1 X115.119 Y99.107 E.82079
G1 X114.848 Y99.371 E.01167
G1 X133.765 Y118.288 E.8249
G1 X133.588 Y118.647 E.01232
G1 X114.577 Y99.635 E.829
G1 X114.306 Y99.9 E.01167
G1 X133.411 Y119.005 E.83311
G1 X133.234 Y119.363 E.01232
G1 X114.035 Y100.164 E.83721
G1 X113.764 Y100.428 E.01167
G1 X133.058 Y119.722 E.84132
G1 X132.881 Y120.08 E.01232
G1 X113.493 Y100.692 E.84542
G1 X113.222 Y100.956 E.01167
G1 X132.704 Y120.438 E.84953
G1 X132.527 Y120.796 E.01232
G1 X112.951 Y101.22 E.85363
G1 X112.68 Y101.484 E.01167
G1 X132.35 Y121.155 E.85774
G1 X132.173 Y121.513 E.01232
G1 X112.409 Y101.749 E.86185
G1 X112.138 Y102.013 E.01167
G1 X131.997 Y121.871 E.86595
G1 X131.82 Y122.23 E.01232
G1 X111.867 Y102.277 E.87006
G1 X111.596 Y102.541 E.01167
G1 X131.643 Y122.588 E.87416
G1 X131.466 Y122.946 E.01232
G1 X111.325 Y102.805 E.87827
G1 X111.054 Y103.069 E.01167
G1 X131.289 Y123.304 E.88237
G1 X131.112 Y123.663 E.01232
G1 X110.783 Y103.333 E.88648
G1 X110.512 Y103.598 E.01167
G1 X130.936 Y124.021 E.89059
G1 X130.759 Y124.379 E.01232
G1 X110.241 Y103.862 E.89469
G1 X109.97 Y104.126 E.01167
G1 X119.787 Y113.942 E.42805
G1 X119.16 Y113.851 E.01951
G1 X109.699 Y104.39 E.41257
G1 X109.428 Y104.654 E.01167
G1 X118.534 Y113.76 E.39708
G1 X117.908 Y113.669 E.01951
G1 X109.157 Y104.918 E.3816
G1 X108.886 Y105.182 E.01167
G1 X117.282 Y113.578 E.36611
G1 X116.656 Y113.487 E.01951
G1 X108.615 Y105.447 E.35063
G1 X108.344 Y105.711 E.01167
G1 X116.03 Y113.396 E.33514
G1 X115.404 Y113.305 E.01951
G1 X108.073 Y105.975 E.31966
G1 X107.802 Y106.239 E.01167
G1 X114.778 Y113.214 E.30417
G1 X114.152 Y113.123 E.01951
G1 X107.531 Y106.503 E.28869
G1 X107.26 Y106.767 E.01167
G1 X113.526 Y113.033 E.2732
G1 X112.899 Y112.942 E.01951
G1 X106.989 Y107.031 E.25772
G1 X106.718 Y107.296 E.01167
G1 X112.273 Y112.851 E.24223
G1 X111.647 Y112.76 E.01951
G1 X106.447 Y107.56 E.22675
G1 X106.176 Y107.824 E.01167
G1 X111.021 Y112.669 E.21126
G1 X110.395 Y112.578 E.01951
G1 X105.905 Y108.088 E.19578
G1 X105.634 Y108.352 E.01167
G1 X109.769 Y112.487 E.18029
G1 X109.143 Y112.396 E.01951
G1 X105.363 Y108.616 E.1648
G1 X105.092 Y108.88 E.01167
G1 X108.517 Y112.305 E.14932
G1 X107.891 Y112.214 E.01951
G1 X104.821 Y109.145 E.13383
G1 X104.55 Y109.409 E.01167
G1 X107.264 Y112.123 E.11835
G1 X106.638 Y112.032 E.01951
G1 X104.279 Y109.673 E.10286
G1 X104.008 Y109.937 E.01167
G1 X106.012 Y111.941 E.08738
G1 X105.386 Y111.85 E.01951
G1 X103.737 Y110.201 E.07189
G1 X103.467 Y110.465 E.01167
G1 X104.76 Y111.759 E.05641
G1 X104.134 Y111.668 E.01951
G1 X103.196 Y110.729 E.04092
G1 X102.925 Y110.994 E.01167
G1 X103.508 Y111.577 E.02544
G1 X102.882 Y111.486 E.01951
G1 X102.534 Y111.138 E.01518
; WIPE_START
G1 X102.882 Y111.486 E-.18712
G1 X103.508 Y111.577 E-.24042
G1 X102.925 Y110.994 E-.31348
G1 X102.96 Y110.959 E-.01899
; WIPE_END
G1 E-.04 F2400
G1 X109.098 Y115.496 Z1 F20000
G1 X127.313 Y128.96 Z1
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X128.106 Y129.754 E.0346
G1 X128.283 Y129.396 E.01232
G1 X127.165 Y128.277 E.04876
G1 X126.644 Y127.221 E.03633
G1 X128.46 Y129.037 E.07921
G1 X128.637 Y128.679 E.01232
G1 X126.122 Y126.164 E.10965
G1 X125.601 Y125.108 E.03633
G1 X128.814 Y128.321 E.1401
G1 X128.99 Y127.962 E.01232
G1 X125.079 Y124.051 E.17055
G1 X124.558 Y122.995 E.03633
G1 X129.167 Y127.604 E.201
G1 X129.344 Y127.246 E.01232
G1 X124.036 Y121.938 E.23145
G1 X123.515 Y120.881 E.03633
G1 X129.521 Y126.887 E.2619
G1 X129.698 Y126.529 E.01232
G1 X122.993 Y119.825 E.29235
G1 X122.472 Y118.768 E.03633
G1 X129.875 Y126.171 E.3228
G1 X130.051 Y125.813 E.01232
G1 X121.951 Y117.712 E.35325
G1 X121.429 Y116.655 E.03633
G1 X130.228 Y125.454 E.3837
G1 X130.405 Y125.096 E.01232
G1 X120.908 Y115.598 E.41415
G1 X120.386 Y114.542 E.03633
G1 X130.709 Y124.864 E.45012
; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X129.294 Y123.45 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 4/500
; update layer progress
M73 L4
M991 S0 P3 ;notify layer change
G17
G3 Z1 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.314 Y98.082
G1 Z.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.02594
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.324 Y98.022 E.58269
G1 X141.684 Y98.332 F20000
G1 F2400
G1 X141.619 Y98.71 E.01273
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.694 Y98.273 E.61616
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.05 Y98.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 5/500
; update layer progress
M73 L5
M991 S0 P4 ;notify layer change
G17
G3 Z1.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.314 Y98.082
G1 Z1
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.02594
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
M73 P8 R120
G1 X144.293 Y80.709 E.61062
G1 X141.324 Y98.022 E.58269
G1 X141.684 Y98.332 F20000
G1 F2400
G1 X141.619 Y98.71 E.01273
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.694 Y98.273 E.61616
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.05 Y98.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 6/500
; update layer progress
M73 L6
M991 S0 P5 ;notify layer change
G17
G3 Z1.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z1.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60387
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
M73 P9 R120
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60247
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.05 Y98.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 7/500
; update layer progress
M73 L7
M991 S0 P6 ;notify layer change
G17
G3 Z1.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z1.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60387
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.05 Y98.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 8/500
; update layer progress
M73 L8
M991 S0 P7 ;notify layer change
G17
G3 Z1.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.314 Y98.082
G1 Z1.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.02594
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.324 Y98.022 E.58269
G1 X141.684 Y98.332 F20000
G1 F2400
G1 X141.619 Y98.71 E.01273
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.694 Y98.273 E.61616
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.05 Y98.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 9/500
; update layer progress
M73 L9
M991 S0 P8 ;notify layer change
G17
G3 Z2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z1.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60387
G1 X141.631 Y98.641 F20000
G1 F2400
M73 P9 R119
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.05 Y98.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 10/500
; update layer progress
M73 L10
M991 S0 P9 ;notify layer change
G17
G3 Z2.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60387
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60247
G1 X128 Y88.373 E.60247
G1 X145.355 Y79.249 E.60246
G1 X142.05 Y98.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 11/500
; update layer progress
M73 L11
M991 S0 P10 ;notify layer change
G17
G3 Z2.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.314 Y98.082
G1 Z2.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.02594
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.324 Y98.022 E.58269
G1 X141.684 Y98.332 F20000
G1 F2400
G1 X141.619 Y98.71 E.01273
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.694 Y98.273 E.61616
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
M73 P10 R119
G1 X145.355 Y79.249 E.60246
G1 X142.05 Y98.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 2.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 12/500
; update layer progress
M73 L12
M991 S0 P11 ;notify layer change
G17
G3 Z2.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z2.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.05 Y98.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 2.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 13/500
; update layer progress
M73 L13
M991 S0 P12 ;notify layer change
G17
G3 Z2.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z2.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
M73 P10 R118
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.342 Y79.32 E.00223
G1 X142.05 Y98.514 E.59839
; CHANGE_LAYER
; Z_HEIGHT: 2.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 14/500
; update layer progress
M73 L14
M991 S0 P13 ;notify layer change
G17
G3 Z3 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z2.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60387
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.336 Y79.359 E.00345
G1 X142.05 Y98.514 E.59717
; CHANGE_LAYER
; Z_HEIGHT: 3
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 15/500
; update layer progress
M73 L15
M991 S0 P14 ;notify layer change
G17
G3 Z3.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z3
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.329 Y79.399 E.00468
G1 X142.05 Y98.514 E.59594
; CHANGE_LAYER
; Z_HEIGHT: 3.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 16/500
; update layer progress
M73 L16
M991 S0 P15 ;notify layer change
G17
G3 Z3.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z3.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60387
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.322 Y79.438 E.0059
G1 X142.05 Y98.514 E.59472
; CHANGE_LAYER
; Z_HEIGHT: 3.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 17/500
; update layer progress
M73 L17
M991 S0 P16 ;notify layer change
G17
G3 Z3.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z3.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
M73 P11 R118
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
M73 P11 R117
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.05 Y98.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 3.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 18/500
; update layer progress
M73 L18
M991 S0 P17 ;notify layer change
G17
G3 Z3.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z3.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.309 Y79.516 E.00835
G1 X142.05 Y98.514 E.59227
; CHANGE_LAYER
; Z_HEIGHT: 3.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 19/500
; update layer progress
M73 L19
M991 S0 P18 ;notify layer change
G17
G3 Z4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z3.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60387
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.302 Y79.556 E.00958
G1 X142.05 Y98.514 E.59105
; CHANGE_LAYER
; Z_HEIGHT: 4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 20/500
; update layer progress
M73 L20
M991 S0 P19 ;notify layer change
G17
G3 Z4.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.295 Y79.595 E.0108
G1 X142.05 Y98.514 E.58982
; CHANGE_LAYER
; Z_HEIGHT: 4.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 21/500
; update layer progress
M73 L21
M991 S0 P20 ;notify layer change
G17
G3 Z4.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z4.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60387
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
M73 P11 R116
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.289 Y79.634 E.01202
G1 X142.05 Y98.514 E.5886
; CHANGE_LAYER
; Z_HEIGHT: 4.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 22/500
; update layer progress
M73 L22
M991 S0 P21 ;notify layer change
G17
G3 Z4.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z4.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
M73 P12 R116
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.282 Y79.674 E.01325
G1 X142.05 Y98.514 E.58737
; CHANGE_LAYER
; Z_HEIGHT: 4.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 23/500
; update layer progress
M73 L23
M991 S0 P22 ;notify layer change
G17
G3 Z4.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z4.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.275 Y79.713 E.01447
G1 X142.05 Y98.514 E.58615
; CHANGE_LAYER
; Z_HEIGHT: 4.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 24/500
; update layer progress
M73 L24
M991 S0 P23 ;notify layer change
G17
G3 Z5 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z4.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.268 Y79.752 E.0157
G1 X142.05 Y98.514 E.58492
; CHANGE_LAYER
; Z_HEIGHT: 5
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 25/500
; update layer progress
M73 L25
M991 S0 P24 ;notify layer change
G17
G3 Z5.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z5
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
M73 P12 R115
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.262 Y79.791 E.01692
G1 X142.05 Y98.514 E.5837
; CHANGE_LAYER
; Z_HEIGHT: 5.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 26/500
; update layer progress
M73 L26
M991 S0 P25 ;notify layer change
G17
G3 Z5.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z5.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.255 Y79.831 E.01815
G1 X142.05 Y98.514 E.58248
; CHANGE_LAYER
; Z_HEIGHT: 5.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 27/500
; update layer progress
M73 L27
M991 S0 P26 ;notify layer change
G17
G3 Z5.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z5.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.248 Y79.87 E.01937
G1 X142.05 Y98.514 E.58125
; CHANGE_LAYER
; Z_HEIGHT: 5.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 28/500
; update layer progress
M73 L28
M991 S0 P27 ;notify layer change
G17
G3 Z5.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z5.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
M73 P13 R115
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.241 Y79.909 E.02059
G1 X142.05 Y98.514 E.58003
; CHANGE_LAYER
; Z_HEIGHT: 5.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 29/500
; update layer progress
M73 L29
M991 S0 P28 ;notify layer change
G17
G3 Z6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z5.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
M73 P13 R114
G1 X145.235 Y79.948 E.02182
G1 X142.05 Y98.514 E.5788
; CHANGE_LAYER
; Z_HEIGHT: 6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 30/500
; update layer progress
M73 L30
M991 S0 P29 ;notify layer change
G17
G3 Z6.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.228 Y79.988 E.02304
G1 X142.05 Y98.514 E.57758
; CHANGE_LAYER
; Z_HEIGHT: 6.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 31/500
; update layer progress
M73 L31
M991 S0 P30 ;notify layer change
G17
G3 Z6.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z6.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.221 Y80.027 E.02427
G1 X142.05 Y98.514 E.57635
; CHANGE_LAYER
; Z_HEIGHT: 6.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 32/500
; update layer progress
M73 L32
M991 S0 P31 ;notify layer change
G17
G3 Z6.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z6.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.214 Y80.066 E.02549
G1 X142.05 Y98.514 E.57513
; CHANGE_LAYER
; Z_HEIGHT: 6.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 33/500
; update layer progress
M73 L33
M991 S0 P32 ;notify layer change
G17
G3 Z6.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z6.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
M73 P14 R114
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.208 Y80.106 E.02672
G1 X142.05 Y98.514 E.57391
; CHANGE_LAYER
; Z_HEIGHT: 6.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
M73 P14 R113
G1 E-.04 F2400
; layer num/total_layer_count: 34/500
; update layer progress
M73 L34
M991 S0 P33 ;notify layer change
G17
G3 Z7 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z6.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.201 Y80.145 E.02794
G1 X142.05 Y98.514 E.57268
; CHANGE_LAYER
; Z_HEIGHT: 7
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 35/500
; update layer progress
M73 L35
M991 S0 P34 ;notify layer change
G17
G3 Z7.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z7
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.194 Y80.184 E.02916
G1 X142.05 Y98.514 E.57146
; CHANGE_LAYER
; Z_HEIGHT: 7.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 36/500
; update layer progress
M73 L36
M991 S0 P35 ;notify layer change
G17
G3 Z7.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z7.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.187 Y80.223 E.03039
G1 X142.05 Y98.514 E.57023
; CHANGE_LAYER
; Z_HEIGHT: 7.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 37/500
; update layer progress
M73 L37
M991 S0 P36 ;notify layer change
G17
G3 Z7.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z7.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.181 Y80.263 E.03161
G1 X142.05 Y98.514 E.56901
; CHANGE_LAYER
; Z_HEIGHT: 7.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 38/500
; update layer progress
M73 L38
M991 S0 P37 ;notify layer change
G17
G3 Z7.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z7.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60585
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
M73 P14 R112
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.182 Y98.852 E.61062
G1 X141.241 Y98.911 E.00278
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.174 Y80.302 E.03284
G1 X142.05 Y98.514 E.56778
; CHANGE_LAYER
; Z_HEIGHT: 7.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 39/500
; update layer progress
M73 L39
M991 S0 P38 ;notify layer change
G17
G3 Z8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z7.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
M73 P15 R112
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60387
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.781 Y80.275 E.01042
G1 X141.641 Y98.582 E.61613
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.167 Y80.341 E.03406
G1 X142.05 Y98.514 E.56656
; CHANGE_LAYER
; Z_HEIGHT: 8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 40/500
; update layer progress
M73 L40
M991 S0 P39 ;notify layer change
G17
G3 Z8.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60585
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.182 Y98.852 E.61062
G1 X141.241 Y98.911 E.00278
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.161 Y80.38 E.03529
G1 X142.05 Y98.514 E.56534
; CHANGE_LAYER
; Z_HEIGHT: 8.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 41/500
; update layer progress
M73 L41
M991 S0 P40 ;notify layer change
G17
G3 Z8.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z8.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.154 Y80.42 E.03651
G1 X142.05 Y98.514 E.56411
; CHANGE_LAYER
; Z_HEIGHT: 8.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 42/500
; update layer progress
M73 L42
M991 S0 P41 ;notify layer change
G17
G3 Z8.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z8.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
M73 P15 R111
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.147 Y80.459 E.03773
G1 X142.05 Y98.514 E.56289
; CHANGE_LAYER
; Z_HEIGHT: 8.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 43/500
; update layer progress
M73 L43
M991 S0 P42 ;notify layer change
G17
G3 Z8.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z8.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60585
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.182 Y98.852 E.61062
G1 X141.241 Y98.911 E.00278
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.14 Y80.498 E.03896
G1 X142.05 Y98.514 E.56166
; CHANGE_LAYER
; Z_HEIGHT: 8.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 44/500
; update layer progress
M73 L44
M991 S0 P43 ;notify layer change
G17
G3 Z9 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z8.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M73 P16 R111
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.134 Y80.538 E.04018
G1 X142.05 Y98.514 E.56044
; CHANGE_LAYER
; Z_HEIGHT: 9
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 45/500
; update layer progress
M73 L45
M991 S0 P44 ;notify layer change
G17
G3 Z9.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z9
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60585
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.182 Y98.852 E.61062
G1 X141.241 Y98.911 E.00278
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.127 Y80.577 E.04141
G1 X142.05 Y98.514 E.55921
; CHANGE_LAYER
; Z_HEIGHT: 9.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 46/500
; update layer progress
M73 L46
M991 S0 P45 ;notify layer change
G17
G3 Z9.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z9.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
M73 P16 R110
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.12 Y80.616 E.04263
G1 X142.05 Y98.514 E.55799
; CHANGE_LAYER
; Z_HEIGHT: 9.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 47/500
; update layer progress
M73 L47
M991 S0 P46 ;notify layer change
G17
G3 Z9.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z9.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60585
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.182 Y98.852 E.61062
G1 X141.241 Y98.911 E.00278
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.113 Y80.655 E.04386
G1 X142.05 Y98.514 E.55677
; CHANGE_LAYER
; Z_HEIGHT: 9.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 48/500
; update layer progress
M73 L48
M991 S0 P47 ;notify layer change
G17
G3 Z9.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z9.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60585
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.182 Y98.852 E.61062
G1 X141.241 Y98.911 E.00278
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.107 Y80.695 E.04508
G1 X142.05 Y98.514 E.55554
; CHANGE_LAYER
; Z_HEIGHT: 9.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 49/500
; update layer progress
M73 L49
M991 S0 P48 ;notify layer change
G17
G3 Z10 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z9.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.1 Y80.734 E.0463
G1 X142.05 Y98.514 E.55432
; CHANGE_LAYER
; Z_HEIGHT: 10
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 50/500
; update layer progress
M73 L50
M991 S0 P49 ;notify layer change
G17
G3 Z10.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
M73 P17 R110
G1 Z10
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
M73 P17 R109
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.707 Y80.707 E.02496
G1 X141.641 Y98.582 E.6016
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.093 Y80.773 E.04753
G1 X142.05 Y98.514 E.55309
; CHANGE_LAYER
; Z_HEIGHT: 10.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 51/500
; update layer progress
M73 L51
M991 S0 P50 ;notify layer change
G17
G3 Z10.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z10.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.086 Y80.812 E.04875
G1 X142.05 Y98.514 E.55187
; CHANGE_LAYER
; Z_HEIGHT: 10.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 52/500
; update layer progress
M73 L52
M991 S0 P51 ;notify layer change
G17
G3 Z10.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z10.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.08 Y80.852 E.04998
G1 X142.05 Y98.514 E.55064
; CHANGE_LAYER
; Z_HEIGHT: 10.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 53/500
; update layer progress
M73 L53
M991 S0 P52 ;notify layer change
G17
G3 Z10.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z10.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60585
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.182 Y98.852 E.61062
G1 X141.241 Y98.911 E.00278
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.073 Y80.891 E.0512
G1 X142.05 Y98.514 E.54942
; CHANGE_LAYER
; Z_HEIGHT: 10.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 54/500
; update layer progress
M73 L54
M991 S0 P53 ;notify layer change
G17
G3 Z11 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z10.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M73 P17 R108
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.066 Y80.93 E.05243
G1 X142.05 Y98.514 E.5482
; CHANGE_LAYER
; Z_HEIGHT: 11
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 55/500
; update layer progress
M73 L55
M991 S0 P54 ;notify layer change
G17
G3 Z11.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z11
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60585
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.182 Y98.852 E.61062
G1 X141.241 Y98.911 E.00278
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
M73 P18 R108
G1 X144.673 Y80.903 E.03157
G1 X141.641 Y98.582 E.59499
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.06 Y80.969 E.05365
G1 X142.05 Y98.514 E.54697
; CHANGE_LAYER
; Z_HEIGHT: 11.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 56/500
; update layer progress
M73 L56
M991 S0 P55 ;notify layer change
G17
G3 Z11.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z11.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.053 Y81.009 E.05487
G1 X142.05 Y98.514 E.54575
; CHANGE_LAYER
; Z_HEIGHT: 11.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 57/500
; update layer progress
M73 L57
M991 S0 P56 ;notify layer change
G17
G3 Z11.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z11.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.66 Y80.982 E.03421
G1 X141.641 Y98.582 E.59234
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.046 Y81.048 E.0561
G1 X142.05 Y98.514 E.54452
; CHANGE_LAYER
; Z_HEIGHT: 11.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 58/500
; update layer progress
M73 L58
M991 S0 P57 ;notify layer change
G17
G3 Z11.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z11.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
M73 P18 R107
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.039 Y81.087 E.05732
G1 X142.05 Y98.514 E.5433
; CHANGE_LAYER
; Z_HEIGHT: 11.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 59/500
; update layer progress
M73 L59
M991 S0 P58 ;notify layer change
G17
G3 Z12 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z11.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.646 Y81.06 E.03685
G1 X141.641 Y98.582 E.5897
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.033 Y81.127 E.05855
G1 X142.05 Y98.514 E.54207
; CHANGE_LAYER
; Z_HEIGHT: 12
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 60/500
; update layer progress
M73 L60
M991 S0 P59 ;notify layer change
G17
G3 Z12.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z12
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.026 Y81.166 E.05977
G1 X142.05 Y98.514 E.54085
; CHANGE_LAYER
; Z_HEIGHT: 12.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
M73 P19 R107
G1 E-.04 F2400
; layer num/total_layer_count: 61/500
; update layer progress
M73 L61
M991 S0 P60 ;notify layer change
G17
G3 Z12.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z12.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X144.231 Y81.07 E.01214
G1 X141.216 Y98.652 E.59173
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.633 Y81.139 E.0395
G1 X141.641 Y98.582 E.58706
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.019 Y81.205 E.061
G1 X142.05 Y98.514 E.53963
; CHANGE_LAYER
; Z_HEIGHT: 12.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 62/500
; update layer progress
M73 L62
M991 S0 P61 ;notify layer change
G17
G3 Z12.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z12.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60585
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.182 Y98.852 E.61062
G1 X141.241 Y98.911 E.00278
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
M73 P19 R106
G1 X145.355 Y79.249 E.60246
G1 X145.012 Y81.244 E.06222
G1 X142.05 Y98.514 E.5384
; CHANGE_LAYER
; Z_HEIGHT: 12.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 63/500
; update layer progress
M73 L63
M991 S0 P62 ;notify layer change
G17
G3 Z12.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z12.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.619 Y81.217 E.04214
G1 X141.641 Y98.582 E.58441
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X145.006 Y81.284 E.06344
G1 X142.05 Y98.514 E.53718
; CHANGE_LAYER
; Z_HEIGHT: 12.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 64/500
; update layer progress
M73 L64
M991 S0 P63 ;notify layer change
G17
G3 Z13 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z12.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60585
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.182 Y98.852 E.61062
G1 X141.241 Y98.911 E.00278
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.999 Y81.323 E.06467
G1 X142.05 Y98.514 E.53595
; CHANGE_LAYER
; Z_HEIGHT: 13
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 65/500
; update layer progress
M73 L65
M991 S0 P64 ;notify layer change
G17
G3 Z13.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z13
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.992 Y81.362 E.06589
G1 X142.05 Y98.514 E.53473
; CHANGE_LAYER
; Z_HEIGHT: 13.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 66/500
; update layer progress
M73 L66
M991 S0 P65 ;notify layer change
G17
G3 Z13.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z13.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
M73 P20 R106
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.599 Y81.335 E.0461
G1 X141.641 Y98.582 E.58045
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.985 Y81.401 E.06712
G1 X142.05 Y98.514 E.5335
; CHANGE_LAYER
; Z_HEIGHT: 13.4
; LAYER_HEIGHT: 0.2
; WIPE_START
M73 P20 R105
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 67/500
; update layer progress
M73 L67
M991 S0 P66 ;notify layer change
G17
G3 Z13.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z13.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.979 Y81.441 E.06834
G1 X142.05 Y98.514 E.53228
; CHANGE_LAYER
; Z_HEIGHT: 13.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 68/500
; update layer progress
M73 L68
M991 S0 P67 ;notify layer change
G17
G3 Z13.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z13.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.586 Y81.414 E.04875
G1 X141.641 Y98.582 E.57781
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.972 Y81.48 E.06957
G1 X142.05 Y98.514 E.53106
; CHANGE_LAYER
; Z_HEIGHT: 13.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 69/500
; update layer progress
M73 L69
M991 S0 P68 ;notify layer change
G17
G3 Z14 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z13.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.965 Y81.519 E.07079
G1 X142.05 Y98.514 E.52983
; CHANGE_LAYER
; Z_HEIGHT: 14
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 70/500
; update layer progress
M73 L70
M991 S0 P69 ;notify layer change
G17
G3 Z14.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z14
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.572 Y81.492 E.05139
G1 X141.641 Y98.582 E.57516
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.958 Y81.559 E.07201
G1 X142.05 Y98.514 E.52861
; CHANGE_LAYER
; Z_HEIGHT: 14.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 71/500
; update layer progress
M73 L71
M991 S0 P70 ;notify layer change
G17
G3 Z14.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
M73 P20 R104
G1 X141.206 Y98.711
G1 Z14.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.565 Y81.532 E.05271
G1 X141.641 Y98.582 E.57384
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.952 Y81.598 E.07324
M73 P21 R104
G1 X142.05 Y98.514 E.52738
; CHANGE_LAYER
; Z_HEIGHT: 14.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 72/500
; update layer progress
M73 L72
M991 S0 P71 ;notify layer change
G17
G3 Z14.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z14.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.559 Y81.571 E.05403
G1 X141.641 Y98.582 E.57252
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.945 Y81.637 E.07446
G1 X142.05 Y98.514 E.52616
; CHANGE_LAYER
; Z_HEIGHT: 14.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 73/500
; update layer progress
M73 L73
M991 S0 P72 ;notify layer change
G17
G3 Z14.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z14.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.552 Y81.61 E.05536
G1 X141.641 Y98.582 E.5712
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.938 Y81.676 E.07569
G1 X142.05 Y98.514 E.52493
; CHANGE_LAYER
; Z_HEIGHT: 14.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 74/500
; update layer progress
M73 L74
M991 S0 P73 ;notify layer change
G17
G3 Z15 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z14.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.545 Y81.649 E.05668
G1 X141.641 Y98.582 E.56988
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.932 Y81.716 E.07691
G1 X142.05 Y98.514 E.52371
; CHANGE_LAYER
; Z_HEIGHT: 15
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 75/500
; update layer progress
M73 L75
M991 S0 P74 ;notify layer change
G17
G3 Z15.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z15
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
M73 P21 R103
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.538 Y81.689 E.058
G1 X141.641 Y98.582 E.56855
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.925 Y81.755 E.07814
G1 X142.05 Y98.514 E.52249
; CHANGE_LAYER
; Z_HEIGHT: 15.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 76/500
; update layer progress
M73 L76
M991 S0 P75 ;notify layer change
G17
G3 Z15.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z15.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.918 Y81.794 E.07936
G1 X142.05 Y98.514 E.52126
; CHANGE_LAYER
; Z_HEIGHT: 15.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 77/500
; update layer progress
M73 L77
M991 S0 P76 ;notify layer change
G17
G3 Z15.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z15.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
M73 P22 R103
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.525 Y81.767 E.06064
G1 X141.641 Y98.582 E.56591
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.911 Y81.833 E.08058
G1 X142.05 Y98.514 E.52004
; CHANGE_LAYER
; Z_HEIGHT: 15.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 78/500
; update layer progress
M73 L78
M991 S0 P77 ;notify layer change
G17
G3 Z15.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z15.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.905 Y81.873 E.08181
G1 X142.05 Y98.514 E.51881
; CHANGE_LAYER
; Z_HEIGHT: 15.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 79/500
; update layer progress
M73 L79
M991 S0 P78 ;notify layer change
G17
G3 Z16 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z15.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
M73 P22 R102
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.511 Y81.846 E.06329
G1 X141.641 Y98.582 E.56327
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.898 Y81.912 E.08303
G1 X142.05 Y98.514 E.51759
; CHANGE_LAYER
; Z_HEIGHT: 16
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 80/500
; update layer progress
M73 L80
M991 S0 P79 ;notify layer change
G17
G3 Z16.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z16
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.891 Y81.951 E.08426
G1 X142.05 Y98.514 E.51636
; CHANGE_LAYER
; Z_HEIGHT: 16.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 81/500
; update layer progress
M73 L81
M991 S0 P80 ;notify layer change
G17
G3 Z16.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z16.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.498 Y81.924 E.06593
G1 X141.641 Y98.582 E.56062
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.884 Y81.991 E.08548
G1 X142.05 Y98.514 E.51514
; CHANGE_LAYER
; Z_HEIGHT: 16.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 82/500
; update layer progress
M73 L82
M991 S0 P81 ;notify layer change
G17
G3 Z16.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z16.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.491 Y81.964 E.06725
G1 X141.641 Y98.582 E.5593
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
M73 P23 R102
G1 X145.355 Y79.249 E.60246
G1 X144.878 Y82.03 E.08671
G1 X142.05 Y98.514 E.51392
; CHANGE_LAYER
; Z_HEIGHT: 16.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 83/500
; update layer progress
M73 L83
M991 S0 P82 ;notify layer change
G17
G3 Z16.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z16.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
M73 P23 R101
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.484 Y82.003 E.06857
G1 X141.641 Y98.582 E.55798
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.871 Y82.069 E.08793
G1 X142.05 Y98.514 E.51269
; CHANGE_LAYER
; Z_HEIGHT: 16.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 84/500
; update layer progress
M73 L84
M991 S0 P83 ;notify layer change
G17
G3 Z17 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z16.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.478 Y82.042 E.06989
G1 X141.641 Y98.582 E.55666
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.864 Y82.108 E.08915
G1 X142.05 Y98.514 E.51147
; CHANGE_LAYER
; Z_HEIGHT: 17
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 85/500
; update layer progress
M73 L85
M991 S0 P84 ;notify layer change
G17
G3 Z17.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z17
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.471 Y82.081 E.07122
G1 X141.641 Y98.582 E.55534
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.857 Y82.148 E.09038
G1 X142.05 Y98.514 E.51024
; CHANGE_LAYER
; Z_HEIGHT: 17.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 86/500
; update layer progress
M73 L86
M991 S0 P85 ;notify layer change
G17
G3 Z17.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z17.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.464 Y82.121 E.07254
G1 X141.641 Y98.582 E.55402
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.851 Y82.187 E.0916
G1 X142.05 Y98.514 E.50902
; CHANGE_LAYER
; Z_HEIGHT: 17.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 87/500
; update layer progress
M73 L87
M991 S0 P86 ;notify layer change
G17
G3 Z17.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z17.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
M73 P23 R100
G1 X141.641 Y98.582 E.62655
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.844 Y82.226 E.09283
G1 X142.05 Y98.514 E.50779
; CHANGE_LAYER
; Z_HEIGHT: 17.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 88/500
; update layer progress
M73 L88
M991 S0 P87 ;notify layer change
G17
G3 Z17.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z17.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
M73 P24 R100
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.451 Y82.199 E.07518
G1 X141.641 Y98.582 E.55137
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.837 Y82.265 E.09405
G1 X142.05 Y98.514 E.50657
; CHANGE_LAYER
; Z_HEIGHT: 17.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 89/500
; update layer progress
M73 L89
M991 S0 P88 ;notify layer change
G17
G3 Z18 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z17.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.444 Y82.238 E.0765
G1 X141.641 Y98.582 E.55005
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.83 Y82.305 E.09528
G1 X142.05 Y98.514 E.50535
; CHANGE_LAYER
; Z_HEIGHT: 18
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 90/500
; update layer progress
M73 L90
M991 S0 P89 ;notify layer change
G17
G3 Z18.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z18
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.437 Y82.278 E.07782
G1 X141.641 Y98.582 E.54873
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.824 Y82.344 E.0965
G1 X142.05 Y98.514 E.50412
; CHANGE_LAYER
; Z_HEIGHT: 18.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 91/500
; update layer progress
M73 L91
M991 S0 P90 ;notify layer change
G17
G3 Z18.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z18.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.431 Y82.317 E.07915
G1 X141.641 Y98.582 E.54741
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
M73 P24 R99
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.817 Y82.383 E.09772
G1 X142.05 Y98.514 E.5029
; CHANGE_LAYER
; Z_HEIGHT: 18.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 92/500
; update layer progress
M73 L92
M991 S0 P91 ;notify layer change
G17
G3 Z18.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z18.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.424 Y82.356 E.08047
G1 X141.641 Y98.582 E.54609
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.81 Y82.423 E.09895
G1 X142.05 Y98.514 E.50167
; CHANGE_LAYER
; Z_HEIGHT: 18.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 93/500
; update layer progress
M73 L93
M991 S0 P92 ;notify layer change
G17
G3 Z18.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z18.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.417 Y82.395 E.08179
G1 X141.641 Y98.582 E.54476
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
M73 P25 R99
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.804 Y82.462 E.10017
G1 X142.05 Y98.514 E.50045
; CHANGE_LAYER
; Z_HEIGHT: 18.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 94/500
; update layer progress
M73 L94
M991 S0 P93 ;notify layer change
G17
G3 Z19 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z18.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.41 Y82.435 E.08311
G1 X141.641 Y98.582 E.54344
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.797 Y82.501 E.1014
G1 X142.05 Y98.514 E.49922
; CHANGE_LAYER
; Z_HEIGHT: 19
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 95/500
; update layer progress
M73 L95
M991 S0 P94 ;notify layer change
G17
G3 Z19.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z19
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.404 Y82.474 E.08443
G1 X141.641 Y98.582 E.54212
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
M73 P25 R98
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.79 Y82.54 E.10262
G1 X142.05 Y98.514 E.498
; CHANGE_LAYER
; Z_HEIGHT: 19.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 96/500
; update layer progress
M73 L96
M991 S0 P95 ;notify layer change
G17
G3 Z19.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z19.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.397 Y82.513 E.08576
G1 X141.641 Y98.582 E.5408
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.783 Y82.58 E.10385
G1 X142.05 Y98.514 E.49678
; CHANGE_LAYER
; Z_HEIGHT: 19.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 97/500
; update layer progress
M73 L97
M991 S0 P96 ;notify layer change
G17
G3 Z19.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z19.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.39 Y82.553 E.08708
G1 X141.641 Y98.582 E.53948
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.777 Y82.619 E.10507
G1 X142.05 Y98.514 E.49555
; CHANGE_LAYER
; Z_HEIGHT: 19.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 98/500
; update layer progress
M73 L98
M991 S0 P97 ;notify layer change
G17
G3 Z19.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z19.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.383 Y82.592 E.0884
G1 X141.641 Y98.582 E.53816
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.77 Y82.658 E.10629
G1 X142.05 Y98.514 E.49433
; CHANGE_LAYER
; Z_HEIGHT: 19.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 99/500
; update layer progress
M73 L99
M991 S0 P98 ;notify layer change
G17
G3 Z20 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z19.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
M73 P26 R98
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.377 Y82.631 E.08972
G1 X141.641 Y98.582 E.53683
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.763 Y82.697 E.10752
M73 P26 R97
G1 X142.05 Y98.514 E.4931
; CHANGE_LAYER
; Z_HEIGHT: 20
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 100/500
; update layer progress
M73 L100
M991 S0 P99 ;notify layer change
G17
G3 Z20.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z20
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.37 Y82.67 E.09104
G1 X141.641 Y98.582 E.53551
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.756 Y82.737 E.10874
G1 X142.05 Y98.514 E.49188
; CHANGE_LAYER
; Z_HEIGHT: 20.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 101/500
; update layer progress
M73 L101
M991 S0 P100 ;notify layer change
G17
G3 Z20.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z20.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.363 Y82.71 E.09236
G1 X141.641 Y98.582 E.53419
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.75 Y82.776 E.10997
G1 X142.05 Y98.514 E.49065
; CHANGE_LAYER
; Z_HEIGHT: 20.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 102/500
; update layer progress
M73 L102
M991 S0 P101 ;notify layer change
G17
G3 Z20.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z20.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.357 Y82.749 E.09369
G1 X141.641 Y98.582 E.53287
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.743 Y82.815 E.11119
G1 X142.05 Y98.514 E.48943
; CHANGE_LAYER
; Z_HEIGHT: 20.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 103/500
; update layer progress
M73 L103
M991 S0 P102 ;notify layer change
G17
G3 Z20.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z20.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.35 Y82.788 E.09501
G1 X141.641 Y98.582 E.53155
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.736 Y82.854 E.11242
G1 X142.05 Y98.514 E.48821
; CHANGE_LAYER
; Z_HEIGHT: 20.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
M73 P26 R96
G1 E-.04 F2400
; layer num/total_layer_count: 104/500
; update layer progress
M73 L104
M991 S0 P103 ;notify layer change
G17
G3 Z21 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z20.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.343 Y82.827 E.09633
G1 X141.641 Y98.582 E.53022
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
M73 P27 R96
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.729 Y82.894 E.11364
G1 X142.05 Y98.514 E.48698
; CHANGE_LAYER
; Z_HEIGHT: 21
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 105/500
; update layer progress
M73 L105
M991 S0 P104 ;notify layer change
G17
G3 Z21.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z21
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.336 Y82.867 E.09765
G1 X141.641 Y98.582 E.5289
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.723 Y82.933 E.11486
G1 X142.05 Y98.514 E.48576
; CHANGE_LAYER
; Z_HEIGHT: 21.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 106/500
; update layer progress
M73 L106
M991 S0 P105 ;notify layer change
G17
G3 Z21.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z21.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.33 Y82.906 E.09897
G1 X141.641 Y98.582 E.52758
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.716 Y82.972 E.11609
G1 X142.05 Y98.514 E.48453
; CHANGE_LAYER
; Z_HEIGHT: 21.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 107/500
; update layer progress
M73 L107
M991 S0 P106 ;notify layer change
G17
G3 Z21.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z21.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.323 Y82.945 E.10029
G1 X141.641 Y98.582 E.52626
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.709 Y83.012 E.11731
G1 X142.05 Y98.514 E.48331
; CHANGE_LAYER
; Z_HEIGHT: 21.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 108/500
; update layer progress
M73 L108
M991 S0 P107 ;notify layer change
G17
G3 Z21.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z21.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
M73 P27 R95
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.316 Y82.985 E.10162
G1 X141.641 Y98.582 E.52494
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.703 Y83.051 E.11854
G1 X142.05 Y98.514 E.48208
; CHANGE_LAYER
; Z_HEIGHT: 21.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 109/500
; update layer progress
M73 L109
M991 S0 P108 ;notify layer change
G17
G3 Z22 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z21.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.908 Y82.955 E.07558
G1 X141.216 Y98.652 E.52829
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.309 Y83.024 E.10294
G1 X141.641 Y98.582 E.52362
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.696 Y83.09 E.11976
G1 X142.05 Y98.514 E.48086
; CHANGE_LAYER
; Z_HEIGHT: 22
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 110/500
; update layer progress
M73 L110
M991 S0 P109 ;notify layer change
G17
G3 Z22.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z22
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
M73 P28 R95
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.303 Y83.063 E.10426
G1 X141.641 Y98.582 E.52229
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.689 Y83.129 E.12099
G1 X142.05 Y98.514 E.47964
; CHANGE_LAYER
; Z_HEIGHT: 22.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 111/500
; update layer progress
M73 L111
M991 S0 P110 ;notify layer change
G17
G3 Z22.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z22.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.296 Y83.102 E.10558
G1 X141.641 Y98.582 E.52097
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.682 Y83.169 E.12221
G1 X142.05 Y98.514 E.47841
; CHANGE_LAYER
; Z_HEIGHT: 22.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 112/500
; update layer progress
M73 L112
M991 S0 P111 ;notify layer change
G17
G3 Z22.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z22.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
M73 P28 R94
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.289 Y83.142 E.1069
G1 X141.641 Y98.582 E.51965
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.676 Y83.208 E.12343
G1 X142.05 Y98.514 E.47719
; CHANGE_LAYER
; Z_HEIGHT: 22.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 113/500
; update layer progress
M73 L113
M991 S0 P112 ;notify layer change
G17
G3 Z22.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z22.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.282 Y83.181 E.10822
G1 X141.641 Y98.582 E.51833
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.669 Y83.247 E.12466
G1 X142.05 Y98.514 E.47596
; CHANGE_LAYER
; Z_HEIGHT: 22.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 114/500
; update layer progress
M73 L114
M991 S0 P113 ;notify layer change
G17
G3 Z23 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z22.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.276 Y83.22 E.10955
G1 X141.641 Y98.582 E.51701
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.662 Y83.286 E.12588
G1 X142.05 Y98.514 E.47474
; CHANGE_LAYER
; Z_HEIGHT: 23
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 115/500
; update layer progress
M73 L115
M991 S0 P114 ;notify layer change
G17
G3 Z23.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z23
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.269 Y83.259 E.11087
G1 X141.641 Y98.582 E.51569
M73 P29 R94
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.655 Y83.326 E.12711
G1 X142.05 Y98.514 E.47351
; CHANGE_LAYER
; Z_HEIGHT: 23.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 116/500
; update layer progress
M73 L116
M991 S0 P115 ;notify layer change
G17
G3 Z23.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z23.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
M73 P29 R93
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.262 Y83.299 E.11219
G1 X141.641 Y98.582 E.51436
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.649 Y83.365 E.12833
G1 X142.05 Y98.514 E.47229
; CHANGE_LAYER
; Z_HEIGHT: 23.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 117/500
; update layer progress
M73 L117
M991 S0 P116 ;notify layer change
G17
G3 Z23.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z23.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.255 Y83.338 E.11351
G1 X141.641 Y98.582 E.51304
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.642 Y83.404 E.12956
G1 X142.05 Y98.514 E.47107
; CHANGE_LAYER
; Z_HEIGHT: 23.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 118/500
; update layer progress
M73 L118
M991 S0 P117 ;notify layer change
G17
G3 Z23.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z23.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.249 Y83.377 E.11483
G1 X141.641 Y98.582 E.51172
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.635 Y83.444 E.13078
G1 X142.05 Y98.514 E.46984
; CHANGE_LAYER
; Z_HEIGHT: 23.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 119/500
; update layer progress
M73 L119
M991 S0 P118 ;notify layer change
G17
G3 Z24 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z23.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.242 Y83.417 E.11615
G1 X141.641 Y98.582 E.5104
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.628 Y83.483 E.132
G1 X142.05 Y98.514 E.46862
; CHANGE_LAYER
; Z_HEIGHT: 24
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 120/500
; update layer progress
M73 L120
M991 S0 P119 ;notify layer change
G17
G3 Z24.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z24
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.834 Y83.387 E.09012
G1 X141.216 Y98.652 E.51375
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
M73 P29 R92
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.235 Y83.456 E.11748
G1 X141.641 Y98.582 E.50908
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.622 Y83.522 E.13323
G1 X142.05 Y98.514 E.46739
; CHANGE_LAYER
; Z_HEIGHT: 24.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 121/500
; update layer progress
M73 L121
M991 S0 P120 ;notify layer change
G17
G3 Z24.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z24.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
M73 P30 R92
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.229 Y83.495 E.1188
G1 X141.641 Y98.582 E.50776
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.615 Y83.561 E.13445
G1 X142.05 Y98.514 E.46617
; CHANGE_LAYER
; Z_HEIGHT: 24.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 122/500
; update layer progress
M73 L122
M991 S0 P121 ;notify layer change
G17
G3 Z24.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z24.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.821 Y83.466 E.09276
G1 X141.216 Y98.652 E.51111
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.222 Y83.534 E.12012
G1 X141.641 Y98.582 E.50643
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.608 Y83.601 E.13568
G1 X142.05 Y98.514 E.46494
; CHANGE_LAYER
; Z_HEIGHT: 24.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 123/500
; update layer progress
M73 L123
M991 S0 P122 ;notify layer change
G17
G3 Z24.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z24.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.215 Y83.574 E.12144
G1 X141.641 Y98.582 E.50511
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.601 Y83.64 E.1369
G1 X142.05 Y98.514 E.46372
; CHANGE_LAYER
; Z_HEIGHT: 24.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 124/500
; update layer progress
M73 L124
M991 S0 P123 ;notify layer change
G17
G3 Z25 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z24.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.208 Y83.613 E.12276
G1 X141.641 Y98.582 E.50379
M73 P30 R91
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.595 Y83.679 E.13813
G1 X142.05 Y98.514 E.4625
; CHANGE_LAYER
; Z_HEIGHT: 25
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 125/500
; update layer progress
M73 L125
M991 S0 P124 ;notify layer change
G17
G3 Z25.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z25
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.202 Y83.652 E.12408
G1 X141.641 Y98.582 E.50247
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.588 Y83.718 E.13935
G1 X142.05 Y98.514 E.46127
; CHANGE_LAYER
; Z_HEIGHT: 25.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 126/500
; update layer progress
M73 L126
M991 S0 P125 ;notify layer change
G17
G3 Z25.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z25.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
M73 P31 R91
G1 X144.195 Y83.691 E.12541
G1 X141.641 Y98.582 E.50115
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.581 Y83.758 E.14057
G1 X142.05 Y98.514 E.46005
; CHANGE_LAYER
; Z_HEIGHT: 25.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 127/500
; update layer progress
M73 L127
M991 S0 P126 ;notify layer change
G17
G3 Z25.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z25.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.188 Y83.731 E.12673
G1 X141.641 Y98.582 E.49983
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.575 Y83.797 E.1418
G1 X142.05 Y98.514 E.45882
; CHANGE_LAYER
; Z_HEIGHT: 25.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 128/500
; update layer progress
M73 L128
M991 S0 P127 ;notify layer change
G17
G3 Z25.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z25.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.181 Y83.77 E.12805
G1 X141.641 Y98.582 E.4985
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
M73 P31 R90
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.568 Y83.836 E.14302
G1 X142.05 Y98.514 E.4576
; CHANGE_LAYER
; Z_HEIGHT: 25.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 129/500
; update layer progress
M73 L129
M991 S0 P128 ;notify layer change
G17
G3 Z26 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z25.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.773 Y83.74 E.10201
G1 X141.216 Y98.652 E.50185
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.175 Y83.809 E.12937
G1 X141.641 Y98.582 E.49718
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.561 Y83.876 E.14425
G1 X142.05 Y98.514 E.45637
; CHANGE_LAYER
; Z_HEIGHT: 26
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 130/500
; update layer progress
M73 L130
M991 S0 P129 ;notify layer change
G17
G3 Z26.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z26
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.168 Y83.849 E.13069
G1 X141.641 Y98.582 E.49586
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.554 Y83.915 E.14547
G1 X142.05 Y98.514 E.45515
; CHANGE_LAYER
; Z_HEIGHT: 26.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 131/500
; update layer progress
M73 L131
M991 S0 P130 ;notify layer change
G17
G3 Z26.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z26.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.76 Y83.819 E.10465
G1 X141.216 Y98.652 E.49921
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.161 Y83.888 E.13201
G1 X141.641 Y98.582 E.49454
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.548 Y83.954 E.1467
G1 X142.05 Y98.514 E.45393
; CHANGE_LAYER
; Z_HEIGHT: 26.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
M73 P32 R90
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 132/500
; update layer progress
M73 L132
M991 S0 P131 ;notify layer change
G17
G3 Z26.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z26.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.154 Y83.927 E.13334
G1 X141.641 Y98.582 E.49322
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
M73 P32 R89
G1 X145.355 Y79.249 E.60246
G1 X144.541 Y83.993 E.14792
G1 X142.05 Y98.514 E.4527
; CHANGE_LAYER
; Z_HEIGHT: 26.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 133/500
; update layer progress
M73 L133
M991 S0 P132 ;notify layer change
G17
G3 Z26.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z26.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.747 Y83.897 E.1073
G1 X141.216 Y98.652 E.49657
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.148 Y83.966 E.13466
G1 X141.641 Y98.582 E.4919
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.534 Y84.033 E.14914
G1 X142.05 Y98.514 E.45148
; CHANGE_LAYER
; Z_HEIGHT: 26.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 134/500
; update layer progress
M73 L134
M991 S0 P133 ;notify layer change
G17
G3 Z27 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z26.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.141 Y84.006 E.13598
G1 X141.641 Y98.582 E.49057
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.527 Y84.072 E.15037
G1 X142.05 Y98.514 E.45025
; CHANGE_LAYER
; Z_HEIGHT: 27
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 135/500
; update layer progress
M73 L135
M991 S0 P134 ;notify layer change
G17
G3 Z27.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z27
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.134 Y84.045 E.1373
G1 X141.641 Y98.582 E.48925
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.521 Y84.111 E.15159
G1 X142.05 Y98.514 E.44903
; CHANGE_LAYER
; Z_HEIGHT: 27.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 136/500
; update layer progress
M73 L136
M991 S0 P135 ;notify layer change
G17
G3 Z27.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z27.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.128 Y84.084 E.13862
G1 X141.641 Y98.582 E.48793
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.514 Y84.15 E.15282
G1 X142.05 Y98.514 E.4478
; CHANGE_LAYER
; Z_HEIGHT: 27.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
M73 P32 R88
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 137/500
; update layer progress
M73 L137
M991 S0 P136 ;notify layer change
G17
G3 Z27.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z27.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
M73 P33 R88
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.121 Y84.123 E.13994
G1 X141.641 Y98.582 E.48661
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.507 Y84.19 E.15404
G1 X142.05 Y98.514 E.44658
; CHANGE_LAYER
; Z_HEIGHT: 27.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 138/500
; update layer progress
M73 L138
M991 S0 P137 ;notify layer change
G17
G3 Z27.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z27.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.114 Y84.163 E.14127
G1 X141.641 Y98.582 E.48529
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.5 Y84.229 E.15527
G1 X142.05 Y98.514 E.44536
; CHANGE_LAYER
; Z_HEIGHT: 27.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 139/500
; update layer progress
M73 L139
M991 S0 P138 ;notify layer change
G17
G3 Z28 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z27.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.107 Y84.202 E.14259
G1 X141.641 Y98.582 E.48397
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.494 Y84.268 E.15649
G1 X142.05 Y98.514 E.44413
; CHANGE_LAYER
; Z_HEIGHT: 28
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 140/500
; update layer progress
M73 L140
M991 S0 P139 ;notify layer change
G17
G3 Z28.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z28
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.699 Y84.172 E.11655
G1 X141.216 Y98.652 E.48732
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.101 Y84.241 E.14391
G1 X141.641 Y98.582 E.48264
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.487 Y84.307 E.15771
G1 X142.05 Y98.514 E.44291
; CHANGE_LAYER
; Z_HEIGHT: 28.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 141/500
; update layer progress
M73 L141
M991 S0 P140 ;notify layer change
G17
G3 Z28.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z28.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
M73 P33 R87
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.094 Y84.28 E.14523
G1 X141.641 Y98.582 E.48132
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.48 Y84.347 E.15894
G1 X142.05 Y98.514 E.44168
; CHANGE_LAYER
; Z_HEIGHT: 28.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 142/500
; update layer progress
M73 L142
M991 S0 P141 ;notify layer change
G17
G3 Z28.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z28.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.686 Y84.251 E.11919
G1 X141.216 Y98.652 E.48467
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.087 Y84.32 E.14655
G1 X141.641 Y98.582 E.48
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.474 Y84.386 E.16016
M73 P34 R87
G1 X142.05 Y98.514 E.44046
; CHANGE_LAYER
; Z_HEIGHT: 28.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 143/500
; update layer progress
M73 L143
M991 S0 P142 ;notify layer change
G17
G3 Z28.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z28.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.08 Y84.359 E.14787
G1 X141.641 Y98.582 E.47868
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.467 Y84.425 E.16139
G1 X142.05 Y98.514 E.43923
; CHANGE_LAYER
; Z_HEIGHT: 28.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 144/500
; update layer progress
M73 L144
M991 S0 P143 ;notify layer change
G17
G3 Z29 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z28.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.672 Y84.329 E.12184
G1 X141.216 Y98.652 E.48203
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.074 Y84.398 E.1492
G1 X141.641 Y98.582 E.47736
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.46 Y84.465 E.16261
G1 X142.05 Y98.514 E.43801
; CHANGE_LAYER
; Z_HEIGHT: 29
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 145/500
; update layer progress
M73 L145
M991 S0 P144 ;notify layer change
G17
G3 Z29.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z29
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
M73 P34 R86
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.067 Y84.438 E.15052
G1 X141.641 Y98.582 E.47604
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.453 Y84.504 E.16384
G1 X142.05 Y98.514 E.43679
; CHANGE_LAYER
; Z_HEIGHT: 29.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 146/500
; update layer progress
M73 L146
M991 S0 P145 ;notify layer change
G17
G3 Z29.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z29.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.659 Y84.408 E.12448
G1 X141.216 Y98.652 E.47939
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.06 Y84.477 E.15184
G1 X141.641 Y98.582 E.47471
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.447 Y84.543 E.16506
G1 X142.05 Y98.514 E.43556
; CHANGE_LAYER
; Z_HEIGHT: 29.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 147/500
; update layer progress
M73 L147
M991 S0 P146 ;notify layer change
G17
G3 Z29.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z29.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.053 Y84.516 E.15316
G1 X141.641 Y98.582 E.47339
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.44 Y84.582 E.16628
G1 X142.05 Y98.514 E.43434
; CHANGE_LAYER
; Z_HEIGHT: 29.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 148/500
; update layer progress
M73 L148
M991 S0 P147 ;notify layer change
G17
G3 Z29.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z29.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
M73 P35 R86
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.047 Y84.555 E.15448
G1 X141.641 Y98.582 E.47207
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.433 Y84.622 E.16751
G1 X142.05 Y98.514 E.43311
; CHANGE_LAYER
; Z_HEIGHT: 29.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 149/500
; update layer progress
M73 L149
M991 S0 P148 ;notify layer change
G17
G3 Z30 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z29.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.639 Y84.526 E.12844
G1 X141.216 Y98.652 E.47542
G1 X141.631 Y98.641 F20000
G1 F2400
M73 P35 R85
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.04 Y84.595 E.15581
G1 X141.641 Y98.582 E.47075
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.426 Y84.661 E.16873
G1 X142.05 Y98.514 E.43189
; CHANGE_LAYER
; Z_HEIGHT: 30
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 150/500
; update layer progress
M73 L150
M991 S0 P149 ;notify layer change
G17
G3 Z30.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z30
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.033 Y84.634 E.15713
G1 X141.641 Y98.582 E.46943
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.42 Y84.7 E.16996
G1 X142.05 Y98.514 E.43066
; CHANGE_LAYER
; Z_HEIGHT: 30.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 151/500
; update layer progress
M73 L151
M991 S0 P150 ;notify layer change
G17
G3 Z30.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z30.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.625 Y84.604 E.13109
G1 X141.216 Y98.652 E.47278
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.026 Y84.673 E.15845
G1 X141.641 Y98.582 E.46811
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.413 Y84.739 E.17118
G1 X142.05 Y98.514 E.42944
; CHANGE_LAYER
; Z_HEIGHT: 30.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 152/500
; update layer progress
M73 L152
M991 S0 P151 ;notify layer change
G17
G3 Z30.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z30.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.02 Y84.712 E.15977
G1 X141.641 Y98.582 E.46678
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.406 Y84.779 E.17241
G1 X142.05 Y98.514 E.42821
; CHANGE_LAYER
; Z_HEIGHT: 30.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 153/500
; update layer progress
M73 L153
M991 S0 P152 ;notify layer change
G17
G3 Z30.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z30.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.612 Y84.683 E.13373
G1 X141.216 Y98.652 E.47013
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
M73 P35 R84
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.013 Y84.752 E.16109
G1 X141.641 Y98.582 E.46546
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
M73 P36 R84
G1 X145.355 Y79.249 E.60246
G1 X144.399 Y84.818 E.17363
G1 X142.05 Y98.514 E.42699
; CHANGE_LAYER
; Z_HEIGHT: 30.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 154/500
; update layer progress
M73 L154
M991 S0 P153 ;notify layer change
G17
G3 Z31 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z30.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144.006 Y84.791 E.16241
G1 X141.641 Y98.582 E.46414
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.393 Y84.857 E.17485
G1 X142.05 Y98.514 E.42577
; CHANGE_LAYER
; Z_HEIGHT: 31
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 155/500
; update layer progress
M73 L155
M991 S0 P154 ;notify layer change
G17
G3 Z31.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z31
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.598 Y84.761 E.13637
G1 X141.216 Y98.652 E.46749
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X144 Y84.83 E.16374
G1 X141.641 Y98.582 E.46282
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.386 Y84.897 E.17608
G1 X142.05 Y98.514 E.42454
; CHANGE_LAYER
; Z_HEIGHT: 31.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 156/500
; update layer progress
M73 L156
M991 S0 P155 ;notify layer change
G17
G3 Z31.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z31.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.993 Y84.87 E.16506
G1 X141.641 Y98.582 E.4615
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.379 Y84.936 E.1773
G1 X142.05 Y98.514 E.42332
; CHANGE_LAYER
; Z_HEIGHT: 31.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 157/500
; update layer progress
M73 L157
M991 S0 P156 ;notify layer change
G17
G3 Z31.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z31.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.585 Y84.84 E.13902
G1 X141.216 Y98.652 E.46485
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
M73 P36 R83
G1 X143.986 Y84.909 E.16638
G1 X141.641 Y98.582 E.46018
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.372 Y84.975 E.17853
G1 X142.05 Y98.514 E.42209
; CHANGE_LAYER
; Z_HEIGHT: 31.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 158/500
; update layer progress
M73 L158
M991 S0 P157 ;notify layer change
G17
G3 Z31.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z31.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.578 Y84.879 E.14034
G1 X141.216 Y98.652 E.46353
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.979 Y84.948 E.1677
G1 X141.641 Y98.582 E.45885
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.366 Y85.014 E.17975
G1 X142.05 Y98.514 E.42087
; CHANGE_LAYER
; Z_HEIGHT: 31.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 159/500
; update layer progress
M73 L159
M991 S0 P158 ;notify layer change
G17
G3 Z32 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z31.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
M73 P37 R83
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.973 Y84.987 E.16902
G1 X141.641 Y98.582 E.45753
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.359 Y85.054 E.18098
G1 X142.05 Y98.514 E.41964
; CHANGE_LAYER
; Z_HEIGHT: 32
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 160/500
; update layer progress
M73 L160
M991 S0 P159 ;notify layer change
G17
G3 Z32.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z32
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.565 Y84.958 E.14298
G1 X141.216 Y98.652 E.46088
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.966 Y85.027 E.17034
G1 X141.641 Y98.582 E.45621
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.352 Y85.093 E.1822
G1 X142.05 Y98.514 E.41842
; CHANGE_LAYER
; Z_HEIGHT: 32.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 161/500
; update layer progress
M73 L161
M991 S0 P160 ;notify layer change
G17
G3 Z32.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z32.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.959 Y85.066 E.17167
G1 X141.641 Y98.582 E.45489
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
M73 P37 R82
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.346 Y85.132 E.18342
G1 X142.05 Y98.514 E.4172
; CHANGE_LAYER
; Z_HEIGHT: 32.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 162/500
; update layer progress
M73 L162
M991 S0 P161 ;notify layer change
G17
G3 Z32.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z32.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.551 Y85.036 E.14563
G1 X141.216 Y98.652 E.45824
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.952 Y85.105 E.17299
G1 X141.641 Y98.582 E.45357
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.339 Y85.171 E.18465
G1 X142.05 Y98.514 E.41597
; CHANGE_LAYER
; Z_HEIGHT: 32.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 163/500
; update layer progress
M73 L163
M991 S0 P162 ;notify layer change
G17
G3 Z32.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z32.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.946 Y85.144 E.17431
G1 X141.641 Y98.582 E.45224
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.332 Y85.211 E.18587
G1 X142.05 Y98.514 E.41475
; CHANGE_LAYER
; Z_HEIGHT: 32.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 164/500
; update layer progress
M73 L164
M991 S0 P163 ;notify layer change
G17
G3 Z33 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z32.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.538 Y85.115 E.14827
G1 X141.216 Y98.652 E.4556
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.939 Y85.184 E.17563
G1 X141.641 Y98.582 E.45092
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
M73 P38 R82
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.325 Y85.25 E.1871
G1 X142.05 Y98.514 E.41352
; CHANGE_LAYER
; Z_HEIGHT: 33
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 165/500
; update layer progress
M73 L165
M991 S0 P164 ;notify layer change
G17
G3 Z33.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z33
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.932 Y85.223 E.17695
G1 X141.641 Y98.582 E.4496
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
M73 P38 R81
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.319 Y85.289 E.18832
G1 X142.05 Y98.514 E.4123
; CHANGE_LAYER
; Z_HEIGHT: 33.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 166/500
; update layer progress
M73 L166
M991 S0 P165 ;notify layer change
G17
G3 Z33.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z33.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.524 Y85.193 E.15091
G1 X141.216 Y98.652 E.45295
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.925 Y85.262 E.17827
G1 X141.641 Y98.582 E.44828
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.312 Y85.329 E.18955
G1 X142.05 Y98.514 E.41108
; CHANGE_LAYER
; Z_HEIGHT: 33.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 167/500
; update layer progress
M73 L167
M991 S0 P166 ;notify layer change
G17
G3 Z33.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z33.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.919 Y85.302 E.1796
G1 X141.641 Y98.582 E.44696
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.305 Y85.368 E.19077
G1 X142.05 Y98.514 E.40985
; CHANGE_LAYER
; Z_HEIGHT: 33.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 168/500
; update layer progress
M73 L168
M991 S0 P167 ;notify layer change
G17
G3 Z33.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z33.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.511 Y85.272 E.15356
G1 X141.216 Y98.652 E.45031
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.912 Y85.341 E.18092
G1 X141.641 Y98.582 E.44564
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.298 Y85.407 E.19199
G1 X142.05 Y98.514 E.40863
; CHANGE_LAYER
; Z_HEIGHT: 33.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 169/500
; update layer progress
M73 L169
M991 S0 P168 ;notify layer change
G17
G3 Z34 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z33.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.504 Y85.311 E.15488
G1 X141.216 Y98.652 E.44899
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.905 Y85.38 E.18224
G1 X141.641 Y98.582 E.44431
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.292 Y85.446 E.19322
M73 P38 R80
G1 X142.05 Y98.514 E.4074
; CHANGE_LAYER
; Z_HEIGHT: 34
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 170/500
; update layer progress
M73 L170
M991 S0 P169 ;notify layer change
G17
G3 Z34.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z34
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
M73 P39 R80
G1 X143.497 Y85.351 E.1562
G1 X141.216 Y98.652 E.44767
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.899 Y85.419 E.18356
G1 X141.641 Y98.582 E.44299
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.285 Y85.486 E.19444
G1 X142.05 Y98.514 E.40618
; CHANGE_LAYER
; Z_HEIGHT: 34.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 171/500
; update layer progress
M73 L171
M991 S0 P170 ;notify layer change
G17
G3 Z34.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z34.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.491 Y85.39 E.15752
G1 X141.216 Y98.652 E.44634
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.892 Y85.459 E.18488
G1 X141.641 Y98.582 E.44167
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.278 Y85.525 E.19567
G1 X142.05 Y98.514 E.40495
; CHANGE_LAYER
; Z_HEIGHT: 34.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 172/500
; update layer progress
M73 L172
M991 S0 P171 ;notify layer change
G17
G3 Z34.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z34.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.885 Y85.498 E.1862
G1 X141.641 Y98.582 E.44035
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.271 Y85.564 E.19689
G1 X142.05 Y98.514 E.40373
; CHANGE_LAYER
; Z_HEIGHT: 34.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 173/500
; update layer progress
M73 L173
M991 S0 P172 ;notify layer change
G17
G3 Z34.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z34.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.477 Y85.468 E.16017
G1 X141.216 Y98.652 E.4437
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.878 Y85.537 E.18753
G1 X141.641 Y98.582 E.43903
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.265 Y85.603 E.19812
G1 X142.05 Y98.514 E.4025
; CHANGE_LAYER
; Z_HEIGHT: 34.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 174/500
; update layer progress
M73 L174
M991 S0 P173 ;notify layer change
G17
M73 P39 R79
G3 Z35 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z34.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.872 Y85.576 E.18885
G1 X141.641 Y98.582 E.43771
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.258 Y85.643 E.19934
G1 X142.05 Y98.514 E.40128
; CHANGE_LAYER
; Z_HEIGHT: 35
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 175/500
; update layer progress
M73 L175
M991 S0 P174 ;notify layer change
G17
G3 Z35.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z35
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.464 Y85.547 E.16281
G1 X141.216 Y98.652 E.44106
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.865 Y85.616 E.19017
G1 X141.641 Y98.582 E.43638
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
M73 P40 R79
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.251 Y85.682 E.20056
G1 X142.05 Y98.514 E.40006
; CHANGE_LAYER
; Z_HEIGHT: 35.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 176/500
; update layer progress
M73 L176
M991 S0 P175 ;notify layer change
G17
G3 Z35.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z35.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.858 Y85.655 E.19149
G1 X141.641 Y98.582 E.43506
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.245 Y85.721 E.20179
G1 X142.05 Y98.514 E.39883
; CHANGE_LAYER
; Z_HEIGHT: 35.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 177/500
; update layer progress
M73 L177
M991 S0 P176 ;notify layer change
G17
G3 Z35.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z35.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.45 Y85.625 E.16545
G1 X141.216 Y98.652 E.43841
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.851 Y85.694 E.19281
G1 X141.641 Y98.582 E.43374
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.238 Y85.76 E.20301
G1 X142.05 Y98.514 E.39761
; CHANGE_LAYER
; Z_HEIGHT: 35.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 178/500
; update layer progress
M73 L178
M991 S0 P177 ;notify layer change
G17
G3 Z35.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z35.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
M73 P40 R78
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.443 Y85.665 E.16677
G1 X141.216 Y98.652 E.43709
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.845 Y85.733 E.19413
G1 X141.641 Y98.582 E.43242
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.231 Y85.8 E.20424
G1 X142.05 Y98.514 E.39638
; CHANGE_LAYER
; Z_HEIGHT: 35.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 179/500
; update layer progress
M73 L179
M991 S0 P178 ;notify layer change
G17
G3 Z36 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z35.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.437 Y85.704 E.1681
G1 X141.216 Y98.652 E.43577
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.838 Y85.773 E.19546
G1 X141.641 Y98.582 E.4311
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.224 Y85.839 E.20546
G1 X142.05 Y98.514 E.39516
; CHANGE_LAYER
; Z_HEIGHT: 36
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 180/500
; update layer progress
M73 L180
M991 S0 P179 ;notify layer change
G17
G3 Z36.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z36
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.43 Y85.743 E.16942
G1 X141.216 Y98.652 E.43445
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.831 Y85.812 E.19678
G1 X141.641 Y98.582 E.42978
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.218 Y85.878 E.20669
G1 X142.05 Y98.514 E.39393
; CHANGE_LAYER
; Z_HEIGHT: 36.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 181/500
; update layer progress
M73 L181
M991 S0 P180 ;notify layer change
G17
G3 Z36.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z36.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
M73 P41 R78
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.423 Y85.782 E.17074
G1 X141.216 Y98.652 E.43313
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.824 Y85.851 E.1981
G1 X141.641 Y98.582 E.42845
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.211 Y85.918 E.20791
G1 X142.05 Y98.514 E.39271
; CHANGE_LAYER
; Z_HEIGHT: 36.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 182/500
; update layer progress
M73 L182
M991 S0 P181 ;notify layer change
G17
G3 Z36.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z36.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.416 Y85.822 E.17206
M73 P41 R77
G1 X141.216 Y98.652 E.4318
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.818 Y85.891 E.19942
G1 X141.641 Y98.582 E.42713
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.204 Y85.957 E.20913
G1 X142.05 Y98.514 E.39149
; CHANGE_LAYER
; Z_HEIGHT: 36.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 183/500
; update layer progress
M73 L183
M991 S0 P182 ;notify layer change
G17
G3 Z36.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z36.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.811 Y85.93 E.20074
G1 X141.641 Y98.582 E.42581
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.197 Y85.996 E.21036
G1 X142.05 Y98.514 E.39026
; CHANGE_LAYER
; Z_HEIGHT: 36.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 184/500
; update layer progress
M73 L184
M991 S0 P183 ;notify layer change
G17
G3 Z37 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z36.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.403 Y85.9 E.1747
G1 X141.216 Y98.652 E.42916
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.804 Y85.969 E.20206
G1 X141.641 Y98.582 E.42449
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.191 Y86.035 E.21158
G1 X142.05 Y98.514 E.38904
; CHANGE_LAYER
; Z_HEIGHT: 37
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 185/500
; update layer progress
M73 L185
M991 S0 P184 ;notify layer change
G17
G3 Z37.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z37
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.797 Y86.008 E.20339
G1 X141.641 Y98.582 E.42317
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.184 Y86.075 E.21281
G1 X142.05 Y98.514 E.38781
; CHANGE_LAYER
; Z_HEIGHT: 37.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 186/500
; update layer progress
M73 L186
M991 S0 P185 ;notify layer change
G17
G3 Z37.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z37.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.39 Y85.979 E.17735
G1 X141.216 Y98.652 E.42652
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
M73 P41 R76
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.791 Y86.048 E.20471
G1 X141.641 Y98.582 E.42185
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M73 P42 R76
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.177 Y86.114 E.21403
G1 X142.05 Y98.514 E.38659
; CHANGE_LAYER
; Z_HEIGHT: 37.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 187/500
; update layer progress
M73 L187
M991 S0 P186 ;notify layer change
G17
G3 Z37.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z37.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.784 Y86.087 E.20603
G1 X141.641 Y98.582 E.42052
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.17 Y86.153 E.21526
G1 X142.05 Y98.514 E.38536
; CHANGE_LAYER
; Z_HEIGHT: 37.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 188/500
; update layer progress
M73 L188
M991 S0 P187 ;notify layer change
G17
G3 Z37.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z37.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.376 Y86.057 E.17999
G1 X141.216 Y98.652 E.42387
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.777 Y86.126 E.20735
G1 X141.641 Y98.582 E.4192
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.164 Y86.192 E.21648
G1 X142.05 Y98.514 E.38414
; CHANGE_LAYER
; Z_HEIGHT: 37.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 189/500
; update layer progress
M73 L189
M991 S0 P188 ;notify layer change
G17
G3 Z38 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z37.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.369 Y86.097 E.18131
G1 X141.216 Y98.652 E.42255
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.771 Y86.165 E.20867
G1 X141.641 Y98.582 E.41788
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.157 Y86.232 E.21771
G1 X142.05 Y98.514 E.38292
; CHANGE_LAYER
; Z_HEIGHT: 38
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 190/500
; update layer progress
M73 L190
M991 S0 P189 ;notify layer change
G17
G3 Z38.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z38
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.363 Y86.136 E.18263
G1 X141.216 Y98.652 E.42123
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
M73 P42 R75
G1 X144.834 Y79.965 E.63088
G1 X143.764 Y86.205 E.20999
G1 X141.641 Y98.582 E.41656
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.15 Y86.271 E.21893
G1 X142.05 Y98.514 E.38169
; CHANGE_LAYER
; Z_HEIGHT: 38.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 191/500
; update layer progress
M73 L191
M991 S0 P190 ;notify layer change
G17
G3 Z38.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z38.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.356 Y86.175 E.18396
G1 X141.216 Y98.652 E.41991
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.757 Y86.244 E.21132
G1 X141.641 Y98.582 E.41524
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.143 Y86.31 E.22015
G1 X142.05 Y98.514 E.38047
; CHANGE_LAYER
; Z_HEIGHT: 38.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 192/500
; update layer progress
M73 L192
M991 S0 P191 ;notify layer change
G17
G3 Z38.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z38.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
M73 P43 R75
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.349 Y86.214 E.18528
G1 X141.216 Y98.652 E.41859
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.75 Y86.283 E.21264
G1 X141.641 Y98.582 E.41392
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.137 Y86.35 E.22138
G1 X142.05 Y98.514 E.37924
; CHANGE_LAYER
; Z_HEIGHT: 38.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 193/500
; update layer progress
M73 L193
M991 S0 P192 ;notify layer change
G17
G3 Z38.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z38.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.342 Y86.254 E.1866
G1 X141.216 Y98.652 E.41727
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.744 Y86.323 E.21396
G1 X141.641 Y98.582 E.41259
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.13 Y86.389 E.2226
G1 X142.05 Y98.514 E.37802
; CHANGE_LAYER
; Z_HEIGHT: 38.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 194/500
; update layer progress
M73 L194
M991 S0 P193 ;notify layer change
G17
G3 Z39 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z38.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.216 Y98.652 E.60386
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.737 Y86.362 E.21528
G1 X141.641 Y98.582 E.41127
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M73 P43 R74
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.123 Y86.428 E.22383
G1 X142.05 Y98.514 E.37679
; CHANGE_LAYER
; Z_HEIGHT: 39
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 195/500
; update layer progress
M73 L195
M991 S0 P194 ;notify layer change
G17
G3 Z39.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z39
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.329 Y86.332 E.18924
G1 X141.216 Y98.652 E.41462
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.73 Y86.401 E.2166
G1 X141.641 Y98.582 E.40995
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.117 Y86.467 E.22505
G1 X142.05 Y98.514 E.37557
; CHANGE_LAYER
; Z_HEIGHT: 39.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 196/500
; update layer progress
M73 L196
M991 S0 P195 ;notify layer change
G17
G3 Z39.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z39.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.322 Y86.372 E.19056
G1 X141.216 Y98.652 E.4133
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.723 Y86.44 E.21792
G1 X141.641 Y98.582 E.40863
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.11 Y86.507 E.22627
G1 X142.05 Y98.514 E.37435
; CHANGE_LAYER
; Z_HEIGHT: 39.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 197/500
; update layer progress
M73 L197
M991 S0 P196 ;notify layer change
G17
G3 Z39.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z39.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.315 Y86.411 E.19189
G1 X141.216 Y98.652 E.41198
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
M73 P44 R74
G1 X143.717 Y86.48 E.21925
G1 X141.641 Y98.582 E.40731
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.103 Y86.546 E.2275
G1 X142.05 Y98.514 E.37312
; CHANGE_LAYER
; Z_HEIGHT: 39.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 198/500
; update layer progress
M73 L198
M991 S0 P197 ;notify layer change
G17
G3 Z39.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z39.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.309 Y86.45 E.19321
G1 X141.216 Y98.652 E.41066
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.71 Y86.519 E.22057
G1 X141.641 Y98.582 E.40599
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
M73 P44 R73
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.096 Y86.585 E.22872
G1 X142.05 Y98.514 E.3719
; CHANGE_LAYER
; Z_HEIGHT: 39.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 199/500
; update layer progress
M73 L199
M991 S0 P198 ;notify layer change
G17
G3 Z40 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z39.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.302 Y86.489 E.19453
G1 X141.216 Y98.652 E.40934
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.703 Y86.558 E.22189
G1 X141.641 Y98.582 E.40466
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.09 Y86.624 E.22995
G1 X142.05 Y98.514 E.37067
; CHANGE_LAYER
; Z_HEIGHT: 40
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 200/500
; update layer progress
M73 L200
M991 S0 P199 ;notify layer change
G17
G3 Z40.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z40
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.295 Y86.529 E.19585
G1 X141.216 Y98.652 E.40801
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.696 Y86.597 E.22321
G1 X141.641 Y98.582 E.40334
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.083 Y86.664 E.23117
G1 X142.05 Y98.514 E.36945
; CHANGE_LAYER
; Z_HEIGHT: 40.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 201/500
; update layer progress
M73 L201
M991 S0 P200 ;notify layer change
G17
G3 Z40.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z40.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.288 Y86.568 E.19717
G1 X141.216 Y98.652 E.40669
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.69 Y86.637 E.22453
G1 X141.641 Y98.582 E.40202
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.076 Y86.703 E.2324
G1 X142.05 Y98.514 E.36822
; CHANGE_LAYER
; Z_HEIGHT: 40.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 202/500
; update layer progress
M73 L202
M991 S0 P201 ;notify layer change
G17
G3 Z40.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z40.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.282 Y86.607 E.19849
G1 X141.216 Y98.652 E.40537
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.683 Y86.676 E.22585
G1 X141.641 Y98.582 E.4007
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
M73 P44 R72
G1 X144.069 Y86.742 E.23362
G1 X142.05 Y98.514 E.367
; CHANGE_LAYER
; Z_HEIGHT: 40.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 203/500
; update layer progress
M73 L203
M991 S0 P202 ;notify layer change
G17
M73 P45 R72
G3 Z40.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z40.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.275 Y86.646 E.19982
G1 X141.216 Y98.652 E.40405
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.676 Y86.715 E.22718
G1 X141.641 Y98.582 E.39938
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.063 Y86.782 E.23484
G1 X142.05 Y98.514 E.36578
; CHANGE_LAYER
; Z_HEIGHT: 40.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 204/500
; update layer progress
M73 L204
M991 S0 P203 ;notify layer change
G17
G3 Z41 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z40.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.268 Y86.686 E.20114
G1 X141.216 Y98.652 E.40273
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.669 Y86.755 E.2285
G1 X141.641 Y98.582 E.39806
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.056 Y86.821 E.23607
G1 X142.05 Y98.514 E.36455
; CHANGE_LAYER
; Z_HEIGHT: 41
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 205/500
; update layer progress
M73 L205
M991 S0 P204 ;notify layer change
G17
G3 Z41.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z41
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.262 Y86.725 E.20246
G1 X141.216 Y98.652 E.40141
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.663 Y86.794 E.22982
G1 X141.641 Y98.582 E.39673
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.049 Y86.86 E.23729
G1 X142.05 Y98.514 E.36333
; CHANGE_LAYER
; Z_HEIGHT: 41.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 206/500
; update layer progress
M73 L206
M991 S0 P205 ;notify layer change
G17
G3 Z41.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z41.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.255 Y86.764 E.20378
G1 X141.216 Y98.652 E.40008
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.656 Y86.833 E.23114
G1 X141.641 Y98.582 E.39541
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.042 Y86.899 E.23852
G1 X142.05 Y98.514 E.3621
; CHANGE_LAYER
; Z_HEIGHT: 41.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
M73 P45 R71
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 207/500
; update layer progress
M73 L207
M991 S0 P206 ;notify layer change
G17
G3 Z41.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z41.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.248 Y86.804 E.2051
G1 X141.216 Y98.652 E.39876
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.649 Y86.872 E.23246
G1 X141.641 Y98.582 E.39409
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.036 Y86.939 E.23974
G1 X142.05 Y98.514 E.36088
; CHANGE_LAYER
; Z_HEIGHT: 41.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 208/500
; update layer progress
M73 L208
M991 S0 P207 ;notify layer change
G17
G3 Z41.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z41.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.241 Y86.843 E.20642
G1 X141.216 Y98.652 E.39744
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
M73 P46 R71
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.643 Y86.912 E.23379
G1 X141.641 Y98.582 E.39277
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.029 Y86.978 E.24097
G1 X142.05 Y98.514 E.35965
; CHANGE_LAYER
; Z_HEIGHT: 41.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 209/500
; update layer progress
M73 L209
M991 S0 P208 ;notify layer change
G17
G3 Z42 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z41.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.235 Y86.882 E.20775
G1 X141.216 Y98.652 E.39612
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.636 Y86.951 E.23511
G1 X141.641 Y98.582 E.39145
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.022 Y87.017 E.24219
G1 X142.05 Y98.514 E.35843
; CHANGE_LAYER
; Z_HEIGHT: 42
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 210/500
; update layer progress
M73 L210
M991 S0 P209 ;notify layer change
G17
G3 Z42.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z42
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.228 Y86.921 E.20907
G1 X141.216 Y98.652 E.3948
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.629 Y86.99 E.23643
G1 X141.641 Y98.582 E.39013
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.016 Y87.056 E.24342
G1 X142.05 Y98.514 E.35721
; CHANGE_LAYER
; Z_HEIGHT: 42.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 211/500
; update layer progress
M73 L211
M991 S0 P210 ;notify layer change
G17
G3 Z42.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z42.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
M73 P46 R70
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.221 Y86.961 E.21039
G1 X141.216 Y98.652 E.39348
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.622 Y87.029 E.23775
G1 X141.641 Y98.582 E.3888
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.009 Y87.096 E.24464
G1 X142.05 Y98.514 E.35598
; CHANGE_LAYER
; Z_HEIGHT: 42.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 212/500
; update layer progress
M73 L212
M991 S0 P211 ;notify layer change
G17
G3 Z42.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z42.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.214 Y87 E.21171
G1 X141.216 Y98.652 E.39215
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.616 Y87.069 E.23907
G1 X141.641 Y98.582 E.38748
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X144.002 Y87.135 E.24586
G1 X142.05 Y98.514 E.35476
; CHANGE_LAYER
; Z_HEIGHT: 42.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 213/500
; update layer progress
M73 L213
M991 S0 P212 ;notify layer change
G17
G3 Z42.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z42.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.208 Y87.039 E.21303
G1 X141.216 Y98.652 E.39083
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.609 Y87.108 E.24039
G1 X141.641 Y98.582 E.38616
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.995 Y87.174 E.24709
G1 X142.05 Y98.514 E.35353
; CHANGE_LAYER
; Z_HEIGHT: 42.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
M73 P47 R70
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 214/500
; update layer progress
M73 L214
M991 S0 P213 ;notify layer change
G17
G3 Z43 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z42.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.201 Y87.078 E.21435
G1 X141.216 Y98.652 E.38951
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.602 Y87.147 E.24172
G1 X141.641 Y98.582 E.38484
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.989 Y87.214 E.24831
G1 X142.05 Y98.514 E.35231
; CHANGE_LAYER
; Z_HEIGHT: 43
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 215/500
; update layer progress
M73 L215
M991 S0 P214 ;notify layer change
G17
G3 Z43.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z43
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
M73 P47 R69
G1 X143.194 Y87.118 E.21568
G1 X141.216 Y98.652 E.38819
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.595 Y87.186 E.24304
G1 X141.641 Y98.582 E.38352
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.982 Y87.253 E.24954
G1 X142.05 Y98.514 E.35108
; CHANGE_LAYER
; Z_HEIGHT: 43.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 216/500
; update layer progress
M73 L216
M991 S0 P215 ;notify layer change
G17
G3 Z43.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z43.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.187 Y87.157 E.217
G1 X141.216 Y98.652 E.38687
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.589 Y87.226 E.24436
G1 X141.641 Y98.582 E.38219
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.975 Y87.292 E.25076
G1 X142.05 Y98.514 E.34986
; CHANGE_LAYER
; Z_HEIGHT: 43.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 217/500
; update layer progress
M73 L217
M991 S0 P216 ;notify layer change
G17
G3 Z43.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z43.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.181 Y87.196 E.21832
G1 X141.216 Y98.652 E.38555
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.582 Y87.265 E.24568
G1 X141.641 Y98.582 E.38087
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.968 Y87.331 E.25199
G1 X142.05 Y98.514 E.34864
; CHANGE_LAYER
; Z_HEIGHT: 43.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 218/500
; update layer progress
M73 L218
M991 S0 P217 ;notify layer change
G17
G3 Z43.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z43.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.174 Y87.235 E.21964
G1 X141.216 Y98.652 E.38422
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.575 Y87.304 E.247
G1 X141.641 Y98.582 E.37955
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.962 Y87.371 E.25321
G1 X142.05 Y98.514 E.34741
; CHANGE_LAYER
; Z_HEIGHT: 43.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 219/500
; update layer progress
M73 L219
M991 S0 P218 ;notify layer change
G17
G3 Z44 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z43.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.167 Y87.275 E.22096
G1 X141.216 Y98.652 E.3829
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
M73 P47 R68
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
M73 P48 R68
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.568 Y87.344 E.24832
G1 X141.641 Y98.582 E.37823
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.955 Y87.41 E.25443
G1 X142.05 Y98.514 E.34619
; CHANGE_LAYER
; Z_HEIGHT: 44
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 220/500
; update layer progress
M73 L220
M991 S0 P219 ;notify layer change
G17
G3 Z44.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z44
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.161 Y87.314 E.22228
G1 X141.216 Y98.652 E.38158
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.562 Y87.383 E.24965
G1 X141.641 Y98.582 E.37691
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.948 Y87.449 E.25566
G1 X142.05 Y98.514 E.34496
; CHANGE_LAYER
; Z_HEIGHT: 44.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 221/500
; update layer progress
M73 L221
M991 S0 P220 ;notify layer change
G17
G3 Z44.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z44.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.154 Y87.353 E.22361
G1 X141.216 Y98.652 E.38026
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.555 Y87.422 E.25097
G1 X141.641 Y98.582 E.37559
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.941 Y87.488 E.25688
G1 X142.05 Y98.514 E.34374
; CHANGE_LAYER
; Z_HEIGHT: 44.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 222/500
; update layer progress
M73 L222
M991 S0 P221 ;notify layer change
G17
G3 Z44.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z44.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.147 Y87.393 E.22493
G1 X141.216 Y98.652 E.37894
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.548 Y87.461 E.25229
G1 X141.641 Y98.582 E.37426
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.935 Y87.528 E.25811
G1 X142.05 Y98.514 E.34251
; CHANGE_LAYER
; Z_HEIGHT: 44.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 223/500
; update layer progress
M73 L223
M991 S0 P222 ;notify layer change
G17
G3 Z44.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z44.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.14 Y87.432 E.22625
G1 X141.216 Y98.652 E.37762
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
M73 P48 R67
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.542 Y87.501 E.25361
G1 X141.641 Y98.582 E.37294
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.928 Y87.567 E.25933
G1 X142.05 Y98.514 E.34129
; CHANGE_LAYER
; Z_HEIGHT: 44.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 224/500
; update layer progress
M73 L224
M991 S0 P223 ;notify layer change
G17
G3 Z45 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z44.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.134 Y87.471 E.22757
G1 X141.216 Y98.652 E.37629
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.535 Y87.54 E.25493
G1 X141.641 Y98.582 E.37162
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
M73 P49 R67
G1 X143.921 Y87.606 E.26056
G1 X142.05 Y98.514 E.34007
; CHANGE_LAYER
; Z_HEIGHT: 45
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 225/500
; update layer progress
M73 L225
M991 S0 P224 ;notify layer change
G17
G3 Z45.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z45
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.127 Y87.51 E.22889
G1 X141.216 Y98.652 E.37497
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.528 Y87.579 E.25625
G1 X141.641 Y98.582 E.3703
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.914 Y87.645 E.26178
G1 X142.05 Y98.514 E.33884
; CHANGE_LAYER
; Z_HEIGHT: 45.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 226/500
; update layer progress
M73 L226
M991 S0 P225 ;notify layer change
G17
G3 Z45.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z45.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.12 Y87.55 E.23021
G1 X141.216 Y98.652 E.37365
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.521 Y87.618 E.25758
G1 X141.641 Y98.582 E.36898
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.908 Y87.685 E.263
G1 X142.05 Y98.514 E.33762
; CHANGE_LAYER
; Z_HEIGHT: 45.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 227/500
; update layer progress
M73 L227
M991 S0 P226 ;notify layer change
G17
G3 Z45.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z45.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.113 Y87.589 E.23154
G1 X141.216 Y98.652 E.37233
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.515 Y87.658 E.2589
M73 P49 R66
G1 X141.641 Y98.582 E.36766
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.901 Y87.724 E.26423
G1 X142.05 Y98.514 E.33639
; CHANGE_LAYER
; Z_HEIGHT: 45.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 228/500
; update layer progress
M73 L228
M991 S0 P227 ;notify layer change
G17
G3 Z45.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z45.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.107 Y87.628 E.23286
G1 X141.216 Y98.652 E.37101
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.508 Y87.697 E.26022
G1 X141.641 Y98.582 E.36633
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.894 Y87.763 E.26545
G1 X142.05 Y98.514 E.33517
; CHANGE_LAYER
; Z_HEIGHT: 45.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 229/500
; update layer progress
M73 L229
M991 S0 P228 ;notify layer change
G17
G3 Z46 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z45.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.1 Y87.667 E.23418
G1 X141.216 Y98.652 E.36968
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.501 Y87.736 E.26154
G1 X141.641 Y98.582 E.36501
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.888 Y87.803 E.26668
G1 X142.05 Y98.514 E.33394
; CHANGE_LAYER
; Z_HEIGHT: 46
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 230/500
; update layer progress
M73 L230
M991 S0 P229 ;notify layer change
G17
G3 Z46.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z46
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.093 Y87.707 E.2355
G1 X141.216 Y98.652 E.36836
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
M73 P50 R66
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.494 Y87.776 E.26286
G1 X141.641 Y98.582 E.36369
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.881 Y87.842 E.2679
G1 X142.05 Y98.514 E.33272
; CHANGE_LAYER
; Z_HEIGHT: 46.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 231/500
; update layer progress
M73 L231
M991 S0 P230 ;notify layer change
G17
G3 Z46.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z46.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.086 Y87.746 E.23682
G1 X141.216 Y98.652 E.36704
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.488 Y87.815 E.26418
G1 X141.641 Y98.582 E.36237
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
M73 P50 R65
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.874 Y87.881 E.26913
G1 X142.05 Y98.514 E.3315
; CHANGE_LAYER
; Z_HEIGHT: 46.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 232/500
; update layer progress
M73 L232
M991 S0 P231 ;notify layer change
G17
G3 Z46.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z46.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.08 Y87.785 E.23815
G1 X141.216 Y98.652 E.36572
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.481 Y87.854 E.26551
G1 X141.641 Y98.582 E.36105
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.867 Y87.92 E.27035
G1 X142.05 Y98.514 E.33027
; CHANGE_LAYER
; Z_HEIGHT: 46.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 233/500
; update layer progress
M73 L233
M991 S0 P232 ;notify layer change
G17
G3 Z46.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z46.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.073 Y87.825 E.23947
G1 X141.216 Y98.652 E.3644
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.474 Y87.893 E.26683
G1 X141.641 Y98.582 E.35973
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.861 Y87.96 E.27157
G1 X142.05 Y98.514 E.32905
; CHANGE_LAYER
; Z_HEIGHT: 46.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 234/500
; update layer progress
M73 L234
M991 S0 P233 ;notify layer change
G17
G3 Z47 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z46.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.066 Y87.864 E.24079
G1 X141.216 Y98.652 E.36308
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.467 Y87.933 E.26815
G1 X141.641 Y98.582 E.3584
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.854 Y87.999 E.2728
G1 X142.05 Y98.514 E.32782
; CHANGE_LAYER
; Z_HEIGHT: 47
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 235/500
; update layer progress
M73 L235
M991 S0 P234 ;notify layer change
G17
G3 Z47.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z47
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.059 Y87.903 E.24211
G1 X141.216 Y98.652 E.36175
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.461 Y87.972 E.26947
G1 X141.641 Y98.582 E.35708
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
M73 P51 R64
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.847 Y88.038 E.27402
G1 X142.05 Y98.514 E.3266
; CHANGE_LAYER
; Z_HEIGHT: 47.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 236/500
; update layer progress
M73 L236
M991 S0 P235 ;notify layer change
G17
G3 Z47.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z47.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.053 Y87.942 E.24343
G1 X141.216 Y98.652 E.36043
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.454 Y88.011 E.27079
G1 X141.641 Y98.582 E.35576
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.84 Y88.077 E.27525
G1 X142.05 Y98.514 E.32537
; CHANGE_LAYER
; Z_HEIGHT: 47.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 237/500
; update layer progress
M73 L237
M991 S0 P236 ;notify layer change
G17
G3 Z47.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z47.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.046 Y87.982 E.24475
G1 X141.216 Y98.652 E.35911
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.447 Y88.05 E.27211
G1 X141.641 Y98.582 E.35444
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.834 Y88.117 E.27647
G1 X142.05 Y98.514 E.32415
; CHANGE_LAYER
; Z_HEIGHT: 47.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 238/500
; update layer progress
M73 L238
M991 S0 P237 ;notify layer change
G17
G3 Z47.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z47.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.039 Y88.021 E.24608
G1 X141.216 Y98.652 E.35779
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.44 Y88.09 E.27344
G1 X141.641 Y98.582 E.35312
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.827 Y88.156 E.2777
G1 X142.05 Y98.514 E.32293
; CHANGE_LAYER
; Z_HEIGHT: 47.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 239/500
; update layer progress
M73 L239
M991 S0 P238 ;notify layer change
G17
G3 Z48 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z47.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.033 Y88.06 E.2474
G1 X141.216 Y98.652 E.35647
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.434 Y88.129 E.27476
G1 X141.641 Y98.582 E.3518
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.82 Y88.195 E.27892
G1 X142.05 Y98.514 E.3217
; CHANGE_LAYER
; Z_HEIGHT: 48
; LAYER_HEIGHT: 0.200001
; WIPE_START
M73 P51 R63
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 240/500
; update layer progress
M73 L240
M991 S0 P239 ;notify layer change
G17
G3 Z48.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z48
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.026 Y88.099 E.24872
G1 X141.216 Y98.652 E.35515
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.427 Y88.168 E.27608
G1 X141.641 Y98.582 E.35047
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.813 Y88.235 E.28014
G1 X142.05 Y98.514 E.32048
; CHANGE_LAYER
; Z_HEIGHT: 48.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 241/500
; update layer progress
M73 L241
M991 S0 P240 ;notify layer change
G17
G3 Z48.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z48.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.019 Y88.139 E.25004
G1 X141.216 Y98.652 E.35382
M73 P52 R63
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.42 Y88.208 E.2774
G1 X141.641 Y98.582 E.34915
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.807 Y88.274 E.28137
G1 X142.05 Y98.514 E.31925
; CHANGE_LAYER
; Z_HEIGHT: 48.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 242/500
; update layer progress
M73 L242
M991 S0 P241 ;notify layer change
G17
G3 Z48.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z48.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.012 Y88.178 E.25136
G1 X141.216 Y98.652 E.3525
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.414 Y88.247 E.27872
G1 X141.641 Y98.582 E.34783
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.8 Y88.313 E.28259
G1 X142.05 Y98.514 E.31803
; CHANGE_LAYER
; Z_HEIGHT: 48.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 243/500
; update layer progress
M73 L243
M991 S0 P242 ;notify layer change
G17
G3 Z48.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z48.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X143.006 Y88.217 E.25268
G1 X141.216 Y98.652 E.35118
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.407 Y88.286 E.28004
G1 X141.641 Y98.582 E.34651
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.793 Y88.352 E.28382
G1 X142.05 Y98.514 E.3168
; CHANGE_LAYER
; Z_HEIGHT: 48.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 244/500
; update layer progress
M73 L244
M991 S0 P243 ;notify layer change
G17
G3 Z49 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z48.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
M73 P52 R62
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.999 Y88.257 E.25401
G1 X141.216 Y98.652 E.34986
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.4 Y88.325 E.28137
G1 X141.641 Y98.582 E.34519
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.787 Y88.392 E.28504
G1 X142.05 Y98.514 E.31558
; CHANGE_LAYER
; Z_HEIGHT: 49
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 245/500
; update layer progress
M73 L245
M991 S0 P244 ;notify layer change
G17
G3 Z49.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z49
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.992 Y88.296 E.25533
G1 X141.216 Y98.652 E.34854
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.393 Y88.365 E.28269
G1 X141.641 Y98.582 E.34387
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.78 Y88.431 E.28627
G1 X142.05 Y98.514 E.31436
; CHANGE_LAYER
; Z_HEIGHT: 49.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 246/500
; update layer progress
M73 L246
M991 S0 P245 ;notify layer change
G17
G3 Z49.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z49.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.985 Y88.335 E.25665
G1 X141.216 Y98.652 E.34722
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.387 Y88.404 E.28401
G1 X141.641 Y98.582 E.34254
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
M73 P53 R62
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.773 Y88.47 E.28749
G1 X142.05 Y98.514 E.31313
; CHANGE_LAYER
; Z_HEIGHT: 49.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 247/500
; update layer progress
M73 L247
M991 S0 P246 ;notify layer change
G17
G3 Z49.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z49.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.979 Y88.374 E.25797
G1 X141.216 Y98.652 E.34589
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.38 Y88.443 E.28533
G1 X141.641 Y98.582 E.34122
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.766 Y88.509 E.28871
G1 X142.05 Y98.514 E.31191
; CHANGE_LAYER
; Z_HEIGHT: 49.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 248/500
; update layer progress
M73 L248
M991 S0 P247 ;notify layer change
G17
G3 Z49.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z49.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
M73 P53 R61
G1 X144.293 Y80.709 E.61062
G1 X142.972 Y88.414 E.25929
G1 X141.216 Y98.652 E.34457
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.373 Y88.482 E.28665
G1 X141.641 Y98.582 E.3399
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.76 Y88.549 E.28994
G1 X142.05 Y98.514 E.31068
; CHANGE_LAYER
; Z_HEIGHT: 49.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 249/500
; update layer progress
M73 L249
M991 S0 P248 ;notify layer change
G17
G3 Z50 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z49.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.965 Y88.453 E.26061
G1 X141.216 Y98.652 E.34325
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.366 Y88.522 E.28797
G1 X141.641 Y98.582 E.33858
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.753 Y88.588 E.29116
G1 X142.05 Y98.514 E.30946
; CHANGE_LAYER
; Z_HEIGHT: 50
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 250/500
; update layer progress
M73 L250
M991 S0 P249 ;notify layer change
G17
G3 Z50.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z50
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.958 Y88.492 E.26194
G1 X141.216 Y98.652 E.34193
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.36 Y88.561 E.2893
G1 X141.641 Y98.582 E.33726
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.746 Y88.627 E.29239
G1 X142.05 Y98.514 E.30823
; CHANGE_LAYER
; Z_HEIGHT: 50.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 251/500
; update layer progress
M73 L251
M991 S0 P250 ;notify layer change
G17
G3 Z50.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z50.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.952 Y88.531 E.26326
G1 X141.216 Y98.652 E.34061
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.353 Y88.6 E.29062
G1 X141.641 Y98.582 E.33594
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.739 Y88.667 E.29361
G1 X142.05 Y98.514 E.30701
; CHANGE_LAYER
; Z_HEIGHT: 50.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 252/500
; update layer progress
M73 L252
M991 S0 P251 ;notify layer change
G17
G3 Z50.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z50.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
M73 P54 R61
G1 X142.945 Y88.571 E.26458
G1 X141.216 Y98.652 E.33929
G1 X141.631 Y98.641 F20000
M73 P54 R60
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.346 Y88.64 E.29194
G1 X141.641 Y98.582 E.33461
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.733 Y88.706 E.29484
G1 X142.05 Y98.514 E.30579
; CHANGE_LAYER
; Z_HEIGHT: 50.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 253/500
; update layer progress
M73 L253
M991 S0 P252 ;notify layer change
G17
G3 Z50.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z50.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.938 Y88.61 E.2659
G1 X141.216 Y98.652 E.33796
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.339 Y88.679 E.29326
G1 X141.641 Y98.582 E.33329
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.726 Y88.745 E.29606
G1 X142.05 Y98.514 E.30456
; CHANGE_LAYER
; Z_HEIGHT: 50.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 254/500
; update layer progress
M73 L254
M991 S0 P253 ;notify layer change
G17
G3 Z51 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z50.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.932 Y88.649 E.26722
G1 X141.216 Y98.652 E.33664
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.333 Y88.718 E.29458
G1 X141.641 Y98.582 E.33197
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.719 Y88.784 E.29728
G1 X142.05 Y98.514 E.30334
; CHANGE_LAYER
; Z_HEIGHT: 51
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 255/500
; update layer progress
M73 L255
M991 S0 P254 ;notify layer change
G17
G3 Z51.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z51
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.925 Y88.688 E.26854
G1 X141.216 Y98.652 E.33532
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.326 Y88.757 E.2959
G1 X141.641 Y98.582 E.33065
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.712 Y88.824 E.29851
G1 X142.05 Y98.514 E.30211
; CHANGE_LAYER
; Z_HEIGHT: 51.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 256/500
; update layer progress
M73 L256
M991 S0 P255 ;notify layer change
G17
G3 Z51.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z51.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.918 Y88.728 E.26987
G1 X141.216 Y98.652 E.334
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
M73 P54 R59
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.319 Y88.797 E.29723
G1 X141.641 Y98.582 E.32933
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.706 Y88.863 E.29973
G1 X142.05 Y98.514 E.30089
; CHANGE_LAYER
; Z_HEIGHT: 51.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 257/500
; update layer progress
M73 L257
M991 S0 P256 ;notify layer change
G17
G3 Z51.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z51.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.911 Y88.767 E.27119
G1 X141.216 Y98.652 E.33268
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.313 Y88.836 E.29855
G1 X141.641 Y98.582 E.32801
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
M73 P55 R59
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.699 Y88.902 E.30096
G1 X142.05 Y98.514 E.29966
; CHANGE_LAYER
; Z_HEIGHT: 51.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 258/500
; update layer progress
M73 L258
M991 S0 P257 ;notify layer change
G17
G3 Z51.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z51.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.905 Y88.806 E.27251
G1 X141.216 Y98.652 E.33136
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.306 Y88.875 E.29987
G1 X141.641 Y98.582 E.32668
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.692 Y88.941 E.30218
G1 X142.05 Y98.514 E.29844
; CHANGE_LAYER
; Z_HEIGHT: 51.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 259/500
; update layer progress
M73 L259
M991 S0 P258 ;notify layer change
G17
G3 Z52 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z51.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.898 Y88.846 E.27383
G1 X141.216 Y98.652 E.33003
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.299 Y88.914 E.30119
G1 X141.641 Y98.582 E.32536
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.685 Y88.981 E.30341
G1 X142.05 Y98.514 E.29722
; CHANGE_LAYER
; Z_HEIGHT: 52
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 260/500
; update layer progress
M73 L260
M991 S0 P259 ;notify layer change
G17
G3 Z52.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z52
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.891 Y88.885 E.27515
G1 X141.216 Y98.652 E.32871
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
M73 P55 R58
G1 X143.292 Y88.954 E.30251
G1 X141.641 Y98.582 E.32404
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.679 Y89.02 E.30463
G1 X142.05 Y98.514 E.29599
; CHANGE_LAYER
; Z_HEIGHT: 52.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 261/500
; update layer progress
M73 L261
M991 S0 P260 ;notify layer change
G17
G3 Z52.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z52.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.884 Y88.924 E.27647
G1 X141.216 Y98.652 E.32739
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.286 Y88.993 E.30383
G1 X141.641 Y98.582 E.32272
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.672 Y89.059 E.30585
G1 X142.05 Y98.514 E.29477
; CHANGE_LAYER
; Z_HEIGHT: 52.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 262/500
; update layer progress
M73 L262
M991 S0 P261 ;notify layer change
G17
G3 Z52.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z52.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.878 Y88.963 E.2778
G1 X141.216 Y98.652 E.32607
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.279 Y89.032 E.30516
G1 X141.641 Y98.582 E.3214
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.665 Y89.098 E.30708
G1 X142.05 Y98.514 E.29354
; CHANGE_LAYER
; Z_HEIGHT: 52.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 263/500
; update layer progress
M73 L263
M991 S0 P262 ;notify layer change
G17
G3 Z52.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z52.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
M73 P56 R58
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.871 Y89.003 E.27912
G1 X141.216 Y98.652 E.32475
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.272 Y89.071 E.30648
G1 X141.641 Y98.582 E.32008
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.659 Y89.138 E.3083
G1 X142.05 Y98.514 E.29232
; CHANGE_LAYER
; Z_HEIGHT: 52.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 264/500
; update layer progress
M73 L264
M991 S0 P263 ;notify layer change
G17
G3 Z53 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z52.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.864 Y89.042 E.28044
G1 X141.216 Y98.652 E.32343
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.265 Y89.111 E.3078
G1 X141.641 Y98.582 E.31875
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
M73 P56 R57
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.652 Y89.177 E.30953
G1 X142.05 Y98.514 E.29109
; CHANGE_LAYER
; Z_HEIGHT: 53
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 265/500
; update layer progress
M73 L265
M991 S0 P264 ;notify layer change
G17
G3 Z53.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z53
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.857 Y89.081 E.28176
G1 X141.216 Y98.652 E.3221
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.259 Y89.15 E.30912
G1 X141.641 Y98.582 E.31743
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.645 Y89.216 E.31075
G1 X142.05 Y98.514 E.28987
; CHANGE_LAYER
; Z_HEIGHT: 53.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 266/500
; update layer progress
M73 L266
M991 S0 P265 ;notify layer change
G17
G3 Z53.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z53.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.851 Y89.12 E.28308
G1 X141.216 Y98.652 E.32078
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.252 Y89.189 E.31044
G1 X141.641 Y98.582 E.31611
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.638 Y89.256 E.31198
G1 X142.05 Y98.514 E.28865
; CHANGE_LAYER
; Z_HEIGHT: 53.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 267/500
; update layer progress
M73 L267
M991 S0 P266 ;notify layer change
G17
G3 Z53.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z53.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.844 Y89.16 E.2844
G1 X141.216 Y98.652 E.31946
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.245 Y89.229 E.31177
G1 X141.641 Y98.582 E.31479
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.632 Y89.295 E.3132
G1 X142.05 Y98.514 E.28742
; CHANGE_LAYER
; Z_HEIGHT: 53.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 268/500
; update layer progress
M73 L268
M991 S0 P267 ;notify layer change
G17
G3 Z53.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z53.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.837 Y89.199 E.28573
G1 X141.216 Y98.652 E.31814
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.238 Y89.268 E.31309
G1 X141.641 Y98.582 E.31347
M73 P57 R57
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
M73 P57 R56
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.625 Y89.334 E.31442
G1 X142.05 Y98.514 E.2862
; CHANGE_LAYER
; Z_HEIGHT: 53.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 269/500
; update layer progress
M73 L269
M991 S0 P268 ;notify layer change
G17
G3 Z54 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z53.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.83 Y89.238 E.28705
G1 X141.216 Y98.652 E.31682
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.232 Y89.307 E.31441
G1 X141.641 Y98.582 E.31214
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.618 Y89.373 E.31565
G1 X142.05 Y98.514 E.28497
; CHANGE_LAYER
; Z_HEIGHT: 54
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 270/500
; update layer progress
M73 L270
M991 S0 P269 ;notify layer change
G17
G3 Z54.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z54
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.824 Y89.278 E.28837
G1 X141.216 Y98.652 E.3155
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.225 Y89.346 E.31573
G1 X141.641 Y98.582 E.31082
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.611 Y89.413 E.31687
G1 X142.05 Y98.514 E.28375
; CHANGE_LAYER
; Z_HEIGHT: 54.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 271/500
; update layer progress
M73 L271
M991 S0 P270 ;notify layer change
G17
G3 Z54.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z54.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.817 Y89.317 E.28969
G1 X141.216 Y98.652 E.31417
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.218 Y89.386 E.31705
G1 X141.641 Y98.582 E.3095
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.605 Y89.452 E.3181
G1 X142.05 Y98.514 E.28252
; CHANGE_LAYER
; Z_HEIGHT: 54.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 272/500
; update layer progress
M73 L272
M991 S0 P271 ;notify layer change
G17
G3 Z54.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z54.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.81 Y89.356 E.29101
G1 X141.216 Y98.652 E.31285
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.211 Y89.425 E.31837
G1 X141.641 Y98.582 E.30818
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.598 Y89.491 E.31932
M73 P57 R55
G1 X142.05 Y98.514 E.2813
; CHANGE_LAYER
; Z_HEIGHT: 54.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 273/500
; update layer progress
M73 L273
M991 S0 P272 ;notify layer change
G17
G3 Z54.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z54.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.804 Y89.395 E.29233
G1 X141.216 Y98.652 E.31153
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.205 Y89.464 E.3197
G1 X141.641 Y98.582 E.30686
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.591 Y89.53 E.32055
G1 X142.05 Y98.514 E.28008
; CHANGE_LAYER
; Z_HEIGHT: 54.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 274/500
; update layer progress
M73 L274
M991 S0 P273 ;notify layer change
G17
G3 Z55 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z54.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
M73 P58 R55
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.797 Y89.435 E.29366
G1 X141.216 Y98.652 E.31021
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.198 Y89.503 E.32102
G1 X141.641 Y98.582 E.30554
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.584 Y89.57 E.32177
G1 X142.05 Y98.514 E.27885
; CHANGE_LAYER
; Z_HEIGHT: 55
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 275/500
; update layer progress
M73 L275
M991 S0 P274 ;notify layer change
G17
G3 Z55.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z55
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.79 Y89.474 E.29498
G1 X141.216 Y98.652 E.30889
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.191 Y89.543 E.32234
G1 X141.641 Y98.582 E.30421
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.578 Y89.609 E.32299
G1 X142.05 Y98.514 E.27763
; CHANGE_LAYER
; Z_HEIGHT: 55.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 276/500
; update layer progress
M73 L276
M991 S0 P275 ;notify layer change
G17
G3 Z55.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z55.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.783 Y89.513 E.2963
G1 X141.216 Y98.652 E.30757
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.185 Y89.582 E.32366
G1 X141.641 Y98.582 E.30289
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.571 Y89.648 E.32422
G1 X142.05 Y98.514 E.2764
; CHANGE_LAYER
; Z_HEIGHT: 55.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 277/500
; update layer progress
M73 L277
M991 S0 P276 ;notify layer change
G17
M73 P58 R54
G3 Z55.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z55.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.777 Y89.552 E.29762
G1 X141.216 Y98.652 E.30624
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.178 Y89.621 E.32498
G1 X141.641 Y98.582 E.30157
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.564 Y89.688 E.32544
G1 X142.05 Y98.514 E.27518
; CHANGE_LAYER
; Z_HEIGHT: 55.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 278/500
; update layer progress
M73 L278
M991 S0 P277 ;notify layer change
G17
G3 Z55.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z55.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.77 Y89.592 E.29894
G1 X141.216 Y98.652 E.30492
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.171 Y89.661 E.3263
G1 X141.641 Y98.582 E.30025
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.558 Y89.727 E.32667
G1 X142.05 Y98.514 E.27395
; CHANGE_LAYER
; Z_HEIGHT: 55.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 279/500
; update layer progress
M73 L279
M991 S0 P278 ;notify layer change
G17
G3 Z56 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z55.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.763 Y89.631 E.30026
G1 X141.216 Y98.652 E.3036
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
M73 P59 R54
G1 X143.164 Y89.7 E.32763
G1 X141.641 Y98.582 E.29893
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.551 Y89.766 E.32789
G1 X142.05 Y98.514 E.27273
; CHANGE_LAYER
; Z_HEIGHT: 56
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 280/500
; update layer progress
M73 L280
M991 S0 P279 ;notify layer change
G17
G3 Z56.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z56
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.756 Y89.67 E.30159
G1 X141.216 Y98.652 E.30228
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.158 Y89.739 E.32895
G1 X141.641 Y98.582 E.29761
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.544 Y89.805 E.32912
G1 X142.05 Y98.514 E.27151
; CHANGE_LAYER
; Z_HEIGHT: 56.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 281/500
; update layer progress
M73 L281
M991 S0 P280 ;notify layer change
G17
G3 Z56.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z56.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
M73 P59 R53
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.75 Y89.71 E.30291
G1 X141.216 Y98.652 E.30096
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.151 Y89.778 E.33027
G1 X141.641 Y98.582 E.29628
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.537 Y89.845 E.33034
G1 X142.05 Y98.514 E.27028
; CHANGE_LAYER
; Z_HEIGHT: 56.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 282/500
; update layer progress
M73 L282
M991 S0 P281 ;notify layer change
G17
G3 Z56.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z56.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.743 Y89.749 E.30423
G1 X141.216 Y98.652 E.29964
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.144 Y89.818 E.33159
G1 X141.641 Y98.582 E.29496
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.531 Y89.884 E.33156
G1 X142.05 Y98.514 E.26906
; CHANGE_LAYER
; Z_HEIGHT: 56.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 283/500
; update layer progress
M73 L283
M991 S0 P282 ;notify layer change
G17
G3 Z56.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z56.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.736 Y89.788 E.30555
G1 X141.216 Y98.652 E.29831
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.137 Y89.857 E.33291
G1 X141.641 Y98.582 E.29364
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.524 Y89.923 E.33279
G1 X142.05 Y98.514 E.26783
; CHANGE_LAYER
; Z_HEIGHT: 56.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 284/500
; update layer progress
M73 L284
M991 S0 P283 ;notify layer change
G17
G3 Z57 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z56.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.729 Y89.827 E.30687
G1 X141.216 Y98.652 E.29699
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.131 Y89.896 E.33423
G1 X141.641 Y98.582 E.29232
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.517 Y89.962 E.33401
G1 X142.05 Y98.514 E.26661
; CHANGE_LAYER
; Z_HEIGHT: 57
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
M73 P60 R53
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 285/500
; update layer progress
M73 L285
M991 S0 P284 ;notify layer change
G17
G3 Z57.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z57
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.723 Y89.867 E.3082
M73 P60 R52
G1 X141.216 Y98.652 E.29567
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.124 Y89.935 E.33556
G1 X141.641 Y98.582 E.291
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.51 Y90.002 E.33524
G1 X142.05 Y98.514 E.26538
; CHANGE_LAYER
; Z_HEIGHT: 57.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 286/500
; update layer progress
M73 L286
M991 S0 P285 ;notify layer change
G17
G3 Z57.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z57.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.716 Y89.906 E.30952
G1 X141.216 Y98.652 E.29435
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.117 Y89.975 E.33688
G1 X141.641 Y98.582 E.28968
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.504 Y90.041 E.33646
G1 X142.05 Y98.514 E.26416
; CHANGE_LAYER
; Z_HEIGHT: 57.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 287/500
; update layer progress
M73 L287
M991 S0 P286 ;notify layer change
G17
G3 Z57.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z57.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.709 Y89.945 E.31084
G1 X141.216 Y98.652 E.29303
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.11 Y90.014 E.3382
G1 X141.641 Y98.582 E.28835
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.497 Y90.08 E.33769
G1 X142.05 Y98.514 E.26294
; CHANGE_LAYER
; Z_HEIGHT: 57.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 288/500
; update layer progress
M73 L288
M991 S0 P287 ;notify layer change
G17
G3 Z57.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z57.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.703 Y89.984 E.31216
G1 X141.216 Y98.652 E.2917
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.104 Y90.053 E.33952
G1 X141.641 Y98.582 E.28703
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.49 Y90.12 E.33891
G1 X142.05 Y98.514 E.26171
; CHANGE_LAYER
; Z_HEIGHT: 57.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 289/500
; update layer progress
M73 L289
M991 S0 P288 ;notify layer change
G17
G3 Z58 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z57.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.696 Y90.024 E.31348
G1 X141.216 Y98.652 E.29038
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
M73 P60 R51
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.097 Y90.093 E.34084
G1 X141.641 Y98.582 E.28571
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.483 Y90.159 E.34013
G1 X142.05 Y98.514 E.26049
; CHANGE_LAYER
; Z_HEIGHT: 58
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 290/500
; update layer progress
M73 L290
M991 S0 P289 ;notify layer change
G17
G3 Z58.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z58
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.689 Y90.063 E.3148
G1 X141.216 Y98.652 E.28906
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
M73 P61 R51
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.09 Y90.132 E.34216
G1 X141.641 Y98.582 E.28439
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.477 Y90.198 E.34136
G1 X142.05 Y98.514 E.25926
; CHANGE_LAYER
; Z_HEIGHT: 58.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 291/500
; update layer progress
M73 L291
M991 S0 P290 ;notify layer change
G17
G3 Z58.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z58.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.682 Y90.102 E.31613
G1 X141.216 Y98.652 E.28774
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.084 Y90.171 E.34349
G1 X141.641 Y98.582 E.28307
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.47 Y90.237 E.34258
G1 X142.05 Y98.514 E.25804
; CHANGE_LAYER
; Z_HEIGHT: 58.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 292/500
; update layer progress
M73 L292
M991 S0 P291 ;notify layer change
G17
G3 Z58.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z58.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.676 Y90.142 E.31745
G1 X141.216 Y98.652 E.28642
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.077 Y90.21 E.34481
G1 X141.641 Y98.582 E.28175
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.463 Y90.277 E.34381
G1 X142.05 Y98.514 E.25681
; CHANGE_LAYER
; Z_HEIGHT: 58.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 293/500
; update layer progress
M73 L293
M991 S0 P292 ;notify layer change
G17
G3 Z58.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z58.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.669 Y90.181 E.31877
G1 X141.216 Y98.652 E.2851
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
M73 P61 R50
G1 X144.834 Y79.965 E.63088
G1 X143.07 Y90.25 E.34613
G1 X141.641 Y98.582 E.28042
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.456 Y90.316 E.34503
G1 X142.05 Y98.514 E.25559
; CHANGE_LAYER
; Z_HEIGHT: 58.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 294/500
; update layer progress
M73 L294
M991 S0 P293 ;notify layer change
G17
G3 Z59 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z58.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.662 Y90.22 E.32009
G1 X141.216 Y98.652 E.28377
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.063 Y90.289 E.34745
G1 X141.641 Y98.582 E.2791
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.45 Y90.355 E.34626
G1 X142.05 Y98.514 E.25437
; CHANGE_LAYER
; Z_HEIGHT: 59
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 295/500
; update layer progress
M73 L295
M991 S0 P294 ;notify layer change
G17
G3 Z59.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z59
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.655 Y90.259 E.32141
G1 X141.216 Y98.652 E.28245
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.057 Y90.328 E.34877
G1 X141.641 Y98.582 E.27778
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.443 Y90.394 E.34748
M73 P62 R50
G1 X142.05 Y98.514 E.25314
; CHANGE_LAYER
; Z_HEIGHT: 59.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 296/500
; update layer progress
M73 L296
M991 S0 P295 ;notify layer change
G17
G3 Z59.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z59.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.649 Y90.299 E.32273
G1 X141.216 Y98.652 E.28113
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.05 Y90.367 E.35009
G1 X141.641 Y98.582 E.27646
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.436 Y90.434 E.3487
G1 X142.05 Y98.514 E.25192
; CHANGE_LAYER
; Z_HEIGHT: 59.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 297/500
; update layer progress
M73 L297
M991 S0 P296 ;notify layer change
G17
G3 Z59.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z59.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.642 Y90.338 E.32406
G1 X141.216 Y98.652 E.27981
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.043 Y90.407 E.35142
G1 X141.641 Y98.582 E.27514
M73 P62 R49
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.43 Y90.473 E.34993
G1 X142.05 Y98.514 E.25069
; CHANGE_LAYER
; Z_HEIGHT: 59.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 298/500
; update layer progress
M73 L298
M991 S0 P297 ;notify layer change
G17
G3 Z59.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z59.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.635 Y90.377 E.32538
G1 X141.216 Y98.652 E.27849
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.036 Y90.446 E.35274
G1 X141.641 Y98.582 E.27382
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.423 Y90.512 E.35115
G1 X142.05 Y98.514 E.24947
; CHANGE_LAYER
; Z_HEIGHT: 59.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 299/500
; update layer progress
M73 L299
M991 S0 P298 ;notify layer change
G17
G3 Z60 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z59.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.628 Y90.416 E.3267
G1 X141.216 Y98.652 E.27717
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.03 Y90.485 E.35406
G1 X141.641 Y98.582 E.27249
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.416 Y90.551 E.35238
G1 X142.05 Y98.514 E.24824
; CHANGE_LAYER
; Z_HEIGHT: 60
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 300/500
; update layer progress
M73 L300
M991 S0 P299 ;notify layer change
G17
G3 Z60.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z60
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.622 Y90.456 E.32802
G1 X141.216 Y98.652 E.27584
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.023 Y90.524 E.35538
G1 X141.641 Y98.582 E.27117
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.409 Y90.591 E.3536
G1 X142.05 Y98.514 E.24702
; CHANGE_LAYER
; Z_HEIGHT: 60.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 301/500
; update layer progress
M73 L301
M991 S0 P300 ;notify layer change
G17
G3 Z60.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z60.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.615 Y90.495 E.32934
G1 X141.216 Y98.652 E.27452
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
M73 P63 R49
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.016 Y90.564 E.3567
G1 X141.641 Y98.582 E.26985
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
M73 P63 R48
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.403 Y90.63 E.35483
G1 X142.05 Y98.514 E.2458
; CHANGE_LAYER
; Z_HEIGHT: 60.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 302/500
; update layer progress
M73 L302
M991 S0 P301 ;notify layer change
G17
G3 Z60.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z60.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.608 Y90.534 E.33066
G1 X141.216 Y98.652 E.2732
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.009 Y90.603 E.35802
G1 X141.641 Y98.582 E.26853
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.396 Y90.669 E.35605
G1 X142.05 Y98.514 E.24457
; CHANGE_LAYER
; Z_HEIGHT: 60.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 303/500
; update layer progress
M73 L303
M991 S0 P302 ;notify layer change
G17
G3 Z60.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z60.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.601 Y90.573 E.33199
G1 X141.216 Y98.652 E.27188
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X143.003 Y90.642 E.35935
G1 X141.641 Y98.582 E.26721
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.389 Y90.709 E.35727
G1 X142.05 Y98.514 E.24335
; CHANGE_LAYER
; Z_HEIGHT: 60.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 304/500
; update layer progress
M73 L304
M991 S0 P303 ;notify layer change
G17
G3 Z61 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z60.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.595 Y90.613 E.33331
G1 X141.216 Y98.652 E.27056
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.996 Y90.682 E.36067
G1 X141.641 Y98.582 E.26589
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.382 Y90.748 E.3585
G1 X142.05 Y98.514 E.24212
; CHANGE_LAYER
; Z_HEIGHT: 61
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 305/500
; update layer progress
M73 L305
M991 S0 P304 ;notify layer change
G17
G3 Z61.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z61
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.588 Y90.652 E.33463
G1 X141.216 Y98.652 E.26924
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.989 Y90.721 E.36199
G1 X141.641 Y98.582 E.26456
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
M73 P63 R47
G1 X143.376 Y90.787 E.35972
G1 X142.05 Y98.514 E.2409
; CHANGE_LAYER
; Z_HEIGHT: 61.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 306/500
; update layer progress
M73 L306
M991 S0 P305 ;notify layer change
G17
G3 Z61.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z61.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.581 Y90.691 E.33595
G1 X141.216 Y98.652 E.26791
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.982 Y90.76 E.36331
G1 X141.641 Y98.582 E.26324
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
M73 P64 R47
G1 X145.355 Y79.249 E.60246
G1 X143.369 Y90.826 E.36095
G1 X142.05 Y98.514 E.23967
; CHANGE_LAYER
; Z_HEIGHT: 61.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 307/500
; update layer progress
M73 L307
M991 S0 P306 ;notify layer change
G17
G3 Z61.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z61.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.575 Y90.731 E.33727
G1 X141.216 Y98.652 E.26659
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.976 Y90.799 E.36463
G1 X141.641 Y98.582 E.26192
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.362 Y90.866 E.36217
G1 X142.05 Y98.514 E.23845
; CHANGE_LAYER
; Z_HEIGHT: 61.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 308/500
; update layer progress
M73 L308
M991 S0 P307 ;notify layer change
G17
G3 Z61.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z61.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.568 Y90.77 E.33859
G1 X141.216 Y98.652 E.26527
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.969 Y90.839 E.36595
G1 X141.641 Y98.582 E.2606
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.355 Y90.905 E.3634
G1 X142.05 Y98.514 E.23723
; CHANGE_LAYER
; Z_HEIGHT: 61.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 309/500
; update layer progress
M73 L309
M991 S0 P308 ;notify layer change
G17
G3 Z62 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z61.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.561 Y90.809 E.33992
G1 X141.216 Y98.652 E.26395
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.962 Y90.878 E.36728
G1 X141.641 Y98.582 E.25928
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.349 Y90.944 E.36462
G1 X142.05 Y98.514 E.236
; CHANGE_LAYER
; Z_HEIGHT: 62
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
M73 P64 R46
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 310/500
; update layer progress
M73 L310
M991 S0 P309 ;notify layer change
G17
G3 Z62.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z62
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.554 Y90.848 E.34124
G1 X141.216 Y98.652 E.26263
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.956 Y90.917 E.3686
G1 X141.641 Y98.582 E.25796
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.342 Y90.983 E.36584
G1 X142.05 Y98.514 E.23478
; CHANGE_LAYER
; Z_HEIGHT: 62.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 311/500
; update layer progress
M73 L311
M991 S0 P310 ;notify layer change
G17
G3 Z62.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z62.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.548 Y90.888 E.34256
G1 X141.216 Y98.652 E.26131
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.949 Y90.956 E.36992
G1 X141.641 Y98.582 E.25663
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.335 Y91.023 E.36707
G1 X142.05 Y98.514 E.23355
; CHANGE_LAYER
; Z_HEIGHT: 62.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 312/500
; update layer progress
M73 L312
M991 S0 P311 ;notify layer change
G17
G3 Z62.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z62.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.541 Y90.927 E.34388
G1 X141.216 Y98.652 E.25998
G1 X141.631 Y98.641 F20000
M73 P65 R46
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.942 Y90.996 E.37124
G1 X141.641 Y98.582 E.25531
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.329 Y91.062 E.36829
G1 X142.05 Y98.514 E.23233
; CHANGE_LAYER
; Z_HEIGHT: 62.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 313/500
; update layer progress
M73 L313
M991 S0 P312 ;notify layer change
G17
G3 Z62.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z62.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.534 Y90.966 E.3452
G1 X141.216 Y98.652 E.25866
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.935 Y91.035 E.37256
G1 X141.641 Y98.582 E.25399
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.322 Y91.101 E.36952
G1 X142.05 Y98.514 E.2311
; CHANGE_LAYER
; Z_HEIGHT: 62.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 314/500
; update layer progress
M73 L314
M991 S0 P313 ;notify layer change
G17
G3 Z63 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z62.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
M73 P65 R45
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.527 Y91.005 E.34652
G1 X141.216 Y98.652 E.25734
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.929 Y91.074 E.37388
G1 X141.641 Y98.582 E.25267
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.315 Y91.141 E.37074
G1 X142.05 Y98.514 E.22988
; CHANGE_LAYER
; Z_HEIGHT: 63
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 315/500
; update layer progress
M73 L315
M991 S0 P314 ;notify layer change
G17
G3 Z63.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z63
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.521 Y91.045 E.34785
G1 X141.216 Y98.652 E.25602
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.922 Y91.114 E.37521
G1 X141.641 Y98.582 E.25135
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.308 Y91.18 E.37197
G1 X142.05 Y98.514 E.22866
; CHANGE_LAYER
; Z_HEIGHT: 63.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 316/500
; update layer progress
M73 L316
M991 S0 P315 ;notify layer change
G17
G3 Z63.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z63.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.514 Y91.084 E.34917
G1 X141.216 Y98.652 E.2547
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.915 Y91.153 E.37653
G1 X141.641 Y98.582 E.25003
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.302 Y91.219 E.37319
G1 X142.05 Y98.514 E.22743
; CHANGE_LAYER
; Z_HEIGHT: 63.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 317/500
; update layer progress
M73 L317
M991 S0 P316 ;notify layer change
G17
G3 Z63.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z63.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.507 Y91.123 E.35049
G1 X141.216 Y98.652 E.25338
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.908 Y91.192 E.37785
G1 X141.641 Y98.582 E.2487
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
M73 P66 R45
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.295 Y91.258 E.37441
G1 X142.05 Y98.514 E.22621
; CHANGE_LAYER
; Z_HEIGHT: 63.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 318/500
; update layer progress
M73 L318
M991 S0 P317 ;notify layer change
G17
G3 Z63.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z63.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
M73 P66 R44
G1 X142.5 Y91.163 E.35181
G1 X141.216 Y98.652 E.25205
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.902 Y91.231 E.37917
G1 X141.641 Y98.582 E.24738
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.288 Y91.298 E.37564
G1 X142.05 Y98.514 E.22498
; CHANGE_LAYER
; Z_HEIGHT: 63.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 319/500
; update layer progress
M73 L319
M991 S0 P318 ;notify layer change
G17
G3 Z64 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z63.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.494 Y91.202 E.35313
G1 X141.216 Y98.652 E.25073
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.895 Y91.271 E.38049
G1 X141.641 Y98.582 E.24606
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.281 Y91.337 E.37686
G1 X142.05 Y98.514 E.22376
; CHANGE_LAYER
; Z_HEIGHT: 64
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 320/500
; update layer progress
M73 L320
M991 S0 P319 ;notify layer change
G17
G3 Z64.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z64
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.487 Y91.241 E.35445
G1 X141.216 Y98.652 E.24941
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.888 Y91.31 E.38181
G1 X141.641 Y98.582 E.24474
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.275 Y91.376 E.37809
G1 X142.05 Y98.514 E.22253
; CHANGE_LAYER
; Z_HEIGHT: 64.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 321/500
; update layer progress
M73 L321
M991 S0 P320 ;notify layer change
G17
G3 Z64.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z64.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.48 Y91.28 E.35578
G1 X141.216 Y98.652 E.24809
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.881 Y91.349 E.38314
G1 X141.641 Y98.582 E.24342
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.268 Y91.415 E.37931
G1 X142.05 Y98.514 E.22131
; CHANGE_LAYER
; Z_HEIGHT: 64.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 322/500
; update layer progress
M73 L322
M991 S0 P321 ;notify layer change
G17
G3 Z64.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z64.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.474 Y91.32 E.3571
G1 X141.216 Y98.652 E.24677
G1 X141.631 Y98.641 F20000
G1 F2400
M73 P66 R43
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.875 Y91.388 E.38446
G1 X141.641 Y98.582 E.2421
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.261 Y91.455 E.38054
G1 X142.05 Y98.514 E.22009
; CHANGE_LAYER
; Z_HEIGHT: 64.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 323/500
; update layer progress
M73 L323
M991 S0 P322 ;notify layer change
G17
G3 Z64.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z64.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.467 Y91.359 E.35842
M73 P67 R43
G1 X141.216 Y98.652 E.24545
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.868 Y91.428 E.38578
G1 X141.641 Y98.582 E.24077
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.254 Y91.494 E.38176
G1 X142.05 Y98.514 E.21886
; CHANGE_LAYER
; Z_HEIGHT: 64.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 324/500
; update layer progress
M73 L324
M991 S0 P323 ;notify layer change
G17
G3 Z65 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z64.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.46 Y91.398 E.35974
G1 X141.216 Y98.652 E.24412
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.861 Y91.467 E.3871
G1 X141.641 Y98.582 E.23945
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.248 Y91.533 E.38298
G1 X142.05 Y98.514 E.21764
; CHANGE_LAYER
; Z_HEIGHT: 65
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 325/500
; update layer progress
M73 L325
M991 S0 P324 ;notify layer change
G17
G3 Z65.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z65
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.453 Y91.437 E.36106
G1 X141.216 Y98.652 E.2428
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.855 Y91.506 E.38842
G1 X141.641 Y98.582 E.23813
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.241 Y91.573 E.38421
G1 X142.05 Y98.514 E.21641
; CHANGE_LAYER
; Z_HEIGHT: 65.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 326/500
; update layer progress
M73 L326
M991 S0 P325 ;notify layer change
G17
G3 Z65.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z65.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.447 Y91.477 E.36238
G1 X141.216 Y98.652 E.24148
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
M73 P67 R42
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.848 Y91.546 E.38975
G1 X141.641 Y98.582 E.23681
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.234 Y91.612 E.38543
G1 X142.05 Y98.514 E.21519
; CHANGE_LAYER
; Z_HEIGHT: 65.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 327/500
; update layer progress
M73 L327
M991 S0 P326 ;notify layer change
G17
G3 Z65.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z65.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.44 Y91.516 E.36371
G1 X141.216 Y98.652 E.24016
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.841 Y91.585 E.39107
G1 X141.641 Y98.582 E.23549
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.227 Y91.651 E.38666
G1 X142.05 Y98.514 E.21396
; CHANGE_LAYER
; Z_HEIGHT: 65.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 328/500
; update layer progress
M73 L328
M991 S0 P327 ;notify layer change
G17
G3 Z65.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z65.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.433 Y91.555 E.36503
G1 X141.216 Y98.652 E.23884
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.834 Y91.624 E.39239
G1 X141.641 Y98.582 E.23416
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
M73 P68 R42
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.221 Y91.69 E.38788
G1 X142.05 Y98.514 E.21274
; CHANGE_LAYER
; Z_HEIGHT: 65.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 329/500
; update layer progress
M73 L329
M991 S0 P328 ;notify layer change
G17
G3 Z66 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z65.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.426 Y91.595 E.36635
G1 X141.216 Y98.652 E.23752
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.828 Y91.663 E.39371
G1 X141.641 Y98.582 E.23284
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.214 Y91.73 E.38911
G1 X142.05 Y98.514 E.21152
; CHANGE_LAYER
; Z_HEIGHT: 66
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 330/500
; update layer progress
M73 L330
M991 S0 P329 ;notify layer change
G17
G3 Z66.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z66
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.42 Y91.634 E.36767
G1 X141.216 Y98.652 E.23619
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.821 Y91.703 E.39503
M73 P68 R41
G1 X141.641 Y98.582 E.23152
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.207 Y91.769 E.39033
G1 X142.05 Y98.514 E.21029
; CHANGE_LAYER
; Z_HEIGHT: 66.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 331/500
; update layer progress
M73 L331
M991 S0 P330 ;notify layer change
G17
G3 Z66.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z66.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.413 Y91.673 E.36899
G1 X141.216 Y98.652 E.23487
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.814 Y91.742 E.39635
G1 X141.641 Y98.582 E.2302
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.201 Y91.808 E.39155
G1 X142.05 Y98.514 E.20907
; CHANGE_LAYER
; Z_HEIGHT: 66.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 332/500
; update layer progress
M73 L332
M991 S0 P331 ;notify layer change
G17
G3 Z66.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z66.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.406 Y91.712 E.37031
G1 X141.216 Y98.652 E.23355
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.807 Y91.781 E.39768
G1 X141.641 Y98.582 E.22888
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.194 Y91.847 E.39278
G1 X142.05 Y98.514 E.20784
; CHANGE_LAYER
; Z_HEIGHT: 66.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 333/500
; update layer progress
M73 L333
M991 S0 P332 ;notify layer change
G17
G3 Z66.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z66.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.399 Y91.752 E.37164
G1 X141.216 Y98.652 E.23223
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.801 Y91.82 E.399
G1 X141.641 Y98.582 E.22756
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.187 Y91.887 E.394
G1 X142.05 Y98.514 E.20662
; CHANGE_LAYER
; Z_HEIGHT: 66.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 334/500
; update layer progress
M73 L334
M991 S0 P333 ;notify layer change
G17
G3 Z67 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z66.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
M73 P69 R41
G1 X144.293 Y80.709 E.61062
G1 X142.393 Y91.791 E.37296
G1 X141.216 Y98.652 E.23091
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.794 Y91.86 E.40032
G1 X141.641 Y98.582 E.22623
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
M73 P69 R40
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.18 Y91.926 E.39523
G1 X142.05 Y98.514 E.20539
; CHANGE_LAYER
; Z_HEIGHT: 67
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 335/500
; update layer progress
M73 L335
M991 S0 P334 ;notify layer change
G17
G3 Z67.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z67
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.386 Y91.83 E.37428
G1 X141.216 Y98.652 E.22959
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.787 Y91.899 E.40164
G1 X141.641 Y98.582 E.22491
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.174 Y91.965 E.39645
G1 X142.05 Y98.514 E.20417
; CHANGE_LAYER
; Z_HEIGHT: 67.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 336/500
; update layer progress
M73 L336
M991 S0 P335 ;notify layer change
G17
G3 Z67.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z67.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.379 Y91.869 E.3756
G1 X141.216 Y98.652 E.22826
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.78 Y91.938 E.40296
G1 X141.641 Y98.582 E.22359
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.167 Y92.005 E.39768
G1 X142.05 Y98.514 E.20295
; CHANGE_LAYER
; Z_HEIGHT: 67.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 337/500
; update layer progress
M73 L337
M991 S0 P336 ;notify layer change
G17
G3 Z67.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z67.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.372 Y91.909 E.37692
G1 X141.216 Y98.652 E.22694
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.774 Y91.977 E.40428
G1 X141.641 Y98.582 E.22227
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.16 Y92.044 E.3989
G1 X142.05 Y98.514 E.20172
; CHANGE_LAYER
; Z_HEIGHT: 67.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 338/500
; update layer progress
M73 L338
M991 S0 P337 ;notify layer change
G17
G3 Z67.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z67.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.366 Y91.948 E.37825
G1 X141.216 Y98.652 E.22562
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.767 Y92.017 E.40561
G1 X141.641 Y98.582 E.22095
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
M73 P69 R39
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.153 Y92.083 E.40012
G1 X142.05 Y98.514 E.2005
; CHANGE_LAYER
; Z_HEIGHT: 67.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 339/500
; update layer progress
M73 L339
M991 S0 P338 ;notify layer change
G17
G3 Z68 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z67.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.359 Y91.987 E.37957
G1 X141.216 Y98.652 E.2243
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.76 Y92.056 E.40693
G1 X141.641 Y98.582 E.21963
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M73 P70 R39
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.147 Y92.122 E.40135
G1 X142.05 Y98.514 E.19927
; CHANGE_LAYER
; Z_HEIGHT: 68
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 340/500
; update layer progress
M73 L340
M991 S0 P339 ;notify layer change
G17
G3 Z68.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z68
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.352 Y92.026 E.38089
G1 X141.216 Y98.652 E.22298
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.753 Y92.095 E.40825
G1 X141.641 Y98.582 E.2183
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.14 Y92.162 E.40257
G1 X142.05 Y98.514 E.19805
; CHANGE_LAYER
; Z_HEIGHT: 68.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 341/500
; update layer progress
M73 L341
M991 S0 P340 ;notify layer change
G17
G3 Z68.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z68.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.346 Y92.066 E.38221
G1 X141.216 Y98.652 E.22166
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.747 Y92.135 E.40957
G1 X141.641 Y98.582 E.21698
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.133 Y92.201 E.4038
G1 X142.05 Y98.514 E.19682
; CHANGE_LAYER
; Z_HEIGHT: 68.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 342/500
; update layer progress
M73 L342
M991 S0 P341 ;notify layer change
G17
G3 Z68.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z68.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.339 Y92.105 E.38353
G1 X141.216 Y98.652 E.22033
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.74 Y92.174 E.41089
G1 X141.641 Y98.582 E.21566
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.126 Y92.24 E.40502
G1 X142.05 Y98.514 E.1956
; CHANGE_LAYER
; Z_HEIGHT: 68.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
M73 P70 R38
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 343/500
; update layer progress
M73 L343
M991 S0 P342 ;notify layer change
G17
G3 Z68.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z68.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.332 Y92.144 E.38485
G1 X141.216 Y98.652 E.21901
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.733 Y92.213 E.41221
G1 X141.641 Y98.582 E.21434
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.12 Y92.279 E.40625
G1 X142.05 Y98.514 E.19438
; CHANGE_LAYER
; Z_HEIGHT: 68.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 344/500
; update layer progress
M73 L344
M991 S0 P343 ;notify layer change
G17
G3 Z69 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z68.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.325 Y92.184 E.38618
G1 X141.216 Y98.652 E.21769
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.727 Y92.252 E.41354
G1 X141.641 Y98.582 E.21302
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.113 Y92.319 E.40747
G1 X142.05 Y98.514 E.19315
; CHANGE_LAYER
; Z_HEIGHT: 69
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 345/500
; update layer progress
M73 L345
M991 S0 P344 ;notify layer change
G17
G3 Z69.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z69
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
M73 P71 R38
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.319 Y92.223 E.3875
G1 X141.216 Y98.652 E.21637
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.72 Y92.292 E.41486
G1 X141.641 Y98.582 E.2117
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.106 Y92.358 E.40869
G1 X142.05 Y98.514 E.19193
; CHANGE_LAYER
; Z_HEIGHT: 69.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 346/500
; update layer progress
M73 L346
M991 S0 P345 ;notify layer change
G17
G3 Z69.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z69.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.312 Y92.262 E.38882
G1 X141.216 Y98.652 E.21505
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.713 Y92.331 E.41618
G1 X141.641 Y98.582 E.21037
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.099 Y92.397 E.40992
G1 X142.05 Y98.514 E.1907
; CHANGE_LAYER
; Z_HEIGHT: 69.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 347/500
; update layer progress
M73 L347
M991 S0 P346 ;notify layer change
G17
G3 Z69.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z69.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
M73 P71 R37
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.305 Y92.301 E.39014
G1 X141.216 Y98.652 E.21372
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.706 Y92.37 E.4175
G1 X141.641 Y98.582 E.20905
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.093 Y92.436 E.41114
G1 X142.05 Y98.514 E.18948
; CHANGE_LAYER
; Z_HEIGHT: 69.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 348/500
; update layer progress
M73 L348
M991 S0 P347 ;notify layer change
G17
G3 Z69.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z69.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.298 Y92.341 E.39146
G1 X141.216 Y98.652 E.2124
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.7 Y92.409 E.41882
G1 X141.641 Y98.582 E.20773
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.086 Y92.476 E.41237
G1 X142.05 Y98.514 E.18825
; CHANGE_LAYER
; Z_HEIGHT: 69.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 349/500
; update layer progress
M73 L349
M991 S0 P348 ;notify layer change
G17
G3 Z70 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z69.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.292 Y92.38 E.39278
G1 X141.216 Y98.652 E.21108
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.693 Y92.449 E.42014
G1 X141.641 Y98.582 E.20641
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.079 Y92.515 E.41359
G1 X142.05 Y98.514 E.18703
; CHANGE_LAYER
; Z_HEIGHT: 70
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 350/500
; update layer progress
M73 L350
M991 S0 P349 ;notify layer change
G17
G3 Z70.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z70
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.285 Y92.419 E.39411
G1 X141.216 Y98.652 E.20976
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.686 Y92.488 E.42147
M73 P72 R37
G1 X141.641 Y98.582 E.20509
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.073 Y92.554 E.41482
G1 X142.05 Y98.514 E.1858
; CHANGE_LAYER
; Z_HEIGHT: 70.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 351/500
; update layer progress
M73 L351
M991 S0 P350 ;notify layer change
G17
G3 Z70.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z70.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
M73 P72 R36
G1 X144.293 Y80.709 E.61062
G1 X142.278 Y92.458 E.39543
G1 X141.216 Y98.652 E.20844
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.679 Y92.527 E.42279
G1 X141.641 Y98.582 E.20377
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.066 Y92.594 E.41604
G1 X142.05 Y98.514 E.18458
; CHANGE_LAYER
; Z_HEIGHT: 70.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 352/500
; update layer progress
M73 L352
M991 S0 P351 ;notify layer change
G17
G3 Z70.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z70.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.271 Y92.498 E.39675
G1 X141.216 Y98.652 E.20712
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.673 Y92.567 E.42411
G1 X141.641 Y98.582 E.20244
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.059 Y92.633 E.41726
G1 X142.05 Y98.514 E.18336
; CHANGE_LAYER
; Z_HEIGHT: 70.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 353/500
; update layer progress
M73 L353
M991 S0 P352 ;notify layer change
G17
G3 Z70.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z70.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.265 Y92.537 E.39807
G1 X141.216 Y98.652 E.20579
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.666 Y92.606 E.42543
G1 X141.641 Y98.582 E.20112
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.052 Y92.672 E.41849
G1 X142.05 Y98.514 E.18213
; CHANGE_LAYER
; Z_HEIGHT: 70.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 354/500
; update layer progress
M73 L354
M991 S0 P353 ;notify layer change
G17
G3 Z71 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z70.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.258 Y92.576 E.39939
G1 X141.216 Y98.652 E.20447
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.659 Y92.645 E.42675
G1 X141.641 Y98.582 E.1998
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.046 Y92.711 E.41971
G1 X142.05 Y98.514 E.18091
; CHANGE_LAYER
; Z_HEIGHT: 71
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 355/500
; update layer progress
M73 L355
M991 S0 P354 ;notify layer change
G17
G3 Z71.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z71
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.251 Y92.616 E.40071
G1 X141.216 Y98.652 E.20315
G1 X141.631 Y98.641 F20000
M73 P72 R35
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.652 Y92.684 E.42807
G1 X141.641 Y98.582 E.19848
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.039 Y92.751 E.42094
G1 X142.05 Y98.514 E.17968
; CHANGE_LAYER
; Z_HEIGHT: 71.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 356/500
; update layer progress
M73 L356
M991 S0 P355 ;notify layer change
G17
G3 Z71.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z71.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
M73 P73 R35
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.245 Y92.655 E.40204
G1 X141.216 Y98.652 E.20183
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.646 Y92.724 E.4294
G1 X141.641 Y98.582 E.19716
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.032 Y92.79 E.42216
G1 X142.05 Y98.514 E.17846
; CHANGE_LAYER
; Z_HEIGHT: 71.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 357/500
; update layer progress
M73 L357
M991 S0 P356 ;notify layer change
G17
G3 Z71.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z71.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.238 Y92.694 E.40336
G1 X141.216 Y98.652 E.20051
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.639 Y92.763 E.43072
G1 X141.641 Y98.582 E.19584
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.025 Y92.829 E.42339
G1 X142.05 Y98.514 E.17723
; CHANGE_LAYER
; Z_HEIGHT: 71.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 358/500
; update layer progress
M73 L358
M991 S0 P357 ;notify layer change
G17
G3 Z71.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z71.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.231 Y92.733 E.40468
G1 X141.216 Y98.652 E.19919
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.632 Y92.802 E.43204
G1 X141.641 Y98.582 E.19451
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.019 Y92.868 E.42461
G1 X142.05 Y98.514 E.17601
; CHANGE_LAYER
; Z_HEIGHT: 71.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 359/500
; update layer progress
M73 L359
M991 S0 P358 ;notify layer change
G17
G3 Z72 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z71.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.224 Y92.773 E.406
G1 X141.216 Y98.652 E.19786
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
M73 P73 R34
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.626 Y92.841 E.43336
G1 X141.641 Y98.582 E.19319
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.012 Y92.908 E.42583
G1 X142.05 Y98.514 E.17479
; CHANGE_LAYER
; Z_HEIGHT: 72
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 360/500
; update layer progress
M73 L360
M991 S0 P359 ;notify layer change
G17
G3 Z72.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z72
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.218 Y92.812 E.40732
G1 X141.216 Y98.652 E.19654
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.619 Y92.881 E.43468
G1 X141.641 Y98.582 E.19187
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X143.005 Y92.947 E.42706
G1 X142.05 Y98.514 E.17356
; CHANGE_LAYER
; Z_HEIGHT: 72.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 361/500
; update layer progress
M73 L361
M991 S0 P360 ;notify layer change
G17
G3 Z72.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z72.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.211 Y92.851 E.40864
G1 X141.216 Y98.652 E.19522
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
M73 P74 R34
G1 X144.834 Y79.965 E.63088
G1 X142.612 Y92.92 E.436
G1 X141.641 Y98.582 E.19055
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.998 Y92.986 E.42828
G1 X142.05 Y98.514 E.17234
; CHANGE_LAYER
; Z_HEIGHT: 72.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 362/500
; update layer progress
M73 L362
M991 S0 P361 ;notify layer change
G17
G3 Z72.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z72.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.204 Y92.89 E.40997
G1 X141.216 Y98.652 E.1939
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.605 Y92.959 E.43733
G1 X141.641 Y98.582 E.18923
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.992 Y93.026 E.42951
G1 X142.05 Y98.514 E.17111
; CHANGE_LAYER
; Z_HEIGHT: 72.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 363/500
; update layer progress
M73 L363
M991 S0 P362 ;notify layer change
G17
G3 Z72.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z72.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.197 Y92.93 E.41129
G1 X141.216 Y98.652 E.19258
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
M73 P74 R33
G1 X142.599 Y92.999 E.43865
G1 X141.641 Y98.582 E.18791
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.985 Y93.065 E.43073
G1 X142.05 Y98.514 E.16989
; CHANGE_LAYER
; Z_HEIGHT: 72.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 364/500
; update layer progress
M73 L364
M991 S0 P363 ;notify layer change
G17
G3 Z73 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z72.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.191 Y92.969 E.41261
G1 X141.216 Y98.652 E.19126
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.592 Y93.038 E.43997
G1 X141.641 Y98.582 E.18658
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.978 Y93.104 E.43196
G1 X142.05 Y98.514 E.16867
; CHANGE_LAYER
; Z_HEIGHT: 73
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 365/500
; update layer progress
M73 L365
M991 S0 P364 ;notify layer change
G17
G3 Z73.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z73
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.184 Y93.008 E.41393
G1 X141.216 Y98.652 E.18993
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.585 Y93.077 E.44129
G1 X141.641 Y98.582 E.18526
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.972 Y93.143 E.43318
G1 X142.05 Y98.514 E.16744
; CHANGE_LAYER
; Z_HEIGHT: 73.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 366/500
; update layer progress
M73 L366
M991 S0 P365 ;notify layer change
G17
G3 Z73.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z73.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.177 Y93.048 E.41525
G1 X141.216 Y98.652 E.18861
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.578 Y93.116 E.44261
G1 X141.641 Y98.582 E.18394
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.965 Y93.183 E.4344
G1 X142.05 Y98.514 E.16622
; CHANGE_LAYER
; Z_HEIGHT: 73.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
M73 P75 R33
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 367/500
; update layer progress
M73 L367
M991 S0 P366 ;notify layer change
G17
G3 Z73.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z73.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.17 Y93.087 E.41657
G1 X141.216 Y98.652 E.18729
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.572 Y93.156 E.44393
G1 X141.641 Y98.582 E.18262
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
M73 P75 R32
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.958 Y93.222 E.43563
G1 X142.05 Y98.514 E.16499
; CHANGE_LAYER
; Z_HEIGHT: 73.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 368/500
; update layer progress
M73 L368
M991 S0 P367 ;notify layer change
G17
G3 Z73.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z73.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.164 Y93.126 E.4179
G1 X141.216 Y98.652 E.18597
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.565 Y93.195 E.44526
G1 X141.641 Y98.582 E.1813
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.951 Y93.261 E.43685
G1 X142.05 Y98.514 E.16377
; CHANGE_LAYER
; Z_HEIGHT: 73.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 369/500
; update layer progress
M73 L369
M991 S0 P368 ;notify layer change
G17
G3 Z74 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z73.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.157 Y93.165 E.41922
G1 X141.216 Y98.652 E.18465
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.558 Y93.234 E.44658
G1 X141.641 Y98.582 E.17998
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.945 Y93.3 E.43808
G1 X142.05 Y98.514 E.16254
; CHANGE_LAYER
; Z_HEIGHT: 74
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 370/500
; update layer progress
M73 L370
M991 S0 P369 ;notify layer change
G17
G3 Z74.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z74
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.15 Y93.205 E.42054
G1 X141.216 Y98.652 E.18333
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.551 Y93.273 E.4479
G1 X141.641 Y98.582 E.17865
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.938 Y93.34 E.4393
G1 X142.05 Y98.514 E.16132
; CHANGE_LAYER
; Z_HEIGHT: 74.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 371/500
; update layer progress
M73 L371
M991 S0 P370 ;notify layer change
G17
G3 Z74.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z74.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.143 Y93.244 E.42186
G1 X141.216 Y98.652 E.182
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.545 Y93.313 E.44922
G1 X141.641 Y98.582 E.17733
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
M73 P75 R31
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.931 Y93.379 E.44053
G1 X142.05 Y98.514 E.16009
; CHANGE_LAYER
; Z_HEIGHT: 74.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 372/500
; update layer progress
M73 L372
M991 S0 P371 ;notify layer change
G17
G3 Z74.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z74.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.137 Y93.283 E.42318
G1 X141.216 Y98.652 E.18068
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
M73 P76 R31
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.538 Y93.352 E.45054
G1 X141.641 Y98.582 E.17601
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.924 Y93.418 E.44175
G1 X142.05 Y98.514 E.15887
; CHANGE_LAYER
; Z_HEIGHT: 74.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 373/500
; update layer progress
M73 L373
M991 S0 P372 ;notify layer change
G17
G3 Z74.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z74.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.13 Y93.322 E.4245
G1 X141.216 Y98.652 E.17936
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.531 Y93.391 E.45186
G1 X141.641 Y98.582 E.17469
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.918 Y93.458 E.44297
G1 X142.05 Y98.514 E.15765
; CHANGE_LAYER
; Z_HEIGHT: 74.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 374/500
; update layer progress
M73 L374
M991 S0 P373 ;notify layer change
G17
G3 Z75 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z74.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.123 Y93.362 E.42583
G1 X141.216 Y98.652 E.17804
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.524 Y93.431 E.45319
G1 X141.641 Y98.582 E.17337
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.911 Y93.497 E.4442
G1 X142.05 Y98.514 E.15642
; CHANGE_LAYER
; Z_HEIGHT: 75
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 375/500
; update layer progress
M73 L375
M991 S0 P374 ;notify layer change
G17
G3 Z75.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z75
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.117 Y93.401 E.42715
G1 X141.216 Y98.652 E.17672
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.518 Y93.47 E.45451
G1 X141.641 Y98.582 E.17205
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.904 Y93.536 E.44542
M73 P76 R30
G1 X142.05 Y98.514 E.1552
; CHANGE_LAYER
; Z_HEIGHT: 75.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 376/500
; update layer progress
M73 L376
M991 S0 P375 ;notify layer change
G17
G3 Z75.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z75.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.11 Y93.44 E.42847
G1 X141.216 Y98.652 E.1754
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.511 Y93.509 E.45583
G1 X141.641 Y98.582 E.17072
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.897 Y93.575 E.44665
G1 X142.05 Y98.514 E.15397
; CHANGE_LAYER
; Z_HEIGHT: 75.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 377/500
; update layer progress
M73 L377
M991 S0 P376 ;notify layer change
G17
G3 Z75.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z75.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.103 Y93.479 E.42979
G1 X141.216 Y98.652 E.17407
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.504 Y93.548 E.45715
G1 X141.641 Y98.582 E.1694
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.891 Y93.615 E.44787
M73 P77 R30
G1 X142.05 Y98.514 E.15275
; CHANGE_LAYER
; Z_HEIGHT: 75.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 378/500
; update layer progress
M73 L378
M991 S0 P377 ;notify layer change
G17
G3 Z75.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z75.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.096 Y93.519 E.43111
G1 X141.216 Y98.652 E.17275
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.498 Y93.588 E.45847
G1 X141.641 Y98.582 E.16808
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.884 Y93.654 E.4491
G1 X142.05 Y98.514 E.15152
; CHANGE_LAYER
; Z_HEIGHT: 75.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 379/500
; update layer progress
M73 L379
M991 S0 P378 ;notify layer change
G17
G3 Z76 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z75.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.09 Y93.558 E.43243
G1 X141.216 Y98.652 E.17143
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.491 Y93.627 E.45979
G1 X141.641 Y98.582 E.16676
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.877 Y93.693 E.45032
G1 X142.05 Y98.514 E.1503
; CHANGE_LAYER
; Z_HEIGHT: 76
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 380/500
; update layer progress
M73 L380
M991 S0 P379 ;notify layer change
G17
M73 P77 R29
G3 Z76.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z76
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.083 Y93.597 E.43376
G1 X141.216 Y98.652 E.17011
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.484 Y93.666 E.46112
G1 X141.641 Y98.582 E.16544
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.87 Y93.732 E.45154
G1 X142.05 Y98.514 E.14908
; CHANGE_LAYER
; Z_HEIGHT: 76.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 381/500
; update layer progress
M73 L381
M991 S0 P380 ;notify layer change
G17
G3 Z76.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z76.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.076 Y93.637 E.43508
G1 X141.216 Y98.652 E.16879
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.477 Y93.705 E.46244
G1 X141.641 Y98.582 E.16412
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.864 Y93.772 E.45277
G1 X142.05 Y98.514 E.14785
; CHANGE_LAYER
; Z_HEIGHT: 76.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 382/500
; update layer progress
M73 L382
M991 S0 P381 ;notify layer change
G17
G3 Z76.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z76.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.069 Y93.676 E.4364
G1 X141.216 Y98.652 E.16747
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.471 Y93.745 E.46376
G1 X141.641 Y98.582 E.16279
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.857 Y93.811 E.45399
G1 X142.05 Y98.514 E.14663
; CHANGE_LAYER
; Z_HEIGHT: 76.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 383/500
; update layer progress
M73 L383
M991 S0 P382 ;notify layer change
G17
G3 Z76.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z76.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.063 Y93.715 E.43772
G1 X141.216 Y98.652 E.16614
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
M73 P78 R29
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.464 Y93.784 E.46508
G1 X141.641 Y98.582 E.16147
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.85 Y93.85 E.45522
G1 X142.05 Y98.514 E.1454
; CHANGE_LAYER
; Z_HEIGHT: 76.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 384/500
; update layer progress
M73 L384
M991 S0 P383 ;notify layer change
G17
G3 Z77 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z76.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
M73 P78 R28
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.056 Y93.754 E.43904
G1 X141.216 Y98.652 E.16482
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.457 Y93.823 E.4664
G1 X141.641 Y98.582 E.16015
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.844 Y93.889 E.45644
G1 X142.05 Y98.514 E.14418
; CHANGE_LAYER
; Z_HEIGHT: 77
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 385/500
; update layer progress
M73 L385
M991 S0 P384 ;notify layer change
G17
G3 Z77.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z77
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.049 Y93.794 E.44036
G1 X141.216 Y98.652 E.1635
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.45 Y93.862 E.46773
G1 X141.641 Y98.582 E.15883
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.837 Y93.929 E.45767
G1 X142.05 Y98.514 E.14295
; CHANGE_LAYER
; Z_HEIGHT: 77.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 386/500
; update layer progress
M73 L386
M991 S0 P385 ;notify layer change
G17
G3 Z77.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z77.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.042 Y93.833 E.44169
G1 X141.216 Y98.652 E.16218
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.444 Y93.902 E.46905
G1 X141.641 Y98.582 E.15751
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.83 Y93.968 E.45889
G1 X142.05 Y98.514 E.14173
; CHANGE_LAYER
; Z_HEIGHT: 77.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 387/500
; update layer progress
M73 L387
M991 S0 P386 ;notify layer change
G17
G3 Z77.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z77.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.036 Y93.872 E.44301
G1 X141.216 Y98.652 E.16086
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.437 Y93.941 E.47037
G1 X141.641 Y98.582 E.15618
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.823 Y94.007 E.46011
G1 X142.05 Y98.514 E.14051
; CHANGE_LAYER
; Z_HEIGHT: 77.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 388/500
; update layer progress
M73 L388
M991 S0 P387 ;notify layer change
G17
G3 Z77.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z77.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.029 Y93.911 E.44433
M73 P78 R27
G1 X141.216 Y98.652 E.15954
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.43 Y93.98 E.47169
G1 X141.641 Y98.582 E.15486
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
M73 P79 R27
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.817 Y94.047 E.46134
G1 X142.05 Y98.514 E.13928
; CHANGE_LAYER
; Z_HEIGHT: 77.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 389/500
; update layer progress
M73 L389
M991 S0 P388 ;notify layer change
G17
G3 Z78 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z77.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.022 Y93.951 E.44565
G1 X141.216 Y98.652 E.15821
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.423 Y94.02 E.47301
G1 X141.641 Y98.582 E.15354
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.81 Y94.086 E.46256
G1 X142.05 Y98.514 E.13806
; CHANGE_LAYER
; Z_HEIGHT: 78
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 390/500
; update layer progress
M73 L390
M991 S0 P389 ;notify layer change
G17
G3 Z78.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z78
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.015 Y93.99 E.44697
G1 X141.216 Y98.652 E.15689
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.417 Y94.059 E.47433
G1 X141.641 Y98.582 E.15222
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.803 Y94.125 E.46379
G1 X142.05 Y98.514 E.13683
; CHANGE_LAYER
; Z_HEIGHT: 78.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 391/500
; update layer progress
M73 L391
M991 S0 P390 ;notify layer change
G17
G3 Z78.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z78.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.009 Y94.029 E.44829
G1 X141.216 Y98.652 E.15557
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.41 Y94.098 E.47566
G1 X141.641 Y98.582 E.1509
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.796 Y94.164 E.46501
G1 X142.05 Y98.514 E.13561
; CHANGE_LAYER
; Z_HEIGHT: 78.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 392/500
; update layer progress
M73 L392
M991 S0 P391 ;notify layer change
G17
G3 Z78.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z78.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X142.002 Y94.069 E.44962
G1 X141.216 Y98.652 E.15425
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
M73 P79 R26
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.403 Y94.137 E.47698
G1 X141.641 Y98.582 E.14958
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.79 Y94.204 E.46624
G1 X142.05 Y98.514 E.13438
; CHANGE_LAYER
; Z_HEIGHT: 78.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 393/500
; update layer progress
M73 L393
M991 S0 P392 ;notify layer change
G17
G3 Z78.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z78.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.995 Y94.108 E.45094
G1 X141.216 Y98.652 E.15293
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.397 Y94.177 E.4783
G1 X141.641 Y98.582 E.14825
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.783 Y94.243 E.46746
G1 X142.05 Y98.514 E.13316
; CHANGE_LAYER
; Z_HEIGHT: 78.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 394/500
; update layer progress
M73 L394
M991 S0 P393 ;notify layer change
G17
G3 Z79 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z78.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.989 Y94.147 E.45226
G1 X141.216 Y98.652 E.15161
M73 P80 R26
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.39 Y94.216 E.47962
G1 X141.641 Y98.582 E.14693
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.776 Y94.282 E.46868
G1 X142.05 Y98.514 E.13194
; CHANGE_LAYER
; Z_HEIGHT: 79
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 395/500
; update layer progress
M73 L395
M991 S0 P394 ;notify layer change
G17
G3 Z79.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z79
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.982 Y94.186 E.45358
G1 X141.216 Y98.652 E.15028
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.383 Y94.255 E.48094
G1 X141.641 Y98.582 E.14561
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.769 Y94.321 E.46991
G1 X142.05 Y98.514 E.13071
; CHANGE_LAYER
; Z_HEIGHT: 79.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 396/500
; update layer progress
M73 L396
M991 S0 P395 ;notify layer change
G17
G3 Z79.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z79.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.975 Y94.226 E.4549
G1 X141.216 Y98.652 E.14896
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
M73 P80 R25
G1 X144.834 Y79.965 E.63088
G1 X142.376 Y94.294 E.48226
G1 X141.641 Y98.582 E.14429
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.763 Y94.361 E.47113
G1 X142.05 Y98.514 E.12949
; CHANGE_LAYER
; Z_HEIGHT: 79.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 397/500
; update layer progress
M73 L397
M991 S0 P396 ;notify layer change
G17
G3 Z79.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z79.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.968 Y94.265 E.45623
G1 X141.216 Y98.652 E.14764
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.37 Y94.334 E.48359
G1 X141.641 Y98.582 E.14297
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.756 Y94.4 E.47236
G1 X142.05 Y98.514 E.12826
; CHANGE_LAYER
; Z_HEIGHT: 79.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 398/500
; update layer progress
M73 L398
M991 S0 P397 ;notify layer change
G17
G3 Z79.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z79.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.962 Y94.304 E.45755
G1 X141.216 Y98.652 E.14632
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.363 Y94.373 E.48491
G1 X141.641 Y98.582 E.14165
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.749 Y94.439 E.47358
G1 X142.05 Y98.514 E.12704
; CHANGE_LAYER
; Z_HEIGHT: 79.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 399/500
; update layer progress
M73 L399
M991 S0 P398 ;notify layer change
G17
G3 Z80 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z79.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.955 Y94.343 E.45887
G1 X141.216 Y98.652 E.145
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.356 Y94.412 E.48623
G1 X141.641 Y98.582 E.14032
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
M73 P81 R25
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.743 Y94.479 E.47481
G1 X142.05 Y98.514 E.12581
; CHANGE_LAYER
; Z_HEIGHT: 80
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 400/500
; update layer progress
M73 L400
M991 S0 P399 ;notify layer change
G17
G3 Z80.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z80
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.948 Y94.383 E.46019
G1 X141.216 Y98.652 E.14368
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.349 Y94.452 E.48755
G1 X141.641 Y98.582 E.139
M73 P81 R24
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.736 Y94.518 E.47603
G1 X142.05 Y98.514 E.12459
; CHANGE_LAYER
; Z_HEIGHT: 80.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 401/500
; update layer progress
M73 L401
M991 S0 P400 ;notify layer change
G17
G3 Z80.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z80.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.941 Y94.422 E.46151
G1 X141.216 Y98.652 E.14235
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.343 Y94.491 E.48887
G1 X141.641 Y98.582 E.13768
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.729 Y94.557 E.47725
G1 X142.05 Y98.514 E.12337
; CHANGE_LAYER
; Z_HEIGHT: 80.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 402/500
; update layer progress
M73 L402
M991 S0 P401 ;notify layer change
G17
G3 Z80.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z80.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.935 Y94.461 E.46283
G1 X141.216 Y98.652 E.14103
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.336 Y94.53 E.49019
G1 X141.641 Y98.582 E.13636
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.722 Y94.596 E.47848
G1 X142.05 Y98.514 E.12214
; CHANGE_LAYER
; Z_HEIGHT: 80.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 403/500
; update layer progress
M73 L403
M991 S0 P402 ;notify layer change
G17
G3 Z80.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z80.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.928 Y94.501 E.46416
G1 X141.216 Y98.652 E.13971
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.329 Y94.569 E.49152
G1 X141.641 Y98.582 E.13504
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.716 Y94.636 E.4797
G1 X142.05 Y98.514 E.12092
; CHANGE_LAYER
; Z_HEIGHT: 80.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 404/500
; update layer progress
M73 L404
M991 S0 P403 ;notify layer change
G17
G3 Z81 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z80.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.921 Y94.54 E.46548
G1 X141.216 Y98.652 E.13839
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.322 Y94.609 E.49284
G1 X141.641 Y98.582 E.13372
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
M73 P81 R23
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.709 Y94.675 E.48093
G1 X142.05 Y98.514 E.11969
; CHANGE_LAYER
; Z_HEIGHT: 81
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 405/500
; update layer progress
M73 L405
M991 S0 P404 ;notify layer change
G17
G3 Z81.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z81
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
M73 P82 R23
G1 X141.914 Y94.579 E.4668
G1 X141.216 Y98.652 E.13707
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.316 Y94.648 E.49416
G1 X141.641 Y98.582 E.13239
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.702 Y94.714 E.48215
G1 X142.05 Y98.514 E.11847
; CHANGE_LAYER
; Z_HEIGHT: 81.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 406/500
; update layer progress
M73 L406
M991 S0 P405 ;notify layer change
G17
G3 Z81.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z81.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.908 Y94.618 E.46812
G1 X141.216 Y98.652 E.13574
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.309 Y94.687 E.49548
G1 X141.641 Y98.582 E.13107
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.695 Y94.753 E.48338
G1 X142.05 Y98.514 E.11724
; CHANGE_LAYER
; Z_HEIGHT: 81.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 407/500
; update layer progress
M73 L407
M991 S0 P406 ;notify layer change
G17
G3 Z81.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z81.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.901 Y94.658 E.46944
G1 X141.216 Y98.652 E.13442
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.302 Y94.726 E.4968
G1 X141.641 Y98.582 E.12975
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.689 Y94.793 E.4846
G1 X142.05 Y98.514 E.11602
; CHANGE_LAYER
; Z_HEIGHT: 81.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 408/500
; update layer progress
M73 L408
M991 S0 P407 ;notify layer change
G17
G3 Z81.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z81.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.894 Y94.697 E.47076
G1 X141.216 Y98.652 E.1331
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.295 Y94.766 E.49812
G1 X141.641 Y98.582 E.12843
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
M73 P82 R22
G1 X142.682 Y94.832 E.48583
G1 X142.05 Y98.514 E.1148
; CHANGE_LAYER
; Z_HEIGHT: 81.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 409/500
; update layer progress
M73 L409
M991 S0 P408 ;notify layer change
G17
G3 Z82 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z81.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.888 Y94.736 E.47209
G1 X141.216 Y98.652 E.13178
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.289 Y94.805 E.49945
G1 X141.641 Y98.582 E.12711
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.675 Y94.871 E.48705
G1 X142.05 Y98.514 E.11357
; CHANGE_LAYER
; Z_HEIGHT: 82
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 410/500
; update layer progress
M73 L410
M991 S0 P409 ;notify layer change
G17
G3 Z82.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z82
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.881 Y94.775 E.47341
G1 X141.216 Y98.652 E.13046
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.282 Y94.844 E.50077
G1 X141.641 Y98.582 E.12579
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
M73 P83 R22
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.668 Y94.911 E.48827
G1 X142.05 Y98.514 E.11235
; CHANGE_LAYER
; Z_HEIGHT: 82.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 411/500
; update layer progress
M73 L411
M991 S0 P410 ;notify layer change
G17
G3 Z82.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z82.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.874 Y94.815 E.47473
G1 X141.216 Y98.652 E.12914
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.275 Y94.884 E.50209
G1 X141.641 Y98.582 E.12446
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.662 Y94.95 E.4895
G1 X142.05 Y98.514 E.11112
; CHANGE_LAYER
; Z_HEIGHT: 82.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 412/500
; update layer progress
M73 L412
M991 S0 P411 ;notify layer change
G17
G3 Z82.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z82.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.867 Y94.854 E.47605
G1 X141.216 Y98.652 E.12781
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.269 Y94.923 E.50341
G1 X141.641 Y98.582 E.12314
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.655 Y94.989 E.49072
G1 X142.05 Y98.514 E.1099
; CHANGE_LAYER
; Z_HEIGHT: 82.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
M73 P83 R21
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 413/500
; update layer progress
M73 L413
M991 S0 P412 ;notify layer change
G17
G3 Z82.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z82.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.861 Y94.893 E.47737
G1 X141.216 Y98.652 E.12649
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.262 Y94.962 E.50473
G1 X141.641 Y98.582 E.12182
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.648 Y95.028 E.49195
G1 X142.05 Y98.514 E.10867
; CHANGE_LAYER
; Z_HEIGHT: 82.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 414/500
; update layer progress
M73 L414
M991 S0 P413 ;notify layer change
G17
G3 Z83 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z82.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.854 Y94.933 E.47869
G1 X141.216 Y98.652 E.12517
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.255 Y95.001 E.50605
G1 X141.641 Y98.582 E.1205
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.641 Y95.068 E.49317
G1 X142.05 Y98.514 E.10745
; CHANGE_LAYER
; Z_HEIGHT: 83
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 415/500
; update layer progress
M73 L415
M991 S0 P414 ;notify layer change
G17
G3 Z83.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z83
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.847 Y94.972 E.48002
G1 X141.216 Y98.652 E.12385
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.248 Y95.041 E.50738
G1 X141.641 Y98.582 E.11918
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.635 Y95.107 E.4944
G1 X142.05 Y98.514 E.10623
; CHANGE_LAYER
; Z_HEIGHT: 83.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 416/500
; update layer progress
M73 L416
M991 S0 P415 ;notify layer change
G17
G3 Z83.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z83.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
M73 P84 R21
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.84 Y95.011 E.48134
G1 X141.216 Y98.652 E.12253
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.242 Y95.08 E.5087
G1 X141.641 Y98.582 E.11786
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.628 Y95.146 E.49562
G1 X142.05 Y98.514 E.105
; CHANGE_LAYER
; Z_HEIGHT: 83.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 417/500
; update layer progress
M73 L417
M991 S0 P416 ;notify layer change
G17
G3 Z83.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z83.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
M73 P84 R20
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.834 Y95.05 E.48266
G1 X141.216 Y98.652 E.12121
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.235 Y95.119 E.51002
G1 X141.641 Y98.582 E.11653
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.621 Y95.185 E.49684
G1 X142.05 Y98.514 E.10378
; CHANGE_LAYER
; Z_HEIGHT: 83.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 418/500
; update layer progress
M73 L418
M991 S0 P417 ;notify layer change
G17
G3 Z83.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z83.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.827 Y95.09 E.48398
G1 X141.216 Y98.652 E.11988
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.228 Y95.158 E.51134
G1 X141.641 Y98.582 E.11521
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.615 Y95.225 E.49807
G1 X142.05 Y98.514 E.10255
; CHANGE_LAYER
; Z_HEIGHT: 83.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 419/500
; update layer progress
M73 L419
M991 S0 P418 ;notify layer change
G17
G3 Z84 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z83.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.82 Y95.129 E.4853
G1 X141.216 Y98.652 E.11856
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.221 Y95.198 E.51266
G1 X141.641 Y98.582 E.11389
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.608 Y95.264 E.49929
G1 X142.05 Y98.514 E.10133
; CHANGE_LAYER
; Z_HEIGHT: 84
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 420/500
; update layer progress
M73 L420
M991 S0 P419 ;notify layer change
G17
G3 Z84.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z84
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.813 Y95.168 E.48662
G1 X141.216 Y98.652 E.11724
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.215 Y95.237 E.51398
G1 X141.641 Y98.582 E.11257
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.601 Y95.303 E.50052
G1 X142.05 Y98.514 E.1001
; CHANGE_LAYER
; Z_HEIGHT: 84.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 421/500
; update layer progress
M73 L421
M991 S0 P420 ;notify layer change
G17
G3 Z84.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z84.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
M73 P84 R19
G1 X141.807 Y95.207 E.48795
G1 X141.216 Y98.652 E.11592
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.208 Y95.276 E.51531
G1 X141.641 Y98.582 E.11125
M73 P85 R19
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.594 Y95.342 E.50174
G1 X142.05 Y98.514 E.09888
; CHANGE_LAYER
; Z_HEIGHT: 84.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 422/500
; update layer progress
M73 L422
M991 S0 P421 ;notify layer change
G17
G3 Z84.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z84.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.8 Y95.247 E.48927
G1 X141.216 Y98.652 E.1146
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.201 Y95.315 E.51663
G1 X141.641 Y98.582 E.10993
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.588 Y95.382 E.50297
G1 X142.05 Y98.514 E.09766
; CHANGE_LAYER
; Z_HEIGHT: 84.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 423/500
; update layer progress
M73 L423
M991 S0 P422 ;notify layer change
G17
G3 Z84.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z84.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.793 Y95.286 E.49059
G1 X141.216 Y98.652 E.11328
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.194 Y95.355 E.51795
G1 X141.641 Y98.582 E.1086
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.581 Y95.421 E.50419
G1 X142.05 Y98.514 E.09643
; CHANGE_LAYER
; Z_HEIGHT: 84.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 424/500
; update layer progress
M73 L424
M991 S0 P423 ;notify layer change
G17
G3 Z85 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z84.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.786 Y95.325 E.49191
G1 X141.216 Y98.652 E.11195
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.188 Y95.394 E.51927
G1 X141.641 Y98.582 E.10728
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.574 Y95.46 E.50541
G1 X142.05 Y98.514 E.09521
; CHANGE_LAYER
; Z_HEIGHT: 85
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 425/500
; update layer progress
M73 L425
M991 S0 P424 ;notify layer change
G17
G3 Z85.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z85
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.78 Y95.364 E.49323
G1 X141.216 Y98.652 E.11063
G1 X141.631 Y98.641 F20000
G1 F2400
M73 P85 R18
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.181 Y95.433 E.52059
G1 X141.641 Y98.582 E.10596
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.567 Y95.5 E.50664
G1 X142.05 Y98.514 E.09398
; CHANGE_LAYER
; Z_HEIGHT: 85.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 426/500
; update layer progress
M73 L426
M991 S0 P425 ;notify layer change
G17
G3 Z85.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z85.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.773 Y95.404 E.49455
G1 X141.216 Y98.652 E.10931
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.174 Y95.473 E.52191
G1 X141.641 Y98.582 E.10464
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.561 Y95.539 E.50786
G1 X142.05 Y98.514 E.09276
; CHANGE_LAYER
; Z_HEIGHT: 85.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 427/500
; update layer progress
M73 L427
M991 S0 P426 ;notify layer change
G17
G3 Z85.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z85.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
M73 P86 R18
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.766 Y95.443 E.49588
G1 X141.216 Y98.652 E.10799
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.167 Y95.512 E.52324
G1 X141.641 Y98.582 E.10332
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.554 Y95.578 E.50909
G1 X142.05 Y98.514 E.09153
; CHANGE_LAYER
; Z_HEIGHT: 85.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 428/500
; update layer progress
M73 L428
M991 S0 P427 ;notify layer change
G17
G3 Z85.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z85.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.76 Y95.482 E.4972
G1 X141.216 Y98.652 E.10667
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.161 Y95.551 E.52456
G1 X141.641 Y98.582 E.102
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.547 Y95.617 E.51031
G1 X142.05 Y98.514 E.09031
; CHANGE_LAYER
; Z_HEIGHT: 85.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 429/500
; update layer progress
M73 L429
M991 S0 P428 ;notify layer change
G17
G3 Z86 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z85.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.753 Y95.522 E.49852
G1 X141.216 Y98.652 E.10535
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
M73 P86 R17
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.154 Y95.59 E.52588
G1 X141.641 Y98.582 E.10067
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.54 Y95.657 E.51154
G1 X142.05 Y98.514 E.08909
; CHANGE_LAYER
; Z_HEIGHT: 86
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 430/500
; update layer progress
M73 L430
M991 S0 P429 ;notify layer change
G17
G3 Z86.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z86
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.746 Y95.561 E.49984
G1 X141.216 Y98.652 E.10402
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.147 Y95.63 E.5272
G1 X141.641 Y98.582 E.09935
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.534 Y95.696 E.51276
G1 X142.05 Y98.514 E.08786
; CHANGE_LAYER
; Z_HEIGHT: 86.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 431/500
; update layer progress
M73 L431
M991 S0 P430 ;notify layer change
G17
G3 Z86.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z86.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.739 Y95.6 E.50116
G1 X141.216 Y98.652 E.1027
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.141 Y95.669 E.52852
G1 X141.641 Y98.582 E.09803
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.527 Y95.735 E.51398
G1 X142.05 Y98.514 E.08664
; CHANGE_LAYER
; Z_HEIGHT: 86.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 432/500
; update layer progress
M73 L432
M991 S0 P431 ;notify layer change
G17
G3 Z86.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z86.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.733 Y95.639 E.50248
G1 X141.216 Y98.652 E.10138
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
M73 P87 R17
G1 X142.134 Y95.708 E.52984
G1 X141.641 Y98.582 E.09671
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.52 Y95.774 E.51521
G1 X142.05 Y98.514 E.08541
; CHANGE_LAYER
; Z_HEIGHT: 86.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 433/500
; update layer progress
M73 L433
M991 S0 P432 ;notify layer change
G17
G3 Z86.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z86.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.726 Y95.679 E.50381
G1 X141.216 Y98.652 E.10006
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.127 Y95.747 E.53117
M73 P87 R16
G1 X141.641 Y98.582 E.09539
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.514 Y95.814 E.51643
G1 X142.05 Y98.514 E.08419
; CHANGE_LAYER
; Z_HEIGHT: 86.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 434/500
; update layer progress
M73 L434
M991 S0 P433 ;notify layer change
G17
G3 Z87 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z86.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.719 Y95.718 E.50513
G1 X141.216 Y98.652 E.09874
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.12 Y95.787 E.53249
G1 X141.641 Y98.582 E.09407
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.507 Y95.853 E.51766
G1 X142.05 Y98.514 E.08296
; CHANGE_LAYER
; Z_HEIGHT: 87
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 435/500
; update layer progress
M73 L435
M991 S0 P434 ;notify layer change
G17
G3 Z87.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z87
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.712 Y95.757 E.50645
G1 X141.216 Y98.652 E.09742
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.114 Y95.826 E.53381
G1 X141.641 Y98.582 E.09274
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.5 Y95.892 E.51888
G1 X142.05 Y98.514 E.08174
; CHANGE_LAYER
; Z_HEIGHT: 87.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 436/500
; update layer progress
M73 L436
M991 S0 P435 ;notify layer change
G17
G3 Z87.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z87.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.706 Y95.796 E.50777
G1 X141.216 Y98.652 E.09609
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.107 Y95.865 E.53513
G1 X141.641 Y98.582 E.09142
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.493 Y95.932 E.52011
G1 X142.05 Y98.514 E.08052
; CHANGE_LAYER
; Z_HEIGHT: 87.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 437/500
; update layer progress
M73 L437
M991 S0 P436 ;notify layer change
G17
G3 Z87.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z87.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.699 Y95.836 E.50909
G1 X141.216 Y98.652 E.09477
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.1 Y95.905 E.53645
G1 X141.641 Y98.582 E.0901
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
M73 P87 R15
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.487 Y95.971 E.52133
G1 X142.05 Y98.514 E.07929
; CHANGE_LAYER
; Z_HEIGHT: 87.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
M73 P88 R15
G1 E-.04 F2400
; layer num/total_layer_count: 438/500
; update layer progress
M73 L438
M991 S0 P437 ;notify layer change
G17
G3 Z87.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z87.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.692 Y95.875 E.51041
G1 X141.216 Y98.652 E.09345
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.093 Y95.944 E.53778
G1 X141.641 Y98.582 E.08878
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.48 Y96.01 E.52255
G1 X142.05 Y98.514 E.07807
; CHANGE_LAYER
; Z_HEIGHT: 87.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 439/500
; update layer progress
M73 L439
M991 S0 P438 ;notify layer change
G17
G3 Z88 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z87.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.685 Y95.914 E.51174
G1 X141.216 Y98.652 E.09213
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.087 Y95.983 E.5391
G1 X141.641 Y98.582 E.08746
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.473 Y96.049 E.52378
G1 X142.05 Y98.514 E.07684
; CHANGE_LAYER
; Z_HEIGHT: 88
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 440/500
; update layer progress
M73 L440
M991 S0 P439 ;notify layer change
G17
G3 Z88.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z88
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.679 Y95.954 E.51306
G1 X141.216 Y98.652 E.09081
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.08 Y96.022 E.54042
G1 X141.641 Y98.582 E.08614
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.466 Y96.089 E.525
G1 X142.05 Y98.514 E.07562
; CHANGE_LAYER
; Z_HEIGHT: 88.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 441/500
; update layer progress
M73 L441
M991 S0 P440 ;notify layer change
G17
G3 Z88.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z88.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.672 Y95.993 E.51438
G1 X141.216 Y98.652 E.08949
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.073 Y96.062 E.54174
G1 X141.641 Y98.582 E.08481
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
M73 P88 R14
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.46 Y96.128 E.52623
G1 X142.05 Y98.514 E.07439
; CHANGE_LAYER
; Z_HEIGHT: 88.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 442/500
; update layer progress
M73 L442
M991 S0 P441 ;notify layer change
G17
G3 Z88.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z88.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.665 Y96.032 E.5157
G1 X141.216 Y98.652 E.08816
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.066 Y96.101 E.54306
G1 X141.641 Y98.582 E.08349
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.453 Y96.167 E.52745
G1 X142.05 Y98.514 E.07317
; CHANGE_LAYER
; Z_HEIGHT: 88.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 443/500
; update layer progress
M73 L443
M991 S0 P442 ;notify layer change
G17
G3 Z88.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z88.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.659 Y96.071 E.51702
G1 X141.216 Y98.652 E.08684
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
M73 P89 R14
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.06 Y96.14 E.54438
G1 X141.641 Y98.582 E.08217
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.446 Y96.206 E.52868
G1 X142.05 Y98.514 E.07195
; CHANGE_LAYER
; Z_HEIGHT: 88.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 444/500
; update layer progress
M73 L444
M991 S0 P443 ;notify layer change
G17
G3 Z89 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z88.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.652 Y96.111 E.51834
G1 X141.216 Y98.652 E.08552
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.053 Y96.179 E.54571
G1 X141.641 Y98.582 E.08085
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.439 Y96.246 E.5299
G1 X142.05 Y98.514 E.07072
; CHANGE_LAYER
; Z_HEIGHT: 89
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 445/500
; update layer progress
M73 L445
M991 S0 P444 ;notify layer change
G17
G3 Z89.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z89
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.645 Y96.15 E.51967
G1 X141.216 Y98.652 E.0842
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.046 Y96.219 E.54703
G1 X141.641 Y98.582 E.07953
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.433 Y96.285 E.53112
G1 X142.05 Y98.514 E.0695
; CHANGE_LAYER
; Z_HEIGHT: 89.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
M73 P89 R13
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 446/500
; update layer progress
M73 L446
M991 S0 P445 ;notify layer change
G17
G3 Z89.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z89.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.638 Y96.189 E.52099
G1 X141.216 Y98.652 E.08288
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.04 Y96.258 E.54835
G1 X141.641 Y98.582 E.0782
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.426 Y96.324 E.53235
G1 X142.05 Y98.514 E.06827
; CHANGE_LAYER
; Z_HEIGHT: 89.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 447/500
; update layer progress
M73 L447
M991 S0 P446 ;notify layer change
G17
G3 Z89.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z89.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.632 Y96.228 E.52231
G1 X141.216 Y98.652 E.08156
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.033 Y96.297 E.54967
G1 X141.641 Y98.582 E.07688
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.419 Y96.364 E.53357
G1 X142.05 Y98.514 E.06705
; CHANGE_LAYER
; Z_HEIGHT: 89.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 448/500
; update layer progress
M73 L448
M991 S0 P447 ;notify layer change
G17
G3 Z89.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z89.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.625 Y96.268 E.52363
G1 X141.216 Y98.652 E.08023
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.026 Y96.337 E.55099
G1 X141.641 Y98.582 E.07556
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.412 Y96.403 E.5348
G1 X142.05 Y98.514 E.06582
; CHANGE_LAYER
; Z_HEIGHT: 89.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
M73 P90 R13
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 449/500
; update layer progress
M73 L449
M991 S0 P448 ;notify layer change
G17
G3 Z90 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z89.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.618 Y96.307 E.52495
G1 X141.216 Y98.652 E.07891
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.019 Y96.376 E.55231
G1 X141.641 Y98.582 E.07424
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.406 Y96.442 E.53602
G1 X142.05 Y98.514 E.0646
; CHANGE_LAYER
; Z_HEIGHT: 90
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 450/500
; update layer progress
M73 L450
M991 S0 P449 ;notify layer change
G17
G3 Z90.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z90
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
M73 P90 R12
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.611 Y96.346 E.52628
G1 X141.216 Y98.652 E.07759
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.013 Y96.415 E.55364
G1 X141.641 Y98.582 E.07292
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.399 Y96.481 E.53725
G1 X142.05 Y98.514 E.06338
; CHANGE_LAYER
; Z_HEIGHT: 90.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 451/500
; update layer progress
M73 L451
M991 S0 P450 ;notify layer change
G17
G3 Z90.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z90.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.605 Y96.386 E.5276
G1 X141.216 Y98.652 E.07627
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X142.006 Y96.454 E.55496
G1 X141.641 Y98.582 E.0716
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.392 Y96.521 E.53847
G1 X142.05 Y98.514 E.06215
; CHANGE_LAYER
; Z_HEIGHT: 90.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 452/500
; update layer progress
M73 L452
M991 S0 P451 ;notify layer change
G17
G3 Z90.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z90.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.598 Y96.425 E.52892
G1 X141.216 Y98.652 E.07495
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.999 Y96.494 E.55628
G1 X141.641 Y98.582 E.07027
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.386 Y96.56 E.53969
G1 X142.05 Y98.514 E.06093
; CHANGE_LAYER
; Z_HEIGHT: 90.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 453/500
; update layer progress
M73 L453
M991 S0 P452 ;notify layer change
G17
G3 Z90.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z90.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.591 Y96.464 E.53024
G1 X141.216 Y98.652 E.07362
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.992 Y96.533 E.5576
G1 X141.641 Y98.582 E.06895
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.379 Y96.599 E.54092
G1 X142.05 Y98.514 E.0597
; CHANGE_LAYER
; Z_HEIGHT: 90.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 454/500
; update layer progress
M73 L454
M991 S0 P453 ;notify layer change
G17
G3 Z91 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z90.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
M73 P90 R11
G1 X144.293 Y80.709 E.61062
G1 X141.584 Y96.503 E.53156
G1 X141.216 Y98.652 E.0723
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
M73 P91 R11
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.986 Y96.572 E.55892
G1 X141.641 Y98.582 E.06763
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.372 Y96.638 E.54214
G1 X142.05 Y98.514 E.05848
; CHANGE_LAYER
; Z_HEIGHT: 91
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 455/500
; update layer progress
M73 L455
M991 S0 P454 ;notify layer change
G17
G3 Z91.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z91
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.578 Y96.543 E.53288
G1 X141.216 Y98.652 E.07098
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.979 Y96.611 E.56024
G1 X141.641 Y98.582 E.06631
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.365 Y96.678 E.54337
G1 X142.05 Y98.514 E.05725
; CHANGE_LAYER
; Z_HEIGHT: 91.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 456/500
; update layer progress
M73 L456
M991 S0 P455 ;notify layer change
G17
G3 Z91.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z91.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.571 Y96.582 E.53421
G1 X141.216 Y98.652 E.06966
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.972 Y96.651 E.56157
G1 X141.641 Y98.582 E.06499
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.359 Y96.717 E.54459
G1 X142.05 Y98.514 E.05603
; CHANGE_LAYER
; Z_HEIGHT: 91.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 457/500
; update layer progress
M73 L457
M991 S0 P456 ;notify layer change
G17
G3 Z91.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z91.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.564 Y96.621 E.53553
G1 X141.216 Y98.652 E.06834
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.965 Y96.69 E.56289
G1 X141.641 Y98.582 E.06367
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.352 Y96.756 E.54582
G1 X142.05 Y98.514 E.05481
; CHANGE_LAYER
; Z_HEIGHT: 91.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 458/500
; update layer progress
M73 L458
M991 S0 P457 ;notify layer change
G17
G3 Z91.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z91.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.557 Y96.66 E.53685
G1 X141.216 Y98.652 E.06702
G1 X141.631 Y98.641 F20000
M73 P91 R10
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.959 Y96.729 E.56421
G1 X141.641 Y98.582 E.06234
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.345 Y96.796 E.54704
G1 X142.05 Y98.514 E.05358
; CHANGE_LAYER
; Z_HEIGHT: 91.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 459/500
; update layer progress
M73 L459
M991 S0 P458 ;notify layer change
G17
G3 Z92 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z91.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.551 Y96.7 E.53817
G1 X141.216 Y98.652 E.06569
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.952 Y96.768 E.56553
G1 X141.641 Y98.582 E.06102
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
M73 P92 R10
G1 X142.338 Y96.835 E.54826
G1 X142.05 Y98.514 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 92
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 460/500
; update layer progress
M73 L460
M991 S0 P459 ;notify layer change
G17
G3 Z92.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z92
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.544 Y96.739 E.53949
G1 X141.216 Y98.652 E.06437
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.945 Y96.808 E.56685
G1 X141.641 Y98.582 E.0597
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.332 Y96.874 E.54949
G1 X142.05 Y98.514 E.05113
; CHANGE_LAYER
; Z_HEIGHT: 92.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 461/500
; update layer progress
M73 L461
M991 S0 P460 ;notify layer change
G17
G3 Z92.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z92.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.537 Y96.778 E.54081
G1 X141.216 Y98.652 E.06305
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.938 Y96.847 E.56817
G1 X141.641 Y98.582 E.05838
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.325 Y96.913 E.55071
G1 X142.05 Y98.514 E.04991
; CHANGE_LAYER
; Z_HEIGHT: 92.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 462/500
; update layer progress
M73 L462
M991 S0 P461 ;notify layer change
G17
G3 Z92.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z92.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.531 Y96.817 E.54214
G1 X141.216 Y98.652 E.06173
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
M73 P92 R9
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.932 Y96.886 E.5695
G1 X141.641 Y98.582 E.05706
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.318 Y96.953 E.55194
G1 X142.05 Y98.514 E.04868
; CHANGE_LAYER
; Z_HEIGHT: 92.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 463/500
; update layer progress
M73 L463
M991 S0 P462 ;notify layer change
G17
G3 Z92.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z92.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.524 Y96.857 E.54346
G1 X141.216 Y98.652 E.06041
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.925 Y96.926 E.57082
G1 X141.641 Y98.582 E.05574
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.311 Y96.992 E.55316
G1 X142.05 Y98.514 E.04746
; CHANGE_LAYER
; Z_HEIGHT: 92.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 464/500
; update layer progress
M73 L464
M991 S0 P463 ;notify layer change
G17
G3 Z93 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z92.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.517 Y96.896 E.54478
G1 X141.216 Y98.652 E.05909
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.918 Y96.965 E.57214
G1 X141.641 Y98.582 E.05441
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.305 Y97.031 E.55439
G1 X142.05 Y98.514 E.04624
; CHANGE_LAYER
; Z_HEIGHT: 93
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 465/500
; update layer progress
M73 L465
M991 S0 P464 ;notify layer change
G17
G3 Z93.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z93
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.51 Y96.935 E.5461
G1 X141.216 Y98.652 E.05776
G1 X141.631 Y98.641 F20000
G1 F2400
M73 P93 R9
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.912 Y97.004 E.57346
G1 X141.641 Y98.582 E.05309
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.298 Y97.07 E.55561
G1 X142.05 Y98.514 E.04501
; CHANGE_LAYER
; Z_HEIGHT: 93.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 466/500
; update layer progress
M73 L466
M991 S0 P465 ;notify layer change
G17
G3 Z93.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z93.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.504 Y96.975 E.54742
G1 X141.216 Y98.652 E.05644
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
M73 P93 R8
G1 X141.905 Y97.043 E.57478
G1 X141.641 Y98.582 E.05177
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.291 Y97.11 E.55683
G1 X142.05 Y98.514 E.04379
; CHANGE_LAYER
; Z_HEIGHT: 93.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 467/500
; update layer progress
M73 L467
M991 S0 P466 ;notify layer change
G17
G3 Z93.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z93.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.497 Y97.014 E.54874
G1 X141.216 Y98.652 E.05512
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.898 Y97.083 E.5761
G1 X141.641 Y98.582 E.05045
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.285 Y97.149 E.55806
G1 X142.05 Y98.514 E.04256
; CHANGE_LAYER
; Z_HEIGHT: 93.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 468/500
; update layer progress
M73 L468
M991 S0 P467 ;notify layer change
G17
G3 Z93.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z93.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.49 Y97.053 E.55007
G1 X141.216 Y98.652 E.0538
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.891 Y97.122 E.57743
G1 X141.641 Y98.582 E.04913
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.278 Y97.188 E.55928
G1 X142.05 Y98.514 E.04134
; CHANGE_LAYER
; Z_HEIGHT: 93.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 469/500
; update layer progress
M73 L469
M991 S0 P468 ;notify layer change
G17
G3 Z94 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z93.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.483 Y97.092 E.55139
G1 X141.216 Y98.652 E.05248
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.885 Y97.161 E.57875
G1 X141.641 Y98.582 E.04781
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.271 Y97.227 E.56051
G1 X142.05 Y98.514 E.04011
; CHANGE_LAYER
; Z_HEIGHT: 94
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 470/500
; update layer progress
M73 L470
M991 S0 P469 ;notify layer change
G17
G3 Z94.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z94
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.477 Y97.132 E.55271
G1 X141.216 Y98.652 E.05116
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.878 Y97.2 E.58007
G1 X141.641 Y98.582 E.04648
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
M73 P93 R7
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
M73 P94 R7
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.264 Y97.267 E.56173
G1 X142.05 Y98.514 E.03889
; CHANGE_LAYER
; Z_HEIGHT: 94.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 471/500
; update layer progress
M73 L471
M991 S0 P470 ;notify layer change
G17
G3 Z94.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z94.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.47 Y97.171 E.55403
G1 X141.216 Y98.652 E.04983
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.871 Y97.24 E.58139
G1 X141.641 Y98.582 E.04516
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.258 Y97.306 E.56296
G1 X142.05 Y98.514 E.03767
; CHANGE_LAYER
; Z_HEIGHT: 94.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 472/500
; update layer progress
M73 L472
M991 S0 P471 ;notify layer change
G17
G3 Z94.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z94.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.463 Y97.21 E.55535
G1 X141.216 Y98.652 E.04851
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.864 Y97.279 E.58271
G1 X141.641 Y98.582 E.04384
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.251 Y97.345 E.56418
G1 X142.05 Y98.514 E.03644
; CHANGE_LAYER
; Z_HEIGHT: 94.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 473/500
; update layer progress
M73 L473
M991 S0 P472 ;notify layer change
G17
G3 Z94.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z94.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.456 Y97.249 E.55667
G1 X141.216 Y98.652 E.04719
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.858 Y97.318 E.58403
G1 X141.641 Y98.582 E.04252
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.244 Y97.385 E.5654
G1 X142.05 Y98.514 E.03522
; CHANGE_LAYER
; Z_HEIGHT: 94.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 474/500
; update layer progress
M73 L474
M991 S0 P473 ;notify layer change
G17
G3 Z95 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z94.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.45 Y97.289 E.558
G1 X141.216 Y98.652 E.04587
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.851 Y97.358 E.58536
G1 X141.641 Y98.582 E.0412
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
M73 P94 R6
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.237 Y97.424 E.56663
G1 X142.05 Y98.514 E.03399
; CHANGE_LAYER
; Z_HEIGHT: 95
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 475/500
; update layer progress
M73 L475
M991 S0 P474 ;notify layer change
G17
G3 Z95.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z95
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.443 Y97.328 E.55932
G1 X141.216 Y98.652 E.04455
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.844 Y97.397 E.58668
G1 X141.641 Y98.582 E.03988
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.231 Y97.463 E.56785
G1 X142.05 Y98.514 E.03277
; CHANGE_LAYER
; Z_HEIGHT: 95.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 476/500
; update layer progress
M73 L476
M991 S0 P475 ;notify layer change
G17
G3 Z95.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z95.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.436 Y97.367 E.56064
M73 P95 R6
G1 X141.216 Y98.652 E.04323
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.837 Y97.436 E.588
G1 X141.641 Y98.582 E.03855
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.224 Y97.502 E.56908
G1 X142.05 Y98.514 E.03154
; CHANGE_LAYER
; Z_HEIGHT: 95.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 477/500
; update layer progress
M73 L477
M991 S0 P476 ;notify layer change
G17
G3 Z95.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z95.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.43 Y97.407 E.56196
G1 X141.216 Y98.652 E.0419
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.831 Y97.475 E.58932
G1 X141.641 Y98.582 E.03723
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.217 Y97.542 E.5703
G1 X142.05 Y98.514 E.03032
; CHANGE_LAYER
; Z_HEIGHT: 95.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 478/500
; update layer progress
M73 L478
M991 S0 P477 ;notify layer change
G17
G3 Z95.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z95.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.423 Y97.446 E.56328
G1 X141.216 Y98.652 E.04058
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.824 Y97.515 E.59064
G1 X141.641 Y98.582 E.03591
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.21 Y97.581 E.57153
M73 P95 R5
G1 X142.05 Y98.514 E.0291
; CHANGE_LAYER
; Z_HEIGHT: 95.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 479/500
; update layer progress
M73 L479
M991 S0 P478 ;notify layer change
G17
G3 Z96 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z95.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.416 Y97.485 E.5646
G1 X141.216 Y98.652 E.03926
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.817 Y97.554 E.59196
G1 X141.641 Y98.582 E.03459
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.204 Y97.62 E.57275
G1 X142.05 Y98.514 E.02787
; CHANGE_LAYER
; Z_HEIGHT: 96
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 480/500
; update layer progress
M73 L480
M991 S0 P479 ;notify layer change
G17
G3 Z96.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z96
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.409 Y97.524 E.56593
G1 X141.216 Y98.652 E.03794
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.811 Y97.593 E.59329
G1 X141.641 Y98.582 E.03327
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.197 Y97.659 E.57397
G1 X142.05 Y98.514 E.02665
; CHANGE_LAYER
; Z_HEIGHT: 96.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 481/500
; update layer progress
M73 L481
M991 S0 P480 ;notify layer change
G17
G3 Z96.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z96.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.403 Y97.564 E.56725
G1 X141.216 Y98.652 E.03662
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.804 Y97.632 E.59461
G1 X141.641 Y98.582 E.03195
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
M73 P96 R5
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.19 Y97.699 E.5752
G1 X142.05 Y98.514 E.02542
; CHANGE_LAYER
; Z_HEIGHT: 96.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 482/500
; update layer progress
M73 L482
M991 S0 P481 ;notify layer change
G17
G3 Z96.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z96.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.396 Y97.603 E.56857
G1 X141.216 Y98.652 E.0353
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.797 Y97.672 E.59593
G1 X141.641 Y98.582 E.03062
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.183 Y97.738 E.57642
G1 X142.05 Y98.514 E.0242
; CHANGE_LAYER
; Z_HEIGHT: 96.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
M73 P96 R4
G1 E-.04 F2400
; layer num/total_layer_count: 483/500
; update layer progress
M73 L483
M991 S0 P482 ;notify layer change
G17
G3 Z96.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z96.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.389 Y97.642 E.56989
G1 X141.216 Y98.652 E.03397
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.79 Y97.711 E.59725
G1 X141.641 Y98.582 E.0293
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.177 Y97.777 E.57765
G1 X142.05 Y98.514 E.02297
; CHANGE_LAYER
; Z_HEIGHT: 96.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 484/500
; update layer progress
M73 L484
M991 S0 P483 ;notify layer change
G17
G3 Z97 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z96.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.382 Y97.681 E.57121
G1 X141.216 Y98.652 E.03265
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.784 Y97.75 E.59857
G1 X141.641 Y98.582 E.02798
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.17 Y97.817 E.57887
G1 X142.05 Y98.514 E.02175
; CHANGE_LAYER
; Z_HEIGHT: 97
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 485/500
; update layer progress
M73 L485
M991 S0 P484 ;notify layer change
G17
G3 Z97.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z97
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60586
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.376 Y97.721 E.57253
G1 X141.182 Y98.852 E.03809
G1 X141.241 Y98.911 E.00277
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.777 Y97.79 E.59989
G1 X141.641 Y98.582 E.02666
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.163 Y97.856 E.5801
G1 X142.05 Y98.514 E.02053
; CHANGE_LAYER
; Z_HEIGHT: 97.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 486/500
; update layer progress
M73 L486
M991 S0 P485 ;notify layer change
G17
G3 Z97.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z97.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.369 Y97.76 E.57386
G1 X141.216 Y98.652 E.03001
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.77 Y97.829 E.60122
G1 X141.641 Y98.582 E.02534
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.157 Y97.895 E.58132
G1 X142.05 Y98.514 E.0193
; CHANGE_LAYER
; Z_HEIGHT: 97.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 487/500
; update layer progress
M73 L487
M991 S0 P486 ;notify layer change
G17
G3 Z97.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z97.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60586
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
M73 P96 R3
G1 X144.293 Y80.709 E.61062
M73 P97 R3
G1 X141.362 Y97.799 E.57518
G1 X141.182 Y98.852 E.03544
G1 X141.241 Y98.911 E.00277
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.763 Y97.868 E.60254
G1 X141.641 Y98.582 E.02402
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.15 Y97.934 E.58254
G1 X142.05 Y98.514 E.01808
; CHANGE_LAYER
; Z_HEIGHT: 97.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 488/500
; update layer progress
M73 L488
M991 S0 P487 ;notify layer change
G17
G3 Z97.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z97.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60586
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.355 Y97.839 E.5765
G1 X141.182 Y98.852 E.03412
G1 X141.241 Y98.911 E.00277
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.757 Y97.907 E.60386
G1 X141.641 Y98.582 E.02269
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.143 Y97.974 E.58377
G1 X142.05 Y98.514 E.01685
; CHANGE_LAYER
; Z_HEIGHT: 97.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 489/500
; update layer progress
M73 L489
M991 S0 P488 ;notify layer change
G17
G3 Z98 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z97.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60586
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.349 Y97.878 E.57782
G1 X141.182 Y98.852 E.0328
G1 X141.241 Y98.911 E.00277
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.75 Y97.947 E.60518
G1 X141.641 Y98.582 E.02137
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.136 Y98.013 E.58499
G1 X142.05 Y98.514 E.01563
; CHANGE_LAYER
; Z_HEIGHT: 98
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 490/500
; update layer progress
M73 L490
M991 S0 P489 ;notify layer change
G17
G3 Z98.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z98
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60586
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.342 Y97.917 E.57914
G1 X141.182 Y98.852 E.03148
G1 X141.241 Y98.911 E.00277
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.743 Y97.986 E.6065
G1 X141.641 Y98.582 E.02005
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.13 Y98.052 E.58622
G1 X142.05 Y98.514 E.0144
; CHANGE_LAYER
; Z_HEIGHT: 98.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 491/500
; update layer progress
M73 L491
M991 S0 P490 ;notify layer change
G17
G3 Z98.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z98.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
M73 P97 R2
G1 X141.335 Y97.956 E.58046
G1 X141.216 Y98.652 E.0234
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.736 Y98.025 E.60783
G1 X141.641 Y98.582 E.01873
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.123 Y98.091 E.58744
G1 X142.05 Y98.514 E.01318
; CHANGE_LAYER
; Z_HEIGHT: 98.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 492/500
; update layer progress
M73 L492
M991 S0 P491 ;notify layer change
G17
G3 Z98.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z98.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60586
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.328 Y97.996 E.58179
G1 X141.182 Y98.852 E.02883
G1 X141.241 Y98.911 E.00277
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.73 Y98.064 E.60915
G1 X141.641 Y98.582 E.01741
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M73 P98 R2
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.116 Y98.131 E.58867
G1 X142.05 Y98.514 E.01196
; CHANGE_LAYER
; Z_HEIGHT: 98.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 493/500
; update layer progress
M73 L493
M991 S0 P492 ;notify layer change
G17
G3 Z98.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z98.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60586
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.322 Y98.035 E.58311
G1 X141.182 Y98.852 E.02751
G1 X141.241 Y98.911 E.00277
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.723 Y98.104 E.61047
G1 X141.641 Y98.582 E.01609
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.109 Y98.17 E.58989
G1 X142.05 Y98.514 E.01073
; CHANGE_LAYER
; Z_HEIGHT: 98.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 494/500
; update layer progress
M73 L494
M991 S0 P493 ;notify layer change
G17
G3 Z99 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z98.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.181 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.315 Y98.074 E.58443
G1 X141.216 Y98.652 E.01944
G1 X141.669 Y98.759 F20000
G1 F2400
G1 X155.238 Y111.985 E.62854
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.716 Y98.143 E.61179
G1 X141.619 Y98.71 E.01909
G1 X141.626 Y98.718 E.00035
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.103 Y98.209 E.59111
G1 X142.05 Y98.514 E.00951
; CHANGE_LAYER
; Z_HEIGHT: 99
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 495/500
; update layer progress
M73 L495
M991 S0 P494 ;notify layer change
G17
G3 Z99.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z99
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60586
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.308 Y98.113 E.58575
G1 X141.181 Y98.852 E.02487
G1 X141.241 Y98.911 E.00278
G1 X141.669 Y98.759 F20000
G1 F2400
G1 X155.238 Y111.985 E.62854
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
M73 P98 R1
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.709 Y98.182 E.61311
G1 X141.619 Y98.71 E.01777
G1 X141.626 Y98.718 E.00035
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.096 Y98.249 E.59234
G1 X142.05 Y98.514 E.00828
; CHANGE_LAYER
; Z_HEIGHT: 99.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 496/500
; update layer progress
M73 L496
M991 S0 P495 ;notify layer change
G17
G3 Z99.4 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z99.2
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60586
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.302 Y98.153 E.58707
G1 X141.181 Y98.852 E.02355
G1 X141.241 Y98.911 E.00278
G1 X141.669 Y98.759 F20000
G1 F2400
G1 X155.238 Y111.985 E.62854
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.703 Y98.221 E.61443
G1 X141.619 Y98.71 E.01645
G1 X141.626 Y98.717 E.00035
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.089 Y98.288 E.59356
G1 X142.05 Y98.514 E.00706
; CHANGE_LAYER
; Z_HEIGHT: 99.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 497/500
; update layer progress
M73 L497
M991 S0 P496 ;notify layer change
G17
G3 Z99.6 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.284 Y98.953
G1 Z99.4
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X154.363 Y111.701 E.60586
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.295 Y98.192 E.58839
G1 X141.181 Y98.852 E.02223
G1 X141.241 Y98.911 E.00278
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.696 Y98.261 E.61575
G1 X141.641 Y98.582 E.0108
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.082 Y98.327 E.59479
G1 X142.05 Y98.514 E.00583
; CHANGE_LAYER
; Z_HEIGHT: 99.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 498/500
; update layer progress
M73 L498
M991 S0 P497 ;notify layer change
G17
G3 Z99.8 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z99.6
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.182 Y98.852 E.00476
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
M73 P99 R1
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.288 Y98.231 E.58972
G1 X141.216 Y98.652 E.01415
G1 X141.669 Y98.759 F20000
G1 F2400
G1 X155.238 Y111.985 E.62854
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.689 Y98.3 E.61708
G1 X141.619 Y98.71 E.0138
G1 X141.626 Y98.718 E.00035
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.076 Y98.366 E.59601
G1 X142.05 Y98.514 E.00461
; CHANGE_LAYER
; Z_HEIGHT: 99.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 499/500
; update layer progress
M73 L499
M991 S0 P498 ;notify layer change
G17
G3 Z100 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X141.206 Y98.711
G1 Z99.8
G1 E.8 F2400
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2400
G1 X141.181 Y98.852 E.00477
G1 X154.363 Y111.701 E.61062
G1 X136.147 Y114.348 E.61062
G1 X128 Y130.855 E.61062
G1 X119.853 Y114.348 E.61062
G1 X101.637 Y111.701 E.61062
G1 X114.818 Y98.852 E.61062
G1 X111.707 Y80.709 E.61062
G1 X128 Y89.275 E.61062
G1 X144.293 Y80.709 E.61062
G1 X141.281 Y98.27 E.59103
G1 X141.216 Y98.652 E.01283
G1 X141.631 Y98.641 F20000
G1 F2400
G1 X141.619 Y98.71 E.00234
G1 X155.238 Y111.985 E.63088
G1 X136.417 Y114.72 E.63088
G1 X128 Y131.775 E.63088
G1 X119.583 Y114.72 E.63088
G1 X100.762 Y111.985 E.63088
G1 X114.381 Y98.71 E.63088
G1 X111.166 Y79.965 E.63088
M73 P99 R0
G1 X128 Y88.815 E.63088
G1 X144.834 Y79.965 E.63088
G1 X141.683 Y98.339 E.6184
G1 X141.641 Y98.582 E.00816
G1 X142.04 Y98.573 F20000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.069 Y98.406 E.59723
G1 X142.05 Y98.514 E.00339
; CHANGE_LAYER
; Z_HEIGHT: 100
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 500/500
; update layer progress
M73 L500
M991 S0 P499 ;notify layer change
G17
G3 Z100.2 I1.217 J0 P1  F20000
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; OBJECT_ID: 210
G1 X142.04 Y98.573
G1 Z100
G1 E.8 F2400
G1 F2400
G1 X156.08 Y112.259 E.60246
G1 X136.677 Y115.079 E.60246
G1 X128 Y132.661 E.60246
G1 X119.323 Y115.079 E.60246
G1 X99.92 Y112.259 E.60246
G1 X113.96 Y98.573 E.60246
G1 X110.645 Y79.249 E.60246
G1 X128 Y88.373 E.60246
G1 X145.355 Y79.249 E.60246
G1 X142.05 Y98.514 E.60062
; WIPE_START
G1 X143.479 Y99.914 E-.76
; WIPE_END
G1 E-.04 F2400
G1 X140.235 Y106.823 Z100.4 F20000
G1 X136.878 Y113.975 Z100.4
G1 Z100
G1 E.8 F2400
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42165
G1 F2400
G1 X135.217 Y115.636 E.07249
; WIPE_START
G1 X136.631 Y114.222 E-.76
; WIPE_END
G1 E-.04 F2400
G1 X144.148 Y112.901 Z100.4 F20000
G1 X153.526 Y111.253 Z100.4
G1 Z100
G1 E.8 F2400
G1 F2400
G1 X154.011 Y110.768 E.02117
G1 X153.739 Y110.504 E.01169
G1 X153.374 Y110.869 E.01593
G1 X153.103 Y110.604 E.01169
G1 X153.468 Y110.239 E.01593
G1 X153.197 Y109.975 E.01169
G1 X152.832 Y110.34 E.01593
G1 X152.561 Y110.076 E.01169
G1 X152.926 Y109.711 E.01593
G1 X152.654 Y109.446 E.01169
G1 X152.289 Y109.811 E.01593
G1 X152.018 Y109.547 E.01169
G1 X152.383 Y109.182 E.01593
G1 X152.112 Y108.917 E.01169
G1 X151.747 Y109.283 E.01593
G1 X151.476 Y109.018 E.01169
G1 X151.841 Y108.653 E.01593
G1 X151.57 Y108.389 E.01169
G1 X151.204 Y108.754 E.01593
G1 X150.933 Y108.489 E.01169
G1 X151.298 Y108.124 E.01593
G1 X151.027 Y107.86 E.01169
G1 X150.662 Y108.225 E.01593
G1 X150.391 Y107.961 E.01169
G1 X150.756 Y107.596 E.01593
G1 X150.485 Y107.331 E.01169
G1 X150.12 Y107.696 E.01593
G1 X149.848 Y107.432 E.01169
G1 X150.213 Y107.067 E.01593
G1 X149.942 Y106.802 E.01169
G1 X149.577 Y107.168 E.01593
G1 X149.306 Y106.903 E.01169
G1 X149.671 Y106.538 E.01593
G1 X149.4 Y106.274 E.01169
G1 X149.035 Y106.639 E.01593
G1 X148.763 Y106.374 E.01169
G1 X149.129 Y106.009 E.01593
G1 X148.857 Y105.745 E.01169
G1 X148.492 Y106.11 E.01593
G1 X148.221 Y105.846 E.01169
G1 X148.586 Y105.481 E.01593
G1 X148.315 Y105.216 E.01169
G1 X147.95 Y105.581 E.01593
G1 X147.679 Y105.317 E.01169
G1 X148.044 Y104.952 E.01593
G1 X147.772 Y104.687 E.01169
G1 X147.407 Y105.052 E.01593
G1 X147.136 Y104.788 E.01169
G1 X147.501 Y104.423 E.01593
G1 X147.23 Y104.159 E.01169
G1 X146.865 Y104.524 E.01593
G1 X146.594 Y104.259 E.01169
G1 X146.959 Y103.894 E.01593
G1 X146.687 Y103.63 E.01169
G1 X146.322 Y103.995 E.01593
G1 X146.051 Y103.731 E.01169
G1 X146.416 Y103.365 E.01593
G1 X146.145 Y103.101 E.01169
G1 X145.78 Y103.466 E.01593
G1 X145.509 Y103.202 E.01169
G1 X145.874 Y102.837 E.01593
G1 X145.603 Y102.572 E.01169
G1 X145.237 Y102.937 E.01593
G1 X144.966 Y102.673 E.01169
G1 X145.331 Y102.308 E.01593
G1 X145.06 Y102.044 E.01169
G1 X144.695 Y102.409 E.01593
G1 X144.424 Y102.144 E.01169
G1 X144.789 Y101.779 E.01593
G1 X144.518 Y101.515 E.01169
G1 X144.153 Y101.88 E.01593
G1 X143.881 Y101.616 E.01169
G1 X144.246 Y101.25 E.01593
G1 X143.975 Y100.986 E.01169
G1 X143.61 Y101.351 E.01593
G1 X143.339 Y101.087 E.01169
G1 X143.704 Y100.722 E.01593
G1 X143.433 Y100.457 E.01169
G1 X143.068 Y100.822 E.01593
G1 X142.796 Y100.558 E.01169
G1 X143.162 Y100.193 E.01593
G1 X142.89 Y99.929 E.01169
G1 X142.525 Y100.294 E.01593
G1 X142.254 Y100.029 E.01169
G1 X142.619 Y99.664 E.01593
G1 X142.348 Y99.4 E.01169
G1 X141.983 Y99.765 E.01593
G1 X141.712 Y99.501 E.01169
G1 X142.077 Y99.135 E.01593
G1 X141.805 Y98.871 E.01169
G1 X141.44 Y99.236 E.01593
G1 X141.169 Y98.972 E.01169
G1 X141.676 Y98.465 E.02214
G1 X141.787 Y97.818 E.02024
G1 X141.155 Y98.45 E.0276
G1 X141.266 Y97.804 E.02024
G1 X141.898 Y97.172 E.02759
G1 X142.009 Y96.525 E.02024
G1 X141.377 Y97.157 E.02759
G1 X141.488 Y96.511 E.02024
G1 X142.12 Y95.879 E.02759
G1 X142.231 Y95.232 E.02024
G1 X141.598 Y95.864 E.02759
G1 X141.709 Y95.218 E.02024
G1 X142.342 Y94.586 E.02759
G1 X142.452 Y93.939 E.02024
G1 X141.82 Y94.571 E.02759
G1 X141.931 Y93.925 E.02024
G1 X142.563 Y93.293 E.02759
G1 X142.674 Y92.646 E.02024
G1 X142.042 Y93.278 E.02759
G1 X142.153 Y92.632 E.02024
G1 X142.785 Y92 E.02759
G1 X142.896 Y91.353 E.02024
G1 X142.264 Y91.985 E.02759
G1 X142.375 Y91.339 E.02024
G1 X143.007 Y90.707 E.02759
G1 X143.118 Y90.06 E.02024
G1 X142.485 Y90.692 E.02759
G1 X142.596 Y90.046 E.02024
G1 X143.229 Y89.414 E.02759
G1 X143.34 Y88.767 E.02024
G1 X142.707 Y89.4 E.02759
G1 X142.818 Y88.753 E.02024
G1 X143.45 Y88.121 E.02759
G1 X143.561 Y87.474 E.02024
G1 X142.929 Y88.107 E.02759
G1 X143.04 Y87.46 E.02024
G1 X143.672 Y86.828 E.02759
G1 X143.783 Y86.181 E.02024
G1 X143.151 Y86.814 E.02759
G1 X143.262 Y86.167 E.02024
G1 X143.894 Y85.535 E.02759
G1 X144.005 Y84.888 E.02024
G1 X143.373 Y85.521 E.02759
G1 X143.483 Y84.874 E.02024
G1 X144.116 Y84.242 E.0276
G1 X144.227 Y83.595 E.02024
G1 X143.594 Y84.228 E.02759
G1 X143.705 Y83.581 E.02024
G1 X144.337 Y82.949 E.0276
G1 X144.448 Y82.302 E.02024
G1 X143.816 Y82.935 E.0276
G1 X143.927 Y82.288 E.02024
G1 X144.559 Y81.656 E.0276
G1 X144.67 Y81.009 E.02024
G1 X144.038 Y81.642 E.0276
G1 X144.086 Y81.362 E.00876
G1 X143.91 Y81.234 E.00671
G1 X144.781 Y80.363 E.03802
G1 X144.854 Y79.938 E.01331
G1 X144.467 Y80.141 E.01349
G1 X143.237 Y81.371 E.05367
G1 X142.108 Y81.965 E.03938
G1 X143.338 Y80.735 E.05367
G1 X142.208 Y81.329 E.03938
G1 X140.979 Y82.559 E.05367
G1 X139.849 Y83.152 E.03938
G1 X141.079 Y81.922 E.05367
G1 X139.95 Y82.516 E.03938
G1 X138.72 Y83.746 E.05367
G1 X137.591 Y84.34 E.03938
G1 X138.82 Y83.11 E.05367
G1 X137.691 Y83.704 E.03938
G1 X136.461 Y84.933 E.05367
G1 X135.332 Y85.527 E.03938
G1 X136.562 Y84.297 E.05368
G1 X135.432 Y84.891 E.03938
G1 X134.203 Y86.121 E.05368
G1 X133.073 Y86.715 E.03938
G1 X134.303 Y85.485 E.05368
G1 X133.174 Y86.078 E.03938
G1 X131.944 Y87.308 E.05368
G1 X130.815 Y87.902 E.03938
G1 X132.044 Y86.672 E.05368
G1 X130.915 Y87.266 E.03938
G1 X129.685 Y88.496 E.05368
G1 X128.556 Y89.089 E.03938
G1 X129.786 Y87.86 E.05368
G1 X128.656 Y88.453 E.03938
G1 X127.822 Y89.288 E.03643
G1 X127.471 Y89.104 E.01224
G1 X127.853 Y88.721 E.01669
G1 X127.502 Y88.537 E.01224
G1 X127.12 Y88.919 E.01669
G1 X126.769 Y88.734 E.01224
G1 X127.151 Y88.352 E.01669
G1 X126.8 Y88.168 E.01224
G1 X126.418 Y88.55 E.01668
G1 X126.067 Y88.365 E.01224
G1 X126.449 Y87.983 E.01669
G1 X126.098 Y87.798 E.01224
G1 X125.715 Y88.181 E.01669
G1 X125.364 Y87.996 E.01224
G1 X125.747 Y87.614 E.01668
G1 X125.396 Y87.429 E.01224
G1 X125.013 Y87.812 E.01669
G1 X124.662 Y87.627 E.01224
G1 X125.045 Y87.245 E.01669
G1 X124.694 Y87.06 E.01224
G1 X124.311 Y87.442 E.01668
G1 X123.96 Y87.258 E.01224
G1 X124.343 Y86.876 E.01668
G1 X123.991 Y86.691 E.01224
G1 X123.609 Y87.073 E.01669
G1 X123.258 Y86.889 E.01224
G1 X123.64 Y86.507 E.01668
G1 X123.289 Y86.322 E.01224
G1 X122.907 Y86.704 E.01668
G1 X122.556 Y86.52 E.01224
G1 X122.938 Y86.137 E.01669
G1 X122.587 Y85.953 E.01224
G1 X122.205 Y86.335 E.01669
G1 X121.854 Y86.151 E.01224
G1 X122.236 Y85.768 E.01668
G1 X121.885 Y85.584 E.01224
G1 X121.503 Y85.966 E.01668
G1 X121.152 Y85.781 E.01224
G1 X121.534 Y85.399 E.01669
G1 X121.183 Y85.215 E.01224
G1 X120.801 Y85.597 E.01668
G1 X120.45 Y85.412 E.01224
G1 X120.832 Y85.03 E.01669
G1 X120.481 Y84.846 E.01224
G1 X120.099 Y85.228 E.01669
G1 X119.748 Y85.043 E.01224
G1 X120.13 Y84.661 E.01668
G1 X119.779 Y84.476 E.01224
G1 X119.397 Y84.859 E.01668
G1 X119.046 Y84.674 E.01224
G1 X119.428 Y84.292 E.01668
G1 X119.077 Y84.107 E.01224
G1 X118.695 Y84.49 E.01668
G1 X118.343 Y84.305 E.01224
G1 X118.726 Y83.923 E.01668
G1 X118.375 Y83.738 E.01224
G1 X117.992 Y84.12 E.01668
G1 X117.641 Y83.936 E.01224
G1 X118.024 Y83.554 E.01668
G1 X117.673 Y83.369 E.01224
G1 X117.29 Y83.751 E.01668
G1 X116.939 Y83.567 E.01224
G1 X117.322 Y83.185 E.01669
G1 X116.971 Y83 E.01224
G1 X116.588 Y83.382 E.01668
G1 X116.237 Y83.198 E.01224
G1 X116.619 Y82.815 E.01668
G1 X116.268 Y82.631 E.01224
G1 X115.886 Y83.013 E.01668
G1 X115.535 Y82.829 E.01224
G1 X115.917 Y82.446 E.01668
G1 X115.566 Y82.262 E.01224
G1 X115.184 Y82.644 E.01668
G1 X114.833 Y82.459 E.01224
G1 X115.215 Y82.077 E.01668
G1 X114.864 Y81.893 E.01224
G1 X114.482 Y82.275 E.01668
G1 X114.131 Y82.09 E.01224
G1 X114.513 Y81.708 E.01668
G1 X114.162 Y81.524 E.01224
G1 X113.78 Y81.906 E.01668
G1 X113.429 Y81.721 E.01224
G1 X113.811 Y81.339 E.01668
G1 X113.46 Y81.154 E.01224
G1 X113.078 Y81.537 E.01668
G1 X112.727 Y81.352 E.01224
G1 X113.109 Y80.97 E.01668
G1 X112.758 Y80.785 E.01224
G1 X112.376 Y81.168 E.01668
G1 X112.263 Y81.108 E.00392
G1 X111.914 Y81.362 E.01331
G1 X111.953 Y81.59 E.00714
G1 X111.506 Y82.037 E.01951
G1 X111.585 Y82.494 E.01432
G1 X112.032 Y82.047 E.01951
G1 X112.11 Y82.504 E.01432
G1 X111.663 Y82.951 E.01951
G1 X111.741 Y83.409 E.01432
G1 X112.189 Y82.962 E.01951
G1 X112.267 Y83.419 E.01432
G1 X111.82 Y83.866 E.01951
G1 X111.898 Y84.323 E.01432
G1 X112.345 Y83.876 E.01951
G1 X112.424 Y84.333 E.01432
G1 X111.977 Y84.78 E.01951
G1 X112.055 Y85.237 E.01432
G1 X112.502 Y84.79 E.01951
G1 X112.581 Y85.247 E.01432
G1 X112.133 Y85.695 E.01951
G1 X112.212 Y86.152 E.01432
G1 X112.659 Y85.705 E.01951
G1 X112.737 Y86.162 E.01432
G1 X112.29 Y86.609 E.01951
G1 X112.369 Y87.066 E.01432
G1 X112.816 Y86.619 E.01951
G1 X112.894 Y87.076 E.01432
G1 X112.447 Y87.523 E.01951
G1 X112.526 Y87.981 E.01432
G1 X112.973 Y87.533 E.01951
G1 X113.051 Y87.991 E.01432
G1 X112.604 Y88.438 E.01951
G1 X112.682 Y88.895 E.01432
G1 X113.129 Y88.448 E.01951
G1 X113.208 Y88.905 E.01432
G1 X112.761 Y89.352 E.01951
G1 X112.839 Y89.809 E.01432
G1 X113.286 Y89.362 E.01951
G1 X113.365 Y89.819 E.01432
G1 X112.918 Y90.266 E.01951
G1 X112.996 Y90.724 E.01432
G1 X113.443 Y90.277 E.01951
G1 X113.522 Y90.734 E.01432
G1 X113.074 Y91.181 E.01951
G1 X113.153 Y91.638 E.01432
G1 X113.6 Y91.191 E.01951
G1 X113.678 Y91.648 E.01432
G1 X113.231 Y92.095 E.01951
G1 X113.31 Y92.552 E.01432
G1 X113.757 Y92.105 E.01951
G1 X113.835 Y92.562 E.01432
G1 X113.388 Y93.01 E.01951
G1 X113.467 Y93.467 E.01432
G1 X113.914 Y93.02 E.01951
G1 X113.992 Y93.477 E.01432
G1 X113.545 Y93.924 E.01951
G1 X113.623 Y94.381 E.01432
G1 X114.07 Y93.934 E.01951
G1 X114.149 Y94.391 E.01432
G1 X113.702 Y94.838 E.01951
G1 X113.78 Y95.296 E.01432
G1 X114.227 Y94.848 E.01951
G1 X114.306 Y95.306 E.01432
G1 X113.859 Y95.753 E.01951
G1 X113.937 Y96.21 E.01432
G1 X114.384 Y95.763 E.01951
G1 X114.463 Y96.22 E.01432
G1 X114.015 Y96.667 E.01951
G1 X114.094 Y97.124 E.01432
G1 X114.541 Y96.677 E.01951
G1 X114.619 Y97.134 E.01432
G1 X114.172 Y97.582 E.01951
G1 X114.251 Y98.039 E.01432
G1 X114.698 Y97.592 E.01951
G1 X114.776 Y98.049 E.01432
G1 X114.329 Y98.496 E.01951
G1 X114.365 Y98.705 E.00655
G1 X104.662 Y108.163 E.41817
G1 X100.817 Y112.008 E.16784
G1 X101.284 Y112.076 E.01458
G1 X114.855 Y98.506 E.59228
G1 X114.916 Y98.889 E.01197
G1 X102.188 Y111.295 E.54853
G1 X102.289 Y111.607 E.01011
G1 X101.752 Y112.144 E.02346
G1 X102.219 Y112.212 E.01458
G1 X102.675 Y111.757 E.01988
G1 X103.143 Y111.825 E.01458
G1 X102.687 Y112.28 E.01988
G1 X103.155 Y112.348 E.01458
G1 X103.61 Y111.893 E.01988
G1 X104.078 Y111.961 E.01458
G1 X103.622 Y112.416 E.01988
G1 X104.09 Y112.484 E.01458
G1 X104.546 Y112.029 E.01988
G1 X105.013 Y112.097 E.01458
G1 X104.558 Y112.552 E.01988
G1 X105.025 Y112.62 E.01458
G1 X105.481 Y112.165 E.01988
G1 X105.949 Y112.233 E.01458
G1 X105.493 Y112.688 E.01988
G1 X105.961 Y112.756 E.01458
G1 X106.416 Y112.3 E.01988
G1 X106.884 Y112.368 E.01458
G1 X106.428 Y112.824 E.01988
G1 X106.896 Y112.892 E.01458
G1 X107.351 Y112.436 E.01988
G1 X107.819 Y112.504 E.01458
G1 X107.364 Y112.96 E.01988
G1 X107.831 Y113.028 E.01458
G1 X108.287 Y112.572 E.01988
G1 X108.754 Y112.64 E.01458
G1 X108.299 Y113.096 E.01988
G1 X108.767 Y113.164 E.01458
G1 X109.222 Y112.708 E.01988
G1 X109.69 Y112.776 E.01458
G1 X109.234 Y113.232 E.01988
G1 X109.702 Y113.3 E.01458
G1 X110.157 Y112.844 E.01988
G1 X110.625 Y112.912 E.01458
G1 X110.17 Y113.368 E.01988
G1 X110.637 Y113.435 E.01458
G1 X111.093 Y112.98 E.01988
G1 X111.56 Y113.048 E.01458
G1 X111.105 Y113.503 E.01988
G1 X111.573 Y113.571 E.01458
G1 X112.028 Y113.116 E.01988
G1 X112.496 Y113.184 E.01458
G1 X112.04 Y113.639 E.01988
G1 X112.508 Y113.707 E.01458
G1 X112.963 Y113.252 E.01988
G1 X113.431 Y113.32 E.01458
G1 X112.975 Y113.775 E.01988
G1 X113.443 Y113.843 E.01458
G1 X113.899 Y113.388 E.01988
G1 X114.366 Y113.456 E.01458
G1 X113.911 Y113.911 E.01988
G1 X114.378 Y113.979 E.01458
G1 X114.834 Y113.524 E.01988
G1 X115.302 Y113.592 E.01458
G1 X114.846 Y114.047 E.01988
G1 X115.314 Y114.115 E.01458
G1 X115.769 Y113.66 E.01988
G1 X116.237 Y113.727 E.01458
G1 X115.781 Y114.183 E.01988
G1 X116.249 Y114.251 E.01458
G1 X116.705 Y113.795 E.01988
G1 X117.172 Y113.863 E.01458
G1 X116.717 Y114.319 E.01988
G1 X117.184 Y114.387 E.01458
G1 X117.64 Y113.931 E.01988
G1 X118.107 Y113.999 E.01458
G1 X117.652 Y114.455 E.01988
G1 X118.12 Y114.523 E.01458
G1 X118.575 Y114.067 E.01988
G1 X119.043 Y114.135 E.01458
G1 X118.587 Y114.591 E.01988
G1 X119.055 Y114.659 E.01458
G1 X119.51 Y114.203 E.01988
G1 X119.911 Y114.261 E.01248
G1 X119.939 Y114.31 E.00174
G1 X119.523 Y114.727 E.01819
G1 X119.573 Y114.734 E.00157
G1 X119.731 Y115.054 E.01101
G1 X120.116 Y114.668 E.01682
G1 X120.293 Y115.027 E.01234
G1 X119.908 Y115.412 E.01682
G1 X120.085 Y115.771 E.01234
G1 X120.47 Y115.386 E.01682
G1 X120.647 Y115.744 E.01234
G1 X120.262 Y116.13 E.01682
G1 X120.439 Y116.488 E.01234
G1 X120.824 Y116.103 E.01682
G1 X121.001 Y116.461 E.01234
G1 X120.616 Y116.847 E.01682
G1 X120.793 Y117.206 E.01234
G1 X121.178 Y116.82 E.01682
G1 X121.355 Y117.179 E.01234
G1 X120.97 Y117.564 E.01682
G1 X121.147 Y117.923 E.01234
G1 X121.532 Y117.537 E.01682
G1 X121.709 Y117.896 E.01234
G1 X121.324 Y118.281 E.01682
G1 X121.501 Y118.64 E.01234
G1 X121.886 Y118.255 E.01682
G1 X122.063 Y118.613 E.01234
G1 X121.678 Y118.999 E.01682
G1 X121.855 Y119.357 E.01234
G1 X122.24 Y118.972 E.01682
G1 X122.417 Y119.33 E.01234
G1 X122.032 Y119.716 E.01682
G1 X122.209 Y120.074 E.01234
G1 X122.594 Y119.689 E.01682
G1 X122.771 Y120.048 E.01234
G1 X122.386 Y120.433 E.01682
G1 X122.563 Y120.792 E.01234
G1 X122.948 Y120.406 E.01682
G1 X123.125 Y120.765 E.01234
G1 X122.74 Y121.15 E.01682
G1 X122.917 Y121.509 E.01234
G1 X123.302 Y121.123 E.01682
G1 X123.479 Y121.482 E.01234
G1 X123.094 Y121.868 E.01682
G1 X123.271 Y122.226 E.01234
G1 X123.656 Y121.841 E.01682
G1 X123.833 Y122.199 E.01234
G1 X123.448 Y122.585 E.01682
G1 X123.625 Y122.943 E.01234
G1 X124.01 Y122.558 E.01682
G1 X124.187 Y122.917 E.01234
G1 X123.802 Y123.302 E.01682
G1 X123.979 Y123.661 E.01234
G1 X124.364 Y123.275 E.01682
G1 X124.541 Y123.634 E.01234
G1 X124.156 Y124.019 E.01682
G1 X124.333 Y124.378 E.01234
G1 X124.718 Y123.992 E.01682
G1 X124.895 Y124.351 E.01234
G1 X124.51 Y124.737 E.01682
G1 X124.687 Y125.095 E.01234
G1 X125.072 Y124.71 E.01682
G1 X125.249 Y125.068 E.01234
G1 X124.864 Y125.454 E.01682
G1 X125.041 Y125.812 E.01234
G1 X125.426 Y125.427 E.01682
G1 X125.603 Y125.786 E.01234
G1 X125.218 Y126.171 E.01682
G1 X125.395 Y126.53 E.01234
G1 X125.78 Y126.144 E.01682
G1 X125.957 Y126.503 E.01234
G1 X125.572 Y126.888 E.01682
G1 X125.749 Y127.247 E.01234
G1 X126.134 Y126.861 E.01682
G1 X126.311 Y127.22 E.01234
G1 X125.926 Y127.605 E.01682
G1 X126.103 Y127.964 E.01234
G1 X126.488 Y127.579 E.01682
G1 X126.665 Y127.937 E.01234
G1 X126.28 Y128.323 E.01682
G1 X126.456 Y128.681 E.01234
G1 X126.842 Y128.296 E.01682
G1 X127.019 Y128.654 E.01234
G1 X126.633 Y129.04 E.01682
G1 X126.81 Y129.399 E.01234
G1 X127.196 Y129.013 E.01682
G1 X127.373 Y129.372 E.01234
G1 X126.987 Y129.757 E.01682
G1 X127.164 Y130.116 E.01234
G1 X127.55 Y129.73 E.01682
G1 X127.727 Y130.089 E.01234
G1 X127.341 Y130.474 E.01682
G1 X127.518 Y130.833 E.01234
G1 X129.42 Y128.931 E.083
G1 X128.898 Y129.989 E.0364
G1 X127.695 Y131.192 E.0525
G1 X127.872 Y131.55 E.01234
G1 X128.75 Y130.673 E.0383
; WIPE_START
G1 X127.872 Y131.55 E-.47157
G1 X127.695 Y131.192 E-.15197
G1 X127.949 Y130.938 E-.13646
; WIPE_END
G1 E-.04 F2400
G1 X128.432 Y129.384 Z100.4 F20000
G1 Z100
G1 E.8 F2400
G1 F2400
G1 X129.942 Y127.874 E.06592
G1 X130.464 Y126.816 E.0364
G1 X129.327 Y127.953 E.04961
G1 X129.849 Y126.895 E.0364
G1 X130.986 Y125.759 E.04961
G1 X131.508 Y124.701 E.0364
G1 X130.371 Y125.838 E.04961
G1 X130.893 Y124.78 E.0364
G1 X132.03 Y123.644 E.04961
G1 X132.552 Y122.586 E.0364
G1 X131.415 Y123.723 E.04961
G1 X131.937 Y122.665 E.0364
G1 X133.074 Y121.529 E.04961
G1 X133.595 Y120.471 E.0364
G1 X132.459 Y121.608 E.04961
G1 X132.981 Y120.55 E.0364
G1 X134.117 Y119.414 E.04961
G1 X134.639 Y118.356 E.0364
G1 X133.503 Y119.493 E.04961
G1 X134.025 Y118.435 E.0364
G1 X135.161 Y117.299 E.04961
G1 X135.683 Y116.241 E.0364
G1 X134.546 Y117.378 E.04961
G1 X135.068 Y116.32 E.0364
G1 X137.304 Y114.085 E.09756
G1 X137.93 Y113.994 E.01954
G1 X137.32 Y114.604 E.02664
G1 X137.947 Y114.513 E.01954
G1 X138.557 Y113.903 E.02664
G1 X139.184 Y113.812 E.01954
G1 X138.573 Y114.422 E.02664
G1 X139.2 Y114.331 E.01954
G1 X139.81 Y113.721 E.02664
G1 X140.437 Y113.63 E.01954
G1 X139.827 Y114.24 E.02664
G1 X140.453 Y114.149 E.01954
G1 X141.064 Y113.539 E.02664
G1 X141.69 Y113.447 E.01954
G1 X141.08 Y114.058 E.02664
G1 X141.707 Y113.967 E.01954
G1 X142.317 Y113.356 E.02664
G1 X142.944 Y113.265 E.01954
G1 X142.333 Y113.876 E.02664
G1 X142.96 Y113.785 E.01954
G1 X143.57 Y113.174 E.02664
G1 X144.197 Y113.083 E.01954
G1 X143.587 Y113.694 E.02664
G1 X144.213 Y113.603 E.01954
G1 X144.824 Y112.992 E.02664
G1 X145.45 Y112.901 E.01954
G1 X144.84 Y113.511 E.02664
G1 X145.467 Y113.42 E.01954
G1 X146.077 Y112.81 E.02664
G1 X146.704 Y112.719 E.01954
G1 X146.093 Y113.329 E.02664
G1 X146.72 Y113.238 E.01954
G1 X147.33 Y112.628 E.02664
G1 X147.957 Y112.537 E.01954
G1 X147.347 Y113.147 E.02664
G1 X147.973 Y113.056 E.01954
G1 X148.584 Y112.446 E.02664
G1 X149.21 Y112.355 E.01954
G1 X148.6 Y112.965 E.02664
G1 X149.227 Y112.874 E.01954
G1 X149.837 Y112.264 E.02664
G1 X150.464 Y112.173 E.01954
G1 X149.853 Y112.783 E.02664
G1 X150.48 Y112.692 E.01954
G1 X151.09 Y112.082 E.02664
G1 X151.717 Y111.99 E.01954
G1 X151.107 Y112.601 E.02664
G1 X151.733 Y112.51 E.01954
G1 X152.344 Y111.899 E.02664
G1 X152.97 Y111.808 E.01954
G1 X152.36 Y112.419 E.02664
G1 X152.987 Y112.328 E.01954
G1 X154.282 Y111.032 E.05653
G1 X154.553 Y111.297 E.01169
G1 X153.613 Y112.237 E.04101
G1 X154.24 Y112.146 E.01954
G1 X154.824 Y111.561 E.0255
G1 X155.095 Y111.826 E.01169
G1 X154.666 Y112.255 E.01874
; WIPE_START
G1 X155.095 Y111.826 E-.2308
G1 X154.824 Y111.561 E-.14393
G1 X154.24 Y112.146 E-.314
G1 X154.054 Y112.173 E-.07128
; WIPE_END
G1 E-.04 F2400
G1 X147.836 Y107.747 Z100.4 F20000
G1 X111.281 Y81.727 Z100.4
G1 Z100
G1 E.8 F2400
G1 F2400
G1 X112.407 Y80.601 E.04915
G1 X112.056 Y80.416 E.01224
G1 X111.349 Y81.123 E.03084
G1 X111.271 Y80.665 E.01432
G1 X111.705 Y80.232 E.01894
G1 X111.354 Y80.047 E.01224
G1 X111.046 Y80.355 E.01345
; close powerlost recovery
M1003 S0
; WIPE_START
G1 F2400
G1 X111.354 Y80.047 E-.16563
G1 X111.705 Y80.232 E-.15071
G1 X111.271 Y80.665 E-.23317
G1 X111.349 Y81.123 E-.17627
G1 X111.413 Y81.059 E-.03422
; WIPE_END
G1 E-.04 F2400
M106 S0
M106 P2 S0
M981 S0 P20000 ; close spaghetti detector
; FEATURE: Custom
; MACHINE_END_GCODE_START
; filament end gcode 

;===== date: 20230428 =====================
M400 ; wait for buffer to clear
G92 E0 ; zero the extruder
G1 E-0.8 F2400 ; retract
G1 Z100.5 F900 ; lower z a little
G1 X65 Y245 F12000 ; move to safe pos 
G1 Y265 F3000

G1 X65 Y245 F12000
G1 Y265 F3000
M140 S0 ; turn off bed
M106 S0 ; turn off fan
M106 P2 S0 ; turn off remote part cooling fan
M106 P3 S0 ; turn off chamber cooling fan

G1 X100 F12000 ; wipe
; pull back filament to AMS
M620 S255
G1 X20 Y50 F12000
G1 Y-3
T255
G1 X65 F12000
G1 Y265
G1 X100 F12000 ; wipe
M621 S255
M104 S0 ; turn off hotend

M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
    M400 ; wait all motion done
    M991 S0 P-1 ;end smooth timelapse at safe pos
    M400 S3 ;wait for last picture to be taken
M623; end of "timelapse_record_flag"

M400 ; wait all motion done
M17 S
M17 Z0.4 ; lower z motor current to reduce impact if there is something in the bottom

    G1 Z200 F600
    G1 Z198

M400 P100
M17 R ; restore z current

M220 S100  ; Reset feedrate magnitude
M201.2 K1.0 ; Reset acc magnitude
M73.2   R1.0 ;Reset left time magnitude
M1002 set_gcode_claim_speed_level : 0

M17 X0.8 Y0.8 Z0.5 ; lower motor current to 45% power
M73 P100 R0
; EXECUTABLE_BLOCK_END

