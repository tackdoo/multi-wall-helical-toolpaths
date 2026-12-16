; HEADER_BLOCK_START
; BambuStudio 02.02.02.56
; model printing time: 38m 30s; total estimated time: 45m 6s
; total layer number: 500
; total filament length [mm] : 2273.06
; total filament volume [cm^3] : 5467.35
; total filament weight [g] : 6.89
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
M73 P0 R45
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
M73 P1 R44
G1 E50 F2400
M400
M104 S220
G92 E0
M73 P10 R40
G1 E50 F2400
M400
M106 P1 S255
G92 E0
G1 E5 F2400
M109 S200 ; drop nozzle temp, make filament shink a bit
G92 E0
M73 P11 R39
G1 E-0.5 F2400

M73 P12 R39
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
G1 X65 Y230 F18000
G1 Y264 F6000
M109 S200
G1 X100 F18000 ; first wipe mouth

G0 X135 Y253 F20000  ; move to exposed steel surface edge
G28 Z P0 T300; home z with low precision,permit 300deg temperature
G29.2 S0 ; turn off ABL
G0 Z5 F20000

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
    G29 A X103.33 Y103.331 I49.3389 J49.338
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
; OBJECT_ID: 420
G1 X104.569 Y132.835
G1 Z.2
G1 E.8 F2400
; FEATURE: Brim
; LINE_WIDTH: 0.5
G1 F2400
G1 X103.612 Y126.693 E.23151
G1 X103.56 Y125.986 E.0264
G1 X103.611 Y125.312 E.02521
G1 X104.569 Y119.129 E.23301
G1 X104.731 Y118.448 E.02609
G1 X105.008 Y117.771 E.02725
M73 P13 R39
G1 X107.84 Y112.228 E.23183
G1 X108.218 Y111.616 E.02677
G1 X108.665 Y111.093 E.02565
G1 X113.092 Y106.665 E.2332
G1 X113.64 Y106.201 E.02675
G1 X114.227 Y105.84 E.02567
G1 X119.771 Y103.008 E.23186
G1 X120.419 Y102.74 E.02613
G1 X121.131 Y102.568 E.02726
G1 X127.319 Y101.612 E.2332
G1 X128.024 Y101.561 E.02634
G1 X128.699 Y101.613 E.02521
G1 X134.835 Y102.569 E.23131
G1 X135.515 Y102.732 E.02605
G1 X136.189 Y103.008 E.02713
G1 X141.732 Y105.84 E.23184
G1 X142.344 Y106.218 E.02677
G1 X142.867 Y106.665 E.02565
G1 X147.295 Y111.093 E.23321
G1 X147.742 Y111.616 E.02566
G1 X148.12 Y112.228 E.02677
G1 X150.952 Y117.771 E.23186
G1 X151.216 Y118.405 E.02558
G1 X151.387 Y119.102 E.02672
G1 X152.384 Y125.283 E.23321
M73 P13 R38
G1 X152.44 Y126.017 E.02741
G1 X152.383 Y126.721 E.0263
G1 X151.386 Y132.863 E.23175
G1 X151.215 Y133.556 E.02661
G1 X150.952 Y134.189 E.02551
G1 X148.12 Y139.732 E.23186
G1 X147.741 Y140.345 E.02685
G1 X147.294 Y140.868 E.02563
M73 P14 R38
G1 X142.861 Y145.298 E.23341
G1 X142.314 Y145.763 E.02673
G1 X141.727 Y146.123 E.02566
G1 X136.189 Y148.952 E.23164
G1 X135.556 Y149.215 E.02552
G1 X134.863 Y149.386 E.02661
G1 X128.721 Y150.383 E.23174
G1 X127.986 Y150.44 E.02747
G1 X127.284 Y150.384 E.02624
G1 X121.102 Y149.387 E.23322
G1 X120.407 Y149.216 E.02666
G1 X119.771 Y148.952 E.02563
G1 X114.233 Y146.123 E.23162
G1 X113.621 Y145.745 E.0268
G1 X113.099 Y145.299 E.02558
G1 X108.666 Y140.869 E.23342
G1 X108.201 Y140.321 E.02678
G1 X107.84 Y139.733 E.0257
G1 X105.008 Y134.189 E.23186
G1 X104.741 Y133.543 E.02602
G1 X104.583 Y132.893 E.02492
G1 X105.028 Y132.785 F20000
G1 F2400
G1 X105.017 Y132.74 E.00171
G1 X104.068 Y126.646 E.22971
G1 X104.019 Y125.997 E.02424
G1 X104.067 Y125.359 E.02385
G1 X105.017 Y119.223 E.23127
G1 X105.171 Y118.578 E.02468
G1 X105.427 Y117.957 E.02502
G1 X108.236 Y112.457 E.23002
G1 X108.583 Y111.895 E.02459
G1 X109.005 Y111.399 E.02427
G1 X113.399 Y107.006 E.23143
G1 X113.901 Y106.579 E.02456
G1 X114.456 Y106.236 E.02429
G1 X119.958 Y103.426 E.23011
G1 X120.551 Y103.18 E.02392
G1 X121.225 Y103.016 E.02583
G1 X127.365 Y102.068 E.23139
G1 X128.033 Y102.02 E.02495
G1 X128.651 Y102.068 E.02309
G1 X134.741 Y103.017 E.22958
G1 X135.384 Y103.172 E.02464
G1 X136.003 Y103.427 E.02492
G1 X141.503 Y106.236 E.23002
G1 X142.065 Y106.583 E.02459
G1 X142.561 Y107.005 E.02427
G1 X146.955 Y111.399 E.23147
G1 X147.377 Y111.895 E.02427
G1 X147.724 Y112.457 E.02458
G1 X150.534 Y117.959 E.2301
G1 X150.776 Y118.539 E.02341
G1 X150.94 Y119.199 E.02531
G1 X151.929 Y125.331 E.23138
G1 X151.981 Y126.005 E.02517
G1 X151.928 Y126.671 E.02488
G1 X150.939 Y132.766 E.22997
G1 X150.776 Y133.422 E.02521
G1 X150.534 Y134.001 E.02336
G1 X147.724 Y139.503 E.23009
G1 X147.376 Y140.066 E.02465
G1 X146.954 Y140.561 E.02424
G1 X142.555 Y144.958 E.23165
G1 X142.053 Y145.385 E.02454
G1 X141.498 Y145.727 E.02427
G1 X136.001 Y148.534 E.22991
G1 X135.403 Y148.782 E.02414
G1 X134.766 Y148.939 E.02443
G1 X128.673 Y149.928 E.22991
G1 X127.997 Y149.981 E.02523
G1 X127.333 Y149.929 E.02482
G1 X121.199 Y148.94 E.23143
G1 X120.56 Y148.783 E.02449
G1 X119.958 Y148.534 E.02425
G1 X114.463 Y145.727 E.22985
G1 X113.9 Y145.38 E.02461
G1 X113.406 Y144.959 E.0242
G1 X109.007 Y140.562 E.23165
G1 X108.579 Y140.06 E.02459
G1 X108.236 Y139.504 E.02431
G1 X105.426 Y134.002 E.23012
G1 X105.181 Y133.411 E.02382
G1 X105.042 Y132.843 E.02178
G1 X105.487 Y132.734 F20000
G1 F2400
G1 X105.465 Y132.645 E.00342
G1 X104.523 Y126.599 E.22788
G1 X104.478 Y125.987 E.02287
G1 X104.522 Y125.406 E.02172
G1 X105.465 Y119.317 E.22949
G1 X105.612 Y118.709 E.02327
G1 X105.845 Y118.143 E.02281
G1 X108.632 Y112.686 E.22822
G1 X108.96 Y112.157 E.02319
G1 X109.345 Y111.706 E.02209
G1 X113.705 Y107.346 E.22966
G1 X114.162 Y106.956 E.02238
G1 X114.685 Y106.633 E.0229
G1 X120.145 Y103.844 E.22835
G1 X120.684 Y103.62 E.02173
G1 X121.32 Y103.464 E.02439
G1 X127.411 Y102.523 E.22955
G1 X128.042 Y102.479 E.02357
G1 X128.603 Y102.523 E.02097
G1 X134.647 Y103.465 E.22783
G1 X135.253 Y103.612 E.02323
G1 X135.817 Y103.845 E.02271
G1 X141.274 Y106.632 E.22822
G1 X141.803 Y106.96 E.02319
G1 X142.254 Y107.345 E.02209
G1 X146.615 Y111.706 E.22971
G1 X147.012 Y112.174 E.02287
G1 X147.328 Y112.686 E.02241
G1 X150.117 Y118.146 E.22835
G1 X150.337 Y118.673 E.02127
G1 X150.492 Y119.296 E.0239
G1 X151.474 Y125.38 E.22955
G1 X151.522 Y126.016 E.02374
G1 X151.473 Y126.622 E.02266
G1 X150.492 Y132.668 E.22814
G1 X150.343 Y133.268 E.02303
G1 X150.117 Y133.814 E.02199
G1 X147.328 Y139.273 E.22835
G1 X147.011 Y139.787 E.02248
G1 X146.614 Y140.255 E.02285
G1 X142.249 Y144.618 E.22988
G1 X141.792 Y145.007 E.02237
G1 X141.269 Y145.33 E.02288
G1 X135.815 Y148.116 E.22813
G1 X135.269 Y148.343 E.02199
G1 X134.669 Y148.492 E.02304
G1 X128.624 Y149.473 E.2281
G1 X127.986 Y149.522 E.02381
G1 X127.382 Y149.474 E.0226
G1 X121.295 Y148.492 E.22963
G1 X120.713 Y148.35 E.02233
G1 X120.145 Y148.116 E.02286
G1 X114.692 Y145.331 E.22807
G1 X114.162 Y145.003 E.02322
G1 X113.712 Y144.619 E.02204
G1 X109.347 Y140.256 E.22986
G1 X108.956 Y139.798 E.02242
G1 X108.633 Y139.275 E.02291
G1 X105.844 Y133.815 E.22836
G1 X105.621 Y133.278 E.02164
G1 X105.501 Y132.792 E.01865
G1 X105.946 Y132.682 F20000
G1 F2400
G1 X105.913 Y132.549 E.00511
G1 X104.978 Y126.553 E.22602
G1 X104.937 Y125.977 E.02149
G1 X104.977 Y125.452 E.01961
G1 X105.913 Y119.411 E.2277
G1 X106.045 Y118.861 E.02107
G1 X106.263 Y118.329 E.0214
G1 X109.028 Y112.916 E.2264
G1 X109.325 Y112.436 E.02102
G1 X109.685 Y112.012 E.02071
G1 X114.011 Y107.686 E.2279
G1 X114.441 Y107.321 E.021
G1 X114.915 Y107.029 E.02073
G1 X120.332 Y104.261 E.22658
G1 X120.817 Y104.06 E.01955
G1 X121.415 Y103.912 E.02295
G1 X127.456 Y102.979 E.22766
G1 X128.05 Y102.938 E.02218
G1 X128.555 Y102.978 E.01887
G1 X134.552 Y103.913 E.22606
G1 X135.101 Y104.046 E.02104
G1 X135.63 Y104.263 E.02131
G1 X141.044 Y107.028 E.22641
G1 X141.524 Y107.325 E.02102
G1 X141.948 Y107.685 E.02071
G1 X146.275 Y112.012 E.22792
G1 X146.635 Y112.435 E.0207
G1 X146.932 Y112.915 E.02103
G1 X149.699 Y118.334 E.22662
G1 X149.898 Y118.808 E.01913
G1 X150.045 Y119.393 E.0225
M73 P15 R38
G1 X151.018 Y125.428 E.22767
G1 X151.062 Y126.004 E.02152
G1 X151.018 Y126.573 E.02125
G1 X150.044 Y132.571 E.22633
G1 X149.91 Y133.115 E.02088
G1 X149.699 Y133.627 E.02061
G1 X146.932 Y139.044 E.22658
G1 X146.634 Y139.526 E.02109
G1 X146.274 Y139.949 E.02068
G1 X141.943 Y144.278 E.22809
G1 X141.513 Y144.642 E.02098
G1 X141.04 Y144.934 E.02072
G1 X135.628 Y147.699 E.22635
G1 X135.135 Y147.903 E.01986
G1 X134.571 Y148.044 E.02165
G1 X128.575 Y149.018 E.22625
G1 X127.976 Y149.062 E.02237
G1 X127.431 Y149.019 E.02039
G1 X121.391 Y148.045 E.22785
G1 X120.845 Y147.91 E.02094
G1 X120.331 Y147.698 E.0207
G1 X114.922 Y144.935 E.22624
G1 X114.441 Y144.638 E.02105
G1 X114.018 Y144.279 E.02066
G1 X109.687 Y139.95 E.2281
G1 X109.321 Y139.519 E.02104
G1 X109.029 Y139.045 E.02075
G1 X106.261 Y133.627 E.22659
G1 X106.06 Y133.145 E.01947
G1 X105.96 Y132.74 E.01553
G1 X106.404 Y132.63 F20000
G1 F2400
G1 X106.36 Y132.453 E.00679
G1 X105.434 Y126.507 E.22413
G1 X105.396 Y125.989 E.01936
G1 X105.432 Y125.5 E.01827
G1 X106.361 Y119.505 E.22593
G1 X106.485 Y118.992 E.01966
G1 X106.681 Y118.515 E.0192
G1 X109.424 Y113.146 E.22458
G1 X109.69 Y112.715 E.01887
G1 X110.025 Y112.318 E.01933
G1 X114.317 Y108.026 E.22609
G1 X114.703 Y107.699 E.01885
G1 X115.144 Y107.425 E.01935
G1 X120.52 Y104.679 E.22483
G1 X120.95 Y104.499 E.01739
G1 X121.511 Y104.36 E.02151
G1 X127.501 Y103.434 E.22574
G1 X128.057 Y103.397 E.02079
G1 X128.507 Y103.433 E.01679
G1 X134.457 Y104.361 E.22432
G1 X134.969 Y104.486 E.01963
G1 X135.444 Y104.681 E.01912
G1 X140.814 Y107.424 E.22459
G1 X141.245 Y107.69 E.01887
G1 X141.642 Y108.025 E.01933
G1 X145.935 Y112.318 E.22613
G1 X146.269 Y112.714 E.01931
G1 X146.536 Y113.145 E.01887
G1 X149.282 Y118.522 E.22487
G1 X149.459 Y118.943 E.01701
G1 X149.598 Y119.492 E.02108
G1 X150.563 Y125.476 E.22578
G1 X150.603 Y126.014 E.0201
G1 X150.563 Y126.524 E.01905
G1 X149.597 Y132.474 E.2245
G1 X149.477 Y132.962 E.01875
G1 X149.281 Y133.44 E.01923
G1 X146.536 Y138.815 E.22478
G1 X146.269 Y139.247 E.01893
G1 X145.934 Y139.643 E.0193
G1 X141.637 Y143.937 E.22629
G1 X141.251 Y144.265 E.01883
G1 X140.81 Y144.538 E.01934
G1 X135.44 Y147.281 E.22459
G1 X135.001 Y147.464 E.01774
G1 X134.474 Y147.597 E.02025
G1 X128.528 Y148.562 E.22436
G1 X127.988 Y148.603 E.02015
G1 X127.48 Y148.564 E.01899
G1 X121.488 Y147.597 E.22606
G1 X120.998 Y147.477 E.0188
G1 X120.518 Y147.28 E.01932
G1 X115.151 Y144.539 E.22444
G1 X114.703 Y144.261 E.01966
G1 X114.324 Y143.938 E.01852
G1 X110.027 Y139.644 E.22629
G1 X109.699 Y139.257 E.01888
G1 X109.425 Y138.816 E.01936
G1 X106.679 Y133.44 E.22484
G1 X106.499 Y133.011 E.01732
G1 X106.419 Y132.688 E.01241
G1 X106.855 Y132.55 F20000
G1 F2400
G1 X105.856 Y126.039 E.24533
G1 X105.873 Y125.709 E.01233
G1 X106.833 Y119.476 E.23488
G1 X106.92 Y119.144 E.01276
G1 X109.92 Y113.215 E.24751
G1 X110.305 Y112.685 E.02441
G1 X114.691 Y108.299 E.23101
G1 X114.949 Y108.089 E.01239
G1 X120.774 Y105.062 E.24451
G1 X121.411 Y104.854 E.02494
G1 X127.719 Y103.87 E.23779
G1 X128.274 Y103.876 E.0207
G1 X134.525 Y104.846 E.23561
G1 X134.856 Y104.933 E.01276
G1 X140.747 Y107.921 E.246
G1 X141.279 Y108.309 E.02455
G1 X145.842 Y112.918 E.24156
G1 X146.101 Y113.299 E.01714
G1 X148.937 Y118.886 E.23336
G1 X149.115 Y119.414 E.02075
G1 X150.143 Y125.931 E.24575
G1 X150.124 Y126.272 E.01272
G1 X149.125 Y132.498 E.23486
G1 X149.038 Y132.823 E.01253
G1 X146.04 Y138.745 E.24725
G1 X145.65 Y139.28 E.02464
G1 X141.036 Y143.845 E.24177
G1 X140.656 Y144.104 E.01712
G1 X135.075 Y146.937 E.23313
G1 X134.547 Y147.115 E.02075
G1 X128.037 Y148.143 E.24548
G1 X127.695 Y148.124 E.01275
G1 X121.423 Y147.113 E.23661
G1 X121.099 Y147.026 E.01251
G1 X115.245 Y144.061 E.24441
G1 X114.717 Y143.678 E.02431
G1 X110.301 Y139.271 E.23238
G1 X110.089 Y139.012 E.01243
G1 X107.062 Y133.186 E.24455
G1 X106.873 Y132.607 E.02269
G1 X107.308 Y132.491 F20000
G1 F2400
G1 X106.312 Y126.071 E.24198
G1 X106.324 Y125.785 E.01065
G1 X107.286 Y119.538 E.2354
G1 X107.364 Y119.253 E.01103
G1 X110.332 Y113.412 E.24401
G1 X110.621 Y113.015 E.01828
G1 X115.019 Y108.617 E.23167
G1 X115.244 Y108.438 E.01071
G1 X120.994 Y105.463 E.24114
G1 X121.47 Y105.308 E.01866
G1 X127.8 Y104.32 E.23862
G1 X128.195 Y104.326 E.01468
G1 X134.462 Y105.298 E.23624
G1 X134.748 Y105.377 E.01103
G1 X140.549 Y108.333 E.24251
G1 X140.947 Y108.624 E.01836
G1 X145.461 Y113.171 E.23864
G1 X145.689 Y113.498 E.01486
G1 X148.534 Y119.101 E.23406
G1 X148.662 Y119.474 E.01469
G1 X149.687 Y125.898 E.24227
G1 X149.674 Y126.192 E.01099
G1 X148.673 Y132.432 E.23538
G1 X148.595 Y132.712 E.01083
G1 X145.628 Y138.548 E.24384
G1 X145.336 Y138.948 E.01843
G1 X140.784 Y143.464 E.23885
G1 X140.457 Y143.692 E.01485
G1 X134.859 Y146.534 E.23383
G1 X134.486 Y146.662 E.01468
G1 X128.07 Y147.687 E.24199
G1 X127.775 Y147.674 E.01102
G1 X121.489 Y146.66 E.23714
G1 X121.21 Y146.582 E.01081
G1 X115.443 Y143.649 E.24099
G1 X115.047 Y143.362 E.0182
G1 X110.619 Y138.942 E.23304
G1 X110.438 Y138.717 E.01074
G1 X107.463 Y132.966 E.24117
G1 X107.327 Y132.548 E.0164
G1 X107.761 Y132.431 F20000
G1 F2400
G1 X106.769 Y126.094 E.2389
G1 X106.775 Y125.862 E.00864
G1 X107.739 Y119.6 E.23598
G1 X107.806 Y119.369 E.00895
G1 X110.744 Y113.61 E.2408
G1 X110.936 Y113.346 E.01217
G1 X115.348 Y108.935 E.23235
G1 X115.532 Y108.792 E.00869
G1 X121.213 Y105.864 E.23805
G1 X121.53 Y105.761 E.01241
G1 X127.882 Y104.77 E.23947
G1 X128.115 Y104.776 E.00867
G1 X134.4 Y105.751 E.23689
G1 X134.63 Y105.819 E.00895
G1 X140.351 Y108.745 E.23931
G1 X140.616 Y108.938 E.01223
G1 X145.085 Y113.431 E.23604
G1 X145.278 Y113.696 E.01221
G1 X148.131 Y119.317 E.23477
G1 X148.209 Y119.536 E.00866
G1 X149.231 Y125.873 E.23908
G1 X149.224 Y126.112 E.00892
G1 X148.22 Y132.368 E.23597
G1 X148.153 Y132.594 E.00878
G1 X145.216 Y138.35 E.2407
G1 X145.021 Y138.616 E.01228
G1 X140.524 Y143.089 E.23625
G1 X140.258 Y143.28 E.01219
G1 X134.643 Y146.131 E.23454
G1 X134.425 Y146.209 E.00865
G1 X128.095 Y147.231 E.2388
G1 X127.855 Y147.224 E.00894
G1 X121.554 Y146.208 E.23772
G1 X121.328 Y146.141 E.00877
G1 X115.641 Y143.237 E.23786
G1 X115.378 Y143.046 E.01212
G1 X110.936 Y138.613 E.23372
G1 X110.793 Y138.428 E.00872
G1 X107.864 Y132.747 E.23806
G1 X107.78 Y132.488 E.01016
G1 X108.214 Y132.37 F20000
G1 F2400
G1 X107.226 Y126.102 E.23637
G1 X107.225 Y125.94 E.00602
G1 X108.192 Y119.661 E.23663
G1 X108.243 Y119.501 E.00624
G1 X111.156 Y113.809 E.23816
G1 X111.252 Y113.677 E.00609
G1 X115.677 Y109.252 E.23308
G1 X115.808 Y109.156 E.00605
G1 X121.432 Y106.266 E.2355
G1 X121.59 Y106.214 E.00621
G1 X127.874 Y105.226 E.23693
G1 X128.036 Y105.226 E.00604
G1 X134.339 Y106.204 E.23755
G1 X134.498 Y106.256 E.00623
G1 X140.151 Y109.156 E.23667
G1 X140.284 Y109.253 E.00612
G1 X144.769 Y113.761 E.23684
G1 X144.865 Y113.893 E.0061
G1 X147.727 Y119.531 E.23549
G1 X147.777 Y119.685 E.00604
G1 X148.774 Y125.864 E.23311
G1 X148.774 Y126.031 E.00621
G1 X147.768 Y132.304 E.23663
G1 X147.717 Y132.46 E.00612
G1 X144.804 Y138.151 E.23812
G1 X144.707 Y138.284 E.00614
G1 X140.194 Y142.772 E.23706
G1 X140.061 Y142.868 E.0061
G1 X134.429 Y145.727 E.23526
G1 X134.275 Y145.777 E.00603
G1 X128.104 Y146.774 E.23281
G1 X127.937 Y146.774 E.00623
G1 X121.618 Y145.755 E.23839
G1 X121.462 Y145.704 E.00611
G1 X115.84 Y142.825 E.23528
G1 X115.708 Y142.73 E.00606
G1 X111.253 Y138.284 E.23444
G1 X111.156 Y138.152 E.00607
G1 X108.266 Y132.528 E.2355
G1 X108.233 Y132.427 E.00397
G1 X108.668 Y132.31 F20000
G1 F2400
G1 X107.675 Y126.02 E.23717
G1 X108.645 Y119.719 E.23744
G1 X111.568 Y114.008 E.23897
G1 X116.008 Y109.568 E.23387
G1 X121.65 Y106.668 E.2363
G1 X127.956 Y105.676 E.23773
G1 X134.279 Y106.658 E.23835
G1 X139.952 Y109.568 E.23748
G1 X144.453 Y114.091 E.23765
G1 X147.324 Y119.748 E.23629
G1 X148.324 Y125.948 E.23391
G1 X147.315 Y132.242 E.23744
G1 X144.392 Y137.953 E.23893
G1 X139.864 Y142.456 E.23786
G1 X134.212 Y145.324 E.23606
G1 X128.021 Y146.324 E.23361
G1 X121.68 Y145.302 E.2392
G1 X116.039 Y142.414 E.23608
G1 X111.568 Y137.953 E.23524
G1 X108.695 Y132.363 E.23408
; WIPE_START
G1 X108.378 Y130.388 E-.76
; WIPE_END
G1 E-.04 F2400
G1 X115.963 Y129.54 Z.6 F20000
G1 X147.595 Y126 Z.6
G1 Z.2
G1 E.8 F2400
; FEATURE: Outer wall
G1 F2400
G1 X146.615 Y132.034 E.22769
G1 X143.833 Y137.482 E.22785
G1 X139.476 Y141.835 E.22939
G1 X134.034 Y144.615 E.22762
G1 X128 Y145.595 E.22769
G1 X121.926 Y144.615 E.22916
G1 X116.484 Y141.835 E.22761
G1 X112.127 Y137.482 E.22939
M73 P15 R37
G1 X109.345 Y132.035 E.2278
G1 X108.405 Y126 E.22751
G1 X109.345 Y119.925 E.22897
G1 X112.127 Y114.478 E.22779
G1 X116.478 Y110.127 E.22917
G1 X121.925 Y107.345 E.22779
G1 X128.006 Y106.406 E.22919
G1 X128.418 Y106.47 E.01553
G1 X134.035 Y107.345 E.21175
G1 X139.482 Y110.127 E.2278
G1 X143.833 Y114.478 E.22917
G1 X146.615 Y119.926 E.22784
G1 X147.585 Y125.941 E.22692
; WIPE_START
G1 X147.271 Y127.916 E-.76
; WIPE_END
G1 E-.04 F2400
G1 X143.983 Y121.028 Z.6 F20000
G1 X138.732 Y110.027 Z.6
G1 Z.2
G1 E.8 F2400
; FEATURE: Bottom surface
; LINE_WIDTH: 0.50349
G1 F2400
G1 X143.461 Y114.756 E.25098
G1 X144.141 Y116.087 E.05611
G1 X137.873 Y109.819 E.33268
G1 X136.542 Y109.139 E.05611
G1 X144.821 Y117.418 E.43945
G1 X145.501 Y118.75 E.05611
G1 X135.21 Y108.459 E.54621
G1 X133.884 Y107.784 E.05582
G1 X146.176 Y120.076 E.65241
G1 X146.302 Y120.853 E.02952
G1 X133.113 Y107.664 E.70001
G1 X132.341 Y107.544 E.02931
G1 X146.427 Y121.63 E.74761
G1 X146.552 Y122.406 E.02952
G1 X131.57 Y107.424 E.79522
G1 X130.798 Y107.303 E.02931
G1 X146.677 Y123.183 E.84282
G1 X146.803 Y123.959 E.02952
G1 X130.027 Y107.183 E.89042
G1 X129.255 Y107.063 E.02931
G1 X146.928 Y124.736 E.93802
G1 X147.053 Y125.513 E.02952
G1 X128.483 Y106.943 E.98562
G1 X128.005 Y106.868 E.01815
G1 X127.791 Y106.901 E.00816
G1 X147.098 Y126.209 E1.02475
G1 X147.007 Y126.769 E.02131
G1 X127.227 Y106.989 E1.04987
G1 X126.662 Y107.076 E.02142
G1 X146.916 Y127.329 E1.07498
G1 X146.825 Y127.89 E.02131
G1 X126.098 Y107.163 E1.1001
G1 X125.534 Y107.25 E.02142
G1 X146.734 Y128.45 E1.12521
G1 X146.643 Y129.01 E.02131
M73 P16 R37
G1 X124.97 Y107.337 E1.15033
G1 X124.406 Y107.425 E.02142
G1 X146.552 Y129.571 E1.17544
G1 X146.461 Y130.131 E.02131
G1 X123.842 Y107.512 E1.20056
G1 X123.277 Y107.599 E.02142
G1 X146.37 Y130.692 E1.22567
G1 X146.279 Y131.252 E.02131
G1 X122.713 Y107.686 E1.25079
G1 X122.149 Y107.773 E.02142
G1 X146.188 Y131.812 E1.2759
G1 X146.176 Y131.89 E.00295
G1 X145.986 Y132.261 E.01565
G1 X121.699 Y107.974 E1.28907
G1 X121.268 Y108.194 E.01817
G1 X145.766 Y132.692 E1.30027
G1 X145.545 Y133.124 E.01817
G1 X120.836 Y108.415 E1.31146
G1 X120.405 Y108.635 E.01817
G1 X145.325 Y133.555 E1.32266
G1 X145.105 Y133.986 E.01817
G1 X119.974 Y108.855 E1.33385
G1 X119.543 Y109.075 E.01817
G1 X144.885 Y134.417 E1.34505
G1 X144.665 Y134.848 E.01817
G1 X119.112 Y109.295 E1.35624
G1 X118.681 Y109.516 E.01817
G1 X144.444 Y135.279 E1.36744
G1 X144.224 Y135.71 E.01817
G1 X118.25 Y109.736 E1.37863
G1 X117.818 Y109.956 E.01817
G1 X144.004 Y136.142 E1.38982
G1 X143.784 Y136.573 E.01817
G1 X117.387 Y110.176 E1.40102
G1 X116.956 Y110.397 E.01817
G1 X143.563 Y137.004 E1.41221
G1 X143.458 Y137.209 E.00867
G1 X143.288 Y137.38 E.00904
G1 X116.58 Y110.672 E1.41755
G1 X116.255 Y110.998 E.01729
G1 X142.962 Y137.705 E1.41755
G1 X142.637 Y138.031 E.01729
G1 X115.929 Y111.323 E1.41754
G1 X115.603 Y111.649 E.01729
G1 X142.311 Y138.356 E1.41754
G1 X141.985 Y138.682 E.01729
G1 X115.278 Y111.975 E1.41753
G1 X114.952 Y112.3 E.01729
G1 X141.659 Y139.008 E1.41753
G1 X141.333 Y139.333 E.01729
G1 X114.626 Y112.626 E1.41752
G1 X114.3 Y112.952 E.01729
G1 X141.008 Y139.659 E1.41752
G1 X140.682 Y139.984 E.01729
G1 X113.975 Y113.277 E1.41751
G1 X113.649 Y113.603 E.01729
G1 X140.356 Y140.31 E1.41751
G1 X140.03 Y140.635 E.01729
G1 X113.323 Y113.929 E1.4175
G1 X112.998 Y114.254 E.01729
G1 X139.705 Y140.961 E1.4175
G1 X139.379 Y141.287 E.01729
G1 X112.672 Y114.58 E1.41749
G1 X112.502 Y114.75 E.00905
G1 X112.397 Y114.956 E.00866
G1 X139.004 Y141.563 E1.41223
G1 X138.573 Y141.784 E.01817
G1 X112.177 Y115.387 E1.40103
G1 X111.956 Y115.818 E.01817
G1 X138.142 Y142.004 E1.38984
G1 X137.711 Y142.224 E.01817
G1 X111.736 Y116.249 E1.37864
G1 X111.516 Y116.68 E.01817
G1 X137.28 Y142.444 E1.36745
G1 X136.849 Y142.664 E.01817
G1 X111.296 Y117.112 E1.35625
G1 X111.075 Y117.543 E.01817
G1 X136.417 Y142.885 E1.34506
G1 X135.986 Y143.105 E.01817
G1 X110.855 Y117.974 E1.33386
G1 X110.635 Y118.405 E.01817
G1 X135.555 Y143.325 E1.32267
G1 X135.124 Y143.545 E.01817
G1 X110.415 Y118.836 E1.31147
G1 X110.195 Y119.267 E.01817
G1 X134.693 Y143.765 E1.30028
G1 X134.262 Y143.986 E.01817
G1 X109.974 Y119.698 E1.28909
G1 X109.786 Y120.067 E.01555
M73 P17 R37
G1 X109.773 Y120.149 E.00309
G1 X133.813 Y144.188 E1.27593
G1 X133.252 Y144.279 E.02131
G1 X109.686 Y120.713 E1.25082
G1 X109.599 Y121.277 E.02142
G1 X132.692 Y144.37 E1.22572
G1 X132.132 Y144.461 E.02131
G1 X109.511 Y121.841 E1.20061
G1 X109.424 Y122.405 E.02142
G1 X131.571 Y144.552 E1.1755
G1 X131.011 Y144.643 E.02131
G1 X109.337 Y122.969 E1.15039
G1 X109.249 Y123.533 E.02142
G1 X130.451 Y144.734 E1.12529
G1 X129.89 Y144.825 E.02131
G1 X109.162 Y124.097 E1.10018
G1 X109.075 Y124.661 E.02142
G1 X129.33 Y144.916 E1.07507
G1 X128.769 Y145.007 E.02131
G1 X108.987 Y125.225 E1.04996
G1 X108.9 Y125.789 E.02142
G1 X128.209 Y145.098 E1.02486
G1 X128 Y145.132 E.00797
G1 X127.513 Y145.053 E.01848
G1 X108.943 Y126.483 E.98566
G1 X109.063 Y127.254 E.02931
G1 X126.737 Y144.928 E.93806
G1 X125.96 Y144.803 E.02952
G1 X109.183 Y128.026 E.89046
G1 X109.303 Y128.797 E.02931
G1 X125.183 Y144.678 E.84286
G1 X124.407 Y144.552 E.02952
G1 X109.424 Y129.569 E.79526
G1 X109.544 Y130.341 E.02931
G1 X123.63 Y144.427 E.74766
G1 X122.854 Y144.302 E.02952
G1 X109.664 Y131.112 E.70005
G1 X109.784 Y131.884 E.02931
G1 X122.077 Y144.177 E.65245
G1 X120.751 Y143.502 E.05584
G1 X110.458 Y133.209 E.5463
G1 X111.138 Y134.54 E.05611
G1 X119.42 Y142.822 E.43954
G1 X118.088 Y142.142 E.05611
G1 X111.818 Y135.872 E.33278
G1 X112.498 Y137.203 E.05611
G1 X117.229 Y141.934 E.25108
; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X115.815 Y140.52 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y125.996
G1 Z.4
G1 E.8 F2400
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X147.787 Y126 E.00013
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.1898
M73 P17 R36
G1 X139.579 Y141.997 E.19144
G1 X134.094 Y144.798 E.18925
M73 P18 R36
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.172 Y132.115 E.1891
G1 X108.213 Y126 E.19019
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128.018 Y106.215 E.19128
G1 X134.094 Y107.162 E.18897
G1 X139.595 Y109.972 E.18979
G1 X143.988 Y114.365 E.1909
G1 X146.798 Y119.866 E.1898
G1 X147.777 Y125.936 E.18893
; WIPE_START
G1 X147.787 Y126 E-.02445
G1 X147.477 Y127.911 E-.73555
; WIPE_END
G1 E-.04 F2400
G1 X143.549 Y134.455 Z.8 F20000
G1 X138.977 Y142.071 Z.8
G1 Z.4
G1 E.8 F2400
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42221
G1 F2400
G1 X143.681 Y137.367 E.20562
G1 X144.241 Y136.27 E.03805
G1 X138.27 Y142.242 E.261
G1 X137.174 Y142.802 E.03805
G1 X144.801 Y135.174 E.3334
G1 X145.361 Y134.078 E.03805
G1 X136.077 Y143.362 E.4058
G1 X134.981 Y143.922 E.03805
G1 X145.921 Y132.981 E.4782
G1 X146.435 Y131.975 E.03491
G1 X146.444 Y131.922 E.00165
G1 X133.922 Y144.444 E.54732
G1 X133.282 Y144.548 E.02005
G1 X146.548 Y131.282 E.57985
G1 X146.652 Y130.642 E.02005
G1 X132.641 Y144.652 E.61238
G1 X132.001 Y144.756 E.02005
G1 X146.756 Y130.001 E.64492
G1 X146.86 Y129.361 E.02005
G1 X131.361 Y144.86 E.67745
G1 X130.72 Y144.964 E.02005
G1 X146.964 Y128.72 E.70998
G1 X147.068 Y128.08 E.02005
G1 X130.08 Y145.068 E.74252
G1 X129.44 Y145.172 E.02005
G1 X147.172 Y127.44 E.77505
G1 X147.275 Y126.799 E.02005
G1 X128.799 Y145.275 E.80758
G1 X128.159 Y145.379 E.02005
G1 X147.379 Y126.159 E.84011
G1 X147.405 Y126 E.00499
G1 X147.349 Y125.653 E.01086
G1 X127.653 Y145.349 E.86093
G1 X127.191 Y145.275 E.01446
G1 X147.275 Y125.191 E.87786
G1 X147.2 Y124.729 E.01446
G1 X126.729 Y145.2 E.8948
G1 X126.267 Y145.126 E.01446
G1 X147.126 Y124.267 E.91173
G1 X147.051 Y123.805 E.01446
G1 X125.805 Y145.051 E.92866
G1 X125.343 Y144.977 E.01446
G1 X146.977 Y123.343 E.94559
G1 X146.902 Y122.881 E.01446
G1 X124.881 Y144.902 E.96253
G1 X124.419 Y144.828 E.01446
G1 X146.828 Y122.419 E.97946
G1 X146.753 Y121.958 E.01446
G1 X123.958 Y144.753 E.99639
G1 X123.496 Y144.679 E.01446
G1 X146.679 Y121.496 E1.01333
G1 X146.604 Y121.034 E.01446
G1 X123.034 Y144.604 E1.03026
G1 X122.572 Y144.53 E.01446
G1 X146.53 Y120.572 E1.04719
G1 X146.455 Y120.11 E.01446
G1 X122.11 Y144.455 E1.06413
G1 X121.985 Y144.435 E.00392
G1 X121.726 Y144.303 E.00898
G1 X146.303 Y119.726 E1.07425
G1 X146.122 Y119.371 E.01232
G1 X121.371 Y144.122 E1.08184
G1 X121.016 Y143.94 E.01232
G1 X145.94 Y119.016 E1.08944
G1 X145.759 Y118.661 E.01232
G1 X120.661 Y143.759 E1.09703
G1 X120.306 Y143.578 E.01232
G1 X145.578 Y118.306 E1.10462
G1 X145.396 Y117.951 E.01232
G1 X119.951 Y143.396 E1.11221
G1 X119.596 Y143.215 E.01232
G1 X145.215 Y117.596 E1.1198
G1 X145.034 Y117.241 E.01232
G1 X119.241 Y143.034 E1.1274
G1 X118.886 Y142.852 E.01232
G1 X144.852 Y116.886 E1.13499
G1 X144.671 Y116.531 E.01232
G1 X118.531 Y142.671 E1.14258
G1 X118.176 Y142.489 E.01232
G1 X144.489 Y116.176 E1.15017
G1 X144.308 Y115.82 E.01232
G1 X117.82 Y142.308 E1.15776
G1 X117.465 Y142.127 E.01232
G1 X144.127 Y115.465 E1.16535
G1 X143.945 Y115.11 E.01232
G1 X117.11 Y141.945 E1.17295
G1 X116.755 Y141.764 E.01232
G1 X143.764 Y114.755 E1.18054
G1 X143.679 Y114.59 E.00575
G1 X143.536 Y114.447 E.00625
G1 X116.447 Y141.536 E1.18408
G1 X116.178 Y141.268 E.01172
G1 X143.268 Y114.178 E1.18408
G1 X143 Y113.91 E.01172
G1 X115.91 Y141 E1.18408
G1 X115.642 Y140.732 E.01172
G1 X142.732 Y113.642 E1.18408
M73 P19 R36
G1 X142.464 Y113.374 E.01172
G1 X115.374 Y140.464 E1.18408
G1 X115.106 Y140.195 E.01172
G1 X142.195 Y113.106 E1.18408
G1 X141.927 Y112.837 E.01172
G1 X114.837 Y139.927 E1.18408
G1 X114.569 Y139.659 E.01172
G1 X141.659 Y112.569 E1.18408
G1 X141.391 Y112.301 E.01172
G1 X114.301 Y139.391 E1.18408
G1 X114.033 Y139.123 E.01172
G1 X141.123 Y112.033 E1.18408
G1 X140.854 Y111.765 E.01172
G1 X113.765 Y138.854 E1.18408
G1 X113.496 Y138.586 E.01172
G1 X140.586 Y111.496 E1.18408
G1 X140.318 Y111.228 E.01172
G1 X113.228 Y138.318 E1.18408
G1 X112.96 Y138.05 E.01172
G1 X140.05 Y110.96 E1.18408
G1 X139.782 Y110.692 E.01172
G1 X112.692 Y137.782 E1.18408
G1 X112.424 Y137.513 E.01172
G1 X139.513 Y110.424 E1.18408
G1 X139.37 Y110.281 E.00625
G1 X139.205 Y110.196 E.00575
G1 X112.196 Y137.205 E1.18054
G1 X112.015 Y136.85 E.01232
G1 X138.85 Y110.015 E1.17295
G1 X138.495 Y109.833 E.01232
G1 X111.833 Y136.495 E1.16536
G1 X111.652 Y136.14 E.01232
G1 X138.14 Y109.652 E1.15776
G1 X137.784 Y109.471 E.01232
G1 X111.47 Y135.785 E1.15017
G1 X111.289 Y135.43 E.01232
G1 X137.429 Y109.289 E1.14258
G1 X137.074 Y109.108 E.01232
G1 X111.108 Y135.074 E1.13499
G1 X110.926 Y134.719 E.01232
G1 X136.719 Y108.926 E1.1274
G1 X136.364 Y108.745 E.01232
G1 X110.745 Y134.364 E1.11981
G1 X110.564 Y134.009 E.01232
G1 X136.009 Y108.564 E1.11222
G1 X135.654 Y108.382 E.01232
G1 X110.382 Y133.654 E1.10462
G1 X110.201 Y133.299 E.01232
G1 X135.299 Y108.201 E1.09703
G1 X134.944 Y108.02 E.01232
G1 X110.02 Y132.944 E1.08944
G1 X109.838 Y132.589 E.01232
G1 X134.589 Y107.838 E1.08185
G1 X134.234 Y107.657 E.01232
G1 X109.657 Y132.234 E1.07426
G1 X109.535 Y131.997 E.00824
G1 X109.511 Y131.843 E.0048
G1 X133.849 Y107.506 E1.06379
G1 X133.385 Y107.433 E.01452
G1 X109.439 Y131.38 E1.04668
M73 P20 R36
G1 X109.366 Y130.916 E.0145
G1 X132.921 Y107.361 E1.02958
G1 X132.457 Y107.289 E.01452
G1 X109.293 Y130.452 E1.01247
G1 X109.22 Y129.989 E.01451
G1 X131.993 Y107.216 E.99537
G1 X131.529 Y107.144 E.01452
G1 X109.148 Y129.525 E.97827
G1 X109.075 Y129.062 E.01451
G1 X131.065 Y107.072 E.96116
G1 X130.6 Y106.999 E.01452
G1 X109.002 Y128.598 E.94406
M73 P20 R35
G1 X108.929 Y128.134 E.0145
G1 X130.136 Y106.927 E.92696
G1 X129.672 Y106.855 E.01452
G1 X108.856 Y127.671 E.90985
G1 X108.784 Y127.207 E.0145
G1 X129.208 Y106.782 E.89275
G1 X128.744 Y106.71 E.01452
G1 X108.711 Y126.743 E.87564
G1 X108.638 Y126.28 E.0145
G1 X128.28 Y106.638 E.85854
G1 X128.018 Y106.597 E.00821
G1 X127.742 Y106.639 E.00861
G1 X108.633 Y125.749 E.83525
G1 X108.731 Y125.114 E.01985
G1 X127.108 Y106.737 E.80325
G1 X126.474 Y106.835 E.01983
G1 X108.83 Y124.479 E.77124
G1 X108.928 Y123.845 E.01985
G1 X125.84 Y106.932 E.73923
G1 X125.206 Y107.03 E.01983
G1 X109.026 Y123.21 E.70723
G1 X109.124 Y122.575 E.01985
G1 X124.572 Y107.127 E.67522
G1 X123.938 Y107.225 E.01983
G1 X109.223 Y121.941 E.64322
G1 X109.321 Y121.306 E.01985
G1 X123.304 Y107.322 E.61121
G1 X122.67 Y107.42 E.01983
G1 X109.419 Y120.671 E.5792
G1 X109.517 Y120.036 E.01985
G1 X122.036 Y107.518 E.5472
G1 X121.983 Y107.526 E.00167
G1 X120.979 Y108.039 E.03484
G1 X110.039 Y118.979 E.4782
G1 X110.599 Y117.882 E.03805
G1 X119.882 Y108.599 E.40579
G1 X118.786 Y109.159 E.03805
G1 X111.159 Y116.786 E.33339
G1 X111.719 Y115.69 E.03805
G1 X117.69 Y109.719 E.26098
G1 X116.593 Y110.279 E.03805
G1 X111.889 Y114.983 E.2056
; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X113.304 Y113.568 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y125.996
G1 Z.6
G1 E.8 F2400
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
M73 P21 R35
G1 X147.787 Y126 E.00013
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.1898
G1 X139.568 Y142.002 E.1918
G1 X134.094 Y144.798 E.18887
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.19 Y132.149 E.18791
G1 X109.162 Y132.095 E.00186
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128.03 Y106.217 E.19164
G1 X134.094 Y107.162 E.18859
G1 X139.595 Y109.972 E.18979
G1 X143.988 Y114.365 E.1909
G1 X146.798 Y119.866 E.1898
G1 X147.777 Y125.937 E.18894
; WIPE_START
G1 X147.787 Y126 E-.02435
G1 X147.477 Y127.911 E-.73565
; WIPE_END
G1 E-.04 F2400
G1 X145.532 Y120.53 Z1 F20000
G1 X144.071 Y114.982 Z1
G1 Z.6
G1 E.8 F2400
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42221
G1 F2400
G1 X139.367 Y110.279 E.20559
G1 X138.271 Y109.719 E.03805
G1 X144.241 Y115.689 E.26097
G1 X144.801 Y116.786 E.03805
G1 X137.174 Y109.159 E.33338
G1 X136.078 Y108.599 E.03805
G1 X145.361 Y117.882 E.40578
G1 X145.921 Y118.979 E.03805
G1 X134.981 Y108.039 E.47819
G1 X133.977 Y107.526 E.03486
G1 X133.923 Y107.517 E.00167
G1 X146.444 Y120.037 E.54725
G1 X146.547 Y120.677 E.02002
G1 X133.288 Y107.418 E.57954
G1 X132.653 Y107.319 E.01988
G1 X146.65 Y121.317 E.61182
G1 X146.753 Y121.956 E.02002
G1 X132.017 Y107.22 E.6441
G1 X131.382 Y107.121 E.01988
G1 X146.856 Y122.596 E.67638
G1 X146.959 Y123.235 E.02002
G1 X130.746 Y107.022 E.70867
G1 X130.111 Y106.923 E.01988
G1 X147.063 Y123.875 E.74095
G1 X147.166 Y124.514 E.02002
G1 X129.476 Y106.824 E.77323
G1 X128.84 Y106.725 E.01988
G1 X147.269 Y125.154 E.80551
G1 X147.372 Y125.793 E.02002
G1 X128.205 Y106.626 E.8378
G1 X128.03 Y106.599 E.00548
G1 X127.693 Y106.65 E.01053
G1 X147.355 Y126.312 E.85941
G1 X147.28 Y126.774 E.01445
G1 X127.228 Y106.722 E.87647
G1 X126.762 Y106.793 E.01454
G1 X147.205 Y127.235 E.89352
G1 X147.13 Y127.697 E.01445
G1 X126.297 Y106.864 E.91058
G1 X125.832 Y106.936 E.01454
G1 X147.055 Y128.158 E.92763
G1 X146.98 Y128.62 E.01445
G1 X125.367 Y107.007 E.94468
G1 X124.902 Y107.078 E.01454
G1 X146.905 Y129.081 E.96174
G1 X146.83 Y129.543 E.01445
G1 X124.437 Y107.15 E.97879
G1 X123.972 Y107.221 E.01454
G1 X146.755 Y130.004 E.99585
G1 X146.68 Y130.466 E.01445
G1 X123.507 Y107.292 E1.0129
G1 X123.042 Y107.364 E.01454
G1 X146.605 Y130.927 E1.02996
G1 X146.53 Y131.389 E.01445
G1 X122.577 Y107.435 E1.04701
G1 X122.112 Y107.506 E.01454
G1 X146.456 Y131.85 E1.06407
G1 X146.435 Y131.975 E.00391
G1 X146.303 Y132.234 E.00899
G1 X121.726 Y107.657 E1.07425
G1 X121.371 Y107.838 E.01232
G1 X146.122 Y132.589 E1.08184
G1 X145.94 Y132.944 E.01232
G1 X121.016 Y108.02 E1.08943
G1 X120.661 Y108.201 E.01232
G1 X145.759 Y133.299 E1.09703
G1 X145.578 Y133.654 E.01232
G1 X120.306 Y108.382 E1.10462
G1 X119.951 Y108.564 E.01232
G1 X145.396 Y134.009 E1.11221
G1 X145.215 Y134.364 E.01232
G1 X119.596 Y108.745 E1.1198
G1 X119.241 Y108.926 E.01232
G1 X145.034 Y134.719 E1.12739
G1 X144.852 Y135.074 E.01232
G1 X118.886 Y109.108 E1.13499
G1 X118.531 Y109.289 E.01232
G1 X144.671 Y135.429 E1.14258
G1 X144.489 Y135.784 E.01232
G1 X118.176 Y109.471 E1.15017
G1 X117.821 Y109.652 E.01232
G1 X144.308 Y136.139 E1.15776
G1 X144.127 Y136.495 E.01232
G1 X117.465 Y109.833 E1.16535
G1 X117.11 Y110.015 E.01232
G1 X143.945 Y136.85 E1.17295
G1 X143.764 Y137.205 E.01232
G1 X116.755 Y110.196 E1.18054
G1 X116.59 Y110.281 E.00575
G1 X116.447 Y110.424 E.00625
G1 X143.536 Y137.513 E1.18407
G1 X143.268 Y137.781 E.01172
G1 X116.178 Y110.692 E1.18405
M73 P22 R35
G1 X115.91 Y110.96 E.01172
G1 X142.999 Y138.049 E1.18404
G1 X142.73 Y138.317 E.01172
G1 X115.642 Y111.228 E1.18402
G1 X115.374 Y111.496 E.01172
G1 X142.462 Y138.584 E1.184
G1 X142.193 Y138.852 E.01172
G1 X115.106 Y111.765 E1.18399
G1 X114.837 Y112.033 E.01172
G1 X141.925 Y139.12 E1.18397
G1 X141.656 Y139.388 E.01172
G1 X114.569 Y112.301 E1.18395
G1 X114.301 Y112.569 E.01172
G1 X141.387 Y139.656 E1.18394
G1 X141.119 Y139.923 E.01172
G1 X114.033 Y112.837 E1.18392
G1 X113.765 Y113.106 E.01172
G1 X140.85 Y140.191 E1.1839
G1 X140.582 Y140.459 E.01172
G1 X113.496 Y113.374 E1.18388
G1 X113.228 Y113.642 E.01172
G1 X140.313 Y140.727 E1.18387
G1 X140.045 Y140.995 E.01172
G1 X112.96 Y113.91 E1.18385
G1 X112.692 Y114.178 E.01172
G1 X139.776 Y141.262 E1.18383
G1 X139.507 Y141.53 E.01172
M73 P22 R34
G1 X112.424 Y114.447 E1.18382
G1 X112.281 Y114.59 E.00625
G1 X112.196 Y114.755 E.00575
G1 X139.205 Y141.764 E1.18055
G1 X138.85 Y141.946 E.01232
G1 X112.015 Y115.11 E1.17296
G1 X111.833 Y115.465 E.01232
G1 X138.495 Y142.127 E1.16537
G1 X138.14 Y142.308 E.01232
G1 X111.652 Y115.82 E1.15777
G1 X111.471 Y116.175 E.01232
G1 X137.785 Y142.49 E1.15018
G1 X137.43 Y142.671 E.01232
G1 X111.289 Y116.531 E1.14259
G1 X111.108 Y116.886 E.01232
G1 X137.075 Y142.852 E1.135
G1 X136.72 Y143.034 E.01232
G1 X110.927 Y117.241 E1.1274
G1 X110.745 Y117.596 E.01232
G1 X136.365 Y143.215 E1.11981
G1 X136.009 Y143.396 E.01232
G1 X110.564 Y117.951 E1.11222
G1 X110.382 Y118.306 E.01232
G1 X135.654 Y143.578 E1.10462
G1 X135.299 Y143.759 E.01232
G1 X110.201 Y118.661 E1.09703
G1 X110.02 Y119.016 E.01232
G1 X134.944 Y143.94 E1.08944
G1 X134.589 Y144.122 E.01232
G1 X109.838 Y119.371 E1.08185
G1 X109.657 Y119.726 E.01232
G1 X134.234 Y144.303 E1.07425
G1 X133.975 Y144.435 E.00899
G1 X133.85 Y144.456 E.00391
G1 X109.506 Y120.111 E1.06408
M73 P23 R34
G1 X109.434 Y120.576 E.01453
G1 X133.389 Y144.53 E1.04706
G1 X132.927 Y144.605 E.01445
G1 X109.362 Y121.04 E1.03003
G1 X109.29 Y121.505 E.01453
G1 X132.466 Y144.68 E1.013
G1 X132.004 Y144.755 E.01445
G1 X109.218 Y121.969 E.99597
G1 X109.146 Y122.434 E.01453
G1 X131.543 Y144.83 E.97895
G1 X131.081 Y144.905 E.01445
G1 X109.074 Y122.898 E.96192
G1 X109.002 Y123.362 E.01453
G1 X130.62 Y144.98 E.94489
G1 X130.158 Y145.055 E.01445
G1 X108.931 Y123.827 E.92786
G1 X108.859 Y124.291 E.01453
G1 X129.697 Y145.13 E.91084
G1 X129.235 Y145.205 E.01445
G1 X108.787 Y124.756 E.89381
G1 X108.715 Y125.22 E.01453
G1 X128.774 Y145.28 E.87678
G1 X128.313 Y145.355 E.01445
G1 X108.643 Y125.685 E.85975
G1 X108.594 Y126 E.00985
G1 X108.626 Y126.204 E.0064
G1 X127.794 Y145.372 E.83781
G1 X127.154 Y145.269 E.02002
G1 X108.725 Y126.84 E.80553
G1 X108.824 Y127.475 E.01988
G1 X126.515 Y145.166 E.77325
G1 X125.875 Y145.063 E.02002
G1 X108.923 Y128.111 E.74096
G1 X109.022 Y128.746 E.01988
G1 X125.235 Y144.959 E.70868
G1 X124.596 Y144.856 E.02002
G1 X109.121 Y129.382 E.6764
G1 X109.22 Y130.017 E.01988
G1 X123.956 Y144.753 E.64411
G1 X123.317 Y144.65 E.02002
G1 X109.319 Y130.652 E.61183
G1 X109.418 Y131.288 E.01988
G1 X122.677 Y144.547 E.57955
G1 X122.038 Y144.444 E.02002
G1 X109.517 Y131.923 E.54726
G1 X109.526 Y131.978 E.00172
G1 X110.038 Y132.98 E.03477
G1 X120.979 Y143.922 E.47825
G1 X119.883 Y143.361 E.03805
G1 X110.598 Y134.077 E.40583
G1 X111.158 Y135.173 E.03806
G1 X118.786 Y142.801 E.33342
G1 X117.69 Y142.241 E.03805
G1 X111.718 Y136.27 E.261
G1 X112.279 Y137.367 E.03806
G1 X116.983 Y142.071 E.20561
; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X115.569 Y140.657 E-.76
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
; OBJECT_ID: 420
M73 P24 R34
G1 X147.787 Y125.996
G1 Z.8
G1 E.8 F2400
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2400
G1 X147.787 Y126 E.00012
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.585 Y141.994 E.19125
G1 X134.094 Y144.798 E.18944
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.206 Y132.182 E.18679
G1 X109.162 Y132.095 E.00299
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128.01 Y106.214 E.19104
G1 X134.094 Y107.162 E.18922
G1 X139.594 Y109.971 E.18974
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.777 Y125.937 E.18895
; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.787 Y126 E-.02424
G1 X147.477 Y127.911 E-.73576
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
; OBJECT_ID: 420
G1 X147.787 Y125.996
G1 Z1
G1 E.8 F2400
G1 F2400
G1 X147.787 Y126 E.00011
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.574 Y141.999 E.1916
G1 X134.094 Y144.798 E.18909
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.223 Y132.215 E.18563
G1 X109.162 Y132.095 E.00414
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128.022 Y106.216 E.1914
G1 X134.094 Y107.162 E.18884
G1 X139.594 Y109.971 E.18974
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.777 Y125.937 E.18896
; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.787 Y126 E-.02413
G1 X147.477 Y127.911 E-.73587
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
; OBJECT_ID: 420
G1 X147.787 Y125.997
G1 Z1.2
G1 E.8 F2400
G1 F2400
G1 X147.787 Y126 E.0001
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.564 Y142.005 E.19195
G1 X134.094 Y144.798 E.18871
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.24 Y132.249 E.18448
G1 X109.162 Y132.095 E.00529
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128.034 Y106.218 E.19176
G1 X134.094 Y107.162 E.18846
M73 P24 R33
G1 X139.564 Y109.955 E.18869
G1 X143.988 Y114.365 E.19195
G1 X146.798 Y119.866 E.1898
G1 X147.777 Y125.938 E.18897
; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.787 Y126 E-.024
G1 X147.477 Y127.912 E-.736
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
; OBJECT_ID: 420
G1 X147.787 Y125.997
G1 Z1.4
G1 E.8 F2400
G1 F2400
G1 X147.787 Y126 E.00009
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.553 Y142.011 E.00144
G1 X134.094 Y144.798 E.18833
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.257 Y132.282 E.18332
G1 X109.162 Y132.095 E.00645
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.046 Y106.22 E.00145
G1 X134.094 Y107.162 E.18808
G1 X139.553 Y109.949 E.18831
G1 X139.594 Y109.971 E.00144
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.777 Y125.938 E.18898
; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.787 Y126 E-.02388
G1 X147.477 Y127.912 E-.73612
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
; OBJECT_ID: 420
G1 X147.787 Y125.997
G1 Z1.6
G1 E.8 F2400
G1 F2400
G1 X147.787 Y126 E.00008
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.542 Y142.017 E.00182
G1 X134.094 Y144.798 E.18795
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.274 Y132.317 E.18214
G1 X109.162 Y132.095 E.00763
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.058 Y106.222 E.00183
G1 X134.094 Y107.162 E.18771
G1 X139.542 Y109.943 E.18792
G1 X139.594 Y109.971 E.00182
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.777 Y125.938 E.18899
; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.787 Y126 E-.02376
G1 X147.477 Y127.912 E-.73624
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 9/500
; update layer progress
M73 L9
M991 S0 P8 ;notify layer change
G17
M73 P25 R33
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
; OBJECT_ID: 420
G1 X147.787 Y126.002
G1 Z1.8
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.18963
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.53 Y142.023 E.00221
G1 X134.094 Y144.798 E.18755
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.291 Y132.35 E.18098
G1 X109.162 Y132.095 E.00879
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.071 Y106.224 E.00221
G1 X134.094 Y107.162 E.18733
G1 X139.53 Y109.937 E.18753
G1 X139.594 Y109.971 E.00221
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.943 E.18914
; CHANGE_LAYER
; Z_HEIGHT: 2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.918 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126.002
G1 Z2
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.18964
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.52 Y142.028 E.00256
G1 X134.094 Y144.798 E.1872
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.308 Y132.384 E.17983
G1 X109.162 Y132.095 E.00994
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.083 Y106.226 E.00258
G1 X134.094 Y107.162 E.18695
G1 X139.52 Y109.932 E.18718
G1 X139.594 Y109.971 E.00256
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.943 E.18913
; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.918 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126.002
G1 Z2.2
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.18965
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.509 Y142.034 E.00294
G1 X134.094 Y144.798 E.18682
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.325 Y132.417 E.17867
G1 X109.162 Y132.095 E.0111
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.095 Y106.228 E.00296
G1 X134.094 Y107.162 E.18657
G1 X139.509 Y109.926 E.1868
G1 X139.594 Y109.971 E.00294
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.942 E.18912
; CHANGE_LAYER
; Z_HEIGHT: 2.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.917 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126.001
G1 Z2.4
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.18966
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.498 Y142.04 E.00333
G1 X134.094 Y144.798 E.18643
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.342 Y132.451 E.17752
G1 X109.162 Y132.095 E.01225
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.107 Y106.23 E.00334
G1 X134.094 Y107.162 E.1862
G1 X139.498 Y109.92 E.18641
G1 X139.594 Y109.971 E.00333
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.942 E.18911
; CHANGE_LAYER
; Z_HEIGHT: 2.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.917 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126.001
G1 Z2.6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.18966
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.487 Y142.046 E.00371
G1 X134.094 Y144.798 E.18605
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.359 Y132.484 E.17637
G1 X109.162 Y132.095 E.0134
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.119 Y106.231 E.00372
G1 X134.094 Y107.162 E.18582
G1 X139.487 Y109.914 E.18603
G1 X139.594 Y109.971 E.00371
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.942 E.1891
; CHANGE_LAYER
; Z_HEIGHT: 2.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.917 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126.001
G1 Z2.8
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.18967
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.477 Y142.051 E.00408
G1 X134.094 Y144.798 E.18568
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.376 Y132.518 E.17521
G1 X109.162 Y132.095 E.01456
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.131 Y106.233 E.0041
G1 X134.094 Y107.162 E.18544
G1 X139.477 Y109.909 E.18566
G1 X139.594 Y109.971 E.00408
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.942 E.1891
; CHANGE_LAYER
; Z_HEIGHT: 3
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.917 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126.001
G1 Z3
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.18968
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.465 Y142.057 E.00446
G1 X134.094 Y144.798 E.1853
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.392 Y132.551 E.17409
G1 X109.162 Y132.095 E.01568
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.143 Y106.235 E.00447
G1 X134.094 Y107.162 E.18506
G1 X139.465 Y109.903 E.18528
G1 X139.594 Y109.971 E.00446
M73 P26 R33
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18909
; CHANGE_LAYER
; Z_HEIGHT: 3.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z3.2
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.18969
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.455 Y142.063 E.00484
G1 X134.094 Y144.798 E.18492
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.409 Y132.584 E.17293
G1 X109.162 Y132.095 E.01684
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.156 Y106.237 E.00485
G1 X134.095 Y107.162 E.18469
G1 X139.455 Y109.897 E.1849
G1 X139.594 Y109.971 E.00484
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18908
; CHANGE_LAYER
; Z_HEIGHT: 3.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z3.4
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.444 Y142.069 E.00521
G1 X134.094 Y144.798 E.18455
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.426 Y132.618 E.17178
G1 X109.162 Y132.095 E.01799
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.168 Y106.239 E.00523
G1 X134.094 Y107.162 E.18431
G1 X139.444 Y109.891 E.18453
G1 X139.594 Y109.971 E.00521
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 3.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z3.6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.433 Y142.074 E.00559
G1 X134.094 Y144.798 E.18417
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.444 Y132.652 E.1706
G1 X109.162 Y132.095 E.01918
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.18 Y106.241 E.00561
G1 X134.094 Y107.162 E.18393
G1 X139.433 Y109.886 E.18415
G1 X139.594 Y109.971 E.00559
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 3.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z3.8
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.422 Y142.08 E.00597
G1 X134.094 Y144.798 E.18379
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.461 Y132.686 E.16943
G1 X109.162 Y132.095 E.02034
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18979
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18979
G1 X128 Y106.213 E.19073
G1 X128.192 Y106.243 E.00598
G1 X134.094 Y107.162 E.18355
G1 X139.422 Y109.88 E.18377
G1 X139.594 Y109.971 E.00597
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z4
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.411 Y142.086 E.00634
G1 X134.094 Y144.798 E.18342
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.478 Y132.719 E.16828
G1 X109.162 Y132.095 E.02149
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.204 Y106.245 E.00636
G1 X134.094 Y107.162 E.18318
G1 X139.411 Y109.874 E.1834
G1 X139.594 Y109.971 E.00634
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 4.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z4.2
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.401 Y142.092 E.00672
G1 X134.094 Y144.798 E.18304
M73 P26 R32
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.494 Y132.753 E.16713
G1 X109.162 Y132.095 E.02264
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.216 Y106.247 E.00674
G1 X134.094 Y107.162 E.1828
G1 X139.401 Y109.868 E.18302
G1 X139.594 Y109.971 E.00672
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 4.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z4.4
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.389 Y142.097 E.00711
G1 X134.094 Y144.798 E.18265
M73 P27 R32
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.511 Y132.786 E.16597
G1 X109.162 Y132.095 E.0238
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18979
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18979
G1 X128 Y106.213 E.19073
G1 X128.228 Y106.249 E.00712
G1 X134.094 Y107.162 E.18242
G1 X139.389 Y109.863 E.18263
G1 X139.594 Y109.971 E.00711
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 4.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z4.6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.379 Y142.103 E.00747
G1 X134.094 Y144.798 E.1823
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.528 Y132.82 E.16482
G1 X109.162 Y132.095 E.02496
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18979
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18979
G1 X128 Y106.213 E.19073
G1 X128.241 Y106.251 E.00749
G1 X134.094 Y107.162 E.18204
G1 X139.379 Y109.857 E.18227
G1 X139.594 Y109.971 E.00747
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 4.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z4.8
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.368 Y142.109 E.00785
G1 X134.094 Y144.798 E.18191
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.545 Y132.852 E.1637
G1 X109.162 Y132.095 E.02607
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18979
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18979
G1 X128 Y106.213 E.19073
G1 X128.253 Y106.253 E.00787
G1 X134.094 Y107.162 E.18166
G1 X139.368 Y109.851 E.18189
G1 X139.594 Y109.971 E.00785
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 5
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z5
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.357 Y142.115 E.00824
G1 X134.094 Y144.798 E.18152
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.562 Y132.887 E.16251
G1 X109.162 Y132.095 E.02727
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18979
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18979
G1 X128 Y106.213 E.19073
G1 X128.265 Y106.254 E.00825
G1 X134.094 Y107.162 E.18129
G1 X139.357 Y109.845 E.1815
G1 X139.594 Y109.971 E.00824
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 5.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z5.2
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.346 Y142.12 E.00862
G1 X134.094 Y144.798 E.18114
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.579 Y132.92 E.16139
G1 X109.162 Y132.095 E.02838
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.277 Y106.256 E.00863
G1 X134.095 Y107.162 E.18091
G1 X139.346 Y109.84 E.18112
G1 X139.594 Y109.971 E.00862
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 5.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z5.4
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.335 Y142.126 E.00899
G1 X134.094 Y144.798 E.18077
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X109.596 Y132.954 E.1602
G1 X109.162 Y132.095 E.02957
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.289 Y106.258 E.00901
G1 X134.095 Y107.162 E.18053
G1 X139.335 Y109.834 E.18075
G1 X139.594 Y109.971 E.00899
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 5.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z5.6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.324 Y142.132 E.00936
G1 X134.094 Y144.798 E.1804
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X109.613 Y132.988 E.15904
G1 X109.162 Y132.095 E.03073
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.301 Y106.26 E.00938
G1 X134.095 Y107.162 E.18016
G1 X139.324 Y109.828 E.18038
G1 X139.594 Y109.971 E.00936
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 5.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
M73 P28 R32
G1 X147.787 Y126
G1 Z5.8
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.313 Y142.138 E.00975
G1 X134.094 Y144.798 E.18001
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.629 Y133.02 E.15792
G1 X109.162 Y132.095 E.03185
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.313 Y106.262 E.00976
G1 X134.095 Y107.162 E.17978
G1 X139.313 Y109.822 E.17999
G1 X139.594 Y109.971 E.00975
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.303 Y142.143 E.01011
G1 X134.094 Y144.798 E.17965
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X109.647 Y133.055 E.15673
G1 X109.162 Y132.095 E.03304
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.326 Y106.264 E.01014
G1 X134.095 Y107.162 E.1794
G1 X139.303 Y109.817 E.17963
G1 X139.594 Y109.971 E.01011
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 6.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z6.2
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.292 Y142.149 E.0105
G1 X134.094 Y144.798 E.17926
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.663 Y133.087 E.15562
G1 X109.162 Y132.095 E.03415
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.338 Y106.266 E.01052
G1 X134.095 Y107.162 E.17902
G1 X139.292 Y109.811 E.17924
G1 X139.594 Y109.971 E.0105
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 6.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z6.4
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.281 Y142.155 E.01088
G1 X134.094 Y144.798 E.17888
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.681 Y133.122 E.15442
G1 X109.162 Y132.095 E.03535
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18979
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18979
G1 X128 Y106.213 E.19073
G1 X128.35 Y106.268 E.01089
G1 X134.095 Y107.162 E.17864
G1 X139.281 Y109.805 E.17886
G1 X139.594 Y109.971 E.01088
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 6.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z6.6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.27 Y142.16 E.01124
G1 X134.094 Y144.798 E.17852
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.698 Y133.155 E.15327
G1 X109.162 Y132.095 E.0365
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.362 Y106.27 E.01127
G1 X134.095 Y107.162 E.17827
G1 X139.27 Y109.8 E.1785
G1 X139.594 Y109.971 E.01124
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 6.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z6.8
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.259 Y142.166 E.01163
G1 X134.094 Y144.798 E.17813
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.714 Y133.188 E.15215
G1 X109.162 Y132.095 E.03762
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.374 Y106.272 E.01165
G1 X134.095 Y107.162 E.17789
G1 X139.259 Y109.794 E.17811
G1 X139.594 Y109.971 E.01163
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 7
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z7
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.248 Y142.172 E.01202
G1 X134.094 Y144.798 E.17774
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.732 Y133.223 E.15096
G1 X109.162 Y132.095 E.03881
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18979
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18979
G1 X128 Y106.213 E.19073
G1 X128.386 Y106.274 E.01203
G1 X134.095 Y107.162 E.17751
M73 P29 R32
G1 X139.248 Y109.788 E.17772
G1 X139.594 Y109.971 E.01202
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 7.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z7.2
M73 P29 R31
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.238 Y142.178 E.01238
G1 X134.094 Y144.798 E.17738
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.748 Y133.255 E.14984
G1 X109.162 Y132.095 E.03993
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.398 Y106.276 E.0124
G1 X134.095 Y107.162 E.17713
G1 X139.238 Y109.782 E.17736
G1 X139.594 Y109.971 E.01238
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 7.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z7.4
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.227 Y142.184 E.01276
G1 X134.094 Y144.798 E.177
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.765 Y133.29 E.14865
G1 X109.162 Y132.095 E.04112
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18979
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18979
G1 X128 Y106.213 E.19073
G1 X128.411 Y106.277 E.01278
G1 X134.095 Y107.162 E.17676
G1 X139.227 Y109.776 E.17698
G1 X139.594 Y109.971 E.01276
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 7.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z7.6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.216 Y142.189 E.01314
G1 X134.094 Y144.798 E.17662
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.782 Y133.322 E.14753
G1 X109.162 Y132.095 E.04224
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18979
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18979
G1 X128 Y106.213 E.19073
G1 X128.423 Y106.279 E.01316
G1 X134.095 Y107.162 E.17638
G1 X139.216 Y109.771 E.1766
G1 X139.594 Y109.971 E.01314
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 7.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z7.8
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.205 Y142.195 E.01351
G1 X134.094 Y144.798 E.17625
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X109.799 Y133.357 E.14634
G1 X109.162 Y132.095 E.04343
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.435 Y106.281 E.01354
G1 X134.095 Y107.162 E.176
G1 X139.205 Y109.765 E.17623
G1 X139.594 Y109.971 E.01351
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y125.999
G1 Z8
G1 E.8 F2400
G1 F2400
G1 X147.787 Y126 E.00003
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.194 Y142.201 E.0139
G1 X134.094 Y144.798 E.17586
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X109.816 Y133.39 E.14518
G1 X109.162 Y132.095 E.04458
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.447 Y106.283 E.01391
G1 X134.095 Y107.162 E.17563
G1 X139.194 Y109.759 E.17584
G1 X139.594 Y109.971 E.0139
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.94 E.18904
; CHANGE_LAYER
; Z_HEIGHT: 8.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.787 Y126 E-.02311
G1 X147.477 Y127.914 E-.73689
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
; OBJECT_ID: 420
G1 X147.787 Y125.999
G1 Z8.2
G1 E.8 F2400
G1 F2400
G1 X147.787 Y126 E.00003
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.183 Y142.207 E.01427
G1 X134.094 Y144.798 E.17549
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.833 Y133.424 E.14403
G1 X109.162 Y132.095 E.04574
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.459 Y106.285 E.01429
G1 X134.095 Y107.162 E.17525
G1 X139.183 Y109.753 E.17546
G1 X139.594 Y109.971 E.01427
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.94 E.18904
; CHANGE_LAYER
; Z_HEIGHT: 8.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.787 Y126 E-.02316
G1 X147.477 Y127.914 E-.73684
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
; OBJECT_ID: 420
G1 X147.787 Y125.999
G1 Z8.4
G1 E.8 F2400
G1 F1920
M73 P30 R31
G1 X147.787 Y126 E.00003
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.173 Y142.212 E.01464
G1 X134.094 Y144.798 E.17512
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.85 Y133.457 E.14288
G1 X109.162 Y132.095 E.04689
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.471 Y106.287 E.01467
G1 X134.095 Y107.162 E.17487
G1 X139.173 Y109.748 E.1751
G1 X139.594 Y109.971 E.01464
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.94 E.18904
; CHANGE_LAYER
; Z_HEIGHT: 8.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.787 Y126 E-.0232
G1 X147.477 Y127.914 E-.7368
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
; OBJECT_ID: 420
G1 X147.787 Y125.999
G1 Z8.6
G1 E.8 F2400
G1 F2400
G1 X147.787 Y126 E.00004
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.162 Y142.218 E.01503
G1 X134.094 Y144.798 E.17473
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.867 Y133.491 E.14172
G1 X109.162 Y132.095 E.04805
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.483 Y106.289 E.01505
G1 X134.095 Y107.162 E.17449
G1 X139.162 Y109.742 E.17471
G1 X139.594 Y109.971 E.01503
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.94 E.18903
; CHANGE_LAYER
; Z_HEIGHT: 8.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.787 Y126 E-.02323
G1 X147.477 Y127.914 E-.73677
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
; OBJECT_ID: 420
G1 X147.787 Y125.999
G1 Z8.8
G1 E.8 F2400
G1 F2400
G1 X147.787 Y126 E.00004
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.151 Y142.224 E.01541
G1 X134.094 Y144.798 E.17435
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.884 Y133.524 E.14057
G1 X109.162 Y132.095 E.0492
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.496 Y106.291 E.01543
G1 X134.095 Y107.162 E.17411
G1 X139.151 Y109.736 E.17433
G1 X139.594 Y109.971 E.01541
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.939 E.18903
; CHANGE_LAYER
; Z_HEIGHT: 9
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.787 Y126 E-.02326
G1 X147.477 Y127.914 E-.73674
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
; OBJECT_ID: 420
G1 X147.787 Y125.999
G1 Z9
G1 E.8 F2400
G1 F2400
G1 X147.787 Y126 E.00004
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.14 Y142.229 E.01578
G1 X134.094 Y144.798 E.17398
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.901 Y133.558 E.13941
G1 X109.162 Y132.095 E.05036
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.508 Y106.293 E.0158
G1 X134.095 Y107.162 E.17374
G1 X139.14 Y109.731 E.17396
G1 X139.594 Y109.971 E.01578
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.777 Y125.939 E.18903
; CHANGE_LAYER
; Z_HEIGHT: 9.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.787 Y126 E-.02328
G1 X147.477 Y127.914 E-.73672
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
; OBJECT_ID: 420
G1 X147.787 Y125.999
G1 Z9.2
G1 E.8 F2400
G1 F2400
G1 X147.787 Y126 E.00004
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.129 Y142.235 E.01616
G1 X134.094 Y144.798 E.1736
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.918 Y133.591 E.13826
G1 X109.162 Y132.095 E.05151
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18979
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18979
G1 X128 Y106.213 E.19073
G1 X128.52 Y106.295 E.01618
G1 X134.095 Y107.162 E.17336
G1 X139.129 Y109.725 E.17358
G1 X139.594 Y109.971 E.01616
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.777 Y125.939 E.18903
; CHANGE_LAYER
; Z_HEIGHT: 9.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.787 Y126 E-.0233
G1 X147.477 Y127.914 E-.7367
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
; OBJECT_ID: 420
G1 X147.787 Y125.999
G1 Z9.4
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.18972
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X139.118 Y142.241 E.01654
G1 X134.095 Y144.798 E.1732
G1 X128 Y145.787 E.18974
G1 X121.866 Y144.798 E.1909
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.162 Y132.095 E.18977
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.532 Y106.297 E.01656
G1 X134.095 Y107.162 E.17298
G1 X139.118 Y109.719 E.1732
G1 X139.594 Y109.971 E.01654
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.94 E.18905
; CHANGE_LAYER
; Z_HEIGHT: 9.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.463 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y125.999
G1 Z9.6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.18972
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X139.107 Y142.247 E.01691
G1 X134.095 Y144.798 E.17283
G1 X132.366 Y145.066 E.05374
G1 X128 Y145.787 E.13599
G1 X121.866 Y144.798 E.1909
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.162 Y132.095 E.18977
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18979
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18979
G1 X128 Y106.213 E.19073
G1 X128.544 Y106.299 E.01694
G1 X134.095 Y107.162 E.1726
G1 X139.107 Y109.713 E.17283
G1 X139.594 Y109.971 E.01691
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.94 E.18905
; CHANGE_LAYER
; Z_HEIGHT: 9.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.463 Y127.915 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 49/500
; update layer progress
M73 L49
M991 S0 P48 ;notify layer change
G17
M73 P31 R31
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
; OBJECT_ID: 420
G1 X147.787 Y125.999
G1 Z9.8
G1 E.8 F2400
G1 F2400
G1 X147.685 Y126.553 E.0173
G1 X146.798 Y132.094 E.17243
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X139.096 Y142.253 E.0173
G1 X134.095 Y144.798 E.17244
G1 X132.329 Y145.072 E.0549
G1 X128 Y145.787 E.13484
G1 X121.866 Y144.798 E.1909
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.162 Y132.095 E.18977
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.556 Y106.3 E.01731
G1 X134.095 Y107.162 E.17223
G1 X139.096 Y109.707 E.17244
G1 X139.594 Y109.971 E.0173
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.94 E.18905
; CHANGE_LAYER
; Z_HEIGHT: 10
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.685 Y126.553 E-.23555
G1 X147.466 Y127.916 E-.52445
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
; OBJECT_ID: 420
G1 X147.787 Y125.999
G1 Z10
G1 E.8 F2400
G1 F2400
G1 X147.682 Y126.565 E.01768
G1 X146.798 Y132.094 E.17205
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X139.085 Y142.258 E.01767
G1 X134.095 Y144.798 E.17206
G1 X132.292 Y145.077 E.05605
G1 X128 Y145.787 E.13369
G1 X121.866 Y144.798 E.1909
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.162 Y132.095 E.18977
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.568 Y106.302 E.01769
G1 X134.095 Y107.162 E.17185
G1 X139.085 Y109.702 E.17206
G1 X139.594 Y109.971 E.01767
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
M73 P31 R30
G1 X147.778 Y125.94 E.18905
; CHANGE_LAYER
; Z_HEIGHT: 10.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.682 Y126.565 E-.24025
G1 X147.466 Y127.916 E-.51975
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
; OBJECT_ID: 420
G1 X147.787 Y125.999
G1 Z10.2
G1 E.8 F2400
G1 F2400
G1 X147.68 Y126.577 E.01806
G1 X146.798 Y132.094 E.17167
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X134.094 Y144.798 E.18975
G1 X128.577 Y145.68 E.17167
G1 X127.998 Y145.787 E.01811
G1 X121.866 Y144.798 E.19084
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.162 Y132.095 E.18977
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.581 Y106.304 E.01807
G1 X134.095 Y107.162 E.17147
G1 X139.075 Y109.696 E.17169
G1 X139.594 Y109.971 E.01804
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.94 E.18905
; CHANGE_LAYER
; Z_HEIGHT: 10.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.68 Y126.577 E-.24495
G1 X147.466 Y127.916 E-.51505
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
; OBJECT_ID: 420
G1 X147.787 Y125.999
G1 Z10.4
G1 E.8 F2400
G1 F2400
G1 X147.678 Y126.59 E.01844
G1 X146.798 Y132.094 E.17129
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X139.064 Y142.27 E.01843
G1 X134.094 Y144.798 E.17132
G1 X128.59 Y145.678 E.17129
G1 X127.998 Y145.787 E.01849
G1 X121.866 Y144.798 E.19084
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.19091
G1 X109.162 Y132.095 E.18977
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.593 Y106.306 E.01845
G1 X134.095 Y107.162 E.1711
G1 X139.064 Y109.69 E.17131
G1 X139.594 Y109.971 E.01843
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.94 E.18905
; CHANGE_LAYER
; Z_HEIGHT: 10.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.678 Y126.59 E-.24966
G1 X147.466 Y127.916 E-.51034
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
; OBJECT_ID: 420
G1 X147.787 Y125.999
G1 Z10.6
G1 E.8 F2400
G1 F2400
G1 X147.676 Y126.602 E.01882
G1 X146.798 Y132.094 E.17091
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X139.053 Y142.276 E.01881
G1 X134.095 Y144.798 E.17093
G1 X132.181 Y145.095 E.05951
G1 X128 Y145.787 E.13023
G1 X121.866 Y144.798 E.1909
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X109.162 Y132.095 E.18977
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.605 Y106.308 E.01882
G1 X134.095 Y107.162 E.17072
G1 X139.053 Y109.684 E.17093
G1 X139.594 Y109.971 E.01881
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.94 E.18905
; CHANGE_LAYER
; Z_HEIGHT: 10.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.676 Y126.602 E-.25437
G1 X147.466 Y127.916 E-.50563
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
; OBJECT_ID: 420
G1 X147.787 Y125.999
G1 Z10.8
G1 E.8 F2400
G1 F2400
G1 X147.673 Y126.614 E.0192
G1 X146.798 Y132.094 E.17053
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X139.042 Y142.281 E.01918
G1 X134.094 Y144.798 E.17057
G1 X128.614 Y145.673 E.17053
G1 X127.998 Y145.787 E.01925
G1 X121.866 Y144.798 E.19084
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X109.162 Y132.095 E.18977
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.679 Y114.918 E.17056
G1 X111.971 Y114.366 E.01918
G1 X116.365 Y109.972 E.19095
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.617 Y106.31 E.0192
G1 X134.095 Y107.162 E.17034
G1 X139.042 Y109.679 E.17056
G1 X139.594 Y109.971 E.01918
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.94 E.18905
; CHANGE_LAYER
; Z_HEIGHT: 11
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.673 Y126.614 E-.25908
G1 X147.465 Y127.916 E-.50092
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z11
G1 E.8 F2400
G1 F2400
G1 X147.671 Y126.626 E.01957
G1 X146.798 Y132.094 E.17015
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X139.031 Y142.287 E.01956
G1 X134.095 Y144.798 E.17017
G1 X132.107 Y145.106 E.06181
G1 X128 Y145.787 E.12792
G1 X123.853 Y145.106 E.12913
G1 X121.865 Y144.798 E.0618
G1 X116.365 Y141.988 E.18979
M73 P32 R30
G1 X111.972 Y137.595 E.19091
G1 X110.07 Y133.893 E.12788
G1 X109.162 Y132.095 E.06189
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.673 Y114.929 E.17017
G1 X111.971 Y114.366 E.01956
G1 X116.365 Y109.972 E.19095
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.629 Y106.312 E.01958
G1 X134.095 Y107.162 E.16996
G1 X139.031 Y109.673 E.17018
G1 X139.594 Y109.971 E.01956
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.777 Y125.94 E.18906
; CHANGE_LAYER
; Z_HEIGHT: 11.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.671 Y126.626 E-.26364
G1 X147.465 Y127.916 E-.49636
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z11.2
G1 E.8 F2400
G1 F2400
G1 X147.669 Y126.638 E.01995
G1 X146.798 Y132.094 E.16977
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X139.02 Y142.293 E.01994
G1 X134.095 Y144.798 E.1698
G1 X132.07 Y145.112 E.06296
G1 X128 Y145.787 E.12678
G1 X121.866 Y144.798 E.1909
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X110.087 Y133.927 E.12671
G1 X109.162 Y132.095 E.06306
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.667 Y114.94 E.1698
G1 X111.971 Y114.366 E.01994
G1 X116.365 Y109.972 E.19095
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.641 Y106.314 E.01996
G1 X134.095 Y107.162 E.16958
G1 X139.02 Y109.667 E.1698
G1 X139.594 Y109.971 E.01994
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.777 Y125.94 E.18906
; CHANGE_LAYER
; Z_HEIGHT: 11.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.669 Y126.638 E-.26833
G1 X147.465 Y127.916 E-.49167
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z11.4
G1 E.8 F2400
G1 F2400
G1 X147.667 Y126.65 E.02033
G1 X146.798 Y132.094 E.16939
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X139.01 Y142.298 E.02031
G1 X134.094 Y144.798 E.16944
G1 X128.65 Y145.667 E.16939
G1 X128 Y145.787 E.02033
G1 X127.331 Y145.667 E.02088
G1 X121.866 Y144.798 E.17003
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X110.104 Y133.961 E.12555
G1 X109.162 Y132.095 E.06421
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19074
G1 X111.662 Y114.95 E.16943
G1 X111.971 Y114.366 E.02031
G1 X116.365 Y109.972 E.19095
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.653 Y106.316 E.02033
G1 X134.095 Y107.162 E.16921
G1 X139.01 Y109.662 E.16943
G1 X139.594 Y109.971 E.02031
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.666 Y125.331 E.17003
G1 X147.776 Y125.94 E.01904
; CHANGE_LAYER
; Z_HEIGHT: 11.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.667 Y126.65 E-.27289
G1 X147.465 Y127.916 E-.48711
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z11.6
G1 E.8 F2400
G1 F2400
G1 X147.664 Y126.662 E.02071
G1 X146.798 Y132.094 E.16901
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X134.095 Y144.798 E.18973
G1 X131.996 Y145.123 E.06526
G1 X127.998 Y145.787 E.12453
G1 X123.964 Y145.123 E.12561
G1 X121.866 Y144.798 E.06526
G1 X116.365 Y141.988 E.18979
G1 X111.972 Y137.595 E.19091
G1 X109.162 Y132.095 E.18977
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.656 Y114.961 E.16904
G1 X111.971 Y114.366 E.02069
G1 X116.365 Y109.972 E.19095
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.666 Y106.318 E.02071
G1 X134.095 Y107.162 E.16883
G1 X138.999 Y109.656 E.16904
G1 X139.594 Y109.971 E.02069
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.664 Y125.318 E.16964
G1 X147.776 Y125.94 E.01943
; CHANGE_LAYER
; Z_HEIGHT: 11.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.664 Y126.662 E-.27758
G1 X147.464 Y127.916 E-.48242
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z11.8
G1 E.8 F2400
G1 F2400
G1 X147.662 Y126.675 E.02109
G1 X146.798 Y132.094 E.16863
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X138.988 Y142.31 E.02107
G1 X134.095 Y144.798 E.16866
G1 X131.959 Y145.129 E.06641
G1 X128.674 Y145.662 E.10225
G1 X128 Y145.787 E.02108
G1 X127.306 Y145.662 E.02166
G1 X121.866 Y144.798 E.16925
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X110.138 Y134.028 E.12324
G1 X109.162 Y132.095 E.06652
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.65 Y114.972 E.16866
G1 X111.971 Y114.366 E.02107
G1 X116.365 Y109.972 E.19095
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.678 Y106.32 E.02109
G1 X134.095 Y107.162 E.16845
G1 X138.988 Y109.65 E.16867
G1 X139.594 Y109.971 E.02107
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.662 Y125.306 E.16925
G1 X147.776 Y125.94 E.01982
; CHANGE_LAYER
; Z_HEIGHT: 12
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.662 Y126.675 E-.28228
G1 X147.464 Y127.916 E-.47773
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z12
G1 E.8 F2400
G1 F2400
G1 X147.66 Y126.687 E.02147
G1 X146.798 Y132.094 E.16825
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X138.977 Y142.316 E.02144
G1 X134.095 Y144.798 E.1683
G1 X131.922 Y145.135 E.06756
G1 X128.686 Y145.66 E.10072
G1 X128 Y145.787 E.02146
G1 X127.293 Y145.66 E.02205
G1 X121.866 Y144.798 E.16886
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X110.155 Y134.061 E.12209
G1 X109.162 Y132.095 E.06768
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.644 Y114.983 E.16829
G1 X111.971 Y114.366 E.02144
G1 X116.365 Y109.972 E.19095
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.69 Y106.322 E.02147
G1 X134.095 Y107.162 E.16807
G1 X138.977 Y109.644 E.1683
G1 X139.594 Y109.971 E.02144
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.66 Y125.293 E.16886
G1 X147.776 Y125.94 E.02021
; CHANGE_LAYER
; Z_HEIGHT: 12.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.66 Y126.687 E-.28697
G1 X147.464 Y127.916 E-.47303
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z12.2
G1 E.8 F2400
G1 F2400
G1 X147.658 Y126.699 E.02185
G1 X146.798 Y132.094 E.16787
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X134.095 Y144.798 E.18973
G1 X131.885 Y145.141 E.06872
G1 X128.699 Y145.658 E.09918
G1 X127.998 Y145.787 E.02189
G1 X124.075 Y145.141 E.12215
G1 X121.866 Y144.798 E.06872
G1 X116.365 Y141.988 E.18979
G1 X111.972 Y137.595 E.19091
G1 X109.162 Y132.095 E.18977
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.638 Y114.994 E.16791
G1 X111.971 Y114.366 E.02183
G1 X116.365 Y109.972 E.19095
G1 X121.865 Y107.162 E.18979
G1 X128 Y106.213 E.19073
G1 X128.702 Y106.323 E.02185
G1 X134.095 Y107.162 E.1677
G1 X138.966 Y109.638 E.16791
G1 X139.594 Y109.971 E.02183
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.658 Y125.281 E.16847
G1 X147.776 Y125.94 E.02059
; CHANGE_LAYER
; Z_HEIGHT: 12.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.658 Y126.699 E-.29166
G1 X147.464 Y127.916 E-.46834
; WIPE_END
M73 P33 R30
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z12.4
G1 E.8 F2400
G1 F2400
G1 X147.656 Y126.711 E.02223
G1 X146.798 Y132.094 E.16749
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X138.955 Y142.327 E.02221
G1 X134.095 Y144.798 E.16753
G1 X131.848 Y145.146 E.06987
G1 X128.711 Y145.656 E.09765
G1 X128 Y145.787 E.02222
G1 X127.268 Y145.655 E.02283
G1 X121.866 Y144.798 E.16808
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X110.189 Y134.128 E.11978
G1 X109.162 Y132.095 E.06999
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.633 Y115.005 E.16753
G1 X111.971 Y114.366 E.02221
G1 X116.365 Y109.972 E.19095
G1 X121.865 Y107.162 E.18979
G1 X128 Y106.213 E.19073
G1 X128.714 Y106.325 E.02222
G1 X134.095 Y107.162 E.16732
G1 X138.955 Y109.633 E.16753
G1 X139.594 Y109.971 E.02221
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.655 Y125.268 E.16808
G1 X147.776 Y125.94 E.02098
; CHANGE_LAYER
; Z_HEIGHT: 12.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.656 Y126.711 E-.29635
G1 X147.464 Y127.916 E-.46365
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z12.6
G1 E.8 F2400
G1 F2400
G1 X147.653 Y126.723 E.02261
G1 X146.798 Y132.094 E.16712
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X138.945 Y142.333 E.02257
G1 X134.095 Y144.798 E.16716
G1 X131.811 Y145.152 E.07102
G1 X128.723 Y145.653 E.09612
G1 X128 Y145.787 E.0226
G1 X127.256 Y145.653 E.02321
G1 X121.866 Y144.798 E.16769
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X110.206 Y134.162 E.11862
G1 X109.162 Y132.095 E.07114
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.627 Y115.015 E.16716
G1 X111.971 Y114.366 E.02257
G1 X116.365 Y109.972 E.19095
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.726 Y106.327 E.0226
G1 X134.095 Y107.162 E.16694
G1 X138.945 Y109.627 E.16716
G1 X139.594 Y109.971 E.02257
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.653 Y125.256 E.16769
G1 X147.776 Y125.94 E.02137
; CHANGE_LAYER
; Z_HEIGHT: 12.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.653 Y126.723 E-.30104
G1 X147.463 Y127.916 E-.45896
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z12.8
G1 E.8 F2400
G1 F2400
G1 X147.651 Y126.735 E.02299
G1 X146.798 Y132.094 E.16674
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X138.933 Y142.339 E.02296
G1 X134.095 Y144.798 E.16677
G1 X131.774 Y145.158 E.07218
G1 X128.735 Y145.651 E.09459
G1 X128 Y145.787 E.02298
G1 X127.243 Y145.651 E.0236
G1 X121.866 Y144.798 E.16731
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X110.222 Y134.195 E.11749
G1 X109.162 Y132.095 E.07228
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.621 Y115.027 E.16677
G1 X111.971 Y114.366 E.02296
G1 X116.365 Y109.972 E.19095
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.738 Y106.329 E.02298
G1 X134.095 Y107.162 E.16656
G1 X138.933 Y109.621 E.16678
G1 X139.594 Y109.971 E.02296
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.651 Y125.243 E.1673
G1 X147.776 Y125.94 E.02176
; CHANGE_LAYER
; Z_HEIGHT: 13
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.651 Y126.735 E-.30574
G1 X147.463 Y127.916 E-.45426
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z13
G1 E.8 F2400
G1 F2400
G1 X147.649 Y126.747 E.02337
M73 P33 R29
G1 X146.798 Y132.094 E.16636
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X138.922 Y142.345 E.02335
G1 X134.094 Y144.798 E.1664
G1 X128.747 Y145.649 E.16636
G1 X128 Y145.787 E.02337
G1 X127.231 Y145.649 E.02399
G1 X121.866 Y144.798 E.16692
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X110.239 Y134.229 E.11632
G1 X109.162 Y132.095 E.07345
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.615 Y115.038 E.16639
G1 X111.971 Y114.366 E.02335
G1 X116.365 Y109.972 E.19095
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.751 Y106.331 E.02336
G1 X134.095 Y107.162 E.16619
G1 X138.922 Y109.615 E.16639
G1 X139.594 Y109.971 E.02335
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.649 Y125.231 E.16691
G1 X147.776 Y125.94 E.02215
; CHANGE_LAYER
; Z_HEIGHT: 13.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.649 Y126.747 E-.31043
G1 X147.463 Y127.916 E-.44957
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z13.2
G1 E.8 F2400
G1 F2400
G1 X147.647 Y126.76 E.02375
G1 X146.798 Y132.094 E.16598
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X138.912 Y142.35 E.02371
G1 X134.094 Y144.798 E.16604
G1 X128.76 Y145.647 E.16598
G1 X128 Y145.787 E.02375
G1 X127.218 Y145.646 E.02438
G1 X121.866 Y144.798 E.16653
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X110.256 Y134.262 E.11517
G1 X109.162 Y132.095 E.0746
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.61 Y115.048 E.16603
G1 X111.971 Y114.366 E.02371
G1 X116.365 Y109.972 E.19095
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.763 Y106.333 E.02374
G1 X134.095 Y107.162 E.16581
G1 X138.912 Y109.61 E.16603
G1 X139.594 Y109.971 E.02371
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.646 Y125.218 E.16652
G1 X147.776 Y125.94 E.02254
; CHANGE_LAYER
; Z_HEIGHT: 13.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.647 Y126.76 E-.31512
G1 X147.463 Y127.916 E-.44488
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z13.4
G1 E.8 F2400
G1 F2400
G1 X147.644 Y126.772 E.02413
G1 X146.798 Y132.094 E.1656
G1 X143.988 Y137.595 E.1898
G1 X139.594 Y141.989 E.19095
G1 X138.901 Y142.356 E.02409
G1 X134.095 Y144.798 E.16564
G1 X131.662 Y145.175 E.07563
G1 X128.771 Y145.644 E.08999
G1 X128 Y145.787 E.02412
G1 X127.206 Y145.644 E.02477
G1 X121.866 Y144.798 E.16614
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.19091
G1 X110.273 Y134.296 E.114
G1 X109.162 Y132.095 E.07576
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.604 Y115.059 E.16564
G1 X111.971 Y114.366 E.02409
G1 X116.365 Y109.972 E.19095
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.775 Y106.335 E.02411
G1 X134.095 Y107.162 E.16543
G1 X138.901 Y109.604 E.16564
G1 X139.594 Y109.971 E.02409
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.644 Y125.206 E.16614
G1 X147.776 Y125.94 E.02293
; CHANGE_LAYER
; Z_HEIGHT: 13.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.644 Y126.772 E-.31981
G1 X147.462 Y127.916 E-.44019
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z13.6
G1 E.8 F2400
G1 F2400
G1 X147.642 Y126.784 E.02451
G1 X146.798 Y132.094 E.16523
G1 X143.989 Y137.594 E.18975
G1 X139.594 Y141.989 E.191
G1 X138.89 Y142.362 E.02446
G1 X134.095 Y144.798 E.16527
G1 X131.625 Y145.181 E.07679
G1 X128.784 Y145.642 E.08846
G1 X128 Y145.787 E.0245
G1 X127.194 Y145.642 E.02516
G1 X121.866 Y144.798 E.16576
G1 X116.366 Y141.989 E.18974
G1 X111.972 Y137.595 E.19096
G1 X110.29 Y134.329 E.11288
G1 X109.162 Y132.095 E.07689
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.598 Y115.07 E.16527
G1 X111.971 Y114.366 E.02446
G1 X116.365 Y109.972 E.19096
G1 X119.631 Y108.29 E.11288
G1 X121.865 Y107.162 E.07689
M73 P34 R29
G1 X128 Y106.213 E.19075
G1 X128.787 Y106.337 E.02449
G1 X134.095 Y107.162 E.16505
G1 X138.89 Y109.598 E.16527
G1 X139.594 Y109.971 E.02446
G1 X143.989 Y114.366 E.191
G1 X146.798 Y119.866 E.18974
G1 X147.642 Y125.194 E.16575
G1 X147.776 Y125.94 E.02332
; CHANGE_LAYER
; Z_HEIGHT: 13.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.642 Y126.784 E-.3245
G1 X147.462 Y127.916 E-.4355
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z13.8
G1 E.8 F2400
G1 F2400
G1 X147.64 Y126.796 E.02489
G1 X146.798 Y132.094 E.16485
G1 X144.368 Y136.879 E.1649
G1 X143.989 Y137.594 E.02485
G1 X139.594 Y141.989 E.191
G1 X134.095 Y144.798 E.18973
G1 X131.588 Y145.187 E.07794
G1 X128.796 Y145.64 E.08693
G1 X127.998 Y145.787 E.02492
G1 X124.372 Y145.187 E.11293
G1 X121.865 Y144.798 E.07795
G1 X117.081 Y142.367 E.1649
G1 X116.366 Y141.989 E.02484
G1 X111.972 Y137.595 E.19096
G1 X110.307 Y134.363 E.1117
G1 X109.162 Y132.095 E.07806
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.593 Y115.081 E.16489
G1 X111.971 Y114.366 E.02484
G1 X116.365 Y109.972 E.19096
G1 X119.597 Y108.307 E.1117
G1 X121.865 Y107.162 E.07806
G1 X128 Y106.213 E.19075
G1 X128.799 Y106.339 E.02487
G1 X134.095 Y107.162 E.16468
G1 X138.879 Y109.593 E.1649
G1 X139.594 Y109.971 E.02484
G1 X143.989 Y114.366 E.191
G1 X146.798 Y119.866 E.18974
G1 X147.64 Y125.181 E.16537
G1 X147.776 Y125.94 E.02371
; CHANGE_LAYER
; Z_HEIGHT: 14
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.64 Y126.796 E-.32919
G1 X147.462 Y127.916 E-.43081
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z14
G1 E.8 F2400
G1 F2400
G1 X147.638 Y126.808 E.02526
G1 X146.798 Y132.094 E.16447
G1 X144.373 Y136.868 E.16452
G1 X143.989 Y137.594 E.02523
G1 X139.594 Y141.989 E.191
G1 X138.868 Y142.373 E.02523
G1 X134.095 Y144.798 E.16451
G1 X131.551 Y145.192 E.07909
G1 X128.808 Y145.638 E.0854
G1 X128 Y145.787 E.02526
G1 X127.169 Y145.637 E.02594
G1 X121.866 Y144.798 E.16498
G1 X117.092 Y142.373 E.16452
G1 X116.366 Y141.989 E.02523
G1 X111.972 Y137.595 E.19096
G1 X110.324 Y134.396 E.11055
G1 X109.162 Y132.095 E.07921
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.587 Y115.092 E.16451
G1 X111.971 Y114.366 E.02523
G1 X116.366 Y109.971 E.191
G1 X117.092 Y109.587 E.02523
G1 X121.865 Y107.162 E.16451
G1 X128 Y106.213 E.19074
G1 X128.811 Y106.341 E.02525
G1 X134.095 Y107.162 E.1643
G1 X138.868 Y109.587 E.16451
G1 X139.594 Y109.971 E.02523
G1 X143.989 Y114.366 E.191
G1 X144.373 Y115.092 E.02523
G1 X146.798 Y119.866 E.16452
G1 X147.637 Y125.169 E.16498
G1 X147.776 Y125.94 E.0241
; CHANGE_LAYER
; Z_HEIGHT: 14.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.638 Y126.808 E-.33388
G1 X147.462 Y127.916 E-.42612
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z14.2
G1 E.8 F2400
G1 F2400
G1 X147.635 Y126.82 E.02564
G1 X146.798 Y132.094 E.16409
G1 X144.379 Y136.857 E.16415
G1 X143.989 Y137.594 E.0256
G1 X139.594 Y141.989 E.191
G1 X138.858 Y142.379 E.0256
G1 X134.095 Y144.798 E.16414
G1 X131.514 Y145.198 E.08024
G1 X128.82 Y145.635 E.08387
G1 X128 Y145.787 E.02564
G1 X127.156 Y145.635 E.02633
G1 X121.866 Y144.798 E.16459
G1 X117.102 Y142.379 E.16415
G1 X116.366 Y141.989 E.0256
G1 X111.972 Y137.595 E.19096
G1 X110.341 Y134.43 E.10938
G1 X109.162 Y132.095 E.08038
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.581 Y115.102 E.16414
G1 X111.971 Y114.366 E.0256
G1 X116.365 Y109.972 E.19096
G1 X119.53 Y108.341 E.10938
G1 X121.865 Y107.162 E.08038
G1 X128 Y106.213 E.19075
G1 X128.823 Y106.343 E.02562
G1 X134.095 Y107.162 E.16392
G1 X138.858 Y109.581 E.16414
G1 X139.594 Y109.971 E.0256
G1 X143.989 Y114.366 E.191
G1 X144.379 Y115.102 E.0256
G1 X146.798 Y119.866 E.16415
G1 X147.635 Y125.156 E.16459
G1 X147.776 Y125.94 E.02449
; CHANGE_LAYER
; Z_HEIGHT: 14.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.635 Y126.82 E-.33858
G1 X147.461 Y127.916 E-.42142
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z14.4
G1 E.8 F2400
G1 F2400
G1 X147.633 Y126.832 E.02602
G1 X146.798 Y132.095 E.16372
G1 X145.602 Y134.464 E.08154
G1 X143.988 Y137.595 E.10823
G1 X139.594 Y141.989 E.19096
G1 X138.847 Y142.385 E.02598
G1 X134.095 Y144.798 E.16375
G1 X131.477 Y145.204 E.0814
G1 X128.832 Y145.633 E.08234
G1 X127.998 Y145.787 E.02606
G1 X124.483 Y145.204 E.10948
G1 X121.865 Y144.798 E.08141
G1 X117.113 Y142.385 E.16375
G1 X116.366 Y141.989 E.02598
G1 X111.972 Y137.595 E.19096
G1 X110.358 Y134.464 E.10823
G1 X109.162 Y132.095 E.08153
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.575 Y115.113 E.16375
G1 X111.971 Y114.366 E.02598
G1 X116.365 Y109.972 E.19096
G1 X119.496 Y108.358 E.10823
G1 X121.865 Y107.162 E.08153
G1 X128 Y106.213 E.19075
G1 X128.835 Y106.345 E.026
G1 X134.095 Y107.162 E.16354
G1 X138.847 Y109.575 E.16375
G1 X139.594 Y109.971 E.02598
G1 X143.989 Y114.366 E.191
G1 X144.385 Y115.113 E.02598
G1 X146.798 Y119.866 E.16376
G1 X147.633 Y125.144 E.1642
G1 X147.776 Y125.94 E.02488
; CHANGE_LAYER
; Z_HEIGHT: 14.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.633 Y126.832 E-.34327
G1 X147.461 Y127.916 E-.41673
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z14.6
G1 E.8 F2400
G1 F2400
G1 X147.631 Y126.845 E.0264
G1 X146.798 Y132.094 E.16333
G1 X144.391 Y136.836 E.16338
G1 X143.989 Y137.594 E.02636
G1 X139.594 Y141.989 E.191
G1 X138.836 Y142.391 E.02636
G1 X134.095 Y144.798 E.16338
G1 X131.44 Y145.21 E.08255
G1 X128.844 Y145.631 E.0808
G1 X128 Y145.787 E.02639
G1 X127.131 Y145.631 E.02711
G1 X121.866 Y144.798 E.16381
G1 X117.124 Y142.391 E.16339
G1 X116.366 Y141.989 E.02636
G1 X111.972 Y137.595 E.19096
G1 X110.375 Y134.496 E.10711
G1 X109.162 Y132.095 E.08266
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.569 Y115.124 E.16338
G1 X111.971 Y114.366 E.02636
G1 X116.366 Y109.971 E.191
G1 X117.124 Y109.569 E.02636
G1 X121.865 Y107.162 E.16338
G1 X128 Y106.213 E.19074
G1 X128.848 Y106.346 E.02638
G1 X134.095 Y107.162 E.16317
G1 X138.836 Y109.569 E.16338
G1 X139.594 Y109.971 E.02636
G1 X143.989 Y114.366 E.191
G1 X144.391 Y115.124 E.02636
G1 X146.798 Y119.866 E.16339
G1 X147.631 Y125.131 E.16381
G1 X147.776 Y125.94 E.02526
; CHANGE_LAYER
; Z_HEIGHT: 14.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.631 Y126.845 E-.34796
G1 X147.461 Y127.915 E-.41204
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z14.8
G1 E.8 F2400
G1 F2400
G1 X147.629 Y126.857 E.02678
G1 X146.798 Y132.095 E.16296
G1 X145.568 Y134.53 E.08384
G1 X143.988 Y137.595 E.10594
G1 X139.594 Y141.989 E.19096
G1 X138.825 Y142.396 E.02673
G1 X134.095 Y144.798 E.16301
G1 X131.403 Y145.215 E.0837
G1 X128.856 Y145.629 E.07927
G1 X128 Y145.787 E.02677
G1 X127.119 Y145.628 E.02749
G1 X121.866 Y144.798 E.16342
G1 X117.135 Y142.396 E.16302
G1 X116.366 Y141.989 E.02673
G1 X111.972 Y137.595 E.19096
G1 X110.392 Y134.53 E.10594
G1 X109.162 Y132.095 E.08383
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.564 Y115.135 E.16301
G1 X111.971 Y114.366 E.02673
G1 X116.365 Y109.972 E.19096
G1 X119.43 Y108.392 E.10594
G1 X121.865 Y107.162 E.08383
G1 X128 Y106.213 E.19075
G1 X128.86 Y106.348 E.02676
G1 X134.095 Y107.162 E.16279
G1 X138.825 Y109.564 E.16301
G1 X139.594 Y109.971 E.02673
G1 X143.989 Y114.366 E.191
G1 X144.396 Y115.135 E.02673
G1 X146.798 Y119.866 E.16302
G1 X147.628 Y125.119 E.16342
G1 X147.776 Y125.94 E.02565
; CHANGE_LAYER
; Z_HEIGHT: 15
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.629 Y126.857 E-.35265
G1 X147.461 Y127.915 E-.40735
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
; OBJECT_ID: 420
M73 P35 R29
G1 X147.787 Y126
G1 Z15
G1 E.8 F2400
G1 F2400
G1 X147.626 Y126.869 E.02716
G1 X146.798 Y132.095 E.16258
G1 X145.551 Y134.564 E.08499
G1 X143.988 Y137.595 E.10478
G1 X139.594 Y141.989 E.19096
G1 X138.814 Y142.402 E.02711
G1 X134.095 Y144.798 E.16262
G1 X131.366 Y145.221 E.08485
G1 X128.869 Y145.626 E.07774
G1 X128 Y145.787 E.02715
G1 X124.594 Y145.221 E.10608
G1 X121.865 Y144.798 E.08485
G1 X117.146 Y142.402 E.16262
G1 X116.366 Y141.989 E.02711
G1 X111.972 Y137.595 E.19096
G1 X110.409 Y134.564 E.10478
G1 X109.162 Y132.095 E.08498
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.558 Y115.146 E.16262
G1 X111.971 Y114.366 E.02711
G1 X116.365 Y109.972 E.19096
G1 X119.396 Y108.409 E.10478
G1 X121.865 Y107.162 E.08498
G1 X128 Y106.213 E.19075
G1 X128.872 Y106.35 E.02713
G1 X134.095 Y107.162 E.16241
G1 X138.814 Y109.558 E.16262
G1 X139.594 Y109.971 E.02711
G1 X143.989 Y114.366 E.191
G1 X144.402 Y115.146 E.02711
G1 X146.798 Y119.866 E.16263
G1 X147.626 Y125.106 E.16303
G1 X147.776 Y125.94 E.02604
; CHANGE_LAYER
; Z_HEIGHT: 15.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.626 Y126.869 E-.35734
G1 X147.46 Y127.915 E-.40266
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z15.2
G1 E.8 F2400
G1 F2400
G1 X147.624 Y126.881 E.02754
G1 X146.798 Y132.094 E.1622
G1 X144.408 Y136.803 E.16224
G1 X143.989 Y137.594 E.02751
G1 X139.594 Y141.989 E.191
G1 X138.803 Y142.408 E.0275
G1 X134.094 Y144.798 E.16224
G1 X128.881 Y145.624 E.16219
G1 X128 Y145.787 E.02754
G1 X127.094 Y145.624 E.02827
G1 X121.865 Y144.798 E.16265
G1 X117.157 Y142.408 E.16224
G1 X116.366 Y141.989 E.0275
G1 X111.972 Y137.595 E.19096
G1 X110.426 Y134.597 E.10363
G1 X109.162 Y132.095 E.08613
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.552 Y115.157 E.16223
G1 X111.971 Y114.366 E.0275
G1 X116.365 Y109.972 E.19096
G1 X119.363 Y108.426 E.10363
G1 X121.865 Y107.162 E.08613
G1 X128 Y106.213 E.19075
G1 X128.884 Y106.352 E.02751
G1 X134.095 Y107.162 E.16203
G1 X138.803 Y109.552 E.16224
G1 X139.594 Y109.971 E.0275
G1 X143.989 Y114.366 E.191
G1 X144.408 Y115.157 E.0275
G1 X146.798 Y119.865 E.16224
G1 X147.624 Y125.094 E.16264
G1 X147.776 Y125.94 E.02643
; CHANGE_LAYER
; Z_HEIGHT: 15.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.624 Y126.881 E-.36203
G1 X147.46 Y127.915 E-.39797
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z15.4
G1 E.8 F2400
G1 F2400
G1 X147.622 Y126.893 E.02792
G1 X146.798 Y132.094 E.16181
G1 X144.414 Y136.792 E.16188
G1 X143.989 Y137.594 E.02787
G1 X139.594 Y141.989 E.191
G1 X138.792 Y142.413 E.02786
G1 X134.094 Y144.798 E.16188
G1 X128.893 Y145.622 E.16181
G1 X128 Y145.787 E.02792
G1 X127.081 Y145.622 E.02866
G1 X121.866 Y144.798 E.16226
G1 X117.168 Y142.413 E.16188
G1 X116.366 Y141.989 E.02786
G1 X111.972 Y137.595 E.19096
G1 X110.442 Y134.631 E.10248
G1 X109.162 Y132.095 E.08729
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.547 Y115.168 E.16187
G1 X111.971 Y114.366 E.02786
G1 X116.366 Y109.971 E.191
G1 X117.168 Y109.547 E.02786
G1 X121.865 Y107.162 E.16187
G1 X128 Y106.213 E.19074
G1 X128.896 Y106.354 E.02789
G1 X134.095 Y107.162 E.16166
G1 X138.792 Y109.547 E.16187
G1 X139.594 Y109.971 E.02786
G1 X143.989 Y114.366 E.191
G1 X144.413 Y115.168 E.02786
G1 X146.798 Y119.866 E.16188
G1 X147.622 Y125.081 E.16225
G1 X147.776 Y125.94 E.02682
; CHANGE_LAYER
; Z_HEIGHT: 15.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.622 Y126.893 E-.36673
G1 X147.46 Y127.915 E-.39327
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z15.6
G1 E.8 F2400
G1 F2400
G1 X147.62 Y126.905 E.0283
G1 X146.798 Y132.094 E.16144
G1 X144.419 Y136.781 E.16149
G1 X143.989 Y137.594 E.02825
G1 X139.594 Y141.989 E.191
G1 X138.781 Y142.419 E.02825
G1 X134.095 Y144.798 E.16149
G1 X131.255 Y145.238 E.08831
G1 X128.905 Y145.62 E.07315
G1 X128 Y145.787 E.02829
G1 X127.069 Y145.62 E.02905
G1 X121.865 Y144.798 E.16187
G1 X117.179 Y142.419 E.1615
G1 X116.366 Y141.989 E.02825
G1 X111.972 Y137.595 E.19096
G1 X110.459 Y134.664 E.10132
G1 X109.162 Y132.095 E.08844
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.541 Y115.179 E.16149
G1 X111.971 Y114.366 E.02825
G1 X116.366 Y109.971 E.191
G1 X117.179 Y109.541 E.02825
G1 X121.865 Y107.162 E.16149
G1 X128 Y106.213 E.19074
G1 X128.908 Y106.356 E.02827
G1 X134.095 Y107.162 E.16128
G1 X138.781 Y109.541 E.16149
G1 X139.594 Y109.971 E.02825
G1 X143.989 Y114.366 E.191
G1 X144.419 Y115.179 E.02825
G1 X146.798 Y119.866 E.1615
G1 X147.62 Y125.069 E.16187
G1 X147.776 Y125.94 E.02721
; CHANGE_LAYER
; Z_HEIGHT: 15.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.62 Y126.905 E-.37142
G1 X147.46 Y127.915 E-.38858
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z15.8
G1 E.8 F2400
G1 F2400
G1 X147.617 Y126.917 E.02868
G1 X146.798 Y132.095 E.16106
G1 X145.484 Y134.698 E.0896
G1 X143.988 Y137.595 E.10017
G1 X139.594 Y141.989 E.19096
G1 X138.771 Y142.425 E.02862
G1 X134.094 Y144.798 E.16113
G1 X128.918 Y145.617 E.16105
G1 X128 Y145.787 E.02868
G1 X127.056 Y145.617 E.02944
G1 X121.865 Y144.798 E.16148
G1 X117.189 Y142.425 E.16113
G1 X116.366 Y141.989 E.02862
G1 X111.972 Y137.595 E.19096
G1 X110.476 Y134.698 E.10017
G1 X109.162 Y132.095 E.08959
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.535 Y115.189 E.16112
G1 X111.971 Y114.366 E.02862
G1 X116.365 Y109.972 E.19096
G1 X119.262 Y108.476 E.10017
G1 X121.865 Y107.162 E.08959
G1 X128 Y106.213 E.19075
G1 X128.92 Y106.358 E.02865
G1 X134.095 Y107.162 E.1609
G1 X138.771 Y109.535 E.16112
G1 X139.594 Y109.971 E.02862
G1 X143.989 Y114.366 E.191
G1 X144.425 Y115.189 E.02862
G1 X146.798 Y119.865 E.16113
M73 P35 R28
G1 X147.617 Y125.056 E.16148
G1 X147.776 Y125.94 E.0276
; CHANGE_LAYER
; Z_HEIGHT: 16
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F2400
G1 X147.617 Y126.917 E-.37611
G1 X147.459 Y127.915 E-.38389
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z16
G1 E.8 F2400
G1 F2400
G1 X147.615 Y126.93 E.02906
G1 X146.798 Y132.094 E.16068
G1 X144.431 Y136.759 E.16074
G1 X143.989 Y137.594 E.02901
G1 X139.594 Y141.989 E.191
G1 X138.76 Y142.431 E.029
G1 X134.094 Y144.798 E.16074
G1 X128.93 Y145.615 E.16068
G1 X128 Y145.787 E.02906
G1 X127.044 Y145.615 E.02983
G1 X121.865 Y144.798 E.16109
G1 X117.2 Y142.431 E.16074
G1 X116.366 Y141.989 E.029
G1 X111.972 Y137.595 E.19096
G1 X110.493 Y134.732 E.099
G1 X109.162 Y132.095 E.09076
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.529 Y115.2 E.16073
G1 X111.971 Y114.366 E.029
G1 X116.366 Y109.971 E.191
G1 X117.2 Y109.529 E.029
G1 X121.865 Y107.162 E.16073
G1 X128 Y106.213 E.19074
G1 X128.933 Y106.36 E.02902
G1 X134.095 Y107.162 E.16052
G1 X138.76 Y109.529 E.16073
G1 X139.594 Y109.971 E.029
G1 X143.989 Y114.366 E.191
G1 X144.431 Y115.2 E.029
G1 X146.798 Y119.865 E.16074
G1 X147.615 Y125.044 E.16109
G1 X147.776 Y125.94 E.02799
; CHANGE_LAYER
; Z_HEIGHT: 16.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.615 Y126.93 E-.38081
G1 X147.459 Y127.915 E-.37919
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z16.2
G1 E.8 F2400
G1 F2400
G1 X147.613 Y126.942 E.02944
G1 X146.798 Y132.095 E.1603
G1 X144.437 Y136.749 E.16036
G1 X143.989 Y137.594 E.02939
G1 X139.594 Y141.989 E.191
G1 X138.749 Y142.437 E.02938
G1 X134.095 Y144.798 E.16035
G1 X131.144 Y145.256 E.09177
G1 X128.941 Y145.613 E.06855
G1 X128 Y145.787 E.02943
G1 X127.032 Y145.613 E.03022
G1 X121.865 Y144.798 E.1607
G1 X117.211 Y142.437 E.16036
G1 X116.366 Y141.989 E.02938
G1 X111.972 Y137.595 E.19096
G1 X110.51 Y134.765 E.09786
G1 X109.162 Y132.095 E.0919
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.523 Y115.211 E.16035
G1 X111.971 Y114.366 E.02938
G1 X116.366 Y109.971 E.191
G1 X117.211 Y109.523 E.02938
G1 X121.865 Y107.162 E.16035
G1 X128 Y106.213 E.19074
G1 X128.945 Y106.362 E.0294
G1 X134.095 Y107.162 E.16014
M73 P36 R28
G1 X138.749 Y109.523 E.16036
G1 X139.594 Y109.971 E.02938
G1 X143.989 Y114.366 E.191
G1 X144.437 Y115.211 E.02938
G1 X146.798 Y119.865 E.16036
G1 X147.613 Y125.031 E.1607
G1 X147.776 Y125.94 E.02838
; CHANGE_LAYER
; Z_HEIGHT: 16.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.613 Y126.942 E-.3855
G1 X147.459 Y127.915 E-.3745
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z16.4
G1 E.8 F2400
G1 F2400
G1 X147.611 Y126.954 E.02982
G1 X146.798 Y132.095 E.15992
G1 X144.442 Y136.738 E.15999
G1 X143.989 Y137.594 E.02976
G1 X139.594 Y141.989 E.191
G1 X138.738 Y142.442 E.02975
G1 X134.095 Y144.798 E.15999
G1 X131.106 Y145.261 E.09292
G1 X128.954 Y145.611 E.06702
G1 X128 Y145.787 E.02981
G1 X127.019 Y145.611 E.03061
G1 X121.865 Y144.798 E.16031
G1 X117.222 Y142.442 E.15999
G1 X116.366 Y141.989 E.02975
G1 X111.972 Y137.595 E.19096
G1 X110.527 Y134.798 E.09671
G1 X109.162 Y132.095 E.09305
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.518 Y115.222 E.15998
G1 X111.971 Y114.366 E.02975
G1 X116.365 Y109.972 E.19096
G1 X119.162 Y108.527 E.09671
G1 X121.865 Y107.162 E.09305
G1 X128 Y106.213 E.19075
G1 X128.957 Y106.364 E.02978
G1 X134.095 Y107.162 E.15977
G1 X138.738 Y109.518 E.15999
G1 X139.594 Y109.971 E.02975
G1 X143.989 Y114.366 E.191
G1 X144.442 Y115.222 E.02975
G1 X146.798 Y119.865 E.15999
G1 X147.611 Y125.019 E.16031
G1 X147.776 Y125.94 E.02877
; CHANGE_LAYER
; Z_HEIGHT: 16.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.611 Y126.954 E-.39019
G1 X147.459 Y127.915 E-.36981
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z16.6
G1 E.8 F2400
G1 F2400
G1 X147.609 Y126.966 E.0302
G1 X146.798 Y132.095 E.15955
G1 X145.416 Y134.832 E.09421
G1 X143.988 Y137.595 E.09555
G1 X139.594 Y141.989 E.19097
G1 X138.727 Y142.448 E.03014
G1 X134.095 Y144.798 E.1596
G1 X131.069 Y145.267 E.09407
G1 X128.966 Y145.609 E.06549
G1 X128 Y145.787 E.03019
G1 X127.007 Y145.608 E.03099
G1 X124.89 Y145.267 E.06587
G1 X121.865 Y144.798 E.09407
G1 X117.233 Y142.448 E.1596
G1 X116.366 Y141.989 E.03014
G1 X111.972 Y137.595 E.19097
G1 X110.544 Y134.832 E.09555
G1 X109.162 Y132.095 E.09421
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.512 Y115.233 E.1596
G1 X111.971 Y114.366 E.03014
G1 X116.365 Y109.972 E.19097
G1 X119.128 Y108.544 E.09555
G1 X121.865 Y107.162 E.0942
G1 X128 Y106.213 E.19075
G1 X128.969 Y106.366 E.03016
G1 X134.095 Y107.162 E.15939
G1 X138.727 Y109.512 E.1596
G1 X139.594 Y109.971 E.03014
G1 X143.989 Y114.366 E.191
G1 X144.448 Y115.233 E.03014
G1 X146.798 Y119.865 E.15961
G1 X147.608 Y125.007 E.15992
G1 X147.776 Y125.94 E.02916
; CHANGE_LAYER
; Z_HEIGHT: 16.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.609 Y126.966 E-.39488
G1 X147.458 Y127.915 E-.36512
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z16.8
G1 E.8 F2400
G1 F2400
G1 X147.606 Y126.978 E.03058
G1 X146.798 Y132.095 E.15916
G1 X144.454 Y136.716 E.15923
G1 X143.989 Y137.594 E.03051
G1 X139.594 Y141.989 E.191
G1 X138.716 Y142.454 E.03051
G1 X134.095 Y144.798 E.15923
G1 X131.032 Y145.273 E.09523
G1 X128.978 Y145.606 E.06396
G1 X128 Y145.787 E.03057
G1 X126.994 Y145.606 E.03139
G1 X121.865 Y144.798 E.15953
G1 X117.244 Y142.454 E.15924
G1 X116.366 Y141.989 E.03051
G1 X111.972 Y137.595 E.19097
G1 X110.561 Y134.865 E.0944
G1 X109.162 Y132.095 E.09536
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.506 Y115.244 E.15923
G1 X111.971 Y114.366 E.03051
G1 X116.365 Y109.972 E.19097
G1 X119.095 Y108.561 E.0944
G1 X121.865 Y107.162 E.09536
G1 X128 Y106.213 E.19075
G1 X128.981 Y106.368 E.03053
G1 X134.095 Y107.162 E.15901
G1 X138.716 Y109.506 E.15923
G1 X139.594 Y109.971 E.03051
G1 X143.989 Y114.366 E.191
G1 X144.454 Y115.244 E.03051
G1 X146.798 Y119.865 E.15924
G1 X147.606 Y124.994 E.15953
G1 X147.776 Y125.94 E.02954
; CHANGE_LAYER
; Z_HEIGHT: 17
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.606 Y126.978 E-.39957
G1 X147.458 Y127.915 E-.36043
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z17
G1 E.8 F2400
G1 F2400
G1 X147.604 Y126.99 E.03096
G1 X146.798 Y132.095 E.15878
G1 X144.46 Y136.705 E.15886
G1 X143.989 Y137.594 E.03089
G1 X139.594 Y141.989 E.191
G1 X138.706 Y142.459 E.03088
G1 X134.095 Y144.798 E.15885
G1 X130.995 Y145.279 E.09638
G1 X128.99 Y145.604 E.06242
G1 X128 Y145.787 E.03095
G1 X126.982 Y145.604 E.03178
G1 X121.865 Y144.798 E.15915
G1 X117.254 Y142.459 E.15886
G1 X116.366 Y141.989 E.03088
G1 X111.972 Y137.595 E.19097
G1 X110.578 Y134.899 E.09325
G1 X109.162 Y132.095 E.09651
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.501 Y115.254 E.15885
G1 X111.971 Y114.366 E.03088
G1 X116.366 Y109.971 E.191
G1 X117.254 Y109.501 E.03088
G1 X121.865 Y107.162 E.15885
G1 X128 Y106.213 E.19074
G1 X128.993 Y106.369 E.03091
G1 X134.095 Y107.162 E.15863
G1 X138.706 Y109.501 E.15885
G1 X139.594 Y109.971 E.03088
G1 X143.989 Y114.366 E.191
G1 X144.459 Y115.254 E.03088
G1 X146.798 Y119.865 E.15886
G1 X147.604 Y124.982 E.15915
G1 X147.776 Y125.94 E.02993
; CHANGE_LAYER
; Z_HEIGHT: 17.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.604 Y126.99 E-.40427
G1 X147.458 Y127.915 E-.35573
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z17.2
G1 E.8 F2400
G1 F2400
G1 X147.602 Y127.002 E.03134
G1 X146.798 Y132.095 E.15841
G1 X145.365 Y134.933 E.0977
G1 X143.988 Y137.595 E.09206
G1 X139.594 Y141.989 E.19097
G1 X138.695 Y142.465 E.03125
G1 X134.094 Y144.798 E.15849
G1 X130.958 Y145.284 E.09752
G1 X129.002 Y145.602 E.06089
G1 X128 Y145.787 E.03132
G1 X126.97 Y145.602 E.03215
G1 X125.002 Y145.284 E.06125
G1 X121.866 Y144.798 E.09751
G1 X117.265 Y142.465 E.15849
G1 X116.366 Y141.989 E.03125
G1 X111.972 Y137.595 E.19097
G1 X110.595 Y134.933 E.09206
G1 X109.162 Y132.095 E.09769
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19074
G1 X111.495 Y115.265 E.15849
G1 X111.971 Y114.366 E.03125
G1 X116.365 Y109.972 E.19097
G1 X119.027 Y108.595 E.09206
G1 X121.865 Y107.162 E.0977
G1 X128 Y106.213 E.19075
G1 X129.005 Y106.371 E.03129
G1 X134.094 Y107.162 E.15824
G1 X138.695 Y109.495 E.15849
G1 X139.594 Y109.971 E.03125
G1 X143.989 Y114.366 E.191
G1 X144.465 Y115.265 E.03125
G1 X146.798 Y119.866 E.1585
G1 X147.602 Y124.969 E.15874
G1 X147.776 Y125.94 E.03032
; CHANGE_LAYER
; Z_HEIGHT: 17.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.602 Y127.002 E-.40896
G1 X147.458 Y127.915 E-.35104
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z17.4
G1 E.8 F2400
G1 F2400
G1 X147.6 Y127.015 E.03172
G1 X146.798 Y132.095 E.15803
G1 X145.348 Y134.966 E.09884
G1 X143.988 Y137.595 E.09093
G1 X139.594 Y141.989 E.19097
G1 X138.684 Y142.471 E.03163
G1 X136.751 Y143.437 E.0664
G1 X134.094 Y144.798 E.09172
G1 X130.921 Y145.29 E.09867
G1 X129.014 Y145.6 E.05936
G1 X128 Y145.787 E.0317
G1 X126.957 Y145.599 E.03255
G1 X121.866 Y144.798 E.15836
G1 X119.209 Y143.437 E.09173
G1 X117.276 Y142.471 E.0664
G1 X116.366 Y141.989 E.03163
G1 X111.972 Y137.595 E.19097
G1 X110.612 Y134.966 E.09093
G1 X109.162 Y132.095 E.09883
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19074
G1 X110.523 Y117.209 E.09172
G1 X111.489 Y115.276 E.0664
G1 X111.971 Y114.366 E.03163
G1 X116.365 Y109.972 E.19097
G1 X118.994 Y108.612 E.09093
G1 X121.865 Y107.162 E.09883
G1 X128 Y106.213 E.19075
G1 X129.018 Y106.373 E.03167
G1 X134.094 Y107.162 E.15787
G1 X136.751 Y108.523 E.09172
G1 X138.684 Y109.489 E.0664
G1 X139.594 Y109.971 E.03163
G1 X143.989 Y114.366 E.191
G1 X144.471 Y115.276 E.03163
G1 X145.437 Y117.209 E.0664
G1 X146.798 Y119.866 E.09173
G1 X147.599 Y124.957 E.15835
G1 X147.776 Y125.94 E.03071
; CHANGE_LAYER
; Z_HEIGHT: 17.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.6 Y127.015 E-.41365
G1 X147.457 Y127.915 E-.34635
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z17.6
G1 E.8 F2400
G1 F2400
G1 X147.597 Y127.027 E.0321
G1 X146.798 Y132.095 E.15765
G1 X144.477 Y136.673 E.15771
G1 X143.989 Y137.594 E.03203
G1 X139.594 Y141.989 E.191
G1 X138.673 Y142.477 E.03201
G1 X136.718 Y143.454 E.06717
G1 X134.094 Y144.798 E.09057
G1 X130.884 Y145.296 E.09982
G1 X129.026 Y145.597 E.05783
M73 P37 R28
G1 X128 Y145.787 E.03208
G1 X126.944 Y145.597 E.03294
G1 X121.866 Y144.798 E.15797
G1 X119.242 Y143.454 E.09058
G1 X117.287 Y142.477 E.06717
G1 X116.366 Y141.989 E.03201
G1 X111.972 Y137.595 E.19097
G1 X110.629 Y135 E.08977
G1 X109.162 Y132.095 E.09999
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19074
G1 X110.506 Y117.242 E.09057
G1 X111.483 Y115.287 E.06717
G1 X111.971 Y114.366 E.03201
G1 X116.365 Y109.972 E.19097
G1 X118.96 Y108.629 E.08977
G1 X121.865 Y107.162 E.09998
G1 X128 Y106.213 E.19075
G1 X129.03 Y106.375 E.03204
G1 X134.094 Y107.162 E.15749
G1 X136.718 Y108.506 E.09057
G1 X138.673 Y109.483 E.06717
G1 X139.594 Y109.971 E.03201
G1 X143.989 Y114.366 E.191
G1 X144.477 Y115.287 E.03201
G1 X145.454 Y117.242 E.06717
G1 X146.798 Y119.866 E.09058
G1 X147.597 Y124.944 E.15797
G1 X147.776 Y125.94 E.0311
; CHANGE_LAYER
; Z_HEIGHT: 17.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.597 Y127.027 E-.41835
G1 X147.457 Y127.915 E-.34165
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z17.8
G1 E.8 F2400
G1 F2400
G1 X147.595 Y127.039 E.03248
G1 X146.798 Y132.095 E.15727
G1 X144.483 Y136.662 E.15734
G1 X143.989 Y137.594 E.0324
G1 X139.594 Y141.989 E.191
G1 X138.663 Y142.482 E.03238
G1 X136.685 Y143.471 E.06795
G1 X134.094 Y144.798 E.08943
G1 X129.039 Y145.595 E.15725
G1 X128 Y145.787 E.03248
G1 X126.932 Y145.595 E.03333
G1 X121.866 Y144.798 E.15758
G1 X119.275 Y143.471 E.08943
G1 X117.297 Y142.482 E.06795
G1 X116.366 Y141.989 E.03238
G1 X111.972 Y137.595 E.19097
G1 X110.646 Y135.033 E.08862
G1 X109.162 Y132.095 E.10114
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19074
G1 X110.489 Y117.275 E.08943
G1 X111.478 Y115.297 E.06795
G1 X111.971 Y114.366 E.03238
G1 X116.366 Y109.971 E.191
G1 X117.298 Y109.478 E.03239
G1 X121.865 Y107.162 E.15734
G1 X128 Y106.213 E.19074
G1 X129.042 Y106.377 E.03242
G1 X134.094 Y107.162 E.15711
G1 X136.685 Y108.489 E.08943
G1 X138.663 Y109.478 E.06795
G1 X139.594 Y109.971 E.03238
G1 X143.989 Y114.366 E.191
G1 X144.482 Y115.297 E.03238
G1 X145.471 Y117.275 E.06795
G1 X146.798 Y119.866 E.08943
G1 X147.595 Y124.932 E.15758
G1 X147.776 Y125.94 E.03149
; CHANGE_LAYER
; Z_HEIGHT: 18
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.595 Y127.039 E-.42304
G1 X147.457 Y127.915 E-.33696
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z18
G1 E.8 F2400
G1 F2400
G1 X147.593 Y127.051 E.03286
G1 X146.798 Y132.095 E.15689
G1 X144.488 Y136.651 E.15697
G1 X143.989 Y137.594 E.03278
G1 X139.594 Y141.989 E.191
G1 X138.651 Y142.488 E.03277
G1 X136.652 Y143.488 E.0687
G1 X134.094 Y144.798 E.08829
G1 X129.051 Y145.593 E.15687
G1 X128 Y145.787 E.03286
G1 X126.919 Y145.593 E.03372
G1 X121.866 Y144.798 E.15719
G1 X119.308 Y143.488 E.08829
G1 X117.309 Y142.488 E.0687
G1 X116.366 Y141.989 E.03277
G1 X111.972 Y137.595 E.19097
G1 X110.663 Y135.067 E.08745
G1 X109.162 Y132.095 E.10231
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19074
G1 X110.472 Y117.308 E.08828
G1 X111.472 Y115.309 E.0687
G1 X111.971 Y114.366 E.03277
G1 X116.366 Y109.971 E.191
G1 X117.309 Y109.472 E.03277
G1 X121.865 Y107.162 E.15696
G1 X128 Y106.213 E.19074
G1 X129.054 Y106.379 E.0328
G1 X134.094 Y107.162 E.15673
G1 X136.652 Y108.472 E.08828
G1 X138.651 Y109.472 E.0687
G1 X139.594 Y109.971 E.03277
G1 X143.989 Y114.366 E.191
G1 X144.488 Y115.309 E.03277
G1 X145.488 Y117.308 E.0687
G1 X146.798 Y119.866 E.08829
G1 X147.593 Y124.919 E.15719
G1 X147.776 Y125.94 E.03188
; CHANGE_LAYER
; Z_HEIGHT: 18.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.593 Y127.051 E-.42773
G1 X147.457 Y127.915 E-.33227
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z18.2
G1 E.8 F2400
G1 F2400
G1 X147.591 Y127.063 E.03323
G1 X146.798 Y132.095 E.15651
G1 X144.494 Y136.64 E.15658
G1 X143.989 Y137.594 E.03316
G1 X139.594 Y141.989 E.191
G1 X138.641 Y142.494 E.03314
G1 X136.618 Y143.505 E.06947
G1 X134.094 Y144.798 E.08714
G1 X129.063 Y145.591 E.15649
G1 X128 Y145.787 E.03324
G1 X126.907 Y145.59 E.03411
G1 X121.866 Y144.798 E.1568
G1 X119.342 Y143.505 E.08714
G1 X117.319 Y142.494 E.06947
G1 X116.366 Y141.989 E.03314
G1 X111.971 Y137.595 E.19097
G1 X110.68 Y135.101 E.0863
G1 X109.162 Y132.095 E.10346
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19074
G1 X110.455 Y117.342 E.08713
G1 X111.466 Y115.319 E.06947
G1 X111.971 Y114.366 E.03314
G1 X116.366 Y109.971 E.191
G1 X117.32 Y109.466 E.03316
G1 X121.865 Y107.162 E.15658
G1 X128 Y106.213 E.19074
G1 X129.066 Y106.381 E.03318
G1 X134.094 Y107.162 E.15636
G1 X136.618 Y108.455 E.08714
G1 X138.641 Y109.466 E.06947
G1 X139.594 Y109.971 E.03314
G1 X143.989 Y114.366 E.191
G1 X144.494 Y115.319 E.03314
G1 X145.505 Y117.342 E.06947
G1 X146.798 Y119.866 E.08714
G1 X147.59 Y124.907 E.1568
G1 X147.776 Y125.94 E.03227
; CHANGE_LAYER
; Z_HEIGHT: 18.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.591 Y127.063 E-.43242
G1 X147.456 Y127.915 E-.32758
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z18.4
G1 E.8 F2400
G1 F2400
G1 X147.588 Y127.075 E.03361
G1 X146.798 Y132.095 E.15613
G1 X144.5 Y136.629 E.15621
G1 X143.989 Y137.594 E.03353
G1 X139.594 Y141.989 E.191
G1 X138.63 Y142.499 E.03351
G1 X136.585 Y143.522 E.07025
G1 X134.094 Y144.798 E.08599
G1 X130.736 Y145.319 E.10443
G1 X129.075 Y145.588 E.0517
G1 X128 Y145.787 E.0336
G1 X126.894 Y145.588 E.0345
G1 X121.866 Y144.798 E.15641
G1 X119.375 Y143.522 E.08599
G1 X117.33 Y142.499 E.07025
G1 X116.366 Y141.989 E.03351
G1 X111.971 Y137.595 E.19097
G1 X110.696 Y135.134 E.08516
G1 X109.162 Y132.095 E.1046
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19074
G1 X110.438 Y117.375 E.08599
G1 X111.461 Y115.33 E.07025
G1 X111.971 Y114.366 E.03351
G1 X116.366 Y109.971 E.191
G1 X117.33 Y109.46 E.03353
G1 X121.865 Y107.162 E.15621
G1 X128 Y106.213 E.19074
G1 X129.078 Y106.383 E.03355
G1 X134.094 Y107.162 E.15598
G1 X136.585 Y108.438 E.08599
G1 X138.63 Y109.461 E.07025
G1 X139.594 Y109.971 E.03351
G1 X143.989 Y114.366 E.191
G1 X144.499 Y115.33 E.03351
G1 X145.522 Y117.375 E.07025
G1 X146.798 Y119.866 E.08599
G1 X147.588 Y124.894 E.15641
G1 X147.776 Y125.94 E.03266
; CHANGE_LAYER
; Z_HEIGHT: 18.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.588 Y127.075 E-.43711
G1 X147.456 Y127.915 E-.32289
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z18.6
G1 E.8 F2400
G1 F2400
G1 X147.586 Y127.088 E.03399
G1 X146.798 Y132.095 E.15575
G1 X145.247 Y135.168 E.10577
G1 X143.989 Y137.595 E.08399
G1 X139.594 Y141.989 E.19097
G1 X138.619 Y142.505 E.03389
G1 X136.552 Y143.539 E.07102
G1 X134.094 Y144.798 E.08485
G1 X129.088 Y145.586 E.15573
G1 X128 Y145.787 E.034
G1 X126.882 Y145.586 E.03489
G1 X121.866 Y144.798 E.15602
G1 X119.408 Y143.539 E.08485
G1 X117.341 Y142.505 E.07102
G1 X116.366 Y141.989 E.03389
G1 X111.971 Y137.595 E.19097
G1 X110.713 Y135.168 E.08399
G1 X109.162 Y132.095 E.10576
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19074
G1 X110.421 Y117.408 E.08484
G1 X111.455 Y115.341 E.07102
G1 X111.971 Y114.366 E.03389
G1 X116.366 Y109.971 E.191
G1 X117.342 Y109.454 E.03391
G1 X121.865 Y107.162 E.15582
G1 X128 Y106.213 E.19074
G1 X129.09 Y106.385 E.03393
G1 X134.094 Y107.162 E.1556
G1 X136.552 Y108.421 E.08484
G1 X138.619 Y109.455 E.07102
G1 X139.594 Y109.971 E.03389
G1 X143.989 Y114.366 E.191
G1 X144.505 Y115.341 E.03389
G1 X145.539 Y117.408 E.07102
G1 X146.798 Y119.866 E.08485
G1 X147.586 Y124.882 E.15602
G1 X147.776 Y125.94 E.03305
; CHANGE_LAYER
; Z_HEIGHT: 18.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.586 Y127.088 E-.44181
G1 X147.456 Y127.915 E-.31819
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z18.8
G1 E.8 F2400
G1 F2400
G1 X147.584 Y127.1 E.03437
G1 X146.798 Y132.095 E.15537
G1 X144.511 Y136.608 E.15545
G1 X143.989 Y137.594 E.03429
G1 X139.594 Y141.989 E.191
G1 X138.608 Y142.511 E.03428
G1 X136.519 Y143.556 E.07178
G1 X134.094 Y144.798 E.0837
G1 X129.1 Y145.584 E.15535
G1 X128 Y145.787 E.03438
G1 X126.869 Y145.584 E.03528
G1 X121.866 Y144.798 E.15563
G1 X119.441 Y143.556 E.0837
G1 X117.352 Y142.511 E.07178
G1 X116.366 Y141.989 E.03428
G1 X111.971 Y137.595 E.19097
G1 X110.73 Y135.201 E.08285
G1 X109.162 Y132.095 E.1069
G1 X108.213 Y126 E.18954
M73 P37 R27
G1 X109.162 Y119.866 E.19074
G1 X110.404 Y117.441 E.0837
G1 X111.449 Y115.352 E.07178
G1 X111.971 Y114.366 E.03428
G1 X116.366 Y109.971 E.191
G1 X117.352 Y109.449 E.03428
G1 X121.865 Y107.162 E.15545
G1 X128 Y106.213 E.19074
G1 X129.103 Y106.387 E.03431
G1 X134.094 Y107.162 E.15522
G1 X136.519 Y108.404 E.0837
G1 X138.608 Y109.449 E.07178
G1 X139.594 Y109.971 E.03428
G1 X143.989 Y114.366 E.191
G1 X144.511 Y115.352 E.03428
G1 X145.556 Y117.441 E.07178
G1 X146.798 Y119.866 E.0837
M73 P38 R27
G1 X147.584 Y124.869 E.15563
G1 X147.776 Y125.94 E.03344
; CHANGE_LAYER
; Z_HEIGHT: 19
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.584 Y127.1 E-.44651
G1 X147.456 Y127.915 E-.31349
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z19
G1 E.8 F2400
G1 F2400
G1 X147.582 Y127.112 E.03475
G1 X146.798 Y132.095 E.15499
G1 X144.517 Y136.597 E.15508
G1 X143.989 Y137.594 E.03466
G1 X139.594 Y141.989 E.191
G1 X138.597 Y142.517 E.03465
G1 X136.485 Y143.573 E.07254
G1 X134.094 Y144.798 E.08255
G1 X130.625 Y145.336 E.10789
G1 X129.111 Y145.582 E.04711
G1 X128 Y145.787 E.03474
G1 X126.857 Y145.581 E.03567
G1 X121.866 Y144.798 E.15524
G1 X119.475 Y143.573 E.08256
G1 X117.363 Y142.517 E.07254
G1 X116.366 Y141.989 E.03465
G1 X111.971 Y137.594 E.19097
G1 X110.747 Y135.235 E.08167
G1 X109.162 Y132.095 E.10808
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.387 Y117.475 E.08255
G1 X111.443 Y115.363 E.07254
G1 X111.971 Y114.366 E.03465
G1 X116.366 Y109.971 E.19097
G1 X118.725 Y108.747 E.08167
G1 X121.865 Y107.162 E.10808
G1 X128 Y106.213 E.19075
G1 X129.115 Y106.389 E.03469
G1 X134.094 Y107.162 E.15484
G1 X136.485 Y108.387 E.08255
G1 X138.597 Y109.443 E.07254
G1 X139.594 Y109.971 E.03465
G1 X143.989 Y114.366 E.191
G1 X144.517 Y115.363 E.03465
G1 X145.573 Y117.475 E.07254
G1 X146.798 Y119.866 E.08256
G1 X147.581 Y124.857 E.15524
G1 X147.776 Y125.94 E.03383
; CHANGE_LAYER
; Z_HEIGHT: 19.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.582 Y127.112 E-.45119
G1 X147.455 Y127.915 E-.30881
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z19.2
G1 E.8 F2400
G1 F2400
G1 X147.579 Y127.124 E.03513
G1 X146.798 Y132.095 E.15461
G1 X144.523 Y136.586 E.15469
G1 X143.989 Y137.594 E.03505
G1 X139.594 Y141.989 E.191
G1 X138.586 Y142.523 E.03503
G1 X136.452 Y143.59 E.07331
G1 X134.094 Y144.798 E.08141
G1 X130.588 Y145.342 E.10904
G1 X129.124 Y145.58 E.04558
G1 X128 Y145.787 E.03512
G1 X126.845 Y145.579 E.03606
G1 X121.866 Y144.798 E.15486
G1 X119.508 Y143.59 E.08141
G1 X117.374 Y142.523 E.07331
G1 X116.366 Y141.989 E.03503
G1 X111.971 Y137.594 E.19097
G1 X110.764 Y135.268 E.08053
G1 X109.162 Y132.095 E.10922
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19074
G1 X110.37 Y117.508 E.0814
G1 X111.437 Y115.374 E.07331
G1 X111.971 Y114.366 E.03503
G1 X116.366 Y109.971 E.19097
G1 X118.692 Y108.764 E.08053
G1 X121.865 Y107.162 E.10922
G1 X128 Y106.213 E.19075
G1 X129.127 Y106.391 E.03507
G1 X134.094 Y107.162 E.15447
G1 X136.452 Y108.37 E.08141
G1 X138.586 Y109.437 E.07331
G1 X139.594 Y109.971 E.03503
G1 X143.989 Y114.366 E.191
G1 X144.523 Y115.374 E.03503
G1 X145.59 Y117.508 E.07331
G1 X146.798 Y119.866 E.08141
G1 X147.579 Y124.844 E.15485
G1 X147.776 Y125.94 E.03421
; CHANGE_LAYER
; Z_HEIGHT: 19.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.579 Y127.124 E-.45589
G1 X147.455 Y127.915 E-.30411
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z19.4
G1 E.8 F2400
G1 F2400
G1 X147.577 Y127.136 E.03551
G1 X146.798 Y132.095 E.15423
G1 X144.529 Y136.575 E.15432
G1 X143.989 Y137.594 E.03542
G1 X139.594 Y141.989 E.191
G1 X138.575 Y142.528 E.03541
G1 X136.419 Y143.607 E.07408
G1 X134.094 Y144.798 E.08026
G1 X130.551 Y145.348 E.11019
G1 X129.136 Y145.577 E.04405
G1 X127.998 Y145.787 E.03553
G1 X125.41 Y145.348 E.08067
G1 X121.866 Y144.798 E.11022
G1 X119.541 Y143.607 E.08026
G1 X117.385 Y142.528 E.07408
G1 X116.366 Y141.989 E.03541
G1 X111.971 Y137.594 E.19097
G1 X110.781 Y135.302 E.07937
G1 X109.162 Y132.095 E.11039
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.353 Y117.541 E.08026
G1 X111.432 Y115.385 E.07408
G1 X111.971 Y114.366 E.03541
G1 X116.366 Y109.971 E.191
G1 X117.385 Y109.432 E.03541
G1 X121.865 Y107.162 E.15432
G1 X128 Y106.213 E.19074
G1 X129.139 Y106.392 E.03544
G1 X134.094 Y107.162 E.15409
G1 X136.419 Y108.353 E.08026
G1 X138.575 Y109.432 E.07408
G1 X139.594 Y109.971 E.03541
G1 X143.989 Y114.366 E.191
G1 X144.528 Y115.385 E.03541
G1 X145.607 Y117.541 E.07408
G1 X146.798 Y119.866 E.08026
G1 X147.577 Y124.832 E.15446
G1 X147.776 Y125.94 E.0346
; CHANGE_LAYER
; Z_HEIGHT: 19.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.577 Y127.136 E-.46058
G1 X147.455 Y127.914 E-.29942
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z19.6
G1 E.8 F2400
G1 F2400
G1 X147.575 Y127.148 E.03589
G1 X146.798 Y132.095 E.15386
G1 X145.162 Y135.335 E.11153
G1 X143.989 Y137.594 E.07823
G1 X139.594 Y141.989 E.19097
G1 X138.565 Y142.534 E.03579
G1 X136.386 Y143.624 E.07485
G1 X134.094 Y144.798 E.07911
G1 X130.513 Y145.353 E.11135
G1 X129.148 Y145.575 E.04251
G1 X127.999 Y145.787 E.03591
G1 X125.447 Y145.353 E.07952
G1 X121.866 Y144.798 E.11137
G1 X119.574 Y143.624 E.07911
G1 X117.395 Y142.534 E.07485
G1 X116.366 Y141.989 E.03579
G1 X111.971 Y137.594 E.19097
G1 X110.798 Y135.335 E.07823
G1 X109.162 Y132.095 E.11153
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.336 Y117.574 E.07911
G1 X111.426 Y115.395 E.07485
G1 X111.971 Y114.366 E.03579
G1 X116.366 Y109.971 E.19097
G1 X118.625 Y108.798 E.07823
G1 X121.865 Y107.162 E.11152
G1 X128 Y106.213 E.19075
G1 X129.151 Y106.394 E.03582
G1 X134.094 Y107.162 E.15371
G1 X136.386 Y108.336 E.07911
G1 X138.565 Y109.426 E.07485
G1 X139.594 Y109.971 E.03579
G1 X143.989 Y114.366 E.191
G1 X144.534 Y115.395 E.03579
G1 X145.624 Y117.574 E.07485
G1 X146.798 Y119.866 E.07912
G1 X147.575 Y124.82 E.15408
G1 X147.776 Y125.94 E.03499
; CHANGE_LAYER
; Z_HEIGHT: 19.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.575 Y127.148 E-.46527
G1 X147.455 Y127.914 E-.29473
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z19.8
G1 E.8 F2400
G1 F2400
G1 X147.573 Y127.16 E.03627
G1 X146.798 Y132.095 E.15348
G1 X145.145 Y135.369 E.11268
G1 X143.989 Y137.594 E.07708
G1 X139.594 Y141.989 E.19097
G1 X138.554 Y142.54 E.03616
G1 X136.352 Y143.64 E.07562
G1 X134.094 Y144.798 E.07797
G1 X130.476 Y145.359 E.1125
G1 X129.16 Y145.573 E.04098
G1 X128 Y145.787 E.03626
G1 X126.807 Y145.573 E.03722
G1 X121.866 Y144.798 E.15369
G1 X119.607 Y143.64 E.07797
G1 X117.406 Y142.54 E.07562
G1 X116.366 Y141.989 E.03616
G1 X111.971 Y137.594 E.19097
G1 X110.815 Y135.369 E.07708
G1 X109.162 Y132.095 E.11268
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19074
G1 X110.32 Y117.608 E.07797
G1 X111.42 Y115.406 E.07562
G1 X111.971 Y114.366 E.03616
G1 X116.366 Y109.971 E.19097
G1 X118.591 Y108.815 E.07708
G1 X121.865 Y107.162 E.11268
G1 X128 Y106.213 E.19075
G1 X129.163 Y106.396 E.0362
G1 X134.094 Y107.162 E.15333
G1 X136.352 Y108.32 E.07797
G1 X138.554 Y109.42 E.07562
G1 X139.594 Y109.971 E.03616
G1 X143.989 Y114.366 E.191
G1 X144.54 Y115.406 E.03616
G1 X145.64 Y117.608 E.07562
G1 X146.798 Y119.866 E.07797
G1 X147.573 Y124.807 E.15369
G1 X147.776 Y125.94 E.03538
; CHANGE_LAYER
; Z_HEIGHT: 20
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.573 Y127.16 E-.46997
G1 X147.454 Y127.914 E-.29003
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z20
G1 E.8 F2400
G1 F2400
G1 X147.57 Y127.173 E.03665
G1 X146.798 Y132.095 E.1531
G1 X145.128 Y135.402 E.11385
G1 X143.989 Y137.594 E.07591
G1 X139.594 Y141.989 E.19097
G1 X138.543 Y142.546 E.03654
G1 X136.319 Y143.657 E.07639
G1 X134.094 Y144.798 E.07682
G1 X130.439 Y145.365 E.11365
G1 X129.172 Y145.571 E.03945
G1 X127.999 Y145.787 E.03666
G1 X125.521 Y145.365 E.07721
G1 X121.866 Y144.798 E.11367
G1 X119.641 Y143.657 E.07682
G1 X117.417 Y142.546 E.07639
G1 X116.366 Y141.989 E.03654
G1 X111.971 Y137.594 E.19097
G1 X110.832 Y135.402 E.07591
G1 X109.162 Y132.095 E.11384
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.303 Y117.641 E.07682
G1 X111.414 Y115.417 E.07639
G1 X111.971 Y114.366 E.03654
G1 X116.366 Y109.971 E.19097
G1 X118.558 Y108.832 E.07591
G1 X121.865 Y107.162 E.11384
G1 X128 Y106.213 E.19075
G1 X129.175 Y106.398 E.03658
G1 X134.094 Y107.162 E.15296
G1 X136.319 Y108.303 E.07682
G1 X138.543 Y109.414 E.07639
G1 X139.594 Y109.971 E.03654
G1 X143.989 Y114.366 E.191
G1 X144.546 Y115.417 E.03654
G1 X145.657 Y117.641 E.07639
G1 X146.798 Y119.866 E.07683
G1 X147.57 Y124.795 E.1533
G1 X147.776 Y125.94 E.03577
; CHANGE_LAYER
; Z_HEIGHT: 20.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.57 Y127.173 E-.47466
G1 X147.454 Y127.914 E-.28534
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z20.2
G1 E.8 F2400
G1 F2400
G1 X147.568 Y127.185 E.03703
G1 X146.798 Y132.095 E.15272
G1 X144.551 Y136.532 E.15282
G1 X143.989 Y137.594 E.03692
G1 X139.594 Y141.989 E.191
G1 X138.532 Y142.551 E.03691
G1 X136.286 Y143.674 E.07717
G1 X134.094 Y144.798 E.07568
G1 X129.185 Y145.568 E.1527
G1 X128 Y145.787 E.03703
G1 X126.782 Y145.568 E.038
G1 X121.866 Y144.798 E.15291
G1 X119.674 Y143.674 E.07568
G1 X117.428 Y142.551 E.07717
G1 X116.366 Y141.989 E.03691
G1 X111.971 Y137.594 E.19097
G1 X110.849 Y135.436 E.07477
G1 X109.162 Y132.095 E.11498
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.286 Y117.674 E.07568
G1 X111.409 Y115.428 E.07717
M73 P39 R27
G1 X111.971 Y114.366 E.03691
G1 X116.366 Y109.971 E.191
G1 X117.428 Y109.409 E.03692
G1 X121.865 Y107.162 E.15282
G1 X128 Y106.213 E.19074
G1 X129.188 Y106.4 E.03695
G1 X134.094 Y107.162 E.15258
G1 X136.286 Y108.286 E.07568
G1 X138.532 Y109.409 E.07717
G1 X139.594 Y109.971 E.03691
G1 X143.989 Y114.366 E.191
G1 X144.551 Y115.428 E.03691
G1 X145.674 Y117.674 E.07717
G1 X146.798 Y119.866 E.07568
G1 X147.568 Y124.782 E.15291
G1 X147.776 Y125.94 E.03616
; CHANGE_LAYER
; Z_HEIGHT: 20.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.568 Y127.185 E-.47935
G1 X147.454 Y127.914 E-.28065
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z20.4
G1 E.8 F2400
G1 F2400
G1 X147.566 Y127.197 E.03741
G1 X146.798 Y132.095 E.15234
G1 X144.557 Y136.521 E.15243
G1 X143.989 Y137.594 E.03731
G1 X139.594 Y141.989 E.191
G1 X138.521 Y142.557 E.0373
G1 X136.253 Y143.691 E.07792
G1 X134.094 Y144.798 E.07454
G1 X129.197 Y145.566 E.15232
G1 X128 Y145.787 E.03741
G1 X126.77 Y145.566 E.03839
G1 X121.866 Y144.798 E.15252
G1 X119.707 Y143.691 E.07453
G1 X117.439 Y142.557 E.07792
G1 X116.366 Y141.989 E.0373
G1 X111.971 Y137.594 E.19097
G1 X110.866 Y135.469 E.07362
G1 X109.162 Y132.095 E.11614
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.269 Y117.707 E.07453
G1 X111.403 Y115.439 E.07792
G1 X111.971 Y114.366 E.0373
G1 X116.366 Y109.971 E.191
G1 X117.439 Y109.403 E.0373
G1 X121.865 Y107.162 E.15243
G1 X128 Y106.213 E.19074
G1 X129.2 Y106.402 E.03733
G1 X134.094 Y107.162 E.1522
G1 X136.253 Y108.269 E.07453
G1 X138.521 Y109.403 E.07792
G1 X139.594 Y109.971 E.0373
G1 X143.989 Y114.366 E.191
G1 X144.557 Y115.439 E.0373
G1 X145.691 Y117.707 E.07792
G1 X146.798 Y119.866 E.07453
G1 X147.566 Y124.77 E.15252
G1 X147.776 Y125.94 E.03655
; CHANGE_LAYER
; Z_HEIGHT: 20.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.566 Y127.197 E-.48405
G1 X147.453 Y127.914 E-.27595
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z20.6
G1 E.8 F2400
G1 F2400
G1 X147.564 Y127.209 E.03779
G1 X146.798 Y132.095 E.15196
G1 X144.563 Y136.51 E.15205
G1 X143.989 Y137.594 E.03769
G1 X139.594 Y141.989 E.191
G1 X138.511 Y142.563 E.03766
G1 X136.22 Y143.708 E.0787
G1 X134.094 Y144.798 E.07338
G1 X130.328 Y145.382 E.11711
G1 X129.208 Y145.564 E.03486
G1 X128 Y145.787 E.03777
G1 X126.757 Y145.564 E.03878
G1 X121.866 Y144.798 E.15213
G1 X119.74 Y143.708 E.07339
G1 X117.449 Y142.563 E.0787
G1 X116.366 Y141.989 E.03766
G1 X111.971 Y137.594 E.19098
G1 X110.883 Y135.503 E.07245
G1 X109.162 Y132.095 E.1173
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.252 Y117.74 E.07338
G1 X111.397 Y115.449 E.0787
G1 X111.971 Y114.366 E.03766
G1 X116.366 Y109.971 E.19098
G1 X118.457 Y108.883 E.07245
G1 X121.865 Y107.162 E.1173
G1 X128 Y106.213 E.19075
G1 X129.212 Y106.404 E.03771
G1 X134.094 Y107.162 E.15182
G1 X136.22 Y108.252 E.07338
G1 X138.511 Y109.397 E.0787
G1 X139.594 Y109.971 E.03766
G1 X143.989 Y114.366 E.191
G1 X144.563 Y115.449 E.03766
G1 X145.708 Y117.74 E.0787
G1 X146.798 Y119.866 E.07339
G1 X147.564 Y124.757 E.15213
G1 X147.776 Y125.94 E.03694
; CHANGE_LAYER
; Z_HEIGHT: 20.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.564 Y127.209 E-.48874
G1 X147.453 Y127.914 E-.27126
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z20.8
G1 E.8 F2400
G1 F2400
G1 X147.562 Y127.221 E.03817
G1 X146.798 Y132.095 E.15158
G1 X144.569 Y136.499 E.15168
G1 X143.989 Y137.594 E.03806
G1 X139.594 Y141.989 E.191
G1 X138.499 Y142.569 E.03805
G1 X136.186 Y143.725 E.07946
G1 X134.094 Y144.798 E.07224
G1 X129.221 Y145.562 E.15156
G1 X128 Y145.787 E.03817
G1 X126.745 Y145.561 E.03917
G1 X121.866 Y144.798 E.15174
G1 X119.774 Y143.725 E.07224
G1 X117.461 Y142.569 E.07946
G1 X116.366 Y141.989 E.03805
G1 X111.971 Y137.594 E.19098
G1 X110.899 Y135.536 E.0713
G1 X109.162 Y132.095 E.11845
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.235 Y117.774 E.07224
G1 X111.391 Y115.461 E.07946
G1 X111.971 Y114.366 E.03805
G1 X116.366 Y109.971 E.191
G1 X117.461 Y109.391 E.03806
G1 X121.865 Y107.162 E.15168
G1 X128 Y106.213 E.19074
G1 X129.224 Y106.406 E.03809
G1 X134.094 Y107.162 E.15144
G1 X136.186 Y108.235 E.07224
G1 X138.499 Y109.391 E.07946
G1 X139.594 Y109.971 E.03805
G1 X143.989 Y114.366 E.191
G1 X144.569 Y115.461 E.03805
G1 X145.725 Y117.774 E.07946
G1 X146.798 Y119.866 E.07224
G1 X147.561 Y124.745 E.15174
G1 X147.776 Y125.94 E.03733
; CHANGE_LAYER
; Z_HEIGHT: 21
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.562 Y127.221 E-.49343
G1 X147.453 Y127.914 E-.26657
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z21
G1 E.8 F2400
G1 F2400
G1 X147.559 Y127.233 E.03855
G1 X146.798 Y132.095 E.1512
G1 X144.575 Y136.488 E.15129
G1 X143.989 Y137.594 E.03845
G1 X139.594 Y141.989 E.191
G1 X138.488 Y142.574 E.03843
G1 X136.153 Y143.742 E.08023
G1 X134.094 Y144.798 E.0711
G1 X129.233 Y145.559 E.15118
G1 X128 Y145.787 E.03855
G1 X126.732 Y145.559 E.03956
G1 X121.866 Y144.798 E.15135
G1 X119.807 Y143.742 E.0711
G1 X117.472 Y142.574 E.08023
G1 X116.366 Y141.989 E.03843
G1 X111.971 Y137.594 E.19098
G1 X110.916 Y135.57 E.07015
G1 X109.162 Y132.095 E.1196
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.218 Y117.807 E.07109
G1 X111.386 Y115.472 E.08023
G1 X111.971 Y114.366 E.03843
G1 X116.366 Y109.971 E.191
G1 X117.472 Y109.385 E.03844
G1 X121.865 Y107.162 E.15129
G1 X128 Y106.213 E.19074
G1 X129.236 Y106.408 E.03846
G1 X134.094 Y107.162 E.15107
G1 X136.153 Y108.218 E.07109
G1 X138.488 Y109.386 E.08023
G1 X139.594 Y109.971 E.03843
G1 X143.989 Y114.366 E.191
G1 X144.574 Y115.472 E.03843
G1 X145.742 Y117.807 E.08023
G1 X146.798 Y119.866 E.0711
G1 X147.559 Y124.732 E.15135
G1 X147.776 Y125.94 E.03772
; CHANGE_LAYER
; Z_HEIGHT: 21.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.559 Y127.233 E-.49812
G1 X147.453 Y127.914 E-.26188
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z21.2
G1 E.8 F2400
G1 F2400
G1 X147.557 Y127.245 E.03893
G1 X146.798 Y132.095 E.15083
G1 X145.027 Y135.603 E.12076
G1 X143.989 Y137.594 E.06899
G1 X139.594 Y141.989 E.19098
G1 X138.478 Y142.58 E.03881
G1 X136.12 Y143.759 E.081
G1 X134.094 Y144.798 E.06995
G1 X130.216 Y145.4 E.1206
G1 X128 Y145.787 E.06913
G1 X125.744 Y145.399 E.07033
G1 X121.866 Y144.798 E.12059
G1 X119.84 Y143.759 E.06995
G1 X117.482 Y142.58 E.081
G1 X116.366 Y141.989 E.03881
G1 X111.971 Y137.594 E.19098
G1 X110.933 Y135.603 E.06899
G1 X109.162 Y132.095 E.12076
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.201 Y117.84 E.06995
G1 X111.38 Y115.482 E.081
G1 X111.971 Y114.366 E.03881
G1 X116.366 Y109.971 E.19098
G1 X118.357 Y108.933 E.06899
G1 X121.865 Y107.162 E.12075
G1 X128 Y106.213 E.19075
G1 X129.248 Y106.41 E.03884
G1 X134.094 Y107.162 E.15069
G1 X136.12 Y108.201 E.06995
G1 X138.478 Y109.38 E.081
G1 X139.594 Y109.971 E.03881
G1 X143.989 Y114.366 E.191
G1 X144.58 Y115.482 E.03881
G1 X145.759 Y117.84 E.081
G1 X146.798 Y119.866 E.06995
G1 X147.557 Y124.72 E.15096
G1 X147.776 Y125.94 E.03811
; CHANGE_LAYER
; Z_HEIGHT: 21.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.557 Y127.245 E-.50282
G1 X147.452 Y127.914 E-.25718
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z21.4
G1 E.8 F2400
G1 F2400
G1 X147.555 Y127.258 E.03931
G1 X146.798 Y132.095 E.15044
G1 X144.586 Y136.466 E.15054
G1 X143.989 Y137.594 E.0392
G1 X139.594 Y141.989 E.191
G1 X138.467 Y142.586 E.03917
G1 X136.087 Y143.776 E.08178
G1 X134.094 Y144.798 E.0688
G1 X130.179 Y145.405 E.12176
G1 X128 Y145.787 E.06795
G1 X126.707 Y145.555 E.04037
G1 X121.866 Y144.798 E.15058
G1 X119.873 Y143.776 E.06881
G1 X117.493 Y142.586 E.08178
G1 X116.366 Y141.989 E.03917
G1 X111.971 Y137.594 E.19098
G1 X110.95 Y135.637 E.06784
G1 X109.162 Y132.095 E.12191
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.184 Y117.873 E.0688
G1 X111.374 Y115.493 E.08178
G1 X111.971 Y114.366 E.03917
G1 X116.366 Y109.971 E.19098
G1 X118.323 Y108.95 E.06784
G1 X121.865 Y107.162 E.12191
G1 X128 Y106.213 E.19075
G1 X129.26 Y106.412 E.03922
G1 X134.094 Y107.162 E.15031
G1 X136.087 Y108.184 E.0688
G1 X138.467 Y109.374 E.08178
G1 X139.594 Y109.971 E.03917
G1 X143.989 Y114.366 E.191
G1 X144.586 Y115.493 E.03917
G1 X145.776 Y117.873 E.08178
G1 X146.798 Y119.866 E.06881
G1 X147.555 Y124.707 E.15057
G1 X147.776 Y125.94 E.0385
; CHANGE_LAYER
; Z_HEIGHT: 21.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.555 Y127.258 E-.50751
G1 X147.452 Y127.914 E-.25249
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z21.6
G1 E.8 F2400
G1 F2400
G1 X147.553 Y127.27 E.03969
G1 X146.798 Y132.095 E.15006
G1 X144.592 Y136.456 E.15017
G1 X143.989 Y137.594 E.03957
G1 X139.594 Y141.989 E.191
G1 X138.456 Y142.592 E.03956
M73 P40 R27
G1 X136.053 Y143.793 E.08253
G1 X134.094 Y144.798 E.06766
G1 X129.27 Y145.553 E.15004
G1 X128 Y145.787 E.03969
G1 X126.695 Y145.552 E.04073
G1 X121.866 Y144.798 E.15019
G1 X119.907 Y143.793 E.06766
G1 X117.504 Y142.592 E.08253
G1 X116.366 Y141.989 E.03956
G1 X111.971 Y137.594 E.19098
G1 X110.967 Y135.671 E.06667
G1 X109.162 Y132.095 E.12308
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.167 Y117.907 E.06765
G1 X111.368 Y115.504 E.08253
G1 X111.971 Y114.366 E.03956
G1 X116.366 Y109.971 E.191
G1 X117.504 Y109.368 E.03956
G1 X121.865 Y107.162 E.15017
G1 X128 Y106.213 E.19074
G1 X129.273 Y106.414 E.0396
G1 X134.094 Y107.162 E.14993
G1 X136.053 Y108.167 E.06765
G1 X138.456 Y109.368 E.08253
G1 X139.594 Y109.971 E.03956
G1 X143.989 Y114.366 E.191
G1 X144.592 Y115.504 E.03956
G1 X145.793 Y117.907 E.08253
G1 X146.798 Y119.866 E.06766
G1 X147.552 Y124.695 E.15019
G1 X147.776 Y125.94 E.03888
; CHANGE_LAYER
; Z_HEIGHT: 21.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.553 Y127.27 E-.5122
G1 X147.452 Y127.914 E-.2478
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z21.8
G1 E.8 F2400
G1 F2400
G1 X147.55 Y127.282 E.04007
G1 X146.798 Y132.095 E.14968
G1 X144.598 Y136.445 E.14979
G1 X143.989 Y137.594 E.03995
G1 X139.594 Y141.989 E.191
G1 X138.445 Y142.597 E.03994
G1 X136.02 Y143.81 E.0833
M73 P40 R26
G1 X134.094 Y144.798 E.06651
G1 X130.104 Y145.417 E.12406
G1 X128 Y145.787 E.06567
G1 X125.855 Y145.417 E.06687
G1 X121.866 Y144.798 E.12405
G1 X119.94 Y143.81 E.06651
G1 X117.515 Y142.597 E.0833
G1 X116.366 Y141.989 E.03994
G1 X111.971 Y137.594 E.19098
G1 X110.984 Y135.704 E.06553
G1 X109.162 Y132.095 E.12422
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.15 Y117.94 E.06651
G1 X111.363 Y115.515 E.0833
G1 X111.971 Y114.366 E.03994
G1 X116.366 Y109.971 E.19098
G1 X118.256 Y108.984 E.06553
G1 X121.865 Y107.162 E.12422
G1 X128 Y106.213 E.19075
G1 X129.285 Y106.415 E.03998
G1 X134.094 Y107.162 E.14956
G1 X136.02 Y108.15 E.06651
G1 X138.445 Y109.363 E.0833
G1 X139.594 Y109.971 E.03994
G1 X143.989 Y114.366 E.191
G1 X144.597 Y115.515 E.03994
G1 X145.81 Y117.94 E.0833
G1 X146.798 Y119.866 E.06651
G1 X147.55 Y124.682 E.1498
G1 X147.776 Y125.94 E.03927
; CHANGE_LAYER
; Z_HEIGHT: 22
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.55 Y127.282 E-.5169
G1 X147.451 Y127.914 E-.2431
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z22
G1 E.8 F2400
G1 F2400
G1 X147.548 Y127.294 E.04045
G1 X146.798 Y132.095 E.14931
G1 X144.959 Y135.737 E.12538
G1 X143.989 Y137.594 E.06437
G1 X139.594 Y141.989 E.19098
G1 X138.434 Y142.603 E.04032
G1 X135.987 Y143.827 E.08407
G1 X134.094 Y144.798 E.06536
G1 X130.067 Y145.423 E.12522
G1 X128 Y145.787 E.06449
G1 X126.67 Y145.548 E.04153
G1 X121.866 Y144.798 E.14941
G1 X119.973 Y143.827 E.06537
G1 X117.526 Y142.603 E.08407
G1 X116.366 Y141.989 E.04032
G1 X111.971 Y137.594 E.19098
G1 X111.001 Y135.737 E.06437
G1 X109.162 Y132.095 E.12537
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.133 Y117.973 E.06536
G1 X111.357 Y115.526 E.08407
G1 X111.971 Y114.366 E.04032
G1 X116.366 Y109.971 E.19098
G1 X118.223 Y109.001 E.06437
G1 X121.865 Y107.162 E.12537
G1 X128 Y106.213 E.19075
G1 X129.297 Y106.417 E.04035
G1 X134.094 Y107.162 E.14918
G1 X135.987 Y108.133 E.06536
G1 X138.434 Y109.357 E.08407
G1 X139.594 Y109.971 E.04032
G1 X143.989 Y114.366 E.191
G1 X144.603 Y115.526 E.04032
G1 X145.827 Y117.973 E.08407
G1 X146.798 Y119.866 E.06537
G1 X147.548 Y124.67 E.14941
G1 X147.776 Y125.94 E.03966
; CHANGE_LAYER
; Z_HEIGHT: 22.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.548 Y127.294 E-.52159
G1 X147.451 Y127.914 E-.23841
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z22.2
G1 E.8 F2400
G1 F2400
G1 X147.546 Y127.306 E.04083
G1 X146.798 Y132.095 E.14893
G1 X144.609 Y136.423 E.14903
G1 X143.989 Y137.594 E.04071
G1 X139.594 Y141.989 E.191
G1 X138.423 Y142.609 E.0407
G1 X135.954 Y143.844 E.08484
G1 X134.094 Y144.798 E.06422
G1 X130.03 Y145.428 E.12637
G1 X128 Y145.787 E.06336
G1 X125.929 Y145.428 E.06456
G1 X121.866 Y144.798 E.12636
G1 X120.006 Y143.844 E.06422
G1 X117.537 Y142.609 E.08484
G1 X116.366 Y141.989 E.0407
G1 X111.971 Y137.594 E.19098
G1 X111.018 Y135.771 E.06321
G1 X109.162 Y132.095 E.12654
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.116 Y118.006 E.06422
G1 X111.351 Y115.537 E.08484
G1 X111.971 Y114.366 E.0407
G1 X116.366 Y109.971 E.191
G1 X117.537 Y109.351 E.0407
G1 X121.865 Y107.162 E.14903
G1 X128 Y106.213 E.19075
G1 X129.309 Y106.419 E.04073
G1 X134.094 Y107.162 E.1488
G1 X135.954 Y108.116 E.06422
G1 X138.423 Y109.351 E.08484
G1 X139.594 Y109.971 E.0407
G1 X143.989 Y114.366 E.191
G1 X144.609 Y115.537 E.0407
G1 X145.844 Y118.006 E.08484
G1 X146.798 Y119.866 E.06422
G1 X147.546 Y124.657 E.14902
G1 X147.776 Y125.94 E.04005
; CHANGE_LAYER
; Z_HEIGHT: 22.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.546 Y127.306 E-.52628
G1 X147.451 Y127.914 E-.23372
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z22.4
G1 E.8 F2400
G1 F2400
G1 X147.544 Y127.318 E.04121
G1 X146.798 Y132.095 E.14855
G1 X144.925 Y135.804 E.12768
G1 X143.989 Y137.594 E.06207
G1 X139.594 Y141.989 E.19098
G1 X138.412 Y142.615 E.04107
G1 X135.921 Y143.861 E.08561
G1 X134.094 Y144.798 E.06307
G1 X129.993 Y145.434 E.12752
G1 X128 Y145.787 E.06221
G1 X125.966 Y145.434 E.06341
G1 X121.866 Y144.798 E.12751
G1 X120.039 Y143.861 E.06307
G1 X117.548 Y142.615 E.08561
G1 X116.366 Y141.989 E.04107
G1 X111.971 Y137.594 E.19098
G1 X111.035 Y135.804 E.06207
G1 X109.162 Y132.095 E.12768
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.099 Y118.039 E.06307
G1 X111.345 Y115.548 E.08561
G1 X111.971 Y114.366 E.04107
G1 X116.366 Y109.971 E.191
G1 X117.548 Y109.345 E.04109
G1 X121.865 Y107.162 E.14865
G1 X128 Y106.213 E.19075
G1 X129.321 Y106.421 E.04111
G1 X134.094 Y107.162 E.14842
G1 X135.921 Y108.099 E.06307
G1 X138.412 Y109.345 E.08561
G1 X139.594 Y109.971 E.04107
G1 X143.989 Y114.366 E.191
G1 X144.615 Y115.548 E.04107
G1 X145.861 Y118.039 E.08561
G1 X146.798 Y119.866 E.06307
G1 X147.543 Y124.645 E.14863
G1 X147.776 Y125.94 E.04044
; CHANGE_LAYER
; Z_HEIGHT: 22.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.544 Y127.318 E-.53098
G1 X147.451 Y127.914 E-.22902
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z22.6
G1 E.8 F2400
G1 F2400
G1 X147.541 Y127.33 E.04158
G1 X146.798 Y132.095 E.14817
G1 X144.908 Y135.838 E.12884
G1 X143.989 Y137.594 E.06091
G1 X139.594 Y141.989 E.19098
G1 X138.402 Y142.62 E.04145
G1 X135.887 Y143.878 E.08638
G1 X134.094 Y144.798 E.06193
G1 X129.956 Y145.44 E.12868
G1 X128 Y145.787 E.06104
G1 X126.633 Y145.541 E.04269
G1 X121.866 Y144.798 E.14824
G1 X120.073 Y143.878 E.06193
G1 X117.558 Y142.62 E.08638
G1 X116.366 Y141.989 E.04145
G1 X111.971 Y137.594 E.19098
G1 X111.052 Y135.838 E.06091
G1 X109.162 Y132.095 E.12884
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.082 Y118.073 E.06192
G1 X111.34 Y115.558 E.08638
G1 X111.971 Y114.366 E.04145
G1 X116.366 Y109.971 E.19098
G1 X118.122 Y109.052 E.06091
G1 X121.865 Y107.162 E.12884
G1 X128 Y106.213 E.19075
G1 X129.333 Y106.423 E.04149
G1 X134.094 Y107.162 E.14804
G1 X135.887 Y108.082 E.06193
G1 X138.402 Y109.34 E.08638
G1 X139.594 Y109.971 E.04145
G1 X143.989 Y114.366 E.191
G1 X144.62 Y115.558 E.04145
G1 X145.878 Y118.073 E.08638
G1 X146.798 Y119.866 E.06193
G1 X147.541 Y124.633 E.14824
G1 X147.776 Y125.94 E.04083
; CHANGE_LAYER
; Z_HEIGHT: 22.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.541 Y127.33 E-.53567
G1 X147.45 Y127.914 E-.22433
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z22.8
G1 E.8 F2400
G1 F2400
G1 X147.539 Y127.343 E.04196
G1 X146.798 Y132.095 E.14779
G1 X144.626 Y136.39 E.14789
G1 X143.989 Y137.594 E.04185
G1 X139.594 Y141.989 E.191
G1 X138.391 Y142.626 E.04183
G1 X135.854 Y143.894 E.08715
G1 X134.094 Y144.798 E.06078
G1 X129.919 Y145.446 E.12983
G1 X128 Y145.787 E.05988
G1 X126.62 Y145.539 E.04308
G1 X121.866 Y144.798 E.14785
G1 X120.106 Y143.894 E.06078
G1 X117.569 Y142.626 E.08715
G1 X116.366 Y141.989 E.04183
G1 X111.971 Y137.594 E.19098
G1 X111.069 Y135.872 E.05975
G1 X109.162 Y132.095 E.13
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.066 Y118.106 E.06078
G1 X111.334 Y115.569 E.08715
G1 X111.971 Y114.366 E.04183
G1 X116.366 Y109.971 E.191
G1 X117.57 Y109.334 E.04184
G1 X121.865 Y107.162 E.14789
G1 X128 Y106.213 E.19075
G1 X129.345 Y106.425 E.04186
G1 X134.094 Y107.162 E.14767
G1 X135.854 Y108.066 E.06078
G1 X138.391 Y109.334 E.08715
M73 P41 R26
G1 X139.594 Y109.971 E.04183
G1 X143.989 Y114.366 E.191
G1 X144.626 Y115.569 E.04183
G1 X145.894 Y118.106 E.08715
G1 X146.798 Y119.866 E.06078
G1 X147.539 Y124.62 E.14785
G1 X147.776 Y125.94 E.04122
; CHANGE_LAYER
; Z_HEIGHT: 23
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.539 Y127.343 E-.54036
G1 X147.45 Y127.914 E-.21964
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z23
G1 E.8 F2400
G1 F2400
G1 X147.537 Y127.355 E.04234
G1 X146.798 Y132.095 E.14741
G1 X144.632 Y136.38 E.14752
G1 X143.989 Y137.594 E.04222
G1 X139.594 Y141.989 E.191
G1 X138.38 Y142.632 E.04221
G1 X135.821 Y143.911 E.08791
G1 X134.094 Y144.798 E.05964
G1 X129.355 Y145.537 E.14739
G1 X128 Y145.787 E.04235
G1 X126.608 Y145.537 E.04345
G1 X121.866 Y144.798 E.14746
G1 X120.139 Y143.911 E.05964
G1 X117.58 Y142.632 E.08791
G1 X116.366 Y141.989 E.04221
G1 X111.971 Y137.594 E.19099
G1 X111.086 Y135.905 E.0586
G1 X109.162 Y132.095 E.13114
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.049 Y118.139 E.05963
G1 X111.328 Y115.58 E.08791
G1 X111.971 Y114.366 E.04221
G1 X116.366 Y109.971 E.191
G1 X117.58 Y109.328 E.0422
G1 X121.865 Y107.162 E.14753
G1 X128 Y106.213 E.19075
G1 X129.358 Y106.427 E.04224
G1 X134.094 Y107.162 E.14729
G1 X135.821 Y108.049 E.05963
G1 X138.38 Y109.328 E.08791
G1 X139.594 Y109.971 E.04221
G1 X143.989 Y114.366 E.191
G1 X144.632 Y115.58 E.04221
G1 X145.911 Y118.139 E.08791
G1 X146.798 Y119.866 E.05964
G1 X147.537 Y124.608 E.14746
G1 X147.776 Y125.94 E.04161
; CHANGE_LAYER
; Z_HEIGHT: 23.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.537 Y127.355 E-.54506
G1 X147.45 Y127.914 E-.21494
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z23.2
G1 E.8 F2400
G1 F2400
G1 X147.535 Y127.367 E.04272
G1 X146.798 Y132.095 E.14703
G1 X144.638 Y136.369 E.14714
G1 X143.989 Y137.594 E.04259
G1 X139.594 Y141.989 E.191
G1 X138.369 Y142.637 E.04257
G1 X135.788 Y143.928 E.08869
G1 X134.094 Y144.798 E.05849
G1 X129.367 Y145.535 E.14701
G1 X128 Y145.787 E.04273
G1 X126.595 Y145.535 E.04384
G1 X121.866 Y144.798 E.14708
G1 X120.172 Y143.928 E.05849
G1 X117.591 Y142.637 E.08869
G1 X116.366 Y141.989 E.04257
G1 X111.971 Y137.594 E.19099
G1 X111.102 Y135.938 E.05745
G1 X109.162 Y132.095 E.13229
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.032 Y118.172 E.05849
G1 X111.323 Y115.591 E.08869
G1 X111.971 Y114.366 E.04257
G1 X116.366 Y109.971 E.191
G1 X117.591 Y109.322 E.04259
G1 X121.865 Y107.162 E.14714
G1 X128 Y106.213 E.19075
G1 X129.37 Y106.429 E.04262
G1 X134.094 Y107.162 E.14691
G1 X135.788 Y108.032 E.05849
G1 X138.369 Y109.323 E.08869
G1 X139.594 Y109.971 E.04257
G1 X143.989 Y114.366 E.191
G1 X144.637 Y115.591 E.04257
G1 X145.928 Y118.172 E.08869
G1 X146.798 Y119.866 E.05849
G1 X147.534 Y124.595 E.14707
G1 X147.776 Y125.94 E.042
; CHANGE_LAYER
; Z_HEIGHT: 23.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.535 Y127.367 E-.54975
G1 X147.449 Y127.914 E-.21025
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z23.4
G1 E.8 F2400
G1 F2400
G1 X147.532 Y127.379 E.0431
G1 X146.798 Y132.095 E.14665
G1 X144.84 Y135.972 E.13346
G1 X143.989 Y137.594 E.05628
G1 X139.594 Y141.989 E.19099
G1 X138.358 Y142.643 E.04295
G1 X135.754 Y143.945 E.08946
G1 X134.094 Y144.798 E.05734
G1 X129.808 Y145.463 E.13329
G1 X128 Y145.787 E.05643
G1 X126.583 Y145.532 E.04424
G1 X121.866 Y144.798 E.14669
G1 X120.206 Y143.945 E.05734
G1 X117.602 Y142.643 E.08946
G1 X116.366 Y141.989 E.04295
G1 X111.971 Y137.594 E.19099
G1 X111.12 Y135.972 E.05628
G1 X109.162 Y132.095 E.13346
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X110.015 Y118.206 E.05734
G1 X111.317 Y115.602 E.08946
G1 X111.971 Y114.366 E.04295
G1 X116.366 Y109.971 E.19099
G1 X117.988 Y109.12 E.05628
G1 X121.865 Y107.162 E.13346
G1 X128 Y106.213 E.19075
G1 X129.382 Y106.431 E.043
G1 X134.094 Y107.162 E.14653
G1 X135.754 Y108.015 E.05734
G1 X138.358 Y109.317 E.08946
G1 X139.594 Y109.971 E.04295
G1 X143.989 Y114.366 E.191
G1 X144.643 Y115.602 E.04295
G1 X145.945 Y118.206 E.08946
G1 X146.798 Y119.866 E.05734
G1 X147.532 Y124.583 E.14668
G1 X147.776 Y125.94 E.04239
; CHANGE_LAYER
; Z_HEIGHT: 23.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.532 Y127.379 E-.55445
G1 X147.449 Y127.914 E-.20555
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z23.6
G1 E.8 F2400
G1 F2400
G1 X147.53 Y127.391 E.04348
G1 X146.798 Y132.095 E.14627
G1 X144.649 Y136.347 E.14638
G1 X143.989 Y137.594 E.04335
G1 X139.594 Y141.989 E.191
G1 X138.347 Y142.649 E.04334
G1 X135.721 Y143.962 E.09022
G1 X134.094 Y144.798 E.0562
G1 X129.391 Y145.53 E.14625
G1 X128 Y145.787 E.04348
G1 X126.57 Y145.53 E.04462
G1 X121.866 Y144.798 E.1463
G1 X120.239 Y143.962 E.0562
G1 X117.613 Y142.649 E.09022
G1 X116.366 Y141.989 E.04334
G1 X111.971 Y137.594 E.19099
G1 X111.136 Y136.006 E.05513
G1 X109.162 Y132.095 E.13461
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X109.998 Y118.239 E.05619
G1 X111.311 Y115.613 E.09022
G1 X111.971 Y114.366 E.04334
G1 X116.366 Y109.971 E.191
G1 X117.613 Y109.311 E.04334
G1 X121.865 Y107.162 E.14639
G1 X128 Y106.213 E.19075
G1 X129.394 Y106.433 E.04337
G1 X134.094 Y107.162 E.14616
G1 X135.721 Y107.998 E.0562
G1 X138.347 Y109.311 E.09022
G1 X139.594 Y109.971 E.04334
G1 X143.989 Y114.366 E.191
G1 X144.649 Y115.613 E.04334
G1 X145.962 Y118.239 E.09022
G1 X146.798 Y119.866 E.0562
G1 X147.53 Y124.57 E.14629
G1 X147.776 Y125.94 E.04278
; CHANGE_LAYER
; Z_HEIGHT: 23.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.53 Y127.391 E-.55914
G1 X147.449 Y127.913 E-.20086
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z23.8
G1 E.8 F2400
G1 F2400
G1 X147.528 Y127.403 E.04386
G1 X146.798 Y132.095 E.14589
G1 X144.655 Y136.336 E.14601
G1 X143.989 Y137.594 E.04372
G1 X139.594 Y141.989 E.191
G1 X138.336 Y142.655 E.04372
G1 X135.688 Y143.979 E.09099
G1 X134.094 Y144.798 E.05505
G1 X129.403 Y145.528 E.14587
G1 X128 Y145.787 E.04386
G1 X126.558 Y145.528 E.04501
G1 X121.866 Y144.798 E.14591
G1 X120.272 Y143.979 E.05505
G1 X117.624 Y142.655 E.09099
G1 X116.366 Y141.989 E.04372
G1 X111.971 Y137.594 E.19099
G1 X111.153 Y136.039 E.05399
G1 X109.162 Y132.095 E.13575
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X109.981 Y118.272 E.05505
G1 X111.305 Y115.624 E.09099
G1 X111.971 Y114.366 E.04372
G1 X116.366 Y109.971 E.191
G1 X117.623 Y109.305 E.04371
G1 X121.865 Y107.162 E.14602
G1 X128 Y106.213 E.19075
G1 X129.406 Y106.435 E.04375
G1 X134.094 Y107.162 E.14578
G1 X135.688 Y107.981 E.05505
G1 X138.336 Y109.305 E.09099
G1 X139.594 Y109.971 E.04372
G1 X143.989 Y114.366 E.191
G1 X144.655 Y115.624 E.04372
G1 X145.979 Y118.272 E.09099
G1 X146.798 Y119.866 E.05505
G1 X147.528 Y124.558 E.14591
G1 X147.776 Y125.94 E.04317
; CHANGE_LAYER
; Z_HEIGHT: 24
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.528 Y127.403 E-.56383
G1 X147.449 Y127.913 E-.19617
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z24
G1 E.8 F2400
G1 F2400
G1 X147.526 Y127.416 E.04424
G1 X146.798 Y132.095 E.14552
G1 X144.661 Y136.325 E.14563
G1 X143.989 Y137.594 E.04411
G1 X139.594 Y141.989 E.191
G1 X138.326 Y142.66 E.04408
G1 X135.655 Y143.996 E.09177
G1 X134.094 Y144.798 E.0539
G1 X129.696 Y145.48 E.13675
G1 X128 Y145.787 E.05298
G1 X126.263 Y145.48 E.05418
G1 X121.866 Y144.798 E.13674
G1 X120.305 Y143.996 E.0539
G1 X117.634 Y142.66 E.09177
G1 X116.366 Y141.989 E.04408
G1 X111.971 Y137.594 E.19099
G1 X111.17 Y136.073 E.05282
G1 X109.162 Y132.095 E.13692
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X109.964 Y118.305 E.0539
G1 X111.3 Y115.634 E.09177
G1 X111.971 Y114.366 E.04408
G1 X116.366 Y109.971 E.19099
G1 X117.887 Y109.17 E.05282
G1 X121.865 Y107.162 E.13692
G1 X128 Y106.213 E.19075
G1 X129.418 Y106.437 E.04413
G1 X134.094 Y107.162 E.1454
G1 X135.655 Y107.964 E.0539
G1 X138.326 Y109.3 E.09177
G1 X139.594 Y109.971 E.04408
G1 X143.989 Y114.366 E.191
G1 X144.66 Y115.634 E.04408
G1 X145.996 Y118.305 E.09177
G1 X146.798 Y119.866 E.05391
G1 X147.526 Y124.545 E.14552
G1 X147.776 Y125.94 E.04356
; CHANGE_LAYER
; Z_HEIGHT: 24.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.526 Y127.416 E-.56852
G1 X147.448 Y127.913 E-.19148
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z24.2
G1 E.8 F2400
G1 F2400
G1 X147.523 Y127.428 E.04462
G1 X146.798 Y132.095 E.14514
G1 X144.667 Y136.314 E.14524
G1 X143.989 Y137.594 E.04449
G1 X139.594 Y141.989 E.191
G1 X138.315 Y142.666 E.04447
G1 X135.621 Y144.013 E.09252
G1 X134.094 Y144.798 E.05276
G1 X129.659 Y145.486 E.13791
G1 X128 Y145.787 E.05182
G1 X126.533 Y145.523 E.0458
G1 X121.866 Y144.798 E.14513
G1 X120.339 Y144.013 E.05276
G1 X117.645 Y142.666 E.09252
G1 X116.366 Y141.989 E.04447
G1 X111.971 Y137.594 E.19099
G1 X111.187 Y136.106 E.05168
G1 X109.162 Y132.095 E.13806
G1 X108.213 Y126 E.18954
M73 P42 R26
G1 X109.162 Y119.866 E.19073
G1 X109.947 Y118.339 E.05276
G1 X111.294 Y115.645 E.09252
G1 X111.971 Y114.366 E.04447
G1 X116.366 Y109.971 E.191
G1 X117.646 Y109.293 E.04448
G1 X121.865 Y107.162 E.14525
G1 X128 Y106.213 E.19075
G1 X129.43 Y106.438 E.04451
G1 X134.094 Y107.162 E.14502
G1 X135.621 Y107.947 E.05276
G1 X138.315 Y109.294 E.09252
G1 X139.594 Y109.971 E.04447
G1 X143.989 Y114.366 E.191
G1 X144.666 Y115.645 E.04447
G1 X146.013 Y118.339 E.09252
G1 X146.798 Y119.866 E.05276
G1 X147.523 Y124.533 E.14513
G1 X147.776 Y125.94 E.04394
; CHANGE_LAYER
; Z_HEIGHT: 24.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.523 Y127.428 E-.57322
G1 X147.448 Y127.913 E-.18678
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z24.4
G1 E.8 F2400
G1 F2400
G1 X147.521 Y127.44 E.045
G1 X146.798 Y132.095 E.14476
G1 X144.672 Y136.304 E.14487
G1 X143.989 Y137.594 E.04486
G1 X139.594 Y141.989 E.191
G1 X138.304 Y142.672 E.04485
G1 X134.094 Y144.798 E.1449
G1 X129.44 Y145.521 E.14473
G1 X128 Y145.787 E.045
G1 X126.52 Y145.521 E.04617
G1 X121.866 Y144.798 E.14474
G1 X117.656 Y142.672 E.1449
G1 X116.366 Y141.989 E.04485
G1 X111.971 Y137.594 E.19099
G1 X111.204 Y136.14 E.05052
G1 X109.162 Y132.095 E.13922
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X111.288 Y115.656 E.1449
G1 X111.971 Y114.366 E.04485
G1 X116.366 Y109.971 E.19099
G1 X117.82 Y109.204 E.05052
G1 X121.865 Y107.162 E.13922
G1 X128 Y106.213 E.19075
G1 X129.443 Y106.44 E.04489
G1 X134.094 Y107.162 E.14464
G1 X138.304 Y109.288 E.1449
G1 X139.594 Y109.971 E.04485
G1 X143.989 Y114.366 E.191
G1 X144.672 Y115.656 E.04485
G1 X146.798 Y119.866 E.1449
G1 X147.521 Y124.52 E.14474
G1 X147.776 Y125.94 E.04433
; CHANGE_LAYER
; Z_HEIGHT: 24.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.521 Y127.44 E-.57791
G1 X147.448 Y127.913 E-.18209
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z24.6
G1 E.8 F2400
G1 F2400
G1 X147.519 Y127.452 E.04538
G1 X146.798 Y132.095 E.14438
G1 X144.739 Y136.173 E.14037
G1 X143.989 Y137.594 E.04937
G1 X139.594 Y141.989 E.19099
G1 X138.293 Y142.678 E.04523
G1 X134.094 Y144.798 E.14453
G1 X129.585 Y145.497 E.14021
G1 X128 Y145.787 E.04952
G1 X126.375 Y145.497 E.05072
G1 X121.866 Y144.798 E.1402
G1 X117.667 Y142.678 E.14453
G1 X116.366 Y141.989 E.04523
G1 X111.971 Y137.594 E.19099
G1 X111.221 Y136.173 E.04937
G1 X109.162 Y132.095 E.14037
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.866 E.19073
G1 X111.282 Y115.667 E.14453
G1 X111.971 Y114.366 E.04523
G1 X116.366 Y109.971 E.19099
G1 X117.787 Y109.221 E.04937
G1 X121.865 Y107.162 E.14037
G1 X128 Y106.213 E.19075
G1 X129.455 Y106.442 E.04526
G1 X134.094 Y107.162 E.14427
G1 X138.293 Y109.282 E.14453
G1 X139.594 Y109.971 E.04523
G1 X143.989 Y114.366 E.191
G1 X144.678 Y115.667 E.04523
G1 X146.798 Y119.866 E.14453
G1 X147.519 Y124.508 E.14435
G1 X147.776 Y125.94 E.04472
; CHANGE_LAYER
; Z_HEIGHT: 24.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.519 Y127.452 E-.5826
G1 X147.447 Y127.913 E-.1774
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 124/500
; update layer progress
M73 L124
M991 S0 P123 ;notify layer change
G17
M73 P42 R25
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z24.8
G1 E.8 F2400
G1 F2400
G1 X147.517 Y127.464 E.04576
G1 X146.798 Y132.095 E.144
G1 X144.722 Y136.207 E.14152
G1 X143.989 Y137.594 E.04822
G1 X139.594 Y141.989 E.191
G1 X138.282 Y142.684 E.04561
G1 X134.095 Y144.798 E.14412
G1 X129.548 Y145.503 E.14139
G1 X128 Y145.787 E.04836
G1 X126.495 Y145.517 E.04696
G1 X121.865 Y144.798 E.14399
G1 X117.678 Y142.684 E.14412
G1 X116.366 Y141.989 E.04561
G1 X111.971 Y137.594 E.191
G1 X111.238 Y136.207 E.04822
G1 X109.162 Y132.095 E.14152
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.276 Y115.678 E.14412
G1 X111.971 Y114.366 E.04561
G1 X116.366 Y109.971 E.191
G1 X117.753 Y109.238 E.04822
G1 X121.865 Y107.162 E.14152
G1 X128 Y106.213 E.19075
G1 X129.467 Y106.444 E.04564
G1 X134.095 Y107.162 E.14391
G1 X138.282 Y109.276 E.14412
G1 X139.594 Y109.971 E.04561
G1 X143.989 Y114.366 E.191
G1 X144.684 Y115.678 E.04561
G1 X146.798 Y119.865 E.14412
G1 X147.517 Y124.495 E.14398
G1 X147.776 Y125.94 E.04511
; CHANGE_LAYER
; Z_HEIGHT: 25
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.517 Y127.464 E-.5873
G1 X147.447 Y127.913 E-.1727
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z25
G1 E.8 F2400
G1 F2400
G1 X147.515 Y127.476 E.04614
G1 X146.798 Y132.095 E.14362
G1 X144.69 Y136.271 E.14373
G1 X143.989 Y137.594 E.046
G1 X139.594 Y141.989 E.191
G1 X138.271 Y142.69 E.04599
G1 X134.095 Y144.798 E.14374
G1 X129.511 Y145.509 E.14255
G1 X128 Y145.787 E.04721
G1 X126.449 Y145.509 E.04841
G1 X121.865 Y144.798 E.14253
G1 X117.689 Y142.69 E.14374
G1 X116.366 Y141.989 E.04599
G1 X111.971 Y137.594 E.191
G1 X111.255 Y136.241 E.04704
G1 X109.162 Y132.095 E.1427
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.27 Y115.689 E.14374
G1 X111.971 Y114.366 E.04599
G1 X116.366 Y109.971 E.191
G1 X117.689 Y109.27 E.046
G1 X121.865 Y107.162 E.14373
G1 X128 Y106.213 E.19075
G1 X129.479 Y106.446 E.04602
G1 X134.095 Y107.162 E.14353
G1 X138.271 Y109.27 E.14374
G1 X139.594 Y109.971 E.04599
G1 X143.989 Y114.366 E.191
G1 X144.69 Y115.689 E.04599
G1 X146.798 Y119.865 E.14374
G1 X147.514 Y124.483 E.1436
G1 X147.776 Y125.94 E.0455
; CHANGE_LAYER
; Z_HEIGHT: 25.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.515 Y127.476 E-.59199
G1 X147.447 Y127.913 E-.16801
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z25.2
G1 E.8 F2400
G1 F2400
G1 X147.512 Y127.489 E.04654
G1 X146.798 Y132.095 E.14322
G1 X144.695 Y136.26 E.14337
G1 X143.989 Y137.594 E.04636
G1 X142.889 Y138.694 E.04781
G1 X139.594 Y141.989 E.14319
G1 X138.26 Y142.695 E.04636
G1 X134.095 Y144.798 E.14337
G1 X129.489 Y145.512 E.14324
G1 X128 Y145.787 E.04652
G1 X126.471 Y145.512 E.04771
G1 X121.865 Y144.798 E.14323
G1 X117.7 Y142.695 E.14337
G1 X116.366 Y141.989 E.04636
G1 X115.266 Y140.889 E.04781
G1 X111.971 Y137.594 E.14319
G1 X111.265 Y136.26 E.04636
G1 X109.162 Y132.095 E.14337
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.265 Y115.7 E.14337
G1 X111.971 Y114.366 E.04636
G1 X116.366 Y109.971 E.191
G1 X117.7 Y109.265 E.04636
G1 X121.865 Y107.162 E.14337
G1 X128 Y106.213 E.19075
G1 X129.484 Y106.447 E.04617
G1 X134.095 Y107.162 E.14338
G1 X138.26 Y109.265 E.14337
G1 X139.594 Y109.971 E.04636
G1 X143.989 Y114.366 E.191
G1 X144.695 Y115.7 E.04636
G1 X146.798 Y119.865 E.14337
G1 X147.512 Y124.471 E.14323
G1 X147.776 Y125.94 E.04587
; CHANGE_LAYER
; Z_HEIGHT: 25.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.512 Y127.489 E-.59689
G1 X147.446 Y127.913 E-.16311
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z25.4
G1 E.8 F2400
G1 F2400
G1 X147.51 Y127.501 E.04692
G1 X146.798 Y132.095 E.14284
G1 X144.701 Y136.249 E.14297
G1 X143.989 Y137.594 E.04676
G1 X142.88 Y138.703 E.04819
G1 X139.594 Y141.989 E.14281
G1 X138.249 Y142.701 E.04675
G1 X134.095 Y144.798 E.14298
G1 X129.501 Y145.51 E.14285
G1 X128 Y145.787 E.04691
G1 X126.459 Y145.51 E.0481
G1 X121.865 Y144.798 E.14284
G1 X117.711 Y142.701 E.14298
G1 X116.366 Y141.989 E.04675
G1 X115.257 Y140.88 E.04819
G1 X111.971 Y137.594 E.14281
G1 X111.259 Y136.249 E.04676
G1 X109.162 Y132.095 E.14297
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.259 Y115.711 E.14297
G1 X111.971 Y114.366 E.04676
G1 X116.366 Y109.971 E.191
G1 X117.711 Y109.259 E.04675
G1 X121.865 Y107.162 E.14298
G1 X128 Y106.213 E.19075
G1 X129.472 Y106.445 E.04579
G1 X134.095 Y107.162 E.14376
G1 X138.249 Y109.259 E.14298
G1 X139.594 Y109.971 E.04675
G1 X143.989 Y114.366 E.191
G1 X144.701 Y115.711 E.04676
G1 X146.798 Y119.865 E.14297
G1 X147.51 Y124.459 E.14284
G1 X147.776 Y125.94 E.04626
; CHANGE_LAYER
; Z_HEIGHT: 25.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.51 Y127.501 E-.6017
G1 X147.446 Y127.913 E-.1583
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z25.6
G1 E.8 F2400
G1 F2400
G1 X147.508 Y127.514 E.04731
G1 X146.798 Y132.095 E.14245
G1 X144.707 Y136.238 E.1426
G1 X143.989 Y137.594 E.04713
G1 X142.872 Y138.712 E.04857
M73 P43 R25
G1 X139.594 Y141.989 E.14243
G1 X138.238 Y142.707 E.04713
G1 X134.095 Y144.798 E.1426
G1 X129.514 Y145.508 E.14245
G1 X128 Y145.787 E.04731
G1 X126.446 Y145.508 E.04849
G1 X121.865 Y144.798 E.14245
G1 X117.722 Y142.707 E.1426
G1 X116.366 Y141.989 E.04713
G1 X115.248 Y140.872 E.04857
G1 X111.971 Y137.594 E.14242
G1 X111.253 Y136.238 E.04713
G1 X109.162 Y132.095 E.1426
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.253 Y115.722 E.1426
G1 X111.971 Y114.366 E.04713
G1 X116.366 Y109.971 E.191
G1 X117.722 Y109.253 E.04713
G1 X121.865 Y107.162 E.1426
G1 X128 Y106.213 E.19075
G1 X129.46 Y106.443 E.04542
G1 X134.095 Y107.162 E.14414
G1 X138.238 Y109.253 E.1426
G1 X139.594 Y109.971 E.04713
G1 X143.989 Y114.366 E.191
G1 X144.707 Y115.722 E.04713
G1 X146.798 Y119.865 E.1426
G1 X147.508 Y124.446 E.14243
G1 X147.776 Y125.94 E.04666
; CHANGE_LAYER
; Z_HEIGHT: 25.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.508 Y127.514 E-.60651
G1 X147.447 Y127.913 E-.15349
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z25.8
G1 E.8 F2400
G1 F2400
G1 X147.507 Y127.526 E.0477
G1 X146.798 Y132.095 E.14206
G1 X144.713 Y136.227 E.1422
G1 X143.989 Y137.594 E.04753
G1 X142.863 Y138.721 E.04896
G1 X139.594 Y141.989 E.14203
G1 X138.226 Y142.713 E.04753
G1 X134.095 Y144.798 E.1422
G1 X129.526 Y145.507 E.14206
G1 X128 Y145.787 E.0477
G1 X126.434 Y145.507 E.04888
G1 X121.865 Y144.798 E.14206
G1 X117.734 Y142.713 E.1422
G1 X116.366 Y141.989 E.04753
G1 X115.239 Y140.863 E.04897
G1 X111.971 Y137.594 E.14203
G1 X111.247 Y136.227 E.04753
G1 X109.162 Y132.095 E.1422
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.247 Y115.734 E.1422
G1 X111.971 Y114.366 E.04753
G1 X116.366 Y109.971 E.191
G1 X117.734 Y109.247 E.04753
G1 X121.865 Y107.162 E.1422
G1 X128 Y106.213 E.19075
G1 X129.447 Y106.441 E.04504
G1 X134.095 Y107.162 E.14452
G1 X138.226 Y109.247 E.1422
G1 X139.594 Y109.971 E.04753
G1 X143.989 Y114.366 E.191
G1 X144.713 Y115.734 E.04753
G1 X146.798 Y119.865 E.1422
G1 X147.506 Y124.433 E.14205
G1 X147.776 Y125.94 E.04705
; CHANGE_LAYER
; Z_HEIGHT: 26
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.507 Y127.526 E-.61131
G1 X147.447 Y127.913 E-.14869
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z26
G1 E.8 F2400
G1 F2400
G1 X147.505 Y127.539 E.04809
G1 X146.798 Y132.095 E.14167
G1 X144.718 Y136.216 E.14183
G1 X143.989 Y137.594 E.04791
G1 X142.854 Y138.73 E.04935
G1 X139.594 Y141.989 E.14165
G1 X138.216 Y142.718 E.0479
G1 X134.095 Y144.798 E.14183
G1 X129.539 Y145.505 E.14168
G1 X128 Y145.787 E.04808
G1 X126.421 Y145.505 E.04927
G1 X121.865 Y144.798 E.14167
G1 X117.744 Y142.718 E.14183
G1 X116.366 Y141.989 E.04791
G1 X115.23 Y140.854 E.04935
G1 X111.971 Y137.594 E.14164
G1 X111.242 Y136.216 E.0479
G1 X109.162 Y132.095 E.14183
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.242 Y115.744 E.14183
G1 X111.971 Y114.366 E.0479
G1 X116.366 Y109.971 E.191
G1 X117.744 Y109.242 E.0479
G1 X121.865 Y107.162 E.14183
G1 X128 Y106.213 E.19075
G1 X129.435 Y106.439 E.04466
G1 X134.095 Y107.162 E.1449
G1 X138.216 Y109.242 E.14183
G1 X139.594 Y109.971 E.0479
G1 X143.989 Y114.366 E.191
G1 X144.718 Y115.744 E.0479
G1 X146.798 Y119.865 E.14183
G1 X147.505 Y124.421 E.14167
G1 X147.776 Y125.94 E.04742
; CHANGE_LAYER
; Z_HEIGHT: 26.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.505 Y127.539 E-.61612
G1 X147.447 Y127.913 E-.14388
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z26.2
G1 E.8 F2400
G1 F2400
G1 X147.503 Y127.551 E.04848
G1 X146.798 Y132.095 E.14128
G1 X144.724 Y136.205 E.14144
G1 X143.989 Y137.594 E.04829
G1 X142.846 Y138.739 E.04973
G1 X139.594 Y141.989 E.14127
G1 X138.205 Y142.724 E.04829
G1 X134.095 Y144.798 E.14144
G1 X129.551 Y145.503 E.14129
G1 X128 Y145.787 E.04847
G1 X126.409 Y145.503 E.04966
G1 X121.865 Y144.798 E.14128
G1 X117.755 Y142.724 E.14144
G1 X116.366 Y141.989 E.04829
G1 X115.221 Y140.845 E.04973
G1 X111.971 Y137.594 E.14126
G1 X111.236 Y136.205 E.04829
G1 X109.162 Y132.095 E.14144
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.236 Y115.755 E.14144
G1 X111.971 Y114.366 E.04829
G1 X116.366 Y109.971 E.191
G1 X117.755 Y109.236 E.04829
G1 X121.865 Y107.162 E.14144
G1 X128 Y106.213 E.19075
G1 X129.423 Y106.437 E.04428
G1 X134.095 Y107.162 E.14528
G1 X138.205 Y109.236 E.14144
G1 X139.594 Y109.971 E.04829
G1 X143.989 Y114.366 E.191
G1 X144.724 Y115.755 E.04829
G1 X146.798 Y119.865 E.14144
G1 X147.503 Y124.409 E.14128
G1 X147.776 Y125.94 E.04781
; CHANGE_LAYER
; Z_HEIGHT: 26.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.503 Y127.551 E-.62093
G1 X147.447 Y127.913 E-.13907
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z26.4
G1 E.8 F2400
G1 F2400
G1 X147.501 Y127.564 E.04887
G1 X146.798 Y132.095 E.14089
G1 X144.73 Y136.193 E.14104
G1 X143.989 Y137.594 E.04869
G1 X142.837 Y138.748 E.05012
G1 X139.594 Y141.989 E.14087
G1 X138.193 Y142.73 E.04869
G1 X134.095 Y144.798 E.14104
G1 X129.564 Y145.501 E.1409
G1 X128 Y145.787 E.04885
G1 X126.396 Y145.501 E.05004
G1 X121.865 Y144.798 E.1409
G1 X117.767 Y142.73 E.14104
G1 X116.366 Y141.989 E.04869
G1 X115.212 Y140.837 E.05012
G1 X111.971 Y137.594 E.14087
G1 X111.23 Y136.193 E.04869
G1 X109.162 Y132.095 E.14104
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.23 Y115.767 E.14104
G1 X111.971 Y114.366 E.04869
G1 X116.366 Y109.971 E.19099
G1 X117.767 Y109.23 E.04869
G1 X121.865 Y107.162 E.14104
G1 X128 Y106.213 E.19075
G1 X129.411 Y106.435 E.0439
G1 X134.095 Y107.162 E.14565
G1 X138.193 Y109.23 E.14104
G1 X139.594 Y109.971 E.04869
G1 X143.989 Y114.366 E.19099
G1 X144.73 Y115.767 E.04869
G1 X146.798 Y119.865 E.14104
G1 X147.501 Y124.396 E.1409
G1 X147.776 Y125.94 E.0482
; CHANGE_LAYER
; Z_HEIGHT: 26.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.501 Y127.564 E-.62573
G1 X147.447 Y127.913 E-.13427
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z26.6
G1 E.8 F2400
G1 F2400
G1 X147.499 Y127.576 E.04925
G1 X146.798 Y132.095 E.1405
G1 X144.735 Y136.182 E.14066
G1 X143.989 Y137.594 E.04908
G1 X142.828 Y138.757 E.05049
G1 X139.594 Y141.989 E.1405
G1 X138.182 Y142.735 E.04908
G1 X134.095 Y144.798 E.14066
G1 X129.576 Y145.499 E.14052
G1 X128 Y145.787 E.04924
G1 X126.384 Y145.499 E.05043
G1 X121.865 Y144.798 E.14051
G1 X117.778 Y142.735 E.14066
G1 X116.366 Y141.989 E.04908
G1 X115.203 Y140.828 E.05049
G1 X111.971 Y137.594 E.1405
G1 X111.225 Y136.182 E.04908
G1 X109.162 Y132.095 E.14066
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.225 Y115.778 E.14066
G1 X111.971 Y114.366 E.04908
G1 X116.366 Y109.971 E.19099
G1 X117.778 Y109.225 E.04908
G1 X121.865 Y107.162 E.14066
G1 X128 Y106.213 E.19075
G1 X129.399 Y106.433 E.04352
G1 X134.095 Y107.162 E.14603
G1 X138.182 Y109.225 E.14066
G1 X139.594 Y109.971 E.04908
G1 X143.989 Y114.366 E.19099
G1 X144.735 Y115.778 E.04908
G1 X146.798 Y119.865 E.14066
G1 X147.499 Y124.384 E.14051
G1 X147.776 Y125.94 E.04859
; CHANGE_LAYER
; Z_HEIGHT: 26.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.499 Y127.576 E-.63054
G1 X147.447 Y127.913 E-.12946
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z26.8
G1 E.8 F2400
G1 F2400
G1 X147.497 Y127.589 E.04964
G1 X146.798 Y132.095 E.14012
G1 X144.741 Y136.171 E.14028
G1 X143.989 Y137.594 E.04946
G1 X142.82 Y138.766 E.05087
G1 X139.594 Y141.989 E.14012
G1 X138.171 Y142.741 E.04946
G1 X134.095 Y144.798 E.14028
G1 X129.589 Y145.497 E.14013
G1 X128 Y145.787 E.04963
G1 X126.371 Y145.497 E.05082
G1 X121.865 Y144.798 E.14012
G1 X117.789 Y142.741 E.14028
G1 X116.366 Y141.989 E.04946
G1 X115.194 Y140.82 E.05087
G1 X111.971 Y137.594 E.14012
G1 X111.219 Y136.171 E.04946
G1 X109.162 Y132.095 E.14028
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.219 Y115.789 E.14028
G1 X111.971 Y114.366 E.04946
G1 X116.366 Y109.971 E.19099
G1 X117.789 Y109.219 E.04946
G1 X121.865 Y107.162 E.14028
G1 X128 Y106.213 E.19075
G1 X129.387 Y106.432 E.04314
G1 X134.095 Y107.162 E.14641
G1 X138.171 Y109.219 E.14028
G1 X139.594 Y109.971 E.04946
G1 X143.989 Y114.366 E.19099
M73 P44 R25
G1 X144.741 Y115.789 E.04946
G1 X146.798 Y119.865 E.14028
G1 X147.497 Y124.371 E.14012
G1 X147.776 Y125.94 E.04898
; CHANGE_LAYER
; Z_HEIGHT: 27
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.497 Y127.589 E-.63534
G1 X147.447 Y127.913 E-.12466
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z27
G1 E.8 F2400
G1 F2400
G1 X147.495 Y127.601 E.05003
G1 X146.798 Y132.095 E.13973
G1 X144.747 Y136.16 E.1399
G1 X143.989 Y137.594 E.04984
G1 X142.811 Y138.775 E.05125
G1 X139.594 Y141.989 E.13974
G1 X138.16 Y142.747 E.04984
G1 X134.095 Y144.798 E.1399
G1 X129.601 Y145.495 E.13974
G1 X128 Y145.787 E.05002
G1 X126.359 Y145.495 E.05121
G1 X121.865 Y144.798 E.13973
G1 X117.8 Y142.747 E.1399
G1 X116.366 Y141.989 E.04984
G1 X115.185 Y140.811 E.05126
G1 X111.971 Y137.594 E.13972
G1 X111.213 Y136.16 E.04984
G1 X109.162 Y132.095 E.1399
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.213 Y115.8 E.1399
G1 X111.971 Y114.366 E.04984
G1 X116.366 Y109.971 E.19099
G1 X117.8 Y109.213 E.04984
G1 X121.865 Y107.162 E.1399
G1 X128 Y106.213 E.19075
G1 X129.374 Y106.43 E.04276
G1 X134.095 Y107.162 E.14679
G1 X138.16 Y109.213 E.1399
G1 X139.594 Y109.971 E.04984
G1 X143.989 Y114.366 E.19099
G1 X144.747 Y115.8 E.04984
G1 X146.798 Y119.865 E.1399
G1 X147.495 Y124.359 E.13973
G1 X147.776 Y125.94 E.04937
; CHANGE_LAYER
; Z_HEIGHT: 27.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.495 Y127.601 E-.64015
G1 X147.447 Y127.913 E-.11985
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z27.2
G1 E.8 F2400
G1 F2400
G1 X147.493 Y127.614 E.05042
G1 X146.798 Y132.095 E.13934
G1 X144.753 Y136.149 E.13951
G1 X143.989 Y137.594 E.05023
G1 X142.802 Y138.784 E.05165
G1 X139.594 Y141.989 E.13934
G1 X138.149 Y142.753 E.05022
G1 X134.095 Y144.798 E.13951
G1 X129.614 Y145.493 E.13935
G1 X128 Y145.787 E.05041
G1 X126.346 Y145.493 E.0516
G1 X121.865 Y144.798 E.13934
G1 X117.811 Y142.753 E.13951
G1 X116.366 Y141.989 E.05023
G1 X115.176 Y140.802 E.05165
G1 X111.971 Y137.594 E.13934
G1 X111.207 Y136.149 E.05022
G1 X109.162 Y132.095 E.13951
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.207 Y115.811 E.13951
G1 X111.971 Y114.366 E.05022
G1 X116.366 Y109.971 E.19099
G1 X117.811 Y109.207 E.05022
G1 X121.865 Y107.162 E.13951
G1 X128 Y106.213 E.19075
G1 X129.362 Y106.428 E.04239
G1 X134.095 Y107.162 E.14717
G1 X138.149 Y109.207 E.13951
G1 X139.594 Y109.971 E.05022
G1 X143.989 Y114.366 E.19099
G1 X144.753 Y115.811 E.05022
G1 X146.798 Y119.865 E.13951
G1 X147.493 Y124.346 E.13934
G1 X147.776 Y125.94 E.04975
; CHANGE_LAYER
; Z_HEIGHT: 27.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.493 Y127.614 E-.64496
G1 X147.447 Y127.913 E-.11504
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z27.4
G1 E.8 F2400
G1 F2400
G1 X147.491 Y127.626 E.05081
G1 X146.798 Y132.095 E.13895
G1 X144.758 Y136.137 E.13911
G1 X143.989 Y137.594 E.05063
G1 X142.794 Y138.793 E.052
G1 X139.594 Y141.989 E.13898
G1 X138.137 Y142.758 E.05062
G1 X134.095 Y144.798 E.13911
G1 X129.626 Y145.491 E.13896
G1 X128 Y145.787 E.0508
G1 X126.334 Y145.491 E.05199
G1 X121.865 Y144.798 E.13895
G1 X117.823 Y142.758 E.13911
G1 X116.366 Y141.989 E.05063
G1 X115.167 Y140.794 E.05201
G1 X111.971 Y137.594 E.13897
G1 X111.202 Y136.137 E.05062
G1 X109.162 Y132.095 E.13911
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.202 Y115.823 E.13911
G1 X111.971 Y114.366 E.05062
G1 X116.366 Y109.971 E.19099
G1 X117.823 Y109.202 E.05062
G1 X121.865 Y107.162 E.13911
G1 X128 Y106.213 E.19075
G1 X129.35 Y106.426 E.04201
G1 X134.095 Y107.162 E.14755
G1 X138.137 Y109.202 E.13911
G1 X139.594 Y109.971 E.05062
G1 X143.989 Y114.366 E.19099
G1 X144.758 Y115.823 E.05062
G1 X146.798 Y119.865 E.13911
G1 X147.491 Y124.334 E.13895
G1 X147.776 Y125.941 E.05014
; CHANGE_LAYER
; Z_HEIGHT: 27.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.491 Y127.626 E-.64976
G1 X147.447 Y127.913 E-.11024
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z27.6
G1 E.8 F2400
G1 F2400
G1 X147.489 Y127.639 E.0512
G1 X146.798 Y132.095 E.13856
G1 X144.764 Y136.126 E.13873
G1 X143.989 Y137.594 E.05101
G1 X142.785 Y138.801 E.05238
G1 X139.594 Y141.989 E.1386
G1 X138.126 Y142.764 E.05101
G1 X134.095 Y144.798 E.13873
G1 X129.639 Y145.489 E.13857
G1 X128 Y145.787 E.05119
G1 X126.321 Y145.489 E.05238
G1 X121.865 Y144.798 E.13857
G1 X117.834 Y142.764 E.13873
G1 X116.366 Y141.989 E.05101
G1 X115.158 Y140.785 E.0524
G1 X111.971 Y137.594 E.13859
G1 X111.196 Y136.126 E.05101
G1 X109.162 Y132.095 E.13873
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.196 Y115.834 E.13872
G1 X111.971 Y114.366 E.05101
G1 X116.366 Y109.971 E.19099
G1 X117.834 Y109.196 E.05101
G1 X121.865 Y107.162 E.13872
G1 X128 Y106.213 E.19075
G1 X129.338 Y106.424 E.04163
M73 P44 R24
G1 X134.095 Y107.162 E.14792
G1 X138.126 Y109.196 E.13873
G1 X139.594 Y109.971 E.05101
G1 X143.989 Y114.366 E.19099
G1 X144.764 Y115.834 E.05101
G1 X146.798 Y119.865 E.13873
G1 X147.489 Y124.321 E.13857
G1 X147.776 Y125.94 E.05053
; CHANGE_LAYER
; Z_HEIGHT: 27.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.489 Y127.639 E-.65457
G1 X147.447 Y127.913 E-.10543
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z27.8
G1 E.8 F2400
G1 F2400
G1 X147.487 Y127.651 E.05158
G1 X146.798 Y132.095 E.13817
G1 X144.77 Y136.114 E.13832
G1 X143.989 Y137.594 E.05142
G1 X142.777 Y138.81 E.05276
G1 X139.594 Y141.989 E.13822
G1 X138.114 Y142.77 E.05141
G1 X134.095 Y144.798 E.13832
G1 X129.651 Y145.487 E.13819
G1 X128 Y145.787 E.05157
G1 X126.309 Y145.487 E.05276
G1 X121.865 Y144.798 E.13818
G1 X117.846 Y142.77 E.13832
G1 X116.366 Y141.989 E.05142
G1 X115.15 Y140.777 E.05276
G1 X111.971 Y137.594 E.13822
G1 X111.19 Y136.114 E.05141
G1 X109.162 Y132.095 E.13833
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.19 Y115.846 E.13832
G1 X111.971 Y114.366 E.05141
G1 X116.366 Y109.971 E.19099
G1 X117.846 Y109.19 E.05141
G1 X121.865 Y107.162 E.13832
G1 X128 Y106.213 E.19075
G1 X129.326 Y106.422 E.04125
G1 X134.095 Y107.162 E.1483
G1 X138.114 Y109.19 E.13832
G1 X139.594 Y109.971 E.05141
G1 X143.989 Y114.366 E.19099
G1 X144.77 Y115.846 E.05141
G1 X146.798 Y119.865 E.13832
G1 X147.487 Y124.309 E.13818
G1 X147.776 Y125.94 E.05092
; CHANGE_LAYER
; Z_HEIGHT: 28
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.487 Y127.651 E-.65938
G1 X147.447 Y127.913 E-.10062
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z28
G1 E.8 F2400
G1 F2400
G1 X147.485 Y127.664 E.05197
G1 X146.798 Y132.095 E.13778
G1 X144.775 Y136.104 E.13797
G1 X143.989 Y137.594 E.05177
G1 X142.768 Y138.819 E.05315
G1 X139.594 Y141.989 E.13784
G1 X138.104 Y142.776 E.05177
G1 X134.095 Y144.798 E.13797
G1 X129.664 Y145.485 E.1378
G1 X128 Y145.787 E.05196
G1 X126.296 Y145.485 E.05315
G1 X121.865 Y144.798 E.13779
G1 X117.856 Y142.776 E.13797
G1 X116.366 Y141.989 E.05177
G1 X115.14 Y140.768 E.05316
G1 X111.971 Y137.594 E.13782
G1 X111.184 Y136.104 E.05177
G1 X109.162 Y132.095 E.13797
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.184 Y115.856 E.13797
G1 X111.971 Y114.366 E.05177
G1 X116.366 Y109.971 E.19099
G1 X117.856 Y109.185 E.05177
G1 X121.865 Y107.162 E.13797
G1 X128 Y106.213 E.19075
G1 X129.314 Y106.42 E.04087
G1 X134.095 Y107.162 E.14868
G1 X138.104 Y109.185 E.13797
G1 X139.594 Y109.971 E.05177
G1 X143.989 Y114.366 E.19099
G1 X144.775 Y115.856 E.05177
G1 X146.798 Y119.865 E.13797
G1 X147.485 Y124.296 E.13779
G1 X147.776 Y125.94 E.05131
; CHANGE_LAYER
; Z_HEIGHT: 28.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.485 Y127.664 E-.66418
G1 X147.447 Y127.913 E-.09582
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z28.2
G1 E.8 F2400
G1 F2400
G1 X147.483 Y127.676 E.05236
G1 X146.798 Y132.095 E.1374
G1 X144.781 Y136.093 E.13757
G1 X143.989 Y137.594 E.05217
G1 X142.759 Y138.829 E.05355
G1 X139.594 Y141.989 E.13744
G1 X138.093 Y142.781 E.05216
G1 X134.095 Y144.798 E.13757
G1 X129.676 Y145.484 E.13741
G1 X128 Y145.787 E.05235
G1 X126.284 Y145.484 E.05354
G1 X121.865 Y144.798 E.1374
G1 X117.867 Y142.781 E.13757
G1 X116.366 Y141.989 E.05217
G1 X115.131 Y140.759 E.05355
G1 X111.971 Y137.594 E.13744
G1 X111.179 Y136.093 E.05216
G1 X109.162 Y132.095 E.13758
M73 P45 R24
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.179 Y115.867 E.13757
G1 X111.971 Y114.366 E.05216
G1 X116.366 Y109.971 E.19099
G1 X117.867 Y109.179 E.05216
G1 X121.865 Y107.162 E.13757
G1 X128 Y106.213 E.19075
G1 X129.301 Y106.418 E.04049
G1 X134.095 Y107.162 E.14906
G1 X138.093 Y109.179 E.13757
G1 X139.594 Y109.971 E.05216
G1 X143.989 Y114.366 E.19099
G1 X144.781 Y115.867 E.05216
G1 X146.798 Y119.865 E.13757
G1 X147.483 Y124.284 E.1374
G1 X147.776 Y125.941 E.0517
; CHANGE_LAYER
; Z_HEIGHT: 28.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.483 Y127.676 E-.66898
G1 X147.447 Y127.913 E-.09102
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z28.4
G1 E.8 F2400
G1 F2400
G1 X147.482 Y127.689 E.05275
G1 X146.798 Y132.095 E.13701
G1 X144.787 Y136.081 E.13717
G1 X143.989 Y137.594 E.05257
G1 X142.751 Y138.837 E.05391
G1 X139.594 Y141.989 E.13707
G1 X138.081 Y142.787 E.05256
G1 X134.095 Y144.798 E.13717
G1 X129.689 Y145.482 E.13702
G1 X128 Y145.787 E.05274
G1 X126.271 Y145.482 E.05393
G1 X121.865 Y144.798 E.13701
G1 X117.879 Y142.787 E.13717
G1 X116.366 Y141.989 E.05257
G1 X115.123 Y140.751 E.05391
G1 X111.971 Y137.594 E.13707
G1 X111.173 Y136.081 E.05256
G1 X109.162 Y132.095 E.13718
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.173 Y115.879 E.13717
G1 X111.971 Y114.366 E.05256
G1 X116.366 Y109.971 E.19099
G1 X117.879 Y109.173 E.05256
G1 X121.865 Y107.162 E.13717
G1 X128 Y106.213 E.19075
G1 X129.289 Y106.416 E.04012
G1 X134.095 Y107.162 E.14944
G1 X138.081 Y109.173 E.13717
G1 X139.594 Y109.971 E.05256
G1 X143.989 Y114.366 E.19099
G1 X144.787 Y115.879 E.05256
G1 X146.798 Y119.865 E.13717
G1 X147.482 Y124.271 E.13701
G1 X147.776 Y125.941 E.05209
; CHANGE_LAYER
; Z_HEIGHT: 28.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.482 Y127.689 E-.67379
G1 X147.447 Y127.913 E-.08621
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z28.6
G1 E.8 F2400
G1 F2400
G1 X147.48 Y127.701 E.05314
G1 X146.798 Y132.095 E.13662
G1 X144.793 Y136.07 E.13679
G1 X143.989 Y137.594 E.05296
G1 X142.742 Y138.846 E.05429
G1 X139.594 Y141.989 E.13669
G1 X138.07 Y142.793 E.05295
G1 X134.095 Y144.798 E.13679
G1 X129.701 Y145.48 E.13663
G1 X128 Y145.787 E.05313
G1 X126.259 Y145.48 E.05432
G1 X121.865 Y144.798 E.13662
G1 X117.89 Y142.793 E.13679
G1 X116.366 Y141.989 E.05296
G1 X115.113 Y140.742 E.05431
G1 X111.971 Y137.594 E.13667
G1 X111.167 Y136.07 E.05295
G1 X109.162 Y132.095 E.13679
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.167 Y115.89 E.13679
G1 X111.971 Y114.366 E.05295
G1 X116.366 Y109.971 E.19099
G1 X117.89 Y109.167 E.05295
G1 X121.865 Y107.162 E.13679
G1 X128 Y106.213 E.19075
G1 X129.277 Y106.414 E.03974
G1 X134.095 Y107.162 E.14982
G1 X138.07 Y109.167 E.13679
G1 X139.594 Y109.971 E.05295
G1 X143.989 Y114.366 E.19099
G1 X144.793 Y115.89 E.05295
G1 X146.798 Y119.865 E.13679
G1 X147.48 Y124.259 E.13662
G1 X147.776 Y125.94 E.05247
; CHANGE_LAYER
; Z_HEIGHT: 28.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.48 Y127.701 E-.6786
G1 X147.447 Y127.913 E-.0814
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z28.8
G1 E.8 F2400
G1 F2400
G1 X147.478 Y127.714 E.05353
G1 X146.798 Y132.095 E.13623
G1 X144.799 Y136.059 E.1364
G1 X143.989 Y137.594 E.05334
G1 X142.734 Y138.855 E.05467
G1 X139.594 Y141.989 E.13631
G1 X138.059 Y142.799 E.05334
G1 X134.095 Y144.798 E.1364
G1 X129.714 Y145.478 E.13624
G1 X128 Y145.787 E.05351
G1 X126.246 Y145.478 E.05471
G1 X121.865 Y144.798 E.13624
G1 X117.901 Y142.799 E.1364
G1 X116.366 Y141.989 E.05334
G1 X115.104 Y140.733 E.05469
G1 X111.971 Y137.594 E.13629
G1 X111.161 Y136.059 E.05334
G1 X109.162 Y132.095 E.1364
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.161 Y115.901 E.1364
G1 X111.971 Y114.366 E.05333
G1 X116.366 Y109.971 E.19099
G1 X117.901 Y109.161 E.05333
G1 X121.865 Y107.162 E.1364
G1 X128 Y106.213 E.19075
G1 X129.265 Y106.412 E.03936
G1 X134.095 Y107.162 E.15019
G1 X138.059 Y109.161 E.1364
G1 X139.594 Y109.971 E.05333
G1 X143.989 Y114.366 E.19099
G1 X144.799 Y115.901 E.05333
G1 X146.798 Y119.865 E.1364
G1 X147.478 Y124.246 E.13624
G1 X147.776 Y125.941 E.05286
; CHANGE_LAYER
; Z_HEIGHT: 29
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.478 Y127.714 E-.68339
G1 X147.447 Y127.913 E-.07661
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z29
G1 E.8 F2400
G1 F2400
G1 X147.476 Y127.726 E.05392
G1 X146.798 Y132.095 E.13584
G1 X144.804 Y136.048 E.13603
G1 X143.989 Y137.594 E.05371
G1 X142.725 Y138.864 E.05505
G1 X139.594 Y141.989 E.13592
G1 X138.048 Y142.804 E.05371
G1 X134.095 Y144.798 E.13603
G1 X129.726 Y145.476 E.13585
G1 X128 Y145.787 E.0539
G1 X126.234 Y145.476 E.05509
G1 X121.865 Y144.798 E.13585
G1 X117.912 Y142.804 E.13603
G1 X116.366 Y141.989 E.05371
G1 X115.095 Y140.725 E.05507
G1 X111.971 Y137.594 E.1359
G1 X111.156 Y136.048 E.05371
G1 X109.162 Y132.095 E.13603
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.156 Y115.912 E.13603
G1 X111.971 Y114.366 E.05371
G1 X116.366 Y109.971 E.19099
G1 X117.912 Y109.156 E.05371
G1 X121.865 Y107.162 E.13603
G1 X128 Y106.213 E.19075
G1 X129.253 Y106.41 E.03898
G1 X134.095 Y107.162 E.15057
G1 X138.048 Y109.156 E.13603
G1 X139.594 Y109.971 E.05371
G1 X143.989 Y114.366 E.19099
G1 X144.804 Y115.912 E.05371
G1 X146.798 Y119.865 E.13603
G1 X147.476 Y124.234 E.13585
G1 X147.776 Y125.94 E.05325
; CHANGE_LAYER
; Z_HEIGHT: 29.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.476 Y127.726 E-.68821
G1 X147.447 Y127.913 E-.07179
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z29.2
G1 E.8 F2400
G1 F2400
G1 X147.474 Y127.739 E.0543
G1 X146.798 Y132.095 E.13545
G1 X144.81 Y136.036 E.13563
G1 X143.989 Y137.594 E.05412
G1 X142.716 Y138.873 E.05544
G1 X139.594 Y141.989 E.13554
G1 X138.036 Y142.81 E.05411
G1 X134.095 Y144.798 E.13563
G1 X129.739 Y145.474 E.13547
G1 X128 Y145.787 E.05429
G1 X126.221 Y145.474 E.05548
G1 X121.865 Y144.798 E.13546
G1 X117.924 Y142.81 E.13563
G1 X116.366 Y141.989 E.05412
G1 X115.086 Y140.716 E.05546
G1 X111.971 Y137.594 E.13552
G1 X111.15 Y136.036 E.05411
G1 X109.162 Y132.095 E.13563
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.15 Y115.924 E.13563
G1 X111.971 Y114.366 E.05411
G1 X116.366 Y109.971 E.19099
G1 X117.924 Y109.15 E.05411
G1 X121.865 Y107.162 E.13563
G1 X128 Y106.213 E.19075
G1 X129.241 Y106.408 E.0386
G1 X134.095 Y107.162 E.15095
G1 X138.036 Y109.15 E.13563
G1 X139.594 Y109.971 E.05411
G1 X143.989 Y114.366 E.19099
G1 X144.81 Y115.924 E.05411
G1 X146.798 Y119.865 E.13563
G1 X147.474 Y124.221 E.13546
G1 X147.776 Y125.94 E.05364
; CHANGE_LAYER
; Z_HEIGHT: 29.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.474 Y127.739 E-.69302
G1 X147.447 Y127.913 E-.06698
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z29.4
G1 E.8 F2400
G1 F2400
G1 X147.472 Y127.751 E.05469
G1 X146.798 Y132.095 E.13507
G1 X144.816 Y136.025 E.13525
G1 X143.989 Y137.594 E.05449
G1 X142.708 Y138.882 E.05582
G1 X139.594 Y141.989 E.13516
G1 X138.025 Y142.816 E.05449
G1 X134.095 Y144.798 E.13525
G1 X129.751 Y145.472 E.13508
G1 X128 Y145.787 E.05468
G1 X126.209 Y145.472 E.05587
G1 X121.865 Y144.798 E.13507
G1 X117.935 Y142.816 E.13525
G1 X116.366 Y141.989 E.05449
G1 X115.077 Y140.707 E.05584
G1 X111.971 Y137.594 E.13514
G1 X111.144 Y136.025 E.05449
G1 X109.162 Y132.095 E.13525
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.144 Y115.935 E.13525
G1 X111.971 Y114.366 E.05449
G1 X116.366 Y109.971 E.19099
G1 X117.935 Y109.144 E.05449
G1 X121.865 Y107.162 E.13525
G1 X128 Y106.213 E.19075
G1 X129.228 Y106.407 E.03823
G1 X134.095 Y107.162 E.15133
G1 X138.025 Y109.144 E.13525
G1 X139.594 Y109.971 E.05449
G1 X143.989 Y114.366 E.19099
G1 X144.816 Y115.935 E.05449
G1 X146.798 Y119.865 E.13525
G1 X147.472 Y124.209 E.13507
G1 X147.776 Y125.941 E.05403
; CHANGE_LAYER
; Z_HEIGHT: 29.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.472 Y127.751 E-.69782
G1 X147.447 Y127.913 E-.06218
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
; OBJECT_ID: 420
M73 P46 R24
G1 X147.787 Y126
G1 Z29.6
G1 E.8 F2400
G1 F2400
G1 X147.47 Y127.764 E.05508
G1 X146.798 Y132.095 E.13468
G1 X144.822 Y136.014 E.13486
G1 X143.989 Y137.594 E.05488
G1 X142.699 Y138.891 E.0562
G1 X139.594 Y141.989 E.13478
G1 X138.014 Y142.822 E.05488
G1 X134.095 Y144.798 E.13486
G1 X129.764 Y145.47 E.13469
G1 X128 Y145.787 E.05507
G1 X126.196 Y145.47 E.05626
G1 X121.865 Y144.798 E.13468
G1 X117.946 Y142.822 E.13486
G1 X116.366 Y141.989 E.05488
G1 X115.068 Y140.699 E.05622
G1 X111.971 Y137.594 E.13475
G1 X111.138 Y136.014 E.05488
G1 X109.162 Y132.095 E.13487
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.138 Y115.946 E.13486
G1 X111.971 Y114.366 E.05487
G1 X116.366 Y109.971 E.19099
G1 X117.946 Y109.138 E.05487
G1 X121.865 Y107.162 E.13486
G1 X128 Y106.213 E.19075
G1 X129.216 Y106.405 E.03785
G1 X134.095 Y107.162 E.15171
G1 X138.014 Y109.138 E.13486
G1 X139.594 Y109.971 E.05487
G1 X143.989 Y114.366 E.19099
G1 X144.822 Y115.946 E.05487
G1 X146.798 Y119.865 E.13486
G1 X147.47 Y124.196 E.13468
G1 X147.776 Y125.941 E.05442
; CHANGE_LAYER
; Z_HEIGHT: 29.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.47 Y127.764 E-.70262
G1 X147.447 Y127.913 E-.05738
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z29.8
G1 E.8 F2400
G1 F2400
G1 X147.468 Y127.776 E.05547
G1 X146.798 Y132.095 E.13429
G1 X144.828 Y136.003 E.13446
G1 X143.989 Y137.594 E.05528
G1 X142.691 Y138.9 E.05658
G1 X139.594 Y141.989 E.13439
G1 X138.003 Y142.828 E.05528
G1 X134.095 Y144.798 E.13446
G1 X129.776 Y145.468 E.1343
G1 X128 Y145.787 E.05546
G1 X126.184 Y145.468 E.05665
G1 X121.865 Y144.798 E.13429
G1 X117.957 Y142.828 E.13446
G1 X116.366 Y141.989 E.05528
G1 X115.059 Y140.69 E.05661
G1 X111.971 Y137.594 E.13437
G1 X111.132 Y136.003 E.05528
G1 X109.162 Y132.095 E.13446
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.132 Y115.957 E.13446
G1 X111.971 Y114.366 E.05527
G1 X116.366 Y109.971 E.19099
G1 X117.957 Y109.132 E.05527
G1 X121.865 Y107.162 E.13446
G1 X128 Y106.213 E.19075
G1 X129.204 Y106.403 E.03747
G1 X134.095 Y107.162 E.15209
G1 X138.003 Y109.132 E.13446
G1 X139.594 Y109.971 E.05527
G1 X143.989 Y114.366 E.19099
G1 X144.828 Y115.957 E.05527
G1 X146.798 Y119.865 E.13446
G1 X147.468 Y124.184 E.13429
G1 X147.776 Y125.941 E.05481
; CHANGE_LAYER
; Z_HEIGHT: 30
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.468 Y127.776 E-.70742
G1 X147.447 Y127.913 E-.05258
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z30
G1 E.8 F2400
G1 F2400
G1 X147.466 Y127.789 E.05586
G1 X146.798 Y132.095 E.1339
G1 X144.833 Y135.992 E.1341
G1 X143.989 Y137.594 E.05565
G1 X142.681 Y138.91 E.05699
G1 X139.594 Y141.989 E.13398
G1 X137.992 Y142.833 E.05564
G1 X134.095 Y144.798 E.1341
G1 X129.789 Y145.466 E.13391
G1 X128 Y145.787 E.05585
G1 X126.171 Y145.466 E.05704
G1 X121.865 Y144.798 E.1339
G1 X117.968 Y142.833 E.1341
G1 X116.366 Y141.989 E.05565
G1 X115.05 Y140.681 E.05699
G1 X111.971 Y137.594 E.13398
G1 X111.127 Y135.992 E.05564
G1 X109.162 Y132.095 E.1341
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.127 Y115.968 E.1341
G1 X111.971 Y114.366 E.05564
G1 X116.366 Y109.971 E.19099
G1 X117.968 Y109.127 E.05564
G1 X121.865 Y107.162 E.1341
G1 X128 Y106.213 E.19075
G1 X129.192 Y106.401 E.03709
G1 X134.095 Y107.162 E.15246
G1 X137.992 Y109.127 E.1341
G1 X139.594 Y109.971 E.05564
G1 X143.989 Y114.366 E.19099
G1 X144.833 Y115.968 E.05564
G1 X146.798 Y119.865 E.1341
G1 X147.466 Y124.171 E.1339
G1 X147.776 Y125.941 E.05519
; CHANGE_LAYER
; Z_HEIGHT: 30.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.466 Y127.789 E-.71223
G1 X147.447 Y127.913 E-.04777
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z30.2
G1 E.8 F2400
G1 F2400
G1 X147.464 Y127.801 E.05625
G1 X146.798 Y132.095 E.13351
G1 X144.839 Y135.98 E.1337
G1 X143.989 Y137.594 E.05605
G1 X142.673 Y138.918 E.05737
G1 X139.594 Y141.989 E.1336
G1 X137.98 Y142.839 E.05604
G1 X134.095 Y144.798 E.1337
G1 X129.801 Y145.464 E.13352
G1 X128 Y145.787 E.05623
G1 X126.159 Y145.464 E.05743
G1 X121.865 Y144.798 E.13352
G1 X117.98 Y142.839 E.1337
G1 X116.366 Y141.989 E.05605
G1 X115.042 Y140.673 E.05737
G1 X111.971 Y137.594 E.1336
G1 X111.121 Y135.98 E.05604
G1 X109.162 Y132.095 E.1337
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.121 Y115.98 E.1337
G1 X111.971 Y114.366 E.05604
G1 X116.366 Y109.971 E.19098
G1 X117.98 Y109.121 E.05604
G1 X121.865 Y107.162 E.1337
G1 X128 Y106.213 E.19075
G1 X129.18 Y106.399 E.03671
G1 X134.095 Y107.162 E.15284
G1 X137.98 Y109.121 E.1337
G1 X139.594 Y109.971 E.05604
G1 X143.989 Y114.366 E.19098
G1 X144.839 Y115.98 E.05604
G1 X146.798 Y119.865 E.1337
G1 X147.464 Y124.159 E.13352
G1 X147.776 Y125.941 E.05558
; CHANGE_LAYER
; Z_HEIGHT: 30.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.464 Y127.801 E-.71703
G1 X147.447 Y127.913 E-.04297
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z30.4
G1 E.8 F2400
G1 F2400
G1 X147.462 Y127.814 E.05663
G1 X146.798 Y132.095 E.13312
G1 X144.845 Y135.969 E.13331
G1 X143.989 Y137.594 E.05644
G1 X142.665 Y138.927 E.05772
G1 X139.594 Y141.989 E.13325
G1 X137.969 Y142.845 E.05643
G1 X134.095 Y144.798 E.13331
G1 X129.814 Y145.462 E.13313
G1 X128 Y145.787 E.05662
G1 X126.146 Y145.462 E.05781
G1 X121.865 Y144.798 E.13313
G1 X117.991 Y142.845 E.13331
G1 X116.366 Y141.989 E.05644
G1 X115.033 Y140.664 E.05775
G1 X111.971 Y137.594 E.13322
G1 X111.115 Y135.969 E.05643
G1 X109.162 Y132.095 E.13331
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.115 Y115.991 E.13331
G1 X111.971 Y114.366 E.05643
G1 X116.366 Y109.971 E.19098
G1 X117.991 Y109.115 E.05643
G1 X121.865 Y107.162 E.13331
G1 X128 Y106.213 E.19075
G1 X129.168 Y106.397 E.03633
G1 X134.095 Y107.162 E.15322
G1 X137.969 Y109.115 E.13331
G1 X139.594 Y109.971 E.05643
G1 X143.989 Y114.366 E.19098
G1 X144.845 Y115.991 E.05643
G1 X146.798 Y119.865 E.13331
G1 X147.462 Y124.146 E.13313
G1 X147.776 Y125.941 E.05597
; CHANGE_LAYER
; Z_HEIGHT: 30.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.462 Y127.814 E-.72184
G1 X147.447 Y127.913 E-.03816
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z30.6
G1 E.8 F2400
G1 F2400
G1 X147.46 Y127.826 E.05702
G1 X146.798 Y132.095 E.13273
G1 X144.851 Y135.958 E.13292
G1 X143.989 Y137.594 E.05682
G1 X142.656 Y138.936 E.05811
G1 X139.594 Y141.989 E.13286
G1 X137.958 Y142.851 E.05682
G1 X134.095 Y144.798 E.13292
G1 X129.826 Y145.46 E.13275
G1 X128 Y145.787 E.05701
G1 X126.134 Y145.46 E.0582
G1 X121.865 Y144.798 E.13274
G1 X118.002 Y142.851 E.13292
G1 X116.366 Y141.989 E.05682
G1 X115.024 Y140.656 E.05811
G1 X111.971 Y137.594 E.13286
G1 X111.109 Y135.958 E.05682
M73 P46 R23
G1 X109.162 Y132.095 E.13293
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.109 Y116.002 E.13292
G1 X111.971 Y114.366 E.05681
G1 X116.366 Y109.971 E.19098
G1 X118.002 Y109.109 E.05681
G1 X121.865 Y107.162 E.13292
G1 X128 Y106.213 E.19075
G1 X129.155 Y106.395 E.03596
G1 X134.095 Y107.162 E.1536
G1 X137.958 Y109.109 E.13292
G1 X139.594 Y109.971 E.05681
G1 X143.989 Y114.366 E.19098
G1 X144.851 Y116.002 E.05681
G1 X146.798 Y119.865 E.13292
G1 X147.46 Y124.134 E.13274
G1 X147.776 Y125.941 E.05636
; CHANGE_LAYER
; Z_HEIGHT: 30.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.46 Y127.826 E-.72664
G1 X147.447 Y127.913 E-.03336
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z30.8
G1 E.8 F2400
G1 F2400
G1 X147.458 Y127.839 E.05741
G1 X146.798 Y132.095 E.13235
G1 X144.856 Y135.947 E.13255
G1 X143.989 Y137.594 E.0572
G1 X142.647 Y138.945 E.05849
G1 X139.594 Y141.989 E.13248
G1 X137.947 Y142.856 E.0572
G1 X134.095 Y144.798 E.13255
G1 X129.839 Y145.459 E.13236
G1 X128 Y145.787 E.0574
G1 X126.121 Y145.459 E.05859
G1 X121.865 Y144.798 E.13235
G1 X118.013 Y142.856 E.13255
G1 X116.366 Y141.989 E.0572
G1 X115.015 Y140.647 E.05852
G1 X111.971 Y137.594 E.13245
G1 X111.104 Y135.947 E.0572
G1 X109.162 Y132.095 E.13255
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.104 Y116.013 E.13255
G1 X111.971 Y114.366 E.05719
G1 X116.366 Y109.971 E.19098
G1 X118.013 Y109.104 E.05719
G1 X121.865 Y107.162 E.13255
G1 X128 Y106.213 E.19075
G1 X129.143 Y106.393 E.03558
M73 P47 R23
G1 X134.095 Y107.162 E.15398
G1 X137.947 Y109.104 E.13255
G1 X139.594 Y109.971 E.05719
G1 X143.989 Y114.366 E.19098
G1 X144.856 Y116.013 E.05719
G1 X146.798 Y119.865 E.13255
G1 X147.458 Y124.121 E.13235
G1 X147.776 Y125.941 E.05675
; CHANGE_LAYER
; Z_HEIGHT: 31
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.458 Y127.839 E-.73145
G1 X147.447 Y127.913 E-.02855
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z31
G1 E.8 F2400
G1 F2400
G1 X147.457 Y127.851 E.0578
G1 X146.798 Y132.095 E.13196
G1 X144.862 Y135.936 E.13215
G1 X143.989 Y137.594 E.0576
G1 X142.639 Y138.954 E.05887
G1 X139.594 Y141.989 E.1321
G1 X137.936 Y142.862 E.05759
G1 X134.095 Y144.798 E.13215
G1 X129.851 Y145.457 E.13197
G1 X128 Y145.787 E.05779
G1 X126.109 Y145.457 E.05898
G1 X121.865 Y144.798 E.13196
G1 X118.024 Y142.862 E.13215
G1 X116.366 Y141.989 E.0576
G1 X115.006 Y140.639 E.05887
G1 X111.971 Y137.594 E.1321
G1 X111.098 Y135.936 E.05759
G1 X109.162 Y132.095 E.13215
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.098 Y116.024 E.13215
G1 X111.971 Y114.366 E.05759
G1 X116.366 Y109.971 E.19098
G1 X118.024 Y109.098 E.05759
G1 X121.865 Y107.162 E.13215
G1 X128 Y106.213 E.19075
G1 X129.131 Y106.391 E.0352
G1 X134.095 Y107.162 E.15436
G1 X137.936 Y109.098 E.13215
G1 X139.594 Y109.971 E.05759
G1 X143.989 Y114.366 E.19098
G1 X144.862 Y116.024 E.05759
G1 X146.798 Y119.865 E.13215
G1 X147.457 Y124.109 E.13196
G1 X147.776 Y125.941 E.05714
; CHANGE_LAYER
; Z_HEIGHT: 31.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.457 Y127.851 E-.73625
G1 X147.447 Y127.913 E-.02375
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z31.2
G1 E.8 F2400
G1 F2400
G1 X147.455 Y127.864 E.05819
G1 X146.798 Y132.095 E.13157
G1 X144.868 Y135.925 E.13177
G1 X143.989 Y137.594 E.05798
G1 X142.629 Y138.963 E.05928
G1 X139.594 Y141.989 E.13168
G1 X137.925 Y142.868 E.05798
G1 X134.095 Y144.798 E.13177
G1 X129.864 Y145.455 E.13158
G1 X128 Y145.787 E.05818
G1 X126.096 Y145.455 E.05937
G1 X121.865 Y144.798 E.13158
G1 X118.035 Y142.868 E.13177
G1 X116.366 Y141.989 E.05798
G1 X114.997 Y140.629 E.05928
G1 X111.971 Y137.594 E.13168
G1 X111.092 Y135.925 E.05798
G1 X109.162 Y132.095 E.13177
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.092 Y116.035 E.13176
G1 X111.971 Y114.366 E.05797
G1 X116.366 Y109.971 E.19098
G1 X118.035 Y109.092 E.05797
G1 X121.865 Y107.162 E.13176
G1 X128 Y106.213 E.19075
G1 X129.119 Y106.389 E.03482
G1 X134.095 Y107.162 E.15473
G1 X137.925 Y109.092 E.13177
G1 X139.594 Y109.971 E.05797
G1 X143.989 Y114.366 E.19098
G1 X144.868 Y116.035 E.05797
G1 X146.798 Y119.865 E.13177
G1 X147.455 Y124.096 E.13158
G1 X147.776 Y125.941 E.05752
; CHANGE_LAYER
; Z_HEIGHT: 31.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.455 Y127.864 E-.74106
G1 X147.447 Y127.913 E-.01894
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z31.4
G1 E.8 F2400
G1 F2400
G1 X147.453 Y127.876 E.05858
G1 X146.798 Y132.095 E.13118
G1 X144.874 Y135.913 E.13138
G1 X143.989 Y137.594 E.05837
G1 X142.621 Y138.972 E.05967
G1 X139.594 Y141.989 E.1313
G1 X137.913 Y142.874 E.05836
G1 X134.095 Y144.798 E.13138
G1 X129.876 Y145.453 E.13119
G1 X128 Y145.787 E.05856
G1 X126.084 Y145.453 E.05976
G1 X121.865 Y144.798 E.13119
G1 X118.047 Y142.874 E.13138
G1 X116.366 Y141.989 E.05837
G1 X114.988 Y140.621 E.05967
G1 X111.971 Y137.594 E.1313
G1 X111.086 Y135.913 E.05836
G1 X109.162 Y132.095 E.13138
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.086 Y116.047 E.13138
G1 X111.971 Y114.366 E.05836
G1 X116.366 Y109.971 E.19098
G1 X118.047 Y109.086 E.05836
G1 X121.865 Y107.162 E.13138
G1 X128 Y106.213 E.19075
G1 X129.107 Y106.387 E.03444
G1 X134.095 Y107.162 E.15511
G1 X137.913 Y109.086 E.13138
G1 X139.594 Y109.971 E.05836
G1 X143.989 Y114.366 E.19098
G1 X144.874 Y116.047 E.05836
G1 X146.798 Y119.865 E.13138
G1 X147.453 Y124.084 E.13119
G1 X147.776 Y125.941 E.05791
; CHANGE_LAYER
; Z_HEIGHT: 31.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.876 E-.74587
G1 X147.447 Y127.913 E-.01413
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z31.6
G1 E.8 F2400
G1 F2400
G1 X147.451 Y127.889 E.05896
G1 X146.798 Y132.095 E.13079
G1 X144.879 Y135.902 E.13099
G1 X143.989 Y137.594 E.05876
G1 X142.613 Y138.981 E.06001
G1 X139.594 Y141.989 E.13095
G1 X137.902 Y142.879 E.05875
G1 X134.095 Y144.798 E.13099
G1 X129.889 Y145.451 E.1308
G1 X128 Y145.787 E.05895
G1 X126.071 Y145.451 E.06015
G1 X121.865 Y144.798 E.1308
G1 X118.058 Y142.879 E.13099
G1 X116.366 Y141.989 E.05876
G1 X114.979 Y140.613 E.06001
G1 X111.971 Y137.594 E.13095
G1 X111.081 Y135.902 E.05875
G1 X109.162 Y132.095 E.13099
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.081 Y116.058 E.13099
G1 X111.971 Y114.366 E.05874
G1 X116.366 Y109.971 E.19098
G1 X118.058 Y109.081 E.05874
G1 X121.865 Y107.162 E.13099
G1 X128 Y106.213 E.19075
G1 X129.095 Y106.385 E.03406
G1 X134.095 Y107.162 E.15549
G1 X137.902 Y109.081 E.13099
G1 X139.594 Y109.971 E.05874
G1 X143.989 Y114.366 E.19098
G1 X144.879 Y116.058 E.05874
G1 X146.798 Y119.865 E.13099
G1 X147.451 Y124.071 E.1308
G1 X147.776 Y125.941 E.0583
; CHANGE_LAYER
; Z_HEIGHT: 31.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F2400
G1 X147.451 Y127.889 E-.75066
G1 X147.447 Y127.913 E-.00934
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z31.8
G1 E.8 F2400
G1 F2400
G1 X147.449 Y127.901 E.05935
G1 X146.798 Y132.095 E.1304
G1 X144.885 Y135.891 E.13062
G1 X143.989 Y137.594 E.05914
G1 X142.604 Y138.99 E.06042
G1 X139.594 Y141.989 E.13055
G1 X137.891 Y142.885 E.05913
G1 X134.095 Y144.798 E.13062
G1 X129.901 Y145.449 E.13042
G1 X128 Y145.787 E.05934
G1 X126.059 Y145.449 E.06053
G1 X121.865 Y144.798 E.13041
G1 X118.069 Y142.885 E.13062
G1 X116.366 Y141.989 E.05914
G1 X114.97 Y140.603 E.06043
G1 X111.971 Y137.594 E.13053
G1 X111.075 Y135.891 E.05913
G1 X109.162 Y132.095 E.13062
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.075 Y116.069 E.13061
G1 X111.971 Y114.366 E.05912
G1 X116.366 Y109.971 E.19098
G1 X118.069 Y109.075 E.05912
G1 X121.865 Y107.162 E.13061
G1 X128 Y106.213 E.19075
G1 X129.083 Y106.384 E.03369
G1 X134.095 Y107.162 E.15587
G1 X137.891 Y109.075 E.13062
G1 X139.594 Y109.971 E.05912
G1 X143.989 Y114.366 E.19098
G1 X144.885 Y116.069 E.05912
G1 X146.798 Y119.865 E.13062
G1 X147.449 Y124.059 E.13041
G1 X147.776 Y125.941 E.05869
; CHANGE_LAYER
; Z_HEIGHT: 32
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.449 Y127.901 E-.75548
G1 X147.447 Y127.913 E-.00452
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z32
G1 E.8 F2400
G1 F2400
G1 X147.447 Y127.914 E.05974
G1 X146.798 Y132.095 E.13002
G1 X144.891 Y135.88 E.13021
G1 X143.989 Y137.594 E.05954
G1 X142.596 Y138.998 E.06078
G1 X139.594 Y141.989 E.13019
G1 X137.88 Y142.891 E.05953
G1 X134.095 Y144.798 E.13021
G1 X129.914 Y145.447 E.13003
G1 X128 Y145.787 E.05973
G1 X126.046 Y145.447 E.06092
G1 X121.865 Y144.798 E.13002
G1 X118.08 Y142.891 E.13021
G1 X116.366 Y141.989 E.05954
G1 X114.962 Y140.596 E.06078
G1 X111.971 Y137.594 E.13019
G1 X111.069 Y135.88 E.05953
G1 X109.162 Y132.095 E.13022
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.069 Y116.08 E.13021
G1 X111.971 Y114.366 E.05953
G1 X116.366 Y109.971 E.19098
G1 X118.08 Y109.069 E.05953
G1 X121.865 Y107.162 E.13021
G1 X128 Y106.213 E.19075
G1 X129.07 Y106.382 E.03331
G1 X134.095 Y107.162 E.15625
G1 X137.88 Y109.069 E.13021
G1 X139.594 Y109.971 E.05953
G1 X143.989 Y114.366 E.19098
G1 X144.891 Y116.08 E.05953
G1 X146.798 Y119.865 E.13021
G1 X147.447 Y124.046 E.13002
G1 X147.776 Y125.941 E.05908
; CHANGE_LAYER
; Z_HEIGHT: 32.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.447 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z32.2
G1 E.8 F2400
G1 F2400
G1 X147.445 Y127.926 E.06013
G1 X146.798 Y132.095 E.12963
G1 X144.897 Y135.869 E.12983
G1 X143.989 Y137.594 E.05992
G1 X142.587 Y139.007 E.06116
G1 X139.594 Y141.989 E.12981
G1 X137.869 Y142.897 E.05991
G1 X134.095 Y144.798 E.12983
G1 X129.926 Y145.445 E.12964
G1 X128 Y145.787 E.06012
G1 X126.034 Y145.445 E.06131
G1 X121.865 Y144.798 E.12963
G1 X118.091 Y142.897 E.12983
G1 X116.366 Y141.989 E.05992
G1 X114.953 Y140.587 E.06116
M73 P48 R23
G1 X111.971 Y137.594 E.12981
G1 X111.063 Y135.869 E.05991
G1 X109.162 Y132.095 E.12984
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.063 Y116.091 E.12983
G1 X111.971 Y114.366 E.0599
G1 X116.366 Y109.971 E.19098
G1 X118.091 Y109.063 E.0599
G1 X121.865 Y107.162 E.12983
G1 X128 Y106.213 E.19075
G1 X129.058 Y106.38 E.03293
G1 X134.095 Y107.162 E.15663
G1 X137.869 Y109.063 E.12983
G1 X139.594 Y109.971 E.0599
G1 X143.989 Y114.366 E.19098
G1 X144.897 Y116.091 E.0599
G1 X146.798 Y119.865 E.12983
G1 X147.445 Y124.034 E.12963
G1 X147.777 Y125.941 E.05947
; CHANGE_LAYER
; Z_HEIGHT: 32.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.447 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z32.4
G1 E.8 F2400
G1 F2400
G1 X147.443 Y127.939 E.06052
G1 X146.798 Y132.095 E.12924
G1 X144.903 Y135.857 E.12943
G1 X143.989 Y137.594 E.06032
G1 X142.578 Y139.017 E.06157
G1 X139.594 Y141.989 E.1294
G1 X137.857 Y142.903 E.06031
G1 X134.095 Y144.798 E.12943
G1 X129.939 Y145.443 E.12925
G1 X128 Y145.787 E.0605
G1 X126.021 Y145.443 E.0617
G1 X121.865 Y144.798 E.12925
G1 X118.103 Y142.903 E.12943
G1 X116.366 Y141.989 E.06032
G1 X114.943 Y140.577 E.06158
G1 X111.971 Y137.594 E.12938
G1 X111.057 Y135.857 E.06031
G1 X109.162 Y132.095 E.12943
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.057 Y116.103 E.12943
G1 X111.971 Y114.366 E.06031
G1 X116.366 Y109.971 E.19098
G1 X118.103 Y109.057 E.06031
G1 X121.865 Y107.162 E.12943
G1 X128 Y106.213 E.19075
G1 X129.046 Y106.378 E.03255
G1 X134.095 Y107.162 E.157
G1 X137.857 Y109.057 E.12943
G1 X139.594 Y109.971 E.06031
G1 X143.989 Y114.366 E.19098
G1 X144.903 Y116.103 E.06031
G1 X146.798 Y119.865 E.12943
G1 X147.443 Y124.021 E.12925
G1 X147.777 Y125.941 E.05986
; CHANGE_LAYER
; Z_HEIGHT: 32.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.447 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z32.6
G1 E.8 F2400
G1 F2400
G1 X147.441 Y127.951 E.06091
G1 X146.798 Y132.095 E.12885
G1 X144.908 Y135.847 E.12907
G1 X143.989 Y137.594 E.06068
G1 X142.569 Y139.026 E.06196
G1 X139.594 Y141.989 E.129
G1 X137.847 Y142.908 E.06068
G1 X134.095 Y144.798 E.12907
G1 X129.951 Y145.441 E.12886
G1 X128 Y145.787 E.06089
G1 X126.009 Y145.441 E.06209
G1 X121.865 Y144.798 E.12886
G1 X118.113 Y142.908 E.12907
G1 X116.366 Y141.989 E.06068
G1 X114.934 Y140.569 E.06196
G1 X111.971 Y137.594 E.129
G1 X111.052 Y135.847 E.06068
G1 X109.162 Y132.095 E.12907
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.052 Y116.113 E.12907
G1 X111.971 Y114.366 E.06067
G1 X116.366 Y109.971 E.19098
G1 X118.113 Y109.052 E.06067
G1 X121.865 Y107.162 E.12907
G1 X128 Y106.213 E.19075
G1 X129.034 Y106.376 E.03217
G1 X134.095 Y107.162 E.15738
G1 X137.847 Y109.052 E.12907
G1 X139.594 Y109.971 E.06067
G1 X143.989 Y114.366 E.19098
G1 X144.908 Y116.113 E.06067
G1 X146.798 Y119.865 E.12907
G1 X147.441 Y124.009 E.12886
G1 X147.777 Y125.941 E.06024
; CHANGE_LAYER
; Z_HEIGHT: 32.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.448 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z32.8
G1 E.8 F2400
G1 F2400
G1 X147.439 Y127.964 E.06129
G1 X146.798 Y132.095 E.12846
G1 X144.914 Y135.835 E.12867
G1 X143.989 Y137.594 E.06109
G1 X142.56 Y139.035 E.06233
G1 X139.594 Y141.989 E.12863
G1 X137.835 Y142.914 E.06108
G1 X134.095 Y144.798 E.12867
G1 X129.964 Y145.439 E.12847
G1 X128 Y145.787 E.06128
G1 X125.996 Y145.439 E.06248
G1 X121.865 Y144.798 E.12847
G1 X118.125 Y142.914 E.12867
G1 X116.366 Y141.989 E.06109
G1 X114.925 Y140.56 E.06234
G1 X111.971 Y137.594 E.12862
G1 X111.046 Y135.835 E.06108
G1 X109.162 Y132.095 E.12867
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.046 Y116.125 E.12867
G1 X111.971 Y114.366 E.06107
G1 X116.366 Y109.971 E.19098
G1 X118.125 Y109.046 E.06107
G1 X121.865 Y107.162 E.12867
G1 X128 Y106.213 E.19075
G1 X129.022 Y106.374 E.03179
G1 X134.095 Y107.162 E.15776
G1 X137.835 Y109.046 E.12867
G1 X139.594 Y109.971 E.06107
G1 X143.989 Y114.366 E.19098
G1 X144.914 Y116.125 E.06107
G1 X146.798 Y119.865 E.12867
G1 X147.439 Y123.996 E.12847
G1 X147.777 Y125.941 E.06063
; CHANGE_LAYER
; Z_HEIGHT: 33
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.448 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z33
G1 E.8 F2400
G1 F2400
G1 X147.437 Y127.976 E.06168
G1 X146.798 Y132.095 E.12807
G1 X144.92 Y135.824 E.12829
G1 X143.989 Y137.594 E.06146
G1 X142.552 Y139.044 E.06271
G1 X139.594 Y141.989 E.12825
G1 X137.824 Y142.92 E.06146
G1 X134.095 Y144.798 E.12829
G1 X129.976 Y145.437 E.12809
G1 X128 Y145.787 E.06167
G1 X125.984 Y145.437 E.06286
G1 X121.865 Y144.798 E.12808
G1 X118.136 Y142.92 E.12829
G1 X116.366 Y141.989 E.06146
G1 X114.916 Y140.551 E.06273
G1 X111.971 Y137.594 E.12823
G1 X111.04 Y135.824 E.06146
G1 X109.162 Y132.095 E.12829
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.04 Y116.136 E.12829
G1 X111.971 Y114.366 E.06145
G1 X116.366 Y109.971 E.19098
G1 X118.136 Y109.04 E.06145
G1 X121.865 Y107.162 E.12829
G1 X128 Y106.213 E.19075
G1 X129.01 Y106.372 E.03142
G1 X134.095 Y107.162 E.15814
G1 X137.824 Y109.04 E.12829
G1 X139.594 Y109.971 E.06145
G1 X143.989 Y114.366 E.19098
G1 X144.92 Y116.136 E.06145
G1 X146.798 Y119.865 E.12829
G1 X147.437 Y123.984 E.12808
G1 X147.777 Y125.941 E.06102
; CHANGE_LAYER
; Z_HEIGHT: 33.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.448 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z33.2
G1 E.8 F2400
G1 F2400
G1 X147.435 Y127.989 E.06207
G1 X146.798 Y132.095 E.12769
G1 X144.926 Y135.812 E.12789
G1 X143.989 Y137.594 E.06187
G1 X142.543 Y139.053 E.06309
G1 X139.594 Y141.989 E.12786
G1 X137.812 Y142.926 E.06186
G1 X134.095 Y144.798 E.12789
G1 X129.988 Y145.435 E.1277
G1 X128 Y145.787 E.06206
G1 X125.971 Y145.435 E.06325
G1 X121.865 Y144.798 E.12769
G1 X118.148 Y142.926 E.12789
G1 X116.366 Y141.989 E.06187
G1 X114.907 Y140.543 E.06311
G1 X111.971 Y137.594 E.12785
G1 X111.034 Y135.812 E.06186
G1 X109.162 Y132.095 E.12789
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.034 Y116.148 E.12788
G1 X111.971 Y114.366 E.06185
G1 X116.366 Y109.971 E.19098
G1 X118.148 Y109.034 E.06185
G1 X121.865 Y107.162 E.12788
G1 X128 Y106.213 E.19075
G1 X128.997 Y106.37 E.03104
G1 X134.095 Y107.162 E.15852
G1 X137.812 Y109.034 E.12789
G1 X139.594 Y109.971 E.06185
G1 X143.989 Y114.366 E.19098
G1 X144.926 Y116.148 E.06185
G1 X146.798 Y119.865 E.12789
G1 X147.435 Y123.971 E.12769
G1 X147.777 Y125.941 E.06141
; CHANGE_LAYER
; Z_HEIGHT: 33.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.448 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z33.4
G1 E.8 F2400
G1 F2400
G1 X147.433 Y128.001 E.06246
G1 X146.798 Y132.095 E.1273
G1 X144.931 Y135.802 E.12752
G1 X143.989 Y137.594 E.06223
G1 X142.534 Y139.062 E.06348
G1 X139.594 Y141.989 E.12748
G1 X137.802 Y142.931 E.06222
G1 X134.095 Y144.798 E.12752
G1 X130.001 Y145.434 E.12731
G1 X128 Y145.787 E.06245
G1 X125.959 Y145.434 E.06364
G1 X121.865 Y144.798 E.1273
G1 X118.158 Y142.931 E.12752
G1 X116.366 Y141.989 E.06223
G1 X114.898 Y140.534 E.06349
G1 X111.971 Y137.594 E.12747
G1 X111.029 Y135.802 E.06222
G1 X109.162 Y132.095 E.12753
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.029 Y116.158 E.12752
G1 X111.971 Y114.366 E.06221
G1 X116.366 Y109.971 E.19098
G1 X118.158 Y109.029 E.06221
G1 X121.865 Y107.162 E.12752
G1 X128 Y106.213 E.19075
G1 X128.985 Y106.368 E.03066
G1 X134.095 Y107.162 E.15889
G1 X137.802 Y109.029 E.12753
G1 X139.594 Y109.971 E.06221
G1 X143.989 Y114.366 E.19098
G1 X144.931 Y116.158 E.06221
G1 X146.798 Y119.865 E.12752
G1 X147.434 Y123.959 E.1273
G1 X147.777 Y125.941 E.0618
; CHANGE_LAYER
; Z_HEIGHT: 33.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.448 Y127.913 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 168/500
; update layer progress
M73 L168
M991 S0 P167 ;notify layer change
G17
M73 P49 R23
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z33.6
G1 E.8 F2400
G1 F2400
G1 X147.432 Y128.014 E.06285
M73 P49 R22
G1 X146.798 Y132.095 E.12691
G1 X144.937 Y135.79 E.12712
G1 X143.989 Y137.595 E.06263
G1 X142.527 Y139.07 E.06383
G1 X139.594 Y141.989 E.12713
G1 X137.79 Y142.937 E.06262
G1 X134.095 Y144.798 E.12712
G1 X130.013 Y145.432 E.12692
G1 X128 Y145.787 E.06283
G1 X125.946 Y145.432 E.06403
G1 X121.865 Y144.798 E.12692
G1 X118.17 Y142.937 E.12712
G1 X116.365 Y141.989 E.06263
G1 X114.89 Y140.527 E.06383
G1 X111.971 Y137.594 E.12713
G1 X111.023 Y135.79 E.06262
G1 X109.162 Y132.095 E.12712
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.023 Y116.17 E.12712
G1 X111.971 Y114.366 E.06262
G1 X116.366 Y109.971 E.19098
G1 X118.17 Y109.023 E.06262
G1 X121.865 Y107.162 E.12712
G1 X128 Y106.213 E.19075
G1 X128.973 Y106.366 E.03028
G1 X134.095 Y107.162 E.15927
G1 X137.79 Y109.023 E.12712
G1 X139.594 Y109.971 E.06262
G1 X143.989 Y114.366 E.19098
G1 X144.937 Y116.17 E.06262
G1 X146.798 Y119.865 E.12712
G1 X147.432 Y123.946 E.12692
G1 X147.777 Y125.941 E.06219
; CHANGE_LAYER
; Z_HEIGHT: 33.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.448 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z33.8
G1 E.8 F2400
G1 F2400
G1 X147.43 Y128.026 E.06323
G1 X146.798 Y132.095 E.12652
G1 X144.943 Y135.779 E.12673
G1 X143.989 Y137.595 E.06303
G1 X142.518 Y139.079 E.06421
G1 X139.594 Y141.989 E.12675
G1 X137.779 Y142.943 E.06302
G1 X134.095 Y144.798 E.12673
G1 X130.026 Y145.43 E.12653
G1 X128 Y145.787 E.06322
G1 X125.934 Y145.43 E.06442
G1 X121.865 Y144.798 E.12653
G1 X118.181 Y142.943 E.12673
G1 X116.365 Y141.989 E.06303
G1 X114.881 Y140.518 E.06421
G1 X111.971 Y137.594 E.12675
G1 X111.017 Y135.779 E.06302
G1 X109.162 Y132.095 E.12673
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.017 Y116.181 E.12673
G1 X111.971 Y114.366 E.06301
G1 X116.366 Y109.971 E.19098
G1 X118.181 Y109.017 E.06301
G1 X121.865 Y107.162 E.12673
G1 X128 Y106.213 E.19075
G1 X128.961 Y106.364 E.0299
G1 X134.095 Y107.162 E.15965
G1 X137.779 Y109.017 E.12673
G1 X139.594 Y109.971 E.06301
G1 X143.989 Y114.366 E.19098
G1 X144.943 Y116.181 E.06301
G1 X146.798 Y119.865 E.12673
G1 X147.43 Y123.934 E.12653
G1 X147.777 Y125.941 E.06257
; CHANGE_LAYER
; Z_HEIGHT: 34
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.448 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z34
G1 E.8 F2400
G1 F2400
G1 X147.428 Y128.039 E.06362
G1 X146.798 Y132.095 E.12613
G1 X144.949 Y135.768 E.12634
G1 X143.989 Y137.595 E.06341
G1 X142.509 Y139.088 E.06459
G1 X139.594 Y141.989 E.12636
G1 X137.768 Y142.949 E.06341
G1 X134.095 Y144.798 E.12634
G1 X130.038 Y145.428 E.12614
G1 X128 Y145.787 E.06361
G1 X125.921 Y145.428 E.06481
G1 X121.865 Y144.798 E.12614
G1 X118.192 Y142.949 E.12634
G1 X116.365 Y141.989 E.06341
G1 X114.872 Y140.509 E.06459
G1 X111.971 Y137.594 E.12636
G1 X111.011 Y135.768 E.06341
G1 X109.162 Y132.095 E.12634
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.011 Y116.192 E.12634
G1 X111.971 Y114.366 E.0634
G1 X116.366 Y109.971 E.19098
G1 X118.192 Y109.011 E.0634
G1 X121.865 Y107.162 E.12634
G1 X128 Y106.213 E.19075
G1 X128.949 Y106.362 E.02952
G1 X134.095 Y107.162 E.16003
G1 X137.768 Y109.011 E.12634
G1 X139.594 Y109.971 E.0634
G1 X143.989 Y114.366 E.19098
G1 X144.949 Y116.192 E.0634
G1 X146.798 Y119.865 E.12634
G1 X147.428 Y123.921 E.12614
G1 X147.777 Y125.941 E.06296
; CHANGE_LAYER
; Z_HEIGHT: 34.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.449 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z34.2
G1 E.8 F2400
G1 F2400
G1 X147.426 Y128.051 E.06401
G1 X146.798 Y132.095 E.12574
G1 X144.954 Y135.757 E.12596
G1 X143.989 Y137.595 E.06379
G1 X142.5 Y139.098 E.065
G1 X139.594 Y141.989 E.12595
G1 X137.757 Y142.954 E.06379
G1 X134.095 Y144.798 E.12596
G1 X130.051 Y145.426 E.12576
G1 X128 Y145.787 E.064
G1 X125.909 Y145.426 E.06519
G1 X121.865 Y144.798 E.12575
G1 X118.203 Y142.954 E.12596
G1 X116.365 Y141.989 E.06379
G1 X114.862 Y140.5 E.065
G1 X111.971 Y137.594 E.12595
G1 X111.006 Y135.757 E.06379
G1 X109.162 Y132.095 E.12596
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.006 Y116.203 E.12596
G1 X111.971 Y114.366 E.06378
G1 X116.366 Y109.971 E.19098
G1 X118.203 Y109.006 E.06378
G1 X121.865 Y107.162 E.12596
G1 X128 Y106.213 E.19075
G1 X128.937 Y106.36 E.02915
G1 X134.095 Y107.162 E.16041
G1 X137.757 Y109.006 E.12596
G1 X139.594 Y109.971 E.06378
G1 X143.989 Y114.366 E.19098
G1 X144.954 Y116.203 E.06378
G1 X146.798 Y119.865 E.12596
G1 X147.426 Y123.909 E.12575
G1 X147.777 Y125.941 E.06335
; CHANGE_LAYER
; Z_HEIGHT: 34.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.449 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z34.4
G1 E.8 F2400
G1 F2400
G1 X147.424 Y128.064 E.0644
G1 X146.798 Y132.095 E.12536
G1 X144.96 Y135.746 E.12558
G1 X143.989 Y137.595 E.06417
G1 X142.491 Y139.107 E.06539
G1 X139.594 Y141.989 E.12557
G1 X137.746 Y142.96 E.06416
G1 X134.095 Y144.798 E.12558
G1 X130.063 Y145.424 E.12537
G1 X128 Y145.787 E.06439
G1 X125.896 Y145.424 E.06558
G1 X121.865 Y144.798 E.12536
G1 X118.214 Y142.96 E.12558
G1 X116.365 Y141.989 E.06417
G1 X114.853 Y140.491 E.06539
G1 X111.971 Y137.594 E.12557
G1 X111 Y135.746 E.06416
G1 X109.162 Y132.095 E.12559
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111 Y116.214 E.12558
G1 X111.971 Y114.366 E.06416
G1 X116.366 Y109.971 E.19098
G1 X118.214 Y109 E.06416
G1 X121.865 Y107.162 E.12558
G1 X128 Y106.213 E.19075
G1 X128.924 Y106.359 E.02877
G1 X134.095 Y107.162 E.16079
G1 X137.746 Y109 E.12559
G1 X139.594 Y109.971 E.06416
G1 X143.989 Y114.366 E.19098
G1 X144.96 Y116.214 E.06416
G1 X146.798 Y119.865 E.12558
G1 X147.424 Y123.896 E.12536
G1 X147.777 Y125.941 E.06374
; CHANGE_LAYER
; Z_HEIGHT: 34.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.449 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z34.6
G1 E.8 F2400
G1 F2400
G1 X147.422 Y128.076 E.06479
G1 X146.798 Y132.095 E.12497
G1 X144.966 Y135.734 E.12518
G1 X143.989 Y137.595 E.06457
G1 X142.483 Y139.116 E.06577
G1 X139.594 Y141.989 E.12518
G1 X137.734 Y142.966 E.06457
G1 X134.095 Y144.798 E.12518
G1 X130.076 Y145.422 E.12498
G1 X128 Y145.787 E.06478
G1 X125.884 Y145.422 E.06597
G1 X121.865 Y144.798 E.12497
G1 X118.226 Y142.966 E.12518
G1 X116.365 Y141.989 E.06457
G1 X114.844 Y140.483 E.06577
G1 X111.971 Y137.594 E.12518
G1 X110.994 Y135.734 E.06457
G1 X109.162 Y132.095 E.12518
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.994 Y116.226 E.12518
G1 X111.971 Y114.366 E.06456
G1 X116.366 Y109.971 E.19098
G1 X118.226 Y108.994 E.06456
G1 X121.865 Y107.162 E.12518
G1 X128 Y106.213 E.19075
G1 X128.912 Y106.357 E.02839
G1 X134.095 Y107.162 E.16117
G1 X137.734 Y108.994 E.12518
G1 X139.594 Y109.971 E.06456
G1 X143.989 Y114.366 E.19098
G1 X144.966 Y116.226 E.06456
G1 X146.798 Y119.865 E.12518
G1 X147.422 Y123.884 E.12497
G1 X147.777 Y125.941 E.06413
; CHANGE_LAYER
; Z_HEIGHT: 34.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.449 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z34.8
G1 E.8 F2400
G1 F2400
G1 X147.42 Y128.089 E.06518
G1 X146.798 Y132.095 E.12458
G1 X144.971 Y135.723 E.1248
G1 X143.989 Y137.595 E.06495
G1 X142.474 Y139.124 E.06615
G1 X139.594 Y141.989 E.1248
G1 X137.723 Y142.971 E.06495
G1 X134.095 Y144.798 E.1248
G1 X130.088 Y145.42 E.12459
G1 X128 Y145.787 E.06516
G1 X125.871 Y145.42 E.06636
G1 X121.865 Y144.798 E.12459
G1 X118.237 Y142.971 E.1248
G1 X116.365 Y141.989 E.06495
G1 X114.836 Y140.474 E.06615
G1 X111.971 Y137.594 E.1248
G1 X110.989 Y135.723 E.06495
G1 X109.162 Y132.095 E.1248
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.989 Y116.237 E.1248
G1 X111.971 Y114.366 E.06494
G1 X116.366 Y109.971 E.19098
G1 X118.237 Y108.989 E.06494
G1 X121.865 Y107.162 E.1248
G1 X128 Y106.213 E.19075
M73 P50 R22
G1 X128.9 Y106.355 E.02801
G1 X134.095 Y107.162 E.16154
G1 X137.723 Y108.989 E.1248
G1 X139.594 Y109.971 E.06494
G1 X143.989 Y114.366 E.19098
G1 X144.971 Y116.237 E.06494
G1 X146.798 Y119.865 E.1248
G1 X147.42 Y123.871 E.12459
G1 X147.777 Y125.941 E.06452
; CHANGE_LAYER
; Z_HEIGHT: 35
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.449 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z35
G1 E.8 F2400
G1 F2400
G1 X147.418 Y128.101 E.06556
G1 X146.798 Y132.095 E.12419
G1 X144.977 Y135.712 E.12442
G1 X143.989 Y137.595 E.06534
G1 X142.465 Y139.133 E.06653
G1 X139.594 Y141.989 E.12442
G1 X137.712 Y142.977 E.06533
G1 X134.095 Y144.798 E.12442
G1 X130.101 Y145.418 E.1242
G1 X128 Y145.787 E.06555
G1 X125.859 Y145.418 E.06675
G1 X121.865 Y144.798 E.1242
G1 X118.248 Y142.977 E.12442
G1 X116.365 Y141.989 E.06534
G1 X114.827 Y140.465 E.06653
G1 X111.971 Y137.594 E.12442
G1 X110.983 Y135.712 E.06533
G1 X109.162 Y132.095 E.12442
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.983 Y116.248 E.12442
G1 X111.971 Y114.366 E.06532
G1 X116.366 Y109.971 E.19098
G1 X118.248 Y108.983 E.06532
G1 X121.865 Y107.162 E.12442
G1 X128 Y106.213 E.19075
G1 X128.888 Y106.353 E.02763
G1 X134.095 Y107.162 E.16192
G1 X137.712 Y108.983 E.12442
G1 X139.594 Y109.971 E.06532
G1 X143.989 Y114.366 E.19098
G1 X144.977 Y116.248 E.06532
G1 X146.798 Y119.865 E.12442
G1 X147.418 Y123.859 E.1242
G1 X147.777 Y125.941 E.0649
; CHANGE_LAYER
; Z_HEIGHT: 35.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.449 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z35.2
G1 E.8 F2400
G1 F2400
G1 X147.416 Y128.114 E.06595
G1 X146.798 Y132.095 E.1238
G1 X144.983 Y135.701 E.12403
G1 X143.989 Y137.595 E.06573
G1 X142.457 Y139.142 E.06692
G1 X139.594 Y141.989 E.12404
G1 X137.701 Y142.983 E.06572
G1 X134.095 Y144.798 E.12403
G1 X130.113 Y145.416 E.12381
G1 X128 Y145.787 E.06594
G1 X125.846 Y145.416 E.06714
G1 X121.865 Y144.798 E.12381
G1 X118.259 Y142.983 E.12403
G1 X116.365 Y141.989 E.06573
G1 X114.818 Y140.457 E.06692
G1 X111.971 Y137.594 E.12404
G1 X110.977 Y135.701 E.06572
G1 X109.162 Y132.095 E.12403
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.977 Y116.259 E.12403
G1 X111.971 Y114.366 E.06571
G1 X116.366 Y109.971 E.19098
G1 X118.259 Y108.977 E.06571
G1 X121.865 Y107.162 E.12403
G1 X128 Y106.213 E.19075
G1 X128.876 Y106.351 E.02725
G1 X134.095 Y107.162 E.1623
G1 X137.701 Y108.977 E.12403
G1 X139.594 Y109.971 E.06571
G1 X143.989 Y114.366 E.19098
G1 X144.983 Y116.259 E.06571
G1 X146.798 Y119.865 E.12403
G1 X147.416 Y123.846 E.12381
G1 X147.777 Y125.941 E.06529
; CHANGE_LAYER
; Z_HEIGHT: 35.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.449 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z35.4
G1 E.8 F2400
G1 F2400
G1 X147.414 Y128.126 E.06634
G1 X146.798 Y132.095 E.12341
G1 X144.989 Y135.69 E.12365
G1 X143.989 Y137.595 E.06611
G1 X142.448 Y139.151 E.0673
G1 X139.594 Y141.989 E.12365
G1 X137.69 Y142.989 E.0661
G1 X134.095 Y144.798 E.12365
G1 X130.126 Y145.414 E.12343
G1 X128 Y145.787 E.06633
G1 X125.834 Y145.414 E.06752
G1 X121.865 Y144.798 E.12342
G1 X118.27 Y142.989 E.12365
G1 X116.365 Y141.989 E.06611
G1 X114.809 Y140.448 E.0673
G1 X111.971 Y137.594 E.12365
G1 X110.971 Y135.69 E.0661
G1 X109.162 Y132.095 E.12365
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.971 Y116.27 E.12365
G1 X111.971 Y114.366 E.06609
G1 X116.366 Y109.971 E.19098
G1 X118.27 Y108.971 E.06609
G1 X121.865 Y107.162 E.12365
G1 X128 Y106.213 E.19075
G1 X128.864 Y106.349 E.02688
G1 X134.095 Y107.162 E.16268
G1 X137.69 Y108.971 E.12365
G1 X139.594 Y109.971 E.06609
G1 X143.989 Y114.366 E.19098
G1 X144.989 Y116.27 E.06609
G1 X146.798 Y119.865 E.12365
G1 X147.414 Y123.834 E.12342
G1 X147.777 Y125.941 E.06568
; CHANGE_LAYER
; Z_HEIGHT: 35.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z35.6
G1 E.8 F2400
G1 F2400
G1 X147.412 Y128.139 E.06673
G1 X146.798 Y132.095 E.12303
G1 X144.995 Y135.678 E.12325
G1 X143.989 Y137.595 E.06651
G1 X142.439 Y139.16 E.06768
G1 X139.594 Y141.989 E.12327
G1 X137.678 Y142.995 E.0665
G1 X134.095 Y144.798 E.12325
G1 X130.138 Y145.412 E.12304
G1 X128 Y145.787 E.06672
G1 X125.821 Y145.412 E.06791
G1 X121.865 Y144.798 E.12303
G1 X118.282 Y142.995 E.12325
G1 X116.365 Y141.989 E.06651
G1 X114.8 Y140.439 E.06768
G1 X111.971 Y137.594 E.12327
G1 X110.965 Y135.678 E.0665
G1 X109.162 Y132.095 E.12325
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.965 Y116.282 E.12325
G1 X111.971 Y114.366 E.06649
G1 X116.366 Y109.971 E.19098
G1 X118.282 Y108.965 E.06649
G1 X121.865 Y107.162 E.12325
G1 X128 Y106.213 E.19075
G1 X128.851 Y106.347 E.0265
G1 X134.095 Y107.162 E.16306
G1 X137.678 Y108.965 E.12325
G1 X139.594 Y109.971 E.06649
G1 X143.989 Y114.366 E.19098
G1 X144.995 Y116.282 E.06649
G1 X146.798 Y119.865 E.12325
G1 X147.412 Y123.821 E.12303
G1 X147.777 Y125.941 E.06607
; CHANGE_LAYER
; Z_HEIGHT: 35.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z35.8
G1 E.8 F2400
G1 F2400
G1 X147.41 Y128.151 E.06712
G1 X146.798 Y132.095 E.12264
G1 X145 Y135.668 E.12289
G1 X143.989 Y137.595 E.06687
G1 X142.431 Y139.169 E.06806
G1 X139.594 Y141.989 E.12289
G1 X137.668 Y143 E.06686
G1 X134.095 Y144.798 E.12289
G1 X130.151 Y145.41 E.12265
G1 X128 Y145.787 E.06711
G1 X125.809 Y145.41 E.0683
G1 X121.865 Y144.798 E.12264
G1 X118.292 Y143 E.12289
G1 X116.365 Y141.989 E.06687
G1 X114.791 Y140.431 E.06806
G1 X111.971 Y137.594 E.12289
G1 X110.96 Y135.668 E.06686
G1 X109.162 Y132.095 E.12289
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.96 Y116.292 E.12289
G1 X111.971 Y114.365 E.06687
G1 X116.366 Y109.971 E.19095
G1 X118.292 Y108.96 E.06686
G1 X121.865 Y107.162 E.12289
G1 X128 Y106.213 E.19075
G1 X128.839 Y106.345 E.02612
G1 X134.095 Y107.162 E.16344
G1 X137.668 Y108.96 E.12289
G1 X139.595 Y109.971 E.06687
G1 X143.989 Y114.366 E.19095
G1 X145 Y116.292 E.06686
G1 X146.798 Y119.865 E.12289
G1 X147.41 Y123.809 E.12264
G1 X147.777 Y125.941 E.06646
; CHANGE_LAYER
; Z_HEIGHT: 36
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z36
G1 E.8 F2400
G1 F2400
G1 X147.408 Y128.164 E.06751
G1 X146.798 Y132.095 E.12225
G1 X145.006 Y135.656 E.12248
G1 X143.989 Y137.595 E.06728
G1 X142.422 Y139.178 E.06844
G1 X139.594 Y141.989 E.1225
G1 X137.656 Y143.006 E.06727
G1 X134.095 Y144.798 E.12248
G1 X130.163 Y145.409 E.12226
G1 X128 Y145.787 E.06749
G1 X125.796 Y145.409 E.06869
G1 X121.865 Y144.798 E.12226
G1 X118.304 Y143.006 E.12248
G1 X116.365 Y141.989 E.06728
G1 X114.782 Y140.422 E.06844
G1 X111.971 Y137.594 E.1225
G1 X110.954 Y135.656 E.06727
G1 X109.162 Y132.095 E.12248
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.954 Y116.304 E.12247
G1 X111.971 Y114.365 E.06728
G1 X113.538 Y112.782 E.06844
G1 X116.366 Y109.971 E.1225
G1 X118.304 Y108.954 E.06727
G1 X121.865 Y107.162 E.12247
G1 X128 Y106.213 E.19075
G1 X128.827 Y106.343 E.02574
G1 X134.095 Y107.162 E.16381
G1 X137.656 Y108.954 E.12248
G1 X139.595 Y109.971 E.06728
G1 X141.178 Y111.538 E.06844
G1 X143.989 Y114.366 E.1225
G1 X145.006 Y116.304 E.06727
G1 X146.798 Y119.865 E.12248
G1 X147.409 Y123.796 E.12226
G1 X147.777 Y125.941 E.06685
; CHANGE_LAYER
; Z_HEIGHT: 36.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z36.2
G1 E.8 F2400
G1 F2400
G1 X147.407 Y128.176 E.06789
G1 X146.798 Y132.095 E.12186
G1 X145.012 Y135.645 E.1221
G1 X143.989 Y137.595 E.06766
G1 X142.414 Y139.187 E.06883
G1 X139.594 Y141.989 E.12212
G1 X137.645 Y143.012 E.06765
G1 X134.095 Y144.798 E.1221
G1 X130.176 Y145.407 E.12187
G1 X128 Y145.787 E.06788
M73 P51 R22
G1 X125.784 Y145.407 E.06908
G1 X121.865 Y144.798 E.12187
G1 X118.315 Y143.012 E.1221
G1 X116.365 Y141.989 E.06766
G1 X114.773 Y140.414 E.06883
G1 X111.971 Y137.594 E.12212
G1 X110.948 Y135.645 E.06765
G1 X109.162 Y132.095 E.1221
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.948 Y116.315 E.1221
G1 X111.971 Y114.365 E.06766
G1 X113.546 Y112.773 E.06883
G1 X116.366 Y109.971 E.12212
G1 X118.315 Y108.948 E.06765
G1 X121.865 Y107.162 E.1221
G1 X128 Y106.213 E.19075
G1 X128.815 Y106.341 E.02536
G1 X134.095 Y107.162 E.16419
G1 X137.645 Y108.948 E.1221
G1 X138.864 Y109.585 E.04227
G1 X139.594 Y109.971 E.02538
G1 X141.187 Y111.546 E.06884
G1 X143.989 Y114.366 E.12212
G1 X145.012 Y116.315 E.06765
G1 X146.798 Y119.865 E.1221
G1 X147.407 Y123.784 E.12187
G1 X147.777 Y125.941 E.06723
; CHANGE_LAYER
; Z_HEIGHT: 36.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z36.4
G1 E.8 F2400
G1 F2400
G1 X147.405 Y128.189 E.06828
G1 X146.798 Y132.095 E.12147
G1 X145.018 Y135.633 E.1217
G1 X143.989 Y137.595 E.06806
G1 X142.405 Y139.196 E.06921
G1 X139.594 Y141.989 E.12174
G1 X137.633 Y143.018 E.06806
G1 X134.095 Y144.798 E.1217
G1 X130.188 Y145.405 E.12148
G1 X128 Y145.787 E.06827
G1 X125.772 Y145.405 E.06946
G1 X121.865 Y144.798 E.12148
G1 X118.327 Y143.018 E.1217
G1 X116.365 Y141.989 E.06806
G1 X114.764 Y140.405 E.06921
G1 X111.971 Y137.594 E.12174
G1 X110.942 Y135.633 E.06806
G1 X109.162 Y132.095 E.1217
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.942 Y116.327 E.12169
G1 X111.971 Y114.365 E.06806
G1 X113.555 Y112.764 E.06921
G1 X116.366 Y109.971 E.12174
G1 X118.327 Y108.942 E.06806
G1 X121.865 Y107.162 E.12169
G1 X128 Y106.213 E.19075
G1 X128.803 Y106.339 E.02499
G1 X134.095 Y107.162 E.16457
G1 X137.633 Y108.942 E.1217
G1 X138.875 Y109.59 E.04305
M73 P51 R21
G1 X139.594 Y109.971 E.025
G1 X141.196 Y111.555 E.06922
G1 X143.989 Y114.366 E.12174
G1 X145.018 Y116.327 E.06806
G1 X146.798 Y119.865 E.1217
G1 X147.405 Y123.772 E.12148
G1 X147.777 Y125.941 E.06762
; CHANGE_LAYER
; Z_HEIGHT: 36.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z36.6
G1 E.8 F2400
G1 F2400
G1 X147.403 Y128.201 E.06867
G1 X146.798 Y132.095 E.12108
G1 X145.023 Y135.623 E.12133
G1 X143.989 Y137.595 E.06843
G1 X142.396 Y139.205 E.06959
G1 X139.594 Y141.989 E.12136
G1 X137.623 Y143.023 E.06842
G1 X134.095 Y144.798 E.12133
G1 X130.201 Y145.403 E.1211
G1 X128 Y145.787 E.06866
G1 X125.759 Y145.403 E.06985
G1 X121.865 Y144.798 E.12109
G1 X118.337 Y143.023 E.12133
G1 X116.365 Y141.989 E.06843
G1 X114.755 Y140.396 E.06959
G1 X111.971 Y137.594 E.12136
G1 X110.937 Y135.623 E.06842
G1 X109.162 Y132.095 E.12133
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.937 Y116.337 E.12133
G1 X111.971 Y114.365 E.06843
G1 X113.564 Y112.755 E.06959
G1 X116.366 Y109.971 E.12136
G1 X118.337 Y108.937 E.06842
G1 X121.865 Y107.162 E.12133
G1 X128 Y106.213 E.19075
G1 X128.791 Y106.337 E.02461
G1 X134.095 Y107.162 E.16495
G1 X137.623 Y108.937 E.12133
G1 X138.886 Y109.596 E.04379
G1 X139.594 Y109.971 E.02462
G1 X141.205 Y111.564 E.0696
G1 X143.989 Y114.366 E.12136
G1 X145.023 Y116.337 E.06842
G1 X146.798 Y119.865 E.12133
G1 X147.403 Y123.759 E.12109
G1 X147.777 Y125.941 E.06801
; CHANGE_LAYER
; Z_HEIGHT: 36.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z36.8
G1 E.8 F2400
G1 F2400
G1 X147.401 Y128.214 E.06906
G1 X146.798 Y132.095 E.1207
G1 X145.029 Y135.611 E.12093
G1 X143.989 Y137.595 E.06883
G1 X142.388 Y139.214 E.06997
G1 X139.594 Y141.989 E.12097
G1 X137.611 Y143.029 E.06882
G1 X134.095 Y144.798 E.12093
G1 X130.213 Y145.401 E.12071
G1 X128 Y145.787 E.06905
G1 X125.747 Y145.401 E.07024
G1 X121.865 Y144.798 E.1207
G1 X118.349 Y143.029 E.12093
G1 X116.365 Y141.989 E.06883
G1 X114.746 Y140.388 E.06997
G1 X111.971 Y137.594 E.12097
G1 X110.931 Y135.611 E.06882
G1 X109.162 Y132.095 E.12093
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.931 Y116.349 E.12093
G1 X111.971 Y114.365 E.06883
G1 X113.572 Y112.746 E.06997
G1 X116.366 Y109.971 E.12097
G1 X118.349 Y108.931 E.06882
G1 X121.865 Y107.162 E.12093
G1 X128 Y106.213 E.19075
G1 X128.779 Y106.336 E.02423
G1 X134.095 Y107.162 E.16533
G1 X137.611 Y108.931 E.12094
G1 X138.897 Y109.602 E.04457
G1 X139.594 Y109.971 E.02425
G1 X141.214 Y111.572 E.06998
G1 X143.989 Y114.366 E.12097
G1 X145.029 Y116.349 E.06882
G1 X146.798 Y119.865 E.12093
G1 X147.401 Y123.747 E.1207
G1 X147.777 Y125.941 E.0684
; CHANGE_LAYER
; Z_HEIGHT: 37
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z37
G1 E.8 F2400
G1 F2400
G1 X147.399 Y128.226 E.06945
G1 X146.798 Y132.095 E.12031
G1 X145.035 Y135.6 E.12055
G1 X143.989 Y137.595 E.06921
G1 X142.379 Y139.223 E.07035
G1 X139.594 Y141.989 E.12059
G1 X137.6 Y143.035 E.0692
G1 X134.095 Y144.798 E.12055
G1 X130.226 Y145.399 E.12032
G1 X128 Y145.787 E.06944
G1 X125.734 Y145.399 E.07063
G1 X121.865 Y144.798 E.12032
G1 X118.36 Y143.035 E.12055
G1 X116.365 Y141.989 E.06921
G1 X114.737 Y140.379 E.07035
G1 X111.971 Y137.594 E.12059
G1 X110.925 Y135.6 E.0692
G1 X109.162 Y132.095 E.12055
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.925 Y116.36 E.12055
G1 X111.971 Y114.365 E.06921
G1 X113.581 Y112.737 E.07035
G1 X116.366 Y109.971 E.12059
G1 X118.36 Y108.925 E.0692
G1 X121.865 Y107.162 E.12055
G1 X128 Y106.213 E.19075
G1 X128.766 Y106.334 E.02385
G1 X134.095 Y107.162 E.16571
G1 X137.6 Y108.925 E.12055
G1 X138.908 Y109.608 E.04533
G1 X139.594 Y109.971 E.02387
G1 X141.223 Y111.581 E.07037
G1 X143.989 Y114.366 E.12059
G1 X145.035 Y116.36 E.0692
G1 X146.798 Y119.865 E.12055
G1 X147.399 Y123.734 E.12032
G1 X147.777 Y125.941 E.06879
; CHANGE_LAYER
; Z_HEIGHT: 37.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z37.2
G1 E.8 F2400
G1 F2400
G1 X147.397 Y128.239 E.06983
G1 X146.798 Y132.095 E.11992
G1 X145.041 Y135.588 E.12015
G1 X143.989 Y137.595 E.06961
G1 X142.37 Y139.232 E.07074
G1 X139.594 Y141.989 E.12021
G1 X137.588 Y143.041 E.0696
G1 X134.095 Y144.798 E.12015
G1 X130.238 Y145.397 E.11993
G1 X128 Y145.787 E.06982
G1 X125.722 Y145.397 E.07102
G1 X121.865 Y144.798 E.11993
G1 X118.372 Y143.041 E.12015
G1 X116.365 Y141.989 E.06961
G1 X114.728 Y140.37 E.07074
G1 X111.971 Y137.594 E.12021
G1 X110.919 Y135.588 E.0696
G1 X109.162 Y132.095 E.12015
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.919 Y116.372 E.12015
G1 X111.971 Y114.365 E.06961
G1 X113.59 Y112.728 E.07074
G1 X116.366 Y109.971 E.12021
G1 X118.372 Y108.919 E.0696
G1 X121.865 Y107.162 E.12015
G1 X128 Y106.213 E.19075
G1 X128.754 Y106.332 E.02347
G1 X134.095 Y107.162 E.16608
G1 X137.588 Y108.919 E.12015
G1 X138.919 Y109.613 E.04611
G1 X139.594 Y109.971 E.02349
G1 X141.232 Y111.59 E.07075
G1 X143.989 Y114.366 E.12021
G1 X145.041 Y116.372 E.0696
G1 X146.798 Y119.865 E.12015
G1 X147.397 Y123.722 E.11993
G1 X147.777 Y125.941 E.06918
; CHANGE_LAYER
; Z_HEIGHT: 37.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z37.4
G1 E.8 F2400
G1 F2400
G1 X147.395 Y128.251 E.07022
G1 X146.798 Y132.095 E.11953
G1 X145.046 Y135.578 E.11978
G1 X143.989 Y137.595 E.06998
G1 X142.362 Y139.241 E.07112
G1 X139.594 Y141.989 E.11983
G1 X137.578 Y143.046 E.06997
G1 X134.095 Y144.798 E.11978
G1 X130.251 Y145.395 E.11954
G1 X128 Y145.787 E.07021
G1 X125.709 Y145.395 E.07141
G1 X121.865 Y144.798 E.11954
G1 X118.382 Y143.046 E.11978
G1 X116.365 Y141.989 E.06998
G1 X114.719 Y140.362 E.07112
G1 X111.971 Y137.595 E.11983
G1 X110.914 Y135.578 E.06997
G1 X109.162 Y132.095 E.11978
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.914 Y116.382 E.11978
G1 X111.971 Y114.365 E.06998
G1 X113.598 Y112.719 E.07112
G1 X116.365 Y109.971 E.11983
G1 X118.382 Y108.914 E.06997
G1 X121.865 Y107.162 E.11978
G1 X128 Y106.213 E.19075
G1 X128.742 Y106.33 E.02309
G1 X134.095 Y107.162 E.16646
G1 X137.578 Y108.914 E.11978
G1 X138.93 Y109.619 E.04685
G1 X139.594 Y109.971 E.02311
G1 X141.241 Y111.598 E.07113
M73 P52 R21
G1 X143.989 Y114.366 E.11983
G1 X145.046 Y116.382 E.06997
G1 X146.798 Y119.865 E.11978
G1 X147.395 Y123.709 E.11954
G1 X147.777 Y125.941 E.06956
; CHANGE_LAYER
; Z_HEIGHT: 37.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z37.6
G1 E.8 F2400
G1 F2400
G1 X147.393 Y128.264 E.07061
G1 X146.798 Y132.095 E.11914
G1 X145.052 Y135.566 E.11939
G1 X143.989 Y137.595 E.07037
G1 X142.353 Y139.25 E.0715
G1 X139.594 Y141.989 E.11944
G1 X137.566 Y143.052 E.07036
G1 X134.095 Y144.798 E.11939
G1 X130.263 Y145.393 E.11915
G1 X128 Y145.787 E.0706
G1 X125.697 Y145.393 E.07179
G1 X121.865 Y144.798 E.11915
G1 X118.394 Y143.052 E.11939
G1 X116.365 Y141.989 E.07037
G1 X114.71 Y140.353 E.0715
G1 X111.971 Y137.595 E.11944
G1 X110.908 Y135.566 E.07036
G1 X109.162 Y132.095 E.11939
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.908 Y116.394 E.11939
G1 X111.971 Y114.365 E.07037
G1 X113.607 Y112.71 E.0715
G1 X116.365 Y109.971 E.11944
G1 X118.394 Y108.908 E.07036
G1 X121.865 Y107.162 E.11939
G1 X128 Y106.213 E.19075
G1 X128.73 Y106.328 E.02272
G1 X134.095 Y107.162 E.16684
G1 X137.566 Y108.908 E.11939
G1 X138.941 Y109.625 E.04763
G1 X139.594 Y109.971 E.02273
G1 X141.25 Y111.607 E.07151
G1 X143.989 Y114.366 E.11944
G1 X145.052 Y116.394 E.07036
G1 X146.798 Y119.865 E.11939
G1 X147.393 Y123.697 E.11915
G1 X147.777 Y125.941 E.06995
; CHANGE_LAYER
; Z_HEIGHT: 37.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z37.8
G1 E.8 F2400
G1 F2400
G1 X147.391 Y128.276 E.071
G1 X146.798 Y132.095 E.11875
G1 X145.058 Y135.555 E.119
G1 X143.989 Y137.595 E.07076
G1 X142.344 Y139.259 E.07188
G1 X139.595 Y141.989 E.11906
G1 X137.555 Y143.058 E.07076
G1 X134.095 Y144.798 E.119
G1 X130.276 Y145.391 E.11877
G1 X128 Y145.787 E.07099
G1 X125.684 Y145.391 E.07218
G1 X121.865 Y144.798 E.11876
G1 X118.405 Y143.058 E.119
G1 X116.365 Y141.989 E.07076
G1 X114.701 Y140.344 E.07188
G1 X111.971 Y137.595 E.11906
G1 X110.902 Y135.555 E.07076
G1 X109.162 Y132.095 E.119
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.902 Y116.405 E.119
G1 X111.971 Y114.365 E.07076
G1 X113.616 Y112.701 E.07188
G1 X116.365 Y109.971 E.11906
G1 X118.405 Y108.902 E.07076
G1 X121.865 Y107.162 E.119
G1 X128 Y106.213 E.19075
G1 X128.718 Y106.326 E.02234
G1 X134.095 Y107.162 E.16722
G1 X137.555 Y108.902 E.119
G1 X138.951 Y109.631 E.04839
G1 X139.594 Y109.971 E.02236
G1 X141.259 Y111.616 E.0719
G1 X143.989 Y114.365 E.11906
G1 X145.058 Y116.405 E.07076
G1 X146.798 Y119.865 E.119
G1 X147.391 Y123.684 E.11876
G1 X147.777 Y125.941 E.07034
; CHANGE_LAYER
; Z_HEIGHT: 38
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z38
G1 E.8 F2400
G1 F2400
G1 X147.389 Y128.289 E.07139
G1 X146.798 Y132.095 E.11837
G1 X145.063 Y135.544 E.11863
G1 X143.989 Y137.595 E.07113
G1 X142.336 Y139.268 E.07226
G1 X139.595 Y141.989 E.11868
G1 X137.544 Y143.063 E.07113
G1 X134.095 Y144.798 E.11863
G1 X130.288 Y145.389 E.11838
G1 X128 Y145.787 E.07138
G1 X125.672 Y145.389 E.07257
G1 X121.865 Y144.798 E.11837
G1 X118.416 Y143.063 E.11863
G1 X116.365 Y141.989 E.07113
G1 X114.692 Y140.336 E.07226
G1 X111.971 Y137.595 E.11868
G1 X110.897 Y135.544 E.07113
G1 X109.162 Y132.095 E.11863
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.897 Y116.416 E.11863
G1 X111.971 Y114.365 E.07113
G1 X113.624 Y112.692 E.07226
G1 X116.365 Y109.971 E.11868
G1 X118.416 Y108.897 E.07113
G1 X121.865 Y107.162 E.11863
G1 X128 Y106.213 E.19075
G1 X128.706 Y106.324 E.02196
G1 X134.095 Y107.162 E.1676
G1 X137.544 Y108.897 E.11862
G1 X138.962 Y109.636 E.04915
G1 X139.594 Y109.971 E.02198
G1 X141.268 Y111.624 E.07228
G1 X143.989 Y114.365 E.11868
G1 X145.063 Y116.416 E.07113
G1 X146.798 Y119.865 E.11863
G1 X147.389 Y123.672 E.11837
G1 X147.777 Y125.941 E.07073
; CHANGE_LAYER
; Z_HEIGHT: 38.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z38.2
G1 E.8 F2400
G1 F2400
G1 X147.387 Y128.301 E.07178
G1 X146.798 Y132.095 E.11798
G1 X145.069 Y135.533 E.11823
G1 X143.989 Y137.595 E.07154
G1 X142.327 Y139.277 E.07265
G1 X139.595 Y141.989 E.11829
G1 X137.533 Y143.069 E.07153
G1 X134.095 Y144.798 E.11823
G1 X130.301 Y145.387 E.11799
G1 X128 Y145.787 E.07176
G1 X125.659 Y145.387 E.07296
G1 X121.865 Y144.798 E.11799
G1 X118.427 Y143.069 E.11823
G1 X116.365 Y141.989 E.07154
G1 X114.683 Y140.327 E.07265
G1 X111.971 Y137.595 E.11829
G1 X110.891 Y135.533 E.07153
G1 X109.162 Y132.095 E.11823
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.891 Y116.427 E.11822
G1 X111.971 Y114.365 E.07154
G1 X113.633 Y112.683 E.07265
G1 X116.365 Y109.971 E.11829
G1 X118.427 Y108.891 E.07153
G1 X121.865 Y107.162 E.11822
G1 X128 Y106.213 E.19075
G1 X128.693 Y106.322 E.02158
G1 X134.095 Y107.162 E.16798
G1 X137.533 Y108.891 E.11824
G1 X138.973 Y109.642 E.04991
G1 X139.594 Y109.971 E.0216
G1 X141.277 Y111.633 E.07266
G1 X143.989 Y114.365 E.11829
G1 X145.069 Y116.427 E.07153
G1 X146.798 Y119.865 E.11823
G1 X147.387 Y123.659 E.11799
G1 X147.777 Y125.941 E.07112
; CHANGE_LAYER
; Z_HEIGHT: 38.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z38.4
G1 E.8 F2400
G1 F2400
G1 X147.385 Y128.314 E.07216
G1 X146.798 Y132.095 E.11759
G1 X145.075 Y135.522 E.11784
G1 X143.989 Y137.595 E.07192
G1 X142.318 Y139.286 E.07303
G1 X139.595 Y141.989 E.11791
G1 X137.522 Y143.075 E.07192
G1 X134.095 Y144.798 E.11784
G1 X130.313 Y145.385 E.1176
G1 X128 Y145.787 E.07215
G1 X125.647 Y145.385 E.07335
G1 X121.865 Y144.798 E.1176
G1 X118.438 Y143.075 E.11784
G1 X116.365 Y141.989 E.07192
G1 X114.674 Y140.318 E.07303
G1 X111.971 Y137.595 E.11791
G1 X110.885 Y135.522 E.07192
G1 X109.162 Y132.095 E.11784
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.885 Y116.438 E.11784
G1 X111.971 Y114.365 E.07192
G1 X113.642 Y112.674 E.07303
G1 X116.365 Y109.971 E.11791
G1 X118.438 Y108.885 E.07192
G1 X121.865 Y107.162 E.11784
G1 X128 Y106.213 E.19075
G1 X128.681 Y106.32 E.0212
G1 X134.095 Y107.162 E.16835
G1 X137.522 Y108.885 E.11784
G1 X138.984 Y109.648 E.05069
G1 X139.594 Y109.971 E.02122
G1 X141.286 Y111.642 E.07304
G1 X143.989 Y114.365 E.11791
G1 X145.075 Y116.438 E.07192
G1 X146.798 Y119.865 E.11784
G1 X147.385 Y123.647 E.1176
G1 X147.777 Y125.941 E.0715
; CHANGE_LAYER
; Z_HEIGHT: 38.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z38.6
G1 E.8 F2400
G1 F2400
G1 X147.384 Y128.326 E.07255
G1 X146.798 Y132.095 E.1172
G1 X145.081 Y135.51 E.11745
G1 X143.989 Y137.595 E.07231
G1 X142.31 Y139.295 E.07341
G1 X139.595 Y141.989 E.11753
G1 X137.51 Y143.081 E.0723
G1 X134.095 Y144.798 E.11745
G1 X130.326 Y145.384 E.11721
G1 X128 Y145.787 E.07254
G1 X125.634 Y145.384 E.07374
G1 X121.865 Y144.798 E.11721
G1 X118.45 Y143.081 E.11745
G1 X116.365 Y141.989 E.07231
G1 X114.665 Y140.31 E.07341
G1 X111.971 Y137.595 E.11753
G1 X110.879 Y135.51 E.0723
G1 X109.162 Y132.095 E.11745
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.879 Y116.45 E.11745
G1 X111.971 Y114.365 E.07231
G1 X113.65 Y112.665 E.07341
G1 X116.365 Y109.971 E.11753
G1 X118.45 Y108.879 E.0723
G1 X121.865 Y107.162 E.11745
G1 X128 Y106.213 E.19075
G1 X128.669 Y106.318 E.02082
G1 X134.095 Y107.162 E.16873
G1 X137.51 Y108.879 E.11744
G1 X138.995 Y109.654 E.05146
G1 X139.594 Y109.971 E.02084
G1 X141.295 Y111.65 E.07342
G1 X143.989 Y114.365 E.11753
G1 X145.081 Y116.45 E.0723
G1 X146.798 Y119.865 E.11745
G1 X147.384 Y123.634 E.11721
G1 X147.777 Y125.941 E.07189
; CHANGE_LAYER
; Z_HEIGHT: 38.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z38.8
G1 E.8 F2400
G1 F2400
G1 X147.382 Y128.339 E.07294
G1 X146.798 Y132.095 E.11681
G1 X145.086 Y135.499 E.11707
G1 X143.989 Y137.595 E.07269
G1 X142.301 Y139.304 E.07379
G1 X139.595 Y141.989 E.11715
G1 X137.499 Y143.086 E.07268
G1 X134.095 Y144.798 E.11707
G1 X130.338 Y145.382 E.11682
G1 X128 Y145.787 E.07293
G1 X125.622 Y145.382 E.07412
G1 X121.865 Y144.798 E.11682
G1 X118.461 Y143.086 E.11707
G1 X116.365 Y141.989 E.07269
G1 X114.656 Y140.301 E.07379
G1 X111.971 Y137.595 E.11715
G1 X110.874 Y135.499 E.07268
G1 X109.162 Y132.095 E.11707
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
M73 P53 R21
G1 X110.874 Y116.461 E.11707
G1 X111.971 Y114.365 E.07269
G1 X113.659 Y112.656 E.07379
G1 X116.365 Y109.971 E.11715
G1 X118.461 Y108.874 E.07268
G1 X121.865 Y107.162 E.11707
G1 X128 Y106.213 E.19075
G1 X128.657 Y106.316 E.02045
G1 X134.095 Y107.162 E.16911
G1 X137.499 Y108.874 E.11708
G1 X139.006 Y109.66 E.05221
G1 X139.594 Y109.971 E.02046
G1 X141.304 Y111.659 E.07381
G1 X143.989 Y114.365 E.11715
G1 X145.086 Y116.461 E.07268
G1 X146.798 Y119.865 E.11707
G1 X147.382 Y123.622 E.11682
G1 X147.777 Y125.941 E.07228
; CHANGE_LAYER
; Z_HEIGHT: 39
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z39
G1 E.8 F2400
G1 F2400
G1 X147.38 Y128.351 E.07333
G1 X146.798 Y132.095 E.11642
G1 X145.092 Y135.488 E.11668
G1 X143.989 Y137.595 E.07308
G1 X142.293 Y139.313 E.07417
G1 X139.595 Y141.989 E.11676
G1 X137.488 Y143.092 E.07308
G1 X134.095 Y144.798 E.11668
G1 X130.351 Y145.38 E.11644
G1 X128 Y145.787 E.07332
G1 X125.609 Y145.38 E.07451
G1 X121.865 Y144.798 E.11643
G1 X118.472 Y143.092 E.11668
G1 X116.365 Y141.989 E.07308
G1 X114.647 Y140.293 E.07417
G1 X111.971 Y137.595 E.11676
G1 X110.868 Y135.488 E.07308
G1 X109.162 Y132.095 E.11668
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.868 Y116.472 E.11668
G1 X111.971 Y114.365 E.07308
G1 X113.667 Y112.647 E.07417
G1 X116.365 Y109.971 E.11676
G1 X118.472 Y108.868 E.07308
G1 X121.865 Y107.162 E.11668
G1 X128 Y106.213 E.19075
G1 X128.645 Y106.314 E.02007
G1 X134.095 Y107.162 E.16949
G1 X137.488 Y108.868 E.11668
G1 X139.017 Y109.665 E.05298
G1 X139.594 Y109.971 E.02009
G1 X141.313 Y111.667 E.07419
G1 X143.989 Y114.365 E.11676
G1 X145.092 Y116.472 E.07308
G1 X146.798 Y119.865 E.11668
G1 X147.38 Y123.609 E.11643
G1 X147.777 Y125.941 E.07267
; CHANGE_LAYER
; Z_HEIGHT: 39.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z39.2
G1 E.8 F2400
G1 F2400
G1 X147.378 Y128.364 E.07372
G1 X146.798 Y132.095 E.11604
G1 X145.098 Y135.477 E.11628
G1 X143.989 Y137.595 E.07348
G1 X142.284 Y139.322 E.07456
G1 X139.595 Y141.989 E.11638
G1 X137.477 Y143.098 E.07347
G1 X134.095 Y144.798 E.11628
G1 X130.363 Y145.378 E.11605
G1 X128 Y145.787 E.0737
G1 X125.597 Y145.378 E.0749
G1 X121.865 Y144.798 E.11605
G1 X118.483 Y143.098 E.11628
G1 X116.365 Y141.989 E.07348
G1 X114.638 Y140.284 E.07456
G1 X111.971 Y137.595 E.11638
G1 X110.862 Y135.477 E.07347
G1 X109.162 Y132.095 E.11628
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.862 Y116.483 E.11628
G1 X111.971 Y114.365 E.07348
G1 X113.676 Y112.638 E.07456
G1 X116.365 Y109.971 E.11638
G1 X118.483 Y108.862 E.07347
G1 X121.865 Y107.162 E.11628
G1 X128 Y106.213 E.19075
G1 X128.633 Y106.312 E.01969
G1 X134.095 Y107.162 E.16987
G1 X137.477 Y108.862 E.11629
G1 X139.028 Y109.671 E.05375
G1 X139.594 Y109.971 E.01971
G1 X141.322 Y111.676 E.07457
G1 X143.989 Y114.365 E.11638
G1 X145.098 Y116.483 E.07347
G1 X146.798 Y119.865 E.11628
G1 X147.378 Y123.597 E.11605
G1 X147.777 Y125.941 E.07306
; CHANGE_LAYER
; Z_HEIGHT: 39.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z39.4
G1 E.8 F2400
G1 F2400
G1 X147.376 Y128.376 E.0741
G1 X146.798 Y132.095 E.11565
G1 X145.104 Y135.466 E.11591
G1 X143.989 Y137.595 E.07385
G1 X142.276 Y139.33 E.07492
G1 X139.595 Y141.989 E.11602
G1 X137.466 Y143.104 E.07384
G1 X134.095 Y144.798 E.11591
G1 X130.376 Y145.376 E.11566
G1 X128 Y145.787 E.07409
G1 X125.584 Y145.376 E.07529
G1 X121.865 Y144.798 E.11566
G1 X118.494 Y143.104 E.11591
G1 X116.365 Y141.989 E.07385
G1 X114.63 Y140.276 E.07492
G1 X111.971 Y137.595 E.11602
G1 X110.856 Y135.466 E.07384
G1 X109.162 Y132.095 E.11591
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.856 Y116.494 E.11591
G1 X111.971 Y114.365 E.07385
M73 P53 R20
G1 X113.684 Y112.63 E.07492
G1 X116.365 Y109.971 E.11602
G1 X118.494 Y108.856 E.07384
G1 X121.865 Y107.162 E.11591
G1 X128 Y106.213 E.19075
G1 X128.62 Y106.311 E.01931
G1 X134.095 Y107.162 E.17025
G1 X137.466 Y108.856 E.11591
G1 X139.038 Y109.677 E.0545
G1 X139.594 Y109.971 E.01933
G1 X141.33 Y111.684 E.07493
G1 X143.989 Y114.365 E.11602
G1 X145.104 Y116.494 E.07384
G1 X146.798 Y119.865 E.11591
G1 X147.376 Y123.584 E.11566
G1 X147.777 Y125.941 E.07345
; CHANGE_LAYER
; Z_HEIGHT: 39.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z39.6
G1 E.8 F2400
G1 F2400
G1 X147.374 Y128.389 E.07449
G1 X146.798 Y132.095 E.11526
G1 X145.109 Y135.455 E.11554
G1 X143.989 Y137.595 E.07423
G1 X142.267 Y139.339 E.0753
G1 X139.595 Y141.989 E.11564
G1 X137.455 Y143.109 E.07422
G1 X134.095 Y144.798 E.11554
G1 X130.388 Y145.374 E.11527
G1 X128 Y145.787 E.07448
G1 X125.572 Y145.374 E.07568
G1 X121.865 Y144.798 E.11527
G1 X118.505 Y143.109 E.11554
G1 X116.365 Y141.989 E.07423
G1 X114.621 Y140.267 E.0753
G1 X111.971 Y137.595 E.11564
G1 X110.851 Y135.455 E.07422
G1 X109.162 Y132.095 E.11554
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.851 Y116.505 E.11553
G1 X111.971 Y114.365 E.07423
G1 X113.693 Y112.621 E.0753
G1 X116.365 Y109.971 E.11564
G1 X118.505 Y108.851 E.07422
G1 X121.865 Y107.162 E.11553
G1 X128 Y106.213 E.19075
G1 X128.608 Y106.309 E.01893
G1 X134.095 Y107.162 E.17062
G1 X137.455 Y108.851 E.11553
G1 X139.049 Y109.683 E.05527
G1 X139.594 Y109.971 E.01895
G1 X141.339 Y111.693 E.07532
G1 X143.989 Y114.365 E.11564
G1 X145.109 Y116.505 E.07422
G1 X146.798 Y119.865 E.11554
G1 X147.374 Y123.572 E.11527
G1 X147.777 Y125.941 E.07383
; CHANGE_LAYER
; Z_HEIGHT: 39.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z39.8
G1 E.8 F2400
G1 F2400
G1 X147.372 Y128.401 E.07488
G1 X146.798 Y132.095 E.11487
G1 X145.115 Y135.443 E.11512
G1 X143.988 Y137.595 E.07464
G1 X142.258 Y139.348 E.07568
G1 X139.595 Y141.989 E.11525
G1 X137.443 Y143.115 E.07463
G1 X134.095 Y144.798 E.11512
G1 X130.401 Y145.372 E.11488
G1 X128 Y145.787 E.07487
G1 X125.559 Y145.372 E.07607
G1 X121.865 Y144.798 E.11488
G1 X118.517 Y143.115 E.11512
G1 X116.365 Y141.989 E.07464
G1 X114.612 Y140.258 E.07568
G1 X111.971 Y137.595 E.11525
G1 X110.845 Y135.443 E.07463
G1 X109.162 Y132.095 E.11512
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.845 Y116.517 E.11512
G1 X111.972 Y114.365 E.07464
G1 X113.702 Y112.612 E.07568
G1 X116.365 Y109.971 E.11525
G1 X118.517 Y108.845 E.07463
G1 X121.865 Y107.162 E.11512
G1 X128 Y106.213 E.19075
G1 X128.596 Y106.307 E.01855
G1 X134.095 Y107.162 E.171
G1 X137.443 Y108.845 E.11513
G1 X139.06 Y109.688 E.05604
G1 X139.594 Y109.971 E.01857
G1 X141.348 Y111.702 E.0757
G1 X143.989 Y114.365 E.11525
G1 X145.115 Y116.517 E.07463
G1 X146.798 Y119.865 E.11512
G1 X147.372 Y123.559 E.11488
G1 X147.777 Y125.941 E.07422
; CHANGE_LAYER
; Z_HEIGHT: 40
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z40
G1 E.8 F2400
G1 F2400
G1 X147.37 Y128.414 E.07527
G1 X146.798 Y132.095 E.11448
G1 X145.121 Y135.432 E.11474
G1 X143.988 Y137.595 E.07503
G1 X142.25 Y139.357 E.07607
G1 X139.595 Y141.989 E.11487
G1 X137.432 Y143.121 E.07502
G1 X134.095 Y144.798 E.11474
G1 X130.413 Y145.37 E.1145
G1 X128 Y145.787 E.07526
G1 X125.547 Y145.37 E.07645
G1 X121.865 Y144.798 E.11449
G1 X118.528 Y143.121 E.11474
G1 X116.365 Y141.989 E.07503
G1 X114.603 Y140.25 E.07607
G1 X111.971 Y137.595 E.11487
G1 X110.839 Y135.432 E.07502
G1 X109.162 Y132.095 E.11474
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.839 Y116.528 E.11474
G1 X111.971 Y114.365 E.07503
G1 X113.71 Y112.603 E.07607
G1 X116.365 Y109.971 E.11487
G1 X118.528 Y108.839 E.07502
G1 X121.865 Y107.162 E.11474
G1 X128 Y106.213 E.19075
G1 X128.584 Y106.305 E.01818
G1 X134.095 Y107.162 E.17138
G1 X137.432 Y108.839 E.11473
G1 X139.071 Y109.694 E.05682
G1 X139.594 Y109.971 E.0182
G1 X141.357 Y111.71 E.07608
G1 X143.989 Y114.365 E.11487
G1 X145.121 Y116.528 E.07502
G1 X146.798 Y119.865 E.11474
G1 X147.37 Y123.547 E.11449
G1 X147.777 Y125.941 E.07461
; CHANGE_LAYER
; Z_HEIGHT: 40.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z40.2
G1 E.8 F2400
G1 F2400
G1 X147.368 Y128.426 E.07566
G1 X146.798 Y132.095 E.1141
G1 X145.127 Y135.421 E.11438
G1 X143.988 Y137.595 E.07539
G1 X142.241 Y139.366 E.07647
M73 P54 R20
G1 X139.595 Y141.989 E.11447
G1 X137.421 Y143.127 E.07538
G1 X134.095 Y144.798 E.11438
G1 X130.426 Y145.368 E.11411
G1 X128 Y145.787 E.07564
G1 X125.534 Y145.368 E.07684
G1 X121.865 Y144.798 E.1141
G1 X118.539 Y143.127 E.11438
G1 X116.365 Y141.989 E.07539
G1 X114.594 Y140.241 E.07647
G1 X111.971 Y137.595 E.11447
G1 X110.833 Y135.421 E.07538
G1 X109.162 Y132.095 E.11438
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.833 Y116.539 E.11437
G1 X111.971 Y114.365 E.07539
G1 X113.719 Y112.594 E.07647
G1 X116.365 Y109.971 E.11447
G1 X118.539 Y108.833 E.07538
G1 X121.865 Y107.162 E.11437
G1 X128 Y106.213 E.19075
G1 X128.572 Y106.303 E.0178
G1 X134.095 Y107.162 E.17176
G1 X137.421 Y108.833 E.11437
G1 X139.082 Y109.7 E.05757
G1 X139.594 Y109.971 E.01782
G1 X141.366 Y111.719 E.07648
G1 X143.989 Y114.365 E.11447
G1 X145.127 Y116.539 E.07538
G1 X146.798 Y119.865 E.11438
G1 X147.368 Y123.534 E.1141
G1 X147.777 Y125.941 E.075
; CHANGE_LAYER
; Z_HEIGHT: 40.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z40.4
G1 E.8 F2400
G1 F2400
G1 X147.366 Y128.439 E.07605
G1 X146.798 Y132.095 E.11371
G1 X145.133 Y135.409 E.11396
G1 X143.988 Y137.595 E.0758
G1 X142.232 Y139.375 E.07685
G1 X139.595 Y141.989 E.11409
G1 X137.409 Y143.133 E.07579
G1 X134.095 Y144.798 E.11396
G1 X130.438 Y145.366 E.11372
G1 X128 Y145.787 E.07603
G1 X125.522 Y145.366 E.07723
G1 X121.865 Y144.798 E.11372
G1 X118.551 Y143.133 E.11396
G1 X116.365 Y141.988 E.0758
G1 X114.585 Y140.232 E.07685
G1 X111.971 Y137.595 E.11409
G1 X110.827 Y135.409 E.07579
G1 X109.162 Y132.095 E.11397
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.827 Y116.551 E.11396
G1 X111.972 Y114.365 E.0758
G1 X113.728 Y112.585 E.07685
G1 X116.365 Y109.971 E.11409
G1 X118.551 Y108.827 E.07579
G1 X121.865 Y107.162 E.11396
G1 X128 Y106.213 E.19075
G1 X128.56 Y106.301 E.01742
G1 X134.095 Y107.162 E.17214
G1 X137.41 Y108.827 E.11397
G1 X139.093 Y109.706 E.05834
G1 X139.594 Y109.971 E.01744
G1 X141.375 Y111.728 E.07686
G1 X143.989 Y114.365 E.11409
G1 X145.133 Y116.551 E.07579
G1 X146.798 Y119.865 E.11396
G1 X147.366 Y123.522 E.11372
G1 X147.777 Y125.941 E.07539
; CHANGE_LAYER
; Z_HEIGHT: 40.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z40.6
G1 E.8 F2400
G1 F2400
G1 X147.364 Y128.451 E.07643
G1 X146.798 Y132.095 E.11332
G1 X145.138 Y135.398 E.11359
G1 X143.988 Y137.595 E.07618
G1 X142.223 Y139.385 E.07725
G1 X139.595 Y141.989 E.11368
G1 X137.398 Y143.138 E.07617
G1 X134.095 Y144.798 E.11359
G1 X130.451 Y145.364 E.11333
G1 X128 Y145.787 E.07642
G1 X125.509 Y145.364 E.07762
G1 X121.865 Y144.798 E.11333
G1 X118.562 Y143.138 E.11359
G1 X116.365 Y141.989 E.07618
G1 X114.575 Y140.223 E.07725
G1 X111.971 Y137.595 E.11368
G1 X110.822 Y135.398 E.07617
G1 X109.162 Y132.095 E.11359
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.822 Y116.562 E.11358
G1 X111.972 Y114.365 E.07618
G1 X113.737 Y112.575 E.07725
G1 X116.365 Y109.971 E.11368
G1 X118.562 Y108.822 E.07617
G1 X121.865 Y107.162 E.11358
G1 X128 Y106.213 E.19075
G1 X128.547 Y106.299 E.01704
G1 X134.095 Y107.162 E.17252
G1 X137.398 Y108.822 E.11358
G1 X139.104 Y109.711 E.0591
G1 X139.594 Y109.971 E.01706
G1 X141.385 Y111.737 E.07727
G1 X143.989 Y114.365 E.11368
G1 X145.138 Y116.562 E.07617
G1 X146.798 Y119.865 E.11359
G1 X147.364 Y123.509 E.11333
G1 X147.777 Y125.941 E.07578
; CHANGE_LAYER
; Z_HEIGHT: 40.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z40.8
G1 E.8 F2400
G1 F2400
G1 X147.362 Y128.464 E.07682
G1 X146.798 Y132.095 E.11293
G1 X145.144 Y135.388 E.11322
G1 X143.988 Y137.595 E.07655
G1 X142.215 Y139.393 E.07761
G1 X139.595 Y141.989 E.11332
G1 X137.388 Y143.144 E.07654
G1 X134.095 Y144.798 E.11322
G1 X130.463 Y145.362 E.11294
G1 X128 Y145.787 E.07681
G1 X125.497 Y145.362 E.07801
G1 X121.865 Y144.798 E.11294
G1 X118.572 Y143.144 E.11322
G1 X116.365 Y141.989 E.07655
G1 X114.567 Y140.215 E.07761
G1 X111.971 Y137.595 E.11332
G1 X110.816 Y135.388 E.07654
G1 X109.162 Y132.095 E.11322
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.816 Y116.572 E.11321
G1 X111.972 Y114.365 E.07655
G1 X113.745 Y112.567 E.07761
G1 X116.365 Y109.971 E.11332
G1 X118.572 Y108.816 E.07654
G1 X121.865 Y107.162 E.11321
G1 X128 Y106.213 E.19075
G1 X128.535 Y106.297 E.01666
G1 X134.095 Y107.162 E.1729
G1 X137.387 Y108.816 E.11321
G1 X139.115 Y109.717 E.05986
G1 X139.594 Y109.971 E.01668
G1 X141.393 Y111.745 E.07763
G1 X143.989 Y114.365 E.11332
G1 X145.144 Y116.572 E.07654
G1 X146.798 Y119.865 E.11322
G1 X147.362 Y123.497 E.11294
G1 X147.777 Y125.941 E.07616
; CHANGE_LAYER
; Z_HEIGHT: 41
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z41
G1 E.8 F2400
G1 F2400
G1 X147.36 Y128.476 E.07721
G1 X146.798 Y132.095 E.11254
G1 X145.15 Y135.376 E.1128
G1 X143.988 Y137.595 E.07696
G1 X142.207 Y139.402 E.07798
G1 X139.595 Y141.989 E.11296
G1 X137.376 Y143.15 E.07695
G1 X134.095 Y144.798 E.1128
G1 X130.476 Y145.361 E.11256
G1 X128 Y145.787 E.0772
G1 X125.484 Y145.361 E.07839
G1 X121.865 Y144.798 E.11255
G1 X118.584 Y143.15 E.1128
G1 X116.365 Y141.988 E.07696
G1 X114.558 Y140.207 E.07798
G1 X111.971 Y137.595 E.11296
G1 X110.81 Y135.376 E.07695
G1 X109.162 Y132.095 E.11281
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.81 Y116.584 E.1128
G1 X111.972 Y114.365 E.07696
G1 X113.753 Y112.558 E.07798
G1 X116.365 Y109.971 E.11296
G1 X118.584 Y108.81 E.07695
G1 X121.865 Y107.162 E.1128
G1 X128 Y106.213 E.19075
G1 X128.523 Y106.295 E.01628
G1 X134.095 Y107.162 E.17327
G1 X137.376 Y108.81 E.11281
G1 X139.126 Y109.723 E.06064
G1 X139.595 Y109.971 E.01631
G1 X141.402 Y111.753 E.07799
G1 X143.989 Y114.365 E.11296
G1 X145.15 Y116.584 E.07695
G1 X146.798 Y119.865 E.1128
G1 X147.36 Y123.484 E.11255
G1 X147.777 Y125.941 E.07655
; CHANGE_LAYER
; Z_HEIGHT: 41.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z41.2
G1 E.8 F2400
G1 F2400
G1 X147.359 Y128.489 E.0776
G1 X146.798 Y132.095 E.11216
G1 X145.156 Y135.365 E.11243
G1 X143.988 Y137.595 E.07734
G1 X142.198 Y139.411 E.07836
G1 X139.595 Y141.989 E.11257
G1 X137.365 Y143.156 E.07733
G1 X134.095 Y144.798 E.11243
G1 X130.488 Y145.359 E.11217
G1 X128 Y145.787 E.07759
G1 X125.472 Y145.359 E.07878
G1 X121.865 Y144.798 E.11216
G1 X118.595 Y143.156 E.11243
G1 X116.365 Y141.988 E.07734
G1 X114.549 Y140.198 E.07836
G1 X111.971 Y137.595 E.11257
G1 X110.804 Y135.365 E.07733
G1 X109.162 Y132.095 E.11243
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.804 Y116.595 E.11242
G1 X111.972 Y114.365 E.07734
G1 X113.762 Y112.549 E.07836
G1 X116.365 Y109.971 E.11257
G1 X118.595 Y108.804 E.07733
G1 X121.865 Y107.162 E.11242
G1 X128 Y106.213 E.19075
G1 X128.511 Y106.293 E.01591
G1 X134.095 Y107.162 E.17365
G1 X137.365 Y108.804 E.11242
G1 X139.595 Y109.971 E.07733
G1 X141.411 Y111.762 E.07837
G1 X143.989 Y114.365 E.11257
G1 X145.156 Y116.595 E.07733
G1 X146.798 Y119.865 E.11243
G1 X147.359 Y123.472 E.11216
G1 X147.777 Y125.941 E.07694
; CHANGE_LAYER
; Z_HEIGHT: 41.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z41.4
G1 E.8 F2400
G1 F2400
G1 X147.357 Y128.501 E.07799
G1 X146.798 Y132.095 E.11177
G1 X145.161 Y135.354 E.11204
G1 X143.988 Y137.595 E.07773
G1 X142.189 Y139.42 E.07874
G1 X139.595 Y141.989 E.11219
G1 X137.354 Y143.161 E.07772
G1 X134.095 Y144.798 E.11204
G1 X130.501 Y145.357 E.11178
G1 X128 Y145.787 E.07797
G1 X125.459 Y145.357 E.07917
G1 X121.865 Y144.798 E.11178
G1 X118.606 Y143.161 E.11204
G1 X116.365 Y141.988 E.07773
G1 X114.54 Y140.189 E.07874
G1 X111.971 Y137.595 E.11219
G1 X110.799 Y135.354 E.07772
G1 X109.162 Y132.095 E.11204
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.799 Y116.606 E.11204
G1 X111.972 Y114.365 E.07773
G1 X113.771 Y112.54 E.07874
G1 X116.365 Y109.971 E.11219
G1 X118.606 Y108.799 E.07772
G1 X121.865 Y107.162 E.11204
G1 X128 Y106.213 E.19075
G1 X128.499 Y106.291 E.01553
G1 X134.095 Y107.162 E.17403
G1 X137.354 Y108.799 E.11204
G1 X139.595 Y109.971 E.07771
M73 P55 R20
G1 X141.42 Y111.771 E.07876
G1 X143.989 Y114.365 E.11219
G1 X145.161 Y116.606 E.07772
G1 X146.798 Y119.865 E.11204
G1 X147.357 Y123.459 E.11178
G1 X147.777 Y125.941 E.07733
; CHANGE_LAYER
; Z_HEIGHT: 41.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z41.6
G1 E.8 F2400
G1 F2400
G1 X147.355 Y128.513 E.07837
G1 X146.798 Y132.095 E.11138
G1 X145.167 Y135.342 E.11164
G1 X143.988 Y137.595 E.07812
G1 X142.18 Y139.429 E.07916
G1 X139.595 Y141.989 E.11177
G1 X137.342 Y143.167 E.07811
G1 X134.095 Y144.798 E.11164
G1 X130.513 Y145.355 E.11139
G1 X128 Y145.787 E.07836
G1 X125.447 Y145.355 E.07956
G1 X121.865 Y144.798 E.11139
G1 X118.618 Y143.167 E.11164
G1 X116.365 Y141.988 E.07812
G1 X114.531 Y140.18 E.07916
G1 X111.971 Y137.595 E.11177
G1 X110.793 Y135.342 E.07811
G1 X109.162 Y132.095 E.11165
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.793 Y116.618 E.11164
G1 X111.972 Y114.365 E.07812
G1 X113.78 Y112.531 E.07916
G1 X116.365 Y109.971 E.11177
G1 X118.618 Y108.793 E.07811
G1 X121.865 Y107.162 E.11164
G1 X128 Y106.213 E.19075
G1 X128.487 Y106.289 E.01515
G1 X134.095 Y107.162 E.17441
G1 X137.342 Y108.793 E.11164
G1 X139.595 Y109.972 E.07812
G1 X141.429 Y111.78 E.07916
G1 X143.989 Y114.365 E.11177
G1 X145.167 Y116.618 E.07811
G1 X146.798 Y119.865 E.11164
G1 X147.355 Y123.447 E.11139
G1 X147.777 Y125.941 E.07772
; CHANGE_LAYER
; Z_HEIGHT: 41.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z41.8
G1 E.8 F2400
G1 F2400
G1 X147.353 Y128.526 E.07876
G1 X146.798 Y132.095 E.11099
G1 X145.173 Y135.331 E.11127
G1 X143.988 Y137.595 E.0785
G1 X142.172 Y139.438 E.07952
G1 X139.595 Y141.989 E.11141
G1 X137.331 Y143.173 E.07849
G1 X134.095 Y144.798 E.11127
G1 X130.526 Y145.353 E.111
G1 X128 Y145.787 E.07875
G1 X125.434 Y145.353 E.07995
G1 X121.865 Y144.798 E.111
G1 X118.629 Y143.173 E.11127
G1 X116.365 Y141.988 E.0785
G1 X114.522 Y140.172 E.07952
G1 X111.971 Y137.595 E.11141
G1 X110.787 Y135.331 E.07849
G1 X109.162 Y132.095 E.11127
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.787 Y116.629 E.11126
G1 X111.972 Y114.365 E.0785
G1 X113.788 Y112.522 E.07952
G1 X116.365 Y109.971 E.11141
G1 X118.629 Y108.787 E.07849
G1 X121.865 Y107.162 E.11126
G1 X128 Y106.213 E.19075
G1 X128.474 Y106.288 E.01477
G1 X134.095 Y107.162 E.17479
G1 X137.331 Y108.787 E.11127
G1 X139.595 Y109.972 E.0785
G1 X141.438 Y111.788 E.07952
G1 X143.989 Y114.365 E.11141
G1 X145.173 Y116.629 E.07849
G1 X146.798 Y119.865 E.11127
G1 X147.353 Y123.434 E.111
G1 X147.777 Y125.941 E.07811
; CHANGE_LAYER
; Z_HEIGHT: 42
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z42
G1 E.8 F2400
G1 F2400
G1 X147.351 Y128.538 E.07915
G1 X146.798 Y132.095 E.1106
G1 X145.179 Y135.32 E.11088
G1 X143.988 Y137.595 E.07889
G1 X142.163 Y139.447 E.0799
G1 X139.595 Y141.989 E.11102
G1 X137.32 Y143.179 E.07888
G1 X134.095 Y144.798 E.11088
G1 X130.538 Y145.351 E.11061
G1 X128 Y145.787 E.07914
G1 X125.422 Y145.351 E.08034
G1 X121.865 Y144.798 E.11061
G1 X118.64 Y143.179 E.11088
G1 X116.365 Y141.988 E.07889
G1 X114.513 Y140.163 E.0799
G1 X111.971 Y137.595 E.11102
G1 X110.781 Y135.32 E.07888
G1 X109.162 Y132.095 E.11088
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.781 Y116.64 E.11088
G1 X111.972 Y114.365 E.07889
G1 X113.797 Y112.513 E.0799
G1 X116.365 Y109.971 E.11102
G1 X118.64 Y108.781 E.07888
G1 X121.865 Y107.162 E.11088
G1 X128 Y106.213 E.19075
G1 X128.462 Y106.286 E.01439
G1 X134.095 Y107.162 E.17517
G1 X137.32 Y108.781 E.11088
G1 X139.595 Y109.972 E.07889
G1 X141.447 Y111.797 E.0799
G1 X143.989 Y114.365 E.11102
G1 X145.179 Y116.64 E.07888
G1 X146.798 Y119.865 E.11088
G1 X147.351 Y123.422 E.11061
G1 X147.777 Y125.941 E.07849
; CHANGE_LAYER
; Z_HEIGHT: 42.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z42.2
G1 E.8 F2400
G1 F2400
G1 X147.349 Y128.551 E.07954
G1 X146.798 Y132.095 E.11021
G1 X145.184 Y135.309 E.11049
G1 X143.988 Y137.595 E.07927
G1 X142.155 Y139.456 E.08027
G1 X139.595 Y141.989 E.11066
G1 X137.309 Y143.184 E.07927
G1 X134.095 Y144.798 E.11049
G1 X130.551 Y145.349 E.11023
G1 X128 Y145.787 E.07953
G1 X125.409 Y145.349 E.08072
G1 X121.865 Y144.798 E.11022
G1 X118.651 Y143.184 E.11049
G1 X116.365 Y141.988 E.07927
G1 X114.504 Y140.155 E.08027
G1 X111.971 Y137.595 E.11066
G1 X110.776 Y135.309 E.07927
G1 X109.162 Y132.095 E.11049
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.776 Y116.651 E.11049
G1 X111.972 Y114.365 E.07927
G1 X113.805 Y112.504 E.08027
G1 X116.365 Y109.971 E.11066
G1 X118.651 Y108.776 E.07927
G1 X121.865 Y107.162 E.11049
G1 X128 Y106.213 E.19075
G1 X128.45 Y106.284 E.01401
G1 X134.095 Y107.162 E.17554
G1 X137.309 Y108.776 E.11049
G1 X139.595 Y109.972 E.07927
G1 X141.456 Y111.805 E.08027
G1 X143.989 Y114.365 E.11066
G1 X145.184 Y116.651 E.07927
G1 X146.798 Y119.865 E.11049
G1 X147.349 Y123.409 E.11022
G1 X147.777 Y125.941 E.07888
; CHANGE_LAYER
; Z_HEIGHT: 42.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z42.4
G1 E.8 F2400
G1 F2400
G1 X147.347 Y128.563 E.07993
G1 X146.798 Y132.095 E.10983
G1 X145.19 Y135.298 E.11011
G1 X143.988 Y137.595 E.07966
G1 X142.146 Y139.465 E.08065
G1 X139.595 Y141.989 E.11028
G1 X137.298 Y143.19 E.07965
G1 X134.095 Y144.798 E.11011
G1 X130.563 Y145.347 E.10984
G1 X128 Y145.787 E.07992
G1 X125.397 Y145.347 E.08111
M73 P55 R19
G1 X121.865 Y144.798 E.10984
G1 X118.662 Y143.19 E.11011
G1 X116.365 Y141.988 E.07966
G1 X114.495 Y140.146 E.08065
G1 X111.971 Y137.595 E.11028
G1 X110.77 Y135.298 E.07965
G1 X109.162 Y132.095 E.11011
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.77 Y116.662 E.1101
G1 X111.972 Y114.365 E.07966
G1 X113.814 Y112.496 E.08065
G1 X116.365 Y109.971 E.11028
G1 X118.662 Y108.77 E.07965
G1 X121.865 Y107.162 E.1101
G1 X128 Y106.213 E.19076
G1 X128.438 Y106.282 E.01364
G1 X134.095 Y107.162 E.17592
G1 X137.298 Y108.77 E.11011
G1 X139.595 Y109.972 E.07966
G1 X141.464 Y111.814 E.08065
G1 X143.989 Y114.365 E.11028
G1 X145.19 Y116.662 E.07965
G1 X146.798 Y119.865 E.11011
G1 X147.347 Y123.397 E.10984
G1 X147.777 Y125.941 E.07927
; CHANGE_LAYER
; Z_HEIGHT: 42.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z42.6
G1 E.8 F2400
G1 F2400
G1 X147.345 Y128.576 E.08032
G1 X146.798 Y132.095 E.10944
G1 X145.196 Y135.286 E.1097
G1 X143.988 Y137.595 E.08006
G1 X142.137 Y139.474 E.08105
G1 X139.595 Y141.989 E.10988
G1 X137.286 Y143.196 E.08006
G1 X134.095 Y144.798 E.1097
G1 X130.576 Y145.345 E.10945
G1 X128 Y145.787 E.0803
G1 X125.384 Y145.345 E.0815
G1 X121.865 Y144.798 E.10945
G1 X118.674 Y143.196 E.1097
G1 X116.365 Y141.988 E.08006
G1 X114.486 Y140.137 E.08105
G1 X111.971 Y137.595 E.10988
G1 X110.764 Y135.286 E.08006
G1 X109.162 Y132.095 E.1097
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.764 Y116.674 E.1097
G1 X111.972 Y114.365 E.08006
G1 X113.823 Y112.486 E.08105
G1 X116.365 Y109.971 E.10988
G1 X118.674 Y108.764 E.08006
G1 X121.865 Y107.162 E.1097
G1 X128 Y106.213 E.19076
G1 X128.426 Y106.28 E.01326
G1 X134.095 Y107.162 E.1763
G1 X137.286 Y108.764 E.1097
G1 X139.595 Y109.972 E.08006
G1 X141.474 Y111.823 E.08105
G1 X143.989 Y114.365 E.10988
G1 X145.196 Y116.674 E.08006
G1 X146.798 Y119.865 E.1097
G1 X147.345 Y123.384 E.10945
G1 X147.777 Y125.941 E.07966
; CHANGE_LAYER
; Z_HEIGHT: 42.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z42.8
G1 E.8 F2400
G1 F2400
G1 X147.343 Y128.588 E.0807
G1 X146.798 Y132.095 E.10905
G1 X145.202 Y135.275 E.10933
G1 X143.988 Y137.595 E.08043
G1 X142.128 Y139.483 E.08143
G1 X139.595 Y141.989 E.1095
G1 X137.275 Y143.202 E.08043
G1 X134.095 Y144.798 E.10933
G1 X130.588 Y145.343 E.10906
G1 X128 Y145.787 E.08069
G1 X125.372 Y145.343 E.08189
G1 X121.865 Y144.798 E.10906
G1 X118.685 Y143.202 E.10933
G1 X116.365 Y141.988 E.08043
G1 X114.477 Y140.128 E.08143
G1 X111.971 Y137.595 E.1095
G1 X110.758 Y135.275 E.08043
G1 X109.162 Y132.095 E.10933
M73 P56 R19
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.758 Y116.685 E.10933
G1 X111.972 Y114.365 E.08043
G1 X113.832 Y112.477 E.08143
G1 X116.365 Y109.971 E.1095
G1 X118.685 Y108.758 E.08043
G1 X121.865 Y107.162 E.10933
G1 X128 Y106.213 E.19076
G1 X128.414 Y106.278 E.01288
G1 X134.095 Y107.162 E.17668
G1 X137.275 Y108.758 E.10933
G1 X139.595 Y109.972 E.08043
G1 X141.483 Y111.832 E.08143
G1 X143.989 Y114.365 E.1095
G1 X145.202 Y116.685 E.08043
G1 X146.798 Y119.865 E.10933
G1 X147.343 Y123.372 E.10906
G1 X147.777 Y125.941 E.08004
; CHANGE_LAYER
; Z_HEIGHT: 43
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z43
G1 E.8 F2400
G1 F2400
G1 X147.341 Y128.601 E.08109
G1 X146.798 Y132.095 E.10866
G1 X145.207 Y135.264 E.10895
G1 X143.988 Y137.595 E.08082
G1 X142.12 Y139.492 E.08182
G1 X139.595 Y141.989 E.10911
G1 X137.264 Y143.207 E.08081
G1 X134.095 Y144.798 E.10895
G1 X130.601 Y145.341 E.10867
G1 X128 Y145.787 E.08108
G1 X125.359 Y145.341 E.08228
G1 X121.865 Y144.798 E.10867
G1 X118.696 Y143.207 E.10895
G1 X116.365 Y141.988 E.08082
G1 X114.468 Y140.12 E.08182
G1 X111.971 Y137.595 E.10911
G1 X110.753 Y135.264 E.08081
G1 X109.162 Y132.095 E.10895
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.753 Y116.696 E.10894
G1 X111.972 Y114.365 E.08082
G1 X113.84 Y112.468 E.08182
G1 X116.365 Y109.971 E.10911
G1 X118.696 Y108.753 E.08081
G1 X121.865 Y107.162 E.10894
G1 X128 Y106.213 E.19076
G1 X128.402 Y106.276 E.0125
G1 X134.095 Y107.162 E.17706
G1 X137.264 Y108.753 E.10895
G1 X139.595 Y109.972 E.08082
G1 X141.492 Y111.84 E.08182
G1 X143.989 Y114.365 E.10911
G1 X145.207 Y116.696 E.08081
G1 X146.798 Y119.865 E.10895
G1 X147.341 Y123.359 E.10867
G1 X147.777 Y125.941 E.08043
; CHANGE_LAYER
; Z_HEIGHT: 43.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z43.2
G1 E.8 F2400
G1 F2400
G1 X147.339 Y128.613 E.08148
G1 X146.798 Y132.095 E.10827
G1 X145.213 Y135.253 E.10855
G1 X143.988 Y137.595 E.08121
G1 X142.112 Y139.5 E.08218
G1 X139.595 Y141.989 E.10875
G1 X137.253 Y143.213 E.08121
G1 X134.095 Y144.798 E.10855
G1 X130.613 Y145.339 E.10829
G1 X128 Y145.787 E.08147
G1 X125.347 Y145.339 E.08267
G1 X121.865 Y144.798 E.10828
G1 X118.707 Y143.213 E.10855
G1 X116.365 Y141.988 E.08121
G1 X114.46 Y140.112 E.08218
G1 X111.971 Y137.595 E.10875
G1 X110.747 Y135.253 E.08121
G1 X109.162 Y132.095 E.10855
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.747 Y116.707 E.10855
G1 X111.972 Y114.365 E.08121
G1 X113.848 Y112.46 E.08218
G1 X116.365 Y109.971 E.10875
G1 X118.707 Y108.747 E.08121
G1 X121.865 Y107.162 E.10855
G1 X128 Y106.213 E.19076
G1 X128.389 Y106.274 E.01212
G1 X134.095 Y107.162 E.17744
G1 X137.253 Y108.747 E.10855
G1 X139.595 Y109.972 E.08121
G1 X141.5 Y111.848 E.08218
G1 X143.989 Y114.365 E.10875
G1 X145.213 Y116.707 E.08121
G1 X146.798 Y119.865 E.10855
G1 X147.339 Y123.347 E.10828
G1 X147.777 Y125.941 E.08082
; CHANGE_LAYER
; Z_HEIGHT: 43.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z43.4
G1 E.8 F2400
G1 F2400
G1 X147.337 Y128.626 E.08187
G1 X146.798 Y132.095 E.10789
G1 X145.219 Y135.242 E.10817
G1 X143.988 Y137.595 E.08159
G1 X142.103 Y139.51 E.08258
G1 X139.595 Y141.989 E.10835
G1 X137.242 Y143.219 E.08159
G1 X134.095 Y144.798 E.10817
G1 X130.625 Y145.337 E.1079
G1 X128 Y145.787 E.08186
G1 X125.334 Y145.337 E.08305
G1 X121.865 Y144.798 E.1079
G1 X118.718 Y143.219 E.10817
G1 X116.365 Y141.988 E.08159
G1 X114.45 Y140.103 E.08258
G1 X111.972 Y137.595 E.10835
G1 X110.741 Y135.242 E.08159
G1 X109.162 Y132.095 E.10817
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.741 Y116.718 E.10817
G1 X111.972 Y114.365 E.08159
G1 X113.857 Y112.45 E.08258
G1 X116.365 Y109.972 E.10835
G1 X118.718 Y108.741 E.08159
G1 X121.865 Y107.162 E.10817
G1 X128 Y106.213 E.19076
G1 X128.377 Y106.272 E.01175
G1 X134.095 Y107.162 E.17781
G1 X137.242 Y108.741 E.10817
G1 X139.595 Y109.972 E.08159
G1 X141.51 Y111.857 E.08258
G1 X143.988 Y114.365 E.10835
G1 X145.219 Y116.718 E.08159
G1 X146.798 Y119.865 E.10817
G1 X147.337 Y123.334 E.1079
G1 X147.777 Y125.941 E.08121
; CHANGE_LAYER
; Z_HEIGHT: 43.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z43.6
G1 E.8 F2400
G1 F2400
G1 X147.335 Y128.638 E.08226
G1 X146.798 Y132.095 E.1075
G1 X145.225 Y135.231 E.10779
G1 X143.988 Y137.595 E.08198
G1 X142.094 Y139.519 E.08296
G1 X139.595 Y141.989 E.10797
G1 X137.231 Y143.225 E.08197
G1 X134.095 Y144.798 E.10779
G1 X130.638 Y145.336 E.10751
G1 X128 Y145.787 E.08224
G1 X125.322 Y145.336 E.08344
G1 X121.865 Y144.798 E.10751
G1 X118.729 Y143.225 E.10779
G1 X116.365 Y141.988 E.08198
G1 X114.441 Y140.094 E.08296
G1 X111.971 Y137.595 E.10797
G1 X110.735 Y135.231 E.08197
G1 X109.162 Y132.095 E.10779
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.735 Y116.729 E.10778
G1 X111.972 Y114.365 E.08198
G1 X113.866 Y112.441 E.08296
G1 X116.365 Y109.972 E.10797
G1 X118.729 Y108.735 E.08197
G1 X121.865 Y107.162 E.10778
G1 X128 Y106.213 E.19076
G1 X128.365 Y106.27 E.01137
G1 X134.095 Y107.162 E.17819
G1 X137.231 Y108.735 E.10779
G1 X139.595 Y109.972 E.08198
G1 X141.519 Y111.866 E.08296
G1 X143.988 Y114.365 E.10797
G1 X145.225 Y116.729 E.08197
G1 X146.798 Y119.865 E.10779
G1 X147.336 Y123.322 E.10751
G1 X147.777 Y125.941 E.0816
; CHANGE_LAYER
; Z_HEIGHT: 43.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z43.8
G1 E.8 F2400
G1 F2400
G1 X147.334 Y128.651 E.08264
G1 X146.798 Y132.095 E.10711
G1 X145.231 Y135.219 E.10739
G1 X143.988 Y137.595 E.08238
G1 X142.085 Y139.528 E.08334
G1 X139.595 Y141.989 E.10758
G1 X137.219 Y143.231 E.08237
G1 X134.095 Y144.798 E.10739
G1 X130.65 Y145.334 E.10712
G1 X128 Y145.787 E.08263
G1 X125.309 Y145.334 E.08383
G1 X121.865 Y144.798 E.10712
G1 X118.741 Y143.231 E.10739
G1 X116.365 Y141.988 E.08238
G1 X114.432 Y140.085 E.08334
G1 X111.972 Y137.595 E.10758
G1 X110.729 Y135.219 E.08237
G1 X109.162 Y132.095 E.10739
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.729 Y116.741 E.10739
G1 X111.972 Y114.365 E.08238
G1 X113.875 Y112.432 E.08334
G1 X116.365 Y109.972 E.10758
G1 X118.741 Y108.729 E.08237
G1 X121.865 Y107.162 E.10739
G1 X128 Y106.213 E.19076
G1 X128.353 Y106.268 E.01099
G1 X134.095 Y107.162 E.17857
G1 X137.219 Y108.729 E.10739
G1 X139.595 Y109.972 E.08238
G1 X141.528 Y111.875 E.08334
G1 X143.988 Y114.365 E.10758
G1 X145.231 Y116.741 E.08237
G1 X146.798 Y119.865 E.10739
G1 X147.334 Y123.309 E.10712
G1 X147.777 Y125.941 E.08199
; CHANGE_LAYER
; Z_HEIGHT: 44
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z44
G1 E.8 F2400
G1 F2400
G1 X147.332 Y128.663 E.08303
G1 X146.798 Y132.095 E.10672
G1 X145.236 Y135.208 E.10701
G1 X143.988 Y137.595 E.08275
G1 X142.077 Y139.536 E.08371
G1 X139.595 Y141.988 E.10722
G1 X137.208 Y143.236 E.08275
G1 X134.095 Y144.798 E.10701
G1 X130.663 Y145.332 E.10673
G1 X128 Y145.787 E.08302
G1 X125.297 Y145.332 E.08422
G1 X121.865 Y144.798 E.10673
G1 X118.752 Y143.236 E.10701
G1 X116.365 Y141.988 E.08275
G1 X114.424 Y140.077 E.08371
G1 X111.972 Y137.595 E.10722
G1 X110.724 Y135.208 E.08275
G1 X109.162 Y132.095 E.10701
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.724 Y116.752 E.10701
G1 X111.972 Y114.365 E.08275
G1 X113.883 Y112.424 E.08371
G1 X116.365 Y109.972 E.10722
G1 X118.752 Y108.724 E.08275
G1 X121.865 Y107.162 E.10701
G1 X128 Y106.213 E.19076
G1 X128.341 Y106.266 E.01061
G1 X134.095 Y107.162 E.17895
G1 X137.208 Y108.724 E.10701
G1 X139.595 Y109.972 E.08275
G1 X141.536 Y111.883 E.08371
G1 X143.988 Y114.365 E.10722
G1 X145.236 Y116.752 E.08275
G1 X146.798 Y119.865 E.10701
G1 X147.332 Y123.297 E.10673
G1 X147.777 Y125.941 E.08238
; CHANGE_LAYER
; Z_HEIGHT: 44.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
M73 P57 R19
G1 Z44.2
G1 E.8 F2400
G1 F2400
G1 X147.33 Y128.676 E.08342
G1 X146.798 Y132.095 E.10633
G1 X145.242 Y135.197 E.10662
G1 X143.988 Y137.595 E.08315
G1 X142.068 Y139.545 E.08411
G1 X139.595 Y141.988 E.10682
G1 X137.197 Y143.242 E.08314
G1 X134.095 Y144.798 E.10662
G1 X130.675 Y145.33 E.10635
G1 X128 Y145.787 E.08341
G1 X125.284 Y145.33 E.08461
G1 X121.865 Y144.798 E.10634
G1 X118.763 Y143.242 E.10662
G1 X116.365 Y141.988 E.08315
G1 X114.415 Y140.068 E.08411
G1 X111.972 Y137.595 E.10682
G1 X110.718 Y135.197 E.08314
G1 X109.162 Y132.095 E.10662
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.718 Y116.763 E.10662
G1 X111.972 Y114.365 E.08315
G1 X113.892 Y112.415 E.08411
G1 X116.365 Y109.972 E.10682
G1 X118.763 Y108.718 E.08314
G1 X121.865 Y107.162 E.10662
G1 X128 Y106.213 E.19076
G1 X128.329 Y106.264 E.01023
G1 X134.095 Y107.162 E.17933
G1 X137.197 Y108.718 E.10662
G1 X139.595 Y109.972 E.08314
G1 X142.068 Y112.415 E.10682
G1 X143.988 Y114.365 E.08411
G1 X145.242 Y116.763 E.08315
G1 X146.798 Y119.865 E.10662
G1 X147.33 Y123.284 E.10634
G1 X147.777 Y125.941 E.08276
; CHANGE_LAYER
; Z_HEIGHT: 44.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z44.4
G1 E.8 F2400
G1 F2400
G1 X147.328 Y128.688 E.08381
G1 X146.798 Y132.095 E.10595
G1 X145.248 Y135.186 E.10623
G1 X143.988 Y137.595 E.08354
G1 X142.059 Y139.554 E.08449
G1 X139.595 Y141.988 E.10644
G1 X137.186 Y143.248 E.08353
G1 X134.095 Y144.798 E.10623
G1 X130.688 Y145.328 E.10596
G1 X128 Y145.787 E.0838
G1 X125.272 Y145.328 E.08499
G1 X121.865 Y144.798 E.10596
G1 X118.774 Y143.248 E.10623
G1 X116.365 Y141.988 E.08354
G1 X114.406 Y140.059 E.08449
G1 X111.972 Y137.595 E.10644
G1 X110.712 Y135.186 E.08353
G1 X109.162 Y132.095 E.10623
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.712 Y116.774 E.10623
G1 X111.972 Y114.365 E.08354
G1 X113.901 Y112.406 E.08449
G1 X116.365 Y109.972 E.10644
G1 X118.774 Y108.712 E.08353
G1 X121.865 Y107.162 E.10623
G1 X128 Y106.213 E.19076
G1 X128.316 Y106.263 E.00985
G1 X134.095 Y107.162 E.17971
G1 X137.186 Y108.712 E.10623
G1 X139.595 Y109.972 E.08353
G1 X142.059 Y112.406 E.10644
G1 X143.988 Y114.365 E.08449
G1 X145.248 Y116.774 E.08354
G1 X146.798 Y119.865 E.10623
G1 X147.328 Y123.272 E.10596
G1 X147.777 Y125.941 E.08315
; CHANGE_LAYER
; Z_HEIGHT: 44.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z44.6
G1 E.8 F2400
G1 F2400
G1 X147.326 Y128.701 E.0842
G1 X146.798 Y132.095 E.10556
G1 X145.254 Y135.174 E.10585
G1 X143.988 Y137.595 E.08392
G1 X142.051 Y139.563 E.08485
G1 X139.595 Y141.988 E.10607
G1 X137.174 Y143.254 E.08392
G1 X134.095 Y144.798 E.10585
G1 X130.7 Y145.326 E.10557
G1 X128 Y145.787 E.08418
G1 X125.26 Y145.326 E.08538
G1 X121.865 Y144.798 E.10557
G1 X118.786 Y143.254 E.10585
G1 X116.365 Y141.988 E.08392
G1 X114.397 Y140.051 E.08485
G1 X111.972 Y137.595 E.10607
G1 X110.706 Y135.174 E.08392
G1 X109.162 Y132.095 E.10585
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.706 Y116.786 E.10584
G1 X111.972 Y114.365 E.08392
G1 X113.909 Y112.397 E.08485
G1 X116.365 Y109.972 E.10607
G1 X118.786 Y108.706 E.08392
G1 X121.865 Y107.162 E.10584
G1 X128 Y106.213 E.19076
G1 X128.304 Y106.261 E.00948
G1 X134.095 Y107.162 E.18008
G1 X137.174 Y108.706 E.10585
G1 X139.595 Y109.972 E.08392
G1 X142.051 Y112.397 E.10607
G1 X143.988 Y114.365 E.08485
G1 X145.254 Y116.786 E.08392
G1 X146.798 Y119.865 E.10585
G1 X147.326 Y123.26 E.10557
G1 X147.777 Y125.941 E.08354
; CHANGE_LAYER
; Z_HEIGHT: 44.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z44.8
G1 E.8 F2400
G1 F2400
G1 X147.324 Y128.713 E.08458
G1 X146.798 Y132.095 E.10517
G1 X145.259 Y135.163 E.10546
G1 X143.988 Y137.595 E.08431
G1 X142.042 Y139.572 E.08525
G1 X139.595 Y141.988 E.10567
G1 X137.163 Y143.259 E.08431
G1 X134.095 Y144.798 E.10546
G1 X130.713 Y145.324 E.10518
G1 X128 Y145.787 E.08457
G1 X125.247 Y145.324 E.08577
G1 X121.865 Y144.798 E.10518
G1 X118.797 Y143.259 E.10546
G1 X116.365 Y141.988 E.08431
G1 X114.388 Y140.042 E.08525
G1 X111.972 Y137.595 E.10567
G1 X110.701 Y135.163 E.08431
G1 X109.162 Y132.095 E.10546
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.701 Y116.797 E.10546
G1 X111.972 Y114.365 E.08431
G1 X113.918 Y112.388 E.08525
G1 X116.365 Y109.972 E.10567
G1 X118.797 Y108.701 E.08431
G1 X121.865 Y107.162 E.10546
G1 X128 Y106.213 E.19076
G1 X128.292 Y106.259 E.0091
G1 X134.095 Y107.162 E.18046
G1 X137.163 Y108.701 E.10546
G1 X139.595 Y109.972 E.08431
G1 X142.042 Y112.388 E.10567
G1 X143.988 Y114.365 E.08525
G1 X145.259 Y116.797 E.08431
G1 X146.798 Y119.865 E.10546
G1 X147.324 Y123.247 E.10518
G1 X147.777 Y125.941 E.08393
; CHANGE_LAYER
; Z_HEIGHT: 45
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z45
G1 E.8 F2400
G1 F2400
G1 X147.322 Y128.726 E.08497
G1 X146.798 Y132.095 E.10478
G1 X145.265 Y135.153 E.10509
G1 X143.988 Y137.595 E.08468
G1 X142.033 Y139.581 E.08563
G1 X139.595 Y141.988 E.10529
G1 X137.153 Y143.265 E.08468
G1 X134.095 Y144.798 E.10509
G1 X130.725 Y145.322 E.10479
G1 X128 Y145.787 E.08496
G1 X125.235 Y145.322 E.08616
G1 X121.865 Y144.798 E.10479
G1 X118.807 Y143.265 E.10509
G1 X116.365 Y141.988 E.08468
G1 X114.379 Y140.033 E.08563
G1 X111.972 Y137.595 E.10529
G1 X110.695 Y135.153 E.08468
G1 X109.162 Y132.095 E.10509
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.695 Y116.807 E.10509
G1 X111.972 Y114.365 E.08468
G1 X113.927 Y112.379 E.08563
G1 X116.365 Y109.972 E.10529
G1 X118.807 Y108.695 E.08468
G1 X121.865 Y107.162 E.10509
G1 X128 Y106.213 E.19076
G1 X128.28 Y106.257 E.00872
G1 X134.095 Y107.162 E.18084
G1 X137.153 Y108.695 E.10509
G1 X139.595 Y109.972 E.08468
G1 X142.033 Y112.379 E.10529
G1 X143.988 Y114.365 E.08563
G1 X145.265 Y116.807 E.08468
G1 X146.798 Y119.865 E.10509
G1 X147.322 Y123.235 E.10479
G1 X147.777 Y125.941 E.08432
; CHANGE_LAYER
; Z_HEIGHT: 45.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z45.2
G1 E.8 F2400
G1 F2400
G1 X147.32 Y128.738 E.08536
G1 X146.798 Y132.095 E.10439
G1 X145.271 Y135.141 E.10469
G1 X143.988 Y137.595 E.08508
G1 X142.025 Y139.59 E.086
G1 X139.595 Y141.988 E.10492
G1 X137.141 Y143.271 E.08507
G1 X134.095 Y144.798 E.10469
G1 X130.738 Y145.32 E.10441
G1 X128 Y145.787 E.08535
G1 X125.222 Y145.32 E.08655
G1 X121.865 Y144.798 E.1044
G1 X118.819 Y143.271 E.10469
G1 X116.365 Y141.988 E.08508
G1 X114.37 Y140.025 E.086
G1 X111.972 Y137.595 E.10492
G1 X110.689 Y135.141 E.08507
G1 X109.162 Y132.095 E.10469
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.689 Y116.819 E.10469
G1 X111.972 Y114.365 E.08508
G1 X113.935 Y112.37 E.086
G1 X116.365 Y109.972 E.10492
G1 X118.819 Y108.689 E.08507
G1 X121.865 Y107.162 E.10469
G1 X128 Y106.213 E.19076
G1 X128.268 Y106.255 E.00834
G1 X134.095 Y107.162 E.18122
G1 X137.141 Y108.689 E.10469
G1 X139.595 Y109.972 E.08507
G1 X142.025 Y112.37 E.10492
G1 X143.988 Y114.365 E.086
G1 X145.271 Y116.819 E.08508
G1 X146.798 Y119.865 E.10469
G1 X147.32 Y123.222 E.1044
G1 X147.777 Y125.941 E.0847
; CHANGE_LAYER
; Z_HEIGHT: 45.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
M73 P57 R18
G1 X147.455 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z45.4
G1 E.8 F2400
G1 F2400
G1 X147.318 Y128.751 E.08575
G1 X146.798 Y132.095 E.10401
G1 X145.277 Y135.13 E.1043
G1 X143.988 Y137.595 E.08547
G1 X142.016 Y139.599 E.0864
G1 X139.595 Y141.988 E.10452
G1 X137.13 Y143.277 E.08547
G1 X134.095 Y144.798 E.1043
G1 X130.75 Y145.318 E.10402
G1 X128 Y145.787 E.08574
G1 X125.21 Y145.318 E.08694
G1 X121.865 Y144.798 E.10402
G1 X118.83 Y143.277 E.1043
G1 X116.365 Y141.988 E.08547
G1 X114.361 Y140.016 E.0864
G1 X111.972 Y137.595 E.10452
G1 X110.683 Y135.13 E.08547
G1 X109.162 Y132.095 E.1043
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.683 Y116.83 E.1043
G1 X111.972 Y114.365 E.08547
G1 X113.944 Y112.361 E.0864
G1 X116.365 Y109.972 E.10452
G1 X118.83 Y108.683 E.08547
G1 X121.865 Y107.162 E.1043
G1 X128 Y106.213 E.19076
G1 X128.256 Y106.253 E.00796
M73 P58 R18
G1 X134.095 Y107.162 E.1816
G1 X137.13 Y108.683 E.1043
G1 X139.595 Y109.972 E.08547
G1 X142.016 Y112.361 E.10452
G1 X143.988 Y114.365 E.0864
G1 X145.277 Y116.83 E.08547
G1 X146.798 Y119.865 E.1043
G1 X147.318 Y123.21 E.10402
G1 X147.777 Y125.941 E.08509
; CHANGE_LAYER
; Z_HEIGHT: 45.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.455 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z45.6
G1 E.8 F2400
G1 F2400
G1 X147.316 Y128.763 E.08614
G1 X146.798 Y132.095 E.10362
G1 X145.282 Y135.119 E.10392
G1 X143.988 Y137.595 E.08585
G1 X142.008 Y139.608 E.08678
G1 X139.595 Y141.988 E.10414
G1 X137.119 Y143.282 E.08584
G1 X134.095 Y144.798 E.10392
G1 X130.763 Y145.316 E.10363
G1 X128 Y145.787 E.08613
G1 X125.197 Y145.316 E.08732
G1 X121.865 Y144.798 E.10363
G1 X118.841 Y143.282 E.10392
G1 X116.365 Y141.988 E.08585
G1 X114.352 Y140.008 E.08678
G1 X111.972 Y137.595 E.10414
G1 X110.678 Y135.119 E.08584
G1 X109.162 Y132.095 E.10392
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.678 Y116.841 E.10392
G1 X111.972 Y114.365 E.08584
G1 X114.352 Y111.952 E.10414
G1 X116.365 Y109.972 E.08678
G1 X118.841 Y108.678 E.08585
G1 X121.865 Y107.162 E.10392
G1 X128 Y106.213 E.19076
G1 X128.243 Y106.251 E.00758
G1 X134.095 Y107.162 E.18198
G1 X137.119 Y108.678 E.10392
G1 X139.595 Y109.972 E.08584
G1 X142.008 Y112.352 E.10414
G1 X143.988 Y114.365 E.08678
G1 X145.282 Y116.841 E.08585
G1 X146.798 Y119.865 E.10392
G1 X147.316 Y123.197 E.10363
G1 X147.777 Y125.941 E.08548
; CHANGE_LAYER
; Z_HEIGHT: 45.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z45.8
G1 E.8 F2400
G1 F2400
G1 X147.314 Y128.776 E.08653
G1 X146.798 Y132.095 E.10323
G1 X145.288 Y135.108 E.10353
G1 X143.988 Y137.595 E.08624
G1 X141.999 Y139.617 E.08715
G1 X139.595 Y141.988 E.10377
G1 X137.108 Y143.288 E.08623
G1 X134.095 Y144.798 E.10353
G1 X130.775 Y145.314 E.10324
G1 X128 Y145.787 E.08651
G1 X125.185 Y145.314 E.08771
G1 X121.865 Y144.798 E.10324
G1 X118.852 Y143.288 E.10353
G1 X116.365 Y141.988 E.08624
G1 X114.343 Y139.999 E.08715
G1 X111.972 Y137.595 E.10377
G1 X110.672 Y135.108 E.08623
G1 X109.162 Y132.095 E.10353
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.672 Y116.852 E.10353
G1 X111.972 Y114.365 E.08623
G1 X114.343 Y111.961 E.10377
G1 X116.365 Y109.972 E.08715
G1 X118.852 Y108.672 E.08624
G1 X121.865 Y107.162 E.10353
G1 X128 Y106.213 E.19076
G1 X128.231 Y106.249 E.0072
G1 X134.095 Y107.162 E.18235
G1 X137.108 Y108.672 E.10353
G1 X139.595 Y109.972 E.08623
G1 X141.999 Y112.343 E.10377
G1 X143.988 Y114.365 E.08715
G1 X145.288 Y116.852 E.08624
G1 X146.798 Y119.865 E.10353
G1 X147.314 Y123.185 E.10324
G1 X147.777 Y125.941 E.08587
; CHANGE_LAYER
; Z_HEIGHT: 46
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z46
G1 E.8 F2400
G1 F2400
G1 X147.312 Y128.788 E.08691
G1 X146.798 Y132.095 E.10284
G1 X145.294 Y135.096 E.10313
G1 X143.988 Y137.595 E.08664
G1 X141.99 Y139.626 E.08754
G1 X139.595 Y141.988 E.10338
G1 X137.096 Y143.294 E.08664
G1 X134.095 Y144.798 E.10313
G1 X130.788 Y145.312 E.10285
G1 X128 Y145.787 E.0869
G1 X125.172 Y145.312 E.0881
G1 X121.865 Y144.798 E.10285
G1 X118.864 Y143.294 E.10313
G1 X116.365 Y141.988 E.08664
G1 X114.334 Y139.99 E.08754
G1 X111.972 Y137.595 E.10338
G1 X110.666 Y135.096 E.08664
G1 X109.162 Y132.095 E.10313
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.666 Y116.864 E.10313
G1 X111.972 Y114.365 E.08664
G1 X114.334 Y111.97 E.10338
G1 X116.365 Y109.972 E.08754
G1 X118.864 Y108.666 E.08664
G1 X121.865 Y107.162 E.10313
G1 X128 Y106.213 E.19076
G1 X128.219 Y106.247 E.00683
G1 X134.095 Y107.162 E.18273
G1 X137.096 Y108.666 E.10313
G1 X139.595 Y109.972 E.08664
G1 X141.99 Y112.334 E.10338
G1 X143.988 Y114.365 E.08754
G1 X145.294 Y116.864 E.08664
G1 X146.798 Y119.865 E.10313
G1 X147.312 Y123.172 E.10285
G1 X147.777 Y125.941 E.08626
; CHANGE_LAYER
; Z_HEIGHT: 46.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z46.2
G1 E.8 F2400
G1 F2400
G1 X147.31 Y128.801 E.0873
G1 X146.798 Y132.095 E.10245
G1 X145.299 Y135.085 E.10276
G1 X143.988 Y137.595 E.08701
G1 X141.982 Y139.635 E.08793
G1 X139.595 Y141.988 E.10299
G1 X137.085 Y143.299 E.08701
G1 X134.095 Y144.798 E.10276
G1 X130.8 Y145.311 E.10246
G1 X128 Y145.787 E.08729
G1 X125.16 Y145.311 E.08849
G1 X121.865 Y144.798 E.10246
G1 X118.875 Y143.299 E.10276
G1 X116.365 Y141.988 E.08701
G1 X114.325 Y139.982 E.08793
G1 X111.972 Y137.595 E.10299
G1 X110.661 Y135.085 E.08701
G1 X109.162 Y132.095 E.10276
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.661 Y116.875 E.10276
G1 X111.972 Y114.365 E.08701
G1 X114.325 Y111.978 E.10299
G1 X116.365 Y109.972 E.08793
G1 X118.875 Y108.661 E.08701
G1 X121.865 Y107.162 E.10276
G1 X128 Y106.213 E.19076
G1 X128.207 Y106.245 E.00645
G1 X134.095 Y107.162 E.18311
G1 X137.085 Y108.661 E.10276
G1 X139.595 Y109.972 E.08701
G1 X141.982 Y112.325 E.10299
G1 X143.988 Y114.365 E.08793
G1 X145.299 Y116.875 E.08701
G1 X146.798 Y119.865 E.10276
G1 X147.311 Y123.16 E.10246
G1 X147.777 Y125.941 E.08664
; CHANGE_LAYER
; Z_HEIGHT: 46.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z46.4
G1 E.8 F2400
G1 F2400
G1 X147.309 Y128.813 E.08769
G1 X146.798 Y132.095 E.10206
G1 X145.305 Y135.074 E.10237
G1 X143.988 Y137.595 E.0874
G1 X141.973 Y139.644 E.08831
G1 X139.595 Y141.988 E.10261
G1 X137.074 Y143.305 E.0874
G1 X134.095 Y144.798 E.10237
G1 X130.813 Y145.309 E.10208
G1 X128 Y145.787 E.08768
G1 X125.147 Y145.309 E.08888
G1 X121.865 Y144.798 E.10207
G1 X118.886 Y143.305 E.10237
G1 X116.365 Y141.988 E.0874
G1 X114.316 Y139.973 E.08831
G1 X111.972 Y137.595 E.10261
G1 X110.655 Y135.074 E.0874
G1 X109.162 Y132.095 E.10237
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.655 Y116.886 E.10236
G1 X111.972 Y114.365 E.0874
G1 X114.316 Y111.987 E.10261
G1 X116.365 Y109.972 E.08831
G1 X118.886 Y108.655 E.0874
G1 X121.865 Y107.162 E.10236
G1 X128 Y106.213 E.19076
G1 X128.195 Y106.243 E.00607
G1 X134.095 Y107.162 E.18349
G1 X137.074 Y108.655 E.10237
G1 X139.595 Y109.972 E.0874
G1 X141.973 Y112.316 E.10261
G1 X143.988 Y114.365 E.08831
G1 X145.305 Y116.886 E.0874
G1 X146.798 Y119.865 E.10237
G1 X147.309 Y123.147 E.10207
G1 X147.777 Y125.941 E.08703
; CHANGE_LAYER
; Z_HEIGHT: 46.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.455 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z46.6
G1 E.8 F2400
G1 F2400
G1 X147.307 Y128.826 E.08808
G1 X146.798 Y132.095 E.10168
G1 X145.311 Y135.063 E.10198
G1 X143.988 Y137.595 E.08779
G1 X141.964 Y139.653 E.08869
G1 X139.595 Y141.988 E.10223
G1 X137.063 Y143.311 E.08779
G1 X134.095 Y144.798 E.10198
G1 X130.825 Y145.307 E.10169
G1 X128 Y145.787 E.08807
G1 X125.135 Y145.307 E.08926
G1 X121.865 Y144.798 E.10169
G1 X118.897 Y143.311 E.10198
G1 X116.365 Y141.988 E.08779
G1 X114.307 Y139.964 E.08869
G1 X111.972 Y137.595 E.10223
G1 X110.649 Y135.063 E.08779
G1 X109.162 Y132.095 E.10198
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19077
G1 X110.649 Y116.897 E.10198
G1 X111.972 Y114.365 E.08779
G1 X114.307 Y111.996 E.10223
G1 X116.365 Y109.972 E.08869
G1 X118.897 Y108.649 E.08779
G1 X121.865 Y107.162 E.10198
G1 X128 Y106.213 E.19076
G1 X128.183 Y106.241 E.00569
G1 X134.095 Y107.162 E.18387
G1 X137.063 Y108.649 E.10198
G1 X139.595 Y109.972 E.08779
G1 X141.964 Y112.307 E.10223
G1 X143.988 Y114.365 E.08869
G1 X145.311 Y116.897 E.08779
G1 X146.798 Y119.865 E.10198
G1 X147.307 Y123.135 E.10169
G1 X147.777 Y125.941 E.08742
; CHANGE_LAYER
; Z_HEIGHT: 46.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z46.8
G1 E.8 F2400
G1 F2400
G1 X147.305 Y128.838 E.08847
G1 X146.798 Y132.095 E.10129
G1 X145.317 Y135.051 E.10159
G1 X143.988 Y137.595 E.08818
G1 X141.956 Y139.662 E.08906
G1 X139.595 Y141.988 E.10186
G1 X137.051 Y143.317 E.08817
G1 X134.095 Y144.798 E.10159
G1 X130.838 Y145.305 E.1013
G1 X128 Y145.787 E.08845
G1 X125.122 Y145.305 E.08965
G1 X121.865 Y144.798 E.1013
G1 X118.909 Y143.317 E.10159
G1 X116.365 Y141.988 E.08818
G1 X114.298 Y139.956 E.08906
M73 P59 R18
G1 X111.972 Y137.595 E.10186
G1 X110.643 Y135.051 E.08817
G1 X109.162 Y132.095 E.10159
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.643 Y116.909 E.10159
G1 X111.972 Y114.365 E.08817
G1 X114.298 Y112.004 E.10186
G1 X116.365 Y109.972 E.08906
G1 X118.909 Y108.643 E.08818
G1 X121.865 Y107.162 E.10159
G1 X128 Y106.213 E.19076
G1 X128.17 Y106.24 E.00531
G1 X134.095 Y107.162 E.18425
G1 X137.051 Y108.643 E.10159
G1 X139.595 Y109.972 E.08817
G1 X141.956 Y112.298 E.10186
G1 X143.988 Y114.365 E.08906
G1 X145.317 Y116.909 E.08818
G1 X146.798 Y119.865 E.10159
G1 X147.305 Y123.122 E.1013
G1 X147.777 Y125.941 E.08781
; CHANGE_LAYER
; Z_HEIGHT: 47
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z47
G1 E.8 F2400
G1 F2400
G1 X147.303 Y128.851 E.08885
G1 X146.798 Y132.095 E.1009
G1 X145.323 Y135.04 E.10121
G1 X143.988 Y137.595 E.08856
G1 X141.947 Y139.671 E.08945
G1 X139.595 Y141.988 E.10146
G1 X137.04 Y143.323 E.08856
G1 X134.095 Y144.798 E.10121
G1 X130.85 Y145.303 E.10091
G1 X128 Y145.787 E.08884
G1 X125.11 Y145.303 E.09004
G1 X121.865 Y144.798 E.10091
G1 X118.92 Y143.323 E.10121
G1 X116.365 Y141.988 E.08856
G1 X114.289 Y139.947 E.08945
G1 X111.972 Y137.595 E.10146
G1 X110.637 Y135.04 E.08856
G1 X109.162 Y132.095 E.10121
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19077
G1 X110.637 Y116.92 E.1012
G1 X111.972 Y114.365 E.08856
G1 X114.289 Y112.013 E.10146
G1 X116.365 Y109.972 E.08945
G1 X118.92 Y108.637 E.08856
G1 X121.865 Y107.162 E.1012
G1 X128 Y106.213 E.19076
G1 X128.158 Y106.238 E.00494
G1 X134.095 Y107.162 E.18463
G1 X137.04 Y108.637 E.10121
G1 X139.595 Y109.972 E.08856
G1 X141.947 Y112.289 E.10146
G1 X143.988 Y114.365 E.08945
G1 X145.323 Y116.92 E.08856
G1 X146.798 Y119.865 E.10121
G1 X147.303 Y123.11 E.10091
G1 X147.777 Y125.941 E.0882
; CHANGE_LAYER
; Z_HEIGHT: 47.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z47.2
G1 E.8 F2400
G1 F2400
G1 X147.301 Y128.863 E.08924
G1 X146.798 Y132.095 E.10051
G1 X145.328 Y135.029 E.10083
G1 X143.988 Y137.595 E.08894
G1 X141.939 Y139.68 E.08984
G1 X139.595 Y141.988 E.10108
G1 X137.029 Y143.328 E.08894
G1 X134.095 Y144.798 E.10083
G1 X130.863 Y145.301 E.10052
G1 X128 Y145.787 E.08923
G1 X125.097 Y145.301 E.09043
G1 X121.865 Y144.798 E.10052
G1 X118.931 Y143.328 E.10083
G1 X116.365 Y141.988 E.08894
G1 X114.28 Y139.939 E.08984
G1 X111.972 Y137.595 E.10108
G1 X110.632 Y135.029 E.08894
G1 X109.162 Y132.095 E.10083
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.632 Y116.931 E.10082
G1 X111.972 Y114.365 E.08894
G1 X114.28 Y112.021 E.10108
G1 X116.365 Y109.972 E.08984
G1 X118.931 Y108.632 E.08894
G1 X121.865 Y107.162 E.10082
G1 X128 Y106.213 E.19076
G1 X128.146 Y106.236 E.00456
G1 X134.095 Y107.162 E.185
G1 X137.029 Y108.632 E.10083
G1 X139.595 Y109.972 E.08894
G1 X141.939 Y112.28 E.10108
G1 X143.988 Y114.365 E.08984
G1 X145.328 Y116.931 E.08894
G1 X146.798 Y119.865 E.10083
G1 X147.301 Y123.097 E.10052
G1 X147.777 Y125.941 E.08859
; CHANGE_LAYER
; Z_HEIGHT: 47.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z47.4
G1 E.8 F2400
G1 F2400
G1 X147.299 Y128.876 E.08963
G1 X146.798 Y132.095 E.10012
G1 X145.334 Y135.018 E.10044
G1 X143.988 Y137.595 E.08933
G1 X141.93 Y139.688 E.0902
G1 X139.595 Y141.988 E.10071
G1 X137.018 Y143.334 E.08933
G1 X134.095 Y144.798 E.10044
G1 X130.875 Y145.299 E.10014
G1 X128 Y145.787 E.08962
G1 X125.085 Y145.299 E.09082
G1 X121.865 Y144.798 E.10013
G1 X118.942 Y143.334 E.10044
G1 X116.365 Y141.988 E.08933
G1 X114.03 Y139.688 E.10071
G1 X111.972 Y137.595 E.0902
G1 X110.626 Y135.018 E.08933
G1 X109.162 Y132.095 E.10044
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19077
G1 X110.626 Y116.942 E.10044
G1 X111.972 Y114.365 E.08933
G1 X114.272 Y112.03 E.10071
G1 X116.365 Y109.972 E.0902
G1 X118.942 Y108.626 E.08933
G1 X121.865 Y107.162 E.10044
G1 X128 Y106.213 E.19076
G1 X128.134 Y106.234 E.00418
G1 X134.095 Y107.162 E.18538
G1 X137.018 Y108.626 E.10044
G1 X139.595 Y109.972 E.08933
G1 X141.93 Y112.272 E.10071
G1 X143.988 Y114.365 E.0902
G1 X145.334 Y116.942 E.08933
G1 X146.798 Y119.865 E.10044
G1 X147.299 Y123.085 E.10013
G1 X147.777 Y125.941 E.08897
; CHANGE_LAYER
; Z_HEIGHT: 47.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z47.6
G1 E.8 F2400
G1 F2400
G1 X147.297 Y128.888 E.09002
G1 X146.798 Y132.095 E.09974
G1 X145.34 Y135.006 E.10004
G1 X143.988 Y137.595 E.08973
G1 X141.921 Y139.698 E.0906
G1 X139.595 Y141.988 E.10032
G1 X137.006 Y143.34 E.08973
G1 X134.095 Y144.798 E.10004
G1 X130.888 Y145.297 E.09975
G1 X128 Y145.787 E.09001
G1 X125.072 Y145.297 E.0912
G1 X121.865 Y144.798 E.09975
G1 X118.954 Y143.34 E.10004
G1 X116.365 Y141.988 E.08973
G1 X114.039 Y139.698 E.10032
G1 X111.972 Y137.595 E.0906
G1 X110.62 Y135.006 E.08973
G1 X109.162 Y132.095 E.10004
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19077
G1 X110.62 Y116.954 E.10003
G1 X111.972 Y114.365 E.08973
G1 X114.262 Y112.039 E.10032
G1 X116.365 Y109.972 E.0906
G1 X118.954 Y108.62 E.08973
G1 X121.865 Y107.162 E.10003
G1 X128 Y106.213 E.19076
G1 X128.122 Y106.232 E.0038
G1 X134.095 Y107.162 E.18576
G1 X137.006 Y108.62 E.10004
G1 X139.595 Y109.972 E.08973
G1 X141.921 Y112.262 E.10032
G1 X143.988 Y114.365 E.0906
G1 X145.34 Y116.954 E.08973
G1 X146.798 Y119.865 E.10004
G1 X147.297 Y123.072 E.09975
G1 X147.777 Y125.941 E.08936
; CHANGE_LAYER
; Z_HEIGHT: 47.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z47.8
G1 E.8 F2400
G1 F2400
G1 X147.295 Y128.901 E.09041
G1 X146.798 Y132.095 E.09935
G1 X145.345 Y134.996 E.09967
G1 X143.988 Y137.595 E.0901
G1 X141.913 Y139.706 E.09097
G1 X139.595 Y141.988 E.09995
G1 X136.996 Y143.346 E.0901
G1 X134.095 Y144.798 E.09967
G1 X130.9 Y145.295 E.09936
G1 X128 Y145.787 E.09039
G1 X125.06 Y145.295 E.09159
G1 X121.865 Y144.798 E.09936
G1 X118.964 Y143.346 E.09967
G1 X116.365 Y141.988 E.0901
G1 X114.047 Y139.706 E.09995
G1 X111.972 Y137.595 E.09097
G1 X110.614 Y134.996 E.0901
G1 X109.162 Y132.095 E.09967
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19077
G1 X110.614 Y116.964 E.09966
G1 X111.972 Y114.365 E.0901
G1 X114.254 Y112.047 E.09995
G1 X116.365 Y109.972 E.09097
G1 X118.964 Y108.615 E.0901
G1 X121.865 Y107.162 E.09966
G1 X128 Y106.213 E.19076
G1 X128.11 Y106.23 E.00342
G1 X134.095 Y107.162 E.18614
G1 X136.996 Y108.615 E.09967
G1 X139.595 Y109.972 E.0901
G1 X141.913 Y112.254 E.09995
G1 X143.988 Y114.365 E.09097
G1 X145.345 Y116.964 E.0901
G1 X146.798 Y119.865 E.09967
G1 X147.295 Y123.06 E.09936
G1 X147.777 Y125.941 E.08975
; CHANGE_LAYER
; Z_HEIGHT: 48
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z48
G1 E.8 F2400
G1 F2400
G1 X147.293 Y128.913 E.09079
G1 X146.798 Y132.095 E.09896
G1 X145.351 Y134.984 E.09927
G1 X143.988 Y137.595 E.0905
G1 X141.904 Y139.716 E.09136
G1 X139.595 Y141.988 E.09955
G1 X136.984 Y143.351 E.0905
G1 X134.095 Y144.798 E.09927
G1 X130.913 Y145.293 E.09897
G1 X128 Y145.787 E.09078
G1 X125.047 Y145.293 E.09198
G1 X121.865 Y144.798 E.09897
G1 X118.976 Y143.351 E.09927
G1 X116.365 Y141.988 E.0905
G1 X114.056 Y139.716 E.09955
G1 X111.972 Y137.595 E.09136
G1 X110.609 Y134.984 E.0905
G1 X109.162 Y132.095 E.09927
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.609 Y116.976 E.09927
G1 X111.972 Y114.365 E.0905
G1 X114.244 Y112.056 E.09955
G1 X116.365 Y109.972 E.09136
G1 X118.976 Y108.609 E.0905
G1 X121.865 Y107.162 E.09927
G1 X128 Y106.213 E.19076
G1 X128.098 Y106.228 E.00304
G1 X134.095 Y107.162 E.18652
G1 X136.984 Y108.609 E.09927
G1 X139.595 Y109.972 E.0905
G1 X141.904 Y112.244 E.09955
G1 X143.988 Y114.365 E.09136
G1 X145.351 Y116.976 E.0905
G1 X146.798 Y119.865 E.09927
G1 X147.293 Y123.047 E.09897
G1 X147.777 Y125.941 E.09014
; CHANGE_LAYER
; Z_HEIGHT: 48.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
; WIPE_END
M73 P60 R18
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z48.2
G1 E.8 F2400
G1 F2400
G1 X147.291 Y128.926 E.09118
G1 X146.798 Y132.095 E.09857
G1 X145.357 Y134.974 E.0989
G1 X143.988 Y137.595 E.09087
G1 X141.895 Y139.725 E.09175
G1 X139.595 Y141.988 E.09917
G1 X136.974 Y143.357 E.09087
G1 X134.095 Y144.798 E.0989
G1 X130.925 Y145.291 E.09858
G1 X128 Y145.787 E.09117
G1 X125.035 Y145.291 E.09237
G1 X121.865 Y144.798 E.09858
G1 X118.986 Y143.357 E.0989
G1 X116.365 Y141.988 E.09087
G1 X114.065 Y139.725 E.09917
G1 X111.972 Y137.595 E.09175
G1 X110.603 Y134.974 E.09087
G1 X109.162 Y132.095 E.0989
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19077
G1 X110.603 Y116.986 E.0989
G1 X111.972 Y114.365 E.09087
G1 X114.235 Y112.065 E.09917
G1 X116.365 Y109.972 E.09175
G1 X118.986 Y108.603 E.09087
G1 X121.865 Y107.162 E.0989
G1 X128 Y106.213 E.19076
G1 X128.085 Y106.226 E.00267
M73 P60 R17
G1 X134.095 Y107.162 E.1869
G1 X136.974 Y108.603 E.0989
G1 X139.595 Y109.972 E.09087
G1 X141.895 Y112.235 E.09917
G1 X143.988 Y114.365 E.09175
G1 X145.357 Y116.986 E.09087
G1 X146.798 Y119.865 E.0989
G1 X147.291 Y123.035 E.09858
G1 X147.777 Y125.941 E.09053
; CHANGE_LAYER
; Z_HEIGHT: 48.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z48.4
G1 E.8 F2400
G1 F2400
G1 X147.289 Y128.938 E.09157
G1 X146.798 Y132.095 E.09818
G1 X145.363 Y134.962 E.09849
G1 X143.988 Y137.595 E.09128
G1 X141.887 Y139.733 E.09211
G1 X139.595 Y141.988 E.0988
G1 X136.962 Y143.363 E.09128
G1 X134.095 Y144.798 E.09849
G1 X130.938 Y145.289 E.0982
G1 X128 Y145.787 E.09156
G1 X125.022 Y145.289 E.09276
G1 X121.865 Y144.798 E.09819
G1 X118.998 Y143.363 E.09849
G1 X116.365 Y141.988 E.09128
G1 X114.073 Y139.733 E.0988
G1 X111.972 Y137.595 E.09211
G1 X110.597 Y134.962 E.09128
G1 X109.162 Y132.095 E.09849
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.597 Y116.998 E.09849
G1 X111.972 Y114.365 E.09128
G1 X114.227 Y112.073 E.0988
G1 X116.365 Y109.972 E.09211
G1 X118.998 Y108.597 E.09128
G1 X121.865 Y107.162 E.09849
G1 X128 Y106.213 E.19076
G1 X128.073 Y106.224 E.00229
G1 X134.095 Y107.162 E.18727
G1 X136.962 Y108.597 E.09849
G1 X139.595 Y109.972 E.09128
G1 X141.887 Y112.227 E.0988
G1 X143.988 Y114.365 E.09211
G1 X145.363 Y116.998 E.09128
G1 X146.798 Y119.865 E.09849
G1 X147.289 Y123.022 E.09819
G1 X147.777 Y125.941 E.09091
; CHANGE_LAYER
; Z_HEIGHT: 48.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z48.6
G1 E.8 F2400
G1 F2400
G1 X147.287 Y128.951 E.09196
G1 X146.798 Y132.095 E.0978
G1 X145.369 Y134.951 E.09811
G1 X143.988 Y137.595 E.09166
G1 X141.878 Y139.742 E.09251
G1 X139.595 Y141.988 E.09841
G1 X136.951 Y143.369 E.09166
G1 X134.095 Y144.798 E.09811
G1 X130.95 Y145.288 E.09781
G1 X128 Y145.787 E.09195
G1 X125.01 Y145.288 E.09315
G1 X121.865 Y144.798 E.09781
G1 X119.009 Y143.369 E.09811
G1 X116.365 Y141.988 E.09166
G1 X114.082 Y139.742 E.09841
G1 X111.972 Y137.595 E.09251
G1 X110.591 Y134.951 E.09166
G1 X109.162 Y132.095 E.09811
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.591 Y117.009 E.09811
G1 X111.972 Y114.365 E.09166
G1 X114.218 Y112.082 E.09841
G1 X116.365 Y109.972 E.09251
G1 X119.009 Y108.591 E.09166
G1 X121.865 Y107.162 E.09811
G1 X128 Y106.213 E.19076
G1 X128.061 Y106.222 E.00191
G1 X134.095 Y107.162 E.18765
G1 X136.951 Y108.591 E.09811
G1 X139.595 Y109.972 E.09166
G1 X141.878 Y112.218 E.09841
G1 X143.988 Y114.365 E.09251
G1 X145.369 Y117.009 E.09166
G1 X146.798 Y119.865 E.09811
G1 X147.288 Y123.01 E.09781
G1 X147.777 Y125.941 E.0913
; CHANGE_LAYER
; Z_HEIGHT: 48.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z48.8
G1 E.8 F2400
G1 F2400
G1 X147.286 Y128.963 E.09235
G1 X146.798 Y132.095 E.09741
G1 X145.374 Y134.94 E.09773
G1 X143.988 Y137.595 E.09204
G1 X141.87 Y139.751 E.09288
G1 X139.595 Y141.988 E.09804
G1 X136.94 Y143.374 E.09204
G1 X134.095 Y144.798 E.09773
G1 X130.963 Y145.286 E.09742
G1 X128 Y145.787 E.09233
G1 X124.997 Y145.286 E.09353
G1 X121.865 Y144.798 E.09742
G1 X119.02 Y143.374 E.09773
G1 X116.365 Y141.988 E.09204
G1 X114.09 Y139.751 E.09804
G1 X111.972 Y137.595 E.09288
G1 X110.586 Y134.94 E.09204
G1 X109.162 Y132.095 E.09773
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.586 Y117.02 E.09773
G1 X111.972 Y114.365 E.09204
G1 X114.209 Y112.09 E.09804
G1 X116.365 Y109.972 E.09288
G1 X119.02 Y108.586 E.09204
G1 X121.865 Y107.162 E.09773
G1 X128 Y106.213 E.19076
G1 X128.049 Y106.22 E.00153
G1 X134.095 Y107.162 E.18803
G1 X136.94 Y108.586 E.09773
G1 X139.595 Y109.972 E.09204
G1 X141.87 Y112.209 E.09804
G1 X143.988 Y114.365 E.09288
G1 X145.374 Y117.02 E.09204
G1 X146.798 Y119.865 E.09773
G1 X147.286 Y122.997 E.09742
G1 X147.777 Y125.941 E.09169
; CHANGE_LAYER
; Z_HEIGHT: 49
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z49
G1 E.8 F2400
G1 F2400
G1 X147.284 Y128.975 E.09273
G1 X146.798 Y132.095 E.09702
G1 X145.38 Y134.929 E.09735
G1 X143.988 Y137.595 E.09242
G1 X141.861 Y139.76 E.09327
G1 X139.595 Y141.988 E.09764
G1 X136.929 Y143.38 E.09242
G1 X134.095 Y144.798 E.09735
G1 X130.975 Y145.284 E.09703
G1 X128 Y145.787 E.09272
G1 X124.985 Y145.284 E.09392
G1 X121.865 Y144.798 E.09703
G1 X119.031 Y143.38 E.09735
G1 X116.365 Y141.988 E.09242
G1 X114.099 Y139.76 E.09764
G1 X111.972 Y137.595 E.09327
G1 X110.58 Y134.929 E.09242
G1 X109.162 Y132.095 E.09735
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.58 Y117.031 E.09734
G1 X111.972 Y114.365 E.09242
G1 X114.2 Y112.099 E.09764
G1 X116.365 Y109.972 E.09327
G1 X119.031 Y108.58 E.09242
G1 X121.865 Y107.162 E.09734
G1 X128.037 Y106.218 E.19186
G1 X134.095 Y107.162 E.18841
G1 X136.929 Y108.58 E.09735
G1 X139.595 Y109.972 E.09242
G1 X141.861 Y112.2 E.09764
G1 X143.988 Y114.365 E.09327
G1 X145.38 Y117.031 E.09242
G1 X146.798 Y119.865 E.09735
G1 X147.284 Y122.985 E.09703
G1 X147.777 Y125.941 E.09208
; CHANGE_LAYER
; Z_HEIGHT: 49.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z49.2
G1 E.8 F2400
G1 F2400
G1 X147.282 Y128.988 E.09312
G1 X146.798 Y132.095 E.09663
G1 X145.386 Y134.917 E.09695
G1 X143.988 Y137.595 E.09282
G1 X141.853 Y139.769 E.09364
G1 X139.595 Y141.988 E.09727
G1 X136.917 Y143.386 E.09282
G1 X134.095 Y144.798 E.09695
G1 X130.988 Y145.282 E.09664
G1 X128 Y145.787 E.09311
G1 X124.972 Y145.282 E.09431
G1 X121.865 Y144.798 E.09664
G1 X119.043 Y143.386 E.09695
G1 X116.365 Y141.988 E.09282
G1 X114.191 Y139.853 E.09364
G1 X111.972 Y137.595 E.09727
G1 X110.574 Y134.917 E.09282
G1 X109.162 Y132.095 E.09695
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.574 Y117.043 E.09695
G1 X111.972 Y114.365 E.09282
G1 X114.191 Y112.107 E.09727
G1 X116.365 Y109.972 E.09364
G1 X119.043 Y108.574 E.09282
G1 X121.865 Y107.162 E.09695
G1 X128.025 Y106.216 E.1915
G1 X134.095 Y107.162 E.18879
G1 X136.917 Y108.574 E.09695
G1 X139.595 Y109.972 E.09282
G1 X141.853 Y112.191 E.09727
G1 X143.988 Y114.365 E.09364
G1 X145.386 Y117.043 E.09282
G1 X146.798 Y119.865 E.09695
G1 X147.282 Y122.972 E.09664
G1 X147.777 Y125.941 E.09247
; CHANGE_LAYER
; Z_HEIGHT: 49.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z49.4
G1 E.8 F2400
G1 F2400
G1 X147.28 Y129 E.09351
G1 X146.798 Y132.095 E.09624
G1 X145.392 Y134.906 E.09656
G1 X143.988 Y137.595 E.09321
G1 X141.843 Y139.779 E.09405
G1 X139.595 Y141.988 E.09686
G1 X136.906 Y143.392 E.09321
G1 X134.095 Y144.798 E.09656
G1 X131 Y145.28 E.09626
G1 X128 Y145.787 E.0935
G1 X124.96 Y145.28 E.0947
G1 X121.865 Y144.798 E.09626
G1 X119.054 Y143.392 E.09656
G1 X116.365 Y141.988 E.09321
G1 X114.181 Y139.843 E.09405
G1 X111.972 Y137.595 E.09686
G1 X110.568 Y134.906 E.09321
G1 X109.162 Y132.095 E.09656
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.568 Y117.054 E.09656
G1 X111.972 Y114.365 E.09321
G1 X114.181 Y112.117 E.09686
G1 X116.365 Y109.972 E.09405
G1 X119.054 Y108.568 E.09321
G1 X121.865 Y107.163 E.09656
M73 P61 R17
G1 X128.012 Y106.215 E.19114
G1 X134.095 Y107.162 E.18917
G1 X136.906 Y108.568 E.09656
G1 X139.595 Y109.972 E.09321
G1 X141.843 Y112.181 E.09686
G1 X143.988 Y114.365 E.09405
G1 X145.392 Y117.054 E.09321
G1 X146.798 Y119.865 E.09656
G1 X147.28 Y122.96 E.09625
G1 X147.777 Y125.941 E.09285
; CHANGE_LAYER
; Z_HEIGHT: 49.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z49.6
G1 E.8 F2400
G1 F2400
G1 X147.278 Y129.013 E.0939
G1 X146.798 Y132.095 E.09586
G1 X145.397 Y134.895 E.09618
G1 X143.988 Y137.595 E.09359
G1 X141.835 Y139.787 E.09442
G1 X139.595 Y141.988 E.09649
G1 X136.895 Y143.397 E.09359
G1 X134.095 Y144.798 E.09618
G1 X131.013 Y145.278 E.09587
G1 X128 Y145.787 E.09389
G1 X124.947 Y145.278 E.09509
G1 X121.865 Y144.798 E.09587
G1 X119.065 Y143.397 E.09618
G1 X116.365 Y141.988 E.09359
G1 X114.173 Y139.835 E.09442
G1 X111.972 Y137.595 E.09649
G1 X110.563 Y134.895 E.09359
G1 X109.162 Y132.095 E.09618
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.563 Y117.065 E.09617
G1 X111.972 Y114.365 E.09359
G1 X114.173 Y112.125 E.09649
G1 X116.365 Y109.972 E.09442
G1 X119.065 Y108.563 E.09359
G1 X121.864 Y107.163 E.09617
G1 X128.033 Y106.218 E.19174
G1 X134.095 Y107.162 E.18854
G1 X136.895 Y108.563 E.09618
G1 X139.595 Y109.972 E.09359
G1 X141.835 Y112.173 E.09649
G1 X143.988 Y114.365 E.09442
G1 X145.397 Y117.065 E.09359
G1 X146.798 Y119.865 E.09618
G1 X147.278 Y122.947 E.09587
G1 X147.777 Y125.941 E.09324
; CHANGE_LAYER
; Z_HEIGHT: 49.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z49.8
G1 E.8 F2400
G1 F2400
G1 X147.276 Y129.025 E.09429
G1 X146.798 Y132.095 E.09547
G1 X145.403 Y134.884 E.09581
G1 X143.988 Y137.595 E.09396
G1 X141.826 Y139.796 E.0948
G1 X139.595 Y141.988 E.09611
G1 X136.884 Y143.403 E.09396
G1 X134.095 Y144.798 E.09581
G1 X131.025 Y145.276 E.09548
G1 X128 Y145.787 E.09428
G1 X124.935 Y145.276 E.09547
G1 X121.865 Y144.798 E.09548
G1 X119.076 Y143.403 E.09581
G1 X116.365 Y141.988 E.09396
G1 X114.134 Y139.796 E.09611
G1 X111.972 Y137.595 E.0948
G1 X110.557 Y134.884 E.09396
G1 X109.162 Y132.095 E.09581
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.557 Y117.076 E.0958
G1 X111.972 Y114.365 E.09396
G1 X114.164 Y112.134 E.09611
G1 X116.365 Y109.972 E.0948
G1 X119.076 Y108.557 E.09396
G1 X121.865 Y107.163 E.0958
G1 X128.02 Y106.216 E.19138
G1 X134.095 Y107.162 E.18892
G1 X136.884 Y108.557 E.09581
G1 X139.595 Y109.972 E.09396
G1 X141.826 Y112.164 E.09611
G1 X143.988 Y114.365 E.0948
G1 X145.403 Y117.076 E.09396
G1 X146.798 Y119.865 E.09581
G1 X147.276 Y122.935 E.09548
G1 X147.777 Y125.941 E.09363
; CHANGE_LAYER
; Z_HEIGHT: 50
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z50
G1 E.8 F2400
G1 F2400
G1 X147.274 Y129.038 E.09468
G1 X146.798 Y132.095 E.09508
G1 X145.409 Y134.872 E.0954
G1 X143.988 Y137.595 E.09437
G1 X141.818 Y139.805 E.09518
G1 X139.595 Y141.988 E.09573
G1 X136.872 Y143.409 E.09437
G1 X134.095 Y144.798 E.0954
G1 X131.038 Y145.274 E.09508
G1 X128 Y145.787 E.09468
G1 X124.922 Y145.274 E.09586
G1 X121.865 Y144.798 E.09509
G1 X119.088 Y143.409 E.0954
G1 X116.365 Y141.988 E.09437
G1 X114.155 Y139.818 E.09518
G1 X111.972 Y137.595 E.09573
G1 X110.551 Y134.872 E.09437
G1 X109.162 Y132.095 E.0954
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.551 Y117.088 E.09539
G1 X111.972 Y114.365 E.09437
G1 X114.155 Y112.142 E.09573
G1 X116.365 Y109.972 E.09518
G1 X119.088 Y108.551 E.09437
G1 X121.864 Y107.163 E.09539
G1 X128.008 Y106.214 E.19102
G1 X134.095 Y107.162 E.18929
G1 X136.872 Y108.551 E.0954
G1 X139.595 Y109.972 E.09437
G1 X141.818 Y112.155 E.09573
G1 X143.988 Y114.365 E.09518
G1 X145.409 Y117.088 E.09437
G1 X146.798 Y119.865 E.0954
G1 X147.274 Y122.922 E.09509
G1 X147.777 Y125.941 E.09402
; CHANGE_LAYER
; Z_HEIGHT: 50.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z50.2
G1 E.8 F2400
G1 F2400
G1 X147.273 Y129.043 E.09483
G1 X146.798 Y132.095 E.09493
G1 X145.411 Y134.867 E.09523
G1 X143.988 Y137.595 E.09454
G1 X141.814 Y139.809 E.09533
G1 X139.595 Y141.988 E.09558
G1 X136.867 Y143.412 E.09454
G1 X134.095 Y144.798 E.09523
G1 X131.043 Y145.273 E.09493
G1 X128 Y145.787 E.09483
G1 X124.917 Y145.273 E.09602
G1 X121.865 Y144.798 E.09493
G1 X119.093 Y143.412 E.09523
G1 X116.365 Y141.988 E.09454
G1 X114.151 Y139.814 E.09533
G1 X111.972 Y137.595 E.09558
G1 X110.548 Y134.867 E.09454
G1 X109.162 Y132.095 E.09523
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.549 Y117.093 E.09523
G1 X111.972 Y114.365 E.09454
G1 X114.151 Y112.146 E.09558
G1 X116.365 Y109.972 E.09533
G1 X119.093 Y108.548 E.09454
G1 X121.865 Y107.163 E.09522
G1 X128.003 Y106.213 E.19088
G1 X134.095 Y107.162 E.18945
G1 X136.867 Y108.548 E.09523
G1 X139.595 Y109.972 E.09454
G1 X141.814 Y112.151 E.09558
G1 X143.988 Y114.365 E.09533
G1 X145.411 Y117.093 E.09454
G1 X146.798 Y119.865 E.09523
G1 X147.273 Y122.917 E.09494
G1 X147.777 Y125.941 E.09418
; CHANGE_LAYER
; Z_HEIGHT: 50.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.457 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z50.4
G1 E.8 F2400
G1 F2400
G1 X147.275 Y129.03 E.09444
G1 X146.798 Y132.095 E.09531
G1 X145.406 Y134.879 E.09563
G1 X143.988 Y137.595 E.09414
G1 X141.823 Y139.799 E.09494
G1 X139.595 Y141.988 E.09597
G1 X136.879 Y143.406 E.09414
G1 X134.095 Y144.798 E.09563
G1 X131.03 Y145.275 E.09533
G1 X128 Y145.787 E.09443
G1 X124.93 Y145.275 E.09563
G1 X121.865 Y144.798 E.09532
G1 X119.081 Y143.406 E.09563
G1 X116.365 Y141.988 E.09414
G1 X114.161 Y139.823 E.09494
G1 X111.972 Y137.595 E.09597
G1 X110.554 Y134.879 E.09414
G1 X109.162 Y132.095 E.09563
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.554 Y117.081 E.09563
G1 X111.972 Y114.365 E.09414
G1 X114.161 Y112.137 E.09597
G1 X116.365 Y109.972 E.09494
G1 X119.081 Y108.554 E.09414
G1 X121.864 Y107.163 E.09562
G1 X128.016 Y106.215 E.19124
G1 X134.095 Y107.162 E.18907
G1 X136.879 Y108.554 E.09563
G1 X139.595 Y109.972 E.09414
G1 X141.823 Y112.161 E.09597
G1 X143.988 Y114.365 E.09494
G1 X145.406 Y117.081 E.09414
G1 X146.798 Y119.865 E.09563
G1 X147.275 Y122.93 E.09532
G1 X147.777 Y125.941 E.09379
; CHANGE_LAYER
; Z_HEIGHT: 50.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z50.6
G1 E.8 F2400
G1 F2400
G1 X147.277 Y129.018 E.09405
G1 X146.798 Y132.095 E.0957
G1 X145.4 Y134.891 E.09603
G1 X143.988 Y137.595 E.09374
G1 X141.831 Y139.791 E.09458
G1 X139.595 Y141.988 E.09633
G1 X136.891 Y143.4 E.09374
G1 X134.095 Y144.798 E.09603
G1 X131.018 Y145.277 E.09571
G1 X128 Y145.787 E.09404
G1 X124.942 Y145.277 E.09524
G1 X121.865 Y144.798 E.09571
G1 X119.069 Y143.4 E.09603
G1 X116.365 Y141.988 E.09374
G1 X114.129 Y139.791 E.09633
G1 X111.972 Y137.595 E.09458
G1 X110.56 Y134.891 E.09374
G1 X109.162 Y132.095 E.09603
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.56 Y117.069 E.09603
G1 X111.972 Y114.365 E.09374
G1 X114.169 Y112.129 E.09633
G1 X116.365 Y109.972 E.09458
G1 X119.069 Y108.56 E.09374
G1 X121.864 Y107.163 E.09602
G1 X128.028 Y106.217 E.1916
G1 X134.095 Y107.162 E.18869
G1 X136.891 Y108.56 E.09603
G1 X139.595 Y109.972 E.09374
G1 X141.831 Y112.169 E.09633
G1 X143.988 Y114.365 E.09458
G1 X145.4 Y117.069 E.09374
G1 X146.798 Y119.865 E.09603
G1 X147.277 Y122.942 E.09571
G1 X147.777 Y125.941 E.0934
; CHANGE_LAYER
; Z_HEIGHT: 50.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z50.8
G1 E.8 F2400
G1 F2400
G1 X147.279 Y129.005 E.09366
G1 X146.798 Y132.095 E.09609
G1 X145.394 Y134.902 E.09641
G1 X143.988 Y137.595 E.09336
G1 X141.84 Y139.781 E.09417
G1 X139.595 Y141.988 E.09674
G1 X136.902 Y143.394 E.09336
G1 X134.095 Y144.798 E.09641
G1 X131.005 Y145.279 E.0961
G1 X128 Y145.787 E.09365
G1 X124.954 Y145.279 E.09487
G1 X121.865 Y144.798 E.09609
G1 X119.058 Y143.394 E.09641
M73 P62 R17
G1 X116.365 Y141.988 E.09336
G1 X114.179 Y139.84 E.09417
G1 X111.972 Y137.595 E.09674
G1 X110.566 Y134.902 E.09336
G1 X109.162 Y132.095 E.09641
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.566 Y117.058 E.09641
G1 X111.972 Y114.365 E.09336
G1 X114.179 Y112.12 E.09674
G1 X116.365 Y109.972 E.09417
G1 X119.058 Y108.566 E.09336
G1 X121.865 Y107.163 E.09641
G1 X128.008 Y106.214 E.191
G1 X134.095 Y107.162 E.18932
G1 X136.902 Y108.566 E.09641
G1 X139.595 Y109.972 E.09336
G1 X141.84 Y112.179 E.09674
G1 X143.988 Y114.365 E.09417
G1 X145.394 Y117.058 E.09336
G1 X146.798 Y119.865 E.09641
G1 X147.279 Y122.955 E.0961
G1 X147.777 Y125.941 E.09301
; CHANGE_LAYER
; Z_HEIGHT: 51
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z51
G1 E.8 F2400
G1 F2400
G1 X147.281 Y128.993 E.09328
G1 X146.798 Y132.095 E.09648
G1 X145.388 Y134.913 E.0968
G1 X143.988 Y137.595 E.09297
G1 X141.849 Y139.773 E.09382
G1 X139.595 Y141.988 E.09709
G1 X136.913 Y143.388 E.09297
G1 X134.095 Y144.798 E.0968
G1 X130.993 Y145.281 E.09649
G1 X128 Y145.787 E.09326
G1 X124.967 Y145.281 E.09446
G1 X121.865 Y144.798 E.09649
G1 X119.047 Y143.388 E.0968
G1 X116.365 Y141.988 E.09297
G1 X114.111 Y139.773 E.09709
G1 X111.972 Y137.595 E.09382
G1 X110.572 Y134.913 E.09297
G1 X109.162 Y132.095 E.0968
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.572 Y117.047 E.0968
G1 X111.972 Y114.365 E.09297
G1 X114.187 Y112.111 E.09709
G1 X116.365 Y109.972 E.09382
G1 X119.047 Y108.572 E.09297
G1 X121.865 Y107.162 E.0968
G1 X128.02 Y106.216 E.19136
G1 X134.095 Y107.162 E.18894
G1 X136.913 Y108.572 E.0968
G1 X139.595 Y109.972 E.09297
G1 X141.849 Y112.187 E.09709
G1 X143.988 Y114.365 E.09382
G1 X145.388 Y117.047 E.09297
G1 X146.798 Y119.865 E.0968
G1 X147.281 Y122.967 E.09649
G1 X147.777 Y125.941 E.09262
; CHANGE_LAYER
; Z_HEIGHT: 51.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z51.2
G1 E.8 F2400
G1 F2400
G1 X147.283 Y128.98 E.09289
G1 X146.798 Y132.095 E.09687
G1 X145.383 Y134.924 E.09718
G1 X143.988 Y137.595 E.09259
G1 X141.858 Y139.764 E.09341
G1 X139.595 Y141.988 E.0975
G1 X136.924 Y143.383 E.09259
G1 X134.095 Y144.798 E.09718
G1 X130.98 Y145.283 E.09688
G1 X128 Y145.787 E.09288
G1 X124.98 Y145.283 E.09407
G1 X121.865 Y144.798 E.09688
G1 X119.036 Y143.383 E.09718
G1 X116.365 Y141.988 E.09259
G1 X114.102 Y139.764 E.0975
G1 X111.972 Y137.595 E.09341
G1 X110.577 Y134.924 E.09259
G1 X109.162 Y132.095 E.09718
G1 X108.213 Y126 E.18956
M73 P62 R16
G1 X109.162 Y119.865 E.19077
G1 X110.577 Y117.036 E.09718
G1 X111.972 Y114.365 E.09259
G1 X114.196 Y112.102 E.0975
G1 X116.365 Y109.972 E.09341
G1 X119.036 Y108.577 E.09259
G1 X121.865 Y107.162 E.09718
G1 X128.032 Y106.218 E.19172
G1 X134.095 Y107.162 E.18856
G1 X136.924 Y108.577 E.09718
G1 X139.595 Y109.972 E.09259
G1 X141.858 Y112.196 E.0975
G1 X143.988 Y114.365 E.09341
G1 X145.383 Y117.036 E.09259
G1 X146.798 Y119.865 E.09718
G1 X147.283 Y122.98 E.09688
G1 X147.777 Y125.941 E.09223
; CHANGE_LAYER
; Z_HEIGHT: 51.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z51.4
G1 E.8 F2400
G1 F2400
G1 X147.285 Y128.968 E.0925
G1 X146.798 Y132.095 E.09726
G1 X145.377 Y134.935 E.09758
G1 X143.988 Y137.595 E.09219
G1 X141.866 Y139.755 E.09305
G1 X139.595 Y141.988 E.09786
G1 X136.936 Y143.376 E.09218
G1 X134.095 Y144.798 E.09759
G1 X130.967 Y145.285 E.09727
G1 X128 Y145.787 E.09249
G1 X124.992 Y145.285 E.09369
G1 X121.865 Y144.798 E.09727
G1 X119.025 Y143.377 E.09758
G1 X116.365 Y141.988 E.09219
G1 X114.205 Y139.866 E.09305
G1 X111.972 Y137.595 E.09786
G1 X110.584 Y134.936 E.09218
G1 X109.162 Y132.095 E.09759
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.583 Y117.025 E.09758
G1 X111.972 Y114.365 E.09219
G1 X114.205 Y112.094 E.09786
G1 X116.365 Y109.972 E.09305
G1 X119.024 Y108.584 E.09218
G1 X121.865 Y107.162 E.09759
G1 X128 Y106.213 E.19076
G1 X128.044 Y106.22 E.00138
G1 X134.095 Y107.162 E.18818
G1 X136.935 Y108.583 E.09758
G1 X139.595 Y109.972 E.09219
G1 X141.866 Y112.205 E.09786
G1 X143.988 Y114.365 E.09305
G1 X145.376 Y117.024 E.09218
G1 X146.798 Y119.865 E.09759
G1 X147.285 Y122.992 E.09727
G1 X147.777 Y125.941 E.09184
; CHANGE_LAYER
; Z_HEIGHT: 51.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z51.6
G1 E.8 F2400
G1 F2400
G1 X147.287 Y128.955 E.09211
G1 X146.798 Y132.095 E.09765
G1 X145.371 Y134.946 E.09795
G1 X143.988 Y137.595 E.09182
G1 X141.875 Y139.746 E.09266
G1 X139.595 Y141.988 E.09826
G1 X136.946 Y143.371 E.09181
G1 X134.095 Y144.798 E.09796
G1 X130.955 Y145.287 E.09766
G1 X128 Y145.787 E.0921
G1 X125.005 Y145.287 E.0933
G1 X121.865 Y144.798 E.09766
G1 X119.014 Y143.371 E.09795
G1 X116.365 Y141.988 E.09182
G1 X114.085 Y139.746 E.09826
G1 X111.972 Y137.595 E.09266
G1 X110.589 Y134.946 E.09181
G1 X109.162 Y132.095 E.09796
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.589 Y117.014 E.09795
G1 X111.972 Y114.365 E.09182
G1 X114.214 Y112.085 E.09826
G1 X116.365 Y109.972 E.09266
G1 X119.014 Y108.589 E.09181
G1 X121.865 Y107.162 E.09796
G1 X128 Y106.213 E.19076
G1 X128.056 Y106.222 E.00176
G1 X134.095 Y107.162 E.1878
G1 X136.946 Y108.589 E.09795
G1 X139.595 Y109.972 E.09182
G1 X141.875 Y112.214 E.09826
G1 X143.988 Y114.365 E.09266
G1 X145.371 Y117.014 E.09181
G1 X146.798 Y119.865 E.09796
G1 X147.287 Y123.005 E.09766
G1 X147.777 Y125.941 E.09145
; CHANGE_LAYER
; Z_HEIGHT: 51.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z51.8
G1 E.8 F2400
G1 F2400
G1 X147.289 Y128.943 E.09172
G1 X146.798 Y132.095 E.09803
G1 X145.365 Y134.957 E.09834
G1 X143.988 Y137.595 E.09143
G1 X141.884 Y139.737 E.09226
G1 X139.595 Y141.988 E.09865
G1 X136.957 Y143.365 E.09143
G1 X134.095 Y144.798 E.09834
G1 X130.942 Y145.289 E.09805
G1 X128 Y145.787 E.09171
G1 X125.017 Y145.289 E.09291
G1 X121.865 Y144.798 E.09804
G1 X119.003 Y143.365 E.09834
G1 X116.365 Y141.988 E.09143
G1 X114.076 Y139.737 E.09865
G1 X111.972 Y137.595 E.09226
G1 X110.595 Y134.957 E.09143
G1 X109.162 Y132.095 E.09834
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.595 Y117.003 E.09834
G1 X111.972 Y114.365 E.09143
G1 X114.223 Y112.076 E.09865
G1 X116.365 Y109.972 E.09226
G1 X119.003 Y108.595 E.09143
G1 X121.865 Y107.162 E.09834
G1 X128 Y106.213 E.19076
G1 X128.068 Y106.223 E.00214
G1 X134.095 Y107.162 E.18742
G1 X136.957 Y108.595 E.09834
G1 X139.595 Y109.972 E.09143
G1 X141.884 Y112.223 E.09865
G1 X143.988 Y114.365 E.09226
G1 X145.365 Y117.003 E.09143
G1 X146.798 Y119.865 E.09834
G1 X147.289 Y123.017 E.09804
G1 X147.777 Y125.941 E.09106
; CHANGE_LAYER
; Z_HEIGHT: 52
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z52
G1 E.8 F2400
G1 F2400
G1 X147.291 Y128.93 E.09133
G1 X146.798 Y132.095 E.09842
G1 X145.359 Y134.969 E.09874
G1 X143.988 Y137.595 E.09103
G1 X141.892 Y139.728 E.09189
G1 X139.595 Y141.988 E.09902
G1 X136.969 Y143.359 E.09103
G1 X134.095 Y144.798 E.09874
G1 X130.93 Y145.291 E.09843
G1 X128 Y145.787 E.09132
G1 X125.03 Y145.291 E.09252
G1 X121.865 Y144.798 E.09843
G1 X118.991 Y143.359 E.09874
G1 X116.365 Y141.988 E.09103
G1 X114.068 Y139.728 E.09902
G1 X111.972 Y137.595 E.09189
G1 X110.601 Y134.969 E.09103
G1 X109.162 Y132.095 E.09874
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.601 Y116.991 E.09873
G1 X111.972 Y114.365 E.09103
G1 X114.232 Y112.068 E.09902
G1 X116.365 Y109.972 E.09189
G1 X118.991 Y108.601 E.09103
G1 X121.865 Y107.162 E.09873
G1 X128 Y106.213 E.19076
G1 X128.081 Y106.225 E.00252
G1 X134.095 Y107.162 E.18704
G1 X136.969 Y108.601 E.09874
G1 X139.595 Y109.972 E.09103
G1 X141.892 Y112.232 E.09902
G1 X143.988 Y114.365 E.09189
G1 X145.359 Y116.991 E.09103
G1 X146.798 Y119.865 E.09874
G1 X147.291 Y123.03 E.09843
M73 P63 R16
G1 X147.777 Y125.941 E.09068
; CHANGE_LAYER
; Z_HEIGHT: 52.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z52.2
G1 E.8 F2400
G1 F2400
G1 X147.292 Y128.918 E.09094
G1 X146.798 Y132.095 E.09881
G1 X145.353 Y134.98 E.09913
G1 X143.988 Y137.595 E.09064
G1 X141.901 Y139.719 E.0915
G1 X139.595 Y141.988 E.09942
G1 X136.98 Y143.353 E.09064
G1 X134.095 Y144.798 E.09913
G1 X130.917 Y145.293 E.09882
G1 X128 Y145.787 E.09093
G1 X125.042 Y145.293 E.09213
G1 X121.865 Y144.798 E.09882
G1 X118.98 Y143.353 E.09913
G1 X116.365 Y141.988 E.09064
G1 X114.059 Y139.719 E.09942
G1 X111.972 Y137.595 E.0915
G1 X110.607 Y134.98 E.09064
G1 X109.162 Y132.095 E.09913
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.607 Y116.98 E.09913
G1 X111.972 Y114.365 E.09064
G1 X114.241 Y112.059 E.09942
G1 X116.365 Y109.972 E.0915
G1 X118.98 Y108.607 E.09064
G1 X121.865 Y107.162 E.09913
G1 X128 Y106.213 E.19076
G1 X128.093 Y106.227 E.0029
G1 X134.095 Y107.162 E.18666
G1 X136.98 Y108.607 E.09913
G1 X139.595 Y109.972 E.09064
G1 X141.901 Y112.241 E.09942
G1 X143.988 Y114.365 E.0915
G1 X145.353 Y116.98 E.09064
G1 X146.798 Y119.865 E.09913
G1 X147.293 Y123.042 E.09882
G1 X147.777 Y125.941 E.09029
; CHANGE_LAYER
; Z_HEIGHT: 52.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z52.4
G1 E.8 F2400
G1 F2400
G1 X147.294 Y128.905 E.09055
G1 X146.798 Y132.095 E.0992
G1 X145.348 Y134.991 E.09951
G1 X143.988 Y137.595 E.09026
G1 X141.909 Y139.71 E.09113
G1 X139.595 Y141.988 E.09979
G1 X136.991 Y143.348 E.09026
G1 X134.095 Y144.798 E.09951
G1 X130.905 Y145.294 E.09921
G1 X128 Y145.787 E.09054
G1 X125.055 Y145.294 E.09174
G1 X121.865 Y144.798 E.09921
G1 X118.969 Y143.348 E.09951
G1 X116.365 Y141.988 E.09026
G1 X114.25 Y139.909 E.09113
G1 X111.972 Y137.595 E.09979
G1 X110.612 Y134.991 E.09026
G1 X109.162 Y132.095 E.09951
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.612 Y116.969 E.09951
G1 X111.972 Y114.365 E.09026
G1 X114.25 Y112.051 E.09979
G1 X116.365 Y109.972 E.09113
G1 X118.969 Y108.612 E.09026
G1 X121.865 Y107.162 E.09951
G1 X128 Y106.213 E.19076
G1 X128.105 Y106.229 E.00328
G1 X134.095 Y107.162 E.18628
G1 X136.991 Y108.612 E.09951
G1 X139.595 Y109.972 E.09026
G1 X141.909 Y112.25 E.09979
G1 X143.988 Y114.365 E.09113
G1 X145.348 Y116.969 E.09026
G1 X146.798 Y119.865 E.09951
G1 X147.294 Y123.055 E.09921
G1 X147.777 Y125.941 E.0899
; CHANGE_LAYER
; Z_HEIGHT: 52.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z52.6
G1 E.8 F2400
G1 F2400
G1 X147.296 Y128.893 E.09017
G1 X146.798 Y132.095 E.09959
G1 X145.342 Y135.003 E.09991
G1 X143.988 Y137.595 E.08986
G1 X141.918 Y139.701 E.09074
G1 X139.595 Y141.988 E.10017
G1 X137.003 Y143.342 E.08986
G1 X134.095 Y144.798 E.09991
G1 X130.892 Y145.296 E.0996
G1 X128 Y145.787 E.09015
G1 X125.067 Y145.296 E.09135
G1 X121.865 Y144.798 E.0996
G1 X118.957 Y143.342 E.09991
G1 X116.365 Y141.988 E.08986
G1 X114.259 Y139.918 E.09074
G1 X111.972 Y137.595 E.10017
G1 X110.618 Y135.003 E.08986
G1 X109.162 Y132.095 E.09991
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19077
G1 X110.618 Y116.957 E.0999
G1 X111.972 Y114.365 E.08986
G1 X114.259 Y112.042 E.10017
G1 X116.365 Y109.972 E.09074
G1 X118.957 Y108.618 E.08986
G1 X121.865 Y107.162 E.0999
G1 X128 Y106.213 E.19076
G1 X128.117 Y106.231 E.00366
G1 X134.095 Y107.162 E.1859
G1 X137.003 Y108.618 E.09991
G1 X139.595 Y109.972 E.08986
G1 X141.918 Y112.259 E.10017
G1 X143.988 Y114.365 E.09074
G1 X145.342 Y116.957 E.08986
G1 X146.798 Y119.865 E.09991
G1 X147.296 Y123.067 E.0996
G1 X147.777 Y125.941 E.08951
; CHANGE_LAYER
; Z_HEIGHT: 52.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z52.8
G1 E.8 F2400
G1 F2400
G1 X147.298 Y128.88 E.08978
G1 X146.798 Y132.095 E.09998
G1 X145.336 Y135.013 E.10028
G1 X143.988 Y137.595 E.08949
G1 X141.927 Y139.692 E.09036
G1 X139.595 Y141.988 E.10055
G1 X137.013 Y143.336 E.08949
G1 X134.095 Y144.798 E.10028
G1 X130.88 Y145.298 E.09999
G1 X128 Y145.787 E.08977
G1 X125.08 Y145.298 E.09096
G1 X121.865 Y144.798 E.09999
G1 X118.947 Y143.336 E.10028
G1 X116.365 Y141.988 E.08949
G1 X114.268 Y139.927 E.09036
G1 X111.972 Y137.595 E.10055
G1 X110.624 Y135.013 E.08949
G1 X109.162 Y132.095 E.10028
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.624 Y116.947 E.10027
G1 X111.972 Y114.365 E.08949
G1 X114.268 Y112.033 E.10055
G1 X116.365 Y109.972 E.09036
G1 X118.947 Y108.624 E.08949
G1 X121.865 Y107.162 E.10027
G1 X128 Y106.213 E.19076
G1 X128.129 Y106.233 E.00404
G1 X134.095 Y107.162 E.18553
G1 X137.013 Y108.624 E.10028
G1 X139.595 Y109.972 E.08949
G1 X141.927 Y112.268 E.10055
G1 X143.988 Y114.365 E.09036
G1 X145.336 Y116.947 E.08949
G1 X146.798 Y119.865 E.10028
G1 X147.298 Y123.08 E.09999
G1 X147.777 Y125.941 E.08912
; CHANGE_LAYER
; Z_HEIGHT: 53
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.456 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z53
G1 E.8 F2400
G1 F2400
G1 X147.3 Y128.868 E.08939
G1 X146.798 Y132.095 E.10037
G1 X145.33 Y135.025 E.10069
G1 X143.988 Y137.595 E.08908
G1 X141.935 Y139.683 E.08998
G1 X139.595 Y141.988 E.10094
G1 X137.025 Y143.33 E.08908
G1 X134.095 Y144.798 E.10069
G1 X130.867 Y145.3 E.10038
G1 X128 Y145.787 E.08938
G1 X125.092 Y145.3 E.09058
G1 X121.865 Y144.798 E.10038
G1 X118.935 Y143.33 E.10069
G1 X116.365 Y141.988 E.08908
G1 X114.277 Y139.935 E.08998
G1 X111.972 Y137.595 E.10094
G1 X110.63 Y135.025 E.08908
G1 X109.162 Y132.095 E.10069
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19077
G1 X110.63 Y116.935 E.10069
G1 X111.972 Y114.365 E.08908
G1 X114.277 Y112.025 E.10094
G1 X116.365 Y109.972 E.08998
G1 X118.935 Y108.63 E.08908
G1 X121.865 Y107.162 E.10069
G1 X128 Y106.213 E.19076
G1 X128.142 Y106.235 E.00441
G1 X134.095 Y107.162 E.18515
G1 X137.025 Y108.63 E.10069
G1 X139.595 Y109.972 E.08908
G1 X141.935 Y112.277 E.10094
G1 X143.988 Y114.365 E.08998
G1 X145.33 Y116.935 E.08908
G1 X146.798 Y119.865 E.10069
G1 X147.3 Y123.093 E.10038
G1 X147.777 Y125.941 E.08873
; CHANGE_LAYER
; Z_HEIGHT: 53.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z53.2
G1 E.8 F2400
G1 F2400
G1 X147.302 Y128.855 E.089
G1 X146.798 Y132.095 E.10076
G1 X145.325 Y135.036 E.10106
G1 X143.988 Y137.595 E.08871
G1 X141.944 Y139.674 E.08958
G1 X139.595 Y141.988 E.10133
G1 X137.036 Y143.325 E.08871
G1 X134.095 Y144.798 E.10106
G1 X130.855 Y145.302 E.10077
G1 X128 Y145.787 E.08899
G1 X125.105 Y145.302 E.09019
G1 X121.865 Y144.798 E.10077
G1 X118.924 Y143.325 E.10106
G1 X116.365 Y141.988 E.08871
G1 X114.286 Y139.944 E.08958
G1 X111.972 Y137.595 E.10133
G1 X110.635 Y135.036 E.08871
G1 X109.162 Y132.095 E.10106
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.635 Y116.924 E.10106
G1 X111.972 Y114.365 E.08871
G1 X114.286 Y112.016 E.10133
G1 X116.365 Y109.972 E.08958
G1 X118.924 Y108.635 E.08871
G1 X121.865 Y107.162 E.10106
G1 X128 Y106.213 E.19076
G1 X128.154 Y106.237 E.00479
G1 X134.095 Y107.162 E.18477
G1 X137.036 Y108.635 E.10106
G1 X139.595 Y109.972 E.08871
G1 X141.944 Y112.286 E.10133
G1 X143.988 Y114.365 E.08958
G1 X145.325 Y116.924 E.08871
G1 X146.798 Y119.865 E.10106
G1 X147.302 Y123.105 E.10077
G1 X147.777 Y125.941 E.08834
; CHANGE_LAYER
; Z_HEIGHT: 53.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z53.4
G1 E.8 F2400
G1 F2400
G1 X147.304 Y128.843 E.08861
G1 X146.798 Y132.095 E.10114
G1 X145.319 Y135.047 E.10145
G1 X143.988 Y137.595 E.08832
G1 X141.953 Y139.665 E.08921
G1 X139.595 Y141.988 E.1017
G1 X137.047 Y143.319 E.08832
G1 X134.095 Y144.798 E.10145
G1 X130.842 Y145.304 E.10116
G1 X128 Y145.787 E.0886
G1 X125.118 Y145.304 E.0898
G1 X121.865 Y144.798 E.10115
G1 X118.913 Y143.319 E.10145
G1 X116.365 Y141.988 E.08832
G1 X114.295 Y139.953 E.08921
G1 X111.972 Y137.595 E.1017
G1 X110.641 Y135.047 E.08832
G1 X109.162 Y132.095 E.10145
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.641 Y116.913 E.10144
G1 X111.972 Y114.365 E.08832
G1 X114.295 Y112.007 E.1017
G1 X116.365 Y109.972 E.08921
M73 P64 R16
G1 X118.913 Y108.641 E.08832
G1 X121.865 Y107.162 E.10144
G1 X128 Y106.213 E.19076
G1 X128.166 Y106.239 E.00517
G1 X134.095 Y107.162 E.18439
G1 X137.047 Y108.641 E.10145
G1 X139.595 Y109.972 E.08832
G1 X141.953 Y112.295 E.1017
G1 X143.988 Y114.365 E.08921
G1 X145.319 Y116.913 E.08832
G1 X146.798 Y119.865 E.10145
G1 X147.304 Y123.118 E.10115
G1 X147.777 Y125.941 E.08795
; CHANGE_LAYER
; Z_HEIGHT: 53.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.455 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z53.6
G1 E.8 F2400
G1 F2400
G1 X147.306 Y128.83 E.08822
G1 X146.798 Y132.095 E.10153
G1 X145.313 Y135.058 E.10183
G1 X143.988 Y137.595 E.08794
G1 X141.961 Y139.656 E.08883
G1 X139.595 Y141.988 E.10209
G1 X137.058 Y143.313 E.08793
G1 X134.095 Y144.798 E.10183
G1 X130.83 Y145.306 E.10154
G1 X128 Y145.787 E.08821
G1 X125.13 Y145.306 E.08941
G1 X121.865 Y144.798 E.10154
G1 X118.902 Y143.313 E.10183
G1 X116.365 Y141.988 E.08794
G1 X114.304 Y139.961 E.08883
G1 X111.972 Y137.595 E.10209
G1 X110.647 Y135.058 E.08793
G1 X109.162 Y132.095 E.10183
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.647 Y116.902 E.10183
G1 X111.972 Y114.365 E.08793
G1 X114.304 Y111.999 E.10209
G1 X116.365 Y109.972 E.08883
G1 X118.902 Y108.647 E.08794
G1 X121.865 Y107.162 E.10183
G1 X128 Y106.213 E.19076
G1 X128.178 Y106.241 E.00555
G1 X134.095 Y107.162 E.18401
G1 X137.058 Y108.647 E.10183
G1 X139.595 Y109.972 E.08793
G1 X141.961 Y112.304 E.10209
G1 X143.988 Y114.365 E.08883
G1 X145.313 Y116.902 E.08794
G1 X146.798 Y119.865 E.10183
G1 X147.306 Y123.13 E.10154
G1 X147.777 Y125.941 E.08757
; CHANGE_LAYER
; Z_HEIGHT: 53.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z53.8
G1 E.8 F2400
G1 F2400
G1 X147.308 Y128.818 E.08783
G1 X146.798 Y132.095 E.10192
G1 X145.307 Y135.07 E.10223
G1 X143.988 Y137.595 E.08754
G1 X141.97 Y139.647 E.08843
G1 X139.595 Y141.988 E.10248
G1 X137.07 Y143.307 E.08753
G1 X134.095 Y144.798 E.10223
G1 X130.817 Y145.308 E.10193
G1 X128 Y145.787 E.08782
G1 X125.143 Y145.308 E.08902
G1 X121.865 Y144.798 E.10193
G1 X118.89 Y143.307 E.10223
G1 X116.365 Y141.988 E.08754
G1 X114.313 Y139.97 E.08843
G1 X111.972 Y137.595 E.10248
G1 X110.653 Y135.07 E.08753
G1 X109.162 Y132.095 E.10223
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.653 Y116.89 E.10223
G1 X111.972 Y114.365 E.08753
G1 X114.313 Y111.99 E.10248
G1 X116.365 Y109.972 E.08843
G1 X118.89 Y108.653 E.08754
G1 X121.865 Y107.162 E.10223
G1 X128 Y106.213 E.19076
G1 X128.19 Y106.243 E.00593
G1 X134.095 Y107.162 E.18363
G1 X137.07 Y108.653 E.10223
G1 X139.595 Y109.972 E.08753
G1 X141.97 Y112.313 E.10248
G1 X143.988 Y114.365 E.08843
G1 X145.307 Y116.89 E.08754
G1 X146.798 Y119.865 E.10223
G1 X147.308 Y123.143 E.10193
G1 X147.777 Y125.941 E.08718
; CHANGE_LAYER
; Z_HEIGHT: 54
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z54
G1 E.8 F2400
G1 F2400
G1 X147.31 Y128.805 E.08744
G1 X146.798 Y132.095 E.10231
G1 X145.302 Y135.081 E.10262
G1 X143.988 Y137.595 E.08715
G1 X141.979 Y139.638 E.08805
G1 X139.595 Y141.988 E.10287
G1 X137.081 Y143.302 E.08715
G1 X134.095 Y144.798 E.10262
G1 X130.805 Y145.31 E.10232
G1 X128 Y145.787 E.08743
G1 X125.155 Y145.31 E.08863
G1 X121.865 Y144.798 E.10232
G1 X118.879 Y143.302 E.10262
G1 X116.365 Y141.988 E.08715
G1 X114.322 Y139.979 E.08805
G1 X111.972 Y137.595 E.10287
G1 X110.658 Y135.081 E.08715
G1 X109.162 Y132.095 E.10262
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19077
G1 X110.658 Y116.879 E.10261
G1 X111.972 Y114.365 E.08715
G1 X114.322 Y111.981 E.10287
G1 X116.365 Y109.972 E.08805
G1 X118.879 Y108.658 E.08715
G1 X121.865 Y107.162 E.10261
G1 X128 Y106.213 E.19076
G1 X128.202 Y106.245 E.00631
G1 X134.095 Y107.162 E.18325
G1 X137.081 Y108.658 E.10262
G1 X139.595 Y109.972 E.08715
G1 X141.979 Y112.322 E.10287
G1 X143.988 Y114.365 E.08805
G1 X145.302 Y116.879 E.08715
G1 X146.798 Y119.865 E.10262
G1 X147.31 Y123.155 E.10232
G1 X147.777 Y125.941 E.08679
; CHANGE_LAYER
; Z_HEIGHT: 54.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z54.2
G1 E.8 F2400
G1 F2400
G1 X147.312 Y128.793 E.08706
G1 X146.798 Y132.095 E.1027
G1 X145.296 Y135.092 E.10299
G1 X143.988 Y137.595 E.08678
G1 X141.987 Y139.629 E.08768
G1 X139.595 Y141.988 E.10324
G1 X137.092 Y143.296 E.08678
M73 P64 R15
G1 X134.095 Y144.798 E.10299
G1 X130.792 Y145.312 E.10271
G1 X128 Y145.787 E.08704
G1 X125.168 Y145.312 E.08824
G1 X121.865 Y144.798 E.10271
G1 X118.868 Y143.296 E.10299
G1 X116.365 Y141.988 E.08678
G1 X113.973 Y139.629 E.10324
G1 X111.972 Y137.595 E.08768
G1 X110.664 Y135.092 E.08678
G1 X109.162 Y132.095 E.10299
G1 X108.213 Y126 E.18956
G1 X109.162 Y119.865 E.19077
G1 X110.664 Y116.868 E.10298
G1 X111.972 Y114.365 E.08678
G1 X114.331 Y111.973 E.10324
G1 X116.365 Y109.972 E.08768
G1 X118.868 Y108.664 E.08678
G1 X121.865 Y107.162 E.10298
G1 X128 Y106.213 E.19076
G1 X128.215 Y106.247 E.00669
G1 X134.095 Y107.162 E.18287
G1 X137.092 Y108.664 E.10299
G1 X139.595 Y109.972 E.08678
G1 X141.987 Y112.331 E.10324
G1 X143.988 Y114.365 E.08768
G1 X145.296 Y116.868 E.08678
G1 X146.798 Y119.865 E.10299
G1 X147.312 Y123.168 E.10271
G1 X147.777 Y125.941 E.0864
; CHANGE_LAYER
; Z_HEIGHT: 54.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z54.4
G1 E.8 F2400
G1 F2400
G1 X147.314 Y128.78 E.08667
G1 X146.798 Y132.095 E.10309
G1 X145.29 Y135.103 E.10339
G1 X143.988 Y137.595 E.08638
G1 X141.996 Y139.62 E.0873
G1 X139.595 Y141.988 E.10362
G1 X137.103 Y143.29 E.08637
G1 X134.095 Y144.798 E.10339
G1 X130.78 Y145.314 E.1031
G1 X128 Y145.787 E.08666
G1 X125.18 Y145.314 E.08785
G1 X121.865 Y144.798 E.1031
G1 X118.857 Y143.29 E.10339
G1 X116.365 Y141.988 E.08638
G1 X114.34 Y139.996 E.0873
G1 X111.972 Y137.595 E.10362
G1 X110.67 Y135.103 E.08637
G1 X109.162 Y132.095 E.10339
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.67 Y116.857 E.10339
G1 X111.972 Y114.365 E.08637
G1 X114.34 Y111.964 E.10362
G1 X116.365 Y109.972 E.0873
G1 X118.857 Y108.67 E.08638
G1 X121.865 Y107.162 E.10339
G1 X128 Y106.213 E.19076
G1 X128.227 Y106.248 E.00707
G1 X134.095 Y107.162 E.18249
G1 X137.103 Y108.67 E.10339
G1 X139.595 Y109.972 E.08637
G1 X141.996 Y112.34 E.10362
G1 X143.988 Y114.365 E.0873
G1 X145.29 Y116.857 E.08638
G1 X146.798 Y119.865 E.10339
G1 X147.314 Y123.18 E.1031
G1 X147.777 Y125.941 E.08601
; CHANGE_LAYER
; Z_HEIGHT: 54.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.455 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z54.6
G1 E.8 F2400
G1 F2400
G1 X147.316 Y128.768 E.08628
G1 X146.798 Y132.095 E.10348
G1 X145.284 Y135.115 E.10378
G1 X143.988 Y137.595 E.08599
G1 X142.004 Y139.611 E.08692
G1 X139.595 Y141.988 E.104
G1 X137.115 Y143.284 E.08599
G1 X134.095 Y144.798 E.10378
G1 X130.767 Y145.316 E.10349
G1 X128 Y145.787 E.08627
G1 X125.193 Y145.316 E.08747
G1 X121.865 Y144.798 E.10349
G1 X118.845 Y143.284 E.10378
G1 X116.365 Y141.988 E.08599
G1 X114.349 Y140.004 E.08692
G1 X111.972 Y137.595 E.104
G1 X110.676 Y135.115 E.08599
G1 X109.162 Y132.095 E.10378
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.676 Y116.845 E.10378
G1 X111.972 Y114.365 E.08599
G1 X114.349 Y111.956 E.104
G1 X116.365 Y109.972 E.08692
G1 X118.845 Y108.676 E.08599
G1 X121.865 Y107.162 E.10378
G1 X128 Y106.213 E.19076
G1 X128.239 Y106.25 E.00745
G1 X134.095 Y107.162 E.18211
G1 X137.115 Y108.676 E.10378
G1 X139.595 Y109.972 E.08599
G1 X142.004 Y112.349 E.104
G1 X143.988 Y114.365 E.08692
G1 X145.284 Y116.845 E.08599
G1 X146.798 Y119.865 E.10378
G1 X147.316 Y123.193 E.10349
G1 X147.777 Y125.941 E.08562
; CHANGE_LAYER
; Z_HEIGHT: 54.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z54.8
G1 E.8 F2400
G1 F2400
G1 X147.317 Y128.755 E.08589
G1 X146.798 Y132.095 E.10386
G1 X145.279 Y135.126 E.10416
G1 X143.988 Y137.595 E.08561
G1 X142.013 Y139.602 E.08654
G1 X139.595 Y141.988 E.10438
G1 X137.126 Y143.279 E.08561
G1 X134.095 Y144.798 E.10416
G1 X130.755 Y145.318 E.10388
M73 P65 R15
G1 X128 Y145.787 E.08588
G1 X125.205 Y145.318 E.08708
G1 X121.865 Y144.798 E.10387
G1 X118.834 Y143.279 E.10416
G1 X116.365 Y141.988 E.08561
G1 X114.358 Y140.013 E.08654
G1 X111.972 Y137.595 E.10438
G1 X110.681 Y135.126 E.08561
G1 X109.162 Y132.095 E.10416
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.681 Y116.834 E.10416
G1 X111.972 Y114.365 E.08561
G1 X113.947 Y112.358 E.08654
G1 X116.365 Y109.972 E.10438
G1 X118.834 Y108.681 E.08561
G1 X121.865 Y107.162 E.10416
G1 X128 Y106.213 E.19076
G1 X128.251 Y106.252 E.00782
G1 X134.095 Y107.162 E.18174
G1 X137.126 Y108.681 E.10416
G1 X139.595 Y109.972 E.08561
G1 X142.013 Y112.358 E.10438
G1 X143.988 Y114.365 E.08654
G1 X145.279 Y116.834 E.08561
G1 X146.798 Y119.865 E.10416
G1 X147.318 Y123.205 E.10387
G1 X147.777 Y125.941 E.08523
; CHANGE_LAYER
; Z_HEIGHT: 55
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z55
G1 E.8 F2400
G1 F2400
G1 X147.319 Y128.743 E.0855
G1 X146.798 Y132.095 E.10425
G1 X145.273 Y135.137 E.10454
G1 X143.988 Y137.595 E.08523
G1 X142.022 Y139.593 E.08615
G1 X139.595 Y141.988 E.10477
G1 X137.137 Y143.273 E.08523
G1 X134.095 Y144.798 E.10454
G1 X130.742 Y145.319 E.10427
G1 X128 Y145.787 E.08549
G1 X125.218 Y145.319 E.08669
G1 X121.865 Y144.798 E.10426
G1 X118.823 Y143.273 E.10454
G1 X116.365 Y141.988 E.08523
G1 X114.367 Y140.022 E.08615
G1 X111.972 Y137.595 E.10477
G1 X110.687 Y135.137 E.08523
G1 X109.162 Y132.095 E.10454
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.687 Y116.823 E.10453
G1 X111.972 Y114.365 E.08523
G1 X113.938 Y112.367 E.08615
G1 X116.365 Y109.972 E.10477
G1 X118.823 Y108.687 E.08523
G1 X121.865 Y107.162 E.10453
G1 X128 Y106.213 E.19076
G1 X128.263 Y106.254 E.0082
G1 X134.095 Y107.162 E.18136
G1 X137.137 Y108.687 E.10454
G1 X139.595 Y109.972 E.08523
G1 X142.022 Y112.367 E.10477
G1 X143.988 Y114.365 E.08615
G1 X145.273 Y116.823 E.08523
G1 X146.798 Y119.865 E.10454
G1 X147.319 Y123.218 E.10426
G1 X147.777 Y125.941 E.08484
; CHANGE_LAYER
; Z_HEIGHT: 55.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z55.2
G1 E.8 F2400
G1 F2400
G1 X147.321 Y128.73 E.08511
G1 X146.798 Y132.095 E.10464
G1 X145.267 Y135.149 E.10495
G1 X143.988 Y137.595 E.08482
G1 X142.03 Y139.585 E.08577
G1 X139.595 Y141.988 E.10515
G1 X137.149 Y143.267 E.08481
G1 X134.095 Y144.798 E.10495
G1 X130.73 Y145.321 E.10465
G1 X128 Y145.787 E.0851
G1 X125.23 Y145.321 E.0863
G1 X121.865 Y144.798 E.10465
G1 X118.811 Y143.267 E.10495
G1 X116.365 Y141.988 E.08482
G1 X114.375 Y140.03 E.08577
G1 X111.972 Y137.595 E.10515
G1 X110.693 Y135.149 E.08481
G1 X109.162 Y132.095 E.10495
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.693 Y116.811 E.10495
G1 X111.972 Y114.365 E.08482
G1 X113.93 Y112.375 E.08577
G1 X116.365 Y109.972 E.10515
G1 X118.811 Y108.693 E.08481
G1 X121.865 Y107.162 E.10495
G1 X128 Y106.213 E.19076
G1 X128.276 Y106.256 E.00858
G1 X134.095 Y107.162 E.18098
G1 X137.149 Y108.693 E.10495
G1 X139.595 Y109.972 E.08481
G1 X142.03 Y112.375 E.10515
G1 X143.988 Y114.365 E.08577
G1 X145.267 Y116.811 E.08482
G1 X146.798 Y119.865 E.10495
G1 X147.321 Y123.23 E.10465
G1 X147.777 Y125.941 E.08446
; CHANGE_LAYER
; Z_HEIGHT: 55.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.455 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z55.4
G1 E.8 F2400
G1 F2400
G1 X147.323 Y128.718 E.08472
G1 X146.798 Y132.095 E.10503
G1 X145.261 Y135.159 E.10532
G1 X143.988 Y137.595 E.08445
G1 X142.039 Y139.576 E.08539
G1 X139.595 Y141.988 E.10553
G1 X137.159 Y143.261 E.08444
G1 X134.095 Y144.798 E.10532
G1 X130.717 Y145.323 E.10504
G1 X128 Y145.787 E.08471
G1 X125.243 Y145.323 E.08591
G1 X121.865 Y144.798 E.10504
G1 X118.801 Y143.261 E.10532
G1 X116.365 Y141.988 E.08445
G1 X114.384 Y140.039 E.08539
G1 X111.972 Y137.595 E.10553
G1 X110.699 Y135.159 E.08444
G1 X109.162 Y132.095 E.10532
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.699 Y116.801 E.10532
G1 X111.972 Y114.365 E.08445
G1 X113.921 Y112.384 E.08539
G1 X116.365 Y109.972 E.10553
G1 X118.801 Y108.699 E.08444
G1 X121.865 Y107.162 E.10532
G1 X128 Y106.213 E.19076
G1 X128.288 Y106.258 E.00896
G1 X134.095 Y107.162 E.1806
G1 X137.159 Y108.699 E.10532
G1 X139.595 Y109.972 E.08444
G1 X142.039 Y112.384 E.10553
G1 X143.988 Y114.365 E.08539
G1 X145.261 Y116.801 E.08445
G1 X146.798 Y119.865 E.10532
G1 X147.323 Y123.243 E.10504
G1 X147.777 Y125.941 E.08407
; CHANGE_LAYER
; Z_HEIGHT: 55.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.455 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z55.6
G1 E.8 F2400
G1 F2400
G1 X147.325 Y128.705 E.08433
G1 X146.798 Y132.095 E.10542
G1 X145.256 Y135.171 E.10571
G1 X143.988 Y137.595 E.08406
G1 X142.048 Y139.567 E.08501
G1 X139.595 Y141.988 E.10592
G1 X137.17 Y143.256 E.08406
G1 X134.095 Y144.798 E.10571
G1 X130.705 Y145.325 E.10543
G1 X128 Y145.787 E.08432
G1 X125.255 Y145.325 E.08552
G1 X121.865 Y144.798 E.10543
G1 X118.789 Y143.256 E.10571
G1 X116.365 Y141.988 E.08406
G1 X114.393 Y140.048 E.08501
G1 X111.972 Y137.595 E.10592
G1 X110.704 Y135.171 E.08406
G1 X109.162 Y132.095 E.10571
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.704 Y116.79 E.1057
G1 X111.972 Y114.365 E.08406
G1 X113.912 Y112.393 E.08501
G1 X116.365 Y109.972 E.10592
G1 X118.789 Y108.704 E.08406
G1 X121.865 Y107.162 E.1057
G1 X128 Y106.213 E.19076
G1 X128.3 Y106.26 E.00934
G1 X134.095 Y107.162 E.18022
G1 X137.17 Y108.704 E.10571
G1 X139.595 Y109.972 E.08406
G1 X142.048 Y112.393 E.10592
G1 X143.988 Y114.365 E.08501
G1 X145.256 Y116.79 E.08406
G1 X146.798 Y119.865 E.10571
G1 X147.325 Y123.255 E.10543
G1 X147.777 Y125.941 E.08368
; CHANGE_LAYER
; Z_HEIGHT: 55.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z55.8
G1 E.8 F2400
G1 F2400
G1 X147.327 Y128.693 E.08395
G1 X146.798 Y132.095 E.10581
G1 X145.25 Y135.182 E.10611
G1 X143.988 Y137.595 E.08366
G1 X142.057 Y139.557 E.08461
G1 X139.595 Y141.988 E.10632
G1 X137.182 Y143.25 E.08365
G1 X134.095 Y144.798 E.10611
G1 X130.692 Y145.327 E.10582
G1 X128 Y145.787 E.08393
G1 X125.268 Y145.327 E.08513
G1 X121.865 Y144.798 E.10582
G1 X118.778 Y143.25 E.10611
G1 X116.365 Y141.988 E.08366
G1 X114.403 Y140.057 E.08461
G1 X111.972 Y137.595 E.10632
G1 X110.71 Y135.182 E.08365
G1 X109.162 Y132.095 E.10611
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.71 Y116.778 E.10611
G1 X111.972 Y114.365 E.08366
G1 X113.903 Y112.403 E.08461
G1 X116.365 Y109.972 E.10632
G1 X118.778 Y108.71 E.08365
G1 X121.865 Y107.162 E.10611
G1 X128 Y106.213 E.19076
G1 X128.312 Y106.262 E.00972
G1 X134.095 Y107.162 E.17984
G1 X137.182 Y108.71 E.10611
G1 X139.595 Y109.972 E.08365
G1 X142.057 Y112.403 E.10632
G1 X143.988 Y114.365 E.08461
G1 X145.25 Y116.778 E.08366
G1 X146.798 Y119.865 E.10611
G1 X147.327 Y123.268 E.10582
G1 X147.777 Y125.941 E.08329
; CHANGE_LAYER
; Z_HEIGHT: 56
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z56
G1 E.8 F2400
G1 F2400
G1 X147.329 Y128.68 E.08356
G1 X146.798 Y132.095 E.1062
G1 X145.244 Y135.193 E.10649
G1 X143.988 Y137.595 E.08328
G1 X142.065 Y139.549 E.08424
G1 X139.595 Y141.988 E.10668
G1 X137.193 Y143.244 E.08327
G1 X134.095 Y144.798 E.10649
G1 X130.68 Y145.329 E.10621
G1 X128 Y145.787 E.08355
G1 X125.28 Y145.329 E.08474
G1 X121.865 Y144.798 E.10621
G1 X118.767 Y143.244 E.10649
G1 X116.365 Y141.988 E.08328
G1 X114.411 Y140.065 E.08424
G1 X111.972 Y137.595 E.10668
G1 X110.716 Y135.193 E.08327
G1 X109.162 Y132.095 E.10649
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.716 Y116.767 E.10649
G1 X111.972 Y114.365 E.08328
G1 X113.895 Y112.411 E.08424
G1 X116.365 Y109.972 E.10668
G1 X118.767 Y108.716 E.08327
G1 X121.865 Y107.162 E.10649
G1 X128 Y106.213 E.19076
G1 X128.324 Y106.264 E.0101
G1 X134.095 Y107.162 E.17946
G1 X137.193 Y108.716 E.10649
G1 X139.595 Y109.972 E.08327
G1 X142.065 Y112.411 E.10668
G1 X143.988 Y114.365 E.08424
G1 X145.244 Y116.767 E.08328
M73 P66 R15
G1 X146.798 Y119.865 E.10649
G1 X147.329 Y123.28 E.10621
G1 X147.777 Y125.941 E.0829
; CHANGE_LAYER
; Z_HEIGHT: 56.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z56.2
G1 E.8 F2400
G1 F2400
G1 X147.331 Y128.668 E.08317
G1 X146.798 Y132.095 E.10659
G1 X145.238 Y135.204 E.10688
G1 X143.988 Y137.595 E.08289
G1 X142.074 Y139.54 E.08386
G1 X139.595 Y141.988 E.10707
G1 X137.204 Y143.238 E.08289
G1 X134.095 Y144.798 E.10688
G1 X130.667 Y145.331 E.1066
G1 X128 Y145.787 E.08316
G1 X125.293 Y145.331 E.08436
G1 X121.865 Y144.798 E.1066
G1 X118.756 Y143.238 E.10688
G1 X116.365 Y141.988 E.08289
G1 X114.42 Y140.074 E.08386
G1 X111.972 Y137.595 E.10707
G1 X110.722 Y135.204 E.08289
G1 X109.162 Y132.095 E.10688
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.722 Y116.756 E.10687
G1 X111.972 Y114.365 E.08289
G1 X113.886 Y112.42 E.08386
G1 X116.365 Y109.972 E.10707
G1 X118.756 Y108.722 E.08289
G1 X121.865 Y107.162 E.10687
G1 X128 Y106.213 E.19076
G1 X128.336 Y106.266 E.01048
G1 X134.095 Y107.162 E.17908
G1 X137.204 Y108.722 E.10688
G1 X139.595 Y109.972 E.08289
G1 X141.54 Y111.886 E.08386
G1 X143.988 Y114.365 E.10707
G1 X145.238 Y116.756 E.08289
G1 X146.798 Y119.865 E.10688
G1 X147.331 Y123.293 E.1066
G1 X147.777 Y125.941 E.08251
; CHANGE_LAYER
; Z_HEIGHT: 56.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z56.4
G1 E.8 F2400
G1 F2400
G1 X147.333 Y128.655 E.08278
G1 X146.798 Y132.095 E.10698
G1 X145.233 Y135.215 E.10726
G1 X143.988 Y137.595 E.08251
G1 X142.083 Y139.53 E.08346
G1 X139.595 Y141.988 E.10747
G1 X137.215 Y143.233 E.08251
G1 X134.095 Y144.798 E.10726
G1 X130.655 Y145.333 E.10699
G1 X128 Y145.787 E.08277
G1 X125.305 Y145.333 E.08397
G1 X121.865 Y144.798 E.10698
G1 X118.745 Y143.233 E.10726
G1 X116.365 Y141.988 E.08251
G1 X114.43 Y140.083 E.08346
G1 X111.972 Y137.595 E.10747
G1 X110.727 Y135.215 E.08251
G1 X109.162 Y132.095 E.10726
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.727 Y116.745 E.10725
G1 X111.972 Y114.365 E.08251
G1 X113.877 Y112.43 E.08346
G1 X116.365 Y109.972 E.10747
G1 X118.745 Y108.727 E.08251
G1 X121.865 Y107.162 E.10725
G1 X128 Y106.213 E.19076
G1 X128.349 Y106.268 E.01086
G1 X134.095 Y107.162 E.1787
G1 X137.215 Y108.727 E.10726
G1 X139.595 Y109.972 E.08251
G1 X141.53 Y111.877 E.08346
G1 X143.988 Y114.365 E.10747
G1 X145.233 Y116.745 E.08251
G1 X146.798 Y119.865 E.10726
G1 X147.333 Y123.305 E.10698
G1 X147.777 Y125.941 E.08212
; CHANGE_LAYER
; Z_HEIGHT: 56.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z56.6
G1 E.8 F2400
G1 F2400
G1 X147.335 Y128.643 E.08239
G1 X146.798 Y132.095 E.10736
G1 X145.227 Y135.227 E.10765
G1 X143.988 Y137.595 E.08211
G1 X142.091 Y139.522 E.08309
G1 X139.595 Y141.989 E.10783
G1 X137.227 Y143.227 E.08211
G1 X134.095 Y144.798 E.10765
G1 X130.642 Y145.335 E.10738
G1 X128 Y145.787 E.08238
G1 X125.318 Y145.335 E.08358
G1 X121.865 Y144.798 E.10737
G1 X118.733 Y143.227 E.10765
G1 X116.365 Y141.988 E.08211
G1 X114.438 Y140.091 E.08309
G1 X111.972 Y137.595 E.10783
G1 X110.733 Y135.227 E.08211
G1 X109.162 Y132.095 E.10765
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.733 Y116.733 E.10765
G1 X111.972 Y114.365 E.08211
G1 X113.869 Y112.438 E.08309
G1 X116.365 Y109.972 E.10783
G1 X118.733 Y108.733 E.08211
G1 X121.865 Y107.162 E.10765
G1 X128 Y106.213 E.19076
G1 X128.361 Y106.27 E.01123
G1 X134.095 Y107.162 E.17833
G1 X137.227 Y108.733 E.10765
G1 X139.595 Y109.972 E.08211
G1 X141.522 Y111.869 E.08309
G1 X143.988 Y114.365 E.10783
G1 X145.227 Y116.733 E.08211
G1 X146.798 Y119.865 E.10765
G1 X147.335 Y123.318 E.10737
G1 X147.777 Y125.941 E.08173
; CHANGE_LAYER
; Z_HEIGHT: 56.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z56.8
G1 E.8 F2400
G1 F2400
G1 X147.337 Y128.63 E.082
G1 X146.798 Y132.095 E.10775
G1 X145.221 Y135.238 E.10804
G1 X143.988 Y137.595 E.08173
G1 X142.1 Y139.512 E.08269
G1 X139.595 Y141.989 E.10823
G1 X137.238 Y143.221 E.08172
G1 X134.095 Y144.798 E.10804
G1 X130.63 Y145.337 E.10776
G1 X128 Y145.787 E.08199
G1 X125.33 Y145.337 E.08319
G1 X121.865 Y144.798 E.10776
G1 X118.722 Y143.221 E.10804
G1 X116.365 Y141.988 E.08173
G1 X114.448 Y140.1 E.08269
G1 X111.972 Y137.595 E.10823
G1 X110.739 Y135.238 E.08172
G1 X109.162 Y132.095 E.10804
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.739 Y116.722 E.10804
G1 X111.972 Y114.365 E.08173
G1 X113.86 Y112.448 E.08269
G1 X116.365 Y109.972 E.10823
G1 X118.722 Y108.739 E.08172
G1 X121.865 Y107.162 E.10804
G1 X128 Y106.213 E.19076
G1 X128.373 Y106.272 E.01161
G1 X134.095 Y107.162 E.17795
G1 X137.238 Y108.739 E.10804
G1 X139.595 Y109.972 E.08173
G1 X141.512 Y111.86 E.08269
G1 X143.988 Y114.365 E.10823
G1 X145.221 Y116.722 E.08172
G1 X146.798 Y119.865 E.10804
G1 X147.337 Y123.33 E.10776
G1 X147.777 Y125.941 E.08135
; CHANGE_LAYER
; Z_HEIGHT: 57
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z57
G1 E.8 F2400
G1 F2400
G1 X147.339 Y128.618 E.08161
G1 X146.798 Y132.095 E.10814
G1 X145.215 Y135.249 E.10843
G1 X143.988 Y137.595 E.08134
G1 X142.108 Y139.504 E.08233
G1 X139.595 Y141.989 E.1086
G1 X137.249 Y143.215 E.08133
G1 X134.095 Y144.798 E.10843
G1 X130.617 Y145.339 E.10815
G1 X128 Y145.787 E.0816
G1 X125.343 Y145.339 E.0828
G1 X121.865 Y144.798 E.10815
G1 X118.711 Y143.215 E.10843
G1 X116.365 Y141.988 E.08134
G1 X114.456 Y140.108 E.08233
G1 X111.972 Y137.595 E.1086
G1 X110.745 Y135.249 E.08133
G1 X109.162 Y132.095 E.10843
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.745 Y116.711 E.10842
G1 X111.972 Y114.365 E.08134
G1 X113.852 Y112.456 E.08233
G1 X116.365 Y109.972 E.1086
G1 X118.711 Y108.745 E.08133
G1 X121.865 Y107.162 E.10842
G1 X128 Y106.213 E.19076
G1 X128.385 Y106.273 E.01199
G1 X134.095 Y107.162 E.17757
G1 X137.249 Y108.745 E.10843
G1 X139.595 Y109.972 E.08134
G1 X141.504 Y111.852 E.08233
G1 X143.988 Y114.365 E.1086
G1 X145.215 Y116.711 E.08133
M73 P66 R14
G1 X146.798 Y119.865 E.10843
G1 X147.339 Y123.343 E.10815
G1 X147.777 Y125.941 E.08096
; CHANGE_LAYER
; Z_HEIGHT: 57.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z57.2
G1 E.8 F2400
G1 F2400
G1 X147.341 Y128.605 E.08122
G1 X146.798 Y132.095 E.10853
G1 X145.209 Y135.26 E.10881
G1 X143.988 Y137.595 E.08095
G1 X142.117 Y139.494 E.08193
G1 X139.595 Y141.989 E.109
G1 X137.26 Y143.209 E.08095
G1 X134.095 Y144.798 E.10881
G1 X130.605 Y145.341 E.10854
G1 X128 Y145.787 E.08121
G1 X125.355 Y145.341 E.08241
G1 X121.865 Y144.798 E.10854
G1 X118.7 Y143.209 E.10881
G1 X116.365 Y141.988 E.08095
G1 X114.466 Y140.117 E.08193
G1 X111.971 Y137.595 E.109
G1 X110.751 Y135.26 E.08095
G1 X109.162 Y132.095 E.10881
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.751 Y116.7 E.10881
G1 X111.972 Y114.365 E.08095
G1 X113.843 Y112.466 E.08193
G1 X116.365 Y109.971 E.109
G1 X118.7 Y108.751 E.08095
G1 X121.865 Y107.162 E.10881
G1 X128 Y106.213 E.19076
G1 X128.397 Y106.275 E.01237
G1 X134.095 Y107.162 E.17719
G1 X137.26 Y108.751 E.10881
G1 X139.595 Y109.972 E.08095
G1 X141.494 Y111.843 E.08193
G1 X143.989 Y114.365 E.109
G1 X145.209 Y116.7 E.08095
G1 X146.798 Y119.865 E.10881
G1 X147.341 Y123.355 E.10854
G1 X147.777 Y125.941 E.08057
; CHANGE_LAYER
; Z_HEIGHT: 57.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z57.4
G1 E.8 F2400
G1 F2400
G1 X147.343 Y128.593 E.08084
G1 X146.798 Y132.095 E.10892
G1 X145.204 Y135.271 E.10919
G1 X143.988 Y137.595 E.08057
G1 X142.126 Y139.485 E.08155
G1 X139.595 Y141.989 E.10938
G1 X137.271 Y143.204 E.08057
G1 X134.095 Y144.798 E.10919
G1 X130.592 Y145.343 E.10893
G1 X128 Y145.787 E.08083
G1 X125.368 Y145.343 E.08202
G1 X121.865 Y144.798 E.10893
G1 X118.689 Y143.204 E.10919
G1 X116.365 Y141.988 E.08057
G1 X114.475 Y140.126 E.08155
G1 X111.971 Y137.595 E.10938
G1 X110.756 Y135.271 E.08057
G1 X109.162 Y132.095 E.10919
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.756 Y116.689 E.10919
M73 P67 R14
G1 X111.972 Y114.365 E.08057
G1 X113.834 Y112.475 E.08155
G1 X116.365 Y109.971 E.10938
G1 X118.689 Y108.756 E.08057
G1 X121.865 Y107.162 E.10919
G1 X128 Y106.213 E.19076
G1 X128.41 Y106.277 E.01275
G1 X134.095 Y107.162 E.17681
G1 X137.271 Y108.756 E.10919
G1 X139.595 Y109.972 E.08057
G1 X141.485 Y111.834 E.08155
G1 X143.989 Y114.365 E.10938
G1 X145.204 Y116.689 E.08057
G1 X146.798 Y119.865 E.10919
G1 X147.343 Y123.368 E.10893
G1 X147.777 Y125.941 E.08018
; CHANGE_LAYER
; Z_HEIGHT: 57.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z57.6
G1 E.8 F2400
G1 F2400
G1 X147.344 Y128.58 E.08045
G1 X146.798 Y132.095 E.10931
G1 X145.198 Y135.283 E.10959
G1 X143.988 Y137.595 E.08018
G1 X142.134 Y139.477 E.08118
G1 X139.595 Y141.989 E.10975
G1 X137.283 Y143.198 E.08017
G1 X134.095 Y144.798 E.10959
G1 X130.58 Y145.344 E.10932
G1 X128 Y145.787 E.08044
G1 X125.38 Y145.344 E.08163
G1 X121.865 Y144.798 E.10932
G1 X118.677 Y143.198 E.10959
G1 X116.365 Y141.988 E.08018
G1 X114.483 Y140.134 E.08118
G1 X111.971 Y137.595 E.10975
G1 X110.762 Y135.283 E.08017
G1 X109.162 Y132.095 E.10959
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.762 Y116.677 E.10959
G1 X111.972 Y114.365 E.08018
G1 X113.826 Y112.483 E.08118
G1 X116.365 Y109.971 E.10975
G1 X118.677 Y108.762 E.08017
G1 X121.865 Y107.162 E.10959
G1 X128 Y106.213 E.19076
G1 X128.422 Y106.279 E.01313
G1 X134.095 Y107.162 E.17643
G1 X137.283 Y108.762 E.10959
G1 X139.595 Y109.972 E.08018
G1 X141.477 Y111.826 E.08118
G1 X143.989 Y114.365 E.10975
G1 X145.198 Y116.677 E.08017
G1 X146.798 Y119.865 E.10959
G1 X147.344 Y123.38 E.10932
G1 X147.777 Y125.941 E.07979
; CHANGE_LAYER
; Z_HEIGHT: 57.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.454 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z57.8
G1 E.8 F2400
G1 F2400
G1 X147.346 Y128.568 E.08006
G1 X146.798 Y132.095 E.1097
G1 X145.192 Y135.294 E.10998
G1 X143.988 Y137.595 E.07979
G1 X142.143 Y139.468 E.0808
G1 X139.595 Y141.989 E.11013
G1 X137.294 Y143.192 E.07978
G1 X134.095 Y144.798 E.10998
G1 X130.567 Y145.346 E.10971
G1 X128 Y145.787 E.08005
G1 X125.393 Y145.346 E.08124
G1 X121.865 Y144.798 E.1097
G1 X118.666 Y143.192 E.10998
G1 X116.365 Y141.988 E.07979
G1 X114.492 Y140.143 E.0808
G1 X111.971 Y137.595 E.11013
G1 X110.768 Y135.294 E.07978
G1 X109.162 Y132.095 E.10998
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.768 Y116.666 E.10997
G1 X111.972 Y114.365 E.07979
G1 X113.817 Y112.492 E.0808
G1 X116.365 Y109.971 E.11013
G1 X118.666 Y108.768 E.07978
G1 X121.865 Y107.162 E.10997
G1 X128 Y106.213 E.19076
G1 X128.434 Y106.281 E.01351
G1 X134.095 Y107.162 E.17605
G1 X137.294 Y108.768 E.10998
G1 X139.595 Y109.972 E.07979
G1 X141.468 Y111.817 E.0808
G1 X143.989 Y114.365 E.11013
G1 X145.192 Y116.666 E.07978
G1 X146.798 Y119.865 E.10998
G1 X147.346 Y123.393 E.1097
G1 X147.777 Y125.941 E.0794
; CHANGE_LAYER
; Z_HEIGHT: 58
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z58
G1 E.8 F2400
G1 F2400
G1 X147.348 Y128.555 E.07967
G1 X146.798 Y132.095 E.11008
G1 X145.186 Y135.305 E.11036
G1 X143.988 Y137.595 E.0794
G1 X142.151 Y139.459 E.08042
G1 X139.595 Y141.989 E.11051
G1 X137.305 Y143.186 E.0794
G1 X134.095 Y144.798 E.11036
G1 X130.555 Y145.348 E.1101
G1 X128 Y145.787 E.07966
G1 X125.405 Y145.348 E.08086
G1 X121.865 Y144.798 E.11009
G1 X118.655 Y143.186 E.11036
G1 X116.365 Y141.988 E.0794
G1 X114.501 Y140.151 E.08042
G1 X111.971 Y137.595 E.11051
G1 X110.774 Y135.305 E.0794
G1 X109.162 Y132.095 E.11036
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.774 Y116.655 E.11036
G1 X111.972 Y114.365 E.0794
G1 X113.809 Y112.501 E.08042
G1 X116.365 Y109.971 E.11051
G1 X118.655 Y108.774 E.0794
G1 X121.865 Y107.162 E.11036
G1 X128 Y106.213 E.19076
G1 X128.446 Y106.283 E.01389
G1 X134.095 Y107.162 E.17567
G1 X137.305 Y108.774 E.11036
G1 X139.595 Y109.972 E.0794
G1 X141.459 Y111.809 E.08042
G1 X143.989 Y114.365 E.11051
G1 X145.186 Y116.655 E.0794
G1 X146.798 Y119.865 E.11036
G1 X147.348 Y123.405 E.11009
G1 X147.777 Y125.941 E.07901
; CHANGE_LAYER
; Z_HEIGHT: 58.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z58.2
G1 E.8 F2400
G1 F2400
G1 X147.35 Y128.543 E.07928
G1 X146.798 Y132.095 E.11047
G1 X145.181 Y135.316 E.11075
G1 X143.988 Y137.595 E.07902
G1 X142.161 Y139.45 E.08002
G1 X139.595 Y141.989 E.11092
G1 X137.316 Y143.181 E.07901
G1 X134.095 Y144.798 E.11075
G1 X130.542 Y145.35 E.11048
G1 X128 Y145.787 E.07927
G1 X125.418 Y145.35 E.08047
G1 X121.865 Y144.798 E.11048
G1 X118.644 Y143.181 E.11075
G1 X116.365 Y141.988 E.07902
G1 X114.51 Y140.161 E.08002
G1 X111.971 Y137.595 E.11092
G1 X110.779 Y135.316 E.07901
G1 X109.162 Y132.095 E.11075
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.779 Y116.644 E.11075
G1 X111.972 Y114.365 E.07902
G1 X113.799 Y112.51 E.08002
G1 X116.365 Y109.971 E.11092
G1 X118.644 Y108.779 E.07901
G1 X121.865 Y107.162 E.11075
G1 X128 Y106.213 E.19076
G1 X128.458 Y106.285 E.01427
G1 X134.095 Y107.162 E.17529
G1 X137.316 Y108.779 E.11075
G1 X139.595 Y109.972 E.07902
G1 X141.45 Y111.799 E.08002
G1 X143.989 Y114.365 E.11092
G1 X145.181 Y116.644 E.07901
G1 X146.798 Y119.865 E.11075
G1 X147.35 Y123.418 E.11048
G1 X147.777 Y125.941 E.07862
; CHANGE_LAYER
; Z_HEIGHT: 58.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z58.4
G1 E.8 F2400
G1 F2400
G1 X147.352 Y128.53 E.07889
G1 X146.798 Y132.095 E.11086
G1 X145.175 Y135.328 E.11114
G1 X143.988 Y137.595 E.07863
G1 X142.169 Y139.441 E.07963
G1 X139.595 Y141.989 E.1113
G1 X137.328 Y143.175 E.07862
G1 X134.095 Y144.798 E.11114
G1 X130.53 Y145.352 E.11087
G1 X128 Y145.787 E.07888
G1 X125.43 Y145.352 E.08008
G1 X121.865 Y144.798 E.11087
G1 X118.632 Y143.175 E.11114
G1 X116.365 Y141.988 E.07863
G1 X114.519 Y140.169 E.07963
G1 X111.971 Y137.595 E.1113
G1 X110.785 Y135.328 E.07862
G1 X109.162 Y132.095 E.11114
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.785 Y116.632 E.11113
G1 X111.972 Y114.365 E.07863
G1 X113.791 Y112.519 E.07963
G1 X116.365 Y109.971 E.1113
G1 X118.632 Y108.785 E.07862
G1 X121.865 Y107.162 E.11113
G1 X128 Y106.213 E.19076
G1 X128.47 Y106.287 E.01464
G1 X134.095 Y107.162 E.17491
G1 X137.328 Y108.785 E.11114
G1 X139.595 Y109.972 E.07863
G1 X141.441 Y111.791 E.07963
G1 X143.989 Y114.365 E.1113
G1 X145.175 Y116.632 E.07862
G1 X146.798 Y119.865 E.11114
G1 X147.352 Y123.43 E.11087
G1 X147.777 Y125.941 E.07823
; CHANGE_LAYER
; Z_HEIGHT: 58.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z58.6
G1 E.8 F2400
G1 F2400
G1 X147.354 Y128.518 E.0785
G1 X146.798 Y132.095 E.11125
G1 X145.169 Y135.339 E.11152
G1 X143.988 Y137.595 E.07824
G1 X142.177 Y139.432 E.07927
G1 X139.595 Y141.989 E.11166
G1 X137.339 Y143.169 E.07823
G1 X134.095 Y144.798 E.11152
G1 X130.517 Y145.354 E.11126
G1 X128 Y145.787 E.07849
G1 X125.443 Y145.354 E.07969
G1 X121.865 Y144.798 E.11126
G1 X118.621 Y143.169 E.11152
G1 X116.365 Y141.988 E.07824
G1 X114.528 Y140.177 E.07927
G1 X111.971 Y137.595 E.11166
G1 X110.791 Y135.339 E.07823
G1 X109.162 Y132.095 E.11153
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.791 Y116.621 E.11152
G1 X111.972 Y114.365 E.07824
G1 X113.783 Y112.528 E.07927
G1 X116.365 Y109.971 E.11166
G1 X118.621 Y108.791 E.07823
G1 X121.865 Y107.162 E.11152
G1 X128 Y106.213 E.19076
G1 X128.483 Y106.289 E.01502
G1 X134.095 Y107.162 E.17454
G1 X137.339 Y108.791 E.11152
G1 X139.595 Y109.972 E.07824
G1 X141.432 Y111.783 E.07927
G1 X143.989 Y114.365 E.11166
G1 X145.169 Y116.621 E.07823
G1 X146.798 Y119.865 E.11152
G1 X147.354 Y123.443 E.11126
G1 X147.777 Y125.941 E.07785
; CHANGE_LAYER
; Z_HEIGHT: 58.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z58.8
G1 E.8 F2400
G1 F2400
G1 X147.356 Y128.505 E.07811
G1 X146.798 Y132.095 E.11164
G1 X145.163 Y135.35 E.11191
G1 X143.988 Y137.595 E.07785
M73 P68 R14
G1 X142.186 Y139.423 E.07888
G1 X139.595 Y141.989 E.11205
G1 X137.35 Y143.163 E.07785
G1 X134.095 Y144.798 E.11191
G1 X130.505 Y145.356 E.11165
G1 X128 Y145.787 E.0781
G1 X125.455 Y145.356 E.0793
G1 X121.865 Y144.798 E.11165
G1 X118.61 Y143.163 E.11191
G1 X116.365 Y141.988 E.07785
G1 X114.537 Y140.186 E.07888
G1 X111.971 Y137.595 E.11205
G1 X110.797 Y135.35 E.07785
G1 X109.162 Y132.095 E.11191
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.797 Y116.61 E.11191
G1 X111.972 Y114.365 E.07785
G1 X113.774 Y112.537 E.07888
G1 X116.365 Y109.971 E.11205
G1 X118.61 Y108.797 E.07785
G1 X121.865 Y107.162 E.11191
G1 X128 Y106.213 E.19076
G1 X128.495 Y106.291 E.0154
G1 X134.095 Y107.162 E.17416
G1 X137.35 Y108.797 E.11192
G1 X139.595 Y109.971 E.07783
G1 X141.423 Y111.774 E.0789
G1 X143.989 Y114.365 E.11205
G1 X145.163 Y116.61 E.07785
G1 X146.798 Y119.865 E.11191
G1 X147.356 Y123.455 E.11165
G1 X147.777 Y125.941 E.07746
; CHANGE_LAYER
; Z_HEIGHT: 59
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z59
G1 E.8 F2400
G1 F2400
G1 X147.358 Y128.493 E.07773
G1 X146.798 Y132.095 E.11203
G1 X145.158 Y135.361 E.1123
G1 X143.988 Y137.595 E.07747
G1 X142.195 Y139.414 E.0785
G1 X139.595 Y141.989 E.11243
G1 X137.361 Y143.158 E.07746
G1 X134.095 Y144.798 E.1123
G1 X130.492 Y145.358 E.11204
G1 X128 Y145.787 E.07771
G1 X125.468 Y145.358 E.07891
G1 X121.865 Y144.798 E.11204
G1 X118.599 Y143.158 E.1123
G1 X116.365 Y141.988 E.07747
G1 X114.546 Y140.195 E.0785
G1 X111.971 Y137.595 E.11243
G1 X110.802 Y135.361 E.07746
G1 X109.162 Y132.095 E.1123
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.802 Y116.599 E.1123
G1 X111.972 Y114.365 E.07747
G1 X113.765 Y112.546 E.0785
G1 X116.365 Y109.971 E.11243
G1 X118.599 Y108.802 E.07746
G1 X121.865 Y107.162 E.1123
G1 X128 Y106.213 E.19075
G1 X128.507 Y106.293 E.01578
G1 X134.095 Y107.162 E.17378
G1 X137.361 Y108.802 E.11229
G1 X139.595 Y109.971 E.07745
G1 X141.414 Y111.765 E.07852
G1 X143.989 Y114.365 E.11243
G1 X145.158 Y116.599 E.07746
G1 X146.798 Y119.865 E.1123
G1 X147.358 Y123.468 E.11204
G1 X147.777 Y125.941 E.07707
; CHANGE_LAYER
; Z_HEIGHT: 59.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z59.2
G1 E.8 F2400
G1 F2400
G1 X147.36 Y128.48 E.07734
G1 X146.798 Y132.095 E.11242
G1 X145.152 Y135.372 E.11269
G1 X143.988 Y137.595 E.07708
G1 X142.204 Y139.405 E.0781
G1 X139.595 Y141.989 E.11283
G1 X137.372 Y143.152 E.07707
G1 X134.095 Y144.798 E.11269
G1 X130.48 Y145.36 E.11243
G1 X128 Y145.787 E.07733
G1 X125.48 Y145.36 E.07852
G1 X121.865 Y144.798 E.11243
G1 X118.588 Y143.152 E.11269
G1 X116.365 Y141.988 E.07708
G1 X114.555 Y140.204 E.0781
G1 X111.971 Y137.595 E.11283
G1 X110.808 Y135.372 E.07707
G1 X109.162 Y132.095 E.11269
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.808 Y116.588 E.11268
G1 X111.972 Y114.365 E.07708
G1 X113.756 Y112.555 E.0781
G1 X116.365 Y109.971 E.11283
G1 X118.588 Y108.808 E.07707
G1 X121.865 Y107.162 E.11268
G1 X128 Y106.213 E.19076
G1 X128.519 Y106.295 E.01616
G1 X134.095 Y107.162 E.1734
G1 X137.372 Y108.808 E.11268
G1 X139.595 Y109.971 E.07707
G1 X141.405 Y111.756 E.07812
G1 X143.989 Y114.365 E.11283
G1 X145.152 Y116.588 E.07707
G1 X146.798 Y119.865 E.11269
G1 X147.36 Y123.48 E.11243
G1 X147.777 Y125.941 E.07668
; CHANGE_LAYER
; Z_HEIGHT: 59.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z59.4
G1 E.8 F2400
G1 F2400
G1 X147.362 Y128.468 E.07695
G1 X146.798 Y132.095 E.11281
G1 X145.146 Y135.384 E.11307
G1 X143.988 Y137.595 E.07669
G1 X142.212 Y139.396 E.07772
G1 X139.595 Y141.989 E.11321
G1 X137.384 Y143.146 E.07668
G1 X134.095 Y144.798 E.11307
G1 X130.467 Y145.362 E.11282
G1 X128 Y145.787 E.07694
G1 X125.493 Y145.362 E.07813
G1 X121.865 Y144.798 E.11281
G1 X118.576 Y143.146 E.11307
G1 X116.365 Y141.988 E.07669
G1 X114.564 Y140.212 E.07772
G1 X111.971 Y137.595 E.11321
G1 X110.814 Y135.384 E.07668
G1 X109.162 Y132.095 E.11307
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.814 Y116.576 E.11307
G1 X111.972 Y114.365 E.07669
G1 X113.748 Y112.564 E.07772
G1 X116.365 Y109.971 E.11321
G1 X118.576 Y108.814 E.07668
G1 X121.865 Y107.162 E.11307
G1 X128 Y106.213 E.19076
G1 X128.531 Y106.297 E.01654
G1 X134.095 Y107.162 E.17302
G1 X137.384 Y108.814 E.11308
G1 X139.118 Y109.719 E.06011
G1 X139.594 Y109.971 E.01656
G1 X141.396 Y111.748 E.07773
G1 X143.989 Y114.365 E.11321
G1 X145.146 Y116.576 E.07668
G1 X146.798 Y119.865 E.11307
G1 X147.362 Y123.493 E.11281
G1 X147.777 Y125.941 E.07629
; CHANGE_LAYER
; Z_HEIGHT: 59.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z59.6
G1 E.8 F2400
G1 F2400
G1 X147.364 Y128.455 E.07656
G1 X146.798 Y132.095 E.11319
G1 X145.14 Y135.395 E.11345
G1 X143.988 Y137.595 E.07631
G1 X142.221 Y139.387 E.07734
G1 X139.595 Y141.989 E.1136
G1 X137.395 Y143.14 E.0763
G1 X134.095 Y144.798 E.11345
G1 X130.455 Y145.364 E.11321
G1 X128 Y145.787 E.07655
G1 X125.505 Y145.364 E.07775
G1 X121.865 Y144.798 E.1132
G1 X118.565 Y143.14 E.11345
G1 X116.365 Y141.988 E.07631
G1 X114.573 Y140.221 E.07734
G1 X111.971 Y137.595 E.1136
G1 X110.82 Y135.395 E.0763
G1 X109.162 Y132.095 E.11345
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.82 Y116.565 E.11345
G1 X111.972 Y114.365 E.07631
G1 X113.739 Y112.573 E.07734
G1 X116.365 Y109.971 E.1136
G1 X118.565 Y108.82 E.0763
G1 X121.865 Y107.162 E.11345
G1 X128 Y106.213 E.19075
G1 X128.544 Y106.298 E.01692
G1 X134.095 Y107.162 E.17264
G1 X137.394 Y108.82 E.11345
G1 X139.107 Y109.713 E.05936
G1 X139.594 Y109.971 E.01694
G1 X141.387 Y111.739 E.07735
G1 X143.989 Y114.365 E.1136
G1 X145.14 Y116.565 E.0763
G1 X146.798 Y119.865 E.11345
G1 X147.364 Y123.505 E.1132
G1 X147.777 Y125.941 E.0759
; CHANGE_LAYER
; Z_HEIGHT: 59.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.453 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z59.8
G1 E.8 F2400
G1 F2400
G1 X147.366 Y128.443 E.07617
G1 X146.798 Y132.095 E.11358
G1 X145.134 Y135.406 E.11385
G1 X143.988 Y137.595 E.07592
G1 X142.23 Y139.378 E.07695
G1 X139.595 Y141.989 E.11398
G1 X137.406 Y143.134 E.07591
G1 X134.095 Y144.798 E.11385
G1 X130.442 Y145.366 E.11359
G1 X128 Y145.787 E.07616
G1 X125.518 Y145.366 E.07736
G1 X121.865 Y144.798 E.11359
G1 X118.554 Y143.134 E.11385
G1 X116.365 Y141.989 E.07592
G1 X114.582 Y140.23 E.07695
G1 X111.971 Y137.595 E.11398
G1 X110.826 Y135.406 E.07591
G1 X109.162 Y132.095 E.11385
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.826 Y116.554 E.11385
G1 X111.972 Y114.365 E.07592
G1 X113.73 Y112.582 E.07695
G1 X116.365 Y109.971 E.11398
G1 X118.554 Y108.826 E.07591
G1 X121.865 Y107.162 E.11385
G1 X128 Y106.213 E.19075
G1 X128.556 Y106.3 E.0173
G1 X134.095 Y107.162 E.17226
G1 X137.406 Y108.826 E.11385
G1 X139.096 Y109.707 E.05859
G1 X139.594 Y109.971 E.01732
G1 X141.378 Y111.73 E.07697
G1 X143.989 Y114.365 E.11398
G1 X145.134 Y116.554 E.07591
G1 X146.798 Y119.865 E.11385
G1 X147.366 Y123.518 E.11359
G1 X147.777 Y125.941 E.07551
; CHANGE_LAYER
; Z_HEIGHT: 60
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z60
G1 E.8 F2400
G1 F2400
G1 X147.368 Y128.43 E.07578
G1 X146.798 Y132.095 E.11397
G1 X145.129 Y135.417 E.11424
G1 X143.988 Y137.595 E.07553
G1 X142.238 Y139.369 E.07659
G1 X139.595 Y141.989 E.11435
G1 X137.417 Y143.129 E.07552
G1 X134.095 Y144.798 E.11424
G1 X130.43 Y145.368 E.11398
G1 X128 Y145.787 E.07577
G1 X125.53 Y145.368 E.07697
G1 X121.865 Y144.798 E.11398
G1 X118.543 Y143.129 E.11423
G1 X116.365 Y141.988 E.07553
G1 X114.591 Y140.238 E.07659
G1 X111.971 Y137.595 E.11435
G1 X110.831 Y135.417 E.07552
G1 X109.162 Y132.095 E.11424
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.831 Y116.543 E.11423
G1 X111.972 Y114.365 E.07553
G1 X113.722 Y112.591 E.07659
G1 X116.365 Y109.971 E.11435
M73 P68 R13
G1 X118.543 Y108.831 E.07552
G1 X121.865 Y107.162 E.11423
G1 X128 Y106.213 E.19075
G1 X128.568 Y106.302 E.01768
G1 X134.095 Y107.162 E.17188
G1 X137.417 Y108.831 E.11424
M73 P69 R13
G1 X139.085 Y109.702 E.05781
G1 X139.594 Y109.971 E.0177
G1 X141.369 Y111.722 E.0766
G1 X143.989 Y114.365 E.11435
G1 X145.129 Y116.543 E.07552
G1 X146.798 Y119.865 E.11423
G1 X147.368 Y123.53 E.11398
G1 X147.777 Y125.941 E.07512
; CHANGE_LAYER
; Z_HEIGHT: 60.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z60.2
G1 E.8 F2400
G1 F2400
G1 X147.369 Y128.418 E.07539
G1 X146.798 Y132.095 E.11436
G1 X145.123 Y135.429 E.11463
G1 X143.988 Y137.595 E.07513
G1 X142.247 Y139.36 E.07621
G1 X139.595 Y141.989 E.11473
G1 X137.429 Y143.123 E.07513
G1 X134.095 Y144.798 E.11463
G1 X130.417 Y145.37 E.11437
G1 X128 Y145.787 E.07538
G1 X125.543 Y145.37 E.07658
G1 X121.865 Y144.798 E.11437
G1 X118.531 Y143.123 E.11463
G1 X116.365 Y141.989 E.07513
G1 X114.6 Y140.247 E.07621
G1 X111.971 Y137.595 E.11473
G1 X110.837 Y135.429 E.07513
G1 X109.162 Y132.095 E.11463
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.837 Y116.531 E.11463
G1 X111.971 Y114.365 E.07513
G1 X113.713 Y112.6 E.07621
G1 X116.365 Y109.971 E.11473
G1 X118.531 Y108.837 E.07513
G1 X121.865 Y107.162 E.11463
G1 X128 Y106.213 E.19075
G1 X128.58 Y106.304 E.01806
G1 X134.095 Y107.162 E.1715
G1 X137.429 Y108.837 E.11463
G1 X139.075 Y109.696 E.05705
G1 X139.594 Y109.971 E.01808
G1 X141.36 Y111.713 E.07622
G1 X143.989 Y114.365 E.11473
G1 X145.123 Y116.531 E.07513
G1 X146.798 Y119.865 E.11463
G1 X147.369 Y123.543 E.11437
G1 X147.777 Y125.941 E.07474
; CHANGE_LAYER
; Z_HEIGHT: 60.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z60.4
G1 E.8 F2400
G1 F2400
G1 X147.371 Y128.405 E.075
G1 X146.798 Y132.095 E.11475
G1 X145.117 Y135.44 E.11501
G1 X143.988 Y137.595 E.07475
G1 X142.255 Y139.351 E.07582
G1 X139.595 Y141.989 E.11511
G1 X137.44 Y143.117 E.07475
G1 X134.095 Y144.798 E.11501
G1 X130.405 Y145.371 E.11476
G1 X128 Y145.787 E.07499
G1 X125.555 Y145.371 E.07619
G1 X121.865 Y144.798 E.11476
G1 X118.52 Y143.117 E.11501
G1 X116.365 Y141.989 E.07475
G1 X114.609 Y140.255 E.07582
G1 X111.971 Y137.595 E.11511
G1 X110.843 Y135.44 E.07475
G1 X109.162 Y132.095 E.11501
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.843 Y116.52 E.11501
G1 X111.971 Y114.365 E.07475
G1 X113.705 Y112.609 E.07582
G1 X116.365 Y109.971 E.11511
G1 X118.52 Y108.843 E.07475
G1 X121.865 Y107.162 E.11501
G1 X128 Y106.213 E.19075
G1 X128.592 Y106.306 E.01843
G1 X134.095 Y107.162 E.17112
G1 X137.44 Y108.843 E.11501
G1 X139.064 Y109.69 E.05629
G1 X139.594 Y109.971 E.01845
G1 X141.351 Y111.705 E.07584
G1 X143.989 Y114.365 E.11511
G1 X145.117 Y116.52 E.07475
G1 X146.798 Y119.865 E.11501
G1 X147.371 Y123.555 E.11476
G1 X147.777 Y125.941 E.07435
; CHANGE_LAYER
; Z_HEIGHT: 60.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z60.6
G1 E.8 F2400
G1 F2400
G1 X147.373 Y128.393 E.07462
G1 X146.798 Y132.095 E.11514
G1 X145.111 Y135.451 E.1154
G1 X143.989 Y137.595 E.07436
G1 X142.263 Y139.343 E.07546
G1 X139.595 Y141.989 E.11548
G1 X137.451 Y143.111 E.07435
G1 X134.095 Y144.798 E.1154
G1 X130.392 Y145.373 E.11515
G1 X128 Y145.787 E.0746
G1 X125.568 Y145.373 E.0758
G1 X121.865 Y144.798 E.11515
G1 X118.509 Y143.111 E.1154
G1 X116.365 Y141.989 E.07436
G1 X114.617 Y140.263 E.07547
G1 X111.971 Y137.595 E.11547
G1 X110.849 Y135.451 E.07435
G1 X109.162 Y132.095 E.11541
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.849 Y116.509 E.1154
G1 X111.971 Y114.365 E.07436
G1 X113.697 Y112.617 E.07547
G1 X116.365 Y109.971 E.11547
G1 X118.509 Y108.849 E.07435
G1 X121.865 Y107.162 E.1154
G1 X128 Y106.213 E.19075
G1 X128.604 Y106.308 E.01881
G1 X134.095 Y107.162 E.17075
G1 X137.451 Y108.849 E.1154
G1 X139.053 Y109.684 E.05552
G1 X139.594 Y109.971 E.01883
G1 X141.343 Y111.697 E.07548
G1 X143.989 Y114.365 E.11547
G1 X145.111 Y116.509 E.07435
G1 X146.798 Y119.865 E.1154
G1 X147.373 Y123.568 E.11515
G1 X147.777 Y125.941 E.07396
; CHANGE_LAYER
; Z_HEIGHT: 60.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z60.8
G1 E.8 F2400
G1 F2400
G1 X147.375 Y128.38 E.07423
G1 X146.798 Y132.095 E.11553
G1 X145.106 Y135.462 E.11579
G1 X143.989 Y137.595 E.07397
G1 X142.273 Y139.333 E.07504
G1 X139.595 Y141.989 E.1159
G1 X137.462 Y143.106 E.07396
G1 X134.095 Y144.798 E.11579
G1 X130.38 Y145.375 E.11554
G1 X128 Y145.787 E.07421
G1 X125.58 Y145.375 E.07541
G1 X121.865 Y144.798 E.11554
G1 X118.498 Y143.106 E.11579
G1 X116.365 Y141.989 E.07397
G1 X114.627 Y140.273 E.07504
G1 X111.971 Y137.595 E.1159
G1 X110.854 Y135.462 E.07396
G1 X109.162 Y132.095 E.11579
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.854 Y116.498 E.11579
G1 X111.971 Y114.365 E.07397
G1 X113.687 Y112.627 E.07504
G1 X116.365 Y109.971 E.1159
G1 X118.498 Y108.854 E.07396
G1 X121.865 Y107.162 E.11579
G1 X128 Y106.213 E.19075
G1 X128.617 Y106.31 E.01919
G1 X134.095 Y107.162 E.17037
G1 X137.462 Y108.854 E.11579
G1 X139.042 Y109.679 E.05475
G1 X139.594 Y109.971 E.01921
G1 X141.333 Y111.687 E.07505
G1 X143.989 Y114.365 E.1159
G1 X145.106 Y116.498 E.07396
G1 X146.798 Y119.865 E.11579
G1 X147.375 Y123.58 E.11554
G1 X147.777 Y125.941 E.07357
; CHANGE_LAYER
; Z_HEIGHT: 61
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z61
G1 E.8 F2400
G1 F2400
G1 X147.377 Y128.368 E.07384
G1 X146.798 Y132.095 E.11592
G1 X145.1 Y135.473 E.11616
G1 X143.989 Y137.595 E.0736
G1 X142.282 Y139.324 E.07466
G1 X139.595 Y141.989 E.11628
G1 X137.473 Y143.1 E.07359
G1 X134.095 Y144.798 E.11616
G1 X130.367 Y145.377 E.11593
G1 X128 Y145.787 E.07383
G1 X125.593 Y145.377 E.07502
G1 X121.865 Y144.798 E.11592
G1 X118.487 Y143.1 E.11616
G1 X116.365 Y141.989 E.0736
G1 X114.636 Y140.282 E.07466
G1 X111.971 Y137.595 E.11628
G1 X110.86 Y135.473 E.07359
G1 X109.162 Y132.095 E.11616
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.86 Y116.487 E.11616
G1 X111.971 Y114.365 E.0736
G1 X113.678 Y112.636 E.07466
G1 X116.365 Y109.971 E.11628
G1 X118.487 Y108.86 E.07359
G1 X121.865 Y107.162 E.11616
G1 X128 Y106.213 E.19075
G1 X128.629 Y106.312 E.01957
G1 X134.095 Y107.162 E.16999
G1 X137.473 Y108.86 E.11617
G1 X139.031 Y109.673 E.05399
G1 X139.594 Y109.971 E.01959
G1 X141.324 Y111.678 E.07467
G1 X143.989 Y114.365 E.11628
G1 X145.1 Y116.487 E.07359
G1 X146.798 Y119.865 E.11616
G1 X147.377 Y123.593 E.11592
G1 X147.777 Y125.941 E.07318
; CHANGE_LAYER
; Z_HEIGHT: 61.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z61.2
G1 E.8 F2400
G1 F2400
G1 X147.379 Y128.355 E.07345
G1 X146.798 Y132.095 E.1163
G1 X145.094 Y135.485 E.11657
G1 X143.989 Y137.595 E.0732
G1 X142.29 Y139.315 E.07427
G1 X139.595 Y141.989 E.11667
G1 X137.485 Y143.094 E.07319
G1 X134.095 Y144.798 E.11657
G1 X130.355 Y145.379 E.11632
G1 X128 Y145.787 E.07344
G1 X125.605 Y145.379 E.07463
G1 X121.865 Y144.798 E.11631
G1 X118.475 Y143.094 E.11657
G1 X116.365 Y141.989 E.0732
G1 X114.645 Y140.29 E.07427
G1 X111.971 Y137.595 E.11667
G1 X110.866 Y135.485 E.07319
G1 X109.162 Y132.095 E.11657
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.866 Y116.475 E.11656
G1 X111.971 Y114.365 E.0732
G1 X113.67 Y112.645 E.07427
G1 X116.365 Y109.971 E.11667
G1 X118.475 Y108.866 E.07319
G1 X121.865 Y107.162 E.11656
G1 X128 Y106.213 E.19075
G1 X128.641 Y106.314 E.01995
G1 X134.095 Y107.162 E.16961
G1 X137.484 Y108.866 E.11656
G1 X139.02 Y109.667 E.05322
G1 X139.594 Y109.971 E.01997
G1 X141.315 Y111.67 E.07429
G1 X143.989 Y114.365 E.11667
G1 X145.094 Y116.475 E.07319
G1 X146.798 Y119.865 E.11657
G1 X147.379 Y123.605 E.11631
G1 X147.777 Y125.941 E.07279
; CHANGE_LAYER
; Z_HEIGHT: 61.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z61.4
G1 E.8 F2400
G1 F2400
G1 X147.381 Y128.343 E.07306
G1 X146.798 Y132.095 E.11669
G1 X145.088 Y135.496 E.11695
G1 X143.989 Y137.595 E.07281
G1 X142.299 Y139.306 E.07389
G1 X139.595 Y141.989 E.11705
G1 X137.496 Y143.088 E.0728
G1 X134.095 Y144.798 E.11695
G1 X130.342 Y145.381 E.1167
G1 X128 Y145.787 E.07305
G1 X125.618 Y145.381 E.07425
G1 X121.865 Y144.798 E.1167
G1 X118.464 Y143.088 E.11695
G1 X116.365 Y141.989 E.07281
G1 X114.654 Y140.299 E.07389
G1 X111.971 Y137.595 E.11705
M73 P70 R13
G1 X110.872 Y135.496 E.0728
G1 X109.162 Y132.095 E.11695
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.872 Y116.464 E.11695
G1 X111.971 Y114.365 E.07281
G1 X113.661 Y112.654 E.07389
G1 X116.365 Y109.971 E.11705
G1 X118.464 Y108.872 E.0728
G1 X121.865 Y107.162 E.11695
G1 X128 Y106.213 E.19075
G1 X128.653 Y106.316 E.02033
G1 X134.095 Y107.162 E.16923
G1 X137.496 Y108.872 E.11696
G1 X139.009 Y109.661 E.05245
G1 X139.594 Y109.971 E.02035
G1 X141.306 Y111.661 E.0739
G1 X143.989 Y114.365 E.11705
G1 X145.088 Y116.464 E.0728
G1 X146.798 Y119.865 E.11695
G1 X147.381 Y123.618 E.1167
G1 X147.777 Y125.941 E.0724
; CHANGE_LAYER
; Z_HEIGHT: 61.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z61.6
G1 E.8 F2400
G1 F2400
G1 X147.383 Y128.33 E.07267
G1 X146.798 Y132.095 E.11708
G1 X145.083 Y135.506 E.11732
G1 X143.989 Y137.595 E.07245
G1 X142.308 Y139.297 E.07351
G1 X139.595 Y141.989 E.11743
G1 X137.506 Y143.083 E.07244
G1 X134.095 Y144.798 E.11732
G1 X130.33 Y145.383 E.11709
G1 X128 Y145.787 E.07266
G1 X125.63 Y145.383 E.07386
G1 X121.865 Y144.798 E.11709
G1 X118.454 Y143.083 E.11732
G1 X116.365 Y141.989 E.07245
G1 X114.663 Y140.308 E.07351
G1 X111.971 Y137.595 E.11743
G1 X110.877 Y135.506 E.07244
G1 X109.162 Y132.095 E.11732
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.877 Y116.454 E.11731
G1 X111.971 Y114.365 E.07245
G1 X113.652 Y112.663 E.07351
G1 X116.365 Y109.971 E.11743
G1 X118.454 Y108.877 E.07244
G1 X121.865 Y107.162 E.11731
G1 X128 Y106.213 E.19075
G1 X128.665 Y106.318 E.02071
G1 X134.095 Y107.162 E.16885
G1 X137.507 Y108.877 E.11732
G1 X138.998 Y109.656 E.0517
G1 X139.594 Y109.971 E.02073
G1 X141.297 Y111.652 E.07352
G1 X143.989 Y114.365 E.11743
G1 X145.083 Y116.454 E.07244
G1 X146.798 Y119.865 E.11732
G1 X147.383 Y123.63 E.11709
G1 X147.777 Y125.941 E.07201
; CHANGE_LAYER
; Z_HEIGHT: 61.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.452 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z61.8
G1 E.8 F2400
G1 F2400
G1 X147.385 Y128.317 E.07228
G1 X146.798 Y132.095 E.11747
G1 X145.077 Y135.518 E.11772
G1 X143.989 Y137.595 E.07204
G1 X142.316 Y139.288 E.07312
G1 X139.595 Y141.989 E.11782
G1 X137.518 Y143.077 E.07203
G1 X134.095 Y144.798 E.11772
G1 X130.317 Y145.385 E.11748
G1 X128 Y145.787 E.07227
G1 X125.643 Y145.385 E.07347
G1 X121.865 Y144.798 E.11748
G1 X118.442 Y143.077 E.11772
G1 X116.365 Y141.989 E.07204
G1 X114.672 Y140.316 E.07312
G1 X111.971 Y137.595 E.11782
G1 X110.883 Y135.518 E.07203
G1 X109.162 Y132.095 E.11772
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.883 Y116.442 E.11772
G1 X111.971 Y114.365 E.07204
G1 X113.644 Y112.672 E.07312
G1 X116.365 Y109.971 E.11782
G1 X118.442 Y108.883 E.07203
G1 X121.865 Y107.162 E.11772
G1 X128 Y106.213 E.19075
G1 X128.678 Y106.32 E.02109
G1 X134.095 Y107.162 E.16847
G1 X137.518 Y108.883 E.11772
G1 X138.987 Y109.65 E.05092
G1 X139.594 Y109.971 E.02111
G1 X141.288 Y111.644 E.07314
G1 X143.989 Y114.365 E.11782
G1 X145.077 Y116.442 E.07203
G1 X146.798 Y119.865 E.11772
G1 X147.385 Y123.643 E.11748
G1 X147.777 Y125.941 E.07162
; CHANGE_LAYER
; Z_HEIGHT: 62
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z62
G1 E.8 F2400
G1 F2400
G1 X147.387 Y128.305 E.07189
G1 X146.798 Y132.095 E.11786
G1 X145.071 Y135.529 E.11811
G1 X143.989 Y137.595 E.07165
G1 X142.325 Y139.279 E.07274
G1 X139.595 Y141.989 E.1182
G1 X137.529 Y143.071 E.07165
G1 X134.095 Y144.798 E.11811
G1 X130.305 Y145.387 E.11787
G1 X128 Y145.787 E.07188
G1 X125.655 Y145.387 E.07308
G1 X121.865 Y144.798 E.11787
G1 X118.431 Y143.071 E.11811
G1 X116.365 Y141.989 E.07165
G1 X114.681 Y140.325 E.07274
G1 X111.971 Y137.595 E.1182
G1 X110.889 Y135.529 E.07165
G1 X109.162 Y132.095 E.11811
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.889 Y116.431 E.1181
G1 X111.971 Y114.365 E.07165
G1 X113.635 Y112.681 E.07274
G1 X116.365 Y109.971 E.1182
G1 X118.431 Y108.889 E.07165
G1 X121.865 Y107.162 E.1181
G1 X128 Y106.213 E.19076
G1 X128.69 Y106.322 E.02146
G1 X134.095 Y107.162 E.16809
G1 X137.529 Y108.889 E.11811
G1 X138.977 Y109.644 E.05016
G1 X139.594 Y109.971 E.02148
G1 X141.279 Y111.635 E.07276
G1 X143.989 Y114.365 E.1182
G1 X145.071 Y116.431 E.07165
G1 X146.798 Y119.865 E.11811
G1 X147.387 Y123.655 E.11787
G1 X147.777 Y125.941 E.07124
; CHANGE_LAYER
; Z_HEIGHT: 62.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z62.2
G1 E.8 F2400
G1 F2400
G1 X147.389 Y128.292 E.07151
G1 X146.798 Y132.095 E.11825
G1 X145.065 Y135.541 E.11851
G1 X143.989 Y137.595 E.07125
G1 X142.333 Y139.271 E.07238
G1 X139.594 Y141.989 E.11856
G1 X137.541 Y143.065 E.07124
G1 X134.095 Y144.798 E.11851
G1 X130.292 Y145.389 E.11826
G1 X128 Y145.787 E.07149
G1 X125.668 Y145.389 E.07269
G1 X121.865 Y144.798 E.11826
G1 X118.419 Y143.065 E.11851
G1 X116.365 Y141.989 E.07125
G1 X114.689 Y140.333 E.07238
G1 X111.971 Y137.595 E.11856
G1 X110.895 Y135.541 E.07124
G1 X109.162 Y132.095 E.11851
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.895 Y116.419 E.11851
G1 X111.971 Y114.365 E.07125
G1 X113.627 Y112.689 E.07238
G1 X116.365 Y109.971 E.11856
G1 X118.419 Y108.895 E.07124
G1 X121.865 Y107.162 E.11851
G1 X128 Y106.213 E.19075
G1 X128.702 Y106.323 E.02184
G1 X134.095 Y107.162 E.16771
G1 X137.541 Y108.895 E.11851
G1 X138.966 Y109.638 E.04938
G1 X139.594 Y109.971 E.02186
G1 X141.271 Y111.627 E.07239
G1 X143.989 Y114.366 E.11856
G1 X145.065 Y116.419 E.07124
G1 X146.798 Y119.865 E.11851
G1 X147.389 Y123.668 E.11826
G1 X147.777 Y125.941 E.07085
; CHANGE_LAYER
; Z_HEIGHT: 62.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z62.4
G1 E.8 F2400
G1 F2400
G1 X147.391 Y128.28 E.07112
G1 X146.798 Y132.095 E.11864
G1 X145.06 Y135.551 E.11887
G1 X143.989 Y137.595 E.07089
G1 X142.341 Y139.262 E.07202
G1 X139.595 Y141.989 E.11892
G1 X137.551 Y143.06 E.07088
G1 X134.095 Y144.798 E.11887
G1 X130.28 Y145.391 E.11865
G1 X128 Y145.787 E.0711
G1 X125.68 Y145.391 E.0723
G1 X121.865 Y144.798 E.11865
G1 X118.409 Y143.06 E.11887
G1 X116.365 Y141.989 E.07089
G1 X114.698 Y140.341 E.07202
G1 X111.971 Y137.595 E.11892
G1 X110.9 Y135.551 E.07088
G1 X109.162 Y132.095 E.11887
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.9 Y116.409 E.11887
G1 X111.971 Y114.365 E.07089
G1 X113.619 Y112.698 E.07202
G1 X116.365 Y109.971 E.11892
G1 X118.409 Y108.9 E.07088
G1 X121.865 Y107.162 E.11887
G1 X128 Y106.213 E.19075
G1 X128.714 Y106.325 E.02222
G1 X134.095 Y107.162 E.16733
G1 X137.551 Y108.9 E.11887
G1 X138.955 Y109.632 E.04863
G1 X139.594 Y109.971 E.02224
G1 X141.262 Y111.619 E.07204
G1 X143.989 Y114.365 E.11892
G1 X145.06 Y116.409 E.07088
G1 X146.798 Y119.865 E.11887
G1 X147.391 Y123.68 E.11865
G1 X147.777 Y125.941 E.07046
; CHANGE_LAYER
; Z_HEIGHT: 62.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z62.6
G1 E.8 F2400
G1 F2400
G1 X147.393 Y128.267 E.07073
G1 X146.798 Y132.095 E.11903
G1 X145.054 Y135.563 E.11928
G1 X143.989 Y137.595 E.07048
G1 X142.35 Y139.253 E.07164
G1 X139.594 Y141.989 E.11931
G1 X137.563 Y143.054 E.07048
G1 X134.095 Y144.798 E.11928
G1 X130.267 Y145.393 E.11904
G1 X128 Y145.787 E.07072
G1 X125.693 Y145.393 E.07191
G1 X121.865 Y144.798 E.11903
G1 X118.397 Y143.054 E.11928
G1 X116.365 Y141.989 E.07048
G1 X114.707 Y140.35 E.07164
G1 X111.971 Y137.595 E.1193
G1 X110.906 Y135.563 E.07048
G1 X109.162 Y132.095 E.11928
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.906 Y116.397 E.11927
G1 X111.971 Y114.365 E.07048
G1 X113.61 Y112.707 E.07164
G1 X116.365 Y109.971 E.1193
G1 X118.397 Y108.906 E.07048
G1 X121.865 Y107.162 E.11927
G1 X128 Y106.213 E.19075
G1 X128.726 Y106.327 E.0226
G1 X134.095 Y107.162 E.16696
G1 X137.563 Y108.906 E.11927
G1 X138.944 Y109.627 E.04786
G1 X139.594 Y109.971 E.02262
G1 X141.253 Y111.61 E.07165
G1 X143.989 Y114.366 E.1193
G1 X145.054 Y116.397 E.07048
G1 X146.798 Y119.865 E.11928
G1 X147.393 Y123.693 E.11903
G1 X147.777 Y125.941 E.07007
; CHANGE_LAYER
; Z_HEIGHT: 62.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 314/500
; update layer progress
M73 L314
M991 S0 P313 ;notify layer change
G17
M73 P71 R13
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z62.8
G1 E.8 F2400
G1 F2400
G1 X147.394 Y128.255 E.07034
G1 X146.798 Y132.095 E.11941
G1 X145.048 Y135.575 E.11967
G1 X143.989 Y137.595 E.07009
G1 X142.359 Y139.244 E.07126
G1 X139.594 Y141.989 E.11969
G1 X137.575 Y143.048 E.07008
G1 X134.095 Y144.798 E.11967
G1 X130.255 Y145.395 E.11943
G1 X128 Y145.787 E.07033
G1 X125.705 Y145.395 E.07152
G1 X121.865 Y144.798 E.11942
G1 X118.385 Y143.048 E.11967
G1 X116.365 Y141.989 E.07009
G1 X114.716 Y140.359 E.07126
G1 X111.971 Y137.594 E.11969
G1 X110.912 Y135.575 E.07008
G1 X109.162 Y132.095 E.11967
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.912 Y116.385 E.11967
G1 X111.971 Y114.365 E.07009
G1 X113.601 Y112.716 E.07126
G1 X116.366 Y109.971 E.11969
G1 X118.385 Y108.912 E.07008
G1 X121.865 Y107.162 E.11967
G1 X128 Y106.213 E.19075
G1 X128.738 Y106.329 E.02298
G1 X134.095 Y107.162 E.16658
G1 X137.574 Y108.912 E.11967
G1 X138.933 Y109.621 E.04708
G1 X139.594 Y109.971 E.023
G1 X141.244 Y111.601 E.07127
G1 X143.989 Y114.366 E.11969
G1 X145.048 Y116.385 E.07008
G1 X146.798 Y119.865 E.11967
G1 X147.395 Y123.705 E.11942
G1 X147.777 Y125.941 E.06968
; CHANGE_LAYER
; Z_HEIGHT: 63
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z63
G1 E.8 F2400
G1 F2400
G1 X147.396 Y128.242 E.06995
G1 X146.798 Y132.095 E.1198
G1 X145.042 Y135.586 E.12005
G1 X143.989 Y137.595 E.06971
G1 X142.367 Y139.235 E.07087
G1 X139.594 Y141.989 E.12007
G1 X137.586 Y143.042 E.0697
G1 X134.095 Y144.798 E.12005
G1 X130.242 Y145.396 E.11982
G1 X128 Y145.787 E.06994
G1 X125.718 Y145.396 E.07113
G1 X121.865 Y144.798 E.11981
G1 X118.374 Y143.042 E.12005
M73 P71 R12
G1 X116.365 Y141.989 E.06971
G1 X114.725 Y140.367 E.07087
G1 X111.971 Y137.595 E.12007
G1 X110.918 Y135.586 E.0697
G1 X109.162 Y132.095 E.12005
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.918 Y116.374 E.12005
G1 X111.971 Y114.365 E.06971
G1 X113.593 Y112.725 E.07087
G1 X116.365 Y109.971 E.12007
G1 X118.374 Y108.918 E.0697
G1 X121.865 Y107.162 E.12005
G1 X128 Y106.213 E.19075
G1 X128.751 Y106.331 E.02336
G1 X134.095 Y107.162 E.1662
G1 X137.586 Y108.918 E.12006
G1 X138.922 Y109.615 E.04632
G1 X139.594 Y109.971 E.02338
G1 X141.235 Y111.593 E.07089
G1 X143.989 Y114.366 E.12007
G1 X145.042 Y116.374 E.0697
G1 X146.798 Y119.865 E.12005
G1 X147.396 Y123.718 E.11981
G1 X147.777 Y125.941 E.06929
; CHANGE_LAYER
; Z_HEIGHT: 63.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z63.2
G1 E.8 F2400
G1 F2400
G1 X147.398 Y128.23 E.06956
G1 X146.798 Y132.095 E.12019
G1 X145.036 Y135.597 E.12044
G1 X143.989 Y137.595 E.06932
G1 X142.376 Y139.226 E.07049
G1 X139.594 Y141.989 E.12046
G1 X137.597 Y143.036 E.06931
G1 X134.095 Y144.798 E.12044
G1 X130.23 Y145.398 E.1202
G1 X128 Y145.787 E.06955
G1 X125.73 Y145.398 E.07074
G1 X121.865 Y144.798 E.1202
G1 X118.363 Y143.036 E.12044
G1 X116.365 Y141.989 E.06932
G1 X114.734 Y140.376 E.07049
G1 X111.971 Y137.594 E.12046
G1 X110.924 Y135.597 E.06931
G1 X109.162 Y132.095 E.12044
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.924 Y116.363 E.12044
G1 X111.971 Y114.365 E.06932
G1 X113.584 Y112.734 E.07049
G1 X116.366 Y109.971 E.12046
G1 X118.363 Y108.924 E.06931
G1 X121.865 Y107.162 E.12044
G1 X128 Y106.213 E.19075
G1 X128.763 Y106.333 E.02374
G1 X134.095 Y107.162 E.16582
G1 X137.597 Y108.924 E.12043
G1 X138.911 Y109.609 E.04556
G1 X139.594 Y109.971 E.02375
G1 X141.226 Y111.584 E.0705
G1 X143.989 Y114.366 E.12046
G1 X145.036 Y116.363 E.06931
G1 X146.798 Y119.865 E.12044
G1 X147.398 Y123.73 E.1202
G1 X147.777 Y125.941 E.0689
; CHANGE_LAYER
; Z_HEIGHT: 63.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.451 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z63.4
G1 E.8 F2400
G1 F2400
G1 X147.4 Y128.217 E.06917
G1 X146.798 Y132.095 E.12058
G1 X145.031 Y135.608 E.12082
G1 X143.989 Y137.595 E.06894
G1 X142.385 Y139.217 E.07011
G1 X139.594 Y141.989 E.12084
G1 X137.608 Y143.031 E.06894
G1 X134.095 Y144.798 E.12082
G1 X130.217 Y145.4 E.12059
G1 X128 Y145.787 E.06916
G1 X125.743 Y145.4 E.07036
G1 X121.865 Y144.798 E.12059
G1 X118.352 Y143.031 E.12082
G1 X116.365 Y141.989 E.06894
G1 X114.743 Y140.385 E.07011
G1 X111.971 Y137.594 E.12084
G1 X110.929 Y135.608 E.06894
G1 X109.162 Y132.095 E.12082
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.929 Y116.352 E.12081
G1 X111.971 Y114.365 E.06894
G1 X113.575 Y112.743 E.07011
G1 X116.366 Y109.971 E.12084
G1 X118.352 Y108.929 E.06894
G1 X121.865 Y107.162 E.12081
G1 X128 Y106.213 E.19075
G1 X128.775 Y106.335 E.02412
G1 X134.095 Y107.162 E.16544
G1 X137.608 Y108.929 E.12082
G1 X138.9 Y109.604 E.04479
G1 X139.594 Y109.971 E.02413
G1 X141.217 Y111.575 E.07012
G1 X143.989 Y114.366 E.12084
G1 X145.031 Y116.352 E.06894
G1 X146.798 Y119.865 E.12082
G1 X147.4 Y123.743 E.12059
G1 X147.777 Y125.941 E.06851
; CHANGE_LAYER
; Z_HEIGHT: 63.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z63.6
G1 E.8 F2400
G1 F2400
G1 X147.402 Y128.205 E.06878
G1 X146.798 Y132.095 E.12097
G1 X145.025 Y135.619 E.12122
G1 X143.989 Y137.595 E.06854
G1 X142.393 Y139.208 E.06972
G1 X139.594 Y141.989 E.12122
G1 X137.619 Y143.025 E.06853
G1 X134.095 Y144.798 E.12122
G1 X130.205 Y145.402 E.12098
G1 X128 Y145.787 E.06877
G1 X125.755 Y145.402 E.06997
G1 X121.865 Y144.798 E.12098
G1 X118.341 Y143.025 E.12122
G1 X116.365 Y141.989 E.06854
G1 X114.752 Y140.393 E.06972
G1 X111.971 Y137.594 E.12122
G1 X110.935 Y135.619 E.06853
G1 X109.162 Y132.095 E.12122
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.935 Y116.341 E.12122
G1 X111.971 Y114.365 E.06854
G1 X113.567 Y112.752 E.06972
G1 X116.366 Y109.971 E.12122
G1 X118.341 Y108.935 E.06853
G1 X121.865 Y107.162 E.12122
G1 X128 Y106.213 E.19075
G1 X128.787 Y106.337 E.0245
G1 X134.095 Y107.162 E.16506
G1 X137.619 Y108.935 E.12122
G1 X138.889 Y109.598 E.04402
G1 X139.594 Y109.971 E.02451
G1 X141.208 Y111.567 E.06974
G1 X143.989 Y114.366 E.12122
G1 X145.025 Y116.341 E.06853
G1 X146.798 Y119.865 E.12122
G1 X147.402 Y123.755 E.12098
G1 X147.777 Y125.941 E.06812
; CHANGE_LAYER
; Z_HEIGHT: 63.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z63.8
G1 E.8 F2400
G1 F2400
G1 X147.404 Y128.192 E.06839
G1 X146.798 Y132.095 E.12136
G1 X145.019 Y135.63 E.12158
G1 X143.989 Y137.595 E.06818
G1 X142.402 Y139.199 E.06934
G1 X139.594 Y141.989 E.12161
G1 X137.63 Y143.019 E.06817
G1 X134.095 Y144.798 E.12158
G1 X130.192 Y145.404 E.12137
G1 X128 Y145.787 E.06838
G1 X125.768 Y145.404 E.06958
G1 X121.865 Y144.798 E.12137
G1 X118.33 Y143.019 E.12158
G1 X116.365 Y141.989 E.06818
G1 X114.761 Y140.402 E.06934
G1 X111.971 Y137.594 E.12161
G1 X110.941 Y135.63 E.06817
G1 X109.162 Y132.095 E.12158
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.941 Y116.33 E.12158
G1 X111.971 Y114.365 E.06818
G1 X113.558 Y112.761 E.06934
G1 X116.366 Y109.971 E.12161
G1 X118.33 Y108.941 E.06817
G1 X121.865 Y107.162 E.12158
G1 X128 Y106.213 E.19075
G1 X128.799 Y106.339 E.02487
G1 X134.095 Y107.162 E.16468
G1 X137.63 Y108.941 E.12159
G1 X138.878 Y109.592 E.04327
G1 X139.594 Y109.971 E.02489
G1 X141.199 Y111.558 E.06935
G1 X143.989 Y114.366 E.12161
G1 X145.019 Y116.33 E.06817
G1 X146.798 Y119.865 E.12158
G1 X147.404 Y123.768 E.12137
G1 X147.777 Y125.941 E.06773
; CHANGE_LAYER
; Z_HEIGHT: 64
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z64
G1 E.8 F2400
G1 F2400
G1 X147.406 Y128.18 E.06801
G1 X146.798 Y132.095 E.12175
G1 X145.013 Y135.642 E.12199
G1 X143.989 Y137.595 E.06776
G1 X142.411 Y139.19 E.06896
G1 X139.594 Y141.989 E.12199
G1 X137.642 Y143.013 E.06776
G1 X134.095 Y144.798 E.12199
G1 X130.179 Y145.406 E.12176
G1 X128 Y145.787 E.06799
G1 X125.78 Y145.406 E.06919
G1 X121.865 Y144.798 E.12176
G1 X118.318 Y143.013 E.12199
G1 X116.365 Y141.989 E.06776
G1 X114.77 Y140.411 E.06896
G1 X111.971 Y137.594 E.12199
G1 X110.947 Y135.642 E.06776
G1 X109.162 Y132.095 E.122
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.947 Y116.318 E.12199
G1 X111.971 Y114.365 E.06776
G1 X113.549 Y112.77 E.06896
G1 X116.366 Y109.971 E.12199
G1 X118.318 Y108.947 E.06776
G1 X121.865 Y107.162 E.12199
M73 P72 R12
G1 X128 Y106.213 E.19075
G1 X128.811 Y106.341 E.02525
G1 X134.095 Y107.162 E.1643
G1 X137.641 Y108.947 E.12198
G1 X138.868 Y109.586 E.04249
G1 X139.594 Y109.971 E.02527
G1 X141.19 Y111.549 E.06897
G1 X143.989 Y114.366 E.12199
G1 X145.013 Y116.318 E.06776
G1 X146.798 Y119.865 E.12199
G1 X147.406 Y123.78 E.12176
G1 X147.777 Y125.941 E.06735
; CHANGE_LAYER
; Z_HEIGHT: 64.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z64.2
G1 E.8 F2400
G1 F2400
G1 X147.408 Y128.167 E.06762
G1 X146.798 Y132.095 E.12214
G1 X145.008 Y135.653 E.12237
G1 X143.989 Y137.595 E.06738
G1 X142.419 Y139.181 E.06857
G1 X139.594 Y141.989 E.12238
G1 X137.653 Y143.008 E.06738
G1 X134.095 Y144.798 E.12237
G1 X130.167 Y145.408 E.12215
G1 X128 Y145.787 E.0676
G1 X125.793 Y145.408 E.0688
G1 X121.865 Y144.798 E.12214
G1 X118.307 Y143.008 E.12237
G1 X116.365 Y141.989 E.06738
G1 X114.779 Y140.419 E.06857
G1 X111.971 Y137.594 E.12238
G1 X110.952 Y135.653 E.06738
G1 X109.162 Y132.095 E.12237
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.952 Y116.307 E.12237
G1 X111.971 Y114.365 E.06738
G1 X113.541 Y112.779 E.06857
G1 X116.366 Y109.971 E.12238
G1 X118.307 Y108.952 E.06738
G1 X121.865 Y107.162 E.12237
G1 X128 Y106.213 E.19075
G1 X128.824 Y106.343 E.02563
G1 X134.095 Y107.162 E.16392
G1 X137.653 Y108.952 E.12237
G1 X139.595 Y109.971 E.06738
G1 X141.181 Y111.541 E.06857
G1 X143.989 Y114.366 E.12238
G1 X145.008 Y116.307 E.06738
G1 X146.798 Y119.865 E.12237
G1 X147.408 Y123.793 E.12214
G1 X147.777 Y125.941 E.06696
; CHANGE_LAYER
; Z_HEIGHT: 64.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z64.4
G1 E.8 F2400
G1 F2400
G1 X147.41 Y128.155 E.06723
G1 X146.798 Y132.095 E.12253
G1 X145.002 Y135.664 E.12276
G1 X143.989 Y137.595 E.067
G1 X142.428 Y139.172 E.06819
G1 X139.594 Y141.989 E.12276
G1 X137.664 Y143.002 E.06699
G1 X134.095 Y144.798 E.12276
G1 X130.155 Y145.41 E.12253
G1 X128 Y145.787 E.06722
G1 X125.805 Y145.41 E.06841
G1 X121.865 Y144.798 E.12253
G1 X118.296 Y143.002 E.12276
G1 X116.365 Y141.989 E.067
G1 X114.788 Y140.428 E.06819
G1 X111.971 Y137.594 E.12276
G1 X110.958 Y135.664 E.06699
G1 X109.162 Y132.095 E.12276
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.958 Y116.296 E.12276
G1 X111.971 Y114.365 E.067
G1 X116.366 Y109.971 E.19095
G1 X118.296 Y108.958 E.06699
G1 X121.865 Y107.162 E.12276
G1 X128 Y106.213 E.19075
G1 X128.836 Y106.345 E.02601
G1 X134.095 Y107.162 E.16354
G1 X137.664 Y108.958 E.12276
G1 X139.595 Y109.971 E.067
G1 X143.989 Y114.366 E.19095
G1 X145.002 Y116.296 E.06699
G1 X146.798 Y119.865 E.12276
G1 X147.41 Y123.805 E.12253
G1 X147.777 Y125.941 E.06657
; CHANGE_LAYER
; Z_HEIGHT: 64.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z64.6
G1 E.8 F2400
G1 F2400
G1 X147.412 Y128.142 E.06684
G1 X146.798 Y132.095 E.12292
G1 X144.996 Y135.675 E.12314
G1 X143.989 Y137.595 E.06662
G1 X142.437 Y139.163 E.06779
G1 X139.594 Y141.989 E.12316
G1 X137.675 Y142.996 E.06661
G1 X134.095 Y144.798 E.12314
G1 X130.142 Y145.412 E.12293
G1 X128 Y145.787 E.06683
G1 X125.818 Y145.412 E.06802
G1 X121.865 Y144.798 E.12292
G1 X118.285 Y142.996 E.12314
G1 X116.365 Y141.989 E.06662
G1 X114.797 Y140.437 E.06779
G1 X111.971 Y137.594 E.12316
G1 X110.964 Y135.675 E.06661
G1 X109.162 Y132.095 E.12314
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.964 Y116.285 E.12314
G1 X111.971 Y114.366 E.0666
G1 X116.366 Y109.971 E.19098
G1 X118.285 Y108.964 E.0666
G1 X121.865 Y107.162 E.12314
G1 X128 Y106.213 E.19075
G1 X128.848 Y106.347 E.02639
G1 X134.095 Y107.162 E.16317
G1 X137.675 Y108.964 E.12314
G1 X139.594 Y109.971 E.0666
G1 X143.989 Y114.366 E.19098
G1 X144.996 Y116.285 E.0666
G1 X146.798 Y119.865 E.12314
G1 X147.412 Y123.818 E.12292
G1 X147.777 Y125.941 E.06618
; CHANGE_LAYER
; Z_HEIGHT: 64.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z64.8
G1 E.8 F2400
G1 F2400
G1 X147.414 Y128.13 E.06645
G1 X146.798 Y132.095 E.1233
G1 X144.99 Y135.686 E.12353
G1 X143.989 Y137.595 E.06623
G1 X142.446 Y139.154 E.06741
G1 X139.594 Y141.989 E.12355
G1 X137.686 Y142.99 E.06622
G1 X134.095 Y144.798 E.12353
G1 X130.129 Y145.414 E.12332
G1 X128 Y145.787 E.06644
G1 X125.83 Y145.414 E.06763
G1 X121.865 Y144.798 E.12331
G1 X118.274 Y142.99 E.12353
G1 X116.365 Y141.989 E.06623
G1 X114.806 Y140.446 E.06741
G1 X111.971 Y137.594 E.12355
G1 X110.97 Y135.686 E.06622
G1 X109.162 Y132.095 E.12353
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.97 Y116.274 E.12353
G1 X111.971 Y114.366 E.06621
G1 X116.366 Y109.971 E.19097
G1 X118.274 Y108.97 E.06621
G1 X121.865 Y107.162 E.12353
G1 X128 Y106.213 E.19075
G1 X128.86 Y106.348 E.02677
G1 X134.095 Y107.162 E.16279
G1 X137.686 Y108.97 E.12353
G1 X139.594 Y109.971 E.06621
G1 X143.989 Y114.366 E.19097
G1 X144.99 Y116.274 E.06621
G1 X146.798 Y119.865 E.12353
G1 X147.414 Y123.83 E.12331
G1 X147.777 Y125.941 E.06579
; CHANGE_LAYER
; Z_HEIGHT: 65
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z65
G1 E.8 F2400
G1 F2400
G1 X147.416 Y128.117 E.06606
G1 X146.798 Y132.095 E.12369
G1 X144.985 Y135.698 E.12392
G1 X143.989 Y137.595 E.06584
G1 X142.455 Y139.144 E.06699
G1 X139.594 Y141.989 E.12396
G1 X137.698 Y142.985 E.06583
G1 X134.095 Y144.798 E.12392
G1 X130.117 Y145.416 E.1237
G1 X128 Y145.787 E.06605
G1 X125.843 Y145.416 E.06724
G1 X121.865 Y144.798 E.1237
G1 X118.262 Y142.985 E.12392
G1 X116.365 Y141.989 E.06584
G1 X114.816 Y140.455 E.067
G1 X111.971 Y137.594 E.12396
G1 X110.975 Y135.698 E.06583
G1 X109.162 Y132.095 E.12392
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.975 Y116.262 E.12392
G1 X111.971 Y114.366 E.06582
G1 X116.366 Y109.971 E.19098
G1 X118.262 Y108.975 E.06582
G1 X121.865 Y107.162 E.12392
G1 X128 Y106.213 E.19075
G1 X128.872 Y106.35 E.02715
G1 X134.095 Y107.162 E.16241
G1 X137.698 Y108.975 E.12392
G1 X139.594 Y109.971 E.06582
G1 X143.989 Y114.366 E.19098
G1 X144.985 Y116.262 E.06582
G1 X146.798 Y119.865 E.12392
G1 X147.416 Y123.843 E.1237
G1 X147.777 Y125.941 E.0654
; CHANGE_LAYER
; Z_HEIGHT: 65.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.449 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z65.2
G1 E.8 F2400
G1 F2400
G1 X147.418 Y128.105 E.06567
G1 X146.798 Y132.095 E.12408
G1 X144.979 Y135.709 E.12431
G1 X143.989 Y137.595 E.06545
G1 X142.464 Y139.135 E.06661
G1 X139.594 Y141.989 E.12434
G1 X137.709 Y142.979 E.06544
G1 X134.095 Y144.798 E.12431
G1 X130.104 Y145.418 E.12409
G1 X128 Y145.787 E.06566
G1 X125.855 Y145.418 E.06686
G1 X121.865 Y144.798 E.12409
G1 X118.251 Y142.979 E.12431
G1 X116.365 Y141.989 E.06545
G1 X114.825 Y140.464 E.06661
G1 X111.971 Y137.594 E.12434
G1 X110.981 Y135.709 E.06544
G1 X109.162 Y132.095 E.12431
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.981 Y116.251 E.12431
G1 X111.971 Y114.366 E.06543
G1 X116.366 Y109.971 E.19098
G1 X118.251 Y108.981 E.06543
G1 X121.865 Y107.162 E.12431
G1 X128 Y106.213 E.19075
G1 X128.885 Y106.352 E.02753
G1 X134.095 Y107.162 E.16203
G1 X137.709 Y108.981 E.12431
G1 X139.594 Y109.971 E.06543
G1 X143.989 Y114.366 E.19098
G1 X144.979 Y116.251 E.06543
G1 X146.798 Y119.865 E.12431
G1 X147.418 Y123.855 E.12409
G1 X147.777 Y125.941 E.06501
; CHANGE_LAYER
; Z_HEIGHT: 65.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.449 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z65.4
G1 E.8 F2400
G1 F2400
G1 X147.419 Y128.092 E.06528
G1 X146.798 Y132.095 E.12447
G1 X144.973 Y135.72 E.12469
G1 X143.989 Y137.595 E.06507
G1 X142.472 Y139.126 E.06622
G1 X139.594 Y141.989 E.12473
G1 X137.72 Y142.973 E.06506
G1 X134.095 Y144.798 E.12469
G1 X130.092 Y145.42 E.12448
G1 X128 Y145.787 E.06527
G1 X125.868 Y145.42 E.06647
G1 X121.865 Y144.798 E.12448
G1 X118.24 Y142.973 E.12469
G1 X116.365 Y141.989 E.06507
G1 X114.834 Y140.472 E.06623
G1 X111.971 Y137.594 E.12472
M73 P73 R12
G1 X110.987 Y135.72 E.06506
G1 X109.162 Y132.095 E.12469
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.987 Y116.24 E.12469
G1 X111.971 Y114.366 E.06505
G1 X116.366 Y109.971 E.19098
G1 X118.24 Y108.987 E.06505
G1 X121.865 Y107.162 E.12469
G1 X128 Y106.213 E.19075
G1 X128.897 Y106.354 E.02791
G1 X134.095 Y107.162 E.16165
G1 X137.72 Y108.987 E.12469
G1 X139.594 Y109.971 E.06505
G1 X143.989 Y114.366 E.19098
G1 X144.973 Y116.24 E.06505
G1 X146.798 Y119.865 E.12469
G1 X147.42 Y123.868 E.12448
G1 X147.777 Y125.941 E.06462
; CHANGE_LAYER
; Z_HEIGHT: 65.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.449 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z65.6
G1 E.8 F2400
G1 F2400
G1 X147.421 Y128.08 E.0649
G1 X146.798 Y132.095 E.12486
G1 X144.967 Y135.731 E.12507
G1 X143.989 Y137.595 E.06468
G1 X142.481 Y139.117 E.06584
G1 X139.594 Y141.989 E.12511
G1 X137.731 Y142.967 E.06467
G1 X134.095 Y144.798 E.12507
G1 X130.079 Y145.421 E.12487
G1 X128 Y145.787 E.06488
G1 X125.88 Y145.421 E.06608
G1 X121.865 Y144.798 E.12487
G1 X118.229 Y142.967 E.12507
G1 X116.365 Y141.989 E.06468
G1 X114.843 Y140.481 E.06584
G1 X111.971 Y137.594 E.12511
G1 X110.993 Y135.731 E.06467
G1 X109.162 Y132.095 E.12508
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.993 Y116.229 E.12507
G1 X111.971 Y114.366 E.06466
G1 X116.366 Y109.971 E.19098
G1 X118.229 Y108.993 E.06466
G1 X121.865 Y107.162 E.12507
G1 X128 Y106.213 E.19075
G1 X128.909 Y106.356 E.02829
G1 X134.095 Y107.162 E.16127
G1 X137.731 Y108.993 E.12508
G1 X139.594 Y109.971 E.06466
G1 X143.989 Y114.366 E.19098
G1 X144.967 Y116.229 E.06466
G1 X146.798 Y119.865 E.12507
G1 X147.421 Y123.88 E.12487
G1 X147.777 Y125.941 E.06423
; CHANGE_LAYER
; Z_HEIGHT: 65.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.449 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z65.8
G1 E.8 F2400
G1 F2400
G1 X147.423 Y128.067 E.06451
G1 X146.798 Y132.095 E.12525
G1 X144.961 Y135.742 E.12547
G1 X143.989 Y137.595 E.06429
G1 X142.49 Y139.108 E.06546
G1 X139.594 Y141.989 E.12549
G1 X137.742 Y142.962 E.06428
G1 X134.095 Y144.798 E.12547
G1 X130.067 Y145.423 E.12526
G1 X128 Y145.787 E.06449
G1 X125.893 Y145.423 E.06569
G1 X121.865 Y144.798 E.12526
G1 X118.217 Y142.961 E.12548
G1 X116.365 Y141.989 E.06428
G1 X114.852 Y140.49 E.06546
G1 X111.971 Y137.594 E.12549
G1 X110.998 Y135.742 E.06428
G1 X109.162 Y132.095 E.12547
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X110.999 Y116.217 E.12548
G1 X111.971 Y114.366 E.06426
G1 X116.366 Y109.971 E.19098
G1 X118.217 Y108.999 E.06426
G1 X121.865 Y107.162 E.12548
G1 X128 Y106.213 E.19075
G1 X128.921 Y106.358 E.02866
G1 X134.095 Y107.162 E.16089
G1 X137.742 Y108.999 E.12547
G1 X139.594 Y109.971 E.06427
G1 X143.989 Y114.366 E.19098
G1 X144.961 Y116.217 E.06426
G1 X146.798 Y119.865 E.12548
G1 X147.423 Y123.893 E.12526
G1 X147.777 Y125.941 E.06385
; CHANGE_LAYER
; Z_HEIGHT: 66
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.449 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z66
M73 P73 R11
G1 E.8 F2400
G1 F2400
G1 X147.425 Y128.055 E.06412
G1 X146.798 Y132.095 E.12564
G1 X144.956 Y135.754 E.12586
G1 X143.989 Y137.595 E.06389
G1 X142.498 Y139.1 E.06511
G1 X139.594 Y141.989 E.12585
G1 X137.754 Y142.956 E.06388
G1 X134.095 Y144.798 E.12586
G1 X130.054 Y145.425 E.12565
G1 X128 Y145.787 E.06411
G1 X125.905 Y145.425 E.0653
G1 X121.865 Y144.798 E.12564
G1 X118.206 Y142.956 E.12586
G1 X116.365 Y141.989 E.06389
G1 X114.86 Y140.498 E.06511
G1 X111.971 Y137.594 E.12585
G1 X111.004 Y135.754 E.06388
G1 X109.162 Y132.095 E.12587
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.004 Y116.206 E.12586
G1 X111.971 Y114.366 E.06387
G1 X116.366 Y109.971 E.19098
G1 X118.206 Y109.004 E.06387
G1 X121.865 Y107.162 E.12586
G1 X128 Y106.213 E.19075
G1 X128.933 Y106.36 E.02904
G1 X134.095 Y107.162 E.16051
G1 X137.754 Y109.004 E.12587
G1 X139.594 Y109.971 E.06387
G1 X143.989 Y114.366 E.19098
G1 X144.956 Y116.206 E.06387
G1 X146.798 Y119.865 E.12586
G1 X147.425 Y123.905 E.12564
G1 X147.777 Y125.941 E.06346
; CHANGE_LAYER
; Z_HEIGHT: 66.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.449 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z66.2
G1 E.8 F2400
G1 F2400
G1 X147.427 Y128.042 E.06373
G1 X146.798 Y132.095 E.12603
G1 X144.95 Y135.765 E.12624
G1 X143.989 Y137.595 E.06351
G1 X142.506 Y139.091 E.06473
G1 X139.594 Y141.989 E.12623
G1 X137.765 Y142.95 E.0635
G1 X134.095 Y144.798 E.12624
G1 X130.042 Y145.427 E.12604
G1 X128 Y145.787 E.06372
G1 X125.918 Y145.427 E.06491
G1 X121.865 Y144.798 E.12603
G1 X118.195 Y142.95 E.12624
G1 X116.365 Y141.989 E.06351
G1 X114.869 Y140.506 E.06473
G1 X111.971 Y137.594 E.12623
G1 X111.01 Y135.765 E.0635
G1 X109.162 Y132.095 E.12624
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.01 Y116.195 E.12624
G1 X111.971 Y114.366 E.06349
G1 X116.366 Y109.971 E.19098
G1 X118.195 Y109.01 E.06349
G1 X121.865 Y107.162 E.12624
G1 X128 Y106.213 E.19075
G1 X128.945 Y106.362 E.02942
G1 X134.095 Y107.162 E.16013
G1 X137.765 Y109.01 E.12624
G1 X139.594 Y109.971 E.06349
G1 X143.989 Y114.366 E.19098
G1 X144.95 Y116.195 E.06349
G1 X146.798 Y119.865 E.12624
G1 X147.427 Y123.918 E.12603
G1 X147.777 Y125.941 E.06307
; CHANGE_LAYER
; Z_HEIGHT: 66.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.449 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z66.4
G1 E.8 F2400
G1 F2400
G1 X147.429 Y128.03 E.06334
G1 X146.798 Y132.095 E.12642
G1 X144.944 Y135.776 E.12663
G1 X143.989 Y137.595 E.06312
G1 X142.515 Y139.082 E.06434
G1 X139.594 Y141.989 E.12661
G1 X137.776 Y142.944 E.06312
G1 X134.095 Y144.798 E.12663
G1 X130.029 Y145.429 E.12642
G1 X128 Y145.787 E.06333
G1 X125.931 Y145.429 E.06452
G1 X121.865 Y144.798 E.12642
G1 X118.184 Y142.944 E.12663
G1 X116.365 Y141.989 E.06312
G1 X114.878 Y140.515 E.06436
G1 X111.971 Y137.594 E.1266
G1 X111.016 Y135.776 E.06312
G1 X109.162 Y132.095 E.12663
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.016 Y116.184 E.12663
G1 X111.971 Y114.366 E.06311
G1 X116.366 Y109.971 E.19098
G1 X118.184 Y109.016 E.06311
G1 X121.865 Y107.162 E.12663
G1 X128 Y106.213 E.19075
G1 X128.958 Y106.364 E.0298
G1 X134.095 Y107.162 E.15975
G1 X137.776 Y109.016 E.12663
G1 X139.594 Y109.971 E.06311
G1 X143.989 Y114.366 E.19098
G1 X144.944 Y116.184 E.06311
G1 X146.798 Y119.865 E.12663
G1 X147.429 Y123.931 E.12642
G1 X147.777 Y125.941 E.06268
; CHANGE_LAYER
; Z_HEIGHT: 66.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.448 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z66.6
G1 E.8 F2400
G1 F2400
G1 X147.431 Y128.017 E.06295
G1 X146.798 Y132.095 E.12681
G1 X144.938 Y135.787 E.12703
G1 X143.989 Y137.595 E.06273
G1 X142.524 Y139.072 E.06393
G1 X139.594 Y141.989 E.12703
G1 X137.787 Y142.938 E.06272
G1 X134.095 Y144.798 E.12703
G1 X130.017 Y145.431 E.12682
G1 X128 Y145.787 E.06294
G1 X125.943 Y145.431 E.06413
G1 X121.865 Y144.798 E.12681
G1 X118.173 Y142.938 E.12703
G1 X116.365 Y141.989 E.06273
G1 X114.888 Y140.524 E.06393
G1 X111.971 Y137.594 E.12703
G1 X111.022 Y135.787 E.06272
G1 X109.162 Y132.095 E.12703
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.022 Y116.173 E.12702
G1 X111.971 Y114.366 E.06271
G1 X116.366 Y109.971 E.19098
G1 X118.173 Y109.022 E.06271
G1 X121.865 Y107.162 E.12702
G1 X128 Y106.213 E.19075
G1 X128.97 Y106.366 E.03018
G1 X134.095 Y107.162 E.15938
G1 X137.787 Y109.022 E.12703
G1 X139.594 Y109.971 E.06271
G1 X143.989 Y114.366 E.19098
G1 X144.938 Y116.173 E.06271
G1 X146.798 Y119.865 E.12703
G1 X147.431 Y123.943 E.12681
G1 X147.777 Y125.941 E.06229
; CHANGE_LAYER
; Z_HEIGHT: 66.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.448 Y127.913 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 334/500
; update layer progress
M73 L334
M991 S0 P333 ;notify layer change
G17
M73 P74 R11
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z66.8
G1 E.8 F2400
G1 F2400
G1 X147.433 Y128.005 E.06256
G1 X146.798 Y132.095 E.12719
G1 X144.933 Y135.799 E.12741
G1 X143.989 Y137.595 E.06234
G1 X142.532 Y139.064 E.06358
G1 X139.594 Y141.989 E.12738
G1 X137.799 Y142.933 E.06233
G1 X134.095 Y144.798 E.12741
G1 X130.004 Y145.433 E.12721
G1 X128 Y145.787 E.06255
G1 X125.956 Y145.433 E.06374
G1 X121.865 Y144.798 E.1272
G1 X118.161 Y142.933 E.12741
G1 X116.365 Y141.989 E.06234
G1 X114.896 Y140.532 E.06359
G1 X111.971 Y137.594 E.12736
G1 X111.027 Y135.799 E.06233
G1 X109.162 Y132.095 E.12742
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.027 Y116.161 E.12741
G1 X111.971 Y114.366 E.06233
G1 X116.366 Y109.971 E.19098
G1 X118.161 Y109.027 E.06233
G1 X121.865 Y107.162 E.12741
G1 X128 Y106.213 E.19075
G1 X128.982 Y106.368 E.03056
G1 X134.095 Y107.162 E.159
G1 X137.799 Y109.027 E.12741
G1 X139.594 Y109.971 E.06233
G1 X143.989 Y114.366 E.19098
G1 X144.933 Y116.161 E.06233
G1 X146.798 Y119.865 E.12741
G1 X147.433 Y123.956 E.1272
G1 X147.777 Y125.941 E.0619
; CHANGE_LAYER
; Z_HEIGHT: 67
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.448 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z67
G1 E.8 F2400
G1 F2400
G1 X147.435 Y127.992 E.06217
G1 X146.798 Y132.095 E.12758
G1 X144.927 Y135.81 E.12779
G1 X143.989 Y137.594 E.06196
G1 X142.541 Y139.055 E.06321
G1 X139.594 Y141.989 E.12775
G1 X137.81 Y142.927 E.06195
G1 X134.095 Y144.798 E.12779
G1 X129.992 Y145.435 E.12759
G1 X128 Y145.787 E.06216
G1 X125.968 Y145.435 E.06336
G1 X121.865 Y144.798 E.12759
G1 X118.15 Y142.927 E.12779
G1 X116.366 Y141.989 E.06196
G1 X114.905 Y140.541 E.06321
G1 X111.971 Y137.594 E.12775
G1 X111.033 Y135.81 E.06195
G1 X109.162 Y132.095 E.12779
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.033 Y116.15 E.12779
G1 X111.971 Y114.366 E.06195
G1 X116.366 Y109.971 E.19098
G1 X118.15 Y109.033 E.06195
G1 X121.865 Y107.162 E.12779
G1 X128 Y106.213 E.19075
G1 X128.994 Y106.37 E.03094
G1 X134.095 Y107.162 E.15862
G1 X137.81 Y109.033 E.12779
G1 X139.594 Y109.971 E.06195
G1 X143.989 Y114.366 E.19098
G1 X144.927 Y116.15 E.06195
G1 X146.798 Y119.865 E.12779
G1 X147.435 Y123.968 E.12759
G1 X147.777 Y125.941 E.06151
; CHANGE_LAYER
; Z_HEIGHT: 67.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.448 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z67.2
G1 E.8 F2400
G1 F2400
G1 X147.437 Y127.98 E.06178
G1 X146.798 Y132.095 E.12797
G1 X144.921 Y135.821 E.12818
G1 X143.989 Y137.594 E.06157
G1 X142.549 Y139.046 E.06283
G1 X139.594 Y141.989 E.12813
G1 X137.821 Y142.921 E.06157
G1 X134.095 Y144.798 E.12818
G1 X129.979 Y145.437 E.12798
G1 X128 Y145.787 E.06177
G1 X125.981 Y145.437 E.06297
G1 X121.865 Y144.798 E.12798
G1 X118.139 Y142.921 E.12818
G1 X116.366 Y141.989 E.06157
G1 X114.914 Y140.549 E.06283
G1 X111.971 Y137.594 E.12813
G1 X111.039 Y135.821 E.06157
G1 X109.162 Y132.095 E.12818
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.039 Y116.139 E.12818
G1 X111.971 Y114.366 E.06156
G1 X116.366 Y109.971 E.19098
G1 X118.139 Y109.039 E.06156
G1 X121.865 Y107.162 E.12818
G1 X128 Y106.213 E.19075
G1 X129.006 Y106.372 E.03132
G1 X134.095 Y107.162 E.15824
G1 X137.821 Y109.039 E.12818
G1 X139.594 Y109.971 E.06156
G1 X143.989 Y114.366 E.19098
G1 X144.921 Y116.139 E.06156
G1 X146.798 Y119.865 E.12818
G1 X147.437 Y123.981 E.12798
G1 X147.777 Y125.941 E.06112
; CHANGE_LAYER
; Z_HEIGHT: 67.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.448 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z67.4
G1 E.8 F2400
G1 F2400
G1 X147.439 Y127.967 E.06139
G1 X146.798 Y132.095 E.12836
G1 X144.915 Y135.832 E.12857
G1 X143.989 Y137.594 E.06119
G1 X142.559 Y139.037 E.0624
G1 X139.594 Y141.989 E.12856
G1 X137.832 Y142.915 E.06118
G1 X134.095 Y144.798 E.12857
G1 X129.967 Y145.439 E.12837
G1 X128 Y145.787 E.06138
G1 X125.993 Y145.439 E.06258
G1 X121.865 Y144.798 E.12837
G1 X118.128 Y142.915 E.12857
G1 X116.366 Y141.989 E.06119
G1 X114.923 Y140.559 E.0624
G1 X111.971 Y137.594 E.12856
G1 X111.045 Y135.832 E.06118
G1 X109.162 Y132.095 E.12857
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.045 Y116.128 E.12856
G1 X111.971 Y114.366 E.06117
G1 X116.366 Y109.971 E.19098
G1 X118.128 Y109.045 E.06117
G1 X121.865 Y107.162 E.12856
G1 X128 Y106.213 E.19075
G1 X129.019 Y106.373 E.0317
G1 X134.095 Y107.162 E.15786
G1 X137.832 Y109.045 E.12857
G1 X139.594 Y109.971 E.06117
G1 X143.989 Y114.366 E.19098
G1 X144.915 Y116.128 E.06117
G1 X146.798 Y119.865 E.12857
G1 X147.439 Y123.993 E.12837
G1 X147.777 Y125.941 E.06073
; CHANGE_LAYER
; Z_HEIGHT: 67.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.448 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z67.6
G1 E.8 F2400
G1 F2400
G1 X147.441 Y127.955 E.06101
G1 X146.798 Y132.095 E.12875
G1 X144.909 Y135.844 E.12897
G1 X143.989 Y137.594 E.06078
G1 X142.567 Y139.028 E.06202
G1 X139.594 Y141.989 E.12894
G1 X137.844 Y142.909 E.06078
G1 X134.095 Y144.798 E.12897
G1 X129.954 Y145.441 E.12876
G1 X128 Y145.787 E.06099
G1 X126.006 Y145.441 E.06219
G1 X121.865 Y144.798 E.12876
G1 X118.116 Y142.909 E.12897
G1 X116.366 Y141.989 E.06078
G1 X114.932 Y140.567 E.06202
G1 X111.971 Y137.594 E.12894
G1 X111.051 Y135.844 E.06078
G1 X109.162 Y132.095 E.12897
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.051 Y116.116 E.12897
G1 X111.971 Y114.366 E.06077
G1 X116.366 Y109.971 E.19098
G1 X118.116 Y109.051 E.06077
G1 X121.865 Y107.162 E.12897
G1 X128 Y106.213 E.19075
G1 X129.031 Y106.375 E.03207
G1 X134.095 Y107.162 E.15748
G1 X137.844 Y109.051 E.12897
G1 X139.594 Y109.971 E.06077
G1 X143.989 Y114.366 E.19098
G1 X144.909 Y116.116 E.06077
G1 X146.798 Y119.865 E.12897
G1 X147.441 Y124.006 E.12876
G1 X147.777 Y125.941 E.06034
; CHANGE_LAYER
; Z_HEIGHT: 67.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.448 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z67.8
G1 E.8 F2400
G1 F2400
G1 X147.443 Y127.942 E.06062
G1 X146.798 Y132.095 E.12914
G1 X144.904 Y135.854 E.12933
G1 X143.989 Y137.594 E.06042
G1 X142.575 Y139.02 E.06168
G1 X139.594 Y141.989 E.12928
G1 X137.854 Y142.904 E.06041
G1 X134.095 Y144.798 E.12933
G1 X129.942 Y145.443 E.12915
G1 X128 Y145.787 E.0606
G1 X126.018 Y145.443 E.0618
G1 X121.865 Y144.798 E.12915
G1 X118.106 Y142.904 E.12933
G1 X116.366 Y141.989 E.06042
G1 X114.94 Y140.575 E.06169
G1 X111.971 Y137.594 E.12927
G1 X111.056 Y135.854 E.06041
G1 X109.162 Y132.095 E.12933
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.056 Y116.106 E.12933
G1 X111.971 Y114.366 E.06041
G1 X116.366 Y109.971 E.19098
G1 X118.106 Y109.056 E.06041
G1 X121.865 Y107.162 E.12933
G1 X128 Y106.213 E.19075
G1 X129.043 Y106.377 E.03245
G1 X134.095 Y107.162 E.1571
G1 X137.854 Y109.056 E.12933
G1 X139.594 Y109.971 E.06041
G1 X143.989 Y114.366 E.19098
G1 X144.904 Y116.106 E.06041
G1 X146.798 Y119.865 E.12933
G1 X147.443 Y124.018 E.12915
G1 X147.777 Y125.941 E.05996
; CHANGE_LAYER
; Z_HEIGHT: 68
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.447 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z68
G1 E.8 F2400
G1 F2400
G1 X147.445 Y127.93 E.06023
G1 X146.798 Y132.095 E.12953
G1 X144.898 Y135.866 E.12973
G1 X143.989 Y137.594 E.06002
G1 X142.584 Y139.01 E.06128
G1 X139.594 Y141.989 E.12968
G1 X137.866 Y142.898 E.06001
G1 X134.095 Y144.798 E.12973
G1 X129.929 Y145.445 E.12954
G1 X128 Y145.787 E.06022
G1 X126.031 Y145.445 E.06141
G1 X121.865 Y144.798 E.12953
G1 X118.094 Y142.898 E.12973
G1 X116.366 Y141.989 E.06002
G1 X114.949 Y140.584 E.06129
G1 X111.971 Y137.594 E.12967
G1 X111.062 Y135.866 E.06001
G1 X109.162 Y132.095 E.12974
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.062 Y116.094 E.12973
G1 X111.971 Y114.366 E.06
G1 X116.366 Y109.971 E.19098
G1 X118.094 Y109.062 E.06
G1 X121.865 Y107.162 E.12973
G1 X128 Y106.213 E.19075
M73 P75 R11
G1 X129.055 Y106.379 E.03283
G1 X134.095 Y107.162 E.15672
G1 X137.866 Y109.062 E.12974
G1 X139.594 Y109.971 E.06
G1 X143.989 Y114.366 E.19098
G1 X144.898 Y116.094 E.06
G1 X146.798 Y119.865 E.12973
G1 X147.445 Y124.031 E.12953
G1 X147.777 Y125.941 E.05957
; CHANGE_LAYER
; Z_HEIGHT: 68.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.447 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z68.2
G1 E.8 F2400
G1 F2400
G1 X147.446 Y127.917 E.05984
G1 X146.798 Y132.095 E.12992
G1 X144.892 Y135.877 E.13011
G1 X143.989 Y137.594 E.05964
G1 X142.593 Y139.001 E.06087
G1 X139.594 Y141.989 E.13009
G1 X137.877 Y142.892 E.05963
G1 X134.095 Y144.798 E.13011
G1 X129.917 Y145.447 E.12993
G1 X128 Y145.787 E.05983
G1 X126.043 Y145.446 E.06102
G1 X121.865 Y144.798 E.12992
G1 X118.083 Y142.892 E.13011
G1 X116.366 Y141.989 E.05964
G1 X114.959 Y140.593 E.06087
G1 X111.971 Y137.594 E.13009
G1 X111.068 Y135.877 E.05963
G1 X109.162 Y132.095 E.13012
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.068 Y116.083 E.13011
G1 X111.971 Y114.366 E.05962
G1 X116.366 Y109.971 E.19098
G1 X118.083 Y109.068 E.05962
G1 X121.865 Y107.162 E.13011
G1 X128 Y106.213 E.19075
G1 X129.067 Y106.381 E.03321
G1 X134.095 Y107.162 E.15634
G1 X137.877 Y109.068 E.13011
G1 X139.594 Y109.971 E.05962
G1 X143.989 Y114.366 E.19098
G1 X144.892 Y116.083 E.05962
G1 X146.798 Y119.865 E.13011
G1 X147.446 Y124.043 E.12992
G1 X147.776 Y125.941 E.05918
; CHANGE_LAYER
; Z_HEIGHT: 68.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.447 Y127.913 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z68.4
G1 E.8 F2400
G1 F2400
G1 X147.448 Y127.905 E.05945
G1 X146.798 Y132.095 E.13031
G1 X144.886 Y135.888 E.13052
G1 X143.989 Y137.594 E.05923
G1 X142.602 Y138.992 E.06049
G1 X139.594 Y141.989 E.13047
G1 X137.888 Y142.886 E.05923
G1 X134.095 Y144.798 E.13052
G1 X129.904 Y145.448 E.13031
G1 X128 Y145.787 E.05944
G1 X126.056 Y145.448 E.06063
G1 X121.865 Y144.798 E.13031
G1 X118.072 Y142.886 E.13052
G1 X116.366 Y141.989 E.05923
G1 X114.968 Y140.602 E.06049
G1 X111.971 Y137.594 E.13047
G1 X111.074 Y135.888 E.05923
G1 X109.162 Y132.095 E.13052
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.074 Y116.072 E.13052
G1 X111.971 Y114.366 E.05922
G1 X116.366 Y109.971 E.19098
G1 X118.072 Y109.074 E.05922
G1 X121.865 Y107.162 E.13052
G1 X128 Y106.213 E.19075
G1 X129.079 Y106.383 E.03359
G1 X134.095 Y107.162 E.15596
G1 X137.888 Y109.074 E.13052
G1 X139.594 Y109.971 E.05922
G1 X143.989 Y114.366 E.19098
G1 X144.886 Y116.072 E.05922
G1 X146.798 Y119.865 E.13052
G1 X147.448 Y124.056 E.13031
G1 X147.776 Y125.941 E.05879
; CHANGE_LAYER
; Z_HEIGHT: 68.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.448 Y127.905 E-.7567
G1 X147.447 Y127.913 E-.0033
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z68.6
G1 E.8 F2400
G1 F2400
G1 X147.45 Y127.892 E.05906
G1 X146.798 Y132.095 E.13069
G1 X144.881 Y135.899 E.1309
G1 X143.989 Y137.594 E.05885
G1 X142.61 Y138.984 E.06014
G1 X139.594 Y141.989 E.13082
G1 X137.899 Y142.881 E.05885
G1 X134.095 Y144.798 E.1309
G1 X129.892 Y145.45 E.13071
G1 X128 Y145.787 E.05905
G1 X126.068 Y145.45 E.06024
G1 X121.865 Y144.798 E.1307
G1 X118.061 Y142.881 E.1309
G1 X116.366 Y141.989 E.05885
G1 X114.976 Y140.61 E.06014
G1 X111.971 Y137.594 E.13082
G1 X111.079 Y135.899 E.05885
G1 X109.162 Y132.095 E.1309
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.079 Y116.061 E.1309
G1 X111.971 Y114.366 E.05884
G1 X116.366 Y109.971 E.19098
G1 X118.061 Y109.079 E.05884
G1 X121.865 Y107.162 E.1309
G1 X128 Y106.213 E.19075
G1 X129.092 Y106.385 E.03397
G1 X134.095 Y107.162 E.15559
G1 X137.899 Y109.079 E.1309
G1 X139.594 Y109.971 E.05884
G1 X143.989 Y114.366 E.19098
G1 X144.881 Y116.061 E.05884
G1 X146.798 Y119.865 E.1309
G1 X147.45 Y124.068 E.1307
G1 X147.776 Y125.941 E.0584
; CHANGE_LAYER
; Z_HEIGHT: 68.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.45 Y127.892 E-.75187
G1 X147.447 Y127.913 E-.00813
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z68.8
G1 E.8 F2400
G1 F2400
G1 X147.452 Y127.88 E.05867
G1 X146.798 Y132.095 E.13108
G1 X144.875 Y135.911 E.13128
G1 X143.989 Y137.594 E.05847
G1 X142.618 Y138.975 E.05976
G1 X139.594 Y141.989 E.1312
G1 X137.911 Y142.875 E.05846
G1 X134.095 Y144.798 E.13128
G1 X129.879 Y145.452 E.1311
G1 X128 Y145.787 E.05866
G1 X126.081 Y145.452 E.05985
G1 X121.865 Y144.798 E.13109
G1 X118.049 Y142.875 E.13128
G1 X116.366 Y141.989 E.05847
G1 X114.985 Y140.618 E.05977
G1 X111.971 Y137.594 E.13119
G1 X111.085 Y135.911 E.05846
G1 X109.162 Y132.095 E.13128
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.085 Y116.049 E.13128
G1 X111.971 Y114.366 E.05845
G1 X116.366 Y109.971 E.19098
G1 X118.049 Y109.085 E.05845
G1 X121.865 Y107.162 E.13128
G1 X128 Y106.213 E.19075
G1 X129.104 Y106.387 E.03435
G1 X134.095 Y107.162 E.15521
G1 X137.911 Y109.085 E.13128
G1 X139.594 Y109.971 E.05845
G1 X143.989 Y114.366 E.19098
M73 P75 R10
G1 X144.875 Y116.049 E.05845
G1 X146.798 Y119.865 E.13128
G1 X147.452 Y124.081 E.13109
G1 X147.776 Y125.941 E.05801
; CHANGE_LAYER
; Z_HEIGHT: 69
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.452 Y127.88 E-.74706
G1 X147.447 Y127.913 E-.01294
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z69
G1 E.8 F2400
G1 F2400
G1 X147.454 Y127.867 E.05828
G1 X146.798 Y132.095 E.13147
G1 X144.869 Y135.922 E.13168
G1 X143.989 Y137.594 E.05807
G1 X142.627 Y138.965 E.05937
G1 X139.594 Y141.989 E.1316
G1 X137.922 Y142.869 E.05806
G1 X134.095 Y144.798 E.13168
G1 X129.867 Y145.454 E.13148
G1 X128 Y145.787 E.05828
G1 X126.093 Y145.454 E.05946
G1 X121.865 Y144.798 E.13148
G1 X118.038 Y142.869 E.13168
G1 X116.366 Y141.989 E.05807
G1 X114.994 Y140.627 E.05938
G1 X111.971 Y137.594 E.13159
G1 X111.091 Y135.922 E.05806
G1 X109.162 Y132.095 E.13168
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.091 Y116.038 E.13168
G1 X111.971 Y114.366 E.05806
G1 X116.366 Y109.971 E.19098
G1 X118.038 Y109.091 E.05806
G1 X121.865 Y107.162 E.13168
G1 X128 Y106.213 E.19075
G1 X129.116 Y106.389 E.03473
G1 X134.095 Y107.162 E.15483
G1 X137.922 Y109.091 E.13168
G1 X139.594 Y109.971 E.05806
G1 X143.989 Y114.366 E.19098
G1 X144.869 Y116.038 E.05806
G1 X146.798 Y119.865 E.13168
G1 X147.454 Y124.093 E.13148
G1 X147.776 Y125.941 E.05762
; CHANGE_LAYER
; Z_HEIGHT: 69.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.454 Y127.867 E-.74225
G1 X147.447 Y127.913 E-.01775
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z69.2
G1 E.8 F2400
G1 F2400
G1 X147.456 Y127.855 E.05789
G1 X146.798 Y132.095 E.13186
G1 X144.863 Y135.933 E.13206
G1 X143.989 Y137.594 E.05769
G1 X142.636 Y138.957 E.059
G1 X139.594 Y141.989 E.13197
G1 X137.933 Y142.863 E.05769
G1 X134.095 Y144.798 E.13206
G1 X129.854 Y145.456 E.13187
G1 X128 Y145.787 E.05788
G1 X126.106 Y145.456 E.05908
G1 X121.865 Y144.798 E.13187
G1 X118.027 Y142.863 E.13206
G1 X116.366 Y141.989 E.05769
G1 X115.003 Y140.636 E.05901
G1 X111.971 Y137.594 E.13196
G1 X111.097 Y135.933 E.05769
G1 X109.162 Y132.095 E.13206
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.097 Y116.027 E.13206
G1 X111.971 Y114.366 E.05768
G1 X116.366 Y109.971 E.19098
G1 X118.027 Y109.097 E.05768
G1 X121.865 Y107.162 E.13206
G1 X128 Y106.213 E.19075
G1 X129.128 Y106.391 E.03511
G1 X134.095 Y107.162 E.15445
G1 X137.933 Y109.097 E.13206
G1 X139.594 Y109.971 E.05768
G1 X143.989 Y114.366 E.19098
G1 X144.863 Y116.027 E.05768
G1 X146.798 Y119.865 E.13206
G1 X147.456 Y124.106 E.13187
G1 X147.776 Y125.941 E.05723
; CHANGE_LAYER
; Z_HEIGHT: 69.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.456 Y127.855 E-.73744
G1 X147.447 Y127.913 E-.02256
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z69.4
G1 E.8 F2400
G1 F2400
G1 X147.458 Y127.842 E.05751
G1 X146.798 Y132.095 E.13225
G1 X144.858 Y135.944 E.13245
G1 X143.989 Y137.594 E.0573
G1 X142.645 Y138.947 E.05858
G1 X139.594 Y141.989 E.13239
G1 X137.944 Y142.858 E.05729
G1 X134.095 Y144.798 E.13245
G1 X129.842 Y145.458 E.13226
G1 X128 Y145.787 E.05749
G1 X126.118 Y145.458 E.05869
G1 X121.865 Y144.798 E.13226
M73 P76 R10
G1 X118.016 Y142.858 E.13245
G1 X116.366 Y141.989 E.0573
G1 X115.013 Y140.645 E.05858
G1 X111.971 Y137.594 E.13239
G1 X111.102 Y135.944 E.05729
G1 X109.162 Y132.095 E.13245
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.102 Y116.016 E.13245
G1 X111.971 Y114.366 E.05729
G1 X116.366 Y109.971 E.19098
G1 X118.016 Y109.102 E.05729
G1 X121.865 Y107.162 E.13245
G1 X128 Y106.213 E.19075
G1 X129.14 Y106.393 E.03548
G1 X134.095 Y107.162 E.15407
G1 X137.944 Y109.102 E.13245
G1 X139.594 Y109.971 E.05729
G1 X143.989 Y114.366 E.19098
G1 X144.858 Y116.016 E.05729
G1 X146.798 Y119.865 E.13245
G1 X147.458 Y124.118 E.13226
G1 X147.776 Y125.941 E.05684
; CHANGE_LAYER
; Z_HEIGHT: 69.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.458 Y127.842 E-.73263
G1 X147.447 Y127.913 E-.02737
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z69.6
G1 E.8 F2400
G1 F2400
G1 X147.46 Y127.829 E.05712
G1 X146.798 Y132.095 E.13264
G1 X144.852 Y135.955 E.13281
G1 X143.989 Y137.594 E.05693
G1 X142.654 Y138.938 E.05821
G1 X139.594 Y141.989 E.13276
G1 X137.955 Y142.852 E.05693
G1 X134.095 Y144.798 E.13281
G1 X129.829 Y145.46 E.13265
G1 X128 Y145.787 E.05711
G1 X126.131 Y145.46 E.0583
G1 X121.865 Y144.798 E.13265
G1 X118.005 Y142.852 E.13281
G1 X116.366 Y141.989 E.05693
G1 X115.021 Y140.653 E.05824
G1 X111.971 Y137.594 E.13273
G1 X111.108 Y135.955 E.05693
G1 X109.162 Y132.095 E.13282
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.108 Y116.005 E.13281
G1 X111.971 Y114.366 E.05692
G1 X116.366 Y109.971 E.19098
G1 X118.005 Y109.108 E.05692
G1 X121.865 Y107.162 E.13281
G1 X128 Y106.213 E.19075
G1 X129.153 Y106.395 E.03586
G1 X134.095 Y107.162 E.15369
G1 X137.955 Y109.108 E.13281
G1 X139.594 Y109.971 E.05692
G1 X143.989 Y114.366 E.19098
G1 X144.852 Y116.005 E.05692
G1 X146.798 Y119.865 E.13281
G1 X147.46 Y124.131 E.13265
G1 X147.776 Y125.941 E.05645
; CHANGE_LAYER
; Z_HEIGHT: 69.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.46 Y127.829 E-.72781
G1 X147.447 Y127.913 E-.03219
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z69.8
G1 E.8 F2400
G1 F2400
G1 X147.462 Y127.817 E.05673
G1 X146.798 Y132.095 E.13303
G1 X144.846 Y135.967 E.13322
G1 X143.989 Y137.594 E.05653
G1 X142.662 Y138.929 E.05783
G1 X139.594 Y141.989 E.13314
G1 X137.967 Y142.846 E.05652
G1 X134.095 Y144.798 E.13322
G1 X129.817 Y145.462 E.13304
G1 X128 Y145.787 E.05672
G1 X126.143 Y145.462 E.05791
G1 X121.865 Y144.798 E.13304
G1 X117.993 Y142.846 E.13322
G1 X116.366 Y141.989 E.05653
G1 X115.03 Y140.662 E.05786
G1 X111.971 Y137.594 E.13311
G1 X111.114 Y135.967 E.05652
G1 X109.162 Y132.095 E.13322
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.114 Y115.993 E.13322
G1 X111.971 Y114.366 E.05652
G1 X116.366 Y109.971 E.19098
G1 X117.993 Y109.114 E.05652
G1 X121.865 Y107.162 E.13322
G1 X128 Y106.213 E.19075
G1 X129.165 Y106.397 E.03624
G1 X134.095 Y107.162 E.15331
G1 X137.967 Y109.114 E.13322
G1 X139.594 Y109.971 E.05652
G1 X143.989 Y114.366 E.19098
G1 X144.846 Y115.993 E.05652
G1 X146.798 Y119.865 E.13322
G1 X147.462 Y124.143 E.13304
G1 X147.776 Y125.941 E.05606
; CHANGE_LAYER
; Z_HEIGHT: 70
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.462 Y127.817 E-.72301
G1 X147.447 Y127.913 E-.03699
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z70
G1 E.8 F2400
G1 F2400
G1 X147.464 Y127.804 E.05634
G1 X146.798 Y132.095 E.13342
G1 X144.84 Y135.978 E.13361
G1 X143.989 Y137.594 E.05613
G1 X142.671 Y138.921 E.05746
G1 X139.594 Y141.989 E.13351
G1 X137.978 Y142.84 E.05613
G1 X134.095 Y144.798 E.13361
G1 X129.804 Y145.464 E.13343
G1 X128 Y145.787 E.05633
G1 X126.156 Y145.464 E.05752
G1 X121.865 Y144.798 E.13342
G1 X117.982 Y142.84 E.13361
G1 X116.366 Y141.989 E.05613
G1 X115.039 Y140.671 E.05746
G1 X111.971 Y137.594 E.13351
G1 X111.12 Y135.978 E.05613
G1 X109.162 Y132.095 E.13361
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.12 Y115.982 E.13361
G1 X111.971 Y114.366 E.05612
G1 X116.366 Y109.971 E.19099
G1 X117.982 Y109.12 E.05612
G1 X121.865 Y107.162 E.13361
G1 X128 Y106.213 E.19075
G1 X129.177 Y106.398 E.03662
G1 X134.095 Y107.162 E.15293
G1 X137.978 Y109.12 E.13361
G1 X139.594 Y109.971 E.05612
G1 X143.989 Y114.366 E.19099
G1 X144.84 Y115.982 E.05612
G1 X146.798 Y119.865 E.13361
G1 X147.464 Y124.156 E.13342
G1 X147.776 Y125.941 E.05568
; CHANGE_LAYER
; Z_HEIGHT: 70.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.464 Y127.804 E-.71819
G1 X147.447 Y127.913 E-.04181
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z70.2
G1 E.8 F2400
G1 F2400
G1 X147.466 Y127.792 E.05595
G1 X146.798 Y132.095 E.13381
G1 X144.835 Y135.989 E.13399
G1 X143.989 Y137.594 E.05576
G1 X142.68 Y138.911 E.05706
G1 X139.594 Y141.989 E.13391
G1 X137.989 Y142.835 E.05575
G1 X134.095 Y144.798 E.13399
G1 X129.792 Y145.466 E.13382
G1 X128 Y145.787 E.05594
G1 X126.168 Y145.466 E.05713
G1 X121.865 Y144.798 E.13381
G1 X117.971 Y142.835 E.13399
G1 X116.366 Y141.989 E.05576
G1 X115.049 Y140.68 E.05706
G1 X111.971 Y137.594 E.13391
G1 X111.125 Y135.989 E.05575
G1 X109.162 Y132.095 E.13399
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.125 Y115.971 E.13399
G1 X111.971 Y114.366 E.05575
G1 X116.366 Y109.971 E.19098
G1 X117.971 Y109.125 E.05575
G1 X121.865 Y107.162 E.13399
G1 X128 Y106.213 E.19075
G1 X129.189 Y106.4 E.037
G1 X134.095 Y107.162 E.15255
G1 X137.989 Y109.125 E.13399
G1 X139.594 Y109.971 E.05575
G1 X143.989 Y114.366 E.19098
G1 X144.835 Y115.971 E.05575
G1 X146.798 Y119.865 E.13399
G1 X147.466 Y124.168 E.13381
G1 X147.776 Y125.941 E.05529
; CHANGE_LAYER
; Z_HEIGHT: 70.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.466 Y127.792 E-.71338
G1 X147.447 Y127.913 E-.04662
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z70.4
G1 E.8 F2400
G1 F2400
G1 X147.468 Y127.779 E.05556
G1 X146.798 Y132.095 E.1342
G1 X144.829 Y136 E.13439
G1 X143.989 Y137.594 E.05536
G1 X142.688 Y138.902 E.05668
G1 X139.594 Y141.989 E.13429
G1 X138 Y142.829 E.05535
G1 X134.095 Y144.798 E.13439
G1 X129.779 Y145.468 E.1342
G1 X128 Y145.787 E.05555
G1 X126.181 Y145.468 E.05674
G1 X121.865 Y144.798 E.1342
G1 X117.96 Y142.829 E.13439
G1 X116.366 Y141.989 E.05536
G1 X115.057 Y140.688 E.05671
G1 X111.971 Y137.594 E.13426
G1 X111.131 Y136 E.05535
G1 X109.162 Y132.095 E.13439
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.131 Y115.96 E.13438
G1 X111.971 Y114.366 E.05535
G1 X116.366 Y109.971 E.19099
G1 X117.96 Y109.131 E.05535
G1 X121.865 Y107.162 E.13438
G1 X128 Y106.213 E.19075
G1 X129.201 Y106.402 E.03738
G1 X134.095 Y107.162 E.15218
G1 X138 Y109.131 E.13439
G1 X139.594 Y109.971 E.05535
G1 X143.989 Y114.366 E.19099
G1 X144.829 Y115.96 E.05535
G1 X146.798 Y119.865 E.13439
G1 X147.468 Y124.181 E.1342
G1 X147.776 Y125.941 E.0549
; CHANGE_LAYER
; Z_HEIGHT: 70.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.468 Y127.779 E-.70856
G1 X147.447 Y127.913 E-.05144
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z70.6
G1 E.8 F2400
G1 F2400
G1 X147.47 Y127.767 E.05517
G1 X146.798 Y132.095 E.13459
G1 X144.823 Y136.011 E.13476
G1 X143.989 Y137.594 E.05498
G1 X142.697 Y138.893 E.0563
G1 X139.594 Y141.989 E.13467
G1 X138.011 Y142.823 E.05497
G1 X134.095 Y144.798 E.13476
G1 X129.767 Y145.47 E.1346
G1 X128 Y145.787 E.05516
G1 X126.193 Y145.47 E.05635
G1 X121.865 Y144.798 E.13459
G1 X117.949 Y142.823 E.13476
G1 X116.366 Y141.989 E.05498
G1 X115.067 Y140.697 E.0563
G1 X111.971 Y137.594 E.13467
G1 X111.137 Y136.011 E.05497
G1 X109.162 Y132.095 E.13477
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.137 Y115.949 E.13476
G1 X111.971 Y114.366 E.05497
G1 X116.366 Y109.971 E.19099
G1 X117.949 Y109.137 E.05497
G1 X121.865 Y107.162 E.13476
G1 X128 Y106.213 E.19075
G1 X129.213 Y106.404 E.03776
G1 X134.095 Y107.162 E.1518
G1 X138.011 Y109.137 E.13476
G1 X139.594 Y109.971 E.05497
G1 X143.989 Y114.366 E.19099
G1 X144.823 Y115.949 E.05497
G1 X146.798 Y119.865 E.13476
G1 X147.47 Y124.193 E.13459
M73 P77 R10
G1 X147.776 Y125.941 E.05451
; CHANGE_LAYER
; Z_HEIGHT: 70.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.47 Y127.767 E-.70375
G1 X147.447 Y127.913 E-.05625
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z70.8
G1 E.8 F2400
G1 F2400
G1 X147.471 Y127.754 E.05478
G1 X146.798 Y132.095 E.13497
G1 X144.817 Y136.023 E.13515
G1 X143.989 Y137.594 E.05459
G1 X142.705 Y138.884 E.05592
G1 X139.594 Y141.989 E.13506
G1 X138.023 Y142.817 E.05459
G1 X134.095 Y144.798 E.13515
G1 X129.754 Y145.472 E.13499
G1 X128 Y145.787 E.05477
G1 X126.206 Y145.472 E.05596
G1 X121.865 Y144.798 E.13498
G1 X117.937 Y142.817 E.13515
G1 X116.366 Y141.989 E.05459
G1 X115.075 Y140.705 E.05594
G1 X111.971 Y137.594 E.13503
G1 X111.143 Y136.023 E.05459
G1 X109.162 Y132.095 E.13515
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.143 Y115.937 E.13515
G1 X111.971 Y114.366 E.05458
G1 X116.366 Y109.971 E.19099
G1 X117.937 Y109.143 E.05458
G1 X121.865 Y107.162 E.13515
G1 X128 Y106.213 E.19075
G1 X129.226 Y106.406 E.03814
G1 X134.095 Y107.162 E.15142
G1 X138.023 Y109.143 E.13515
G1 X139.594 Y109.971 E.05458
G1 X143.989 Y114.366 E.19099
G1 X144.817 Y115.937 E.05458
G1 X146.798 Y119.865 E.13515
G1 X147.471 Y124.206 E.13498
G1 X147.776 Y125.941 E.05412
; CHANGE_LAYER
; Z_HEIGHT: 71
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.471 Y127.754 E-.69894
G1 X147.447 Y127.913 E-.06106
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z71
G1 E.8 F2400
G1 F2400
G1 X147.473 Y127.742 E.05439
G1 X146.798 Y132.095 E.13536
G1 X144.812 Y136.034 E.13554
G1 X143.989 Y137.594 E.05421
G1 X142.714 Y138.875 E.05554
G1 X139.594 Y141.989 E.13544
G1 X138.034 Y142.812 E.0542
G1 X134.095 Y144.798 E.13554
G1 X129.742 Y145.473 E.13537
G1 X128 Y145.787 E.05439
G1 X126.218 Y145.473 E.05557
G1 X121.865 Y144.798 E.13537
G1 X117.926 Y142.812 E.13554
G1 X116.366 Y141.989 E.05421
G1 X115.084 Y140.714 E.05556
G1 X111.971 Y137.594 E.13542
G1 X111.148 Y136.034 E.0542
G1 X109.162 Y132.095 E.13554
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.148 Y115.926 E.13554
G1 X111.971 Y114.366 E.0542
G1 X116.366 Y109.971 E.19099
G1 X117.926 Y109.148 E.0542
G1 X121.865 Y107.162 E.13554
G1 X128 Y106.213 E.19075
G1 X129.238 Y106.408 E.03852
G1 X134.095 Y107.162 E.15104
G1 X138.034 Y109.148 E.13554
G1 X139.594 Y109.971 E.0542
G1 X143.989 Y114.366 E.19099
G1 X144.812 Y115.926 E.0542
G1 X146.798 Y119.865 E.13554
G1 X147.473 Y124.218 E.13537
G1 X147.776 Y125.941 E.05373
; CHANGE_LAYER
; Z_HEIGHT: 71.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.473 Y127.742 E-.69413
G1 X147.447 Y127.913 E-.06587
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z71.2
G1 E.8 F2400
G1 F2400
G1 X147.475 Y127.729 E.054
G1 X146.798 Y132.095 E.13575
G1 X144.806 Y136.045 E.13594
G1 X143.989 Y137.594 E.0538
G1 X142.723 Y138.867 E.05516
G1 X139.594 Y141.989 E.13582
G1 X138.045 Y142.806 E.0538
G1 X134.095 Y144.798 E.13594
G1 X129.729 Y145.475 E.13576
G1 X128 Y145.787 E.05399
G1 X126.231 Y145.475 E.05519
G1 X121.865 Y144.798 E.13576
G1 X117.915 Y142.806 E.13594
G1 X116.366 Y141.989 E.0538
G1 X115.093 Y140.722 E.05518
G1 X111.971 Y137.594 E.1358
G1 X111.154 Y136.045 E.0538
G1 X109.162 Y132.095 E.13594
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.154 Y115.915 E.13594
G1 X111.971 Y114.366 E.05379
G1 X116.366 Y109.971 E.19099
G1 X117.915 Y109.154 E.05379
G1 X121.865 Y107.162 E.13594
G1 X128 Y106.213 E.19075
G1 X129.25 Y106.41 E.03889
G1 X134.095 Y107.162 E.15066
G1 X138.045 Y109.154 E.13594
G1 X139.594 Y109.971 E.05379
G1 X143.989 Y114.366 E.19099
G1 X144.806 Y115.915 E.05379
G1 X146.798 Y119.865 E.13594
G1 X147.475 Y124.231 E.13576
G1 X147.776 Y125.941 E.05334
; CHANGE_LAYER
; Z_HEIGHT: 71.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.475 Y127.729 E-.68931
G1 X147.447 Y127.913 E-.07069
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z71.4
G1 E.8 F2400
G1 F2400
G1 X147.477 Y127.717 E.05362
G1 X146.798 Y132.095 E.13614
G1 X144.8 Y136.056 E.13632
G1 X143.989 Y137.594 E.05342
G1 X142.731 Y138.858 E.05477
G1 X139.594 Y141.989 E.13621
G1 X138.056 Y142.8 E.05342
G1 X134.095 Y144.798 E.13632
G1 X129.716 Y145.477 E.13615
G1 X128 Y145.787 E.0536
G1 X126.243 Y145.477 E.0548
G1 X121.865 Y144.798 E.13615
G1 X117.904 Y142.8 E.13632
G1 X116.366 Y141.989 E.05342
G1 X115.102 Y140.731 E.05479
G1 X111.971 Y137.594 E.13618
G1 X111.16 Y136.056 E.05342
G1 X109.162 Y132.095 E.13632
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.16 Y115.904 E.13632
G1 X111.971 Y114.366 E.05342
G1 X116.366 Y109.971 E.19099
G1 X117.904 Y109.16 E.05342
G1 X121.865 Y107.162 E.13632
G1 X128 Y106.213 E.19075
G1 X129.262 Y106.412 E.03927
G1 X134.095 Y107.162 E.15028
G1 X138.056 Y109.16 E.13632
G1 X139.594 Y109.971 E.05342
G1 X143.989 Y114.366 E.19099
G1 X144.8 Y115.904 E.05342
G1 X146.798 Y119.865 E.13632
G1 X147.477 Y124.243 E.13615
G1 X147.776 Y125.941 E.05295
; CHANGE_LAYER
; Z_HEIGHT: 71.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.477 Y127.717 E-.6845
G1 X147.447 Y127.913 E-.0755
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z71.6
G1 E.8 F2400
G1 F2400
G1 X147.479 Y127.704 E.05323
G1 X146.798 Y132.095 E.13653
G1 X144.794 Y136.067 E.1367
G1 X143.989 Y137.594 E.05304
G1 X142.74 Y138.849 E.05439
G1 X139.594 Y141.989 E.13659
G1 X138.067 Y142.794 E.05304
G1 X134.095 Y144.798 E.1367
G1 X129.704 Y145.479 E.13654
G1 X128 Y145.787 E.05322
G1 X126.256 Y145.479 E.05441
G1 X121.865 Y144.798 E.13654
G1 X117.893 Y142.794 E.1367
G1 X116.366 Y141.989 E.05304
G1 X115.111 Y140.74 E.05439
G1 X111.971 Y137.594 E.13659
G1 X111.166 Y136.067 E.05304
G1 X109.162 Y132.095 E.1367
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.166 Y115.893 E.1367
G1 X111.971 Y114.366 E.05304
G1 X116.366 Y109.971 E.19099
G1 X117.893 Y109.166 E.05304
G1 X121.865 Y107.162 E.1367
G1 X128 Y106.213 E.19075
G1 X129.274 Y106.414 E.03965
G1 X134.095 Y107.162 E.1499
G1 X138.067 Y109.166 E.1367
G1 X139.594 Y109.971 E.05304
G1 X143.989 Y114.366 E.19099
G1 X144.794 Y115.893 E.05304
G1 X146.798 Y119.865 E.1367
G1 X147.479 Y124.256 E.13654
G1 X147.776 Y125.94 E.05256
; CHANGE_LAYER
; Z_HEIGHT: 71.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.479 Y127.704 E-.67969
G1 X147.447 Y127.913 E-.08031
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z71.8
G1 E.8 F2400
G1 F2400
G1 X147.481 Y127.692 E.05284
G1 X146.798 Y132.095 E.13692
G1 X144.789 Y136.079 E.13709
G1 X143.989 Y137.594 E.05265
G1 X142.749 Y138.84 E.05401
G1 X139.594 Y141.989 E.13697
G1 X138.079 Y142.789 E.05264
G1 X134.095 Y144.798 E.13709
G1 X129.691 Y145.481 E.13693
G1 X128 Y145.787 E.05283
G1 X126.268 Y145.481 E.05402
G1 X121.865 Y144.798 E.13692
G1 X117.881 Y142.789 E.13709
G1 X116.366 Y141.989 E.05265
G1 X115.12 Y140.748 E.05403
G1 X111.971 Y137.594 E.13695
G1 X111.171 Y136.079 E.05264
G1 X109.162 Y132.095 E.1371
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.171 Y115.881 E.13709
G1 X111.971 Y114.366 E.05264
M73 P77 R9
G1 X116.366 Y109.971 E.19099
G1 X117.881 Y109.171 E.05264
G1 X121.865 Y107.162 E.13709
G1 X128 Y106.213 E.19075
G1 X129.287 Y106.416 E.04003
G1 X134.095 Y107.162 E.14952
G1 X138.079 Y109.171 E.13709
G1 X139.594 Y109.971 E.05264
G1 X143.989 Y114.366 E.19099
G1 X144.789 Y115.881 E.05264
G1 X146.798 Y119.865 E.13709
G1 X147.481 Y124.268 E.13692
G1 X147.776 Y125.941 E.05217
; CHANGE_LAYER
; Z_HEIGHT: 72
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.481 Y127.692 E-.67487
G1 X147.447 Y127.913 E-.08513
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z72
G1 E.8 F2400
G1 F2400
G1 X147.483 Y127.679 E.05245
G1 X146.798 Y132.095 E.13731
G1 X144.783 Y136.09 E.13748
G1 X143.989 Y137.594 E.05226
G1 X142.757 Y138.831 E.05364
G1 X139.594 Y141.989 E.13734
G1 X138.09 Y142.783 E.05226
G1 X134.095 Y144.798 E.13748
G1 X129.679 Y145.483 E.13732
G1 X128 Y145.787 E.05244
G1 X126.281 Y145.483 E.05363
G1 X121.865 Y144.798 E.13731
G1 X117.87 Y142.783 E.13748
G1 X116.366 Y141.989 E.05226
G1 X115.129 Y140.757 E.05364
G1 X111.971 Y137.594 E.13734
G1 X111.177 Y136.09 E.05226
G1 X109.162 Y132.095 E.13748
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.177 Y115.87 E.13748
G1 X111.971 Y114.366 E.05226
G1 X116.366 Y109.971 E.19099
M73 P78 R9
G1 X117.87 Y109.177 E.05226
G1 X121.865 Y107.162 E.13748
G1 X128 Y106.213 E.19075
G1 X129.299 Y106.418 E.04041
G1 X134.095 Y107.162 E.14914
G1 X138.09 Y109.177 E.13748
G1 X139.594 Y109.971 E.05226
G1 X143.989 Y114.366 E.19099
G1 X144.783 Y115.87 E.05226
G1 X146.798 Y119.865 E.13748
G1 X147.483 Y124.281 E.13731
G1 X147.776 Y125.94 E.05178
; CHANGE_LAYER
; Z_HEIGHT: 72.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.483 Y127.679 E-.67007
G1 X147.447 Y127.913 E-.08993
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z72.2
G1 E.8 F2400
G1 F2400
G1 X147.485 Y127.667 E.05206
G1 X146.798 Y132.095 E.1377
G1 X144.777 Y136.102 E.13788
G1 X143.989 Y137.594 E.05186
G1 X142.766 Y138.822 E.05324
G1 X139.594 Y141.989 E.13774
G1 X138.102 Y142.777 E.05186
G1 X134.095 Y144.798 E.13788
G1 X129.666 Y145.485 E.13771
G1 X128 Y145.787 E.05205
G1 X126.293 Y145.485 E.05324
G1 X121.865 Y144.798 E.1377
G1 X117.858 Y142.777 E.13788
G1 X116.366 Y141.989 E.05186
G1 X115.138 Y140.766 E.05324
G1 X111.971 Y137.594 E.13774
G1 X111.183 Y136.102 E.05186
G1 X109.162 Y132.095 E.13788
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.183 Y115.858 E.13788
G1 X111.971 Y114.366 E.05185
G1 X116.366 Y109.971 E.19099
G1 X117.858 Y109.183 E.05185
G1 X121.865 Y107.162 E.13788
G1 X128 Y106.213 E.19075
G1 X129.311 Y106.42 E.04079
G1 X134.095 Y107.162 E.14877
G1 X138.102 Y109.183 E.13788
G1 X139.594 Y109.971 E.05185
G1 X143.989 Y114.366 E.19099
G1 X144.777 Y115.858 E.05185
G1 X146.798 Y119.865 E.13788
G1 X147.485 Y124.293 E.1377
G1 X147.776 Y125.94 E.0514
; CHANGE_LAYER
; Z_HEIGHT: 72.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.485 Y127.667 E-.66525
G1 X147.447 Y127.913 E-.09475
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z72.4
G1 E.8 F2400
G1 F2400
G1 X147.487 Y127.654 E.05167
G1 X146.798 Y132.095 E.13809
G1 X144.771 Y136.112 E.13825
G1 X143.989 Y137.594 E.05149
G1 X142.775 Y138.813 E.05286
G1 X139.594 Y141.989 E.13812
G1 X138.112 Y142.771 E.05149
G1 X134.095 Y144.798 E.13825
G1 X129.654 Y145.487 E.1381
G1 X128 Y145.787 E.05166
G1 X126.306 Y145.487 E.05285
G1 X121.865 Y144.798 E.13809
G1 X117.848 Y142.771 E.13825
G1 X116.366 Y141.989 E.05149
G1 X115.147 Y140.774 E.05288
G1 X111.971 Y137.594 E.1381
G1 X111.189 Y136.112 E.05149
G1 X109.162 Y132.095 E.13825
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.189 Y115.848 E.13825
G1 X111.971 Y114.366 E.05149
G1 X116.366 Y109.971 E.19099
G1 X117.848 Y109.189 E.05149
G1 X121.865 Y107.162 E.13825
G1 X128 Y106.213 E.19075
G1 X129.323 Y106.422 E.04117
G1 X134.095 Y107.162 E.14839
G1 X138.112 Y109.189 E.13825
G1 X139.594 Y109.971 E.05149
G1 X143.989 Y114.366 E.19099
G1 X144.771 Y115.848 E.05149
G1 X146.798 Y119.865 E.13825
G1 X147.487 Y124.306 E.13809
G1 X147.776 Y125.94 E.05101
; CHANGE_LAYER
; Z_HEIGHT: 72.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.487 Y127.654 E-.66044
G1 X147.447 Y127.913 E-.09956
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z72.6
G1 E.8 F2400
G1 F2400
G1 X147.489 Y127.642 E.05128
G1 X146.798 Y132.095 E.13848
G1 X144.765 Y136.123 E.13864
G1 X143.989 Y137.594 E.0511
G1 X142.784 Y138.803 E.05247
G1 X139.594 Y141.989 E.13852
G1 X138.123 Y142.765 E.0511
G1 X134.095 Y144.798 E.13864
G1 X129.641 Y145.489 E.13849
G1 X128 Y145.787 E.05127
G1 X126.318 Y145.489 E.05246
G1 X121.865 Y144.798 E.13848
G1 X117.837 Y142.765 E.13864
G1 X116.366 Y141.989 E.0511
G1 X115.156 Y140.783 E.05248
G1 X111.971 Y137.594 E.1385
G1 X111.195 Y136.123 E.0511
G1 X109.162 Y132.095 E.13864
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.195 Y115.837 E.13864
G1 X111.971 Y114.366 E.05109
G1 X116.366 Y109.971 E.19099
G1 X117.837 Y109.195 E.05109
G1 X121.865 Y107.162 E.13864
G1 X128 Y106.213 E.19075
G1 X129.335 Y106.423 E.04155
G1 X134.095 Y107.162 E.14801
G1 X138.123 Y109.195 E.13864
G1 X139.594 Y109.971 E.05109
G1 X143.989 Y114.366 E.19099
G1 X144.765 Y115.837 E.05109
G1 X146.798 Y119.865 E.13864
G1 X147.489 Y124.318 E.13848
G1 X147.776 Y125.941 E.05062
; CHANGE_LAYER
; Z_HEIGHT: 72.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.489 Y127.642 E-.65562
G1 X147.447 Y127.913 E-.10438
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z72.8
G1 E.8 F2400
G1 F2400
G1 X147.491 Y127.629 E.05089
G1 X146.798 Y132.095 E.13887
G1 X144.76 Y136.135 E.13903
G1 X143.989 Y137.594 E.05071
G1 X142.792 Y138.794 E.05208
G1 X139.594 Y141.989 E.1389
G1 X138.135 Y142.76 E.0507
G1 X134.095 Y144.798 E.13903
G1 X129.629 Y145.491 E.13888
G1 X128 Y145.787 E.05088
G1 X126.331 Y145.491 E.05207
G1 X121.865 Y144.798 E.13887
G1 X117.825 Y142.76 E.13903
G1 X116.366 Y141.989 E.05071
G1 X115.165 Y140.792 E.0521
G1 X111.971 Y137.594 E.13889
G1 X111.2 Y136.135 E.0507
G1 X109.162 Y132.095 E.13904
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.2 Y115.825 E.13903
G1 X111.971 Y114.366 E.0507
G1 X116.366 Y109.971 E.19099
G1 X117.825 Y109.2 E.0507
G1 X121.865 Y107.162 E.13903
G1 X128 Y106.213 E.19075
G1 X129.347 Y106.425 E.04193
G1 X134.095 Y107.162 E.14763
G1 X138.135 Y109.2 E.13903
G1 X139.594 Y109.971 E.0507
G1 X143.989 Y114.366 E.19099
G1 X144.76 Y115.825 E.0507
G1 X146.798 Y119.865 E.13903
G1 X147.491 Y124.331 E.13887
G1 X147.776 Y125.94 E.05023
; CHANGE_LAYER
; Z_HEIGHT: 73
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.491 Y127.629 E-.65081
G1 X147.447 Y127.913 E-.10919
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z73
G1 E.8 F2400
G1 F2400
G1 X147.493 Y127.617 E.0505
G1 X146.798 Y132.095 E.13925
G1 X144.754 Y136.146 E.13942
G1 X143.989 Y137.594 E.05032
G1 X142.801 Y138.786 E.05172
G1 X139.594 Y141.989 E.13927
G1 X138.146 Y142.754 E.05031
G1 X134.095 Y144.798 E.13942
G1 X129.616 Y145.493 E.13926
G1 X128 Y145.787 E.0505
G1 X126.343 Y145.493 E.05168
G1 X121.865 Y144.798 E.13926
G1 X117.814 Y142.754 E.13942
G1 X116.366 Y141.989 E.05032
G1 X115.174 Y140.801 E.05172
G1 X111.971 Y137.594 E.13927
G1 X111.206 Y136.146 E.05031
G1 X109.162 Y132.095 E.13942
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.206 Y115.814 E.13942
G1 X111.971 Y114.366 E.05031
G1 X116.366 Y109.971 E.19099
G1 X117.814 Y109.206 E.05031
G1 X121.865 Y107.162 E.13942
G1 X128 Y106.213 E.19075
G1 X129.36 Y106.427 E.0423
G1 X134.095 Y107.162 E.14725
G1 X138.146 Y109.206 E.13942
G1 X139.594 Y109.971 E.05031
G1 X143.989 Y114.366 E.19099
G1 X144.754 Y115.814 E.05031
G1 X146.798 Y119.865 E.13942
G1 X147.493 Y124.343 E.13926
G1 X147.776 Y125.94 E.04984
; CHANGE_LAYER
; Z_HEIGHT: 73.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.493 Y127.617 E-.646
G1 X147.447 Y127.913 E-.114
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z73.2
G1 E.8 F2400
G1 F2400
G1 X147.495 Y127.604 E.05011
G1 X146.798 Y132.095 E.13964
G1 X144.748 Y136.157 E.13982
G1 X143.989 Y137.594 E.04992
G1 X142.81 Y138.777 E.05132
G1 X139.594 Y141.989 E.13967
G1 X138.157 Y142.748 E.04992
G1 X134.095 Y144.798 E.13982
G1 X129.604 Y145.495 E.13966
G1 X128 Y145.787 E.0501
G1 X126.356 Y145.495 E.05129
G1 X121.865 Y144.798 E.13965
G1 X117.803 Y142.748 E.13982
G1 X116.366 Y141.989 E.04992
G1 X115.183 Y140.809 E.05133
G1 X111.971 Y137.594 E.13966
G1 X111.212 Y136.157 E.04992
G1 X109.162 Y132.095 E.13982
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.212 Y115.803 E.13981
G1 X111.971 Y114.366 E.04992
G1 X116.366 Y109.971 E.19099
G1 X117.803 Y109.212 E.04992
G1 X121.865 Y107.162 E.13981
G1 X128 Y106.213 E.19075
G1 X129.372 Y106.429 E.04268
G1 X134.095 Y107.162 E.14687
G1 X138.157 Y109.212 E.13982
G1 X139.594 Y109.971 E.04992
G1 X143.989 Y114.366 E.19099
G1 X144.748 Y115.803 E.04992
G1 X146.798 Y119.865 E.13982
G1 X147.495 Y124.356 E.13965
G1 X147.776 Y125.941 E.04945
; CHANGE_LAYER
; Z_HEIGHT: 73.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.495 Y127.604 E-.64118
G1 X147.447 Y127.913 E-.11882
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z73.4
G1 E.8 F2400
G1 F2400
G1 X147.497 Y127.592 E.04973
G1 X146.798 Y132.095 E.14003
G1 X144.743 Y136.168 E.14018
G1 X143.989 Y137.594 E.04956
G1 X142.818 Y138.768 E.05095
G1 X139.594 Y141.989 E.14004
G1 X138.168 Y142.743 E.04956
G1 X134.095 Y144.798 E.14018
M73 P79 R9
G1 X129.591 Y145.497 E.14005
G1 X128 Y145.787 E.04971
G1 X126.368 Y145.497 E.0509
G1 X121.865 Y144.798 E.14004
G1 X117.792 Y142.743 E.14018
G1 X116.366 Y141.989 E.04956
G1 X115.192 Y140.818 E.05096
G1 X111.971 Y137.594 E.14003
G1 X111.217 Y136.168 E.04956
G1 X109.162 Y132.095 E.14018
G1 X108.213 Y126 E.18955
G1 X109.162 Y119.865 E.19076
G1 X111.217 Y115.792 E.14018
G1 X111.971 Y114.366 E.04955
G1 X116.366 Y109.971 E.19099
G1 X117.792 Y109.217 E.04955
G1 X121.865 Y107.162 E.14018
G1 X128 Y106.213 E.19075
G1 X129.384 Y106.431 E.04306
G1 X134.095 Y107.162 E.14649
G1 X138.168 Y109.217 E.14018
G1 X139.594 Y109.971 E.04955
G1 X143.989 Y114.366 E.19099
G1 X144.743 Y115.792 E.04955
G1 X146.798 Y119.865 E.14018
G1 X147.497 Y124.368 E.14004
G1 X147.776 Y125.94 E.04906
; CHANGE_LAYER
; Z_HEIGHT: 73.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.497 Y127.592 E-.63637
G1 X147.447 Y127.913 E-.12363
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z73.6
G1 E.8 F2400
G1 F2400
G1 X147.498 Y127.579 E.04934
G1 X146.798 Y132.095 E.14042
G1 X144.737 Y136.179 E.14057
G1 X143.989 Y137.594 E.04916
G1 X142.827 Y138.759 E.05057
G1 X139.594 Y141.989 E.14042
G1 X138.179 Y142.737 E.04916
G1 X134.095 Y144.798 E.14057
G1 X129.579 Y145.498 E.14043
G1 X128 Y145.787 E.04933
G1 X126.381 Y145.498 E.05052
G1 X121.865 Y144.798 E.14043
G1 X117.78 Y142.737 E.14058
G1 X116.366 Y141.989 E.04915
G1 X115.201 Y140.827 E.05057
G1 X111.971 Y137.594 E.14042
G1 X111.223 Y136.179 E.04916
G1 X109.162 Y132.095 E.14058
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.223 Y115.781 E.14057
G1 X111.971 Y114.366 E.04916
G1 X116.366 Y109.971 E.19099
G1 X117.781 Y109.223 E.04916
G1 X121.865 Y107.162 E.14057
G1 X128 Y106.213 E.19075
G1 X129.396 Y106.433 E.04344
G1 X134.095 Y107.162 E.14611
G1 X138.18 Y109.223 E.14058
G1 X139.594 Y109.971 E.04915
G1 X143.989 Y114.366 E.19099
G1 X144.737 Y115.781 E.04916
G1 X146.798 Y119.865 E.14057
G1 X147.498 Y124.381 E.14043
G1 X147.776 Y125.94 E.04867
; CHANGE_LAYER
; Z_HEIGHT: 73.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.498 Y127.579 E-.63157
G1 X147.447 Y127.913 E-.12843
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z73.8
G1 E.8 F2400
G1 F2400
G1 X147.5 Y127.567 E.04895
G1 X146.798 Y132.095 E.14081
G1 X144.731 Y136.191 E.14097
G1 X143.989 Y137.594 E.04877
G1 X142.835 Y138.75 E.05019
G1 X139.594 Y141.989 E.1408
G1 X138.191 Y142.731 E.04877
G1 X134.095 Y144.798 E.14097
G1 X129.566 Y145.5 E.14082
G1 X128 Y145.787 E.04894
G1 X126.394 Y145.5 E.05013
G1 X121.865 Y144.798 E.14081
G1 X117.769 Y142.731 E.14097
G1 X116.366 Y141.989 E.04877
G1 X115.21 Y140.835 E.0502
G1 X111.971 Y137.594 E.14079
G1 X111.229 Y136.191 E.04877
G1 X109.162 Y132.095 E.14097
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.229 Y115.769 E.14097
G1 X111.971 Y114.366 E.04877
G1 X116.366 Y109.971 E.19099
G1 X117.769 Y109.229 E.04877
G1 X121.865 Y107.162 E.14097
G1 X128 Y106.213 E.19075
G1 X129.408 Y106.435 E.04382
G1 X134.095 Y107.162 E.14573
G1 X138.191 Y109.229 E.14097
G1 X139.594 Y109.971 E.04877
G1 X143.989 Y114.366 E.19099
G1 X144.731 Y115.769 E.04877
G1 X146.798 Y119.865 E.14097
G1 X147.5 Y124.394 E.14081
G1 X147.776 Y125.94 E.04828
; CHANGE_LAYER
; Z_HEIGHT: 74
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.5 Y127.567 E-.62674
G1 X147.447 Y127.913 E-.13326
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z74
G1 E.8 F2400
G1 F2400
G1 X147.502 Y127.554 E.04856
G1 X146.798 Y132.095 E.1412
G1 X144.725 Y136.202 E.14135
G1 X143.989 Y137.594 E.04838
G1 X142.844 Y138.741 E.04981
G1 X139.594 Y141.989 E.14119
G1 X138.202 Y142.725 E.04838
G1 X134.095 Y144.798 E.14135
G1 X129.554 Y145.502 E.14121
G1 X128 Y145.787 E.04855
G1 X126.406 Y145.502 E.04974
G1 X121.865 Y144.798 E.1412
G1 X117.758 Y142.725 E.14135
G1 X116.366 Y141.989 E.04838
G1 X115.219 Y140.844 E.04981
G1 X111.971 Y137.594 E.14118
G1 X111.235 Y136.202 E.04838
G1 X109.162 Y132.095 E.14136
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.235 Y115.758 E.14135
G1 X111.971 Y114.366 E.04838
G1 X116.366 Y109.971 E.191
G1 X117.758 Y109.235 E.04838
G1 X121.865 Y107.162 E.14135
G1 X128 Y106.213 E.19075
G1 X129.42 Y106.437 E.0442
G1 X134.095 Y107.162 E.14535
G1 X138.202 Y109.235 E.14135
G1 X139.594 Y109.971 E.04838
G1 X143.989 Y114.366 E.191
G1 X144.725 Y115.758 E.04838
G1 X146.798 Y119.865 E.14135
G1 X147.502 Y124.406 E.1412
G1 X147.776 Y125.94 E.04789
; CHANGE_LAYER
; Z_HEIGHT: 74.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.502 Y127.554 E-.62193
G1 X147.447 Y127.913 E-.13807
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z74.2
G1 E.8 F2400
G1 F2400
G1 X147.504 Y127.542 E.04817
G1 X146.798 Y132.095 E.14159
G1 X144.719 Y136.213 E.14175
G1 X143.989 Y137.594 E.04799
G1 X142.852 Y138.732 E.04942
G1 X139.594 Y141.989 E.14157
G1 X138.213 Y142.719 E.04799
G1 X134.095 Y144.798 E.14175
G1 X129.541 Y145.504 E.1416
G1 X128 Y145.787 E.04816
G1 X126.419 Y145.504 E.04935
G1 X121.865 Y144.798 E.14159
G1 X117.747 Y142.719 E.14175
G1 X116.366 Y141.989 E.04799
G1 X115.228 Y140.852 E.04943
G1 X111.971 Y137.594 E.14156
G1 X111.241 Y136.213 E.04799
G1 X109.162 Y132.095 E.14175
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.241 Y115.747 E.14175
G1 X111.971 Y114.366 E.04798
G1 X116.366 Y109.971 E.191
G1 X117.747 Y109.241 E.04798
G1 X121.865 Y107.162 E.14175
G1 X128 Y106.213 E.19075
G1 X129.433 Y106.439 E.04458
G1 X134.095 Y107.162 E.14498
G1 X138.213 Y109.241 E.14175
G1 X139.594 Y109.971 E.04798
G1 X143.989 Y114.366 E.191
G1 X144.719 Y115.747 E.04798
G1 X146.798 Y119.865 E.14175
G1 X147.504 Y124.419 E.14159
G1 X147.776 Y125.94 E.0475
; CHANGE_LAYER
; Z_HEIGHT: 74.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.504 Y127.542 E-.61712
G1 X147.447 Y127.913 E-.14288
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z74.4
G1 E.8 F2400
G1 F2400
G1 X147.506 Y127.529 E.04778
G1 X146.798 Y132.095 E.14198
G1 X144.714 Y136.224 E.14213
G1 X143.989 Y137.594 E.04761
G1 X142.861 Y138.723 E.04903
G1 X139.594 Y141.989 E.14196
G1 X138.224 Y142.714 E.04761
G1 X134.095 Y144.798 E.14213
G1 X129.529 Y145.506 E.14199
G1 X128 Y145.787 E.04777
G1 X126.431 Y145.506 E.04896
G1 X121.865 Y144.798 E.14198
G1 X117.736 Y142.714 E.14213
G1 X116.366 Y141.989 E.04761
G1 X115.237 Y140.861 E.04903
G1 X111.971 Y137.594 E.14196
G1 X111.246 Y136.224 E.04761
G1 X109.162 Y132.095 E.14213
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.246 Y115.736 E.14213
G1 X111.971 Y114.366 E.0476
G1 X116.366 Y109.971 E.191
G1 X117.736 Y109.246 E.0476
G1 X121.865 Y107.162 E.14213
G1 X128 Y106.213 E.19075
G1 X129.445 Y106.441 E.04496
G1 X134.095 Y107.162 E.1446
G1 X138.224 Y109.246 E.14213
G1 X139.594 Y109.971 E.0476
G1 X143.989 Y114.366 E.191
G1 X144.714 Y115.736 E.0476
G1 X146.798 Y119.865 E.14213
G1 X147.506 Y124.431 E.14198
G1 X147.776 Y125.94 E.04711
; CHANGE_LAYER
; Z_HEIGHT: 74.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.506 Y127.529 E-.61229
G1 X147.447 Y127.913 E-.14771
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z74.6
G1 E.8 F2400
G1 F2400
G1 X147.508 Y127.516 E.04739
G1 X146.798 Y132.095 E.14237
G1 X144.708 Y136.236 E.14252
G1 X143.989 Y137.594 E.04721
G1 X142.87 Y138.714 E.04865
G1 X139.594 Y141.989 E.14235
G1 X138.236 Y142.708 E.04721
G1 X134.095 Y144.798 E.14252
G1 X129.516 Y145.508 E.14238
G1 X128 Y145.787 E.04738
G1 X126.444 Y145.508 E.04857
G1 X121.865 Y144.798 E.14237
G1 X117.724 Y142.708 E.14251
G1 X116.366 Y141.989 E.04722
G1 X115.246 Y140.87 E.04865
G1 X111.971 Y137.594 E.14235
G1 X111.252 Y136.236 E.04721
G1 X109.162 Y132.095 E.14252
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.252 Y115.725 E.1425
G1 X111.971 Y114.366 E.04723
G1 X116.366 Y109.971 E.191
G1 X117.724 Y109.252 E.04722
G1 X121.865 Y107.162 E.14251
G1 X128 Y106.213 E.19075
G1 X129.457 Y106.443 E.04534
G1 X134.095 Y107.162 E.14422
G1 X138.236 Y109.252 E.14252
G1 X139.594 Y109.971 E.04721
G1 X143.989 Y114.366 E.191
M73 P80 R9
G1 X144.708 Y115.725 E.04723
G1 X146.798 Y119.865 E.14251
G1 X147.508 Y124.444 E.14237
G1 X147.776 Y125.94 E.04673
; CHANGE_LAYER
; Z_HEIGHT: 74.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.508 Y127.516 E-.60748
G1 X147.447 Y127.913 E-.15252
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z74.8
G1 E.8 F2400
G1 F2400
G1 X147.51 Y127.504 E.047
G1 X146.798 Y132.095 E.14276
G1 X144.702 Y136.247 E.14291
G1 X143.989 Y137.594 E.04682
G1 X142.879 Y138.705 E.04827
G1 X139.594 Y141.989 E.14273
G1 X138.247 Y142.702 E.04682
G1 X134.095 Y144.798 E.14291
G1 X129.504 Y145.51 E.14277
M73 P80 R8
G1 X128 Y145.787 E.04699
G1 X126.456 Y145.51 E.04818
G1 X121.865 Y144.798 E.14276
G1 X117.713 Y142.702 E.14291
G1 X116.366 Y141.989 E.04682
G1 X115.255 Y140.879 E.04827
G1 X111.971 Y137.594 E.14273
G1 X111.258 Y136.247 E.04682
G1 X109.162 Y132.095 E.14291
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.258 Y115.713 E.14291
G1 X111.971 Y114.366 E.04682
G1 X116.366 Y109.971 E.191
G1 X117.713 Y109.258 E.04682
G1 X121.865 Y107.162 E.14291
G1 X128 Y106.213 E.19075
G1 X129.469 Y106.445 E.04571
G1 X134.095 Y107.162 E.14384
G1 X138.247 Y109.258 E.14291
G1 X139.594 Y109.971 E.04682
G1 X143.989 Y114.366 E.191
G1 X144.702 Y115.713 E.04682
G1 X146.798 Y119.865 E.14291
G1 X147.51 Y124.456 E.14276
G1 X147.776 Y125.94 E.04634
; CHANGE_LAYER
; Z_HEIGHT: 75
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.51 Y127.504 E-.60267
G1 X147.447 Y127.913 E-.15733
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z75
G1 E.8 F2400
G1 F2400
G1 X147.512 Y127.491 E.04659
G1 X146.798 Y132.095 E.14317
G1 X144.696 Y136.258 E.14329
G1 X143.989 Y137.594 E.04644
G1 X142.887 Y138.696 E.04788
G1 X139.594 Y141.989 E.14311
G1 X138.258 Y142.696 E.04643
G1 X134.095 Y144.798 E.1433
G1 X129.491 Y145.512 E.14317
G1 X128 Y145.787 E.04659
G1 X126.468 Y145.512 E.0478
G1 X121.865 Y144.798 E.14314
G1 X117.702 Y142.696 E.1433
G1 X116.366 Y141.989 E.04643
G1 X115.264 Y140.887 E.04788
G1 X111.971 Y137.594 E.14311
G1 X111.264 Y136.258 E.04644
G1 X109.162 Y132.095 E.14329
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19076
G1 X111.264 Y115.702 E.1433
G1 X111.971 Y114.366 E.04643
G1 X116.366 Y109.971 E.191
G1 X117.702 Y109.264 E.04643
G1 X121.865 Y107.162 E.1433
G1 X128 Y106.213 E.19075
G1 X129.481 Y106.447 E.04609
G1 X134.095 Y107.162 E.14346
G1 X138.258 Y109.264 E.1433
G1 X139.594 Y109.971 E.04643
G1 X143.989 Y114.366 E.191
G1 X144.696 Y115.702 E.04643
G1 X146.798 Y119.865 E.1433
G1 X147.512 Y124.468 E.14313
G1 X147.776 Y125.94 E.04596
; CHANGE_LAYER
; Z_HEIGHT: 75.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.512 Y127.491 E-.59761
G1 X147.446 Y127.913 E-.16239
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z75.2
G1 E.8 F2400
G1 F2400
G1 X147.51 Y127.504 E.04699
G1 X146.798 Y132.095 E.14277
G1 X144.691 Y136.269 E.14366
G1 X143.989 Y137.594 E.04607
G1 X139.594 Y141.989 E.191
G1 X138.269 Y142.691 E.04607
G1 X134.095 Y144.798 E.14366
G1 X129.479 Y145.514 E.14355
G1 X128 Y145.787 E.04621
G1 X126.481 Y145.514 E.0474
G1 X121.865 Y144.798 E.14354
G1 X117.691 Y142.691 E.14366
G1 X116.366 Y141.989 E.04607
G1 X111.971 Y137.594 E.191
G1 X111.269 Y136.269 E.04607
G1 X109.162 Y132.095 E.14366
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.258 Y115.713 E.14291
G1 X111.971 Y114.366 E.04682
G1 X116.366 Y109.971 E.191
G1 X117.691 Y109.269 E.04607
G1 X121.865 Y107.162 E.14366
G1 X128 Y106.213 E.19075
G1 X129.481 Y106.447 E.04609
G1 X134.095 Y107.162 E.14346
G1 X138.269 Y109.269 E.14366
G1 X139.594 Y109.971 E.04607
G1 X143.989 Y114.366 E.191
G1 X144.702 Y115.713 E.04681
G1 X146.798 Y119.865 E.14292
G1 X147.514 Y124.481 E.14354
G1 X147.776 Y125.941 E.04556
; CHANGE_LAYER
; Z_HEIGHT: 75.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.51 Y127.504 E-.60252
G1 X147.446 Y127.913 E-.15748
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z75.4
G1 E.8 F2400
G1 F2400
G1 X147.504 Y127.541 E.04814
G1 X146.798 Y132.095 E.14161
G1 X144.685 Y136.28 E.14405
G1 X143.989 Y137.594 E.04568
G1 X139.594 Y141.989 E.191
G1 X138.28 Y142.685 E.04568
G1 X134.095 Y144.798 E.14405
G1 X129.466 Y145.516 E.14393
G1 X128 Y145.787 E.04583
G1 X126.494 Y145.516 E.04701
G1 X121.865 Y144.798 E.14393
G1 X117.68 Y142.685 E.14405
G1 X116.366 Y141.989 E.04568
G1 X111.971 Y137.594 E.191
G1 X111.275 Y136.28 E.04568
G1 X109.162 Y132.095 E.14405
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X111.241 Y115.747 E.14174
G1 X111.971 Y114.366 E.04799
G1 X116.366 Y109.971 E.191
G1 X117.68 Y109.275 E.04568
G1 X121.865 Y107.162 E.14405
G1 X128 Y106.213 E.19075
G1 X129.469 Y106.445 E.04572
G1 X134.095 Y107.162 E.14384
G1 X138.28 Y109.275 E.14405
G1 X139.594 Y109.971 E.04568
G1 X143.989 Y114.366 E.191
G1 X144.719 Y115.747 E.04798
G1 X146.798 Y119.865 E.14176
G1 X147.516 Y124.494 E.14393
G1 X147.776 Y125.941 E.04517
; CHANGE_LAYER
; Z_HEIGHT: 75.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.504 Y127.541 E-.6168
G1 X147.446 Y127.913 E-.1432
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z75.6
G1 E.8 F2400
G1 F2400
G1 X147.498 Y127.578 E.0493
G1 X146.798 Y132.094 E.14043
G1 X144.679 Y136.291 E.14445
G1 X143.989 Y137.594 E.0453
G1 X139.594 Y141.989 E.191
G1 X138.291 Y142.679 E.04531
G1 X134.095 Y144.798 E.14442
G1 X129.454 Y145.519 E.14431
G1 X128 Y145.787 E.04545
G1 X126.506 Y145.519 E.04662
G1 X121.865 Y144.798 E.14432
G1 X117.669 Y142.679 E.14442
G1 X116.366 Y141.989 E.04531
G1 X111.971 Y137.594 E.191
G1 X111.281 Y136.291 E.0453
G1 X109.162 Y132.094 E.14445
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X111.224 Y115.78 E.14059
G1 X111.971 Y114.366 E.04914
G1 X116.366 Y109.971 E.19099
G1 X117.669 Y109.281 E.0453
G1 X121.866 Y107.162 E.14445
G1 X128 Y106.213 E.19072
G1 X129.457 Y106.443 E.04534
G1 X134.095 Y107.162 E.14422
G1 X138.291 Y109.281 E.14442
G1 X139.594 Y109.971 E.04531
G1 X143.989 Y114.366 E.19099
G1 X144.736 Y115.78 E.04913
G1 X146.798 Y119.865 E.14061
G1 X147.518 Y124.506 E.14432
G1 X147.776 Y125.941 E.04479
; CHANGE_LAYER
; Z_HEIGHT: 75.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.498 Y127.578 E-.63107
G1 X147.446 Y127.913 E-.12893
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z75.8
G1 E.8 F2400
G1 F2400
G1 X147.493 Y127.615 E.05045
G1 X146.798 Y132.094 E.13928
G1 X144.673 Y136.302 E.14483
G1 X143.989 Y137.594 E.04492
G1 X139.594 Y141.989 E.191
G1 X138.302 Y142.673 E.04493
G1 X134.095 Y144.798 E.14481
G1 X129.442 Y145.521 E.14468
G1 X128 Y145.787 E.04507
G1 X126.519 Y145.521 E.04623
G1 X121.865 Y144.798 E.1447
G1 X117.658 Y142.673 E.14481
G1 X116.366 Y141.989 E.04493
G1 X111.971 Y137.594 E.191
G1 X111.287 Y136.302 E.04492
G1 X109.162 Y132.094 E.14483
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X111.207 Y115.814 E.13944
G1 X111.971 Y114.366 E.05029
G1 X116.366 Y109.971 E.19099
G1 X117.658 Y109.287 E.04492
G1 X121.866 Y107.162 E.14483
G1 X128 Y106.213 E.19072
G1 X129.445 Y106.441 E.04496
G1 X134.095 Y107.162 E.14459
G1 X138.302 Y109.287 E.1448
G1 X139.594 Y109.971 E.04493
G1 X143.989 Y114.366 E.19099
G1 X144.752 Y115.813 E.05028
G1 X146.798 Y119.865 E.13946
G1 X147.521 Y124.519 E.1447
G1 X147.776 Y125.941 E.0444
; CHANGE_LAYER
; Z_HEIGHT: 76
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.493 Y127.615 E-.64534
G1 X147.446 Y127.913 E-.11466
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z76
G1 E.8 F2400
G1 F2400
G1 X147.487 Y127.652 E.05161
G1 X146.798 Y132.094 E.13812
G1 X146.016 Y133.615 E.05254
G1 X144.667 Y136.313 E.09267
G1 X143.989 Y137.594 E.04455
G1 X139.594 Y141.989 E.191
G1 X138.313 Y142.667 E.04454
G1 X134.095 Y144.798 E.14519
G1 X129.43 Y145.523 E.14506
G1 X128 Y145.787 E.04469
G1 X126.531 Y145.523 E.04584
G1 X121.865 Y144.798 E.14509
G1 X117.647 Y142.667 E.14519
G1 X116.366 Y141.989 E.04454
G1 X111.971 Y137.594 E.191
G1 X111.293 Y136.313 E.04455
G1 X109.944 Y133.615 E.09269
G1 X109.162 Y132.094 E.05253
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
M73 P81 R8
G1 X111.19 Y115.848 E.13828
G1 X111.971 Y114.366 E.05146
G1 X116.366 Y109.971 E.19099
G1 X117.647 Y109.293 E.04455
G1 X120.345 Y107.944 E.09267
G1 X121.866 Y107.162 E.05254
G1 X128 Y106.213 E.19072
G1 X129.433 Y106.439 E.04458
G1 X134.095 Y107.162 E.14497
G1 X138.313 Y109.293 E.14519
G1 X139.594 Y109.971 E.04454
G1 X143.989 Y114.366 E.19099
G1 X144.769 Y115.847 E.05144
G1 X146.798 Y119.865 E.1383
G1 X147.523 Y124.531 E.14509
G1 X147.776 Y125.941 E.04401
; CHANGE_LAYER
; Z_HEIGHT: 76.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.487 Y127.652 E-.65962
G1 X147.446 Y127.913 E-.10038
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z76.2
G1 E.8 F2400
G1 F2400
G1 X147.481 Y127.69 E.05276
G1 X146.798 Y132.094 E.13696
G1 X145.999 Y133.648 E.05369
G1 X144.662 Y136.323 E.0919
G1 X143.989 Y137.594 E.04417
G1 X139.594 Y141.989 E.191
G1 X138.323 Y142.662 E.04417
G1 X134.095 Y144.798 E.14556
G1 X129.418 Y145.525 E.14544
G1 X128 Y145.787 E.04431
G1 X126.543 Y145.525 E.04545
G1 X121.865 Y144.798 E.14548
G1 X117.637 Y142.662 E.14556
G1 X116.366 Y141.989 E.04417
G1 X111.971 Y137.594 E.191
G1 X111.298 Y136.323 E.04417
G1 X109.96 Y133.648 E.09192
G1 X109.162 Y132.094 E.05367
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X111.173 Y115.881 E.13712
G1 X111.971 Y114.366 E.05262
G1 X116.366 Y109.971 E.19099
G1 X117.637 Y109.298 E.04417
G1 X120.312 Y107.961 E.0919
G1 X121.866 Y107.162 E.05368
G1 X128 Y106.213 E.19072
G1 X129.421 Y106.437 E.0442
G1 X134.095 Y107.162 E.14535
G1 X138.323 Y109.298 E.14556
G1 X139.594 Y109.971 E.04417
G1 X143.989 Y114.366 E.19099
G1 X144.787 Y115.881 E.0526
G1 X146.798 Y119.865 E.13714
G1 X147.525 Y124.543 E.14548
G1 X147.776 Y125.941 E.04362
; CHANGE_LAYER
; Z_HEIGHT: 76.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.481 Y127.69 E-.6739
G1 X147.446 Y127.913 E-.0861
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z76.4
G1 E.8 F2400
G1 F2400
G1 X147.475 Y127.727 E.05391
G1 X146.798 Y132.094 E.13581
G1 X145.982 Y133.682 E.05483
G1 X144.656 Y136.334 E.09113
G1 X143.989 Y137.594 E.04379
G1 X139.594 Y141.989 E.191
G1 X138.334 Y142.656 E.04379
G1 X134.095 Y144.798 E.14595
G1 X129.406 Y145.528 E.14582
G1 X128 Y145.787 E.04393
G1 X126.556 Y145.527 E.04506
G1 X121.865 Y144.798 E.14587
G1 X117.626 Y142.656 E.14595
G1 X116.366 Y141.989 E.04379
G1 X111.971 Y137.594 E.191
G1 X111.304 Y136.334 E.04379
G1 X109.977 Y133.681 E.09115
G1 X109.162 Y132.094 E.05482
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X111.157 Y115.914 E.13598
G1 X111.971 Y114.366 E.05376
G1 X116.366 Y109.971 E.19099
G1 X117.626 Y109.304 E.04379
G1 X120.278 Y107.978 E.09113
G1 X121.866 Y107.162 E.05483
G1 X128 Y106.213 E.19072
G1 X129.408 Y106.435 E.04382
G1 X134.095 Y107.162 E.14573
G1 X138.334 Y109.304 E.14595
G1 X139.594 Y109.971 E.04379
G1 X143.989 Y114.366 E.19099
G1 X144.803 Y115.914 E.05375
G1 X146.798 Y119.865 E.13599
G1 X147.527 Y124.556 E.14587
G1 X147.776 Y125.941 E.04323
; CHANGE_LAYER
; Z_HEIGHT: 76.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.475 Y127.727 E-.68817
G1 X147.446 Y127.913 E-.07183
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z76.6
G1 E.8 F2400
G1 F2400
G1 X147.47 Y127.764 E.05507
G1 X146.798 Y132.094 E.13465
G1 X145.965 Y133.715 E.05598
G1 X144.65 Y136.345 E.09036
G1 X143.989 Y137.594 E.04341
G1 X139.594 Y141.989 E.191
G1 X138.345 Y142.65 E.04341
G1 X134.095 Y144.798 E.14632
G1 X129.393 Y145.53 E.1462
G1 X128 Y145.787 E.04355
G1 X126.568 Y145.53 E.04467
G1 X121.865 Y144.798 E.14626
G1 X117.615 Y142.65 E.14632
G1 X116.366 Y141.989 E.04341
G1 X111.971 Y137.594 E.191
G1 X111.31 Y136.345 E.04341
G1 X109.994 Y133.714 E.09038
G1 X109.162 Y132.094 E.05597
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X111.139 Y115.948 E.13482
G1 X111.971 Y114.366 E.05492
G1 X116.366 Y109.971 E.19099
G1 X117.615 Y109.31 E.04341
G1 X120.245 Y107.995 E.09036
G1 X121.866 Y107.162 E.05598
G1 X128 Y106.213 E.19072
G1 X129.396 Y106.433 E.04345
G1 X134.095 Y107.162 E.14611
G1 X138.345 Y109.31 E.14632
G1 X139.594 Y109.971 E.04341
G1 X143.989 Y114.366 E.19099
G1 X144.82 Y115.948 E.05491
G1 X146.798 Y119.865 E.13483
G1 X147.53 Y124.568 E.14626
G1 X147.776 Y125.941 E.04285
; CHANGE_LAYER
; Z_HEIGHT: 76.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.47 Y127.764 E-.70244
G1 X147.446 Y127.914 E-.05756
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z76.8
G1 E.8 F2400
G1 F2400
G1 X147.464 Y127.801 E.05622
G1 X146.798 Y132.094 E.1335
G1 X145.948 Y133.748 E.05713
G1 X144.644 Y136.356 E.08959
G1 X143.989 Y137.594 E.04303
G1 X139.594 Y141.989 E.191
G1 X138.356 Y142.644 E.04303
G1 X134.095 Y144.798 E.14671
G1 X129.381 Y145.532 E.14658
G1 X128 Y145.787 E.04317
G1 X126.581 Y145.532 E.04428
G1 X121.865 Y144.798 E.14665
G1 X117.604 Y142.644 E.14671
G1 X116.366 Y141.989 E.04303
G1 X111.971 Y137.594 E.191
G1 X111.316 Y136.356 E.04303
G1 X110.011 Y133.748 E.08961
G1 X109.162 Y132.094 E.05712
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X111.123 Y115.982 E.13366
G1 X111.971 Y114.366 E.05608
G1 X116.366 Y109.971 E.19099
G1 X117.604 Y109.316 E.04303
G1 X120.212 Y108.012 E.08959
G1 X121.866 Y107.162 E.05713
G1 X128 Y106.213 E.19072
G1 X129.384 Y106.431 E.04307
G1 X134.095 Y107.162 E.14648
G1 X138.356 Y109.316 E.1467
G1 X139.594 Y109.971 E.04303
G1 X143.989 Y114.366 E.19099
G1 X144.837 Y115.981 E.05606
G1 X146.798 Y119.865 E.13368
G1 X147.532 Y124.581 E.14665
G1 X147.776 Y125.941 E.04246
; CHANGE_LAYER
; Z_HEIGHT: 77
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.464 Y127.801 E-.71671
G1 X147.446 Y127.914 E-.04329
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z77
G1 E.8 F2400
G1 F2400
G1 X147.458 Y127.838 E.05738
G1 X146.798 Y132.094 E.13234
G1 X145.931 Y133.781 E.05828
G1 X144.639 Y136.367 E.08882
G1 X143.989 Y137.594 E.04265
G1 X139.594 Y141.989 E.191
G1 X138.367 Y142.639 E.04267
G1 X134.095 Y144.798 E.14707
G1 X129.369 Y145.534 E.14696
G1 X128 Y145.787 E.04279
G1 X126.593 Y145.534 E.0439
G1 X121.865 Y144.798 E.14704
G1 X117.593 Y142.639 E.14707
G1 X116.366 Y141.989 E.04267
G1 X111.971 Y137.594 E.191
G1 X111.321 Y136.367 E.04265
G1 X110.028 Y133.781 E.08884
G1 X109.162 Y132.094 E.05826
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X111.106 Y116.015 E.13251
G1 X111.971 Y114.366 E.05723
G1 X116.366 Y109.971 E.19099
G1 X117.593 Y109.321 E.04265
G1 X120.179 Y108.029 E.08882
G1 X121.866 Y107.162 E.05827
G1 X128 Y106.213 E.19073
G1 X129.372 Y106.429 E.04269
G1 X134.095 Y107.162 E.14686
G1 X138.367 Y109.321 E.14707
G1 X139.594 Y109.971 E.04267
G1 X143.989 Y114.366 E.19099
G1 X144.854 Y116.015 E.05722
G1 X146.798 Y119.865 E.13253
G1 X147.534 Y124.593 E.14704
G1 X147.776 Y125.941 E.04207
; CHANGE_LAYER
; Z_HEIGHT: 77.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.458 Y127.838 E-.73099
G1 X147.446 Y127.914 E-.02901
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z77.2
G1 E.8 F2400
G1 F2400
G1 X147.452 Y127.875 E.05853
G1 X146.798 Y132.094 E.13119
G1 X145.914 Y133.815 E.05942
G1 X144.633 Y136.378 E.08805
G1 X143.989 Y137.594 E.04228
G1 X139.594 Y141.989 E.191
G1 X138.378 Y142.633 E.04228
G1 X134.095 Y144.798 E.14745
G1 X129.357 Y145.537 E.14734
G1 X128 Y145.787 E.04241
G1 X126.606 Y145.536 E.04351
G1 X121.865 Y144.798 E.14743
G1 X117.582 Y142.633 E.14745
G1 X116.366 Y141.989 E.04228
G1 X111.971 Y137.594 E.191
G1 X111.327 Y136.378 E.04228
G1 X110.045 Y133.814 E.08807
G1 X109.162 Y132.094 E.05941
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X111.089 Y116.049 E.13135
G1 X111.971 Y114.366 E.05839
G1 X116.366 Y109.971 E.19099
G1 X117.582 Y109.327 E.04228
G1 X120.145 Y108.046 E.08805
G1 X121.866 Y107.162 E.05942
G1 X128 Y106.213 E.19073
G1 X129.36 Y106.427 E.04231
G1 X134.095 Y107.162 E.14724
G1 X138.378 Y109.327 E.14745
G1 X139.594 Y109.971 E.04228
G1 X143.989 Y114.366 E.19099
G1 X144.871 Y116.049 E.05838
G1 X146.798 Y119.865 E.13136
G1 X147.536 Y124.606 E.14743
G1 X147.776 Y125.941 E.04168
; CHANGE_LAYER
; Z_HEIGHT: 77.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.452 Y127.875 E-.74526
G1 X147.446 Y127.914 E-.01474
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 387/500
; update layer progress
M73 L387
M991 S0 P386 ;notify layer change
G17
M73 P82 R8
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z77.4
G1 E.8 F2400
G1 F2400
G1 X147.447 Y127.913 E.05968
G1 X146.798 Y132.094 E.13003
G1 X145.898 Y133.848 E.06057
G1 X144.627 Y136.389 E.08728
G1 X143.989 Y137.594 E.0419
G1 X139.594 Y141.989 E.191
G1 X138.388 Y142.627 E.04191
G1 X134.095 Y144.798 E.14783
G1 X129.345 Y145.539 E.14772
G1 X128 Y145.787 E.04203
G1 X126.618 Y145.539 E.04312
G1 X121.865 Y144.798 E.14782
G1 X117.572 Y142.627 E.14783
G1 X116.366 Y141.989 E.04191
G1 X111.971 Y137.594 E.191
G1 X111.333 Y136.389 E.0419
G1 X110.062 Y133.848 E.0873
G1 X109.162 Y132.094 E.06056
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X111.072 Y116.082 E.1302
G1 X111.971 Y114.366 E.05955
G1 X116.366 Y109.971 E.19098
G1 X117.571 Y109.333 E.0419
G1 X120.112 Y108.062 E.08728
G1 X121.866 Y107.162 E.06057
G1 X128 Y106.213 E.19073
G1 X129.348 Y106.425 E.04193
G1 X134.095 Y107.162 E.14762
G1 X138.388 Y109.333 E.14782
G1 X139.594 Y109.971 E.04191
G1 X143.989 Y114.366 E.19098
G1 X144.888 Y116.082 E.05953
G1 X146.798 Y119.865 E.13021
G1 X147.539 Y124.618 E.14782
G1 X147.776 Y125.941 E.04129
; CHANGE_LAYER
; Z_HEIGHT: 77.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.447 Y127.913 E-.75953
G1 X147.446 Y127.914 E-.00047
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z77.6
G1 E.8 F2400
G1 F2400
G1 X147.441 Y127.95 E.06084
G1 X146.798 Y132.094 E.12888
G1 X145.881 Y133.881 E.06172
G1 X144.621 Y136.4 E.08651
G1 X143.989 Y137.594 E.04152
G1 X139.594 Y141.989 E.191
G1 X138.4 Y142.621 E.04152
G1 X134.095 Y144.798 E.14821
G1 X129.333 Y145.541 E.1481
G1 X128 Y145.787 E.04165
G1 X126.631 Y145.541 E.04273
G1 X121.865 Y144.798 E.14821
G1 X117.56 Y142.621 E.14821
G1 X116.366 Y141.989 E.04152
G1 X111.971 Y137.594 E.191
G1 X111.339 Y136.4 E.04152
G1 X110.079 Y133.881 E.08653
G1 X109.162 Y132.094 E.06171
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X111.055 Y116.116 E.12903
G1 X111.971 Y114.366 E.06071
G1 X116.366 Y109.971 E.19098
G1 X117.56 Y109.339 E.04152
G1 X120.079 Y108.079 E.08651
G1 X121.866 Y107.162 E.06172
G1 X128 Y106.213 E.19073
G1 X129.335 Y106.423 E.04155
G1 X134.095 Y107.162 E.148
G1 X138.4 Y109.339 E.14821
G1 X139.594 Y109.971 E.04152
G1 X143.989 Y114.366 E.19098
G1 X144.905 Y116.116 E.0607
G1 X146.798 Y119.865 E.12905
G1 X147.541 Y124.631 E.14821
G1 X147.776 Y125.941 E.0409
; CHANGE_LAYER
; Z_HEIGHT: 77.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
M73 P82 R7
G1 F2400
G1 X147.447 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z77.8
G1 E.8 F2400
G1 F2400
G1 X147.435 Y127.987 E.06199
G1 X146.798 Y132.094 E.12772
G1 X145.864 Y133.915 E.06287
G1 X144.616 Y136.411 E.08575
G1 X143.989 Y137.594 E.04114
G1 X139.594 Y141.989 E.191
G1 X138.41 Y142.616 E.04115
G1 X134.095 Y144.798 E.14858
G1 X129.32 Y145.543 E.14848
G1 X128 Y145.787 E.04127
G1 X126.643 Y145.543 E.04234
G1 X121.865 Y144.798 E.1486
G1 X117.55 Y142.616 E.14858
G1 X116.366 Y141.989 E.04115
G1 X111.971 Y137.594 E.191
G1 X111.344 Y136.411 E.04114
G1 X110.096 Y133.914 E.08576
G1 X109.162 Y132.094 E.06286
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X111.038 Y116.149 E.12789
G1 X111.971 Y114.366 E.06186
G1 X116.366 Y109.971 E.19098
G1 X117.549 Y109.344 E.04114
G1 X120.045 Y108.096 E.08575
G1 X121.866 Y107.162 E.06287
G1 X128 Y106.213 E.19073
G1 X129.323 Y106.422 E.04118
G1 X134.095 Y107.162 E.14838
G1 X138.41 Y109.344 E.14858
G1 X139.594 Y109.971 E.04115
G1 X143.989 Y114.366 E.19098
G1 X144.922 Y116.149 E.06184
G1 X146.798 Y119.865 E.12791
G1 X147.543 Y124.643 E.1486
G1 X147.776 Y125.941 E.04052
; CHANGE_LAYER
; Z_HEIGHT: 78
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.447 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z78
G1 E.8 F2400
G1 F2400
G1 X147.429 Y128.024 E.06315
G1 X146.798 Y132.094 E.12656
G1 X145.847 Y133.948 E.06401
G1 X144.61 Y136.421 E.08498
G1 X143.989 Y137.594 E.04076
G1 X139.594 Y141.989 E.191
G1 X138.421 Y142.61 E.04077
G1 X134.095 Y144.798 E.14897
G1 X129.308 Y145.545 E.14886
G1 X128 Y145.787 E.04089
G1 X126.656 Y145.545 E.04195
G1 X121.865 Y144.798 E.14899
G1 X117.539 Y142.61 E.14897
G1 X116.366 Y141.989 E.04077
G1 X111.971 Y137.594 E.191
G1 X111.35 Y136.421 E.04076
G1 X110.113 Y133.947 E.08499
G1 X109.162 Y132.094 E.064
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X111.021 Y116.183 E.12673
G1 X111.971 Y114.366 E.06302
G1 X116.366 Y109.971 E.19098
G1 X117.539 Y109.35 E.04076
G1 X120.012 Y108.113 E.08498
G1 X121.866 Y107.162 E.06401
G1 X128 Y106.213 E.19073
G1 X129.311 Y106.42 E.0408
G1 X134.095 Y107.162 E.14875
G1 X138.421 Y109.35 E.14897
G1 X139.594 Y109.971 E.04077
G1 X143.989 Y114.366 E.19098
G1 X144.939 Y116.183 E.06301
G1 X146.798 Y119.865 E.12674
G1 X147.545 Y124.656 E.14899
G1 X147.776 Y125.941 E.04013
; CHANGE_LAYER
; Z_HEIGHT: 78.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.448 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z78.2
G1 E.8 F2400
G1 F2400
G1 X147.424 Y128.061 E.0643
G1 X146.798 Y132.094 E.12541
G1 X145.83 Y133.981 E.06516
G1 X144.604 Y136.432 E.08421
G1 X143.989 Y137.594 E.04039
G1 X139.594 Y141.989 E.191
G1 X138.432 Y142.604 E.04038
G1 X134.095 Y144.798 E.14935
G1 X129.296 Y145.548 E.14924
G1 X128 Y145.787 E.04051
G1 X126.668 Y145.548 E.04156
G1 X121.865 Y144.798 E.14938
G1 X117.528 Y142.604 E.14935
G1 X116.366 Y141.989 E.04038
G1 X111.971 Y137.594 E.191
G1 X111.356 Y136.432 E.04039
G1 X110.13 Y133.981 E.08422
G1 X109.162 Y132.094 E.06515
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X111.004 Y116.216 E.12558
G1 X111.971 Y114.366 E.06416
G1 X116.366 Y109.971 E.19098
G1 X117.528 Y109.356 E.04039
G1 X119.979 Y108.13 E.08421
G1 X121.866 Y107.162 E.06516
G1 X128 Y106.213 E.19073
G1 X129.299 Y106.418 E.04042
G1 X134.095 Y107.162 E.14913
G1 X138.432 Y109.356 E.14935
G1 X139.594 Y109.971 E.04038
G1 X143.989 Y114.366 E.19098
G1 X144.956 Y116.216 E.06415
G1 X146.798 Y119.865 E.1256
G1 X147.548 Y124.668 E.14938
G1 X147.776 Y125.941 E.03974
; CHANGE_LAYER
; Z_HEIGHT: 78.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.448 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z78.4
G1 E.8 F2400
G1 F2400
G1 X147.418 Y128.098 E.06545
G1 X146.798 Y132.094 E.12425
G1 X145.813 Y134.014 E.06631
G1 X144.598 Y136.443 E.08344
G1 X143.989 Y137.594 E.04001
G1 X139.594 Y141.989 E.191
G1 X138.443 Y142.598 E.04001
G1 X134.095 Y144.798 E.14973
G1 X129.284 Y145.55 E.14962
G1 X128 Y145.787 E.04013
G1 X126.681 Y145.55 E.04117
G1 X121.865 Y144.798 E.14977
G1 X117.517 Y142.598 E.14973
G1 X116.366 Y141.989 E.04001
G1 X111.971 Y137.594 E.191
G1 X111.362 Y136.443 E.04001
G1 X110.147 Y134.014 E.08345
G1 X109.162 Y132.094 E.0663
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.987 Y116.25 E.12442
G1 X111.971 Y114.366 E.06533
G1 X116.366 Y109.971 E.19098
G1 X117.517 Y109.362 E.04001
G1 X119.946 Y108.147 E.08344
G1 X121.866 Y107.162 E.06631
G1 X128 Y106.213 E.19073
G1 X129.287 Y106.416 E.04004
G1 X134.095 Y107.162 E.14951
G1 X138.443 Y109.362 E.14972
G1 X139.594 Y109.971 E.04001
G1 X143.989 Y114.366 E.19098
G1 X144.973 Y116.25 E.06532
G1 X146.798 Y119.865 E.12443
G1 X147.55 Y124.681 E.14977
G1 X147.776 Y125.941 E.03935
; CHANGE_LAYER
; Z_HEIGHT: 78.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.448 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z78.6
G1 E.8 F2400
G1 F2400
G1 X147.412 Y128.136 E.06661
G1 X146.798 Y132.094 E.1231
G1 X145.796 Y134.048 E.06746
G1 X144.593 Y136.454 E.08267
G1 X143.989 Y137.594 E.03963
G1 X139.594 Y141.989 E.191
G1 X138.454 Y142.593 E.03963
G1 X134.095 Y144.798 E.15011
G1 X129.272 Y145.552 E.15
G1 X128 Y145.787 E.03975
G1 X126.693 Y145.552 E.04078
G1 X121.865 Y144.798 E.15015
G1 X117.506 Y142.593 E.15011
G1 X116.366 Y141.989 E.03963
G1 X111.971 Y137.594 E.191
G1 X111.367 Y136.454 E.03963
G1 X110.164 Y134.047 E.08268
G1 X109.162 Y132.094 E.06745
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.97 Y116.284 E.12327
G1 X111.971 Y114.366 E.06648
G1 X116.366 Y109.971 E.19098
G1 X117.506 Y109.367 E.03963
G1 X119.912 Y108.164 E.08267
G1 X121.866 Y107.162 E.06746
G1 X128 Y106.213 E.19073
G1 X129.275 Y106.414 E.03966
G1 X134.095 Y107.162 E.14989
M73 P83 R7
G1 X138.454 Y109.367 E.15011
G1 X139.594 Y109.971 E.03963
G1 X143.989 Y114.366 E.19098
G1 X144.99 Y116.283 E.06647
G1 X146.798 Y119.865 E.12328
G1 X147.552 Y124.693 E.15016
G1 X147.776 Y125.941 E.03896
; CHANGE_LAYER
; Z_HEIGHT: 78.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.449 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z78.8
G1 E.8 F2400
G1 F2400
G1 X147.406 Y128.173 E.06776
G1 X146.798 Y132.094 E.12194
G1 X145.779 Y134.081 E.0686
G1 X144.587 Y136.465 E.0819
G1 X143.989 Y137.594 E.03925
G1 X139.594 Y141.989 E.191
G1 X138.465 Y142.587 E.03926
G1 X134.095 Y144.798 E.15047
G1 X129.26 Y145.554 E.15038
G1 X128 Y145.787 E.03937
G1 X126.706 Y145.554 E.04039
G1 X121.865 Y144.798 E.15055
G1 X117.495 Y142.587 E.15047
G1 X116.366 Y141.989 E.03926
G1 X111.971 Y137.594 E.191
G1 X111.373 Y136.465 E.03925
G1 X110.181 Y134.081 E.08191
G1 X109.162 Y132.094 E.06859
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.953 Y116.317 E.12211
G1 X111.971 Y114.366 E.06764
G1 X116.366 Y109.971 E.19098
G1 X117.495 Y109.373 E.03925
G1 X119.879 Y108.181 E.0819
G1 X121.866 Y107.162 E.0686
G1 X128 Y106.213 E.19073
G1 X129.263 Y106.412 E.03928
G1 X134.095 Y107.162 E.15027
G1 X138.465 Y109.373 E.15047
G1 X139.594 Y109.971 E.03926
G1 X143.989 Y114.366 E.19098
G1 X145.007 Y116.317 E.06762
G1 X146.798 Y119.865 E.12213
G1 X147.554 Y124.706 E.15055
G1 X147.776 Y125.941 E.03857
; CHANGE_LAYER
; Z_HEIGHT: 79
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.449 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z79
G1 E.8 F2400
G1 F2400
G1 X147.4 Y128.21 E.06892
G1 X146.798 Y132.094 E.12079
G1 X145.762 Y134.114 E.06975
G1 X144.581 Y136.476 E.08113
G1 X143.989 Y137.594 E.03887
G1 X139.594 Y141.989 E.191
G1 X138.476 Y142.581 E.03888
G1 X134.095 Y144.798 E.15086
G1 X129.247 Y145.557 E.15076
G1 X128 Y145.787 E.03899
G1 X126.718 Y145.557 E.04
G1 X121.865 Y144.798 E.15093
G1 X117.484 Y142.581 E.15086
G1 X116.366 Y141.989 E.03888
G1 X111.971 Y137.594 E.191
G1 X111.379 Y136.476 E.03887
G1 X110.198 Y134.114 E.08114
G1 X109.162 Y132.094 E.06974
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.936 Y116.351 E.12096
G1 X111.971 Y114.366 E.06879
G1 X116.366 Y109.971 E.19098
G1 X117.484 Y109.379 E.03887
G1 X119.846 Y108.198 E.08113
G1 X121.866 Y107.162 E.06975
G1 X128 Y106.213 E.19073
G1 X129.25 Y106.41 E.03891
G1 X134.095 Y107.162 E.15064
G1 X138.476 Y109.379 E.15086
G1 X139.594 Y109.971 E.03888
G1 X143.989 Y114.366 E.19098
G1 X145.023 Y116.35 E.06876
G1 X146.798 Y119.865 E.12099
G1 X147.557 Y124.718 E.15094
G1 X147.776 Y125.941 E.03818
; CHANGE_LAYER
; Z_HEIGHT: 79.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.449 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z79.2
G1 E.8 F2400
G1 F2400
G1 X147.394 Y128.248 E.07014
G1 X146.798 Y132.094 E.1196
G1 X145.745 Y134.148 E.0709
G1 X144.575 Y136.487 E.08036
G1 X143.989 Y137.594 E.03849
G1 X139.594 Y141.989 E.191
G1 X138.486 Y142.576 E.03851
G1 X134.095 Y144.798 E.15123
G1 X129.235 Y145.559 E.15114
G1 X128 Y145.787 E.03861
G1 X126.731 Y145.559 E.03961
G1 X121.865 Y144.798 E.15132
G1 X117.474 Y142.576 E.15123
G1 X116.366 Y141.989 E.03851
G1 X111.971 Y137.594 E.191
G1 X111.385 Y136.487 E.03849
G1 X110.215 Y134.147 E.08037
G1 X109.162 Y132.094 E.07089
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.919 Y116.385 E.11978
G1 X111.971 Y114.366 E.06997
G1 X116.366 Y109.971 E.19098
G1 X117.473 Y109.385 E.03849
G1 X119.812 Y108.215 E.08036
G1 X121.866 Y107.162 E.0709
G1 X128 Y106.213 E.19073
G1 X129.238 Y106.408 E.03853
G1 X134.095 Y107.162 E.15102
G1 X138.486 Y109.384 E.15123
G1 X139.594 Y109.971 E.03851
G1 X143.989 Y114.366 E.19098
G1 X145.041 Y116.385 E.06995
G1 X146.798 Y119.865 E.1198
G1 X147.559 Y124.731 E.15133
G1 X147.776 Y125.94 E.03776
; CHANGE_LAYER
; Z_HEIGHT: 79.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.45 Y127.914 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z79.4
G1 E.8 F2400
G1 F2400
G1 X147.561 Y127.223 E.03822
G1 X147.389 Y128.285 E.03308
G1 X146.798 Y132.094 E.11844
G1 X145.728 Y134.181 E.07205
G1 X144.57 Y136.498 E.07959
G1 X143.989 Y137.594 E.03812
G1 X139.594 Y141.989 E.191
G1 X138.497 Y142.57 E.03812
G1 X134.095 Y144.798 E.15162
G1 X129.223 Y145.561 E.15152
G1 X128 Y145.787 E.03823
G1 X126.743 Y145.561 E.03922
G1 X121.865 Y144.798 E.15171
G1 X117.463 Y142.57 E.15162
G1 X116.366 Y141.989 E.03812
G1 X111.971 Y137.594 E.191
G1 X111.39 Y136.498 E.03812
G1 X110.232 Y134.18 E.0796
G1 X109.162 Y132.094 E.07204
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.902 Y116.418 E.11863
G1 X111.971 Y114.366 E.07112
G1 X116.366 Y109.971 E.19098
G1 X117.462 Y109.39 E.03812
G1 X119.779 Y108.232 E.07959
G1 X121.866 Y107.162 E.07205
G1 X128 Y106.213 E.19073
G1 X129.226 Y106.406 E.03815
G1 X134.095 Y107.162 E.1514
G1 X138.497 Y109.39 E.15161
G1 X139.594 Y109.971 E.03812
G1 X143.989 Y114.366 E.19098
G1 X145.058 Y116.418 E.07111
G1 X146.798 Y119.865 E.11865
G1 X147.561 Y124.743 E.15172
G1 X147.776 Y125.94 E.03737
; CHANGE_LAYER
; Z_HEIGHT: 79.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.561 Y127.223 E-.49401
G1 X147.449 Y127.914 E-.26599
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z79.6
G1 E.8 F2400
G1 F2400
G1 X147.563 Y127.21 E.03784
G1 X147.383 Y128.322 E.03461
G1 X146.798 Y132.094 E.11729
G1 X145.711 Y134.214 E.0732
G1 X144.564 Y136.508 E.07882
G1 X143.989 Y137.594 E.03774
G1 X139.594 Y141.989 E.191
G1 X138.508 Y142.564 E.03775
G1 X134.095 Y144.798 E.15199
G1 X129.211 Y145.563 E.1519
G1 X128 Y145.787 E.03785
G1 X126.756 Y145.563 E.03883
G1 X121.865 Y144.798 E.1521
G1 X117.452 Y142.564 E.15199
G1 X116.366 Y141.989 E.03775
G1 X111.971 Y137.594 E.191
G1 X111.396 Y136.508 E.03774
G1 X110.249 Y134.214 E.07883
G1 X109.162 Y132.094 E.07319
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.885 Y116.452 E.11748
G1 X111.971 Y114.366 E.07227
G1 X116.366 Y109.971 E.19098
G1 X117.452 Y109.396 E.03774
G1 X119.746 Y108.249 E.07882
G1 X121.866 Y107.162 E.0732
G1 X128 Y106.213 E.19073
G1 X129.214 Y106.404 E.03777
G1 X134.095 Y107.162 E.15178
G1 X138.508 Y109.396 E.15198
G1 X139.594 Y109.971 E.03775
G1 X143.989 Y114.366 E.19098
G1 X145.074 Y116.451 E.07223
G1 X146.798 Y119.865 E.11752
G1 X147.563 Y124.756 E.15211
G1 X147.776 Y125.94 E.03698
; CHANGE_LAYER
; Z_HEIGHT: 79.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.563 Y127.21 E-.48932
G1 X147.449 Y127.914 E-.27068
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z79.8
G1 E.8 F2400
G1 F2400
G1 X147.566 Y127.198 E.03746
G1 X147.377 Y128.36 E.03615
G1 X146.798 Y132.094 E.11613
G1 X145.694 Y134.247 E.07434
G1 X144.558 Y136.519 E.07805
G1 X143.989 Y137.594 E.03736
G1 X139.594 Y141.989 E.191
G1 X138.519 Y142.558 E.03736
G1 X134.095 Y144.798 E.15238
G1 X129.199 Y145.566 E.15228
G1 X128 Y145.787 E.03747
G1 X126.768 Y145.566 E.03844
G1 X121.865 Y144.798 E.15249
G1 X117.441 Y142.558 E.15237
G1 X116.366 Y141.989 E.03736
G1 X111.971 Y137.594 E.191
G1 X111.402 Y136.519 E.03736
G1 X110.266 Y134.247 E.07806
G1 X109.162 Y132.094 E.07433
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.869 Y116.485 E.11634
G1 X111.971 Y114.366 E.07341
G1 X116.366 Y109.971 E.19098
G1 X117.441 Y109.402 E.03736
G1 X119.713 Y108.266 E.07805
G1 X121.866 Y107.162 E.07434
G1 X128 Y106.213 E.19073
G1 X129.202 Y106.402 E.03739
G1 X134.095 Y107.162 E.15216
G1 X138.519 Y109.402 E.15237
G1 X139.594 Y109.971 E.03736
G1 X143.989 Y114.366 E.19098
G1 X145.091 Y116.484 E.07339
G1 X146.798 Y119.865 E.11636
G1 X147.566 Y124.768 E.15249
G1 X147.776 Y125.94 E.03659
; CHANGE_LAYER
; Z_HEIGHT: 80
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.566 Y127.198 E-.48462
G1 X147.45 Y127.914 E-.27538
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z80
G1 E.8 F2400
G1 F2400
G1 X147.568 Y127.186 E.03708
G1 X147.371 Y128.397 E.03768
G1 X146.798 Y132.094 E.11498
G1 X145.677 Y134.281 E.07549
G1 X144.552 Y136.53 E.07728
G1 X143.989 Y137.594 E.03698
G1 X139.594 Y141.989 E.191
G1 X138.53 Y142.552 E.03698
G1 X134.095 Y144.798 E.15276
G1 X129.187 Y145.568 E.15266
G1 X128 Y145.787 E.03709
G1 X126.781 Y145.568 E.03805
G1 X121.865 Y144.798 E.15288
G1 X117.43 Y142.552 E.15276
M73 P84 R7
G1 X116.366 Y141.989 E.03698
G1 X111.971 Y137.594 E.191
G1 X111.408 Y136.53 E.03698
G1 X110.283 Y134.28 E.07729
G1 X109.162 Y132.094 E.07548
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.852 Y116.519 E.11518
G1 X111.971 Y114.366 E.07457
G1 X116.366 Y109.971 E.19097
G1 X117.43 Y109.408 E.03698
G1 X119.679 Y108.283 E.07728
G1 X121.866 Y107.162 E.07549
G1 X128 Y106.213 E.19073
G1 X129.19 Y106.4 E.03701
G1 X134.095 Y107.162 E.15253
G1 X138.53 Y109.408 E.15276
G1 X139.594 Y109.971 E.03698
G1 X143.989 Y114.366 E.19097
G1 X145.108 Y116.518 E.07455
G1 X146.798 Y119.865 E.11521
G1 X147.568 Y124.781 E.15288
G1 X147.776 Y125.94 E.0362
; CHANGE_LAYER
; Z_HEIGHT: 80.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.568 Y127.186 E-.47992
G1 X147.45 Y127.914 E-.28008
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z80.2
G1 E.8 F2400
G1 F2400
G1 X147.57 Y127.174 E.0367
G1 X147.366 Y128.434 E.03922
G1 X146.798 Y132.094 E.11382
G1 X145.66 Y134.314 E.07664
G1 X144.547 Y136.541 E.07651
G1 X143.989 Y137.594 E.0366
G1 X139.594 Y141.989 E.191
G1 X138.541 Y142.547 E.03661
G1 X134.095 Y144.798 E.15313
G1 X129.174 Y145.57 E.15304
G1 X128 Y145.787 E.03671
G1 X126.793 Y145.57 E.03766
G1 X121.865 Y144.798 E.15327
G1 X117.419 Y142.547 E.15312
G1 X116.366 Y141.989 E.03661
G1 X111.971 Y137.594 E.191
G1 X111.413 Y136.541 E.0366
G1 X110.3 Y134.314 E.07652
G1 X109.162 Y132.094 E.07663
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.835 Y116.552 E.11402
G1 X111.971 Y114.366 E.07573
G1 X116.366 Y109.971 E.19097
G1 X117.419 Y109.413 E.0366
G1 X119.646 Y108.3 E.07651
G1 X121.866 Y107.162 E.07664
G1 X128 Y106.213 E.19073
G1 X129.177 Y106.399 E.03664
G1 X134.095 Y107.162 E.15291
G1 X138.541 Y109.413 E.15312
G1 X139.594 Y109.971 E.03661
G1 X143.989 Y114.366 E.19097
G1 X145.125 Y116.552 E.07573
G1 X146.798 Y119.865 E.11403
G1 X147.57 Y124.793 E.15327
G1 X147.776 Y125.94 E.03582
; CHANGE_LAYER
; Z_HEIGHT: 80.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.57 Y127.174 E-.47522
G1 X147.45 Y127.914 E-.28478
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z80.4
G1 E.8 F2400
G1 F2400
G1 X147.572 Y127.162 E.03632
G1 X147.36 Y128.471 E.04075
G1 X146.798 Y132.094 E.11267
G1 X145.643 Y134.347 E.07779
G1 X144.541 Y136.552 E.07574
G1 X143.989 Y137.594 E.03622
G1 X139.594 Y141.989 E.191
G1 X138.552 Y142.541 E.03623
G1 X134.095 Y144.798 E.15351
G1 X129.162 Y145.572 E.15342
G1 X128 Y145.787 E.03633
G1 X126.806 Y145.572 E.03727
G1 X121.865 Y144.798 E.15366
G1 X117.408 Y142.541 E.15351
G1 X116.366 Y141.989 E.03623
G1 X111.971 Y137.594 E.191
G1 X111.419 Y136.552 E.03622
G1 X110.317 Y134.347 E.07575
G1 X109.162 Y132.094 E.07778
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.817 Y116.586 E.11286
G1 X111.971 Y114.366 E.07689
G1 X116.366 Y109.971 E.19097
G1 X117.408 Y109.419 E.03622
G1 X119.613 Y108.317 E.07574
G1 X121.866 Y107.162 E.07779
G1 X128 Y106.213 E.19073
G1 X129.165 Y106.397 E.03626
G1 X134.095 Y107.162 E.15329
G1 X138.552 Y109.419 E.15351
G1 X139.594 Y109.971 E.03623
G1 X143.989 Y114.366 E.19097
G1 X145.142 Y116.586 E.07688
G1 X146.798 Y119.865 E.11288
G1 X147.572 Y124.806 E.15366
G1 X147.776 Y125.94 E.03543
; CHANGE_LAYER
; Z_HEIGHT: 80.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.572 Y127.162 E-.47052
G1 X147.45 Y127.914 E-.28948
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z80.6
G1 E.8 F2400
G1 F2400
G1 X147.575 Y127.15 E.03594
G1 X147.354 Y128.508 E.04228
G1 X146.798 Y132.094 E.11152
G1 X145.626 Y134.381 E.07894
G1 X144.535 Y136.563 E.07497
G1 X143.989 Y137.594 E.03585
G1 X139.594 Y141.989 E.191
G1 X138.562 Y142.535 E.03586
G1 X134.095 Y144.798 E.15388
G1 X129.15 Y145.575 E.1538
G1 X128 Y145.787 E.03595
G1 X126.818 Y145.575 E.03688
G1 X121.865 Y144.798 E.15405
G1 X117.398 Y142.535 E.15388
G1 X116.366 Y141.989 E.03586
G1 X111.971 Y137.594 E.191
G1 X111.425 Y136.563 E.03585
G1 X110.334 Y134.38 E.07498
G1 X109.162 Y132.094 E.07892
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.801 Y116.619 E.11172
G1 X111.971 Y114.366 E.07804
G1 X116.366 Y109.971 E.19097
G1 X117.397 Y109.425 E.03585
M73 P84 R6
G1 X119.579 Y108.334 E.07497
G1 X121.866 Y107.162 E.07893
G1 X128 Y106.213 E.19073
G1 X129.153 Y106.395 E.03588
G1 X134.095 Y107.162 E.15367
G1 X138.562 Y109.425 E.15388
G1 X139.594 Y109.971 E.03586
G1 X143.989 Y114.366 E.19097
G1 X145.159 Y116.619 E.07802
G1 X146.798 Y119.865 E.11174
G1 X147.575 Y124.818 E.15405
G1 X147.776 Y125.94 E.03504
; CHANGE_LAYER
; Z_HEIGHT: 80.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.575 Y127.15 E-.46582
G1 X147.451 Y127.914 E-.29418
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z80.8
G1 E.8 F2400
G1 F2400
G1 X147.577 Y127.138 E.03556
G1 X147.348 Y128.545 E.04382
G1 X146.798 Y132.094 E.11036
G1 X145.609 Y134.414 E.08008
G1 X144.529 Y136.574 E.0742
G1 X143.989 Y137.594 E.03547
G1 X139.594 Y141.989 E.191
G1 X138.574 Y142.529 E.03547
G1 X134.095 Y144.798 E.15427
G1 X129.138 Y145.577 E.15418
G1 X128 Y145.787 E.03557
G1 X126.831 Y145.577 E.03649
G1 X121.865 Y144.798 E.15444
G1 X117.386 Y142.529 E.15427
G1 X116.366 Y141.989 E.03547
G1 X111.971 Y137.594 E.191
G1 X111.431 Y136.574 E.03547
G1 X110.351 Y134.413 E.07421
G1 X109.162 Y132.094 E.08007
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.784 Y116.653 E.11055
G1 X111.971 Y114.366 E.0792
G1 X116.366 Y109.971 E.19097
G1 X117.386 Y109.431 E.03547
G1 X119.546 Y108.351 E.0742
G1 X121.866 Y107.162 E.08008
G1 X128 Y106.213 E.19073
G1 X129.141 Y106.393 E.0355
G1 X134.095 Y107.162 E.15405
G1 X138.574 Y109.431 E.15426
G1 X139.594 Y109.971 E.03547
G1 X143.989 Y114.366 E.19097
G1 X145.176 Y116.652 E.07918
G1 X146.798 Y119.865 E.11058
G1 X147.577 Y124.831 E.15444
G1 X147.776 Y125.94 E.03465
; CHANGE_LAYER
; Z_HEIGHT: 81
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.577 Y127.138 E-.46113
G1 X147.451 Y127.914 E-.29887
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z81
G1 E.8 F2400
G1 F2400
G1 X147.579 Y127.125 E.03518
G1 X147.343 Y128.582 E.04535
G1 X146.798 Y132.094 E.10921
G1 X145.592 Y134.447 E.08123
G1 X144.523 Y136.585 E.07343
G1 X143.989 Y137.594 E.03509
G1 X139.594 Y141.989 E.191
G1 X138.584 Y142.524 E.0351
G1 X134.095 Y144.798 E.15464
G1 X129.126 Y145.579 E.15456
G1 X128 Y145.787 E.03519
G1 X126.843 Y145.579 E.0361
G1 X121.865 Y144.798 E.15483
G1 X117.376 Y142.524 E.15464
G1 X116.366 Y141.989 E.0351
G1 X111.971 Y137.594 E.191
G1 X111.437 Y136.585 E.03509
G1 X110.368 Y134.447 E.07344
G1 X109.162 Y132.094 E.08122
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.767 Y116.687 E.10938
G1 X111.971 Y114.366 E.08037
G1 X116.366 Y109.971 E.19097
G1 X117.375 Y109.437 E.03509
G1 X119.513 Y108.368 E.07343
G1 X121.866 Y107.162 E.08123
G1 X128 Y106.213 E.19073
G1 X129.129 Y106.391 E.03512
G1 X134.095 Y107.162 E.15443
G1 X138.584 Y109.436 E.15463
G1 X139.594 Y109.971 E.0351
G1 X143.989 Y114.366 E.19097
G1 X145.193 Y116.687 E.08036
G1 X146.798 Y119.865 E.1094
G1 X147.579 Y124.843 E.15483
G1 X147.776 Y125.94 E.03426
; CHANGE_LAYER
; Z_HEIGHT: 81.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.579 Y127.125 E-.45643
G1 X147.451 Y127.914 E-.30357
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z81.2
G1 E.8 F2400
G1 F2400
G1 X147.581 Y127.113 E.0348
G1 X147.337 Y128.619 E.04689
G1 X146.798 Y132.094 E.10805
G1 X145.575 Y134.48 E.08238
G1 X144.518 Y136.595 E.07266
G1 X143.989 Y137.594 E.03471
G1 X139.594 Y141.989 E.191
G1 X138.595 Y142.518 E.03472
G1 X134.095 Y144.798 E.15503
G1 X129.114 Y145.581 E.15493
G1 X128 Y145.787 E.03481
G1 X126.856 Y145.581 E.03571
G1 X121.865 Y144.798 E.15522
G1 X117.365 Y142.518 E.15502
G1 X116.366 Y141.989 E.03472
G1 X111.971 Y137.594 E.191
G1 X111.442 Y136.595 E.03471
G1 X110.385 Y134.48 E.07267
G1 X109.162 Y132.094 E.08237
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.75 Y116.72 E.10824
G1 X111.971 Y114.366 E.08151
G1 X116.366 Y109.971 E.19097
G1 X117.365 Y109.442 E.03471
G1 X119.48 Y108.385 E.07266
G1 X121.866 Y107.162 E.08238
G1 X128 Y106.213 E.19073
G1 X129.117 Y106.389 E.03475
G1 X134.095 Y107.162 E.1548
G1 X138.595 Y109.442 E.15502
G1 X139.594 Y109.971 E.03472
G1 X143.989 Y114.366 E.19097
G1 X145.21 Y116.72 E.08149
G1 X146.798 Y119.865 E.10827
G1 X147.581 Y124.856 E.15522
G1 X147.776 Y125.94 E.03387
; CHANGE_LAYER
; Z_HEIGHT: 81.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
M73 P85 R6
G1 F2400
G1 X147.581 Y127.113 E-.45173
G1 X147.451 Y127.914 E-.30827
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z81.4
G1 E.8 F2400
G1 F2400
G1 X147.584 Y127.101 E.03442
G1 X147.331 Y128.657 E.04842
G1 X146.798 Y132.094 E.1069
G1 X145.558 Y134.514 E.08353
G1 X144.512 Y136.606 E.07189
G1 X143.989 Y137.594 E.03433
G1 X139.594 Y141.989 E.191
G1 X138.606 Y142.512 E.03434
G1 X134.095 Y144.798 E.1554
G1 X129.101 Y145.584 E.15531
G1 X128 Y145.787 E.03443
G1 X126.868 Y145.584 E.03532
G1 X121.865 Y144.798 E.15561
G1 X117.354 Y142.512 E.1554
G1 X116.366 Y141.989 E.03434
G1 X111.971 Y137.594 E.191
G1 X111.448 Y136.606 E.03433
G1 X110.402 Y134.513 E.0719
G1 X109.162 Y132.094 E.08351
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.733 Y116.754 E.10707
G1 X111.971 Y114.366 E.08268
G1 X116.366 Y109.971 E.19097
G1 X117.354 Y109.448 E.03433
G1 X119.446 Y108.402 E.07189
G1 X121.866 Y107.162 E.08353
G1 X128 Y106.213 E.19073
G1 X129.104 Y106.387 E.03437
G1 X134.095 Y107.162 E.15518
G1 X138.606 Y109.448 E.1554
G1 X139.594 Y109.971 E.03434
G1 X143.989 Y114.366 E.19097
G1 X145.227 Y116.754 E.08267
G1 X146.798 Y119.865 E.10709
G1 X147.583 Y124.868 E.15561
G1 X147.776 Y125.94 E.03348
; CHANGE_LAYER
; Z_HEIGHT: 81.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.584 Y127.101 E-.44703
G1 X147.452 Y127.914 E-.31297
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z81.6
G1 E.8 F2400
G1 F2400
G1 X147.586 Y127.089 E.03404
G1 X147.325 Y128.694 E.04995
G1 X146.798 Y132.094 E.10575
G1 X145.541 Y134.547 E.08467
G1 X144.506 Y136.617 E.07112
G1 X143.989 Y137.594 E.03395
G1 X139.594 Y141.989 E.191
G1 X138.617 Y142.506 E.03397
G1 X134.095 Y144.798 E.15577
G1 X129.089 Y145.586 E.15569
G1 X128 Y145.787 E.03405
G1 X126.881 Y145.586 E.03493
G1 X121.865 Y144.798 E.156
G1 X117.343 Y142.506 E.15577
G1 X116.366 Y141.989 E.03397
G1 X111.971 Y137.594 E.191
G1 X111.454 Y136.617 E.03395
G1 X110.418 Y134.547 E.07113
G1 X109.162 Y132.094 E.08466
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.716 Y116.787 E.10593
G1 X111.971 Y114.366 E.08382
G1 X116.366 Y109.971 E.19097
G1 X117.343 Y109.454 E.03395
G1 X119.413 Y108.419 E.07112
G1 X121.866 Y107.162 E.08467
G1 X128 Y106.213 E.19073
G1 X129.092 Y106.385 E.03399
G1 X134.095 Y107.162 E.15556
G1 X138.617 Y109.454 E.15577
G1 X139.594 Y109.971 E.03397
G1 X143.989 Y114.366 E.19097
G1 X145.244 Y116.787 E.0838
G1 X146.798 Y119.865 E.10596
G1 X147.586 Y124.881 E.156
G1 X147.776 Y125.94 E.03309
; CHANGE_LAYER
; Z_HEIGHT: 81.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.586 Y127.089 E-.44234
G1 X147.452 Y127.914 E-.31766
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z81.8
G1 E.8 F2400
G1 F2400
G1 X147.588 Y127.077 E.03366
G1 X147.32 Y128.731 E.05149
G1 X146.798 Y132.094 E.10459
G1 X145.524 Y134.58 E.08582
G1 X144.5 Y136.628 E.07035
G1 X143.989 Y137.594 E.03358
G1 X139.594 Y141.989 E.191
G1 X138.628 Y142.501 E.03358
G1 X134.095 Y144.798 E.15616
G1 X129.077 Y145.588 E.15607
G1 X128 Y145.787 E.03367
G1 X126.893 Y145.588 E.03454
G1 X121.865 Y144.798 E.15639
G1 X117.332 Y142.501 E.15616
G1 X116.366 Y141.989 E.03358
G1 X111.971 Y137.594 E.191
G1 X111.46 Y136.628 E.03358
G1 X110.435 Y134.58 E.07037
G1 X109.162 Y132.094 E.08581
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X110.699 Y116.82 E.10479
G1 X111.971 Y114.366 E.08496
G1 X116.366 Y109.971 E.19097
G1 X117.332 Y109.46 E.03358
G1 X119.38 Y108.436 E.07035
G1 X121.866 Y107.162 E.08582
G1 X128 Y106.213 E.19073
G1 X129.08 Y106.383 E.03361
G1 X134.095 Y107.162 E.15594
G1 X138.628 Y109.459 E.15615
G1 X139.594 Y109.971 E.03358
G1 X143.989 Y114.366 E.19097
G1 X145.261 Y116.82 E.08495
G1 X146.798 Y119.865 E.10481
G1 X147.588 Y124.893 E.15639
G1 X147.776 Y125.94 E.0327
; CHANGE_LAYER
; Z_HEIGHT: 82
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.588 Y127.077 E-.43764
G1 X147.452 Y127.914 E-.32236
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z82
G1 E.8 F2400
G1 F2400
G1 X147.59 Y127.065 E.03328
G1 X147.314 Y128.768 E.05302
G1 X146.798 Y132.094 E.10344
G1 X145.507 Y134.614 E.08697
G1 X144.495 Y136.639 E.06958
G1 X143.989 Y137.594 E.0332
G1 X139.594 Y141.989 E.191
G1 X138.639 Y142.495 E.03321
G1 X134.095 Y144.798 E.15653
G1 X129.065 Y145.59 E.15645
G1 X128 Y145.787 E.03329
G1 X126.906 Y145.59 E.03415
G1 X121.865 Y144.798 E.15678
G1 X117.321 Y142.495 E.15653
G1 X116.366 Y141.989 E.03321
G1 X111.971 Y137.594 E.191
G1 X111.465 Y136.639 E.0332
G1 X110.452 Y134.613 E.0696
G1 X109.162 Y132.094 E.08696
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.682 Y116.855 E.10361
G1 X111.972 Y114.365 E.08615
G1 X116.366 Y109.971 E.19097
G1 X117.321 Y109.465 E.0332
G1 X119.346 Y108.453 E.06958
G1 X121.866 Y107.162 E.08697
G1 X128 Y106.213 E.19073
G1 X129.068 Y106.381 E.03323
G1 X134.095 Y107.162 E.15632
G1 X138.639 Y109.465 E.15652
G1 X139.594 Y109.971 E.03321
G1 X143.988 Y114.365 E.19097
G1 X145.278 Y116.854 E.08612
G1 X146.798 Y119.865 E.10364
G1 X147.59 Y124.906 E.15678
G1 X147.776 Y125.94 E.03231
; CHANGE_LAYER
; Z_HEIGHT: 82.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.59 Y127.065 E-.43294
G1 X147.452 Y127.914 E-.32706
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z82.2
G1 E.8 F2400
G1 F2400
G1 X147.593 Y127.052 E.0329
G1 X147.308 Y128.805 E.05456
G1 X146.798 Y132.094 E.10228
G1 X145.49 Y134.647 E.08812
G1 X144.489 Y136.65 E.06881
G1 X143.989 Y137.594 E.03282
G1 X139.594 Y141.989 E.191
G1 X138.65 Y142.489 E.03282
G1 X134.095 Y144.798 E.15692
G1 X129.053 Y145.593 E.15683
G1 X128 Y145.787 E.03291
G1 X126.918 Y145.592 E.03376
G1 X121.865 Y144.798 E.15716
G1 X117.31 Y142.489 E.15692
G1 X116.366 Y141.989 E.03282
G1 X111.971 Y137.594 E.191
G1 X111.471 Y136.65 E.03282
G1 X110.469 Y134.646 E.06883
G1 X109.162 Y132.094 E.08811
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.665 Y116.888 E.10248
G1 X111.972 Y114.365 E.08728
G1 X116.366 Y109.971 E.19097
G1 X117.31 Y109.471 E.03282
G1 X119.313 Y108.47 E.06881
G1 X121.866 Y107.162 E.08812
G1 X128 Y106.213 E.19073
G1 X129.056 Y106.379 E.03285
G1 X134.095 Y107.162 E.15669
G1 X138.65 Y109.471 E.15691
G1 X139.594 Y109.971 E.03282
G1 X143.988 Y114.365 E.19097
G1 X145.295 Y116.887 E.08726
G1 X146.798 Y119.865 E.1025
G1 X147.592 Y124.918 E.15717
G1 X147.776 Y125.94 E.03192
; CHANGE_LAYER
; Z_HEIGHT: 82.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.593 Y127.052 E-.42824
G1 X147.453 Y127.914 E-.33176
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z82.4
G1 E.8 F2400
G1 F2400
G1 X147.595 Y127.04 E.03252
G1 X147.302 Y128.842 E.05609
G1 X146.798 Y132.094 E.10113
G1 X145.473 Y134.68 E.08926
G1 X144.483 Y136.661 E.06804
G1 X143.989 Y137.594 E.03244
G1 X139.594 Y141.989 E.191
G1 X138.661 Y142.483 E.03245
G1 X134.095 Y144.798 E.1573
G1 X129.041 Y145.595 E.15721
G1 X128 Y145.787 E.03253
G1 X126.931 Y145.595 E.03337
G1 X121.865 Y144.798 E.15755
G1 X117.299 Y142.483 E.1573
G1 X116.366 Y141.989 E.03245
G1 X111.971 Y137.594 E.191
G1 X111.477 Y136.661 E.03244
G1 X110.486 Y134.68 E.06806
G1 X109.162 Y132.094 E.08925
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.648 Y116.921 E.10132
G1 X111.972 Y114.365 E.08843
G1 X116.366 Y109.971 E.19097
G1 X117.299 Y109.477 E.03244
G1 X119.28 Y108.487 E.06804
G1 X121.866 Y107.162 E.08926
G1 X128 Y106.213 E.19073
G1 X129.044 Y106.377 E.03248
G1 X134.095 Y107.162 E.15707
G1 X138.661 Y109.477 E.15729
G1 X139.594 Y109.971 E.03245
G1 X143.988 Y114.365 E.19097
G1 X145.311 Y116.921 E.08842
G1 X146.798 Y119.865 E.10135
G1 X147.595 Y124.931 E.15756
G1 X147.776 Y125.94 E.03153
; CHANGE_LAYER
; Z_HEIGHT: 82.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.595 Y127.04 E-.42355
G1 X147.453 Y127.914 E-.33645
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z82.6
G1 E.8 F2400
G1 F2400
G1 X147.597 Y127.028 E.03214
G1 X147.297 Y128.879 E.05763
G1 X146.798 Y132.094 E.09998
G1 X145.457 Y134.713 E.09041
G1 X144.477 Y136.672 E.06727
G1 X143.989 Y137.594 E.03206
G1 X139.594 Y141.989 E.191
G1 X138.671 Y142.478 E.03208
G1 X134.095 Y144.798 E.15767
G1 X129.028 Y145.597 E.15759
G1 X128 Y145.787 E.03215
G1 X126.943 Y145.597 E.03298
G1 X121.865 Y144.798 E.15794
G1 X117.289 Y142.478 E.15767
G1 X116.366 Y141.989 E.03208
G1 X111.971 Y137.594 E.191
G1 X111.483 Y136.672 E.03206
G1 X110.503 Y134.713 E.06729
G1 X109.162 Y132.094 E.0904
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X110.631 Y116.955 E.10015
G1 X111.972 Y114.365 E.08961
G1 X116.366 Y109.971 E.19097
G1 X117.288 Y109.483 E.03206
M73 P86 R6
G1 X119.247 Y108.503 E.06727
G1 X121.866 Y107.162 E.09041
G1 X128 Y106.213 E.19073
G1 X129.031 Y106.375 E.0321
G1 X134.095 Y107.162 E.15745
G1 X138.671 Y109.482 E.15766
G1 X139.594 Y109.971 E.03208
G1 X143.988 Y114.365 E.19097
G1 X145.329 Y116.955 E.08959
G1 X146.798 Y119.865 E.10018
G1 X147.597 Y124.943 E.15795
G1 X147.776 Y125.94 E.03114
; CHANGE_LAYER
; Z_HEIGHT: 82.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.597 Y127.028 E-.41885
G1 X147.453 Y127.914 E-.34115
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z82.8
G1 E.8 F2400
G1 F2400
G1 X147.599 Y127.016 E.03176
G1 X147.291 Y128.916 E.05916
G1 X146.798 Y132.094 E.09882
G1 X145.44 Y134.747 E.09156
G1 X144.472 Y136.683 E.0665
G1 X143.989 Y137.594 E.03169
G1 X139.594 Y141.989 E.191
G1 X138.682 Y142.472 E.03169
G1 X134.095 Y144.798 E.15805
G1 X129.016 Y145.599 E.15797
G1 X128 Y145.787 E.03177
G1 X126.956 Y145.599 E.03259
G1 X121.865 Y144.798 E.15833
G1 X117.278 Y142.472 E.15805
G1 X116.366 Y141.989 E.03169
G1 X111.971 Y137.594 E.191
G1 X111.488 Y136.683 E.03169
G1 X110.52 Y134.746 E.06652
G1 X109.162 Y132.094 E.09155
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.614 Y116.989 E.09899
G1 X111.972 Y114.365 E.09077
G1 X116.366 Y109.971 E.19097
G1 X117.277 Y109.488 E.03169
G1 X119.213 Y108.52 E.0665
G1 X121.866 Y107.162 E.09156
G1 X128 Y106.213 E.19073
G1 X129.019 Y106.374 E.03172
G1 X134.095 Y107.162 E.15783
G1 X138.682 Y109.488 E.15805
G1 X139.594 Y109.971 E.03169
G1 X143.988 Y114.365 E.19097
G1 X145.346 Y116.988 E.09075
G1 X146.798 Y119.865 E.09902
G1 X147.599 Y124.956 E.15834
G1 X147.776 Y125.94 E.03075
; CHANGE_LAYER
; Z_HEIGHT: 83
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.599 Y127.016 E-.41415
G1 X147.453 Y127.914 E-.34585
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z83
G1 E.8 F2400
G1 F2400
G1 X147.602 Y127.004 E.03138
G1 X147.285 Y128.953 E.06069
G1 X146.798 Y132.094 E.09767
G1 X144.466 Y136.693 E.15844
G1 X143.989 Y137.594 E.03131
G1 X139.594 Y141.989 E.191
G1 X138.693 Y142.466 E.03132
G1 X134.095 Y144.798 E.15842
G1 X129.004 Y145.602 E.15835
G1 X128 Y145.787 E.03139
G1 X126.968 Y145.601 E.0322
G1 X121.865 Y144.798 E.15872
G1 X117.267 Y142.466 E.15842
G1 X116.366 Y141.989 E.03132
G1 X111.971 Y137.594 E.191
G1 X111.494 Y136.693 E.03131
G1 X109.162 Y132.094 E.15844
G1 X108.213 Y126 E.18952
G1 X109.162 Y119.865 E.19075
G1 X110.597 Y117.023 E.09784
G1 X111.972 Y114.365 E.09192
G1 X116.366 Y109.971 E.19097
G1 X117.267 Y109.494 E.03131
G1 X121.866 Y107.162 E.15844
G1 X128 Y106.213 E.19073
G1 X129.007 Y106.372 E.03134
G1 X134.095 Y107.162 E.15821
G1 X138.693 Y109.494 E.15842
G1 X139.594 Y109.971 E.03132
G1 X143.988 Y114.365 E.19097
G1 X145.363 Y117.022 E.0919
G1 X146.798 Y119.865 E.09786
G1 X147.601 Y124.968 E.15873
G1 X147.776 Y125.94 E.03036
; CHANGE_LAYER
; Z_HEIGHT: 83.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.602 Y127.004 E-.40945
G1 X147.454 Y127.914 E-.35055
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z83.2
G1 E.8 F2400
G1 F2400
G1 X147.604 Y126.992 E.031
G1 X147.279 Y128.991 E.06223
G1 X146.798 Y132.095 E.09652
G1 X144.46 Y136.704 E.1588
G1 X143.989 Y137.594 E.03093
G1 X139.594 Y141.989 E.191
G1 X138.704 Y142.46 E.03093
G1 X134.095 Y144.798 E.15881
G1 X128.992 Y145.604 E.15873
G1 X128 Y145.787 E.03101
G1 X126.98 Y145.604 E.03181
G1 X121.865 Y144.798 E.15911
G1 X117.256 Y142.46 E.15881
G1 X116.366 Y141.989 E.03093
G1 X111.971 Y137.594 E.191
G1 X111.5 Y136.704 E.03093
G1 X109.162 Y132.095 E.1588
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.58 Y117.056 E.0967
G1 X111.972 Y114.365 E.09306
G1 X116.366 Y109.971 E.19097
G1 X117.256 Y109.5 E.03093
G1 X121.865 Y107.162 E.1588
G1 X128 Y106.213 E.19074
G1 X128.995 Y106.37 E.03096
G1 X134.095 Y107.162 E.15858
G1 X138.704 Y109.5 E.1588
G1 X139.594 Y109.971 E.03093
G1 X143.988 Y114.365 E.19097
G1 X145.379 Y117.055 E.09305
G1 X146.798 Y119.865 E.09672
G1 X147.604 Y124.981 E.15912
G1 X147.776 Y125.94 E.02997
; CHANGE_LAYER
; Z_HEIGHT: 83.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.604 Y126.992 E-.40476
G1 X147.454 Y127.914 E-.35524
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z83.4
G1 E.8 F2400
G1 F2400
G1 X147.606 Y126.979 E.03062
G1 X147.274 Y129.028 E.06376
G1 X146.798 Y132.095 E.09537
G1 X144.454 Y136.715 E.15918
G1 X143.989 Y137.594 E.03056
G1 X139.594 Y141.989 E.191
G1 X138.715 Y142.454 E.03056
G1 X134.095 Y144.798 E.15919
G1 X128.98 Y145.606 E.15911
G1 X128 Y145.787 E.03063
G1 X126.993 Y145.606 E.03142
G1 X121.865 Y144.798 E.1595
G1 X117.245 Y142.454 E.15919
G1 X116.366 Y141.989 E.03056
G1 X111.971 Y137.594 E.191
G1 X111.506 Y136.715 E.03056
G1 X109.162 Y132.095 E.15918
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.564 Y117.089 E.09554
G1 X111.972 Y114.365 E.09422
G1 X116.366 Y109.971 E.19097
G1 X117.245 Y109.506 E.03056
G1 X121.865 Y107.162 E.15918
G1 X128 Y106.213 E.19074
G1 X128.983 Y106.368 E.03058
G1 X134.095 Y107.162 E.15896
G1 X138.715 Y109.506 E.15918
G1 X139.594 Y109.971 E.03056
G1 X143.988 Y114.365 E.19097
G1 X145.396 Y117.089 E.0942
G1 X146.798 Y119.865 E.09556
G1 X147.606 Y124.993 E.15951
G1 X147.776 Y125.94 E.02958
; CHANGE_LAYER
; Z_HEIGHT: 83.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.606 Y126.979 E-.40006
G1 X147.454 Y127.914 E-.35994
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z83.6
G1 E.8 F2400
G1 F2400
G1 X147.608 Y126.967 E.03024
G1 X147.268 Y129.065 E.0653
G1 X146.798 Y132.095 E.09422
G1 X144.449 Y136.726 E.15955
G1 X143.989 Y137.594 E.03019
G1 X139.594 Y141.989 E.191
G1 X138.726 Y142.449 E.03019
G1 X134.095 Y144.798 E.15956
G1 X128.968 Y145.608 E.15949
G1 X128 Y145.787 E.03025
G1 X127.005 Y145.608 E.03103
G1 X121.865 Y144.798 E.15989
G1 X117.234 Y142.449 E.15956
G1 X116.366 Y141.989 E.03019
G1 X111.971 Y137.594 E.191
G1 X111.511 Y136.726 E.03019
G1 X109.162 Y132.095 E.15955
G1 X108.213 Y126 E.18954
M73 P86 R5
G1 X109.162 Y119.865 E.19075
G1 X110.546 Y117.124 E.09436
G1 X111.972 Y114.365 E.0954
G1 X116.366 Y109.971 E.19097
G1 X117.234 Y109.511 E.03019
G1 X121.865 Y107.162 E.15955
G1 X128 Y106.213 E.19074
G1 X128.971 Y106.366 E.03021
G1 X134.095 Y107.162 E.15934
G1 X138.726 Y109.511 E.15955
G1 X139.594 Y109.971 E.03019
G1 X143.988 Y114.365 E.19097
G1 X145.413 Y117.123 E.09537
G1 X146.798 Y119.865 E.09439
G1 X147.608 Y125.005 E.1599
G1 X147.776 Y125.94 E.02919
; CHANGE_LAYER
; Z_HEIGHT: 83.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.608 Y126.967 E-.39536
G1 X147.455 Y127.914 E-.36464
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z83.8
G1 E.8 F2400
G1 F2400
G1 X147.611 Y126.955 E.02986
G1 X147.262 Y129.102 E.06683
G1 X146.798 Y132.095 E.09306
G1 X144.443 Y136.737 E.15994
G1 X143.989 Y137.594 E.0298
G1 X139.594 Y141.989 E.191
G1 X138.737 Y142.443 E.0298
G1 X134.094 Y144.798 E.15995
G1 X128.955 Y145.61 E.15987
G1 X128 Y145.787 E.02987
G1 X127.018 Y145.61 E.03064
G1 X121.865 Y144.798 E.16028
G1 X117.223 Y142.443 E.15994
G1 X116.366 Y141.989 E.0298
G1 X111.971 Y137.594 E.191
G1 X111.517 Y136.737 E.0298
G1 X109.162 Y132.095 E.15994
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.529 Y117.157 E.0932
G1 X111.972 Y114.365 E.09656
G1 X116.366 Y109.971 E.19097
G1 X117.223 Y109.517 E.0298
G1 X121.865 Y107.162 E.15993
G1 X128 Y106.213 E.19074
G1 X128.958 Y106.364 E.02983
G1 X134.095 Y107.162 E.15972
G1 X138.737 Y109.517 E.15994
G1 X139.594 Y109.971 E.0298
G1 X143.988 Y114.365 E.19097
G1 X145.43 Y117.156 E.09653
G1 X146.798 Y119.865 E.09324
G1 X147.61 Y125.018 E.16028
G1 X147.776 Y125.94 E.0288
; CHANGE_LAYER
; Z_HEIGHT: 84
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.611 Y126.955 E-.39066
G1 X147.455 Y127.915 E-.36934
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z84
G1 E.8 F2400
G1 F2400
G1 X147.613 Y126.943 E.02948
G1 X147.256 Y129.139 E.06836
G1 X146.798 Y132.095 E.09191
G1 X144.437 Y136.747 E.16031
G1 X143.989 Y137.594 E.02943
G1 X139.594 Y141.989 E.191
G1 X138.747 Y142.437 E.02943
G1 X134.095 Y144.798 E.16032
G1 X128.943 Y145.613 E.16025
G1 X128 Y145.787 E.02949
G1 X127.03 Y145.613 E.03025
G1 X121.865 Y144.798 E.16067
G1 X117.213 Y142.437 E.16031
M73 P87 R5
G1 X116.366 Y141.989 E.02943
G1 X111.971 Y137.594 E.191
G1 X111.523 Y136.747 E.02943
G1 X109.162 Y132.095 E.16031
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.512 Y117.191 E.09205
G1 X111.972 Y114.365 E.09771
G1 X116.366 Y109.971 E.19096
G1 X117.213 Y109.523 E.02943
G1 X121.865 Y107.162 E.1603
G1 X128 Y106.213 E.19074
G1 X128.946 Y106.362 E.02945
G1 X134.095 Y107.162 E.1601
G1 X138.747 Y109.523 E.16031
G1 X139.594 Y109.971 E.02943
G1 X143.988 Y114.365 E.19096
G1 X145.447 Y117.19 E.09769
G1 X146.798 Y119.865 E.09208
G1 X147.613 Y125.03 E.16067
G1 X147.776 Y125.94 E.02841
; CHANGE_LAYER
; Z_HEIGHT: 84.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.613 Y126.943 E-.38596
G1 X147.455 Y127.915 E-.37404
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z84.2
G1 E.8 F2400
G1 F2400
G1 X147.615 Y126.931 E.0291
G1 X147.25 Y129.176 E.0699
G1 X146.798 Y132.095 E.09075
G1 X144.432 Y136.758 E.16068
G1 X143.989 Y137.594 E.02905
G1 X139.594 Y141.989 E.191
G1 X138.758 Y142.432 E.02905
G1 X134.094 Y144.798 E.1607
G1 X128.931 Y145.615 E.16063
G1 X128 Y145.787 E.02911
G1 X127.043 Y145.615 E.02986
G1 X121.865 Y144.798 E.16106
G1 X117.202 Y142.432 E.16069
G1 X116.366 Y141.989 E.02905
G1 X111.971 Y137.594 E.191
G1 X111.528 Y136.758 E.02905
G1 X109.162 Y132.095 E.16069
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.495 Y117.224 E.09089
G1 X111.972 Y114.365 E.09887
G1 X116.366 Y109.971 E.19096
G1 X117.202 Y109.528 E.02905
G1 X121.865 Y107.162 E.16068
G1 X128 Y106.213 E.19074
G1 X128.934 Y106.36 E.02907
G1 X134.095 Y107.162 E.16047
G1 X138.758 Y109.528 E.16069
G1 X139.594 Y109.971 E.02905
G1 X143.988 Y114.365 E.19096
G1 X145.464 Y117.224 E.09884
G1 X146.798 Y119.865 E.09092
G1 X147.615 Y125.043 E.16106
G1 X147.776 Y125.94 E.02802
; CHANGE_LAYER
; Z_HEIGHT: 84.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.615 Y126.931 E-.38127
G1 X147.455 Y127.915 E-.37873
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z84.4
G1 E.8 F2400
G1 F2400
G1 X147.617 Y126.919 E.02872
G1 X147.245 Y129.213 E.07143
G1 X146.798 Y132.095 E.0896
G1 X144.426 Y136.769 E.16107
G1 X143.989 Y137.594 E.02866
G1 X139.594 Y141.989 E.191
G1 X138.769 Y142.426 E.02866
G1 X134.094 Y144.798 E.16108
G1 X128.919 Y145.617 E.16101
G1 X128 Y145.787 E.02873
G1 X127.055 Y145.617 E.02947
G1 X121.865 Y144.798 E.16145
G1 X117.191 Y142.426 E.16108
G1 X116.366 Y141.989 E.02866
G1 X111.971 Y137.594 E.191
G1 X111.534 Y136.769 E.02866
G1 X109.162 Y132.095 E.16107
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.478 Y117.258 E.08974
G1 X111.972 Y114.365 E.10002
G1 X116.366 Y109.971 E.19096
G1 X117.191 Y109.534 E.02866
G1 X121.865 Y107.162 E.16107
G1 X128 Y106.213 E.19074
G1 X128.922 Y106.358 E.02869
G1 X134.095 Y107.162 E.16085
G1 X138.769 Y109.534 E.16107
G1 X139.594 Y109.971 E.02866
G1 X143.988 Y114.365 E.19096
G1 X145.481 Y117.257 E.1
G1 X146.798 Y119.865 E.08977
G1 X147.617 Y125.055 E.16145
G1 X147.776 Y125.94 E.02763
; CHANGE_LAYER
; Z_HEIGHT: 84.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.617 Y126.919 E-.37657
G1 X147.456 Y127.915 E-.38343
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z84.6
G1 E.8 F2400
G1 F2400
G1 X147.619 Y126.906 E.02834
G1 X147.239 Y129.25 E.07297
G1 X146.798 Y132.095 E.08844
G1 X144.42 Y136.78 E.16144
G1 X143.989 Y137.594 E.02829
G1 X139.594 Y141.989 E.191
G1 X138.78 Y142.42 E.02829
G1 X134.094 Y144.798 E.16145
G1 X128.907 Y145.619 E.16139
G1 X128 Y145.787 E.02835
G1 X127.068 Y145.619 E.02908
G1 X121.865 Y144.798 E.16184
G1 X117.18 Y142.42 E.16145
G1 X116.366 Y141.989 E.02829
G1 X111.971 Y137.594 E.191
G1 X111.54 Y136.78 E.02829
G1 X109.162 Y132.095 E.16144
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.461 Y117.291 E.08858
G1 X111.972 Y114.365 E.10118
G1 X116.366 Y109.971 E.19096
G1 X117.18 Y109.54 E.02829
G1 X121.865 Y107.162 E.16144
G1 X128 Y106.213 E.19074
G1 X128.91 Y106.356 E.02831
G1 X134.095 Y107.162 E.16123
G1 X138.78 Y109.54 E.16144
G1 X139.594 Y109.971 E.02829
G1 X143.988 Y114.365 E.19096
G1 X145.498 Y117.291 E.10116
G1 X146.798 Y119.865 E.08861
G1 X147.619 Y125.068 E.16184
G1 X147.776 Y125.94 E.02724
; CHANGE_LAYER
; Z_HEIGHT: 84.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.619 Y126.906 E-.37187
G1 X147.456 Y127.915 E-.38813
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z84.8
G1 E.8 F2400
G1 F2400
G1 X147.622 Y126.894 E.02796
G1 X147.233 Y129.288 E.0745
G1 X146.798 Y132.095 E.08729
G1 X144.414 Y136.791 E.16183
G1 X143.989 Y137.594 E.02791
G1 X139.594 Y141.989 E.191
G1 X138.791 Y142.414 E.02791
G1 X134.094 Y144.798 E.16184
G1 X128.895 Y145.622 E.16177
G1 X128 Y145.787 E.02797
G1 X127.08 Y145.622 E.02869
G1 X121.866 Y144.798 E.16223
G1 X117.169 Y142.414 E.16184
G1 X116.366 Y141.989 E.02791
G1 X111.971 Y137.594 E.191
G1 X111.546 Y136.791 E.02791
G1 X109.162 Y132.095 E.16183
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.445 Y117.325 E.08743
G1 X111.972 Y114.365 E.10233
G1 X116.366 Y109.971 E.19096
G1 X117.169 Y109.546 E.02791
G1 X121.865 Y107.162 E.16183
G1 X128 Y106.213 E.19074
G1 X128.898 Y106.354 E.02794
G1 X134.095 Y107.162 E.16161
G1 X138.791 Y109.546 E.16183
G1 X139.594 Y109.971 E.02791
G1 X143.988 Y114.365 E.19096
G1 X145.515 Y117.324 E.10231
G1 X146.798 Y119.865 E.08746
G1 X147.622 Y125.08 E.16223
G1 X147.776 Y125.94 E.02685
; CHANGE_LAYER
; Z_HEIGHT: 85
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.622 Y126.894 E-.36717
G1 X147.456 Y127.915 E-.39283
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z85
G1 E.8 F2400
G1 F2400
G1 X147.624 Y126.882 E.02758
G1 X147.227 Y129.325 E.07603
G1 X146.798 Y132.095 E.08614
G1 X144.408 Y136.802 E.16221
G1 X143.989 Y137.594 E.02753
G1 X139.594 Y141.989 E.191
G1 X138.802 Y142.408 E.02753
G1 X134.094 Y144.798 E.16222
G1 X128.882 Y145.624 E.16215
G1 X128 Y145.787 E.02759
G1 X127.093 Y145.624 E.0283
G1 X121.866 Y144.798 E.16261
G1 X117.158 Y142.408 E.16222
G1 X116.366 Y141.989 E.02753
G1 X111.971 Y137.594 E.191
G1 X111.552 Y136.802 E.02753
G1 X109.162 Y132.095 E.16221
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.428 Y117.359 E.08627
G1 X111.972 Y114.365 E.10349
G1 X116.366 Y109.971 E.19096
G1 X117.158 Y109.552 E.02753
G1 X121.865 Y107.162 E.1622
G1 X128 Y106.213 E.19074
G1 X128.886 Y106.352 E.02756
G1 X134.095 Y107.162 E.16199
G1 X138.802 Y109.552 E.16221
G1 X139.594 Y109.971 E.02753
G1 X143.988 Y114.365 E.19096
G1 X145.532 Y117.358 E.10347
G1 X146.798 Y119.865 E.0863
G1 X147.624 Y125.093 E.16262
G1 X147.776 Y125.94 E.02646
; CHANGE_LAYER
; Z_HEIGHT: 85.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.624 Y126.882 E-.36247
G1 X147.456 Y127.915 E-.39753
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z85.2
G1 E.8 F2400
G1 F2400
G1 X147.626 Y126.87 E.0272
G1 X147.222 Y129.362 E.07757
G1 X146.798 Y132.095 E.08498
G1 X144.403 Y136.813 E.16258
G1 X143.989 Y137.594 E.02716
G1 X139.594 Y141.989 E.191
G1 X138.813 Y142.403 E.02716
G1 X134.094 Y144.798 E.16259
G1 X128.87 Y145.626 E.16253
G1 X128 Y145.787 E.02721
G1 X127.105 Y145.626 E.02791
G1 X121.866 Y144.798 E.163
G1 X117.147 Y142.403 E.16259
G1 X116.366 Y141.989 E.02716
G1 X111.971 Y137.594 E.191
G1 X111.557 Y136.813 E.02716
G1 X109.162 Y132.095 E.16258
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.411 Y117.392 E.08512
G1 X111.972 Y114.365 E.10464
G1 X116.366 Y109.971 E.19096
G1 X117.147 Y109.557 E.02716
G1 X121.865 Y107.162 E.16257
G1 X128 Y106.213 E.19074
G1 X128.873 Y106.351 E.02718
G1 X134.095 Y107.162 E.16237
G1 X138.813 Y109.557 E.16258
G1 X139.594 Y109.971 E.02716
G1 X143.988 Y114.365 E.19096
G1 X145.549 Y117.392 E.10463
G1 X146.798 Y119.865 E.08514
G1 X147.626 Y125.105 E.16301
G1 X147.776 Y125.94 E.02607
; CHANGE_LAYER
; Z_HEIGHT: 85.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
M73 P88 R5
G1 X147.626 Y126.87 E-.35778
G1 X147.457 Y127.915 E-.40222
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z85.4
G1 E.8 F2400
G1 F2400
G1 X147.628 Y126.858 E.02682
G1 X147.216 Y129.399 E.0791
G1 X146.798 Y132.095 E.08383
G1 X144.397 Y136.824 E.16296
G1 X143.989 Y137.594 E.02677
G1 X139.594 Y141.989 E.191
G1 X138.824 Y142.397 E.02677
G1 X134.094 Y144.798 E.16297
G1 X128.858 Y145.628 E.16291
G1 X128 Y145.787 E.02683
G1 X127.118 Y145.628 E.02752
G1 X121.866 Y144.798 E.16339
G1 X117.136 Y142.397 E.16297
G1 X116.366 Y141.989 E.02677
G1 X111.971 Y137.594 E.191
G1 X111.563 Y136.824 E.02677
G1 X109.162 Y132.095 E.16296
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.393 Y117.426 E.08394
G1 X111.972 Y114.365 E.10582
G1 X116.366 Y109.971 E.19096
G1 X117.136 Y109.563 E.02677
G1 X121.865 Y107.162 E.16296
G1 X128 Y106.213 E.19074
G1 X128.861 Y106.349 E.0268
G1 X134.095 Y107.162 E.16274
G1 X138.824 Y109.563 E.16296
G1 X139.594 Y109.971 E.02677
G1 X143.988 Y114.365 E.19096
G1 X145.566 Y117.425 E.10578
G1 X146.798 Y119.865 E.08399
G1 X147.628 Y125.118 E.1634
G1 X147.776 Y125.94 E.02568
; CHANGE_LAYER
; Z_HEIGHT: 85.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.628 Y126.858 E-.35308
G1 X147.457 Y127.915 E-.40692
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z85.6
G1 E.8 F2400
G1 F2400
G1 X147.631 Y126.846 E.02644
G1 X147.21 Y129.436 E.08064
G1 X146.798 Y132.095 E.08267
G1 X144.391 Y136.834 E.16333
G1 X143.989 Y137.594 E.0264
G1 X139.594 Y141.989 E.191
G1 X138.834 Y142.391 E.0264
G1 X134.094 Y144.798 E.16334
G1 X128.846 Y145.631 E.16329
G1 X128 Y145.787 E.02645
G1 X127.13 Y145.631 E.02713
G1 X121.866 Y144.798 E.16378
G1 X117.126 Y142.391 E.16334
G1 X116.366 Y141.989 E.0264
G1 X111.971 Y137.594 E.191
G1 X111.569 Y136.834 E.0264
G1 X109.162 Y132.095 E.16333
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.377 Y117.459 E.08282
G1 X111.972 Y114.365 E.10694
G1 X116.366 Y109.971 E.19096
G1 X117.126 Y109.569 E.0264
G1 X121.865 Y107.162 E.16333
G1 X128 Y106.213 E.19074
G1 X128.849 Y106.347 E.02642
G1 X134.095 Y107.162 E.16312
G1 X138.834 Y109.569 E.16333
G1 X139.594 Y109.971 E.0264
G1 X143.988 Y114.365 E.19096
G1 X145.583 Y117.458 E.10693
G1 X146.798 Y119.865 E.08284
G1 X147.631 Y125.13 E.16379
G1 X147.776 Y125.94 E.02529
; CHANGE_LAYER
; Z_HEIGHT: 85.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.631 Y126.846 E-.34838
G1 X147.457 Y127.915 E-.41162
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z85.8
G1 E.8 F2400
G1 F2400
G1 X147.633 Y126.834 E.02606
G1 X147.204 Y129.473 E.08217
G1 X146.798 Y132.095 E.08152
G1 X144.385 Y136.845 E.16371
G1 X143.989 Y137.594 E.02603
G1 X139.594 Y141.989 E.191
G1 X138.845 Y142.385 E.02602
G1 X134.094 Y144.798 E.16372
G1 X128.834 Y145.633 E.16367
G1 X128 Y145.787 E.02607
G1 X127.143 Y145.633 E.02674
G1 X121.866 Y144.798 E.16417
G1 X117.115 Y142.385 E.16372
G1 X116.366 Y141.989 E.02602
G1 X111.971 Y137.594 E.191
G1 X111.575 Y136.845 E.02603
G1 X109.162 Y132.095 E.16371
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.36 Y117.492 E.08166
G1 X111.972 Y114.365 E.1081
G1 X116.366 Y109.971 E.19096
G1 X117.115 Y109.575 E.02603
G1 X121.865 Y107.162 E.16371
G1 X128 Y106.213 E.19074
G1 X128.837 Y106.345 E.02604
G1 X134.095 Y107.162 E.1635
G1 X138.845 Y109.575 E.16371
G1 X139.594 Y109.971 E.02602
G1 X143.988 Y114.365 E.19096
G1 X145.6 Y117.492 E.10808
G1 X146.798 Y119.865 E.08169
G1 X147.633 Y125.143 E.16418
G1 X147.776 Y125.94 E.0249
; CHANGE_LAYER
; Z_HEIGHT: 86
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.633 Y126.834 E-.34368
G1 X147.457 Y127.915 E-.41632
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z86
G1 E.8 F2400
G1 F2400
G1 X147.635 Y126.821 E.02568
G1 X147.199 Y129.51 E.0837
G1 X146.798 Y132.095 E.08036
G1 X144.38 Y136.856 E.1641
G1 X143.989 Y137.594 E.02564
G1 X139.594 Y141.989 E.191
G1 X138.856 Y142.38 E.02564
G1 X134.094 Y144.798 E.16411
G1 X128.822 Y145.635 E.16405
G1 X128 Y145.787 E.02569
G1 X127.155 Y145.635 E.02636
G1 X121.866 Y144.798 E.16456
G1 X117.104 Y142.38 E.16411
G1 X116.366 Y141.989 E.02564
G1 X111.971 Y137.594 E.191
G1 X111.58 Y136.856 E.02564
G1 X109.162 Y132.095 E.1641
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.343 Y117.526 E.08051
G1 X111.972 Y114.365 E.10925
G1 X116.366 Y109.971 E.19096
G1 X117.104 Y109.58 E.02564
G1 X121.865 Y107.162 E.1641
G1 X128 Y106.213 E.19074
G1 X128.825 Y106.343 E.02567
G1 X134.095 Y107.162 E.16388
G1 X138.856 Y109.58 E.1641
G1 X139.594 Y109.971 E.02564
G1 X143.988 Y114.365 E.19096
G1 X145.617 Y117.526 E.10924
G1 X146.798 Y119.865 E.08053
G1 X147.635 Y125.155 E.16457
G1 X147.776 Y125.94 E.02451
; CHANGE_LAYER
; Z_HEIGHT: 86.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.635 Y126.821 E-.33899
G1 X147.458 Y127.915 E-.42101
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z86.2
G1 E.8 F2400
G1 F2400
G1 X147.637 Y126.809 E.0253
G1 X147.193 Y129.547 E.08524
G1 X146.798 Y132.095 E.07921
G1 X144.374 Y136.867 E.16447
G1 X143.989 Y137.594 E.02527
G1 X139.594 Y141.989 E.191
G1 X138.867 Y142.374 E.02527
G1 X134.094 Y144.798 E.16448
G1 X128.809 Y145.637 E.16443
G1 X128 Y145.787 E.02531
G1 X127.168 Y145.637 E.02597
G1 X121.866 Y144.798 E.16495
G1 X117.093 Y142.374 E.16448
G1 X116.366 Y141.989 E.02527
G1 X111.971 Y137.594 E.191
G1 X111.586 Y136.867 E.02527
G1 X109.162 Y132.095 E.16447
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.326 Y117.56 E.07935
G1 X111.972 Y114.365 E.11041
G1 X116.366 Y109.971 E.19096
G1 X117.093 Y109.586 E.02527
G1 X121.865 Y107.162 E.16447
G1 X128 Y106.213 E.19074
G1 X128.813 Y106.341 E.02529
G1 X134.095 Y107.162 E.16426
G1 X138.867 Y109.586 E.16447
G1 X139.594 Y109.971 E.02527
G1 X143.988 Y114.365 E.19096
G1 X145.634 Y117.559 E.1104
G1 X146.798 Y119.865 E.07937
G1 X147.637 Y125.168 E.16496
G1 X147.776 Y125.94 E.02412
; CHANGE_LAYER
; Z_HEIGHT: 86.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.637 Y126.809 E-.33429
G1 X147.458 Y127.915 E-.42571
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z86.4
G1 E.8 F2400
G1 F2400
G1 X147.64 Y126.797 E.02492
G1 X147.187 Y129.585 E.08677
G1 X146.798 Y132.095 E.07805
G1 X143.989 Y137.594 E.18973
G1 X139.594 Y141.989 E.191
G1 X138.878 Y142.368 E.02488
G1 X134.094 Y144.798 E.16487
G1 X128.797 Y145.64 E.16481
G1 X128 Y145.787 E.02493
G1 X127.18 Y145.64 E.02558
G1 X121.866 Y144.798 E.16534
G1 X116.366 Y141.989 E.18974
G1 X111.971 Y137.594 E.191
G1 X111.592 Y136.878 E.02488
G1 X109.162 Y132.095 E.16486
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.309 Y117.593 E.07819
G1 X111.972 Y114.365 E.11157
G1 X116.366 Y109.971 E.19096
G1 X121.865 Y107.162 E.18973
G1 X128 Y106.213 E.19074
G1 X128.8 Y106.339 E.02491
G1 X134.095 Y107.162 E.16463
G1 X138.878 Y109.592 E.16486
G1 X139.594 Y109.971 E.02488
G1 X143.988 Y114.365 E.19096
G1 X145.651 Y117.593 E.11155
G1 X146.798 Y119.865 E.07822
G1 X147.64 Y125.18 E.16535
G1 X147.776 Y125.94 E.02373
; CHANGE_LAYER
; Z_HEIGHT: 86.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.64 Y126.797 E-.32959
G1 X147.458 Y127.915 E-.43041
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z86.6
G1 E.8 F2400
G1 F2400
G1 X147.642 Y126.785 E.02454
G1 X147.181 Y129.622 E.08831
G1 X146.798 Y132.095 E.0769
G1 X143.989 Y137.594 E.18973
M73 P88 R4
G1 X139.594 Y141.989 E.191
G1 X138.889 Y142.362 E.0245
G1 X134.094 Y144.798 E.16525
G1 X128.785 Y145.642 E.16519
G1 X128 Y145.787 E.02455
G1 X127.193 Y145.642 E.02519
G1 X121.866 Y144.798 E.16573
G1 X116.366 Y141.989 E.18974
G1 X111.971 Y137.594 E.191
G1 X111.598 Y136.889 E.0245
G1 X109.162 Y132.095 E.16523
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.292 Y117.628 E.07701
G1 X111.972 Y114.365 E.11275
G1 X116.366 Y109.971 E.19096
G1 X121.865 Y107.162 E.18973
G1 X128 Y106.213 E.19074
G1 X128.788 Y106.337 E.02453
G1 X134.095 Y107.162 E.16501
G1 X138.889 Y109.598 E.16523
M73 P89 R4
G1 X139.594 Y109.971 E.0245
G1 X143.988 Y114.365 E.19096
G1 X145.668 Y117.627 E.11273
G1 X146.798 Y119.865 E.07705
G1 X147.642 Y125.193 E.16574
G1 X147.776 Y125.94 E.02334
; CHANGE_LAYER
; Z_HEIGHT: 86.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.642 Y126.785 E-.3249
G1 X147.458 Y127.915 E-.4351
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z86.8
G1 E.8 F2400
G1 F2400
G1 X147.644 Y126.773 E.02416
G1 X147.176 Y129.659 E.08984
G1 X146.798 Y132.094 E.07574
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X138.9 Y142.357 E.02413
G1 X134.094 Y144.798 E.16562
G1 X128.773 Y145.644 E.16557
G1 X128 Y145.787 E.02417
G1 X127.205 Y145.644 E.0248
G1 X121.866 Y144.798 E.16611
G1 X116.365 Y141.988 E.1898
G1 X111.971 Y137.594 E.19095
G1 X111.603 Y136.9 E.02413
G1 X109.162 Y132.095 E.1656
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.275 Y117.66 E.07588
G1 X111.972 Y114.365 E.11388
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.776 Y106.335 E.02415
G1 X134.095 Y107.162 E.16539
G1 X138.9 Y109.603 E.1656
G1 X139.594 Y109.971 E.02413
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.644 Y125.205 E.16611
G1 X147.776 Y125.94 E.02295
; CHANGE_LAYER
; Z_HEIGHT: 87
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.644 Y126.773 E-.3202
G1 X147.459 Y127.915 E-.4398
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z87
G1 E.8 F2400
G1 F2400
G1 X147.646 Y126.761 E.02378
G1 X147.17 Y129.696 E.09137
G1 X146.798 Y132.094 E.07459
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X138.911 Y142.351 E.02375
G1 X134.094 Y144.798 E.166
G1 X128.761 Y145.646 E.16594
G1 X128 Y145.787 E.02379
G1 X127.218 Y145.646 E.02441
G1 X121.866 Y144.798 E.1665
G1 X116.365 Y141.988 E.1898
G1 X111.971 Y137.594 E.19095
G1 X111.609 Y136.911 E.02375
G1 X109.162 Y132.095 E.16599
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.258 Y117.694 E.07472
G1 X111.972 Y114.365 E.11504
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.764 Y106.333 E.02377
G1 X134.095 Y107.162 E.16577
G1 X138.911 Y109.609 E.16599
G1 X139.594 Y109.971 E.02375
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.646 Y125.218 E.1665
G1 X147.776 Y125.94 E.02256
; CHANGE_LAYER
; Z_HEIGHT: 87.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.646 Y126.761 E-.3155
G1 X147.459 Y127.915 E-.4445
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z87.2
G1 E.8 F2400
G1 F2400
G1 X147.649 Y126.748 E.0234
G1 X147.164 Y129.733 E.09291
G1 X146.798 Y132.094 E.07343
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X138.921 Y142.345 E.02338
G1 X134.094 Y144.798 E.16636
G1 X128.749 Y145.649 E.16633
G1 X128 Y145.787 E.02341
G1 X127.23 Y145.648 E.02402
G1 X121.866 Y144.798 E.16689
G1 X116.365 Y141.988 E.1898
G1 X111.971 Y137.594 E.19095
G1 X111.615 Y136.921 E.02339
G1 X109.162 Y132.095 E.16635
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.241 Y117.728 E.07357
G1 X111.972 Y114.365 E.11619
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.752 Y106.331 E.0234
G1 X134.095 Y107.162 E.16615
G1 X138.921 Y109.615 E.16635
G1 X139.594 Y109.971 E.02338
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.648 Y125.23 E.16689
G1 X147.776 Y125.94 E.02217
; CHANGE_LAYER
; Z_HEIGHT: 87.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.649 Y126.748 E-.3108
G1 X147.459 Y127.915 E-.4492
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z87.4
G1 E.8 F2400
G1 F2400
G1 X147.651 Y126.736 E.02302
G1 X147.158 Y129.77 E.09444
G1 X146.798 Y132.094 E.07228
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X138.932 Y142.339 E.023
G1 X134.094 Y144.798 E.16675
G1 X128.736 Y145.651 E.1667
G1 X128 Y145.787 E.02303
G1 X127.243 Y145.651 E.02363
G1 X121.866 Y144.798 E.16728
G1 X116.365 Y141.988 E.1898
G1 X111.971 Y137.594 E.19095
G1 X111.621 Y136.932 E.023
G1 X109.162 Y132.095 E.16674
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.224 Y117.762 E.07239
G1 X111.972 Y114.365 E.11737
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.74 Y106.329 E.02302
G1 X134.095 Y107.162 E.16653
G1 X138.932 Y109.621 E.16674
G1 X139.594 Y109.971 E.023
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.651 Y125.243 E.16728
G1 X147.776 Y125.94 E.02178
; CHANGE_LAYER
; Z_HEIGHT: 87.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.651 Y126.736 E-.30611
G1 X147.459 Y127.915 E-.45389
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z87.6
G1 E.8 F2400
G1 F2400
G1 X147.653 Y126.724 E.02264
G1 X147.153 Y129.807 E.09598
G1 X146.798 Y132.094 E.07112
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X138.943 Y142.334 E.02261
G1 X134.094 Y144.798 E.16714
G1 X128.724 Y145.653 E.16708
G1 X128 Y145.787 E.02265
G1 X127.255 Y145.653 E.02324
G1 X121.866 Y144.798 E.16767
G1 X116.365 Y141.988 E.1898
G1 X111.971 Y137.594 E.19095
G1 X111.626 Y136.943 E.02261
G1 X109.162 Y132.095 E.16713
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X110.207 Y117.795 E.07126
G1 X111.972 Y114.365 E.11851
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.727 Y106.327 E.02264
G1 X134.095 Y107.162 E.1669
G1 X138.943 Y109.627 E.16713
G1 X139.594 Y109.971 E.02261
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.653 Y125.255 E.16767
G1 X147.776 Y125.94 E.02139
; CHANGE_LAYER
; Z_HEIGHT: 87.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.653 Y126.724 E-.30141
G1 X147.46 Y127.915 E-.45859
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z87.8
G1 E.8 F2400
G1 F2400
G1 X147.655 Y126.712 E.02226
G1 X147.147 Y129.844 E.09751
G1 X146.798 Y132.094 E.06997
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X138.954 Y142.328 E.02224
G1 X134.094 Y144.798 E.16751
G1 X128.712 Y145.655 E.16746
G1 X128 Y145.787 E.02227
G1 X127.268 Y145.655 E.02285
G1 X121.866 Y144.798 E.16806
G1 X116.365 Y141.988 E.1898
G1 X111.971 Y137.594 E.19095
G1 X111.632 Y136.954 E.02224
G1 X109.162 Y132.095 E.1675
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.19 Y117.828 E.0701
G1 X111.972 Y114.365 E.11966
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.715 Y106.326 E.02226
G1 X134.095 Y107.162 E.16728
G1 X138.954 Y109.632 E.1675
G1 X139.594 Y109.971 E.02224
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.655 Y125.268 E.16806
G1 X147.776 Y125.94 E.021
; CHANGE_LAYER
; Z_HEIGHT: 88
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.655 Y126.712 E-.29671
G1 X147.46 Y127.915 E-.46329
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z88
G1 E.8 F2400
G1 F2400
G1 X147.658 Y126.7 E.02188
G1 X147.141 Y129.881 E.09904
G1 X146.798 Y132.094 E.06881
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X138.965 Y142.322 E.02186
G1 X134.094 Y144.798 E.16789
G1 X128.7 Y145.658 E.16784
G1 X128 Y145.787 E.02189
G1 X127.28 Y145.657 E.02246
G1 X121.866 Y144.798 E.16845
G1 X116.365 Y141.988 E.1898
G1 X111.971 Y137.594 E.19095
G1 X111.638 Y136.965 E.02186
G1 X109.162 Y132.095 E.16787
M73 P90 R4
G1 X108.213 Y126 E.18954
G1 X109.162 Y119.865 E.19075
G1 X110.173 Y117.863 E.06892
G1 X111.972 Y114.365 E.12084
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.703 Y106.324 E.02188
G1 X134.095 Y107.162 E.16766
G1 X138.965 Y109.638 E.16787
G1 X139.594 Y109.971 E.02186
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.657 Y125.28 E.16845
G1 X147.776 Y125.94 E.02061
; CHANGE_LAYER
; Z_HEIGHT: 88.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.658 Y126.7 E-.29202
G1 X147.46 Y127.915 E-.46798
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z88.2
G1 E.8 F2400
G1 F2400
G1 X147.66 Y126.688 E.0215
G1 X147.135 Y129.919 E.10058
G1 X146.798 Y132.094 E.06766
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X138.976 Y142.316 E.02148
G1 X134.094 Y144.798 E.16827
G1 X128.688 Y145.66 E.16822
G1 X128 Y145.787 E.02151
G1 X127.293 Y145.66 E.02207
G1 X121.866 Y144.798 E.16884
G1 X116.365 Y141.988 E.1898
G1 X111.971 Y137.594 E.19095
G1 X111.644 Y136.976 E.02148
G1 X109.162 Y132.095 E.16826
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X110.156 Y117.896 E.06779
G1 X111.972 Y114.365 E.12198
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.691 Y106.322 E.0215
G1 X134.095 Y107.162 E.16804
G1 X138.976 Y109.644 E.16826
G1 X139.594 Y109.971 E.02148
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.66 Y125.293 E.16884
G1 X147.776 Y125.94 E.02022
; CHANGE_LAYER
; Z_HEIGHT: 88.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.66 Y126.688 E-.28732
G1 X147.46 Y127.915 E-.47268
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z88.4
G1 E.8 F2400
G1 F2400
G1 X147.662 Y126.675 E.02112
G1 X147.13 Y129.956 E.10211
G1 X146.798 Y132.094 E.06651
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X138.987 Y142.311 E.02111
G1 X134.094 Y144.798 E.16864
G1 X128.676 Y145.662 E.1686
G1 X128 Y145.787 E.02113
G1 X127.305 Y145.662 E.02168
G1 X121.866 Y144.798 E.16923
G1 X116.365 Y141.988 E.1898
G1 X111.971 Y137.594 E.19095
G1 X111.649 Y136.987 E.02111
G1 X109.162 Y132.095 E.16863
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X110.14 Y117.929 E.06663
G1 X111.972 Y114.365 E.12313
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.679 Y106.32 E.02113
G1 X134.095 Y107.162 E.16842
G1 X138.987 Y109.649 E.16863
G1 X139.594 Y109.971 E.02111
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.662 Y125.305 E.16923
G1 X147.776 Y125.94 E.01983
; CHANGE_LAYER
; Z_HEIGHT: 88.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.662 Y126.675 E-.28262
G1 X147.461 Y127.915 E-.47738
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z88.6
G1 E.8 F2400
G1 F2400
G1 X147.124 Y129.993 E.12438
G1 X146.798 Y132.094 E.06535
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X138.998 Y142.305 E.02073
G1 X134.094 Y144.798 E.16902
G1 X128.663 Y145.664 E.16898
G1 X128 Y145.787 E.02075
G1 X127.318 Y145.664 E.02129
G1 X121.866 Y144.798 E.16962
G1 X116.365 Y141.988 E.1898
G1 X111.971 Y137.594 E.19095
G1 X111.655 Y136.998 E.02073
G1 X109.162 Y132.095 E.16901
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X110.123 Y117.963 E.06547
G1 X111.972 Y114.365 E.12429
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.667 Y106.318 E.02075
G1 X134.095 Y107.162 E.16879
G1 X138.998 Y109.655 E.16901
G1 X139.594 Y109.971 E.02073
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.664 Y125.318 E.16962
G1 X147.776 Y125.94 E.01944
; CHANGE_LAYER
; Z_HEIGHT: 88.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.458 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z88.8
G1 E.8 F2400
G1 F2400
G1 X147.118 Y130.03 E.12554
G1 X146.798 Y132.094 E.0642
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X139.009 Y142.299 E.02034
G1 X134.094 Y144.798 E.16941
G1 X128.651 Y145.666 E.16936
G1 X128 Y145.787 E.02037
G1 X127.33 Y145.666 E.0209
G1 X121.866 Y144.798 E.17001
G1 X116.365 Y141.988 E.1898
G1 X111.971 Y137.594 E.19095
G1 X111.661 Y137.009 E.02034
G1 X109.162 Y132.095 E.1694
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X110.106 Y117.996 E.06432
G1 X111.972 Y114.365 E.12545
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.654 Y106.316 E.02037
G1 X134.095 Y107.162 E.16917
G1 X139.009 Y109.661 E.1694
G1 X139.594 Y109.971 E.02034
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.666 Y125.33 E.17001
G1 X147.776 Y125.94 E.01905
; CHANGE_LAYER
; Z_HEIGHT: 89
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.458 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z89
G1 E.8 F2400
G1 F2400
G1 X147.112 Y130.067 E.12669
G1 X146.798 Y132.094 E.06304
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X139.019 Y142.293 E.01997
G1 X134.094 Y144.798 E.16978
G1 X128.639 Y145.669 E.16974
G1 X128 Y145.787 E.01999
G1 X121.866 Y144.798 E.1909
G1 X116.365 Y141.988 E.1898
G1 X111.971 Y137.594 E.19095
G1 X111.667 Y137.019 E.01997
G1 X109.162 Y132.095 E.16977
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X110.089 Y118.03 E.06316
G1 X111.972 Y114.365 E.1266
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.642 Y106.314 E.01999
G1 X134.095 Y107.162 E.16955
G1 X139.019 Y109.667 E.16977
G1 X139.594 Y109.971 E.01997
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.777 Y125.94 E.18906
; CHANGE_LAYER
; Z_HEIGHT: 89.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.459 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z89.2
G1 E.8 F2400
G1 F2400
G1 X147.106 Y130.104 E.12784
G1 X146.798 Y132.094 E.06189
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X139.03 Y142.288 E.01959
G1 X134.094 Y144.798 E.17016
G1 X128.627 Y145.671 E.17012
G1 X128 Y145.787 E.01961
G1 X121.866 Y144.798 E.1909
G1 X116.365 Y141.988 E.1898
G1 X111.971 Y137.594 E.19095
G1 X111.672 Y137.03 E.01959
G1 X109.162 Y132.095 E.17014
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X110.072 Y118.064 E.062
G1 X111.972 Y114.365 E.12776
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.63 Y106.312 E.01961
G1 X134.095 Y107.162 E.16993
G1 X139.03 Y109.672 E.17014
G1 X139.594 Y109.971 E.01959
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.777 Y125.94 E.18906
; CHANGE_LAYER
; Z_HEIGHT: 89.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.459 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z89.4
G1 E.8 F2400
G1 F1920
M73 P91 R4
G1 X147.101 Y130.141 E.12899
G1 X146.798 Y132.094 E.06074
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X134.094 Y144.798 E.18975
G1 X128.615 Y145.673 E.1705
G1 X127.998 Y145.787 E.01928
G1 X121.866 Y144.798 E.19084
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X109.162 Y132.095 E.18974
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X110.055 Y118.097 E.06085
G1 X111.972 Y114.365 E.12892
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.618 Y106.31 E.01923
G1 X134.095 Y107.162 E.17031
G1 X139.041 Y109.678 E.17053
G1 X139.594 Y109.971 E.01921
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.94 E.18906
; CHANGE_LAYER
; Z_HEIGHT: 89.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.459 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z89.6
G1 E.8 F2400
G1 F2400
G1 X147.095 Y130.178 E.13014
G1 X146.798 Y132.094 E.05959
M73 P91 R3
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X134.094 Y144.798 E.18975
G1 X128.603 Y145.675 E.17088
G1 X127.998 Y145.787 E.0189
G1 X121.866 Y144.798 E.19084
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X109.162 Y132.095 E.18974
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X110.038 Y118.131 E.05969
G1 X111.972 Y114.365 E.13007
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.606 Y106.308 E.01886
G1 X134.095 Y107.162 E.17068
G1 X139.052 Y109.684 E.1709
G1 X139.594 Y109.971 E.01884
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.94 E.18906
; CHANGE_LAYER
; Z_HEIGHT: 89.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.46 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z89.8
G1 E.8 F2400
G1 F2400
G1 X147.089 Y130.215 E.1313
G1 X146.798 Y132.094 E.05844
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X134.094 Y144.798 E.18975
G1 X128.591 Y145.678 E.17126
G1 X127.998 Y145.787 E.01852
G1 X121.866 Y144.798 E.19084
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X109.162 Y132.095 E.18974
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X110.021 Y118.164 E.05853
G1 X111.972 Y114.365 E.13123
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.594 Y106.306 E.01848
G1 X134.095 Y107.162 E.17106
G1 X139.063 Y109.69 E.17128
G1 X139.594 Y109.971 E.01846
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.94 E.18906
; CHANGE_LAYER
; Z_HEIGHT: 90
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.46 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z90
G1 E.8 F2400
G1 F2400
G1 X147.084 Y130.252 E.13245
G1 X146.798 Y132.094 E.05728
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X134.094 Y144.798 E.18975
G1 X128.578 Y145.68 E.17164
G1 X127.998 Y145.787 E.01814
G1 X121.866 Y144.798 E.19084
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X109.162 Y132.095 E.18974
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X110.004 Y118.198 E.05738
G1 X111.972 Y114.365 E.13239
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.582 Y106.304 E.0181
G1 X134.095 Y107.162 E.17144
G1 X139.074 Y109.696 E.17167
G1 X139.594 Y109.971 E.01807
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.94 E.18906
; CHANGE_LAYER
; Z_HEIGHT: 90.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.46 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z90.2
G1 E.8 F2400
G1 F2400
G1 X147.078 Y130.289 E.13361
G1 X146.798 Y132.094 E.05613
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X134.094 Y144.798 E.18975
G1 X128.566 Y145.682 E.17202
G1 X127.998 Y145.787 E.01776
G1 X121.866 Y144.798 E.19084
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X109.162 Y132.095 E.18974
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.987 Y118.232 E.05622
G1 X111.972 Y114.365 E.13355
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.569 Y106.303 E.01772
G1 X134.095 Y107.162 E.17182
G1 X139.085 Y109.701 E.17204
G1 X139.594 Y109.971 E.0177
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.94 E.18906
; CHANGE_LAYER
; Z_HEIGHT: 90.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.46 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z90.4
G1 E.8 F2400
G1 F2400
G1 X147.072 Y130.327 E.13476
G1 X146.798 Y132.094 E.05497
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X134.094 Y144.798 E.18975
G1 X128.554 Y145.684 E.1724
G1 X127.998 Y145.787 E.01738
G1 X121.866 Y144.798 E.19084
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X109.162 Y132.095 E.18974
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.97 Y118.265 E.05506
G1 X111.972 Y114.365 E.1347
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.557 Y106.301 E.01734
G1 X134.095 Y107.162 E.1722
G1 X139.096 Y109.707 E.17241
G1 X139.594 Y109.971 E.01732
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.94 E.18906
; CHANGE_LAYER
; Z_HEIGHT: 90.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.46 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z90.6
G1 E.8 F2400
G1 F2400
G1 X147.066 Y130.364 E.13592
G1 X146.798 Y132.094 E.05382
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X134.094 Y144.798 E.18975
G1 X127.998 Y145.787 E.18978
G1 X121.866 Y144.798 E.19084
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X109.162 Y132.095 E.18974
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.953 Y118.299 E.05391
G1 X111.972 Y114.365 E.13586
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.545 Y106.299 E.01696
G1 X134.095 Y107.162 E.17258
G1 X139.107 Y109.713 E.1728
G1 X139.594 Y109.971 E.01694
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.94 E.18906
; CHANGE_LAYER
; Z_HEIGHT: 90.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.46 Y127.915 E-.76
; WIPE_END
M73 P92 R3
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z90.8
G1 E.8 F2400
G1 F2400
G1 X147.06 Y130.401 E.13707
G1 X146.798 Y132.094 E.05266
G1 X143.988 Y137.595 E.18979
G1 X139.594 Y141.989 E.19095
G1 X134.094 Y144.798 E.18975
G1 X127.998 Y145.787 E.18978
G1 X121.866 Y144.798 E.19084
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X109.162 Y132.095 E.18974
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.936 Y118.332 E.05275
G1 X111.972 Y114.365 E.13701
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.533 Y106.297 E.01659
G1 X134.095 Y107.162 E.17295
G1 X139.117 Y109.719 E.17317
G1 X139.594 Y109.971 E.01657
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.94 E.18906
; CHANGE_LAYER
; Z_HEIGHT: 91
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.46 Y127.915 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z91
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.128 Y142.236 E.01619
G1 X134.094 Y144.798 E.17357
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.724 Y137.128 E.01619
G1 X109.162 Y132.095 E.17355
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.919 Y118.366 E.05159
G1 X111.972 Y114.365 E.13817
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.521 Y106.295 E.01621
G1 X134.095 Y107.162 E.17333
G1 X139.128 Y109.724 E.17355
G1 X139.594 Y109.971 E.01619
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 91.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z91.2
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.139 Y142.23 E.0158
G1 X134.094 Y144.798 E.17396
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.73 Y137.139 E.0158
G1 X109.162 Y132.095 E.17394
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.902 Y118.4 E.05044
G1 X111.972 Y114.365 E.13933
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.509 Y106.293 E.01583
G1 X134.095 Y107.162 E.17371
G1 X139.139 Y109.73 E.17394
G1 X139.594 Y109.971 E.0158
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 91.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z91.4
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.15 Y142.224 E.01543
G1 X134.094 Y144.798 E.17433
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.736 Y137.15 E.01543
G1 X109.162 Y132.095 E.17431
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.885 Y118.433 E.04928
G1 X111.972 Y114.365 E.14048
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.496 Y106.291 E.01545
G1 X134.095 Y107.162 E.17409
G1 X139.15 Y109.736 E.17431
G1 X139.594 Y109.971 E.01543
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 91.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z91.6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.161 Y142.218 E.01505
G1 X134.094 Y144.798 E.17471
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.742 Y137.161 E.01506
G1 X109.162 Y132.095 E.17468
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.868 Y118.467 E.04813
G1 X111.972 Y114.365 E.14164
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.484 Y106.289 E.01507
G1 X134.095 Y107.162 E.17447
G1 X139.161 Y109.742 E.17468
G1 X139.594 Y109.971 E.01505
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 91.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z91.8
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.172 Y142.213 E.01467
G1 X134.094 Y144.798 E.17509
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.747 Y137.172 E.01467
G1 X109.162 Y132.095 E.17507
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.851 Y118.5 E.04697
G1 X111.972 Y114.365 E.1428
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.472 Y106.287 E.01469
G1 X134.095 Y107.162 E.17484
G1 X139.172 Y109.747 E.17507
G1 X139.594 Y109.971 E.01467
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 92
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z92
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.183 Y142.207 E.0143
G1 X134.094 Y144.798 E.17546
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.753 Y137.183 E.0143
G1 X109.162 Y132.095 E.17544
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
M73 P93 R3
G1 X109.834 Y118.534 E.04581
G1 X111.972 Y114.365 E.14395
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.46 Y106.285 E.01432
G1 X134.095 Y107.162 E.17522
G1 X139.183 Y109.753 E.17544
G1 X139.594 Y109.971 E.0143
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 92.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z92.2
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.193 Y142.201 E.01392
G1 X134.094 Y144.798 E.17584
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.759 Y137.193 E.01392
G1 X109.162 Y132.095 E.17582
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.817 Y118.568 E.04466
G1 X111.972 Y114.365 E.14511
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.448 Y106.283 E.01394
G1 X134.095 Y107.162 E.1756
G1 X139.193 Y109.759 E.17582
G1 X139.594 Y109.971 E.01392
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 92.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z92.4
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.205 Y142.195 E.01353
G1 X134.094 Y144.798 E.17623
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.765 Y137.205 E.01353
G1 X109.162 Y132.095 E.17621
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.8 Y118.601 E.0435
G1 X111.972 Y114.365 E.14627
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.436 Y106.281 E.01356
G1 X134.095 Y107.162 E.17598
G1 X139.205 Y109.765 E.17621
G1 X139.594 Y109.971 E.01353
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 92.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
; WIPE_END
G1 E-.04 F2400
; layer num/total_layer_count: 463/500
; update layer progress
M73 L463
M991 S0 P462 ;notify layer change
G17
M73 P93 R2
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z92.6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.215 Y142.19 E.01317
G1 X134.094 Y144.798 E.17659
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.77 Y137.215 E.01317
G1 X109.162 Y132.095 E.17657
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.783 Y118.636 E.0423
G1 X111.972 Y114.365 E.14747
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.423 Y106.279 E.01318
G1 X134.095 Y107.162 E.17636
G1 X139.215 Y109.77 E.17657
G1 X139.594 Y109.971 E.01317
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 92.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z92.8
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.226 Y142.184 E.01279
G1 X134.094 Y144.798 E.17698
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.776 Y137.226 E.01279
G1 X109.162 Y132.095 E.17695
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.766 Y118.668 E.04119
G1 X111.972 Y114.365 E.14858
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.411 Y106.278 E.0128
G1 X134.095 Y107.162 E.17674
G1 X139.226 Y109.776 E.17695
G1 X139.594 Y109.971 E.01279
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 93
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z93
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.237 Y142.178 E.0124
G1 X134.094 Y144.798 E.17736
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.782 Y137.237 E.0124
G1 X109.162 Y132.095 E.17734
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.749 Y118.703 E.03999
G1 X111.972 Y114.365 E.14978
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.399 Y106.276 E.01243
G1 X134.095 Y107.162 E.17711
G1 X139.237 Y109.782 E.17734
G1 X139.594 Y109.971 E.0124
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 93.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z93.2
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.248 Y142.172 E.01204
G1 X134.094 Y144.798 E.17772
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.788 Y137.248 E.01204
G1 X109.162 Y132.095 E.1777
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.732 Y118.736 E.03887
G1 X111.972 Y114.365 E.15089
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.387 Y106.274 E.01205
G1 X134.095 Y107.162 E.17749
G1 X139.248 Y109.788 E.1777
G1 X139.594 Y109.971 E.01204
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 93.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z93.4
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
M73 P94 R2
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.259 Y142.167 E.01165
G1 X134.094 Y144.798 E.17811
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.793 Y137.259 E.01165
G1 X109.162 Y132.095 E.17809
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.715 Y118.77 E.03768
G1 X111.972 Y114.365 E.15209
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.375 Y106.272 E.01167
G1 X134.095 Y107.162 E.17787
G1 X139.259 Y109.793 E.17809
G1 X139.594 Y109.971 E.01165
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 93.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z93.6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.27 Y142.161 E.01126
G1 X134.094 Y144.798 E.1785
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.799 Y137.27 E.01126
G1 X109.162 Y132.095 E.17848
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.699 Y118.803 E.03656
G1 X111.972 Y114.365 E.15321
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.363 Y106.27 E.01129
G1 X134.095 Y107.162 E.17825
G1 X139.27 Y109.799 E.17848
G1 X139.594 Y109.971 E.01126
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 93.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z93.8
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.28 Y142.155 E.0109
G1 X134.094 Y144.798 E.17886
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.805 Y137.28 E.0109
G1 X109.162 Y132.095 E.17884
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.682 Y118.836 E.0354
G1 X111.972 Y114.365 E.15436
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.35 Y106.268 E.01091
G1 X134.095 Y107.162 E.17863
G1 X139.28 Y109.805 E.17884
G1 X139.594 Y109.971 E.0109
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 94
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z94
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.291 Y142.149 E.01052
G1 X134.094 Y144.798 E.17925
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.811 Y137.291 E.01052
G1 X109.162 Y132.095 E.17922
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.664 Y118.871 E.03421
G1 X111.972 Y114.365 E.15556
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.338 Y106.266 E.01053
G1 X134.095 Y107.162 E.179
G1 X139.291 Y109.811 E.17922
G1 X139.594 Y109.971 E.01052
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 94.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z94.2
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.302 Y142.144 E.01014
G1 X134.094 Y144.798 E.17962
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.816 Y137.302 E.01014
G1 X109.162 Y132.095 E.1796
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.648 Y118.904 E.03309
G1 X111.972 Y114.365 E.15668
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.326 Y106.264 E.01016
G1 X134.095 Y107.162 E.17938
G1 X139.302 Y109.816 E.1796
G1 X139.594 Y109.971 E.01014
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 94.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z94.4
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.313 Y142.138 E.00977
G1 X134.094 Y144.798 E.17999
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.822 Y137.313 E.00977
G1 X109.162 Y132.095 E.17997
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.63 Y118.938 E.0319
G1 X111.972 Y114.365 E.15787
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.314 Y106.262 E.00978
G1 X134.095 Y107.162 E.17976
G1 X139.313 Y109.822 E.17997
G1 X139.594 Y109.971 E.00977
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 94.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z94.6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.324 Y142.132 E.00938
G1 X134.094 Y144.798 E.18038
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.828 Y137.324 E.00938
G1 X109.162 Y132.095 E.18036
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.614 Y118.971 E.03078
G1 X111.972 Y114.365 E.15899
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.302 Y106.26 E.0094
G1 X134.095 Y107.162 E.18014
G1 X139.324 Y109.828 E.18036
G1 X139.594 Y109.971 E.00938
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
M73 P95 R2
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 94.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z94.8
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.335 Y142.126 E.009
G1 X134.094 Y144.798 E.18076
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.834 Y137.335 E.009
G1 X109.162 Y132.095 E.18074
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.597 Y119.004 E.02962
G1 X111.972 Y114.365 E.16015
G1 X116.365 Y109.972 E.19091
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.29 Y106.258 E.00902
G1 X134.094 Y107.162 E.18052
G1 X139.335 Y109.834 E.18074
G1 X139.594 Y109.971 E.009
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 95
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z95
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.346 Y142.12 E.00862
G1 X134.094 Y144.798 E.18115
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.84 Y137.346 E.00862
G1 X109.162 Y132.094 E.18113
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.579 Y119.039 E.02843
G1 X111.972 Y114.365 E.16134
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.278 Y106.256 E.00864
G1 X134.094 Y107.162 E.18089
G1 X139.346 Y109.84 E.18113
G1 X139.594 Y109.971 E.00862
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 95.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z95.2
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.356 Y142.115 E.00825
G1 X134.094 Y144.798 E.18151
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.845 Y137.356 E.00826
G1 X109.162 Y132.095 E.18148
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.563 Y119.072 E.02731
G1 X111.972 Y114.365 E.16246
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.265 Y106.255 E.00826
G1 X134.095 Y107.162 E.18127
G1 X139.356 Y109.845 E.18149
G1 X139.594 Y109.971 E.00825
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 95.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z95.4
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.368 Y142.109 E.00787
G1 X134.094 Y144.798 E.18189
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.971 Y137.594 E.19095
G1 X111.851 Y137.368 E.00787
G1 X109.162 Y132.094 E.18187
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.546 Y119.105 E.02615
G1 X111.972 Y114.365 E.16362
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.253 Y106.253 E.00789
G1 X134.094 Y107.162 E.18165
G1 X139.368 Y109.851 E.18187
G1 X139.594 Y109.971 E.00787
M73 P95 R1
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 95.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z95.6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.379 Y142.103 E.00748
G1 X134.094 Y144.798 E.18228
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.529 Y119.139 E.02499
G1 X111.972 Y114.365 E.16477
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.241 Y106.251 E.00751
G1 X134.094 Y107.162 E.18203
G1 X139.379 Y109.857 E.18226
G1 X139.594 Y109.971 E.00748
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 95.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z95.8
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.389 Y142.098 E.00712
G1 X134.094 Y144.798 E.18264
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.512 Y119.172 E.02384
G1 X111.972 Y114.365 E.16593
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.229 Y106.249 E.00713
G1 X134.094 Y107.162 E.18241
G1 X139.389 Y109.862 E.18262
G1 X139.594 Y109.971 E.00712
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 96
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z96
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.4 Y142.092 E.00673
G1 X134.094 Y144.798 E.18303
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
M73 P96 R1
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.495 Y119.206 E.02268
G1 X111.972 Y114.365 E.16709
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.217 Y106.247 E.00675
G1 X134.094 Y107.162 E.18279
G1 X139.4 Y109.868 E.18301
G1 X139.594 Y109.971 E.00673
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 96.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z96.2
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.411 Y142.086 E.00635
G1 X134.094 Y144.798 E.18341
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.478 Y119.24 E.02153
G1 X111.972 Y114.365 E.16824
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.205 Y106.245 E.00637
G1 X134.094 Y107.162 E.18316
G1 X139.411 Y109.874 E.18339
G1 X139.594 Y109.971 E.00635
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 96.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z96.4
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.422 Y142.08 E.00599
G1 X134.094 Y144.798 E.18378
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.461 Y119.273 E.02037
G1 X111.972 Y114.365 E.1694
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.192 Y106.243 E.00599
G1 X134.094 Y107.162 E.18354
G1 X139.422 Y109.88 E.18376
G1 X139.594 Y109.971 E.00599
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 96.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z96.6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.433 Y142.074 E.0056
G1 X134.094 Y144.798 E.18416
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.444 Y119.307 E.01921
G1 X111.972 Y114.365 E.17056
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.18 Y106.241 E.00562
G1 X134.094 Y107.162 E.18392
G1 X139.433 Y109.886 E.18414
G1 X139.594 Y109.971 E.0056
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 96.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z96.8
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.444 Y142.069 E.00522
G1 X134.094 Y144.798 E.18454
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.427 Y119.34 E.01806
G1 X111.972 Y114.365 E.17171
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.168 Y106.239 E.00524
G1 X134.094 Y107.162 E.1843
G1 X139.444 Y109.891 E.18452
G1 X139.594 Y109.971 E.00522
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 97
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z97
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.455 Y142.063 E.00483
G1 X134.094 Y144.798 E.18493
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.41 Y119.374 E.0169
G1 X111.972 Y114.365 E.17287
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.156 Y106.237 E.00486
G1 X134.094 Y107.162 E.18468
G1 X139.455 Y109.897 E.18491
G1 X139.594 Y109.971 E.00483
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 97.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z97.2
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.465 Y142.057 E.00447
G1 X134.094 Y144.798 E.18529
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.393 Y119.408 E.01574
G1 X111.972 Y114.365 E.17403
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.144 Y106.235 E.00448
G1 X134.094 Y107.162 E.18505
G1 X139.465 Y109.903 E.18527
G1 X139.594 Y109.971 E.00447
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 97.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z97.4
G1 E.8 F2400
G1 F1920
M73 P97 R1
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.476 Y142.051 E.00408
G1 X134.094 Y144.798 E.18568
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.376 Y119.441 E.01459
G1 X111.972 Y114.365 E.17518
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.132 Y106.233 E.0041
G1 X134.094 Y107.162 E.18543
G1 X139.476 Y109.909 E.18566
G1 X139.594 Y109.971 E.00408
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 97.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z97.6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.487 Y142.046 E.00371
G1 X134.094 Y144.798 E.18606
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.18981
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.359 Y119.475 E.01343
G1 X111.972 Y114.365 E.17634
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.119 Y106.231 E.00372
G1 X134.094 Y107.162 E.18581
G1 X139.487 Y109.914 E.18603
G1 X139.594 Y109.971 E.00371
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.18981
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 97.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z97.8
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.498 Y142.04 E.00333
G1 X134.094 Y144.798 E.18643
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.342 Y119.508 E.01227
G1 X111.972 Y114.365 E.1775
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.107 Y106.23 E.00335
G1 X134.094 Y107.162 E.18619
G1 X139.498 Y109.92 E.18641
G1 X139.594 Y109.971 E.00333
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 98
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z98
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.509 Y142.034 E.00294
G1 X134.094 Y144.798 E.18682
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.325 Y119.542 E.01112
G1 X111.972 Y114.365 E.17865
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.095 Y106.228 E.00297
G1 X134.094 Y107.162 E.18657
G1 X139.509 Y109.926 E.1868
G1 X139.594 Y109.971 E.00294
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 98.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z98.2
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.52 Y142.028 E.00256
G1 X134.094 Y144.798 E.1872
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.308 Y119.576 E.00996
G1 X111.972 Y114.365 E.17981
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.083 Y106.226 E.00259
G1 X134.094 Y107.162 E.18695
G1 X139.52 Y109.932 E.18718
G1 X139.594 Y109.971 E.00256
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 98.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z98.4
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.531 Y142.023 E.00219
G1 X134.094 Y144.798 E.18757
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
M73 P97 R0
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.292 Y119.609 E.0088
G1 X111.972 Y114.365 E.18097
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.071 Y106.224 E.00221
G1 X134.094 Y107.162 E.18732
G1 X139.531 Y109.937 E.18755
G1 X139.594 Y109.971 E.00219
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 98.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z98.6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.542 Y142.017 E.00181
G1 X134.094 Y144.798 E.18795
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.275 Y119.643 E.00765
G1 X111.972 Y114.365 E.18212
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.059 Y106.222 E.00183
G1 X134.094 Y107.162 E.1877
G1 X139.542 Y109.943 E.18793
G1 X139.594 Y109.971 E.00181
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 98.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
M73 P98 R0
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z98.8
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.594 Y141.989 E.19095
G1 X139.553 Y142.011 E.00143
G1 X134.094 Y144.798 E.18834
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19075
G1 X109.258 Y119.676 E.00649
G1 X111.972 Y114.365 E.18328
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128 Y106.213 E.19073
G1 X128.046 Y106.22 E.00146
G1 X134.094 Y107.162 E.18808
G1 X139.553 Y109.949 E.18831
G1 X139.594 Y109.971 E.00143
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 99
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z99
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.564 Y142.005 E.19195
G1 X134.094 Y144.798 E.18871
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19076
G1 X109.24 Y119.711 E.0053
G1 X111.972 Y114.365 E.18447
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128.034 Y106.218 E.19176
G1 X134.094 Y107.162 E.18846
G1 X139.564 Y109.955 E.18869
G1 X143.988 Y114.365 E.19195
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 99.2
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z99.2
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.574 Y142 E.1916
G1 X134.094 Y144.798 E.18908
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19076
G1 X109.223 Y119.745 E.00414
G1 X111.972 Y114.365 E.18562
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128.022 Y106.216 E.1914
G1 X134.094 Y107.162 E.18884
G1 X139.594 Y109.971 E.18974
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 99.4
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z99.4
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.585 Y141.994 E.19124
G1 X134.094 Y144.798 E.18946
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19076
G1 X109.206 Y119.778 E.00299
G1 X111.972 Y114.365 E.18678
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128.01 Y106.214 E.19104
G1 X134.094 Y107.162 E.18922
G1 X139.594 Y109.971 E.18974
G1 X143.988 Y114.365 E.19095
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 99.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z99.6
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.1898
G1 X139.568 Y142.002 E.1918
G1 X134.094 Y144.798 E.18887
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19076
G1 X111.972 Y114.365 E.18977
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128.03 Y106.217 E.19164
G1 X134.095 Y107.162 E.18861
G1 X139.595 Y109.972 E.18977
G1 X143.988 Y114.365 E.1909
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 99.8
; LAYER_HEIGHT: 0.200005
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
G1 Z99.8
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.579 Y141.997 E.19144
G1 X134.094 Y144.798 E.18925
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19076
G1 X111.972 Y114.365 E.18977
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128.018 Y106.215 E.19128
G1 X134.095 Y107.162 E.18898
G1 X139.595 Y109.972 E.18977
G1 X143.988 Y114.365 E.1909
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; CHANGE_LAYER
; Z_HEIGHT: 100
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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
; OBJECT_ID: 420
G1 X147.787 Y126
M73 P99 R0
G1 Z100
G1 E.8 F2400
G1 F2400
G1 X146.798 Y132.094 E.1897
G1 X143.988 Y137.595 E.18981
G1 X139.59 Y141.991 E.19107
G1 X134.094 Y144.798 E.18963
G1 X128 Y145.787 E.1897
G1 X121.866 Y144.798 E.19091
G1 X116.365 Y141.988 E.1898
G1 X111.972 Y137.595 E.1909
G1 X109.162 Y132.094 E.18979
G1 X108.213 Y126 E.18953
G1 X109.162 Y119.865 E.19074
G1 X111.972 Y114.365 E.18978
G1 X116.365 Y109.972 E.1909
G1 X121.865 Y107.162 E.18978
G1 X128.006 Y106.213 E.19092
G1 X134.094 Y107.162 E.18934
G1 X139.595 Y109.972 E.18979
G1 X143.988 Y114.365 E.1909
G1 X146.798 Y119.866 E.1898
G1 X147.778 Y125.941 E.18907
; close powerlost recovery
M1003 S0
; WIPE_START
G1 F2400
G1 X147.463 Y127.916 E-.76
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

