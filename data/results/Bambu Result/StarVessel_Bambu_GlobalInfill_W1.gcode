; HEADER_BLOCK_START
; BambuStudio 02.02.02.56
; model printing time: 47m 52s; total estimated time: 54m 27s
; total layer number: 500
; total filament length [mm] : 3423.55
; total filament volume [cm^3] : 8234.61
; total filament weight [g] : 10.38
; filament_density: 1.26
; filament_diameter: 1.75
; max_z_height: 100.00
; filament: 1
; HEADER_BLOCK_END

; CONFIG_BLOCK_START
; accel_to_decel_enable = 0
; accel_to_decel_factor = 50%
; activate_air_filtration = 0
; additional_cooling_fan_speed = 70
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
; chamber_temperatures = 0
; change_filament_gcode = M620 S[next_extruder]A\nM204 S9000\nG1 Z{max_layer_z + 3.0} F1200\n\nG1 X70 F21000\nG1 Y245\nG1 Y265 F3000\nM400\nM106 P1 S0\nM106 P2 S0\n{if old_filament_temp > 142 && next_extruder < 255}\nM104 S[old_filament_temp]\n{endif}\n{if long_retractions_when_cut[previous_extruder]}\nM620.11 S1 I[previous_extruder] E-{retraction_distances_when_cut[previous_extruder]} F{old_filament_e_feedrate}\n{else}\nM620.11 S0\n{endif}\nM400\nG1 X90 F3000\nG1 Y255 F4000\nG1 X100 F5000\nG1 X120 F15000\nG1 X20 Y50 F21000\nG1 Y-3\n{if toolchange_count == 2}\n; get travel path for change filament\nM620.1 X[travel_point_1_x] Y[travel_point_1_y] F21000 P0\nM620.1 X[travel_point_2_x] Y[travel_point_2_y] F21000 P1\nM620.1 X[travel_point_3_x] Y[travel_point_3_y] F21000 P2\n{endif}\nM620.1 E F[old_filament_e_feedrate] T{nozzle_temperature_range_high[previous_extruder]}\nT[next_extruder]\nM620.1 E F[new_filament_e_feedrate] T{nozzle_temperature_range_high[next_extruder]}\n\n{if next_extruder < 255}\n{if long_retractions_when_cut[previous_extruder]}\nM620.11 S1 I[previous_extruder] E{retraction_distances_when_cut[previous_extruder]} F{old_filament_e_feedrate}\nM628 S1\nG92 E0\nG1 E{retraction_distances_when_cut[previous_extruder]} F[old_filament_e_feedrate]\nM400\nM629 S1\n{else}\nM620.11 S0\n{endif}\nG92 E0\n{if flush_length_1 > 1}\nM83\n; FLUSH_START\n; always use highest temperature to flush\nM400\n{if filament_type[next_extruder] == "PETG"}\nM109 S260\n{elsif filament_type[next_extruder] == "PVA"}\nM109 S210\n{else}\nM109 S[nozzle_temperature_range_high]\n{endif}\n{if flush_length_1 > 23.7}\nG1 E23.7 F{old_filament_e_feedrate} ; do not need pulsatile flushing for start part\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{old_filament_e_feedrate}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{new_filament_e_feedrate}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{new_filament_e_feedrate}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{new_filament_e_feedrate}\n{else}\nG1 E{flush_length_1} F{old_filament_e_feedrate}\n{endif}\n; FLUSH_END\nG1 E-[old_retract_length_toolchange] F1800\nG1 E[old_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_2 > 1}\n\nG91\nG1 X3 F12000; move aside to extrude\nG90\nM83\n\n; FLUSH_START\nG1 E{flush_length_2 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_2 * 0.02} F50\n; FLUSH_END\nG1 E-[new_retract_length_toolchange] F1800\nG1 E[new_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_3 > 1}\n\nG91\nG1 X3 F12000; move aside to extrude\nG90\nM83\n\n; FLUSH_START\nG1 E{flush_length_3 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_3 * 0.02} F50\n; FLUSH_END\nG1 E-[new_retract_length_toolchange] F1800\nG1 E[new_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_4 > 1}\n\nG91\nG1 X3 F12000; move aside to extrude\nG90\nM83\n\n; FLUSH_START\nG1 E{flush_length_4 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_4 * 0.02} F50\n; FLUSH_END\n{endif}\n; FLUSH_START\nM400\nM109 S[new_filament_temp]\nG1 E2 F{new_filament_e_feedrate} ;Compensate for filament spillage during waiting temperature\n; FLUSH_END\nM400\nG92 E0\nG1 E-[new_retract_length_toolchange] F1800\nM106 P1 S255\nM400 S3\n\nG1 X70 F5000\nG1 X90 F3000\nG1 Y255 F4000\nG1 X105 F5000\nG1 Y265 F5000\nG1 X70 F10000\nG1 X100 F5000\nG1 X70 F10000\nG1 X100 F5000\n\nG1 X70 F10000\nG1 X80 F15000\nG1 X60\nG1 X80\nG1 X60\nG1 X80 ; shake to put down garbage\nG1 X100 F5000\nG1 X165 F15000; wipe and shake\nG1 Y256 ; move Y to aside, prevent collision\nM400\nG1 Z{max_layer_z + 3.0} F3000\n{if layer_z <= (initial_layer_print_height + 0.001)}\nM204 S[initial_layer_acceleration]\n{else}\nM204 S[default_acceleration]\n{endif}\n{else}\nG1 X[x_after_toolchange] Y[y_after_toolchange] Z[z_after_toolchange] F12000\n{endif}\nM621 S[next_extruder]A\n
; circle_compensation_manual_offset = 0
; circle_compensation_speed = 200
; close_fan_the_first_x_layers = 1
; complete_print_exhaust_fan_speed = 70
; cool_plate_temp = 35
; cool_plate_temp_initial_layer = 35
; counter_coef_1 = 0
; counter_coef_2 = 0.008
; counter_coef_3 = -0.041
; counter_limit_max = 0.033
; counter_limit_min = -0.035
; curr_bed_type = Textured PEI Plate
; default_acceleration = 0
; default_filament_colour = ""
; default_filament_profile = "Bambu PLA Basic @BBL X1C"
; default_jerk = 0
; default_nozzle_volume_type = Standard
; default_print_profile = 0.20mm Standard @BBL X1C
; deretraction_speed = 30
; detect_floating_vertical_shell = 1
; detect_narrow_internal_solid_infill = 1
; detect_overhang_wall = 1
; detect_thin_wall = 0
; diameter_limit = 50
; different_settings_to_system = bridge_speed;brim_type;default_acceleration;enable_arc_fitting;enable_overhang_speed;gap_infill_speed;infill_wall_overlap;initial_layer_acceleration;initial_layer_infill_speed;initial_layer_speed;initial_layer_travel_acceleration;inner_wall_speed;internal_solid_infill_speed;outer_wall_acceleration;outer_wall_speed;skeleton_infill_density;skin_infill_density;small_perimeter_speed;small_perimeter_threshold;smooth_speed_discontinuity_area;sparse_infill_acceleration;sparse_infill_density;sparse_infill_speed;support_interface_speed;support_speed;top_color_penetration_layers;top_shell_layers;top_surface_acceleration;top_surface_speed;travel_acceleration;travel_speed;vertical_shell_speed;wall_loops;;
; draft_shield = disabled
; during_print_exhaust_fan_speed = 70
; elefant_foot_compensation = 0.15
; enable_arc_fitting = 0
; enable_circle_compensation = 0
; enable_height_slowdown = 0
; enable_long_retraction_when_cut = 2
; enable_overhang_bridge_fan = 1
; enable_overhang_speed = 0
; enable_pre_heating = 0
; enable_pressure_advance = 0
; enable_prime_tower = 0
; enable_support = 0
; enable_wrapping_detection = 0
; enforce_support_layers = 0
; eng_plate_temp = 0
; eng_plate_temp_initial_layer = 0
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
; fan_cooling_layer_time = 100
; fan_max_speed = 100
; fan_min_speed = 100
; filament_adaptive_volumetric_speed = 0
; filament_adhesiveness_category = 100
; filament_change_length = 5
; filament_colour = #FF6A13
; filament_colour_type = 0
; filament_cost = 24.99
; filament_density = 1.26
; filament_diameter = 1.75
; filament_end_gcode = "; filament end gcode \n\n"
; filament_extruder_variant = "Direct Drive Standard"
; filament_flow_ratio = 0.98
; filament_flush_temp = 0
; filament_flush_volumetric_speed = 0
; filament_ids = GFA00
; filament_is_support = 0
; filament_long_retractions_when_cut = 1
; filament_map = 1
; filament_map_mode = Auto For Flush
; filament_max_volumetric_speed = 21
; filament_minimal_purge_on_wipe_tower = 15
; filament_multi_colour = #FF6A13
; filament_notes = 
; filament_pre_cooling_temperature = 0
; filament_prime_volume = 30
; filament_printable = 3
; filament_ramming_travel_time = 0
; filament_ramming_volumetric_speed = -1
; filament_retraction_distances_when_cut = 18
; filament_scarf_gap = 0%
; filament_scarf_height = 10%
; filament_scarf_length = 10
; filament_scarf_seam_type = none
; filament_self_index = 1
; filament_settings_id = "Bambu PLA Basic @BBL X1C"
; filament_shrink = 100%
; filament_soluble = 0
; filament_start_gcode = "; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}"
; filament_type = PLA
; filament_velocity_adaptation_factor = 1
; filament_vendor = "Bambu Lab"
; filename_format = {input_filename_base}_{filament_type[0]}_{print_time}.gcode
; filter_out_gap_fill = 0
; first_layer_print_sequence = 0
; flush_into_infill = 0
; flush_into_objects = 0
; flush_into_support = 1
; flush_multiplier = 1
; flush_volumes_matrix = 0
; flush_volumes_vector = 140,140
; full_fan_speed_layer = 0
; fuzzy_skin = none
; fuzzy_skin_point_distance = 0.8
; fuzzy_skin_thickness = 0.3
; gap_infill_speed = 40
; gcode_add_line_number = 0
; gcode_flavor = marlin
; grab_length = 0
; has_scarf_joint_seam = 0
; head_wrap_detect_zone = 
; hole_coef_1 = 0
; hole_coef_2 = -0.008
; hole_coef_3 = 0.23415
; hole_limit_max = 0.22
; hole_limit_min = 0.088
; host_type = octoprint
; hot_plate_temp = 55
; hot_plate_temp_initial_layer = 55
; hotend_cooling_rate = 2
; hotend_heating_rate = 2
; impact_strength_z = 13.8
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
; long_retractions_when_ec = 0
; machine_end_gcode = ;===== date: 20230428 =====================\nM400 ; wait for buffer to clear\nG92 E0 ; zero the extruder\nG1 E-0.8 F1800 ; retract\nG1 Z{max_layer_z + 0.5} F900 ; lower z a little\nG1 X65 Y245 F12000 ; move to safe pos \nG1 Y265 F3000\n\nG1 X65 Y245 F12000\nG1 Y265 F3000\nM140 S0 ; turn off bed\nM106 S0 ; turn off fan\nM106 P2 S0 ; turn off remote part cooling fan\nM106 P3 S0 ; turn off chamber cooling fan\n\nG1 X100 F12000 ; wipe\n; pull back filament to AMS\nM620 S255\nG1 X20 Y50 F12000\nG1 Y-3\nT255\nG1 X65 F12000\nG1 Y265\nG1 X100 F12000 ; wipe\nM621 S255\nM104 S0 ; turn off hotend\n\nM622.1 S1 ; for prev firmware, default turned on\nM1002 judge_flag timelapse_record_flag\nM622 J1\n    M400 ; wait all motion done\n    M991 S0 P-1 ;end smooth timelapse at safe pos\n    M400 S3 ;wait for last picture to be taken\nM623; end of "timelapse_record_flag"\n\nM400 ; wait all motion done\nM17 S\nM17 Z0.4 ; lower z motor current to reduce impact if there is something in the bottom\n{if (max_layer_z + 100.0) < 250}\n    G1 Z{max_layer_z + 100.0} F600\n    G1 Z{max_layer_z +98.0}\n{else}\n    G1 Z250 F600\n    G1 Z248\n{endif}\nM400 P100\nM17 R ; restore z current\n\nM220 S100  ; Reset feedrate magnitude\nM201.2 K1.0 ; Reset acc magnitude\nM73.2   R1.0 ;Reset left time magnitude\nM1002 set_gcode_claim_speed_level : 0\n\nM17 X0.8 Y0.8 Z0.5 ; lower motor current to 45% power\n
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
; machine_start_gcode = ;===== machine: P1S ========================\n;===== date: 20231107 =====================\n;===== turn on the HB fan & MC board fan =================\nM104 S75 ;set extruder temp to turn on the HB fan and prevent filament oozing from nozzle\nM710 A1 S255 ;turn on MC fan by default(P1S)\n;===== reset machine status =================\nM290 X40 Y40 Z2.6666666\nG91\nM17 Z0.4 ; lower the z-motor current\nG380 S2 Z30 F300 ; G380 is same as G38; lower the hotbed , to prevent the nozzle is below the hotbed\nG380 S2 Z-25 F300 ;\nG1 Z5 F300;\nG90\nM17 X1.2 Y1.2 Z0.75 ; reset motor current to default\nM960 S5 P1 ; turn on logo lamp\nG90\nM220 S100 ;Reset Feedrate\nM221 S100 ;Reset Flowrate\nM73.2   R1.0 ;Reset left time magnitude\nM1002 set_gcode_claim_speed_level : 5\nM221 X0 Y0 Z0 ; turn off soft endstop to prevent protential logic problem\nG29.1 Z{+0.0} ; clear z-trim value first\nM204 S10000 ; init ACC set to 10m/s^2\n\n;===== heatbed preheat ====================\nM1002 gcode_claim_action : 2\nM140 S[bed_temperature_initial_layer_single] ;set bed temp\nM190 S[bed_temperature_initial_layer_single] ;wait for bed temp\n\n\n\n;=============turn on fans to prevent PLA jamming=================\n{if filament_type[initial_extruder]=="PLA"}\n    {if (bed_temperature[initial_extruder] >45)||(bed_temperature_initial_layer[initial_extruder] >45)}\n    M106 P3 S180\n    {endif};Prevent PLA from jamming\n{endif}\nM106 P2 S100 ; turn on big fan ,to cool down toolhead\n\n;===== prepare print temperature and material ==========\nM104 S[nozzle_temperature_initial_layer] ;set extruder temp\nG91\nG0 Z10 F1200\nG90\nG28 X\nM975 S1 ; turn on\nG1 X60 F12000\nG1 Y245\nG1 Y265 F3000\nM620 M\nM620 S[initial_extruder]A   ; switch material if AMS exist\n    M109 S[nozzle_temperature_initial_layer]\n    G1 X120 F12000\n\n    G1 X20 Y50 F12000\n    G1 Y-3\n    T[initial_extruder]\n    G1 X54 F12000\n    G1 Y265\n    M400\nM621 S[initial_extruder]A\nM620.1 E F{filament_max_volumetric_speed[initial_extruder]/2.4053*60} T{nozzle_temperature_range_high[initial_extruder]}\n\n\nM412 S1 ; ===turn on filament runout detection===\n\nM109 S250 ;set nozzle to common flush temp\nM106 P1 S0\nG92 E0\nG1 E50 F200\nM400\nM104 S[nozzle_temperature_initial_layer]\nG92 E0\nG1 E50 F200\nM400\nM106 P1 S255\nG92 E0\nG1 E5 F300\nM109 S{nozzle_temperature_initial_layer[initial_extruder]-20} ; drop nozzle temp, make filament shink a bit\nG92 E0\nG1 E-0.5 F300\n\nG1 X70 F9000\nG1 X76 F15000\nG1 X65 F15000\nG1 X76 F15000\nG1 X65 F15000; shake to put down garbage\nG1 X80 F6000\nG1 X95 F15000\nG1 X80 F15000\nG1 X165 F15000; wipe and shake\nM400\nM106 P1 S0\n;===== prepare print temperature and material end =====\n\n\n;===== wipe nozzle ===============================\nM1002 gcode_claim_action : 14\nM975 S1\nM106 S255\nG1 X65 Y230 F18000\nG1 Y264 F6000\nM109 S{nozzle_temperature_initial_layer[initial_extruder]-20}\nG1 X100 F18000 ; first wipe mouth\n\nG0 X135 Y253 F20000  ; move to exposed steel surface edge\nG28 Z P0 T300; home z with low precision,permit 300deg temperature\nG29.2 S0 ; turn off ABL\nG0 Z5 F20000\n\nG1 X60 Y265\nG92 E0\nG1 E-0.5 F300 ; retrack more\nG1 X100 F5000; second wipe mouth\nG1 X70 F15000\nG1 X100 F5000\nG1 X70 F15000\nG1 X100 F5000\nG1 X70 F15000\nG1 X100 F5000\nG1 X70 F15000\nG1 X90 F5000\nG0 X128 Y261 Z-1.5 F20000  ; move to exposed steel surface and stop the nozzle\nM104 S140 ; set temp down to heatbed acceptable\nM106 S255 ; turn on fan (G28 has turn off fan)\n\nM221 S; push soft endstop status\nM221 Z0 ;turn off Z axis endstop\nG0 Z0.5 F20000\nG0 X125 Y259.5 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y262.5\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y260.0\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y262.0\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y260.5\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y261.5\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y261.0\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 X128\nG2 I0.5 J0 F300\nG2 I0.5 J0 F300\nG2 I0.5 J0 F300\nG2 I0.5 J0 F300\n\nM109 S140 ; wait nozzle temp down to heatbed acceptable\nG2 I0.5 J0 F3000\nG2 I0.5 J0 F3000\nG2 I0.5 J0 F3000\nG2 I0.5 J0 F3000\n\nM221 R; pop softend status\nG1 Z10 F1200\nM400\nG1 Z10\nG1 F30000\nG1 X230 Y15\nG29.2 S1 ; turn on ABL\n;G28 ; home again after hard wipe mouth\nM106 S0 ; turn off fan , too noisy\n;===== wipe nozzle end ================================\n\n\n;===== bed leveling ==================================\nM1002 judge_flag g29_before_print_flag\nM622 J1\n\n    M1002 gcode_claim_action : 1\n    G29 A X{first_layer_print_min[0]} Y{first_layer_print_min[1]} I{first_layer_print_size[0]} J{first_layer_print_size[1]}\n    M400\n    M500 ; save cali data\n\nM623\n;===== bed leveling end ================================\n\n;===== home after wipe mouth============================\nM1002 judge_flag g29_before_print_flag\nM622 J0\n\n    M1002 gcode_claim_action : 13\n    G28\n\nM623\n;===== home after wipe mouth end =======================\n\nM975 S1 ; turn on vibration supression\n\n\n;=============turn on fans to prevent PLA jamming=================\n{if filament_type[initial_extruder]=="PLA"}\n    {if (bed_temperature[initial_extruder] >45)||(bed_temperature_initial_layer[initial_extruder] >45)}\n    M106 P3 S180\n    {endif};Prevent PLA from jamming\n{endif}\nM106 P2 S100 ; turn on big fan ,to cool down toolhead\n\n\nM104 S{nozzle_temperature_initial_layer[initial_extruder]} ; set extrude temp earlier, to reduce wait time\n\n;===== mech mode fast check============================\nG1 X128 Y128 Z10 F20000\nM400 P200\nM970.3 Q1 A7 B30 C80  H15 K0\nM974 Q1 S2 P0\n\nG1 X128 Y128 Z10 F20000\nM400 P200\nM970.3 Q0 A7 B30 C90 Q0 H15 K0\nM974 Q0 S2 P0\n\nM975 S1\nG1 F30000\nG1 X230 Y15\nG28 X ; re-home XY\n;===== fmech mode fast check============================\n\n\n;===== nozzle load line ===============================\nM975 S1\nG90\nM83\nT1000\nG1 X18.0 Y1.0 Z0.8 F18000;Move to start position\nM109 S{nozzle_temperature_initial_layer[initial_extruder]}\nG1 Z0.2\nG0 E2 F300\nG0 X240 E15 F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\nG0 Y11 E0.700 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\nG0 X239.5\nG0 E0.2\nG0 Y1.5 E0.700\nG0 X18 E15 F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\nM400\n\n;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==\n;curr_bed_type={curr_bed_type}\n{if curr_bed_type=="Textured PEI Plate"}\nG29.1 Z{-0.04} ; for Textured PEI Plate\n{endif}\n;========turn off light and wait extrude temperature =============\nM1002 gcode_claim_action : 0\nM106 S0 ; turn off fan\nM106 P2 S0 ; turn off big fan\nM106 P3 S0 ; turn off chamber fan\n\nM975 S1 ; turn on mech mode supression\n
; machine_switch_extruder_time = 0
; machine_unload_filament_time = 28
; master_extruder_id = 1
; max_bridge_length = 0
; max_layer_height = 0.28
; max_travel_detour_distance = 0
; min_bead_width = 85%
; min_feature_size = 25%
; min_layer_height = 0.08
; minimum_sparse_infill_area = 15
; mmu_segmented_region_interlocking_depth = 0
; mmu_segmented_region_max_width = 0
; nozzle_diameter = 0.4
; nozzle_flush_dataset = 0
; nozzle_height = 4.2
; nozzle_temperature = 220
; nozzle_temperature_initial_layer = 220
; nozzle_temperature_range_high = 240
; nozzle_temperature_range_low = 190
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
; overhang_fan_speed = 100
; overhang_fan_threshold = 50%
; overhang_threshold_participating_cooling = 95%
; overhang_totally_speed = 10
; override_filament_scarf_seam_setting = 0
; physical_extruder_map = 0
; post_process = 
; pre_start_fan_time = 0
; precise_outer_wall = 0
; precise_z_height = 0
; pressure_advance = 0.02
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
; print_settings_id = 0.20mm Standard @BBL X1C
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
; reduce_fan_stop_start_freq = 1
; reduce_infill_retraction = 1
; required_nozzle_HRC = 3
; resolution = 0.012
; retract_before_wipe = 0%
; retract_length_toolchange = 2
; retract_lift_above = 0
; retract_lift_below = 249
; retract_restart_extra = 0
; retract_restart_extra_toolchange = 0
; retract_when_changing_layer = 1
; retraction_distances_when_cut = 18
; retraction_distances_when_ec = 0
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
; slow_down_for_layer_cooling = 1
; slow_down_layer_time = 4
; slow_down_min_speed = 20
; slowdown_end_acc = 100000
; slowdown_end_height = 400
; slowdown_end_speed = 1000
; slowdown_start_acc = 100000
; slowdown_start_height = 0
; slowdown_start_speed = 1000
; small_perimeter_speed = 40
; small_perimeter_threshold = 40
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
; supertack_plate_temp = 45
; supertack_plate_temp_initial_layer = 45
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
; temperature_vitrification = 45
; template_custom_gcode = 
; textured_plate_temp = 55
; textured_plate_temp_initial_layer = 55
; thick_bridges = 0
; thumbnail_size = 50x50
; time_lapse_gcode = ;========Date 20250206========\n; SKIPPABLE_START\n; SKIPTYPE: timelapse\nM622.1 S1 ; for prev firmware, default turned on\nM1002 judge_flag timelapse_record_flag\nM622 J1\n{if timelapse_type == 0} ; timelapse without wipe tower\nM971 S11 C10 O0\nM1004 S5 P1  ; external shutter\n{elsif timelapse_type == 1} ; timelapse with wipe tower\nG92 E0\nG1 X65 Y245 F20000 ; move to safe pos\nG17\nG2 Z{layer_z} I0.86 J0.86 P1 F20000\nG1 Y265 F3000\nM400\nM1004 S5 P1  ; external shutter\nM400 P300\nM971 S11 C11 O0\nG92 E0\nG1 X100 F5000\nG1 Y255 F20000\n{endif}\nM623\n; SKIPPABLE_END
; timelapse_type = 0
; top_area_threshold = 200%
; top_color_penetration_layers = 1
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
; travel_speed = 333.333
; travel_speed_z = 0
; tree_support_branch_angle = 45
; tree_support_branch_diameter = 2
; tree_support_branch_diameter_angle = 5
; tree_support_branch_distance = 5
; tree_support_wall_count = -1
; upward_compatible_machine = "Bambu Lab P1P 0.4 nozzle";"Bambu Lab X1 0.4 nozzle";"Bambu Lab X1 Carbon 0.4 nozzle";"Bambu Lab X1E 0.4 nozzle";"Bambu Lab A1 0.4 nozzle";"Bambu Lab H2D 0.4 nozzle";"Bambu Lab H2D Pro 0.4 nozzle";"Bambu Lab H2S 0.4 nozzle"
; use_firmware_retraction = 0
; use_relative_e_distances = 1
; vertical_shell_speed = 40
; volumetric_speed_coefficients = "0 0 0 0 0 0"
; wall_distribution_count = 1
; wall_filament = 1
; wall_generator = classic
; wall_loops = 1
; wall_sequence = inner wall/outer wall
; wall_transition_angle = 10
; wall_transition_filter_deviation = 25%
; wall_transition_length = 100%
; wipe = 1
; wipe_distance = 2
; wipe_speed = 80%
; wipe_tower_no_sparse_layers = 0
; wipe_tower_rotation_angle = 0
; wipe_tower_x = 165,165,165,165,165,165,165,165
; wipe_tower_y = 220.343,220.343,220.343,220.343,220.343,220.343,220.343,220.343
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
M73 P0 R54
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
M73 P1 R53
G1 E50 F2400
M400
M104 S220
G92 E0
M73 P9 R49
G1 E50 F2400
M400
M106 P1 S255
G92 E0
G1 E5 F2400
M109 S200 ; drop nozzle temp, make filament shink a bit
G92 E0
G1 E-0.5 F2400

G1 X70 F9000
M73 P10 R49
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
G1 X65 Y230 F18000
G1 Y264 F6000
M109 S200
G1 X100 F18000 ; first wipe mouth

G0 X135 Y253 F20000  ; move to exposed steel surface edge
G28 Z P0 T300; home z with low precision,permit 300deg temperature
G29.2 S0 ; turn off ABL
G0 Z5 F20000

M73 P10 R48
G1 X60 Y265
G92 E0
G1 E-0.5 F2400 ; retrack more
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
G1 F30000
G1 X230 Y15
G29.2 S1 ; turn on ABL
;G28 ; home again after hard wipe mouth
M106 S0 ; turn off fan , too noisy
;===== wipe nozzle end ================================


;===== bed leveling ==================================
M1002 judge_flag g29_before_print_flag
M622 J1

    M1002 gcode_claim_action : 1
    G29 A X94.8087 Y96.207 I66.3915 J63.5979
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
G1 F30000
G1 X230 Y15
G28 X ; re-home XY
;===== fmech mode fast check============================


;===== nozzle load line ===============================
M975 S1
G90
M83
T1000
G1 X18.0 Y1.0 Z0.8 F18000;Move to start position
M109 S220
G1 Z0.2
G0 E2 F2400
G0 X240 E15 F2400
G0 Y11 E0.700 F2400
G0 X239.5
G0 E0.2
G0 Y1.5 E0.700
G0 X18 E15 F2400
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
; OBJECT_ID: 492
G1 X96.824 Y135.959
G1 Z.2
G1 E.8 F2400
; FEATURE: Brim
; LINE_WIDTH: 0.5
G1 F2400
G1 X96.269 Y135.478 E.02737
G1 X95.857 Y134.987 E.02386
G1 X95.52 Y134.441 E.0239
G1 X95.269 Y133.85 E.0239
G1 X95.107 Y133.229 E.0239
G1 X95.038 Y132.591 E.0239
G1 X95.064 Y131.946 E.02406
G1 X95.114 Y131.624 E.01214
G1 X95.305 Y130.889 E.02829
G1 X95.562 Y130.302 E.02386
G1 X95.903 Y129.759 E.02387
G1 X96.374 Y129.218 E.02673
G1 X108.875 Y117.033 E.65021
G1 X108.941 Y116.831 E.00792
G1 X105.99 Y99.624 E.65024
G1 X105.927 Y98.977 E.02422
M73 P11 R48
G1 X105.961 Y98.339 E.02377
G1 X106.17 Y97.448 E.03412
G1 X106.456 Y96.771 E.02737
G1 X106.795 Y96.227 E.02386
G1 X107.211 Y95.739 E.0239
G1 X107.695 Y95.317 E.0239
G1 X108.235 Y94.971 E.0239
G1 X108.821 Y94.708 E.0239
G1 X109.443 Y94.534 E.02405
G1 X109.764 Y94.481 E.01214
G1 X110.523 Y94.436 E.02829
G1 X111.16 Y94.499 E.02386
G1 X111.781 Y94.656 E.02387
G1 X112.442 Y94.937 E.02673
G1 X127.894 Y103.061 E.65021
G1 X128.106 Y103.061 E.00792
G1 X143.559 Y94.937 E.65024
G1 X144.155 Y94.678 E.02422
G1 X144.771 Y94.512 E.02373
G1 X145.779 Y94.438 E.03765
G1 X146.415 Y94.499 E.02381
G1 X147.038 Y94.653 E.0239
G1 X147.631 Y94.898 E.0239
G1 X148.182 Y95.227 E.0239
G1 X148.678 Y95.634 E.0239
G1 X149.109 Y96.11 E.0239
G1 X149.466 Y96.647 E.02401
G1 X149.664 Y97.039 E.01636
M73 P12 R47
G1 X149.893 Y97.644 E.0241
G1 X150.03 Y98.271 E.0239
G1 X150.074 Y98.91 E.02387
G1 X150.01 Y99.625 E.02672
G1 X147.059 Y116.831 E.65021
G1 X147.125 Y117.033 E.00792
G1 X159.626 Y129.219 E.65024
G1 X160.057 Y129.706 E.02422
G1 X160.405 Y130.241 E.02377
G1 X160.759 Y131.085 E.0341
G1 X160.926 Y131.801 E.02737
G1 X160.971 Y132.44 E.02386
G1 X160.922 Y133.08 E.0239
G1 X160.778 Y133.706 E.0239
G1 X160.545 Y134.303 E.0239
G1 X160.225 Y134.86 E.0239
G1 X159.825 Y135.366 E.02405
G1 X159.595 Y135.598 E.01214
G1 X159.008 Y136.08 E.02829
G1 X158.456 Y136.404 E.02386
G1 X157.861 Y136.642 E.02387
G1 X157.161 Y136.803 E.02674
G1 X139.886 Y139.313 E.65021
G1 X139.713 Y139.438 E.00792
G1 X131.987 Y155.094 E.65024
G1 X131.657 Y155.654 E.02422
G1 X131.256 Y156.15 E.02377
G1 X130.562 Y156.748 E.03412
G1 X129.933 Y157.127 E.02737
G1 X129.339 Y157.368 E.02386
G1 X128.715 Y157.519 E.0239
G1 X128.076 Y157.576 E.0239
G1 X127.435 Y157.538 E.0239
G1 X126.807 Y157.406 E.02391
G1 X126.202 Y157.182 E.02405
G1 X125.911 Y157.035 E.01213
G1 X125.271 Y156.626 E.02829
G1 X124.792 Y156.2 E.02386
G1 X124.382 Y155.709 E.02387
G1 X124.012 Y155.093 E.02674
G1 X116.287 Y139.438 E.65021
G1 X116.114 Y139.313 E.00792
G1 X98.838 Y136.803 E.65024
G1 X98.203 Y136.662 E.02422
G1 X97.607 Y136.434 E.02377
G1 X96.875 Y135.99 E.03187
G1 X97.112 Y135.599 F20000
G1 F2400
G1 X97.104 Y135.594 E.00036
G1 X96.604 Y135.163 E.0246
G1 X96.235 Y134.727 E.02128
G1 X95.933 Y134.239 E.02137
G1 X95.7 Y133.692 E.02213
G1 X95.556 Y133.137 E.02137
G1 X95.497 Y132.586 E.02063
G1 X95.519 Y131.998 E.02192
G1 X95.561 Y131.723 E.01035
G1 X95.742 Y131.029 E.02673
G1 X95.972 Y130.508 E.02121
G1 X96.278 Y130.025 E.02129
G1 X96.711 Y129.529 E.02452
G1 X109.182 Y117.372 E.64869
G1 X109.315 Y117.158 E.00936
G1 X109.37 Y116.988 E.00668
G1 X109.389 Y116.737 E.00936
G1 X106.444 Y99.568 E.64881
G1 X106.387 Y98.977 E.02213
G1 X106.414 Y98.416 E.0209
G1 X106.604 Y97.601 E.03116
G1 X106.869 Y96.973 E.0254
G1 X107.172 Y96.49 E.02123
G1 X107.531 Y96.069 E.02062
G1 X107.962 Y95.69 E.02137
G1 X108.463 Y95.37 E.02213
G1 X108.987 Y95.136 E.02138
G1 X109.534 Y94.983 E.02117
G1 X109.808 Y94.937 E.01034
G1 X110.524 Y94.896 E.02673
G1 X111.071 Y94.95 E.02046
G1 X111.625 Y95.088 E.02126
G1 X112.251 Y95.353 E.02531
G1 X127.666 Y103.458 E.64868
G1 X127.91 Y103.518 E.00937
G1 X128.09 Y103.518 E.00668
G1 X128.334 Y103.458 E.00937
G1 X143.752 Y95.352 E.6488
G1 X144.297 Y95.114 E.02214
G1 X144.86 Y94.964 E.02171
G1 X145.762 Y94.898 E.03368
G1 X146.328 Y94.95 E.02116
G1 X146.885 Y95.086 E.02137
G1 X147.416 Y95.304 E.02137
G1 X147.926 Y95.609 E.02213
G1 X148.369 Y95.974 E.02138
G1 X148.74 Y96.384 E.02062
G1 X149.074 Y96.884 E.0224
G1 X149.247 Y97.23 E.0144
G1 X149.456 Y97.784 E.02207
G1 X149.577 Y98.345 E.02138
G1 X149.614 Y98.916 E.0213
G1 X149.556 Y99.571 E.0245
G1 X146.611 Y116.737 E.64869
G1 X146.63 Y116.988 E.00936
G1 X146.685 Y117.158 E.00668
G1 X146.818 Y117.372 E.00936
G1 X159.292 Y129.531 E.6488
G1 X159.686 Y129.976 E.02214
G1 X159.993 Y130.445 E.0209
G1 X160.326 Y131.238 E.03201
G1 X160.47 Y131.859 E.02375
G1 X160.512 Y132.449 E.02203
G1 X160.466 Y133.021 E.02137
G1 X160.343 Y133.561 E.02062
G1 X160.126 Y134.114 E.02212
G1 X159.839 Y134.611 E.02138
G1 X159.487 Y135.057 E.02116
G1 X159.282 Y135.264 E.01087
G1 X158.737 Y135.71 E.02621
G1 X158.245 Y135.996 E.02121
G1 X157.734 Y136.201 E.02051
G1 X157.072 Y136.354 E.02531
G1 X139.836 Y138.859 E.64869
G1 X139.603 Y138.953 E.00937
G1 X139.458 Y139.059 E.00668
G1 X139.296 Y139.251 E.00937
G1 X131.582 Y154.881 E.64918
G1 X131.286 Y155.384 E.02176
G1 X130.934 Y155.821 E.0209
G1 X130.302 Y156.369 E.03116
G1 X129.737 Y156.712 E.02461
G1 X129.189 Y156.934 E.02203
G1 X128.63 Y157.067 E.02138
G1 X128.059 Y157.117 E.02137
G1 X127.486 Y157.082 E.02137
G1 X126.925 Y156.962 E.02138
G1 X126.392 Y156.765 E.02117
G1 X126.144 Y156.641 E.01033
G1 X125.557 Y156.267 E.02593
G1 X125.129 Y155.888 E.02127
G1 X124.762 Y155.451 E.02125
G1 X124.412 Y154.869 E.02532
G1 X116.704 Y139.251 E.64869
G1 X116.542 Y139.059 E.00937
G1 X116.397 Y138.953 E.00668
G1 X116.164 Y138.859 E.00937
G1 X98.925 Y136.354 E.64881
G1 X98.345 Y136.226 E.02213
G1 X97.799 Y136.015 E.02181
G1 X97.164 Y135.63 E.02766
G1 X97.401 Y135.239 F20000
G1 F2400
G1 X97.383 Y135.229 E.00074
G1 X96.938 Y134.847 E.02186
G1 X96.612 Y134.465 E.01869
G1 X96.345 Y134.036 E.01882
G1 X96.131 Y133.535 E.02032
G1 X96.01 Y133.064 E.01809
G1 X95.956 Y132.58 E.01815
G1 X95.975 Y132.049 E.01981
G1 X96.008 Y131.823 E.0085
G1 X96.18 Y131.17 E.02514
G1 X96.382 Y130.715 E.01855
G1 X96.652 Y130.291 E.01873
G1 X97.047 Y129.839 E.02234
G1 X109.495 Y117.705 E.64748
G1 X109.573 Y117.609 E.00461
G1 X109.752 Y117.29 E.01361
G1 X109.826 Y117.011 E.01076
G1 X109.837 Y116.646 E.01358
G1 X106.898 Y99.513 E.64748
G1 X106.845 Y98.956 E.02082
G1 X106.872 Y98.468 E.01821
G1 X107.044 Y97.732 E.02815
G1 X107.282 Y97.176 E.02253
G1 X107.548 Y96.754 E.01859
G1 X107.865 Y96.384 E.01814
G1 X108.246 Y96.051 E.01886
G1 X108.671 Y95.779 E.01879
G1 X109.133 Y95.572 E.01886
G1 X109.626 Y95.432 E.01909
G1 X109.852 Y95.394 E.00851
G1 X110.526 Y95.355 E.02515
G1 X111.002 Y95.404 E.01784
G1 X111.469 Y95.52 E.01791
G1 X112.06 Y95.769 E.02388
G1 X127.441 Y103.856 E.64726
G1 X127.796 Y103.96 E.01375
G1 X127.915 Y103.974 E.00448
G1 X128.209 Y103.959 E.01096
G1 X128.559 Y103.856 E.01358
G1 X143.946 Y95.766 E.64748
G1 X144.439 Y95.551 E.02003
G1 X144.95 Y95.416 E.01969
G1 X145.747 Y95.357 E.02977
G1 X146.242 Y95.401 E.01852
G1 X146.733 Y95.52 E.01884
G1 X147.202 Y95.71 E.01882
G1 X147.67 Y95.99 E.02032
G1 X148.045 Y96.299 E.01809
G1 X148.372 Y96.659 E.01812
G1 X148.682 Y97.122 E.02077
G1 X148.831 Y97.42 E.0124
G1 X149.019 Y97.924 E.02003
G1 X149.124 Y98.419 E.01885
G1 X149.155 Y98.921 E.01873
G1 X149.101 Y99.518 E.02232
G1 X146.163 Y116.646 E.64729
G1 X146.174 Y117.011 E.01358
G1 X146.248 Y117.29 E.01076
G1 X146.427 Y117.609 E.01361
G1 X146.505 Y117.705 E.00461
G1 X158.957 Y129.843 E.64768
G1 X159.315 Y130.246 E.02009
G1 X159.581 Y130.65 E.01801
G1 X159.892 Y131.39 E.0299
G1 X160.014 Y131.917 E.02013
G1 X160.053 Y132.457 E.02018
G1 X160.014 Y132.941 E.01809
G1 X159.907 Y133.416 E.01811
G1 X159.708 Y133.924 E.02033
G1 X159.454 Y134.361 E.01884
G1 X159.149 Y134.747 E.01831
G1 X158.968 Y134.93 E.00958
G1 X158.466 Y135.338 E.0241
G1 X158.052 Y135.579 E.01784
G1 X157.606 Y135.76 E.01793
G1 X156.981 Y135.906 E.02389
G1 X139.784 Y138.404 E.64726
G1 X139.441 Y138.527 E.01358
G1 X139.194 Y138.687 E.01096
G1 X139.106 Y138.769 E.00447
G1 X138.88 Y139.061 E.01375
G1 X131.177 Y154.668 E.64823
G1 X130.914 Y155.115 E.01933
G1 X130.611 Y155.493 E.01804
G1 X130.04 Y155.991 E.02821
G1 X129.54 Y156.296 E.02182
G1 X129.039 Y156.5 E.02017
G1 X128.547 Y156.616 E.01882
G1 X128.043 Y156.658 E.01885
G1 X127.538 Y156.625 E.01885
G1 X127.043 Y156.519 E.01887
G1 X126.581 Y156.348 E.01835
G1 X126.376 Y156.246 E.00853
G1 X125.842 Y155.906 E.02357
G1 X125.451 Y155.561 E.01944
G1 X125.13 Y155.176 E.01867
G1 X124.81 Y154.644 E.02308
G1 X117.12 Y139.061 E.64726
G1 X116.897 Y138.772 E.01358
G1 X116.669 Y138.587 E.01096
G1 X116.564 Y138.528 E.00448
G1 X116.216 Y138.404 E.01375
G1 X99.012 Y135.905 E.64749
G1 X98.487 Y135.789 E.02003
G1 X97.99 Y135.597 E.01985
G1 X97.452 Y135.271 E.02345
G1 X97.689 Y134.88 F20000
G1 F2400
G1 X97.662 Y134.863 E.00117
G1 X97.27 Y134.531 E.01914
G1 X96.989 Y134.203 E.0161
G1 X96.757 Y133.834 E.01622
G1 X96.562 Y133.377 E.0185
G1 X96.459 Y132.972 E.01557
G1 X96.415 Y132.573 E.01495
G1 X96.43 Y132.098 E.01771
G1 X96.455 Y131.922 E.00661
G1 X96.617 Y131.312 E.0235
G1 X96.791 Y130.923 E.01587
G1 X97.026 Y130.558 E.01618
G1 X97.383 Y130.15 E.02019
G1 X109.808 Y118.039 E.64625
G1 X109.976 Y117.823 E.01019
G1 X110.195 Y117.402 E.01768
G1 X110.283 Y117.012 E.01489
G1 X110.285 Y116.557 E.01694
G1 X107.352 Y99.457 E.6462
G1 X107.304 Y98.937 E.01949
G1 X107.329 Y98.521 E.0155
G1 X107.485 Y97.864 E.02515
G1 X107.694 Y97.379 E.01967
G1 X107.923 Y97.018 E.01594
G1 X108.198 Y96.7 E.01566
G1 X108.53 Y96.412 E.01636
G1 X108.881 Y96.188 E.01552
G1 X109.281 Y96.006 E.01636
G1 X109.72 Y95.88 E.01701
G1 X109.895 Y95.85 E.00663
G1 X110.526 Y95.815 E.02354
G1 X110.933 Y95.858 E.01523
G1 X111.314 Y95.953 E.01462
G1 X111.87 Y96.186 E.02244
G1 X127.218 Y104.255 E.64587
G1 X127.657 Y104.395 E.01718
G1 X127.949 Y104.43 E.01093
G1 X128.349 Y104.393 E.01496
G1 X128.782 Y104.255 E.01693
G1 X144.139 Y96.181 E.64623
G1 X144.58 Y95.988 E.01791
G1 X145.038 Y95.868 E.01766
G1 X145.732 Y95.816 E.02592
G1 X146.157 Y95.852 E.01589
G1 X146.583 Y95.954 E.0163
G1 X146.987 Y96.116 E.01623
G1 X147.414 Y96.371 E.0185
G1 X147.735 Y96.638 E.01557
G1 X148.004 Y96.934 E.01489
G1 X148.29 Y97.36 E.01911
G1 X148.413 Y97.609 E.01037
G1 X148.581 Y98.062 E.01799
G1 X148.671 Y98.491 E.01631
G1 X148.696 Y98.925 E.01618
G1 X148.647 Y99.464 E.02017
G1 X145.715 Y116.557 E.64596
G1 X145.717 Y117.012 E.01694
G1 X145.805 Y117.402 E.01489
G1 X146.024 Y117.823 E.01768
G1 X146.192 Y118.039 E.01019
G1 X158.622 Y130.155 E.64653
G1 X158.944 Y130.518 E.01806
G1 X159.169 Y130.856 E.01511
G1 X159.458 Y131.543 E.02777
G1 X159.561 Y131.996 E.0173
G1 X159.593 Y132.466 E.01754
G1 X159.559 Y132.882 E.01557
G1 X159.471 Y133.271 E.01486
G1 X159.29 Y133.734 E.01851
G1 X159.069 Y134.111 E.01628
G1 X158.811 Y134.438 E.0155
G1 X158.655 Y134.596 E.00827
G1 X158.196 Y134.967 E.02197
G1 X157.842 Y135.171 E.01525
G1 X157.477 Y135.319 E.01464
G1 X156.891 Y135.457 E.02245
G1 X139.73 Y137.95 E.64588
G1 X139.293 Y138.094 E.01714
G1 X138.877 Y138.358 E.01835
G1 X138.74 Y138.495 E.00724
G1 X138.465 Y138.869 E.01728
G1 X130.772 Y154.454 E.64735
G1 X130.541 Y154.846 E.01693
G1 X130.288 Y155.166 E.0152
G1 X129.778 Y155.613 E.02527
G1 X129.343 Y155.881 E.019
G1 X128.889 Y156.066 E.01826
G1 X128.465 Y156.164 E.01622
G1 X128.028 Y156.199 E.01632
G1 X127.591 Y156.169 E.01632
G1 X127.162 Y156.075 E.01637
G1 X126.769 Y155.93 E.0156
G1 X126.607 Y155.85 E.00672
G1 X126.126 Y155.546 E.02119
G1 X125.787 Y155.248 E.0168
G1 X125.498 Y154.901 E.01684
G1 X125.209 Y154.42 E.02088
G1 X117.535 Y138.869 E.6459
G1 X117.266 Y138.503 E.01693
G1 X116.964 Y138.238 E.01496
G1 X116.708 Y138.095 E.01093
G1 X116.27 Y137.95 E.01717
G1 X99.099 Y135.455 E.64625
G1 X98.63 Y135.352 E.01791
G1 X98.182 Y135.179 E.01788
G1 X97.74 Y134.911 E.01926
G1 X97.977 Y134.52 F20000
G1 F2400
G1 X97.94 Y134.497 E.00163
G1 X97.602 Y134.213 E.01644
G1 X97.365 Y133.938 E.01351
G1 X97.169 Y133.63 E.01359
G1 X96.994 Y133.22 E.01663
G1 X96.912 Y132.899 E.01233
G1 X96.874 Y132.565 E.01253
G1 X96.906 Y132.005 E.02088
G1 X97.054 Y131.455 E.02122
G1 X97.2 Y131.133 E.01317
G1 X97.399 Y130.825 E.01365
G1 X97.719 Y130.461 E.01807
G1 X110.12 Y118.373 E.645
G1 X110.388 Y118.023 E.01643
G1 X110.597 Y117.62 E.01691
G1 X110.643 Y117.494 E.00497
G1 X110.727 Y117.12 E.01429
G1 X110.734 Y116.469 E.02425
G1 X107.807 Y99.403 E.64494
G1 X107.763 Y98.918 E.01812
G1 X107.785 Y98.576 E.01277
G1 X107.925 Y97.998 E.02218
G1 X108.105 Y97.584 E.01679
G1 X108.298 Y97.284 E.01329
G1 X108.53 Y97.017 E.01317
G1 X108.797 Y96.786 E.01315
G1 X109.091 Y96.596 E.01306
G1 X109.43 Y96.441 E.01389
G1 X109.843 Y96.323 E.01599
G1 X110.526 Y96.274 E.0255
G1 X110.844 Y96.308 E.0119
G1 X111.159 Y96.385 E.0121
G1 X111.68 Y96.602 E.021
G1 X126.996 Y104.654 E.6445
G1 X127.506 Y104.827 E.02007
G1 X128.002 Y104.884 E.0186
G1 X128.5 Y104.825 E.01866
G1 X129.004 Y104.654 E.01983
G1 X144.333 Y96.595 E.64504
G1 X144.721 Y96.426 E.01577
G1 X145.127 Y96.319 E.01562
G1 X145.719 Y96.276 E.02213
G1 X146.074 Y96.304 E.01328
G1 X146.434 Y96.388 E.01376
G1 X146.773 Y96.523 E.0136
G1 X147.157 Y96.752 E.01664
G1 X147.411 Y96.963 E.01232
G1 X147.637 Y97.209 E.01241
G1 X147.897 Y97.597 E.01744
G1 X147.995 Y97.797 E.00829
G1 X148.143 Y98.199 E.01594
G1 X148.217 Y98.561 E.01377
G1 X148.236 Y98.927 E.01365
G1 X148.192 Y99.41 E.01806
G1 X145.266 Y116.469 E.64468
G1 X145.26 Y117.002 E.01983
G1 X145.358 Y117.496 E.01877
G1 X145.403 Y117.62 E.00491
G1 X145.612 Y118.023 E.01691
G1 X145.88 Y118.373 E.01643
G1 X158.288 Y130.467 E.64536
G1 X158.575 Y130.79 E.01608
G1 X158.757 Y131.062 E.0122
G1 X159.024 Y131.695 E.0256
G1 X159.109 Y132.074 E.01444
G1 X159.134 Y132.473 E.01489
G1 X159.107 Y132.803 E.01235
G1 X159.035 Y133.127 E.01235
G1 X158.872 Y133.543 E.01666
G1 X158.682 Y133.864 E.01389
G1 X158.342 Y134.261 E.01946
G1 X157.927 Y134.594 E.0198
G1 X157.632 Y134.763 E.01268
G1 X157.328 Y134.884 E.01218
G1 X156.799 Y135.008 E.02023
G1 X139.675 Y137.497 E.64451
G1 X139.157 Y137.658 E.02021
G1 X138.644 Y137.964 E.02224
G1 X138.365 Y138.234 E.01447
G1 X138.051 Y138.677 E.02024
G1 X130.367 Y154.241 E.6465
G1 X130.169 Y154.579 E.01458
G1 X129.963 Y154.84 E.01238
G1 X129.514 Y155.237 E.02233
G1 X129.146 Y155.466 E.01614
G1 X128.74 Y155.631 E.01631
G1 X128.385 Y155.712 E.01358
G1 X128.015 Y155.74 E.01379
G1 X127.646 Y155.713 E.01379
G1 X127.278 Y155.631 E.01403
G1 X126.824 Y155.447 E.01824
G1 X126.41 Y155.184 E.01827
G1 X126.109 Y154.92 E.01494
G1 X125.866 Y154.626 E.01418
G1 X125.609 Y154.196 E.01868
G1 X117.949 Y138.677 E.64459
G1 X117.642 Y138.242 E.01983
G1 X117.274 Y137.903 E.01865
G1 X116.839 Y137.657 E.0186
G1 X116.325 Y137.497 E.02006
G1 X99.186 Y135.006 E.64505
G1 X98.773 Y134.916 E.01578
G1 X98.375 Y134.761 E.0159
G1 X98.028 Y134.551 E.01508
G1 X98.291 Y134.187 F20000
G1 F2400
G1 X97.87 Y133.817 E.02087
G1 X97.617 Y133.475 E.01583
G1 X97.421 Y133.033 E.01802
G1 X97.345 Y132.647 E.01464
G1 X97.348 Y132.228 E.0156
G1 X97.445 Y131.746 E.01833
G1 X97.671 Y131.257 E.02005
G1 X97.998 Y130.827 E.02012
G1 X111.365 Y117.797 E.69527
G1 X111.405 Y117.676 E.00475
G1 X108.248 Y99.271 E.69551
G1 X108.237 Y98.692 E.0216
G1 X108.252 Y98.569 E.00461
G1 X108.387 Y98.06 E.0196
G1 X108.513 Y97.806 E.01059
G1 X108.636 Y97.615 E.00844
G1 X109.073 Y97.159 E.02353
G1 X109.262 Y97.033 E.00844
G1 X109.544 Y96.9 E.01165
G1 X110.034 Y96.767 E.01888
G1 X110.243 Y96.74 E.00785
G1 X110.775 Y96.774 E.01986
G1 X110.896 Y96.798 E.00462
G1 X111.413 Y96.978 E.02039
G1 X127.936 Y105.665 E.69528
G1 X128.064 Y105.665 E.00475
G1 X144.594 Y96.975 E.69558
G1 X145.015 Y96.816 E.01675
G1 X145.377 Y96.744 E.01377
G1 X145.904 Y96.747 E.01961
G1 X146.399 Y96.866 E.01896
G1 X146.635 Y96.972 E.00967
G1 X146.829 Y97.086 E.00837
G1 X147.134 Y97.344 E.01486
G1 X147.429 Y97.729 E.01807
G1 X147.651 Y98.194 E.01921
G1 X147.753 Y98.622 E.01637
G1 X147.767 Y99.056 E.01617
G1 X144.595 Y117.676 E.70351
G1 X144.635 Y117.797 E.00475
G1 X158.007 Y130.832 E.69551
G1 X158.356 Y131.294 E.0216
G1 X158.417 Y131.402 E.00461
G1 X158.606 Y131.893 E.01959
G1 X158.654 Y132.172 E.01056
G1 X158.667 Y132.48 E.01147
G1 X158.64 Y132.779 E.01118
G1 X158.592 Y132.996 E.00827
G1 X158.373 Y133.481 E.01981
G1 X158.308 Y133.581 E.00444
G1 X157.998 Y133.944 E.01776
G1 X157.699 Y134.186 E.01435
G1 X157.419 Y134.344 E.01197
G1 X156.792 Y134.547 E.02455
G1 X138.32 Y137.232 E.69523
G1 X138.217 Y137.306 E.00475
G1 X129.879 Y154.182 E.70109
G1 X129.681 Y154.462 E.01277
G1 X129.428 Y154.725 E.0136
G1 X129.181 Y154.915 E.01162
G1 X128.854 Y155.092 E.01384
G1 X128.499 Y155.215 E.01398
G1 X128.193 Y155.263 E.01157
G1 X127.793 Y155.261 E.0149
G1 X127.406 Y155.186 E.01467
G1 X126.959 Y154.995 E.01812
G1 X126.612 Y154.756 E.01567
G1 X126.358 Y154.497 E.01354
G1 X126.044 Y154.046 E.02046
G1 X117.783 Y137.306 E.69528
G1 X117.68 Y137.231 E.00475
G1 X99.015 Y134.503 E.70257
G1 X98.658 Y134.385 E.01402
G1 X98.344 Y134.215 E.0133
G1 X98.572 Y133.821 F20000
G1 F2400
G1 X98.51 Y133.785 E.00266
M73 P13 R47
G1 X98.171 Y133.473 E.01716
G1 X97.987 Y133.207 E.01206
G1 X97.839 Y132.848 E.01446
G1 X97.794 Y132.567 E.01059
G1 X97.805 Y132.233 E.01245
G1 X97.892 Y131.839 E.01501
G1 X98.033 Y131.537 E.0124
G1 X98.31 Y131.162 E.01739
G1 X111.856 Y117.957 E.7046
G1 X111.896 Y117.836 E.00475
G1 X108.697 Y99.184 E.70485
G1 X108.694 Y98.682 E.01868
G1 X108.794 Y98.267 E.01591
G1 X108.893 Y98.059 E.00856
G1 X109.027 Y97.851 E.00922
G1 X109.334 Y97.533 E.01646
G1 X109.447 Y97.451 E.00521
G1 X109.75 Y97.308 E.01247
G1 X110.15 Y97.209 E.01534
G1 X110.298 Y97.194 E.00555
G1 X110.745 Y97.23 E.0167
G1 X111.192 Y97.378 E.01752
G1 X127.936 Y106.181 E.70461
G1 X128.064 Y106.181 E.00475
G1 X144.814 Y97.375 E.70485
G1 X145.18 Y97.242 E.01449
G1 X145.467 Y97.192 E.01084
G1 X145.898 Y97.204 E.01608
G1 X146.211 Y97.283 E.01202
G1 X146.397 Y97.362 E.00753
G1 X146.607 Y97.486 E.00909
G1 X146.838 Y97.692 E.01153
G1 X147.066 Y98.006 E.01445
G1 X147.239 Y98.392 E.01573
G1 X147.295 Y98.623 E.00888
G1 X147.31 Y99.085 E.0172
G1 X144.104 Y117.836 E.70853
G1 X144.144 Y117.957 E.00475
G1 X157.695 Y131.166 E.70485
G1 X157.992 Y131.571 E.01868
G1 X158.155 Y131.965 E.01591
G1 X158.197 Y132.191 E.00857
G1 X158.211 Y132.443 E.0094
G1 X158.196 Y132.671 E.00849
G1 X158.143 Y132.91 E.00913
G1 X157.959 Y133.285 E.01556
G1 X157.708 Y133.591 E.01472
G1 X157.485 Y133.782 E.01097
G1 X157.183 Y133.952 E.01291
G1 X156.738 Y134.093 E.01738
G1 X138.017 Y136.814 E.70461
G1 X137.914 Y136.889 E.00475
G1 X129.506 Y153.918 E.70739
G1 X129.352 Y154.145 E.01019
G1 X129.146 Y154.365 E.01122
G1 X128.963 Y154.513 E.00879
G1 X128.701 Y154.661 E.01119
G1 X128.426 Y154.764 E.01094
G1 X128.195 Y154.806 E.00875
G1 X127.87 Y154.811 E.01211
G1 X127.587 Y154.767 E.01067
G1 X127.217 Y154.619 E.01483
G1 X126.938 Y154.436 E.01244
G1 X126.735 Y154.238 E.01055
G1 X126.459 Y153.853 E.01766
G1 X118.086 Y136.889 E.70461
G1 X117.983 Y136.814 E.00475
G1 X99.17 Y134.073 E.70812
G1 X98.79 Y133.947 E.01492
G1 X98.624 Y133.851 E.00714
G1 X98.828 Y133.454 F20000
G1 F2400
G1 X98.82 Y133.45 E.00034
G1 X98.541 Y133.206 E.01379
G1 X98.408 Y133.03 E.00822
G1 X98.287 Y132.759 E.01105
G1 X98.251 Y132.594 E.00627
G1 X98.262 Y132.234 E.01342
G1 X98.337 Y131.944 E.01118
G1 X98.399 Y131.81 E.00548
G1 X98.621 Y131.497 E.01429
G1 X112.347 Y118.116 E.71397
G1 X112.387 Y117.995 E.00475
G1 X109.146 Y99.097 E.71415
G1 X109.14 Y98.782 E.01174
G1 X109.208 Y98.461 E.01224
G1 X109.273 Y98.314 E.00597
G1 X109.419 Y98.087 E.01005
G1 X109.657 Y97.857 E.01236
G1 X109.847 Y97.755 E.00803
G1 X110.27 Y97.65 E.01621
G1 X110.603 Y97.664 E.01241
G1 X110.969 Y97.778 E.01429
G1 X127.936 Y106.698 E.71398
G1 X128.064 Y106.698 E.00475
G1 X145.035 Y97.775 E.71414
G1 X145.338 Y97.671 E.01192
G1 X145.46 Y97.649 E.00463
G1 X145.788 Y97.647 E.01223
G1 X146.021 Y97.699 E.00888
G1 X146.225 Y97.786 E.00826
G1 X146.373 Y97.879 E.00651
G1 X146.528 Y98.028 E.00803
G1 X146.694 Y98.272 E.01098
G1 X146.821 Y98.575 E.01224
G1 X146.849 Y98.718 E.00543
G1 X146.854 Y99.102 E.01429
G1 X143.613 Y117.995 E.71397
G1 X143.653 Y118.117 E.00475
G1 X157.383 Y131.5 E.71415
G1 X157.572 Y131.752 E.01174
G1 X157.706 Y132.052 E.01224
G1 X157.74 Y132.208 E.00597
G1 X157.755 Y132.478 E.01005
G1 X157.741 Y132.635 E.00587
G1 X157.698 Y132.805 E.00652
G1 X157.604 Y132.998 E.00802
G1 X157.421 Y133.235 E.01117
G1 X157.177 Y133.443 E.01192
G1 X157.047 Y133.516 E.00558
G1 X156.683 Y133.639 E.01429
G1 X137.713 Y136.396 E.71397
G1 X137.61 Y136.471 E.00475
G1 X129.121 Y153.671 E.71441
G1 X129.024 Y153.826 E.00679
G1 X128.805 Y154.061 E.01198
G1 X128.684 Y154.151 E.00561
G1 X128.477 Y154.263 E.00879
G1 X128.268 Y154.336 E.00822
G1 X128.128 Y154.355 E.00527
G1 X127.862 Y154.354 E.0099
G1 X127.659 Y154.316 E.00769
G1 X127.396 Y154.198 E.01074
G1 X127.192 Y154.056 E.00929
G1 X127.107 Y153.972 E.00444
G1 X126.873 Y153.661 E.0145
G1 X118.39 Y136.471 E.71397
G1 X118.287 Y136.396 E.00475
G1 X99.312 Y133.639 E.71415
G1 X99.004 Y133.545 E.01199
G1 X98.881 Y133.481 E.00517
G1 X99.108 Y133.089 F20000
G1 F2400
G1 X99.039 Y133.049 E.00295
G1 X98.85 Y132.869 E.00972
G1 X98.784 Y132.77 E.00446
G1 X98.707 Y132.58 E.00764
G1 X98.701 Y132.456 E.00461
G1 X98.718 Y132.266 E.00712
G1 X98.777 Y132.067 E.00771
G1 X98.931 Y131.833 E.01044
G1 X112.838 Y118.276 E.72339
G1 X112.878 Y118.155 E.00475
G1 X109.594 Y99.01 E.72349
G1 X109.597 Y98.776 E.00871
G1 X109.651 Y98.571 E.00791
G1 X109.809 Y98.326 E.01083
G1 X109.962 Y98.198 E.00743
G1 X110.272 Y98.107 E.01203
G1 X110.475 Y98.102 E.00757
G1 X110.745 Y98.176 E.01044
G1 X127.936 Y107.214 E.72339
G1 X128.064 Y107.214 E.00475
G1 X145.257 Y98.175 E.72349
G1 X145.48 Y98.105 E.00871
G1 X145.692 Y98.094 E.00791
G1 X145.858 Y98.125 E.00627
G1 X145.974 Y98.168 E.0046
G1 X146.143 Y98.274 E.00743
G1 X146.325 Y98.541 E.01203
G1 X146.392 Y98.732 E.00757
G1 X146.405 Y99.012 E.01044
G1 X143.122 Y118.155 E.72339
G1 X143.162 Y118.276 E.00475
G1 X157.071 Y131.835 E.72348
G1 X157.207 Y132.025 E.00872
G1 X157.283 Y132.223 E.00791
G1 X157.3 Y132.514 E.01083
G1 X157.251 Y132.707 E.00744
G1 X157.054 Y132.963 E.01203
G1 X156.892 Y133.086 E.00757
G1 X156.63 Y133.185 E.01044
G1 X137.41 Y135.978 E.72339
G1 X137.307 Y136.053 E.00475
G1 X128.708 Y153.475 E.72363
G1 X128.638 Y153.581 E.00475
G1 X128.476 Y153.744 E.00856
G1 X128.25 Y153.867 E.00957
G1 X128.139 Y153.898 E.00427
G1 X127.852 Y153.897 E.01072
G1 X127.783 Y153.877 E.00264
G1 X127.584 Y153.782 E.00822
G1 X127.467 Y153.691 E.00554
G1 X127.289 Y153.47 E.01058
G1 X118.693 Y136.053 E.72339
G1 X118.59 Y135.978 E.00475
G1 X99.368 Y133.185 E.72349
G1 X99.161 Y133.115 E.00812
G1 X99.337 Y132.696 F20000
G1 F2400
G1 X99.316 Y132.687 E.00086
G1 X99.239 Y132.628 E.00361
G1 X99.156 Y132.504 E.00555
G1 X99.174 Y132.291 E.00798
G1 X99.239 Y132.171 E.00509
G1 X113.381 Y118.385 E.73558
G1 X110.043 Y98.92 E.73559
G1 X110.052 Y98.806 E.00426
G1 X110.084 Y98.715 E.00361
G1 X110.176 Y98.598 E.00555
G1 X110.385 Y98.549 E.00798
G1 X110.519 Y98.574 E.00509
G1 X128 Y107.764 E.73559
G1 X145.481 Y98.574 E.73558
G1 X145.592 Y98.548 E.00426
G1 X145.689 Y98.55 E.00361
G1 X145.829 Y98.601 E.00555
G1 X145.939 Y98.785 E.00798
G1 X145.957 Y98.92 E.00509
G1 X142.619 Y118.385 E.73558
G1 X156.761 Y132.171 E.73558
G1 X156.82 Y132.268 E.00426
G1 X156.848 Y132.361 E.00361
G1 X156.842 Y132.51 E.00555
G1 X156.702 Y132.672 E.00798
G1 X156.579 Y132.731 E.00509
G1 X137.035 Y135.571 E.73558
G1 X128.295 Y153.281 E.73558
G1 X128.22 Y153.367 E.00426
G1 X128.14 Y153.422 E.00361
G1 X127.997 Y153.463 E.00555
G1 X127.9 Y153.435 E.00378
G1 X127.8 Y153.379 E.00425
G1 X127.705 Y153.281 E.00509
G1 X118.965 Y135.571 E.73558
G1 X99.421 Y132.731 E.73558
G1 X99.392 Y132.719 E.00116
; WIPE_START
G1 X99.316 Y132.687 E-.03161
G1 X99.239 Y132.628 E-.03679
G1 X99.156 Y132.504 E-.05665
G1 X99.174 Y132.291 E-.0814
G1 X99.239 Y132.171 E-.05191
G1 X100.184 Y131.249 E-.50164
; WIPE_END
G1 E-.04 F2400
G1 X107.489 Y129.038 Z.6 F20000
G1 X141.836 Y118.64 Z.6
G1 Z.2
G1 E.8 F2400
; FEATURE: Outer wall
G1 F2400
G1 X154.473 Y130.955 E.65723
G1 X154.848 Y131.301 E.019
G1 X155.252 Y131.625 E.0193
G1 X155.659 Y131.904 E.01838
G1 X155.994 Y132.231 E.01741
G1 X155.531 Y132.299 E.01741
G1 X155.038 Y132.285 E.01838
G1 X154.52 Y132.311 E.0193
G1 X154.014 Y132.37 E.019
G1 X136.551 Y134.905 E.65723
G1 X128.744 Y150.729 E.65723
G1 X128.531 Y151.193 E.019
G1 X128.347 Y151.677 E.0193
G1 X128.207 Y152.151 E.01838
G1 X128 Y152.57 E.0174
G1 X127.793 Y152.151 E.0174
G1 X127.653 Y151.677 E.01838
G1 X127.469 Y151.193 E.0193
G1 X127.256 Y150.729 E.019
G1 X119.449 Y134.905 E.65723
G1 X101.986 Y132.37 E.65723
G1 X101.48 Y132.311 E.019
G1 X100.962 Y132.285 E.0193
G1 X100.469 Y132.299 E.01838
G1 X100.006 Y132.231 E.01741
G1 X100.341 Y131.905 E.01741
G1 X100.748 Y131.625 E.01838
G1 X101.152 Y131.301 E.0193
G1 X101.527 Y130.955 E.019
G1 X114.164 Y118.64 E.65723
G1 X111.179 Y101.248 E.65723
G1 X111.079 Y100.748 E.019
G1 X110.943 Y100.248 E.0193
G1 X110.778 Y99.783 E.01838
G1 X110.702 Y99.324 E.01733
G1 X111.113 Y99.54 E.01727
M73 P13 R46
G1 X111.504 Y99.84 E.01838
G1 X111.938 Y100.124 E.0193
G1 X112.382 Y100.374 E.019
G1 X128 Y108.587 E.65723
G1 X143.618 Y100.374 E.65723
G1 X144.062 Y100.124 E.019
G1 X144.496 Y99.84 E.0193
G1 X144.887 Y99.54 E.01838
G1 X145.298 Y99.324 E.01729
G1 X145.219 Y99.801 E.01802
G1 X145.051 Y100.265 E.01839
G1 X144.917 Y100.766 E.01932
G1 X144.818 Y101.266 E.01897
G1 X141.846 Y118.581 E.65433
; WIPE_START
G1 X143.275 Y119.98 E-.76
; WIPE_END
G1 E-.04 F2400
G1 X143.82 Y112.367 Z.6 F20000
G1 X144.645 Y100.844 Z.6
G1 Z.2
G1 E.8 F2400
; FEATURE: Bottom surface
; LINE_WIDTH: 0.50355
G1 F2400
G1 X144.31 Y100.508 E.0178
G1 X143.893 Y100.743 E.01795
G1 X144.363 Y101.213 E.02493
G1 X144.268 Y101.769 E.02118
G1 X143.468 Y100.969 E.04246
G1 X143.041 Y101.194 E.01811
G1 X144.172 Y102.325 E.06005
G1 X144.077 Y102.881 E.02117
G1 X142.614 Y101.418 E.07765
G1 X142.187 Y101.643 E.01811
G1 X143.981 Y103.437 E.09525
G1 X143.886 Y103.993 E.02118
G1 X141.76 Y101.867 E.11284
G1 X141.333 Y102.092 E.01811
G1 X143.791 Y104.549 E.13044
G1 X143.695 Y105.105 E.02118
G1 X140.906 Y102.316 E.14804
G1 X140.479 Y102.541 E.01811
G1 X143.6 Y105.661 E.16563
G1 X143.504 Y106.217 E.02118
G1 X140.052 Y102.765 E.18323
G1 X139.626 Y102.99 E.01811
G1 X143.409 Y106.773 E.20083
G1 X143.313 Y107.329 E.02118
G1 X139.199 Y103.214 E.21842
G1 X138.772 Y103.439 E.01811
G1 X143.218 Y107.885 E.23602
G1 X143.123 Y108.441 E.02117
G1 X138.345 Y103.663 E.25362
G1 X137.918 Y103.888 E.01811
G1 X143.027 Y108.997 E.27122
G1 X142.932 Y109.553 E.02117
G1 X137.491 Y104.112 E.28881
G1 X137.064 Y104.337 E.01811
G1 X142.836 Y110.109 E.30641
G1 X142.741 Y110.665 E.02117
G1 X136.637 Y104.561 E.32401
G1 X136.21 Y104.786 E.01811
G1 X142.645 Y111.221 E.3416
G1 X142.55 Y111.777 E.02117
G1 X135.783 Y105.01 E.3592
G1 X135.356 Y105.235 E.01811
G1 X142.455 Y112.333 E.3768
G1 X142.359 Y112.889 E.02118
G1 X134.929 Y105.459 E.39439
G1 X134.503 Y105.684 E.01811
G1 X142.264 Y113.445 E.41199
G1 X142.168 Y114.001 E.02118
G1 X134.076 Y105.908 E.42959
G1 X133.649 Y106.133 E.01811
G1 X142.073 Y114.557 E.44718
G1 X141.978 Y115.113 E.02118
G1 X133.222 Y106.357 E.46478
G1 X132.795 Y106.582 E.01811
G1 X141.882 Y115.669 E.48238
G1 X141.787 Y116.225 E.02118
G1 X132.368 Y106.807 E.49997
G1 X131.941 Y107.031 E.01811
G1 X141.691 Y116.781 E.51757
G1 X141.596 Y117.337 E.02117
G1 X131.514 Y107.256 E.53517
G1 X131.087 Y107.48 E.01811
G1 X141.5 Y117.893 E.55276
G1 X141.405 Y118.449 E.02117
G1 X130.66 Y107.705 E.57036
G1 X130.233 Y107.929 E.01811
G1 X154.193 Y131.889 E1.27185
G1 X153.618 Y131.965 E.02177
G1 X129.806 Y108.154 E1.264
G1 X129.38 Y108.378 E.01811
G1 X153.049 Y132.048 E1.25647
G1 X152.48 Y132.13 E.02158
G1 X128.953 Y108.603 E1.24893
G1 X128.526 Y108.827 E.01811
G1 X151.912 Y132.213 E1.2414
G1 X151.343 Y132.296 E.02158
G1 X128.099 Y109.052 E1.23386
G1 X128 Y109.104 E.00419
G1 X126.944 Y108.548 E.04478
G1 X150.774 Y132.378 E1.26497
G1 X150.205 Y132.461 E.02158
G1 X125.57 Y107.826 E1.30771
G1 X124.196 Y107.103 E.05827
G1 X149.636 Y132.543 E1.35045
G1 X149.067 Y132.626 E.02158
G1 X122.822 Y106.381 E1.39319
G1 X121.448 Y105.658 E.05827
G1 X148.499 Y132.709 E1.43593
G1 X147.93 Y132.791 E.02158
G1 X120.074 Y104.935 E1.47867
G1 X118.7 Y104.213 E.05827
G1 X147.361 Y132.874 E1.52141
G1 X146.792 Y132.956 E.02158
M73 P14 R46
G1 X117.326 Y103.49 E1.56415
G1 X115.952 Y102.768 E.05827
G1 X146.223 Y133.039 E1.60689
G1 X145.654 Y133.121 E.02158
G1 X114.578 Y102.045 E1.64963
G1 X113.204 Y101.323 E.05827
G1 X145.085 Y133.204 E1.69237
G1 X144.517 Y133.287 E.02158
G1 X111.802 Y100.572 E1.73658
G1 X111.443 Y100.347 E.01591
G1 X111.599 Y101.021 E.02597
G1 X143.948 Y133.369 E1.71716
G1 X143.379 Y133.452 E.02158
G1 X111.739 Y101.812 E1.67953
G1 X111.874 Y102.599 E.02995
G1 X142.81 Y133.534 E1.64217
G1 X142.241 Y133.617 E.02158
G1 X112.009 Y103.385 E1.60481
G1 X112.144 Y104.171 E.02995
G1 X141.672 Y133.7 E1.56745
G1 X141.104 Y133.782 E.02158
G1 X112.279 Y104.958 E1.53008
G1 X112.414 Y105.744 E.02995
G1 X140.535 Y133.865 E1.49272
G1 X139.966 Y133.947 E.02158
G1 X112.549 Y106.531 E1.45536
G1 X112.684 Y107.317 E.02995
G1 X139.397 Y134.03 E1.418
G1 X138.828 Y134.112 E.02158
G1 X112.819 Y108.104 E1.38064
G1 X112.954 Y108.89 E.02995
G1 X138.259 Y134.195 E1.34328
G1 X137.691 Y134.278 E.02158
G1 X113.089 Y109.676 E1.30592
G1 X113.224 Y110.463 E.02995
G1 X137.122 Y134.36 E1.26855
G1 X136.553 Y134.443 E.02158
G1 X113.359 Y111.249 E1.23119
G1 X113.494 Y112.036 E.02995
G1 X136.148 Y134.689 E1.20253
G1 X135.933 Y135.126 E.01826
G1 X113.629 Y112.822 E1.18394
G1 X113.764 Y113.608 E.02995
G1 X135.717 Y135.562 E1.16535
G1 X135.502 Y135.998 E.01826
G1 X113.899 Y114.395 E1.14676
G1 X114.034 Y115.181 E.02995
G1 X135.287 Y136.434 E1.12817
G1 X135.072 Y136.87 E.01826
G1 X114.169 Y115.968 E1.10958
G1 X114.304 Y116.754 E.02995
G1 X134.857 Y137.307 E1.09099
G1 X134.641 Y137.743 E.01826
G1 X114.439 Y117.54 E1.0724
G1 X114.574 Y118.327 E.02995
G1 X134.426 Y138.179 E1.05381
G1 X134.211 Y138.615 E.01826
G1 X114.523 Y118.928 E1.04508
G1 X114.193 Y119.249 E.01729
G1 X133.996 Y139.051 E1.05117
G1 X133.78 Y139.488 E.01826
G1 X113.864 Y119.571 E1.05726
G1 X113.534 Y119.892 E.01729
G1 X133.565 Y139.924 E1.06335
G1 X133.35 Y140.36 E.01826
G1 X113.204 Y120.214 E1.06944
G1 X112.874 Y120.535 E.01729
G1 X133.135 Y140.796 E1.07552
G1 X132.92 Y141.232 E.01826
G1 X112.544 Y120.857 E1.08161
G1 X112.214 Y121.178 E.01729
G1 X132.704 Y141.669 E1.0877
G1 X132.489 Y142.105 E.01826
G1 X111.884 Y121.5 E1.09379
G1 X111.554 Y121.821 E.01729
G1 X132.274 Y142.541 E1.09988
G1 X132.059 Y142.977 E.01826
G1 X111.224 Y122.143 E1.10597
G1 X110.894 Y122.464 E.01729
G1 X131.844 Y143.414 E1.11206
G1 X131.628 Y143.85 E.01826
G1 X110.564 Y122.786 E1.11814
M73 P15 R46
G1 X110.234 Y123.107 E.01729
G1 X131.413 Y144.286 E1.12423
G1 X131.198 Y144.722 E.01826
G1 X109.904 Y123.429 E1.13032
G1 X109.575 Y123.75 E.01729
G1 X130.983 Y145.158 E1.13641
G1 X130.767 Y145.595 E.01826
G1 X109.245 Y124.072 E1.1425
G1 X108.915 Y124.393 E.01729
G1 X118.882 Y134.361 E.52911
G1 X118.12 Y134.25 E.0289
G1 X108.585 Y124.715 E.50617
G1 X108.255 Y125.036 E.01729
G1 X117.358 Y134.14 E.48323
G1 X116.596 Y134.029 E.0289
G1 X107.925 Y125.358 E.46029
G1 X107.595 Y125.679 E.01729
G1 X115.834 Y133.918 E.43735
G1 X115.072 Y133.808 E.0289
G1 X107.265 Y126.001 E.41441
G1 X106.935 Y126.322 E.01729
G1 X114.31 Y133.697 E.39147
G1 X113.548 Y133.586 E.0289
G1 X106.605 Y126.644 E.36853
G1 X106.275 Y126.965 E.01729
G1 X112.786 Y133.476 E.34559
G1 X112.024 Y133.365 E.0289
G1 X105.945 Y127.287 E.32265
G1 X105.616 Y127.608 E.01729
G1 X111.262 Y133.254 E.29971
G1 X110.499 Y133.144 E.0289
G1 X105.286 Y127.93 E.27677
G1 X104.956 Y128.251 E.01729
G1 X109.737 Y133.033 E.25383
G1 X108.975 Y132.923 E.0289
G1 X104.626 Y128.573 E.23089
G1 X104.296 Y128.894 E.01729
G1 X108.213 Y132.812 E.20795
G1 X107.451 Y132.701 E.0289
G1 X103.966 Y129.216 E.18501
G1 X103.636 Y129.537 E.01729
G1 X106.689 Y132.591 E.16207
G1 X105.927 Y132.48 E.0289
G1 X103.306 Y129.859 E.13913
G1 X102.976 Y130.18 E.01729
G1 X105.165 Y132.369 E.11619
G1 X104.403 Y132.259 E.0289
G1 X102.646 Y130.502 E.09325
M73 P15 R45
G1 X102.316 Y130.824 E.01729
G1 X103.641 Y132.148 E.07031
G1 X102.879 Y132.037 E.0289
G1 X101.986 Y131.145 E.04737
G1 X101.651 Y131.461 E.0173
G1 X102.117 Y131.927 E.0247
G1 X101.387 Y131.848 E.02755
G1 X101.157 Y131.619 E.01219
; WIPE_START
G1 X101.387 Y131.848 E-.12343
G1 X102.117 Y131.927 E-.27894
G1 X101.651 Y131.461 E-.25006
G1 X101.857 Y131.267 E-.10756
; WIPE_END
G1 E-.04 F2400
G1 X109.29 Y133 Z.6 F20000
G1 X120.024 Y135.503 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X130.552 Y146.031 E.55887
G1 X130.337 Y146.467 E.01826
G1 X121.111 Y137.241 E.48974
G1 X121.746 Y138.527 E.05382
G1 X130.122 Y146.903 E.44464
G1 X129.907 Y147.339 E.01826
G1 X122.38 Y139.813 E.39954
G1 X123.014 Y141.099 E.05382
G1 X129.691 Y147.776 E.35444
G1 X129.476 Y148.212 E.01826
G1 X123.649 Y142.384 E.30934
G1 X124.283 Y143.67 E.05382
G1 X129.261 Y148.648 E.26424
G1 X129.046 Y149.084 E.01826
G1 X124.918 Y144.956 E.21914
G1 X125.552 Y146.242 E.05382
G1 X128.83 Y149.521 E.17404
G1 X128.615 Y149.957 E.01826
G1 X126.186 Y147.528 E.12893
G1 X126.821 Y148.814 E.05382
G1 X128.4 Y150.393 E.08384
G1 X128.192 Y150.836 E.01838
G1 X127.455 Y150.099 E.03911
G1 X127.891 Y151.016 E.0381
G1 X127.995 Y151.291 E.01104
G1 X128.162 Y151.457 E.00882
; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X127.995 Y151.291 E-.08926
G1 X127.891 Y151.016 E-.1118
G1 X127.455 Y150.099 E-.38568
G1 X127.778 Y150.422 E-.17326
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z.4
G1 E.8 F2400
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.05 Y118.514 E.60062
; WIPE_START
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
G1 X140.259 Y126.834 Z.8 F20000
G1 X136.057 Y135.867 Z.8
G1 Z.4
G1 E.8 F2400
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42166
G1 F2400
G1 X125.394 Y146.529 E.46538
G1 X125.571 Y146.888 E.01234
G1 X135.161 Y137.298 E.41856
G1 X134.64 Y138.356 E.0364
G1 X125.748 Y147.247 E.38806
G1 X125.925 Y147.605 E.01234
G1 X134.118 Y139.413 E.35755
G1 X133.596 Y140.471 E.0364
G1 X126.102 Y147.964 E.32705
G1 X126.279 Y148.323 E.01234
G1 X133.074 Y141.528 E.29654
G1 X132.552 Y142.586 E.0364
G1 X126.456 Y148.681 E.26604
G1 X126.633 Y149.04 E.01234
G1 X132.03 Y143.643 E.23553
G1 X131.508 Y144.701 E.0364
G1 X126.81 Y149.398 E.20503
G1 X126.987 Y149.757 E.01234
G1 X130.986 Y145.759 E.17452
G1 X130.464 Y146.816 E.0364
G1 X127.164 Y150.116 E.14402
G1 X127.341 Y150.474 E.01234
G1 X129.942 Y147.874 E.11351
G1 X129.42 Y148.931 E.0364
G1 X127.518 Y150.833 E.08301
G1 X127.695 Y151.192 E.01234
G1 X128.898 Y149.989 E.0525
G1 X128.376 Y151.046 E.0364
G1 X127.746 Y151.677 E.02752
; WIPE_START
G1 X128.376 Y151.046 E-.33889
G1 X128.867 Y150.053 E-.42111
; WIPE_END
G1 E-.04 F2400
G1 X135.149 Y145.719 Z.8 F20000
G1 X154.666 Y132.255 Z.8
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X155.096 Y131.826 E.01874
M73 P16 R45
G1 X154.824 Y131.561 E.01169
G1 X154.24 Y132.146 E.0255
G1 X153.613 Y132.237 E.01954
G1 X154.553 Y131.297 E.04101
G1 X154.282 Y131.033 E.01169
G1 X152.987 Y132.328 E.05653
G1 X152.36 Y132.419 E.01954
G1 X154.011 Y130.768 E.07204
G1 X153.739 Y130.504 E.01169
G1 X151.733 Y132.51 E.08755
G1 X151.107 Y132.601 E.01954
G1 X153.468 Y130.239 E.10307
G1 X153.197 Y129.975 E.01169
G1 X150.48 Y132.692 E.11858
G1 X149.853 Y132.783 E.01954
G1 X152.926 Y129.711 E.1341
G1 X152.654 Y129.446 E.01169
G1 X149.227 Y132.874 E.14961
G1 X148.6 Y132.965 E.01954
G1 X152.383 Y129.182 E.16512
G1 X152.112 Y128.917 E.01169
G1 X147.973 Y133.056 E.18064
G1 X147.347 Y133.147 E.01954
G1 X151.841 Y128.653 E.19615
G1 X151.57 Y128.389 E.01169
G1 X146.72 Y133.238 E.21167
G1 X146.093 Y133.329 E.01954
G1 X151.298 Y128.124 E.22718
G1 X151.027 Y127.86 E.01169
G1 X145.467 Y133.42 E.24269
G1 X144.84 Y133.511 E.01954
G1 X150.756 Y127.596 E.25821
G1 X150.485 Y127.331 E.01169
G1 X144.213 Y133.603 E.27372
G1 X143.587 Y133.694 E.01954
G1 X150.213 Y127.067 E.28924
G1 X149.942 Y126.802 E.01169
G1 X142.96 Y133.785 E.30475
G1 X142.333 Y133.876 E.01954
G1 X149.671 Y126.538 E.32026
G1 X149.4 Y126.274 E.01169
G1 X141.707 Y133.967 E.33578
G1 X141.08 Y134.058 E.01954
G1 X149.128 Y126.009 E.35129
G1 X148.857 Y125.745 E.01169
G1 X140.453 Y134.149 E.36681
G1 X139.826 Y134.24 E.01954
G1 X148.586 Y125.48 E.38232
G1 X148.315 Y125.216 E.01169
G1 X139.2 Y134.331 E.39783
G1 X138.573 Y134.422 E.01954
G1 X148.044 Y124.952 E.41335
G1 X147.772 Y124.687 E.01169
G1 X137.946 Y134.513 E.42886
G1 X137.32 Y134.604 E.01954
G1 X147.501 Y124.423 E.44438
G1 X147.23 Y124.159 E.01169
G1 X125.218 Y146.171 E.96075
G1 X125.041 Y145.812 E.01234
G1 X146.959 Y123.894 E.95664
G1 X146.687 Y123.63 E.01169
G1 X124.864 Y145.454 E.95253
G1 X124.687 Y145.095 E.01234
G1 X146.416 Y123.365 E.94841
G1 X146.145 Y123.101 E.01169
G1 X124.51 Y144.736 E.9443
G1 X124.333 Y144.378 E.01234
G1 X145.874 Y122.837 E.94019
G1 X145.602 Y122.572 E.01169
G1 X124.156 Y144.019 E.93607
G1 X123.979 Y143.66 E.01234
G1 X145.331 Y122.308 E.93196
G1 X145.06 Y122.043 E.01169
G1 X123.802 Y143.302 E.92785
G1 X123.625 Y142.943 E.01234
G1 X144.789 Y121.779 E.92373
G1 X144.518 Y121.515 E.01169
G1 X123.448 Y142.585 E.91962
G1 X123.271 Y142.226 E.01234
G1 X144.246 Y121.25 E.91551
G1 X143.975 Y120.986 E.01169
G1 X123.094 Y141.867 E.9114
G1 X122.917 Y141.509 E.01234
G1 X143.704 Y120.721 E.90728
G1 X143.433 Y120.457 E.01169
G1 X122.74 Y141.15 E.90317
G1 X122.563 Y140.791 E.01234
G1 X143.161 Y120.193 E.89906
G1 X142.89 Y119.928 E.01169
G1 X122.386 Y140.433 E.89494
G1 X122.209 Y140.074 E.01234
G1 X142.619 Y119.664 E.89083
G1 X142.348 Y119.4 E.01169
G1 X122.032 Y139.716 E.88672
G1 X121.855 Y139.357 E.01234
G1 X142.076 Y119.135 E.8826
G1 X141.805 Y118.871 E.01169
G1 X121.678 Y138.998 E.87849
G1 X121.501 Y138.64 E.01234
G1 X141.676 Y118.464 E.88059
G1 X141.787 Y117.817 E.02024
G1 X121.324 Y138.281 E.89316
G1 X121.147 Y137.922 E.01234
G1 X141.898 Y117.171 E.90572
G1 X142.009 Y116.524 E.02024
G1 X120.97 Y137.564 E.91829
G1 X120.793 Y137.205 E.01234
G1 X142.12 Y115.878 E.93085
G1 X142.231 Y115.231 E.02024
G1 X120.616 Y136.847 E.94342
G1 X120.439 Y136.488 E.01234
G1 X142.342 Y114.585 E.95598
G1 X142.453 Y113.938 E.02024
G1 X120.262 Y136.129 E.96855
G1 X120.085 Y135.771 E.01234
G1 X142.563 Y113.292 E.98111
G1 X142.674 Y112.645 E.02024
G1 X119.908 Y135.412 E.99368
G1 X119.731 Y135.053 E.01234
G1 X142.785 Y111.999 E1.00624
G1 X142.896 Y111.352 E.02024
G1 X119.522 Y134.727 E1.02019
G1 X119.054 Y134.659 E.01458
G1 X143.007 Y110.706 E1.04544
G1 X143.118 Y110.059 E.02024
G1 X118.587 Y134.591 E1.0707
G1 X118.119 Y134.523 E.01458
G1 X143.229 Y109.413 E1.09595
G1 X143.34 Y108.766 E.02024
G1 X117.651 Y134.455 E1.1212
G1 X117.184 Y134.387 E.01459
G1 X143.451 Y108.12 E1.14645
G1 X143.561 Y107.473 E.02024
G1 X116.716 Y134.319 E1.1717
G1 X116.248 Y134.251 E.01459
G1 X143.672 Y106.827 E1.19695
G1 X143.783 Y106.18 E.02024
G1 X115.781 Y134.183 E1.2222
G1 X115.313 Y134.115 E.01458
G1 X143.894 Y105.534 E1.24745
G1 X144.005 Y104.887 E.02024
G1 X114.845 Y134.047 E1.27271
G1 X114.378 Y133.979 E.01458
G1 X144.116 Y104.241 E1.29796
G1 X144.227 Y103.594 E.02024
G1 X113.91 Y133.911 E1.32321
G1 X113.442 Y133.843 E.01458
G1 X144.338 Y102.948 E1.34846
G1 X144.449 Y102.301 E.02024
G1 X112.975 Y133.775 E1.37371
G1 X112.507 Y133.707 E.01459
G1 X144.559 Y101.655 E1.39896
G1 X144.67 Y101.008 E.02024
G1 X112.039 Y133.639 E1.42421
G1 X111.572 Y133.571 E.01459
G1 X144.781 Y100.362 E1.44947
G1 X144.854 Y99.938 E.01327
G1 X144.465 Y100.142 E.01356
G1 X111.104 Y133.503 E1.45608
G1 X110.636 Y133.435 E.01459
G1 X143.336 Y100.736 E1.4272
G1 X142.206 Y101.33 E.03938
M73 P17 R45
G1 X110.169 Y133.367 E1.39832
G1 X109.701 Y133.299 E.01458
G1 X141.077 Y101.924 E1.36944
G1 X139.948 Y102.517 E.03938
G1 X109.233 Y133.232 E1.34056
G1 X108.766 Y133.164 E.01458
G1 X138.818 Y103.111 E1.31168
G1 X137.689 Y103.705 E.03938
G1 X108.298 Y133.096 E1.2828
G1 X107.83 Y133.028 E.01459
G1 X136.56 Y104.298 E1.25392
G1 X135.43 Y104.892 E.03938
G1 X107.363 Y132.96 E1.22504
G1 X106.895 Y132.892 E.01459
G1 X134.301 Y105.486 E1.19616
G1 X133.172 Y106.08 E.03938
G1 X106.427 Y132.824 E1.16728
G1 X105.96 Y132.756 E.01459
G1 X132.042 Y106.673 E1.1384
G1 X130.913 Y107.267 E.03938
G1 X105.492 Y132.688 E1.10952
G1 X105.024 Y132.62 E.01458
G1 X129.783 Y107.861 E1.08064
G1 X128.654 Y108.455 E.03938
G1 X104.557 Y132.552 E1.05176
G1 X104.089 Y132.484 E.01458
G1 X127.852 Y108.721 E1.03717
G1 X127.501 Y108.536 E.01224
M73 P17 R44
G1 X103.621 Y132.416 E1.04226
G1 X103.154 Y132.348 E.01458
G1 X127.15 Y108.352 E1.04735
G1 X126.799 Y108.167 E.01224
G1 X102.686 Y132.28 E1.05244
G1 X102.218 Y132.212 E.01459
G1 X126.448 Y107.983 E1.05753
G1 X126.097 Y107.798 E.01224
G1 X101.751 Y132.144 E1.06262
G1 X101.283 Y132.076 E.01458
G1 X125.746 Y107.613 E1.06771
G1 X125.395 Y107.429 E.01224
G1 X114.329 Y118.495 E.48299
G1 X114.25 Y118.038 E.01432
G1 X125.044 Y107.244 E.47109
G1 X124.693 Y107.06 E.01224
G1 X114.172 Y117.58 E.45919
G1 X114.094 Y117.123 E.01432
G1 X124.342 Y106.875 E.44729
G1 X123.991 Y106.691 E.01224
G1 X114.015 Y116.666 E.43539
G1 X113.937 Y116.209 E.01432
G1 X123.64 Y106.506 E.42349
G1 X123.289 Y106.322 E.01224
G1 X113.858 Y115.752 E.41159
G1 X113.78 Y115.294 E.01432
G1 X122.937 Y106.137 E.39969
G1 X122.586 Y105.952 E.01224
G1 X113.702 Y114.837 E.38779
G1 X113.623 Y114.38 E.01432
G1 X122.235 Y105.768 E.37589
G1 X121.884 Y105.583 E.01224
G1 X113.545 Y113.923 E.36399
G1 X113.466 Y113.466 E.01432
G1 X121.533 Y105.399 E.35209
G1 X121.182 Y105.214 E.01224
G1 X113.388 Y113.008 E.34019
M73 P18 R44
G1 X113.309 Y112.551 E.01432
G1 X120.831 Y105.03 E.32829
G1 X120.48 Y104.845 E.01224
G1 X113.231 Y112.094 E.31639
G1 X113.153 Y111.637 E.01432
G1 X120.129 Y104.66 E.30449
G1 X119.778 Y104.476 E.01224
G1 X113.074 Y111.18 E.29259
G1 X112.996 Y110.722 E.01432
G1 X119.427 Y104.291 E.28069
G1 X119.076 Y104.107 E.01224
G1 X112.917 Y110.265 E.26879
G1 X112.839 Y109.808 E.01432
G1 X118.725 Y103.922 E.25689
G1 X118.374 Y103.738 E.01224
G1 X112.761 Y109.351 E.24499
G1 X112.682 Y108.894 E.01432
G1 X118.023 Y103.553 E.23309
G1 X117.672 Y103.369 E.01224
G1 X112.604 Y108.436 E.22119
G1 X112.525 Y107.979 E.01432
G1 X117.321 Y103.184 E.20929
G1 X116.969 Y102.999 E.01224
G1 X112.447 Y107.522 E.19739
G1 X112.368 Y107.065 E.01432
G1 X116.618 Y102.815 E.18549
G1 X116.267 Y102.63 E.01224
G1 X112.29 Y106.608 E.17359
G1 X112.212 Y106.15 E.01432
G1 X115.916 Y102.446 E.16169
G1 X115.565 Y102.261 E.01224
G1 X112.133 Y105.693 E.14979
G1 X112.055 Y105.236 E.01432
G1 X115.214 Y102.077 E.13789
G1 X114.863 Y101.892 E.01224
G1 X111.976 Y104.779 E.12599
G1 X111.898 Y104.322 E.01432
G1 X114.512 Y101.707 E.1141
G1 X114.161 Y101.523 E.01224
G1 X111.82 Y103.864 E.1022
G1 X111.741 Y103.407 E.01432
G1 X113.81 Y101.338 E.0903
G1 X113.459 Y101.154 E.01224
G1 X111.663 Y102.95 E.0784
G1 X111.584 Y102.493 E.01432
G1 X113.108 Y100.969 E.0665
G1 X112.757 Y100.785 E.01224
G1 X111.506 Y102.036 E.0546
G1 X111.427 Y101.578 E.01432
G1 X112.406 Y100.6 E.0427
G1 X112.055 Y100.416 E.01224
G1 X111.349 Y101.121 E.0308
G1 X111.271 Y100.664 E.01432
G1 X111.704 Y100.231 E.0189
G1 X111.353 Y100.046 E.01224
G1 X111.045 Y100.354 E.01341
; WIPE_START
G1 X111.353 Y100.046 E-.16513
G1 X111.704 Y100.231 E-.15072
G1 X111.271 Y100.664 E-.23268
G1 X111.349 Y101.121 E-.17628
G1 X111.415 Y101.056 E-.0352
; WIPE_END
G1 E-.04 F2400
G1 X112.514 Y108.609 Z.8 F20000
G1 X114.001 Y118.823 Z.8
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X100.666 Y132.158 E.58201
; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X102.08 Y130.744 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z.6
G1 E.8 F2400
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.05 Y118.514 E.60062
G1 X142.002 Y118.826 F20000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42166
G1 F2400
G1 X155.185 Y132.008 E.57536
G1 X154.717 Y132.076 E.01459
G1 X130.254 Y107.613 E1.06771
G1 X130.605 Y107.429 E.01224
G1 X141.671 Y118.495 E.48298
G1 X141.75 Y118.038 E.01432
G1 X130.956 Y107.244 E.47109
G1 X131.307 Y107.06 E.01224
G1 X141.828 Y117.58 E.45919
G1 X141.906 Y117.123 E.01432
G1 X131.658 Y106.875 E.44729
G1 X132.009 Y106.691 E.01224
G1 X141.985 Y116.666 E.43539
G1 X142.063 Y116.209 E.01432
G1 X132.36 Y106.506 E.42349
G1 X132.712 Y106.321 E.01224
G1 X142.142 Y115.752 E.41159
G1 X142.22 Y115.294 E.01432
G1 X133.063 Y106.137 E.39969
G1 X133.414 Y105.952 E.01224
G1 X142.298 Y114.837 E.38779
G1 X142.377 Y114.38 E.01432
G1 X133.765 Y105.768 E.37589
G1 X134.116 Y105.583 E.01224
G1 X142.455 Y113.923 E.36399
G1 X142.534 Y113.466 E.01432
G1 X134.467 Y105.399 E.35209
G1 X134.818 Y105.214 E.01224
G1 X142.612 Y113.008 E.34019
G1 X142.691 Y112.551 E.01432
G1 X135.169 Y105.03 E.32829
G1 X135.52 Y104.845 E.01224
G1 X142.769 Y112.094 E.31639
G1 X142.847 Y111.637 E.01432
G1 X135.871 Y104.66 E.30449
G1 X136.222 Y104.476 E.01224
G1 X142.926 Y111.18 E.29259
G1 X143.004 Y110.722 E.01432
G1 X136.573 Y104.291 E.28069
G1 X136.924 Y104.107 E.01224
G1 X143.083 Y110.265 E.26879
G1 X143.161 Y109.808 E.01432
G1 X137.275 Y103.922 E.25689
G1 X137.626 Y103.738 E.01224
G1 X143.239 Y109.351 E.24499
G1 X143.318 Y108.894 E.01432
G1 X137.977 Y103.553 E.23309
G1 X138.328 Y103.369 E.01224
G1 X143.396 Y108.436 E.22119
G1 X143.475 Y107.979 E.01432
G1 X138.68 Y103.184 E.20929
G1 X139.031 Y102.999 E.01224
G1 X143.553 Y107.522 E.19739
G1 X143.632 Y107.065 E.01432
G1 X139.382 Y102.815 E.18549
G1 X139.733 Y102.63 E.01224
G1 X143.71 Y106.608 E.17359
G1 X143.788 Y106.15 E.01432
G1 X140.084 Y102.446 E.16169
G1 X140.435 Y102.261 E.01224
G1 X143.867 Y105.693 E.14979
G1 X143.945 Y105.236 E.01432
G1 X140.786 Y102.077 E.13789
G1 X141.137 Y101.892 E.01224
G1 X144.024 Y104.779 E.12599
G1 X144.102 Y104.322 E.01432
G1 X141.488 Y101.707 E.11409
G1 X141.839 Y101.523 E.01224
G1 X144.18 Y103.864 E.10219
G1 X144.259 Y103.407 E.01432
G1 X142.19 Y101.338 E.09029
G1 X142.541 Y101.154 E.01224
G1 X144.337 Y102.95 E.07839
G1 X144.416 Y102.493 E.01432
G1 X142.892 Y100.969 E.06649
G1 X143.243 Y100.785 E.01224
G1 X144.494 Y102.036 E.0546
G1 X144.573 Y101.578 E.01432
G1 X143.594 Y100.6 E.0427
G1 X143.945 Y100.416 E.01224
G1 X144.651 Y101.121 E.0308
G1 X144.729 Y100.664 E.01432
G1 X144.296 Y100.231 E.0189
G1 X144.647 Y100.046 E.01224
G1 X144.955 Y100.354 E.01341
; WIPE_START
M73 P19 R44
G1 X144.647 Y100.046 E-.16512
G1 X144.296 Y100.231 E-.15071
G1 X144.729 Y100.664 E-.23266
G1 X144.651 Y101.121 E-.17627
G1 X144.585 Y101.056 E-.03524
; WIPE_END
G1 E-.04 F2400
G1 X142.068 Y108.261 Z1 F20000
G1 X127.25 Y150.673 Z1
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X128.128 Y151.55 E.0383
G1 X128.305 Y151.192 E.01234
G1 X127.102 Y149.989 E.0525
G1 X126.58 Y148.931 E.0364
G1 X128.482 Y150.833 E.08301
G1 X128.659 Y150.474 E.01234
G1 X126.058 Y147.874 E.11351
G1 X125.536 Y146.816 E.0364
G1 X128.836 Y150.116 E.14402
G1 X129.013 Y149.757 E.01234
G1 X125.014 Y145.758 E.17453
G1 X124.492 Y144.701 E.0364
G1 X129.19 Y149.398 E.20503
G1 X129.367 Y149.04 E.01234
G1 X123.97 Y143.643 E.23554
G1 X123.448 Y142.586 E.0364
G1 X129.544 Y148.681 E.26604
G1 X129.721 Y148.323 E.01234
G1 X122.926 Y141.528 E.29655
G1 X122.404 Y140.471 E.0364
G1 X129.898 Y147.964 E.32705
G1 X130.075 Y147.605 E.01234
G1 X121.882 Y139.413 E.35756
G1 X121.36 Y138.356 E.0364
G1 X130.252 Y147.247 E.38806
G1 X130.429 Y146.888 E.01234
G1 X120.839 Y137.298 E.41857
G1 X120.317 Y136.24 E.0364
G1 X130.732 Y146.656 E.4546
; WIPE_START
G1 X129.318 Y145.242 E-.76
; WIPE_END
G1 E-.04 F2400
G1 X136.1 Y141.741 Z1 F20000
G1 X154.399 Y132.294 Z1
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X129.903 Y107.798 E1.06915
G1 X129.552 Y107.983 E.01224
G1 X153.782 Y132.212 E1.05753
G1 X153.314 Y132.28 E.01459
G1 X129.201 Y108.167 E1.05244
G1 X128.85 Y108.352 E.01224
G1 X152.846 Y132.348 E1.04735
G1 X152.379 Y132.416 E.01458
G1 X128.499 Y108.536 E1.04226
G1 X128.148 Y108.721 E.01224
G1 X151.911 Y132.484 E1.03717
G1 X151.443 Y132.552 E.01458
G1 X127.346 Y108.455 E1.05175
G1 X126.217 Y107.861 E.03938
G1 X150.976 Y132.62 E1.08063
G1 X150.508 Y132.688 E.01458
G1 X125.087 Y107.267 E1.10951
G1 X123.958 Y106.673 E.03938
G1 X150.04 Y132.756 E1.13839
G1 X149.573 Y132.824 E.01459
G1 X122.829 Y106.08 E1.16727
G1 X121.699 Y105.486 E.03938
G1 X149.105 Y132.892 E1.19615
G1 X148.637 Y132.96 E.01458
G1 X120.57 Y104.892 E1.22503
G1 X119.441 Y104.299 E.03938
G1 X148.17 Y133.028 E1.25391
G1 X147.702 Y133.096 E.01459
G1 X118.311 Y103.705 E1.28279
G1 X117.182 Y103.111 E.03938
G1 X147.234 Y133.164 E1.31168
G1 X146.767 Y133.231 E.01458
G1 X116.053 Y102.517 E1.34056
G1 X114.923 Y101.924 E.03938
G1 X146.299 Y133.299 E1.36944
G1 X145.831 Y133.367 E.01458
G1 X113.794 Y101.33 E1.39832
G1 X112.664 Y100.736 E.03938
G1 X145.364 Y133.435 E1.4272
G1 X144.896 Y133.503 E.01458
G1 X111.535 Y100.142 E1.45608
G1 X111.146 Y99.938 E.01356
G1 X111.219 Y100.362 E.01327
G1 X144.428 Y133.571 E1.44947
G1 X143.961 Y133.639 E.01459
G1 X111.33 Y101.008 E1.42422
G1 X111.441 Y101.655 E.02024
G1 X143.493 Y133.707 E1.39897
G1 X143.025 Y133.775 E.01458
G1 X111.551 Y102.301 E1.37371
G1 X111.662 Y102.948 E.02024
M73 P19 R43
G1 X142.558 Y133.843 E1.34846
G1 X142.09 Y133.911 E.01458
G1 X111.773 Y103.594 E1.32321
G1 X111.884 Y104.241 E.02024
G1 X141.622 Y133.979 E1.29796
G1 X141.155 Y134.047 E.01458
G1 X111.995 Y104.887 E1.27271
G1 X112.106 Y105.534 E.02024
G1 X140.687 Y134.115 E1.24746
G1 X140.219 Y134.183 E.01459
G1 X112.217 Y106.18 E1.22221
G1 X112.328 Y106.827 E.02024
G1 X139.752 Y134.251 E1.19695
G1 X139.284 Y134.319 E.01458
G1 X112.439 Y107.473 E1.1717
G1 X112.549 Y108.12 E.02024
G1 X138.816 Y134.387 E1.14645
G1 X138.349 Y134.455 E.01459
G1 X112.66 Y108.766 E1.1212
G1 X112.771 Y109.413 E.02024
G1 X137.881 Y134.523 E1.09595
G1 X137.413 Y134.591 E.01458
G1 X112.882 Y110.059 E1.0707
G1 X112.993 Y110.706 E.02024
G1 X136.946 Y134.659 E1.04545
G1 X136.478 Y134.727 E.01459
G1 X113.104 Y111.352 E1.02019
G1 X113.215 Y111.999 E.02024
G1 X136.269 Y135.053 E1.00624
G1 X136.092 Y135.412 E.01234
G1 X113.326 Y112.645 E.99368
G1 X113.437 Y113.292 E.02024
G1 X135.915 Y135.771 E.98111
G1 X135.738 Y136.129 E.01234
G1 X113.547 Y113.938 E.96855
G1 X113.658 Y114.585 E.02024
G1 X135.561 Y136.488 E.95598
G1 X135.384 Y136.846 E.01234
G1 X113.769 Y115.231 E.94342
G1 X113.88 Y115.878 E.02024
G1 X135.207 Y137.205 E.93085
G1 X135.03 Y137.564 E.01234
G1 X113.991 Y116.524 E.91829
G1 X114.102 Y117.171 E.02024
G1 X134.853 Y137.922 E.90572
G1 X134.676 Y138.281 E.01234
G1 X114.213 Y117.817 E.89316
G1 X114.324 Y118.464 E.02024
G1 X134.499 Y138.64 E.8806
M73 P20 R43
G1 X134.322 Y138.998 E.01234
G1 X114.195 Y118.871 E.87849
G1 X113.924 Y119.135 E.01169
G1 X134.145 Y139.357 E.8826
G1 X133.968 Y139.716 E.01234
G1 X113.652 Y119.4 E.88672
G1 X113.381 Y119.664 E.01169
G1 X133.791 Y140.074 E.89083
G1 X133.614 Y140.433 E.01234
G1 X113.11 Y119.928 E.89494
G1 X112.839 Y120.193 E.01169
G1 X133.437 Y140.791 E.89906
G1 X133.26 Y141.15 E.01234
G1 X112.567 Y120.457 E.90317
G1 X112.296 Y120.721 E.01169
G1 X133.083 Y141.509 E.90728
G1 X132.906 Y141.867 E.01234
G1 X112.025 Y120.986 E.91139
G1 X111.754 Y121.25 E.01169
G1 X132.729 Y142.226 E.91551
G1 X132.552 Y142.585 E.01234
G1 X111.483 Y121.515 E.91962
G1 X111.211 Y121.779 E.01169
G1 X132.375 Y142.943 E.92373
G1 X132.198 Y143.302 E.01234
G1 X110.94 Y122.043 E.92785
G1 X110.669 Y122.308 E.01169
G1 X132.021 Y143.66 E.93196
G1 X131.844 Y144.019 E.01234
G1 X110.398 Y122.572 E.93607
G1 X110.126 Y122.837 E.01169
G1 X131.667 Y144.378 E.94019
G1 X131.49 Y144.736 E.01234
G1 X109.855 Y123.101 E.9443
G1 X109.584 Y123.365 E.01169
G1 X131.314 Y145.095 E.94841
G1 X131.137 Y145.454 E.01234
G1 X109.313 Y123.63 E.95253
G1 X109.041 Y123.894 E.01169
G1 X130.96 Y145.812 E.95664
G1 X130.783 Y146.171 E.01234
G1 X108.77 Y124.158 E.96075
G1 X108.499 Y124.423 E.01169
G1 X118.68 Y134.604 E.44438
G1 X118.054 Y134.513 E.01954
G1 X108.228 Y124.687 E.42886
G1 X107.957 Y124.952 E.01169
G1 X117.427 Y134.422 E.41335
G1 X116.8 Y134.331 E.01954
G1 X107.685 Y125.216 E.39784
G1 X107.414 Y125.48 E.01169
G1 X116.174 Y134.24 E.38232
G1 X115.547 Y134.149 E.01954
G1 X107.143 Y125.745 E.36681
G1 X106.872 Y126.009 E.01169
G1 X114.92 Y134.058 E.35129
G1 X114.294 Y133.967 E.01954
G1 X106.6 Y126.274 E.33578
G1 X106.329 Y126.538 E.01169
G1 X113.667 Y133.876 E.32027
G1 X113.04 Y133.785 E.01954
G1 X106.058 Y126.802 E.30475
G1 X105.787 Y127.067 E.01169
G1 X112.414 Y133.694 E.28924
G1 X111.787 Y133.603 E.01954
G1 X105.515 Y127.331 E.27372
G1 X105.244 Y127.595 E.01169
G1 X111.16 Y133.511 E.25821
G1 X110.533 Y133.42 E.01954
G1 X104.973 Y127.86 E.2427
G1 X104.702 Y128.124 E.01169
G1 X109.907 Y133.329 E.22718
G1 X109.28 Y133.238 E.01954
G1 X104.43 Y128.389 E.21167
G1 X104.159 Y128.653 E.01169
G1 X108.653 Y133.147 E.19615
G1 X108.027 Y133.056 E.01954
G1 X103.888 Y128.917 E.18064
M73 P21 R43
G1 X103.617 Y129.182 E.01169
G1 X107.4 Y132.965 E.16513
G1 X106.773 Y132.874 E.01954
G1 X103.346 Y129.446 E.14961
G1 X103.074 Y129.711 E.01169
G1 X106.147 Y132.783 E.1341
M73 P21 R42
G1 X105.52 Y132.692 E.01954
G1 X102.803 Y129.975 E.11858
G1 X102.532 Y130.239 E.01169
G1 X104.893 Y132.601 E.10307
G1 X104.267 Y132.51 E.01954
G1 X102.261 Y130.504 E.08756
G1 X101.989 Y130.768 E.01169
G1 X103.64 Y132.419 E.07204
G1 X103.013 Y132.328 E.01954
G1 X101.718 Y131.033 E.05653
G1 X101.447 Y131.297 E.01169
G1 X102.387 Y132.237 E.04101
G1 X101.76 Y132.146 E.01954
G1 X101.176 Y131.561 E.0255
G1 X100.904 Y131.826 E.01169
G1 X101.334 Y132.255 E.01874
; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X100.904 Y131.826 E-.23077
G1 X101.176 Y131.561 E-.14394
G1 X101.76 Y132.146 E-.31397
G1 X101.946 Y132.173 E-.07133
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z.8
G1 E.8 F2400
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.05 Y118.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z1
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.05 Y118.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z1.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60247
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.05 Y118.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z1.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.05 Y118.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z1.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.05 Y118.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z1.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.05 Y118.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60247
G1 X128 Y108.373 E.60247
G1 X145.355 Y99.249 E.60246
G1 X142.05 Y118.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
M73 P22 R42
G1 Z2.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.05 Y118.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 2.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z2.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.05 Y118.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 2.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z2.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.342 Y99.32 E.00223
G1 X142.05 Y118.514 E.59839
; CHANGE_LAYER
; Z_HEIGHT: 2.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z2.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.336 Y99.359 E.00345
G1 X142.05 Y118.514 E.59717
; CHANGE_LAYER
; Z_HEIGHT: 3
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z3
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.329 Y99.399 E.00468
G1 X142.05 Y118.514 E.59594
; CHANGE_LAYER
; Z_HEIGHT: 3.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z3.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
M73 P22 R41
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.322 Y99.438 E.0059
G1 X142.05 Y118.514 E.59472
; CHANGE_LAYER
; Z_HEIGHT: 3.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z3.4
M73 P23 R41
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.05 Y118.514 E.60062
; CHANGE_LAYER
; Z_HEIGHT: 3.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z3.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.309 Y99.516 E.00835
G1 X142.05 Y118.514 E.59227
; CHANGE_LAYER
; Z_HEIGHT: 3.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z3.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.302 Y99.556 E.00958
G1 X142.05 Y118.514 E.59105
; CHANGE_LAYER
; Z_HEIGHT: 4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.295 Y99.595 E.0108
G1 X142.05 Y118.514 E.58982
; CHANGE_LAYER
; Z_HEIGHT: 4.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z4.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.289 Y99.634 E.01202
G1 X142.05 Y118.514 E.5886
; CHANGE_LAYER
; Z_HEIGHT: 4.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z4.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.282 Y99.674 E.01325
G1 X142.05 Y118.514 E.58737
; CHANGE_LAYER
; Z_HEIGHT: 4.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z4.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
M73 P24 R41
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.275 Y99.713 E.01447
G1 X142.05 Y118.514 E.58615
; CHANGE_LAYER
; Z_HEIGHT: 4.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z4.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.268 Y99.752 E.0157
G1 X142.05 Y118.514 E.58492
; CHANGE_LAYER
; Z_HEIGHT: 5
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z5
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.262 Y99.791 E.01692
G1 X142.05 Y118.514 E.5837
; CHANGE_LAYER
; Z_HEIGHT: 5.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z5.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.255 Y99.831 E.01815
G1 X142.05 Y118.514 E.58248
; CHANGE_LAYER
; Z_HEIGHT: 5.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z5.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.248 Y99.87 E.01937
G1 X142.05 Y118.514 E.58125
; CHANGE_LAYER
; Z_HEIGHT: 5.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z5.6
M73 P24 R40
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.241 Y99.909 E.02059
G1 X142.05 Y118.514 E.58003
; CHANGE_LAYER
; Z_HEIGHT: 5.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z5.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.235 Y99.948 E.02182
G1 X142.05 Y118.514 E.5788
; CHANGE_LAYER
; Z_HEIGHT: 6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 30/500
; update layer progress
M73 L30
M991 S0 P29 ;notify layer change
G17
M73 P25 R40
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.228 Y99.988 E.02304
G1 X142.05 Y118.514 E.57758
; CHANGE_LAYER
; Z_HEIGHT: 6.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z6.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.221 Y100.027 E.02427
G1 X142.05 Y118.514 E.57635
; CHANGE_LAYER
; Z_HEIGHT: 6.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z6.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.214 Y100.066 E.02549
G1 X142.05 Y118.514 E.57513
; CHANGE_LAYER
; Z_HEIGHT: 6.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z6.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.208 Y100.106 E.02672
G1 X142.05 Y118.514 E.57391
; CHANGE_LAYER
; Z_HEIGHT: 6.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z6.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.201 Y100.145 E.02794
G1 X142.05 Y118.514 E.57268
; CHANGE_LAYER
; Z_HEIGHT: 7
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z7
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.194 Y100.184 E.02916
G1 X142.05 Y118.514 E.57146
; CHANGE_LAYER
; Z_HEIGHT: 7.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z7.2
G1 E.8 F2400
M73 P26 R40
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.187 Y100.223 E.03039
G1 X142.05 Y118.514 E.57023
; CHANGE_LAYER
; Z_HEIGHT: 7.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z7.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.181 Y100.263 E.03161
G1 X142.05 Y118.514 E.56901
; CHANGE_LAYER
; Z_HEIGHT: 7.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z7.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.174 Y100.302 E.03284
G1 X142.05 Y118.514 E.56778
; CHANGE_LAYER
; Z_HEIGHT: 7.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z7.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.167 Y100.341 E.03406
G1 X142.05 Y118.514 E.56656
; CHANGE_LAYER
; Z_HEIGHT: 8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 40/500
; update layer progress
M73 L40
M991 S0 P39 ;notify layer change
G17
M73 P26 R39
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.161 Y100.38 E.03529
G1 X142.05 Y118.514 E.56534
; CHANGE_LAYER
; Z_HEIGHT: 8.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z8.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.154 Y100.42 E.03651
G1 X142.05 Y118.514 E.56411
; CHANGE_LAYER
; Z_HEIGHT: 8.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z8.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
M73 P27 R39
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.147 Y100.459 E.03773
G1 X142.05 Y118.514 E.56289
; CHANGE_LAYER
; Z_HEIGHT: 8.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z8.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.14 Y100.498 E.03896
G1 X142.05 Y118.514 E.56166
; CHANGE_LAYER
; Z_HEIGHT: 8.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z8.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.134 Y100.538 E.04018
G1 X142.05 Y118.514 E.56044
; CHANGE_LAYER
; Z_HEIGHT: 9
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z9
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.127 Y100.577 E.04141
G1 X142.05 Y118.514 E.55921
; CHANGE_LAYER
; Z_HEIGHT: 9.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z9.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.12 Y100.616 E.04263
G1 X142.05 Y118.514 E.55799
; CHANGE_LAYER
; Z_HEIGHT: 9.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z9.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.113 Y100.655 E.04386
G1 X142.05 Y118.514 E.55677
; CHANGE_LAYER
; Z_HEIGHT: 9.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z9.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.107 Y100.695 E.04508
G1 X142.05 Y118.514 E.55554
; CHANGE_LAYER
; Z_HEIGHT: 9.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
M73 P28 R39
G1 X142.04 Y118.573
G1 Z9.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.1 Y100.734 E.0463
G1 X142.05 Y118.514 E.55432
; CHANGE_LAYER
; Z_HEIGHT: 10
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z10
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.093 Y100.773 E.04753
G1 X142.05 Y118.514 E.55309
; CHANGE_LAYER
; Z_HEIGHT: 10.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z10.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
M73 P28 R38
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.086 Y100.812 E.04875
G1 X142.05 Y118.514 E.55187
; CHANGE_LAYER
; Z_HEIGHT: 10.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z10.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.08 Y100.852 E.04998
G1 X142.05 Y118.514 E.55064
; CHANGE_LAYER
; Z_HEIGHT: 10.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z10.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.073 Y100.891 E.0512
G1 X142.05 Y118.514 E.54942
; CHANGE_LAYER
; Z_HEIGHT: 10.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z10.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.066 Y100.93 E.05243
G1 X142.05 Y118.514 E.5482
; CHANGE_LAYER
; Z_HEIGHT: 11
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z11
G1 E.8 F2400
G1 F2400
M73 P29 R38
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.06 Y100.969 E.05365
G1 X142.05 Y118.514 E.54697
; CHANGE_LAYER
; Z_HEIGHT: 11.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z11.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.053 Y101.009 E.05487
G1 X142.05 Y118.514 E.54575
; CHANGE_LAYER
; Z_HEIGHT: 11.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z11.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.046 Y101.048 E.0561
G1 X142.05 Y118.514 E.54452
; CHANGE_LAYER
; Z_HEIGHT: 11.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z11.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.039 Y101.087 E.05732
G1 X142.05 Y118.514 E.5433
; CHANGE_LAYER
; Z_HEIGHT: 11.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z11.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.033 Y101.127 E.05855
G1 X142.05 Y118.514 E.54207
; CHANGE_LAYER
; Z_HEIGHT: 12
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z12
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.026 Y101.166 E.05977
G1 X142.05 Y118.514 E.54085
; CHANGE_LAYER
; Z_HEIGHT: 12.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z12.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
M73 P30 R38
G1 X145.355 Y99.249 E.60246
G1 X145.019 Y101.205 E.061
G1 X142.05 Y118.514 E.53963
; CHANGE_LAYER
; Z_HEIGHT: 12.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z12.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.012 Y101.244 E.06222
G1 X142.05 Y118.514 E.5384
; CHANGE_LAYER
; Z_HEIGHT: 12.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z12.6
G1 E.8 F2400
M73 P30 R37
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X145.006 Y101.284 E.06344
G1 X142.05 Y118.514 E.53718
; CHANGE_LAYER
; Z_HEIGHT: 12.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z12.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.999 Y101.323 E.06467
G1 X142.05 Y118.514 E.53595
; CHANGE_LAYER
; Z_HEIGHT: 13
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z13
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.992 Y101.362 E.06589
G1 X142.05 Y118.514 E.53473
; CHANGE_LAYER
; Z_HEIGHT: 13.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z13.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.985 Y101.401 E.06712
G1 X142.05 Y118.514 E.5335
; CHANGE_LAYER
; Z_HEIGHT: 13.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z13.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.979 Y101.441 E.06834
G1 X142.05 Y118.514 E.53228
; CHANGE_LAYER
; Z_HEIGHT: 13.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
M73 P31 R37
G1 Z13.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.972 Y101.48 E.06957
G1 X142.05 Y118.514 E.53106
; CHANGE_LAYER
; Z_HEIGHT: 13.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z13.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.965 Y101.519 E.07079
G1 X142.05 Y118.514 E.52983
; CHANGE_LAYER
; Z_HEIGHT: 14
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z14
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.958 Y101.559 E.07201
G1 X142.05 Y118.514 E.52861
; CHANGE_LAYER
; Z_HEIGHT: 14.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z14.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.952 Y101.598 E.07324
G1 X142.05 Y118.514 E.52738
; CHANGE_LAYER
; Z_HEIGHT: 14.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z14.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.945 Y101.637 E.07446
G1 X142.05 Y118.514 E.52616
; CHANGE_LAYER
; Z_HEIGHT: 14.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z14.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.938 Y101.676 E.07569
G1 X142.05 Y118.514 E.52493
; CHANGE_LAYER
; Z_HEIGHT: 14.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z14.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
M73 P32 R37
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.932 Y101.716 E.07691
G1 X142.05 Y118.514 E.52371
; CHANGE_LAYER
; Z_HEIGHT: 15
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
M73 P32 R36
G1 X142.04 Y118.573
G1 Z15
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.925 Y101.755 E.07814
G1 X142.05 Y118.514 E.52249
; CHANGE_LAYER
; Z_HEIGHT: 15.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z15.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.918 Y101.794 E.07936
G1 X142.05 Y118.514 E.52126
; CHANGE_LAYER
; Z_HEIGHT: 15.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z15.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.911 Y101.833 E.08058
G1 X142.05 Y118.514 E.52004
; CHANGE_LAYER
; Z_HEIGHT: 15.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z15.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.905 Y101.873 E.08181
G1 X142.05 Y118.514 E.51881
; CHANGE_LAYER
; Z_HEIGHT: 15.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z15.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.898 Y101.912 E.08303
G1 X142.05 Y118.514 E.51759
; CHANGE_LAYER
; Z_HEIGHT: 16
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z16
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.891 Y101.951 E.08426
G1 X142.05 Y118.514 E.51636
; CHANGE_LAYER
; Z_HEIGHT: 16.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
M73 P33 R36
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z16.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.884 Y101.991 E.08548
G1 X142.05 Y118.514 E.51514
; CHANGE_LAYER
; Z_HEIGHT: 16.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z16.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.878 Y102.03 E.08671
G1 X142.05 Y118.514 E.51392
; CHANGE_LAYER
; Z_HEIGHT: 16.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z16.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.871 Y102.069 E.08793
G1 X142.05 Y118.514 E.51269
; CHANGE_LAYER
; Z_HEIGHT: 16.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z16.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.864 Y102.108 E.08915
G1 X142.05 Y118.514 E.51147
; CHANGE_LAYER
; Z_HEIGHT: 17
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z17
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.857 Y102.148 E.09038
G1 X142.05 Y118.514 E.51024
; CHANGE_LAYER
; Z_HEIGHT: 17.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z17.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
M73 P33 R35
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.851 Y102.187 E.0916
G1 X142.05 Y118.514 E.50902
; CHANGE_LAYER
; Z_HEIGHT: 17.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z17.4
M73 P34 R35
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.844 Y102.226 E.09283
G1 X142.05 Y118.514 E.50779
; CHANGE_LAYER
; Z_HEIGHT: 17.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z17.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.837 Y102.265 E.09405
G1 X142.05 Y118.514 E.50657
; CHANGE_LAYER
; Z_HEIGHT: 17.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z17.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.831 Y102.305 E.09528
G1 X142.05 Y118.514 E.50535
; CHANGE_LAYER
; Z_HEIGHT: 18
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z18
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.824 Y102.344 E.0965
G1 X142.05 Y118.514 E.50412
; CHANGE_LAYER
; Z_HEIGHT: 18.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z18.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.817 Y102.383 E.09772
G1 X142.05 Y118.514 E.5029
; CHANGE_LAYER
; Z_HEIGHT: 18.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z18.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.81 Y102.423 E.09895
G1 X142.05 Y118.514 E.50167
; CHANGE_LAYER
; Z_HEIGHT: 18.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z18.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
M73 P35 R35
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.804 Y102.462 E.10017
G1 X142.05 Y118.514 E.50045
; CHANGE_LAYER
; Z_HEIGHT: 18.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z18.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.797 Y102.501 E.1014
G1 X142.05 Y118.514 E.49922
; CHANGE_LAYER
; Z_HEIGHT: 19
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z19
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.79 Y102.54 E.10262
G1 X142.05 Y118.514 E.498
; CHANGE_LAYER
; Z_HEIGHT: 19.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z19.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.783 Y102.58 E.10385
G1 X142.05 Y118.514 E.49678
; CHANGE_LAYER
; Z_HEIGHT: 19.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z19.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.777 Y102.619 E.10507
G1 X142.05 Y118.514 E.49555
; CHANGE_LAYER
; Z_HEIGHT: 19.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z19.6
G1 E.8 F2400
G1 F2400
M73 P35 R34
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.77 Y102.658 E.10629
G1 X142.05 Y118.514 E.49433
; CHANGE_LAYER
; Z_HEIGHT: 19.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z19.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.763 Y102.697 E.10752
G1 X142.05 Y118.514 E.4931
; CHANGE_LAYER
; Z_HEIGHT: 20
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 100/500
; update layer progress
M73 L100
M991 S0 P99 ;notify layer change
G17
M73 P36 R34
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z20
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.756 Y102.737 E.10874
G1 X142.05 Y118.514 E.49188
; CHANGE_LAYER
; Z_HEIGHT: 20.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z20.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.75 Y102.776 E.10997
G1 X142.05 Y118.514 E.49065
; CHANGE_LAYER
; Z_HEIGHT: 20.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z20.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.743 Y102.815 E.11119
G1 X142.05 Y118.514 E.48943
; CHANGE_LAYER
; Z_HEIGHT: 20.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z20.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.736 Y102.854 E.11242
G1 X142.05 Y118.514 E.48821
; CHANGE_LAYER
; Z_HEIGHT: 20.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z20.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.729 Y102.894 E.11364
G1 X142.05 Y118.514 E.48698
; CHANGE_LAYER
; Z_HEIGHT: 21
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z21
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.723 Y102.933 E.11486
G1 X142.05 Y118.514 E.48576
; CHANGE_LAYER
; Z_HEIGHT: 21.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z21.2
G1 E.8 F2400
M73 P37 R34
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.716 Y102.972 E.11609
G1 X142.05 Y118.514 E.48453
; CHANGE_LAYER
; Z_HEIGHT: 21.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z21.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.709 Y103.012 E.11731
G1 X142.05 Y118.514 E.48331
; CHANGE_LAYER
; Z_HEIGHT: 21.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z21.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.703 Y103.051 E.11854
G1 X142.05 Y118.514 E.48208
; CHANGE_LAYER
; Z_HEIGHT: 21.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z21.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.696 Y103.09 E.11976
G1 X142.05 Y118.514 E.48086
; CHANGE_LAYER
; Z_HEIGHT: 22
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
M73 P37 R33
G1 X142.04 Y118.573
G1 Z22
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.689 Y103.129 E.12099
G1 X142.05 Y118.514 E.47964
; CHANGE_LAYER
; Z_HEIGHT: 22.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z22.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.682 Y103.169 E.12221
G1 X142.05 Y118.514 E.47841
; CHANGE_LAYER
; Z_HEIGHT: 22.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z22.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
M73 P38 R33
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.676 Y103.208 E.12343
G1 X142.05 Y118.514 E.47719
; CHANGE_LAYER
; Z_HEIGHT: 22.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z22.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.669 Y103.247 E.12466
G1 X142.05 Y118.514 E.47596
; CHANGE_LAYER
; Z_HEIGHT: 22.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z22.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.662 Y103.286 E.12588
G1 X142.05 Y118.514 E.47474
; CHANGE_LAYER
; Z_HEIGHT: 23
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z23
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.655 Y103.326 E.12711
G1 X142.05 Y118.514 E.47351
; CHANGE_LAYER
; Z_HEIGHT: 23.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z23.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.649 Y103.365 E.12833
G1 X142.05 Y118.514 E.47229
; CHANGE_LAYER
; Z_HEIGHT: 23.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z23.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.642 Y103.404 E.12956
G1 X142.05 Y118.514 E.47107
; CHANGE_LAYER
; Z_HEIGHT: 23.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z23.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.635 Y103.444 E.13078
G1 X142.05 Y118.514 E.46984
; CHANGE_LAYER
; Z_HEIGHT: 23.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
M73 P39 R33
G1 X142.04 Y118.573
G1 Z23.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.628 Y103.483 E.132
G1 X142.05 Y118.514 E.46862
; CHANGE_LAYER
; Z_HEIGHT: 24
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z24
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.622 Y103.522 E.13323
G1 X142.05 Y118.514 E.46739
; CHANGE_LAYER
; Z_HEIGHT: 24.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z24.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
M73 P39 R32
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.615 Y103.561 E.13445
G1 X142.05 Y118.514 E.46617
; CHANGE_LAYER
; Z_HEIGHT: 24.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z24.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.608 Y103.601 E.13568
G1 X142.05 Y118.514 E.46494
; CHANGE_LAYER
; Z_HEIGHT: 24.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z24.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.602 Y103.64 E.1369
G1 X142.05 Y118.514 E.46372
; CHANGE_LAYER
; Z_HEIGHT: 24.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z24.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.595 Y103.679 E.13813
G1 X142.05 Y118.514 E.4625
; CHANGE_LAYER
; Z_HEIGHT: 25
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z25
G1 E.8 F2400
G1 F2400
M73 P40 R32
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.588 Y103.718 E.13935
G1 X142.05 Y118.514 E.46127
; CHANGE_LAYER
; Z_HEIGHT: 25.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z25.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.581 Y103.758 E.14057
G1 X142.05 Y118.514 E.46005
; CHANGE_LAYER
; Z_HEIGHT: 25.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z25.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.575 Y103.797 E.1418
G1 X142.05 Y118.514 E.45882
; CHANGE_LAYER
; Z_HEIGHT: 25.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z25.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.568 Y103.836 E.14302
G1 X142.05 Y118.514 E.4576
; CHANGE_LAYER
; Z_HEIGHT: 25.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z25.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.561 Y103.876 E.14425
G1 X142.05 Y118.514 E.45637
; CHANGE_LAYER
; Z_HEIGHT: 26
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z26
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.554 Y103.915 E.14547
G1 X142.05 Y118.514 E.45515
; CHANGE_LAYER
; Z_HEIGHT: 26.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z26.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.548 Y103.954 E.1467
G1 X142.05 Y118.514 E.45393
; CHANGE_LAYER
; Z_HEIGHT: 26.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
M73 P41 R32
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z26.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.541 Y103.993 E.14792
G1 X142.05 Y118.514 E.4527
; CHANGE_LAYER
; Z_HEIGHT: 26.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z26.6
G1 E.8 F2400
G1 F2400
M73 P41 R31
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.534 Y104.033 E.14914
G1 X142.05 Y118.514 E.45148
; CHANGE_LAYER
; Z_HEIGHT: 26.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z26.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.527 Y104.072 E.15037
G1 X142.05 Y118.514 E.45025
; CHANGE_LAYER
; Z_HEIGHT: 27
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z27
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.521 Y104.111 E.15159
G1 X142.05 Y118.514 E.44903
; CHANGE_LAYER
; Z_HEIGHT: 27.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z27.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.514 Y104.15 E.15282
G1 X142.05 Y118.514 E.4478
; CHANGE_LAYER
; Z_HEIGHT: 27.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z27.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.507 Y104.19 E.15404
G1 X142.05 Y118.514 E.44658
; CHANGE_LAYER
; Z_HEIGHT: 27.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
M73 P42 R31
G1 Z27.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.5 Y104.229 E.15527
G1 X142.05 Y118.514 E.44536
; CHANGE_LAYER
; Z_HEIGHT: 27.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z27.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.494 Y104.268 E.15649
G1 X142.05 Y118.514 E.44413
; CHANGE_LAYER
; Z_HEIGHT: 28
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z28
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.487 Y104.307 E.15771
G1 X142.05 Y118.514 E.44291
; CHANGE_LAYER
; Z_HEIGHT: 28.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z28.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.48 Y104.347 E.15894
G1 X142.05 Y118.514 E.44168
; CHANGE_LAYER
; Z_HEIGHT: 28.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z28.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.474 Y104.386 E.16016
G1 X142.05 Y118.514 E.44046
; CHANGE_LAYER
; Z_HEIGHT: 28.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z28.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.467 Y104.425 E.16139
G1 X142.05 Y118.514 E.43923
; CHANGE_LAYER
; Z_HEIGHT: 28.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z28.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
M73 P43 R31
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.46 Y104.465 E.16261
G1 X142.05 Y118.514 E.43801
; CHANGE_LAYER
; Z_HEIGHT: 29
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
M73 P43 R30
G1 Z29
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.453 Y104.504 E.16384
G1 X142.05 Y118.514 E.43679
; CHANGE_LAYER
; Z_HEIGHT: 29.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z29.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.447 Y104.543 E.16506
G1 X142.05 Y118.514 E.43556
; CHANGE_LAYER
; Z_HEIGHT: 29.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z29.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.44 Y104.582 E.16628
G1 X142.05 Y118.514 E.43434
; CHANGE_LAYER
; Z_HEIGHT: 29.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z29.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.433 Y104.622 E.16751
G1 X142.05 Y118.514 E.43311
; CHANGE_LAYER
; Z_HEIGHT: 29.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z29.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.426 Y104.661 E.16873
G1 X142.05 Y118.514 E.43189
; CHANGE_LAYER
; Z_HEIGHT: 30
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z30
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.42 Y104.7 E.16996
G1 X142.05 Y118.514 E.43066
; CHANGE_LAYER
; Z_HEIGHT: 30.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 151/500
; update layer progress
M73 L151
M991 S0 P150 ;notify layer change
G17
M73 P44 R30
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z30.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.413 Y104.739 E.17118
G1 X142.05 Y118.514 E.42944
; CHANGE_LAYER
; Z_HEIGHT: 30.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z30.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.406 Y104.779 E.17241
G1 X142.05 Y118.514 E.42821
; CHANGE_LAYER
; Z_HEIGHT: 30.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z30.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.399 Y104.818 E.17363
G1 X142.05 Y118.514 E.42699
; CHANGE_LAYER
; Z_HEIGHT: 30.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z30.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.393 Y104.857 E.17485
G1 X142.05 Y118.514 E.42577
; CHANGE_LAYER
; Z_HEIGHT: 31
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z31
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.386 Y104.897 E.17608
G1 X142.05 Y118.514 E.42454
; CHANGE_LAYER
; Z_HEIGHT: 31.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z31.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.379 Y104.936 E.1773
G1 X142.05 Y118.514 E.42332
; CHANGE_LAYER
; Z_HEIGHT: 31.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
M73 P44 R29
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z31.4
M73 P45 R29
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.373 Y104.975 E.17853
G1 X142.05 Y118.514 E.42209
; CHANGE_LAYER
; Z_HEIGHT: 31.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z31.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.366 Y105.014 E.17975
G1 X142.05 Y118.514 E.42087
; CHANGE_LAYER
; Z_HEIGHT: 31.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z31.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.359 Y105.054 E.18098
G1 X142.05 Y118.514 E.41964
; CHANGE_LAYER
; Z_HEIGHT: 32
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z32
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.352 Y105.093 E.1822
G1 X142.05 Y118.514 E.41842
; CHANGE_LAYER
; Z_HEIGHT: 32.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z32.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.346 Y105.132 E.18342
G1 X142.05 Y118.514 E.4172
; CHANGE_LAYER
; Z_HEIGHT: 32.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z32.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.339 Y105.171 E.18465
G1 X142.05 Y118.514 E.41597
; CHANGE_LAYER
; Z_HEIGHT: 32.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z32.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
M73 P46 R29
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.332 Y105.211 E.18587
G1 X142.05 Y118.514 E.41475
; CHANGE_LAYER
; Z_HEIGHT: 32.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z32.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.325 Y105.25 E.1871
G1 X142.05 Y118.514 E.41352
; CHANGE_LAYER
; Z_HEIGHT: 33
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z33
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.319 Y105.289 E.18832
G1 X142.05 Y118.514 E.4123
; CHANGE_LAYER
; Z_HEIGHT: 33.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z33.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.312 Y105.329 E.18955
G1 X142.05 Y118.514 E.41108
; CHANGE_LAYER
; Z_HEIGHT: 33.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z33.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.305 Y105.368 E.19077
G1 X142.05 Y118.514 E.40985
; CHANGE_LAYER
; Z_HEIGHT: 33.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z33.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
M73 P46 R28
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.298 Y105.407 E.19199
G1 X142.05 Y118.514 E.40863
; CHANGE_LAYER
; Z_HEIGHT: 33.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z33.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.292 Y105.446 E.19322
G1 X142.05 Y118.514 E.4074
; CHANGE_LAYER
; Z_HEIGHT: 34
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
M73 P47 R28
G1 X142.04 Y118.573
G1 Z34
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.285 Y105.486 E.19444
G1 X142.05 Y118.514 E.40618
; CHANGE_LAYER
; Z_HEIGHT: 34.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z34.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.278 Y105.525 E.19567
G1 X142.05 Y118.514 E.40495
; CHANGE_LAYER
; Z_HEIGHT: 34.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z34.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.271 Y105.564 E.19689
G1 X142.05 Y118.514 E.40373
; CHANGE_LAYER
; Z_HEIGHT: 34.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z34.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.265 Y105.603 E.19812
G1 X142.05 Y118.514 E.4025
; CHANGE_LAYER
; Z_HEIGHT: 34.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 174/500
; update layer progress
M73 L174
M991 S0 P173 ;notify layer change
G17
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z34.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.258 Y105.643 E.19934
G1 X142.05 Y118.514 E.40128
; CHANGE_LAYER
; Z_HEIGHT: 35
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z35
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.251 Y105.682 E.20056
G1 X142.05 Y118.514 E.40006
; CHANGE_LAYER
; Z_HEIGHT: 35.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z35.2
G1 E.8 F2400
M73 P48 R28
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.245 Y105.721 E.20179
G1 X142.05 Y118.514 E.39883
; CHANGE_LAYER
; Z_HEIGHT: 35.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z35.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.238 Y105.76 E.20301
G1 X142.05 Y118.514 E.39761
; CHANGE_LAYER
; Z_HEIGHT: 35.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z35.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.231 Y105.8 E.20424
G1 X142.05 Y118.514 E.39638
; CHANGE_LAYER
; Z_HEIGHT: 35.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z35.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.224 Y105.839 E.20546
G1 X142.05 Y118.514 E.39516
; CHANGE_LAYER
; Z_HEIGHT: 36
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z36
M73 P48 R27
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.218 Y105.878 E.20669
G1 X142.05 Y118.514 E.39393
; CHANGE_LAYER
; Z_HEIGHT: 36.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z36.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.211 Y105.918 E.20791
G1 X142.05 Y118.514 E.39271
; CHANGE_LAYER
; Z_HEIGHT: 36.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z36.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
M73 P49 R27
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.204 Y105.957 E.20913
G1 X142.05 Y118.514 E.39149
; CHANGE_LAYER
; Z_HEIGHT: 36.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z36.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.197 Y105.996 E.21036
G1 X142.05 Y118.514 E.39026
; CHANGE_LAYER
; Z_HEIGHT: 36.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z36.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.191 Y106.035 E.21158
G1 X142.05 Y118.514 E.38904
; CHANGE_LAYER
; Z_HEIGHT: 37
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z37
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.184 Y106.075 E.21281
G1 X142.05 Y118.514 E.38781
; CHANGE_LAYER
; Z_HEIGHT: 37.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z37.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.177 Y106.114 E.21403
G1 X142.05 Y118.514 E.38659
; CHANGE_LAYER
; Z_HEIGHT: 37.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z37.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.17 Y106.153 E.21526
G1 X142.05 Y118.514 E.38536
; CHANGE_LAYER
; Z_HEIGHT: 37.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z37.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.164 Y106.192 E.21648
G1 X142.05 Y118.514 E.38414
; CHANGE_LAYER
; Z_HEIGHT: 37.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
M73 P50 R27
G1 Z37.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.157 Y106.232 E.21771
G1 X142.05 Y118.514 E.38292
; CHANGE_LAYER
; Z_HEIGHT: 38
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z38
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.15 Y106.271 E.21893
G1 X142.05 Y118.514 E.38169
; CHANGE_LAYER
; Z_HEIGHT: 38.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z38.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.143 Y106.31 E.22015
G1 X142.05 Y118.514 E.38047
; CHANGE_LAYER
; Z_HEIGHT: 38.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 192/500
; update layer progress
M73 L192
M991 S0 P191 ;notify layer change
G17
M73 P50 R26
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z38.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.137 Y106.35 E.22138
G1 X142.05 Y118.514 E.37924
; CHANGE_LAYER
; Z_HEIGHT: 38.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z38.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.13 Y106.389 E.2226
G1 X142.05 Y118.514 E.37802
; CHANGE_LAYER
; Z_HEIGHT: 38.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z38.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.123 Y106.428 E.22383
G1 X142.05 Y118.514 E.37679
; CHANGE_LAYER
; Z_HEIGHT: 39
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z39
G1 E.8 F2400
G1 F2400
M73 P51 R26
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.117 Y106.467 E.22505
G1 X142.05 Y118.514 E.37557
; CHANGE_LAYER
; Z_HEIGHT: 39.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z39.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.11 Y106.507 E.22627
G1 X142.05 Y118.514 E.37435
; CHANGE_LAYER
; Z_HEIGHT: 39.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z39.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.103 Y106.546 E.2275
G1 X142.05 Y118.514 E.37312
; CHANGE_LAYER
; Z_HEIGHT: 39.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z39.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.096 Y106.585 E.22872
G1 X142.05 Y118.514 E.3719
; CHANGE_LAYER
; Z_HEIGHT: 39.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z39.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.09 Y106.624 E.22995
G1 X142.05 Y118.514 E.37067
; CHANGE_LAYER
; Z_HEIGHT: 40
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z40
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.083 Y106.664 E.23117
G1 X142.05 Y118.514 E.36945
; CHANGE_LAYER
; Z_HEIGHT: 40.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z40.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.076 Y106.703 E.2324
G1 X142.05 Y118.514 E.36822
; CHANGE_LAYER
; Z_HEIGHT: 40.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
M73 P52 R26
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z40.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.069 Y106.742 E.23362
G1 X142.05 Y118.514 E.367
; CHANGE_LAYER
; Z_HEIGHT: 40.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 203/500
; update layer progress
M73 L203
M991 S0 P202 ;notify layer change
G17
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z40.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
M73 P52 R25
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.063 Y106.782 E.23484
G1 X142.05 Y118.514 E.36578
; CHANGE_LAYER
; Z_HEIGHT: 40.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z40.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.056 Y106.821 E.23607
G1 X142.05 Y118.514 E.36455
; CHANGE_LAYER
; Z_HEIGHT: 41
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z41
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.049 Y106.86 E.23729
G1 X142.05 Y118.514 E.36333
; CHANGE_LAYER
; Z_HEIGHT: 41.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z41.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.042 Y106.899 E.23852
G1 X142.05 Y118.514 E.3621
; CHANGE_LAYER
; Z_HEIGHT: 41.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z41.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.036 Y106.939 E.23974
G1 X142.05 Y118.514 E.36088
; CHANGE_LAYER
; Z_HEIGHT: 41.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z41.6
M73 P53 R25
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.029 Y106.978 E.24097
G1 X142.05 Y118.514 E.35965
; CHANGE_LAYER
; Z_HEIGHT: 41.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z41.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.022 Y107.017 E.24219
G1 X142.05 Y118.514 E.35843
; CHANGE_LAYER
; Z_HEIGHT: 42
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z42
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.016 Y107.056 E.24342
G1 X142.05 Y118.514 E.35721
; CHANGE_LAYER
; Z_HEIGHT: 42.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z42.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.009 Y107.096 E.24464
G1 X142.05 Y118.514 E.35598
; CHANGE_LAYER
; Z_HEIGHT: 42.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z42.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X144.002 Y107.135 E.24586
G1 X142.05 Y118.514 E.35476
; CHANGE_LAYER
; Z_HEIGHT: 42.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z42.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.995 Y107.174 E.24709
G1 X142.05 Y118.514 E.35353
; CHANGE_LAYER
; Z_HEIGHT: 42.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z42.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
M73 P54 R25
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.989 Y107.214 E.24831
G1 X142.05 Y118.514 E.35231
; CHANGE_LAYER
; Z_HEIGHT: 43
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z43
M73 P54 R24
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.982 Y107.253 E.24954
G1 X142.05 Y118.514 E.35108
; CHANGE_LAYER
; Z_HEIGHT: 43.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z43.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.975 Y107.292 E.25076
G1 X142.05 Y118.514 E.34986
; CHANGE_LAYER
; Z_HEIGHT: 43.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z43.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.968 Y107.331 E.25199
G1 X142.05 Y118.514 E.34864
; CHANGE_LAYER
; Z_HEIGHT: 43.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z43.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.962 Y107.371 E.25321
G1 X142.05 Y118.514 E.34741
; CHANGE_LAYER
; Z_HEIGHT: 43.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z43.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.955 Y107.41 E.25443
G1 X142.05 Y118.514 E.34619
; CHANGE_LAYER
; Z_HEIGHT: 44
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z44
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.948 Y107.449 E.25566
G1 X142.05 Y118.514 E.34496
; CHANGE_LAYER
; Z_HEIGHT: 44.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 221/500
; update layer progress
M73 L221
M991 S0 P220 ;notify layer change
G17
M73 P55 R24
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z44.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.941 Y107.488 E.25688
G1 X142.05 Y118.514 E.34374
; CHANGE_LAYER
; Z_HEIGHT: 44.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z44.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.935 Y107.528 E.25811
G1 X142.05 Y118.514 E.34251
; CHANGE_LAYER
; Z_HEIGHT: 44.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z44.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.928 Y107.567 E.25933
G1 X142.05 Y118.514 E.34129
; CHANGE_LAYER
; Z_HEIGHT: 44.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z44.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.921 Y107.606 E.26056
G1 X142.05 Y118.514 E.34007
; CHANGE_LAYER
; Z_HEIGHT: 45
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z45
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.914 Y107.645 E.26178
G1 X142.05 Y118.514 E.33884
; CHANGE_LAYER
; Z_HEIGHT: 45.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z45.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.908 Y107.685 E.263
G1 X142.05 Y118.514 E.33762
; CHANGE_LAYER
; Z_HEIGHT: 45.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 227/500
; update layer progress
M73 L227
M991 S0 P226 ;notify layer change
G17
M73 P55 R23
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z45.4
G1 E.8 F2400
M73 P56 R23
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.901 Y107.724 E.26423
G1 X142.05 Y118.514 E.33639
; CHANGE_LAYER
; Z_HEIGHT: 45.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z45.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.894 Y107.763 E.26545
G1 X142.05 Y118.514 E.33517
; CHANGE_LAYER
; Z_HEIGHT: 45.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z45.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.888 Y107.803 E.26668
G1 X142.05 Y118.514 E.33394
; CHANGE_LAYER
; Z_HEIGHT: 46
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z46
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.881 Y107.842 E.2679
G1 X142.05 Y118.514 E.33272
; CHANGE_LAYER
; Z_HEIGHT: 46.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z46.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.874 Y107.881 E.26913
G1 X142.05 Y118.514 E.3315
; CHANGE_LAYER
; Z_HEIGHT: 46.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z46.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.867 Y107.92 E.27035
G1 X142.05 Y118.514 E.33027
; CHANGE_LAYER
; Z_HEIGHT: 46.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z46.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
M73 P57 R23
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.861 Y107.96 E.27157
G1 X142.05 Y118.514 E.32905
; CHANGE_LAYER
; Z_HEIGHT: 46.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z46.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.854 Y107.999 E.2728
G1 X142.05 Y118.514 E.32782
; CHANGE_LAYER
; Z_HEIGHT: 47
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z47
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.847 Y108.038 E.27402
G1 X142.05 Y118.514 E.3266
; CHANGE_LAYER
; Z_HEIGHT: 47.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z47.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.84 Y108.077 E.27525
G1 X142.05 Y118.514 E.32537
; CHANGE_LAYER
; Z_HEIGHT: 47.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z47.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.834 Y108.117 E.27647
G1 X142.05 Y118.514 E.32415
; CHANGE_LAYER
; Z_HEIGHT: 47.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z47.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
M73 P57 R22
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.827 Y108.156 E.2777
G1 X142.05 Y118.514 E.32293
; CHANGE_LAYER
; Z_HEIGHT: 47.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z47.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.82 Y108.195 E.27892
G1 X142.05 Y118.514 E.3217
; CHANGE_LAYER
; Z_HEIGHT: 48
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
M73 P58 R22
G1 X142.04 Y118.573
G1 Z48
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.813 Y108.235 E.28014
G1 X142.05 Y118.514 E.32048
; CHANGE_LAYER
; Z_HEIGHT: 48.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z48.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.807 Y108.274 E.28137
G1 X142.05 Y118.514 E.31925
; CHANGE_LAYER
; Z_HEIGHT: 48.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z48.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.8 Y108.313 E.28259
G1 X142.05 Y118.514 E.31803
; CHANGE_LAYER
; Z_HEIGHT: 48.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z48.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.793 Y108.352 E.28382
G1 X142.05 Y118.514 E.3168
; CHANGE_LAYER
; Z_HEIGHT: 48.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z48.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.787 Y108.392 E.28504
G1 X142.05 Y118.514 E.31558
; CHANGE_LAYER
; Z_HEIGHT: 49
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z49
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.78 Y108.431 E.28627
G1 X142.05 Y118.514 E.31436
; CHANGE_LAYER
; Z_HEIGHT: 49.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z49.2
G1 E.8 F2400
G1 F2400
M73 P59 R22
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.773 Y108.47 E.28749
G1 X142.05 Y118.514 E.31313
; CHANGE_LAYER
; Z_HEIGHT: 49.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z49.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.766 Y108.509 E.28871
G1 X142.05 Y118.514 E.31191
; CHANGE_LAYER
; Z_HEIGHT: 49.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z49.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.76 Y108.549 E.28994
G1 X142.05 Y118.514 E.31068
; CHANGE_LAYER
; Z_HEIGHT: 49.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z49.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.753 Y108.588 E.29116
G1 X142.05 Y118.514 E.30946
; CHANGE_LAYER
; Z_HEIGHT: 50
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z50
G1 E.8 F2400
M73 P59 R21
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.746 Y108.627 E.29239
G1 X142.05 Y118.514 E.30823
; CHANGE_LAYER
; Z_HEIGHT: 50.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z50.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.739 Y108.667 E.29361
G1 X142.05 Y118.514 E.30701
; CHANGE_LAYER
; Z_HEIGHT: 50.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z50.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
M73 P60 R21
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.733 Y108.706 E.29484
G1 X142.05 Y118.514 E.30579
; CHANGE_LAYER
; Z_HEIGHT: 50.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z50.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.726 Y108.745 E.29606
G1 X142.05 Y118.514 E.30456
; CHANGE_LAYER
; Z_HEIGHT: 50.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z50.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.719 Y108.784 E.29728
G1 X142.05 Y118.514 E.30334
; CHANGE_LAYER
; Z_HEIGHT: 51
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z51
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.712 Y108.824 E.29851
G1 X142.05 Y118.514 E.30211
; CHANGE_LAYER
; Z_HEIGHT: 51.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z51.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.706 Y108.863 E.29973
G1 X142.05 Y118.514 E.30089
; CHANGE_LAYER
; Z_HEIGHT: 51.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z51.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.699 Y108.902 E.30096
G1 X142.05 Y118.514 E.29966
; CHANGE_LAYER
; Z_HEIGHT: 51.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z51.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.692 Y108.941 E.30218
G1 X142.05 Y118.514 E.29844
; CHANGE_LAYER
; Z_HEIGHT: 51.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
M73 P61 R21
G1 Z51.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.685 Y108.981 E.30341
G1 X142.05 Y118.514 E.29722
; CHANGE_LAYER
; Z_HEIGHT: 52
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z52
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.679 Y109.02 E.30463
G1 X142.05 Y118.514 E.29599
; CHANGE_LAYER
; Z_HEIGHT: 52.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z52.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.672 Y109.059 E.30585
G1 X142.05 Y118.514 E.29477
; CHANGE_LAYER
; Z_HEIGHT: 52.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
M73 P61 R20
G1 X142.04 Y118.573
G1 Z52.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.665 Y109.098 E.30708
G1 X142.05 Y118.514 E.29354
; CHANGE_LAYER
; Z_HEIGHT: 52.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z52.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.659 Y109.138 E.3083
G1 X142.05 Y118.514 E.29232
; CHANGE_LAYER
; Z_HEIGHT: 52.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z52.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.652 Y109.177 E.30953
G1 X142.05 Y118.514 E.29109
; CHANGE_LAYER
; Z_HEIGHT: 53
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z53
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
M73 P62 R20
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.645 Y109.216 E.31075
G1 X142.05 Y118.514 E.28987
; CHANGE_LAYER
; Z_HEIGHT: 53.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z53.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.638 Y109.256 E.31198
G1 X142.05 Y118.514 E.28865
; CHANGE_LAYER
; Z_HEIGHT: 53.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z53.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.632 Y109.295 E.3132
G1 X142.05 Y118.514 E.28742
; CHANGE_LAYER
; Z_HEIGHT: 53.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z53.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.625 Y109.334 E.31442
G1 X142.05 Y118.514 E.2862
; CHANGE_LAYER
; Z_HEIGHT: 53.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z53.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.618 Y109.373 E.31565
G1 X142.05 Y118.514 E.28497
; CHANGE_LAYER
; Z_HEIGHT: 54
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z54
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.611 Y109.413 E.31687
G1 X142.05 Y118.514 E.28375
; CHANGE_LAYER
; Z_HEIGHT: 54.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z54.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.605 Y109.452 E.3181
G1 X142.05 Y118.514 E.28252
; CHANGE_LAYER
; Z_HEIGHT: 54.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
M73 P63 R20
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z54.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.598 Y109.491 E.31932
G1 X142.05 Y118.514 E.2813
; CHANGE_LAYER
; Z_HEIGHT: 54.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z54.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
M73 P63 R19
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.591 Y109.53 E.32055
G1 X142.05 Y118.514 E.28008
; CHANGE_LAYER
; Z_HEIGHT: 54.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z54.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.584 Y109.57 E.32177
G1 X142.05 Y118.514 E.27885
; CHANGE_LAYER
; Z_HEIGHT: 55
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z55
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.578 Y109.609 E.32299
G1 X142.05 Y118.514 E.27763
; CHANGE_LAYER
; Z_HEIGHT: 55.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z55.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.571 Y109.648 E.32422
G1 X142.05 Y118.514 E.2764
; CHANGE_LAYER
; Z_HEIGHT: 55.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 277/500
; update layer progress
M73 L277
M991 S0 P276 ;notify layer change
G17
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z55.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.564 Y109.688 E.32544
G1 X142.05 Y118.514 E.27518
; CHANGE_LAYER
; Z_HEIGHT: 55.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z55.6
M73 P64 R19
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.558 Y109.727 E.32667
G1 X142.05 Y118.514 E.27395
; CHANGE_LAYER
; Z_HEIGHT: 55.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z55.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.551 Y109.766 E.32789
G1 X142.05 Y118.514 E.27273
; CHANGE_LAYER
; Z_HEIGHT: 56
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z56
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.544 Y109.805 E.32912
G1 X142.05 Y118.514 E.27151
; CHANGE_LAYER
; Z_HEIGHT: 56.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z56.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.537 Y109.845 E.33034
G1 X142.05 Y118.514 E.27028
; CHANGE_LAYER
; Z_HEIGHT: 56.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z56.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.531 Y109.884 E.33156
G1 X142.05 Y118.514 E.26906
; CHANGE_LAYER
; Z_HEIGHT: 56.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z56.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.524 Y109.923 E.33279
G1 X142.05 Y118.514 E.26783
; CHANGE_LAYER
; Z_HEIGHT: 56.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z56.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
M73 P65 R19
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.517 Y109.962 E.33401
G1 X142.05 Y118.514 E.26661
; CHANGE_LAYER
; Z_HEIGHT: 57
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z57
G1 E.8 F2400
G1 F2400
M73 P65 R18
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.51 Y110.002 E.33524
G1 X142.05 Y118.514 E.26538
; CHANGE_LAYER
; Z_HEIGHT: 57.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z57.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.504 Y110.041 E.33646
G1 X142.05 Y118.514 E.26416
; CHANGE_LAYER
; Z_HEIGHT: 57.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z57.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.497 Y110.08 E.33769
G1 X142.05 Y118.514 E.26294
; CHANGE_LAYER
; Z_HEIGHT: 57.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z57.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.49 Y110.12 E.33891
G1 X142.05 Y118.514 E.26171
; CHANGE_LAYER
; Z_HEIGHT: 57.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z57.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.483 Y110.159 E.34013
G1 X142.05 Y118.514 E.26049
; CHANGE_LAYER
; Z_HEIGHT: 58
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z58
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.477 Y110.198 E.34136
G1 X142.05 Y118.514 E.25926
; CHANGE_LAYER
; Z_HEIGHT: 58.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 291/500
; update layer progress
M73 L291
M991 S0 P290 ;notify layer change
G17
M73 P66 R18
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z58.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.47 Y110.237 E.34258
G1 X142.05 Y118.514 E.25804
; CHANGE_LAYER
; Z_HEIGHT: 58.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z58.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.463 Y110.277 E.34381
G1 X142.05 Y118.514 E.25681
; CHANGE_LAYER
; Z_HEIGHT: 58.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z58.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.456 Y110.316 E.34503
G1 X142.05 Y118.514 E.25559
; CHANGE_LAYER
; Z_HEIGHT: 58.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z58.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.45 Y110.355 E.34626
G1 X142.05 Y118.514 E.25437
; CHANGE_LAYER
; Z_HEIGHT: 59
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z59
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.443 Y110.394 E.34748
G1 X142.05 Y118.514 E.25314
; CHANGE_LAYER
; Z_HEIGHT: 59.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z59.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.436 Y110.434 E.3487
G1 X142.05 Y118.514 E.25192
; CHANGE_LAYER
; Z_HEIGHT: 59.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
M73 P66 R17
G1 Z59.4
G1 E.8 F2400
M73 P67 R17
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.43 Y110.473 E.34993
G1 X142.05 Y118.514 E.25069
; CHANGE_LAYER
; Z_HEIGHT: 59.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z59.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.423 Y110.512 E.35115
G1 X142.05 Y118.514 E.24947
; CHANGE_LAYER
; Z_HEIGHT: 59.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z59.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.416 Y110.551 E.35238
G1 X142.05 Y118.514 E.24824
; CHANGE_LAYER
; Z_HEIGHT: 60
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z60
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.409 Y110.591 E.3536
G1 X142.05 Y118.514 E.24702
; CHANGE_LAYER
; Z_HEIGHT: 60.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z60.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.403 Y110.63 E.35483
G1 X142.05 Y118.514 E.2458
; CHANGE_LAYER
; Z_HEIGHT: 60.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z60.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.396 Y110.669 E.35605
G1 X142.05 Y118.514 E.24457
; CHANGE_LAYER
; Z_HEIGHT: 60.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z60.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
M73 P68 R17
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.389 Y110.709 E.35727
G1 X142.05 Y118.514 E.24335
; CHANGE_LAYER
; Z_HEIGHT: 60.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z60.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.382 Y110.748 E.3585
G1 X142.05 Y118.514 E.24212
; CHANGE_LAYER
; Z_HEIGHT: 61
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z61
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.376 Y110.787 E.35972
G1 X142.05 Y118.514 E.2409
; CHANGE_LAYER
; Z_HEIGHT: 61.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z61.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.369 Y110.826 E.36095
G1 X142.05 Y118.514 E.23967
; CHANGE_LAYER
; Z_HEIGHT: 61.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z61.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.362 Y110.866 E.36217
G1 X142.05 Y118.514 E.23845
; CHANGE_LAYER
; Z_HEIGHT: 61.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z61.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
M73 P68 R16
G1 X145.355 Y99.249 E.60246
G1 X143.355 Y110.905 E.3634
G1 X142.05 Y118.514 E.23723
; CHANGE_LAYER
; Z_HEIGHT: 61.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z61.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.349 Y110.944 E.36462
G1 X142.05 Y118.514 E.236
; CHANGE_LAYER
; Z_HEIGHT: 62
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
M73 P69 R16
G1 X142.04 Y118.573
G1 Z62
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.342 Y110.983 E.36584
G1 X142.05 Y118.514 E.23478
; CHANGE_LAYER
; Z_HEIGHT: 62.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z62.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.335 Y111.023 E.36707
G1 X142.05 Y118.514 E.23355
; CHANGE_LAYER
; Z_HEIGHT: 62.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z62.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.329 Y111.062 E.36829
G1 X142.05 Y118.514 E.23233
; CHANGE_LAYER
; Z_HEIGHT: 62.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z62.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.322 Y111.101 E.36952
G1 X142.05 Y118.514 E.2311
; CHANGE_LAYER
; Z_HEIGHT: 62.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z62.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.315 Y111.141 E.37074
G1 X142.05 Y118.514 E.22988
; CHANGE_LAYER
; Z_HEIGHT: 63
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z63
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.308 Y111.18 E.37197
G1 X142.05 Y118.514 E.22866
; CHANGE_LAYER
; Z_HEIGHT: 63.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z63.2
G1 E.8 F2400
G1 F2400
M73 P70 R16
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.302 Y111.219 E.37319
G1 X142.05 Y118.514 E.22743
; CHANGE_LAYER
; Z_HEIGHT: 63.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z63.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.295 Y111.258 E.37441
G1 X142.05 Y118.514 E.22621
; CHANGE_LAYER
; Z_HEIGHT: 63.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z63.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.288 Y111.298 E.37564
G1 X142.05 Y118.514 E.22498
; CHANGE_LAYER
; Z_HEIGHT: 63.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z63.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.281 Y111.337 E.37686
G1 X142.05 Y118.514 E.22376
; CHANGE_LAYER
; Z_HEIGHT: 64
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z64
G1 E.8 F2400
G1 F2400
M73 P70 R15
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.275 Y111.376 E.37809
G1 X142.05 Y118.514 E.22253
; CHANGE_LAYER
; Z_HEIGHT: 64.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z64.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.268 Y111.415 E.37931
G1 X142.05 Y118.514 E.22131
; CHANGE_LAYER
; Z_HEIGHT: 64.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z64.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
M73 P71 R15
G1 X145.355 Y99.249 E.60246
G1 X143.261 Y111.455 E.38054
G1 X142.05 Y118.514 E.22009
; CHANGE_LAYER
; Z_HEIGHT: 64.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z64.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.254 Y111.494 E.38176
G1 X142.05 Y118.514 E.21886
; CHANGE_LAYER
; Z_HEIGHT: 64.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z64.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.248 Y111.533 E.38298
G1 X142.05 Y118.514 E.21764
; CHANGE_LAYER
; Z_HEIGHT: 65
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z65
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.241 Y111.573 E.38421
G1 X142.05 Y118.514 E.21641
; CHANGE_LAYER
; Z_HEIGHT: 65.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z65.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.234 Y111.612 E.38543
G1 X142.05 Y118.514 E.21519
; CHANGE_LAYER
; Z_HEIGHT: 65.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z65.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.227 Y111.651 E.38666
G1 X142.05 Y118.514 E.21396
; CHANGE_LAYER
; Z_HEIGHT: 65.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z65.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.221 Y111.69 E.38788
G1 X142.05 Y118.514 E.21274
; CHANGE_LAYER
; Z_HEIGHT: 65.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
M73 P72 R15
G1 Z65.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.214 Y111.73 E.38911
G1 X142.05 Y118.514 E.21152
; CHANGE_LAYER
; Z_HEIGHT: 66
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z66
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.207 Y111.769 E.39033
G1 X142.05 Y118.514 E.21029
; CHANGE_LAYER
; Z_HEIGHT: 66.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z66.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.201 Y111.808 E.39155
G1 X142.05 Y118.514 E.20907
; CHANGE_LAYER
; Z_HEIGHT: 66.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
M73 P72 R14
G1 Z66.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.194 Y111.847 E.39278
G1 X142.05 Y118.514 E.20784
; CHANGE_LAYER
; Z_HEIGHT: 66.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z66.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.187 Y111.887 E.394
G1 X142.05 Y118.514 E.20662
; CHANGE_LAYER
; Z_HEIGHT: 66.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z66.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.18 Y111.926 E.39523
G1 X142.05 Y118.514 E.20539
; CHANGE_LAYER
; Z_HEIGHT: 67
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z67
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
M73 P73 R14
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.174 Y111.965 E.39645
G1 X142.05 Y118.514 E.20417
; CHANGE_LAYER
; Z_HEIGHT: 67.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z67.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.167 Y112.005 E.39768
G1 X142.05 Y118.514 E.20295
; CHANGE_LAYER
; Z_HEIGHT: 67.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z67.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.16 Y112.044 E.3989
G1 X142.05 Y118.514 E.20172
; CHANGE_LAYER
; Z_HEIGHT: 67.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z67.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.153 Y112.083 E.40012
G1 X142.05 Y118.514 E.2005
; CHANGE_LAYER
; Z_HEIGHT: 67.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z67.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.147 Y112.122 E.40135
G1 X142.05 Y118.514 E.19927
; CHANGE_LAYER
; Z_HEIGHT: 68
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z68
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.14 Y112.162 E.40257
G1 X142.05 Y118.514 E.19805
; CHANGE_LAYER
; Z_HEIGHT: 68.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z68.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.133 Y112.201 E.4038
G1 X142.05 Y118.514 E.19682
; CHANGE_LAYER
; Z_HEIGHT: 68.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
M73 P74 R14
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z68.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.126 Y112.24 E.40502
G1 X142.05 Y118.514 E.1956
; CHANGE_LAYER
; Z_HEIGHT: 68.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z68.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.12 Y112.279 E.40625
G1 X142.05 Y118.514 E.19438
; CHANGE_LAYER
; Z_HEIGHT: 68.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
M73 P74 R13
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z68.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.113 Y112.319 E.40747
G1 X142.05 Y118.514 E.19315
; CHANGE_LAYER
; Z_HEIGHT: 69
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z69
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.106 Y112.358 E.40869
G1 X142.05 Y118.514 E.19193
; CHANGE_LAYER
; Z_HEIGHT: 69.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z69.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.1 Y112.397 E.40992
G1 X142.05 Y118.514 E.1907
; CHANGE_LAYER
; Z_HEIGHT: 69.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z69.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.093 Y112.436 E.41114
G1 X142.05 Y118.514 E.18948
; CHANGE_LAYER
; Z_HEIGHT: 69.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z69.6
M73 P75 R13
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.086 Y112.476 E.41237
G1 X142.05 Y118.514 E.18825
; CHANGE_LAYER
; Z_HEIGHT: 69.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z69.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.079 Y112.515 E.41359
G1 X142.05 Y118.514 E.18703
; CHANGE_LAYER
; Z_HEIGHT: 70
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z70
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.073 Y112.554 E.41482
G1 X142.05 Y118.514 E.1858
; CHANGE_LAYER
; Z_HEIGHT: 70.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z70.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.066 Y112.594 E.41604
G1 X142.05 Y118.514 E.18458
; CHANGE_LAYER
; Z_HEIGHT: 70.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z70.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.059 Y112.633 E.41726
G1 X142.05 Y118.514 E.18336
; CHANGE_LAYER
; Z_HEIGHT: 70.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z70.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.052 Y112.672 E.41849
G1 X142.05 Y118.514 E.18213
; CHANGE_LAYER
; Z_HEIGHT: 70.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z70.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
M73 P76 R13
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.046 Y112.711 E.41971
G1 X142.05 Y118.514 E.18091
; CHANGE_LAYER
; Z_HEIGHT: 71
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z71
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
M73 P76 R12
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.039 Y112.751 E.42094
G1 X142.05 Y118.514 E.17968
; CHANGE_LAYER
; Z_HEIGHT: 71.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z71.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.032 Y112.79 E.42216
G1 X142.05 Y118.514 E.17846
; CHANGE_LAYER
; Z_HEIGHT: 71.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z71.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.025 Y112.829 E.42339
G1 X142.05 Y118.514 E.17723
; CHANGE_LAYER
; Z_HEIGHT: 71.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z71.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.019 Y112.868 E.42461
G1 X142.05 Y118.514 E.17601
; CHANGE_LAYER
; Z_HEIGHT: 71.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z71.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.012 Y112.908 E.42583
G1 X142.05 Y118.514 E.17479
; CHANGE_LAYER
; Z_HEIGHT: 72
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z72
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X143.005 Y112.947 E.42706
G1 X142.05 Y118.514 E.17356
; CHANGE_LAYER
; Z_HEIGHT: 72.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 361/500
; update layer progress
M73 L361
M991 S0 P360 ;notify layer change
G17
M73 P77 R12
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z72.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.998 Y112.986 E.42828
G1 X142.05 Y118.514 E.17234
; CHANGE_LAYER
; Z_HEIGHT: 72.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z72.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.992 Y113.026 E.42951
G1 X142.05 Y118.514 E.17111
; CHANGE_LAYER
; Z_HEIGHT: 72.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z72.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.985 Y113.065 E.43073
G1 X142.05 Y118.514 E.16989
; CHANGE_LAYER
; Z_HEIGHT: 72.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z72.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.978 Y113.104 E.43196
G1 X142.05 Y118.514 E.16867
; CHANGE_LAYER
; Z_HEIGHT: 73
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z73
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.972 Y113.143 E.43318
G1 X142.05 Y118.514 E.16744
; CHANGE_LAYER
; Z_HEIGHT: 73.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z73.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.965 Y113.183 E.4344
G1 X142.05 Y118.514 E.16622
; CHANGE_LAYER
; Z_HEIGHT: 73.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z73.4
M73 P77 R11
G1 E.8 F2400
M73 P78 R11
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.958 Y113.222 E.43563
G1 X142.05 Y118.514 E.16499
; CHANGE_LAYER
; Z_HEIGHT: 73.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z73.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.951 Y113.261 E.43685
G1 X142.05 Y118.514 E.16377
; CHANGE_LAYER
; Z_HEIGHT: 73.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z73.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.945 Y113.3 E.43808
G1 X142.05 Y118.514 E.16254
; CHANGE_LAYER
; Z_HEIGHT: 74
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z74
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.938 Y113.34 E.4393
G1 X142.05 Y118.514 E.16132
; CHANGE_LAYER
; Z_HEIGHT: 74.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z74.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.931 Y113.379 E.44053
G1 X142.05 Y118.514 E.16009
; CHANGE_LAYER
; Z_HEIGHT: 74.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z74.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.924 Y113.418 E.44175
G1 X142.05 Y118.514 E.15887
; CHANGE_LAYER
; Z_HEIGHT: 74.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z74.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
M73 P79 R11
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.918 Y113.458 E.44297
G1 X142.05 Y118.514 E.15765
; CHANGE_LAYER
; Z_HEIGHT: 74.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z74.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.911 Y113.497 E.4442
G1 X142.05 Y118.514 E.15642
; CHANGE_LAYER
; Z_HEIGHT: 75
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z75
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.904 Y113.536 E.44542
G1 X142.05 Y118.514 E.1552
; CHANGE_LAYER
; Z_HEIGHT: 75.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z75.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.897 Y113.575 E.44665
G1 X142.05 Y118.514 E.15397
; CHANGE_LAYER
; Z_HEIGHT: 75.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z75.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.891 Y113.615 E.44787
G1 X142.05 Y118.514 E.15275
; CHANGE_LAYER
; Z_HEIGHT: 75.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z75.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.884 Y113.654 E.4491
G1 X142.05 Y118.514 E.15152
; CHANGE_LAYER
; Z_HEIGHT: 75.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 379/500
; update layer progress
M73 L379
M991 S0 P378 ;notify layer change
G17
M73 P79 R10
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z75.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.877 Y113.693 E.45032
G1 X142.05 Y118.514 E.1503
; CHANGE_LAYER
; Z_HEIGHT: 76
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 380/500
; update layer progress
M73 L380
M991 S0 P379 ;notify layer change
G17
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
; OBJECT_ID: 492
M73 P80 R10
G1 X142.04 Y118.573
G1 Z76
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.871 Y113.732 E.45154
G1 X142.05 Y118.514 E.14908
; CHANGE_LAYER
; Z_HEIGHT: 76.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z76.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.864 Y113.772 E.45277
G1 X142.05 Y118.514 E.14785
; CHANGE_LAYER
; Z_HEIGHT: 76.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z76.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.857 Y113.811 E.45399
G1 X142.05 Y118.514 E.14663
; CHANGE_LAYER
; Z_HEIGHT: 76.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z76.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.85 Y113.85 E.45522
G1 X142.05 Y118.514 E.1454
; CHANGE_LAYER
; Z_HEIGHT: 76.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z76.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.844 Y113.889 E.45644
G1 X142.05 Y118.514 E.14418
; CHANGE_LAYER
; Z_HEIGHT: 77
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z77
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.837 Y113.929 E.45767
G1 X142.05 Y118.514 E.14295
; CHANGE_LAYER
; Z_HEIGHT: 77.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z77.2
G1 E.8 F2400
G1 F2400
M73 P81 R10
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.83 Y113.968 E.45889
G1 X142.05 Y118.514 E.14173
; CHANGE_LAYER
; Z_HEIGHT: 77.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z77.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.823 Y114.007 E.46011
G1 X142.05 Y118.514 E.14051
; CHANGE_LAYER
; Z_HEIGHT: 77.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z77.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.817 Y114.047 E.46134
G1 X142.05 Y118.514 E.13928
; CHANGE_LAYER
; Z_HEIGHT: 77.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z77.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.81 Y114.086 E.46256
G1 X142.05 Y118.514 E.13806
; CHANGE_LAYER
; Z_HEIGHT: 78
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z78
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
M73 P81 R9
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.803 Y114.125 E.46379
G1 X142.05 Y118.514 E.13683
; CHANGE_LAYER
; Z_HEIGHT: 78.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z78.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.796 Y114.164 E.46501
G1 X142.05 Y118.514 E.13561
; CHANGE_LAYER
; Z_HEIGHT: 78.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z78.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.79 Y114.204 E.46624
M73 P82 R9
G1 X142.05 Y118.514 E.13438
; CHANGE_LAYER
; Z_HEIGHT: 78.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z78.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.783 Y114.243 E.46746
G1 X142.05 Y118.514 E.13316
; CHANGE_LAYER
; Z_HEIGHT: 78.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z78.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.776 Y114.282 E.46868
G1 X142.05 Y118.514 E.13194
; CHANGE_LAYER
; Z_HEIGHT: 79
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z79
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.769 Y114.321 E.46991
G1 X142.05 Y118.514 E.13071
; CHANGE_LAYER
; Z_HEIGHT: 79.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z79.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.763 Y114.361 E.47113
G1 X142.05 Y118.514 E.12949
; CHANGE_LAYER
; Z_HEIGHT: 79.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z79.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.756 Y114.4 E.47236
G1 X142.05 Y118.514 E.12826
; CHANGE_LAYER
; Z_HEIGHT: 79.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z79.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.749 Y114.439 E.47358
G1 X142.05 Y118.514 E.12704
; CHANGE_LAYER
; Z_HEIGHT: 79.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
M73 P83 R9
G1 Z79.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.743 Y114.479 E.47481
G1 X142.05 Y118.514 E.12581
; CHANGE_LAYER
; Z_HEIGHT: 80
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z80
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.736 Y114.518 E.47603
G1 X142.05 Y118.514 E.12459
; CHANGE_LAYER
; Z_HEIGHT: 80.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z80.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.729 Y114.557 E.47725
G1 X142.05 Y118.514 E.12337
; CHANGE_LAYER
; Z_HEIGHT: 80.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z80.4
M73 P83 R8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.722 Y114.596 E.47848
G1 X142.05 Y118.514 E.12214
; CHANGE_LAYER
; Z_HEIGHT: 80.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z80.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.716 Y114.636 E.4797
G1 X142.05 Y118.514 E.12092
; CHANGE_LAYER
; Z_HEIGHT: 80.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z80.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.709 Y114.675 E.48093
G1 X142.05 Y118.514 E.11969
; CHANGE_LAYER
; Z_HEIGHT: 81
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z81
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
M73 P84 R8
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.702 Y114.714 E.48215
G1 X142.05 Y118.514 E.11847
; CHANGE_LAYER
; Z_HEIGHT: 81.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z81.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.695 Y114.753 E.48338
G1 X142.05 Y118.514 E.11724
; CHANGE_LAYER
; Z_HEIGHT: 81.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z81.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.689 Y114.793 E.4846
G1 X142.05 Y118.514 E.11602
; CHANGE_LAYER
; Z_HEIGHT: 81.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z81.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.682 Y114.832 E.48583
G1 X142.05 Y118.514 E.1148
; CHANGE_LAYER
; Z_HEIGHT: 81.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z81.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.675 Y114.871 E.48705
G1 X142.05 Y118.514 E.11357
; CHANGE_LAYER
; Z_HEIGHT: 82
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z82
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.668 Y114.911 E.48827
G1 X142.05 Y118.514 E.11235
; CHANGE_LAYER
; Z_HEIGHT: 82.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z82.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.662 Y114.95 E.4895
G1 X142.05 Y118.514 E.11112
; CHANGE_LAYER
; Z_HEIGHT: 82.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
M73 P85 R8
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z82.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.655 Y114.989 E.49072
G1 X142.05 Y118.514 E.1099
; CHANGE_LAYER
; Z_HEIGHT: 82.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z82.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.648 Y115.028 E.49195
G1 X142.05 Y118.514 E.10867
; CHANGE_LAYER
; Z_HEIGHT: 82.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 414/500
; update layer progress
M73 L414
M991 S0 P413 ;notify layer change
G17
M73 P85 R7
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z82.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.641 Y115.068 E.49317
G1 X142.05 Y118.514 E.10745
; CHANGE_LAYER
; Z_HEIGHT: 83
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z83
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.635 Y115.107 E.4944
G1 X142.05 Y118.514 E.10623
; CHANGE_LAYER
; Z_HEIGHT: 83.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z83.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.628 Y115.146 E.49562
G1 X142.05 Y118.514 E.105
; CHANGE_LAYER
; Z_HEIGHT: 83.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z83.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.621 Y115.185 E.49684
G1 X142.05 Y118.514 E.10378
; CHANGE_LAYER
; Z_HEIGHT: 83.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z83.6
M73 P86 R7
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.615 Y115.225 E.49807
G1 X142.05 Y118.514 E.10255
; CHANGE_LAYER
; Z_HEIGHT: 83.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z83.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.608 Y115.264 E.49929
G1 X142.05 Y118.514 E.10133
; CHANGE_LAYER
; Z_HEIGHT: 84
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z84
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.601 Y115.303 E.50052
G1 X142.05 Y118.514 E.1001
; CHANGE_LAYER
; Z_HEIGHT: 84.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z84.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.594 Y115.342 E.50174
G1 X142.05 Y118.514 E.09888
; CHANGE_LAYER
; Z_HEIGHT: 84.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z84.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.588 Y115.382 E.50297
G1 X142.05 Y118.514 E.09766
; CHANGE_LAYER
; Z_HEIGHT: 84.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z84.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.581 Y115.421 E.50419
G1 X142.05 Y118.514 E.09643
; CHANGE_LAYER
; Z_HEIGHT: 84.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z84.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
M73 P87 R7
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.574 Y115.46 E.50541
G1 X142.05 Y118.514 E.09521
; CHANGE_LAYER
; Z_HEIGHT: 85
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z85
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
M73 P87 R6
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.567 Y115.5 E.50664
G1 X142.05 Y118.514 E.09398
; CHANGE_LAYER
; Z_HEIGHT: 85.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z85.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.561 Y115.539 E.50786
G1 X142.05 Y118.514 E.09276
; CHANGE_LAYER
; Z_HEIGHT: 85.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z85.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.554 Y115.578 E.50909
G1 X142.05 Y118.514 E.09153
; CHANGE_LAYER
; Z_HEIGHT: 85.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z85.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.547 Y115.617 E.51031
G1 X142.05 Y118.514 E.09031
; CHANGE_LAYER
; Z_HEIGHT: 85.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z85.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.54 Y115.657 E.51154
G1 X142.05 Y118.514 E.08909
; CHANGE_LAYER
; Z_HEIGHT: 86
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z86
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.534 Y115.696 E.51276
G1 X142.05 Y118.514 E.08786
; CHANGE_LAYER
; Z_HEIGHT: 86.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 431/500
; update layer progress
M73 L431
M991 S0 P430 ;notify layer change
G17
M73 P88 R6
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z86.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.527 Y115.735 E.51398
G1 X142.05 Y118.514 E.08664
; CHANGE_LAYER
; Z_HEIGHT: 86.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z86.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.52 Y115.774 E.51521
G1 X142.05 Y118.514 E.08541
; CHANGE_LAYER
; Z_HEIGHT: 86.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z86.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.514 Y115.814 E.51643
G1 X142.05 Y118.514 E.08419
; CHANGE_LAYER
; Z_HEIGHT: 86.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z86.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.507 Y115.853 E.51766
G1 X142.05 Y118.514 E.08296
; CHANGE_LAYER
; Z_HEIGHT: 87
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z87
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.5 Y115.892 E.51888
G1 X142.05 Y118.514 E.08174
; CHANGE_LAYER
; Z_HEIGHT: 87.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z87.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.493 Y115.932 E.52011
G1 X142.05 Y118.514 E.08052
; CHANGE_LAYER
; Z_HEIGHT: 87.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z87.4
G1 E.8 F2400
M73 P89 R5
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.487 Y115.971 E.52133
G1 X142.05 Y118.514 E.07929
; CHANGE_LAYER
; Z_HEIGHT: 87.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z87.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.48 Y116.01 E.52255
G1 X142.05 Y118.514 E.07807
; CHANGE_LAYER
; Z_HEIGHT: 87.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z87.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.473 Y116.049 E.52378
G1 X142.05 Y118.514 E.07684
; CHANGE_LAYER
; Z_HEIGHT: 88
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z88
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.466 Y116.089 E.525
G1 X142.05 Y118.514 E.07562
; CHANGE_LAYER
; Z_HEIGHT: 88.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z88.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.46 Y116.128 E.52623
G1 X142.05 Y118.514 E.07439
; CHANGE_LAYER
; Z_HEIGHT: 88.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z88.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.453 Y116.167 E.52745
G1 X142.05 Y118.514 E.07317
; CHANGE_LAYER
; Z_HEIGHT: 88.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z88.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
M73 P90 R5
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.446 Y116.206 E.52868
G1 X142.05 Y118.514 E.07195
; CHANGE_LAYER
; Z_HEIGHT: 88.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z88.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.439 Y116.246 E.5299
G1 X142.05 Y118.514 E.07072
; CHANGE_LAYER
; Z_HEIGHT: 89
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z89
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.433 Y116.285 E.53112
G1 X142.05 Y118.514 E.0695
; CHANGE_LAYER
; Z_HEIGHT: 89.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z89.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.426 Y116.324 E.53235
G1 X142.05 Y118.514 E.06827
; CHANGE_LAYER
; Z_HEIGHT: 89.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z89.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.419 Y116.364 E.53357
G1 X142.05 Y118.514 E.06705
; CHANGE_LAYER
; Z_HEIGHT: 89.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z89.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.412 Y116.403 E.5348
G1 X142.05 Y118.514 E.06582
; CHANGE_LAYER
; Z_HEIGHT: 89.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
M73 P90 R4
G1 X142.04 Y118.573
G1 Z89.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.406 Y116.442 E.53602
G1 X142.05 Y118.514 E.0646
; CHANGE_LAYER
; Z_HEIGHT: 90
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
M73 P91 R4
G1 X142.04 Y118.573
G1 Z90
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.399 Y116.481 E.53725
G1 X142.05 Y118.514 E.06338
; CHANGE_LAYER
; Z_HEIGHT: 90.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z90.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.392 Y116.521 E.53847
G1 X142.05 Y118.514 E.06215
; CHANGE_LAYER
; Z_HEIGHT: 90.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z90.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.386 Y116.56 E.53969
G1 X142.05 Y118.514 E.06093
; CHANGE_LAYER
; Z_HEIGHT: 90.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z90.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.379 Y116.599 E.54092
G1 X142.05 Y118.514 E.0597
; CHANGE_LAYER
; Z_HEIGHT: 90.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z90.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.372 Y116.638 E.54214
G1 X142.05 Y118.514 E.05848
; CHANGE_LAYER
; Z_HEIGHT: 91
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z91
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.365 Y116.678 E.54337
G1 X142.05 Y118.514 E.05725
; CHANGE_LAYER
; Z_HEIGHT: 91.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z91.2
G1 E.8 F2400
G1 F2400
M73 P92 R4
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.359 Y116.717 E.54459
G1 X142.05 Y118.514 E.05603
; CHANGE_LAYER
; Z_HEIGHT: 91.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z91.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.352 Y116.756 E.54582
G1 X142.05 Y118.514 E.05481
; CHANGE_LAYER
; Z_HEIGHT: 91.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z91.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.345 Y116.796 E.54704
G1 X142.05 Y118.514 E.05358
; CHANGE_LAYER
; Z_HEIGHT: 91.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z91.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.338 Y116.835 E.54826
G1 X142.05 Y118.514 E.05236
; CHANGE_LAYER
; Z_HEIGHT: 92
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z92
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
M73 P92 R3
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.332 Y116.874 E.54949
G1 X142.05 Y118.514 E.05113
; CHANGE_LAYER
; Z_HEIGHT: 92.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z92.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.325 Y116.913 E.55071
G1 X142.05 Y118.514 E.04991
; CHANGE_LAYER
; Z_HEIGHT: 92.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z92.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.318 Y116.953 E.55194
G1 X142.05 Y118.514 E.04868
; CHANGE_LAYER
; Z_HEIGHT: 92.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
M73 P93 R3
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z92.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.311 Y116.992 E.55316
G1 X142.05 Y118.514 E.04746
; CHANGE_LAYER
; Z_HEIGHT: 92.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z92.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.305 Y117.031 E.55439
G1 X142.05 Y118.514 E.04624
; CHANGE_LAYER
; Z_HEIGHT: 93
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z93
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.298 Y117.07 E.55561
G1 X142.05 Y118.514 E.04501
; CHANGE_LAYER
; Z_HEIGHT: 93.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z93.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.291 Y117.11 E.55683
G1 X142.05 Y118.514 E.04379
; CHANGE_LAYER
; Z_HEIGHT: 93.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z93.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.285 Y117.149 E.55806
G1 X142.05 Y118.514 E.04256
; CHANGE_LAYER
; Z_HEIGHT: 93.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z93.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.278 Y117.188 E.55928
G1 X142.05 Y118.514 E.04134
; CHANGE_LAYER
; Z_HEIGHT: 93.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
M73 P94 R3
G1 Z93.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.271 Y117.227 E.56051
G1 X142.05 Y118.514 E.04011
; CHANGE_LAYER
; Z_HEIGHT: 94
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z94
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.264 Y117.267 E.56173
G1 X142.05 Y118.514 E.03889
; CHANGE_LAYER
; Z_HEIGHT: 94.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z94.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.258 Y117.306 E.56296
G1 X142.05 Y118.514 E.03767
; CHANGE_LAYER
; Z_HEIGHT: 94.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z94.4
G1 E.8 F2400
G1 F2400
M73 P94 R2
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.251 Y117.345 E.56418
G1 X142.05 Y118.514 E.03644
; CHANGE_LAYER
; Z_HEIGHT: 94.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z94.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.244 Y117.385 E.5654
G1 X142.05 Y118.514 E.03522
; CHANGE_LAYER
; Z_HEIGHT: 94.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z94.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.237 Y117.424 E.56663
G1 X142.05 Y118.514 E.03399
; CHANGE_LAYER
; Z_HEIGHT: 95
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z95
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
M73 P95 R2
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.231 Y117.463 E.56785
G1 X142.05 Y118.514 E.03277
; CHANGE_LAYER
; Z_HEIGHT: 95.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z95.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.224 Y117.502 E.56908
G1 X142.05 Y118.514 E.03154
; CHANGE_LAYER
; Z_HEIGHT: 95.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z95.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.217 Y117.542 E.5703
G1 X142.05 Y118.514 E.03032
; CHANGE_LAYER
; Z_HEIGHT: 95.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z95.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.21 Y117.581 E.57153
G1 X142.05 Y118.514 E.0291
; CHANGE_LAYER
; Z_HEIGHT: 95.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z95.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.204 Y117.62 E.57275
G1 X142.05 Y118.514 E.02787
; CHANGE_LAYER
; Z_HEIGHT: 96
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z96
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.197 Y117.659 E.57397
G1 X142.05 Y118.514 E.02665
; CHANGE_LAYER
; Z_HEIGHT: 96.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z96.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.19 Y117.699 E.5752
G1 X142.05 Y118.514 E.02542
; CHANGE_LAYER
; Z_HEIGHT: 96.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 482/500
; update layer progress
M73 L482
M991 S0 P481 ;notify layer change
G17
M73 P96 R2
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z96.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.183 Y117.738 E.57642
G1 X142.05 Y118.514 E.0242
; CHANGE_LAYER
; Z_HEIGHT: 96.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
; WIPE_END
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z96.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.177 Y117.777 E.57765
G1 X142.05 Y118.514 E.02297
; CHANGE_LAYER
; Z_HEIGHT: 96.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
M73 P96 R1
G1 X142.04 Y118.573
G1 Z96.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.17 Y117.817 E.57887
G1 X142.05 Y118.514 E.02175
; CHANGE_LAYER
; Z_HEIGHT: 97
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z97
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.163 Y117.856 E.5801
G1 X142.05 Y118.514 E.02053
; CHANGE_LAYER
; Z_HEIGHT: 97.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z97.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.157 Y117.895 E.58132
G1 X142.05 Y118.514 E.0193
; CHANGE_LAYER
; Z_HEIGHT: 97.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z97.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.15 Y117.934 E.58254
G1 X142.05 Y118.514 E.01808
; CHANGE_LAYER
; Z_HEIGHT: 97.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z97.6
M73 P97 R1
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.143 Y117.974 E.58377
G1 X142.05 Y118.514 E.01685
; CHANGE_LAYER
; Z_HEIGHT: 97.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z97.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.136 Y118.013 E.58499
G1 X142.05 Y118.514 E.01563
; CHANGE_LAYER
; Z_HEIGHT: 98
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z98
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.13 Y118.052 E.58622
G1 X142.05 Y118.514 E.0144
; CHANGE_LAYER
; Z_HEIGHT: 98.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z98.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.123 Y118.091 E.58744
G1 X142.05 Y118.514 E.01318
; CHANGE_LAYER
; Z_HEIGHT: 98.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z98.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.116 Y118.131 E.58867
G1 X142.05 Y118.514 E.01196
; CHANGE_LAYER
; Z_HEIGHT: 98.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z98.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.109 Y118.17 E.58989
G1 X142.05 Y118.514 E.01073
; CHANGE_LAYER
; Z_HEIGHT: 98.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z98.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
M73 P98 R1
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.103 Y118.209 E.59111
G1 X142.05 Y118.514 E.00951
; CHANGE_LAYER
; Z_HEIGHT: 99
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z99
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
M73 P98 R0
G1 X145.355 Y99.249 E.60246
G1 X142.096 Y118.249 E.59234
G1 X142.05 Y118.514 E.00828
; CHANGE_LAYER
; Z_HEIGHT: 99.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z99.2
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.089 Y118.288 E.59356
G1 X142.05 Y118.514 E.00706
; CHANGE_LAYER
; Z_HEIGHT: 99.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z99.4
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.082 Y118.327 E.59479
G1 X142.05 Y118.514 E.00583
; CHANGE_LAYER
; Z_HEIGHT: 99.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z99.6
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.076 Y118.366 E.59601
G1 X142.05 Y118.514 E.00461
; CHANGE_LAYER
; Z_HEIGHT: 99.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z99.8
G1 E.8 F2400
G1 F2400
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.069 Y118.406 E.59723
G1 X142.05 Y118.514 E.00339
; CHANGE_LAYER
; Z_HEIGHT: 100
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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
; OBJECT_ID: 492
G1 X142.04 Y118.573
G1 Z100
G1 E.8 F2400
G1 F2400
M73 P99 R0
G1 X156.08 Y132.259 E.60246
G1 X136.677 Y135.079 E.60246
G1 X128 Y152.661 E.60246
G1 X119.323 Y135.079 E.60246
G1 X99.92 Y132.259 E.60246
G1 X113.96 Y118.573 E.60246
G1 X110.645 Y99.249 E.60246
G1 X128 Y108.373 E.60246
G1 X145.355 Y99.249 E.60246
G1 X142.05 Y118.514 E.60062
; close powerlost recovery
M1003 S0
; WIPE_START
G1 F2400
G1 X143.479 Y119.914 E-.76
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

