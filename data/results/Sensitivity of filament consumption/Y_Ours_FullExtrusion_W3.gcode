; Pipeline: multi-wall with helical, sensitivity of filament consumption
; Source input: Y(GenBambu).gcode
; LayerHeight: 0.200000
; Wall count: 3
; Extrusion feedrate:2400.000000 mm/min
; Travel feedrate: 20000.000000mm/min
; Nozzle tip envelope: 10.000000 x 10.000000 x 0.200000 mm
; Nozzle head envelope: 60.000000 x 60.000000 x 35.000000 mm
M83 ; Force Relative Extrusion
; LAYER_HEIGHT: 0.200000
; LINE_WIDTH: 0.379500
; BambuStudio 02.02.02.56

; Bambu Settings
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
; different_settings_to_system = bridge_speed;brim_type;default_acceleration;enable_arc_fitting;enable_overhang_speed;gap_infill_speed;initial_layer_acceleration;initial_layer_infill_speed;initial_layer_speed;initial_layer_travel_acceleration;inner_wall_speed;internal_solid_infill_speed;outer_wall_acceleration;outer_wall_speed;small_perimeter_speed;small_perimeter_threshold;sparse_infill_acceleration;sparse_infill_speed;support_interface_speed;support_speed;top_surface_acceleration;top_surface_speed;travel_acceleration;travel_speed;vertical_shell_speed;;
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
; infill_wall_overlap = 15%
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
; skeleton_infill_density = 15%
; skeleton_infill_line_width = 0.45
; skin_infill_density = 15%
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
; smooth_speed_discontinuity_area = 1
; solid_infill_filament = 1
; sparse_infill_acceleration = 0
; sparse_infill_anchor = 400%
; sparse_infill_anchor_max = 20
; sparse_infill_density = 15%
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
; top_color_penetration_layers = 5
; top_one_wall_type = all top
; top_shell_layers = 5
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
; wall_loops = 2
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
; wipe_tower_y = 220.343
; wrapping_detection_gcode = 
; wrapping_detection_layers = 20
; wrapping_exclude_area = 
; xy_contour_compensation = 0
; xy_hole_compensation = 0
; z_direction_outwall_speed_continuous = 0
; z_hop = 0.4
; z_hop_types = Auto Lift
; CONFIG_BLOCK_END

M73 P0 R232
M201 X20000 Y20000 Z500 E5000
M203 X500 Y500 Z20 E30
M204 P20000 R5000 T20000
M205 X9.00 Y9.00 Z3.00 E2.50
M106 S0
M106 P2 S0
M104 S75 
M710 A1 S255 
M290 X40 Y40 Z2.6666666
G91
M17 Z0.4 
G380 S2 Z30 F300 
G380 S2 Z-25 F300 
G1 Z5 F300
G90
M17 X1.2 Y1.2 Z0.75 
M960 S5 P1 
G90
M220 S100 
M221 S100 
M73.2   R1.0 
M1002 set_gcode_claim_speed_level : 5
M221 X0 Y0 Z0 
G29.1 Z0 
M204 S10000 

M1002 gcode_claim_action : 2
M140 S55 
M190 S55 




    
    M106 P3 S180
    

M106 P2 S100 

M104 S220 
G91
G0 Z10 F1200
G90
G28 X
M975 S1 
G1 X60 F12000
G1 Y245
G1 Y265 F3000
M620 M
M620 S0A   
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


M412 S1 

M109 S250 
M106 P1 S0
G92 E0
M73 P0 R231
G1 E50 F2400
M400
M104 S220
G92 E0
M73 P2 R227
G1 E50 F2400
M400
M106 P1 S255
G92 E0
G1 E5 F2400
M109 S200 
G92 E0
M73 P2 R226
G1 E-0.5 F2400

G1 X70 F9000
G1 X76 F15000
G1 X65 F15000
G1 X76 F15000
G1 X65 F15000
G1 X80 F6000
G1 X95 F15000
G1 X80 F15000
G1 X165 F15000
M400
M106 P1 S0


M1002 gcode_claim_action : 14
M975 S1
M106 S255
G1 X65 Y230 F18000
G1 Y264 F6000
M109 S200
G1 X100 F18000 

G0 X135 Y253 F20000  
G28 Z P0 T300
G29.2 S0 
G0 Z5 F20000

G1 X60 Y265
G92 E0
G1 E-0.5 F2400 
G1 X100 F5000
G1 X70 F15000
G1 X100 F5000
G1 X70 F15000
G1 X100 F5000
G1 X70 F15000
G1 X100 F5000
G1 X70 F15000
G1 X90 F5000
G0 X128 Y261 Z-1.5 F20000  
M104 S140 
M106 S255 

M221 S
M221 Z0 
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

M109 S140 
G2 I0.5 J0 F3000
G2 I0.5 J0 F3000
G2 I0.5 J0 F3000
G2 I0.5 J0 F3000

M221 R
G1 Z10 F1200
M400
G1 Z10
G1 F30000
G1 X230 Y15
G29.2 S1 
M106 S0 


M1002 judge_flag g29_before_print_flag
M622 J1

    M1002 gcode_claim_action : 1
    G29 A X85.8466 Y126.532 I84.5511 J62.9469
    M400
    M500 

M623

M1002 judge_flag g29_before_print_flag
M622 J0

    M1002 gcode_claim_action : 13
    G28

M623

M975 S1 



    
    M106 P3 S180
    

M106 P2 S100 


M104 S220 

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
G28 X 


M975 S1
G90
M83
T1000
G1 X18.0 Y1.0 Z0.8 F18000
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


G29.1 Z-0.04 

M1002 gcode_claim_action : 0
M106 S0 
M106 P2 S0 
M106 P3 S0 

M975 S1 
M106 P3 S150

M142 P1 R35 S40
G90
G21
M83 
M981 S1 P20000 
; CHANGE_LAYER
G1 E-.8 F2400
M73 L1
M991 S0 P0 
M106 S0
M106 P2 S0
G1 Z.4 F20000
M622.1 S1 
M1002 judge_flag timelapse_record_flag
M622 J1
 
M971 S11 C10 O0
M1004 S5 P1  

M623
G1 X116.649 Y125.947
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X117.148 Y125.544 E.0239
G1 X117.699 Y125.221 E.02378
G1 X118.542 Y124.909 E.03348
G1 X119.171 Y124.789 E.02384
G1 X119.796 Y124.761 E.02332
G1 X137.942 Y125.068 E.67596
G1 X138.59 Y125.127 E.02422
G1 X139.21 Y125.278 E.02377
G1 X140.047 Y125.65 E.03412
G1 X140.659 Y126.057 E.02737
G1 X141.13 Y126.491 E.02386
G1 X141.533 Y126.99 E.0239
G1 X141.856 Y127.541 E.02381
G1 X142.154 Y128.332 E.03145
G1 X142.288 Y129.014 E.02589
G1 X142.317 Y129.593 E.02158
G1 X141.415 Y182.876 E1.98489
G1 X141.356 Y183.523 E.02422
G1 X141.205 Y184.144 E.02377
G1 X140.834 Y184.981 E.03412
G1 X140.426 Y185.593 E.02737
G1 X139.993 Y186.064 E.02386
G1 X139.493 Y186.467 E.0239
G1 X138.942 Y186.79 E.02381
G1 X138.151 Y187.088 E.03145
G1 X137.469 Y187.222 E.02589
G1 X136.891 Y187.251 E.02158
G1 X118.699 Y186.943 E.67766
G1 X118.052 Y186.884 E.02422
G1 X117.431 Y186.733 E.02377
G1 X116.594 Y186.361 E.03412
M73 P2 R225
G1 X115.982 Y185.954 E.02737
G1 X115.511 Y185.52 E.02386
G1 X115.108 Y185.021 E.0239
G1 X114.785 Y184.469 E.02381
G1 X114.487 Y183.679 E.03145
G1 X114.353 Y182.997 E.02589
G1 X114.324 Y182.418 E.02158
G1 X115.226 Y129.135 E1.98489
G1 X115.285 Y128.487 E.02422
G1 X115.436 Y127.867 E.02377
G1 X115.808 Y127.03 E.03412
G1 X116.215 Y126.418 E.02737
G1 X116.608 Y125.991 E.02163
G1 X116.945 Y126.302 F20000
G1 F2400
G1 X116.97 Y126.275 E.00134
G1 X117.417 Y125.916 E.02138
G1 X117.907 Y125.631 E.02108
G1 X118.654 Y125.355 E.02969
G1 X119.234 Y125.243 E.02199
G1 X119.806 Y125.218 E.02134
G1 X137.912 Y125.525 E.67447
G1 X138.504 Y125.578 E.02214
G1 X139.073 Y125.717 E.02181
G1 X139.836 Y126.058 E.03112
G1 X140.367 Y126.411 E.02375
G1 X140.788 Y126.797 E.02128
G1 X141.161 Y127.259 E.02213
G1 X141.446 Y127.75 E.02114
G1 X141.715 Y128.468 E.02857
G1 X141.831 Y129.06 E.02244
G1 X141.859 Y129.595 E.01997
G1 X140.958 Y182.846 E1.98368
G1 X140.905 Y183.438 E.02214
G1 X140.774 Y183.984 E.0209
G1 X140.425 Y184.77 E.03203
G1 X140.072 Y185.3 E.02375
G1 X139.671 Y185.736 E.02203
G1 X139.224 Y186.095 E.02138
G1 X138.733 Y186.38 E.02114
G1 X138.036 Y186.643 E.02773
G1 X137.404 Y186.768 E.02402
G1 X136.879 Y186.793 E.01957
G1 X118.729 Y186.486 E.67611
G1 X118.137 Y186.433 E.02214
G1 X117.591 Y186.301 E.0209
G1 X116.826 Y185.964 E.03116
G1 X116.275 Y185.6 E.02461
G1 X115.853 Y185.214 E.02128
G1 X115.492 Y184.768 E.02138
G1 X115.195 Y184.261 E.02189
G1 X114.932 Y183.564 E.02773
G1 X114.81 Y182.951 E.02328
G1 X114.782 Y182.416 E.01997
G1 X115.683 Y129.165 E1.98368
G1 X115.736 Y128.573 E.02214
G1 X115.868 Y128.027 E.0209
G1 X116.216 Y127.241 E.03203
G1 X116.569 Y126.71 E.02375
G1 X116.905 Y126.346 E.01845
G1 X117.241 Y126.657 F20000
G1 F2400
G1 X117.291 Y126.604 E.00272
G1 X117.686 Y126.289 E.01881
G1 X118.113 Y126.042 E.01839
G1 X118.767 Y125.801 E.02596
G1 X119.297 Y125.698 E.02012
G1 X119.817 Y125.676 E.01936
G1 X137.883 Y125.981 E.67299
G1 X138.419 Y126.029 E.02004
G1 X138.936 Y126.157 E.01983
G1 X139.624 Y126.466 E.02812
G1 X140.075 Y126.766 E.02018
G1 X140.446 Y127.104 E.01867
G1 X140.777 Y127.511 E.01954
G1 X141.036 Y127.957 E.01921
G1 X141.276 Y128.604 E.02571
G1 X141.375 Y129.106 E.01906
G1 X141.402 Y129.598 E.01835
G1 X140.502 Y182.817 E1.98246
G1 X140.453 Y183.354 E.02008
G1 X140.342 Y183.824 E.01801
G1 X140.016 Y184.559 E.02991
G1 X139.704 Y185.025 E.02092
G1 X139.35 Y185.407 E.01938
G1 X138.955 Y185.722 E.01881
G1 X138.526 Y185.97 E.01849
G1 X137.921 Y186.197 E.02405
G1 X137.338 Y186.313 E.02216
G1 X136.867 Y186.336 E.01755
G1 X118.758 Y186.03 E.67458
G1 X118.221 Y185.981 E.02008
G1 X117.75 Y185.869 E.01804
G1 X117.056 Y185.566 E.02821
G1 X116.566 Y185.244 E.02185
G1 X116.194 Y184.907 E.01869
G1 X115.875 Y184.515 E.01881
G1 X115.605 Y184.053 E.01996
G1 X115.377 Y183.448 E.02405
G1 X115.266 Y182.904 E.02069
G1 X115.239 Y182.412 E.01834
G1 X116.139 Y129.194 E1.98246
G1 X116.188 Y128.657 E.02008
G1 X116.299 Y128.187 E.01801
G1 X116.625 Y127.452 E.02991
G1 X116.937 Y126.985 E.02092
G1 X117.2 Y126.701 E.01443
G1 X117.536 Y127.014 F20000
G1 F2400
G1 X117.611 Y126.933 E.00411
G1 X117.953 Y126.663 E.01623
G1 X118.319 Y126.454 E.01571
G1 X118.88 Y126.246 E.02228
G1 X119.361 Y126.153 E.01825
G1 X119.827 Y126.133 E.01737
G1 X137.854 Y126.438 E.67152
G1 X138.353 Y126.484 E.01869
G1 X138.797 Y126.596 E.01705
G1 X139.412 Y126.874 E.02512
G1 X139.785 Y127.122 E.01669
G1 X140.105 Y127.412 E.01609
G1 X140.393 Y127.763 E.01692
G1 X140.625 Y128.164 E.01725
G1 X140.837 Y128.74 E.02285
G1 X140.921 Y129.173 E.01644
G1 X140.944 Y129.602 E.016
G1 X140.045 Y182.787 E1.98124
G1 X140.002 Y183.27 E.01805
G1 X139.902 Y183.689 E.01605
G1 X139.608 Y184.347 E.02683
G1 X139.337 Y184.749 E.01806
G1 X139.03 Y185.078 E.01674
G1 X138.688 Y185.348 E.01624
G1 X138.319 Y185.559 E.01585
G1 X137.806 Y185.753 E.02042
G1 X137.272 Y185.859 E.02028
G1 X136.856 Y185.879 E.01552
G1 X118.788 Y185.573 E.67306
G1 X118.305 Y185.53 E.01805
G1 X117.884 Y185.429 E.0161
G1 X117.285 Y185.167 E.02436
G1 X116.856 Y184.888 E.01909
G1 X116.535 Y184.598 E.0161
G1 X116.259 Y184.262 E.0162
G1 X116.015 Y183.844 E.01802
G1 X115.822 Y183.332 E.02041
G1 X115.723 Y182.855 E.01811
G1 X115.697 Y182.409 E.01667
G1 X116.596 Y129.223 E1.98123
G1 X116.639 Y128.741 E.01805
G1 X116.739 Y128.322 E.01605
G1 X117.033 Y127.664 E.02683
G1 X117.304 Y127.262 E.01806
G1 X117.495 Y127.058 E.01039
G1 X117.828 Y127.371 F20000
G1 F2400
G1 X117.93 Y127.264 E.00551
G1 X118.218 Y127.037 E.01366
G1 X118.523 Y126.865 E.01305
G1 X118.993 Y126.692 E.01866
G1 X119.425 Y126.608 E.01638
G1 X119.837 Y126.59 E.01537
G1 X137.824 Y126.895 E.67003
G1 X138.266 Y126.935 E.01653
G1 X138.657 Y127.034 E.01505
G1 X139.199 Y127.281 E.02216
G1 X139.495 Y127.478 E.01326
G1 X139.766 Y127.721 E.01353
G1 X140.021 Y128.034 E.01505
G1 X140.214 Y128.37 E.01444
G1 X140.397 Y128.874 E.01996
G1 X140.467 Y129.239 E.01384
G1 X140.487 Y129.606 E.01369
G1 X139.588 Y182.758 E1.98001
G1 X139.551 Y183.186 E.016
G1 X139.462 Y183.553 E.01406
G1 X139.2 Y184.134 E.02374
G1 X138.971 Y184.472 E.01519
G1 X138.711 Y184.747 E.0141
G1 X138.423 Y184.974 E.01366
G1 X138.114 Y185.148 E.01322
G1 X137.669 Y185.314 E.01768
G1 X137.206 Y185.404 E.01757
G1 X136.844 Y185.421 E.01348
G1 X118.817 Y185.116 E.67155
G1 X118.389 Y185.078 E.01601
G1 X118.019 Y184.989 E.01416
G1 X117.513 Y184.768 E.02056
G1 X117.144 Y184.53 E.01635
G1 X116.874 Y184.289 E.0135
G1 X116.642 Y184.009 E.01353
G1 X116.425 Y183.636 E.01605
G1 X116.266 Y183.214 E.01682
G1 X116.179 Y182.805 E.01556
G1 X116.154 Y182.394 E.01534
G1 X117.053 Y129.253 E1.97961
G1 X117.09 Y128.824 E.016
G1 X117.179 Y128.458 E.01406
G1 X117.441 Y127.876 E.02374
G1 X117.67 Y127.539 E.01519
G1 X117.787 Y127.415 E.00635
G1 X118.133 Y127.721 F20000
G1 F2400
G1 X118.437 Y127.455 E.01507
G1 X118.863 Y127.223 E.01804
G1 X119.348 Y127.085 E.0188
G1 X119.533 Y127.061 E.00697
G1 X137.949 Y127.359 E.68602
G1 X138.32 Y127.416 E.01397
G1 X138.561 Y127.483 E.00931
G1 X139.129 Y127.784 E.02395
G1 X139.227 Y127.855 E.00451
G1 X139.448 Y128.064 E.01133
G1 X139.619 Y128.273 E.01005
G1 X139.717 Y128.432 E.00694
G1 X139.933 Y128.915 E.01971
G1 X139.996 Y129.191 E.01056
G1 X140.031 Y129.581 E.01458
G1 X139.131 Y182.805 E1.98267
G1 X139.067 Y183.255 E.01695
G1 X139 Y183.495 E.00926
G1 X138.699 Y184.063 E.02394
G1 X138.628 Y184.161 E.00451
G1 X138.419 Y184.382 E.01133
G1 X138.21 Y184.552 E.01006
G1 X138.051 Y184.65 E.00694
G1 X137.569 Y184.867 E.01971
G1 X137.292 Y184.93 E.01056
G1 X136.902 Y184.965 E.01458
G1 X118.691 Y184.652 E.67841
G1 X118.32 Y184.595 E.01396
G1 X118.08 Y184.528 E.00929
G1 X117.512 Y184.227 E.02394
G1 X117.414 Y184.156 E.00451
G1 X117.193 Y183.947 E.01133
G1 X117.023 Y183.738 E.01006
G1 X116.925 Y183.579 E.00693
G1 X116.708 Y183.096 E.01972
G1 X116.645 Y182.82 E.01056
G1 X116.61 Y182.43 E.01458
G1 X117.51 Y129.208 E1.9826
G1 X117.609 Y128.629 E.02186
G1 X117.649 Y128.505 E.00486
G1 X117.889 Y128.023 E.02007
G1 X118.095 Y127.768 E.0122
G1 X118.433 Y128.066 F20000
G1 F2400
G1 X118.684 Y127.838 E.01263
G1 X118.786 Y127.771 E.00454
G1 X119.075 Y127.627 E.01204
G1 X119.468 Y127.526 E.01512
G1 X119.582 Y127.515 E.00426
G1 X137.871 Y127.81 E.68127
G1 X138.259 Y127.869 E.01462
G1 X138.442 Y127.924 E.00713
G1 X138.912 Y128.186 E.02004
G1 X139.094 Y128.353 E.00919
G1 X139.234 Y128.52 E.00812
G1 X139.301 Y128.622 E.00453
G1 X139.487 Y129.015 E.01622
G1 X139.541 Y129.228 E.00818
G1 X139.574 Y129.566 E.01264
G1 X138.673 Y182.806 E1.98326
G1 X138.614 Y183.193 E.0146
G1 X138.559 Y183.376 E.00712
G1 X138.297 Y183.846 E.02004
G1 X138.13 Y184.028 E.0092
G1 X137.963 Y184.168 E.00812
G1 X137.861 Y184.235 E.00453
M73 P3 R225
G1 X137.468 Y184.421 E.01622
G1 X137.255 Y184.475 E.00818
G1 X136.917 Y184.508 E.01264
G1 X118.769 Y184.201 E.67603
G1 X118.382 Y184.142 E.0146
G1 X118.199 Y184.087 E.00712
G1 X117.729 Y183.825 E.02003
G1 X117.547 Y183.657 E.0092
G1 X117.407 Y183.491 E.00812
G1 X117.34 Y183.389 E.00452
G1 X117.154 Y182.996 E.01622
G1 X117.1 Y182.783 E.00818
G1 X117.067 Y182.445 E.01264
G1 X117.968 Y129.205 E1.98326
G1 X118.06 Y128.705 E.01896
G1 X118.244 Y128.311 E.01617
G1 X118.396 Y128.114 E.00931
G1 X118.758 Y128.393 F20000
G1 F2400
G1 X118.802 Y128.336 E.00269
G1 X118.983 Y128.184 E.00878
G1 X119.292 Y128.03 E.01288
G1 X119.567 Y127.972 E.01047
G1 X137.873 Y128.267 E.6819
G1 X138.189 Y128.321 E.01194
G1 X138.306 Y128.36 E.00461
G1 X138.607 Y128.526 E.0128
G1 X138.738 Y128.641 E.00649
G1 X138.89 Y128.821 E.00875
G1 X139.046 Y129.132 E.01299
G1 X139.086 Y129.272 E.0054
G1 X139.117 Y129.55 E.01043
G1 X138.216 Y182.807 E1.98391
G1 X138.162 Y183.123 E.01193
G1 X138.123 Y183.24 E.00461
G1 X137.957 Y183.541 E.01281
G1 X137.842 Y183.672 E.00649
G1 X137.662 Y183.824 E.00875
G1 X137.351 Y183.98 E.01299
G1 X137.211 Y184.02 E.0054
G1 X136.933 Y184.051 E.01043
G1 X118.768 Y183.744 E.67668
G1 X118.452 Y183.69 E.01193
G1 X118.335 Y183.651 E.00461
G1 X118.034 Y183.485 E.0128
G1 X117.903 Y183.37 E.00649
G1 X117.752 Y183.19 E.00874
G1 X117.595 Y182.878 E.01299
G1 X117.555 Y182.739 E.0054
G1 X117.524 Y182.461 E.01044
G1 X118.425 Y129.204 E1.98391
G1 X118.479 Y128.888 E.01193
G1 X118.6 Y128.598 E.01171
G1 X118.721 Y128.44 E.00741
G1 X119.059 Y128.736 F20000
G1 F2400
G1 X119.15 Y128.632 E.00515
G1 X119.265 Y128.543 E.00541
G1 X119.493 Y128.441 E.00929
G1 X119.627 Y128.424 E.00504
G1 X137.876 Y128.724 E.67979
G1 X138.106 Y128.77 E.00873
G1 X138.295 Y128.861 E.00783
G1 X138.445 Y128.992 E.00743
G1 X138.534 Y129.107 E.00541
G1 X138.632 Y129.326 E.00892
G1 X138.661 Y129.534 E.00782
G1 X137.759 Y182.81 E1.98463
G1 X137.713 Y183.039 E.00872
G1 X137.622 Y183.229 E.00783
G1 X137.491 Y183.379 E.00743
G1 X137.376 Y183.468 E.00541
G1 X137.157 Y183.566 E.00892
G1 X136.949 Y183.595 E.00782
G1 X118.765 Y183.287 E.6774
G1 X118.536 Y183.241 E.00872
G1 X118.346 Y183.15 E.00783
G1 X118.196 Y183.019 E.00743
G1 X118.107 Y182.904 E.00541
G1 X118.009 Y182.685 E.00892
G1 X117.98 Y182.477 E.00782
G1 X118.882 Y129.201 E1.98463
G1 X118.928 Y128.971 E.00872
G1 X119.019 Y128.782 E.00783
G1 X119.019 Y128.781 E.00005
G1 X119.414 Y129.008 F20000
G1 F2400
G1 X119.418 Y129.002 E.00026
G1 X119.557 Y128.895 E.00651
G1 X119.61 Y128.881 E.00206
G1 X137.881 Y129.181 E.68061
G1 X137.991 Y129.212 E.00426
M73 P3 R224
G1 X138.075 Y129.26 E.00361
G1 X138.182 Y129.399 E.00651
G1 X138.204 Y129.515 E.00442
G1 X137.302 Y182.815 E1.98549
G1 X137.271 Y182.925 E.00426
G1 X137.223 Y183.009 E.00361
G1 X137.084 Y183.116 E.00651
G1 X136.968 Y183.138 E.00442
G1 X118.76 Y182.83 E.67826
G1 X118.65 Y182.799 E.00426
G1 X118.566 Y182.751 E.00361
G1 X118.459 Y182.612 E.00651
G1 X118.437 Y182.496 E.00442
G1 X119.339 Y129.196 E1.98549
G1 X119.37 Y129.086 E.00426
G1 X119.385 Y129.06 E.00111
G1 X119.418 Y129.002 E-.02549
G1 X119.557 Y128.895 E-.06646
G1 X119.61 Y128.881 E-.021
G1 X121.313 Y128.909 E-.64705
G1 E-.04 F2400
G1 X128.913 Y129.608 Z.6 F20000
G1 X137.004 Y130.352 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X136.131 Y181.938 E1.92164
G1 X119.637 Y181.659 E.61441
G1 X120.51 Y130.073 E1.92164
G1 X121.172 Y130.084 E.02465
G1 X136.944 Y130.351 E.58753
G1 X137.469 Y129.903 F20000
G1 F2400
G1 X136.58 Y182.403 E1.95569
G1 X119.172 Y182.108 E.64846
G1 X120.061 Y129.608 E1.95569
G1 X121.18 Y129.627 E.04167
G1 X137.409 Y129.902 E.60455
G1 X137.377 Y131.902 E-.76
G1 E-.04 F2400
G1 X135.876 Y130.516 Z.6 F20000
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X136.6 Y131.24 E.03825
G1 X136.589 Y131.878 E.02379
G1 X135.426 Y130.714 E.06143
G1 X134.767 Y130.703 E.02461
G1 X136.579 Y132.515 E.09566
G1 X136.568 Y133.152 E.02379
G1 X134.108 Y130.692 E.12989
G1 X133.449 Y130.681 E.02461
G1 X136.557 Y133.789 E.16412
G1 X136.546 Y134.426 E.02379
G1 X132.79 Y130.669 E.19835
G1 X132.13 Y130.658 E.02461
G1 X136.536 Y135.063 E.23258
G1 X136.525 Y135.701 E.02379
G1 X131.471 Y130.647 E.26681
G1 X130.812 Y130.636 E.02461
G1 X136.514 Y136.338 E.30104
G1 X136.503 Y136.975 E.02379
G1 X130.153 Y130.625 E.33527
G1 X129.494 Y130.614 E.02461
G1 X136.492 Y137.612 E.3695
G1 X136.482 Y138.249 E.02379
G1 X128.835 Y130.603 E.40373
G1 X128.176 Y130.591 E.02461
G1 X136.471 Y138.886 E.43796
G1 X136.46 Y139.523 E.02379
G1 X127.517 Y130.58 E.47219
G1 X126.858 Y130.569 E.02461
G1 X136.449 Y140.161 E.50642
G1 X136.439 Y140.798 E.02379
G1 X126.199 Y130.558 E.54065
G1 X125.54 Y130.547 E.02461
G1 X136.428 Y141.435 E.57488
G1 X136.417 Y142.072 E.02379
G1 X124.88 Y130.536 E.60911
G1 X124.221 Y130.524 E.02461
G1 X136.406 Y142.709 E.64334
G1 X136.395 Y143.346 E.02379
G1 X123.562 Y130.513 E.67757
G1 X122.903 Y130.502 E.02461
G1 X136.385 Y143.984 E.7118
G1 X136.374 Y144.621 E.02379
G1 X122.244 Y130.491 E.74603
G1 X121.585 Y130.48 E.02461
G1 X136.363 Y145.258 E.78026
G1 X136.352 Y145.895 E.02379
G1 X120.926 Y130.469 E.81449
G1 X120.892 Y130.468 E.00126
G1 X120.882 Y131.073 E.02257
G1 X136.341 Y146.532 E.81625
G1 X136.331 Y147.169 E.02379
G1 X120.871 Y131.71 E.81625
G1 X120.86 Y132.347 E.02379
G1 X136.32 Y147.806 E.81625
G1 X136.309 Y148.444 E.02379
G1 X120.85 Y132.984 E.81625
G1 X120.839 Y133.621 E.02379
G1 X136.298 Y149.081 E.81625
G1 X136.288 Y149.718 E.02379
G1 X120.828 Y134.258 E.81625
G1 X120.817 Y134.895 E.02379
G1 X136.277 Y150.355 E.81625
G1 X136.266 Y150.992 E.02379
G1 X120.806 Y135.533 E.81625
G1 X120.796 Y136.17 E.02379
G1 X136.255 Y151.629 E.81625
G1 X136.244 Y152.267 E.02379
G1 X120.785 Y136.807 E.81625
G1 X120.774 Y137.444 E.02379
G1 X136.234 Y152.904 E.81625
G1 X136.223 Y153.541 E.02379
G1 X120.763 Y138.081 E.81625
G1 X120.752 Y138.718 E.02379
G1 X136.212 Y154.178 E.81625
G1 X136.201 Y154.815 E.02379
G1 X120.742 Y139.356 E.81625
G1 X120.731 Y139.993 E.02379
G1 X136.191 Y155.452 E.81625
G1 X136.18 Y156.089 E.02379
G1 X120.72 Y140.63 E.81625
G1 X120.709 Y141.267 E.02379
G1 X136.169 Y156.727 E.81625
G1 X136.158 Y157.364 E.02379
G1 X120.699 Y141.904 E.81625
G1 X120.688 Y142.541 E.02379
G1 X136.147 Y158.001 E.81625
G1 X136.137 Y158.638 E.02379
G1 X120.677 Y143.178 E.81625
G1 X120.666 Y143.816 E.02379
G1 X136.126 Y159.275 E.81625
G1 X136.115 Y159.912 E.02379
G1 X120.655 Y144.453 E.81625
G1 X120.645 Y145.09 E.02379
G1 X136.104 Y160.55 E.81625
G1 X136.093 Y161.187 E.02379
G1 X120.634 Y145.727 E.81625
G1 X120.623 Y146.364 E.02379
G1 X136.083 Y161.824 E.81625
G1 X136.072 Y162.461 E.02379
G1 X120.612 Y147.001 E.81625
G1 X120.602 Y147.639 E.02379
G1 X136.061 Y163.098 E.81625
G1 X136.05 Y163.735 E.02379
G1 X120.591 Y148.276 E.81625
G1 X120.58 Y148.913 E.02379
G1 X136.04 Y164.372 E.81625
G1 X136.029 Y165.01 E.02379
G1 X120.569 Y149.55 E.81625
G1 X120.558 Y150.187 E.02379
G1 X136.018 Y165.647 E.81625
G1 X136.007 Y166.284 E.02379
G1 X120.548 Y150.824 E.81625
G1 X120.537 Y151.461 E.02379
G1 X135.996 Y166.921 E.81625
G1 X135.986 Y167.558 E.02379
G1 X120.526 Y152.099 E.81625
G1 X120.515 Y152.736 E.02379
G1 X135.975 Y168.195 E.81625
G1 X135.964 Y168.833 E.02379
G1 X120.504 Y153.373 E.81625
G1 X120.494 Y154.01 E.02379
G1 X135.953 Y169.47 E.81625
G1 X135.943 Y170.107 E.02379
G1 X120.483 Y154.647 E.81625
G1 X120.472 Y155.284 E.02379
G1 X135.932 Y170.744 E.81625
G1 X135.921 Y171.381 E.02379
G1 X120.461 Y155.922 E.81625
G1 X120.451 Y156.559 E.02379
G1 X135.91 Y172.018 E.81625
G1 X135.899 Y172.655 E.02379
G1 X120.44 Y157.196 E.81625
G1 X120.429 Y157.833 E.02379
G1 X135.889 Y173.293 E.81625
G1 X135.878 Y173.93 E.02379
G1 X120.418 Y158.47 E.81625
G1 X120.407 Y159.107 E.02379
G1 X135.867 Y174.567 E.81625
G1 X135.856 Y175.204 E.02379
G1 X120.397 Y159.744 E.81625
G1 X120.386 Y160.382 E.02379
G1 X135.845 Y175.841 E.81625
G1 X135.835 Y176.478 E.02379
G1 X120.375 Y161.019 E.81625
G1 X120.364 Y161.656 E.02379
G1 X135.824 Y177.115 E.81625
G1 X135.813 Y177.753 E.02379
G1 X120.354 Y162.293 E.81625
G1 X120.343 Y162.93 E.02379
G1 X135.802 Y178.39 E.81625
G1 X135.792 Y179.027 E.02379
G1 X120.332 Y163.567 E.81625
G1 X120.321 Y164.205 E.02379
G1 X135.781 Y179.664 E.81625
G1 X135.77 Y180.301 E.02379
G1 X120.31 Y164.842 E.81625
G1 X120.3 Y165.479 E.02379
G1 X135.759 Y180.938 E.81625
G1 X135.749 Y181.543 E.02257
G1 X135.715 Y181.542 E.00127
G1 X120.289 Y166.116 E.81448
G1 X120.278 Y166.753 E.02379
G1 X135.056 Y181.531 E.78025
G1 X134.397 Y181.52 E.02461
G1 X120.267 Y167.39 E.74602
G1 X120.256 Y168.027 E.02379
G1 X133.738 Y181.509 E.71179
G1 X133.079 Y181.498 E.02461
G1 X120.246 Y168.665 E.67756
G1 X120.235 Y169.302 E.02379
G1 X132.42 Y181.486 E.64333
G1 X131.76 Y181.475 E.02461
G1 X120.224 Y169.939 E.6091
G1 X120.213 Y170.576 E.02379
G1 X131.101 Y181.464 E.57487
G1 X130.442 Y181.453 E.02461
G1 X120.203 Y171.213 E.54064
G1 X120.192 Y171.85 E.02379
G1 X129.783 Y181.442 E.50642
G1 X129.124 Y181.431 E.02461
G1 X120.181 Y172.487 E.47219
G1 X120.17 Y173.125 E.02379
G1 X128.465 Y181.419 E.43796
G1 X127.806 Y181.408 E.02461
G1 X120.159 Y173.762 E.40373
G1 X120.149 Y174.399 E.02379
G1 X127.147 Y181.397 E.3695
G1 X126.488 Y181.386 E.02461
G1 X120.138 Y175.036 E.33527
G1 X120.127 Y175.673 E.02379
G1 X125.829 Y181.375 E.30104
G1 X125.17 Y181.364 E.02461
G1 X120.116 Y176.31 E.26681
G1 X120.106 Y176.948 E.02379
G1 X124.51 Y181.353 E.23258
G1 X123.851 Y181.341 E.02461
G1 X120.095 Y177.585 E.19835
G1 X120.084 Y178.222 E.02379
G1 X123.192 Y181.33 E.16412
G1 X122.533 Y181.319 E.02461
G1 X120.073 Y178.859 E.12989
G1 X120.062 Y179.496 E.02379
G1 X121.874 Y181.308 E.09566
G1 X121.215 Y181.297 E.02461
G1 X120.052 Y180.133 E.06143
G1 X120.041 Y180.77 E.02379
G1 X120.765 Y181.495 E.03825
; CHANGE_LAYER
G1 F2400
G1 X120.041 Y180.77 E-.38929
G1 X120.052 Y180.133 E-.24216
G1 X120.291 Y180.373 E-.12855
G1 E-.04 F2400
M73 L2
M991 S0 P1 
M106 S255
M106 P2 S178
M1003 S1
G17
G3 Z.6 I1.217 J0 P1  F20000
M622.1 S1 
M1002 judge_flag timelapse_record_flag
M622 J1
 
M971 S11 C10 O0
M1004 S5 P1  

M623
G1 X137.263 Y130.102
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X136.381 Y182.197 E1.72835
G1 X119.378 Y181.909 E.56412
G1 X120.259 Y129.814 E1.72835
G1 X137.203 Y130.101 E.56213
G1 X137.662 Y129.716 F20000
G1 F2400
G1 X136.767 Y182.596 E1.62507
G1 X118.979 Y182.295 E.54664
G1 X119.874 Y129.415 E1.62507
G1 X137.602 Y129.715 E.5448
G1 X137.57 Y131.715 E-.76
G1 E-.04 F2400
G1 X129.979 Y130.918 Z.8 F20000
G1 X121.174 Y129.993 Z.8
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X120.58 Y130.587 E.02588
M73 P3 R223
G1 X120.57 Y131.131 E.01677
G1 X121.533 Y130.169 E.04194
G1 X122.059 Y130.178 E.01621
G1 X120.561 Y131.675 E.06526
G1 X120.552 Y132.219 E.01677
G1 X122.585 Y130.186 E.08858
G1 X123.11 Y130.195 E.01621
G1 X120.543 Y132.763 E.11191
G1 X120.534 Y133.307 E.01677
G1 X123.636 Y130.204 E.13523
G1 X124.162 Y130.213 E.01621
G1 X120.524 Y133.851 E.15855
G1 X120.515 Y134.395 E.01677
G1 X124.688 Y130.222 E.18187
G1 X125.214 Y130.231 E.01621
G1 X120.506 Y134.939 E.2052
G1 X120.497 Y135.483 E.01677
G1 X125.74 Y130.24 E.22852
G1 X126.266 Y130.249 E.01621
G1 X120.488 Y136.027 E.25184
G1 X120.478 Y136.571 E.01677
G1 X126.792 Y130.258 E.27517
G1 X127.318 Y130.267 E.01621
G1 X120.469 Y137.115 E.29849
G1 X120.46 Y137.659 E.01677
G1 X127.844 Y130.275 E.32181
G1 X128.37 Y130.284 E.01621
G1 X120.451 Y138.203 E.34514
G1 X120.442 Y138.747 E.01677
G1 X128.896 Y130.293 E.36846
G1 X129.422 Y130.302 E.01621
G1 X120.432 Y139.292 E.39178
G1 X120.423 Y139.836 E.01677
G1 X129.948 Y130.311 E.41511
G1 X130.474 Y130.32 E.01621
G1 X120.414 Y140.38 E.43843
G1 X120.405 Y140.924 E.01677
G1 X131 Y130.329 E.46175
G1 X131.526 Y130.338 E.01621
G1 X120.396 Y141.468 E.48508
G1 X120.386 Y142.012 E.01677
G1 X132.051 Y130.347 E.5084
G1 X132.577 Y130.356 E.01621
G1 X120.377 Y142.556 E.53172
G1 X120.368 Y143.1 E.01677
G1 X133.103 Y130.364 E.55505
G1 X133.629 Y130.373 E.01621
G1 X120.359 Y143.644 E.57837
G1 X120.349 Y144.188 E.01677
G1 X134.155 Y130.382 E.60169
G1 X134.681 Y130.391 E.01621
G1 X120.34 Y144.732 E.62502
G1 X120.331 Y145.276 E.01677
G1 X135.207 Y130.4 E.64834
G1 X135.733 Y130.409 E.01621
G1 X120.322 Y145.82 E.67166
G1 X120.313 Y146.364 E.01677
G1 X136.259 Y130.418 E.69499
G1 X136.785 Y130.427 E.01621
G1 X120.303 Y146.908 E.71831
G1 X120.294 Y147.452 E.01677
G1 X136.917 Y130.829 E.72449
G1 X136.908 Y131.373 E.01677
G1 X120.285 Y147.996 E.72449
G1 X120.276 Y148.54 E.01677
G1 X136.899 Y131.917 E.72449
G1 X136.89 Y132.461 E.01677
G1 X120.267 Y149.084 E.72449
G1 X120.257 Y149.628 E.01677
G1 X136.881 Y133.005 E.72449
G1 X136.871 Y133.549 E.01677
G1 X120.248 Y150.173 E.72449
G1 X120.239 Y150.717 E.01677
G1 X136.862 Y134.093 E.72449
G1 X136.853 Y134.637 E.01677
G1 X120.23 Y151.261 E.72449
G1 X120.221 Y151.805 E.01677
G1 X136.844 Y135.181 E.72449
G1 X136.835 Y135.726 E.01677
G1 X120.211 Y152.349 E.72449
G1 X120.202 Y152.893 E.01677
G1 X136.825 Y136.27 E.72449
G1 X136.816 Y136.814 E.01677
G1 X120.193 Y153.437 E.72449
G1 X120.184 Y153.981 E.01677
G1 X136.807 Y137.358 E.72449
G1 X136.798 Y137.902 E.01677
G1 X120.175 Y154.525 E.72449
G1 X120.165 Y155.069 E.01677
G1 X136.789 Y138.446 E.72449
G1 X136.779 Y138.99 E.01677
G1 X120.156 Y155.613 E.72449
G1 X120.147 Y156.157 E.01677
G1 X136.77 Y139.534 E.72449
G1 X136.761 Y140.078 E.01677
G1 X120.138 Y156.701 E.72449
G1 X120.129 Y157.245 E.01677
G1 X136.752 Y140.622 E.72449
G1 X136.743 Y141.166 E.01677
G1 X120.119 Y157.789 E.72449
G1 X120.11 Y158.333 E.01677
G1 X136.733 Y141.71 E.72449
G1 X136.724 Y142.254 E.01677
G1 X120.101 Y158.877 E.72449
G1 X120.092 Y159.421 E.01677
G1 X136.715 Y142.798 E.72449
G1 X136.706 Y143.342 E.01677
G1 X120.082 Y159.965 E.72449
G1 X120.073 Y160.509 E.01677
G1 X136.696 Y143.886 E.72449
G1 X136.687 Y144.43 E.01677
G1 X120.064 Y161.053 E.72449
G1 X120.055 Y161.598 E.01677
G1 X136.678 Y144.974 E.72449
G1 X136.669 Y145.518 E.01677
G1 X120.046 Y162.142 E.72449
G1 X120.036 Y162.686 E.01677
G1 X136.66 Y146.062 E.72449
G1 X136.65 Y146.606 E.01677
G1 X120.027 Y163.23 E.72449
G1 X120.018 Y163.774 E.01677
G1 X136.641 Y147.151 E.72449
G1 X136.632 Y147.695 E.01677
G1 X120.009 Y164.318 E.72449
G1 X120 Y164.862 E.01677
G1 X136.623 Y148.239 E.72449
G1 X136.614 Y148.783 E.01677
G1 X119.99 Y165.406 E.72449
G1 X119.981 Y165.95 E.01677
G1 X136.604 Y149.327 E.72449
G1 X136.595 Y149.871 E.01677
G1 X119.972 Y166.494 E.72449
G1 X119.963 Y167.038 E.01677
G1 X136.586 Y150.415 E.72449
G1 X136.577 Y150.959 E.01677
G1 X119.954 Y167.582 E.72449
G1 X119.944 Y168.126 E.01677
G1 X136.568 Y151.503 E.72449
G1 X136.558 Y152.047 E.01677
G1 X119.935 Y168.67 E.72449
G1 X119.926 Y169.214 E.01677
G1 X136.549 Y152.591 E.72449
G1 X136.54 Y153.135 E.01677
G1 X119.917 Y169.758 E.72449
G1 X119.908 Y170.302 E.01677
G1 X136.531 Y153.679 E.72449
G1 X136.522 Y154.223 E.01677
G1 X119.898 Y170.846 E.72449
G1 X119.889 Y171.39 E.01677
G1 X136.512 Y154.767 E.72449
G1 X136.503 Y155.311 E.01677
G1 X119.88 Y171.934 E.72449
G1 X119.871 Y172.478 E.01677
G1 X136.494 Y155.855 E.72449
G1 X136.485 Y156.399 E.01677
G1 X119.862 Y173.023 E.72449
G1 X119.852 Y173.567 E.01677
G1 X136.476 Y156.943 E.72449
G1 X136.466 Y157.487 E.01677
G1 X119.843 Y174.111 E.72449
G1 X119.834 Y174.655 E.01677
G1 X136.457 Y158.031 E.72449
G1 X136.448 Y158.576 E.01677
G1 X119.825 Y175.199 E.72449
G1 X119.815 Y175.743 E.01677
G1 X136.439 Y159.12 E.72449
G1 X136.429 Y159.664 E.01677
G1 X119.806 Y176.287 E.72449
G1 X119.797 Y176.831 E.01677
G1 X136.42 Y160.208 E.72449
G1 X136.411 Y160.752 E.01677
G1 X119.788 Y177.375 E.72449
G1 X119.779 Y177.919 E.01677
G1 X136.402 Y161.296 E.72449
G1 X136.393 Y161.84 E.01677
G1 X119.769 Y178.463 E.72449
G1 X119.76 Y179.007 E.01677
G1 X136.383 Y162.384 E.72449
G1 X136.374 Y162.928 E.01677
G1 X119.751 Y179.551 E.72449
G1 X119.742 Y180.095 E.01677
G1 X136.365 Y163.472 E.72448
G1 X136.356 Y164.016 E.01677
G1 X119.733 Y180.639 E.72449
G1 X119.723 Y181.183 E.01677
G1 X136.347 Y164.56 E.72449
G1 X136.337 Y165.104 E.01677
G1 X119.857 Y181.584 E.71824
G1 X120.383 Y181.593 E.01621
G1 X136.328 Y165.648 E.69492
G1 X136.319 Y166.192 E.01677
G1 X120.909 Y181.602 E.6716
G1 X121.435 Y181.611 E.01621
G1 X136.31 Y166.736 E.64827
G1 X136.301 Y167.28 E.01677
G1 X121.961 Y181.62 E.62495
G1 X122.487 Y181.629 E.01621
G1 X136.291 Y167.824 E.60163
G1 X136.282 Y168.368 E.01677
G1 X123.013 Y181.638 E.5783
G1 X123.539 Y181.646 E.01621
G1 X136.273 Y168.912 E.55498
G1 X136.264 Y169.457 E.01677
G1 X124.065 Y181.655 E.53166
G1 X124.591 Y181.664 E.01621
G1 X136.255 Y170.001 E.50834
G1 X136.245 Y170.545 E.01677
G1 X125.117 Y181.673 E.48501
G1 X125.643 Y181.682 E.01621
G1 X136.236 Y171.089 E.46169
G1 X136.227 Y171.633 E.01677
G1 X126.169 Y181.691 E.43837
G1 X126.695 Y181.7 E.01621
G1 X136.218 Y172.177 E.41504
G1 X136.208 Y172.721 E.01677
G1 X127.221 Y181.709 E.39172
G1 X127.747 Y181.718 E.01621
G1 X136.199 Y173.265 E.3684
G1 X136.19 Y173.809 E.01677
G1 X128.272 Y181.727 E.34507
G1 X128.798 Y181.735 E.01621
G1 X136.181 Y174.353 E.32175
G1 X136.172 Y174.897 E.01677
G1 X129.324 Y181.744 E.29843
G1 X129.85 Y181.753 E.01621
G1 X136.162 Y175.441 E.2751
G1 X136.153 Y175.985 E.01677
G1 X130.376 Y181.762 E.25178
G1 X130.902 Y181.771 E.01621
G1 X136.144 Y176.529 E.22846
G1 X136.135 Y177.073 E.01677
G1 X131.428 Y181.78 E.20513
G1 X131.954 Y181.789 E.01621
G1 X136.126 Y177.617 E.18181
G1 X136.116 Y178.161 E.01677
G1 X132.48 Y181.798 E.15849
G1 X133.006 Y181.807 E.01621
G1 X136.107 Y178.705 E.13516
G1 X136.098 Y179.249 E.01677
G1 X133.532 Y181.816 E.11184
G1 X134.058 Y181.824 E.01621
G1 X136.089 Y179.793 E.08852
G1 X136.08 Y180.337 E.01677
G1 X134.584 Y181.833 E.06519
G1 X135.11 Y181.842 E.01621
G1 X136.07 Y180.882 E.04187
M73 P3 R222
G1 X136.061 Y181.426 E.01677
G1 X135.469 Y182.018 E.02582
; CHANGE_LAYER
G1 F2400
G1 X136.061 Y181.426 E-.31838
G1 X136.07 Y180.882 E-.20677
G1 X135.633 Y181.319 E-.23485
G1 E-.04 F2400
M73 L3
M991 S0 P2 
G17
G3 Z.8 I1.217 J0 P1  F20000
M622.1 S1 
M1002 judge_flag timelapse_record_flag
M622 J1
 
M971 S11 C10 O0
M1004 S5 P1  

M623
G1 X137.263 Y130.102
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X136.381 Y182.197 E1.72835
G1 X119.378 Y181.909 E.56412
G1 X120.259 Y129.814 E1.72835
G1 X137.203 Y130.101 E.56213
G1 X137.662 Y129.716 F20000
G1 F2400
G1 X136.767 Y182.596 E1.62507
G1 X118.979 Y182.295 E.54664
G1 X119.874 Y129.415 E1.62507
G1 X119.895 Y129.415 E.00065
G1 X137.602 Y129.715 E.54415
G1 X137.57 Y131.715 E-.76
G1 E-.04 F2400
G1 X137.084 Y131.016 Z1 F20000
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X136.49 Y130.422 E.02593
G1 X135.945 Y130.413 E.01683
G1 X136.908 Y131.376 E.04204
G1 X136.899 Y131.902 E.01627
G1 X135.4 Y130.403 E.06545
G1 X134.855 Y130.394 E.01683
G1 X136.89 Y132.429 E.08885
G1 X136.881 Y132.956 E.01627
G1 X134.31 Y130.385 E.11225
G1 X133.765 Y130.376 E.01683
G1 X136.872 Y133.483 E.13566
G1 X136.864 Y134.01 E.01627
G1 X133.22 Y130.366 E.15906
G1 X132.675 Y130.357 E.01683
G1 X136.855 Y134.537 E.18246
G1 X136.846 Y135.063 E.01627
G1 X132.13 Y130.348 E.20587
G1 X131.585 Y130.339 E.01683
G1 X136.837 Y135.59 E.22927
G1 X136.828 Y136.117 E.01627
G1 X131.04 Y130.33 E.25268
G1 X130.495 Y130.32 E.01683
G1 X136.819 Y136.644 E.27608
G1 X136.81 Y137.171 E.01627
G1 X129.95 Y130.311 E.29948
G1 X129.405 Y130.302 E.01683
G1 X136.801 Y137.698 E.32289
G1 X136.792 Y138.225 E.01627
G1 X128.86 Y130.293 E.34629
G1 X128.315 Y130.283 E.01683
G1 X136.783 Y138.751 E.36969
G1 X136.774 Y139.278 E.01627
G1 X127.77 Y130.274 E.3931
G1 X127.225 Y130.265 E.01683
G1 X136.765 Y139.805 E.4165
G1 X136.757 Y140.332 E.01627
M73 P4 R222
G1 X126.68 Y130.256 E.4399
G1 X126.135 Y130.247 E.01683
G1 X136.748 Y140.859 E.46331
G1 X136.739 Y141.386 E.01627
G1 X125.59 Y130.237 E.48671
G1 X125.045 Y130.228 E.01683
G1 X136.73 Y141.912 E.51011
G1 X136.721 Y142.439 E.01627
G1 X124.5 Y130.219 E.53352
G1 X123.955 Y130.21 E.01683
G1 X136.712 Y142.966 E.55692
G1 X136.703 Y143.493 E.01627
G1 X123.41 Y130.2 E.58032
G1 X122.865 Y130.191 E.01683
G1 X136.694 Y144.02 E.60373
G1 X136.685 Y144.547 E.01627
G1 X122.32 Y130.182 E.62713
G1 X121.775 Y130.173 E.01683
G1 X136.676 Y145.074 E.65053
G1 X136.667 Y145.6 E.01627
G1 X121.231 Y130.163 E.67394
G1 X120.686 Y130.154 E.01683
G1 X136.658 Y146.127 E.69734
G1 X136.65 Y146.654 E.01627
G1 X120.58 Y130.584 E.70158
G1 X120.571 Y131.111 E.01627
G1 X136.641 Y147.181 E.70158
G1 X136.632 Y147.708 E.01627
G1 X120.562 Y131.638 E.70158
G1 X120.553 Y132.165 E.01627
G1 X136.623 Y148.235 E.70158
G1 X136.614 Y148.761 E.01627
G1 X120.544 Y132.692 E.70158
G1 X120.535 Y133.218 E.01627
G1 X136.605 Y149.288 E.70158
G1 X136.596 Y149.815 E.01627
G1 X120.526 Y133.745 E.70158
G1 X120.517 Y134.272 E.01627
G1 X136.587 Y150.342 E.70158
G1 X136.578 Y150.869 E.01627
G1 X120.508 Y134.799 E.70158
G1 X120.499 Y135.326 E.01627
G1 X136.569 Y151.396 E.70158
G1 X136.56 Y151.923 E.01627
G1 X120.49 Y135.853 E.70158
G1 X120.482 Y136.379 E.01627
G1 X136.551 Y152.449 E.70158
G1 X136.543 Y152.976 E.01627
G1 X120.473 Y136.906 E.70158
G1 X120.464 Y137.433 E.01627
G1 X136.534 Y153.503 E.70158
G1 X136.525 Y154.03 E.01627
G1 X120.455 Y137.96 E.70158
G1 X120.446 Y138.487 E.01627
G1 X136.516 Y154.557 E.70158
G1 X136.507 Y155.084 E.01627
G1 X120.437 Y139.014 E.70158
G1 X120.428 Y139.54 E.01627
G1 X136.498 Y155.61 E.70158
G1 X136.489 Y156.137 E.01627
G1 X120.419 Y140.067 E.70158
G1 X120.41 Y140.594 E.01627
G1 X136.48 Y156.664 E.70158
G1 X136.471 Y157.191 E.01627
G1 X120.401 Y141.121 E.70158
G1 X120.392 Y141.648 E.01627
G1 X136.462 Y157.718 E.70158
G1 X136.453 Y158.245 E.01627
G1 X120.383 Y142.175 E.70158
G1 X120.375 Y142.702 E.01627
G1 X136.444 Y158.771 E.70158
G1 X136.436 Y159.298 E.01627
G1 X120.366 Y143.228 E.70158
G1 X120.357 Y143.755 E.01627
G1 X136.427 Y159.825 E.70158
G1 X136.418 Y160.352 E.01627
G1 X120.348 Y144.282 E.70158
G1 X120.339 Y144.809 E.01627
G1 X136.409 Y160.879 E.70158
G1 X136.4 Y161.406 E.01627
G1 X120.33 Y145.336 E.70158
G1 X120.321 Y145.863 E.01627
G1 X136.391 Y161.933 E.70158
G1 X136.382 Y162.459 E.01627
G1 X120.312 Y146.389 E.70158
G1 X120.303 Y146.916 E.01627
G1 X136.373 Y162.986 E.70158
G1 X136.364 Y163.513 E.01627
G1 X120.294 Y147.443 E.70158
G1 X120.285 Y147.97 E.01627
G1 X136.355 Y164.04 E.70158
G1 X136.346 Y164.567 E.01627
G1 X120.276 Y148.497 E.70158
G1 X120.268 Y149.024 E.01627
G1 X136.337 Y165.094 E.70158
G1 X136.329 Y165.62 E.01627
G1 X120.259 Y149.551 E.70158
G1 X120.25 Y150.077 E.01627
G1 X136.32 Y166.147 E.70158
G1 X136.311 Y166.674 E.01627
G1 X120.241 Y150.604 E.70158
G1 X120.232 Y151.131 E.01627
G1 X136.302 Y167.201 E.70158
G1 X136.293 Y167.728 E.01627
G1 X120.223 Y151.658 E.70158
G1 X120.214 Y152.185 E.01627
G1 X136.284 Y168.255 E.70158
G1 X136.275 Y168.782 E.01627
G1 X120.205 Y152.712 E.70158
G1 X120.196 Y153.238 E.01627
G1 X136.266 Y169.308 E.70158
G1 X136.257 Y169.835 E.01627
G1 X120.187 Y153.765 E.70158
G1 X120.178 Y154.292 E.01627
G1 X136.248 Y170.362 E.70158
G1 X136.239 Y170.889 E.01627
G1 X120.169 Y154.819 E.70158
G1 X120.161 Y155.346 E.01627
G1 X136.23 Y171.416 E.70158
G1 X136.222 Y171.943 E.01627
G1 X120.152 Y155.873 E.70158
G1 X120.143 Y156.4 E.01627
G1 X136.213 Y172.469 E.70158
G1 X136.204 Y172.996 E.01627
G1 X120.134 Y156.926 E.70158
G1 X120.125 Y157.453 E.01627
G1 X136.195 Y173.523 E.70158
G1 X136.186 Y174.05 E.01627
G1 X120.116 Y157.98 E.70158
G1 X120.107 Y158.507 E.01627
G1 X136.177 Y174.577 E.70158
G1 X136.168 Y175.104 E.01627
G1 X120.098 Y159.034 E.70158
G1 X120.089 Y159.561 E.01627
G1 X136.159 Y175.631 E.70158
G1 X136.15 Y176.157 E.01627
G1 X120.08 Y160.087 E.70158
G1 X120.071 Y160.614 E.01627
G1 X136.141 Y176.684 E.70158
G1 X136.132 Y177.211 E.01627
G1 X120.062 Y161.141 E.70158
G1 X120.054 Y161.668 E.01627
G1 X136.123 Y177.738 E.70158
G1 X136.115 Y178.265 E.01627
G1 X120.045 Y162.195 E.70158
G1 X120.036 Y162.722 E.01627
G1 X136.106 Y178.792 E.70158
G1 X136.097 Y179.318 E.01627
G1 X120.027 Y163.248 E.70158
G1 X120.018 Y163.775 E.01627
G1 X136.088 Y179.845 E.70158
G1 X136.079 Y180.372 E.01627
G1 X120.009 Y164.302 E.70158
G1 X120 Y164.829 E.01627
G1 X136.07 Y180.899 E.70158
G1 X136.061 Y181.426 E.01627
G1 X119.991 Y165.356 E.70158
G1 X119.982 Y165.883 E.01627
G1 X135.956 Y181.857 E.69738
G1 X135.411 Y181.847 E.01683
G1 X119.973 Y166.41 E.67398
G1 X119.964 Y166.936 E.01627
G1 X134.866 Y181.838 E.65057
G1 X134.321 Y181.829 E.01683
G1 X119.955 Y167.463 E.62717
G1 X119.947 Y167.99 E.01627
G1 X133.776 Y181.82 E.60377
G1 X133.231 Y181.81 E.01683
G1 X119.938 Y168.517 E.58036
G1 X119.929 Y169.044 E.01627
G1 X132.686 Y181.801 E.55696
G1 X132.141 Y181.792 E.01683
G1 X119.92 Y169.571 E.53356
G1 X119.911 Y170.097 E.01627
G1 X131.596 Y181.783 E.51015
G1 X131.051 Y181.774 E.01683
G1 X119.902 Y170.624 E.48675
G1 X119.893 Y171.151 E.01627
G1 X130.506 Y181.764 E.46335
G1 X129.961 Y181.755 E.01683
G1 X119.884 Y171.678 E.43994
G1 X119.875 Y172.205 E.01627
G1 X129.416 Y181.746 E.41654
G1 X128.871 Y181.737 E.01683
G1 X119.866 Y172.732 E.39314
G1 X119.857 Y173.259 E.01627
G1 X128.326 Y181.727 E.36973
G1 X127.781 Y181.718 E.01683
G1 X119.848 Y173.785 E.34633
G1 X119.84 Y174.312 E.01627
G1 X127.236 Y181.709 E.32293
G1 X126.691 Y181.7 E.01683
G1 X119.831 Y174.839 E.29952
G1 X119.822 Y175.366 E.01627
G1 X126.146 Y181.691 E.27612
G1 X125.601 Y181.681 E.01683
G1 X119.813 Y175.893 E.25272
M73 P4 R221
G1 X119.804 Y176.42 E.01627
G1 X125.056 Y181.672 E.22931
G1 X124.511 Y181.663 E.01683
G1 X119.795 Y176.946 E.20591
G1 X119.786 Y177.473 E.01627
G1 X123.966 Y181.654 E.18251
G1 X123.421 Y181.644 E.01683
G1 X119.777 Y178 E.1591
G1 X119.768 Y178.527 E.01627
G1 X122.876 Y181.635 E.1357
G1 X122.332 Y181.626 E.01683
G1 X119.759 Y179.054 E.1123
G1 X119.75 Y179.581 E.01627
G1 X121.787 Y181.617 E.08889
G1 X121.242 Y181.608 E.01683
G1 X119.742 Y180.108 E.06549
G1 X119.733 Y180.634 E.01627
G1 X120.697 Y181.598 E.04208
G1 X120.152 Y181.589 E.01683
G1 X119.557 Y180.994 E.02597
; CHANGE_LAYER
; LAYER_HEIGHT: 0.200000
; LINE_WIDTH: 0.379500
G1 X137.662003 Y129.716003 Z0.600000 F20000.000000 E-.8
; Layers: 3
M106 S255
M106 P2 S178
M106 P3 S150
; --- LbL -> Helical Transition Wedge (extrude 0 -> 1) ---
G0 X137.662003 Y129.716003 Z0.700000 F2400.000000
G1 E0.80000 F1800.00000
G1 X136.76700 Y182.59599 Z0.71268 E0.98329 F2400.00000
G1 X118.97900 Y182.29500 Z0.71694 E0.34328 F2400.00000
G1 X119.87400 Y129.41499 Z0.72962 E1.13116 F2400.00000
G1 X119.98700 Y129.41701 Z0.72965 E0.00242 F2400.00000
G1 X137.66200 Y129.71600 Z0.73389 E0.39053 F2400.00000
G1 X136.89027 Y130.46206 Z0.73415 E0.02376 F2400.00000
G1 X136.02095 Y181.82426 Z0.74646 E1.24141 F2400.00000
G1 X119.75073 Y181.54895 Z0.75036 E0.40372 F2400.00000
G1 X120.62005 Y130.18682 Z0.76268 E1.37887 F2400.00000
G1 X136.89027 Y130.46206 Z0.76658 E0.44726 F2400.00000
G1 X137.27613 Y130.08903 Z0.76671 E0.01476 F2400.00000
G1 X136.39397 Y182.21013 Z0.77921 E1.54140 F2400.00000
G1 X119.36486 Y181.92197 Z0.78329 E0.51508 F2400.00000
G1 X120.24702 Y129.80096 Z0.79579 E1.68401 F2400.00000
G1 X137.27613 Y130.08903 Z0.79987 E0.56168 F2400.00000
G1 X137.66200 Y129.71600 Z0.80000 E0.01771 F2400.00000
G1 X137.66100 Y129.71600 Z0.80000 E0.00003 F2400.00000
; Layers: 4
G0 X137.66100 Y129.71600 Z0.80000 F2400.00000
G1 X136.76700 Y182.59599 Z0.82536 E0.98329 F2400.00000
G1 X118.97900 Y182.29500 Z0.83389 E0.34329 F2400.00000
G1 X119.87400 Y129.41499 Z0.85925 E1.13116 F2400.00000
G1 X120.08000 Y129.41901 Z0.85935 E0.00441 F2400.00000
G1 X137.66100 Y129.71600 Z0.86778 E0.38845 F2400.00000
G1 X136.88927 Y130.46207 Z0.86829 E0.02376 F2400.00000
G1 X136.02094 Y181.82426 Z0.89293 E1.24142 F2400.00000
G1 X119.75073 Y181.54895 Z0.90073 E0.40372 F2400.00000
G1 X120.62004 Y130.18724 Z0.92536 E1.37886 F2400.00000
G1 X136.88927 Y130.46207 Z0.93316 E0.44724 F2400.00000
G1 X137.27513 Y130.08904 Z0.93342 E0.01476 F2400.00000
G1 X136.39397 Y182.21013 Z0.95841 E1.54140 F2400.00000
G1 X119.36486 Y181.92197 Z0.96658 E0.51508 F2400.00000
G1 X120.24702 Y129.80138 Z0.99158 E1.68400 F2400.00000
G1 X137.27513 Y130.08904 Z0.99974 E0.56165 F2400.00000
G1 X137.66100 Y129.71600 Z1.00000 E0.01771 F2400.00000
; Layers: 5
G0 X137.66100 Y129.71600 Z1.00000 F2400.00000
G1 X136.76601 Y182.59599 Z1.02536 E1.74529 F2400.00000
G1 X118.97900 Y182.29500 Z1.03389 E0.58706 F2400.00000
G1 X119.87400 Y129.41499 Z1.05925 E1.74529 F2400.00000
G1 X120.17200 Y129.42000 Z1.05939 E0.00984 F2400.00000
G1 X137.66100 Y129.71600 Z1.06778 E0.57722 F2400.00000
G1 X136.88926 Y130.46205 Z1.06829 E0.03542 F2400.00000
G1 X136.01996 Y181.82426 Z1.09293 E1.69520 F2400.00000
G1 X119.75073 Y181.54895 Z1.10073 E0.53696 F2400.00000
G1 X120.62005 Y130.18669 Z1.12536 E1.69520 F2400.00000
G1 X136.88926 Y130.46205 Z1.13316 E0.53696 F2400.00000
G1 X137.27513 Y130.08903 Z1.13342 E0.01771 F2400.00000
G1 X136.39298 Y182.21013 Z1.15841 E1.72024 F2400.00000
G1 X119.36486 Y181.92197 Z1.16658 E0.56201 F2400.00000
G1 X120.24702 Y129.80082 Z1.19158 E1.72024 F2400.00000
G1 X137.27513 Y130.08903 Z1.19974 E0.56201 F2400.00000
G1 X137.66100 Y129.71600 Z1.20000 E0.01771 F2400.00000
; Layers: 6
G0 X137.66100 Y129.71600 Z1.20000 F2400.00000
G1 X136.76601 Y182.59599 Z1.22536 E1.74529 F2400.00000
G1 X118.97900 Y182.29500 Z1.23389 E0.58706 F2400.00000
G1 X119.87400 Y129.41499 Z1.25925 E1.74529 F2400.00000
G1 X120.26400 Y129.42200 Z1.25944 E0.01287 F2400.00000
G1 X137.66100 Y129.71600 Z1.26778 E0.57418 F2400.00000
G1 X136.88926 Y130.46207 Z1.26829 E0.03542 F2400.00000
G1 X136.01996 Y181.82426 Z1.29293 E1.69520 F2400.00000
G1 X119.75073 Y181.54895 Z1.30073 E0.53696 F2400.00000
G1 X120.62004 Y130.18712 Z1.32536 E1.69518 F2400.00000
G1 X136.88926 Y130.46207 Z1.33316 E0.53696 F2400.00000
G1 X137.27513 Y130.08904 Z1.33342 E0.01771 F2400.00000
G1 X136.39298 Y182.21013 Z1.35841 E1.72024 F2400.00000
G1 X119.36486 Y181.92197 Z1.36658 E0.56201 F2400.00000
G1 X120.24702 Y129.80125 Z1.39158 E1.72023 F2400.00000
G1 X120.25739 Y129.80144 Z1.39158 E0.00034 F2400.00000
G1 X137.27513 Y130.08904 Z1.39974 E0.56167 F2400.00000
G1 X137.66100 Y129.71600 Z1.40000 E0.01771 F2400.00000
; Layers: 7
G0 X137.66100 Y129.71600 Z1.40000 F2400.00000
G1 X136.76601 Y182.59599 Z1.42536 E1.74529 F2400.00000
G1 X118.97900 Y182.29500 Z1.43389 E0.58706 F2400.00000
G1 X119.87300 Y129.41499 Z1.45925 E1.74529 F2400.00000
G1 X120.35700 Y129.42300 Z1.45948 E0.01597 F2400.00000
G1 X137.66100 Y129.71600 Z1.46778 E0.57111 F2400.00000
G1 X136.88926 Y130.46204 Z1.46829 E0.03542 F2400.00000
G1 X136.01996 Y181.82426 Z1.49293 E1.69520 F2400.00000
G1 X119.75072 Y181.54895 Z1.50073 E0.53696 F2400.00000
G1 X120.61907 Y130.18655 Z1.52536 E1.69520 F2400.00000
G1 X136.88926 Y130.46204 Z1.53316 E0.53699 F2400.00000
G1 X137.27513 Y130.08902 Z1.53342 E0.01771 F2400.00000
G1 X136.39298 Y182.21013 Z1.55841 E1.72024 F2400.00000
G1 X119.36486 Y181.92197 Z1.56658 E0.56201 F2400.00000
G1 X120.24603 Y129.80072 Z1.59158 E1.72025 F2400.00000
G1 X120.35065 Y129.80245 Z1.59163 E0.00345 F2400.00000
G1 X137.27513 Y130.08902 Z1.59974 E0.55859 F2400.00000
G1 X137.66100 Y129.71600 Z1.60000 E0.01771 F2400.00000
; Layers: 8
G0 X137.66100 Y129.71600 Z1.60000 F2400.00000
G1 X136.76601 Y182.59599 Z1.62536 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z1.63389 E0.58709 F2400.00000
G1 X119.87300 Y129.41499 Z1.65925 E1.74529 F2400.00000
G1 X120.44900 Y129.42500 Z1.65953 E0.01901 F2400.00000
G1 X137.66100 Y129.71600 Z1.66778 E0.56808 F2400.00000
G1 X136.88926 Y130.46206 Z1.66829 E0.03542 F2400.00000
G1 X136.01996 Y181.82426 Z1.69293 E1.69520 F2400.00000
G1 X119.74973 Y181.54895 Z1.70073 E0.53699 F2400.00000
G1 X120.61904 Y130.18699 Z1.72536 E1.69519 F2400.00000
G1 X136.88926 Y130.46206 Z1.73316 E0.53699 F2400.00000
G1 X137.27513 Y130.08903 Z1.73342 E0.01771 F2400.00000
G1 X136.39298 Y182.21013 Z1.75841 E1.72024 F2400.00000
G1 X119.36386 Y181.92197 Z1.76658 E0.56204 F2400.00000
G1 X120.24602 Y129.80103 Z1.79158 E1.72024 F2400.00000
G1 X120.44249 Y129.80445 Z1.79167 E0.00648 F2400.00000
G1 X137.27513 Y130.08903 Z1.79974 E0.55556 F2400.00000
G1 X137.66100 Y129.71600 Z1.80000 E0.01771 F2400.00000
; Layers: 9
G0 X137.66100 Y129.71600 Z1.80000 F2400.00000
G1 X136.76601 Y182.59599 Z1.82536 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z1.83389 E0.58709 F2400.00000
G1 X119.87300 Y129.41499 Z1.85925 E1.74529 F2400.00000
G1 X120.54200 Y129.42599 Z1.85957 E0.02208 F2400.00000
G1 X137.66100 Y129.71600 Z1.86778 E0.56501 F2400.00000
G1 X136.88926 Y130.46204 Z1.86829 E0.03542 F2400.00000
G1 X136.01996 Y181.82426 Z1.89293 E1.69520 F2400.00000
G1 X119.74973 Y181.54895 Z1.90073 E0.53699 F2400.00000
G1 X120.61905 Y130.18641 Z1.92536 E1.69521 F2400.00000
G1 X136.88926 Y130.46204 Z1.93316 E0.53699 F2400.00000
G1 X137.27513 Y130.08902 Z1.93342 E0.01771 F2400.00000
G1 X136.39298 Y182.21013 Z1.95841 E1.72024 F2400.00000
G1 X119.36386 Y181.92197 Z1.96658 E0.56204 F2400.00000
G1 X120.24603 Y129.80068 Z1.99158 E1.72025 F2400.00000
G1 X120.53567 Y129.80544 Z1.99172 E0.00956 F2400.00000
G1 X137.27513 Y130.08902 Z1.99974 E0.55248 F2400.00000
G1 X137.66100 Y129.71600 Z2.00000 E0.01771 F2400.00000
; Layers: 10
G0 X137.66100 Y129.71600 Z2.00000 F2400.00000
G1 X136.76601 Y182.59599 Z2.02536 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z2.03389 E0.58709 F2400.00000
G1 X119.87300 Y129.41499 Z2.05925 E1.74529 F2400.00000
G1 X120.63400 Y129.42799 Z2.05961 E0.02512 F2400.00000
G1 X137.66100 Y129.71600 Z2.06778 E0.56197 F2400.00000
G1 X136.88926 Y130.46206 Z2.06829 E0.03542 F2400.00000
G1 X136.01996 Y181.82426 Z2.09293 E1.69520 F2400.00000
G1 X119.74973 Y181.54895 Z2.10073 E0.53699 F2400.00000
G1 X120.61905 Y130.18685 Z2.12536 E1.69519 F2400.00000
G1 X120.62110 Y130.18688 Z2.12536 E0.00007 F2400.00000
G1 X136.88926 Y130.46206 Z2.13316 E0.53693 F2400.00000
G1 X137.27513 Y130.08903 Z2.13342 E0.01771 F2400.00000
G1 X136.39298 Y182.21013 Z2.15841 E1.72024 F2400.00000
G1 X119.36386 Y181.92197 Z2.16658 E0.56204 F2400.00000
G1 X120.24602 Y129.80092 Z2.19158 E1.72024 F2400.00000
G1 X120.62755 Y129.80744 Z2.19176 E0.01259 F2400.00000
G1 X137.27513 Y130.08903 Z2.19974 E0.54945 F2400.00000
G1 X137.66100 Y129.71600 Z2.20000 E0.01771 F2400.00000
; Layers: 11
G0 X137.66100 Y129.71600 Z2.20000 F2400.00000
G1 X136.76601 Y182.59599 Z2.22536 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z2.23389 E0.58709 F2400.00000
G1 X119.87300 Y129.41499 Z2.25925 E1.74529 F2400.00000
G1 X120.72600 Y129.42999 Z2.25966 E0.02815 F2400.00000
G1 X137.66100 Y129.71600 Z2.26778 E0.55893 F2400.00000
G1 X136.88926 Y130.46208 Z2.26829 E0.03542 F2400.00000
G1 X136.01996 Y181.82426 Z2.29293 E1.69519 F2400.00000
G1 X119.74973 Y181.54895 Z2.30073 E0.53699 F2400.00000
G1 X120.61904 Y130.18723 Z2.32536 E1.69518 F2400.00000
G1 X120.71292 Y130.18888 Z2.32540 E0.00310 F2400.00000
G1 X136.88926 Y130.46208 Z2.33316 E0.53390 F2400.00000
G1 X137.27513 Y130.08904 Z2.33342 E0.01771 F2400.00000
G1 X136.39298 Y182.21013 Z2.35841 E1.72024 F2400.00000
G1 X119.36386 Y181.92197 Z2.36658 E0.56204 F2400.00000
G1 X120.24602 Y129.80111 Z2.39158 E1.72023 F2400.00000
G1 X120.71946 Y129.80944 Z2.39180 E0.01563 F2400.00000
G1 X137.27513 Y130.08904 Z2.39974 E0.54642 F2400.00000
G1 X137.66100 Y129.71600 Z2.40000 E0.01771 F2400.00000
; Layers: 12
G0 X137.66100 Y129.71600 Z2.40000 F2400.00000
G1 X136.76601 Y182.59599 Z2.42536 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z2.43389 E0.58709 F2400.00000
G1 X119.87300 Y129.41499 Z2.45925 E1.74529 F2400.00000
G1 X120.81900 Y129.43100 Z2.45970 E0.03122 F2400.00000
G1 X137.66100 Y129.71600 Z2.46778 E0.55587 F2400.00000
G1 X136.88926 Y130.46205 Z2.46829 E0.03542 F2400.00000
G1 X136.01996 Y181.82426 Z2.49293 E1.69520 F2400.00000
G1 X119.74973 Y181.54895 Z2.50073 E0.53699 F2400.00000
G1 X120.61905 Y130.18673 Z2.52536 E1.69520 F2400.00000
G1 X120.80616 Y130.18989 Z2.52545 E0.00618 F2400.00000
G1 X136.88926 Y130.46205 Z2.53316 E0.53082 F2400.00000
G1 X137.27513 Y130.08903 Z2.53342 E0.01771 F2400.00000
G1 X136.39298 Y182.21013 Z2.55841 E1.72024 F2400.00000
G1 X119.36386 Y181.92197 Z2.56658 E0.56204 F2400.00000
G1 X120.24602 Y129.80086 Z2.59158 E1.72024 F2400.00000
G1 X120.81258 Y129.81045 Z2.59185 E0.01870 F2400.00000
G1 X137.27513 Y130.08903 Z2.59974 E0.54334 F2400.00000
G1 X137.66100 Y129.71600 Z2.60000 E0.01771 F2400.00000
; Layers: 13
G0 X137.66100 Y129.71600 Z2.60000 F2400.00000
G1 X136.76601 Y182.59599 Z2.62536 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z2.63389 E0.58709 F2400.00000
G1 X119.87300 Y129.41499 Z2.65925 E1.74529 F2400.00000
G1 X120.91100 Y129.43300 Z2.65975 E0.03426 F2400.00000
G1 X137.66100 Y129.71600 Z2.66778 E0.55283 F2400.00000
G1 X136.88926 Y130.46207 Z2.66829 E0.03542 F2400.00000
G1 X136.01996 Y181.82426 Z2.69293 E1.69520 F2400.00000
G1 X119.74973 Y181.54895 Z2.70073 E0.53699 F2400.00000
G1 X120.61904 Y130.18705 Z2.72536 E1.69519 F2400.00000
G1 X120.89801 Y130.19189 Z2.72549 E0.00921 F2400.00000
G1 X136.88926 Y130.46207 Z2.73316 E0.52779 F2400.00000
G1 X137.27513 Y130.08904 Z2.73342 E0.01771 F2400.00000
G1 X136.39298 Y182.21013 Z2.75841 E1.72024 F2400.00000
G1 X119.36386 Y181.92197 Z2.76658 E0.56204 F2400.00000
G1 X120.24602 Y129.80102 Z2.79158 E1.72024 F2400.00000
G1 X120.90451 Y129.81244 Z2.79189 E0.02173 F2400.00000
G1 X137.27513 Y130.08904 Z2.79974 E0.54031 F2400.00000
G1 X137.66100 Y129.71600 Z2.80000 E0.01771 F2400.00000
G1 X137.66000 Y129.71600 Z2.80000 E0.00003 F2400.00000
; Layers: 14
G0 X137.66000 Y129.71600 Z2.80000 F2400.00000
G1 X136.76601 Y182.59599 Z2.82536 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z2.83389 E0.58709 F2400.00000
G1 X119.87300 Y129.41499 Z2.85925 E1.74529 F2400.00000
G1 X121.00300 Y129.43401 Z2.85979 E0.03730 F2400.00000
G1 X137.66000 Y129.71600 Z2.86778 E0.54976 F2400.00000
G1 X136.88828 Y130.46205 Z2.86829 E0.03542 F2400.00000
G1 X136.01995 Y181.82426 Z2.89293 E1.69520 F2400.00000
G1 X119.74973 Y181.54895 Z2.90073 E0.53699 F2400.00000
G1 X120.61905 Y130.18665 Z2.92536 E1.69520 F2400.00000
G1 X120.99019 Y130.19290 Z2.92554 E0.01225 F2400.00000
G1 X136.88828 Y130.46205 Z2.93316 E0.52471 F2400.00000
G1 X137.27414 Y130.08903 Z2.93342 E0.01771 F2400.00000
G1 X136.39298 Y182.21013 Z2.95841 E1.72024 F2400.00000
G1 X119.36386 Y181.92197 Z2.96658 E0.56204 F2400.00000
G1 X120.24603 Y129.80082 Z2.99158 E1.72024 F2400.00000
G1 X120.99659 Y129.81345 Z2.99194 E0.02477 F2400.00000
G1 X137.27414 Y130.08903 Z2.99974 E0.53724 F2400.00000
G1 X137.66000 Y129.71600 Z3.00000 E0.01771 F2400.00000
; Layers: 15
G0 X137.66000 Y129.71600 Z3.00000 F2400.00000
G1 X136.76500 Y182.59599 Z3.02536 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z3.03389 E0.58706 F2400.00000
G1 X119.87300 Y129.41499 Z3.05925 E1.74529 F2400.00000
G1 X121.09600 Y129.43600 Z3.05984 E0.04036 F2400.00000
G1 X137.66000 Y129.71600 Z3.06778 E0.54669 F2400.00000
G1 X136.88827 Y130.46207 Z3.06829 E0.03542 F2400.00000
G1 X136.01895 Y181.82426 Z3.09293 E1.69520 F2400.00000
G1 X119.74973 Y181.54895 Z3.10073 E0.53696 F2400.00000
G1 X120.61904 Y130.18692 Z3.12536 E1.69519 F2400.00000
G1 X121.08307 Y130.19489 Z3.12558 E0.01532 F2400.00000
G1 X136.88827 Y130.46207 Z3.13316 E0.52165 F2400.00000
G1 X137.27414 Y130.08903 Z3.13342 E0.01771 F2400.00000
G1 X136.39198 Y182.21013 Z3.15841 E1.72024 F2400.00000
G1 X119.36386 Y181.92197 Z3.16658 E0.56201 F2400.00000
G1 X120.24602 Y129.80096 Z3.19158 E1.72024 F2400.00000
G1 X121.08953 Y129.81545 Z3.19198 E0.02784 F2400.00000
G1 X137.27414 Y130.08903 Z3.19974 E0.53417 F2400.00000
G1 X137.66000 Y129.71600 Z3.20000 E0.01771 F2400.00000
; Layers: 16
G0 X137.66000 Y129.71600 Z3.20000 F2400.00000
G1 X136.76500 Y182.59599 Z3.22536 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z3.23389 E0.58706 F2400.00000
G1 X119.87300 Y129.41499 Z3.25925 E1.74529 F2400.00000
G1 X121.18800 Y129.43700 Z3.25988 E0.04340 F2400.00000
G1 X137.66000 Y129.71600 Z3.26778 E0.54365 F2400.00000
G1 X136.88827 Y130.46204 Z3.26829 E0.03542 F2400.00000
G1 X136.01895 Y181.82426 Z3.29293 E1.69520 F2400.00000
G1 X119.74973 Y181.54895 Z3.30073 E0.53696 F2400.00000
G1 X120.61905 Y130.18658 Z3.32536 E1.69520 F2400.00000
G1 X121.17523 Y130.19589 Z3.32563 E0.01836 F2400.00000
G1 X136.88827 Y130.46204 Z3.33316 E0.51860 F2400.00000
G1 X137.27414 Y130.08902 Z3.33342 E0.01771 F2400.00000
G1 X136.39198 Y182.21013 Z3.35841 E1.72024 F2400.00000
G1 X119.36386 Y181.92197 Z3.36658 E0.56201 F2400.00000
G1 X120.24603 Y129.80079 Z3.39158 E1.72025 F2400.00000
G1 X121.18162 Y129.81644 Z3.39203 E0.03088 F2400.00000
G1 X137.27414 Y130.08902 Z3.39974 E0.53113 F2400.00000
G1 X137.66000 Y129.71600 Z3.40000 E0.01771 F2400.00000
; Layers: 17
G0 X137.66000 Y129.71600 Z3.40000 F2400.00000
G1 X136.76500 Y182.59599 Z3.42536 E1.74529 F2400.00000
G1 X118.97800 Y182.29500 Z3.43389 E0.58706 F2400.00000
G1 X119.87200 Y129.41499 Z3.45925 E1.74529 F2400.00000
G1 X121.28000 Y129.43900 Z3.45992 E0.04647 F2400.00000
G1 X137.66000 Y129.71600 Z3.46778 E0.54062 F2400.00000
G1 X136.88827 Y130.46206 Z3.46829 E0.03542 F2400.00000
G1 X136.01895 Y181.82426 Z3.49293 E1.69520 F2400.00000
G1 X119.74972 Y181.54895 Z3.50073 E0.53696 F2400.00000
G1 X120.61806 Y130.18682 Z3.52536 E1.69519 F2400.00000
G1 X121.26711 Y130.19789 Z3.52567 E0.02142 F2400.00000
G1 X136.88827 Y130.46206 Z3.53316 E0.51557 F2400.00000
G1 X137.27414 Y130.08903 Z3.53342 E0.01771 F2400.00000
G1 X136.39198 Y182.21013 Z3.55841 E1.72024 F2400.00000
G1 X119.36386 Y181.92197 Z3.56658 E0.56201 F2400.00000
G1 X120.24503 Y129.80091 Z3.59158 E1.72024 F2400.00000
G1 X121.27356 Y129.81844 Z3.59207 E0.03395 F2400.00000
G1 X137.27414 Y130.08903 Z3.59974 E0.52809 F2400.00000
G1 X137.66000 Y129.71600 Z3.60000 E0.01771 F2400.00000
; Layers: 18
G0 X137.66000 Y129.71600 Z3.60000 F2400.00000
G1 X136.76500 Y182.59599 Z3.62536 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z3.63389 E0.58709 F2400.00000
G1 X119.87200 Y129.41499 Z3.65925 E1.74529 F2400.00000
G1 X121.37300 Y129.44000 Z3.65997 E0.04954 F2400.00000
G1 X137.66000 Y129.71600 Z3.66778 E0.53755 F2400.00000
G1 X136.88827 Y130.46203 Z3.66829 E0.03542 F2400.00000
G1 X136.01895 Y181.82426 Z3.69293 E1.69520 F2400.00000
G1 X119.74873 Y181.54895 Z3.70073 E0.53699 F2400.00000
G1 X120.61805 Y130.18653 Z3.72536 E1.69520 F2400.00000
G1 X121.36025 Y130.19890 Z3.72572 E0.02450 F2400.00000
G1 X136.88827 Y130.46203 Z3.73316 E0.51250 F2400.00000
G1 X137.27414 Y130.08902 Z3.73342 E0.01771 F2400.00000
G1 X136.39198 Y182.21013 Z3.75841 E1.72024 F2400.00000
G1 X119.36287 Y181.92197 Z3.76658 E0.56204 F2400.00000
G1 X120.24503 Y129.80076 Z3.79158 E1.72025 F2400.00000
G1 X121.36662 Y129.81945 Z3.79211 E0.03702 F2400.00000
G1 X137.27414 Y130.08902 Z3.79974 E0.52502 F2400.00000
G1 X137.66000 Y129.71600 Z3.80000 E0.01771 F2400.00000
; Layers: 19
G0 X137.66000 Y129.71600 Z3.80000 F2400.00000
G1 X136.76500 Y182.59599 Z3.82536 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z3.83389 E0.58709 F2400.00000
G1 X119.87200 Y129.41499 Z3.85925 E1.74529 F2400.00000
G1 X121.46500 Y129.44200 Z3.86001 E0.05258 F2400.00000
G1 X137.66000 Y129.71600 Z3.86778 E0.53451 F2400.00000
G1 X136.88827 Y130.46206 Z3.86829 E0.03542 F2400.00000
G1 X136.01895 Y181.82426 Z3.89293 E1.69520 F2400.00000
G1 X119.74873 Y181.54895 Z3.90073 E0.53699 F2400.00000
G1 X120.61805 Y130.18675 Z3.92536 E1.69520 F2400.00000
G1 X121.45214 Y130.20089 Z3.92576 E0.02753 F2400.00000
G1 X136.88827 Y130.46206 Z3.93316 E0.50947 F2400.00000
G1 X137.27414 Y130.08903 Z3.93342 E0.01771 F2400.00000
G1 X136.39198 Y182.21013 Z3.95841 E1.72024 F2400.00000
G1 X119.36287 Y181.92197 Z3.96658 E0.56204 F2400.00000
G1 X120.24502 Y129.80087 Z3.99158 E1.72024 F2400.00000
G1 X121.45857 Y129.82145 Z3.99216 E0.04005 F2400.00000
G1 X137.27414 Y130.08903 Z3.99974 E0.52199 F2400.00000
G1 X137.66000 Y129.71600 Z4.00000 E0.01771 F2400.00000
; Layers: 20
G0 X137.66000 Y129.71600 Z4.00000 F2400.00000
G1 X136.76500 Y182.59599 Z4.02536 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z4.03389 E0.58709 F2400.00000
G1 X119.87200 Y129.41499 Z4.05925 E1.74529 F2400.00000
G1 X121.55700 Y129.44400 Z4.06006 E0.05561 F2400.00000
G1 X137.66000 Y129.71600 Z4.06778 E0.53148 F2400.00000
G1 X136.88827 Y130.46208 Z4.06829 E0.03542 F2400.00000
G1 X136.01895 Y181.82426 Z4.09293 E1.69520 F2400.00000
G1 X119.74873 Y181.54895 Z4.10073 E0.53699 F2400.00000
G1 X120.61804 Y130.18695 Z4.12536 E1.69519 F2400.00000
G1 X121.54406 Y130.20289 Z4.12580 E0.03056 F2400.00000
G1 X136.88827 Y130.46208 Z4.13316 E0.50643 F2400.00000
G1 X137.27414 Y130.08904 Z4.13342 E0.01771 F2400.00000
G1 X136.39198 Y182.21013 Z4.15841 E1.72024 F2400.00000
G1 X119.36287 Y181.92197 Z4.16658 E0.56204 F2400.00000
G1 X120.24502 Y129.80097 Z4.19158 E1.72024 F2400.00000
G1 X121.55053 Y129.82345 Z4.19220 E0.04309 F2400.00000
G1 X137.27414 Y130.08904 Z4.19974 E0.51895 F2400.00000
G1 X137.66000 Y129.71600 Z4.20000 E0.01771 F2400.00000
; Layers: 21
G0 X137.66000 Y129.71600 Z4.20000 F2400.00000
G1 X136.76500 Y182.59599 Z4.22536 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z4.23389 E0.58709 F2400.00000
G1 X119.87200 Y129.41499 Z4.25925 E1.74529 F2400.00000
G1 X121.65000 Y129.44501 Z4.26010 E0.05868 F2400.00000
G1 X137.66000 Y129.71600 Z4.26778 E0.52841 F2400.00000
G1 X136.88827 Y130.46205 Z4.26829 E0.03542 F2400.00000
G1 X136.01895 Y181.82426 Z4.29293 E1.69520 F2400.00000
G1 X119.74873 Y181.54895 Z4.30073 E0.53699 F2400.00000
G1 X120.61805 Y130.18670 Z4.32536 E1.69520 F2400.00000
G1 X121.63717 Y130.20390 Z4.32585 E0.03364 F2400.00000
G1 X136.88827 Y130.46205 Z4.33316 E0.50336 F2400.00000
G1 X137.27414 Y130.08903 Z4.33342 E0.01771 F2400.00000
G1 X136.39198 Y182.21013 Z4.35841 E1.72024 F2400.00000
G1 X119.36287 Y181.92197 Z4.36658 E0.56204 F2400.00000
G1 X120.24503 Y129.80084 Z4.39158 E1.72024 F2400.00000
G1 X121.64359 Y129.82445 Z4.39225 E0.04616 F2400.00000
G1 X137.27414 Y130.08903 Z4.39974 E0.51588 F2400.00000
G1 X137.66000 Y129.71600 Z4.40000 E0.01771 F2400.00000
; Layers: 22
G0 X137.66000 Y129.71600 Z4.40000 F2400.00000
G1 X136.76500 Y182.59599 Z4.42536 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z4.43389 E0.58709 F2400.00000
G1 X119.87200 Y129.41499 Z4.45925 E1.74529 F2400.00000
G1 X121.74200 Y129.44701 Z4.46015 E0.06172 F2400.00000
G1 X137.66000 Y129.71600 Z4.46778 E0.52537 F2400.00000
G1 X136.88827 Y130.46207 Z4.46829 E0.03542 F2400.00000
G1 X136.01895 Y181.82426 Z4.49293 E1.69520 F2400.00000
G1 X119.74873 Y181.54895 Z4.50073 E0.53699 F2400.00000
G1 X120.61805 Y130.18688 Z4.52536 E1.69519 F2400.00000
G1 X121.72909 Y130.20590 Z4.52589 E0.03667 F2400.00000
G1 X136.88827 Y130.46207 Z4.53316 E0.50032 F2400.00000
G1 X137.27414 Y130.08904 Z4.53342 E0.01771 F2400.00000
G1 X136.39198 Y182.21013 Z4.55841 E1.72024 F2400.00000
G1 X119.36287 Y181.92197 Z4.56658 E0.56204 F2400.00000
G1 X120.24502 Y129.80093 Z4.59158 E1.72024 F2400.00000
G1 X121.73554 Y129.82645 Z4.59229 E0.04919 F2400.00000
G1 X137.27414 Y130.08904 Z4.59974 E0.51285 F2400.00000
G1 X137.66000 Y129.71600 Z4.60000 E0.01771 F2400.00000
; Layers: 23
G0 X137.66000 Y129.71600 Z4.60000 F2400.00000
G1 X136.76500 Y182.59599 Z4.62536 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z4.63389 E0.58709 F2400.00000
G1 X119.87200 Y129.41499 Z4.65925 E1.74529 F2400.00000
G1 X121.83400 Y129.44800 Z4.66019 E0.06476 F2400.00000
G1 X137.66000 Y129.71600 Z4.66778 E0.52233 F2400.00000
G1 X136.88827 Y130.46204 Z4.66829 E0.03542 F2400.00000
G1 X136.01895 Y181.82426 Z4.69293 E1.69520 F2400.00000
G1 X119.74873 Y181.54895 Z4.70073 E0.53699 F2400.00000
G1 X120.61805 Y130.18665 Z4.72536 E1.69520 F2400.00000
G1 X121.82119 Y130.20689 Z4.72594 E0.03971 F2400.00000
G1 X136.88827 Y130.46204 Z4.73316 E0.49728 F2400.00000
G1 X137.27414 Y130.08902 Z4.73342 E0.01771 F2400.00000
G1 X136.39198 Y182.21013 Z4.75841 E1.72024 F2400.00000
G1 X119.36287 Y181.92197 Z4.76658 E0.56204 F2400.00000
G1 X120.24503 Y129.80082 Z4.79158 E1.72024 F2400.00000
G1 X121.82760 Y129.82744 Z4.79234 E0.05223 F2400.00000
G1 X137.27414 Y130.08902 Z4.79974 E0.50981 F2400.00000
G1 X137.66000 Y129.71600 Z4.80000 E0.01771 F2400.00000
G1 X137.65900 Y129.71600 Z4.80000 E0.00003 F2400.00000
; Layers: 24
G0 X137.65900 Y129.71600 Z4.80000 F2400.00000
G1 X136.76500 Y182.59599 Z4.82536 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z4.83389 E0.58709 F2400.00000
G1 X119.87200 Y129.41499 Z4.85925 E1.74529 F2400.00000
G1 X121.92700 Y129.45000 Z4.86023 E0.06782 F2400.00000
G1 X137.65900 Y129.71600 Z4.86778 E0.51923 F2400.00000
G1 X136.88728 Y130.46206 Z4.86829 E0.03542 F2400.00000
G1 X136.01894 Y181.82426 Z4.89293 E1.69519 F2400.00000
G1 X119.74873 Y181.54895 Z4.90073 E0.53699 F2400.00000
G1 X120.61805 Y130.18681 Z4.92536 E1.69519 F2400.00000
G1 X121.91412 Y130.20889 Z4.92598 E0.04278 F2400.00000
G1 X136.88728 Y130.46206 Z4.93316 E0.49418 F2400.00000
G1 X137.27314 Y130.08903 Z4.93342 E0.01771 F2400.00000
G1 X136.39197 Y182.21013 Z4.95841 E1.72024 F2400.00000
G1 X119.36287 Y181.92197 Z4.96658 E0.56204 F2400.00000
G1 X120.24502 Y129.80090 Z4.99158 E1.72024 F2400.00000
G1 X121.92056 Y129.82944 Z4.99238 E0.05530 F2400.00000
G1 X137.27314 Y130.08903 Z4.99974 E0.50671 F2400.00000
G1 X137.65900 Y129.71600 Z5.00000 E0.01771 F2400.00000
; Layers: 25
G0 X137.65900 Y129.71600 Z5.00000 F2400.00000
G1 X136.76401 Y182.59599 Z5.02536 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z5.03389 E0.58706 F2400.00000
G1 X119.87200 Y129.41499 Z5.05925 E1.74529 F2400.00000
G1 X122.01900 Y129.45100 Z5.06028 E0.07086 F2400.00000
G1 X137.65900 Y129.71600 Z5.06778 E0.51619 F2400.00000
G1 X136.88726 Y130.46204 Z5.06829 E0.03542 F2400.00000
G1 X136.01796 Y181.82426 Z5.09293 E1.69520 F2400.00000
G1 X119.74873 Y181.54895 Z5.10073 E0.53696 F2400.00000
G1 X120.61805 Y130.18661 Z5.12536 E1.69520 F2400.00000
G1 X122.00620 Y130.20990 Z5.12603 E0.04582 F2400.00000
G1 X136.88726 Y130.46204 Z5.13316 E0.49115 F2400.00000
G1 X137.27313 Y130.08902 Z5.13342 E0.01771 F2400.00000
G1 X136.39098 Y182.21013 Z5.15841 E1.72024 F2400.00000
G1 X119.36287 Y181.92197 Z5.16658 E0.56201 F2400.00000
G1 X120.24503 Y129.80080 Z5.19158 E1.72025 F2400.00000
G1 X122.01260 Y129.83045 Z5.19242 E0.05834 F2400.00000
G1 X137.27313 Y130.08902 Z5.19974 E0.50367 F2400.00000
G1 X137.65900 Y129.71600 Z5.20000 E0.01771 F2400.00000
; Layers: 26
G0 X137.65900 Y129.71600 Z5.20000 F2400.00000
G1 X136.76401 Y182.59599 Z5.22536 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z5.23389 E0.58706 F2400.00000
G1 X119.87200 Y129.41499 Z5.25925 E1.74529 F2400.00000
G1 X122.11200 Y129.45300 Z5.26032 E0.07393 F2400.00000
G1 X137.65900 Y129.71600 Z5.26778 E0.51312 F2400.00000
G1 X136.88726 Y130.46206 Z5.26829 E0.03542 F2400.00000
G1 X136.01796 Y181.82426 Z5.29293 E1.69520 F2400.00000
G1 X119.74873 Y181.54895 Z5.30073 E0.53696 F2400.00000
G1 X120.61805 Y130.18676 Z5.32536 E1.69520 F2400.00000
G1 X122.09914 Y130.21189 Z5.32607 E0.04888 F2400.00000
G1 X136.88726 Y130.46206 Z5.33316 E0.48808 F2400.00000
G1 X137.27313 Y130.08903 Z5.33342 E0.01771 F2400.00000
G1 X136.39098 Y182.21013 Z5.35841 E1.72024 F2400.00000
G1 X119.36287 Y181.92197 Z5.36658 E0.56201 F2400.00000
G1 X120.24502 Y129.80088 Z5.39158 E1.72024 F2400.00000
G1 X122.10557 Y129.83245 Z5.39247 E0.06141 F2400.00000
G1 X137.27313 Y130.08903 Z5.39974 E0.50060 F2400.00000
G1 X137.65900 Y129.71600 Z5.40000 E0.01771 F2400.00000
; Layers: 27
G0 X137.65900 Y129.71600 Z5.40000 F2400.00000
G1 X136.76401 Y182.59599 Z5.42536 E1.74529 F2400.00000
G1 X118.97700 Y182.29500 Z5.43389 E0.58706 F2400.00000
G1 X119.87100 Y129.41499 Z5.45925 E1.74529 F2400.00000
G1 X122.20400 Y129.45500 Z5.46037 E0.07700 F2400.00000
G1 X137.65900 Y129.71600 Z5.46778 E0.51009 F2400.00000
G1 X136.88726 Y130.46208 Z5.46829 E0.03542 F2400.00000
G1 X136.01796 Y181.82426 Z5.49293 E1.69519 F2400.00000
G1 X119.74872 Y181.54895 Z5.50073 E0.53696 F2400.00000
G1 X120.61706 Y130.18690 Z5.52536 E1.69519 F2400.00000
G1 X122.19109 Y130.21389 Z5.52611 E0.05195 F2400.00000
G1 X136.88726 Y130.46208 Z5.53316 E0.48504 F2400.00000
G1 X137.27313 Y130.08904 Z5.53342 E0.01771 F2400.00000
G1 X136.39098 Y182.21013 Z5.55841 E1.72024 F2400.00000
G1 X119.36286 Y181.92197 Z5.56658 E0.56201 F2400.00000
G1 X120.24403 Y129.80095 Z5.59158 E1.72024 F2400.00000
G1 X122.19754 Y129.83445 Z5.59251 E0.06448 F2400.00000
G1 X137.27313 Y130.08904 Z5.59974 E0.49757 F2400.00000
G1 X137.65900 Y129.71600 Z5.60000 E0.01771 F2400.00000
; Layers: 28
G0 X137.65900 Y129.71600 Z5.60000 F2400.00000
G1 X136.76401 Y182.59599 Z5.62536 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z5.63389 E0.58709 F2400.00000
G1 X119.87100 Y129.41499 Z5.65925 E1.74529 F2400.00000
G1 X122.29600 Y129.45599 Z5.66041 E0.08004 F2400.00000
G1 X137.65900 Y129.71600 Z5.66778 E0.50705 F2400.00000
G1 X136.88726 Y130.46205 Z5.66829 E0.03542 F2400.00000
G1 X136.01796 Y181.82426 Z5.69293 E1.69520 F2400.00000
G1 X119.74773 Y181.54895 Z5.70073 E0.53699 F2400.00000
G1 X120.61705 Y130.18672 Z5.72536 E1.69520 F2400.00000
G1 X122.28316 Y130.21489 Z5.72616 E0.05499 F2400.00000
G1 X136.88726 Y130.46205 Z5.73316 E0.48200 F2400.00000
G1 X137.27313 Y130.08903 Z5.73342 E0.01771 F2400.00000
G1 X136.39098 Y182.21013 Z5.75841 E1.72024 F2400.00000
G1 X119.36187 Y181.92197 Z5.76658 E0.56204 F2400.00000
G1 X120.24403 Y129.80085 Z5.79158 E1.72024 F2400.00000
G1 X122.28958 Y129.83544 Z5.79256 E0.06751 F2400.00000
G1 X137.27313 Y130.08903 Z5.79974 E0.49453 F2400.00000
G1 X137.65900 Y129.71600 Z5.80000 E0.01771 F2400.00000
; Layers: 29
G0 X137.65900 Y129.71600 Z5.80000 F2400.00000
G1 X136.76401 Y182.59599 Z5.82536 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z5.83389 E0.58709 F2400.00000
G1 X119.87100 Y129.41499 Z5.85925 E1.74529 F2400.00000
G1 X122.38900 Y129.45799 Z5.86046 E0.08311 F2400.00000
G1 X137.65900 Y129.71600 Z5.86778 E0.50398 F2400.00000
G1 X136.88726 Y130.46207 Z5.86829 E0.03542 F2400.00000
G1 X136.01796 Y181.82426 Z5.89293 E1.69520 F2400.00000
G1 X119.74773 Y181.54895 Z5.90073 E0.53699 F2400.00000
G1 X120.61705 Y130.18684 Z5.92536 E1.69519 F2400.00000
G1 X122.37611 Y130.21688 Z5.92620 E0.05806 F2400.00000
G1 X136.88726 Y130.46207 Z5.93316 E0.47894 F2400.00000
G1 X137.27313 Y130.08904 Z5.93342 E0.01771 F2400.00000
G1 X136.39098 Y182.21013 Z5.95841 E1.72024 F2400.00000
G1 X119.36187 Y181.92197 Z5.96658 E0.56204 F2400.00000
G1 X120.24402 Y129.80092 Z5.99158 E1.72024 F2400.00000
G1 X122.38255 Y129.83744 Z5.99260 E0.07058 F2400.00000
G1 X137.27313 Y130.08904 Z5.99974 E0.49146 F2400.00000
G1 X137.65900 Y129.71600 Z6.00000 E0.01771 F2400.00000
; Layers: 30
G0 X137.65900 Y129.71600 Z6.00000 F2400.00000
G1 X136.76401 Y182.59599 Z6.02536 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z6.03389 E0.58709 F2400.00000
G1 X119.87100 Y129.41499 Z6.05925 E1.74529 F2400.00000
G1 X122.48100 Y129.45900 Z6.06050 E0.08614 F2400.00000
G1 X137.65900 Y129.71600 Z6.06778 E0.50095 F2400.00000
G1 X136.88726 Y130.46204 Z6.06829 E0.03542 F2400.00000
G1 X136.01796 Y181.82426 Z6.09293 E1.69520 F2400.00000
G1 X119.74773 Y181.54895 Z6.10073 E0.53699 F2400.00000
G1 X120.61705 Y130.18668 Z6.12536 E1.69520 F2400.00000
G1 X122.46818 Y130.21789 Z6.12625 E0.06110 F2400.00000
G1 X136.88726 Y130.46204 Z6.13316 E0.47590 F2400.00000
G1 X137.27313 Y130.08902 Z6.13342 E0.01771 F2400.00000
G1 X136.39098 Y182.21013 Z6.15841 E1.72024 F2400.00000
G1 X119.36187 Y181.92197 Z6.16658 E0.56204 F2400.00000
G1 X120.24403 Y129.80084 Z6.19158 E1.72024 F2400.00000
G1 X122.47459 Y129.83845 Z6.19265 E0.07362 F2400.00000
G1 X137.27313 Y130.08902 Z6.19974 E0.48842 F2400.00000
G1 X137.65900 Y129.71600 Z6.20000 E0.01771 F2400.00000
; Layers: 31
G0 X137.65900 Y129.71600 Z6.20000 F2400.00000
G1 X136.76401 Y182.59599 Z6.22536 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z6.23389 E0.58709 F2400.00000
G1 X119.87100 Y129.41499 Z6.25925 E1.74529 F2400.00000
G1 X122.57300 Y129.46100 Z6.26054 E0.08918 F2400.00000
G1 X137.65900 Y129.71600 Z6.26778 E0.49791 F2400.00000
G1 X136.88726 Y130.46207 Z6.26829 E0.03542 F2400.00000
G1 X136.01796 Y181.82426 Z6.29293 E1.69520 F2400.00000
G1 X119.74773 Y181.54895 Z6.30073 E0.53699 F2400.00000
G1 X120.61705 Y130.18681 Z6.32536 E1.69519 F2400.00000
G1 X122.56012 Y130.21989 Z6.32629 E0.06413 F2400.00000
G1 X136.88726 Y130.46207 Z6.33316 E0.47286 F2400.00000
G1 X137.27313 Y130.08904 Z6.33342 E0.01771 F2400.00000
G1 X136.39098 Y182.21013 Z6.35841 E1.72024 F2400.00000
G1 X119.36187 Y181.92197 Z6.36658 E0.56204 F2400.00000
G1 X120.24403 Y129.80090 Z6.39158 E1.72024 F2400.00000
G1 X122.56656 Y129.84044 Z6.39269 E0.07665 F2400.00000
G1 X137.27313 Y130.08904 Z6.39974 E0.48539 F2400.00000
G1 X137.65900 Y129.71600 Z6.40000 E0.01771 F2400.00000
; Layers: 32
G0 X137.65900 Y129.71600 Z6.40000 F2400.00000
G1 X136.76401 Y182.59599 Z6.42536 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z6.43389 E0.58709 F2400.00000
G1 X119.87100 Y129.41499 Z6.45925 E1.74529 F2400.00000
G1 X122.66600 Y129.46201 Z6.46059 E0.09225 F2400.00000
G1 X137.65900 Y129.71600 Z6.46778 E0.49484 F2400.00000
G1 X136.88726 Y130.46204 Z6.46829 E0.03542 F2400.00000
G1 X136.01796 Y181.82426 Z6.49293 E1.69520 F2400.00000
G1 X119.74773 Y181.54895 Z6.50073 E0.53699 F2400.00000
G1 X120.61705 Y130.18665 Z6.52536 E1.69520 F2400.00000
G1 X122.65319 Y130.22090 Z6.52634 E0.06720 F2400.00000
G1 X136.88726 Y130.46204 Z6.53316 E0.46979 F2400.00000
G1 X137.27313 Y130.08902 Z6.53342 E0.01771 F2400.00000
G1 X136.39098 Y182.21013 Z6.55841 E1.72024 F2400.00000
G1 X119.36187 Y181.92197 Z6.56658 E0.56204 F2400.00000
G1 X120.24403 Y129.80082 Z6.59158 E1.72024 F2400.00000
G1 X122.65960 Y129.84145 Z6.59273 E0.07973 F2400.00000
G1 X137.27313 Y130.08902 Z6.59974 E0.48232 F2400.00000
G1 X137.65900 Y129.71600 Z6.60000 E0.01771 F2400.00000
; Layers: 33
G0 X137.65900 Y129.71600 Z6.60000 F2400.00000
G1 X136.76401 Y182.59599 Z6.62536 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z6.63389 E0.58709 F2400.00000
G1 X119.87100 Y129.41499 Z6.65925 E1.74529 F2400.00000
G1 X122.75800 Y129.46400 Z6.66063 E0.09528 F2400.00000
G1 X137.65900 Y129.71600 Z6.66778 E0.49180 F2400.00000
G1 X136.88726 Y130.46206 Z6.66829 E0.03542 F2400.00000
G1 X136.01796 Y181.82426 Z6.69293 E1.69520 F2400.00000
G1 X119.74773 Y181.54895 Z6.70073 E0.53699 F2400.00000
G1 X120.61705 Y130.18677 Z6.72536 E1.69519 F2400.00000
G1 X122.74514 Y130.22290 Z6.72638 E0.07024 F2400.00000
G1 X136.88726 Y130.46206 Z6.73316 E0.46676 F2400.00000
G1 X137.27313 Y130.08903 Z6.73342 E0.01771 F2400.00000
G1 X136.39098 Y182.21013 Z6.75841 E1.72024 F2400.00000
G1 X119.36187 Y181.92197 Z6.76658 E0.56204 F2400.00000
G1 X120.24403 Y129.80088 Z6.79158 E1.72024 F2400.00000
G1 X122.75157 Y129.84345 Z6.79278 E0.08276 F2400.00000
G1 X137.27313 Y130.08903 Z6.79974 E0.47928 F2400.00000
G1 X137.65900 Y129.71600 Z6.80000 E0.01771 F2400.00000
G1 X137.65800 Y129.71600 Z6.80000 E0.00003 F2400.00000
; Layers: 34
G0 X137.65800 Y129.71600 Z6.80000 F2400.00000
G1 X136.76401 Y182.59599 Z6.82536 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z6.83389 E0.58709 F2400.00000
G1 X119.87100 Y129.41499 Z6.85925 E1.74529 F2400.00000
G1 X122.85000 Y129.46500 Z6.86068 E0.09832 F2400.00000
G1 X137.65800 Y129.71600 Z6.86778 E0.48873 F2400.00000
G1 X136.88628 Y130.46203 Z6.86829 E0.03542 F2400.00000
G1 X136.01795 Y181.82426 Z6.89293 E1.69520 F2400.00000
G1 X119.74773 Y181.54895 Z6.90073 E0.53699 F2400.00000
G1 X120.61705 Y130.18662 Z6.92536 E1.69520 F2400.00000
G1 X122.83720 Y130.22389 Z6.92642 E0.07328 F2400.00000
G1 X136.88628 Y130.46203 Z6.93316 E0.46369 F2400.00000
G1 X137.27214 Y130.08902 Z6.93342 E0.01771 F2400.00000
G1 X136.39098 Y182.21013 Z6.95841 E1.72024 F2400.00000
G1 X119.36187 Y181.92197 Z6.96658 E0.56204 F2400.00000
G1 X120.24403 Y129.80081 Z6.99158 E1.72024 F2400.00000
G1 X122.84360 Y129.84444 Z6.99282 E0.08580 F2400.00000
G1 X137.27214 Y130.08902 Z6.99974 E0.47621 F2400.00000
G1 X137.65800 Y129.71600 Z7.00000 E0.01771 F2400.00000
; Layers: 35
G0 X137.65800 Y129.71600 Z7.00000 F2400.00000
G1 X136.76300 Y182.59599 Z7.02536 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z7.03389 E0.58706 F2400.00000
G1 X119.87100 Y129.41499 Z7.05925 E1.74529 F2400.00000
G1 X122.94300 Y129.46700 Z7.06072 E0.10139 F2400.00000
G1 X137.65800 Y129.71600 Z7.06778 E0.48566 F2400.00000
G1 X136.88627 Y130.46205 Z7.06829 E0.03542 F2400.00000
G1 X136.01695 Y181.82426 Z7.09293 E1.69520 F2400.00000
G1 X119.74773 Y181.54895 Z7.10073 E0.53696 F2400.00000
G1 X120.61705 Y130.18673 Z7.12536 E1.69520 F2400.00000
G1 X122.93016 Y130.22589 Z7.12647 E0.07634 F2400.00000
G1 X136.88627 Y130.46205 Z7.13316 E0.46062 F2400.00000
G1 X137.27214 Y130.08903 Z7.13342 E0.01771 F2400.00000
G1 X136.38998 Y182.21013 Z7.15841 E1.72024 F2400.00000
G1 X119.36187 Y181.92197 Z7.16658 E0.56201 F2400.00000
G1 X120.24403 Y129.80086 Z7.19158 E1.72024 F2400.00000
G1 X122.93658 Y129.84644 Z7.19287 E0.08887 F2400.00000
G1 X137.27214 Y130.08903 Z7.19974 E0.47314 F2400.00000
G1 X137.65800 Y129.71600 Z7.20000 E0.01771 F2400.00000
; Layers: 36
G0 X137.65800 Y129.71600 Z7.20000 F2400.00000
G1 X136.76300 Y182.59599 Z7.22536 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z7.23389 E0.58706 F2400.00000
G1 X119.87100 Y129.41499 Z7.25925 E1.74529 F2400.00000
G1 X123.03500 Y129.46899 Z7.26077 E0.10443 F2400.00000
G1 X137.65800 Y129.71600 Z7.26778 E0.48263 F2400.00000
G1 X136.88627 Y130.46208 Z7.26829 E0.03542 F2400.00000
G1 X136.01695 Y181.82426 Z7.29293 E1.69520 F2400.00000
G1 X119.74773 Y181.54895 Z7.30073 E0.53696 F2400.00000
G1 X120.61705 Y130.18684 Z7.32536 E1.69519 F2400.00000
G1 X123.02212 Y130.22788 Z7.32651 E0.07938 F2400.00000
G1 X136.88627 Y130.46208 Z7.33316 E0.45758 F2400.00000
G1 X137.27214 Y130.08904 Z7.33342 E0.01771 F2400.00000
G1 X136.38998 Y182.21013 Z7.35841 E1.72024 F2400.00000
G1 X119.36187 Y181.92197 Z7.36658 E0.56201 F2400.00000
G1 X120.24402 Y129.80092 Z7.39158 E1.72024 F2400.00000
G1 X123.02856 Y129.84844 Z7.39291 E0.09190 F2400.00000
G1 X137.27214 Y130.08904 Z7.39974 E0.47011 F2400.00000
G1 X137.65800 Y129.71600 Z7.40000 E0.01771 F2400.00000
; Layers: 37
G0 X137.65800 Y129.71600 Z7.40000 F2400.00000
G1 X136.76300 Y182.59599 Z7.42536 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z7.43389 E0.58706 F2400.00000
G1 X119.87100 Y129.41499 Z7.45925 E1.74529 F2400.00000
G1 X123.12700 Y129.47000 Z7.46081 E0.10746 F2400.00000
G1 X137.65800 Y129.71600 Z7.46778 E0.47959 F2400.00000
G1 X136.88627 Y130.46205 Z7.46829 E0.03542 F2400.00000
G1 X136.01695 Y181.82426 Z7.49293 E1.69520 F2400.00000
G1 X119.74773 Y181.54895 Z7.50073 E0.53696 F2400.00000
G1 X120.61705 Y130.18671 Z7.52536 E1.69520 F2400.00000
G1 X123.11416 Y130.22889 Z7.52656 E0.08242 F2400.00000
G1 X136.88627 Y130.46205 Z7.53316 E0.45454 F2400.00000
G1 X137.27214 Y130.08903 Z7.53342 E0.01771 F2400.00000
G1 X136.38998 Y182.21013 Z7.55841 E1.72024 F2400.00000
G1 X119.36187 Y181.92197 Z7.56658 E0.56201 F2400.00000
G1 X120.24403 Y129.80085 Z7.59158 E1.72024 F2400.00000
G1 X123.12058 Y129.84945 Z7.59296 E0.09494 F2400.00000
G1 X137.27214 Y130.08903 Z7.59974 E0.46707 F2400.00000
G1 X137.65800 Y129.71600 Z7.60000 E0.01771 F2400.00000
; Layers: 38
G0 X137.65800 Y129.71600 Z7.60000 F2400.00000
G1 X136.76300 Y182.59599 Z7.62536 E1.74529 F2400.00000
G1 X118.97600 Y182.29500 Z7.63389 E0.58706 F2400.00000
G1 X119.87000 Y129.41499 Z7.65925 E1.74529 F2400.00000
G1 X123.22000 Y129.47200 Z7.66086 E0.11057 F2400.00000
G1 X137.65800 Y129.71600 Z7.66778 E0.47652 F2400.00000
G1 X136.88627 Y130.46207 Z7.66829 E0.03542 F2400.00000
G1 X136.01695 Y181.82426 Z7.69293 E1.69520 F2400.00000
G1 X119.74772 Y181.54895 Z7.70073 E0.53696 F2400.00000
G1 X120.61606 Y130.18680 Z7.72536 E1.69519 F2400.00000
G1 X123.20713 Y130.23089 Z7.72660 E0.08552 F2400.00000
G1 X136.88627 Y130.46207 Z7.73316 E0.45148 F2400.00000
G1 X137.27214 Y130.08904 Z7.73342 E0.01771 F2400.00000
G1 X136.38998 Y182.21013 Z7.75841 E1.72024 F2400.00000
G1 X119.36186 Y181.92197 Z7.76658 E0.56201 F2400.00000
G1 X120.24303 Y129.80090 Z7.79158 E1.72024 F2400.00000
G1 X123.21357 Y129.85145 Z7.79300 E0.09804 F2400.00000
G1 X137.27214 Y130.08904 Z7.79974 E0.46400 F2400.00000
G1 X137.65800 Y129.71600 Z7.80000 E0.01771 F2400.00000
; Layers: 39
G0 X137.65800 Y129.71600 Z7.80000 F2400.00000
G1 X136.76300 Y182.59599 Z7.82536 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z7.83389 E0.58709 F2400.00000
G1 X119.87000 Y129.41499 Z7.85925 E1.74529 F2400.00000
G1 X123.31200 Y129.47301 Z7.86090 E0.11360 F2400.00000
G1 X137.65800 Y129.71600 Z7.86778 E0.47349 F2400.00000
G1 X136.88627 Y130.46204 Z7.86829 E0.03542 F2400.00000
G1 X136.01695 Y181.82426 Z7.89293 E1.69520 F2400.00000
G1 X119.74673 Y181.54895 Z7.90073 E0.53699 F2400.00000
G1 X120.61605 Y130.18668 Z7.92536 E1.69520 F2400.00000
G1 X123.29917 Y130.23190 Z7.92665 E0.08856 F2400.00000
G1 X136.88627 Y130.46204 Z7.93316 E0.44844 F2400.00000
G1 X137.27214 Y130.08902 Z7.93342 E0.01771 F2400.00000
G1 X136.38998 Y182.21013 Z7.95841 E1.72024 F2400.00000
G1 X119.36087 Y181.92197 Z7.96658 E0.56204 F2400.00000
G1 X120.24303 Y129.80083 Z7.99158 E1.72024 F2400.00000
G1 X123.30559 Y129.85245 Z7.99304 E0.10108 F2400.00000
G1 X137.27214 Y130.08902 Z7.99974 E0.46096 F2400.00000
G1 X137.65800 Y129.71600 Z8.00000 E0.01771 F2400.00000
; Layers: 40
G0 X137.65800 Y129.71600 Z8.00000 F2400.00000
G1 X136.76300 Y182.59599 Z8.02536 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z8.03389 E0.58709 F2400.00000
G1 X119.87000 Y129.41499 Z8.05925 E1.74529 F2400.00000
G1 X123.40500 Y129.47501 Z8.06094 E0.11667 F2400.00000
G1 X137.65800 Y129.71600 Z8.06778 E0.47042 F2400.00000
G1 X136.88627 Y130.46206 Z8.06829 E0.03542 F2400.00000
G1 X136.01695 Y181.82426 Z8.09293 E1.69520 F2400.00000
G1 X119.74673 Y181.54895 Z8.10073 E0.53699 F2400.00000
G1 X120.61605 Y130.18677 Z8.12536 E1.69519 F2400.00000
G1 X123.39214 Y130.23390 Z8.12669 E0.09162 F2400.00000
G1 X136.88627 Y130.46206 Z8.13316 E0.44537 F2400.00000
G1 X137.27214 Y130.08903 Z8.13342 E0.01771 F2400.00000
G1 X136.38998 Y182.21013 Z8.15841 E1.72024 F2400.00000
G1 X119.36087 Y181.92197 Z8.16658 E0.56204 F2400.00000
G1 X120.24303 Y129.80088 Z8.19158 E1.72024 F2400.00000
G1 X123.39857 Y129.85445 Z8.19309 E0.10415 F2400.00000
G1 X137.27214 Y130.08903 Z8.19974 E0.45789 F2400.00000
G1 X137.65800 Y129.71600 Z8.20000 E0.01771 F2400.00000
; Layers: 41
G0 X137.65800 Y129.71600 Z8.20000 F2400.00000
G1 X136.76300 Y182.59599 Z8.22536 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z8.23389 E0.58709 F2400.00000
G1 X119.87000 Y129.41499 Z8.25925 E1.74529 F2400.00000
G1 X123.49700 Y129.47600 Z8.26099 E0.11971 F2400.00000
G1 X137.65800 Y129.71600 Z8.26778 E0.46738 F2400.00000
G1 X136.88627 Y130.46203 Z8.26829 E0.03542 F2400.00000
G1 X136.01695 Y181.82426 Z8.29292 E1.69520 F2400.00000
G1 X119.74673 Y181.54895 Z8.30073 E0.53699 F2400.00000
G1 X120.61605 Y130.18665 Z8.32536 E1.69520 F2400.00000
G1 X123.48419 Y130.23489 Z8.32673 E0.09466 F2400.00000
G1 X136.88627 Y130.46203 Z8.33316 E0.44233 F2400.00000
G1 X137.27214 Y130.08902 Z8.33342 E0.01771 F2400.00000
G1 X136.38998 Y182.21013 Z8.35841 E1.72024 F2400.00000
G1 X119.36087 Y181.92197 Z8.36658 E0.56204 F2400.00000
G1 X120.24303 Y129.80082 Z8.39158 E1.72024 F2400.00000
G1 X123.49060 Y129.85544 Z8.39313 E0.10718 F2400.00000
G1 X137.27214 Y130.08902 Z8.39974 E0.45486 F2400.00000
G1 X137.65800 Y129.71600 Z8.40000 E0.01771 F2400.00000
; Layers: 42
G0 X137.65800 Y129.71600 Z8.40000 F2400.00000
G1 X136.76300 Y182.59599 Z8.42536 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z8.43389 E0.58709 F2400.00000
G1 X119.87000 Y129.41499 Z8.45925 E1.74529 F2400.00000
G1 X123.58900 Y129.47800 Z8.46103 E0.12274 F2400.00000
G1 X137.65800 Y129.71600 Z8.46778 E0.46434 F2400.00000
G1 X136.88627 Y130.46206 Z8.46829 E0.03542 F2400.00000
G1 X136.01695 Y181.82426 Z8.49293 E1.69520 F2400.00000
G1 X119.74673 Y181.54895 Z8.50073 E0.53699 F2400.00000
G1 X120.61605 Y130.18674 Z8.52536 E1.69520 F2400.00000
G1 X123.57615 Y130.23689 Z8.52678 E0.09770 F2400.00000
G1 X136.88627 Y130.46206 Z8.53316 E0.43930 F2400.00000
G1 X137.27214 Y130.08903 Z8.53342 E0.01771 F2400.00000
G1 X136.38998 Y182.21013 Z8.55841 E1.72024 F2400.00000
G1 X119.36087 Y181.92197 Z8.56658 E0.56204 F2400.00000
G1 X120.24303 Y129.80087 Z8.59158 E1.72024 F2400.00000
G1 X123.58257 Y129.85744 Z8.59318 E0.11022 F2400.00000
G1 X137.27214 Y130.08903 Z8.59974 E0.45182 F2400.00000
G1 X137.65800 Y129.71600 Z8.60000 E0.01771 F2400.00000
; Layers: 43
G0 X137.65800 Y129.71600 Z8.60000 F2400.00000
G1 X136.76300 Y182.59599 Z8.62536 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z8.63389 E0.58709 F2400.00000
G1 X119.87000 Y129.41499 Z8.65925 E1.74529 F2400.00000
G1 X123.68200 Y129.48000 Z8.66108 E0.12581 F2400.00000
G1 X137.65800 Y129.71600 Z8.66778 E0.46127 F2400.00000
G1 X136.88627 Y130.46208 Z8.66829 E0.03542 F2400.00000
G1 X136.01695 Y181.82426 Z8.69293 E1.69519 F2400.00000
G1 X119.74673 Y181.54895 Z8.70073 E0.53699 F2400.00000
G1 X120.61605 Y130.18683 Z8.72536 E1.69519 F2400.00000
G1 X123.66912 Y130.23889 Z8.72682 E0.10077 F2400.00000
G1 X136.88627 Y130.46208 Z8.73316 E0.43623 F2400.00000
G1 X137.27214 Y130.08904 Z8.73342 E0.01771 F2400.00000
G1 X136.38998 Y182.21013 Z8.75841 E1.72024 F2400.00000
G1 X119.36087 Y181.92197 Z8.76658 E0.56204 F2400.00000
G1 X120.24303 Y129.80091 Z8.79158 E1.72024 F2400.00000
G1 X123.67556 Y129.85944 Z8.79322 E0.11329 F2400.00000
G1 X137.27214 Y130.08904 Z8.79974 E0.44875 F2400.00000
G1 X137.65800 Y129.71600 Z8.80000 E0.01771 F2400.00000
; Layers: 44
G0 X137.65800 Y129.71600 Z8.80000 F2400.00000
G1 X136.76300 Y182.59599 Z8.82536 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z8.83389 E0.58709 F2400.00000
G1 X119.87000 Y129.41499 Z8.85925 E1.74529 F2400.00000
G1 X123.77400 Y129.48100 Z8.86112 E0.12885 F2400.00000
G1 X137.65800 Y129.71600 Z8.86778 E0.45824 F2400.00000
G1 X136.88627 Y130.46205 Z8.86829 E0.03542 F2400.00000
G1 X136.01695 Y181.82426 Z8.89293 E1.69520 F2400.00000
G1 X119.74673 Y181.54895 Z8.90073 E0.53699 F2400.00000
G1 X120.61605 Y130.18672 Z8.92536 E1.69520 F2400.00000
G1 X123.76116 Y130.23989 Z8.92687 E0.10380 F2400.00000
G1 X136.88627 Y130.46205 Z8.93316 E0.43319 F2400.00000
G1 X137.27214 Y130.08903 Z8.93342 E0.01771 F2400.00000
G1 X136.38998 Y182.21013 Z8.95841 E1.72024 F2400.00000
G1 X119.36087 Y181.92197 Z8.96658 E0.56204 F2400.00000
G1 X120.24303 Y129.80085 Z8.99158 E1.72024 F2400.00000
G1 X123.76758 Y129.86045 Z8.99327 E0.11633 F2400.00000
G1 X137.27214 Y130.08903 Z8.99974 E0.44571 F2400.00000
G1 X137.65800 Y129.71600 Z9.00000 E0.01771 F2400.00000
G1 X137.65700 Y129.71600 Z9.00000 E0.00003 F2400.00000
; Layers: 45
G0 X137.65700 Y129.71600 Z9.00000 F2400.00000
G1 X136.76300 Y182.59599 Z9.02536 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z9.03389 E0.58709 F2400.00000
G1 X119.87000 Y129.41499 Z9.05925 E1.74529 F2400.00000
G1 X123.86600 Y129.48300 Z9.06117 E0.13189 F2400.00000
G1 X137.65700 Y129.71600 Z9.06778 E0.45517 F2400.00000
G1 X136.88528 Y130.46207 Z9.06829 E0.03542 F2400.00000
G1 X136.01694 Y181.82426 Z9.09293 E1.69519 F2400.00000
G1 X119.74673 Y181.54895 Z9.10073 E0.53699 F2400.00000
G1 X120.61605 Y130.18680 Z9.12536 E1.69519 F2400.00000
G1 X123.85313 Y130.24189 Z9.12691 E0.10684 F2400.00000
G1 X136.88528 Y130.46207 Z9.13316 E0.43012 F2400.00000
G1 X137.27114 Y130.08904 Z9.13342 E0.01771 F2400.00000
G1 X136.38997 Y182.21013 Z9.15841 E1.72024 F2400.00000
G1 X119.36087 Y181.92197 Z9.16658 E0.56204 F2400.00000
G1 X120.24303 Y129.80090 Z9.19158 E1.72024 F2400.00000
G1 X123.85956 Y129.86245 Z9.19331 E0.11936 F2400.00000
G1 X137.27114 Y130.08904 Z9.19974 E0.44265 F2400.00000
G1 X137.65700 Y129.71600 Z9.20000 E0.01771 F2400.00000
; Layers: 46
G0 X137.65700 Y129.71600 Z9.20000 F2400.00000
G1 X136.76199 Y182.59599 Z9.22536 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z9.23389 E0.58705 F2400.00000
G1 X119.87000 Y129.41499 Z9.25925 E1.74529 F2400.00000
G1 X123.95900 Y129.48399 Z9.26121 E0.13496 F2400.00000
G1 X137.65700 Y129.71600 Z9.26778 E0.45210 F2400.00000
G1 X136.88526 Y130.46204 Z9.26829 E0.03542 F2400.00000
G1 X136.01595 Y181.82426 Z9.29293 E1.69520 F2400.00000
G1 X119.74673 Y181.54895 Z9.30073 E0.53696 F2400.00000
G1 X120.61605 Y130.18669 Z9.32536 E1.69520 F2400.00000
G1 X123.94617 Y130.24289 Z9.32696 E0.10991 F2400.00000
G1 X136.88526 Y130.46204 Z9.33316 E0.42705 F2400.00000
G1 X137.27113 Y130.08902 Z9.33342 E0.01771 F2400.00000
G1 X136.38897 Y182.21013 Z9.35841 E1.72024 F2400.00000
G1 X119.36087 Y181.92197 Z9.36658 E0.56201 F2400.00000
G1 X120.24303 Y129.80084 Z9.39158 E1.72024 F2400.00000
G1 X123.95258 Y129.86344 Z9.39336 E0.12243 F2400.00000
G1 X137.27113 Y130.08902 Z9.39974 E0.43958 F2400.00000
G1 X137.65700 Y129.71600 Z9.40000 E0.01771 F2400.00000
; Layers: 47
G0 X137.65700 Y129.71600 Z9.40000 F2400.00000
G1 X136.76199 Y182.59599 Z9.42536 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z9.43389 E0.58705 F2400.00000
G1 X119.87000 Y129.41499 Z9.45925 E1.74529 F2400.00000
G1 X124.05100 Y129.48599 Z9.46125 E0.13799 F2400.00000
G1 X137.65700 Y129.71600 Z9.46778 E0.44906 F2400.00000
G1 X136.88526 Y130.46207 Z9.46829 E0.03542 F2400.00000
G1 X136.01595 Y181.82426 Z9.49293 E1.69520 F2400.00000
G1 X119.74673 Y181.54895 Z9.50073 E0.53696 F2400.00000
G1 X120.61605 Y130.18677 Z9.52536 E1.69519 F2400.00000
G1 X124.03814 Y130.24488 Z9.52700 E0.11295 F2400.00000
G1 X136.88526 Y130.46207 Z9.53316 E0.42402 F2400.00000
G1 X137.27113 Y130.08903 Z9.53342 E0.01771 F2400.00000
G1 X136.38897 Y182.21013 Z9.55842 E1.72024 F2400.00000
G1 X119.36087 Y181.92197 Z9.56658 E0.56201 F2400.00000
G1 X120.24303 Y129.80088 Z9.59158 E1.72024 F2400.00000
G1 X124.04457 Y129.86544 Z9.59340 E0.12547 F2400.00000
G1 X137.27113 Y130.08903 Z9.59974 E0.43654 F2400.00000
G1 X137.65700 Y129.71600 Z9.60000 E0.01771 F2400.00000
; Layers: 48
G0 X137.65700 Y129.71600 Z9.60000 F2400.00000
G1 X136.76199 Y182.59599 Z9.62536 E1.74529 F2400.00000
G1 X118.97500 Y182.29500 Z9.63389 E0.58705 F2400.00000
G1 X119.86900 Y129.41499 Z9.65925 E1.74529 F2400.00000
G1 X124.14300 Y129.48700 Z9.66130 E0.14106 F2400.00000
G1 X137.65700 Y129.71600 Z9.66778 E0.44603 F2400.00000
G1 X136.88526 Y130.46203 Z9.66829 E0.03542 F2400.00000
G1 X136.01595 Y181.82426 Z9.69293 E1.69520 F2400.00000
G1 X119.74672 Y181.54895 Z9.70073 E0.53696 F2400.00000
G1 X120.61507 Y130.18667 Z9.72536 E1.69520 F2400.00000
G1 X124.13018 Y130.24589 Z9.72705 E0.11602 F2400.00000
G1 X136.88526 Y130.46203 Z9.73316 E0.42098 F2400.00000
G1 X137.27113 Y130.08902 Z9.73342 E0.01771 F2400.00000
G1 X136.38897 Y182.21013 Z9.75841 E1.72024 F2400.00000
G1 X119.36086 Y181.92197 Z9.76658 E0.56201 F2400.00000
G1 X120.24203 Y129.80083 Z9.79158 E1.72024 F2400.00000
G1 X124.13659 Y129.86645 Z9.79344 E0.12854 F2400.00000
G1 X137.27113 Y130.08902 Z9.79974 E0.43350 F2400.00000
G1 X137.65700 Y129.71600 Z9.80000 E0.01771 F2400.00000
; Layers: 49
G0 X137.65700 Y129.71600 Z9.80000 F2400.00000
G1 X136.76199 Y182.59599 Z9.82536 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z9.83389 E0.58709 F2400.00000
G1 X119.86900 Y129.41499 Z9.85925 E1.74529 F2400.00000
G1 X124.23600 Y129.48900 Z9.86134 E0.14413 F2400.00000
G1 X137.65700 Y129.71600 Z9.86778 E0.44296 F2400.00000
G1 X136.88526 Y130.46206 Z9.86829 E0.03542 F2400.00000
G1 X136.01595 Y181.82426 Z9.89293 E1.69520 F2400.00000
G1 X119.74573 Y181.54895 Z9.90073 E0.53699 F2400.00000
G1 X120.61505 Y130.18675 Z9.92536 E1.69520 F2400.00000
G1 X124.22315 Y130.24789 Z9.92709 E0.11908 F2400.00000
G1 X136.88526 Y130.46206 Z9.93316 E0.41791 F2400.00000
G1 X137.27113 Y130.08903 Z9.93342 E0.01771 F2400.00000
G1 X136.38897 Y182.21013 Z9.95841 E1.72024 F2400.00000
G1 X119.35987 Y181.92197 Z9.96658 E0.56204 F2400.00000
G1 X120.24203 Y129.80087 Z9.99158 E1.72024 F2400.00000
G1 X124.22958 Y129.86844 Z9.99349 E0.13161 F2400.00000
G1 X137.27113 Y130.08903 Z9.99974 E0.43043 F2400.00000
G1 X137.65700 Y129.71600 Z10.00000 E0.01771 F2400.00000
; Layers: 50
G0 X137.65700 Y129.71600 Z10.00000 F2400.00000
G1 X136.76199 Y182.59599 Z10.02536 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z10.03389 E0.58709 F2400.00000
G1 X119.86900 Y129.41499 Z10.05925 E1.74529 F2400.00000
G1 X124.32800 Y129.49001 Z10.06139 E0.14717 F2400.00000
G1 X137.65700 Y129.71600 Z10.06778 E0.43992 F2400.00000
G1 X136.88526 Y130.46203 Z10.06829 E0.03542 F2400.00000
G1 X136.01595 Y181.82426 Z10.09293 E1.69520 F2400.00000
G1 X119.74573 Y181.54895 Z10.10073 E0.53699 F2400.00000
G1 X120.61505 Y130.18665 Z10.12536 E1.69520 F2400.00000
G1 X124.31519 Y130.24890 Z10.12713 E0.12212 F2400.00000
G1 X136.88526 Y130.46203 Z10.13316 E0.41487 F2400.00000
G1 X137.27113 Y130.08902 Z10.13342 E0.01771 F2400.00000
G1 X136.38897 Y182.21013 Z10.15841 E1.72024 F2400.00000
G1 X119.35987 Y181.92197 Z10.16658 E0.56204 F2400.00000
G1 X120.24203 Y129.80082 Z10.19158 E1.72024 F2400.00000
G1 X124.32159 Y129.86945 Z10.19353 E0.13464 F2400.00000
G1 X137.27113 Y130.08902 Z10.19974 E0.42740 F2400.00000
G1 X137.65700 Y129.71600 Z10.20000 E0.01771 F2400.00000
; Layers: 51
G0 X137.65700 Y129.71600 Z10.20000 F2400.00000
G1 X136.76199 Y182.59599 Z10.22536 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z10.23389 E0.58709 F2400.00000
G1 X119.86900 Y129.41499 Z10.25925 E1.74529 F2400.00000
G1 X124.42000 Y129.49200 Z10.26143 E0.15020 F2400.00000
G1 X137.65700 Y129.71600 Z10.26778 E0.43688 F2400.00000
G1 X136.88526 Y130.46205 Z10.26829 E0.03542 F2400.00000
G1 X136.01595 Y181.82426 Z10.29292 E1.69520 F2400.00000
G1 X119.74573 Y181.54895 Z10.30073 E0.53699 F2400.00000
G1 X120.61505 Y130.18673 Z10.32536 E1.69520 F2400.00000
G1 X124.40716 Y130.25090 Z10.32718 E0.12516 F2400.00000
G1 X136.88526 Y130.46205 Z10.33316 E0.41184 F2400.00000
G1 X137.27113 Y130.08903 Z10.33342 E0.01771 F2400.00000
G1 X136.38897 Y182.21013 Z10.35841 E1.72024 F2400.00000
G1 X119.35987 Y181.92197 Z10.36658 E0.56204 F2400.00000
G1 X120.24203 Y129.80086 Z10.39158 E1.72024 F2400.00000
G1 X124.41358 Y129.87145 Z10.39358 E0.13768 F2400.00000
G1 X137.27113 Y130.08903 Z10.39974 E0.42436 F2400.00000
G1 X137.65700 Y129.71600 Z10.40000 E0.01771 F2400.00000
; Layers: 52
G0 X137.65700 Y129.71600 Z10.40000 F2400.00000
G1 X136.76199 Y182.59599 Z10.42536 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z10.43389 E0.58709 F2400.00000
G1 X119.86900 Y129.41499 Z10.45925 E1.74529 F2400.00000
G1 X124.51300 Y129.49400 Z10.46148 E0.15327 F2400.00000
G1 X137.65700 Y129.71600 Z10.46778 E0.43381 F2400.00000
G1 X136.88526 Y130.46208 Z10.46829 E0.03542 F2400.00000
G1 X136.01595 Y181.82426 Z10.49293 E1.69519 F2400.00000
G1 X119.74573 Y181.54895 Z10.50073 E0.53699 F2400.00000
G1 X120.61505 Y130.18680 Z10.52536 E1.69519 F2400.00000
G1 X124.50014 Y130.25289 Z10.52722 E0.12823 F2400.00000
G1 X136.88526 Y130.46208 Z10.53316 E0.40877 F2400.00000
G1 X137.27113 Y130.08904 Z10.53342 E0.01771 F2400.00000
G1 X136.38897 Y182.21013 Z10.55841 E1.72024 F2400.00000
G1 X119.35987 Y181.92197 Z10.56658 E0.56204 F2400.00000
G1 X120.24203 Y129.80089 Z10.59158 E1.72024 F2400.00000
G1 X124.50657 Y129.87345 Z10.59362 E0.14075 F2400.00000
G1 X137.27113 Y130.08904 Z10.59974 E0.42129 F2400.00000
G1 X137.65700 Y129.71600 Z10.60000 E0.01771 F2400.00000
; Layers: 53
G0 X137.65700 Y129.71600 Z10.60000 F2400.00000
G1 X136.76199 Y182.59599 Z10.62536 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z10.63389 E0.58709 F2400.00000
G1 X119.86900 Y129.41499 Z10.65925 E1.74529 F2400.00000
G1 X124.60500 Y129.49500 Z10.66152 E0.15631 F2400.00000
G1 X137.65700 Y129.71600 Z10.66778 E0.43078 F2400.00000
G1 X136.88526 Y130.46204 Z10.66829 E0.03542 F2400.00000
G1 X136.01595 Y181.82426 Z10.69293 E1.69520 F2400.00000
G1 X119.74573 Y181.54895 Z10.70073 E0.53699 F2400.00000
G1 X120.61505 Y130.18670 Z10.72536 E1.69520 F2400.00000
G1 X124.59217 Y130.25389 Z10.72727 E0.13126 F2400.00000
G1 X136.88526 Y130.46204 Z10.73316 E0.40573 F2400.00000
G1 X137.27113 Y130.08902 Z10.73342 E0.01771 F2400.00000
G1 X136.38897 Y182.21013 Z10.75841 E1.72024 F2400.00000
G1 X119.35987 Y181.92197 Z10.76658 E0.56204 F2400.00000
G1 X120.24203 Y129.80085 Z10.79158 E1.72024 F2400.00000
G1 X124.59859 Y129.87444 Z10.79367 E0.14379 F2400.00000
G1 X137.27113 Y130.08902 Z10.79974 E0.41825 F2400.00000
G1 X137.65700 Y129.71600 Z10.80000 E0.01771 F2400.00000
; Layers: 54
G0 X137.65700 Y129.71600 Z10.80000 F2400.00000
G1 X136.76199 Y182.59599 Z10.82536 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z10.83389 E0.58709 F2400.00000
G1 X119.86900 Y129.41499 Z10.85925 E1.74529 F2400.00000
G1 X124.69700 Y129.49699 Z10.86156 E0.15935 F2400.00000
G1 X137.65700 Y129.71600 Z10.86778 E0.42774 F2400.00000
G1 X136.88526 Y130.46207 Z10.86829 E0.03542 F2400.00000
G1 X136.01595 Y181.82426 Z10.89293 E1.69520 F2400.00000
G1 X119.74573 Y181.54895 Z10.90073 E0.53699 F2400.00000
G1 X120.61505 Y130.18677 Z10.92536 E1.69519 F2400.00000
G1 X124.68414 Y130.25589 Z10.92731 E0.13430 F2400.00000
G1 X136.88526 Y130.46207 Z10.93316 E0.40269 F2400.00000
G1 X137.27113 Y130.08904 Z10.93342 E0.01771 F2400.00000
G1 X136.38897 Y182.21013 Z10.95841 E1.72024 F2400.00000
G1 X119.35987 Y181.92197 Z10.96658 E0.56204 F2400.00000
G1 X120.24203 Y129.80088 Z10.99158 E1.72024 F2400.00000
G1 X124.69057 Y129.87644 Z10.99371 E0.14682 F2400.00000
G1 X137.27113 Y130.08904 Z10.99974 E0.41522 F2400.00000
G1 X137.65700 Y129.71600 Z11.00000 E0.01771 F2400.00000
G1 X137.65601 Y129.71600 Z11.00000 E0.00003 F2400.00000
; Layers: 55
G0 X137.65601 Y129.71600 Z11.00000 F2400.00000
G1 X136.76199 Y182.59599 Z11.02536 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z11.03389 E0.58709 F2400.00000
G1 X119.86900 Y129.41499 Z11.05925 E1.74529 F2400.00000
G1 X124.79000 Y129.49800 Z11.06161 E0.16242 F2400.00000
G1 X137.65601 Y129.71600 Z11.06778 E0.42464 F2400.00000
G1 X136.88428 Y130.46204 Z11.06829 E0.03542 F2400.00000
G1 X136.01593 Y181.82426 Z11.09293 E1.69520 F2400.00000
G1 X119.74573 Y181.54895 Z11.10073 E0.53699 F2400.00000
G1 X120.61505 Y130.18669 Z11.12536 E1.69520 F2400.00000
G1 X124.77717 Y130.25689 Z11.12736 E0.13737 F2400.00000
G1 X136.88428 Y130.46204 Z11.13316 E0.39959 F2400.00000
G1 X137.27015 Y130.08902 Z11.13342 E0.01771 F2400.00000
G1 X136.38896 Y182.21013 Z11.15841 E1.72024 F2400.00000
G1 X119.35987 Y181.92197 Z11.16658 E0.56204 F2400.00000
G1 X120.24203 Y129.80084 Z11.19158 E1.72024 F2400.00000
G1 X124.78359 Y129.87745 Z11.19375 E0.14989 F2400.00000
G1 X137.27015 Y130.08902 Z11.19974 E0.41212 F2400.00000
G1 X137.65601 Y129.71600 Z11.20000 E0.01771 F2400.00000
; Layers: 56
G0 X137.65601 Y129.71600 Z11.20000 F2400.00000
G1 X136.76100 Y182.59599 Z11.22536 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z11.23389 E0.58706 F2400.00000
G1 X119.86900 Y129.41499 Z11.25925 E1.74529 F2400.00000
G1 X124.88200 Y129.50000 Z11.26165 E0.16545 F2400.00000
G1 X137.65601 Y129.71600 Z11.26778 E0.42160 F2400.00000
G1 X136.88427 Y130.46206 Z11.26829 E0.03542 F2400.00000
G1 X136.01495 Y181.82426 Z11.29293 E1.69520 F2400.00000
G1 X119.74573 Y181.54895 Z11.30073 E0.53696 F2400.00000
G1 X120.61505 Y130.18675 Z11.32536 E1.69520 F2400.00000
G1 X124.86915 Y130.25889 Z11.32740 E0.14041 F2400.00000
G1 X136.88427 Y130.46206 Z11.33316 E0.39656 F2400.00000
G1 X137.27014 Y130.08903 Z11.33342 E0.01771 F2400.00000
G1 X136.38798 Y182.21013 Z11.35841 E1.72024 F2400.00000
G1 X119.35987 Y181.92197 Z11.36658 E0.56201 F2400.00000
G1 X120.24203 Y129.80087 Z11.39158 E1.72024 F2400.00000
G1 X124.87558 Y129.87945 Z11.39380 E0.15293 F2400.00000
G1 X137.27014 Y130.08903 Z11.39974 E0.40908 F2400.00000
G1 X137.65601 Y129.71600 Z11.40000 E0.01771 F2400.00000
; Layers: 57
G0 X137.65601 Y129.71600 Z11.40000 F2400.00000
G1 X136.76100 Y182.59599 Z11.42536 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z11.43389 E0.58706 F2400.00000
G1 X119.86900 Y129.41499 Z11.45925 E1.74529 F2400.00000
G1 X124.97500 Y129.50101 Z11.46170 E0.16852 F2400.00000
G1 X137.65601 Y129.71600 Z11.46778 E0.41853 F2400.00000
G1 X136.88427 Y130.46203 Z11.46829 E0.03542 F2400.00000
G1 X136.01495 Y181.82426 Z11.49293 E1.69520 F2400.00000
G1 X119.74573 Y181.54895 Z11.50073 E0.53696 F2400.00000
G1 X120.61505 Y130.18667 Z11.52536 E1.69520 F2400.00000
G1 X124.96217 Y130.25990 Z11.52744 E0.14348 F2400.00000
G1 X136.88427 Y130.46203 Z11.53316 E0.39349 F2400.00000
G1 X137.27014 Y130.08902 Z11.53342 E0.01771 F2400.00000
G1 X136.38798 Y182.21013 Z11.55842 E1.72024 F2400.00000
G1 X119.35987 Y181.92197 Z11.56658 E0.56201 F2400.00000
G1 X120.24203 Y129.80083 Z11.59158 E1.72024 F2400.00000
G1 X124.96859 Y129.88045 Z11.59384 E0.15600 F2400.00000
G1 X137.27014 Y130.08902 Z11.59974 E0.40601 F2400.00000
G1 X137.65601 Y129.71600 Z11.60000 E0.01771 F2400.00000
; Layers: 58
G0 X137.65601 Y129.71600 Z11.60000 F2400.00000
G1 X136.76100 Y182.59599 Z11.62536 E1.74529 F2400.00000
G1 X118.97400 Y182.29500 Z11.63389 E0.58706 F2400.00000
G1 X119.86800 Y129.41499 Z11.65925 E1.74529 F2400.00000
G1 X125.06700 Y129.50301 Z11.66174 E0.17159 F2400.00000
G1 X137.65601 Y129.71600 Z11.66778 E0.41550 F2400.00000
G1 X136.88427 Y130.46205 Z11.66829 E0.03542 F2400.00000
G1 X136.01495 Y181.82426 Z11.69293 E1.69520 F2400.00000
G1 X119.74572 Y181.54895 Z11.70073 E0.53696 F2400.00000
G1 X120.61406 Y130.18673 Z11.72536 E1.69520 F2400.00000
G1 X125.05416 Y130.26190 Z11.72749 E0.14654 F2400.00000
G1 X136.88427 Y130.46205 Z11.73316 E0.39045 F2400.00000
G1 X137.27014 Y130.08903 Z11.73342 E0.01771 F2400.00000
G1 X136.38798 Y182.21013 Z11.75841 E1.72024 F2400.00000
G1 X119.35986 Y181.92197 Z11.76658 E0.56201 F2400.00000
G1 X120.24103 Y129.80086 Z11.79158 E1.72024 F2400.00000
G1 X125.06058 Y129.88245 Z11.79389 E0.15907 F2400.00000
G1 X137.27014 Y130.08903 Z11.79974 E0.40297 F2400.00000
G1 X137.65601 Y129.71600 Z11.80000 E0.01771 F2400.00000
; Layers: 59
G0 X137.65601 Y129.71600 Z11.80000 F2400.00000
G1 X136.76100 Y182.59599 Z11.82536 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z11.83389 E0.58709 F2400.00000
G1 X119.86800 Y129.41499 Z11.85925 E1.74529 F2400.00000
G1 X125.15900 Y129.50500 Z11.86179 E0.17463 F2400.00000
G1 X137.65601 Y129.71600 Z11.86778 E0.41246 F2400.00000
G1 X136.88427 Y130.46208 Z11.86829 E0.03542 F2400.00000
G1 X136.01495 Y181.82426 Z11.89293 E1.69519 F2400.00000
G1 X119.74474 Y181.54895 Z11.90073 E0.53699 F2400.00000
G1 X120.61404 Y130.18679 Z11.92536 E1.69519 F2400.00000
G1 X125.14613 Y130.26390 Z11.92753 E0.14958 F2400.00000
G1 X136.88427 Y130.46208 Z11.93316 E0.38741 F2400.00000
G1 X137.27014 Y130.08904 Z11.93342 E0.01771 F2400.00000
G1 X136.38798 Y182.21013 Z11.95841 E1.72024 F2400.00000
G1 X119.35887 Y181.92197 Z11.96658 E0.56204 F2400.00000
G1 X120.24102 Y129.80089 Z11.99158 E1.72024 F2400.00000
G1 X125.15257 Y129.88445 Z11.99393 E0.16210 F2400.00000
G1 X137.27014 Y130.08904 Z11.99974 E0.39994 F2400.00000
G1 X137.65601 Y129.71600 Z12.00000 E0.01771 F2400.00000
; Layers: 60
G0 X137.65601 Y129.71600 Z12.00000 F2400.00000
G1 X136.76100 Y182.59599 Z12.02536 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z12.03389 E0.58709 F2400.00000
G1 X119.86800 Y129.41499 Z12.05925 E1.74529 F2400.00000
G1 X125.25200 Y129.50600 Z12.06183 E0.17770 F2400.00000
G1 X137.65601 Y129.71600 Z12.06778 E0.40939 F2400.00000
G1 X136.88427 Y130.46205 Z12.06829 E0.03542 F2400.00000
G1 X136.01495 Y181.82426 Z12.09293 E1.69520 F2400.00000
G1 X119.74474 Y181.54895 Z12.10073 E0.53699 F2400.00000
G1 X120.61404 Y130.18671 Z12.12536 E1.69520 F2400.00000
G1 X125.23916 Y130.26489 Z12.12758 E0.15265 F2400.00000
G1 X136.88427 Y130.46205 Z12.13316 E0.38434 F2400.00000
G1 X137.27014 Y130.08902 Z12.13342 E0.01771 F2400.00000
G1 X136.38798 Y182.21013 Z12.15841 E1.72024 F2400.00000
G1 X119.35887 Y181.92197 Z12.16658 E0.56204 F2400.00000
G1 X120.24102 Y129.80085 Z12.19158 E1.72024 F2400.00000
G1 X125.24558 Y129.88544 Z12.19398 E0.16517 F2400.00000
G1 X137.27014 Y130.08902 Z12.19974 E0.39687 F2400.00000
G1 X137.65601 Y129.71600 Z12.20000 E0.01771 F2400.00000
; Layers: 61
G0 X137.65601 Y129.71600 Z12.20000 F2400.00000
G1 X136.76100 Y182.59599 Z12.22536 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z12.23389 E0.58709 F2400.00000
G1 X119.86800 Y129.41499 Z12.25925 E1.74529 F2400.00000
G1 X125.34400 Y129.50800 Z12.26187 E0.18073 F2400.00000
G1 X137.65601 Y129.71600 Z12.26778 E0.40635 F2400.00000
G1 X136.88427 Y130.46207 Z12.26829 E0.03542 F2400.00000
G1 X136.01495 Y181.82426 Z12.29292 E1.69520 F2400.00000
G1 X119.74474 Y181.54895 Z12.30073 E0.53699 F2400.00000
G1 X120.61404 Y130.18677 Z12.32536 E1.69519 F2400.00000
G1 X125.33115 Y130.26689 Z12.32762 E0.15569 F2400.00000
G1 X136.88427 Y130.46207 Z12.33316 E0.38131 F2400.00000
G1 X137.27014 Y130.08904 Z12.33342 E0.01771 F2400.00000
G1 X136.38798 Y182.21013 Z12.35841 E1.72024 F2400.00000
G1 X119.35887 Y181.92197 Z12.36658 E0.56204 F2400.00000
G1 X120.24102 Y129.80088 Z12.39158 E1.72024 F2400.00000
G1 X125.33757 Y129.88744 Z12.39402 E0.16821 F2400.00000
G1 X137.27014 Y130.08904 Z12.39974 E0.39383 F2400.00000
G1 X137.65601 Y129.71600 Z12.40000 E0.01771 F2400.00000
; Layers: 62
G0 X137.65601 Y129.71600 Z12.40000 F2400.00000
G1 X136.76100 Y182.59599 Z12.42536 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z12.43389 E0.58709 F2400.00000
G1 X119.86800 Y129.41499 Z12.45925 E1.74529 F2400.00000
G1 X125.43600 Y129.50900 Z12.46192 E0.18377 F2400.00000
G1 X137.65601 Y129.71600 Z12.46778 E0.40332 F2400.00000
G1 X136.88427 Y130.46204 Z12.46829 E0.03542 F2400.00000
G1 X136.01495 Y181.82426 Z12.49293 E1.69520 F2400.00000
G1 X119.74474 Y181.54895 Z12.50073 E0.53699 F2400.00000
G1 X120.61404 Y130.18670 Z12.52536 E1.69520 F2400.00000
G1 X125.42316 Y130.26789 Z12.52767 E0.15872 F2400.00000
G1 X136.88427 Y130.46204 Z12.53316 E0.37827 F2400.00000
G1 X137.27014 Y130.08902 Z12.53342 E0.01771 F2400.00000
G1 X136.38798 Y182.21013 Z12.55841 E1.72024 F2400.00000
G1 X119.35887 Y181.92197 Z12.56658 E0.56204 F2400.00000
G1 X120.24102 Y129.80085 Z12.59158 E1.72024 F2400.00000
G1 X125.42958 Y129.88845 Z12.59406 E0.17125 F2400.00000
G1 X137.27014 Y130.08902 Z12.59974 E0.39079 F2400.00000
G1 X137.65601 Y129.71600 Z12.60000 E0.01771 F2400.00000
; Layers: 63
G0 X137.65601 Y129.71600 Z12.60000 F2400.00000
G1 X136.76100 Y182.59599 Z12.62536 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z12.63389 E0.58709 F2400.00000
G1 X119.86800 Y129.41499 Z12.65925 E1.74529 F2400.00000
G1 X125.52900 Y129.51100 Z12.66196 E0.18684 F2400.00000
G1 X137.65601 Y129.71600 Z12.66778 E0.40025 F2400.00000
G1 X136.88427 Y130.46207 Z12.66829 E0.03542 F2400.00000
G1 X136.01495 Y181.82426 Z12.69293 E1.69520 F2400.00000
G1 X119.74474 Y181.54895 Z12.70073 E0.53699 F2400.00000
G1 X120.61404 Y130.18676 Z12.72536 E1.69520 F2400.00000
G1 X125.51615 Y130.26989 Z12.72771 E0.16179 F2400.00000
G1 X136.88427 Y130.46207 Z12.73316 E0.37520 F2400.00000
G1 X137.27014 Y130.08903 Z12.73342 E0.01771 F2400.00000
G1 X136.38798 Y182.21013 Z12.75841 E1.72024 F2400.00000
G1 X119.35887 Y181.92197 Z12.76658 E0.56204 F2400.00000
G1 X120.24102 Y129.80087 Z12.79158 E1.72024 F2400.00000
G1 X125.52257 Y129.89045 Z12.79411 E0.17432 F2400.00000
G1 X137.27014 Y130.08903 Z12.79974 E0.38773 F2400.00000
G1 X137.65601 Y129.71600 Z12.80000 E0.01771 F2400.00000
; Layers: 64
G0 X137.65601 Y129.71600 Z12.80000 F2400.00000
G1 X136.76100 Y182.59599 Z12.82536 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z12.83389 E0.58709 F2400.00000
G1 X119.86800 Y129.41499 Z12.85925 E1.74529 F2400.00000
G1 X125.62100 Y129.51199 Z12.86201 E0.18988 F2400.00000
G1 X137.65601 Y129.71600 Z12.86778 E0.39721 F2400.00000
G1 X136.88427 Y130.46203 Z12.86829 E0.03542 F2400.00000
G1 X136.01495 Y181.82426 Z12.89293 E1.69520 F2400.00000
G1 X119.74474 Y181.54895 Z12.90073 E0.53699 F2400.00000
G1 X120.61404 Y130.18668 Z12.92536 E1.69520 F2400.00000
G1 X125.60817 Y130.27088 Z12.92775 E0.16483 F2400.00000
G1 X136.88427 Y130.46203 Z12.93316 E0.37216 F2400.00000
G1 X137.27014 Y130.08902 Z12.93342 E0.01771 F2400.00000
G1 X136.38798 Y182.21013 Z12.95841 E1.72024 F2400.00000
G1 X119.35887 Y181.92197 Z12.96658 E0.56204 F2400.00000
G1 X120.24102 Y129.80084 Z12.99158 E1.72024 F2400.00000
G1 X125.61459 Y129.89144 Z12.99415 E0.17735 F2400.00000
G1 X137.27014 Y130.08902 Z12.99974 E0.38469 F2400.00000
G1 X137.65601 Y129.71600 Z13.00000 E0.01771 F2400.00000
G1 X137.65500 Y129.71600 Z13.00000 E0.00003 F2400.00000
; Layers: 65
G0 X137.65500 Y129.71600 Z13.00000 F2400.00000
G1 X136.76100 Y182.59599 Z13.02536 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z13.03389 E0.58709 F2400.00000
G1 X119.86800 Y129.41499 Z13.05925 E1.74529 F2400.00000
G1 X125.71300 Y129.51401 Z13.06205 E0.19291 F2400.00000
G1 X137.65500 Y129.71600 Z13.06778 E0.39414 F2400.00000
G1 X136.88328 Y130.46206 Z13.06829 E0.03542 F2400.00000
G1 X136.01494 Y181.82426 Z13.09293 E1.69520 F2400.00000
G1 X119.74474 Y181.54895 Z13.10073 E0.53699 F2400.00000
G1 X120.61404 Y130.18674 Z13.12536 E1.69520 F2400.00000
G1 X125.70015 Y130.27290 Z13.12780 E0.16787 F2400.00000
G1 X136.88328 Y130.46206 Z13.13316 E0.36910 F2400.00000
G1 X137.26914 Y130.08903 Z13.13342 E0.01771 F2400.00000
G1 X136.38797 Y182.21013 Z13.15841 E1.72024 F2400.00000
G1 X119.35887 Y181.92197 Z13.16658 E0.56204 F2400.00000
G1 X120.24102 Y129.80087 Z13.19158 E1.72024 F2400.00000
G1 X125.70657 Y129.89345 Z13.19420 E0.18039 F2400.00000
G1 X137.26914 Y130.08903 Z13.19974 E0.38162 F2400.00000
G1 X137.65500 Y129.71600 Z13.20000 E0.01771 F2400.00000
; Layers: 66
G0 X137.65500 Y129.71600 Z13.20000 F2400.00000
G1 X136.75999 Y182.59599 Z13.22536 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z13.23389 E0.58705 F2400.00000
G1 X119.86800 Y129.41499 Z13.25925 E1.74529 F2400.00000
G1 X125.80600 Y129.51601 Z13.26210 E0.19598 F2400.00000
G1 X137.65500 Y129.71600 Z13.26778 E0.39107 F2400.00000
G1 X136.88326 Y130.46209 Z13.26829 E0.03542 F2400.00000
G1 X136.01395 Y181.82426 Z13.29293 E1.69519 F2400.00000
G1 X119.74474 Y181.54895 Z13.30073 E0.53696 F2400.00000
G1 X120.61404 Y130.18679 Z13.32536 E1.69519 F2400.00000
G1 X125.79314 Y130.27490 Z13.32784 E0.17093 F2400.00000
G1 X136.88326 Y130.46209 Z13.33316 E0.36603 F2400.00000
G1 X137.26913 Y130.08904 Z13.33342 E0.01771 F2400.00000
G1 X136.38697 Y182.21013 Z13.35841 E1.72024 F2400.00000
G1 X119.35887 Y181.92197 Z13.36658 E0.56201 F2400.00000
G1 X120.24102 Y129.80089 Z13.39158 E1.72024 F2400.00000
G1 X125.79957 Y129.89545 Z13.39424 E0.18346 F2400.00000
G1 X137.26913 Y130.08904 Z13.39974 E0.37855 F2400.00000
G1 X137.65500 Y129.71600 Z13.40000 E0.01771 F2400.00000
; Layers: 67
G0 X137.65500 Y129.71600 Z13.40000 F2400.00000
G1 X136.75999 Y182.59599 Z13.42536 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z13.43389 E0.58705 F2400.00000
G1 X119.86800 Y129.41499 Z13.45925 E1.74529 F2400.00000
G1 X125.89800 Y129.51700 Z13.46214 E0.19902 F2400.00000
G1 X137.65500 Y129.71600 Z13.46778 E0.38804 F2400.00000
G1 X136.88326 Y130.46205 Z13.46829 E0.03542 F2400.00000
G1 X136.01395 Y181.82426 Z13.49293 E1.69520 F2400.00000
G1 X119.74474 Y181.54895 Z13.50073 E0.53696 F2400.00000
G1 X120.61404 Y130.18672 Z13.52536 E1.69520 F2400.00000
G1 X125.88516 Y130.27589 Z13.52789 E0.17397 F2400.00000
G1 X136.88326 Y130.46205 Z13.53316 E0.36299 F2400.00000
G1 X137.26913 Y130.08903 Z13.53342 E0.01771 F2400.00000
G1 X136.38697 Y182.21013 Z13.55842 E1.72024 F2400.00000
G1 X119.35887 Y181.92197 Z13.56658 E0.56201 F2400.00000
G1 X120.24102 Y129.80086 Z13.59158 E1.72024 F2400.00000
G1 X125.89158 Y129.89644 Z13.59429 E0.18650 F2400.00000
G1 X137.26913 Y130.08903 Z13.59974 E0.37551 F2400.00000
G1 X137.65500 Y129.71600 Z13.60000 E0.01771 F2400.00000
; Layers: 68
G0 X137.65500 Y129.71600 Z13.60000 F2400.00000
G1 X136.75999 Y182.59599 Z13.62536 E1.74529 F2400.00000
G1 X118.97300 Y182.29500 Z13.63389 E0.58705 F2400.00000
G1 X119.86700 Y129.41499 Z13.65925 E1.74529 F2400.00000
G1 X125.99000 Y129.51900 Z13.66219 E0.20209 F2400.00000
G1 X137.65500 Y129.71600 Z13.66778 E0.38500 F2400.00000
G1 X136.88326 Y130.46208 Z13.66829 E0.03542 F2400.00000
G1 X136.01395 Y181.82426 Z13.69293 E1.69519 F2400.00000
G1 X119.74472 Y181.54895 Z13.70073 E0.53696 F2400.00000
G1 X120.61306 Y130.18678 Z13.72536 E1.69519 F2400.00000
G1 X125.97714 Y130.27789 Z13.72793 E0.17704 F2400.00000
G1 X136.88326 Y130.46208 Z13.73316 E0.35995 F2400.00000
G1 X137.26913 Y130.08904 Z13.73342 E0.01771 F2400.00000
G1 X136.38697 Y182.21013 Z13.75841 E1.72024 F2400.00000
G1 X119.35886 Y181.92197 Z13.76658 E0.56201 F2400.00000
G1 X120.24003 Y129.80088 Z13.79158 E1.72024 F2400.00000
G1 X125.98357 Y129.89844 Z13.79433 E0.18956 F2400.00000
G1 X137.26913 Y130.08904 Z13.79974 E0.37248 F2400.00000
G1 X137.65500 Y129.71600 Z13.80000 E0.01771 F2400.00000
; Layers: 69
G0 X137.65500 Y129.71600 Z13.80000 F2400.00000
G1 X136.75999 Y182.59599 Z13.82536 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z13.83389 E0.58709 F2400.00000
G1 X119.86700 Y129.41499 Z13.85925 E1.74529 F2400.00000
G1 X126.08300 Y129.52000 Z13.86223 E0.20516 F2400.00000
G1 X137.65500 Y129.71600 Z13.86778 E0.38193 F2400.00000
G1 X136.88326 Y130.46204 Z13.86829 E0.03542 F2400.00000
G1 X136.01395 Y181.82426 Z13.89293 E1.69520 F2400.00000
G1 X119.74374 Y181.54895 Z13.90073 E0.53699 F2400.00000
G1 X120.61304 Y130.18671 Z13.92536 E1.69520 F2400.00000
G1 X126.07016 Y130.27890 Z13.92798 E0.18011 F2400.00000
G1 X136.88326 Y130.46204 Z13.93316 E0.35688 F2400.00000
G1 X137.26913 Y130.08902 Z13.93342 E0.01771 F2400.00000
G1 X136.38697 Y182.21013 Z13.95841 E1.72024 F2400.00000
G1 X119.35787 Y181.92197 Z13.96658 E0.56204 F2400.00000
G1 X120.24002 Y129.80085 Z13.99158 E1.72024 F2400.00000
G1 X126.07658 Y129.89945 Z13.99438 E0.19263 F2400.00000
G1 X137.26913 Y130.08902 Z13.99974 E0.36941 F2400.00000
G1 X137.65500 Y129.71600 Z14.00000 E0.01771 F2400.00000
; Layers: 70
G0 X137.65500 Y129.71600 Z14.00000 F2400.00000
G1 X136.75999 Y182.59599 Z14.02536 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z14.03389 E0.58709 F2400.00000
G1 X119.86700 Y129.41499 Z14.05925 E1.74529 F2400.00000
G1 X126.17500 Y129.52200 Z14.06227 E0.20819 F2400.00000
G1 X137.65500 Y129.71600 Z14.06778 E0.37889 F2400.00000
G1 X136.88326 Y130.46207 Z14.06829 E0.03542 F2400.00000
G1 X136.01395 Y181.82426 Z14.09293 E1.69520 F2400.00000
G1 X119.74374 Y181.54895 Z14.10073 E0.53699 F2400.00000
G1 X120.61304 Y130.18676 Z14.12536 E1.69520 F2400.00000
G1 X126.16215 Y130.28089 Z14.12802 E0.18315 F2400.00000
G1 X136.88326 Y130.46207 Z14.13316 E0.35385 F2400.00000
G1 X137.26913 Y130.08904 Z14.13342 E0.01771 F2400.00000
G1 X136.38697 Y182.21013 Z14.15841 E1.72024 F2400.00000
G1 X119.35787 Y181.92197 Z14.16658 E0.56204 F2400.00000
G1 X120.24002 Y129.80088 Z14.19158 E1.72024 F2400.00000
G1 X126.16858 Y129.90145 Z14.19442 E0.19567 F2400.00000
G1 X137.26913 Y130.08904 Z14.19974 E0.36637 F2400.00000
G1 X137.65500 Y129.71600 Z14.20000 E0.01771 F2400.00000
; Layers: 71
G0 X137.65500 Y129.71600 Z14.20000 F2400.00000
G1 X136.75999 Y182.59599 Z14.22536 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z14.23389 E0.58709 F2400.00000
G1 X119.86700 Y129.41499 Z14.25925 E1.74529 F2400.00000
G1 X126.26800 Y129.52299 Z14.26232 E0.21126 F2400.00000
G1 X137.65500 Y129.71600 Z14.26778 E0.37583 F2400.00000
G1 X136.88326 Y130.46203 Z14.26829 E0.03542 F2400.00000
G1 X136.01395 Y181.82426 Z14.29292 E1.69520 F2400.00000
G1 X119.74374 Y181.54895 Z14.30073 E0.53699 F2400.00000
G1 X120.61304 Y130.18669 Z14.32536 E1.69520 F2400.00000
G1 X126.25516 Y130.28189 Z14.32806 E0.18622 F2400.00000
G1 X136.88326 Y130.46203 Z14.33316 E0.35078 F2400.00000
G1 X137.26913 Y130.08902 Z14.33342 E0.01771 F2400.00000
G1 X136.38697 Y182.21013 Z14.35841 E1.72024 F2400.00000
G1 X119.35787 Y181.92197 Z14.36658 E0.56204 F2400.00000
G1 X120.24002 Y129.80084 Z14.39158 E1.72024 F2400.00000
G1 X126.26158 Y129.90244 Z14.39446 E0.19874 F2400.00000
G1 X137.26913 Y130.08902 Z14.39974 E0.36330 F2400.00000
G1 X137.65500 Y129.71600 Z14.40000 E0.01771 F2400.00000
; Layers: 72
G0 X137.65500 Y129.71600 Z14.40000 F2400.00000
G1 X136.75999 Y182.59599 Z14.42536 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z14.43389 E0.58709 F2400.00000
G1 X119.86700 Y129.41499 Z14.45925 E1.74529 F2400.00000
G1 X126.36000 Y129.52499 Z14.46236 E0.21430 F2400.00000
G1 X137.65500 Y129.71600 Z14.46778 E0.37279 F2400.00000
G1 X136.88326 Y130.46206 Z14.46829 E0.03542 F2400.00000
G1 X136.01395 Y181.82426 Z14.49293 E1.69520 F2400.00000
G1 X119.74374 Y181.54895 Z14.50073 E0.53699 F2400.00000
G1 X120.61304 Y130.18674 Z14.52536 E1.69520 F2400.00000
G1 X126.34716 Y130.28389 Z14.52811 E0.18925 F2400.00000
G1 X136.88326 Y130.46206 Z14.53316 E0.34774 F2400.00000
G1 X137.26913 Y130.08903 Z14.53342 E0.01771 F2400.00000
G1 X136.38697 Y182.21013 Z14.55841 E1.72024 F2400.00000
G1 X119.35787 Y181.92197 Z14.56658 E0.56204 F2400.00000
G1 X120.24002 Y129.80087 Z14.59158 E1.72024 F2400.00000
G1 X126.35358 Y129.90444 Z14.59451 E0.20178 F2400.00000
G1 X137.26913 Y130.08903 Z14.59974 E0.36026 F2400.00000
G1 X137.65500 Y129.71600 Z14.60000 E0.01771 F2400.00000
; Layers: 73
G0 X137.65500 Y129.71600 Z14.60000 F2400.00000
G1 X136.75999 Y182.59599 Z14.62536 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z14.63389 E0.58709 F2400.00000
G1 X119.86700 Y129.41499 Z14.65925 E1.74529 F2400.00000
G1 X126.45200 Y129.52600 Z14.66241 E0.21734 F2400.00000
G1 X137.65500 Y129.71600 Z14.66778 E0.36975 F2400.00000
G1 X136.88326 Y130.46202 Z14.66829 E0.03542 F2400.00000
G1 X136.01395 Y181.82426 Z14.69293 E1.69520 F2400.00000
G1 X119.74374 Y181.54895 Z14.70073 E0.53699 F2400.00000
G1 X120.61304 Y130.18668 Z14.72536 E1.69520 F2400.00000
G1 X126.43917 Y130.28489 Z14.72815 E0.19229 F2400.00000
G1 X136.88326 Y130.46202 Z14.73316 E0.34470 F2400.00000
G1 X137.26913 Y130.08901 Z14.73342 E0.01771 F2400.00000
G1 X136.38697 Y182.21013 Z14.75841 E1.72024 F2400.00000
G1 X119.35787 Y181.92197 Z14.76658 E0.56204 F2400.00000
G1 X120.24002 Y129.80084 Z14.79158 E1.72024 F2400.00000
G1 X126.44559 Y129.90545 Z14.79455 E0.20481 F2400.00000
G1 X137.26913 Y130.08901 Z14.79974 E0.35723 F2400.00000
G1 X137.65500 Y129.71600 Z14.80000 E0.01771 F2400.00000
; Layers: 74
G0 X137.65500 Y129.71600 Z14.80000 F2400.00000
G1 X136.75999 Y182.59599 Z14.82536 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z14.83389 E0.58709 F2400.00000
G1 X119.86700 Y129.41499 Z14.85925 E1.74529 F2400.00000
G1 X126.54500 Y129.52800 Z14.86245 E0.22041 F2400.00000
G1 X137.65500 Y129.71600 Z14.86778 E0.36668 F2400.00000
G1 X136.88326 Y130.46205 Z14.86829 E0.03542 F2400.00000
G1 X136.01395 Y181.82426 Z14.89293 E1.69520 F2400.00000
G1 X119.74374 Y181.54895 Z14.90073 E0.53699 F2400.00000
G1 X120.61304 Y130.18673 Z14.92536 E1.69520 F2400.00000
G1 X126.53216 Y130.28689 Z14.92820 E0.19536 F2400.00000
G1 X136.88326 Y130.46205 Z14.93316 E0.34164 F2400.00000
G1 X137.26913 Y130.08903 Z14.93342 E0.01771 F2400.00000
G1 X136.38697 Y182.21013 Z14.95841 E1.72024 F2400.00000
G1 X119.35787 Y181.92197 Z14.96658 E0.56204 F2400.00000
G1 X120.24002 Y129.80086 Z14.99158 E1.72024 F2400.00000
G1 X126.53858 Y129.90745 Z14.99460 E0.20788 F2400.00000
G1 X137.26913 Y130.08903 Z14.99974 E0.35416 F2400.00000
G1 X137.65500 Y129.71600 Z15.00000 E0.01771 F2400.00000
G1 X137.65401 Y129.71600 Z15.00000 E0.00003 F2400.00000
; Layers: 75
G0 X137.65401 Y129.71600 Z15.00000 F2400.00000
G1 X136.75999 Y182.59599 Z15.02536 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z15.03389 E0.58709 F2400.00000
G1 X119.86700 Y129.41499 Z15.05925 E1.74529 F2400.00000
G1 X126.63700 Y129.53000 Z15.06250 E0.22344 F2400.00000
G1 X137.65401 Y129.71600 Z15.06778 E0.36361 F2400.00000
G1 X136.88228 Y130.46208 Z15.06829 E0.03542 F2400.00000
G1 X136.01393 Y181.82426 Z15.09293 E1.69519 F2400.00000
G1 X119.74374 Y181.54895 Z15.10073 E0.53699 F2400.00000
G1 X120.61304 Y130.18678 Z15.12536 E1.69519 F2400.00000
G1 X126.62415 Y130.28889 Z15.12824 E0.19840 F2400.00000
G1 X136.88228 Y130.46208 Z15.13316 E0.33857 F2400.00000
G1 X137.26815 Y130.08904 Z15.13342 E0.01771 F2400.00000
G1 X136.38696 Y182.21013 Z15.15841 E1.72024 F2400.00000
G1 X119.35787 Y181.92197 Z15.16658 E0.56204 F2400.00000
G1 X120.24002 Y129.80088 Z15.19158 E1.72024 F2400.00000
G1 X126.63057 Y129.90944 Z15.19464 E0.21092 F2400.00000
G1 X137.26815 Y130.08904 Z15.19974 E0.35109 F2400.00000
G1 X137.65401 Y129.71600 Z15.20000 E0.01771 F2400.00000
; Layers: 76
G0 X137.65401 Y129.71600 Z15.20000 F2400.00000
G1 X136.75900 Y182.59599 Z15.22536 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z15.23389 E0.58706 F2400.00000
G1 X119.86700 Y129.41499 Z15.25925 E1.74529 F2400.00000
G1 X126.72900 Y129.53101 Z15.26254 E0.22648 F2400.00000
G1 X137.65401 Y129.71600 Z15.26778 E0.36058 F2400.00000
G1 X136.88227 Y130.46204 Z15.26829 E0.03542 F2400.00000
G1 X136.01296 Y181.82426 Z15.29293 E1.69520 F2400.00000
G1 X119.74374 Y181.54895 Z15.30073 E0.53696 F2400.00000
G1 X120.61304 Y130.18671 Z15.32536 E1.69520 F2400.00000
G1 X126.71616 Y130.28990 Z15.32829 E0.20143 F2400.00000
G1 X136.88227 Y130.46204 Z15.33316 E0.33553 F2400.00000
G1 X137.26814 Y130.08902 Z15.33342 E0.01771 F2400.00000
G1 X136.38598 Y182.21013 Z15.35841 E1.72024 F2400.00000
G1 X119.35787 Y181.92197 Z15.36658 E0.56201 F2400.00000
G1 X120.24002 Y129.80085 Z15.39158 E1.72024 F2400.00000
G1 X126.72258 Y129.91045 Z15.39468 E0.21395 F2400.00000
G1 X137.26814 Y130.08902 Z15.39974 E0.34805 F2400.00000
G1 X137.65401 Y129.71600 Z15.40000 E0.01771 F2400.00000
; Layers: 77
G0 X137.65401 Y129.71600 Z15.40000 F2400.00000
G1 X136.75900 Y182.59599 Z15.42536 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z15.43389 E0.58706 F2400.00000
G1 X119.86700 Y129.41499 Z15.45925 E1.74529 F2400.00000
G1 X126.82200 Y129.53300 Z15.46259 E0.22955 F2400.00000
G1 X137.65401 Y129.71600 Z15.46778 E0.35751 F2400.00000
G1 X136.88227 Y130.46207 Z15.46829 E0.03542 F2400.00000
G1 X136.01296 Y181.82426 Z15.49293 E1.69520 F2400.00000
G1 X119.74374 Y181.54895 Z15.50073 E0.53696 F2400.00000
G1 X120.61304 Y130.18676 Z15.52536 E1.69520 F2400.00000
G1 X126.80915 Y130.29190 Z15.52833 E0.20450 F2400.00000
G1 X136.88227 Y130.46207 Z15.53316 E0.33246 F2400.00000
G1 X137.26814 Y130.08904 Z15.53342 E0.01771 F2400.00000
G1 X136.38598 Y182.21013 Z15.55842 E1.72024 F2400.00000
G1 X119.35787 Y181.92197 Z15.56658 E0.56201 F2400.00000
G1 X120.24002 Y129.80088 Z15.59158 E1.72024 F2400.00000
G1 X126.81557 Y129.91245 Z15.59473 E0.21702 F2400.00000
G1 X137.26814 Y130.08904 Z15.59974 E0.34498 F2400.00000
G1 X137.65401 Y129.71600 Z15.60000 E0.01771 F2400.00000
; Layers: 78
G0 X137.65401 Y129.71600 Z15.60000 F2400.00000
G1 X136.75900 Y182.59599 Z15.62536 E1.74529 F2400.00000
G1 X118.97200 Y182.29500 Z15.63389 E0.58706 F2400.00000
G1 X119.86600 Y129.41499 Z15.65925 E1.74529 F2400.00000
G1 X126.91400 Y129.53400 Z15.66263 E0.23262 F2400.00000
G1 X137.65401 Y129.71600 Z15.66778 E0.35447 F2400.00000
G1 X136.88227 Y130.46203 Z15.66829 E0.03542 F2400.00000
G1 X136.01296 Y181.82426 Z15.69293 E1.69520 F2400.00000
G1 X119.74372 Y181.54895 Z15.70073 E0.53696 F2400.00000
G1 X120.61206 Y130.18670 Z15.72536 E1.69520 F2400.00000
G1 X126.90116 Y130.29289 Z15.72838 E0.20757 F2400.00000
G1 X136.88227 Y130.46203 Z15.73316 E0.32942 F2400.00000
G1 X137.26814 Y130.08902 Z15.73342 E0.01771 F2400.00000
G1 X136.38598 Y182.21013 Z15.75841 E1.72024 F2400.00000
G1 X119.35786 Y181.92197 Z15.76658 E0.56201 F2400.00000
G1 X120.23903 Y129.80085 Z15.79158 E1.72024 F2400.00000
G1 X126.90758 Y129.91344 Z15.79477 E0.22009 F2400.00000
G1 X137.26814 Y130.08902 Z15.79974 E0.34195 F2400.00000
G1 X137.65401 Y129.71600 Z15.80000 E0.01771 F2400.00000
; Layers: 79
G0 X137.65401 Y129.71600 Z15.80000 F2400.00000
G1 X136.75900 Y182.59599 Z15.82536 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z15.83389 E0.58709 F2400.00000
G1 X119.86600 Y129.41499 Z15.85925 E1.74529 F2400.00000
G1 X127.00600 Y129.53600 Z15.86267 E0.23565 F2400.00000
G1 X137.65401 Y129.71600 Z15.86778 E0.35143 F2400.00000
G1 X136.88227 Y130.46207 Z15.86829 E0.03542 F2400.00000
G1 X136.01296 Y181.82426 Z15.89293 E1.69520 F2400.00000
G1 X119.74274 Y181.54895 Z15.90073 E0.53699 F2400.00000
G1 X120.61204 Y130.18675 Z15.92536 E1.69520 F2400.00000
G1 X126.99315 Y130.29489 Z15.92842 E0.21061 F2400.00000
G1 X136.88227 Y130.46207 Z15.93316 E0.32639 F2400.00000
G1 X137.26814 Y130.08903 Z15.93342 E0.01771 F2400.00000
G1 X136.38598 Y182.21013 Z15.95841 E1.72024 F2400.00000
G1 X119.35687 Y181.92197 Z15.96658 E0.56204 F2400.00000
G1 X120.23902 Y129.80087 Z15.99158 E1.72024 F2400.00000
G1 X126.99957 Y129.91544 Z15.99482 E0.22313 F2400.00000
G1 X137.26814 Y130.08903 Z15.99974 E0.33891 F2400.00000
G1 X137.65401 Y129.71600 Z16.00000 E0.01771 F2400.00000
; Layers: 80
G0 X137.65401 Y129.71600 Z16.00000 F2400.00000
G1 X136.75900 Y182.59599 Z16.02536 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z16.03389 E0.58709 F2400.00000
G1 X119.86600 Y129.41499 Z16.05925 E1.74529 F2400.00000
G1 X127.09900 Y129.53700 Z16.06272 E0.23872 F2400.00000
G1 X137.65401 Y129.71600 Z16.06778 E0.34837 F2400.00000
G1 X136.88227 Y130.46202 Z16.06829 E0.03542 F2400.00000
G1 X136.01296 Y181.82426 Z16.09293 E1.69520 F2400.00000
G1 X119.74274 Y181.54895 Z16.10073 E0.53699 F2400.00000
G1 X120.61205 Y130.18669 Z16.12536 E1.69520 F2400.00000
G1 X127.08616 Y130.29589 Z16.12846 E0.21368 F2400.00000
G1 X136.88227 Y130.46202 Z16.13316 E0.32332 F2400.00000
G1 X137.26814 Y130.08901 Z16.13342 E0.01771 F2400.00000
G1 X136.38598 Y182.21013 Z16.15842 E1.72024 F2400.00000
G1 X119.35687 Y181.92197 Z16.16658 E0.56204 F2400.00000
G1 X120.23902 Y129.80084 Z16.19158 E1.72024 F2400.00000
G1 X127.09258 Y129.91645 Z16.19486 E0.22620 F2400.00000
G1 X137.26814 Y130.08901 Z16.19974 E0.33584 F2400.00000
G1 X137.65401 Y129.71600 Z16.20000 E0.01771 F2400.00000
; Layers: 81
G0 X137.65401 Y129.71600 Z16.20000 F2400.00000
G1 X136.75900 Y182.59599 Z16.22536 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z16.23389 E0.58709 F2400.00000
G1 X119.86600 Y129.41499 Z16.25925 E1.74529 F2400.00000
G1 X127.19100 Y129.53900 Z16.26276 E0.24176 F2400.00000
G1 X137.65401 Y129.71600 Z16.26778 E0.34533 F2400.00000
G1 X136.88227 Y130.46206 Z16.26829 E0.03542 F2400.00000
G1 X136.01296 Y181.82426 Z16.29292 E1.69520 F2400.00000
G1 X119.74274 Y181.54895 Z16.30073 E0.53699 F2400.00000
G1 X120.61204 Y130.18673 Z16.32536 E1.69520 F2400.00000
G1 X127.17816 Y130.29789 Z16.32851 E0.21671 F2400.00000
G1 X136.88227 Y130.46206 Z16.33316 E0.32028 F2400.00000
G1 X137.26814 Y130.08903 Z16.33342 E0.01771 F2400.00000
G1 X136.38598 Y182.21013 Z16.35841 E1.72024 F2400.00000
G1 X119.35687 Y181.92197 Z16.36658 E0.56204 F2400.00000
G1 X120.23902 Y129.80086 Z16.39158 E1.72024 F2400.00000
G1 X127.18458 Y129.91845 Z16.39491 E0.22924 F2400.00000
G1 X137.26814 Y130.08903 Z16.39974 E0.33281 F2400.00000
G1 X137.65401 Y129.71600 Z16.40000 E0.01771 F2400.00000
; Layers: 82
G0 X137.65401 Y129.71600 Z16.40000 F2400.00000
G1 X136.75900 Y182.59599 Z16.42536 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z16.43389 E0.58709 F2400.00000
G1 X119.86600 Y129.41499 Z16.45925 E1.74529 F2400.00000
G1 X127.28300 Y129.54100 Z16.46281 E0.24480 F2400.00000
G1 X137.65401 Y129.71600 Z16.46778 E0.34229 F2400.00000
G1 X136.88227 Y130.46209 Z16.46829 E0.03542 F2400.00000
G1 X136.01296 Y181.82426 Z16.49293 E1.69519 F2400.00000
G1 X119.74274 Y181.54895 Z16.50073 E0.53699 F2400.00000
G1 X120.61204 Y130.18678 Z16.52536 E1.69519 F2400.00000
G1 X127.27015 Y130.29989 Z16.52855 E0.21975 F2400.00000
G1 X136.88227 Y130.46209 Z16.53316 E0.31725 F2400.00000
G1 X137.26814 Y130.08905 Z16.53342 E0.01771 F2400.00000
G1 X136.38598 Y182.21013 Z16.55841 E1.72024 F2400.00000
G1 X119.35687 Y181.92197 Z16.56658 E0.56204 F2400.00000
G1 X120.23902 Y129.80089 Z16.59158 E1.72024 F2400.00000
G1 X127.27657 Y129.92045 Z16.59495 E0.23227 F2400.00000
G1 X137.26814 Y130.08905 Z16.59974 E0.32977 F2400.00000
G1 X137.65401 Y129.71600 Z16.60000 E0.01771 F2400.00000
; Layers: 83
G0 X137.65401 Y129.71600 Z16.60000 F2400.00000
G1 X136.75900 Y182.59599 Z16.62536 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z16.63389 E0.58709 F2400.00000
G1 X119.86600 Y129.41499 Z16.65925 E1.74529 F2400.00000
G1 X127.37600 Y129.54201 Z16.66285 E0.24787 F2400.00000
G1 X137.65401 Y129.71600 Z16.66778 E0.33922 F2400.00000
G1 X136.88227 Y130.46205 Z16.66829 E0.03542 F2400.00000
G1 X136.01296 Y181.82426 Z16.69292 E1.69520 F2400.00000
G1 X119.74274 Y181.54895 Z16.70073 E0.53699 F2400.00000
G1 X120.61204 Y130.18672 Z16.72536 E1.69520 F2400.00000
G1 X127.36316 Y130.30090 Z16.72860 E0.22282 F2400.00000
G1 X136.88227 Y130.46205 Z16.73316 E0.31418 F2400.00000
G1 X137.26814 Y130.08903 Z16.73342 E0.01771 F2400.00000
G1 X136.38598 Y182.21013 Z16.75841 E1.72024 F2400.00000
G1 X119.35687 Y181.92197 Z16.76658 E0.56204 F2400.00000
G1 X120.23902 Y129.80086 Z16.79158 E1.72024 F2400.00000
G1 X127.36958 Y129.92145 Z16.79499 E0.23534 F2400.00000
G1 X137.26814 Y130.08903 Z16.79974 E0.32670 F2400.00000
G1 X137.65401 Y129.71600 Z16.80000 E0.01771 F2400.00000
; Layers: 84
G0 X137.65401 Y129.71600 Z16.80000 F2400.00000
G1 X136.75900 Y182.59599 Z16.82536 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z16.83389 E0.58709 F2400.00000
G1 X119.86600 Y129.41499 Z16.85925 E1.74529 F2400.00000
G1 X127.46800 Y129.54401 Z16.86289 E0.25090 F2400.00000
G1 X137.65401 Y129.71600 Z16.86778 E0.33619 F2400.00000
G1 X136.88227 Y130.46208 Z16.86829 E0.03542 F2400.00000
G1 X136.01296 Y181.82426 Z16.89293 E1.69519 F2400.00000
G1 X119.74274 Y181.54895 Z16.90073 E0.53699 F2400.00000
G1 X120.61204 Y130.18676 Z16.92536 E1.69520 F2400.00000
G1 X127.45516 Y130.30290 Z16.92864 E0.22586 F2400.00000
G1 X136.88227 Y130.46208 Z16.93316 E0.31114 F2400.00000
G1 X137.26814 Y130.08904 Z16.93342 E0.01771 F2400.00000
G1 X136.38598 Y182.21013 Z16.95841 E1.72024 F2400.00000
G1 X119.35687 Y181.92197 Z16.96658 E0.56204 F2400.00000
G1 X120.23902 Y129.80088 Z16.99158 E1.72024 F2400.00000
G1 X127.46158 Y129.92345 Z16.99504 E0.23838 F2400.00000
G1 X137.26814 Y130.08904 Z16.99974 E0.32366 F2400.00000
G1 X137.65401 Y129.71600 Z17.00000 E0.01771 F2400.00000
G1 X137.65300 Y129.71600 Z17.00000 E0.00003 F2400.00000
; Layers: 85
G0 X137.65300 Y129.71600 Z17.00000 F2400.00000
G1 X136.75900 Y182.59599 Z17.02536 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z17.03389 E0.58709 F2400.00000
G1 X119.86600 Y129.41499 Z17.05925 E1.74529 F2400.00000
G1 X127.56000 Y129.54500 Z17.06294 E0.25394 F2400.00000
G1 X137.65300 Y129.71600 Z17.06778 E0.33312 F2400.00000
G1 X136.88128 Y130.46204 Z17.06829 E0.03542 F2400.00000
G1 X136.01294 Y181.82426 Z17.09293 E1.69520 F2400.00000
G1 X119.74274 Y181.54895 Z17.10073 E0.53699 F2400.00000
G1 X120.61204 Y130.18671 Z17.12536 E1.69520 F2400.00000
G1 X127.54716 Y130.30389 Z17.12869 E0.22889 F2400.00000
G1 X136.88128 Y130.46204 Z17.13316 E0.30807 F2400.00000
G1 X137.26714 Y130.08902 Z17.13342 E0.01771 F2400.00000
G1 X136.38597 Y182.21013 Z17.15842 E1.72024 F2400.00000
G1 X119.35687 Y181.92197 Z17.16658 E0.56204 F2400.00000
G1 X120.23902 Y129.80085 Z17.19158 E1.72024 F2400.00000
G1 X127.55358 Y129.92444 Z17.19509 E0.24141 F2400.00000
G1 X137.26714 Y130.08902 Z17.19974 E0.32059 F2400.00000
G1 X137.65300 Y129.71600 Z17.20000 E0.01771 F2400.00000
; Layers: 86
G0 X137.65300 Y129.71600 Z17.20000 F2400.00000
G1 X136.75800 Y182.59599 Z17.22536 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z17.23389 E0.58705 F2400.00000
G1 X119.86600 Y129.41499 Z17.25925 E1.74529 F2400.00000
G1 X127.65300 Y129.54700 Z17.26298 E0.25701 F2400.00000
G1 X137.65300 Y129.71600 Z17.26778 E0.33005 F2400.00000
G1 X136.88126 Y130.46207 Z17.26829 E0.03542 F2400.00000
G1 X136.01195 Y181.82426 Z17.29293 E1.69520 F2400.00000
G1 X119.74274 Y181.54895 Z17.30073 E0.53696 F2400.00000
G1 X120.61204 Y130.18675 Z17.32536 E1.69520 F2400.00000
G1 X127.64015 Y130.30589 Z17.32873 E0.23196 F2400.00000
G1 X136.88126 Y130.46207 Z17.33316 E0.30500 F2400.00000
G1 X137.26713 Y130.08904 Z17.33342 E0.01771 F2400.00000
G1 X136.38497 Y182.21013 Z17.35841 E1.72024 F2400.00000
G1 X119.35687 Y181.92197 Z17.36658 E0.56201 F2400.00000
G1 X120.23902 Y129.80087 Z17.39158 E1.72024 F2400.00000
G1 X127.64658 Y129.92644 Z17.39513 E0.24448 F2400.00000
G1 X137.26713 Y130.08904 Z17.39974 E0.31752 F2400.00000
G1 X137.65300 Y129.71600 Z17.40000 E0.01771 F2400.00000
; Layers: 87
G0 X137.65300 Y129.71600 Z17.40000 F2400.00000
G1 X136.75800 Y182.59599 Z17.42536 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z17.43389 E0.58705 F2400.00000
G1 X119.86600 Y129.41499 Z17.45925 E1.74529 F2400.00000
G1 X127.74500 Y129.54800 Z17.46303 E0.26004 F2400.00000
G1 X137.65300 Y129.71600 Z17.46778 E0.32701 F2400.00000
G1 X136.88126 Y130.46203 Z17.46829 E0.03542 F2400.00000
G1 X136.01195 Y181.82426 Z17.49293 E1.69520 F2400.00000
G1 X119.74274 Y181.54895 Z17.50073 E0.53696 F2400.00000
G1 X120.61204 Y130.18670 Z17.52536 E1.69520 F2400.00000
G1 X127.73216 Y130.30690 Z17.52877 E0.23500 F2400.00000
G1 X136.88126 Y130.46203 Z17.53316 E0.30196 F2400.00000
G1 X137.26713 Y130.08902 Z17.53342 E0.01771 F2400.00000
G1 X136.38497 Y182.21013 Z17.55842 E1.72024 F2400.00000
G1 X119.35687 Y181.92197 Z17.56658 E0.56201 F2400.00000
G1 X120.23902 Y129.80084 Z17.59158 E1.72024 F2400.00000
G1 X127.73858 Y129.92745 Z17.59517 E0.24752 F2400.00000
G1 X137.26713 Y130.08902 Z17.59974 E0.31449 F2400.00000
G1 X137.65300 Y129.71600 Z17.60000 E0.01771 F2400.00000
; Layers: 88
G0 X137.65300 Y129.71600 Z17.60000 F2400.00000
G1 X136.75800 Y182.59599 Z17.62536 E1.74529 F2400.00000
G1 X118.97100 Y182.29500 Z17.63389 E0.58705 F2400.00000
G1 X119.86500 Y129.41499 Z17.65925 E1.74529 F2400.00000
G1 X127.83800 Y129.55000 Z17.66307 E0.26315 F2400.00000
G1 X137.65300 Y129.71600 Z17.66778 E0.32394 F2400.00000
G1 X136.88126 Y130.46206 Z17.66829 E0.03542 F2400.00000
G1 X136.01195 Y181.82426 Z17.69292 E1.69520 F2400.00000
G1 X119.74272 Y181.54895 Z17.70073 E0.53696 F2400.00000
G1 X120.61106 Y130.18674 Z17.72536 E1.69520 F2400.00000
G1 X127.82515 Y130.30889 Z17.72882 E0.23810 F2400.00000
G1 X136.88126 Y130.46206 Z17.73316 E0.29889 F2400.00000
G1 X137.26713 Y130.08903 Z17.73342 E0.01771 F2400.00000
G1 X136.38497 Y182.21013 Z17.75841 E1.72024 F2400.00000
G1 X119.35686 Y181.92197 Z17.76658 E0.56201 F2400.00000
G1 X120.23803 Y129.80086 Z17.79158 E1.72024 F2400.00000
G1 X127.83158 Y129.92945 Z17.79522 E0.25062 F2400.00000
G1 X137.26713 Y130.08903 Z17.79974 E0.31142 F2400.00000
G1 X137.65300 Y129.71600 Z17.80000 E0.01771 F2400.00000
; Layers: 89
G0 X137.65300 Y129.71600 Z17.80000 F2400.00000
G1 X136.75800 Y182.59599 Z17.82536 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z17.83389 E0.58709 F2400.00000
G1 X119.86500 Y129.41499 Z17.85925 E1.74529 F2400.00000
G1 X127.93000 Y129.55099 Z17.86312 E0.26618 F2400.00000
G1 X137.65300 Y129.71600 Z17.86778 E0.32091 F2400.00000
G1 X136.88126 Y130.46202 Z17.86829 E0.03542 F2400.00000
G1 X136.01195 Y181.82426 Z17.89293 E1.69520 F2400.00000
G1 X119.74174 Y181.54895 Z17.90073 E0.53699 F2400.00000
G1 X120.61105 Y130.18668 Z17.92536 E1.69520 F2400.00000
G1 X127.91716 Y130.30989 Z17.92886 E0.24114 F2400.00000
G1 X136.88126 Y130.46202 Z17.93316 E0.29586 F2400.00000
G1 X137.26713 Y130.08901 Z17.93342 E0.01771 F2400.00000
G1 X136.38497 Y182.21013 Z17.95841 E1.72024 F2400.00000
G1 X119.35587 Y181.92197 Z17.96658 E0.56204 F2400.00000
G1 X120.23802 Y129.80084 Z17.99158 E1.72024 F2400.00000
G1 X127.92358 Y129.93044 Z17.99526 E0.25366 F2400.00000
G1 X137.26713 Y130.08901 Z17.99974 E0.30838 F2400.00000
G1 X137.65300 Y129.71600 Z18.00000 E0.01771 F2400.00000
; Layers: 90
G0 X137.65300 Y129.71600 Z18.00000 F2400.00000
G1 X136.75800 Y182.59599 Z18.02536 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z18.03389 E0.58709 F2400.00000
G1 X119.86500 Y129.41499 Z18.05925 E1.74529 F2400.00000
G1 X128.02200 Y129.55299 Z18.06316 E0.26922 F2400.00000
G1 X137.65300 Y129.71600 Z18.06778 E0.31787 F2400.00000
G1 X136.88126 Y130.46205 Z18.06829 E0.03542 F2400.00000
G1 X136.01195 Y181.82426 Z18.09293 E1.69520 F2400.00000
G1 X119.74174 Y181.54895 Z18.10073 E0.53699 F2400.00000
G1 X120.61104 Y130.18672 Z18.12536 E1.69520 F2400.00000
G1 X128.00916 Y130.31189 Z18.12891 E0.24417 F2400.00000
G1 X136.88126 Y130.46205 Z18.13316 E0.29282 F2400.00000
G1 X137.26713 Y130.08903 Z18.13342 E0.01771 F2400.00000
G1 X136.38497 Y182.21013 Z18.15842 E1.72024 F2400.00000
G1 X119.35587 Y181.92197 Z18.16658 E0.56204 F2400.00000
G1 X120.23802 Y129.80086 Z18.19158 E1.72024 F2400.00000
G1 X128.01558 Y129.93244 Z18.19531 E0.25670 F2400.00000
G1 X137.26713 Y130.08903 Z18.19974 E0.30534 F2400.00000
G1 X137.65300 Y129.71600 Z18.20000 E0.01771 F2400.00000
; Layers: 91
G0 X137.65300 Y129.71600 Z18.20000 F2400.00000
G1 X136.75800 Y182.59599 Z18.22536 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z18.23389 E0.58709 F2400.00000
G1 X119.86500 Y129.41499 Z18.25925 E1.74529 F2400.00000
G1 X128.11501 Y129.55499 Z18.26320 E0.27229 F2400.00000
G1 X137.65300 Y129.71600 Z18.26778 E0.31480 F2400.00000
G1 X136.88126 Y130.46208 Z18.26829 E0.03542 F2400.00000
G1 X136.01195 Y181.82426 Z18.29292 E1.69519 F2400.00000
G1 X119.74174 Y181.54895 Z18.30073 E0.53699 F2400.00000
G1 X120.61104 Y130.18676 Z18.32536 E1.69520 F2400.00000
G1 X128.10216 Y130.31388 Z18.32895 E0.24724 F2400.00000
G1 X136.88126 Y130.46208 Z18.33316 E0.28975 F2400.00000
G1 X137.26713 Y130.08904 Z18.33342 E0.01771 F2400.00000
G1 X136.38497 Y182.21013 Z18.35841 E1.72024 F2400.00000
G1 X119.35587 Y181.92197 Z18.36658 E0.56204 F2400.00000
G1 X120.23802 Y129.80088 Z18.39158 E1.72024 F2400.00000
G1 X128.10858 Y129.93444 Z18.39535 E0.25977 F2400.00000
G1 X137.26713 Y130.08904 Z18.39974 E0.30228 F2400.00000
G1 X137.65300 Y129.71600 Z18.40000 E0.01771 F2400.00000
; Layers: 92
G0 X137.65300 Y129.71600 Z18.40000 F2400.00000
G1 X136.75800 Y182.59599 Z18.42536 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z18.43389 E0.58709 F2400.00000
G1 X119.86500 Y129.41499 Z18.45925 E1.74529 F2400.00000
G1 X128.20700 Y129.55600 Z18.46325 E0.27533 F2400.00000
G1 X137.65300 Y129.71600 Z18.46778 E0.31176 F2400.00000
G1 X136.88126 Y130.46204 Z18.46829 E0.03542 F2400.00000
G1 X136.01195 Y181.82426 Z18.49293 E1.69520 F2400.00000
G1 X119.74174 Y181.54895 Z18.50073 E0.53699 F2400.00000
G1 X120.61105 Y130.18671 Z18.52536 E1.69520 F2400.00000
G1 X128.19416 Y130.31489 Z18.52900 E0.25028 F2400.00000
G1 X136.88126 Y130.46204 Z18.53316 E0.28672 F2400.00000
G1 X137.26713 Y130.08902 Z18.53342 E0.01771 F2400.00000
G1 X136.38497 Y182.21013 Z18.55841 E1.72024 F2400.00000
G1 X119.35587 Y181.92197 Z18.56658 E0.56204 F2400.00000
G1 X120.23802 Y129.80085 Z18.59158 E1.72024 F2400.00000
G1 X128.20058 Y129.93545 Z18.59540 E0.26280 F2400.00000
G1 X137.26713 Y130.08902 Z18.59974 E0.29924 F2400.00000
G1 X137.65300 Y129.71600 Z18.60000 E0.01771 F2400.00000
; Layers: 93
G0 X137.65300 Y129.71600 Z18.60000 F2400.00000
G1 X136.75800 Y182.59599 Z18.62536 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z18.63389 E0.58709 F2400.00000
G1 X119.86500 Y129.41499 Z18.65925 E1.74529 F2400.00000
G1 X128.29900 Y129.55800 Z18.66329 E0.27836 F2400.00000
G1 X137.65300 Y129.71600 Z18.66778 E0.30873 F2400.00000
G1 X136.88126 Y130.46208 Z18.66829 E0.03542 F2400.00000
G1 X136.01195 Y181.82426 Z18.69292 E1.69520 F2400.00000
G1 X119.74174 Y181.54895 Z18.70073 E0.53699 F2400.00000
G1 X120.61104 Y130.18675 Z18.72536 E1.69520 F2400.00000
G1 X128.28615 Y130.31689 Z18.72904 E0.25332 F2400.00000
G1 X136.88126 Y130.46208 Z18.73316 E0.28368 F2400.00000
G1 X137.26713 Y130.08904 Z18.73342 E0.01771 F2400.00000
G1 X136.38497 Y182.21013 Z18.75841 E1.72024 F2400.00000
G1 X119.35587 Y181.92197 Z18.76658 E0.56204 F2400.00000
G1 X120.23802 Y129.80087 Z18.79158 E1.72024 F2400.00000
G1 X128.29257 Y129.93744 Z18.79544 E0.26584 F2400.00000
G1 X137.26713 Y130.08904 Z18.79974 E0.29620 F2400.00000
G1 X137.65300 Y129.71600 Z18.80000 E0.01771 F2400.00000
; Layers: 94
G0 X137.65300 Y129.71600 Z18.80000 F2400.00000
G1 X136.75800 Y182.59599 Z18.82536 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z18.83389 E0.58709 F2400.00000
G1 X119.86500 Y129.41499 Z18.85925 E1.74529 F2400.00000
G1 X128.39200 Y129.55901 Z18.86334 E0.28143 F2400.00000
G1 X137.65300 Y129.71600 Z18.86778 E0.30566 F2400.00000
G1 X136.88126 Y130.46203 Z18.86829 E0.03542 F2400.00000
G1 X136.01195 Y181.82426 Z18.89293 E1.69520 F2400.00000
G1 X119.74174 Y181.54895 Z18.90073 E0.53699 F2400.00000
G1 X120.61105 Y130.18670 Z18.92536 E1.69520 F2400.00000
G1 X128.37916 Y130.31790 Z18.92908 E0.25638 F2400.00000
G1 X136.88126 Y130.46203 Z18.93316 E0.28061 F2400.00000
G1 X137.26713 Y130.08902 Z18.93342 E0.01771 F2400.00000
G1 X136.38497 Y182.21013 Z18.95841 E1.72024 F2400.00000
G1 X119.35587 Y181.92197 Z18.96658 E0.56204 F2400.00000
G1 X120.23802 Y129.80085 Z18.99158 E1.72024 F2400.00000
G1 X128.38558 Y129.93845 Z18.99548 E0.26891 F2400.00000
G1 X137.26713 Y130.08902 Z18.99974 E0.29313 F2400.00000
G1 X137.65300 Y129.71600 Z19.00000 E0.01771 F2400.00000
; Layers: 95
G0 X137.65300 Y129.71600 Z19.00000 F2400.00000
G1 X136.75800 Y182.59599 Z19.02536 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z19.03389 E0.58709 F2400.00000
G1 X119.86500 Y129.41499 Z19.05925 E1.74529 F2400.00000
G1 X128.48399 Y129.56100 Z19.06338 E0.28447 F2400.00000
G1 X137.65300 Y129.71600 Z19.06778 E0.30262 F2400.00000
G1 X136.88126 Y130.46207 Z19.06829 E0.03542 F2400.00000
G1 X136.01195 Y181.82426 Z19.09293 E1.69520 F2400.00000
G1 X119.74174 Y181.54895 Z19.10073 E0.53699 F2400.00000
G1 X120.61104 Y130.18674 Z19.12536 E1.69520 F2400.00000
G1 X128.47115 Y130.31990 Z19.12913 E0.25942 F2400.00000
G1 X136.88126 Y130.46207 Z19.13316 E0.27757 F2400.00000
G1 X137.26713 Y130.08903 Z19.13342 E0.01771 F2400.00000
G1 X136.38497 Y182.21013 Z19.15842 E1.72024 F2400.00000
G1 X119.35587 Y181.92197 Z19.16658 E0.56204 F2400.00000
G1 X120.23802 Y129.80087 Z19.19158 E1.72024 F2400.00000
G1 X128.47757 Y129.94045 Z19.19553 E0.27194 F2400.00000
G1 X137.26713 Y130.08903 Z19.19974 E0.29010 F2400.00000
G1 X137.65300 Y129.71600 Z19.20000 E0.01771 F2400.00000
G1 X137.65199 Y129.71600 Z19.20000 E0.00003 F2400.00000
; Layers: 96
G0 X137.65199 Y129.71600 Z19.20000 F2400.00000
G1 X136.75800 Y182.59599 Z19.22536 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z19.23389 E0.58709 F2400.00000
G1 X119.86500 Y129.41499 Z19.25925 E1.74529 F2400.00000
G1 X128.57600 Y129.56200 Z19.26343 E0.28750 F2400.00000
G1 X137.65199 Y129.71600 Z19.26778 E0.29955 F2400.00000
G1 X136.88027 Y130.46202 Z19.26829 E0.03542 F2400.00000
G1 X136.01193 Y181.82426 Z19.29293 E1.69520 F2400.00000
G1 X119.74174 Y181.54895 Z19.30073 E0.53699 F2400.00000
G1 X120.61105 Y130.18669 Z19.32536 E1.69520 F2400.00000
G1 X128.56316 Y130.32089 Z19.32917 E0.26246 F2400.00000
G1 X136.88027 Y130.46202 Z19.33316 E0.27450 F2400.00000
G1 X137.26613 Y130.08901 Z19.33342 E0.01771 F2400.00000
G1 X136.38496 Y182.21013 Z19.35841 E1.72024 F2400.00000
G1 X119.35587 Y181.92197 Z19.36658 E0.56204 F2400.00000
G1 X120.23802 Y129.80084 Z19.39158 E1.72024 F2400.00000
G1 X128.56958 Y129.94144 Z19.39557 E0.27498 F2400.00000
G1 X137.26613 Y130.08901 Z19.39974 E0.28703 F2400.00000
G1 X137.65199 Y129.71600 Z19.40000 E0.01771 F2400.00000
; Layers: 97
G0 X137.65199 Y129.71600 Z19.40000 F2400.00000
G1 X136.75700 Y182.59599 Z19.42536 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z19.43389 E0.58706 F2400.00000
G1 X119.86500 Y129.41499 Z19.45925 E1.74529 F2400.00000
G1 X128.66901 Y129.56400 Z19.46347 E0.29057 F2400.00000
G1 X137.65199 Y129.71600 Z19.46778 E0.29648 F2400.00000
G1 X136.88026 Y130.46205 Z19.46829 E0.03542 F2400.00000
G1 X136.01096 Y181.82426 Z19.49293 E1.69520 F2400.00000
G1 X119.74174 Y181.54895 Z19.50073 E0.53696 F2400.00000
G1 X120.61104 Y130.18673 Z19.52536 E1.69520 F2400.00000
G1 X128.65616 Y130.32289 Z19.52922 E0.26553 F2400.00000
G1 X136.88026 Y130.46205 Z19.53316 E0.27143 F2400.00000
G1 X137.26613 Y130.08903 Z19.53342 E0.01771 F2400.00000
G1 X136.38398 Y182.21013 Z19.55842 E1.72024 F2400.00000
G1 X119.35587 Y181.92197 Z19.56658 E0.56201 F2400.00000
G1 X120.23802 Y129.80086 Z19.59158 E1.72024 F2400.00000
G1 X128.66258 Y129.94344 Z19.59562 E0.27805 F2400.00000
G1 X137.26613 Y130.08903 Z19.59974 E0.28396 F2400.00000
G1 X137.65199 Y129.71600 Z19.60000 E0.01771 F2400.00000
; Layers: 98
G0 X137.65199 Y129.71600 Z19.60000 F2400.00000
G1 X136.75700 Y182.59599 Z19.62536 E1.74529 F2400.00000
G1 X118.97000 Y182.29500 Z19.63389 E0.58706 F2400.00000
G1 X119.86400 Y129.41499 Z19.65925 E1.74529 F2400.00000
G1 X128.75600 Y129.56500 Z19.66351 E0.29348 F2400.00000
G1 X137.65199 Y129.71600 Z19.66778 E0.29361 F2400.00000
G1 X136.88026 Y130.46201 Z19.66829 E0.03542 F2400.00000
G1 X136.01096 Y181.82426 Z19.69292 E1.69520 F2400.00000
G1 X119.74172 Y181.54895 Z19.70073 E0.53696 F2400.00000
G1 X120.61006 Y130.18669 Z19.72536 E1.69520 F2400.00000
G1 X128.74315 Y130.32389 Z19.72926 E0.26843 F2400.00000
G1 X136.88026 Y130.46201 Z19.73316 E0.26856 F2400.00000
G1 X137.26613 Y130.08901 Z19.73342 E0.01771 F2400.00000
G1 X136.38398 Y182.21013 Z19.75841 E1.72024 F2400.00000
G1 X119.35586 Y181.92197 Z19.76658 E0.56201 F2400.00000
G1 X120.23703 Y129.80084 Z19.79158 E1.72024 F2400.00000
G1 X128.74958 Y129.94445 Z19.79566 E0.28095 F2400.00000
G1 X137.26613 Y130.08901 Z19.79974 E0.28109 F2400.00000
G1 X137.65199 Y129.71600 Z19.80000 E0.01771 F2400.00000
; Layers: 99
G0 X137.65199 Y129.71600 Z19.80000 F2400.00000
G1 X136.75700 Y182.59599 Z19.82536 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z19.83389 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z19.85925 E1.74529 F2400.00000
G1 X128.66299 Y129.56400 Z19.86347 E0.29041 F2400.00000
G1 X137.65199 Y129.71600 Z19.86778 E0.29668 F2400.00000
G1 X136.88026 Y130.46206 Z19.86829 E0.03542 F2400.00000
G1 X136.01096 Y181.82426 Z19.89293 E1.69520 F2400.00000
G1 X119.74074 Y181.54895 Z19.90073 E0.53699 F2400.00000
G1 X120.61005 Y130.18674 Z19.92536 E1.69520 F2400.00000
G1 X128.65015 Y130.32289 Z19.92921 E0.26536 F2400.00000
G1 X136.88026 Y130.46206 Z19.93316 E0.27163 F2400.00000
G1 X137.26612 Y130.08903 Z19.93342 E0.01771 F2400.00000
G1 X136.38398 Y182.21013 Z19.95841 E1.72024 F2400.00000
G1 X119.35487 Y181.92197 Z19.96658 E0.56204 F2400.00000
G1 X120.23702 Y129.80086 Z19.99158 E1.72024 F2400.00000
G1 X128.65657 Y129.94344 Z19.99561 E0.27789 F2400.00000
G1 X137.26612 Y130.08903 Z19.99974 E0.28416 F2400.00000
G1 X137.65199 Y129.71600 Z20.00000 E0.01771 F2400.00000
; Layers: 100
G0 X137.65199 Y129.71600 Z20.00000 F2400.00000
G1 X136.75700 Y182.59599 Z20.02536 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z20.03389 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z20.05925 E1.74529 F2400.00000
G1 X128.57001 Y129.56200 Z20.06342 E0.28734 F2400.00000
G1 X137.65199 Y129.71600 Z20.06778 E0.29975 F2400.00000
G1 X136.88026 Y130.46203 Z20.06829 E0.03542 F2400.00000
G1 X136.01096 Y181.82426 Z20.09293 E1.69520 F2400.00000
G1 X119.74074 Y181.54895 Z20.10073 E0.53699 F2400.00000
G1 X120.61005 Y130.18670 Z20.12536 E1.69520 F2400.00000
G1 X128.55717 Y130.32089 Z20.12917 E0.26229 F2400.00000
G1 X136.88026 Y130.46203 Z20.13316 E0.27470 F2400.00000
G1 X137.26613 Y130.08901 Z20.13342 E0.01771 F2400.00000
G1 X136.38398 Y182.21013 Z20.15842 E1.72024 F2400.00000
G1 X119.35487 Y181.92197 Z20.16658 E0.56204 F2400.00000
G1 X120.23702 Y129.80085 Z20.19158 E1.72024 F2400.00000
G1 X128.56359 Y129.94144 Z20.19557 E0.27482 F2400.00000
G1 X137.26613 Y130.08901 Z20.19974 E0.28723 F2400.00000
G1 X137.65199 Y129.71600 Z20.20000 E0.01771 F2400.00000
; Layers: 101
G0 X137.65199 Y129.71600 Z20.20000 F2400.00000
G1 X136.75700 Y182.59599 Z20.22536 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z20.23389 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z20.25925 E1.74529 F2400.00000
G1 X128.47800 Y129.56100 Z20.26338 E0.28430 F2400.00000
G1 X137.65199 Y129.71600 Z20.26778 E0.30279 F2400.00000
G1 X136.88026 Y130.46207 Z20.26829 E0.03542 F2400.00000
G1 X136.01096 Y181.82426 Z20.29292 E1.69520 F2400.00000
G1 X119.74074 Y181.54895 Z20.30073 E0.53699 F2400.00000
G1 X120.61005 Y130.18675 Z20.32536 E1.69520 F2400.00000
G1 X128.46515 Y130.31990 Z20.32913 E0.25926 F2400.00000
G1 X136.88026 Y130.46207 Z20.33316 E0.27774 F2400.00000
G1 X137.26612 Y130.08904 Z20.33342 E0.01771 F2400.00000
G1 X136.38398 Y182.21013 Z20.35841 E1.72024 F2400.00000
G1 X119.35487 Y181.92197 Z20.36658 E0.56204 F2400.00000
G1 X120.23702 Y129.80087 Z20.39158 E1.72024 F2400.00000
G1 X128.47158 Y129.94045 Z20.39552 E0.27178 F2400.00000
G1 X137.26612 Y130.08904 Z20.39974 E0.29026 F2400.00000
G1 X137.65199 Y129.71600 Z20.40000 E0.01771 F2400.00000
; Layers: 102
G0 X137.65199 Y129.71600 Z20.40000 F2400.00000
G1 X136.75700 Y182.59599 Z20.42536 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z20.43389 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z20.45925 E1.74529 F2400.00000
G1 X128.38499 Y129.55901 Z20.46334 E0.28123 F2400.00000
G1 X137.65199 Y129.71600 Z20.46778 E0.30585 F2400.00000
G1 X136.88026 Y130.46204 Z20.46829 E0.03542 F2400.00000
G1 X136.01096 Y181.82426 Z20.49293 E1.69520 F2400.00000
G1 X119.74074 Y181.54895 Z20.50073 E0.53699 F2400.00000
G1 X120.61005 Y130.18671 Z20.52536 E1.69520 F2400.00000
G1 X128.37215 Y130.31790 Z20.52908 E0.25619 F2400.00000
G1 X136.88026 Y130.46204 Z20.53316 E0.28081 F2400.00000
G1 X137.26613 Y130.08902 Z20.53342 E0.01771 F2400.00000
G1 X136.38398 Y182.21013 Z20.55841 E1.72024 F2400.00000
G1 X119.35487 Y181.92197 Z20.56658 E0.56204 F2400.00000
G1 X120.23702 Y129.80085 Z20.59158 E1.72024 F2400.00000
G1 X128.37857 Y129.93845 Z20.59548 E0.26871 F2400.00000
G1 X137.26613 Y130.08902 Z20.59974 E0.29333 F2400.00000
G1 X137.65199 Y129.71600 Z20.60000 E0.01771 F2400.00000
; Layers: 103
G0 X137.65199 Y129.71600 Z20.60000 F2400.00000
G1 X136.75700 Y182.59599 Z20.62536 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z20.63389 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z20.65925 E1.74529 F2400.00000
G1 X128.29300 Y129.55800 Z20.66329 E0.27820 F2400.00000
G1 X137.65199 Y129.71600 Z20.66778 E0.30889 F2400.00000
G1 X136.88026 Y130.46208 Z20.66829 E0.03542 F2400.00000
G1 X136.01096 Y181.82426 Z20.69292 E1.69519 F2400.00000
G1 X119.74074 Y181.54895 Z20.70073 E0.53699 F2400.00000
G1 X120.61004 Y130.18676 Z20.72536 E1.69520 F2400.00000
G1 X128.28016 Y130.31689 Z20.72904 E0.25315 F2400.00000
G1 X136.88026 Y130.46208 Z20.73316 E0.28384 F2400.00000
G1 X137.26612 Y130.08904 Z20.73342 E0.01771 F2400.00000
G1 X136.38398 Y182.21013 Z20.75841 E1.72024 F2400.00000
G1 X119.35487 Y181.92197 Z20.76658 E0.56204 F2400.00000
G1 X120.23702 Y129.80088 Z20.79158 E1.72024 F2400.00000
G1 X128.28658 Y129.93744 Z20.79544 E0.26567 F2400.00000
G1 X137.26612 Y130.08904 Z20.79974 E0.29637 F2400.00000
G1 X137.65199 Y129.71600 Z20.80000 E0.01771 F2400.00000
; Layers: 104
G0 X137.65199 Y129.71600 Z20.80000 F2400.00000
G1 X136.75700 Y182.59599 Z20.82536 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z20.83389 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z20.85925 E1.74529 F2400.00000
G1 X128.20000 Y129.55600 Z20.86325 E0.27513 F2400.00000
G1 X137.65199 Y129.71600 Z20.86778 E0.31196 F2400.00000
G1 X136.88026 Y130.46205 Z20.86829 E0.03542 F2400.00000
G1 X136.01096 Y181.82426 Z20.89293 E1.69520 F2400.00000
G1 X119.74074 Y181.54895 Z20.90073 E0.53699 F2400.00000
G1 X120.61005 Y130.18672 Z20.92536 E1.69520 F2400.00000
G1 X128.18716 Y130.31489 Z20.92899 E0.25008 F2400.00000
G1 X136.88026 Y130.46205 Z20.93316 E0.28691 F2400.00000
G1 X137.26613 Y130.08903 Z20.93342 E0.01771 F2400.00000
G1 X136.38398 Y182.21013 Z20.95841 E1.72024 F2400.00000
G1 X119.35487 Y181.92197 Z20.96658 E0.56204 F2400.00000
G1 X120.23702 Y129.80086 Z20.99158 E1.72024 F2400.00000
G1 X128.19358 Y129.93545 Z20.99539 E0.26260 F2400.00000
G1 X137.26613 Y130.08903 Z20.99974 E0.29944 F2400.00000
G1 X137.65199 Y129.71600 Z21.00000 E0.01771 F2400.00000
; Layers: 105
G0 X137.65199 Y129.71600 Z21.00000 F2400.00000
G1 X136.75700 Y182.59599 Z21.02536 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z21.03389 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z21.05925 E1.74529 F2400.00000
G1 X128.10699 Y129.55400 Z21.06320 E0.27206 F2400.00000
G1 X137.65199 Y129.71600 Z21.06778 E0.31503 F2400.00000
G1 X136.88026 Y130.46201 Z21.06829 E0.03542 F2400.00000
G1 X136.01096 Y181.82426 Z21.09293 E1.69520 F2400.00000
G1 X119.74074 Y181.54895 Z21.10073 E0.53699 F2400.00000
G1 X120.61005 Y130.18668 Z21.12536 E1.69520 F2400.00000
G1 X128.09416 Y130.31289 Z21.12895 E0.24701 F2400.00000
G1 X136.88026 Y130.46201 Z21.13316 E0.28998 F2400.00000
G1 X137.26613 Y130.08901 Z21.13342 E0.01771 F2400.00000
G1 X136.38398 Y182.21013 Z21.15842 E1.72024 F2400.00000
G1 X119.35487 Y181.92197 Z21.16658 E0.56204 F2400.00000
G1 X120.23702 Y129.80084 Z21.19158 E1.72024 F2400.00000
G1 X128.10058 Y129.93345 Z21.19535 E0.25953 F2400.00000
G1 X137.26613 Y130.08901 Z21.19974 E0.30251 F2400.00000
G1 X137.65199 Y129.71600 Z21.20000 E0.01771 F2400.00000
G1 X137.65100 Y129.71600 Z21.20000 E0.00003 F2400.00000
; Layers: 106
G0 X137.65100 Y129.71600 Z21.20000 F2400.00000
G1 X136.75700 Y182.59599 Z21.22536 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z21.23389 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z21.25925 E1.74529 F2400.00000
G1 X128.01500 Y129.55299 Z21.26316 E0.26902 F2400.00000
G1 X137.65100 Y129.71600 Z21.26778 E0.31803 F2400.00000
G1 X136.87928 Y130.46206 Z21.26829 E0.03542 F2400.00000
G1 X136.01094 Y181.82426 Z21.29293 E1.69520 F2400.00000
G1 X119.74074 Y181.54895 Z21.30073 E0.53699 F2400.00000
G1 X120.61005 Y130.18673 Z21.32536 E1.69520 F2400.00000
G1 X128.00216 Y130.31189 Z21.32890 E0.24397 F2400.00000
G1 X136.87928 Y130.46206 Z21.33316 E0.29299 F2400.00000
G1 X137.26514 Y130.08903 Z21.33342 E0.01771 F2400.00000
G1 X136.38397 Y182.21013 Z21.35841 E1.72024 F2400.00000
G1 X119.35487 Y181.92197 Z21.36658 E0.56204 F2400.00000
G1 X120.23702 Y129.80086 Z21.39158 E1.72024 F2400.00000
G1 X128.00858 Y129.93244 Z21.39530 E0.25650 F2400.00000
G1 X137.26514 Y130.08903 Z21.39974 E0.30551 F2400.00000
G1 X137.65100 Y129.71600 Z21.40000 E0.01771 F2400.00000
; Layers: 107
G0 X137.65100 Y129.71600 Z21.40000 F2400.00000
G1 X136.75600 Y182.59599 Z21.42536 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z21.43389 E0.58705 F2400.00000
G1 X119.86400 Y129.41499 Z21.45925 E1.74529 F2400.00000
G1 X127.92200 Y129.55099 Z21.46311 E0.26595 F2400.00000
G1 X137.65100 Y129.71600 Z21.46778 E0.32110 F2400.00000
G1 X136.87927 Y130.46202 Z21.46829 E0.03542 F2400.00000
G1 X136.00995 Y181.82426 Z21.49293 E1.69520 F2400.00000
G1 X119.74074 Y181.54895 Z21.50073 E0.53696 F2400.00000
G1 X120.61005 Y130.18669 Z21.52536 E1.69520 F2400.00000
G1 X127.90916 Y130.30989 Z21.52886 E0.24091 F2400.00000
G1 X136.87927 Y130.46202 Z21.53316 E0.29606 F2400.00000
G1 X137.26513 Y130.08901 Z21.53342 E0.01771 F2400.00000
G1 X136.38297 Y182.21013 Z21.55842 E1.72024 F2400.00000
G1 X119.35487 Y181.92197 Z21.56658 E0.56201 F2400.00000
G1 X120.23702 Y129.80084 Z21.59158 E1.72024 F2400.00000
G1 X127.91558 Y129.93044 Z21.59526 E0.25343 F2400.00000
G1 X137.26513 Y130.08901 Z21.59974 E0.30858 F2400.00000
G1 X137.65100 Y129.71600 Z21.60000 E0.01771 F2400.00000
; Layers: 108
G0 X137.65100 Y129.71600 Z21.60000 F2400.00000
G1 X136.75600 Y182.59599 Z21.62536 E1.74529 F2400.00000
G1 X118.96900 Y182.29500 Z21.63389 E0.58705 F2400.00000
G1 X119.86300 Y129.41499 Z21.65925 E1.74529 F2400.00000
G1 X127.82900 Y129.55000 Z21.66307 E0.26292 F2400.00000
G1 X137.65100 Y129.71600 Z21.66778 E0.32417 F2400.00000
G1 X136.87926 Y130.46207 Z21.66829 E0.03542 F2400.00000
G1 X136.00995 Y181.82426 Z21.69292 E1.69520 F2400.00000
G1 X119.74072 Y181.54895 Z21.70073 E0.53696 F2400.00000
G1 X120.60906 Y130.18675 Z21.72536 E1.69520 F2400.00000
G1 X127.81616 Y130.30889 Z21.72881 E0.23787 F2400.00000
G1 X136.87926 Y130.46207 Z21.73316 E0.29913 F2400.00000
G1 X137.26513 Y130.08904 Z21.73342 E0.01771 F2400.00000
G1 X136.38297 Y182.21013 Z21.75841 E1.72024 F2400.00000
G1 X119.35486 Y181.92197 Z21.76658 E0.56201 F2400.00000
G1 X120.23603 Y129.80087 Z21.79158 E1.72024 F2400.00000
G1 X127.82258 Y129.92945 Z21.79521 E0.25039 F2400.00000
G1 X137.26513 Y130.08904 Z21.79974 E0.31165 F2400.00000
G1 X137.65100 Y129.71600 Z21.80000 E0.01771 F2400.00000
; Layers: 109
G0 X137.65100 Y129.71600 Z21.80000 F2400.00000
G1 X136.75600 Y182.59599 Z21.82536 E1.74529 F2400.00000
G1 X118.96800 Y182.29500 Z21.83389 E0.58709 F2400.00000
G1 X119.86300 Y129.41499 Z21.85925 E1.74529 F2400.00000
G1 X127.73700 Y129.54800 Z21.86302 E0.25988 F2400.00000
G1 X137.65100 Y129.71600 Z21.86778 E0.32721 F2400.00000
G1 X136.87927 Y130.46203 Z21.86829 E0.03542 F2400.00000
G1 X136.00995 Y181.82426 Z21.89293 E1.69520 F2400.00000
G1 X119.73974 Y181.54895 Z21.90073 E0.53699 F2400.00000
G1 X120.60905 Y130.18670 Z21.92536 E1.69520 F2400.00000
G1 X127.72416 Y130.30690 Z21.92877 E0.23483 F2400.00000
G1 X136.87927 Y130.46203 Z21.93316 E0.30216 F2400.00000
G1 X137.26513 Y130.08902 Z21.93342 E0.01771 F2400.00000
G1 X136.38297 Y182.21013 Z21.95841 E1.72024 F2400.00000
G1 X119.35387 Y181.92197 Z21.96658 E0.56204 F2400.00000
G1 X120.23602 Y129.80085 Z21.99158 E1.72024 F2400.00000
G1 X127.73058 Y129.92745 Z21.99517 E0.24736 F2400.00000
G1 X137.26513 Y130.08902 Z21.99974 E0.31469 F2400.00000
G1 X137.65100 Y129.71600 Z22.00000 E0.01771 F2400.00000
; Layers: 110
G0 X137.65100 Y129.71600 Z22.00000 F2400.00000
G1 X136.75600 Y182.59599 Z22.02536 E1.74529 F2400.00000
G1 X118.96800 Y182.29500 Z22.03389 E0.58709 F2400.00000
G1 X119.86300 Y129.41499 Z22.05925 E1.74529 F2400.00000
G1 X127.64400 Y129.54700 Z22.06298 E0.25681 F2400.00000
G1 X137.65100 Y129.71600 Z22.06778 E0.33028 F2400.00000
G1 X136.87926 Y130.46208 Z22.06829 E0.03542 F2400.00000
G1 X136.00995 Y181.82426 Z22.09293 E1.69519 F2400.00000
G1 X119.73974 Y181.54895 Z22.10073 E0.53699 F2400.00000
G1 X120.60905 Y130.18676 Z22.12536 E1.69520 F2400.00000
G1 X127.63115 Y130.30589 Z22.12873 E0.23176 F2400.00000
G1 X136.87926 Y130.46208 Z22.13316 E0.30523 F2400.00000
G1 X137.26513 Y130.08904 Z22.13342 E0.01771 F2400.00000
G1 X136.38297 Y182.21013 Z22.15842 E1.72024 F2400.00000
G1 X119.35387 Y181.92197 Z22.16658 E0.56204 F2400.00000
G1 X120.23602 Y129.80088 Z22.19158 E1.72024 F2400.00000
G1 X127.63757 Y129.92644 Z22.19513 E0.24429 F2400.00000
G1 X137.26513 Y130.08904 Z22.19974 E0.31775 F2400.00000
G1 X137.65100 Y129.71600 Z22.20000 E0.01771 F2400.00000
; Layers: 111
G0 X137.65100 Y129.71600 Z22.20000 F2400.00000
G1 X136.75600 Y182.59599 Z22.22536 E1.74529 F2400.00000
G1 X118.96800 Y182.29500 Z22.23389 E0.58709 F2400.00000
G1 X119.86300 Y129.41499 Z22.25925 E1.74529 F2400.00000
G1 X127.55200 Y129.54500 Z22.26294 E0.25377 F2400.00000
G1 X137.65100 Y129.71600 Z22.26778 E0.33331 F2400.00000
G1 X136.87927 Y130.46204 Z22.26829 E0.03542 F2400.00000
G1 X136.00995 Y181.82426 Z22.29292 E1.69520 F2400.00000
G1 X119.73974 Y181.54895 Z22.30073 E0.53699 F2400.00000
G1 X120.60905 Y130.18672 Z22.32536 E1.69520 F2400.00000
G1 X127.53916 Y130.30389 Z22.32868 E0.22873 F2400.00000
G1 X136.87927 Y130.46204 Z22.33316 E0.30827 F2400.00000
G1 X137.26513 Y130.08902 Z22.33342 E0.01771 F2400.00000
G1 X136.38297 Y182.21013 Z22.35841 E1.72024 F2400.00000
G1 X119.35387 Y181.92197 Z22.36658 E0.56204 F2400.00000
G1 X120.23602 Y129.80085 Z22.39158 E1.72024 F2400.00000
G1 X127.54558 Y129.92444 Z22.39508 E0.24125 F2400.00000
G1 X137.26513 Y130.08902 Z22.39974 E0.32079 F2400.00000
G1 X137.65100 Y129.71600 Z22.40000 E0.01771 F2400.00000
; Layers: 112
G0 X137.65100 Y129.71600 Z22.40000 F2400.00000
G1 X136.75600 Y182.59599 Z22.42536 E1.74529 F2400.00000
G1 X118.96800 Y182.29500 Z22.43389 E0.58709 F2400.00000
G1 X119.86300 Y129.41499 Z22.45925 E1.74529 F2400.00000
G1 X127.45900 Y129.54300 Z22.46289 E0.25070 F2400.00000
G1 X137.65100 Y129.71600 Z22.46778 E0.33638 F2400.00000
G1 X136.87927 Y130.46201 Z22.46829 E0.03542 F2400.00000
G1 X136.00995 Y181.82426 Z22.49293 E1.69520 F2400.00000
G1 X119.73974 Y181.54895 Z22.50073 E0.53699 F2400.00000
G1 X120.60905 Y130.18667 Z22.52536 E1.69520 F2400.00000
G1 X127.44616 Y130.30189 Z22.52864 E0.22566 F2400.00000
G1 X136.87927 Y130.46201 Z22.53316 E0.31134 F2400.00000
G1 X137.26513 Y130.08901 Z22.53342 E0.01771 F2400.00000
G1 X136.38297 Y182.21013 Z22.55841 E1.72024 F2400.00000
G1 X119.35387 Y181.92197 Z22.56658 E0.56204 F2400.00000
G1 X120.23602 Y129.80083 Z22.59158 E1.72024 F2400.00000
G1 X127.45258 Y129.92245 Z22.59504 E0.23818 F2400.00000
G1 X137.26513 Y130.08901 Z22.59974 E0.32386 F2400.00000
G1 X137.65100 Y129.71600 Z22.60000 E0.01771 F2400.00000
; Layers: 113
G0 X137.65100 Y129.71600 Z22.60000 F2400.00000
G1 X136.75600 Y182.59599 Z22.62536 E1.74529 F2400.00000
G1 X118.96800 Y182.29500 Z22.63389 E0.58709 F2400.00000
G1 X119.86300 Y129.41499 Z22.65925 E1.74529 F2400.00000
G1 X127.36600 Y129.54201 Z22.66285 E0.24763 F2400.00000
G1 X137.65100 Y129.71600 Z22.66778 E0.33945 F2400.00000
G1 X136.87927 Y130.46206 Z22.66829 E0.03542 F2400.00000
G1 X136.00995 Y181.82426 Z22.69292 E1.69520 F2400.00000
G1 X119.73974 Y181.54895 Z22.70073 E0.53699 F2400.00000
G1 X120.60905 Y130.18673 Z22.72536 E1.69520 F2400.00000
G1 X127.35315 Y130.30090 Z22.72859 E0.22259 F2400.00000
G1 X136.87927 Y130.46206 Z22.73316 E0.31441 F2400.00000
G1 X137.26513 Y130.08903 Z22.73342 E0.01771 F2400.00000
G1 X136.38297 Y182.21013 Z22.75841 E1.72024 F2400.00000
G1 X119.35387 Y181.92197 Z22.76658 E0.56204 F2400.00000
G1 X120.23602 Y129.80086 Z22.79158 E1.72024 F2400.00000
G1 X127.35958 Y129.92145 Z22.79499 E0.23511 F2400.00000
G1 X137.26513 Y130.08903 Z22.79974 E0.32693 F2400.00000
G1 X137.65100 Y129.71600 Z22.80000 E0.01771 F2400.00000
; Layers: 114
G0 X137.65100 Y129.71600 Z22.80000 F2400.00000
G1 X136.75600 Y182.59599 Z22.82536 E1.74529 F2400.00000
G1 X118.96800 Y182.29500 Z22.83389 E0.58709 F2400.00000
G1 X119.86300 Y129.41499 Z22.85925 E1.74529 F2400.00000
G1 X127.27400 Y129.53999 Z22.86280 E0.24460 F2400.00000
G1 X137.65100 Y129.71600 Z22.86778 E0.34249 F2400.00000
G1 X136.87927 Y130.46202 Z22.86829 E0.03542 F2400.00000
G1 X136.00995 Y181.82426 Z22.89293 E1.69520 F2400.00000
G1 X119.73974 Y181.54895 Z22.90073 E0.53699 F2400.00000
G1 X120.60905 Y130.18668 Z22.92536 E1.69520 F2400.00000
G1 X127.26117 Y130.29888 Z22.92855 E0.21955 F2400.00000
G1 X136.87927 Y130.46202 Z22.93316 E0.31744 F2400.00000
G1 X137.26513 Y130.08901 Z22.93342 E0.01771 F2400.00000
G1 X136.38297 Y182.21013 Z22.95841 E1.72024 F2400.00000
G1 X119.35387 Y181.92197 Z22.96658 E0.56204 F2400.00000
G1 X120.23602 Y129.80084 Z22.99158 E1.72024 F2400.00000
G1 X127.26758 Y129.91944 Z22.99495 E0.23207 F2400.00000
G1 X137.26513 Y130.08901 Z22.99974 E0.32997 F2400.00000
G1 X137.65100 Y129.71600 Z23.00000 E0.01771 F2400.00000
; Layers: 115
G0 X137.65100 Y129.71600 Z23.00000 F2400.00000
G1 X136.75600 Y182.59599 Z23.02536 E1.74529 F2400.00000
G1 X118.96800 Y182.29401 Z23.03389 E0.58709 F2400.00000
G1 X119.86300 Y129.41499 Z23.05925 E1.74526 F2400.00000
G1 X127.18100 Y129.53900 Z23.06276 E0.24153 F2400.00000
G1 X137.65100 Y129.71600 Z23.06778 E0.34556 F2400.00000
G1 X136.87927 Y130.46207 Z23.06829 E0.03542 F2400.00000
G1 X136.00995 Y181.82422 Z23.09293 E1.69519 F2400.00000
G1 X119.73974 Y181.54800 Z23.10073 E0.53699 F2400.00000
G1 X120.60905 Y130.18674 Z23.12536 E1.69516 F2400.00000
G1 X127.16816 Y130.29789 Z23.12851 E0.21648 F2400.00000
G1 X136.87927 Y130.46207 Z23.13316 E0.32051 F2400.00000
G1 X137.26513 Y130.08903 Z23.13342 E0.01771 F2400.00000
G1 X136.38297 Y182.21011 Z23.15842 E1.72024 F2400.00000
G1 X119.35387 Y181.92100 Z23.16658 E0.56204 F2400.00000
G1 X120.23602 Y129.80087 Z23.19158 E1.72021 F2400.00000
G1 X127.17458 Y129.91845 Z23.19490 E0.22901 F2400.00000
G1 X137.26513 Y130.08903 Z23.19974 E0.33304 F2400.00000
G1 X137.65100 Y129.71600 Z23.20000 E0.01771 F2400.00000
G1 X137.64999 Y129.71600 Z23.20000 E0.00003 F2400.00000
; Layers: 116
G0 X137.64999 Y129.71600 Z23.20000 F2400.00000
G1 X136.75600 Y182.59599 Z23.22536 E1.74529 F2400.00000
G1 X118.96800 Y182.29401 Z23.23389 E0.58709 F2400.00000
G1 X119.86300 Y129.41499 Z23.25925 E1.74526 F2400.00000
G1 X127.08900 Y129.53700 Z23.26271 E0.23849 F2400.00000
G1 X137.64999 Y129.71600 Z23.26778 E0.34856 F2400.00000
G1 X136.87827 Y130.46203 Z23.26829 E0.03542 F2400.00000
G1 X136.00994 Y181.82422 Z23.29293 E1.69519 F2400.00000
G1 X119.73974 Y181.54800 Z23.30073 E0.53699 F2400.00000
G1 X120.60905 Y130.18670 Z23.32536 E1.69517 F2400.00000
G1 X127.07616 Y130.29589 Z23.32846 E0.21345 F2400.00000
G1 X136.87827 Y130.46203 Z23.33316 E0.32352 F2400.00000
G1 X137.26413 Y130.08902 Z23.33342 E0.01771 F2400.00000
G1 X136.38297 Y182.21011 Z23.35841 E1.72024 F2400.00000
G1 X119.35387 Y181.92100 Z23.36658 E0.56204 F2400.00000
G1 X120.23602 Y129.80085 Z23.39158 E1.72021 F2400.00000
G1 X127.08258 Y129.91645 Z23.39486 E0.22597 F2400.00000
G1 X137.26413 Y130.08902 Z23.39974 E0.33604 F2400.00000
G1 X137.64999 Y129.71600 Z23.40000 E0.01771 F2400.00000
; Layers: 117
G0 X137.64999 Y129.71600 Z23.40000 F2400.00000
G1 X136.75500 Y182.59599 Z23.42536 E1.74529 F2400.00000
G1 X118.96800 Y182.29401 Z23.43389 E0.58706 F2400.00000
G1 X119.86300 Y129.41499 Z23.45925 E1.74526 F2400.00000
G1 X126.99600 Y129.53600 Z23.46267 E0.23542 F2400.00000
G1 X137.64999 Y129.71600 Z23.46778 E0.35163 F2400.00000
G1 X136.87826 Y130.46207 Z23.46829 E0.03542 F2400.00000
G1 X136.00896 Y181.82422 Z23.49293 E1.69519 F2400.00000
G1 X119.73974 Y181.54800 Z23.50073 E0.53696 F2400.00000
G1 X120.60905 Y130.18676 Z23.52536 E1.69516 F2400.00000
G1 X126.98315 Y130.29489 Z23.52842 E0.21038 F2400.00000
G1 X136.87826 Y130.46207 Z23.53316 E0.32659 F2400.00000
G1 X137.26413 Y130.08904 Z23.53342 E0.01771 F2400.00000
G1 X136.38198 Y182.21011 Z23.55842 E1.72024 F2400.00000
G1 X119.35387 Y181.92100 Z23.56658 E0.56201 F2400.00000
G1 X120.23602 Y129.80088 Z23.59158 E1.72021 F2400.00000
G1 X126.98958 Y129.91544 Z23.59482 E0.22290 F2400.00000
G1 X137.26413 Y130.08904 Z23.59974 E0.33911 F2400.00000
G1 X137.64999 Y129.71600 Z23.60000 E0.01771 F2400.00000
; Layers: 118
G0 X137.64999 Y129.71600 Z23.60000 F2400.00000
G1 X136.75500 Y182.59599 Z23.62536 E1.74529 F2400.00000
G1 X118.96800 Y182.29401 Z23.63389 E0.58706 F2400.00000
G1 X119.86200 Y129.41499 Z23.65925 E1.74526 F2400.00000
G1 X126.90300 Y129.53400 Z23.66262 E0.23239 F2400.00000
G1 X137.64999 Y129.71600 Z23.66778 E0.35470 F2400.00000
G1 X136.87826 Y130.46204 Z23.66829 E0.03542 F2400.00000
G1 X136.00896 Y181.82422 Z23.69292 E1.69519 F2400.00000
G1 X119.73972 Y181.54800 Z23.70073 E0.53696 F2400.00000
G1 X120.60806 Y130.18671 Z23.72536 E1.69516 F2400.00000
G1 X126.89016 Y130.29289 Z23.72837 E0.20734 F2400.00000
G1 X136.87826 Y130.46204 Z23.73316 E0.32965 F2400.00000
G1 X137.26413 Y130.08902 Z23.73342 E0.01771 F2400.00000
G1 X136.38198 Y182.21011 Z23.75841 E1.72024 F2400.00000
G1 X119.35386 Y181.92100 Z23.76658 E0.56201 F2400.00000
G1 X120.23503 Y129.80085 Z23.79158 E1.72021 F2400.00000
G1 X126.89658 Y129.91344 Z23.79477 E0.21986 F2400.00000
G1 X137.26413 Y130.08902 Z23.79974 E0.34218 F2400.00000
G1 X137.64999 Y129.71600 Z23.80000 E0.01771 F2400.00000
; Layers: 119
G0 X137.64999 Y129.71600 Z23.80000 F2400.00000
G1 X136.75500 Y182.59599 Z23.82536 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z23.83389 E0.58709 F2400.00000
G1 X119.86200 Y129.41499 Z23.85925 E1.74526 F2400.00000
G1 X126.81100 Y129.53300 Z23.86258 E0.22935 F2400.00000
G1 X137.64999 Y129.71600 Z23.86778 E0.35774 F2400.00000
G1 X136.87826 Y130.46208 Z23.86829 E0.03542 F2400.00000
G1 X136.00896 Y181.82422 Z23.89293 E1.69519 F2400.00000
G1 X119.73874 Y181.54800 Z23.90073 E0.53699 F2400.00000
G1 X120.60805 Y130.18677 Z23.92536 E1.69516 F2400.00000
G1 X126.79815 Y130.29190 Z23.92833 E0.20430 F2400.00000
G1 X136.87826 Y130.46208 Z23.93316 E0.33269 F2400.00000
G1 X137.26413 Y130.08904 Z23.93342 E0.01771 F2400.00000
G1 X136.38198 Y182.21011 Z23.95841 E1.72024 F2400.00000
G1 X119.35287 Y181.92100 Z23.96658 E0.56204 F2400.00000
G1 X120.23502 Y129.80088 Z23.99158 E1.72021 F2400.00000
G1 X126.80457 Y129.91245 Z23.99473 E0.21683 F2400.00000
G1 X137.26413 Y130.08904 Z23.99974 E0.34521 F2400.00000
G1 X137.64999 Y129.71600 Z24.00000 E0.01771 F2400.00000
; Layers: 120
G0 X137.64999 Y129.71600 Z24.00000 F2400.00000
G1 X136.75500 Y182.59599 Z24.02536 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z24.03389 E0.58709 F2400.00000
G1 X119.86200 Y129.41499 Z24.05925 E1.74526 F2400.00000
G1 X126.71800 Y129.53101 Z24.06254 E0.22628 F2400.00000
G1 X137.64999 Y129.71600 Z24.06778 E0.36081 F2400.00000
G1 X136.87826 Y130.46205 Z24.06829 E0.03542 F2400.00000
G1 X136.00896 Y181.82422 Z24.09293 E1.69519 F2400.00000
G1 X119.73874 Y181.54800 Z24.10073 E0.53699 F2400.00000
G1 X120.60805 Y130.18673 Z24.12536 E1.69516 F2400.00000
G1 X126.70516 Y130.28990 Z24.12828 E0.20123 F2400.00000
G1 X136.87826 Y130.46205 Z24.13316 E0.33576 F2400.00000
G1 X137.26413 Y130.08903 Z24.13342 E0.01771 F2400.00000
G1 X136.38198 Y182.21011 Z24.15842 E1.72024 F2400.00000
G1 X119.35287 Y181.92100 Z24.16658 E0.56204 F2400.00000
G1 X120.23502 Y129.80086 Z24.19158 E1.72021 F2400.00000
G1 X126.71158 Y129.91045 Z24.19468 E0.21376 F2400.00000
G1 X137.26413 Y130.08903 Z24.19974 E0.34828 F2400.00000
G1 X137.64999 Y129.71600 Z24.20000 E0.01771 F2400.00000
; Layers: 121
G0 X137.64999 Y129.71600 Z24.20000 F2400.00000
G1 X136.75500 Y182.59599 Z24.22536 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z24.23389 E0.58709 F2400.00000
G1 X119.86200 Y129.41499 Z24.25925 E1.74526 F2400.00000
G1 X126.62500 Y129.52901 Z24.26249 E0.22321 F2400.00000
G1 X137.64999 Y129.71600 Z24.26778 E0.36388 F2400.00000
G1 X136.87826 Y130.46202 Z24.26829 E0.03542 F2400.00000
G1 X136.00896 Y181.82422 Z24.29293 E1.69520 F2400.00000
G1 X119.73874 Y181.54800 Z24.30073 E0.53699 F2400.00000
G1 X120.60805 Y130.18668 Z24.32536 E1.69517 F2400.00000
G1 X126.61217 Y130.28790 Z24.32824 E0.19816 F2400.00000
G1 X136.87826 Y130.46202 Z24.33316 E0.33883 F2400.00000
G1 X137.26413 Y130.08901 Z24.33342 E0.01771 F2400.00000
G1 X136.38198 Y182.21011 Z24.35841 E1.72024 F2400.00000
G1 X119.35287 Y181.92100 Z24.36658 E0.56204 F2400.00000
G1 X120.23502 Y129.80084 Z24.39158 E1.72021 F2400.00000
G1 X126.61858 Y129.90845 Z24.39464 E0.21069 F2400.00000
G1 X137.26413 Y130.08901 Z24.39974 E0.35135 F2400.00000
G1 X137.64999 Y129.71600 Z24.40000 E0.01771 F2400.00000
; Layers: 122
G0 X137.64999 Y129.71600 Z24.40000 F2400.00000
G1 X136.75500 Y182.59599 Z24.42536 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z24.43389 E0.58709 F2400.00000
G1 X119.86200 Y129.41499 Z24.45925 E1.74526 F2400.00000
G1 X126.53300 Y129.52800 Z24.46245 E0.22017 F2400.00000
G1 X137.64999 Y129.71600 Z24.46778 E0.36691 F2400.00000
G1 X136.87826 Y130.46206 Z24.46829 E0.03542 F2400.00000
G1 X136.00896 Y181.82422 Z24.49293 E1.69519 F2400.00000
G1 X119.73874 Y181.54800 Z24.50073 E0.53699 F2400.00000
G1 X120.60805 Y130.18674 Z24.52536 E1.69516 F2400.00000
G1 X126.52015 Y130.28689 Z24.52819 E0.19513 F2400.00000
G1 X136.87826 Y130.46206 Z24.53316 E0.34187 F2400.00000
G1 X137.26413 Y130.08903 Z24.53342 E0.01771 F2400.00000
G1 X136.38198 Y182.21011 Z24.55841 E1.72024 F2400.00000
G1 X119.35287 Y181.92100 Z24.56658 E0.56204 F2400.00000
G1 X120.23502 Y129.80087 Z24.59158 E1.72021 F2400.00000
G1 X126.52657 Y129.90745 Z24.59459 E0.20765 F2400.00000
G1 X137.26413 Y130.08903 Z24.59974 E0.35439 F2400.00000
G1 X137.64999 Y129.71600 Z24.60000 E0.01771 F2400.00000
; Layers: 123
G0 X137.64999 Y129.71600 Z24.60000 F2400.00000
G1 X136.75500 Y182.59599 Z24.62536 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z24.63389 E0.58709 F2400.00000
G1 X119.86200 Y129.41499 Z24.65925 E1.74526 F2400.00000
G1 X126.44000 Y129.52600 Z24.66240 E0.21711 F2400.00000
G1 X137.64999 Y129.71600 Z24.66778 E0.36998 F2400.00000
G1 X136.87826 Y130.46203 Z24.66829 E0.03542 F2400.00000
G1 X136.00896 Y181.82422 Z24.69292 E1.69520 F2400.00000
G1 X119.73874 Y181.54800 Z24.70073 E0.53699 F2400.00000
G1 X120.60805 Y130.18669 Z24.72536 E1.69517 F2400.00000
G1 X126.42717 Y130.28489 Z24.72815 E0.19206 F2400.00000
G1 X136.87826 Y130.46203 Z24.73316 E0.34494 F2400.00000
G1 X137.26413 Y130.08902 Z24.73342 E0.01771 F2400.00000
G1 X136.38198 Y182.21011 Z24.75841 E1.72024 F2400.00000
G1 X119.35287 Y181.92100 Z24.76658 E0.56204 F2400.00000
G1 X120.23502 Y129.80084 Z24.79158 E1.72021 F2400.00000
G1 X126.43359 Y129.90545 Z24.79455 E0.20458 F2400.00000
G1 X137.26413 Y130.08902 Z24.79974 E0.35746 F2400.00000
G1 X137.64999 Y129.71600 Z24.80000 E0.01771 F2400.00000
; Layers: 124
G0 X137.64999 Y129.71600 Z24.80000 F2400.00000
G1 X136.75500 Y182.59599 Z24.82536 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z24.83389 E0.58709 F2400.00000
G1 X119.86200 Y129.41499 Z24.85925 E1.74526 F2400.00000
G1 X126.34800 Y129.52499 Z24.86236 E0.21407 F2400.00000
G1 X137.64999 Y129.71600 Z24.86778 E0.37302 F2400.00000
G1 X136.87826 Y130.46207 Z24.86829 E0.03542 F2400.00000
G1 X136.00896 Y181.82422 Z24.89293 E1.69519 F2400.00000
G1 X119.73874 Y181.54800 Z24.90073 E0.53699 F2400.00000
G1 X120.60805 Y130.18676 Z24.92536 E1.69516 F2400.00000
G1 X126.33515 Y130.28389 Z24.92811 E0.18902 F2400.00000
G1 X136.87826 Y130.46207 Z24.93316 E0.34797 F2400.00000
G1 X137.26413 Y130.08904 Z24.93342 E0.01771 F2400.00000
G1 X136.38198 Y182.21011 Z24.95841 E1.72024 F2400.00000
G1 X119.35287 Y181.92100 Z24.96658 E0.56204 F2400.00000
G1 X120.23502 Y129.80087 Z24.99158 E1.72021 F2400.00000
G1 X126.34158 Y129.90444 Z24.99450 E0.20155 F2400.00000
G1 X137.26413 Y130.08904 Z24.99974 E0.36050 F2400.00000
G1 X137.64999 Y129.71600 Z25.00000 E0.01771 F2400.00000
; Layers: 125
G0 X137.64999 Y129.71600 Z25.00000 F2400.00000
G1 X136.75500 Y182.59599 Z25.02536 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z25.03389 E0.58709 F2400.00000
G1 X119.86200 Y129.41499 Z25.05925 E1.74526 F2400.00000
G1 X126.25500 Y129.52299 Z25.06232 E0.21100 F2400.00000
G1 X137.64999 Y129.71600 Z25.06778 E0.37609 F2400.00000
G1 X136.87826 Y130.46204 Z25.06829 E0.03542 F2400.00000
G1 X136.00896 Y181.82422 Z25.09293 E1.69519 F2400.00000
G1 X119.73874 Y181.54800 Z25.10073 E0.53699 F2400.00000
G1 X120.60805 Y130.18671 Z25.12536 E1.69517 F2400.00000
G1 X126.24216 Y130.28189 Z25.12806 E0.18595 F2400.00000
G1 X136.87826 Y130.46204 Z25.13316 E0.35104 F2400.00000
G1 X137.26413 Y130.08902 Z25.13342 E0.01771 F2400.00000
G1 X136.38198 Y182.21011 Z25.15842 E1.72024 F2400.00000
G1 X119.35287 Y181.92100 Z25.16658 E0.56204 F2400.00000
G1 X120.23502 Y129.80085 Z25.19158 E1.72021 F2400.00000
G1 X126.24858 Y129.90244 Z25.19446 E0.19848 F2400.00000
G1 X137.26413 Y130.08902 Z25.19974 E0.36357 F2400.00000
G1 X137.64999 Y129.71600 Z25.20000 E0.01771 F2400.00000
G1 X137.64900 Y129.71600 Z25.20000 E0.00003 F2400.00000
; Layers: 126
G0 X137.64900 Y129.71600 Z25.20000 F2400.00000
G1 X136.75500 Y182.59599 Z25.22536 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z25.23389 E0.58709 F2400.00000
G1 X119.86200 Y129.41499 Z25.25925 E1.74526 F2400.00000
G1 X126.16200 Y129.52200 Z25.26227 E0.20793 F2400.00000
G1 X137.64900 Y129.71600 Z25.26778 E0.37913 F2400.00000
G1 X136.87728 Y130.46208 Z25.26829 E0.03542 F2400.00000
G1 X136.00894 Y181.82422 Z25.29293 E1.69519 F2400.00000
G1 X119.73874 Y181.54800 Z25.30073 E0.53699 F2400.00000
G1 X120.60805 Y130.18677 Z25.32536 E1.69516 F2400.00000
G1 X126.14915 Y130.28089 Z25.32802 E0.18288 F2400.00000
G1 X136.87728 Y130.46208 Z25.33316 E0.35408 F2400.00000
G1 X137.26314 Y130.08904 Z25.33342 E0.01771 F2400.00000
G1 X136.38197 Y182.21011 Z25.35841 E1.72024 F2400.00000
G1 X119.35287 Y181.92100 Z25.36658 E0.56204 F2400.00000
G1 X120.23502 Y129.80088 Z25.39158 E1.72021 F2400.00000
G1 X126.15558 Y129.90145 Z25.39442 E0.19541 F2400.00000
G1 X137.26314 Y130.08904 Z25.39974 E0.36660 F2400.00000
G1 X137.64900 Y129.71600 Z25.40000 E0.01771 F2400.00000
; Layers: 127
G0 X137.64900 Y129.71600 Z25.40000 F2400.00000
G1 X136.75400 Y182.59599 Z25.42536 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z25.43389 E0.58706 F2400.00000
G1 X119.86200 Y129.41499 Z25.45925 E1.74526 F2400.00000
G1 X126.07000 Y129.52000 Z25.46223 E0.20489 F2400.00000
G1 X137.64900 Y129.71600 Z25.46778 E0.38216 F2400.00000
G1 X136.87727 Y130.46205 Z25.46829 E0.03542 F2400.00000
G1 X136.00795 Y181.82422 Z25.49293 E1.69519 F2400.00000
G1 X119.73874 Y181.54800 Z25.50073 E0.53696 F2400.00000
G1 X120.60805 Y130.18672 Z25.52536 E1.69517 F2400.00000
G1 X126.05716 Y130.27890 Z25.52797 E0.17985 F2400.00000
G1 X136.87727 Y130.46205 Z25.53316 E0.35711 F2400.00000
G1 X137.26313 Y130.08903 Z25.53342 E0.01771 F2400.00000
G1 X136.38097 Y182.21011 Z25.55842 E1.72024 F2400.00000
G1 X119.35287 Y181.92100 Z25.56658 E0.56201 F2400.00000
G1 X120.23502 Y129.80086 Z25.59158 E1.72021 F2400.00000
G1 X126.06358 Y129.89945 Z25.59437 E0.19237 F2400.00000
G1 X137.26313 Y130.08903 Z25.59974 E0.36964 F2400.00000
G1 X137.64900 Y129.71600 Z25.60000 E0.01771 F2400.00000
; Layers: 128
G0 X137.64900 Y129.71600 Z25.60000 F2400.00000
G1 X136.75400 Y182.59599 Z25.62536 E1.74529 F2400.00000
G1 X118.96700 Y182.29401 Z25.63389 E0.58706 F2400.00000
G1 X119.86100 Y129.41499 Z25.65925 E1.74526 F2400.00000
G1 X125.97700 Y129.51801 Z25.66218 E0.20186 F2400.00000
G1 X137.64900 Y129.71600 Z25.66778 E0.38523 F2400.00000
G1 X136.87727 Y130.46202 Z25.66829 E0.03542 F2400.00000
G1 X136.00795 Y181.82422 Z25.69292 E1.69520 F2400.00000
G1 X119.73872 Y181.54800 Z25.70073 E0.53696 F2400.00000
G1 X120.60706 Y130.18667 Z25.72536 E1.69517 F2400.00000
G1 X125.96417 Y130.27690 Z25.72793 E0.17681 F2400.00000
G1 X136.87727 Y130.46202 Z25.73316 E0.36018 F2400.00000
G1 X137.26313 Y130.08901 Z25.73342 E0.01771 F2400.00000
G1 X136.38097 Y182.21011 Z25.75841 E1.72024 F2400.00000
G1 X119.35286 Y181.92100 Z25.76658 E0.56201 F2400.00000
G1 X120.23403 Y129.80083 Z25.79158 E1.72021 F2400.00000
G1 X125.97058 Y129.89745 Z25.79433 E0.18933 F2400.00000
G1 X137.26313 Y130.08901 Z25.79974 E0.37271 F2400.00000
G1 X137.64900 Y129.71600 Z25.80000 E0.01771 F2400.00000
; Layers: 129
G0 X137.64900 Y129.71600 Z25.80000 F2400.00000
G1 X136.75400 Y182.59599 Z25.82536 E1.74529 F2400.00000
G1 X118.96600 Y182.29401 Z25.83389 E0.58709 F2400.00000
G1 X119.86100 Y129.41499 Z25.85925 E1.74526 F2400.00000
G1 X125.88500 Y129.51700 Z25.86214 E0.19882 F2400.00000
G1 X137.64900 Y129.71600 Z25.86778 E0.38827 F2400.00000
G1 X136.87727 Y130.46206 Z25.86829 E0.03542 F2400.00000
G1 X136.00795 Y181.82422 Z25.89293 E1.69519 F2400.00000
G1 X119.73774 Y181.54800 Z25.90073 E0.53699 F2400.00000
G1 X120.60705 Y130.18673 Z25.92536 E1.69516 F2400.00000
G1 X125.87216 Y130.27589 Z25.92788 E0.17377 F2400.00000
G1 X136.87727 Y130.46206 Z25.93316 E0.36322 F2400.00000
G1 X137.26313 Y130.08903 Z25.93342 E0.01771 F2400.00000
G1 X136.38097 Y182.21011 Z25.95841 E1.72024 F2400.00000
G1 X119.35187 Y181.92100 Z25.96658 E0.56204 F2400.00000
G1 X120.23402 Y129.80086 Z25.99158 E1.72021 F2400.00000
G1 X125.87858 Y129.89644 Z25.99428 E0.18630 F2400.00000
G1 X137.26313 Y130.08903 Z25.99974 E0.37574 F2400.00000
G1 X137.64900 Y129.71600 Z26.00000 E0.01771 F2400.00000
; Layers: 130
G0 X137.64900 Y129.71600 Z26.00000 F2400.00000
G1 X136.75400 Y182.59599 Z26.02536 E1.74529 F2400.00000
G1 X118.96600 Y182.29401 Z26.03389 E0.58709 F2400.00000
G1 X119.86100 Y129.41499 Z26.05925 E1.74526 F2400.00000
G1 X125.79200 Y129.51500 Z26.06209 E0.19575 F2400.00000
G1 X137.64900 Y129.71600 Z26.06778 E0.39134 F2400.00000
G1 X136.87727 Y130.46203 Z26.06829 E0.03542 F2400.00000
G1 X136.00795 Y181.82422 Z26.09293 E1.69520 F2400.00000
G1 X119.73774 Y181.54800 Z26.10073 E0.53699 F2400.00000
G1 X120.60705 Y130.18668 Z26.12536 E1.69517 F2400.00000
G1 X125.77917 Y130.27389 Z26.12784 E0.17070 F2400.00000
G1 X136.87727 Y130.46203 Z26.13316 E0.36629 F2400.00000
G1 X137.26313 Y130.08902 Z26.13342 E0.01771 F2400.00000
G1 X136.38097 Y182.21011 Z26.15842 E1.72024 F2400.00000
G1 X119.35187 Y181.92100 Z26.16658 E0.56204 F2400.00000
G1 X120.23402 Y129.80084 Z26.19158 E1.72021 F2400.00000
G1 X125.78558 Y129.89445 Z26.19424 E0.18323 F2400.00000
G1 X137.26313 Y130.08902 Z26.19974 E0.37881 F2400.00000
G1 X137.64900 Y129.71600 Z26.20000 E0.01771 F2400.00000
; Layers: 131
G0 X137.64900 Y129.71600 Z26.20000 F2400.00000
G1 X136.75400 Y182.59599 Z26.22536 E1.74529 F2400.00000
G1 X118.96600 Y182.29401 Z26.23389 E0.58709 F2400.00000
G1 X119.86100 Y129.41499 Z26.25925 E1.74526 F2400.00000
G1 X125.69900 Y129.51401 Z26.26205 E0.19268 F2400.00000
G1 X137.64900 Y129.71600 Z26.26778 E0.39441 F2400.00000
G1 X136.87727 Y130.46207 Z26.26829 E0.03542 F2400.00000
G1 X136.00795 Y181.82422 Z26.29293 E1.69519 F2400.00000
G1 X119.73774 Y181.54800 Z26.30073 E0.53699 F2400.00000
G1 X120.60705 Y130.18676 Z26.32536 E1.69516 F2400.00000
G1 X125.68615 Y130.27290 Z26.32779 E0.16763 F2400.00000
G1 X136.87727 Y130.46207 Z26.33316 E0.36936 F2400.00000
G1 X137.26313 Y130.08904 Z26.33342 E0.01771 F2400.00000
G1 X136.38097 Y182.21011 Z26.35841 E1.72024 F2400.00000
G1 X119.35187 Y181.92100 Z26.36658 E0.56204 F2400.00000
G1 X120.23402 Y129.80087 Z26.39158 E1.72021 F2400.00000
G1 X125.69257 Y129.89345 Z26.39419 E0.18016 F2400.00000
G1 X137.26313 Y130.08904 Z26.39974 E0.38188 F2400.00000
G1 X137.64900 Y129.71600 Z26.40000 E0.01771 F2400.00000
; Layers: 132
G0 X137.64900 Y129.71600 Z26.40000 F2400.00000
G1 X136.75400 Y182.59599 Z26.42536 E1.74529 F2400.00000
G1 X118.96600 Y182.29401 Z26.43389 E0.58709 F2400.00000
G1 X119.86100 Y129.41499 Z26.45925 E1.74526 F2400.00000
G1 X125.60700 Y129.51199 Z26.46200 E0.18965 F2400.00000
G1 X137.64900 Y129.71600 Z26.46778 E0.39744 F2400.00000
G1 X136.87727 Y130.46204 Z26.46829 E0.03542 F2400.00000
G1 X136.00795 Y181.82422 Z26.49293 E1.69519 F2400.00000
G1 X119.73774 Y181.54800 Z26.50073 E0.53699 F2400.00000
G1 X120.60705 Y130.18670 Z26.52536 E1.69517 F2400.00000
G1 X125.59417 Y130.27088 Z26.52775 E0.16460 F2400.00000
G1 X136.87727 Y130.46204 Z26.53316 E0.37240 F2400.00000
G1 X137.26313 Y130.08902 Z26.53342 E0.01771 F2400.00000
G1 X136.38097 Y182.21011 Z26.55841 E1.72024 F2400.00000
G1 X119.35187 Y181.92100 Z26.56658 E0.56204 F2400.00000
G1 X120.23402 Y129.80084 Z26.59158 E1.72021 F2400.00000
G1 X125.60059 Y129.89144 Z26.59415 E0.17712 F2400.00000
G1 X137.26313 Y130.08902 Z26.59974 E0.38492 F2400.00000
G1 X137.64900 Y129.71600 Z26.60000 E0.01771 F2400.00000
; Layers: 133
G0 X137.64900 Y129.71600 Z26.60000 F2400.00000
G1 X136.75400 Y182.59599 Z26.62536 E1.74529 F2400.00000
G1 X118.96600 Y182.29401 Z26.63389 E0.58709 F2400.00000
G1 X119.86100 Y129.41499 Z26.65925 E1.74526 F2400.00000
G1 X125.51400 Y129.51100 Z26.66196 E0.18658 F2400.00000
G1 X137.64900 Y129.71600 Z26.66778 E0.40051 F2400.00000
G1 X136.87727 Y130.46207 Z26.66829 E0.03542 F2400.00000
G1 X136.00795 Y181.82422 Z26.69292 E1.69519 F2400.00000
G1 X119.73774 Y181.54800 Z26.70073 E0.53699 F2400.00000
G1 X120.60705 Y130.18677 Z26.72536 E1.69516 F2400.00000
G1 X125.50115 Y130.26989 Z26.72771 E0.16153 F2400.00000
G1 X136.87727 Y130.46207 Z26.73316 E0.37547 F2400.00000
G1 X137.26313 Y130.08904 Z26.73342 E0.01771 F2400.00000
G1 X136.38097 Y182.21011 Z26.75841 E1.72024 F2400.00000
G1 X119.35187 Y181.92100 Z26.76658 E0.56204 F2400.00000
G1 X120.23402 Y129.80088 Z26.79158 E1.72021 F2400.00000
G1 X125.50757 Y129.89045 Z26.79410 E0.17405 F2400.00000
G1 X137.26313 Y130.08904 Z26.79974 E0.38799 F2400.00000
G1 X137.64900 Y129.71600 Z26.80000 E0.01771 F2400.00000
; Layers: 134
G0 X137.64900 Y129.71600 Z26.80000 F2400.00000
G1 X136.75400 Y182.59599 Z26.82536 E1.74529 F2400.00000
G1 X118.96600 Y182.29401 Z26.83389 E0.58709 F2400.00000
G1 X119.86100 Y129.41499 Z26.85925 E1.74526 F2400.00000
G1 X125.42100 Y129.50900 Z26.86192 E0.18351 F2400.00000
G1 X137.64900 Y129.71600 Z26.86778 E0.40358 F2400.00000
G1 X136.87727 Y130.46205 Z26.86829 E0.03542 F2400.00000
G1 X136.00795 Y181.82422 Z26.89293 E1.69519 F2400.00000
G1 X119.73774 Y181.54800 Z26.90073 E0.53699 F2400.00000
G1 X120.60705 Y130.18672 Z26.92536 E1.69517 F2400.00000
G1 X125.40816 Y130.26789 Z26.92766 E0.15846 F2400.00000
G1 X136.87727 Y130.46205 Z26.93316 E0.37853 F2400.00000
G1 X137.26313 Y130.08903 Z26.93342 E0.01771 F2400.00000
G1 X136.38097 Y182.21011 Z26.95841 E1.72024 F2400.00000
G1 X119.35187 Y181.92100 Z26.96658 E0.56204 F2400.00000
G1 X120.23402 Y129.80085 Z26.99158 E1.72021 F2400.00000
G1 X125.41458 Y129.88845 Z26.99406 E0.17098 F2400.00000
G1 X137.26313 Y130.08903 Z26.99974 E0.39106 F2400.00000
G1 X137.64900 Y129.71600 Z27.00000 E0.01771 F2400.00000
; Layers: 135
G0 X137.64900 Y129.71600 Z27.00000 F2400.00000
G1 X136.75400 Y182.59500 Z27.02536 E1.74526 F2400.00000
G1 X118.96600 Y182.29401 Z27.03389 E0.58709 F2400.00000
G1 X119.86100 Y129.41499 Z27.05925 E1.74526 F2400.00000
G1 X125.32900 Y129.50700 Z27.06187 E0.18047 F2400.00000
G1 X137.64900 Y129.71600 Z27.06778 E0.40662 F2400.00000
G1 X136.87727 Y130.46202 Z27.06829 E0.03542 F2400.00000
G1 X136.00795 Y181.82327 Z27.09293 E1.69516 F2400.00000
G1 X119.73774 Y181.54796 Z27.10073 E0.53699 F2400.00000
G1 X120.60705 Y130.18665 Z27.12536 E1.69517 F2400.00000
G1 X125.31618 Y130.26590 Z27.12762 E0.15542 F2400.00000
G1 X136.87727 Y130.46202 Z27.13316 E0.38157 F2400.00000
G1 X137.26313 Y130.08901 Z27.13342 E0.01771 F2400.00000
G1 X136.38097 Y182.20913 Z27.15842 E1.72021 F2400.00000
G1 X119.35187 Y181.92098 Z27.16658 E0.56204 F2400.00000
G1 X120.23402 Y129.80082 Z27.19158 E1.72021 F2400.00000
G1 X125.32259 Y129.88645 Z27.19402 E0.16795 F2400.00000
G1 X137.26313 Y130.08901 Z27.19974 E0.39409 F2400.00000
G1 X137.64900 Y129.71600 Z27.20000 E0.01771 F2400.00000
G1 X137.64799 Y129.71600 Z27.20000 E0.00003 F2400.00000
; Layers: 136
G0 X137.64799 Y129.71600 Z27.20000 F2400.00000
G1 X136.75400 Y182.59500 Z27.22536 E1.74526 F2400.00000
G1 X118.96600 Y182.29401 Z27.23389 E0.58709 F2400.00000
G1 X119.86100 Y129.41499 Z27.25925 E1.74526 F2400.00000
G1 X125.23600 Y129.50600 Z27.26183 E0.17740 F2400.00000
G1 X137.64799 Y129.71600 Z27.26778 E0.40965 F2400.00000
G1 X136.87627 Y130.46205 Z27.26829 E0.03542 F2400.00000
G1 X136.00794 Y181.82327 Z27.29293 E1.69516 F2400.00000
G1 X119.73774 Y181.54796 Z27.30073 E0.53699 F2400.00000
G1 X120.60705 Y130.18673 Z27.32536 E1.69516 F2400.00000
G1 X125.22316 Y130.26489 Z27.32757 E0.15235 F2400.00000
G1 X136.87627 Y130.46205 Z27.33316 E0.38461 F2400.00000
G1 X137.26213 Y130.08903 Z27.33342 E0.01771 F2400.00000
G1 X136.38097 Y182.20913 Z27.35841 E1.72021 F2400.00000
G1 X119.35187 Y181.92098 Z27.36658 E0.56204 F2400.00000
G1 X120.23402 Y129.80086 Z27.39158 E1.72021 F2400.00000
G1 X125.22958 Y129.88544 Z27.39397 E0.16488 F2400.00000
G1 X137.26213 Y130.08903 Z27.39974 E0.39713 F2400.00000
G1 X137.64799 Y129.71600 Z27.40000 E0.01771 F2400.00000
; Layers: 137
G0 X137.64799 Y129.71600 Z27.40000 F2400.00000
G1 X136.75301 Y182.59500 Z27.42536 E1.74526 F2400.00000
G1 X118.96600 Y182.29401 Z27.43389 E0.58706 F2400.00000
G1 X119.86100 Y129.41499 Z27.45925 E1.74526 F2400.00000
G1 X125.14400 Y129.50400 Z27.46178 E0.17436 F2400.00000
G1 X137.64799 Y129.71600 Z27.46778 E0.41269 F2400.00000
G1 X136.87626 Y130.46203 Z27.46829 E0.03542 F2400.00000
G1 X136.00696 Y181.82327 Z27.49293 E1.69516 F2400.00000
G1 X119.73774 Y181.54796 Z27.50073 E0.53696 F2400.00000
G1 X120.60705 Y130.18667 Z27.52536 E1.69517 F2400.00000
G1 X125.13117 Y130.26289 Z27.52753 E0.14932 F2400.00000
G1 X136.87626 Y130.46203 Z27.53316 E0.38764 F2400.00000
G1 X137.26213 Y130.08902 Z27.53342 E0.01771 F2400.00000
G1 X136.37998 Y182.20913 Z27.55842 E1.72021 F2400.00000
G1 X119.35187 Y181.92098 Z27.56658 E0.56201 F2400.00000
G1 X120.23402 Y129.80083 Z27.59158 E1.72021 F2400.00000
G1 X125.13758 Y129.88344 Z27.59393 E0.16184 F2400.00000
G1 X137.26213 Y130.08902 Z27.59974 E0.40017 F2400.00000
G1 X137.64799 Y129.71600 Z27.60000 E0.01771 F2400.00000
; Layers: 138
G0 X137.64799 Y129.71600 Z27.60000 F2400.00000
G1 X136.75301 Y182.59500 Z27.62536 E1.74526 F2400.00000
G1 X118.96600 Y182.29401 Z27.63389 E0.58706 F2400.00000
G1 X119.86000 Y129.41499 Z27.65925 E1.74526 F2400.00000
G1 X125.05100 Y129.50301 Z27.66174 E0.17133 F2400.00000
G1 X137.64799 Y129.71600 Z27.66778 E0.41576 F2400.00000
G1 X136.87626 Y130.46206 Z27.66829 E0.03542 F2400.00000
G1 X136.00696 Y181.82327 Z27.69292 E1.69516 F2400.00000
G1 X119.73772 Y181.54796 Z27.70073 E0.53696 F2400.00000
G1 X120.60606 Y130.18675 Z27.72536 E1.69516 F2400.00000
G1 X125.03815 Y130.26190 Z27.72748 E0.14628 F2400.00000
G1 X136.87626 Y130.46206 Z27.73316 E0.39071 F2400.00000
G1 X137.26213 Y130.08903 Z27.73342 E0.01771 F2400.00000
G1 X136.37998 Y182.20913 Z27.75841 E1.72021 F2400.00000
G1 X119.35186 Y181.92098 Z27.76658 E0.56201 F2400.00000
G1 X120.23303 Y129.80087 Z27.79158 E1.72021 F2400.00000
G1 X125.04458 Y129.88245 Z27.79388 E0.15880 F2400.00000
G1 X137.26213 Y130.08903 Z27.79974 E0.40324 F2400.00000
G1 X137.64799 Y129.71600 Z27.80000 E0.01771 F2400.00000
; Layers: 139
G0 X137.64799 Y129.71600 Z27.80000 F2400.00000
G1 X136.75301 Y182.59500 Z27.82536 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z27.83389 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z27.85925 E1.74526 F2400.00000
G1 X124.95800 Y129.50101 Z27.86169 E0.16826 F2400.00000
G1 X137.64799 Y129.71600 Z27.86778 E0.41883 F2400.00000
G1 X136.87626 Y130.46204 Z27.86829 E0.03542 F2400.00000
G1 X136.00696 Y181.82327 Z27.89293 E1.69516 F2400.00000
G1 X119.73673 Y181.54796 Z27.90073 E0.53699 F2400.00000
G1 X120.60605 Y130.18669 Z27.92536 E1.69516 F2400.00000
G1 X124.94517 Y130.25990 Z27.92744 E0.14321 F2400.00000
G1 X136.87626 Y130.46204 Z27.93316 E0.39378 F2400.00000
G1 X137.26213 Y130.08902 Z27.93342 E0.01771 F2400.00000
G1 X136.37998 Y182.20913 Z27.95841 E1.72021 F2400.00000
G1 X119.35086 Y181.92098 Z27.96658 E0.56204 F2400.00000
G1 X120.23302 Y129.80084 Z27.99158 E1.72021 F2400.00000
G1 X124.95158 Y129.88045 Z27.99384 E0.15573 F2400.00000
G1 X137.26213 Y130.08902 Z27.99974 E0.40631 F2400.00000
G1 X137.64799 Y129.71600 Z28.00000 E0.01771 F2400.00000
; Layers: 140
G0 X137.64799 Y129.71600 Z28.00000 F2400.00000
G1 X136.75301 Y182.59500 Z28.02536 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z28.03389 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z28.05925 E1.74526 F2400.00000
G1 X124.86600 Y129.50000 Z28.06165 E0.16522 F2400.00000
G1 X137.64799 Y129.71600 Z28.06778 E0.42187 F2400.00000
G1 X136.87626 Y130.46207 Z28.06829 E0.03542 F2400.00000
G1 X136.00696 Y181.82327 Z28.09293 E1.69516 F2400.00000
G1 X119.73673 Y181.54796 Z28.10073 E0.53699 F2400.00000
G1 X120.60605 Y130.18677 Z28.12536 E1.69516 F2400.00000
G1 X124.85314 Y130.25889 Z28.12740 E0.14017 F2400.00000
G1 X136.87626 Y130.46207 Z28.13316 E0.39682 F2400.00000
G1 X137.26213 Y130.08904 Z28.13342 E0.01771 F2400.00000
G1 X136.37998 Y182.20913 Z28.15842 E1.72021 F2400.00000
G1 X119.35086 Y181.92098 Z28.16658 E0.56204 F2400.00000
G1 X120.23302 Y129.80088 Z28.19158 E1.72021 F2400.00000
G1 X124.85957 Y129.87945 Z28.19380 E0.15270 F2400.00000
G1 X137.26213 Y130.08904 Z28.19974 E0.40934 F2400.00000
G1 X137.64799 Y129.71600 Z28.20000 E0.01771 F2400.00000
; Layers: 141
G0 X137.64799 Y129.71600 Z28.20000 F2400.00000
G1 X136.75301 Y182.59500 Z28.22536 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z28.23389 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z28.25925 E1.74526 F2400.00000
G1 X124.77300 Y129.49800 Z28.26160 E0.16215 F2400.00000
G1 X137.64799 Y129.71600 Z28.26778 E0.42494 F2400.00000
G1 X136.87626 Y130.46205 Z28.26829 E0.03542 F2400.00000
G1 X136.00696 Y181.82327 Z28.29292 E1.69516 F2400.00000
G1 X119.73673 Y181.54796 Z28.30073 E0.53699 F2400.00000
G1 X120.60605 Y130.18671 Z28.32536 E1.69516 F2400.00000
G1 X124.76017 Y130.25689 Z28.32735 E0.13711 F2400.00000
G1 X136.87626 Y130.46205 Z28.33316 E0.39989 F2400.00000
G1 X137.26213 Y130.08902 Z28.33342 E0.01771 F2400.00000
G1 X136.37998 Y182.20913 Z28.35841 E1.72021 F2400.00000
G1 X119.35086 Y181.92098 Z28.36658 E0.56204 F2400.00000
G1 X120.23302 Y129.80085 Z28.39158 E1.72021 F2400.00000
G1 X124.76658 Y129.87745 Z28.39375 E0.14963 F2400.00000
G1 X137.26213 Y130.08902 Z28.39974 E0.41241 F2400.00000
G1 X137.64799 Y129.71600 Z28.40000 E0.01771 F2400.00000
; Layers: 142
G0 X137.64799 Y129.71600 Z28.40000 F2400.00000
G1 X136.75301 Y182.59500 Z28.42536 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z28.43389 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z28.45925 E1.74526 F2400.00000
G1 X124.68000 Y129.49600 Z28.46156 E0.15908 F2400.00000
G1 X137.64799 Y129.71600 Z28.46778 E0.42801 F2400.00000
G1 X136.87626 Y130.46202 Z28.46829 E0.03542 F2400.00000
G1 X136.00696 Y181.82327 Z28.49293 E1.69516 F2400.00000
G1 X119.73673 Y181.54796 Z28.50073 E0.53699 F2400.00000
G1 X120.60605 Y130.18664 Z28.52536 E1.69517 F2400.00000
G1 X124.66719 Y130.25489 Z28.52731 E0.13404 F2400.00000
G1 X136.87626 Y130.46202 Z28.53316 E0.40296 F2400.00000
G1 X137.26213 Y130.08901 Z28.53342 E0.01771 F2400.00000
G1 X136.37998 Y182.20913 Z28.55841 E1.72021 F2400.00000
G1 X119.35086 Y181.92098 Z28.56658 E0.56204 F2400.00000
G1 X120.23302 Y129.80082 Z28.59158 E1.72021 F2400.00000
G1 X124.67359 Y129.87545 Z28.59371 E0.14656 F2400.00000
G1 X137.26213 Y130.08901 Z28.59974 E0.41548 F2400.00000
G1 X137.64799 Y129.71600 Z28.60000 E0.01771 F2400.00000
; Layers: 143
G0 X137.64799 Y129.71600 Z28.60000 F2400.00000
G1 X136.75301 Y182.59500 Z28.62536 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z28.63389 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z28.65925 E1.74526 F2400.00000
G1 X124.58800 Y129.49500 Z28.66152 E0.15605 F2400.00000
G1 X137.64799 Y129.71600 Z28.66778 E0.43104 F2400.00000
G1 X136.87626 Y130.46205 Z28.66829 E0.03542 F2400.00000
G1 X136.00696 Y181.82327 Z28.69292 E1.69516 F2400.00000
G1 X119.73673 Y181.54796 Z28.70073 E0.53699 F2400.00000
G1 X120.60605 Y130.18673 Z28.72536 E1.69516 F2400.00000
G1 X124.57516 Y130.25389 Z28.72726 E0.13100 F2400.00000
G1 X136.87626 Y130.46205 Z28.73316 E0.40599 F2400.00000
G1 X137.26213 Y130.08903 Z28.73342 E0.01771 F2400.00000
G1 X136.37998 Y182.20913 Z28.75841 E1.72021 F2400.00000
G1 X119.35086 Y181.92098 Z28.76658 E0.56204 F2400.00000
G1 X120.23302 Y129.80086 Z28.79158 E1.72021 F2400.00000
G1 X124.58158 Y129.87444 Z28.79366 E0.14352 F2400.00000
G1 X137.26213 Y130.08903 Z28.79974 E0.41852 F2400.00000
G1 X137.64799 Y129.71600 Z28.80000 E0.01771 F2400.00000
; Layers: 144
G0 X137.64799 Y129.71600 Z28.80000 F2400.00000
G1 X136.75301 Y182.59500 Z28.82536 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z28.83389 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z28.85925 E1.74526 F2400.00000
G1 X124.49500 Y129.49300 Z28.86147 E0.15298 F2400.00000
G1 X137.64799 Y129.71600 Z28.86778 E0.43411 F2400.00000
G1 X136.87626 Y130.46203 Z28.86829 E0.03542 F2400.00000
G1 X136.00696 Y181.82327 Z28.89293 E1.69516 F2400.00000
G1 X119.73673 Y181.54796 Z28.90073 E0.53699 F2400.00000
G1 X120.60605 Y130.18666 Z28.92536 E1.69517 F2400.00000
G1 X124.48218 Y130.25189 Z28.92722 E0.12793 F2400.00000
G1 X136.87626 Y130.46203 Z28.93316 E0.40906 F2400.00000
G1 X137.26213 Y130.08902 Z28.93342 E0.01771 F2400.00000
G1 X136.37998 Y182.20913 Z28.95841 E1.72021 F2400.00000
G1 X119.35086 Y181.92098 Z28.96658 E0.56204 F2400.00000
G1 X120.23302 Y129.80082 Z28.99158 E1.72021 F2400.00000
G1 X124.48859 Y129.87244 Z28.99362 E0.14045 F2400.00000
G1 X137.26213 Y130.08902 Z28.99974 E0.42159 F2400.00000
G1 X137.64799 Y129.71600 Z29.00000 E0.01771 F2400.00000
; Layers: 145
G0 X137.64799 Y129.71600 Z29.00000 F2400.00000
G1 X136.75301 Y182.59500 Z29.02536 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z29.03389 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z29.05925 E1.74526 F2400.00000
G1 X124.40300 Y129.49200 Z29.06143 E0.14994 F2400.00000
G1 X137.64799 Y129.71600 Z29.06778 E0.43715 F2400.00000
G1 X136.87626 Y130.46206 Z29.06829 E0.03542 F2400.00000
G1 X136.00696 Y181.82327 Z29.09293 E1.69516 F2400.00000
G1 X119.73673 Y181.54796 Z29.10073 E0.53699 F2400.00000
G1 X120.60605 Y130.18675 Z29.12536 E1.69516 F2400.00000
G1 X124.39015 Y130.25090 Z29.12717 E0.12489 F2400.00000
G1 X136.87626 Y130.46206 Z29.13316 E0.41210 F2400.00000
G1 X137.26213 Y130.08903 Z29.13342 E0.01771 F2400.00000
G1 X136.37998 Y182.20913 Z29.15842 E1.72021 F2400.00000
G1 X119.35086 Y181.92098 Z29.16658 E0.56204 F2400.00000
G1 X120.23302 Y129.80087 Z29.19158 E1.72021 F2400.00000
G1 X124.39658 Y129.87145 Z29.19357 E0.13742 F2400.00000
G1 X137.26213 Y130.08903 Z29.19974 E0.42462 F2400.00000
G1 X137.64799 Y129.71600 Z29.20000 E0.01771 F2400.00000
; Layers: 146
G0 X137.64799 Y129.71600 Z29.20000 F2400.00000
G1 X136.75301 Y182.59500 Z29.22536 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z29.23389 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z29.25925 E1.74526 F2400.00000
G1 X124.31000 Y129.49001 Z29.26138 E0.14687 F2400.00000
G1 X137.64799 Y129.71600 Z29.26778 E0.44022 F2400.00000
G1 X136.87626 Y130.46204 Z29.26829 E0.03542 F2400.00000
G1 X136.00696 Y181.82327 Z29.29292 E1.69516 F2400.00000
G1 X119.73673 Y181.54796 Z29.30073 E0.53699 F2400.00000
G1 X120.60605 Y130.18668 Z29.32536 E1.69517 F2400.00000
G1 X124.29717 Y130.24890 Z29.32713 E0.12182 F2400.00000
G1 X136.87626 Y130.46204 Z29.33316 E0.41517 F2400.00000
G1 X137.26213 Y130.08902 Z29.33342 E0.01771 F2400.00000
G1 X136.37998 Y182.20913 Z29.35841 E1.72021 F2400.00000
G1 X119.35086 Y181.92098 Z29.36658 E0.56204 F2400.00000
G1 X120.23302 Y129.80084 Z29.39158 E1.72021 F2400.00000
G1 X124.30358 Y129.86945 Z29.39353 E0.13435 F2400.00000
G1 X137.26213 Y130.08902 Z29.39974 E0.42769 F2400.00000
G1 X137.64799 Y129.71600 Z29.40000 E0.01771 F2400.00000
G1 X137.64700 Y129.71600 Z29.40000 E0.00003 F2400.00000
; Layers: 147
G0 X137.64700 Y129.71600 Z29.40000 F2400.00000
G1 X136.75301 Y182.59500 Z29.42536 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z29.43389 E0.58709 F2400.00000
G1 X119.86000 Y129.41499 Z29.45925 E1.74526 F2400.00000
G1 X124.21700 Y129.48900 Z29.46134 E0.14380 F2400.00000
G1 X137.64700 Y129.71600 Z29.46778 E0.44325 F2400.00000
G1 X136.87528 Y130.46207 Z29.46829 E0.03542 F2400.00000
G1 X136.00694 Y181.82327 Z29.49293 E1.69516 F2400.00000
G1 X119.73673 Y181.54796 Z29.50073 E0.53699 F2400.00000
G1 X120.60605 Y130.18677 Z29.52536 E1.69516 F2400.00000
G1 X124.20414 Y130.24789 Z29.52709 E0.11875 F2400.00000
G1 X136.87528 Y130.46207 Z29.53316 E0.41821 F2400.00000
G1 X137.26114 Y130.08904 Z29.53342 E0.01771 F2400.00000
G1 X136.37998 Y182.20913 Z29.55841 E1.72021 F2400.00000
G1 X119.35086 Y181.92098 Z29.56658 E0.56204 F2400.00000
G1 X120.23302 Y129.80088 Z29.59158 E1.72021 F2400.00000
G1 X124.21057 Y129.86844 Z29.59348 E0.13128 F2400.00000
G1 X137.26114 Y130.08904 Z29.59974 E0.43073 F2400.00000
G1 X137.64700 Y129.71600 Z29.60000 E0.01771 F2400.00000
; Layers: 148
G0 X137.64700 Y129.71600 Z29.60000 F2400.00000
G1 X136.75200 Y182.59500 Z29.62536 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z29.63389 E0.58706 F2400.00000
G1 X119.86000 Y129.41499 Z29.65925 E1.74526 F2400.00000
G1 X124.12500 Y129.48700 Z29.66129 E0.14077 F2400.00000
G1 X137.64700 Y129.71600 Z29.66778 E0.44629 F2400.00000
G1 X136.87527 Y130.46204 Z29.66829 E0.03542 F2400.00000
G1 X136.00595 Y181.82327 Z29.69292 E1.69516 F2400.00000
G1 X119.73673 Y181.54796 Z29.70073 E0.53696 F2400.00000
G1 X120.60605 Y130.18670 Z29.72536 E1.69516 F2400.00000
G1 X124.11217 Y130.24589 Z29.72704 E0.11572 F2400.00000
G1 X136.87527 Y130.46204 Z29.73316 E0.42124 F2400.00000
G1 X137.26114 Y130.08902 Z29.73342 E0.01771 F2400.00000
G1 X136.37898 Y182.20913 Z29.75841 E1.72021 F2400.00000
G1 X119.35086 Y181.92098 Z29.76658 E0.56201 F2400.00000
G1 X120.23302 Y129.80085 Z29.79158 E1.72021 F2400.00000
G1 X124.11858 Y129.86645 Z29.79344 E0.12824 F2400.00000
G1 X137.26114 Y130.08902 Z29.79974 E0.43377 F2400.00000
G1 X137.64700 Y129.71600 Z29.80000 E0.01771 F2400.00000
; Layers: 149
G0 X137.64700 Y129.71600 Z29.80000 F2400.00000
G1 X136.75200 Y182.59500 Z29.82536 E1.74526 F2400.00000
G1 X118.96500 Y182.29401 Z29.83389 E0.58706 F2400.00000
G1 X119.85900 Y129.41499 Z29.85925 E1.74526 F2400.00000
G1 X124.03200 Y129.48500 Z29.86125 E0.13773 F2400.00000
G1 X137.64700 Y129.71600 Z29.86778 E0.44936 F2400.00000
G1 X136.87527 Y130.46202 Z29.86829 E0.03542 F2400.00000
G1 X136.00595 Y181.82327 Z29.89293 E1.69516 F2400.00000
G1 X119.73672 Y181.54796 Z29.90073 E0.53696 F2400.00000
G1 X120.60506 Y130.18662 Z29.92536 E1.69517 F2400.00000
G1 X124.01919 Y130.24389 Z29.92700 E0.11268 F2400.00000
G1 X136.87527 Y130.46202 Z29.93316 E0.42431 F2400.00000
G1 X137.26114 Y130.08901 Z29.93342 E0.01771 F2400.00000
G1 X136.37898 Y182.20913 Z29.95841 E1.72021 F2400.00000
G1 X119.35086 Y181.92098 Z29.96658 E0.56201 F2400.00000
G1 X120.23203 Y129.80080 Z29.99158 E1.72021 F2400.00000
G1 X124.02560 Y129.86445 Z29.99340 E0.12521 F2400.00000
G1 X137.26114 Y130.08901 Z29.99974 E0.43684 F2400.00000
G1 X137.64700 Y129.71600 Z30.00000 E0.01771 F2400.00000
; Layers: 150
G0 X137.64700 Y129.71600 Z30.00000 F2400.00000
G1 X136.75200 Y182.59500 Z30.02536 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z30.03389 E0.58709 F2400.00000
G1 X119.85900 Y129.41499 Z30.05925 E1.74526 F2400.00000
G1 X123.94000 Y129.48399 Z30.06121 E0.13469 F2400.00000
G1 X137.64700 Y129.71600 Z30.06778 E0.45240 F2400.00000
G1 X136.87527 Y130.46205 Z30.06829 E0.03542 F2400.00000
G1 X136.00595 Y181.82327 Z30.09293 E1.69516 F2400.00000
G1 X119.73573 Y181.54796 Z30.10073 E0.53699 F2400.00000
G1 X120.60505 Y130.18672 Z30.12536 E1.69516 F2400.00000
G1 X123.92716 Y130.24288 Z30.12695 E0.10965 F2400.00000
G1 X136.87527 Y130.46205 Z30.13316 E0.42735 F2400.00000
G1 X137.26114 Y130.08903 Z30.13342 E0.01771 F2400.00000
G1 X136.37898 Y182.20913 Z30.15842 E1.72021 F2400.00000
G1 X119.34986 Y181.92098 Z30.16658 E0.56204 F2400.00000
G1 X120.23202 Y129.80085 Z30.19158 E1.72021 F2400.00000
G1 X123.93358 Y129.86344 Z30.19335 E0.12217 F2400.00000
G1 X137.26114 Y130.08903 Z30.19974 E0.43987 F2400.00000
G1 X137.64700 Y129.71600 Z30.20000 E0.01771 F2400.00000
; Layers: 151
G0 X137.64700 Y129.71600 Z30.20000 F2400.00000
G1 X136.75200 Y182.59500 Z30.22536 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z30.23389 E0.58709 F2400.00000
G1 X119.85900 Y129.41499 Z30.25925 E1.74526 F2400.00000
G1 X123.84700 Y129.48199 Z30.26116 E0.13162 F2400.00000
G1 X137.64700 Y129.71600 Z30.26778 E0.45547 F2400.00000
G1 X136.87527 Y130.46203 Z30.26829 E0.03542 F2400.00000
G1 X136.00595 Y181.82327 Z30.29292 E1.69516 F2400.00000
G1 X119.73573 Y181.54796 Z30.30073 E0.53699 F2400.00000
G1 X120.60505 Y130.18663 Z30.32536 E1.69517 F2400.00000
G1 X123.83419 Y130.24089 Z30.32691 E0.10658 F2400.00000
G1 X136.87527 Y130.46203 Z30.33316 E0.43042 F2400.00000
G1 X137.26114 Y130.08901 Z30.33342 E0.01771 F2400.00000
G1 X136.37898 Y182.20913 Z30.35841 E1.72021 F2400.00000
G1 X119.34986 Y181.92098 Z30.36658 E0.56204 F2400.00000
G1 X120.23203 Y129.80081 Z30.39158 E1.72021 F2400.00000
G1 X123.84060 Y129.86144 Z30.39331 E0.11910 F2400.00000
G1 X137.26114 Y130.08901 Z30.39974 E0.44294 F2400.00000
G1 X137.64700 Y129.71600 Z30.40000 E0.01771 F2400.00000
; Layers: 152
G0 X137.64700 Y129.71600 Z30.40000 F2400.00000
G1 X136.75200 Y182.59500 Z30.42536 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z30.43389 E0.58709 F2400.00000
G1 X119.85900 Y129.41499 Z30.45925 E1.74526 F2400.00000
G1 X123.75400 Y129.48100 Z30.46112 E0.12855 F2400.00000
G1 X137.64700 Y129.71600 Z30.46778 E0.45853 F2400.00000
G1 X136.87527 Y130.46206 Z30.46829 E0.03542 F2400.00000
G1 X136.00595 Y181.82327 Z30.49293 E1.69516 F2400.00000
G1 X119.73573 Y181.54796 Z30.50073 E0.53699 F2400.00000
G1 X120.60505 Y130.18675 Z30.52536 E1.69516 F2400.00000
G1 X123.74115 Y130.23989 Z30.52686 E0.10351 F2400.00000
G1 X136.87527 Y130.46206 Z30.53316 E0.43349 F2400.00000
G1 X137.26114 Y130.08903 Z30.53342 E0.01771 F2400.00000
G1 X136.37898 Y182.20913 Z30.55841 E1.72021 F2400.00000
G1 X119.34986 Y181.92098 Z30.56658 E0.56204 F2400.00000
G1 X120.23202 Y129.80087 Z30.59158 E1.72021 F2400.00000
G1 X123.74757 Y129.86045 Z30.59326 E0.11603 F2400.00000
G1 X137.26114 Y130.08903 Z30.59974 E0.44601 F2400.00000
G1 X137.64700 Y129.71600 Z30.60000 E0.01771 F2400.00000
; Layers: 153
G0 X137.64700 Y129.71600 Z30.60000 F2400.00000
G1 X136.75200 Y182.59500 Z30.62536 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z30.63389 E0.58709 F2400.00000
G1 X119.85900 Y129.41499 Z30.65925 E1.74526 F2400.00000
G1 X123.66200 Y129.47900 Z30.66107 E0.12552 F2400.00000
G1 X137.64700 Y129.71600 Z30.66778 E0.46157 F2400.00000
G1 X136.87527 Y130.46203 Z30.66829 E0.03542 F2400.00000
G1 X136.00595 Y181.82327 Z30.69292 E1.69516 F2400.00000
G1 X119.73573 Y181.54796 Z30.70073 E0.53699 F2400.00000
G1 X120.60505 Y130.18666 Z30.72536 E1.69517 F2400.00000
G1 X123.64919 Y130.23790 Z30.72682 E0.10047 F2400.00000
G1 X136.87527 Y130.46203 Z30.73316 E0.43652 F2400.00000
G1 X137.26114 Y130.08902 Z30.73342 E0.01771 F2400.00000
G1 X136.37898 Y182.20913 Z30.75841 E1.72021 F2400.00000
G1 X119.34986 Y181.92098 Z30.76658 E0.56204 F2400.00000
G1 X120.23203 Y129.80083 Z30.79158 E1.72021 F2400.00000
G1 X123.65559 Y129.85845 Z30.79322 E0.11299 F2400.00000
G1 X137.26114 Y130.08902 Z30.79974 E0.44905 F2400.00000
G1 X137.64700 Y129.71600 Z30.80000 E0.01771 F2400.00000
; Layers: 154
G0 X137.64700 Y129.71600 Z30.80000 F2400.00000
G1 X136.75200 Y182.59500 Z30.82536 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z30.83389 E0.58709 F2400.00000
G1 X119.85900 Y129.41499 Z30.85925 E1.74526 F2400.00000
G1 X123.56900 Y129.47800 Z30.86103 E0.12245 F2400.00000
G1 X137.64700 Y129.71600 Z30.86778 E0.46464 F2400.00000
G1 X136.87527 Y130.46206 Z30.86829 E0.03542 F2400.00000
G1 X136.00595 Y181.82327 Z30.89293 E1.69516 F2400.00000
G1 X119.73573 Y181.54796 Z30.90073 E0.53699 F2400.00000
G1 X120.60505 Y130.18677 Z30.92536 E1.69516 F2400.00000
G1 X123.55614 Y130.23689 Z30.92677 E0.09740 F2400.00000
G1 X136.87527 Y130.46206 Z30.93316 E0.43959 F2400.00000
G1 X137.26114 Y130.08903 Z30.93342 E0.01771 F2400.00000
G1 X136.37898 Y182.20913 Z30.95841 E1.72021 F2400.00000
G1 X119.34986 Y181.92098 Z30.96658 E0.56204 F2400.00000
G1 X120.23202 Y129.80088 Z30.99158 E1.72021 F2400.00000
G1 X123.56257 Y129.85744 Z30.99317 E0.10992 F2400.00000
G1 X137.26114 Y130.08903 Z30.99974 E0.45212 F2400.00000
G1 X137.64700 Y129.71600 Z31.00000 E0.01771 F2400.00000
; Layers: 155
G0 X137.64700 Y129.71600 Z31.00000 F2400.00000
G1 X136.75200 Y182.59500 Z31.02536 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z31.03389 E0.58709 F2400.00000
G1 X119.85900 Y129.41499 Z31.05925 E1.74526 F2400.00000
G1 X123.47600 Y129.47600 Z31.06098 E0.11938 F2400.00000
G1 X137.64700 Y129.71600 Z31.06778 E0.46771 F2400.00000
G1 X136.87527 Y130.46204 Z31.06829 E0.03542 F2400.00000
G1 X136.00595 Y181.82327 Z31.09293 E1.69516 F2400.00000
G1 X119.73573 Y181.54796 Z31.10073 E0.53699 F2400.00000
G1 X120.60505 Y130.18668 Z31.12536 E1.69516 F2400.00000
G1 X123.46317 Y130.23489 Z31.12673 E0.09433 F2400.00000
G1 X136.87527 Y130.46204 Z31.13316 E0.44266 F2400.00000
G1 X137.26114 Y130.08902 Z31.13342 E0.01771 F2400.00000
G1 X136.37898 Y182.20913 Z31.15842 E1.72021 F2400.00000
G1 X119.34986 Y181.92098 Z31.16658 E0.56204 F2400.00000
G1 X120.23202 Y129.80084 Z31.19158 E1.72021 F2400.00000
G1 X123.46958 Y129.85544 Z31.19313 E0.10685 F2400.00000
G1 X137.26114 Y130.08902 Z31.19974 E0.45519 F2400.00000
G1 X137.64700 Y129.71600 Z31.20000 E0.01771 F2400.00000
; Layers: 156
G0 X137.64700 Y129.71600 Z31.20000 F2400.00000
G1 X136.75200 Y182.59500 Z31.22536 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z31.23389 E0.58709 F2400.00000
G1 X119.85900 Y129.41499 Z31.25925 E1.74526 F2400.00000
G1 X123.38400 Y129.47501 Z31.26094 E0.11634 F2400.00000
G1 X137.64700 Y129.71600 Z31.26778 E0.47075 F2400.00000
G1 X136.87527 Y130.46207 Z31.26829 E0.03542 F2400.00000
G1 X136.00595 Y181.82327 Z31.29292 E1.69516 F2400.00000
G1 X119.73573 Y181.54796 Z31.30073 E0.53699 F2400.00000
G1 X120.60505 Y130.18680 Z31.32536 E1.69516 F2400.00000
G1 X123.37113 Y130.23390 Z31.32669 E0.09129 F2400.00000
G1 X136.87527 Y130.46207 Z31.33316 E0.44570 F2400.00000
G1 X137.26114 Y130.08904 Z31.33342 E0.01771 F2400.00000
G1 X136.37898 Y182.20913 Z31.35841 E1.72021 F2400.00000
G1 X119.34986 Y181.92098 Z31.36658 E0.56204 F2400.00000
G1 X120.23202 Y129.80090 Z31.39158 E1.72021 F2400.00000
G1 X123.37757 Y129.85445 Z31.39308 E0.10382 F2400.00000
G1 X137.26114 Y130.08904 Z31.39974 E0.45822 F2400.00000
G1 X137.64700 Y129.71600 Z31.40000 E0.01771 F2400.00000
G1 X137.64600 Y129.71600 Z31.40000 E0.00003 F2400.00000
; Layers: 157
G0 X137.64600 Y129.71600 Z31.40000 F2400.00000
G1 X136.75200 Y182.59500 Z31.42536 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z31.43389 E0.58709 F2400.00000
G1 X119.85900 Y129.41499 Z31.45925 E1.74526 F2400.00000
G1 X123.29100 Y129.47301 Z31.46090 E0.11327 F2400.00000
G1 X137.64600 Y129.71600 Z31.46778 E0.47378 F2400.00000
G1 X136.87427 Y130.46205 Z31.46829 E0.03542 F2400.00000
G1 X136.00594 Y181.82327 Z31.49293 E1.69516 F2400.00000
G1 X119.73573 Y181.54796 Z31.50073 E0.53699 F2400.00000
G1 X120.60505 Y130.18671 Z31.52536 E1.69516 F2400.00000
G1 X123.27816 Y130.23190 Z31.52664 E0.08823 F2400.00000
G1 X136.87427 Y130.46205 Z31.53316 E0.44874 F2400.00000
G1 X137.26014 Y130.08903 Z31.53342 E0.01771 F2400.00000
G1 X136.37897 Y182.20913 Z31.55841 E1.72021 F2400.00000
G1 X119.34986 Y181.92098 Z31.56658 E0.56204 F2400.00000
G1 X120.23202 Y129.80085 Z31.59158 E1.72021 F2400.00000
G1 X123.28458 Y129.85245 Z31.59304 E0.10075 F2400.00000
G1 X137.26014 Y130.08903 Z31.59974 E0.46126 F2400.00000
G1 X137.64600 Y129.71600 Z31.60000 E0.01771 F2400.00000
; Layers: 158
G0 X137.64600 Y129.71600 Z31.60000 F2400.00000
G1 X136.75101 Y182.59500 Z31.62536 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z31.63389 E0.58706 F2400.00000
G1 X119.85900 Y129.41499 Z31.65925 E1.74526 F2400.00000
G1 X123.19900 Y129.47099 Z31.66085 E0.11024 F2400.00000
G1 X137.64600 Y129.71600 Z31.66778 E0.47682 F2400.00000
G1 X136.87426 Y130.46202 Z31.66829 E0.03542 F2400.00000
G1 X136.00496 Y181.82327 Z31.69292 E1.69516 F2400.00000
G1 X119.73573 Y181.54796 Z31.70073 E0.53696 F2400.00000
G1 X120.60505 Y130.18661 Z31.72536 E1.69517 F2400.00000
G1 X123.18620 Y130.22989 Z31.72660 E0.08519 F2400.00000
G1 X136.87426 Y130.46202 Z31.73316 E0.45177 F2400.00000
G1 X137.26013 Y130.08901 Z31.73342 E0.01771 F2400.00000
G1 X136.37798 Y182.20913 Z31.75841 E1.72021 F2400.00000
G1 X119.34986 Y181.92098 Z31.76658 E0.56201 F2400.00000
G1 X120.23203 Y129.80080 Z31.79158 E1.72021 F2400.00000
G1 X123.19260 Y129.85044 Z31.79300 E0.09771 F2400.00000
G1 X137.26013 Y130.08901 Z31.79974 E0.46430 F2400.00000
G1 X137.64600 Y129.71600 Z31.80000 E0.01771 F2400.00000
; Layers: 159
G0 X137.64600 Y129.71600 Z31.80000 F2400.00000
G1 X136.75101 Y182.59500 Z31.82536 E1.74526 F2400.00000
G1 X118.96400 Y182.29401 Z31.83389 E0.58706 F2400.00000
G1 X119.85800 Y129.41499 Z31.85925 E1.74526 F2400.00000
G1 X123.10600 Y129.47000 Z31.86081 E0.10720 F2400.00000
G1 X137.64600 Y129.71600 Z31.86778 E0.47989 F2400.00000
G1 X136.87426 Y130.46206 Z31.86829 E0.03542 F2400.00000
G1 X136.00496 Y181.82327 Z31.89293 E1.69516 F2400.00000
G1 X119.73572 Y181.54796 Z31.90073 E0.53696 F2400.00000
G1 X120.60406 Y130.18674 Z31.92536 E1.69516 F2400.00000
G1 X123.09316 Y130.22889 Z31.92655 E0.08215 F2400.00000
G1 X136.87426 Y130.46206 Z31.93316 E0.45484 F2400.00000
G1 X137.26013 Y130.08903 Z31.93342 E0.01771 F2400.00000
G1 X136.37798 Y182.20913 Z31.95841 E1.72021 F2400.00000
G1 X119.34986 Y181.92098 Z31.96658 E0.56201 F2400.00000
G1 X120.23103 Y129.80087 Z31.99158 E1.72021 F2400.00000
G1 X123.09958 Y129.84945 Z31.99295 E0.09468 F2400.00000
G1 X137.26013 Y130.08903 Z31.99974 E0.46737 F2400.00000
G1 X137.64600 Y129.71600 Z32.00000 E0.01771 F2400.00000
; Layers: 160
G0 X137.64600 Y129.71600 Z32.00000 F2400.00000
G1 X136.75101 Y182.59500 Z32.02536 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z32.03389 E0.58709 F2400.00000
G1 X119.85800 Y129.41499 Z32.05925 E1.74526 F2400.00000
G1 X123.01300 Y129.46800 Z32.06076 E0.10413 F2400.00000
G1 X137.64600 Y129.71600 Z32.06778 E0.48296 F2400.00000
G1 X136.87426 Y130.46203 Z32.06829 E0.03542 F2400.00000
G1 X136.00496 Y181.82327 Z32.09293 E1.69516 F2400.00000
G1 X119.73473 Y181.54796 Z32.10073 E0.53699 F2400.00000
G1 X120.60405 Y130.18664 Z32.12536 E1.69517 F2400.00000
G1 X123.00019 Y130.22689 Z32.12651 E0.07908 F2400.00000
G1 X136.87426 Y130.46203 Z32.13316 E0.45791 F2400.00000
G1 X137.26013 Y130.08902 Z32.13342 E0.01771 F2400.00000
G1 X136.37798 Y182.20913 Z32.15842 E1.72021 F2400.00000
G1 X119.34887 Y181.92098 Z32.16658 E0.56204 F2400.00000
G1 X120.23103 Y129.80081 Z32.19158 E1.72021 F2400.00000
G1 X123.00660 Y129.84745 Z32.19291 E0.09161 F2400.00000
G1 X137.26013 Y130.08902 Z32.19974 E0.47043 F2400.00000
G1 X137.64600 Y129.71600 Z32.20000 E0.01771 F2400.00000
; Layers: 161
G0 X137.64600 Y129.71600 Z32.20000 F2400.00000
G1 X136.75101 Y182.59500 Z32.22536 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z32.23389 E0.58709 F2400.00000
G1 X119.85800 Y129.41499 Z32.25925 E1.74526 F2400.00000
G1 X122.92100 Y129.46700 Z32.26072 E0.10109 F2400.00000
G1 X137.64600 Y129.71600 Z32.26778 E0.48599 F2400.00000
G1 X136.87426 Y130.46206 Z32.26830 E0.03542 F2400.00000
G1 X136.00496 Y181.82327 Z32.29293 E1.69516 F2400.00000
G1 X119.73473 Y181.54796 Z32.30073 E0.53699 F2400.00000
G1 X120.60405 Y130.18677 Z32.32536 E1.69516 F2400.00000
G1 X122.90814 Y130.22589 Z32.32647 E0.07605 F2400.00000
G1 X136.87426 Y130.46206 Z32.33316 E0.46095 F2400.00000
G1 X137.26013 Y130.08903 Z32.33342 E0.01771 F2400.00000
G1 X136.37798 Y182.20913 Z32.35842 E1.72021 F2400.00000
G1 X119.34887 Y181.92098 Z32.36658 E0.56204 F2400.00000
G1 X120.23102 Y129.80088 Z32.39158 E1.72021 F2400.00000
G1 X122.91457 Y129.84644 Z32.39286 E0.08857 F2400.00000
G1 X137.26013 Y130.08903 Z32.39974 E0.47347 F2400.00000
G1 X137.64600 Y129.71600 Z32.40000 E0.01771 F2400.00000
; Layers: 162
G0 X137.64600 Y129.71600 Z32.40000 F2400.00000
G1 X136.75101 Y182.59500 Z32.42536 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z32.43389 E0.58709 F2400.00000
G1 X119.85800 Y129.41499 Z32.45925 E1.74526 F2400.00000
G1 X122.82800 Y129.46500 Z32.46067 E0.09802 F2400.00000
G1 X137.64600 Y129.71600 Z32.46778 E0.48906 F2400.00000
G1 X136.87426 Y130.46204 Z32.46829 E0.03542 F2400.00000
G1 X136.00496 Y181.82327 Z32.49292 E1.69516 F2400.00000
G1 X119.73473 Y181.54796 Z32.50073 E0.53699 F2400.00000
G1 X120.60405 Y130.18666 Z32.52536 E1.69517 F2400.00000
G1 X122.81519 Y130.22389 Z32.52642 E0.07298 F2400.00000
G1 X136.87426 Y130.46204 Z32.53316 E0.46402 F2400.00000
G1 X137.26013 Y130.08902 Z32.53342 E0.01771 F2400.00000
G1 X136.37798 Y182.20913 Z32.55841 E1.72021 F2400.00000
G1 X119.34887 Y181.92098 Z32.56658 E0.56204 F2400.00000
G1 X120.23103 Y129.80083 Z32.59157 E1.72021 F2400.00000
G1 X122.82159 Y129.84444 Z32.59282 E0.08550 F2400.00000
G1 X137.26013 Y130.08902 Z32.59974 E0.47654 F2400.00000
G1 X137.64600 Y129.71600 Z32.60000 E0.01771 F2400.00000
; Layers: 163
G0 X137.64600 Y129.71600 Z32.60000 F2400.00000
G1 X136.75101 Y182.59500 Z32.62536 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z32.63389 E0.58709 F2400.00000
G1 X119.85800 Y129.41499 Z32.65925 E1.74526 F2400.00000
G1 X122.73600 Y129.46400 Z32.66063 E0.09499 F2400.00000
G1 X137.64600 Y129.71600 Z32.66778 E0.49210 F2400.00000
G1 X136.87426 Y130.46207 Z32.66829 E0.03542 F2400.00000
G1 X136.00496 Y181.82327 Z32.69292 E1.69516 F2400.00000
G1 X119.73473 Y181.54796 Z32.70073 E0.53699 F2400.00000
G1 X120.60405 Y130.18681 Z32.72536 E1.69516 F2400.00000
G1 X122.72313 Y130.22290 Z32.72637 E0.06994 F2400.00000
G1 X136.87426 Y130.46207 Z32.73316 E0.46705 F2400.00000
G1 X137.26013 Y130.08904 Z32.73342 E0.01771 F2400.00000
G1 X136.37798 Y182.20913 Z32.75841 E1.72021 F2400.00000
G1 X119.34887 Y181.92098 Z32.76658 E0.56204 F2400.00000
G1 X120.23102 Y129.80090 Z32.79158 E1.72021 F2400.00000
G1 X122.72956 Y129.84345 Z32.79277 E0.08246 F2400.00000
G1 X137.26013 Y130.08904 Z32.79974 E0.47958 F2400.00000
G1 X137.64600 Y129.71600 Z32.80000 E0.01771 F2400.00000
; Layers: 164
G0 X137.64600 Y129.71600 Z32.80000 F2400.00000
G1 X136.75101 Y182.59500 Z32.82536 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z32.83389 E0.58709 F2400.00000
G1 X119.85800 Y129.41499 Z32.85925 E1.74526 F2400.00000
G1 X122.64300 Y129.46201 Z32.86058 E0.09192 F2400.00000
G1 X137.64600 Y129.71600 Z32.86778 E0.49517 F2400.00000
G1 X136.87426 Y130.46205 Z32.86829 E0.03542 F2400.00000
G1 X136.00496 Y181.82327 Z32.89293 E1.69516 F2400.00000
G1 X119.73473 Y181.54796 Z32.90073 E0.53699 F2400.00000
G1 X120.60405 Y130.18670 Z32.92536 E1.69516 F2400.00000
G1 X122.63017 Y130.22090 Z32.92633 E0.06687 F2400.00000
G1 X136.87426 Y130.46205 Z32.93316 E0.47012 F2400.00000
G1 X137.26013 Y130.08903 Z32.93342 E0.01771 F2400.00000
G1 X136.37798 Y182.20913 Z32.95841 E1.72021 F2400.00000
G1 X119.34887 Y181.92098 Z32.96658 E0.56204 F2400.00000
G1 X120.23103 Y129.80084 Z32.99158 E1.72021 F2400.00000
G1 X122.63658 Y129.84145 Z32.99273 E0.07939 F2400.00000
G1 X137.26013 Y130.08903 Z32.99974 E0.48265 F2400.00000
G1 X137.64600 Y129.71600 Z33.00000 E0.01771 F2400.00000
; Layers: 165
G0 X137.64600 Y129.71600 Z33.00000 F2400.00000
G1 X136.75101 Y182.59500 Z33.02536 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z33.03389 E0.58709 F2400.00000
G1 X119.85800 Y129.41499 Z33.05925 E1.74526 F2400.00000
G1 X122.55000 Y129.46001 Z33.06054 E0.08885 F2400.00000
G1 X137.64600 Y129.71600 Z33.06778 E0.49824 F2400.00000
G1 X136.87426 Y130.46203 Z33.06829 E0.03542 F2400.00000
G1 X136.00496 Y181.82327 Z33.09293 E1.69516 F2400.00000
G1 X119.73473 Y181.54796 Z33.10073 E0.53699 F2400.00000
G1 X120.60405 Y130.18657 Z33.12536 E1.69517 F2400.00000
G1 X122.53722 Y130.21890 Z33.12629 E0.06380 F2400.00000
G1 X136.87426 Y130.46203 Z33.13316 E0.47319 F2400.00000
G1 X137.26013 Y130.08901 Z33.13342 E0.01771 F2400.00000
G1 X136.37798 Y182.20913 Z33.15842 E1.72021 F2400.00000
G1 X119.34887 Y181.92098 Z33.16658 E0.56204 F2400.00000
G1 X120.23103 Y129.80078 Z33.19158 E1.72021 F2400.00000
G1 X122.54361 Y129.83945 Z33.19269 E0.07633 F2400.00000
G1 X137.26013 Y130.08901 Z33.19974 E0.48571 F2400.00000
G1 X137.64600 Y129.71600 Z33.20000 E0.01771 F2400.00000
; Layers: 166
G0 X137.64600 Y129.71600 Z33.20000 F2400.00000
G1 X136.75101 Y182.59500 Z33.22536 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z33.23389 E0.58709 F2400.00000
G1 X119.85800 Y129.41499 Z33.25925 E1.74526 F2400.00000
G1 X122.45800 Y129.45900 Z33.26050 E0.08581 F2400.00000
G1 X137.64600 Y129.71600 Z33.26778 E0.50128 F2400.00000
G1 X136.87426 Y130.46205 Z33.26830 E0.03542 F2400.00000
G1 X136.00496 Y181.82327 Z33.29293 E1.69516 F2400.00000
G1 X119.73473 Y181.54796 Z33.30073 E0.53699 F2400.00000
G1 X120.60405 Y130.18673 Z33.32536 E1.69516 F2400.00000
G1 X122.44516 Y130.21789 Z33.32624 E0.06077 F2400.00000
G1 X136.87426 Y130.46205 Z33.33316 E0.47623 F2400.00000
G1 X137.26013 Y130.08903 Z33.33342 E0.01771 F2400.00000
G1 X136.37798 Y182.20913 Z33.35842 E1.72021 F2400.00000
G1 X119.34887 Y181.92098 Z33.36658 E0.56204 F2400.00000
G1 X120.23103 Y129.80086 Z33.39158 E1.72021 F2400.00000
G1 X122.45158 Y129.83845 Z33.39264 E0.07329 F2400.00000
G1 X137.26013 Y130.08903 Z33.39974 E0.48875 F2400.00000
G1 X137.64600 Y129.71600 Z33.40000 E0.01771 F2400.00000
G1 X137.64500 Y129.71600 Z33.40000 E0.00003 F2400.00000
; Layers: 167
G0 X137.64500 Y129.71600 Z33.40000 F2400.00000
G1 X136.75101 Y182.59500 Z33.42536 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z33.43389 E0.58709 F2400.00000
G1 X119.85800 Y129.41499 Z33.45925 E1.74526 F2400.00000
G1 X122.36500 Y129.45700 Z33.46045 E0.08274 F2400.00000
G1 X137.64500 Y129.71600 Z33.46778 E0.50431 F2400.00000
G1 X136.87328 Y130.46203 Z33.46829 E0.03542 F2400.00000
G1 X136.00495 Y181.82327 Z33.49292 E1.69516 F2400.00000
G1 X119.73473 Y181.54796 Z33.50073 E0.53699 F2400.00000
G1 X120.60405 Y130.18660 Z33.52536 E1.69517 F2400.00000
G1 X122.35221 Y130.21589 Z33.52620 E0.05770 F2400.00000
G1 X136.87328 Y130.46203 Z33.53316 E0.47926 F2400.00000
G1 X137.25914 Y130.08902 Z33.53342 E0.01771 F2400.00000
G1 X136.37798 Y182.20913 Z33.55841 E1.72021 F2400.00000
G1 X119.34887 Y181.92098 Z33.56658 E0.56204 F2400.00000
G1 X120.23103 Y129.80080 Z33.59157 E1.72021 F2400.00000
G1 X122.35860 Y129.83645 Z33.59260 E0.07022 F2400.00000
G1 X137.25914 Y130.08902 Z33.59974 E0.49179 F2400.00000
G1 X137.64500 Y129.71600 Z33.60000 E0.01771 F2400.00000
; Layers: 168
G0 X137.64500 Y129.71600 Z33.60000 F2400.00000
G1 X136.75000 Y182.59500 Z33.62536 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z33.63389 E0.58706 F2400.00000
G1 X119.85800 Y129.41499 Z33.65925 E1.74526 F2400.00000
G1 X122.27200 Y129.45599 Z33.66041 E0.07967 F2400.00000
G1 X137.64500 Y129.71600 Z33.66778 E0.50738 F2400.00000
G1 X136.87327 Y130.46206 Z33.66829 E0.03542 F2400.00000
G1 X136.00395 Y181.82327 Z33.69292 E1.69516 F2400.00000
G1 X119.73473 Y181.54796 Z33.70073 E0.53696 F2400.00000
G1 X120.60405 Y130.18677 Z33.72536 E1.69516 F2400.00000
G1 X122.25914 Y130.21488 Z33.72615 E0.05463 F2400.00000
G1 X136.87327 Y130.46206 Z33.73316 E0.48234 F2400.00000
G1 X137.25914 Y130.08903 Z33.73342 E0.01771 F2400.00000
G1 X136.37698 Y182.20913 Z33.75841 E1.72021 F2400.00000
G1 X119.34887 Y181.92098 Z33.76658 E0.56201 F2400.00000
G1 X120.23102 Y129.80088 Z33.79158 E1.72021 F2400.00000
G1 X122.26557 Y129.83544 Z33.79255 E0.06715 F2400.00000
G1 X137.25914 Y130.08903 Z33.79974 E0.49486 F2400.00000
G1 X137.64500 Y129.71600 Z33.80000 E0.01771 F2400.00000
; Layers: 169
G0 X137.64500 Y129.71600 Z33.80000 F2400.00000
G1 X136.75000 Y182.59500 Z33.82536 E1.74526 F2400.00000
G1 X118.96300 Y182.29401 Z33.83389 E0.58706 F2400.00000
G1 X119.85700 Y129.41499 Z33.85925 E1.74526 F2400.00000
G1 X122.18000 Y129.45399 Z33.86036 E0.07667 F2400.00000
G1 X137.64500 Y129.71600 Z33.86778 E0.51042 F2400.00000
G1 X136.87327 Y130.46204 Z33.86829 E0.03542 F2400.00000
G1 X136.00395 Y181.82327 Z33.89293 E1.69516 F2400.00000
G1 X119.73472 Y181.54796 Z33.90073 E0.53696 F2400.00000
G1 X120.60307 Y130.18663 Z33.92536 E1.69517 F2400.00000
G1 X122.16720 Y130.21289 Z33.92611 E0.05162 F2400.00000
G1 X136.87327 Y130.46204 Z33.93316 E0.48537 F2400.00000
G1 X137.25914 Y130.08902 Z33.93342 E0.01771 F2400.00000
G1 X136.37698 Y182.20913 Z33.95841 E1.72021 F2400.00000
G1 X119.34886 Y181.92098 Z33.96658 E0.56201 F2400.00000
G1 X120.23003 Y129.80081 Z33.99158 E1.72021 F2400.00000
G1 X122.17360 Y129.83344 Z33.99251 E0.06415 F2400.00000
G1 X137.25914 Y130.08902 Z33.99974 E0.49789 F2400.00000
G1 X137.64500 Y129.71600 Z34.00000 E0.01771 F2400.00000
; Layers: 170
G0 X137.64500 Y129.71600 Z34.00000 F2400.00000
G1 X136.75000 Y182.59500 Z34.02536 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z34.03389 E0.58709 F2400.00000
G1 X119.85700 Y129.41499 Z34.05925 E1.74526 F2400.00000
G1 X122.08700 Y129.45300 Z34.06032 E0.07360 F2400.00000
G1 X137.64500 Y129.71600 Z34.06778 E0.51349 F2400.00000
G1 X136.87327 Y130.46207 Z34.06829 E0.03542 F2400.00000
G1 X136.00395 Y181.82327 Z34.09293 E1.69516 F2400.00000
G1 X119.73373 Y181.54796 Z34.10073 E0.53699 F2400.00000
G1 X120.60305 Y130.18682 Z34.12536 E1.69516 F2400.00000
G1 X122.07412 Y130.21189 Z34.12607 E0.04855 F2400.00000
G1 X136.87327 Y130.46207 Z34.13316 E0.48844 F2400.00000
G1 X137.25914 Y130.08903 Z34.13342 E0.01771 F2400.00000
G1 X136.37698 Y182.20913 Z34.15842 E1.72021 F2400.00000
G1 X119.34787 Y181.92098 Z34.16658 E0.56204 F2400.00000
G1 X120.23002 Y129.80091 Z34.19158 E1.72021 F2400.00000
G1 X122.08056 Y129.83245 Z34.19246 E0.06108 F2400.00000
G1 X137.25914 Y130.08903 Z34.19974 E0.50096 F2400.00000
G1 X137.64500 Y129.71600 Z34.20000 E0.01771 F2400.00000
; Layers: 171
G0 X137.64500 Y129.71600 Z34.20000 F2400.00000
G1 X136.75000 Y182.59500 Z34.22536 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z34.23389 E0.58709 F2400.00000
G1 X119.85700 Y129.41499 Z34.25925 E1.74526 F2400.00000
G1 X121.99500 Y129.45100 Z34.26028 E0.07056 F2400.00000
G1 X137.64500 Y129.71600 Z34.26778 E0.51652 F2400.00000
G1 X136.87327 Y130.46204 Z34.26830 E0.03542 F2400.00000
G1 X136.00395 Y181.82327 Z34.29293 E1.69516 F2400.00000
G1 X119.73373 Y181.54796 Z34.30073 E0.53699 F2400.00000
G1 X120.60305 Y130.18667 Z34.32536 E1.69517 F2400.00000
G1 X121.98219 Y130.20990 Z34.32602 E0.04552 F2400.00000
G1 X136.87327 Y130.46204 Z34.33316 E0.49148 F2400.00000
G1 X137.25914 Y130.08902 Z34.33342 E0.01771 F2400.00000
G1 X136.37698 Y182.20913 Z34.35842 E1.72021 F2400.00000
G1 X119.34787 Y181.92098 Z34.36658 E0.56204 F2400.00000
G1 X120.23003 Y129.80083 Z34.39158 E1.72021 F2400.00000
G1 X121.98859 Y129.83045 Z34.39242 E0.05804 F2400.00000
G1 X137.25914 Y130.08902 Z34.39974 E0.50400 F2400.00000
G1 X137.64500 Y129.71600 Z34.40000 E0.01771 F2400.00000
; Layers: 172
G0 X137.64500 Y129.71600 Z34.40000 F2400.00000
G1 X136.75000 Y182.59500 Z34.42536 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z34.43389 E0.58709 F2400.00000
G1 X119.85700 Y129.41499 Z34.45925 E1.74526 F2400.00000
G1 X121.90200 Y129.44901 Z34.46023 E0.06749 F2400.00000
G1 X137.64500 Y129.71600 Z34.46778 E0.51959 F2400.00000
G1 X136.87327 Y130.46202 Z34.46829 E0.03542 F2400.00000
G1 X136.00395 Y181.82327 Z34.49292 E1.69516 F2400.00000
G1 X119.73373 Y181.54796 Z34.50073 E0.53699 F2400.00000
G1 X120.60305 Y130.18651 Z34.52536 E1.69517 F2400.00000
G1 X121.88925 Y130.20790 Z34.52597 E0.04245 F2400.00000
G1 X136.87327 Y130.46202 Z34.53316 E0.49454 F2400.00000
G1 X137.25914 Y130.08901 Z34.53342 E0.01771 F2400.00000
G1 X136.37698 Y182.20913 Z34.55841 E1.72021 F2400.00000
G1 X119.34787 Y181.92098 Z34.56658 E0.56204 F2400.00000
G1 X120.23003 Y129.80075 Z34.59157 E1.72021 F2400.00000
G1 X121.89563 Y129.82845 Z34.59237 E0.05497 F2400.00000
G1 X137.25914 Y130.08901 Z34.59974 E0.50707 F2400.00000
G1 X137.64500 Y129.71600 Z34.60000 E0.01771 F2400.00000
; Layers: 173
G0 X137.64500 Y129.71600 Z34.60000 F2400.00000
G1 X136.75000 Y182.59500 Z34.62536 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z34.63389 E0.58709 F2400.00000
G1 X119.85700 Y129.41499 Z34.65925 E1.74526 F2400.00000
G1 X121.80900 Y129.44800 Z34.66018 E0.06443 F2400.00000
G1 X137.64500 Y129.71600 Z34.66778 E0.52266 F2400.00000
G1 X136.87327 Y130.46205 Z34.66829 E0.03542 F2400.00000
G1 X136.00395 Y181.82327 Z34.69292 E1.69516 F2400.00000
G1 X119.73373 Y181.54796 Z34.70073 E0.53699 F2400.00000
G1 X120.60305 Y130.18672 Z34.72536 E1.69516 F2400.00000
G1 X121.79616 Y130.20689 Z34.72593 E0.03938 F2400.00000
G1 X136.87327 Y130.46205 Z34.73316 E0.49762 F2400.00000
G1 X137.25914 Y130.08903 Z34.73342 E0.01771 F2400.00000
G1 X136.37698 Y182.20913 Z34.75841 E1.72021 F2400.00000
G1 X119.34787 Y181.92098 Z34.76658 E0.56204 F2400.00000
G1 X120.23003 Y129.80085 Z34.79158 E1.72021 F2400.00000
G1 X121.80258 Y129.82744 Z34.79233 E0.05190 F2400.00000
G1 X137.25914 Y130.08903 Z34.79974 E0.51014 F2400.00000
G1 X137.64500 Y129.71600 Z34.80000 E0.01771 F2400.00000
; Layers: 174
G0 X137.64500 Y129.71600 Z34.80000 F2400.00000
G1 X136.75000 Y182.59500 Z34.82536 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z34.83389 E0.58709 F2400.00000
G1 X119.85700 Y129.41499 Z34.85925 E1.74526 F2400.00000
G1 X121.71700 Y129.44600 Z34.86014 E0.06139 F2400.00000
G1 X137.64500 Y129.71600 Z34.86778 E0.52570 F2400.00000
G1 X136.87327 Y130.46203 Z34.86829 E0.03542 F2400.00000
G1 X136.00395 Y181.82327 Z34.89293 E1.69516 F2400.00000
G1 X119.73373 Y181.54796 Z34.90073 E0.53699 F2400.00000
G1 X120.60305 Y130.18654 Z34.92536 E1.69517 F2400.00000
G1 X121.70425 Y130.20489 Z34.92589 E0.03634 F2400.00000
G1 X136.87327 Y130.46203 Z34.93316 E0.50065 F2400.00000
G1 X137.25914 Y130.08902 Z34.93342 E0.01771 F2400.00000
G1 X136.37698 Y182.20913 Z34.95841 E1.72021 F2400.00000
G1 X119.34787 Y181.92098 Z34.96658 E0.56204 F2400.00000
G1 X120.23003 Y129.80076 Z34.99158 E1.72021 F2400.00000
G1 X121.71062 Y129.82545 Z34.99229 E0.04887 F2400.00000
G1 X137.25914 Y130.08902 Z34.99974 E0.51317 F2400.00000
G1 X137.64500 Y129.71600 Z35.00000 E0.01771 F2400.00000
; Layers: 175
G0 X137.64500 Y129.71600 Z35.00000 F2400.00000
G1 X136.75000 Y182.59500 Z35.02536 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z35.03389 E0.58709 F2400.00000
G1 X119.85700 Y129.41499 Z35.05925 E1.74526 F2400.00000
G1 X121.62400 Y129.44501 Z35.06010 E0.05832 F2400.00000
G1 X137.64500 Y129.71600 Z35.06778 E0.52877 F2400.00000
G1 X136.87327 Y130.46206 Z35.06829 E0.03542 F2400.00000
G1 X136.00395 Y181.82327 Z35.09293 E1.69516 F2400.00000
G1 X119.73373 Y181.54796 Z35.10073 E0.53699 F2400.00000
G1 X120.60305 Y130.18678 Z35.12536 E1.69516 F2400.00000
G1 X121.61114 Y130.20390 Z35.12584 E0.03327 F2400.00000
G1 X136.87327 Y130.46206 Z35.13316 E0.50372 F2400.00000
G1 X137.25914 Y130.08903 Z35.13342 E0.01771 F2400.00000
G1 X136.37698 Y182.20913 Z35.15842 E1.72021 F2400.00000
G1 X119.34787 Y181.92098 Z35.16658 E0.56204 F2400.00000
G1 X120.23003 Y129.80088 Z35.19158 E1.72021 F2400.00000
G1 X121.61757 Y129.82445 Z35.19224 E0.04580 F2400.00000
G1 X137.25914 Y130.08903 Z35.19974 E0.51625 F2400.00000
G1 X137.64500 Y129.71600 Z35.20000 E0.01771 F2400.00000
; Layers: 176
G0 X137.64500 Y129.71600 Z35.20000 F2400.00000
G1 X136.75000 Y182.59500 Z35.22536 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z35.23389 E0.58709 F2400.00000
G1 X119.85700 Y129.41499 Z35.25925 E1.74526 F2400.00000
G1 X121.53100 Y129.44299 Z35.26005 E0.05525 F2400.00000
G1 X137.64500 Y129.71600 Z35.26778 E0.53184 F2400.00000
G1 X136.87327 Y130.46204 Z35.26830 E0.03542 F2400.00000
G1 X136.00395 Y181.82327 Z35.29293 E1.69516 F2400.00000
G1 X119.73373 Y181.54796 Z35.30073 E0.53699 F2400.00000
G1 X120.60305 Y130.18658 Z35.32536 E1.69517 F2400.00000
G1 X121.51822 Y130.20189 Z35.32580 E0.03020 F2400.00000
G1 X136.87327 Y130.46204 Z35.33316 E0.50679 F2400.00000
G1 X137.25914 Y130.08902 Z35.33342 E0.01771 F2400.00000
G1 X136.37698 Y182.20913 Z35.35842 E1.72021 F2400.00000
G1 X119.34787 Y181.92098 Z35.36658 E0.56204 F2400.00000
G1 X120.23003 Y129.80079 Z35.39158 E1.72021 F2400.00000
G1 X121.52461 Y129.82244 Z35.39220 E0.04273 F2400.00000
G1 X137.25914 Y130.08902 Z35.39974 E0.51931 F2400.00000
G1 X137.64500 Y129.71600 Z35.40000 E0.01771 F2400.00000
G1 X137.64400 Y129.71600 Z35.40000 E0.00003 F2400.00000
; Layers: 177
G0 X137.64400 Y129.71600 Z35.40000 F2400.00000
G1 X136.75000 Y182.59500 Z35.42536 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z35.43389 E0.58709 F2400.00000
G1 X119.85700 Y129.41499 Z35.45925 E1.74526 F2400.00000
G1 X121.43900 Y129.44200 Z35.46001 E0.05221 F2400.00000
G1 X137.64400 Y129.71600 Z35.46778 E0.53484 F2400.00000
G1 X136.87228 Y130.46206 Z35.46829 E0.03542 F2400.00000
G1 X136.00394 Y181.82327 Z35.49292 E1.69516 F2400.00000
G1 X119.73373 Y181.54796 Z35.50073 E0.53699 F2400.00000
G1 X120.60305 Y130.18684 Z35.52536 E1.69516 F2400.00000
G1 X121.42611 Y130.20089 Z35.52575 E0.02717 F2400.00000
G1 X136.87228 Y130.46206 Z35.53316 E0.50980 F2400.00000
G1 X137.25814 Y130.08903 Z35.53342 E0.01771 F2400.00000
G1 X136.37697 Y182.20913 Z35.55841 E1.72021 F2400.00000
G1 X119.34787 Y181.92098 Z35.56658 E0.56204 F2400.00000
G1 X120.23002 Y129.80092 Z35.59157 E1.72021 F2400.00000
G1 X121.43256 Y129.82145 Z35.59215 E0.03969 F2400.00000
G1 X137.25814 Y130.08903 Z35.59974 E0.52232 F2400.00000
G1 X137.64400 Y129.71600 Z35.60000 E0.01771 F2400.00000
; Layers: 178
G0 X137.64400 Y129.71600 Z35.60000 F2400.00000
G1 X136.74899 Y182.59500 Z35.62536 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z35.63389 E0.58705 F2400.00000
G1 X119.85700 Y129.41499 Z35.65925 E1.74526 F2400.00000
G1 X121.34600 Y129.44000 Z35.65996 E0.04914 F2400.00000
G1 X137.64400 Y129.71600 Z35.66778 E0.53791 F2400.00000
G1 X136.87226 Y130.46204 Z35.66829 E0.03542 F2400.00000
G1 X136.00295 Y181.82327 Z35.69292 E1.69516 F2400.00000
G1 X119.73373 Y181.54796 Z35.70073 E0.53696 F2400.00000
G1 X120.60305 Y130.18663 Z35.72536 E1.69517 F2400.00000
G1 X121.33320 Y130.19889 Z35.72571 E0.02410 F2400.00000
G1 X136.87226 Y130.46204 Z35.73316 E0.51286 F2400.00000
G1 X137.25813 Y130.08902 Z35.73342 E0.01771 F2400.00000
G1 X136.37597 Y182.20913 Z35.75841 E1.72021 F2400.00000
G1 X119.34787 Y181.92098 Z35.76658 E0.56201 F2400.00000
G1 X120.23003 Y129.80081 Z35.79158 E1.72021 F2400.00000
G1 X121.33960 Y129.81945 Z35.79211 E0.03662 F2400.00000
G1 X137.25813 Y130.08902 Z35.79974 E0.52539 F2400.00000
G1 X137.64400 Y129.71600 Z35.80000 E0.01771 F2400.00000
; Layers: 179
G0 X137.64400 Y129.71600 Z35.80000 F2400.00000
G1 X136.74899 Y182.59500 Z35.82536 E1.74526 F2400.00000
G1 X118.96200 Y182.29401 Z35.83389 E0.58705 F2400.00000
G1 X119.85600 Y129.41499 Z35.85925 E1.74526 F2400.00000
G1 X121.25400 Y129.43800 Z35.85992 E0.04614 F2400.00000
G1 X137.64400 Y129.71600 Z35.86778 E0.54095 F2400.00000
G1 X136.87226 Y130.46202 Z35.86829 E0.03542 F2400.00000
G1 X136.00295 Y181.82327 Z35.89293 E1.69516 F2400.00000
G1 X119.73372 Y181.54796 Z35.90073 E0.53696 F2400.00000
G1 X120.60207 Y130.18638 Z35.92536 E1.69517 F2400.00000
G1 X121.24132 Y130.19690 Z35.92567 E0.02110 F2400.00000
G1 X136.87226 Y130.46202 Z35.93316 E0.51590 F2400.00000
G1 X137.25813 Y130.08901 Z35.93342 E0.01771 F2400.00000
G1 X136.37597 Y182.20913 Z35.95841 E1.72021 F2400.00000
G1 X119.34786 Y181.92098 Z35.96658 E0.56201 F2400.00000
G1 X120.22904 Y129.80068 Z35.99158 E1.72022 F2400.00000
G1 X121.24766 Y129.81745 Z35.99206 E0.03362 F2400.00000
G1 X137.25813 Y130.08901 Z35.99974 E0.52842 F2400.00000
G1 X137.64400 Y129.71600 Z36.00000 E0.01771 F2400.00000
; Layers: 180
G0 X137.64400 Y129.71600 Z36.00000 F2400.00000
G1 X136.74899 Y182.59500 Z36.02536 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z36.03389 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z36.05925 E1.74526 F2400.00000
G1 X121.16100 Y129.43700 Z36.05988 E0.04307 F2400.00000
G1 X137.64400 Y129.71600 Z36.06778 E0.54402 F2400.00000
G1 X136.87226 Y130.46205 Z36.06829 E0.03542 F2400.00000
G1 X136.00295 Y181.82327 Z36.09293 E1.69516 F2400.00000
G1 X119.73273 Y181.54796 Z36.10073 E0.53699 F2400.00000
G1 X120.60205 Y130.18668 Z36.12536 E1.69517 F2400.00000
G1 X121.14818 Y130.19589 Z36.12562 E0.01802 F2400.00000
G1 X136.87226 Y130.46205 Z36.13316 E0.51897 F2400.00000
G1 X137.25813 Y130.08903 Z36.13342 E0.01771 F2400.00000
G1 X136.37597 Y182.20913 Z36.15842 E1.72021 F2400.00000
G1 X119.34687 Y181.92098 Z36.16658 E0.56204 F2400.00000
G1 X120.22903 Y129.80084 Z36.19158 E1.72021 F2400.00000
G1 X121.15459 Y129.81644 Z36.19202 E0.03055 F2400.00000
G1 X137.25813 Y130.08903 Z36.19974 E0.53149 F2400.00000
G1 X137.64400 Y129.71600 Z36.20000 E0.01771 F2400.00000
; Layers: 181
G0 X137.64400 Y129.71600 Z36.20000 F2400.00000
G1 X136.74899 Y182.59500 Z36.22536 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z36.23389 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z36.25925 E1.74526 F2400.00000
G1 X121.06800 Y129.43500 Z36.25983 E0.04000 F2400.00000
G1 X137.64400 Y129.71600 Z36.26778 E0.54709 F2400.00000
G1 X136.87226 Y130.46203 Z36.26830 E0.03542 F2400.00000
G1 X136.00295 Y181.82327 Z36.29293 E1.69516 F2400.00000
G1 X119.73273 Y181.54796 Z36.30073 E0.53699 F2400.00000
G1 X120.60205 Y130.18641 Z36.32536 E1.69517 F2400.00000
G1 X121.05531 Y130.19389 Z36.32558 E0.01496 F2400.00000
G1 X136.87226 Y130.46203 Z36.33316 E0.52203 F2400.00000
G1 X137.25813 Y130.08902 Z36.33342 E0.01771 F2400.00000
G1 X136.37597 Y182.20913 Z36.35842 E1.72021 F2400.00000
G1 X119.34687 Y181.92098 Z36.36658 E0.56204 F2400.00000
G1 X120.22903 Y129.80070 Z36.39158 E1.72022 F2400.00000
G1 X121.06165 Y129.81444 Z36.39198 E0.02748 F2400.00000
G1 X137.25813 Y130.08902 Z36.39974 E0.53456 F2400.00000
G1 X137.64400 Y129.71600 Z36.40000 E0.01771 F2400.00000
; Layers: 182
G0 X137.64400 Y129.71600 Z36.40000 F2400.00000
G1 X136.74899 Y182.59500 Z36.42536 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z36.43389 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z36.45925 E1.74526 F2400.00000
G1 X120.97600 Y129.43401 Z36.45978 E0.03697 F2400.00000
G1 X137.64400 Y129.71600 Z36.46778 E0.55012 F2400.00000
G1 X136.87226 Y130.46206 Z36.46829 E0.03542 F2400.00000
G1 X136.00295 Y181.82327 Z36.49292 E1.69516 F2400.00000
G1 X119.73273 Y181.54796 Z36.50073 E0.53699 F2400.00000
G1 X120.60205 Y130.18677 Z36.52536 E1.69516 F2400.00000
G1 X120.96314 Y130.19290 Z36.52553 E0.01192 F2400.00000
G1 X136.87226 Y130.46206 Z36.53316 E0.52508 F2400.00000
G1 X137.25813 Y130.08903 Z36.53342 E0.01771 F2400.00000
G1 X136.37597 Y182.20913 Z36.55841 E1.72021 F2400.00000
G1 X119.34687 Y181.92098 Z36.56658 E0.56204 F2400.00000
G1 X120.22903 Y129.80088 Z36.59157 E1.72021 F2400.00000
G1 X120.96957 Y129.81345 Z36.59193 E0.02444 F2400.00000
G1 X137.25813 Y130.08903 Z36.59974 E0.53760 F2400.00000
G1 X137.64400 Y129.71600 Z36.60000 E0.01771 F2400.00000
; Layers: 183
G0 X137.64400 Y129.71600 Z36.60000 F2400.00000
G1 X136.74899 Y182.59500 Z36.62536 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z36.63389 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z36.65925 E1.74526 F2400.00000
G1 X120.88300 Y129.43201 Z36.65974 E0.03390 F2400.00000
G1 X137.64400 Y129.71600 Z36.66778 E0.55319 F2400.00000
G1 X136.87226 Y130.46204 Z36.66829 E0.03542 F2400.00000
G1 X136.00295 Y181.82327 Z36.69292 E1.69516 F2400.00000
G1 X119.73273 Y181.54796 Z36.70073 E0.53699 F2400.00000
G1 X120.60205 Y130.18646 Z36.72536 E1.69517 F2400.00000
G1 X120.87029 Y130.19090 Z36.72549 E0.00885 F2400.00000
G1 X136.87226 Y130.46204 Z36.73316 E0.52814 F2400.00000
G1 X137.25813 Y130.08902 Z36.73342 E0.01771 F2400.00000
G1 X136.37597 Y182.20913 Z36.75841 E1.72021 F2400.00000
G1 X119.34687 Y181.92098 Z36.76658 E0.56204 F2400.00000
G1 X120.22903 Y129.80072 Z36.79158 E1.72022 F2400.00000
G1 X120.87665 Y129.81145 Z36.79189 E0.02137 F2400.00000
G1 X137.25813 Y130.08902 Z36.79974 E0.54067 F2400.00000
G1 X137.64400 Y129.71600 Z36.80000 E0.01771 F2400.00000
; Layers: 184
G0 X137.64400 Y129.71600 Z36.80000 F2400.00000
G1 X136.74899 Y182.59500 Z36.82536 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z36.83389 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z36.85925 E1.74526 F2400.00000
G1 X120.79100 Y129.43100 Z36.85970 E0.03086 F2400.00000
G1 X137.64400 Y129.71600 Z36.86778 E0.55623 F2400.00000
G1 X136.87226 Y130.46206 Z36.86829 E0.03542 F2400.00000
G1 X136.00295 Y181.82327 Z36.89293 E1.69516 F2400.00000
G1 X119.73273 Y181.54796 Z36.90073 E0.53699 F2400.00000
G1 X120.60205 Y130.18688 Z36.92536 E1.69516 F2400.00000
G1 X120.77809 Y130.18989 Z36.92544 E0.00581 F2400.00000
G1 X136.87226 Y130.46206 Z36.93316 E0.53118 F2400.00000
G1 X137.25813 Y130.08903 Z36.93342 E0.01771 F2400.00000
G1 X136.37597 Y182.20913 Z36.95841 E1.72021 F2400.00000
G1 X119.34687 Y181.92098 Z36.96658 E0.56204 F2400.00000
G1 X120.22902 Y129.80093 Z36.99158 E1.72021 F2400.00000
G1 X120.78454 Y129.81044 Z36.99184 E0.01833 F2400.00000
G1 X137.25813 Y130.08903 Z36.99974 E0.54371 F2400.00000
G1 X137.64400 Y129.71600 Z37.00000 E0.01771 F2400.00000
; Layers: 185
G0 X137.64400 Y129.71600 Z37.00000 F2400.00000
G1 X136.74899 Y182.59500 Z37.02536 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z37.03389 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z37.05925 E1.74526 F2400.00000
G1 X120.69800 Y129.42900 Z37.05965 E0.02779 F2400.00000
G1 X137.64400 Y129.71600 Z37.06778 E0.55930 F2400.00000
G1 X136.87226 Y130.46204 Z37.06829 E0.03542 F2400.00000
G1 X136.00295 Y181.82327 Z37.09293 E1.69516 F2400.00000
G1 X119.73273 Y181.54796 Z37.10073 E0.53699 F2400.00000
G1 X120.60205 Y130.18651 Z37.12536 E1.69517 F2400.00000
G1 X120.68526 Y130.18789 Z37.12540 E0.00275 F2400.00000
G1 X136.87226 Y130.46204 Z37.13316 E0.53425 F2400.00000
G1 X137.25813 Y130.08902 Z37.13342 E0.01771 F2400.00000
G1 X136.37597 Y182.20913 Z37.15842 E1.72021 F2400.00000
G1 X119.34687 Y181.92098 Z37.16658 E0.56204 F2400.00000
G1 X120.22903 Y129.80075 Z37.19158 E1.72021 F2400.00000
G1 X120.69163 Y129.80845 Z37.19180 E0.01527 F2400.00000
G1 X137.25813 Y130.08902 Z37.19974 E0.54677 F2400.00000
G1 X137.64400 Y129.71600 Z37.20000 E0.01771 F2400.00000
; Layers: 186
G0 X137.64400 Y129.71600 Z37.20000 F2400.00000
G1 X136.74899 Y182.59500 Z37.22536 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z37.23389 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z37.25925 E1.74526 F2400.00000
G1 X120.60500 Y129.42700 Z37.25961 E0.02472 F2400.00000
G1 X137.64400 Y129.71600 Z37.26778 E0.56237 F2400.00000
G1 X136.87226 Y130.46202 Z37.26830 E0.03542 F2400.00000
G1 X136.00295 Y181.82327 Z37.29293 E1.69516 F2400.00000
G1 X119.73273 Y181.54796 Z37.30073 E0.53699 F2400.00000
G1 X120.60206 Y130.18606 Z37.32536 E1.69519 F2400.00000
G1 X136.87226 Y130.46202 Z37.33316 E0.53699 F2400.00000
G1 X137.25813 Y130.08901 Z37.33342 E0.01771 F2400.00000
G1 X136.37597 Y182.20913 Z37.35842 E1.72021 F2400.00000
G1 X119.34687 Y181.92098 Z37.36658 E0.56204 F2400.00000
G1 X120.22903 Y129.80052 Z37.39158 E1.72022 F2400.00000
G1 X120.59874 Y129.80645 Z37.39175 E0.01220 F2400.00000
G1 X137.25813 Y130.08901 Z37.39974 E0.54984 F2400.00000
G1 X137.64400 Y129.71600 Z37.40000 E0.01771 F2400.00000
; Layers: 187
G0 X137.64400 Y129.71600 Z37.40000 F2400.00000
G1 X136.74899 Y182.59500 Z37.42536 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z37.43389 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z37.45925 E1.74526 F2400.00000
G1 X120.51300 Y129.42599 Z37.45956 E0.02168 F2400.00000
G1 X137.64400 Y129.71600 Z37.46778 E0.56540 F2400.00000
G1 X136.87226 Y130.46205 Z37.46829 E0.03542 F2400.00000
G1 X136.00295 Y181.82327 Z37.49292 E1.69516 F2400.00000
G1 X119.73273 Y181.54796 Z37.50073 E0.53699 F2400.00000
G1 X120.60205 Y130.18661 Z37.52536 E1.69517 F2400.00000
G1 X136.87226 Y130.46205 Z37.53316 E0.53699 F2400.00000
G1 X137.25813 Y130.08903 Z37.53342 E0.01771 F2400.00000
G1 X136.37597 Y182.20913 Z37.55841 E1.72021 F2400.00000
G1 X119.34687 Y181.92098 Z37.56658 E0.56204 F2400.00000
G1 X120.22903 Y129.80079 Z37.59157 E1.72021 F2400.00000
G1 X120.50661 Y129.80544 Z37.59171 E0.00916 F2400.00000
G1 X137.25813 Y130.08903 Z37.59974 E0.55288 F2400.00000
G1 X137.64400 Y129.71600 Z37.60000 E0.01771 F2400.00000
G1 X137.64301 Y129.71600 Z37.60000 E0.00003 F2400.00000
; Layers: 188
G0 X137.64301 Y129.71600 Z37.60000 F2400.00000
G1 X136.74899 Y182.59500 Z37.62536 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z37.63389 E0.58709 F2400.00000
G1 X119.85600 Y129.41499 Z37.65925 E1.74526 F2400.00000
G1 X120.42000 Y129.42400 Z37.65952 E0.01861 F2400.00000
G1 X137.64301 Y129.71600 Z37.66778 E0.56844 F2400.00000
G1 X136.87128 Y130.46203 Z37.66829 E0.03542 F2400.00000
G1 X136.00293 Y181.82327 Z37.69292 E1.69516 F2400.00000
G1 X119.73273 Y181.54796 Z37.70073 E0.53699 F2400.00000
G1 X120.60206 Y130.18619 Z37.72536 E1.69518 F2400.00000
G1 X136.87128 Y130.46203 Z37.73316 E0.53696 F2400.00000
G1 X137.25714 Y130.08902 Z37.73342 E0.01771 F2400.00000
G1 X136.37596 Y182.20913 Z37.75841 E1.72021 F2400.00000
G1 X119.34687 Y181.92098 Z37.76658 E0.56204 F2400.00000
G1 X120.22903 Y129.80050 Z37.79158 E1.72022 F2400.00000
G1 X120.41375 Y129.80344 Z37.79166 E0.00610 F2400.00000
G1 X137.25714 Y130.08902 Z37.79974 E0.55591 F2400.00000
G1 X137.64301 Y129.71600 Z37.80000 E0.01771 F2400.00000
; Layers: 189
G0 X137.64301 Y129.71600 Z37.80000 F2400.00000
G1 X136.74800 Y182.59500 Z37.82536 E1.74526 F2400.00000
G1 X118.96100 Y182.29401 Z37.83389 E0.58706 F2400.00000
G1 X119.85500 Y129.41499 Z37.85925 E1.74526 F2400.00000
G1 X120.32700 Y129.42300 Z37.85948 E0.01558 F2400.00000
G1 X137.64301 Y129.71600 Z37.86778 E0.57151 F2400.00000
G1 X136.87127 Y130.46205 Z37.86829 E0.03542 F2400.00000
G1 X136.00195 Y181.82327 Z37.89293 E1.69516 F2400.00000
G1 X119.73272 Y181.54796 Z37.90073 E0.53696 F2400.00000
G1 X120.60106 Y130.18675 Z37.92536 E1.69516 F2400.00000
G1 X136.87127 Y130.46205 Z37.93316 E0.53699 F2400.00000
G1 X137.25714 Y130.08903 Z37.93342 E0.01771 F2400.00000
G1 X136.37498 Y182.20913 Z37.95841 E1.72021 F2400.00000
G1 X119.34686 Y181.92098 Z37.96658 E0.56201 F2400.00000
G1 X120.22803 Y129.80088 Z37.99158 E1.72021 F2400.00000
G1 X120.32057 Y129.80245 Z37.99162 E0.00305 F2400.00000
G1 X137.25714 Y130.08903 Z37.99974 E0.55899 F2400.00000
G1 X137.64301 Y129.71600 Z38.00000 E0.01771 F2400.00000
; Layers: 190
G0 X137.64301 Y129.71600 Z38.00000 F2400.00000
G1 X136.74800 Y182.59500 Z38.02536 E1.74526 F2400.00000
G1 X118.96000 Y182.29401 Z38.03389 E0.58709 F2400.00000
G1 X119.85500 Y129.41499 Z38.05925 E1.74526 F2400.00000
G1 X120.23500 Y129.42101 Z38.05943 E0.01254 F2400.00000
G1 X137.64301 Y129.71600 Z38.06778 E0.57455 F2400.00000
G1 X136.87127 Y130.46203 Z38.06829 E0.03542 F2400.00000
G1 X136.00195 Y181.82327 Z38.09293 E1.69516 F2400.00000
G1 X119.73174 Y181.54796 Z38.10073 E0.53699 F2400.00000
G1 X120.60106 Y130.18632 Z38.12536 E1.69518 F2400.00000
G1 X136.87127 Y130.46203 Z38.13316 E0.53699 F2400.00000
G1 X137.25714 Y130.08902 Z38.13342 E0.01771 F2400.00000
G1 X136.37498 Y182.20913 Z38.15841 E1.72021 F2400.00000
G1 X119.34587 Y181.92098 Z38.16658 E0.56204 F2400.00000
G1 X120.22803 Y129.80044 Z38.19158 E1.72022 F2400.00000
G1 X137.25714 Y130.08902 Z38.19974 E0.56204 F2400.00000
G1 X137.64301 Y129.71600 Z38.20000 E0.01771 F2400.00000
; Layers: 191
G0 X137.64301 Y129.71600 Z38.20000 F2400.00000
G1 X136.74800 Y182.59500 Z38.22536 E1.74526 F2400.00000
G1 X118.96000 Y182.29401 Z38.23389 E0.58709 F2400.00000
G1 X119.85500 Y129.41499 Z38.25925 E1.74526 F2400.00000
G1 X120.14200 Y129.42000 Z38.25939 E0.00947 F2400.00000
G1 X137.64301 Y129.71600 Z38.26778 E0.57762 F2400.00000
G1 X136.87127 Y130.46206 Z38.26830 E0.03542 F2400.00000
G1 X136.00195 Y181.82327 Z38.29293 E1.69516 F2400.00000
G1 X119.73174 Y181.54796 Z38.30073 E0.53699 F2400.00000
G1 X120.60105 Y130.18687 Z38.32536 E1.69516 F2400.00000
G1 X136.87127 Y130.46206 Z38.33316 E0.53699 F2400.00000
G1 X137.25714 Y130.08903 Z38.33342 E0.01771 F2400.00000
G1 X136.37498 Y182.20913 Z38.35842 E1.72021 F2400.00000
G1 X119.34587 Y181.92098 Z38.36658 E0.56204 F2400.00000
G1 X120.22802 Y129.80101 Z38.39158 E1.72021 F2400.00000
G1 X137.25714 Y130.08903 Z38.39974 E0.56204 F2400.00000
G1 X137.64301 Y129.71600 Z38.40000 E0.01771 F2400.00000
; Layers: 192
G0 X137.64301 Y129.71600 Z38.40000 F2400.00000
G1 X136.74800 Y182.59500 Z38.42536 E1.74526 F2400.00000
G1 X118.96000 Y182.29401 Z38.43389 E0.58709 F2400.00000
G1 X119.85500 Y129.41499 Z38.45925 E1.74526 F2400.00000
G1 X120.05000 Y129.41800 Z38.45934 E0.00644 F2400.00000
G1 X137.64301 Y129.71600 Z38.46778 E0.58065 F2400.00000
G1 X136.87127 Y130.46204 Z38.46829 E0.03542 F2400.00000
G1 X136.00195 Y181.82327 Z38.49292 E1.69516 F2400.00000
G1 X119.73174 Y181.54796 Z38.50073 E0.53699 F2400.00000
G1 X120.60105 Y130.18644 Z38.52536 E1.69517 F2400.00000
G1 X136.87127 Y130.46204 Z38.53316 E0.53699 F2400.00000
G1 X137.25714 Y130.08902 Z38.53342 E0.01771 F2400.00000
G1 X136.37498 Y182.20913 Z38.55841 E1.72021 F2400.00000
G1 X119.34587 Y181.92098 Z38.56658 E0.56204 F2400.00000
G1 X120.22803 Y129.80057 Z38.59157 E1.72022 F2400.00000
G1 X137.25714 Y130.08902 Z38.59974 E0.56204 F2400.00000
G1 X137.64301 Y129.71600 Z38.60000 E0.01771 F2400.00000
; Layers: 193
G0 X137.64301 Y129.71600 Z38.60000 F2400.00000
G1 X136.74800 Y182.59500 Z38.62536 E1.74526 F2400.00000
G1 X118.96000 Y182.29401 Z38.63389 E0.58709 F2400.00000
G1 X119.85500 Y129.41499 Z38.65925 E1.74526 F2400.00000
G1 X119.95700 Y129.41701 Z38.65930 E0.00337 F2400.00000
G1 X137.64301 Y129.71600 Z38.66778 E0.58372 F2400.00000
G1 X136.87127 Y130.46207 Z38.66829 E0.03542 F2400.00000
G1 X136.00195 Y181.82327 Z38.69292 E1.69516 F2400.00000
G1 X119.73174 Y181.54796 Z38.70073 E0.53699 F2400.00000
G1 X120.60105 Y130.18700 Z38.72536 E1.69515 F2400.00000
G1 X136.87127 Y130.46207 Z38.73316 E0.53699 F2400.00000
G1 X137.25714 Y130.08903 Z38.73342 E0.01771 F2400.00000
G1 X136.37498 Y182.20913 Z38.75841 E1.72021 F2400.00000
G1 X119.34587 Y181.92098 Z38.76658 E0.56204 F2400.00000
G1 X120.22802 Y129.80114 Z38.79158 E1.72020 F2400.00000
G1 X137.25714 Y130.08903 Z38.79974 E0.56204 F2400.00000
G1 X137.64301 Y129.71600 Z38.80000 E0.01771 F2400.00000
; Layers: 194
G0 X137.64301 Y129.71600 Z38.80000 F2400.00000
G1 X136.74800 Y182.59500 Z38.82536 E1.74526 F2400.00000
G1 X118.96000 Y182.29401 Z38.83389 E0.58709 F2400.00000
G1 X119.86400 Y129.41499 Z38.85925 E1.74526 F2400.00000
G1 X137.64301 Y129.71600 Z38.86778 E0.58679 F2400.00000
G1 X136.87127 Y130.46205 Z38.86829 E0.03542 F2400.00000
G1 X136.00195 Y181.82327 Z38.89293 E1.69516 F2400.00000
G1 X119.73186 Y181.54796 Z38.90073 E0.53699 F2400.00000
G1 X120.60992 Y130.18673 Z38.92536 E1.69517 F2400.00000
G1 X136.87127 Y130.46205 Z38.93316 E0.53670 F2400.00000
G1 X137.25714 Y130.08902 Z38.93342 E0.01771 F2400.00000
G1 X136.37498 Y182.20913 Z38.95842 E1.72021 F2400.00000
G1 X119.34593 Y181.92098 Z38.96658 E0.56204 F2400.00000
G1 X120.23696 Y129.80086 Z38.99158 E1.72022 F2400.00000
G1 X137.25714 Y130.08902 Z38.99974 E0.56175 F2400.00000
G1 X137.64301 Y129.71600 Z39.00000 E0.01771 F2400.00000
; Layers: 195
G0 X137.64301 Y129.71600 Z39.00000 F2400.00000
G1 X136.74800 Y182.59500 Z39.02536 E1.74526 F2400.00000
G1 X118.96000 Y182.29401 Z39.03389 E0.58709 F2400.00000
G1 X119.85500 Y129.41499 Z39.05925 E1.74526 F2400.00000
G1 X137.64301 Y129.71600 Z39.06778 E0.58709 F2400.00000
G1 X136.87127 Y130.46205 Z39.06829 E0.03542 F2400.00000
G1 X136.00195 Y181.82327 Z39.09293 E1.69516 F2400.00000
G1 X119.73174 Y181.54796 Z39.10073 E0.53699 F2400.00000
G1 X120.60105 Y130.18673 Z39.12536 E1.69516 F2400.00000
G1 X136.87127 Y130.46205 Z39.13316 E0.53699 F2400.00000
G1 X137.25714 Y130.08903 Z39.13342 E0.01771 F2400.00000
G1 X136.37498 Y182.20913 Z39.15842 E1.72021 F2400.00000
G1 X119.34587 Y181.92098 Z39.16658 E0.56204 F2400.00000
G1 X120.22803 Y129.80086 Z39.19158 E1.72021 F2400.00000
G1 X137.25714 Y130.08903 Z39.19974 E0.56204 F2400.00000
G1 X137.64301 Y129.71600 Z39.20000 E0.01771 F2400.00000
; Layers: 196
G0 X137.64301 Y129.71600 Z39.20000 F2400.00000
G1 X136.74800 Y182.59500 Z39.22536 E1.74526 F2400.00000
G1 X118.96000 Y182.29401 Z39.23389 E0.58709 F2400.00000
G1 X119.85500 Y129.41499 Z39.25925 E1.74526 F2400.00000
G1 X137.64301 Y129.71600 Z39.26778 E0.58709 F2400.00000
G1 X136.87127 Y130.46205 Z39.26830 E0.03542 F2400.00000
G1 X136.00195 Y181.82327 Z39.29293 E1.69516 F2400.00000
G1 X119.73174 Y181.54796 Z39.30073 E0.53699 F2400.00000
G1 X120.60105 Y130.18673 Z39.32536 E1.69516 F2400.00000
G1 X136.87127 Y130.46205 Z39.33316 E0.53699 F2400.00000
G1 X137.25714 Y130.08903 Z39.33342 E0.01771 F2400.00000
G1 X136.37498 Y182.20913 Z39.35842 E1.72021 F2400.00000
G1 X119.34587 Y181.92098 Z39.36658 E0.56204 F2400.00000
G1 X120.22803 Y129.80086 Z39.39158 E1.72021 F2400.00000
G1 X137.25714 Y130.08903 Z39.39974 E0.56204 F2400.00000
G1 X137.64301 Y129.71600 Z39.40000 E0.01771 F2400.00000
G1 X137.70100 Y129.71700 Z39.40000 E0.00189 F2400.00000
; Layers: 197
G0 X137.70100 Y129.71700 Z39.40000 F2400.00000
G1 X136.80600 Y182.59599 Z39.42531 E1.74526 F2400.00000
G1 X118.89300 Y182.29300 Z39.43389 E0.59121 F2400.00000
G1 X119.78800 Y129.41400 Z39.45920 E1.74526 F2400.00000
G1 X137.70100 Y129.71700 Z39.46778 E0.59121 F2400.00000
G1 X136.92927 Y130.46305 Z39.46829 E0.03542 F2400.00000
G1 X136.05995 Y181.82427 Z39.49288 E1.69516 F2400.00000
G1 X119.66473 Y181.54694 Z39.50073 E0.54112 F2400.00000
G1 X120.53405 Y130.18573 Z39.52531 E1.69516 F2400.00000
G1 X136.92927 Y130.46305 Z39.53316 E0.54112 F2400.00000
G1 X137.31514 Y130.09002 Z39.53342 E0.01771 F2400.00000
G1 X136.43298 Y182.21013 Z39.55837 E1.72021 F2400.00000
G1 X119.27887 Y181.91997 Z39.56658 E0.56617 F2400.00000
G1 X120.16103 Y129.79987 Z39.59153 E1.72021 F2400.00000
G1 X137.31514 Y130.09002 Z39.59974 E0.56617 F2400.00000
G1 X137.70100 Y129.71700 Z39.60000 E0.01771 F2400.00000
G1 X137.80600 Y129.71899 Z39.60000 E0.00339 F2400.00000
; Layers: 198
G0 X137.80600 Y129.71899 Z39.60000 F2400.00000
G1 X136.91100 Y182.59801 Z39.62524 E1.74526 F2400.00000
G1 X118.78800 Y182.29100 Z39.63389 E0.59814 F2400.00000
G1 X119.68200 Y129.41200 Z39.65912 E1.74526 F2400.00000
G1 X137.80600 Y129.71899 Z39.66777 E0.59818 F2400.00000
G1 X137.03426 Y130.46503 Z39.66829 E0.03542 F2400.00000
G1 X136.16495 Y181.82626 Z39.69280 E1.69516 F2400.00000
G1 X119.55972 Y181.54496 Z39.70072 E0.54805 F2400.00000
G1 X120.42806 Y130.18375 Z39.72524 E1.69516 F2400.00000
G1 X137.03426 Y130.46503 Z39.73316 E0.54808 F2400.00000
G1 X137.42013 Y130.09201 Z39.73342 E0.01771 F2400.00000
G1 X136.53797 Y182.21213 Z39.75829 E1.72021 F2400.00000
G1 X119.17386 Y181.91798 Z39.76658 E0.57310 F2400.00000
G1 X120.05503 Y129.79788 Z39.79146 E1.72021 F2400.00000
G1 X137.42013 Y130.09201 Z39.79974 E0.57313 F2400.00000
G1 X137.80600 Y129.71899 Z39.80000 E0.01771 F2400.00000
G1 X137.91000 Y129.72000 Z39.80000 E0.00336 F2400.00000
; Layers: 199
G0 X137.91000 Y129.72000 Z39.80000 F2400.00000
G1 X137.01500 Y182.60001 Z39.82516 E1.74529 F2400.00000
G1 X118.68200 Y182.28999 Z39.83389 E0.60508 F2400.00000
G1 X119.57700 Y129.41000 Z39.85905 E1.74529 F2400.00000
G1 X137.91000 Y129.72000 Z39.86777 E0.60508 F2400.00000
G1 X137.13827 Y130.46606 Z39.86828 E0.03542 F2400.00000
G1 X136.26895 Y181.82828 Z39.89272 E1.69520 F2400.00000
G1 X119.45374 Y181.54393 Z39.90072 E0.55498 F2400.00000
G1 X120.32305 Y130.18173 Z39.92516 E1.69520 F2400.00000
G1 X137.13827 Y130.46606 Z39.93316 E0.55498 F2400.00000
G1 X137.52414 Y130.09303 Z39.93342 E0.01771 F2400.00000
G1 X136.64198 Y182.21414 Z39.95822 E1.72024 F2400.00000
G1 X119.06787 Y181.91696 Z39.96658 E0.58003 F2400.00000
G1 X119.95003 Y129.79587 Z39.99138 E1.72024 F2400.00000
G1 X137.52414 Y130.09303 Z39.99974 E0.58003 F2400.00000
G1 X137.91000 Y129.72000 Z40.00000 E0.01771 F2400.00000
G1 X138.01500 Y129.72200 Z40.00000 E0.00339 F2400.00000
; Layers: 200
G0 X138.01500 Y129.72200 Z40.00000 F2400.00000
G1 X137.12000 Y182.60201 Z40.02509 E1.74529 F2400.00000
G1 X118.57600 Y182.28799 Z40.03388 E0.61204 F2400.00000
G1 X119.47100 Y129.40800 Z40.05897 E1.74529 F2400.00000
G1 X119.48700 Y129.40900 Z40.05898 E0.00053 F2400.00000
G1 X138.01500 Y129.72200 Z40.06777 E0.61151 F2400.00000
G1 X137.24326 Y130.46807 Z40.06828 E0.03542 F2400.00000
G1 X136.37395 Y181.83026 Z40.09264 E1.69520 F2400.00000
G1 X119.34773 Y181.54195 Z40.10072 E0.56195 F2400.00000
G1 X120.21704 Y130.18044 Z40.12509 E1.69517 F2400.00000
G1 X137.24326 Y130.46807 Z40.13316 E0.56195 F2400.00000
G1 X137.62913 Y130.09504 Z40.13342 E0.01771 F2400.00000
G1 X136.74697 Y182.21613 Z40.15815 E1.72024 F2400.00000
G1 X118.96186 Y181.91497 Z40.16658 E0.58699 F2400.00000
G1 X119.84401 Y129.79458 Z40.19131 E1.72022 F2400.00000
G1 X137.62913 Y130.09504 Z40.19975 E0.58699 F2400.00000
G1 X138.01500 Y129.72200 Z40.20000 E0.01771 F2400.00000
G1 X138.12000 Y129.72400 Z40.20000 E0.00339 F2400.00000
; Layers: 201
G0 X138.12000 Y129.72400 Z40.20000 F2400.00000
G1 X137.22501 Y182.60300 Z40.22501 E1.74526 F2400.00000
G1 X118.47000 Y182.28600 Z40.23388 E0.61900 F2400.00000
G1 X119.36500 Y129.40700 Z40.25889 E1.74526 F2400.00000
G1 X119.44400 Y129.40800 Z40.25893 E0.00261 F2400.00000
G1 X138.12000 Y129.72400 Z40.26777 E0.61640 F2400.00000
G1 X137.34826 Y130.47005 Z40.26827 E0.03542 F2400.00000
G1 X136.47896 Y181.83128 Z40.29257 E1.69516 F2400.00000
G1 X119.24174 Y181.53993 Z40.30072 E0.56891 F2400.00000
G1 X120.11105 Y130.17840 Z40.32501 E1.69517 F2400.00000
G1 X137.34826 Y130.47005 Z40.33317 E0.56891 F2400.00000
G1 X137.73413 Y130.09702 Z40.33342 E0.01771 F2400.00000
G1 X136.85198 Y182.21714 Z40.35807 E1.72021 F2400.00000
G1 X118.85587 Y181.91296 Z40.36658 E0.59396 F2400.00000
G1 X119.73803 Y129.79253 Z40.39124 E1.72022 F2400.00000
G1 X137.73413 Y130.09702 Z40.39975 E0.59396 F2400.00000
G1 X138.12000 Y129.72400 Z40.40000 E0.01771 F2400.00000
G1 X138.22400 Y129.72600 Z40.40000 E0.00336 F2400.00000
; Layers: 202
G0 X138.22400 Y129.72600 Z40.40000 F2400.00000
G1 X137.32899 Y182.60500 Z40.42494 E1.74526 F2400.00000
G1 X118.36400 Y182.28400 Z40.43388 E0.62593 F2400.00000
G1 X119.25900 Y129.40500 Z40.45882 E1.74526 F2400.00000
G1 X119.40000 Y129.40700 Z40.45888 E0.00465 F2400.00000
G1 X138.22400 Y129.72600 Z40.46776 E0.62128 F2400.00000
G1 X137.45226 Y130.47203 Z40.46827 E0.03542 F2400.00000
G1 X136.58295 Y181.83326 Z40.49249 E1.69516 F2400.00000
G1 X119.13573 Y181.53795 Z40.50071 E0.57584 F2400.00000
G1 X120.00506 Y130.17636 Z40.52494 E1.69518 F2400.00000
G1 X137.45226 Y130.47203 Z40.53316 E0.57584 F2400.00000
G1 X137.83813 Y130.09901 Z40.53342 E0.01771 F2400.00000
G1 X136.95597 Y182.21913 Z40.55800 E1.72021 F2400.00000
G1 X118.74987 Y181.91097 Z40.56658 E0.60089 F2400.00000
G1 X119.63203 Y129.79048 Z40.59116 E1.72022 F2400.00000
G1 X137.83813 Y130.09901 Z40.59975 E0.60089 F2400.00000
G1 X138.22400 Y129.72600 Z40.60000 E0.01771 F2400.00000
G1 X138.32899 Y129.72701 Z40.60000 E0.00339 F2400.00000
; Layers: 203
G0 X138.32899 Y129.72701 Z40.60000 F2400.00000
G1 X137.43401 Y182.60699 Z40.62486 E1.74529 F2400.00000
G1 X118.25900 Y182.28200 Z40.63388 E0.63287 F2400.00000
G1 X119.15300 Y129.40300 Z40.65874 E1.74526 F2400.00000
G1 X119.35700 Y129.40601 Z40.65884 E0.00673 F2400.00000
G1 X138.32899 Y129.72701 Z40.66776 E0.62617 F2400.00000
G1 X137.55726 Y130.47306 Z40.66826 E0.03542 F2400.00000
G1 X136.68796 Y181.83524 Z40.69241 E1.69520 F2400.00000
G1 X119.03072 Y181.53597 Z40.70071 E0.58277 F2400.00000
G1 X119.89907 Y130.17429 Z40.72486 E1.69518 F2400.00000
G1 X137.55726 Y130.47306 Z40.73316 E0.58280 F2400.00000
G1 X137.94313 Y130.10003 Z40.73342 E0.01771 F2400.00000
G1 X137.06098 Y182.22112 Z40.75792 E1.72024 F2400.00000
G1 X118.64486 Y181.90898 Z40.76658 E0.60782 F2400.00000
G1 X119.52604 Y129.78842 Z40.79109 E1.72022 F2400.00000
G1 X137.94313 Y130.10003 Z40.79975 E0.60785 F2400.00000
G1 X138.32899 Y129.72701 Z40.80000 E0.01771 F2400.00000
G1 X138.43300 Y129.72900 Z40.80000 E0.00336 F2400.00000
; Layers: 204
G0 X138.43300 Y129.72900 Z40.80000 F2400.00000
G1 X137.53900 Y182.60899 Z40.82479 E1.74529 F2400.00000
G1 X118.15300 Y182.28101 Z40.83388 E0.63983 F2400.00000
G1 X119.04800 Y129.40100 Z40.85867 E1.74529 F2400.00000
G1 X119.31400 Y129.40601 Z40.85879 E0.00878 F2400.00000
G1 X138.43300 Y129.72900 Z40.86775 E0.63102 F2400.00000
G1 X137.66128 Y130.47507 Z40.86826 E0.03542 F2400.00000
G1 X136.79294 Y181.83726 Z40.89234 E1.69519 F2400.00000
G1 X118.92474 Y181.53495 Z40.90071 E0.58974 F2400.00000
G1 X119.79404 Y130.17322 Z40.92479 E1.69518 F2400.00000
G1 X137.66128 Y130.47507 Z40.93317 E0.58970 F2400.00000
G1 X138.04714 Y130.10204 Z40.93342 E0.01771 F2400.00000
G1 X137.16597 Y182.22313 Z40.95785 E1.72024 F2400.00000
G1 X118.53887 Y181.90798 Z40.96658 E0.61478 F2400.00000
G1 X119.42101 Y129.78737 Z40.99102 E1.72023 F2400.00000
G1 X138.04714 Y130.10204 Z40.99975 E0.61475 F2400.00000
G1 X138.43300 Y129.72900 Z41.00000 E0.01771 F2400.00000
G1 X138.53799 Y129.73100 Z41.00000 E0.00339 F2400.00000
; Layers: 205
G0 X138.53799 Y129.73100 Z41.00000 F2400.00000
G1 X137.64301 Y182.61099 Z41.02472 E1.74529 F2400.00000
G1 X118.04700 Y182.27901 Z41.03388 E0.64676 F2400.00000
G1 X118.94200 Y129.39900 Z41.05859 E1.74529 F2400.00000
G1 X119.27000 Y129.40500 Z41.05875 E0.01083 F2400.00000
G1 X138.53799 Y129.73100 Z41.06775 E0.63593 F2400.00000
G1 X137.76626 Y130.47705 Z41.06825 E0.03542 F2400.00000
G1 X136.89696 Y181.83924 Z41.09226 E1.69520 F2400.00000
G1 X118.81873 Y181.53297 Z41.10071 E0.59667 F2400.00000
G1 X119.68804 Y130.17118 Z41.12472 E1.69518 F2400.00000
G1 X137.76626 Y130.47705 Z41.13317 E0.59667 F2400.00000
G1 X138.15213 Y130.10403 Z41.13342 E0.01771 F2400.00000
G1 X137.26998 Y182.22512 Z41.15778 E1.72024 F2400.00000
G1 X118.43286 Y181.90599 Z41.16658 E0.62171 F2400.00000
G1 X119.31502 Y129.78531 Z41.19095 E1.72023 F2400.00000
G1 X138.15213 Y130.10403 Z41.19975 E0.62171 F2400.00000
G1 X138.53799 Y129.73100 Z41.20000 E0.01771 F2400.00000
G1 X138.64301 Y129.73300 Z41.20000 E0.00339 F2400.00000
; Layers: 206
G0 X138.64301 Y129.73300 Z41.20000 F2400.00000
G1 X137.74800 Y182.61200 Z41.22464 E1.74526 F2400.00000
G1 X117.94100 Y182.27699 Z41.23388 E0.65372 F2400.00000
G1 X118.83600 Y129.39799 Z41.25852 E1.74526 F2400.00000
G1 X119.22700 Y129.40401 Z41.25870 E0.01290 F2400.00000
G1 X138.64301 Y129.73300 Z41.26775 E0.64082 F2400.00000
G1 X137.87127 Y130.47903 Z41.26825 E0.03542 F2400.00000
G1 X137.00195 Y181.84027 Z41.29219 E1.69516 F2400.00000
G1 X118.71274 Y181.53094 Z41.30071 E0.60363 F2400.00000
G1 X119.58206 Y130.16913 Z41.32464 E1.69518 F2400.00000
G1 X137.87127 Y130.47903 Z41.33317 E0.60363 F2400.00000
G1 X138.25714 Y130.10602 Z41.33342 E0.01771 F2400.00000
G1 X137.37498 Y182.22614 Z41.35771 E1.72021 F2400.00000
G1 X118.32687 Y181.90396 Z41.36658 E0.62868 F2400.00000
G1 X119.20903 Y129.78328 Z41.39087 E1.72023 F2400.00000
G1 X119.22087 Y129.78346 Z41.39088 E0.00039 F2400.00000
G1 X138.25714 Y130.10602 Z41.39975 E0.62829 F2400.00000
G1 X138.64301 Y129.73300 Z41.40000 E0.01771 F2400.00000
G1 X138.74699 Y129.73500 Z41.40000 E0.00336 F2400.00000
; Layers: 207
G0 X138.74699 Y129.73500 Z41.40000 F2400.00000
G1 X137.85201 Y182.61400 Z41.42457 E1.74526 F2400.00000
G1 X117.83500 Y182.27499 Z41.43387 E0.66066 F2400.00000
G1 X118.73000 Y129.39600 Z41.45844 E1.74526 F2400.00000
G1 X119.18300 Y129.40300 Z41.45865 E0.01495 F2400.00000
G1 X138.74699 Y129.73500 Z41.46774 E0.64570 F2400.00000
G1 X137.97526 Y130.48101 Z41.46824 E0.03542 F2400.00000
G1 X137.10596 Y181.84225 Z41.49211 E1.69516 F2400.00000
G1 X118.60673 Y181.52896 Z41.50070 E0.61056 F2400.00000
G1 X119.47606 Y130.16708 Z41.52457 E1.69518 F2400.00000
G1 X137.97526 Y130.48101 Z41.53317 E0.61056 F2400.00000
G1 X138.36113 Y130.10801 Z41.53341 E0.01771 F2400.00000
G1 X137.47898 Y182.22813 Z41.55763 E1.72021 F2400.00000
G1 X118.22087 Y181.90197 Z41.56658 E0.63561 F2400.00000
G1 X119.10304 Y129.78131 Z41.59080 E1.72023 F2400.00000
G1 X119.17685 Y129.78245 Z41.59083 E0.00244 F2400.00000
G1 X138.36113 Y130.10801 Z41.59975 E0.63317 F2400.00000
G1 X138.74699 Y129.73500 Z41.60000 E0.01771 F2400.00000
G1 X138.85201 Y129.73599 Z41.60000 E0.00339 F2400.00000
; Layers: 208
G0 X138.85201 Y129.73599 Z41.60000 F2400.00000
G1 X137.95700 Y182.61600 Z41.62450 E1.74529 F2400.00000
G1 X117.73000 Y182.27400 Z41.63387 E0.66759 F2400.00000
G1 X118.62500 Y129.39400 Z41.65837 E1.74529 F2400.00000
G1 X119.14000 Y129.40300 Z41.65861 E0.01700 F2400.00000
G1 X138.85201 Y129.73599 Z41.66774 E0.65059 F2400.00000
G1 X138.08027 Y130.48206 Z41.66824 E0.03542 F2400.00000
G1 X137.21095 Y181.84427 Z41.69203 E1.69520 F2400.00000
G1 X118.50174 Y181.52794 Z41.70070 E0.61749 F2400.00000
G1 X119.37104 Y130.16601 Z41.72450 E1.69519 F2400.00000
G1 X138.08027 Y130.48206 Z41.73317 E0.61749 F2400.00000
G1 X138.46614 Y130.10903 Z41.73342 E0.01771 F2400.00000
G1 X137.58398 Y182.23014 Z41.75756 E1.72024 F2400.00000
G1 X118.11587 Y181.90097 Z41.76658 E0.64254 F2400.00000
G1 X118.99802 Y129.78008 Z41.79073 E1.72024 F2400.00000
G1 X119.13348 Y129.78244 Z41.79079 E0.00447 F2400.00000
G1 X138.46614 Y130.10903 Z41.79975 E0.63807 F2400.00000
G1 X138.85201 Y129.73599 Z41.80000 E0.01771 F2400.00000
G1 X138.95700 Y129.73801 Z41.80000 E0.00339 F2400.00000
; Layers: 209
G0 X138.95700 Y129.73801 Z41.80000 F2400.00000
G1 X138.06200 Y182.61800 Z41.82443 E1.74529 F2400.00000
G1 X117.62400 Y182.27200 Z41.83387 E0.67455 F2400.00000
G1 X118.51900 Y129.39200 Z41.85830 E1.74529 F2400.00000
G1 X119.09700 Y129.40199 Z41.85856 E0.01908 F2400.00000
G1 X138.95700 Y129.73801 Z41.86774 E0.65547 F2400.00000
G1 X138.18526 Y130.48406 Z41.86823 E0.03542 F2400.00000
G1 X137.31595 Y181.84626 Z41.89196 E1.69520 F2400.00000
G1 X118.39574 Y181.52596 Z41.90070 E0.62446 F2400.00000
G1 X119.26504 Y130.16394 Z41.92443 E1.69519 F2400.00000
G1 X138.18526 Y130.48406 Z41.93317 E0.62446 F2400.00000
G1 X138.57113 Y130.11103 Z41.93342 E0.01771 F2400.00000
G1 X137.68897 Y182.23213 Z41.95749 E1.72024 F2400.00000
G1 X118.00987 Y181.89898 Z41.96658 E0.64950 F2400.00000
G1 X118.89202 Y129.77801 Z41.99066 E1.72024 F2400.00000
G1 X119.09051 Y129.78144 Z41.99075 E0.00655 F2400.00000
G1 X138.57113 Y130.11103 Z41.99975 E0.64295 F2400.00000
G1 X138.95700 Y129.73801 Z42.00000 E0.01771 F2400.00000
G1 X139.06100 Y129.74001 Z42.00000 E0.00336 F2400.00000
; Layers: 210
G0 X139.06100 Y129.74001 Z42.00000 F2400.00000
G1 X138.16600 Y182.61900 Z42.02436 E1.74526 F2400.00000
G1 X117.51800 Y182.27000 Z42.03387 E0.68148 F2400.00000
G1 X118.41300 Y129.39000 Z42.05823 E1.74529 F2400.00000
G1 X119.05300 Y129.40100 Z42.05852 E0.02112 F2400.00000
G1 X139.06100 Y129.74001 Z42.06774 E0.66036 F2400.00000
G1 X138.28927 Y130.48604 Z42.06823 E0.03542 F2400.00000
G1 X137.41995 Y181.84728 Z42.09189 E1.69516 F2400.00000
G1 X118.28973 Y181.52394 Z42.10070 E0.63139 F2400.00000
G1 X119.15905 Y130.16191 Z42.12436 E1.69519 F2400.00000
G1 X138.28927 Y130.48604 Z42.13317 E0.63139 F2400.00000
G1 X138.67514 Y130.11302 Z42.13342 E0.01771 F2400.00000
G1 X137.79298 Y182.23314 Z42.15742 E1.72021 F2400.00000
G1 X117.90387 Y181.89697 Z42.16658 E0.65643 F2400.00000
G1 X118.78602 Y129.77597 Z42.19059 E1.72024 F2400.00000
G1 X119.04653 Y129.78045 Z42.19071 E0.00860 F2400.00000
G1 X138.67514 Y130.11302 Z42.19975 E0.64784 F2400.00000
G1 X139.06100 Y129.74001 Z42.20000 E0.01771 F2400.00000
G1 X139.16600 Y129.74200 Z42.20000 E0.00339 F2400.00000
; Layers: 211
G0 X139.16600 Y129.74200 Z42.20000 F2400.00000
G1 X138.27100 Y182.62100 Z42.22429 E1.74526 F2400.00000
G1 X117.41200 Y182.26801 Z42.23387 E0.68845 F2400.00000
G1 X118.30700 Y129.38901 Z42.25815 E1.74526 F2400.00000
G1 X119.01000 Y129.39999 Z42.25848 E0.02320 F2400.00000
G1 X139.16600 Y129.74200 Z42.26773 E0.66524 F2400.00000
G1 X138.39426 Y130.48802 Z42.26823 E0.03542 F2400.00000
G1 X137.52495 Y181.84927 Z42.29182 E1.69516 F2400.00000
G1 X118.18374 Y181.52196 Z42.30070 E0.63835 F2400.00000
G1 X119.05306 Y130.15983 Z42.32429 E1.69519 F2400.00000
G1 X138.39426 Y130.48802 Z42.33317 E0.63835 F2400.00000
G1 X138.78013 Y130.11501 Z42.33342 E0.01771 F2400.00000
G1 X137.89797 Y182.23514 Z42.35735 E1.72021 F2400.00000
G1 X117.79787 Y181.89498 Z42.36659 E0.66340 F2400.00000
G1 X118.68003 Y129.77438 Z42.39052 E1.72023 F2400.00000
G1 X119.00382 Y129.77944 Z42.39067 E0.01069 F2400.00000
G1 X138.78013 Y130.11501 Z42.39976 E0.65271 F2400.00000
G1 X139.16600 Y129.74200 Z42.40000 E0.01771 F2400.00000
G1 X139.27000 Y129.74300 Z42.40000 E0.00336 F2400.00000
; Layers: 212
G0 X139.27000 Y129.74300 Z42.40000 F2400.00000
G1 X138.37500 Y182.62300 Z42.42421 E1.74529 F2400.00000
G1 X117.30600 Y182.26601 Z42.43386 E0.69538 F2400.00000
G1 X118.20100 Y129.38699 Z42.45808 E1.74526 F2400.00000
G1 X118.96600 Y129.39999 Z42.45843 E0.02525 F2400.00000
G1 X139.27000 Y129.74300 Z42.46773 E0.67013 F2400.00000
G1 X138.49827 Y130.48907 Z42.46822 E0.03542 F2400.00000
G1 X137.62895 Y181.85125 Z42.49174 E1.69519 F2400.00000
G1 X118.07774 Y181.51997 Z42.50069 E0.64528 F2400.00000
G1 X118.94704 Y130.15878 Z42.52421 E1.69516 F2400.00000
G1 X118.95315 Y130.15888 Z42.52422 E0.00020 F2400.00000
G1 X138.49827 Y130.48907 Z42.53317 E0.64508 F2400.00000
G1 X138.88414 Y130.11603 Z42.53341 E0.01771 F2400.00000
G1 X138.00198 Y182.23713 Z42.55728 E1.72024 F2400.00000
G1 X117.69187 Y181.89299 Z42.56658 E0.67033 F2400.00000
G1 X118.57402 Y129.77289 Z42.59045 E1.72021 F2400.00000
G1 X118.95957 Y129.77944 Z42.59063 E0.01273 F2400.00000
G1 X138.88414 Y130.11603 Z42.59975 E0.65760 F2400.00000
G1 X139.27000 Y129.74300 Z42.60000 E0.01771 F2400.00000
G1 X139.37500 Y129.74500 Z42.60000 E0.00339 F2400.00000
; Layers: 213
G0 X139.37500 Y129.74500 Z42.60000 F2400.00000
G1 X138.48000 Y182.62500 Z42.62415 E1.74529 F2400.00000
G1 X117.20100 Y182.26500 Z42.63386 E0.70231 F2400.00000
G1 X118.09600 Y129.38499 Z42.65801 E1.74529 F2400.00000
G1 X118.92300 Y129.39900 Z42.65839 E0.02729 F2400.00000
G1 X139.37500 Y129.74500 Z42.66773 E0.67501 F2400.00000
G1 X138.60326 Y130.49105 Z42.66822 E0.03542 F2400.00000
G1 X137.73395 Y181.85327 Z42.69167 E1.69520 F2400.00000
G1 X117.97273 Y181.51895 Z42.70069 E0.65221 F2400.00000
G1 X118.84205 Y130.15674 Z42.72415 E1.69520 F2400.00000
G1 X118.91015 Y130.15789 Z42.72418 E0.00225 F2400.00000
G1 X138.60326 Y130.49105 Z42.73317 E0.64997 F2400.00000
G1 X138.98913 Y130.11802 Z42.73341 E0.01771 F2400.00000
G1 X138.10697 Y182.23913 Z42.75721 E1.72024 F2400.00000
G1 X117.58686 Y181.89197 Z42.76658 E0.67726 F2400.00000
G1 X118.46902 Y129.77087 Z42.79038 E1.72024 F2400.00000
G1 X118.91657 Y129.77845 Z42.79059 E0.01477 F2400.00000
G1 X138.98913 Y130.11802 Z42.79975 E0.66249 F2400.00000
G1 X139.37500 Y129.74500 Z42.80000 E0.01771 F2400.00000
G1 X139.48000 Y129.74699 Z42.80000 E0.00339 F2400.00000
; Layers: 214
G0 X139.48000 Y129.74699 Z42.80000 F2400.00000
G1 X138.58501 Y182.62601 Z42.82408 E1.74526 F2400.00000
G1 X117.09500 Y182.26300 Z42.83386 E0.70927 F2400.00000
G1 X117.99000 Y129.38300 Z42.85794 E1.74529 F2400.00000
G1 X118.87900 Y129.39799 Z42.85834 E0.02934 F2400.00000
G1 X139.48000 Y129.74699 Z42.86772 E0.67993 F2400.00000
G1 X138.70826 Y130.49303 Z42.86821 E0.03542 F2400.00000
G1 X137.83896 Y181.85430 Z42.89160 E1.69516 F2400.00000
G1 X117.86674 Y181.51693 Z42.90069 E0.65918 F2400.00000
G1 X118.73605 Y130.15469 Z42.92408 E1.69520 F2400.00000
G1 X118.86617 Y130.15689 Z42.92414 E0.00429 F2400.00000
G1 X138.70826 Y130.49303 Z42.93317 E0.65488 F2400.00000
G1 X139.09413 Y130.12001 Z42.93341 E0.01771 F2400.00000
G1 X138.21198 Y182.24015 Z42.95715 E1.72021 F2400.00000
G1 X117.48087 Y181.88996 Z42.96658 E0.68422 F2400.00000
G1 X118.36302 Y129.76884 Z42.99032 E1.72024 F2400.00000
G1 X118.87258 Y129.77744 Z42.99055 E0.01682 F2400.00000
G1 X139.09413 Y130.12001 Z42.99976 E0.66741 F2400.00000
G1 X139.48000 Y129.74699 Z43.00000 E0.01771 F2400.00000
G1 X139.58400 Y129.74899 Z43.00000 E0.00336 F2400.00000
; Layers: 215
G0 X139.58400 Y129.74899 Z43.00000 F2400.00000
G1 X138.68900 Y182.62801 Z43.02401 E1.74526 F2400.00000
G1 X116.98900 Y182.26100 Z43.03386 E0.71620 F2400.00000
G1 X117.88400 Y129.38100 Z43.05787 E1.74529 F2400.00000
G1 X118.83600 Y129.39799 Z43.05830 E0.03142 F2400.00000
G1 X139.58400 Y129.74899 Z43.06772 E0.68478 F2400.00000
G1 X138.81226 Y130.49505 Z43.06821 E0.03542 F2400.00000
G1 X137.94295 Y181.85628 Z43.09153 E1.69516 F2400.00000
G1 X117.76073 Y181.51495 Z43.10069 E0.66611 F2400.00000
G1 X118.63004 Y130.15344 Z43.12401 E1.69517 F2400.00000
G1 X118.82280 Y130.15688 Z43.12410 E0.00636 F2400.00000
G1 X138.81226 Y130.49505 Z43.13317 E0.65975 F2400.00000
G1 X139.19813 Y130.12202 Z43.13342 E0.01771 F2400.00000
G1 X138.31597 Y182.24214 Z43.15708 E1.72021 F2400.00000
G1 X117.37487 Y181.88797 Z43.16659 E0.69116 F2400.00000
G1 X118.25702 Y129.76722 Z43.19025 E1.72023 F2400.00000
G1 X118.82940 Y129.77744 Z43.19051 E0.01889 F2400.00000
G1 X139.19813 Y130.12202 Z43.19976 E0.67226 F2400.00000
G1 X139.58400 Y129.74899 Z43.20000 E0.01771 F2400.00000
G1 X139.68900 Y129.75000 Z43.20000 E0.00339 F2400.00000
; Layers: 216
G0 X139.68900 Y129.75000 Z43.20000 F2400.00000
G1 X138.79401 Y182.63000 Z43.22394 E1.74529 F2400.00000
G1 X116.88300 Y182.25900 Z43.23386 E0.72317 F2400.00000
G1 X117.77800 Y129.38000 Z43.25780 E1.74526 F2400.00000
G1 X118.79300 Y129.39700 Z43.25826 E0.03350 F2400.00000
G1 X139.68900 Y129.75000 Z43.26772 E0.68967 F2400.00000
G1 X138.91726 Y130.49607 Z43.26820 E0.03542 F2400.00000
G1 X138.04796 Y181.85826 Z43.29146 E1.69520 F2400.00000
G1 X117.65474 Y181.51296 Z43.30069 E0.67307 F2400.00000
G1 X118.52405 Y130.15161 Z43.32394 E1.69517 F2400.00000
G1 X118.78023 Y130.15590 Z43.32406 E0.00846 F2400.00000
G1 X138.91726 Y130.49607 Z43.33317 E0.66462 F2400.00000
G1 X139.30313 Y130.12304 Z43.33342 E0.01771 F2400.00000
G1 X138.42098 Y182.24413 Z43.35701 E1.72024 F2400.00000
G1 X117.26887 Y181.88598 Z43.36659 E0.69812 F2400.00000
G1 X118.15102 Y129.76581 Z43.39018 E1.72021 F2400.00000
G1 X118.78662 Y129.77645 Z43.39047 E0.02098 F2400.00000
G1 X139.30313 Y130.12304 Z43.39976 E0.67714 F2400.00000
G1 X139.68900 Y129.75000 Z43.40000 E0.01771 F2400.00000
G1 X139.79300 Y129.75200 Z43.40000 E0.00336 F2400.00000
; Layers: 217
G0 X139.79300 Y129.75200 Z43.40000 F2400.00000
G1 X138.89900 Y182.63200 Z43.42387 E1.74529 F2400.00000
G1 X116.77800 Y182.25700 Z43.43386 E0.73010 F2400.00000
G1 X117.67200 Y129.37801 Z43.45773 E1.74526 F2400.00000
G1 X118.74900 Y129.39600 Z43.45821 E0.03555 F2400.00000
G1 X139.79300 Y129.75200 Z43.46771 E0.69455 F2400.00000
G1 X139.02128 Y130.49805 Z43.46820 E0.03542 F2400.00000
G1 X138.15294 Y181.86025 Z43.49138 E1.69519 F2400.00000
G1 X117.54972 Y181.51098 Z43.50068 E0.68000 F2400.00000
G1 X118.41806 Y130.14957 Z43.52387 E1.69517 F2400.00000
G1 X118.73624 Y130.15489 Z43.52401 E0.01050 F2400.00000
G1 X139.02128 Y130.49805 Z43.53317 E0.66950 F2400.00000
G1 X139.40714 Y130.12503 Z43.53341 E0.01771 F2400.00000
G1 X138.52597 Y182.24613 Z43.55694 E1.72024 F2400.00000
G1 X117.16386 Y181.88399 Z43.56658 E0.70505 F2400.00000
G1 X118.04503 Y129.76379 Z43.59011 E1.72021 F2400.00000
G1 X118.74262 Y129.77544 Z43.59043 E0.02302 F2400.00000
G1 X139.40714 Y130.12503 Z43.59976 E0.68203 F2400.00000
G1 X139.79300 Y129.75200 Z43.60000 E0.01771 F2400.00000
G1 X139.89799 Y129.75400 Z43.60000 E0.00339 F2400.00000
; Layers: 218
G0 X139.89799 Y129.75400 Z43.60000 F2400.00000
G1 X139.00301 Y182.63400 Z43.62380 E1.74529 F2400.00000
G1 X116.67200 Y182.25600 Z43.63385 E0.73703 F2400.00000
G1 X117.56700 Y129.37601 Z43.65766 E1.74529 F2400.00000
G1 X118.70600 Y129.39500 Z43.65817 E0.03759 F2400.00000
G1 X139.89799 Y129.75400 Z43.66771 E0.69944 F2400.00000
G1 X139.12626 Y130.50003 Z43.66819 E0.03542 F2400.00000
G1 X138.25696 Y181.86227 Z43.69131 E1.69520 F2400.00000
G1 X117.44373 Y181.50995 Z43.70068 E0.68693 F2400.00000
G1 X118.31305 Y130.14756 Z43.72380 E1.69520 F2400.00000
G1 X118.69324 Y130.15390 Z43.72397 E0.01255 F2400.00000
G1 X139.12626 Y130.50003 Z43.73317 E0.67439 F2400.00000
G1 X139.51213 Y130.12702 Z43.73341 E0.01771 F2400.00000
G1 X138.62998 Y182.24813 Z43.75687 E1.72024 F2400.00000
G1 X117.05786 Y181.88297 Z43.76659 E0.71198 F2400.00000
G1 X117.94003 Y129.76178 Z43.79005 E1.72025 F2400.00000
G1 X118.69962 Y129.77445 Z43.79039 E0.02507 F2400.00000
G1 X139.51213 Y130.12702 Z43.79976 E0.68691 F2400.00000
G1 X139.89799 Y129.75400 Z43.80000 E0.01771 F2400.00000
G1 X140.00301 Y129.75600 Z43.80000 E0.00339 F2400.00000
; Layers: 219
G0 X140.00301 Y129.75600 Z43.80000 F2400.00000
G1 X139.10800 Y182.63499 Z43.82374 E1.74526 F2400.00000
G1 X116.56600 Y182.25400 Z43.83385 E0.74399 F2400.00000
G1 X117.46100 Y129.37399 Z43.85759 E1.74529 F2400.00000
G1 X118.66200 Y129.39500 Z43.85813 E0.03964 F2400.00000
G1 X140.00301 Y129.75600 Z43.86771 E0.70435 F2400.00000
G1 X139.23127 Y130.50205 Z43.86819 E0.03542 F2400.00000
G1 X138.36195 Y181.86328 Z43.89124 E1.69516 F2400.00000
G1 X117.33774 Y181.50793 Z43.90068 E0.69390 F2400.00000
G1 X118.20704 Y130.14616 Z43.92374 E1.69518 F2400.00000
G1 X118.64895 Y130.15389 Z43.92393 E0.01459 F2400.00000
G1 X139.23127 Y130.50205 Z43.93317 E0.67931 F2400.00000
G1 X139.61714 Y130.12902 Z43.93341 E0.01771 F2400.00000
G1 X138.73498 Y182.24914 Z43.95681 E1.72021 F2400.00000
G1 X116.95187 Y181.88097 Z43.96659 E0.71895 F2400.00000
G1 X117.83402 Y129.76008 Z43.98998 E1.72024 F2400.00000
G1 X118.65547 Y129.77445 Z43.99035 E0.02711 F2400.00000
G1 X139.61714 Y130.12902 Z43.99976 E0.69183 F2400.00000
G1 X140.00301 Y129.75600 Z44.00000 E0.01771 F2400.00000
G1 X140.10699 Y129.75800 Z44.00000 E0.00336 F2400.00000
; Layers: 220
G0 X140.10699 Y129.75800 Z44.00000 F2400.00000
G1 X139.21201 Y182.63699 Z44.02367 E1.74526 F2400.00000
G1 X116.46000 Y182.25200 Z44.03385 E0.75092 F2400.00000
G1 X117.35500 Y129.37199 Z44.05752 E1.74529 F2400.00000
G1 X118.61900 Y129.39400 Z44.05809 E0.04172 F2400.00000
G1 X140.10699 Y129.75800 Z44.06771 E0.70921 F2400.00000
G1 X139.33526 Y130.50403 Z44.06819 E0.03542 F2400.00000
G1 X138.46596 Y181.86526 Z44.09118 E1.69516 F2400.00000
G1 X117.23173 Y181.50595 Z44.10068 E0.70083 F2400.00000
G1 X118.10104 Y130.14410 Z44.12367 E1.69518 F2400.00000
G1 X118.60597 Y130.15289 Z44.12390 E0.01667 F2400.00000
G1 X139.33526 Y130.50403 Z44.13317 E0.68416 F2400.00000
G1 X139.72113 Y130.13101 Z44.13341 E0.01771 F2400.00000
G1 X138.83898 Y182.25113 Z44.15674 E1.72021 F2400.00000
G1 X116.84587 Y181.87897 Z44.16659 E0.72588 F2400.00000
G1 X117.72802 Y129.75804 Z44.18992 E1.72024 F2400.00000
G1 X118.61249 Y129.77344 Z44.19031 E0.02919 F2400.00000
G1 X139.72113 Y130.13101 Z44.19976 E0.69669 F2400.00000
G1 X140.10699 Y129.75800 Z44.20000 E0.01771 F2400.00000
G1 X140.21201 Y129.75900 Z44.20000 E0.00339 F2400.00000
; Layers: 221
G0 X140.21201 Y129.75900 Z44.20000 F2400.00000
G1 X139.31700 Y182.63901 Z44.22360 E1.74529 F2400.00000
G1 X116.35400 Y182.25000 Z44.23385 E0.75789 F2400.00000
G1 X117.24900 Y129.37100 Z44.25745 E1.74526 F2400.00000
G1 X118.57600 Y129.39301 Z44.25805 E0.04380 F2400.00000
G1 X140.21201 Y129.75900 Z44.26770 E0.71409 F2400.00000
G1 X139.44027 Y130.50506 Z44.26818 E0.03542 F2400.00000
G1 X138.57095 Y181.86726 Z44.29111 E1.69520 F2400.00000
G1 X117.12573 Y181.50396 Z44.30068 E0.70779 F2400.00000
G1 X117.99505 Y130.14248 Z44.32360 E1.69517 F2400.00000
G1 X118.56329 Y130.15190 Z44.32386 E0.01875 F2400.00000
G1 X139.44027 Y130.50506 Z44.33318 E0.68904 F2400.00000
G1 X139.82614 Y130.13203 Z44.33341 E0.01771 F2400.00000
G1 X138.94398 Y182.25313 Z44.35668 E1.72024 F2400.00000
G1 X116.73986 Y181.87698 Z44.36659 E0.73284 F2400.00000
G1 X117.62203 Y129.75674 Z44.38985 E1.72021 F2400.00000
G1 X118.56964 Y129.77245 Z44.39027 E0.03128 F2400.00000
G1 X139.82614 Y130.13203 Z44.39976 E0.70156 F2400.00000
G1 X140.21201 Y129.75900 Z44.40000 E0.01771 F2400.00000
G1 X140.31700 Y129.76100 Z44.40000 E0.00339 F2400.00000
; Layers: 222
G0 X140.31700 Y129.76100 Z44.40000 F2400.00000
G1 X139.42200 Y182.64101 Z44.42353 E1.74529 F2400.00000
G1 X116.24900 Y182.24800 Z44.43385 E0.76482 F2400.00000
G1 X117.14400 Y129.36900 Z44.45738 E1.74526 F2400.00000
G1 X118.53200 Y129.39200 Z44.45800 E0.04581 F2400.00000
G1 X140.31700 Y129.76100 Z44.46770 E0.71901 F2400.00000
G1 X139.54527 Y130.50704 Z44.46818 E0.03542 F2400.00000
G1 X138.67595 Y181.86924 Z44.49104 E1.69520 F2400.00000
G1 X117.02074 Y181.50198 Z44.50067 E0.71472 F2400.00000
G1 X117.89005 Y130.14047 Z44.52353 E1.69517 F2400.00000
G1 X118.51928 Y130.15089 Z44.52381 E0.02077 F2400.00000
G1 X139.54527 Y130.50704 Z44.53317 E0.69396 F2400.00000
G1 X139.93113 Y130.13402 Z44.53341 E0.01771 F2400.00000
G1 X139.04897 Y182.25513 Z44.55661 E1.72024 F2400.00000
G1 X116.63487 Y181.87499 Z44.56659 E0.73977 F2400.00000
G1 X117.51702 Y129.75474 Z44.58978 E1.72021 F2400.00000
G1 X118.52564 Y129.77145 Z44.59023 E0.03329 F2400.00000
G1 X139.93113 Y130.13402 Z44.59976 E0.70648 F2400.00000
G1 X140.31700 Y129.76100 Z44.60000 E0.01771 F2400.00000
G1 X140.42101 Y129.76300 Z44.60000 E0.00336 F2400.00000
; Layers: 223
G0 X140.42101 Y129.76300 Z44.60000 F2400.00000
G1 X139.52600 Y182.64200 Z44.62347 E1.74526 F2400.00000
G1 X116.14300 Y182.24699 Z44.63385 E0.77175 F2400.00000
G1 X117.03800 Y129.36700 Z44.65732 E1.74529 F2400.00000
G1 X118.48900 Y129.39200 Z44.65796 E0.04789 F2400.00000
G1 X140.42101 Y129.76300 Z44.66770 E0.72386 F2400.00000
G1 X139.64927 Y130.50905 Z44.66817 E0.03542 F2400.00000
G1 X138.77995 Y181.87029 Z44.69097 E1.69516 F2400.00000
G1 X116.91473 Y181.50092 Z44.70067 E0.72166 F2400.00000
G1 X117.78405 Y130.13897 Z44.72347 E1.69519 F2400.00000
G1 X118.47604 Y130.15089 Z44.72378 E0.02284 F2400.00000
G1 X139.64927 Y130.50905 Z44.73317 E0.69882 F2400.00000
G1 X140.03514 Y130.13603 Z44.73341 E0.01771 F2400.00000
G1 X139.15298 Y182.25614 Z44.75654 E1.72021 F2400.00000
G1 X116.52887 Y181.87396 Z44.76659 E0.74670 F2400.00000
G1 X117.41102 Y129.75299 Z44.78972 E1.72024 F2400.00000
G1 X118.48252 Y129.77144 Z44.79020 E0.03536 F2400.00000
G1 X140.03514 Y130.13603 Z44.79976 E0.71134 F2400.00000
G1 X140.42101 Y129.76300 Z44.80000 E0.01771 F2400.00000
G1 X140.52600 Y129.76500 Z44.80000 E0.00339 F2400.00000
; Layers: 224
G0 X140.52600 Y129.76500 Z44.80000 F2400.00000
G1 X139.63100 Y182.64400 Z44.82340 E1.74526 F2400.00000
G1 X116.03700 Y182.24500 Z44.83385 E0.77871 F2400.00000
G1 X116.93200 Y129.36501 Z44.85725 E1.74529 F2400.00000
G1 X118.44500 Y129.39101 Z44.85792 E0.04994 F2400.00000
G1 X140.52600 Y129.76500 Z44.86769 E0.72878 F2400.00000
G1 X139.75427 Y130.51104 Z44.86817 E0.03542 F2400.00000
G1 X138.88495 Y181.87227 Z44.89090 E1.69516 F2400.00000
G1 X116.80874 Y181.49894 Z44.90067 E0.72862 F2400.00000
G1 X117.67804 Y130.13694 Z44.92340 E1.69519 F2400.00000
G1 X118.43205 Y130.14990 Z44.92374 E0.02489 F2400.00000
G1 X139.75427 Y130.51104 Z44.93317 E0.70373 F2400.00000
G1 X140.14013 Y130.13802 Z44.93341 E0.01771 F2400.00000
G1 X139.25797 Y182.25813 Z44.95648 E1.72021 F2400.00000
G1 X116.42287 Y181.87197 Z44.96659 E0.75367 F2400.00000
G1 X117.30502 Y129.75097 Z44.98966 E1.72024 F2400.00000
G1 X118.43853 Y129.77045 Z44.99016 E0.03741 F2400.00000
G1 X140.14013 Y130.13802 Z44.99976 E0.71626 F2400.00000
G1 X140.52600 Y129.76500 Z45.00000 E0.01771 F2400.00000
G1 X140.63000 Y129.76601 Z45.00000 E0.00336 F2400.00000
; Layers: 225
G0 X140.63000 Y129.76601 Z45.00000 F2400.00000
G1 X139.73500 Y182.64600 Z45.02334 E1.74529 F2400.00000
G1 X115.93100 Y182.24300 Z45.03385 E0.78564 F2400.00000
G1 X116.82600 Y129.36400 Z45.05719 E1.74526 F2400.00000
G1 X118.40200 Y129.39000 Z45.05788 E0.05202 F2400.00000
G1 X140.63000 Y129.76601 Z45.06769 E0.73363 F2400.00000
G1 X139.85827 Y130.51206 Z45.06817 E0.03542 F2400.00000
G1 X138.98895 Y181.87426 Z45.09083 E1.69520 F2400.00000
G1 X116.70274 Y181.49695 Z45.10067 E0.73555 F2400.00000
G1 X117.57205 Y130.13541 Z45.12334 E1.69517 F2400.00000
G1 X118.38932 Y130.14889 Z45.12370 E0.02697 F2400.00000
G1 X139.85827 Y130.51206 Z45.13318 E0.70858 F2400.00000
G1 X140.24414 Y130.13903 Z45.13341 E0.01771 F2400.00000
G1 X139.36198 Y182.26013 Z45.15642 E1.72024 F2400.00000
G1 X116.31687 Y181.86997 Z45.16659 E0.76060 F2400.00000
G1 X117.19902 Y129.74970 Z45.18959 E1.72022 F2400.00000
G1 X118.39566 Y129.76945 Z45.19012 E0.03949 F2400.00000
G1 X140.24414 Y130.13903 Z45.19976 E0.72110 F2400.00000
G1 X140.63000 Y129.76601 Z45.20000 E0.01771 F2400.00000
G1 X140.73500 Y129.76801 Z45.20000 E0.00339 F2400.00000
; Layers: 226
G0 X140.73500 Y129.76801 Z45.20000 F2400.00000
G1 X139.84000 Y182.64799 Z45.22328 E1.74529 F2400.00000
G1 X115.82500 Y182.24100 Z45.23385 E0.79261 F2400.00000
G1 X116.72000 Y129.36200 Z45.25712 E1.74526 F2400.00000
G1 X118.35900 Y129.38901 Z45.25784 E0.05409 F2400.00000
G1 X140.73500 Y129.76801 Z45.26769 E0.73851 F2400.00000
G1 X139.96327 Y130.51404 Z45.26816 E0.03542 F2400.00000
G1 X139.09395 Y181.87624 Z45.29077 E1.69520 F2400.00000
G1 X116.59673 Y181.49497 Z45.30067 E0.74251 F2400.00000
G1 X117.46605 Y130.13340 Z45.32328 E1.69517 F2400.00000
G1 X118.34632 Y130.14790 Z45.32366 E0.02905 F2400.00000
G1 X139.96327 Y130.51404 Z45.33318 E0.71346 F2400.00000
G1 X140.34913 Y130.14102 Z45.33341 E0.01771 F2400.00000
G1 X139.46697 Y182.26212 Z45.35635 E1.72024 F2400.00000
G1 X116.21086 Y181.86798 Z45.36659 E0.76756 F2400.00000
G1 X117.09303 Y129.74770 Z45.38953 E1.72022 F2400.00000
G1 X118.35266 Y129.76845 Z45.39008 E0.04157 F2400.00000
G1 X140.34913 Y130.14102 Z45.39977 E0.72599 F2400.00000
G1 X140.73500 Y129.76801 Z45.40000 E0.01771 F2400.00000
G1 X140.84000 Y129.77000 Z45.40000 E0.00339 F2400.00000
; Layers: 227
G0 X140.84000 Y129.77000 Z45.40000 F2400.00000
G1 X139.94501 Y182.64999 Z45.42321 E1.74529 F2400.00000
G1 X115.72000 Y182.24001 Z45.43384 E0.79954 F2400.00000
G1 X116.61500 Y129.36000 Z45.45705 E1.74529 F2400.00000
G1 X118.31500 Y129.38901 Z45.45780 E0.05611 F2400.00000
G1 X140.84000 Y129.77000 Z45.46768 E0.74343 F2400.00000
G1 X140.06826 Y130.51606 Z45.46815 E0.03542 F2400.00000
G1 X139.19896 Y181.87826 Z45.49070 E1.69520 F2400.00000
G1 X116.49174 Y181.49396 Z45.50066 E0.74945 F2400.00000
G1 X117.36104 Y130.13184 Z45.52321 E1.69519 F2400.00000
G1 X118.30211 Y130.14790 Z45.52362 E0.03106 F2400.00000
G1 X140.06826 Y130.51606 Z45.53317 E0.71839 F2400.00000
G1 X140.45413 Y130.14303 Z45.53341 E0.01771 F2400.00000
G1 X139.57198 Y182.26413 Z45.55629 E1.72024 F2400.00000
G1 X116.10587 Y181.86698 Z45.56659 E0.77449 F2400.00000
G1 X116.98802 Y129.74592 Z45.58946 E1.72024 F2400.00000
G1 X118.30856 Y129.76845 Z45.59004 E0.04358 F2400.00000
G1 X140.45413 Y130.14303 Z45.59976 E0.73091 F2400.00000
G1 X140.84000 Y129.77000 Z45.60000 E0.01771 F2400.00000
G1 X140.94400 Y129.77200 Z45.60000 E0.00336 F2400.00000
; Layers: 228
G0 X140.94400 Y129.77200 Z45.60000 F2400.00000
G1 X140.04900 Y182.65100 Z45.62314 E1.74526 F2400.00000
G1 X115.61400 Y182.23801 Z45.63384 E0.80647 F2400.00000
G1 X116.50900 Y129.35800 Z45.65699 E1.74529 F2400.00000
G1 X118.27200 Y129.38800 Z45.65776 E0.05819 F2400.00000
G1 X140.94400 Y129.77200 Z45.66768 E0.74828 F2400.00000
G1 X140.17226 Y130.51804 Z45.66815 E0.03542 F2400.00000
G1 X139.30295 Y181.87928 Z45.69063 E1.69516 F2400.00000
G1 X116.38573 Y181.49194 Z45.70066 E0.75638 F2400.00000
G1 X117.25505 Y130.12981 Z45.72314 E1.69519 F2400.00000
G1 X118.25912 Y130.14689 Z45.72358 E0.03314 F2400.00000
G1 X140.17226 Y130.51804 Z45.73318 E0.72324 F2400.00000
G1 X140.55813 Y130.14502 Z45.73341 E0.01771 F2400.00000
G1 X139.67597 Y182.26514 Z45.75622 E1.72021 F2400.00000
G1 X115.99987 Y181.86497 Z45.76659 E0.78142 F2400.00000
G1 X116.88203 Y129.74390 Z45.78940 E1.72024 F2400.00000
G1 X118.26556 Y129.76745 Z45.79001 E0.04566 F2400.00000
G1 X140.55813 Y130.14502 Z45.79976 E0.73576 F2400.00000
G1 X140.94400 Y129.77200 Z45.80000 E0.01771 F2400.00000
G1 X141.04900 Y129.77299 Z45.80000 E0.00339 F2400.00000
; Layers: 229
G0 X141.04900 Y129.77299 Z45.80000 F2400.00000
G1 X140.15401 Y182.65300 Z45.82308 E1.74529 F2400.00000
G1 X115.50800 Y182.23599 Z45.83384 E0.81343 F2400.00000
G1 X116.40300 Y129.35600 Z45.85692 E1.74529 F2400.00000
G1 X118.22800 Y129.38699 Z45.85772 E0.06023 F2400.00000
G1 X141.04900 Y129.77299 Z45.86768 E0.75320 F2400.00000
G1 X140.27726 Y130.51905 Z45.86815 E0.03542 F2400.00000
G1 X139.40796 Y181.88127 Z45.89057 E1.69520 F2400.00000
G1 X116.27974 Y181.48994 Z45.90066 E0.76334 F2400.00000
G1 X117.14905 Y130.12778 Z45.92308 E1.69519 F2400.00000
G1 X118.21514 Y130.14588 Z45.92355 E0.03519 F2400.00000
G1 X140.27726 Y130.51905 Z45.93318 E0.72815 F2400.00000
G1 X140.66313 Y130.14602 Z45.93341 E0.01771 F2400.00000
G1 X139.78098 Y182.26713 Z45.95616 E1.72024 F2400.00000
G1 X115.89387 Y181.86297 Z45.96659 E0.78839 F2400.00000
G1 X116.77602 Y129.74189 Z45.98934 E1.72024 F2400.00000
G1 X118.22157 Y129.76644 Z45.98997 E0.04771 F2400.00000
G1 X140.66313 Y130.14602 Z45.99977 E0.74068 F2400.00000
G1 X141.04900 Y129.77299 Z46.00000 E0.01771 F2400.00000
G1 X141.15300 Y129.77499 Z46.00000 E0.00336 F2400.00000
; Layers: 230
G0 X141.15300 Y129.77499 Z46.00000 F2400.00000
G1 X140.25900 Y182.65500 Z46.02302 E1.74529 F2400.00000
G1 X115.40200 Y182.23399 Z46.03384 E0.82040 F2400.00000
G1 X116.29700 Y129.35500 Z46.05686 E1.74526 F2400.00000
G1 X118.18500 Y129.38699 Z46.05768 E0.06231 F2400.00000
G1 X141.15300 Y129.77499 Z46.06768 E0.75805 F2400.00000
G1 X140.38128 Y130.52107 Z46.06814 E0.03542 F2400.00000
G1 X139.51294 Y181.88325 Z46.09050 E1.69519 F2400.00000
G1 X116.17374 Y181.48796 Z46.10066 E0.77030 F2400.00000
G1 X117.04304 Y130.12675 Z46.12302 E1.69516 F2400.00000
G1 X118.17216 Y130.14588 Z46.12351 E0.03727 F2400.00000
G1 X140.38128 Y130.52107 Z46.13318 E0.73301 F2400.00000
G1 X140.76714 Y130.14803 Z46.13341 E0.01771 F2400.00000
G1 X139.88597 Y182.26913 Z46.15610 E1.72024 F2400.00000
G1 X115.78787 Y181.86097 Z46.16659 E0.79535 F2400.00000
G1 X116.67002 Y129.74087 Z46.18928 E1.72021 F2400.00000
G1 X118.17858 Y129.76644 Z46.18993 E0.04979 F2400.00000
G1 X140.76714 Y130.14803 Z46.19977 E0.74553 F2400.00000
G1 X141.15300 Y129.77499 Z46.20000 E0.01771 F2400.00000
G1 X141.25800 Y129.77699 Z46.20000 E0.00339 F2400.00000
; Layers: 231
G0 X141.25800 Y129.77699 Z46.20000 F2400.00000
G1 X140.36301 Y182.65700 Z46.22296 E1.74529 F2400.00000
G1 X115.29700 Y182.23199 Z46.23384 E0.82730 F2400.00000
G1 X116.19100 Y129.35300 Z46.25679 E1.74526 F2400.00000
G1 X118.14200 Y129.38600 Z46.25764 E0.06439 F2400.00000
G1 X141.25800 Y129.77699 Z46.26768 E0.76294 F2400.00000
G1 X140.48626 Y130.52305 Z46.26814 E0.03542 F2400.00000
G1 X139.61696 Y181.88524 Z46.29044 E1.69520 F2400.00000
G1 X116.06872 Y181.48597 Z46.30066 E0.77720 F2400.00000
G1 X116.93706 Y130.12473 Z46.32296 E1.69516 F2400.00000
G1 X118.12916 Y130.14489 Z46.32347 E0.03934 F2400.00000
G1 X140.48626 Y130.52305 Z46.33318 E0.73789 F2400.00000
G1 X140.87213 Y130.15002 Z46.33341 E0.01771 F2400.00000
G1 X139.98998 Y182.27112 Z46.35604 E1.72024 F2400.00000
G1 X115.68286 Y181.85898 Z46.36659 E0.80225 F2400.00000
G1 X116.56403 Y129.73886 Z46.38922 E1.72021 F2400.00000
G1 X118.13558 Y129.76545 Z46.38990 E0.05187 F2400.00000
G1 X140.87213 Y130.15002 Z46.39977 E0.75041 F2400.00000
G1 X141.25800 Y129.77699 Z46.40000 E0.01771 F2400.00000
G1 X141.36301 Y129.77901 Z46.40000 E0.00339 F2400.00000
; Layers: 232
G0 X141.36301 Y129.77901 Z46.40000 F2400.00000
G1 X140.46800 Y182.65800 Z46.42289 E1.74526 F2400.00000
G1 X115.19100 Y182.23100 Z46.43383 E0.83426 F2400.00000
G1 X116.08600 Y129.35100 Z46.45673 E1.74529 F2400.00000
G1 X118.09800 Y129.38499 Z46.45760 E0.06641 F2400.00000
G1 X141.36301 Y129.77901 Z46.46767 E0.76786 F2400.00000
G1 X140.59127 Y130.52505 Z46.46813 E0.03542 F2400.00000
G1 X139.72196 Y181.88629 Z46.49037 E1.69516 F2400.00000
G1 X115.96274 Y181.48493 Z46.50066 E0.78417 F2400.00000
G1 X116.83205 Y130.12271 Z46.52289 E1.69520 F2400.00000
G1 X118.08516 Y130.14389 Z46.52343 E0.04136 F2400.00000
G1 X140.59127 Y130.52505 Z46.53318 E0.74281 F2400.00000
G1 X140.97714 Y130.15203 Z46.53341 E0.01771 F2400.00000
G1 X140.09498 Y182.27215 Z46.55597 E1.72021 F2400.00000
G1 X115.57687 Y181.85797 Z46.56659 E0.80921 F2400.00000
G1 X116.45902 Y129.73686 Z46.58915 E1.72024 F2400.00000
G1 X118.09158 Y129.76444 Z46.58986 E0.05388 F2400.00000
G1 X140.97714 Y130.15203 Z46.59977 E0.75533 F2400.00000
G1 X141.36301 Y129.77901 Z46.60000 E0.01771 F2400.00000
G1 X141.46700 Y129.78101 Z46.60000 E0.00336 F2400.00000
; Layers: 233
G0 X141.46700 Y129.78101 Z46.60000 F2400.00000
G1 X140.57201 Y182.66000 Z46.62283 E1.74526 F2400.00000
G1 X115.08500 Y182.22900 Z46.63383 E0.84119 F2400.00000
G1 X115.98000 Y129.34900 Z46.65666 E1.74529 F2400.00000
G1 X118.05500 Y129.38400 Z46.65756 E0.06848 F2400.00000
G1 X141.46700 Y129.78101 Z46.66767 E0.77271 F2400.00000
G1 X140.69526 Y130.52703 Z46.66813 E0.03542 F2400.00000
G1 X139.82596 Y181.88828 Z46.69031 E1.69516 F2400.00000
G1 X115.85673 Y181.48295 Z46.70065 E0.79110 F2400.00000
G1 X116.72605 Y130.12069 Z46.72283 E1.69520 F2400.00000
G1 X118.04216 Y130.14289 Z46.72340 E0.04344 F2400.00000
G1 X140.69526 Y130.52703 Z46.73318 E0.74766 F2400.00000
G1 X141.08113 Y130.15402 Z46.73341 E0.01771 F2400.00000
G1 X140.19898 Y182.27414 Z46.75591 E1.72021 F2400.00000
G1 X115.47087 Y181.85597 Z46.76659 E0.81614 F2400.00000
G1 X116.35303 Y129.73485 Z46.78909 E1.72024 F2400.00000
G1 X118.04858 Y129.76345 Z46.78982 E0.05596 F2400.00000
G1 X141.08113 Y130.15402 Z46.79977 E0.76018 F2400.00000
G1 X141.46700 Y129.78101 Z46.80000 E0.01771 F2400.00000
G1 X141.57201 Y129.78200 Z46.80000 E0.00339 F2400.00000
; Layers: 234
G0 X141.57201 Y129.78200 Z46.80000 F2400.00000
G1 X140.67700 Y182.66200 Z46.82277 E1.74529 F2400.00000
G1 X114.97900 Y182.22701 Z46.83383 E0.84816 F2400.00000
G1 X115.87400 Y129.34700 Z46.85660 E1.74529 F2400.00000
G1 X118.01100 Y129.38400 Z46.85752 E0.07053 F2400.00000
G1 X141.57201 Y129.78200 Z46.86767 E0.77762 F2400.00000
G1 X140.80027 Y130.52807 Z46.86813 E0.03542 F2400.00000
G1 X139.93096 Y181.89027 Z46.89024 E1.69520 F2400.00000
G1 X115.75073 Y181.48096 Z46.90065 E0.79806 F2400.00000
G1 X116.62004 Y130.11903 Z46.92277 E1.69519 F2400.00000
G1 X117.99802 Y130.14289 Z46.92336 E0.04548 F2400.00000
G1 X140.80027 Y130.52807 Z46.93318 E0.75258 F2400.00000
G1 X141.18614 Y130.15503 Z46.93341 E0.01771 F2400.00000
G1 X140.30398 Y182.27613 Z46.95585 E1.72024 F2400.00000
G1 X115.36486 Y181.85398 Z46.96659 E0.82311 F2400.00000
G1 X116.24702 Y129.73302 Z46.98903 E1.72024 F2400.00000
G1 X118.00451 Y129.76345 Z46.98979 E0.05801 F2400.00000
G1 X141.18614 Y130.15503 Z46.99977 E0.76510 F2400.00000
G1 X141.57201 Y129.78200 Z47.00000 E0.01771 F2400.00000
G1 X141.67700 Y129.78400 Z47.00000 E0.00339 F2400.00000
; Layers: 235
G0 X141.67700 Y129.78400 Z47.00000 F2400.00000
G1 X140.78200 Y182.66400 Z47.02271 E1.74529 F2400.00000
G1 X114.87300 Y182.22501 Z47.03383 E0.85512 F2400.00000
G1 X115.76800 Y129.34599 Z47.05654 E1.74526 F2400.00000
G1 X117.96800 Y129.38300 Z47.05748 E0.07261 F2400.00000
G1 X141.67700 Y129.78400 Z47.06766 E0.78251 F2400.00000
G1 X140.90527 Y130.53005 Z47.06812 E0.03542 F2400.00000
G1 X140.03595 Y181.89225 Z47.09018 E1.69520 F2400.00000
G1 X115.64474 Y181.47897 Z47.10065 E0.80503 F2400.00000
G1 X116.51405 Y130.11765 Z47.12271 E1.69517 F2400.00000
G1 X117.95520 Y130.14189 Z47.12333 E0.04756 F2400.00000
G1 X140.90527 Y130.53005 Z47.13318 E0.75746 F2400.00000
G1 X141.29113 Y130.15702 Z47.13341 E0.01771 F2400.00000
G1 X140.40897 Y182.27813 Z47.15579 E1.72024 F2400.00000
G1 X115.25887 Y181.85199 Z47.16659 E0.83007 F2400.00000
G1 X116.14102 Y129.73182 Z47.18897 E1.72021 F2400.00000
G1 X117.96160 Y129.76244 Z47.18975 E0.06009 F2400.00000
G1 X141.29113 Y130.15702 Z47.19977 E0.76998 F2400.00000
G1 X141.67700 Y129.78400 Z47.20000 E0.01771 F2400.00000
G1 X141.78101 Y129.78600 Z47.20000 E0.00336 F2400.00000
; Layers: 236
G0 X141.78101 Y129.78600 Z47.20000 F2400.00000
G1 X140.88600 Y182.66499 Z47.22265 E1.74526 F2400.00000
G1 X114.76800 Y182.22301 Z47.23383 E0.86202 F2400.00000
G1 X115.66300 Y129.34399 Z47.25648 E1.74526 F2400.00000
G1 X117.92400 Y129.38200 Z47.25745 E0.07462 F2400.00000
G1 X141.78101 Y129.78600 Z47.26766 E0.78739 F2400.00000
G1 X141.00927 Y130.53204 Z47.26812 E0.03542 F2400.00000
G1 X140.13995 Y181.89326 Z47.29012 E1.69516 F2400.00000
G1 X115.53973 Y181.47696 Z47.30065 E0.81192 F2400.00000
G1 X116.40905 Y130.11564 Z47.32265 E1.69517 F2400.00000
G1 X117.91120 Y130.14090 Z47.32329 E0.04958 F2400.00000
G1 X141.00927 Y130.53204 Z47.33318 E0.76235 F2400.00000
G1 X141.39514 Y130.15902 Z47.33341 E0.01771 F2400.00000
G1 X140.51298 Y182.27913 Z47.35573 E1.72021 F2400.00000
G1 X115.15387 Y181.84998 Z47.36659 E0.83697 F2400.00000
G1 X116.03603 Y129.72982 Z47.38891 E1.72021 F2400.00000
G1 X117.91760 Y129.76145 Z47.38972 E0.06210 F2400.00000
G1 X141.39514 Y130.15902 Z47.39977 E0.77487 F2400.00000
G1 X141.78101 Y129.78600 Z47.40000 E0.01771 F2400.00000
G1 X141.88600 Y129.78799 Z47.40000 E0.00339 F2400.00000
; Layers: 237
G0 X141.88600 Y129.78799 Z47.40000 F2400.00000
G1 X140.99100 Y182.66701 Z47.42258 E1.74526 F2400.00000
G1 X114.66200 Y182.22200 Z47.43383 E0.86898 F2400.00000
G1 X115.55700 Y129.34200 Z47.45641 E1.74529 F2400.00000
G1 X117.88100 Y129.38100 Z47.45740 E0.07670 F2400.00000
G1 X141.88600 Y129.78799 Z47.46766 E0.79228 F2400.00000
G1 X141.11427 Y130.53402 Z47.46811 E0.03542 F2400.00000
G1 X140.24495 Y181.89529 Z47.49005 E1.69516 F2400.00000
G1 X115.43374 Y181.47594 Z47.50065 E0.81889 F2400.00000
G1 X116.30305 Y130.11362 Z47.52258 E1.69520 F2400.00000
G1 X117.86820 Y130.13989 Z47.52325 E0.05166 F2400.00000
G1 X141.11427 Y130.53402 Z47.53318 E0.76723 F2400.00000
G1 X141.50013 Y130.16101 Z47.53341 E0.01771 F2400.00000
G1 X140.61797 Y182.28115 Z47.55567 E1.72021 F2400.00000
G1 X115.04787 Y181.84897 Z47.56659 E0.84393 F2400.00000
G1 X115.93002 Y129.72781 Z47.58885 E1.72024 F2400.00000
G1 X117.87460 Y129.76044 Z47.58968 E0.06418 F2400.00000
G1 X141.50013 Y130.16101 Z47.59977 E0.77975 F2400.00000
G1 X141.88600 Y129.78799 Z47.60000 E0.01771 F2400.00000
G1 X141.99001 Y129.78900 Z47.60000 E0.00336 F2400.00000
; Layers: 238
G0 X141.99001 Y129.78900 Z47.60000 F2400.00000
G1 X141.09500 Y182.66901 Z47.62252 E1.74529 F2400.00000
G1 X114.55600 Y182.22000 Z47.63383 E0.87591 F2400.00000
G1 X115.45100 Y129.34000 Z47.65635 E1.74529 F2400.00000
G1 X117.83800 Y129.38100 Z47.65737 E0.07878 F2400.00000
G1 X141.99001 Y129.78900 Z47.66765 E0.79713 F2400.00000
G1 X141.21827 Y130.53507 Z47.66811 E0.03542 F2400.00000
G1 X140.34895 Y181.89728 Z47.68999 E1.69520 F2400.00000
G1 X115.32774 Y181.47395 Z47.70065 E0.82582 F2400.00000
G1 X116.19704 Y130.11192 Z47.72252 E1.69519 F2400.00000
G1 X117.82507 Y130.13989 Z47.72322 E0.05373 F2400.00000
G1 X141.21827 Y130.53507 Z47.73318 E0.77209 F2400.00000
G1 X141.60414 Y130.16204 Z47.73341 E0.01771 F2400.00000
G1 X140.72198 Y182.28314 Z47.75561 E1.72024 F2400.00000
G1 X114.94187 Y181.84698 Z47.76659 E0.85087 F2400.00000
G1 X115.82402 Y129.72596 Z47.78879 E1.72024 F2400.00000
G1 X117.83153 Y129.76044 Z47.78965 E0.06626 F2400.00000
G1 X141.60414 Y130.16204 Z47.79977 E0.78461 F2400.00000
G1 X141.99001 Y129.78900 Z47.80000 E0.01771 F2400.00000
G1 X142.09500 Y129.79100 Z47.80000 E0.00339 F2400.00000
; Layers: 239
G0 X142.09500 Y129.79100 Z47.80000 F2400.00000
G1 X141.20000 Y182.67101 Z47.82246 E1.74529 F2400.00000
G1 X114.45000 Y182.21800 Z47.83383 E0.88288 F2400.00000
G1 X115.34500 Y129.33800 Z47.85629 E1.74529 F2400.00000
G1 X117.79400 Y129.38000 Z47.85733 E0.08083 F2400.00000
G1 X142.09500 Y129.79100 Z47.86765 E0.80205 F2400.00000
G1 X141.32327 Y130.53706 Z47.86811 E0.03542 F2400.00000
G1 X140.45395 Y181.89926 Z47.88993 E1.69520 F2400.00000
G1 X115.22173 Y181.47196 Z47.90064 E0.83278 F2400.00000
G1 X116.09105 Y130.10991 Z47.92246 E1.69519 F2400.00000
G1 X117.78107 Y130.13889 Z47.92318 E0.05578 F2400.00000
G1 X141.32327 Y130.53706 Z47.93318 E0.77700 F2400.00000
G1 X141.70913 Y130.16403 Z47.93341 E0.01771 F2400.00000
G1 X140.82697 Y182.28513 Z47.95555 E1.72024 F2400.00000
G1 X114.83586 Y181.84498 Z47.96659 E0.85783 F2400.00000
G1 X115.71802 Y129.72395 Z47.98873 E1.72024 F2400.00000
G1 X117.78754 Y129.75945 Z47.98961 E0.06830 F2400.00000
G1 X141.70913 Y130.16403 Z47.99977 E0.78953 F2400.00000
G1 X142.09500 Y129.79100 Z48.00000 E0.01771 F2400.00000
G1 X142.20000 Y129.79300 Z48.00000 E0.00339 F2400.00000
; Layers: 240
G0 X142.20000 Y129.79300 Z48.00000 F2400.00000
G1 X141.30499 Y182.67300 Z48.02240 E1.74529 F2400.00000
G1 X114.34400 Y182.21600 Z48.03383 E0.88984 F2400.00000
G1 X115.23900 Y129.33701 Z48.05623 E1.74526 F2400.00000
G1 X117.75100 Y129.37900 Z48.05729 E0.08291 F2400.00000
G1 X142.20000 Y129.79300 Z48.06765 E0.80693 F2400.00000
G1 X141.42826 Y130.53904 Z48.06810 E0.03542 F2400.00000
G1 X140.55895 Y181.90125 Z48.08986 E1.69520 F2400.00000
G1 X115.11574 Y181.46998 Z48.10064 E0.83975 F2400.00000
G1 X115.98505 Y130.10858 Z48.12240 E1.69517 F2400.00000
G1 X117.73823 Y130.13789 Z48.12315 E0.05786 F2400.00000
G1 X141.42826 Y130.53904 Z48.13318 E0.78188 F2400.00000
G1 X141.81413 Y130.16602 Z48.13341 E0.01771 F2400.00000
G1 X140.93197 Y182.28713 Z48.15549 E1.72024 F2400.00000
G1 X114.72987 Y181.84299 Z48.16659 E0.86479 F2400.00000
G1 X115.61202 Y129.72279 Z48.18867 E1.72021 F2400.00000
G1 X117.74462 Y129.75844 Z48.18958 E0.07039 F2400.00000
G1 X141.81413 Y130.16602 Z48.19977 E0.79441 F2400.00000
G1 X142.20000 Y129.79300 Z48.20000 E0.01771 F2400.00000
G1 X142.30400 Y129.79500 Z48.20000 E0.00336 F2400.00000
; Layers: 241
G0 X142.30400 Y129.79500 Z48.20000 F2400.00000
G1 X141.40900 Y182.67400 Z48.22234 E1.74526 F2400.00000
G1 X114.23900 Y182.21400 Z48.23382 E0.89674 F2400.00000
G1 X115.13400 Y129.33501 Z48.25617 E1.74526 F2400.00000
G1 X117.70700 Y129.37801 Z48.25726 E0.08492 F2400.00000
G1 X142.30400 Y129.79500 Z48.26765 E0.81182 F2400.00000
G1 X141.53227 Y130.54102 Z48.26810 E0.03542 F2400.00000
G1 X140.66295 Y181.90226 Z48.28980 E1.69516 F2400.00000
G1 X115.01073 Y181.46796 Z48.30064 E0.84664 F2400.00000
G1 X115.88005 Y130.10658 Z48.32234 E1.69517 F2400.00000
G1 X117.69423 Y130.13690 Z48.32311 E0.05988 F2400.00000
G1 X141.53227 Y130.54102 Z48.33318 E0.78677 F2400.00000
G1 X141.91813 Y130.16801 Z48.33341 E0.01771 F2400.00000
G1 X141.03597 Y182.28813 Z48.35543 E1.72021 F2400.00000
G1 X114.62487 Y181.84098 Z48.36659 E0.87169 F2400.00000
G1 X115.50703 Y129.72079 Z48.38862 E1.72021 F2400.00000
G1 X117.70061 Y129.75745 Z48.38954 E0.07240 F2400.00000
G1 X141.91813 Y130.16801 Z48.39977 E0.79929 F2400.00000
G1 X142.30400 Y129.79500 Z48.40000 E0.01771 F2400.00000
G1 X142.40900 Y129.79601 Z48.40000 E0.00339 F2400.00000
; Layers: 242
G0 X142.40900 Y129.79601 Z48.40000 F2400.00000
G1 X141.51401 Y182.67599 Z48.42228 E1.74529 F2400.00000
G1 X114.13300 Y182.21300 Z48.43382 E0.90370 F2400.00000
G1 X115.02800 Y129.33299 Z48.45610 E1.74529 F2400.00000
G1 X117.66400 Y129.37801 Z48.45722 E0.08700 F2400.00000
G1 X142.40900 Y129.79601 Z48.46764 E0.81670 F2400.00000
G1 X141.63726 Y130.54208 Z48.46810 E0.03542 F2400.00000
G1 X140.76796 Y181.90427 Z48.48974 E1.69520 F2400.00000
G1 X114.90474 Y181.46694 Z48.50064 E0.85361 F2400.00000
G1 X115.77404 Y130.10484 Z48.52228 E1.69519 F2400.00000
G1 X117.65111 Y130.13690 Z48.52307 E0.06195 F2400.00000
G1 X141.63726 Y130.54208 Z48.53318 E0.79166 F2400.00000
G1 X142.02313 Y130.16904 Z48.53341 E0.01771 F2400.00000
G1 X141.14098 Y182.29013 Z48.55537 E1.72024 F2400.00000
G1 X114.51887 Y181.83997 Z48.56659 E0.87866 F2400.00000
G1 X115.40102 Y129.71892 Z48.58855 E1.72024 F2400.00000
G1 X117.65756 Y129.75745 Z48.58950 E0.07448 F2400.00000
G1 X142.02313 Y130.16904 Z48.59977 E0.80418 F2400.00000
G1 X142.40900 Y129.79601 Z48.60000 E0.01771 F2400.00000
G1 X142.51300 Y129.79800 Z48.60000 E0.00336 F2400.00000
; Layers: 243
G0 X142.51300 Y129.79800 Z48.60000 F2400.00000
G1 X141.61900 Y182.67799 Z48.62222 E1.74529 F2400.00000
G1 X114.02700 Y182.21100 Z48.63382 E0.91067 F2400.00000
G1 X114.92200 Y129.33099 Z48.65604 E1.74529 F2400.00000
G1 X117.62100 Y129.37700 Z48.65718 E0.08908 F2400.00000
G1 X142.51300 Y129.79800 Z48.66764 E0.82155 F2400.00000
G1 X141.74128 Y130.54406 Z48.66809 E0.03542 F2400.00000
G1 X140.87294 Y181.90626 Z48.68968 E1.69519 F2400.00000
G1 X114.79874 Y181.46495 Z48.70064 E0.86057 F2400.00000
G1 X115.66804 Y130.10282 Z48.72222 E1.69519 F2400.00000
G1 X117.60812 Y130.13589 Z48.72304 E0.06403 F2400.00000
G1 X141.74128 Y130.54406 Z48.73318 E0.79651 F2400.00000
G1 X142.12714 Y130.17103 Z48.73341 E0.01771 F2400.00000
G1 X141.24597 Y182.29213 Z48.75531 E1.72024 F2400.00000
G1 X114.41287 Y181.83798 Z48.76659 E0.88562 F2400.00000
G1 X115.29502 Y129.71691 Z48.78850 E1.72024 F2400.00000
G1 X117.61456 Y129.75644 Z48.78947 E0.07656 F2400.00000
G1 X142.12714 Y130.17103 Z48.79977 E0.80903 F2400.00000
G1 X142.51300 Y129.79800 Z48.80000 E0.01771 F2400.00000
G1 X142.61800 Y129.80000 Z48.80000 E0.00339 F2400.00000
; Layers: 244
G0 X142.61800 Y129.80000 Z48.80000 F2400.00000
G1 X141.72301 Y182.67999 Z48.82217 E1.74529 F2400.00000
G1 X113.92100 Y182.20900 Z48.83382 E0.91760 F2400.00000
G1 X114.81600 Y129.33000 Z48.85599 E1.74526 F2400.00000
G1 X117.57700 Y129.37601 Z48.85714 E0.09113 F2400.00000
G1 X142.61800 Y129.80000 Z48.86764 E0.82647 F2400.00000
G1 X141.84626 Y130.54604 Z48.86809 E0.03542 F2400.00000
G1 X140.97696 Y181.90825 Z48.88962 E1.69520 F2400.00000
G1 X114.69273 Y181.46296 Z48.90064 E0.86750 F2400.00000
G1 X115.56205 Y130.10154 Z48.92217 E1.69517 F2400.00000
G1 X117.56426 Y130.13490 Z48.92300 E0.06608 F2400.00000
G1 X141.84626 Y130.54604 Z48.93318 E0.80142 F2400.00000
G1 X142.23213 Y130.17302 Z48.93341 E0.01771 F2400.00000
G1 X141.34998 Y182.29412 Z48.95526 E1.72024 F2400.00000
G1 X114.30687 Y181.83598 Z48.96659 E0.89255 F2400.00000
G1 X115.18903 Y129.71577 Z48.98844 E1.72021 F2400.00000
G1 X117.57063 Y129.75545 Z48.98944 E0.07860 F2400.00000
G1 X142.23213 Y130.17302 Z48.99978 E0.81395 F2400.00000
G1 X142.61800 Y129.80000 Z49.00000 E0.01771 F2400.00000
G1 X142.72301 Y129.80200 Z49.00000 E0.00339 F2400.00000
; Layers: 245
G0 X142.72301 Y129.80200 Z49.00000 F2400.00000
G1 X141.82800 Y182.68100 Z49.02211 E1.74526 F2400.00000
G1 X113.81600 Y182.20700 Z49.03382 E0.92453 F2400.00000
G1 X114.71000 Y129.32800 Z49.05593 E1.74526 F2400.00000
G1 X117.53400 Y129.37601 Z49.05711 E0.09321 F2400.00000
G1 X142.72301 Y129.80200 Z49.06764 E0.83136 F2400.00000
G1 X141.95127 Y130.54806 Z49.06809 E0.03542 F2400.00000
G1 X141.08196 Y181.90927 Z49.08956 E1.69516 F2400.00000
G1 X114.58772 Y181.46095 Z49.10064 E0.87443 F2400.00000
G1 X115.45606 Y130.09979 Z49.12211 E1.69516 F2400.00000
G1 X117.52113 Y130.13490 Z49.12297 E0.06816 F2400.00000
G1 X141.95127 Y130.54806 Z49.13318 E0.80631 F2400.00000
G1 X142.33714 Y130.17503 Z49.13341 E0.01771 F2400.00000
G1 X141.45498 Y182.29513 Z49.15520 E1.72021 F2400.00000
G1 X114.20186 Y181.83398 Z49.16659 E0.89948 F2400.00000
G1 X115.08303 Y129.71390 Z49.18838 E1.72021 F2400.00000
G1 X117.52756 Y129.75545 Z49.18940 E0.08068 F2400.00000
G1 X142.33714 Y130.17503 Z49.19978 E0.81883 F2400.00000
G1 X142.72301 Y129.80200 Z49.20000 E0.01771 F2400.00000
G1 X142.82700 Y129.80400 Z49.20000 E0.00336 F2400.00000
; Layers: 246
G0 X142.82700 Y129.80400 Z49.20000 F2400.00000
G1 X141.93201 Y182.68300 Z49.22205 E1.74526 F2400.00000
G1 X113.71000 Y182.20599 Z49.23382 E0.93146 F2400.00000
G1 X114.60500 Y129.32600 Z49.25587 E1.74529 F2400.00000
G1 X117.49000 Y129.37500 Z49.25707 E0.09522 F2400.00000
G1 X142.82700 Y129.80400 Z49.26764 E0.83624 F2400.00000
G1 X142.05526 Y130.55004 Z49.26808 E0.03542 F2400.00000
G1 X141.18596 Y181.91128 Z49.28950 E1.69516 F2400.00000
G1 X114.48174 Y181.45993 Z49.30063 E0.88137 F2400.00000
G1 X115.35105 Y130.09778 Z49.32205 E1.69519 F2400.00000
G1 X117.47713 Y130.13389 Z49.32294 E0.07017 F2400.00000
G1 X142.05526 Y130.55004 Z49.33319 E0.81119 F2400.00000
G1 X142.44113 Y130.17702 Z49.33341 E0.01771 F2400.00000
G1 X141.55898 Y182.29714 Z49.35514 E1.72021 F2400.00000
G1 X114.09587 Y181.83296 Z49.36659 E0.90641 F2400.00000
G1 X114.97803 Y129.71189 Z49.38833 E1.72024 F2400.00000
G1 X117.48356 Y129.75445 Z49.38937 E0.08269 F2400.00000
G1 X142.44113 Y130.17702 Z49.39978 E0.82372 F2400.00000
G1 X142.82700 Y129.80400 Z49.40000 E0.01771 F2400.00000
G1 X142.93201 Y129.80499 Z49.40000 E0.00339 F2400.00000
; Layers: 247
G0 X142.93201 Y129.80499 Z49.40000 F2400.00000
G1 X142.03700 Y182.68500 Z49.42199 E1.74529 F2400.00000
G1 X113.60400 Y182.20399 Z49.43381 E0.93842 F2400.00000
G1 X114.49900 Y129.32401 Z49.45581 E1.74529 F2400.00000
G1 X117.44700 Y129.37399 Z49.45703 E0.09730 F2400.00000
G1 X142.93201 Y129.80499 Z49.46763 E0.84113 F2400.00000
G1 X142.16027 Y130.55105 Z49.46808 E0.03542 F2400.00000
G1 X141.29096 Y181.91327 Z49.48944 E1.69520 F2400.00000
G1 X114.37573 Y181.45794 Z49.50063 E0.88833 F2400.00000
G1 X115.24505 Y130.09576 Z49.52199 E1.69519 F2400.00000
G1 X117.43415 Y130.13288 Z49.52290 E0.07225 F2400.00000
G1 X142.16027 Y130.55105 Z49.53318 E0.81608 F2400.00000
G1 X142.54614 Y130.17802 Z49.53341 E0.01771 F2400.00000
G1 X141.66398 Y182.29913 Z49.55508 E1.72024 F2400.00000
G1 X113.98986 Y181.83097 Z49.56659 E0.91338 F2400.00000
G1 X114.87202 Y129.70988 Z49.58827 E1.72024 F2400.00000
G1 X117.44057 Y129.75344 Z49.58933 E0.08477 F2400.00000
G1 X142.54614 Y130.17802 Z49.59978 E0.82860 F2400.00000
G1 X142.93201 Y129.80499 Z49.60000 E0.01771 F2400.00000
G1 X143.03700 Y129.80701 Z49.60000 E0.00339 F2400.00000
; Layers: 248
G0 X143.03700 Y129.80701 Z49.60000 F2400.00000
G1 X142.14200 Y182.68700 Z49.62193 E1.74529 F2400.00000
G1 X113.49800 Y182.20200 Z49.63381 E0.94539 F2400.00000
G1 X114.39300 Y129.32201 Z49.65575 E1.74529 F2400.00000
G1 X117.40400 Y129.37300 Z49.65700 E0.09938 F2400.00000
G1 X143.03700 Y129.80701 Z49.66763 E0.84601 F2400.00000
G1 X142.26527 Y130.55305 Z49.66807 E0.03542 F2400.00000
G1 X141.39595 Y181.91526 Z49.68938 E1.69520 F2400.00000
G1 X114.26974 Y181.45595 Z49.70063 E0.89529 F2400.00000
G1 X115.13904 Y130.09375 Z49.72193 E1.69520 F2400.00000
G1 X117.39115 Y130.13189 Z49.72287 E0.07433 F2400.00000
G1 X142.26527 Y130.55305 Z49.73318 E0.82096 F2400.00000
G1 X142.65113 Y130.18003 Z49.73341 E0.01771 F2400.00000
G1 X141.76897 Y182.30113 Z49.75503 E1.72024 F2400.00000
G1 X113.88387 Y181.82897 Z49.76659 E0.92034 F2400.00000
G1 X114.76602 Y129.70788 Z49.78821 E1.72024 F2400.00000
G1 X117.39757 Y129.75245 Z49.78930 E0.08685 F2400.00000
G1 X142.65113 Y130.18003 Z49.79978 E0.83349 F2400.00000
G1 X143.03700 Y129.80701 Z49.80000 E0.01771 F2400.00000
G1 X143.14101 Y129.80901 Z49.80000 E0.00336 F2400.00000
; Layers: 249
G0 X143.14101 Y129.80901 Z49.80000 F2400.00000
G1 X142.24600 Y182.68800 Z49.82188 E1.74526 F2400.00000
G1 X113.39200 Y182.20000 Z49.83381 E0.95232 F2400.00000
G1 X114.28700 Y129.32100 Z49.85569 E1.74526 F2400.00000
G1 X117.36000 Y129.37300 Z49.85696 E0.10142 F2400.00000
G1 X143.14101 Y129.80901 Z49.86763 E0.85089 F2400.00000
G1 X142.36927 Y130.55506 Z49.86807 E0.03542 F2400.00000
G1 X141.49996 Y181.91628 Z49.88932 E1.69516 F2400.00000
G1 X114.16373 Y181.45394 Z49.90063 E0.90222 F2400.00000
G1 X115.03305 Y130.09273 Z49.92188 E1.69516 F2400.00000
G1 X117.34716 Y130.13189 Z49.92283 E0.07638 F2400.00000
G1 X142.36927 Y130.55506 Z49.93319 E0.82585 F2400.00000
G1 X142.75514 Y130.18203 Z49.93341 E0.01771 F2400.00000
G1 X141.87298 Y182.30214 Z49.95497 E1.72021 F2400.00000
G1 X113.77787 Y181.82697 Z49.96659 E0.92727 F2400.00000
G1 X114.66003 Y129.70687 Z49.98815 E1.72021 F2400.00000
G1 X117.35358 Y129.75245 Z49.98927 E0.08890 F2400.00000
G1 X142.75514 Y130.18203 Z49.99978 E0.83837 F2400.00000
G1 X143.14101 Y129.80901 Z50.00000 E0.01771 F2400.00000
G1 X143.24600 Y129.81100 Z50.00000 E0.00339 F2400.00000
; Layers: 250
G0 X143.24600 Y129.81100 Z50.00000 F2400.00000
G1 X142.35100 Y182.69000 Z50.02182 E1.74526 F2400.00000
G1 X113.28700 Y182.19800 Z50.03381 E0.95925 F2400.00000
G1 X114.18200 Y129.31900 Z50.05563 E1.74526 F2400.00000
G1 X117.31700 Y129.37199 Z50.05693 E0.10347 F2400.00000
G1 X143.24600 Y129.81100 Z50.06762 E0.85578 F2400.00000
G1 X142.47427 Y130.55705 Z50.06807 E0.03542 F2400.00000
G1 X141.60495 Y181.91826 Z50.08926 E1.69516 F2400.00000
G1 X114.05874 Y181.45195 Z50.10063 E0.90916 F2400.00000
G1 X114.92805 Y130.09072 Z50.12182 E1.69516 F2400.00000
G1 X117.30416 Y130.13089 Z50.12280 E0.07842 F2400.00000
G1 X142.47427 Y130.55705 Z50.13319 E0.83073 F2400.00000
G1 X142.86013 Y130.18403 Z50.13341 E0.01771 F2400.00000
G1 X141.97797 Y182.30413 Z50.15491 E1.72021 F2400.00000
G1 X113.67287 Y181.82498 Z50.16659 E0.93420 F2400.00000
G1 X114.55502 Y129.70486 Z50.18810 E1.72021 F2400.00000
G1 X117.31058 Y129.75144 Z50.18924 E0.09095 F2400.00000
G1 X142.86013 Y130.18403 Z50.19978 E0.84326 F2400.00000
G1 X143.24600 Y129.81100 Z50.20000 E0.01771 F2400.00000
G1 X143.35001 Y129.81200 Z50.20000 E0.00336 F2400.00000
; Layers: 251
G0 X143.35001 Y129.81200 Z50.20000 F2400.00000
G1 X142.45500 Y182.69200 Z50.22176 E1.74529 F2400.00000
G1 X113.18100 Y182.19701 Z50.23381 E0.96618 F2400.00000
G1 X114.07600 Y129.31700 Z50.25558 E1.74529 F2400.00000
G1 X117.27300 Y129.37100 Z50.25689 E0.10552 F2400.00000
G1 X143.35001 Y129.81200 Z50.26762 E0.86066 F2400.00000
G1 X142.57827 Y130.55805 Z50.26806 E0.03542 F2400.00000
G1 X141.70895 Y181.92028 Z50.28920 E1.69520 F2400.00000
G1 X113.95274 Y181.45095 Z50.30063 E0.91609 F2400.00000
G1 X114.82204 Y130.08871 Z50.32176 E1.69520 F2400.00000
G1 X117.26018 Y130.12989 Z50.32277 E0.08047 F2400.00000
G1 X142.57827 Y130.55805 Z50.33319 E0.83562 F2400.00000
G1 X142.96414 Y130.18503 Z50.33341 E0.01771 F2400.00000
G1 X142.08198 Y182.30614 Z50.35486 E1.72024 F2400.00000
G1 X113.56687 Y181.82398 Z50.36659 E0.94113 F2400.00000
G1 X114.44902 Y129.70286 Z50.38805 E1.72024 F2400.00000
G1 X117.26659 Y129.75045 Z50.38920 E0.09299 F2400.00000
G1 X142.96414 Y130.18503 Z50.39978 E0.84814 F2400.00000
G1 X143.35001 Y129.81200 Z50.40000 E0.01771 F2400.00000
G1 X143.45500 Y129.81400 Z50.40000 E0.00339 F2400.00000
; Layers: 252
G0 X143.45500 Y129.81400 Z50.40000 F2400.00000
G1 X142.56000 Y182.69400 Z50.42170 E1.74529 F2400.00000
G1 X113.07500 Y182.19501 Z50.43381 E0.97314 F2400.00000
G1 X113.97000 Y129.31500 Z50.45551 E1.74529 F2400.00000
G1 X117.23000 Y129.37000 Z50.45685 E0.10760 F2400.00000
G1 X143.45500 Y129.81400 Z50.46762 E0.86555 F2400.00000
G1 X142.68327 Y130.56004 Z50.46806 E0.03542 F2400.00000
G1 X141.81395 Y181.92227 Z50.48914 E1.69520 F2400.00000
G1 X113.84673 Y181.44896 Z50.50062 E0.92305 F2400.00000
G1 X114.71605 Y130.08670 Z50.52170 E1.69520 F2400.00000
G1 X117.21718 Y130.12889 Z50.52273 E0.08255 F2400.00000
G1 X142.68327 Y130.56004 Z50.53318 E0.84050 F2400.00000
G1 X143.06913 Y130.18702 Z50.53341 E0.01771 F2400.00000
G1 X142.18697 Y182.30813 Z50.55480 E1.72024 F2400.00000
G1 X113.46086 Y181.82198 Z50.56659 E0.94810 F2400.00000
G1 X114.34303 Y129.70085 Z50.58799 E1.72024 F2400.00000
G1 X117.22359 Y129.74944 Z50.58917 E0.09507 F2400.00000
G1 X143.06913 Y130.18702 Z50.59978 E0.85303 F2400.00000
G1 X143.45500 Y129.81400 Z50.60000 E0.01771 F2400.00000
G1 X143.56000 Y129.81599 Z50.60000 E0.00339 F2400.00000
; Layers: 253
G0 X143.56000 Y129.81599 Z50.60000 F2400.00000
G1 X142.66499 Y182.69600 Z50.62165 E1.74529 F2400.00000
G1 X112.96900 Y182.19299 Z50.63381 E0.98011 F2400.00000
G1 X113.86400 Y129.31300 Z50.65546 E1.74529 F2400.00000
G1 X117.18600 Y129.37000 Z50.65682 E0.10964 F2400.00000
G1 X143.56000 Y129.81599 Z50.66762 E0.87047 F2400.00000
G1 X142.78826 Y130.56205 Z50.66806 E0.03542 F2400.00000
G1 X141.91895 Y181.92425 Z50.68908 E1.69520 F2400.00000
G1 X113.74074 Y181.44696 Z50.70062 E0.93001 F2400.00000
G1 X114.61004 Y130.08491 Z50.72165 E1.69519 F2400.00000
G1 X117.17307 Y130.12889 Z50.72270 E0.08459 F2400.00000
G1 X142.78826 Y130.56205 Z50.73319 E0.84542 F2400.00000
G1 X143.17413 Y130.18902 Z50.73341 E0.01771 F2400.00000
G1 X142.29197 Y182.31013 Z50.75475 E1.72024 F2400.00000
G1 X113.35487 Y181.81997 Z50.76659 E0.95506 F2400.00000
G1 X114.23702 Y129.69896 Z50.78793 E1.72024 F2400.00000
G1 X117.17953 Y129.74944 Z50.78914 E0.09712 F2400.00000
G1 X143.17413 Y130.18902 Z50.79978 E0.85794 F2400.00000
G1 X143.56000 Y129.81599 Z50.80000 E0.01771 F2400.00000
G1 X143.66400 Y129.81799 Z50.80000 E0.00336 F2400.00000
; Layers: 254
G0 X143.66400 Y129.81799 Z50.80000 F2400.00000
G1 X142.76900 Y182.69701 Z50.82159 E1.74526 F2400.00000
G1 X112.86300 Y182.19099 Z50.83381 E0.98704 F2400.00000
G1 X113.75800 Y129.31200 Z50.85540 E1.74526 F2400.00000
G1 X117.14300 Y129.36900 Z50.85678 E0.11172 F2400.00000
G1 X143.66400 Y129.81799 Z50.86761 E0.87532 F2400.00000
G1 X142.89227 Y130.56404 Z50.86805 E0.03542 F2400.00000
G1 X142.02295 Y181.92527 Z50.88903 E1.69516 F2400.00000
G1 X113.63473 Y181.44494 Z50.90062 E0.93695 F2400.00000
G1 X114.50405 Y130.08367 Z50.92159 E1.69516 F2400.00000
G1 X117.13018 Y130.12790 Z50.92267 E0.08667 F2400.00000
G1 X142.89227 Y130.56404 Z50.93319 E0.85027 F2400.00000
G1 X143.27813 Y130.19101 Z50.93341 E0.01771 F2400.00000
G1 X142.39597 Y182.31114 Z50.95469 E1.72021 F2400.00000
G1 X113.24887 Y181.81797 Z50.96659 E0.96199 F2400.00000
G1 X114.13103 Y129.69783 Z50.98788 E1.72021 F2400.00000
G1 X117.13659 Y129.74845 Z50.98911 E0.09920 F2400.00000
G1 X143.27813 Y130.19101 Z50.99978 E0.86279 F2400.00000
G1 X143.66400 Y129.81799 Z51.00000 E0.01771 F2400.00000
G1 X143.76900 Y129.81900 Z51.00000 E0.00339 F2400.00000
; Layers: 255
G0 X143.76900 Y129.81900 Z51.00000 F2400.00000
G1 X142.87399 Y182.69901 Z51.02154 E1.74529 F2400.00000
G1 X112.75800 Y182.18900 Z51.03381 E0.99397 F2400.00000
G1 X113.65300 Y129.31000 Z51.05535 E1.74526 F2400.00000
G1 X117.10000 Y129.36800 Z51.05675 E0.11377 F2400.00000
G1 X143.76900 Y129.81900 Z51.06761 E0.88020 F2400.00000
G1 X142.99726 Y130.56506 Z51.06805 E0.03542 F2400.00000
G1 X142.12795 Y181.92726 Z51.08897 E1.69520 F2400.00000
G1 X113.52974 Y181.44296 Z51.10062 E0.94388 F2400.00000
G1 X114.39905 Y130.08166 Z51.12154 E1.69517 F2400.00000
G1 X117.08720 Y130.12689 Z51.12263 E0.08872 F2400.00000
G1 X142.99726 Y130.56506 Z51.13319 E0.85515 F2400.00000
G1 X143.38313 Y130.19203 Z51.13341 E0.01771 F2400.00000
G1 X142.50097 Y182.31313 Z51.15464 E1.72024 F2400.00000
G1 X113.14387 Y181.81598 Z51.16659 E0.96892 F2400.00000
G1 X114.02602 Y129.69583 Z51.18782 E1.72021 F2400.00000
G1 X117.09360 Y129.74744 Z51.18907 E0.10124 F2400.00000
G1 X143.38313 Y130.19203 Z51.19978 E0.86768 F2400.00000
G1 X143.76900 Y129.81900 Z51.20000 E0.01771 F2400.00000
G1 X143.87300 Y129.82100 Z51.20000 E0.00336 F2400.00000
; Layers: 256
G0 X143.87300 Y129.82100 Z51.20000 F2400.00000
G1 X142.97900 Y182.70100 Z51.22149 E1.74529 F2400.00000
G1 X112.65200 Y182.18800 Z51.23381 E1.00093 F2400.00000
G1 X113.54700 Y129.30800 Z51.25529 E1.74529 F2400.00000
G1 X117.05600 Y129.36700 Z51.25672 E0.11581 F2400.00000
G1 X143.87300 Y129.82100 Z51.26761 E0.88509 F2400.00000
G1 X143.10128 Y130.56704 Z51.26805 E0.03542 F2400.00000
G1 X142.23294 Y181.92928 Z51.28891 E1.69520 F2400.00000
G1 X113.42374 Y181.44195 Z51.30062 E0.95084 F2400.00000
G1 X114.29305 Y130.07965 Z51.32149 E1.69520 F2400.00000
G1 X117.04320 Y130.12590 Z51.32260 E0.09077 F2400.00000
G1 X143.10128 Y130.56704 Z51.33319 E0.86004 F2400.00000
G1 X143.48714 Y130.19402 Z51.33341 E0.01771 F2400.00000
G1 X142.60597 Y182.31514 Z51.35458 E1.72024 F2400.00000
G1 X113.03787 Y181.81498 Z51.36660 E0.97589 F2400.00000
G1 X113.92002 Y129.69382 Z51.38777 E1.72024 F2400.00000
G1 X117.04960 Y129.74645 Z51.38904 E0.10329 F2400.00000
G1 X143.48714 Y130.19402 Z51.39978 E0.87256 F2400.00000
G1 X143.87300 Y129.82100 Z51.40000 E0.01771 F2400.00000
G1 X143.97800 Y129.82300 Z51.40000 E0.00339 F2400.00000
; Layers: 257
G0 X143.97800 Y129.82300 Z51.40000 F2400.00000
G1 X143.08299 Y182.70300 Z51.42143 E1.74529 F2400.00000
G1 X112.54600 Y182.18600 Z51.43380 E1.00787 F2400.00000
G1 X113.44100 Y129.30600 Z51.45523 E1.74529 F2400.00000
G1 X117.01300 Y129.36700 Z51.45668 E0.11789 F2400.00000
G1 X143.97800 Y129.82300 Z51.46761 E0.88997 F2400.00000
G1 X143.20626 Y130.56906 Z51.46804 E0.03542 F2400.00000
G1 X142.33695 Y181.93126 Z51.48885 E1.69520 F2400.00000
G1 X113.31773 Y181.43996 Z51.50061 E0.95777 F2400.00000
G1 X114.18705 Y130.07785 Z51.52143 E1.69519 F2400.00000
G1 X117.00010 Y130.12589 Z51.52257 E0.09284 F2400.00000
G1 X143.20626 Y130.56906 Z51.53319 E0.86493 F2400.00000
G1 X143.59213 Y130.19603 Z51.53340 E0.01771 F2400.00000
G1 X142.70997 Y182.31713 Z51.55453 E1.72024 F2400.00000
G1 X112.93187 Y181.81298 Z51.56659 E0.98282 F2400.00000
G1 X113.81402 Y129.69193 Z51.58771 E1.72024 F2400.00000
G1 X117.00655 Y129.74645 Z51.58901 E0.10537 F2400.00000
G1 X143.59213 Y130.19603 Z51.59978 E0.87745 F2400.00000
G1 X143.97800 Y129.82300 Z51.60000 E0.01771 F2400.00000
G1 X144.08299 Y129.82500 Z51.60000 E0.00339 F2400.00000
; Layers: 258
G0 X144.08299 Y129.82500 Z51.60000 F2400.00000
G1 X143.18800 Y182.70399 Z51.62137 E1.74526 F2400.00000
G1 X112.44000 Y182.18401 Z51.63380 E1.01483 F2400.00000
G1 X113.33500 Y129.30400 Z51.65518 E1.74529 F2400.00000
G1 X116.96900 Y129.36600 Z51.65664 E0.11994 F2400.00000
G1 X144.08299 Y129.82500 Z51.66760 E0.89489 F2400.00000
G1 X143.31126 Y130.57104 Z51.66804 E0.03542 F2400.00000
G1 X142.44196 Y181.93227 Z51.68880 E1.69516 F2400.00000
G1 X113.21174 Y181.43795 Z51.70061 E0.96474 F2400.00000
G1 X114.08104 Y130.07584 Z51.72137 E1.69519 F2400.00000
G1 X116.95610 Y130.12489 Z51.72254 E0.09489 F2400.00000
G1 X143.31126 Y130.57104 Z51.73319 E0.86984 F2400.00000
G1 X143.69712 Y130.19802 Z51.73340 E0.01771 F2400.00000
G1 X142.81498 Y182.31813 Z51.75447 E1.72021 F2400.00000
G1 X112.82587 Y181.81098 Z51.76659 E0.98978 F2400.00000
G1 X113.70802 Y129.68992 Z51.78766 E1.72024 F2400.00000
G1 X116.96255 Y129.74544 Z51.78898 E0.10742 F2400.00000
G1 X143.69712 Y130.19802 Z51.79978 E0.88237 F2400.00000
G1 X144.08299 Y129.82500 Z51.80000 E0.01771 F2400.00000
G1 X144.18700 Y129.82700 Z51.80000 E0.00336 F2400.00000
; Layers: 259
G0 X144.18700 Y129.82700 Z51.80000 F2400.00000
G1 X143.29201 Y182.70599 Z51.82132 E1.74526 F2400.00000
G1 X112.33500 Y182.18201 Z51.83380 E1.02173 F2400.00000
G1 X113.22900 Y129.30299 Z51.85512 E1.74526 F2400.00000
G1 X116.92600 Y129.36501 Z51.85661 E0.12202 F2400.00000
G1 X144.18700 Y129.82700 Z51.86760 E0.89974 F2400.00000
G1 X143.41526 Y130.57303 Z51.86803 E0.03542 F2400.00000
G1 X142.54596 Y181.93426 Z51.88874 E1.69516 F2400.00000
G1 X113.10672 Y181.43596 Z51.90061 E0.97163 F2400.00000
G1 X113.97506 Y130.07461 Z51.92132 E1.69517 F2400.00000
G1 X116.91321 Y130.12390 Z51.92250 E0.09697 F2400.00000
G1 X143.41526 Y130.57303 Z51.93319 E0.87469 F2400.00000
G1 X143.80113 Y130.20001 Z51.93341 E0.01771 F2400.00000
G1 X142.91898 Y182.32013 Z51.95442 E1.72021 F2400.00000
G1 X112.72086 Y181.80898 Z51.96659 E0.99668 F2400.00000
G1 X113.60203 Y129.68880 Z51.98761 E1.72021 F2400.00000
G1 X116.91960 Y129.74445 Z51.98895 E0.10950 F2400.00000
G1 X143.80113 Y130.20001 Z51.99978 E0.88722 F2400.00000
G1 X144.18700 Y129.82700 Z52.00000 E0.01771 F2400.00000
G1 X144.29201 Y129.82800 Z52.00000 E0.00339 F2400.00000
; Layers: 260
G0 X144.29201 Y129.82800 Z52.00000 F2400.00000
G1 X143.39700 Y182.70799 Z52.02127 E1.74529 F2400.00000
G1 X112.22900 Y182.17999 Z52.03380 E1.02869 F2400.00000
G1 X113.12400 Y129.30099 Z52.05507 E1.74526 F2400.00000
G1 X116.88300 Y129.36400 Z52.05658 E0.12406 F2400.00000
G1 X144.29201 Y129.82800 Z52.06760 E0.90463 F2400.00000
G1 X143.52027 Y130.57405 Z52.06803 E0.03542 F2400.00000
G1 X142.65096 Y181.93625 Z52.08869 E1.69520 F2400.00000
G1 X113.00073 Y181.43396 Z52.10061 E0.97860 F2400.00000
G1 X113.87005 Y130.07261 Z52.12127 E1.69517 F2400.00000
G1 X116.87022 Y130.12289 Z52.12247 E0.09902 F2400.00000
G1 X143.52027 Y130.57405 Z52.13319 E0.87958 F2400.00000
G1 X143.90614 Y130.20102 Z52.13341 E0.01771 F2400.00000
G1 X143.02398 Y182.32212 Z52.15437 E1.72024 F2400.00000
G1 X112.61486 Y181.80697 Z52.16660 E1.00364 F2400.00000
G1 X113.49702 Y129.68680 Z52.18756 E1.72021 F2400.00000
G1 X116.87661 Y129.74344 Z52.18891 E0.11154 F2400.00000
G1 X143.90614 Y130.20102 Z52.19978 E0.89210 F2400.00000
G1 X144.29201 Y129.82800 Z52.20000 E0.01771 F2400.00000
G1 X144.39700 Y129.83000 Z52.20000 E0.00339 F2400.00000
; Layers: 261
G0 X144.39700 Y129.83000 Z52.20000 F2400.00000
G1 X143.50200 Y182.71001 Z52.22121 E1.74529 F2400.00000
G1 X112.12300 Y182.17900 Z52.23380 E1.03566 F2400.00000
G1 X113.01800 Y129.29900 Z52.25501 E1.74529 F2400.00000
G1 X116.83900 Y129.36400 Z52.25654 E0.12611 F2400.00000
G1 X144.39700 Y129.83000 Z52.26760 E0.90954 F2400.00000
G1 X143.62527 Y130.57606 Z52.26803 E0.03542 F2400.00000
G1 X142.75595 Y181.93827 Z52.28863 E1.69520 F2400.00000
G1 X112.89474 Y181.43295 Z52.30061 E0.98556 F2400.00000
G1 X113.76404 Y130.07080 Z52.32121 E1.69519 F2400.00000
G1 X116.82613 Y130.12289 Z52.32244 E0.10106 F2400.00000
G1 X143.62527 Y130.57606 Z52.33319 E0.88450 F2400.00000
G1 X144.01114 Y130.20303 Z52.33341 E0.01771 F2400.00000
G1 X143.12898 Y182.32414 Z52.35431 E1.72024 F2400.00000
G1 X112.50887 Y181.80598 Z52.36660 E1.01061 F2400.00000
G1 X113.39102 Y129.68490 Z52.38750 E1.72024 F2400.00000
G1 X116.83256 Y129.74344 Z52.38888 E0.11359 F2400.00000
G1 X144.01114 Y130.20303 Z52.39979 E0.89702 F2400.00000
G1 X144.39700 Y129.83000 Z52.40000 E0.01771 F2400.00000
G1 X144.50101 Y129.83200 Z52.40000 E0.00336 F2400.00000
; Layers: 262
G0 X144.50101 Y129.83200 Z52.40000 F2400.00000
G1 X143.60600 Y182.71100 Z52.42116 E1.74526 F2400.00000
G1 X112.01700 Y182.17700 Z52.43380 E1.04259 F2400.00000
G1 X112.91200 Y129.29700 Z52.45495 E1.74529 F2400.00000
G1 X116.79600 Y129.36301 Z52.45651 E0.12819 F2400.00000
G1 X144.50101 Y129.83200 Z52.46759 E0.91440 F2400.00000
G1 X143.72927 Y130.57805 Z52.46802 E0.03542 F2400.00000
G1 X142.85996 Y181.93928 Z52.48857 E1.69516 F2400.00000
G1 X112.78873 Y181.43094 Z52.50061 E0.99249 F2400.00000
G1 X113.65805 Y130.06879 Z52.52116 E1.69519 F2400.00000
G1 X116.78313 Y130.12190 Z52.52241 E0.10314 F2400.00000
G1 X143.72927 Y130.57805 Z52.53319 E0.88935 F2400.00000
G1 X144.11514 Y130.20502 Z52.53340 E0.01771 F2400.00000
G1 X143.23298 Y182.32514 Z52.55426 E1.72021 F2400.00000
G1 X112.40287 Y181.80397 Z52.56659 E1.01754 F2400.00000
G1 X113.28503 Y129.68289 Z52.58745 E1.72024 F2400.00000
G1 X116.78956 Y129.74245 Z52.58885 E0.11567 F2400.00000
G1 X144.11514 Y130.20502 Z52.59978 E0.90187 F2400.00000
G1 X144.50101 Y129.83200 Z52.60000 E0.01771 F2400.00000
G1 X144.60600 Y129.83400 Z52.60000 E0.00339 F2400.00000
; Layers: 263
G0 X144.60600 Y129.83400 Z52.60000 F2400.00000
G1 X143.71100 Y182.71300 Z52.62110 E1.74526 F2400.00000
G1 X111.91100 Y182.17500 Z52.63380 E1.04955 F2400.00000
G1 X112.80600 Y129.29601 Z52.65490 E1.74526 F2400.00000
G1 X116.75200 Y129.36200 Z52.65648 E0.13024 F2400.00000
G1 X144.60600 Y129.83400 Z52.66759 E0.91931 F2400.00000
G1 X143.83427 Y130.58003 Z52.66802 E0.03542 F2400.00000
G1 X142.96495 Y181.94127 Z52.68852 E1.69516 F2400.00000
G1 X112.68274 Y181.42895 Z52.70060 E0.99946 F2400.00000
G1 X113.55205 Y130.06759 Z52.72110 E1.69517 F2400.00000
G1 X116.73922 Y130.12089 Z52.72238 E0.10519 F2400.00000
G1 X143.83427 Y130.58003 Z52.73319 E0.89426 F2400.00000
G1 X144.22013 Y130.20702 Z52.73340 E0.01771 F2400.00000
G1 X143.33798 Y182.32713 Z52.75421 E1.72021 F2400.00000
G1 X112.29687 Y181.80198 Z52.76659 E1.02450 F2400.00000
G1 X113.17902 Y129.68180 Z52.78740 E1.72021 F2400.00000
G1 X116.74561 Y129.74145 Z52.78882 E0.11771 F2400.00000
G1 X144.22013 Y130.20702 Z52.79979 E0.90679 F2400.00000
G1 X144.60600 Y129.83400 Z52.80000 E0.01771 F2400.00000
G1 X144.71001 Y129.83501 Z52.80000 E0.00336 F2400.00000
; Layers: 264
G0 X144.71001 Y129.83501 Z52.80000 F2400.00000
G1 X143.81500 Y182.71500 Z52.82105 E1.74529 F2400.00000
G1 X111.80600 Y182.17300 Z52.83380 E1.05645 F2400.00000
G1 X112.70100 Y129.29401 Z52.85485 E1.74526 F2400.00000
G1 X116.70900 Y129.36200 Z52.85644 E0.13228 F2400.00000
G1 X144.71001 Y129.83501 Z52.86759 E0.92417 F2400.00000
G1 X143.93827 Y130.58108 Z52.86802 E0.03542 F2400.00000
G1 X143.06896 Y181.94326 Z52.88847 E1.69519 F2400.00000
G1 X112.57774 Y181.42696 Z52.90060 E1.00635 F2400.00000
G1 X113.44704 Y130.06577 Z52.92105 E1.69516 F2400.00000
G1 X116.69615 Y130.12089 Z52.92235 E0.10724 F2400.00000
G1 X143.93827 Y130.58108 Z52.93319 E0.89912 F2400.00000
G1 X144.32414 Y130.20804 Z52.93340 E0.01771 F2400.00000
G1 X143.44198 Y182.32913 Z52.95415 E1.72024 F2400.00000
G1 X112.19187 Y181.79998 Z52.96660 E1.03140 F2400.00000
G1 X113.07402 Y129.67989 Z52.98735 E1.72021 F2400.00000
G1 X116.70258 Y129.74145 Z52.98879 E0.11976 F2400.00000
G1 X144.32414 Y130.20804 Z52.99979 E0.91164 F2400.00000
G1 X144.71001 Y129.83501 Z53.00000 E0.01771 F2400.00000
G1 X144.81500 Y129.83701 Z53.00000 E0.00339 F2400.00000
; Layers: 265
G0 X144.81500 Y129.83701 Z53.00000 F2400.00000
G1 X143.92000 Y182.71700 Z53.02100 E1.74529 F2400.00000
G1 X111.70000 Y182.17200 Z53.03379 E1.06341 F2400.00000
G1 X112.59500 Y129.29201 Z53.05479 E1.74529 F2400.00000
G1 X116.66600 Y129.36099 Z53.05641 E0.13436 F2400.00000
G1 X144.81500 Y129.83701 Z53.06759 E0.92905 F2400.00000
G1 X144.04327 Y130.58306 Z53.06801 E0.03542 F2400.00000
G1 X143.17395 Y181.94527 Z53.08841 E1.69520 F2400.00000
G1 X112.47173 Y181.42594 Z53.10060 E1.01332 F2400.00000
G1 X113.34105 Y130.06376 Z53.12100 E1.69519 F2400.00000
G1 X116.65315 Y130.11988 Z53.12232 E0.10932 F2400.00000
G1 X144.04327 Y130.58306 Z53.13319 E0.90400 F2400.00000
G1 X144.42913 Y130.21003 Z53.13341 E0.01771 F2400.00000
G1 X143.54697 Y182.33113 Z53.15410 E1.72024 F2400.00000
G1 X112.08586 Y181.79897 Z53.16660 E1.03837 F2400.00000
G1 X112.96802 Y129.67788 Z53.18729 E1.72024 F2400.00000
G1 X116.65958 Y129.74044 Z53.18876 E0.12184 F2400.00000
G1 X144.42913 Y130.21003 Z53.19979 E0.91653 F2400.00000
G1 X144.81500 Y129.83701 Z53.20000 E0.01771 F2400.00000
G1 X144.92000 Y129.83900 Z53.20000 E0.00339 F2400.00000
; Layers: 266
G0 X144.92000 Y129.83900 Z53.20000 F2400.00000
G1 X144.02499 Y182.71899 Z53.22095 E1.74529 F2400.00000
G1 X111.59400 Y182.17000 Z53.23379 E1.07038 F2400.00000
G1 X112.48900 Y129.28999 Z53.25474 E1.74529 F2400.00000
G1 X116.62200 Y129.36000 Z53.25638 E0.13641 F2400.00000
G1 X144.92000 Y129.83900 Z53.26759 E0.93397 F2400.00000
G1 X144.14826 Y130.58505 Z53.26801 E0.03542 F2400.00000
G1 X143.27895 Y181.94726 Z53.28836 E1.69520 F2400.00000
G1 X112.36574 Y181.42395 Z53.30060 E1.02028 F2400.00000
G1 X113.23505 Y130.06174 Z53.32095 E1.69520 F2400.00000
G1 X116.60915 Y130.11889 Z53.32228 E0.11136 F2400.00000
G1 X144.14826 Y130.58505 Z53.33319 E0.90892 F2400.00000
G1 X144.53413 Y130.21203 Z53.33341 E0.01771 F2400.00000
G1 X143.65197 Y182.33313 Z53.35405 E1.72024 F2400.00000
G1 X111.97987 Y181.79698 Z53.36660 E1.04533 F2400.00000
G1 X112.86202 Y129.67587 Z53.38724 E1.72024 F2400.00000
G1 X116.61558 Y129.73945 Z53.38873 E0.12389 F2400.00000
G1 X144.53413 Y130.21203 Z53.39979 E0.92144 F2400.00000
G1 X144.92000 Y129.83900 Z53.40000 E0.01771 F2400.00000
G1 X145.02400 Y129.84100 Z53.40000 E0.00336 F2400.00000
; Layers: 267
G0 X145.02400 Y129.84100 Z53.40000 F2400.00000
G1 X144.12900 Y182.72000 Z53.42089 E1.74526 F2400.00000
G1 X111.48800 Y182.16800 Z53.43379 E1.07731 F2400.00000
G1 X112.38300 Y129.28799 Z53.45468 E1.74529 F2400.00000
G1 X116.57900 Y129.35899 Z53.45634 E0.13849 F2400.00000
G1 X145.02400 Y129.84100 Z53.46758 E0.93882 F2400.00000
G1 X144.25227 Y130.58704 Z53.46801 E0.03542 F2400.00000
G1 X143.38295 Y181.94828 Z53.48830 E1.69516 F2400.00000
G1 X112.25973 Y181.42194 Z53.50060 E1.02721 F2400.00000
G1 X113.12905 Y130.05973 Z53.52089 E1.69520 F2400.00000
G1 X116.56615 Y130.11788 Z53.52225 E0.11344 F2400.00000
G1 X144.25227 Y130.58704 Z53.53319 E0.91377 F2400.00000
G1 X144.63813 Y130.21402 Z53.53340 E0.01771 F2400.00000
G1 X143.75597 Y182.33414 Z53.55400 E1.72021 F2400.00000
G1 X111.87387 Y181.79497 Z53.56659 E1.05226 F2400.00000
G1 X112.75603 Y129.67386 Z53.58719 E1.72024 F2400.00000
G1 X116.57258 Y129.73844 Z53.58870 E0.12596 F2400.00000
G1 X144.63813 Y130.21402 Z53.59979 E0.92630 F2400.00000
G1 X145.02400 Y129.84100 Z53.60000 E0.01771 F2400.00000
G1 X145.12900 Y129.84300 Z53.60000 E0.00339 F2400.00000
; Layers: 268
G0 X145.12900 Y129.84300 Z53.60000 F2400.00000
G1 X144.23399 Y182.72200 Z53.62084 E1.74526 F2400.00000
G1 X111.38200 Y182.16600 Z53.63379 E1.08427 F2400.00000
G1 X112.27700 Y129.28700 Z53.65463 E1.74526 F2400.00000
G1 X116.53500 Y129.35899 Z53.65631 E0.14053 F2400.00000
G1 X145.12900 Y129.84300 Z53.66758 E0.94374 F2400.00000
G1 X144.35726 Y130.58905 Z53.66800 E0.03542 F2400.00000
G1 X143.48795 Y181.95027 Z53.68825 E1.69516 F2400.00000
G1 X112.15374 Y181.41995 Z53.70060 E1.03418 F2400.00000
G1 X113.02305 Y130.05872 Z53.72084 E1.69516 F2400.00000
G1 X116.52217 Y130.11788 Z53.72222 E0.11549 F2400.00000
G1 X144.35726 Y130.58905 Z53.73319 E0.91869 F2400.00000
G1 X144.74313 Y130.21603 Z53.73340 E0.01771 F2400.00000
G1 X143.86097 Y182.33613 Z53.75395 E1.72021 F2400.00000
G1 X111.76787 Y181.79298 Z53.76660 E1.05922 F2400.00000
G1 X112.65002 Y129.67286 Z53.78714 E1.72021 F2400.00000
G1 X116.52858 Y129.73844 Z53.78867 E0.12801 F2400.00000
G1 X144.74313 Y130.21603 Z53.79979 E0.93121 F2400.00000
G1 X145.12900 Y129.84300 Z53.80000 E0.01771 F2400.00000
G1 X145.23300 Y129.84399 Z53.80000 E0.00336 F2400.00000
; Layers: 269
G0 X145.23300 Y129.84399 Z53.80000 F2400.00000
G1 X144.33900 Y182.72400 Z53.82079 E1.74529 F2400.00000
G1 X111.27700 Y182.16400 Z53.83379 E1.09120 F2400.00000
G1 X112.17200 Y129.28500 Z53.85458 E1.74526 F2400.00000
G1 X116.49200 Y129.35800 Z53.85628 E0.14258 F2400.00000
G1 X145.23300 Y129.84399 Z53.86758 E0.94859 F2400.00000
G1 X144.46128 Y130.59005 Z53.86800 E0.03542 F2400.00000
G1 X143.59294 Y181.95225 Z53.88819 E1.69519 F2400.00000
G1 X112.04874 Y181.41796 Z53.90060 E1.04111 F2400.00000
G1 X112.91804 Y130.05672 Z53.92079 E1.69516 F2400.00000
G1 X116.47917 Y130.11689 Z53.92219 E0.11753 F2400.00000
G1 X144.46128 Y130.59005 Z53.93319 E0.92354 F2400.00000
G1 X144.84714 Y130.21702 Z53.93340 E0.01771 F2400.00000
G1 X143.96597 Y182.33813 Z53.95390 E1.72024 F2400.00000
G1 X111.66287 Y181.79098 Z53.96660 E1.06616 F2400.00000
G1 X112.54502 Y129.67086 Z53.98709 E1.72021 F2400.00000
G1 X116.48558 Y129.73745 Z53.98864 E0.13006 F2400.00000
G1 X144.84714 Y130.21702 Z53.99979 E0.93607 F2400.00000
G1 X145.23300 Y129.84399 Z54.00000 E0.01771 F2400.00000
G1 X145.33800 Y129.84599 Z54.00000 E0.00339 F2400.00000
; Layers: 270
G0 X145.33800 Y129.84599 Z54.00000 F2400.00000
G1 X144.44299 Y182.72600 Z54.02074 E1.74529 F2400.00000
G1 X111.17100 Y182.16299 Z54.03379 E1.09813 F2400.00000
G1 X112.06600 Y129.28300 Z54.05453 E1.74529 F2400.00000
G1 X116.44900 Y129.35699 Z54.05625 E0.14466 F2400.00000
G1 X145.33800 Y129.84599 Z54.06758 E0.95347 F2400.00000
G1 X144.56626 Y130.59204 Z54.06800 E0.03542 F2400.00000
G1 X143.69695 Y181.95427 Z54.08814 E1.69520 F2400.00000
G1 X111.94273 Y181.41694 Z54.10060 E1.04804 F2400.00000
G1 X112.81205 Y130.05471 Z54.12074 E1.69520 F2400.00000
G1 X116.43617 Y130.11589 Z54.12216 E0.11961 F2400.00000
G1 X144.56626 Y130.59204 Z54.13319 E0.92843 F2400.00000
G1 X144.95213 Y130.21902 Z54.13340 E0.01771 F2400.00000
G1 X144.06997 Y182.34013 Z54.15385 E1.72024 F2400.00000
G1 X111.55687 Y181.78997 Z54.16660 E1.07309 F2400.00000
G1 X112.43903 Y129.66886 Z54.18704 E1.72024 F2400.00000
G1 X116.44258 Y129.73644 Z54.18861 E0.13214 F2400.00000
G1 X144.95213 Y130.21902 Z54.19979 E0.94095 F2400.00000
G1 X145.33800 Y129.84599 Z54.20000 E0.01771 F2400.00000
G1 X145.44299 Y129.84801 Z54.20000 E0.00339 F2400.00000
; Layers: 271
G0 X145.44299 Y129.84801 Z54.20000 F2400.00000
G1 X144.54800 Y182.72701 Z54.22069 E1.74526 F2400.00000
G1 X111.06500 Y182.16100 Z54.23379 E1.10510 F2400.00000
G1 X111.96000 Y129.28101 Z54.25448 E1.74529 F2400.00000
G1 X116.40500 Y129.35600 Z54.25622 E0.14671 F2400.00000
G1 X145.44299 Y129.84801 Z54.26758 E0.95839 F2400.00000
G1 X144.67126 Y130.59404 Z54.26800 E0.03542 F2400.00000
G1 X143.80196 Y181.95529 Z54.28809 E1.69516 F2400.00000
G1 X111.83674 Y181.41493 Z54.30060 E1.05500 F2400.00000
G1 X112.70605 Y130.05270 Z54.32069 E1.69520 F2400.00000
G1 X116.39217 Y130.11489 Z54.32213 E0.12166 F2400.00000
G1 X144.67126 Y130.59404 Z54.33319 E0.93334 F2400.00000
G1 X145.05713 Y130.22102 Z54.33340 E0.01771 F2400.00000
G1 X144.17498 Y182.34115 Z54.35380 E1.72021 F2400.00000
G1 X111.45087 Y181.78796 Z54.36660 E1.08005 F2400.00000
G1 X112.33302 Y129.66685 Z54.38699 E1.72024 F2400.00000
G1 X116.39858 Y129.73545 Z54.38858 E0.13418 F2400.00000
G1 X145.05713 Y130.22102 Z54.39979 E0.94587 F2400.00000
G1 X145.44299 Y129.84801 Z54.40000 E0.01771 F2400.00000
G1 X145.54700 Y129.85001 Z54.40000 E0.00336 F2400.00000
; Layers: 272
G0 X145.54700 Y129.85001 Z54.40000 F2400.00000
G1 X144.65199 Y182.72900 Z54.42064 E1.74526 F2400.00000
G1 X110.95900 Y182.15900 Z54.43378 E1.11203 F2400.00000
G1 X111.85400 Y129.27901 Z54.45442 E1.74529 F2400.00000
G1 X116.36200 Y129.35600 Z54.45618 E0.14879 F2400.00000
G1 X145.54700 Y129.85001 Z54.46757 E0.96324 F2400.00000
G1 X144.77526 Y130.59605 Z54.46799 E0.03542 F2400.00000
G1 X143.90595 Y181.95727 Z54.48803 E1.69516 F2400.00000
G1 X111.73074 Y181.41294 Z54.50059 E1.06193 F2400.00000
G1 X112.60004 Y130.05086 Z54.52064 E1.69519 F2400.00000
G1 X116.34910 Y130.11489 Z54.52210 E0.12374 F2400.00000
G1 X144.77526 Y130.59605 Z54.53319 E0.93820 F2400.00000
G1 X145.16113 Y130.22303 Z54.53340 E0.01771 F2400.00000
G1 X144.27897 Y182.34314 Z54.55374 E1.72021 F2400.00000
G1 X111.34487 Y181.78597 Z54.56660 E1.08698 F2400.00000
G1 X112.22702 Y129.66493 Z54.58694 E1.72024 F2400.00000
G1 X116.35555 Y129.73545 Z54.58855 E0.13626 F2400.00000
G1 X145.16113 Y130.22303 Z54.59979 E0.95072 F2400.00000
G1 X145.54700 Y129.85001 Z54.60000 E0.01771 F2400.00000
G1 X145.65199 Y129.85100 Z54.60000 E0.00339 F2400.00000
; Layers: 273
G0 X145.65199 Y129.85100 Z54.60000 F2400.00000
G1 X144.75700 Y182.73100 Z54.62059 E1.74529 F2400.00000
G1 X110.85400 Y182.15700 Z54.63378 E1.11896 F2400.00000
G1 X111.74800 Y129.27800 Z54.65437 E1.74526 F2400.00000
G1 X116.31800 Y129.35500 Z54.65615 E0.15083 F2400.00000
G1 X145.65199 Y129.85100 Z54.66757 E0.96816 F2400.00000
G1 X144.88026 Y130.59706 Z54.66799 E0.03542 F2400.00000
G1 X144.01096 Y181.95926 Z54.68798 E1.69520 F2400.00000
G1 X111.62572 Y181.41095 Z54.70059 E1.06887 F2400.00000
G1 X112.49406 Y130.04968 Z54.72059 E1.69516 F2400.00000
G1 X116.30519 Y130.11389 Z54.72207 E0.12579 F2400.00000
G1 X144.88026 Y130.59706 Z54.73319 E0.94311 F2400.00000
G1 X145.26612 Y130.22403 Z54.73340 E0.01771 F2400.00000
G1 X144.38398 Y182.34513 Z54.75369 E1.72024 F2400.00000
G1 X111.23986 Y181.78398 Z54.76660 E1.09391 F2400.00000
G1 X112.12103 Y129.66384 Z54.78689 E1.72021 F2400.00000
G1 X116.31160 Y129.73444 Z54.78852 E0.13831 F2400.00000
G1 X145.26612 Y130.22403 Z54.79979 E0.95564 F2400.00000
G1 X145.65199 Y129.85100 Z54.80000 E0.01771 F2400.00000
G1 X145.75700 Y129.85300 Z54.80000 E0.00339 F2400.00000
; Layers: 274
G0 X145.75700 Y129.85300 Z54.80000 F2400.00000
G1 X144.86200 Y182.73300 Z54.82054 E1.74529 F2400.00000
G1 X110.74800 Y182.15500 Z54.83378 E1.12592 F2400.00000
G1 X111.64300 Y129.27600 Z54.85432 E1.74526 F2400.00000
G1 X116.27500 Y129.35400 Z54.85612 E0.15288 F2400.00000
G1 X145.75700 Y129.85300 Z54.86757 E0.97305 F2400.00000
G1 X144.98527 Y130.59904 Z54.86798 E0.03542 F2400.00000
G1 X144.11595 Y181.96125 Z54.88793 E1.69520 F2400.00000
G1 X111.51974 Y181.40897 Z54.90059 E1.07583 F2400.00000
G1 X112.38905 Y130.04767 Z54.92054 E1.69517 F2400.00000
G1 X116.26219 Y130.11290 Z54.92204 E0.12783 F2400.00000
G1 X144.98527 Y130.59904 Z54.93319 E0.94800 F2400.00000
G1 X145.37114 Y130.22602 Z54.93340 E0.01771 F2400.00000
G1 X144.48898 Y182.34713 Z54.95364 E1.72024 F2400.00000
G1 X111.13387 Y181.78198 Z54.96660 E1.10088 F2400.00000
G1 X112.01602 Y129.66184 Z54.98684 E1.72021 F2400.00000
G1 X116.26860 Y129.73345 Z54.98849 E0.14035 F2400.00000
G1 X145.37114 Y130.22602 Z54.99979 E0.96052 F2400.00000
G1 X145.75700 Y129.85300 Z55.00000 E0.01771 F2400.00000
; --- Helical -> LbL Transition Wedge (extrude 1 -> 0) ---
G1 X144.86200 Y182.73300 Z55.00000 E1.56608 F2400.00000
G1 X110.74800 Y182.15500 Z55.00000 E0.93573 F2400.00000
G1 X111.64300 Y129.27600 Z55.00000 E1.27125 F2400.00000
G1 X116.27500 Y129.35400 Z55.00000 E0.10998 F2400.00000
G1 X145.75700 Y129.85300 Z55.00000 E0.64431 F2400.00000
G1 X144.98527 Y130.59904 Z55.00000 E0.02338 F2400.00000
G1 X144.11595 Y181.96125 Z55.00000 E0.94990 F2400.00000
G1 X111.51974 Y181.40897 Z55.00000 E0.53474 F2400.00000
G1 X112.38905 Y130.04767 Z55.00000 E0.67353 F2400.00000
G1 X116.26219 Y130.11290 Z55.00000 E0.04983 F2400.00000
G1 X144.98527 Y130.59904 Z55.00000 E0.31666 F2400.00000
G1 X145.37114 Y130.22602 Z55.00000 E0.00590 F2400.00000
G1 X144.48898 Y182.34713 Z55.00000 E0.39872 F2400.00000
G1 X111.13387 Y181.78198 Z55.00000 E0.18386 F2400.00000
G1 X112.01602 Y129.66184 Z55.00000 E0.11321 F2400.00000
G1 X116.26860 Y129.73345 Z55.00000 E0.00808 F2400.00000
G1 X145.37114 Y130.22602 Z55.00000 E0.00100 F2400.00000
G0 X145.75700 Y129.85300 Z55.00000 F2400.00000
G1 X145.86099 Y129.85500 Z55.00000 E0.00336 F2400.00000
; Layers: 275
; --- Pre-Floor Helical Wall Cap ---
G0 X145.86099 Y129.85500 Z55.20000 F20000.00000
G0 X145.86099 Y129.85500 Z55.20000 F2400.00000
G1 X144.96600 Y182.73399 Z55.20000 E1.74526 F2400.00000
G1 X110.64200 Y182.15401 Z55.20000 E1.13285 F2400.00000
G1 X111.53700 Y129.27400 Z55.20000 E1.74529 F2400.00000
G1 X116.23100 Y129.35300 Z55.20000 E0.15492 F2400.00000
G1 X145.86099 Y129.85500 Z55.20000 E0.97793 F2400.00000
G1 X145.08926 Y130.60103 Z55.20000 E0.03542 F2400.00000
G1 X144.21996 Y181.96228 Z55.20000 E1.69516 F2400.00000
G1 X111.41373 Y181.40794 Z55.20000 E1.08276 F2400.00000
G1 X112.28305 Y130.04566 Z55.20000 E1.69520 F2400.00000
G1 X116.21819 Y130.11189 Z55.20000 E0.12988 F2400.00000
G1 X145.08926 Y130.60103 Z55.20000 E0.95288 F2400.00000
G1 X145.47512 Y130.22801 Z55.20000 E0.01771 F2400.00000
G1 X144.59298 Y182.34814 Z55.20000 E1.72021 F2400.00000
G1 X111.02787 Y181.78097 Z55.20000 E1.10781 F2400.00000
G1 X111.91003 Y129.65983 Z55.20000 E1.72024 F2400.00000
G1 X116.22460 Y129.73244 Z55.20000 E0.14240 F2400.00000
G1 X145.47512 Y130.22801 Z55.20000 E0.96541 F2400.00000
G1 X145.86099 Y129.85500 Z55.20000 E0.01771 F2400.00000
G0 X145.86099 Y129.85500 Z55.20000 F2400.00000
G1 X145.96600 Y129.85699 Z55.20000 E0.00339 F2400.00000
G0 X145.96600 Y129.85699 Z55.40000 F20000.00000
G0 X144.81915 Y130.86214 Z55.40000 F20000.00000
G0 X144.81915 Y130.86214 Z55.20000 F20000.00000
G0 X144.81915 Y130.86214 Z55.20000 F20000.00000
G1 X143.95884 Y181.69218 Z55.20000 E1.67763 F1800.00000
G1 X111.68384 Y181.14682 Z55.20000 E1.06523 F1800.00000
G1 X112.54417 Y130.31575 Z55.20000 E1.67767 F1800.00000
G1 X116.21370 Y130.37750 Z55.20000 E0.12111 F1800.00000
G1 X144.81915 Y130.86214 Z55.20000 E0.94412 F1800.00000
G0 X144.81915 Y130.86214 Z55.20000 F20000.00000
G1 X144.47187 Y131.19786 Z55.20000 E0.01594 F1800.00000
G1 X143.62312 Y181.34491 Z55.20000 E1.65509 F1800.00000
G1 X112.03112 Y180.81108 Z55.20000 E1.04268 F1800.00000
G1 X112.87989 Y130.66299 Z55.20000 E1.65512 F1800.00000
G1 X116.20794 Y130.71900 Z55.20000 E0.10984 F1800.00000
G1 X144.47187 Y131.19786 Z55.20000 E0.93284 F1800.00000
G0 X144.47187 Y131.19786 Z55.20000 F20000.00000
G1 X144.12459 Y131.53357 Z55.20000 E0.01594 F1800.00000
G1 X143.28740 Y180.99764 Z55.20000 E1.63255 F1800.00000
G1 X112.37840 Y180.47535 Z55.20000 E1.02014 F1800.00000
G1 X113.21561 Y131.01024 Z55.20000 E1.63258 F1800.00000
G1 X116.20217 Y131.06050 Z55.20000 E0.09857 F1800.00000
G1 X144.12459 Y131.53357 Z55.20000 E0.92157 F1800.00000
G0 X144.12459 Y131.53357 Z55.20000 F20000.00000
G1 X143.77731 Y131.86929 Z55.20000 E0.01594 F1700.00000
G1 X142.95168 Y180.65036 Z55.20000 E1.61001 F1700.00000
G1 X112.72569 Y180.13962 Z55.20000 E0.99760 F1700.00000
G1 X113.55133 Y131.35749 Z55.20000 E1.61004 F1700.00000
G1 X116.19640 Y131.40200 Z55.20000 E0.08730 F1700.00000
G1 X143.77731 Y131.86929 Z55.20000 E0.91030 F1700.00000
G0 X143.77731 Y131.86929 Z55.20000 F20000.00000
G1 X143.43003 Y132.20500 Z55.20000 E0.01594 F1700.00000
G1 X142.61595 Y180.30309 Z55.20000 E1.58746 F1700.00000
G1 X113.07297 Y179.80389 Z55.20000 E0.97506 F1700.00000
G1 X113.88705 Y131.70474 Z55.20000 E1.58750 F1700.00000
G1 X116.19064 Y131.74351 Z55.20000 E0.07603 F1700.00000
G1 X143.43003 Y132.20500 Z55.20000 E0.89903 F1700.00000
G0 X143.43003 Y132.20500 Z55.20000 F20000.00000
G1 X143.08274 Y132.54072 Z55.20000 E0.01594 F1700.00000
G1 X142.28023 Y179.95582 Z55.20000 E1.56492 F1700.00000
G1 X113.42025 Y179.46816 Z55.20000 E0.95252 F1700.00000
G1 X114.22278 Y132.05199 Z55.20000 E1.56496 F1700.00000
G1 X116.18487 Y132.08501 Z55.20000 E0.06476 F1700.00000
G1 X143.08274 Y132.54072 Z55.20000 E0.88776 F1700.00000
G0 X143.08274 Y132.54072 Z55.20000 F20000.00000
G1 X142.73546 Y132.87643 Z55.20000 E0.01594 F1700.00000
G1 X141.94451 Y179.60855 Z55.20000 E1.54238 F1700.00000
G1 X113.76753 Y179.13243 Z55.20000 E0.92997 F1700.00000
G1 X114.55850 Y132.39924 Z55.20000 E1.54242 F1700.00000
G1 X116.17910 Y132.42651 Z55.20000 E0.05349 F1700.00000
G1 X142.73546 Y132.87643 Z55.20000 E0.87649 F1700.00000
G0 X142.73546 Y132.87643 Z55.20000 F20000.00000
G1 X142.38818 Y133.21215 Z55.20000 E0.01594 F1700.00000
G1 X141.60879 Y179.26128 Z55.20000 E1.51984 F1700.00000
G1 X114.11481 Y178.79670 Z55.20000 E0.90743 F1700.00000
G1 X114.89422 Y132.74648 Z55.20000 E1.51987 F1700.00000
G1 X116.17334 Y132.76801 Z55.20000 E0.04222 F1700.00000
G1 X142.38818 Y133.21215 Z55.20000 E0.86521 F1700.00000
G0 X142.38818 Y133.21215 Z55.20000 F20000.00000
G1 X142.04090 Y133.54786 Z55.20000 E0.01594 F1700.00000
G1 X141.27307 Y178.91401 Z55.20000 E1.49730 F1700.00000
G1 X114.46209 Y178.46097 Z55.20000 E0.88489 F1700.00000
G1 X115.22994 Y133.09373 Z55.20000 E1.49733 F1700.00000
G1 X116.16757 Y133.10951 Z55.20000 E0.03095 F1700.00000
G1 X142.04090 Y133.54786 Z55.20000 E0.85394 F1700.00000
G0 X142.04090 Y133.54786 Z55.20000 F20000.00000
G1 X141.69362 Y133.88358 Z55.20000 E0.01594 F1600.00000
G1 X140.93735 Y178.56673 Z55.20000 E1.47476 F1600.00000
G1 X114.80937 Y178.12524 Z55.20000 E0.86235 F1600.00000
G1 X115.56566 Y133.44098 Z55.20000 E1.47479 F1600.00000
G1 X116.16181 Y133.45101 Z55.20000 E0.01968 F1600.00000
G1 X141.69362 Y133.88358 Z55.20000 E0.84267 F1600.00000
G0 X141.69362 Y133.88358 Z55.20000 F20000.00000
G1 X141.34634 Y134.21929 Z55.20000 E0.01594 F1600.00000
G1 X140.60163 Y178.21946 Z55.20000 E1.45221 F1600.00000
G1 X115.15665 Y177.78951 Z55.20000 E0.83980 F1600.00000
G1 X115.90138 Y133.78823 Z55.20000 E1.45225 F1600.00000
G1 X116.15604 Y133.79251 Z55.20000 E0.00840 F1600.00000
G1 X141.34634 Y134.21929 Z55.20000 E0.83140 F1600.00000
G0 X141.34634 Y134.21929 Z55.20000 F20000.00000
G1 X140.99906 Y134.55501 Z55.20000 E0.01594 F1600.00000
G1 X140.26591 Y177.87219 Z55.20000 E1.42967 F1600.00000
G1 X115.50394 Y177.45378 Z55.20000 E0.81726 F1600.00000
G1 X116.23711 Y134.13549 Z55.20000 E1.42971 F1600.00000
G1 X140.99906 Y134.55501 Z55.20000 E0.81726 F1600.00000
G0 X140.99906 Y134.55501 Z55.20000 F20000.00000
G1 X140.65178 Y134.89073 Z55.20000 E0.01594 F1600.00000
G1 X139.93018 Y177.52492 Z55.20000 E1.40713 F1600.00000
G1 X115.85122 Y177.11805 Z55.20000 E0.79472 F1600.00000
G1 X116.57283 Y134.48277 Z55.20000 E1.40717 F1600.00000
G1 X140.65178 Y134.89073 Z55.20000 E0.79472 F1600.00000
G0 X140.65178 Y134.89073 Z55.20000 F20000.00000
G1 X140.30450 Y135.22644 Z55.20000 E0.01594 F1600.00000
G1 X139.59446 Y177.17765 Z55.20000 E1.38459 F1600.00000
G1 X116.19850 Y176.78232 Z55.20000 E0.77218 F1600.00000
G1 X116.90855 Y134.83006 Z55.20000 E1.38462 F1600.00000
G1 X140.30450 Y135.22644 Z55.20000 E0.77218 F1600.00000
G0 X140.30450 Y135.22644 Z55.20000 F20000.00000
G1 X139.95722 Y135.56216 Z55.20000 E0.01594 F1500.00000
G1 X139.25874 Y176.83038 Z55.20000 E1.36205 F1500.00000
G1 X116.54578 Y176.44659 Z55.20000 E0.74963 F1500.00000
G1 X117.24427 Y135.17735 Z55.20000 E1.36208 F1500.00000
G1 X139.95722 Y135.56216 Z55.20000 E0.74963 F1500.00000
G0 X139.95722 Y135.56216 Z55.20000 F20000.00000
G1 X139.60993 Y135.89787 Z55.20000 E0.01594 F1500.00000
G1 X138.92302 Y176.48311 Z55.20000 E1.33950 F1500.00000
G1 X116.89306 Y176.11086 Z55.20000 E0.72709 F1500.00000
G1 X117.57999 Y135.52463 Z55.20000 E1.33954 F1500.00000
G1 X139.60993 Y135.89787 Z55.20000 E0.72709 F1500.00000
G0 X139.60993 Y135.89787 Z55.20000 F20000.00000
G1 X139.26265 Y136.23359 Z55.20000 E0.01594 F1500.00000
G1 X138.58730 Y176.13583 Z55.20000 E1.31696 F1500.00000
G1 X117.24034 Y175.77513 Z55.20000 E0.70455 F1500.00000
G1 X117.91571 Y135.87192 Z55.20000 E1.31699 F1500.00000
G1 X139.26265 Y136.23359 Z55.20000 E0.70455 F1500.00000
G0 X139.26265 Y136.23359 Z55.20000 F20000.00000
G1 X138.91537 Y136.56930 Z55.20000 E0.01594 F1500.00000
G1 X138.25158 Y175.78856 Z55.20000 E1.29442 F1500.00000
G1 X117.58762 Y175.43939 Z55.20000 E0.68201 F1500.00000
G1 X118.25143 Y136.21921 Z55.20000 E1.29445 F1500.00000
G1 X138.91537 Y136.56930 Z55.20000 E0.68201 F1500.00000
G0 X138.91537 Y136.56930 Z55.20000 F20000.00000
G1 X138.56809 Y136.90502 Z55.20000 E0.01594 F1500.00000
G1 X137.91586 Y175.44129 Z55.20000 E1.27188 F1500.00000
G1 X117.93490 Y175.10366 Z55.20000 E0.65947 F1500.00000
G1 X118.58715 Y136.56649 Z55.20000 E1.27191 F1500.00000
G1 X138.56809 Y136.90502 Z55.20000 E0.65947 F1500.00000
G0 X138.56809 Y136.90502 Z55.20000 F20000.00000
G1 X138.22081 Y137.24073 Z55.20000 E0.01594 F1400.00000
G1 X137.58014 Y175.09402 Z55.20000 E1.24934 F1400.00000
G1 X118.28219 Y174.76793 Z55.20000 E0.63692 F1400.00000
G1 X118.92287 Y136.91378 Z55.20000 E1.24937 F1400.00000
G1 X138.22081 Y137.24073 Z55.20000 E0.63692 F1400.00000
G0 X138.22081 Y137.24073 Z55.20000 F20000.00000
G1 X137.87353 Y137.57645 Z55.20000 E0.01594 F1400.00000
G1 X137.24441 Y174.74675 Z55.20000 E1.22680 F1400.00000
G1 X118.62947 Y174.43220 Z55.20000 E0.61438 F1400.00000
G1 X119.25860 Y137.26107 Z55.20000 E1.22682 F1400.00000
G1 X137.87353 Y137.57645 Z55.20000 E0.61438 F1400.00000
G0 X137.87353 Y137.57645 Z55.20000 F20000.00000
G1 X137.52625 Y137.91216 Z55.20000 E0.01594 F1400.00000
G1 X136.90869 Y174.39948 Z55.20000 E1.20425 F1400.00000
G1 X118.97675 Y174.09647 Z55.20000 E0.59184 F1400.00000
G1 X119.59432 Y137.60836 Z55.20000 E1.20428 F1400.00000
G1 X137.52625 Y137.91216 Z55.20000 E0.59184 F1400.00000
G0 X137.52625 Y137.91216 Z55.20000 F20000.00000
G1 X137.17897 Y138.24788 Z55.20000 E0.01594 F1400.00000
G1 X136.57297 Y174.05220 Z55.20000 E1.18171 F1400.00000
G1 X119.32403 Y173.76074 Z55.20000 E0.56930 F1400.00000
G1 X119.93004 Y137.95564 Z55.20000 E1.18174 F1400.00000
G1 X137.17897 Y138.24788 Z55.20000 E0.56930 F1400.00000
G0 X137.17897 Y138.24788 Z55.20000 F20000.00000
G1 X136.83169 Y138.58359 Z55.20000 E0.01594 F1400.00000
G1 X136.23725 Y173.70493 Z55.20000 E1.15917 F1400.00000
G1 X119.67131 Y173.42501 Z55.20000 E0.54675 F1400.00000
G1 X120.26576 Y138.30293 Z55.20000 E1.15919 F1400.00000
G1 X136.83169 Y138.58359 Z55.20000 E0.54675 F1400.00000
G0 X136.83169 Y138.58359 Z55.20000 F20000.00000
G1 X136.48441 Y138.91931 Z55.20000 E0.01594 F1400.00000
G1 X135.90153 Y173.35766 Z55.20000 E1.13663 F1400.00000
G1 X120.01859 Y173.08928 Z55.20000 E0.52421 F1400.00000
G1 X120.60148 Y138.65022 Z55.20000 E1.13665 F1400.00000
G1 X136.48441 Y138.91931 Z55.20000 E0.52421 F1400.00000
G0 X136.48441 Y138.91931 Z55.20000 F20000.00000
G1 X136.13713 Y139.25502 Z55.20000 E0.01594 F1300.00000
G1 X135.56581 Y173.01039 Z55.20000 E1.11409 F1300.00000
G1 X120.36587 Y172.75355 Z55.20000 E0.50167 F1300.00000
G1 X120.93720 Y138.99750 Z55.20000 E1.11411 F1300.00000
G1 X136.13713 Y139.25502 Z55.20000 E0.50167 F1300.00000
G0 X136.13713 Y139.25502 Z55.20000 F20000.00000
G1 X135.78984 Y139.59074 Z55.20000 E0.01594 F1300.00000
G1 X135.23009 Y172.66312 Z55.20000 E1.09154 F1300.00000
G1 X120.71315 Y172.41782 Z55.20000 E0.47913 F1300.00000
G1 X121.27292 Y139.34479 Z55.20000 E1.09157 F1300.00000
G1 X135.78984 Y139.59074 Z55.20000 E0.47913 F1300.00000
G0 X135.78984 Y139.59074 Z55.20000 F20000.00000
G1 X135.44256 Y139.92645 Z55.20000 E0.01594 F1300.00000
G1 X134.89437 Y172.31585 Z55.20000 E1.06900 F1300.00000
G1 X121.06043 Y172.08209 Z55.20000 E0.45658 F1300.00000
G1 X121.60864 Y139.69208 Z55.20000 E1.06902 F1300.00000
G1 X135.44256 Y139.92645 Z55.20000 E0.45658 F1300.00000
G0 X135.44256 Y139.92645 Z55.20000 F20000.00000
G1 X135.09528 Y140.26217 Z55.20000 E0.01594 F1300.00000
G1 X134.55864 Y171.96857 Z55.20000 E1.04646 F1300.00000
G1 X121.40772 Y171.74636 Z55.20000 E0.43404 F1300.00000
G1 X121.94436 Y140.03936 Z55.20000 E1.04648 F1300.00000
G1 X135.09528 Y140.26217 Z55.20000 E0.43404 F1300.00000
G0 X135.09528 Y140.26217 Z55.20000 F20000.00000
G1 X134.74800 Y140.59789 Z55.20000 E0.01594 F1300.00000
G1 X134.22292 Y171.62130 Z55.20000 E1.02392 F1300.00000
G1 X121.75500 Y171.41063 Z55.20000 E0.41150 F1300.00000
G1 X122.28008 Y140.38665 Z55.20000 E1.02394 F1300.00000
G1 X134.74800 Y140.59789 Z55.20000 E0.41150 F1300.00000
G0 X134.74800 Y140.59789 Z55.20000 F20000.00000
G1 X134.40072 Y140.93360 Z55.20000 E0.01594 F1200.00000
G1 X133.88720 Y171.27403 Z55.20000 E1.00138 F1200.00000
G1 X122.10228 Y171.07490 Z55.20000 E0.38896 F1200.00000
G1 X122.61581 Y140.73394 Z55.20000 E1.00140 F1200.00000
G1 X134.40072 Y140.93360 Z55.20000 E0.38896 F1200.00000
G0 X134.40072 Y140.93360 Z55.20000 F20000.00000
G1 X134.05344 Y141.26932 Z55.20000 E0.01594 F1200.00000
G1 X133.55148 Y170.92676 Z55.20000 E0.97884 F1200.00000
G1 X122.44956 Y170.73917 Z55.20000 E0.36642 F1200.00000
G1 X122.95153 Y141.08122 Z55.20000 E0.97885 F1200.00000
G1 X134.05344 Y141.26932 Z55.20000 E0.36642 F1200.00000
G0 X134.05344 Y141.26932 Z55.20000 F20000.00000
G1 X133.70616 Y141.60503 Z55.20000 E0.01594 F1200.00000
G1 X133.21576 Y170.57949 Z55.20000 E0.95629 F1200.00000
G1 X122.79684 Y170.40344 Z55.20000 E0.34387 F1200.00000
G1 X123.28725 Y141.42851 Z55.20000 E0.95631 F1200.00000
G1 X133.70616 Y141.60503 Z55.20000 E0.34387 F1200.00000
G0 X133.70616 Y141.60503 Z55.20000 F20000.00000
G1 X133.35888 Y141.94075 Z55.20000 E0.01594 F1200.00000
G1 X132.88004 Y170.23222 Z55.20000 E0.93375 F1200.00000
G1 X123.14412 Y170.06771 Z55.20000 E0.32133 F1200.00000
G1 X123.62297 Y141.77580 Z55.20000 E0.93377 F1200.00000
G1 X133.35888 Y141.94075 Z55.20000 E0.32133 F1200.00000
G0 X133.35888 Y141.94075 Z55.20000 F20000.00000
G1 X133.01160 Y142.27646 Z55.20000 E0.01594 F1200.00000
G1 X132.54432 Y169.88495 Z55.20000 E0.91121 F1200.00000
G1 X123.49140 Y169.73197 Z55.20000 E0.29879 F1200.00000
G1 X123.95869 Y142.12308 Z55.20000 E0.91122 F1200.00000
G1 X133.01160 Y142.27646 Z55.20000 E0.29879 F1200.00000
G0 X133.01160 Y142.27646 Z55.20000 F20000.00000
G1 X132.66432 Y142.61218 Z55.20000 E0.01594 F1100.00000
G1 X132.20860 Y169.53767 Z55.20000 E0.88867 F1100.00000
G1 X123.83868 Y169.39624 Z55.20000 E0.27625 F1100.00000
G1 X124.29441 Y142.47037 Z55.20000 E0.88868 F1100.00000
G1 X132.66432 Y142.61218 Z55.20000 E0.27625 F1100.00000
G0 X132.66432 Y142.61218 Z55.20000 F20000.00000
G1 X132.31703 Y142.94789 Z55.20000 E0.01594 F1100.00000
G1 X131.87287 Y169.19040 Z55.20000 E0.86613 F1100.00000
G1 X124.18597 Y169.06051 Z55.20000 E0.25370 F1100.00000
G1 X124.63013 Y142.81766 Z55.20000 E0.86614 F1100.00000
G1 X132.31703 Y142.94789 Z55.20000 E0.25370 F1100.00000
G0 X132.31703 Y142.94789 Z55.20000 F20000.00000
G1 X131.96975 Y143.28361 Z55.20000 E0.01594 F1100.00000
G1 X131.53715 Y168.84313 Z55.20000 E0.84359 F1100.00000
G1 X124.53325 Y168.72478 Z55.20000 E0.23116 F1100.00000
G1 X124.96585 Y143.16495 Z55.20000 E0.84360 F1100.00000
G1 X131.96975 Y143.28361 Z55.20000 E0.23116 F1100.00000
G0 X131.96975 Y143.28361 Z55.20000 F20000.00000
G1 X131.62247 Y143.61932 Z55.20000 E0.01594 F1100.00000
G1 X131.20143 Y168.49586 Z55.20000 E0.82104 F1100.00000
G1 X124.88053 Y168.38905 Z55.20000 E0.20862 F1100.00000
G1 X125.30157 Y143.51223 Z55.20000 E0.82105 F1100.00000
G1 X131.62247 Y143.61932 Z55.20000 E0.20862 F1100.00000
G0 X131.62247 Y143.61932 Z55.20000 F20000.00000
G1 X131.27519 Y143.95504 Z55.20000 E0.01594 F1100.00000
G1 X130.86571 Y168.14859 Z55.20000 E0.79850 F1100.00000
G1 X125.22781 Y168.05332 Z55.20000 E0.18608 F1100.00000
G1 X125.63729 Y143.85952 Z55.20000 E0.79851 F1100.00000
G1 X131.27519 Y143.95504 Z55.20000 E0.18608 F1100.00000
G0 X131.27519 Y143.95504 Z55.20000 F20000.00000
G1 X130.92791 Y144.29075 Z55.20000 E0.01594 F1100.00000
G1 X130.52999 Y167.80132 Z55.20000 E0.77596 F1100.00000
G1 X125.57509 Y167.71759 Z55.20000 E0.16353 F1100.00000
G1 X125.97302 Y144.20681 Z55.20000 E0.77597 F1100.00000
G1 X130.92791 Y144.29075 Z55.20000 E0.16354 F1100.00000
G0 X130.92791 Y144.29075 Z55.20000 F20000.00000
G1 X130.58063 Y144.62647 Z55.20000 E0.01594 F1000.00000
G1 X130.19427 Y167.45404 Z55.20000 E0.75342 F1000.00000
G1 X125.92237 Y167.38186 Z55.20000 E0.14099 F1000.00000
G1 X126.30874 Y144.55409 Z55.20000 E0.75342 F1000.00000
G1 X130.58063 Y144.62647 Z55.20000 E0.14099 F1000.00000
G0 X130.58063 Y144.62647 Z55.20000 F20000.00000
G1 X130.23335 Y144.96218 Z55.20000 E0.01594 F1000.00000
G1 X129.85855 Y167.10677 Z55.20000 E0.73088 F1000.00000
G1 X126.26965 Y167.04613 Z55.20000 E0.11845 F1000.00000
G1 X126.64446 Y144.90138 Z55.20000 E0.73088 F1000.00000
G1 X130.23335 Y144.96218 Z55.20000 E0.11845 F1000.00000
G0 X130.23335 Y144.96218 Z55.20000 F20000.00000
G1 X129.88607 Y145.29790 Z55.20000 E0.01594 F1000.00000
G1 X129.52283 Y166.75950 Z55.20000 E0.70833 F1000.00000
G1 X126.61693 Y166.71040 Z55.20000 E0.09591 F1000.00000
G1 X126.98018 Y145.24867 Z55.20000 E0.70834 F1000.00000
G1 X129.88607 Y145.29790 Z55.20000 E0.09591 F1000.00000
G0 X129.88607 Y145.29790 Z55.20000 F20000.00000
G1 E-0.76000 F2400.00000
G1 E-0.04000 F2400.00000
; Layers: 276
G1 Z55.40000
; Move to next
G0 X145.96600 Y129.85699 Z55.40000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X145.96600 Y129.85699 Z55.40000 F20000.00000
G1 E0.80000 F1800.00000
G1 X145.07100 Y182.73599 Z55.40000 E1.74526 F2400.00000
G1 X110.53600 Y182.15199 Z55.40000 E1.13982 F2400.00000
G1 X111.43100 Y129.27200 Z55.40000 E1.74529 F2400.00000
G1 X116.18800 Y129.35300 Z55.40000 E0.15700 F2400.00000
G1 X145.96600 Y129.85699 Z55.40000 E0.98281 F2400.00000
G1 X145.19427 Y130.60304 Z55.40000 E0.03542 F2400.00000
G1 X144.32495 Y181.96427 Z55.40000 E1.69516 F2400.00000
G1 X111.30774 Y181.40593 Z55.40000 E1.08972 F2400.00000
G1 X112.17705 Y130.04382 Z55.40000 E1.69519 F2400.00000
G1 X116.17512 Y130.11189 Z55.40000 E0.13196 F2400.00000
G1 X145.19427 Y130.60304 Z55.40000 E0.95777 F2400.00000
G1 X145.58014 Y130.23002 Z55.40000 E0.01771 F2400.00000
G1 X144.69798 Y182.35013 Z55.40000 E1.72021 F2400.00000
G1 X110.92187 Y181.77896 Z55.40000 E1.11477 F2400.00000
G1 X111.80402 Y129.65791 Z55.40000 E1.72024 F2400.00000
G1 X116.18156 Y129.73244 Z55.40000 E0.14448 F2400.00000
G1 X145.58014 Y130.23002 Z55.40000 E0.97029 F2400.00000
G1 X145.96600 Y129.85699 Z55.40000 E0.01771 F2400.00000
G1 X146.07001 Y129.85800 Z55.40000 E0.00336 F2400.00000
G1 X145.92015 Y132.56605 Z55.40000 E-0.76000 F2400.00000
G1 X145.92015 Y132.56605 Z55.40000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z55.70000 F20000.00000
G0 X144.14681 Y130.98137 F20000.00000
G0 Z55.40000 F20000.00000
G0 X144.14681 Y130.98137 Z55.40000 F20000.00000
G1 E0.80000 F2400.00000
G1 X112.01337 Y163.11480 Z55.40000 E1.49964 F2400.00000
G1 X112.04842 Y161.04385 Z55.40000 E0.06835 F2400.00000
G1 X132.37063 Y181.36606 Z55.40000 E0.94842 F2400.00000
G1 X131.46620 Y181.35077 Z55.40000 E0.02985 F2400.00000
G1 X144.15403 Y168.66294 Z55.40000 E0.59213 F2400.00000
G1 X144.12285 Y170.50500 Z55.40000 E0.06080 F2400.00000
G1 X112.42479 Y138.80694 Z55.40000 E1.47932 F2400.00000
G1 X112.40269 Y140.11221 Z55.40000 E0.04308 F2400.00000
G1 X121.90990 Y130.60501 Z55.40000 E0.44369 F2400.00000
G1 X126.92094 Y130.68982 Z55.40000 E0.16539 F2400.00000
G1 X144.49922 Y148.26810 Z55.40000 E0.82036 F2400.00000
G1 X144.54336 Y145.66034 Z55.40000 E0.08607 F2400.00000
G1 X111.75383 Y178.44987 Z55.40000 E1.53026 F2400.00000
G1 X111.79752 Y175.86846 Z55.40000 E0.08520 F2400.00000
G1 X117.03580 Y181.10674 Z55.40000 E0.24447 F2400.00000
G1 X116.64138 Y181.10007 Z55.40000 E0.01302 F2400.00000
G1 X144.41358 Y153.32787 Z55.40000 E1.29610 F2400.00000
G1 X144.37376 Y155.68040 Z55.40000 E0.07764 F2400.00000
G1 X119.25341 Y130.56004 Z55.40000 E1.17234 F2400.00000
G1 X114.49776 Y130.47939 Z55.40000 E0.15696 F2400.00000
G1 X112.53247 Y132.44468 Z55.40000 E0.09172 F2400.00000
G1 X112.55024 Y131.39464 Z55.40000 E0.03466 F2400.00000
G1 X144.24831 Y163.09270 Z55.40000 E1.47932 F2400.00000
G1 X144.28380 Y160.99541 Z55.40000 E0.06922 F2400.00000
G1 X124.05379 Y181.22542 Z55.40000 E0.94412 F2400.00000
G1 X124.70321 Y181.23640 Z55.40000 E0.02143 F2400.00000
G1 X111.92297 Y168.45616 Z55.40000 E0.59644 F2400.00000
G1 X111.88360 Y170.78234 Z55.40000 E0.07677 F2400.00000
G1 X144.67314 Y137.99280 Z55.40000 E1.53026 F2400.00000
G1 X144.62468 Y140.85580 Z55.40000 E0.09449 F2400.00000
G1 X134.58847 Y130.81959 Z55.40000 E0.46838 F2400.00000
G1 X129.32220 Y130.73046 Z55.40000 E0.17381 F2400.00000
G1 X112.27292 Y147.77974 Z55.40000 E0.79567 F2400.00000
G1 X112.29933 Y146.21924 Z55.40000 E0.05150 F2400.00000
G1 X143.99739 Y177.91730 Z55.40000 E1.47932 F2400.00000
G1 X144.02425 Y176.33048 Z55.40000 E0.05237 F2400.00000
G1 X138.87862 Y181.47611 Z55.40000 E0.24014 F2400.00000
G1 X140.03805 Y181.49572 Z55.40000 E0.03827 F2400.00000
G1 X112.17388 Y153.63155 Z55.40000 E1.30039 F2400.00000
G1 X112.14315 Y155.44727 Z55.40000 E0.05993 F2400.00000
G1 X136.73450 Y130.85592 Z55.40000 E1.14766 F2400.00000
G1 X142.25601 Y130.94937 Z55.40000 E0.18224 F2400.00000
G1 X144.75013 Y133.44350 Z55.40000 E0.11640 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 277
G1 Z55.60000
; Move to next
G0 X146.07001 Y129.85800 Z55.60000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X146.07001 Y129.85800 Z55.60000 F20000.00000
G1 E0.80000 F1800.00000
G1 X145.17500 Y182.73801 Z55.60000 E1.74529 F2400.00000
G1 X110.43000 Y182.14999 Z55.60000 E1.14675 F2400.00000
G1 X111.32500 Y129.27000 Z55.60000 E1.74529 F2400.00000
G1 X116.14500 Y129.35201 Z55.60000 E0.15908 F2400.00000
G1 X146.07001 Y129.85800 Z55.60000 E0.98767 F2400.00000
G1 X145.29827 Y130.60406 Z55.60000 E0.03542 F2400.00000
G1 X144.42896 Y181.96627 Z55.60000 E1.69520 F2400.00000
G1 X111.20174 Y181.40395 Z55.60000 E1.09666 F2400.00000
G1 X112.07104 Y130.04181 Z55.60000 E1.69519 F2400.00000
G1 X116.13213 Y130.11090 Z55.60000 E0.13404 F2400.00000
G1 X145.29827 Y130.60406 Z55.60000 E0.96262 F2400.00000
G1 X145.68414 Y130.23103 Z55.60000 E0.01771 F2400.00000
G1 X144.80198 Y182.35214 Z55.60000 E1.72024 F2400.00000
G1 X110.81587 Y181.77697 Z55.60000 E1.12170 F2400.00000
G1 X111.69802 Y129.65591 Z55.60000 E1.72024 F2400.00000
G1 X116.13856 Y129.73145 Z55.60000 E0.14656 F2400.00000
G1 X145.68414 Y130.23103 Z55.60000 E0.97514 F2400.00000
G1 X146.07001 Y129.85800 Z55.60000 E0.01771 F2400.00000
G1 X146.17500 Y129.86000 Z55.60000 E0.00339 F2400.00000
G1 X146.02416 Y132.56706 Z55.60000 E-0.76000 F2400.00000
G1 X146.02416 Y132.56706 Z55.60000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z55.90000 F20000.00000
G0 X144.14752 Y130.98066 F20000.00000
G0 Z55.60000 F20000.00000
G0 X144.14752 Y130.98066 Z55.60000 F20000.00000
G1 E0.80000 F2400.00000
G1 X111.90551 Y163.22267 Z55.60000 E1.50470 F2400.00000
G1 X111.94415 Y160.93958 Z55.60000 E0.07535 F2400.00000
G1 X132.37072 Y181.36615 Z55.60000 E0.95329 F2400.00000
G1 X131.46613 Y181.35084 Z55.60000 E0.02986 F2400.00000
G1 X144.25985 Y168.55712 Z55.60000 E0.59707 F2400.00000
G1 X144.22515 Y170.60731 Z55.60000 E0.06767 F2400.00000
G1 X112.32051 Y138.70267 Z55.60000 E1.48896 F2400.00000
G1 X112.29483 Y140.22007 Z55.60000 E0.05008 F2400.00000
G1 X121.91025 Y130.60465 Z55.60000 E0.44874 F2400.00000
G1 X126.92049 Y130.68937 Z55.60000 E0.16536 F2400.00000
G1 X144.60152 Y148.37040 Z55.60000 E0.82516 F2400.00000
G1 X144.64918 Y145.55452 Z55.60000 E0.09294 F2400.00000
G1 X111.64596 Y178.55773 Z55.60000 E1.54023 F2400.00000
G1 X111.69325 Y175.76419 Z55.60000 E0.09220 F2400.00000
G1 X117.03568 Y181.10662 Z55.60000 E0.24933 F2400.00000
G1 X116.64150 Y181.09995 Z55.60000 E0.01301 F2400.00000
G1 X144.51940 Y153.22205 Z55.60000 E1.30103 F2400.00000
G1 X144.47606 Y155.78270 Z55.60000 E0.08451 F2400.00000
G1 X119.25309 Y130.55972 Z55.60000 E1.17713 F2400.00000
G1 X114.49799 Y130.47915 Z55.60000 E0.15694 F2400.00000
G1 X112.42461 Y132.55254 Z55.60000 E0.09676 F2400.00000
G1 X112.44597 Y131.29036 Z55.60000 E0.04166 F2400.00000
G1 X144.35061 Y163.19500 Z55.60000 E1.48896 F2400.00000
G1 X144.38963 Y160.88958 Z55.60000 E0.07609 F2400.00000
G1 X124.05382 Y181.22539 Z55.60000 E0.94905 F2400.00000
G1 X124.70320 Y181.23638 Z55.60000 E0.02143 F2400.00000
G1 X111.81870 Y168.35189 Z55.60000 E0.60131 F2400.00000
G1 X111.77574 Y170.89020 Z55.60000 E0.08378 F2400.00000
G1 X144.77895 Y137.88699 Z55.60000 E1.54023 F2400.00000
G1 X144.72697 Y140.95809 Z55.60000 E0.10136 F2400.00000
G1 X134.58790 Y130.81902 Z55.60000 E0.47318 F2400.00000
G1 X129.32267 Y130.72999 Z55.60000 E0.17378 F2400.00000
G1 X112.16506 Y147.88760 Z55.60000 E0.80073 F2400.00000
G1 X112.19506 Y146.11497 Z55.60000 E0.05851 F2400.00000
G1 X144.09970 Y178.01961 Z55.60000 E1.48896 F2400.00000
G1 X144.13008 Y176.22465 Z55.60000 E0.05924 F2400.00000
G1 X138.87845 Y181.47628 Z55.60000 E0.24509 F2400.00000
G1 X140.03824 Y181.49591 Z55.60000 E0.03828 F2400.00000
G1 X112.06961 Y153.52728 Z55.60000 E1.30527 F2400.00000
G1 X112.03529 Y155.55513 Z55.60000 E0.06693 F2400.00000
G1 X136.73509 Y130.85532 Z55.60000 E1.15272 F2400.00000
G1 X142.25530 Y130.94866 Z55.60000 E0.18219 F2400.00000
G1 X144.85243 Y133.54579 Z55.60000 E0.12121 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 278
G1 Z55.80000
; Move to next
G0 X146.17500 Y129.86000 Z55.80000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X146.17500 Y129.86000 Z55.80000 F20000.00000
G1 E0.80000 F1800.00000
G1 X145.28000 Y182.74001 Z55.80000 E1.74529 F2400.00000
G1 X110.32500 Y182.14799 Z55.80000 E1.15368 F2400.00000
G1 X111.22000 Y129.26900 Z55.80000 E1.74526 F2400.00000
G1 X116.10100 Y129.35100 Z55.80000 E0.16110 F2400.00000
G1 X146.17500 Y129.86000 Z55.80000 E0.99258 F2400.00000
G1 X145.40327 Y130.60605 Z55.80000 E0.03542 F2400.00000
G1 X144.53395 Y181.96826 Z55.80000 E1.69520 F2400.00000
G1 X111.09673 Y181.40196 Z55.80000 E1.10359 F2400.00000
G1 X111.96605 Y130.04064 Z55.80000 E1.69517 F2400.00000
G1 X116.08820 Y130.10989 Z55.80000 E0.13605 F2400.00000
G1 X145.40327 Y130.60605 Z55.80000 E0.96754 F2400.00000
G1 X145.78914 Y130.23302 Z55.80000 E0.01771 F2400.00000
G1 X144.90698 Y182.35413 Z55.80000 E1.72024 F2400.00000
G1 X110.71086 Y181.77498 Z55.80000 E1.12863 F2400.00000
G1 X111.59303 Y129.65482 Z55.80000 E1.72021 F2400.00000
G1 X116.09460 Y129.73044 Z55.80000 E0.14857 F2400.00000
G1 X145.78914 Y130.23302 Z55.80000 E0.98006 F2400.00000
G1 X146.17500 Y129.86000 Z55.80000 E0.01771 F2400.00000
G1 X146.28000 Y129.86200 Z55.80000 E0.00339 F2400.00000
G1 X146.12915 Y132.56906 Z55.80000 E-0.76000 F2400.00000
G1 X146.12915 Y132.56906 Z55.80000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z56.10000 F20000.00000
G0 X144.14733 Y130.98085 F20000.00000
G0 Z55.80000 F20000.00000
G0 X144.14733 Y130.98085 Z55.80000 F20000.00000
G1 E0.80000 F2400.00000
G1 X111.79868 Y163.32950 Z55.80000 E1.50968 F2400.00000
G1 X111.84087 Y160.83630 Z55.80000 E0.08229 F2400.00000
G1 X132.37078 Y181.36620 Z55.80000 E0.95811 F2400.00000
G1 X131.46609 Y181.35088 Z55.80000 E0.02986 F2400.00000
G1 X144.36669 Y168.45028 Z55.80000 E0.60206 F2400.00000
G1 X144.32843 Y170.71059 Z55.80000 E0.07460 F2400.00000
G1 X112.21724 Y138.59940 Z55.80000 E1.49860 F2400.00000
G1 X112.18801 Y140.32690 Z55.80000 E0.05702 F2400.00000
G1 X121.91041 Y130.60449 Z55.80000 E0.45374 F2400.00000
G1 X126.92040 Y130.68928 Z55.80000 E0.16535 F2400.00000
G1 X144.70480 Y148.47368 Z55.80000 E0.82998 F2400.00000
G1 X144.75601 Y145.44768 Z55.80000 E0.09987 F2400.00000
G1 X111.53912 Y178.66457 Z55.80000 E1.55020 F2400.00000
G1 X111.58996 Y175.66091 Z55.80000 E0.09914 F2400.00000
G1 X117.03554 Y181.10648 Z55.80000 E0.25414 F2400.00000
G1 X116.64164 Y181.09981 Z55.80000 E0.01300 F2400.00000
G1 X144.62624 Y153.11521 Z55.80000 E1.30601 F2400.00000
G1 X144.57934 Y155.88598 Z55.80000 E0.09145 F2400.00000
G1 X119.25287 Y130.55951 Z55.80000 E1.18196 F2400.00000
G1 X114.49792 Y130.47923 Z55.80000 E0.15694 F2400.00000
G1 X112.31778 Y132.65936 Z55.80000 E0.10174 F2400.00000
G1 X112.34270 Y131.18710 Z55.80000 E0.04859 F2400.00000
G1 X144.45389 Y163.29828 Z55.80000 E1.49860 F2400.00000
G1 X144.49646 Y160.78275 Z55.80000 E0.08302 F2400.00000
G1 X124.05386 Y181.22535 Z55.80000 E0.95404 F2400.00000
G1 X124.70316 Y181.23634 Z55.80000 E0.02143 F2400.00000
G1 X111.71542 Y168.24860 Z55.80000 E0.60613 F2400.00000
G1 X111.66890 Y170.99704 Z55.80000 E0.09071 F2400.00000
G1 X144.88579 Y137.78015 Z55.80000 E1.55020 F2400.00000
G1 X144.83025 Y141.06137 Z55.80000 E0.10830 F2400.00000
G1 X134.58793 Y130.81905 Z55.80000 E0.47800 F2400.00000
G1 X129.32272 Y130.72994 Z55.80000 E0.17378 F2400.00000
G1 X112.05823 Y147.99443 Z55.80000 E0.80572 F2400.00000
G1 X112.09179 Y146.01170 Z55.80000 E0.06544 F2400.00000
G1 X144.20298 Y178.12289 Z55.80000 E1.49860 F2400.00000
G1 X144.23692 Y176.11781 Z55.80000 E0.06618 F2400.00000
G1 X138.87831 Y181.47642 Z55.80000 E0.25008 F2400.00000
G1 X140.03840 Y181.49607 Z55.80000 E0.03829 F2400.00000
G1 X111.96633 Y153.42400 Z55.80000 E1.31010 F2400.00000
G1 X111.92845 Y155.66197 Z55.80000 E0.07386 F2400.00000
G1 X136.73502 Y130.85539 Z55.80000 E1.15770 F2400.00000
G1 X142.25547 Y130.94883 Z55.80000 E0.18220 F2400.00000
G1 X144.95571 Y133.64907 Z55.80000 E0.12602 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 279
G1 Z56.00000
; Move to next
G0 X146.28000 Y129.86200 Z56.00000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X146.28000 Y129.86200 Z56.00000 F20000.00000
G1 E0.80000 F1800.00000
G1 X145.38499 Y182.74200 Z56.00000 E1.74529 F2400.00000
G1 X110.21900 Y182.14600 Z56.00000 E1.16064 F2400.00000
G1 X111.11400 Y129.26700 Z56.00000 E1.74526 F2400.00000
G1 X116.05800 Y129.35100 Z56.00000 E0.16318 F2400.00000
G1 X146.28000 Y129.86200 Z56.00000 E0.99747 F2400.00000
G1 X145.50826 Y130.60806 Z56.00000 E0.03542 F2400.00000
G1 X144.63895 Y181.97025 Z56.00000 E1.69520 F2400.00000
G1 X110.99074 Y181.39997 Z56.00000 E1.11055 F2400.00000
G1 X111.86004 Y130.03878 Z56.00000 E1.69516 F2400.00000
G1 X116.04514 Y130.10989 Z56.00000 E0.13813 F2400.00000
G1 X145.50826 Y130.60806 Z56.00000 E0.97242 F2400.00000
G1 X145.89413 Y130.23503 Z56.00000 E0.01771 F2400.00000
G1 X145.01197 Y182.35613 Z56.00000 E1.72024 F2400.00000
G1 X110.60487 Y181.77298 Z56.00000 E1.13560 F2400.00000
G1 X111.48702 Y129.65289 Z56.00000 E1.72021 F2400.00000
G1 X116.05157 Y129.73044 Z56.00000 E0.15065 F2400.00000
G1 X145.89413 Y130.23503 Z56.00000 E0.98495 F2400.00000
G1 X146.28000 Y129.86200 Z56.00000 E0.01771 F2400.00000
G1 X131.79675 Y130.03989 Z56.00000 E-0.76000 F2400.00000
G1 X131.79675 Y130.03989 Z56.00000 E-0.04000 F2400.00000
G0 X146.23415 Y132.57106 Z56.00000 F20000.00000
G0 X129.12801 Y129.57201 Z56.00000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z56.30000 F20000.00000
G0 X129.32222 Y130.73044 F20000.00000
G0 Z56.00000 F20000.00000
G0 X129.32222 Y130.73044 Z56.00000 F20000.00000
G1 E0.80000 F2400.00000
G1 X111.95037 Y148.10229 Z56.00000 E0.81073 F2400.00000
G1 X111.98752 Y145.90743 Z56.00000 E0.07244 F2400.00000
G1 X144.30626 Y178.22617 Z56.00000 E1.50828 F2400.00000
G1 X144.34375 Y176.01097 Z56.00000 E0.07311 F2400.00000
G1 X138.87817 Y181.47656 Z56.00000 E0.25507 F2400.00000
G1 X140.03855 Y181.49622 Z56.00000 E0.03830 F2400.00000
G1 X111.86206 Y153.31973 Z56.00000 E1.31497 F2400.00000
G1 X111.82059 Y155.76983 Z56.00000 E0.08086 F2400.00000
G1 X136.73465 Y130.85577 Z56.00000 E1.16272 F2400.00000
G1 X142.25576 Y130.94912 Z56.00000 E0.18222 F2400.00000
G1 X145.05899 Y133.75235 Z56.00000 E0.13082 F2400.00000
G1 X144.14708 Y130.98110 Z56.00000 E0.09628 F2400.00000
G1 X111.69082 Y163.43736 Z56.00000 E1.51470 F2400.00000
G1 X111.73661 Y160.73204 Z56.00000 E0.08929 F2400.00000
G1 X132.37084 Y181.36627 Z56.00000 E0.96298 F2400.00000
G1 X131.46603 Y181.35093 Z56.00000 E0.02986 F2400.00000
G1 X144.47353 Y168.34344 Z56.00000 E0.60705 F2400.00000
G1 X144.43172 Y170.81387 Z56.00000 E0.08154 F2400.00000
G1 X112.11297 Y138.49513 Z56.00000 E1.50828 F2400.00000
G1 X112.08015 Y140.43476 Z56.00000 E0.06402 F2400.00000
G1 X121.90980 Y130.60511 Z56.00000 E0.45874 F2400.00000
G1 X134.58836 Y130.81948 Z56.00000 E0.41845 F2400.00000
G1 X144.93353 Y141.16465 Z56.00000 E0.48280 F2400.00000
G1 X144.99263 Y137.67331 Z56.00000 E0.11523 F2400.00000
G1 X111.56104 Y171.10489 Z56.00000 E1.56022 F2400.00000
G1 X111.61115 Y168.14434 Z56.00000 E0.09771 F2400.00000
G1 X124.70313 Y181.23631 Z56.00000 E0.61099 F2400.00000
G1 X124.05390 Y181.22531 Z56.00000 E0.02143 F2400.00000
G1 X144.60330 Y160.67591 Z56.00000 E0.95902 F2400.00000
G1 X144.55717 Y163.40157 Z56.00000 E0.08996 F2400.00000
G1 X112.23843 Y131.08283 Z56.00000 E1.50828 F2400.00000
G1 X112.20992 Y132.76722 Z56.00000 E0.05559 F2400.00000
G1 X114.49749 Y130.47965 Z56.00000 E0.10676 F2400.00000
G1 X119.25356 Y130.56019 Z56.00000 E0.15697 F2400.00000
G1 X144.68262 Y155.98926 Z56.00000 E1.18675 F2400.00000
G1 X144.73308 Y153.00838 Z56.00000 E0.09838 F2400.00000
G1 X116.64177 Y181.09969 Z56.00000 E1.31099 F2400.00000
G1 X117.03541 Y181.10636 Z56.00000 E0.01299 F2400.00000
G1 X111.48569 Y175.55664 Z56.00000 E0.25900 F2400.00000
G1 X111.43127 Y178.77243 Z56.00000 E0.10614 F2400.00000
G1 X144.86285 Y145.34084 Z56.00000 E1.56022 F2400.00000
G1 X144.80808 Y148.57696 Z56.00000 E0.10681 F2400.00000
G1 X126.92096 Y130.68984 Z56.00000 E0.83477 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 280
G0 X129.12801 Y129.57201 Z56.20000 F20000.00000
G1 E0.80000 F1800.00000
G1 X128.23300 Y182.45100 Z56.20000 E1.74526 F2400.00000
G1 X110.11300 Y182.14500 Z56.20000 E0.59805 F2400.00000
G1 X111.00800 Y129.26500 Z56.20000 E1.74529 F2400.00000
G1 X116.01400 Y129.35001 Z56.20000 E0.16522 F2400.00000
G1 X129.12801 Y129.57201 Z56.20000 E0.43282 F2400.00000
G1 X128.35627 Y130.31805 Z56.20000 E0.03542 F2400.00000
G1 X127.48695 Y181.67930 Z56.20000 E1.69516 F2400.00000
G1 X110.88474 Y181.39893 Z56.20000 E0.54795 F2400.00000
G1 X111.75405 Y130.03678 Z56.20000 E1.69519 F2400.00000
G1 X116.00113 Y130.10890 Z56.20000 E0.14017 F2400.00000
G1 X128.35627 Y130.31805 Z56.20000 E0.40778 F2400.00000
G1 X128.74214 Y129.94503 Z56.20000 E0.01771 F2400.00000
G1 X127.85998 Y182.06515 Z56.20000 E1.72021 F2400.00000
G1 X110.49887 Y181.77197 Z56.20000 E0.57300 F2400.00000
G1 X111.38103 Y129.65089 Z56.20000 E1.72024 F2400.00000
G1 X116.00757 Y129.72945 Z56.20000 E0.15270 F2400.00000
G1 X128.74214 Y129.94503 Z56.20000 E0.42030 F2400.00000
G1 X129.12801 Y129.57201 Z56.20000 E0.01771 F2400.00000
G1 X129.08215 Y132.28107 Z56.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 281
G0 X129.12801 Y129.57201 Z56.60000 F20000.00000
G0 X130.12399 Y129.58900 Z56.60000 F20000.00000
G0 X130.12399 Y129.58900 Z56.40000 F20000.00000
G0 X130.12399 Y129.58900 Z56.20000 F20000.00000
; Layers: 282
G0 X130.12399 Y129.58900 Z56.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.38400 Y129.86400 Z56.20000 E0.53666 F2400.00000
G1 X145.48900 Y182.74300 Z56.20000 E1.74526 F2400.00000
G1 X129.22900 Y182.46800 Z56.20000 E0.53666 F2400.00000
G1 X130.12399 Y129.58900 Z56.20000 E1.74526 F2400.00000
G1 X130.87004 Y130.36073 Z56.20000 E0.03542 F2400.00000
G1 X145.61227 Y130.61006 Z56.20000 E0.48656 F2400.00000
G1 X144.74295 Y181.97127 Z56.20000 E1.69516 F2400.00000
G1 X130.00074 Y181.72195 Z56.20000 E0.48656 F2400.00000
G1 X130.87004 Y130.36073 Z56.20000 E1.69516 F2400.00000
G1 X130.49702 Y129.97487 Z56.20000 E0.01771 F2400.00000
G1 X145.99813 Y130.23703 Z56.20000 E0.51161 F2400.00000
G1 X145.11597 Y182.35713 Z56.20000 E1.72021 F2400.00000
G1 X129.61487 Y182.09497 Z56.20000 E0.51161 F2400.00000
G1 X130.49702 Y129.97487 Z56.20000 E1.72021 F2400.00000
G1 X130.12399 Y129.58900 Z56.20000 E0.01771 F2400.00000
G1 X130.22600 Y129.59000 Z56.20000 E0.00330 F2400.00000
; Layers: 283
G0 X130.22600 Y129.59000 Z56.40000 F2400.00000
G1 X146.48900 Y129.86600 Z56.40000 E0.53676 F2400.00000
G1 X145.59399 Y182.74500 Z56.40000 E1.74526 F2400.00000
G1 X129.33099 Y182.47000 Z56.40000 E0.53676 F2400.00000
G1 X130.22600 Y129.59000 Z56.40000 E1.74529 F2400.00000
G1 X130.97204 Y130.36177 Z56.40000 E0.03542 F2400.00000
G1 X145.71726 Y130.61201 Z56.40000 E0.48666 F2400.00000
G1 X144.84795 Y181.97327 Z56.40000 E1.69516 F2400.00000
G1 X130.10273 Y181.72394 Z56.40000 E0.48666 F2400.00000
G1 X130.97204 Y130.36177 Z56.40000 E1.69519 F2400.00000
G1 X130.59902 Y129.97588 Z56.40000 E0.01771 F2400.00000
G1 X146.10313 Y130.23900 Z56.40000 E0.51171 F2400.00000
G1 X145.22097 Y182.35913 Z56.40000 E1.72021 F2400.00000
G1 X129.71686 Y182.09697 Z56.40000 E0.51171 F2400.00000
G1 X130.59902 Y129.97588 Z56.40000 E1.72024 F2400.00000
G1 X130.22600 Y129.59000 Z56.40000 E0.01771 F2400.00000
G1 X132.93506 Y129.63597 Z56.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 284
G0 X130.22600 Y129.59000 Z56.80000 F20000.00000
G0 X129.02600 Y129.57001 Z56.80000 F20000.00000
G0 X129.02600 Y129.57001 Z56.60000 F20000.00000
G0 X129.02600 Y129.57001 Z56.40000 F20000.00000
; Layers: 285
G0 X129.02600 Y129.57001 Z56.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X128.13100 Y182.45000 Z56.40000 E1.74529 F2400.00000
G1 X110.00700 Y182.14301 Z56.40000 E0.59818 F2400.00000
G1 X110.90200 Y129.26300 Z56.40000 E1.74529 F2400.00000
G1 X115.97100 Y129.34900 Z56.40000 E0.16730 F2400.00000
G1 X129.02600 Y129.57001 Z56.40000 E0.43088 F2400.00000
G1 X128.25427 Y130.31605 Z56.40000 E0.03542 F2400.00000
G1 X127.38495 Y181.67825 Z56.40000 E1.69520 F2400.00000
G1 X110.77874 Y181.39697 Z56.40000 E0.54808 F2400.00000
G1 X111.64805 Y130.03477 Z56.40000 E1.69520 F2400.00000
G1 X115.95814 Y130.10789 Z56.40000 E0.14225 F2400.00000
G1 X128.25427 Y130.31605 Z56.40000 E0.40583 F2400.00000
G1 X128.64013 Y129.94303 Z56.40000 E0.01771 F2400.00000
G1 X127.75797 Y182.06412 Z56.40000 E1.72024 F2400.00000
G1 X110.39287 Y181.76999 Z56.40000 E0.57313 F2400.00000
G1 X111.27502 Y129.64888 Z56.40000 E1.72024 F2400.00000
G1 X115.96457 Y129.72844 Z56.40000 E0.15478 F2400.00000
G1 X128.64013 Y129.94303 Z56.40000 E0.41835 F2400.00000
G1 X129.02600 Y129.57001 Z56.40000 E0.01771 F2400.00000
G1 X128.92400 Y129.56799 Z56.40000 E0.00330 F2400.00000
; Layers: 286
G0 X128.92400 Y129.56799 Z56.60000 F2400.00000
G1 X128.02901 Y182.44800 Z56.60000 E1.74529 F2400.00000
G1 X109.90100 Y182.14101 Z56.60000 E0.59831 F2400.00000
G1 X110.79600 Y129.26100 Z56.60000 E1.74529 F2400.00000
G1 X115.92800 Y129.34801 Z56.60000 E0.16938 F2400.00000
G1 X128.92400 Y129.56799 Z56.60000 E0.42893 F2400.00000
G1 X128.15226 Y130.31404 Z56.60000 E0.03542 F2400.00000
G1 X127.28296 Y181.67626 Z56.60000 E1.69520 F2400.00000
G1 X110.67274 Y181.39497 Z56.60000 E0.54822 F2400.00000
G1 X111.54204 Y130.03276 Z56.60000 E1.69520 F2400.00000
G1 X115.91515 Y130.10690 Z56.60000 E0.14433 F2400.00000
G1 X128.15226 Y130.31404 Z56.60000 E0.40388 F2400.00000
G1 X128.53813 Y129.94102 Z56.60000 E0.01771 F2400.00000
G1 X127.65598 Y182.06213 Z56.60000 E1.72024 F2400.00000
G1 X110.28687 Y181.76799 Z56.60000 E0.57326 F2400.00000
G1 X111.16902 Y129.64688 Z56.60000 E1.72024 F2400.00000
G1 X115.92157 Y129.72745 Z56.60000 E0.15686 F2400.00000
G1 X128.53813 Y129.94102 Z56.60000 E0.41641 F2400.00000
G1 X128.92400 Y129.56799 Z56.60000 E0.01771 F2400.00000
G1 X128.87815 Y132.27705 Z56.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 287
G0 X128.92400 Y129.56799 Z57.00000 F20000.00000
G0 X130.32800 Y129.59200 Z57.00000 F20000.00000
G0 X130.32800 Y129.59200 Z56.80000 F20000.00000
G0 X130.32800 Y129.59200 Z56.60000 F20000.00000
; Layers: 288
G0 X130.32800 Y129.59200 Z56.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.59300 Y129.86700 Z56.60000 E0.53682 F2400.00000
G1 X145.69901 Y182.74699 Z56.60000 E1.74529 F2400.00000
G1 X129.43300 Y182.47200 Z56.60000 E0.53685 F2400.00000
G1 X130.32800 Y129.59200 Z56.60000 E1.74529 F2400.00000
G1 X131.07405 Y130.36372 Z56.60000 E0.03542 F2400.00000
G1 X145.82128 Y130.61306 Z56.60000 E0.48673 F2400.00000
G1 X144.95294 Y181.97527 Z56.60000 E1.69520 F2400.00000
G1 X130.20473 Y181.72594 Z56.60000 E0.48676 F2400.00000
G1 X131.07405 Y130.36372 Z56.60000 E1.69520 F2400.00000
G1 X130.70103 Y129.97786 Z56.60000 E0.01771 F2400.00000
G1 X146.20714 Y130.24003 Z56.60000 E0.51177 F2400.00000
G1 X145.32597 Y182.36113 Z56.60000 E1.72024 F2400.00000
G1 X129.81887 Y182.09897 Z56.60000 E0.51181 F2400.00000
G1 X130.70103 Y129.97786 Z56.60000 E1.72024 F2400.00000
G1 X130.32800 Y129.59200 Z56.60000 E0.01771 F2400.00000
G1 X130.49600 Y129.59500 Z56.60000 E0.00536 F2400.00000
; Layers: 289
G0 X130.49600 Y129.59500 Z56.80000 F2400.00000
G1 X146.69800 Y129.86900 Z56.80000 E0.53474 F2400.00000
G1 X145.80299 Y182.74899 Z56.80000 E1.74529 F2400.00000
G1 X129.53500 Y182.47301 Z56.80000 E0.53692 F2400.00000
G1 X130.49600 Y129.59500 Z56.80000 E1.74526 F2400.00000
G1 X131.24110 Y130.36671 Z56.80000 E0.03540 F2400.00000
G1 X145.92626 Y130.61506 Z56.80000 E0.48468 F2400.00000
G1 X145.05695 Y181.97723 Z56.80000 E1.69519 F2400.00000
G1 X130.30769 Y181.72701 Z56.80000 E0.48680 F2400.00000
G1 X131.24110 Y130.36671 Z56.80000 E1.69517 F2400.00000
G1 X130.86855 Y129.98086 Z56.80000 E0.01770 F2400.00000
G1 X146.31213 Y130.24203 Z56.80000 E0.50971 F2400.00000
G1 X145.42997 Y182.36311 Z56.80000 E1.72024 F2400.00000
G1 X129.92135 Y182.10001 Z56.80000 E0.51186 F2400.00000
G1 X130.86855 Y129.98086 Z56.80000 E1.72022 F2400.00000
G1 X130.49600 Y129.59500 Z56.80000 E0.01770 F2400.00000
G1 X133.20506 Y129.64082 Z56.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 290
G0 X130.49600 Y129.59500 Z57.20000 F20000.00000
G0 X128.82100 Y129.56700 Z57.20000 F20000.00000
G0 X128.82100 Y129.56700 Z57.00000 F20000.00000
G0 X128.82100 Y129.56700 Z56.80000 F20000.00000
; Layers: 291
G0 X128.82100 Y129.56700 Z56.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.92700 Y182.44600 Z56.80000 E1.74526 F2400.00000
G1 X109.79600 Y182.13901 Z56.80000 E0.59841 F2400.00000
G1 X110.69100 Y129.25999 Z56.80000 E1.74526 F2400.00000
G1 X115.88400 Y129.34801 Z56.80000 E0.17139 F2400.00000
G1 X128.82100 Y129.56700 Z56.80000 E0.42698 F2400.00000
G1 X128.04928 Y130.31305 Z56.80000 E0.03542 F2400.00000
G1 X127.18094 Y181.67426 Z56.80000 E1.69516 F2400.00000
G1 X110.56773 Y181.39297 Z56.80000 E0.54831 F2400.00000
G1 X111.43705 Y130.03175 Z56.80000 E1.69516 F2400.00000
G1 X115.87115 Y130.10690 Z56.80000 E0.14635 F2400.00000
G1 X128.04928 Y130.31305 Z56.80000 E0.40194 F2400.00000
G1 X128.43514 Y129.94002 Z56.80000 E0.01771 F2400.00000
G1 X127.55397 Y182.06013 Z56.80000 E1.72021 F2400.00000
G1 X110.18187 Y181.76599 Z56.80000 E0.57336 F2400.00000
G1 X111.06403 Y129.64587 Z56.80000 E1.72021 F2400.00000
G1 X115.87758 Y129.72745 Z56.80000 E0.15887 F2400.00000
G1 X128.43514 Y129.94002 Z56.80000 E0.41446 F2400.00000
G1 X128.82100 Y129.56700 Z56.80000 E0.01771 F2400.00000
G1 X128.71899 Y129.56500 Z56.80000 E0.00330 F2400.00000
; Layers: 292
G0 X128.71899 Y129.56500 Z57.00000 F2400.00000
G1 X127.82400 Y182.44400 Z57.00000 E1.74526 F2400.00000
G1 X109.69000 Y182.13699 Z57.00000 E0.59851 F2400.00000
G1 X110.58500 Y129.25800 Z57.00000 E1.74526 F2400.00000
G1 X115.84100 Y129.34700 Z57.00000 E0.17347 F2400.00000
G1 X128.71899 Y129.56500 Z57.00000 E0.42503 F2400.00000
G1 X127.94726 Y130.31105 Z57.00000 E0.03542 F2400.00000
G1 X127.07795 Y181.67226 Z57.00000 E1.69516 F2400.00000
G1 X110.46174 Y181.39095 Z57.00000 E0.54841 F2400.00000
G1 X111.33105 Y130.02974 Z57.00000 E1.69516 F2400.00000
G1 X115.82815 Y130.10589 Z57.00000 E0.14843 F2400.00000
G1 X127.94726 Y130.31105 Z57.00000 E0.39999 F2400.00000
G1 X128.33313 Y129.93802 Z57.00000 E0.01771 F2400.00000
G1 X127.45097 Y182.05813 Z57.00000 E1.72021 F2400.00000
G1 X110.07587 Y181.76397 Z57.00000 E0.57346 F2400.00000
G1 X110.95802 Y129.64387 Z57.00000 E1.72021 F2400.00000
G1 X115.83458 Y129.72645 Z57.00000 E0.16095 F2400.00000
G1 X128.33313 Y129.93802 Z57.00000 E0.41251 F2400.00000
G1 X128.71899 Y129.56500 Z57.00000 E0.01771 F2400.00000
G1 X128.67314 Y132.27406 Z57.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 293
G0 X128.71899 Y129.56500 Z57.40000 F20000.00000
G0 X130.67400 Y129.59801 Z57.40000 F20000.00000
G0 X130.67400 Y129.59801 Z57.20000 F20000.00000
G0 X130.67400 Y129.59801 Z57.00000 F20000.00000
; Layers: 294
G0 X130.67400 Y129.59801 Z57.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.80299 Y129.87100 Z57.00000 E0.53233 F2400.00000
G1 X145.90800 Y182.75000 Z57.00000 E1.74526 F2400.00000
G1 X129.63600 Y182.47501 Z57.00000 E0.53705 F2400.00000
G1 X130.53101 Y129.59500 Z57.00000 E1.74529 F2400.00000
G1 X130.67400 Y129.59801 Z57.00000 E0.00472 F2400.00000
G1 X146.03126 Y130.61705 Z57.00000 E0.50790 F2400.00000
G1 X145.16196 Y181.97828 Z57.00000 E1.69516 F2400.00000
G1 X130.40774 Y181.72894 Z57.00000 E0.48696 F2400.00000
G1 X131.27704 Y130.36732 Z57.00000 E1.69518 F2400.00000
G1 X146.03126 Y130.61705 Z57.00000 E0.48696 F2400.00000
G1 X146.41713 Y130.24403 Z57.00000 E0.01771 F2400.00000
G1 X145.53498 Y182.36414 Z57.00000 E1.72021 F2400.00000
G1 X130.02187 Y182.10197 Z57.00000 E0.51201 F2400.00000
G1 X130.90402 Y129.98145 Z57.00000 E1.72022 F2400.00000
G1 X146.41713 Y130.24403 Z57.00000 E0.51201 F2400.00000
G1 X130.67400 Y129.59801 Z57.00000 E0.51996 F2400.00000
G1 X130.63300 Y129.59700 Z57.00000 E0.00134 F2400.00000
; Layers: 295
G0 X130.63300 Y129.59700 Z57.20000 F2400.00000
G1 X130.85201 Y129.60100 Z57.20000 E0.00723 F2400.00000
G1 X146.90700 Y129.87300 Z57.20000 E0.52989 F2400.00000
G1 X146.01199 Y182.75200 Z57.20000 E1.74526 F2400.00000
G1 X129.73801 Y182.47701 Z57.20000 E0.53712 F2400.00000
G1 X130.63300 Y129.59700 Z57.20000 E1.74529 F2400.00000
G1 X131.37904 Y130.36904 Z57.20000 E0.03543 F2400.00000
G1 X146.13526 Y130.61904 Z57.20000 E0.48703 F2400.00000
G1 X145.26595 Y181.98028 Z57.20000 E1.69516 F2400.00000
G1 X130.50974 Y181.73094 Z57.20000 E0.48702 F2400.00000
G1 X131.37904 Y130.36904 Z57.20000 E1.69519 F2400.00000
G1 X131.00601 Y129.98316 Z57.20000 E0.01771 F2400.00000
G1 X146.52113 Y130.24602 Z57.20000 E0.51207 F2400.00000
G1 X145.63897 Y182.36614 Z57.20000 E1.72021 F2400.00000
G1 X130.12387 Y182.10397 Z57.20000 E0.51207 F2400.00000
G1 X131.00601 Y129.98316 Z57.20000 E1.72023 F2400.00000
G1 X130.63300 Y129.59700 Z57.20000 E0.01772 F2400.00000
G1 X130.85201 Y129.60100 Z57.20000 E-0.06144 F2400.00000
G1 X133.34205 Y129.64318 Z57.20000 E-0.69856 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 296
G0 X130.63300 Y129.59700 Z57.60000 F20000.00000
G0 X128.61700 Y129.56300 Z57.60000 F20000.00000
G0 X128.61700 Y129.56300 Z57.40000 F20000.00000
G0 X128.61700 Y129.56300 Z57.20000 F20000.00000
; Layers: 297
G0 X128.61700 Y129.56300 Z57.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.72200 Y182.44299 Z57.20000 E1.74529 F2400.00000
G1 X109.58400 Y182.13600 Z57.20000 E0.59864 F2400.00000
G1 X110.47900 Y129.25600 Z57.20000 E1.74529 F2400.00000
G1 X115.79700 Y129.34599 Z57.20000 E0.17552 F2400.00000
G1 X128.61700 Y129.56300 Z57.20000 E0.42312 F2400.00000
G1 X127.84527 Y130.30905 Z57.20000 E0.03542 F2400.00000
G1 X126.97595 Y181.67126 Z57.20000 E1.69520 F2400.00000
G1 X110.35574 Y181.38995 Z57.20000 E0.54855 F2400.00000
G1 X111.22504 Y130.02773 Z57.20000 E1.69520 F2400.00000
G1 X115.78415 Y130.10488 Z57.20000 E0.15047 F2400.00000
G1 X127.84527 Y130.30905 Z57.20000 E0.39807 F2400.00000
G1 X128.23114 Y129.93603 Z57.20000 E0.01771 F2400.00000
G1 X127.34898 Y182.05713 Z57.20000 E1.72024 F2400.00000
G1 X109.96987 Y181.76298 Z57.20000 E0.57359 F2400.00000
G1 X110.85202 Y129.64186 Z57.20000 E1.72024 F2400.00000
G1 X115.79057 Y129.72544 Z57.20000 E0.16300 F2400.00000
G1 X128.23114 Y129.93603 Z57.20000 E0.41060 F2400.00000
G1 X128.61700 Y129.56300 Z57.20000 E0.01771 F2400.00000
G1 X128.51500 Y129.56100 Z57.20000 E0.00330 F2400.00000
; Layers: 298
G0 X128.51500 Y129.56100 Z57.40000 F2400.00000
G1 X127.62000 Y182.44099 Z57.40000 E1.74529 F2400.00000
G1 X109.47800 Y182.13400 Z57.40000 E0.59877 F2400.00000
G1 X110.37300 Y129.25400 Z57.40000 E1.74529 F2400.00000
G1 X115.75400 Y129.34500 Z57.40000 E0.17760 F2400.00000
G1 X128.51500 Y129.56100 Z57.40000 E0.42117 F2400.00000
G1 X127.74326 Y130.30705 Z57.40000 E0.03542 F2400.00000
G1 X126.87396 Y181.66926 Z57.40000 E1.69520 F2400.00000
G1 X110.24973 Y181.38795 Z57.40000 E0.54868 F2400.00000
G1 X111.11905 Y130.02572 Z57.40000 E1.69520 F2400.00000
G1 X115.74116 Y130.10389 Z57.40000 E0.15255 F2400.00000
G1 X127.74326 Y130.30705 Z57.40000 E0.39613 F2400.00000
G1 X128.12913 Y129.93403 Z57.40000 E0.01771 F2400.00000
G1 X127.24698 Y182.05513 Z57.40000 E1.72024 F2400.00000
G1 X109.86386 Y181.76098 Z57.40000 E0.57372 F2400.00000
G1 X110.74602 Y129.63986 Z57.40000 E1.72024 F2400.00000
G1 X115.74758 Y129.72445 Z57.40000 E0.16507 F2400.00000
G1 X128.12913 Y129.93403 Z57.40000 E0.40865 F2400.00000
G1 X128.51500 Y129.56100 Z57.40000 E0.01771 F2400.00000
G1 X128.46915 Y132.27006 Z57.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 299
G0 X128.51500 Y129.56100 Z57.80000 F20000.00000
G0 X130.73500 Y129.59900 Z57.80000 F20000.00000
G0 X130.73500 Y129.59900 Z57.60000 F20000.00000
G0 X130.73500 Y129.59900 Z57.40000 F20000.00000
; Layers: 300
G0 X130.73500 Y129.59900 Z57.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.02901 Y129.60400 Z57.40000 E0.00970 F2400.00000
G1 X147.01199 Y129.87399 Z57.40000 E0.52751 F2400.00000
G1 X146.11700 Y182.75400 Z57.40000 E1.74529 F2400.00000
G1 X129.84000 Y182.47800 Z57.40000 E0.53722 F2400.00000
G1 X130.73500 Y129.59900 Z57.40000 E1.74526 F2400.00000
G1 X131.48105 Y130.37075 Z57.40000 E0.03542 F2400.00000
G1 X146.24026 Y130.62006 Z57.40000 E0.48712 F2400.00000
G1 X145.37096 Y181.98224 Z57.40000 E1.69519 F2400.00000
G1 X130.61173 Y181.73197 Z57.40000 E0.48712 F2400.00000
G1 X131.48105 Y130.37075 Z57.40000 E1.69516 F2400.00000
G1 X131.10802 Y129.98489 Z57.40000 E0.01771 F2400.00000
G1 X146.62613 Y130.24703 Z57.40000 E0.51217 F2400.00000
G1 X145.74398 Y182.36812 Z57.40000 E1.72024 F2400.00000
G1 X130.22586 Y182.10499 Z57.40000 E0.51217 F2400.00000
G1 X131.10802 Y129.98489 Z57.40000 E1.72021 F2400.00000
G1 X130.73500 Y129.59900 Z57.40000 E0.01771 F2400.00000
G1 X130.83701 Y129.60100 Z57.40000 E0.00330 F2400.00000
; Layers: 301
G0 X130.83701 Y129.60100 Z57.60000 F2400.00000
G1 X131.20700 Y129.60699 Z57.60000 E0.01221 F2400.00000
G1 X147.11600 Y129.87601 Z57.60000 E0.52507 F2400.00000
G1 X146.22200 Y182.75600 Z57.60000 E1.74529 F2400.00000
G1 X129.94200 Y182.48000 Z57.60000 E0.53732 F2400.00000
G1 X130.83701 Y129.60100 Z57.60000 E1.74526 F2400.00000
G1 X131.58306 Y130.37246 Z57.60000 E0.03542 F2400.00000
G1 X146.34428 Y130.62207 Z57.60000 E0.48719 F2400.00000
G1 X145.47594 Y181.98424 Z57.60000 E1.69519 F2400.00000
G1 X130.71374 Y181.73397 Z57.60000 E0.48722 F2400.00000
G1 X131.58306 Y130.37246 Z57.60000 E1.69517 F2400.00000
G1 X131.21003 Y129.98660 Z57.60000 E0.01771 F2400.00000
G1 X146.73014 Y130.24904 Z57.60000 E0.51224 F2400.00000
G1 X145.84897 Y182.37012 Z57.60000 E1.72024 F2400.00000
G1 X130.32787 Y182.10698 Z57.60000 E0.51227 F2400.00000
G1 X131.21003 Y129.98660 Z57.60000 E1.72022 F2400.00000
G1 X130.83701 Y129.60100 Z57.60000 E0.01770 F2400.00000
G1 X131.20700 Y129.60699 Z57.60000 E-0.10380 F2400.00000
G1 X133.54607 Y129.64655 Z57.60000 E-0.65620 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 302
G0 X130.83701 Y129.60100 Z58.00000 F20000.00000
G0 X128.41299 Y129.56000 Z58.00000 F20000.00000
G0 X128.41299 Y129.56000 Z57.80000 F20000.00000
G0 X128.41299 Y129.56000 Z57.60000 F20000.00000
; Layers: 303
G0 X128.41299 Y129.56000 Z57.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.51800 Y182.43900 Z57.60000 E1.74526 F2400.00000
G1 X109.37300 Y182.13200 Z57.60000 E0.59887 F2400.00000
G1 X110.26700 Y129.25301 Z57.60000 E1.74526 F2400.00000
G1 X115.71100 Y129.34500 Z57.60000 E0.17968 F2400.00000
G1 X128.41299 Y129.56000 Z57.60000 E0.41923 F2400.00000
G1 X127.64126 Y130.30604 Z57.60000 E0.03542 F2400.00000
G1 X126.77195 Y181.66726 Z57.60000 E1.69516 F2400.00000
G1 X110.14472 Y181.38595 Z57.60000 E0.54878 F2400.00000
G1 X111.01306 Y130.02472 Z57.60000 E1.69516 F2400.00000
G1 X115.69816 Y130.10389 Z57.60000 E0.15463 F2400.00000
G1 X127.64126 Y130.30604 Z57.60000 E0.39418 F2400.00000
G1 X128.02713 Y129.93302 Z57.60000 E0.01771 F2400.00000
G1 X127.14497 Y182.05313 Z57.60000 E1.72021 F2400.00000
G1 X109.75886 Y181.75898 Z57.60000 E0.57382 F2400.00000
G1 X110.64003 Y129.63886 Z57.60000 E1.72021 F2400.00000
G1 X115.70458 Y129.72445 Z57.60000 E0.16715 F2400.00000
G1 X128.02713 Y129.93302 Z57.60000 E0.40670 F2400.00000
G1 X128.41299 Y129.56000 Z57.60000 E0.01771 F2400.00000
G1 X128.31100 Y129.55800 Z57.60000 E0.00330 F2400.00000
; Layers: 304
G0 X128.31100 Y129.55800 Z57.80000 F2400.00000
G1 X127.41600 Y182.43700 Z57.80000 E1.74526 F2400.00000
G1 X109.26700 Y182.13000 Z57.80000 E0.59900 F2400.00000
G1 X110.16200 Y129.25101 Z57.80000 E1.74526 F2400.00000
G1 X115.66700 Y129.34399 Z57.80000 E0.18169 F2400.00000
G1 X128.31100 Y129.55800 Z57.80000 E0.41731 F2400.00000
G1 X127.53927 Y130.30405 Z57.80000 E0.03542 F2400.00000
G1 X126.66995 Y181.66527 Z57.80000 E1.69516 F2400.00000
G1 X110.03873 Y181.38395 Z57.80000 E0.54891 F2400.00000
G1 X110.90805 Y130.02272 Z57.80000 E1.69516 F2400.00000
G1 X115.65417 Y130.10289 Z57.80000 E0.15664 F2400.00000
G1 X127.53927 Y130.30405 Z57.80000 E0.39226 F2400.00000
G1 X127.92514 Y129.93102 Z57.80000 E0.01771 F2400.00000
G1 X127.04298 Y182.05113 Z57.80000 E1.72021 F2400.00000
G1 X109.65287 Y181.75698 Z57.80000 E0.57396 F2400.00000
G1 X110.53503 Y129.63686 Z57.80000 E1.72021 F2400.00000
G1 X115.66058 Y129.72344 Z57.80000 E0.16917 F2400.00000
G1 X127.92514 Y129.93102 Z57.80000 E0.40479 F2400.00000
G1 X128.31100 Y129.55800 Z57.80000 E0.01771 F2400.00000
G1 X128.26515 Y132.26706 Z57.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 305
G0 X128.31100 Y129.55800 Z58.20000 F20000.00000
G0 X130.93800 Y129.60201 Z58.20000 F20000.00000
G0 X130.93800 Y129.60201 Z58.00000 F20000.00000
G0 X130.93800 Y129.60201 Z57.80000 F20000.00000
; Layers: 306
G0 X130.93800 Y129.60201 Z57.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.38499 Y129.61000 Z57.80000 E0.01475 F2400.00000
G1 X147.22099 Y129.87801 Z57.80000 E0.52266 F2400.00000
G1 X146.32600 Y182.75700 Z57.80000 E1.74526 F2400.00000
G1 X130.04300 Y182.48199 Z57.80000 E0.53742 F2400.00000
G1 X130.93800 Y129.60201 Z57.80000 E1.74529 F2400.00000
G1 X131.68404 Y130.37417 Z57.80000 E0.03543 F2400.00000
G1 X146.44926 Y130.62405 Z57.80000 E0.48732 F2400.00000
G1 X145.57996 Y181.98530 Z57.80000 E1.69516 F2400.00000
G1 X130.81474 Y181.73592 Z57.80000 E0.48732 F2400.00000
G1 X131.68404 Y130.37417 Z57.80000 E1.69518 F2400.00000
G1 X131.31102 Y129.98824 Z57.80000 E0.01771 F2400.00000
G1 X131.37839 Y129.98944 Z57.80000 E0.00222 F2400.00000
G1 X146.83513 Y130.25103 Z57.80000 E0.51015 F2400.00000
G1 X145.95298 Y182.37115 Z57.80000 E1.72021 F2400.00000
G1 X130.42887 Y182.10896 Z57.80000 E0.51237 F2400.00000
G1 X131.31102 Y129.98824 Z57.80000 E1.72023 F2400.00000
G1 X130.93800 Y129.60201 Z57.80000 E0.01772 F2400.00000
G1 X131.03999 Y129.60400 Z57.80000 E0.00330 F2400.00000
; Layers: 307
G0 X131.03999 Y129.60400 Z58.00000 F2400.00000
G1 X131.56200 Y129.61301 Z58.00000 E0.01723 F2400.00000
G1 X147.32600 Y129.88000 Z58.00000 E0.52029 F2400.00000
G1 X146.43100 Y182.75900 Z58.00000 E1.74526 F2400.00000
G1 X130.14500 Y182.48399 Z58.00000 E0.53751 F2400.00000
G1 X131.03999 Y129.60400 Z58.00000 E1.74529 F2400.00000
G1 X131.78604 Y130.37591 Z58.00000 E0.03543 F2400.00000
G1 X146.55427 Y130.62604 Z58.00000 E0.48742 F2400.00000
G1 X145.68495 Y181.98730 Z58.00000 E1.69516 F2400.00000
G1 X130.91674 Y181.73792 Z58.00000 E0.48742 F2400.00000
G1 X131.78604 Y130.37591 Z58.00000 E1.69519 F2400.00000
G1 X131.41301 Y129.98999 Z58.00000 E0.01771 F2400.00000
G1 X131.55551 Y129.99245 Z58.00000 E0.00470 F2400.00000
G1 X146.94014 Y130.25302 Z58.00000 E0.50777 F2400.00000
G1 X146.05798 Y182.37315 Z58.00000 E1.72021 F2400.00000
G1 X130.53087 Y182.11096 Z58.00000 E0.51247 F2400.00000
G1 X131.41301 Y129.98999 Z58.00000 E1.72024 F2400.00000
G1 X131.03999 Y129.60400 Z58.00000 E0.01771 F2400.00000
G1 X131.56200 Y129.61301 Z58.00000 E-0.14644 F2400.00000
G1 X133.74905 Y129.65005 Z58.00000 E-0.61356 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 308
G0 X131.03999 Y129.60400 Z58.40000 F20000.00000
G0 X128.20900 Y129.55600 Z58.40000 F20000.00000
G0 X128.20900 Y129.55600 Z58.20000 F20000.00000
G0 X128.20900 Y129.55600 Z58.00000 F20000.00000
; Layers: 309
G0 X128.20900 Y129.55600 Z58.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.31400 Y182.43600 Z58.00000 E1.74529 F2400.00000
G1 X109.16100 Y182.12900 Z58.00000 E0.59913 F2400.00000
G1 X110.05600 Y129.24899 Z58.00000 E1.74529 F2400.00000
G1 X115.62400 Y129.34300 Z58.00000 E0.18377 F2400.00000
G1 X128.20900 Y129.55600 Z58.00000 E0.41536 F2400.00000
G1 X127.43726 Y130.30205 Z58.00000 E0.03542 F2400.00000
G1 X126.56796 Y181.66428 Z58.00000 E1.69520 F2400.00000
G1 X109.93274 Y181.38294 Z58.00000 E0.54904 F2400.00000
G1 X110.80205 Y130.02070 Z58.00000 E1.69520 F2400.00000
G1 X115.61117 Y130.10189 Z58.00000 E0.15872 F2400.00000
G1 X127.43726 Y130.30205 Z58.00000 E0.39032 F2400.00000
G1 X127.82313 Y129.92902 Z58.00000 E0.01771 F2400.00000
G1 X126.94098 Y182.05014 Z58.00000 E1.72024 F2400.00000
G1 X109.54687 Y181.75597 Z58.00000 E0.57409 F2400.00000
G1 X110.42902 Y129.63485 Z58.00000 E1.72024 F2400.00000
G1 X115.61759 Y129.72245 Z58.00000 E0.17125 F2400.00000
G1 X127.82313 Y129.92902 Z58.00000 E0.40284 F2400.00000
G1 X128.20900 Y129.55600 Z58.00000 E0.01771 F2400.00000
G1 X128.10699 Y129.55400 Z58.00000 E0.00330 F2400.00000
; Layers: 310
G0 X128.10699 Y129.55400 Z58.20000 F2400.00000
G1 X127.21200 Y182.43401 Z58.20000 E1.74529 F2400.00000
G1 X109.05500 Y182.12700 Z58.20000 E0.59927 F2400.00000
G1 X109.95000 Y129.24699 Z58.20000 E1.74529 F2400.00000
G1 X115.58000 Y129.34200 Z58.20000 E0.18582 F2400.00000
G1 X128.10699 Y129.55400 Z58.20000 E0.41345 F2400.00000
G1 X127.33526 Y130.30005 Z58.20000 E0.03542 F2400.00000
G1 X126.46595 Y181.66228 Z58.20000 E1.69520 F2400.00000
G1 X109.82674 Y181.38094 Z58.20000 E0.54917 F2400.00000
G1 X110.69604 Y130.01869 Z58.20000 E1.69520 F2400.00000
G1 X115.56718 Y130.10089 Z58.20000 E0.16077 F2400.00000
G1 X127.33526 Y130.30005 Z58.20000 E0.38840 F2400.00000
G1 X127.72113 Y129.92702 Z58.20000 E0.01771 F2400.00000
G1 X126.83897 Y182.04814 Z58.20000 E1.72024 F2400.00000
G1 X109.44087 Y181.75397 Z58.20000 E0.57422 F2400.00000
G1 X110.32302 Y129.63284 Z58.20000 E1.72024 F2400.00000
G1 X115.57359 Y129.72144 Z58.20000 E0.17329 F2400.00000
G1 X127.72113 Y129.92702 Z58.20000 E0.40093 F2400.00000
G1 X128.10699 Y129.55400 Z58.20000 E0.01771 F2400.00000
G1 X128.06114 Y132.26306 Z58.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 311
G0 X128.10699 Y129.55400 Z58.60000 F20000.00000
G0 X131.14200 Y129.60600 Z58.60000 F20000.00000
G0 X131.14200 Y129.60600 Z58.40000 F20000.00000
G0 X131.14200 Y129.60600 Z58.20000 F20000.00000
; Layers: 312
G0 X131.14200 Y129.60600 Z58.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.74001 Y129.61600 Z58.20000 E0.01974 F2400.00000
G1 X147.42999 Y129.88100 Z58.20000 E0.51784 F2400.00000
G1 X146.53500 Y182.76100 Z58.20000 E1.74529 F2400.00000
G1 X130.24699 Y182.48500 Z58.20000 E0.53758 F2400.00000
G1 X131.14200 Y129.60600 Z58.20000 E1.74526 F2400.00000
G1 X131.88805 Y130.37761 Z58.20000 E0.03542 F2400.00000
G1 X146.65826 Y130.62707 Z58.20000 E0.48749 F2400.00000
G1 X145.78896 Y181.98925 Z58.20000 E1.69519 F2400.00000
G1 X131.01873 Y181.73897 Z58.20000 E0.48749 F2400.00000
G1 X131.88805 Y130.37761 Z58.20000 E1.69517 F2400.00000
G1 X131.51502 Y129.99179 Z58.20000 E0.01771 F2400.00000
G1 X131.73363 Y129.99544 Z58.20000 E0.00722 F2400.00000
G1 X147.04412 Y130.25403 Z58.20000 E0.50532 F2400.00000
G1 X146.16198 Y182.37513 Z58.20000 E1.72024 F2400.00000
G1 X130.63286 Y182.11198 Z58.20000 E0.51253 F2400.00000
G1 X131.51502 Y129.99179 Z58.20000 E1.72021 F2400.00000
G1 X131.14200 Y129.60600 Z58.20000 E0.01771 F2400.00000
G1 X131.24400 Y129.60800 Z58.20000 E0.00330 F2400.00000
; Layers: 313
G0 X131.24400 Y129.60800 Z58.40000 F2400.00000
G1 X131.91800 Y129.61900 Z58.40000 E0.02224 F2400.00000
G1 X147.53500 Y129.88300 Z58.40000 E0.51543 F2400.00000
G1 X146.64000 Y182.76300 Z58.40000 E1.74529 F2400.00000
G1 X130.34900 Y182.48700 Z58.40000 E0.53768 F2400.00000
G1 X131.24400 Y129.60800 Z58.40000 E1.74526 F2400.00000
G1 X131.99006 Y130.37933 Z58.40000 E0.03541 F2400.00000
G1 X146.76327 Y130.62906 Z58.40000 E0.48759 F2400.00000
G1 X145.89395 Y181.99125 Z58.40000 E1.69520 F2400.00000
G1 X131.12073 Y181.74097 Z58.40000 E0.48759 F2400.00000
G1 X131.99006 Y130.37933 Z58.40000 E1.69518 F2400.00000
G1 X131.61703 Y129.99364 Z58.40000 E0.01771 F2400.00000
G1 X131.91170 Y129.99845 Z58.40000 E0.00973 F2400.00000
G1 X147.14914 Y130.25603 Z58.40000 E0.50291 F2400.00000
G1 X146.26698 Y182.37713 Z58.40000 E1.72024 F2400.00000
G1 X130.73487 Y182.11398 Z58.40000 E0.51263 F2400.00000
G1 X131.61703 Y129.99364 Z58.40000 E1.72022 F2400.00000
G1 X131.24400 Y129.60800 Z58.40000 E0.01771 F2400.00000
G1 X131.91800 Y129.61900 Z58.40000 E-0.18908 F2400.00000
G1 X133.95307 Y129.65340 Z58.40000 E-0.57092 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 314
G0 X131.24400 Y129.60800 Z58.80000 F20000.00000
G0 X128.00500 Y129.55299 Z58.80000 F20000.00000
G0 X128.00500 Y129.55299 Z58.60000 F20000.00000
G0 X128.00500 Y129.55299 Z58.40000 F20000.00000
; Layers: 315
G0 X128.00500 Y129.55299 Z58.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.11000 Y182.43201 Z58.40000 E1.74526 F2400.00000
G1 X108.94900 Y182.12500 Z58.40000 E0.59940 F2400.00000
G1 X109.84400 Y129.24500 Z58.40000 E1.74529 F2400.00000
G1 X115.53700 Y129.34200 Z58.40000 E0.18790 F2400.00000
G1 X128.00500 Y129.55299 Z58.40000 E0.41150 F2400.00000
G1 X127.23327 Y130.29904 Z58.40000 E0.03542 F2400.00000
G1 X126.36395 Y181.66029 Z58.40000 E1.69516 F2400.00000
G1 X109.72073 Y181.37894 Z58.40000 E0.54930 F2400.00000
G1 X110.59005 Y130.01682 Z58.40000 E1.69519 F2400.00000
G1 X115.52412 Y130.10089 Z58.40000 E0.16285 F2400.00000
G1 X127.23327 Y130.29904 Z58.40000 E0.38646 F2400.00000
G1 X127.61914 Y129.92602 Z58.40000 E0.01771 F2400.00000
G1 X126.73698 Y182.04615 Z58.40000 E1.72021 F2400.00000
G1 X109.33487 Y181.75197 Z58.40000 E0.57435 F2400.00000
G1 X110.21702 Y129.63091 Z58.40000 E1.72024 F2400.00000
G1 X115.53056 Y129.72144 Z58.40000 E0.17537 F2400.00000
G1 X127.61914 Y129.92602 Z58.40000 E0.39898 F2400.00000
G1 X128.00500 Y129.55299 Z58.40000 E0.01771 F2400.00000
G1 X127.90200 Y129.55099 Z58.40000 E0.00333 F2400.00000
; Layers: 316
G0 X127.90200 Y129.55099 Z58.60000 F2400.00000
G1 X127.00700 Y182.43100 Z58.60000 E1.74529 F2400.00000
G1 X108.84400 Y182.12300 Z58.60000 E0.59947 F2400.00000
G1 X109.73800 Y129.24400 Z58.60000 E1.74526 F2400.00000
G1 X115.49300 Y129.34100 Z58.60000 E0.18994 F2400.00000
G1 X127.90200 Y129.55099 Z58.60000 E0.40956 F2400.00000
G1 X127.13026 Y130.29704 Z58.60000 E0.03542 F2400.00000
G1 X126.26096 Y181.65924 Z58.60000 E1.69520 F2400.00000
G1 X109.61572 Y181.37698 Z58.60000 E0.54937 F2400.00000
G1 X110.48406 Y130.01569 Z58.60000 E1.69516 F2400.00000
G1 X115.48018 Y130.09990 Z58.60000 E0.16490 F2400.00000
G1 X127.13026 Y130.29704 Z58.60000 E0.38451 F2400.00000
G1 X127.51613 Y129.92402 Z58.60000 E0.01771 F2400.00000
G1 X126.63398 Y182.04512 Z58.60000 E1.72024 F2400.00000
G1 X109.22986 Y181.74999 Z58.60000 E0.57442 F2400.00000
G1 X110.11103 Y129.62984 Z58.60000 E1.72021 F2400.00000
G1 X115.48659 Y129.72045 Z58.60000 E0.17742 F2400.00000
G1 X127.51613 Y129.92402 Z58.60000 E0.39703 F2400.00000
G1 X127.90200 Y129.55099 Z58.60000 E0.01771 F2400.00000
G1 X127.85615 Y132.26005 Z58.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 317
G0 X127.90200 Y129.55099 Z59.00000 F20000.00000
G0 X131.34500 Y129.60899 Z59.00000 F20000.00000
G0 X131.34500 Y129.60899 Z58.80000 F20000.00000
G0 X131.34500 Y129.60899 Z58.60000 F20000.00000
; Layers: 318
G0 X131.34500 Y129.60899 Z58.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.09500 Y129.62199 Z58.60000 E0.02475 F2400.00000
G1 X147.64000 Y129.88499 Z58.60000 E0.51306 F2400.00000
G1 X146.74500 Y182.76500 Z58.60000 E1.74529 F2400.00000
G1 X130.45100 Y182.48900 Z58.60000 E0.53778 F2400.00000
G1 X131.34500 Y129.60899 Z58.60000 E1.74529 F2400.00000
G1 X132.09106 Y130.38104 Z58.60000 E0.03543 F2400.00000
G1 X146.86826 Y130.63105 Z58.60000 E0.48772 F2400.00000
G1 X145.99895 Y181.99325 Z58.60000 E1.69520 F2400.00000
G1 X131.22273 Y181.74296 Z58.60000 E0.48769 F2400.00000
G1 X132.09106 Y130.38104 Z58.60000 E1.69519 F2400.00000
G1 X131.71803 Y129.99502 Z58.60000 E0.01771 F2400.00000
G1 X132.08850 Y130.00144 Z58.60000 E0.01223 F2400.00000
G1 X147.25413 Y130.25802 Z58.60000 E0.50054 F2400.00000
G1 X146.37197 Y182.37913 Z58.60000 E1.72024 F2400.00000
G1 X130.83686 Y182.11598 Z58.60000 E0.51273 F2400.00000
G1 X131.71803 Y129.99502 Z58.60000 E1.72024 F2400.00000
G1 X131.34500 Y129.60899 Z58.60000 E0.01771 F2400.00000
G1 X131.44701 Y129.61099 Z58.60000 E0.00330 F2400.00000
; Layers: 319
G0 X131.44701 Y129.61099 Z58.80000 F2400.00000
G1 X132.27299 Y129.62500 Z58.80000 E0.02726 F2400.00000
G1 X147.74400 Y129.88699 Z58.80000 E0.51062 F2400.00000
G1 X146.84900 Y182.76601 Z58.80000 E1.74526 F2400.00000
G1 X130.55200 Y182.49100 Z58.80000 E0.53788 F2400.00000
G1 X131.44701 Y129.61099 Z58.80000 E1.74529 F2400.00000
G1 X132.19305 Y130.38275 Z58.80000 E0.03542 F2400.00000
G1 X132.26013 Y130.38389 Z58.80000 E0.00221 F2400.00000
G1 X146.97227 Y130.63303 Z58.80000 E0.48557 F2400.00000
G1 X146.10295 Y181.99431 Z58.80000 E1.69516 F2400.00000
G1 X131.32374 Y181.74491 Z58.80000 E0.48778 F2400.00000
G1 X132.19305 Y130.38275 Z58.80000 E1.69519 F2400.00000
G1 X131.82003 Y129.99687 Z58.80000 E0.01771 F2400.00000
G1 X132.26656 Y130.00445 Z58.80000 E0.01474 F2400.00000
G1 X147.35814 Y130.26001 Z58.80000 E0.49809 F2400.00000
G1 X146.47598 Y182.38016 Z58.80000 E1.72021 F2400.00000
G1 X130.93787 Y182.11795 Z58.80000 E0.51283 F2400.00000
G1 X131.82003 Y129.99687 Z58.80000 E1.72024 F2400.00000
G1 X131.44701 Y129.61099 Z58.80000 E0.01771 F2400.00000
G1 X132.27299 Y129.62500 Z58.80000 E-0.23172 F2400.00000
G1 X134.15606 Y129.65689 Z58.80000 E-0.52828 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 320
G0 X131.44701 Y129.61099 Z59.20000 F20000.00000
G0 X127.80000 Y129.54900 Z59.20000 F20000.00000
G0 X127.80000 Y129.54900 Z59.00000 F20000.00000
G0 X127.80000 Y129.54900 Z58.80000 F20000.00000
; Layers: 321
G0 X127.80000 Y129.54900 Z58.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.90500 Y182.42900 Z58.80000 E1.74529 F2400.00000
G1 X108.73800 Y182.12100 Z58.80000 E0.59960 F2400.00000
G1 X109.63300 Y129.24200 Z58.80000 E1.74526 F2400.00000
G1 X115.45000 Y129.34000 Z58.80000 E0.19199 F2400.00000
G1 X127.80000 Y129.54900 Z58.80000 E0.40761 F2400.00000
G1 X127.02827 Y130.29504 Z58.80000 E0.03542 F2400.00000
G1 X126.15895 Y181.65724 Z58.80000 E1.69520 F2400.00000
G1 X109.50973 Y181.37498 Z58.80000 E0.54950 F2400.00000
G1 X110.37905 Y130.01368 Z58.80000 E1.69517 F2400.00000
G1 X115.43718 Y130.09889 Z58.80000 E0.16694 F2400.00000
G1 X127.02827 Y130.29504 Z58.80000 E0.38256 F2400.00000
G1 X127.41414 Y129.92202 Z58.80000 E0.01771 F2400.00000
G1 X126.53198 Y182.04312 Z58.80000 E1.72024 F2400.00000
G1 X109.12387 Y181.74799 Z58.80000 E0.57455 F2400.00000
G1 X110.00603 Y129.62784 Z58.80000 E1.72021 F2400.00000
G1 X115.44359 Y129.71944 Z58.80000 E0.17947 F2400.00000
G1 X127.41414 Y129.92202 Z58.80000 E0.39508 F2400.00000
G1 X127.80000 Y129.54900 Z58.80000 E0.01771 F2400.00000
G1 X127.69800 Y129.54800 Z58.80000 E0.00330 F2400.00000
; Layers: 322
G0 X127.69800 Y129.54800 Z59.00000 F2400.00000
G1 X126.80300 Y182.42700 Z59.00000 E1.74526 F2400.00000
G1 X108.63200 Y182.12000 Z59.00000 E0.59973 F2400.00000
G1 X109.52700 Y129.24001 Z59.00000 E1.74529 F2400.00000
G1 X115.40700 Y129.34000 Z59.00000 E0.19407 F2400.00000
G1 X127.69800 Y129.54800 Z59.00000 E0.40566 F2400.00000
G1 X126.92626 Y130.29405 Z59.00000 E0.03542 F2400.00000
G1 X126.05695 Y181.65529 Z59.00000 E1.69516 F2400.00000
G1 X109.40374 Y181.37393 Z59.00000 E0.54963 F2400.00000
G1 X110.27305 Y130.01180 Z59.00000 E1.69519 F2400.00000
G1 X115.39412 Y130.09889 Z59.00000 E0.16902 F2400.00000
G1 X126.92626 Y130.29405 Z59.00000 E0.38062 F2400.00000
G1 X127.31213 Y129.92103 Z59.00000 E0.01771 F2400.00000
G1 X126.42998 Y182.04115 Z59.00000 E1.72021 F2400.00000
G1 X109.01787 Y181.74696 Z59.00000 E0.57468 F2400.00000
G1 X109.90002 Y129.62590 Z59.00000 E1.72024 F2400.00000
G1 X115.40056 Y129.71944 Z59.00000 E0.18154 F2400.00000
G1 X127.31213 Y129.92103 Z59.00000 E0.39314 F2400.00000
G1 X127.69800 Y129.54800 Z59.00000 E0.01771 F2400.00000
G1 X127.65215 Y132.25706 Z59.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 323
G0 X127.69800 Y129.54800 Z59.40000 F20000.00000
G0 X131.54900 Y129.61301 Z59.40000 F20000.00000
G0 X131.54900 Y129.61301 Z59.20000 F20000.00000
G0 X131.54900 Y129.61301 Z59.00000 F20000.00000
; Layers: 324
G0 X131.54900 Y129.61301 Z59.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.45100 Y129.62801 Z59.00000 E0.02977 F2400.00000
G1 X147.84900 Y129.88901 Z59.00000 E0.50821 F2400.00000
G1 X146.95399 Y182.76801 Z59.00000 E1.74526 F2400.00000
G1 X130.65401 Y182.49200 Z59.00000 E0.53798 F2400.00000
G1 X131.54900 Y129.61301 Z59.00000 E1.74526 F2400.00000
G1 X132.29505 Y130.38452 Z59.00000 E0.03542 F2400.00000
G1 X132.43826 Y130.38690 Z59.00000 E0.00473 F2400.00000
G1 X147.07726 Y130.63504 Z59.00000 E0.48316 F2400.00000
G1 X146.20795 Y181.99626 Z59.00000 E1.69516 F2400.00000
G1 X131.42574 Y181.74596 Z59.00000 E0.48788 F2400.00000
G1 X132.29505 Y130.38452 Z59.00000 E1.69517 F2400.00000
G1 X131.92202 Y129.99876 Z59.00000 E0.01771 F2400.00000
G1 X132.44463 Y130.00745 Z59.00000 E0.01725 F2400.00000
G1 X147.46313 Y130.26202 Z59.00000 E0.49568 F2400.00000
G1 X146.58097 Y182.38213 Z59.00000 E1.72021 F2400.00000
G1 X131.03987 Y182.11898 Z59.00000 E0.51293 F2400.00000
G1 X131.92202 Y129.99876 Z59.00000 E1.72021 F2400.00000
G1 X131.54900 Y129.61301 Z59.00000 E0.01771 F2400.00000
G1 X131.65100 Y129.61400 Z59.00000 E0.00330 F2400.00000
; Layers: 325
G0 X131.65100 Y129.61400 Z59.20000 F2400.00000
G1 X132.62801 Y129.63100 Z59.20000 E0.03225 F2400.00000
G1 X147.95300 Y129.89000 Z59.20000 E0.50580 F2400.00000
G1 X147.05901 Y182.77000 Z59.20000 E1.74529 F2400.00000
G1 X130.75600 Y182.49400 Z59.20000 E0.53808 F2400.00000
G1 X131.65100 Y129.61400 Z59.20000 E1.74529 F2400.00000
G1 X132.39704 Y130.38609 Z59.20000 E0.03543 F2400.00000
G1 X132.61499 Y130.38989 Z59.20000 E0.00719 F2400.00000
G1 X147.18128 Y130.63607 Z59.20000 E0.48076 F2400.00000
G1 X146.31294 Y181.99827 Z59.20000 E1.69519 F2400.00000
G1 X131.52773 Y181.74796 Z59.20000 E0.48798 F2400.00000
G1 X132.39704 Y130.38609 Z59.20000 E1.69518 F2400.00000
G1 X132.02402 Y130.00005 Z59.20000 E0.01772 F2400.00000
G1 X132.62150 Y130.01044 Z59.20000 E0.01972 F2400.00000
G1 X147.56714 Y130.26303 Z59.20000 E0.49328 F2400.00000
G1 X146.68598 Y182.38413 Z59.20000 E1.72024 F2400.00000
G1 X131.14186 Y182.12098 Z59.20000 E0.51303 F2400.00000
G1 X132.02402 Y130.00005 Z59.20000 E1.72024 F2400.00000
G1 X131.65100 Y129.61400 Z59.20000 E0.01772 F2400.00000
G1 X132.62801 Y129.63100 Z59.20000 E-0.27409 F2400.00000
G1 X134.36005 Y129.66027 Z59.20000 E-0.48591 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 326
G0 X131.65100 Y129.61400 Z59.60000 F20000.00000
G0 X127.59600 Y129.54601 Z59.60000 F20000.00000
G0 X127.59600 Y129.54601 Z59.40000 F20000.00000
G0 X127.59600 Y129.54601 Z59.20000 F20000.00000
; Layers: 327
G0 X127.59600 Y129.54601 Z59.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.70100 Y182.42500 Z59.20000 E1.74526 F2400.00000
G1 X108.52600 Y182.11800 Z59.20000 E0.59986 F2400.00000
G1 X109.42100 Y129.23801 Z59.20000 E1.74529 F2400.00000
G1 X115.36300 Y129.33900 Z59.20000 E0.19611 F2400.00000
G1 X127.59600 Y129.54601 Z59.20000 E0.40375 F2400.00000
G1 X126.82426 Y130.29205 Z59.20000 E0.03542 F2400.00000
G1 X125.95495 Y181.65329 Z59.20000 E1.69516 F2400.00000
G1 X109.29774 Y181.37192 Z59.20000 E0.54977 F2400.00000
G1 X110.16704 Y130.00980 Z59.20000 E1.69519 F2400.00000
G1 X115.35013 Y130.09790 Z59.20000 E0.17107 F2400.00000
G1 X126.82426 Y130.29205 Z59.20000 E0.37870 F2400.00000
G1 X127.21013 Y129.91903 Z59.20000 E0.01771 F2400.00000
G1 X126.32797 Y182.03915 Z59.20000 E1.72021 F2400.00000
G1 X108.91187 Y181.74496 Z59.20000 E0.57481 F2400.00000
G1 X109.79402 Y129.62390 Z59.20000 E1.72024 F2400.00000
G1 X115.35656 Y129.71845 Z59.20000 E0.18359 F2400.00000
G1 X127.21013 Y129.91903 Z59.20000 E0.39122 F2400.00000
G1 X127.59600 Y129.54601 Z59.20000 E0.01771 F2400.00000
G1 X127.49400 Y129.54401 Z59.20000 E0.00330 F2400.00000
; Layers: 328
G0 X127.49400 Y129.54401 Z59.40000 F2400.00000
G1 X126.59900 Y182.42400 Z59.40000 E1.74529 F2400.00000
G1 X108.42000 Y182.11600 Z59.40000 E0.59999 F2400.00000
G1 X109.31500 Y129.23599 Z59.40000 E1.74529 F2400.00000
G1 X115.32000 Y129.33800 Z59.40000 E0.19819 F2400.00000
G1 X127.49400 Y129.54401 Z59.40000 E0.40180 F2400.00000
G1 X126.72227 Y130.29006 Z59.40000 E0.03542 F2400.00000
G1 X125.85295 Y181.65225 Z59.40000 E1.69520 F2400.00000
G1 X109.19173 Y181.36996 Z59.40000 E0.54990 F2400.00000
G1 X110.06105 Y130.00777 Z59.40000 E1.69519 F2400.00000
G1 X115.30713 Y130.09689 Z59.40000 E0.17315 F2400.00000
G1 X126.72227 Y130.29006 Z59.40000 E0.37675 F2400.00000
G1 X127.10814 Y129.91703 Z59.40000 E0.01771 F2400.00000
G1 X126.22598 Y182.03812 Z59.40000 E1.72024 F2400.00000
G1 X108.80587 Y181.74298 Z59.40000 E0.57495 F2400.00000
G1 X109.68803 Y129.62188 Z59.40000 E1.72024 F2400.00000
G1 X115.31357 Y129.71744 Z59.40000 E0.18567 F2400.00000
G1 X127.10814 Y129.91703 Z59.40000 E0.38928 F2400.00000
G1 X127.49400 Y129.54401 Z59.40000 E0.01771 F2400.00000
G1 X127.44815 Y132.25307 Z59.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 329
G0 X127.49400 Y129.54401 Z59.80000 F20000.00000
G0 X131.75301 Y129.61600 Z59.80000 F20000.00000
G0 X131.75301 Y129.61600 Z59.60000 F20000.00000
G0 X131.75301 Y129.61600 Z59.40000 F20000.00000
; Layers: 330
G0 X131.75301 Y129.61600 Z59.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.80600 Y129.63400 Z59.40000 E0.03475 F2400.00000
G1 X148.05800 Y129.89200 Z59.40000 E0.50339 F2400.00000
G1 X147.16299 Y182.77200 Z59.40000 E1.74529 F2400.00000
G1 X130.85800 Y182.49600 Z59.40000 E0.53814 F2400.00000
G1 X131.75301 Y129.61600 Z59.40000 E1.74529 F2400.00000
G1 X132.49905 Y130.38787 Z59.40000 E0.03542 F2400.00000
G1 X132.79309 Y130.39289 Z59.40000 E0.00970 F2400.00000
G1 X147.28626 Y130.63805 Z59.40000 E0.47834 F2400.00000
G1 X146.41695 Y182.00027 Z59.40000 E1.69520 F2400.00000
G1 X131.62974 Y181.74996 Z59.40000 E0.48805 F2400.00000
G1 X132.49905 Y130.38787 Z59.40000 E1.69519 F2400.00000
G1 X132.12603 Y130.00193 Z59.40000 E0.01771 F2400.00000
G1 X132.79955 Y130.01345 Z59.40000 E0.02223 F2400.00000
G1 X147.67213 Y130.26503 Z59.40000 E0.49087 F2400.00000
G1 X146.78997 Y182.38613 Z59.40000 E1.72024 F2400.00000
G1 X131.24387 Y182.12298 Z59.40000 E0.51309 F2400.00000
G1 X132.12603 Y130.00193 Z59.40000 E1.72024 F2400.00000
G1 X131.75301 Y129.61600 Z59.40000 E0.01771 F2400.00000
G1 X131.85400 Y129.61800 Z59.40000 E0.00327 F2400.00000
; Layers: 331
G0 X131.85400 Y129.61800 Z59.60000 F2400.00000
G1 X132.98399 Y129.63699 Z59.60000 E0.03729 F2400.00000
G1 X148.16299 Y129.89400 Z59.60000 E0.50098 F2400.00000
G1 X147.26801 Y182.77299 Z59.60000 E1.74526 F2400.00000
G1 X130.95900 Y182.49699 Z59.60000 E0.53827 F2400.00000
G1 X131.85400 Y129.61800 Z59.60000 E1.74526 F2400.00000
G1 X132.60005 Y130.38965 Z59.60000 E0.03542 F2400.00000
G1 X132.97119 Y130.39589 Z59.60000 E0.01225 F2400.00000
G1 X147.39126 Y130.64004 Z59.60000 E0.47593 F2400.00000
G1 X146.52196 Y182.00126 Z59.60000 E1.69516 F2400.00000
G1 X131.73074 Y181.75095 Z59.60000 E0.48818 F2400.00000
G1 X132.60005 Y130.38965 Z59.60000 E1.69517 F2400.00000
G1 X132.22703 Y130.00382 Z59.60000 E0.01771 F2400.00000
G1 X132.97759 Y130.01644 Z59.60000 E0.02477 F2400.00000
G1 X147.77713 Y130.26702 Z59.60000 E0.48845 F2400.00000
G1 X146.89498 Y182.38713 Z59.60000 E1.72021 F2400.00000
G1 X131.34487 Y182.12397 Z59.60000 E0.51323 F2400.00000
G1 X132.22703 Y130.00382 Z59.60000 E1.72021 F2400.00000
G1 X131.85400 Y129.61800 Z59.60000 E0.01771 F2400.00000
G1 X132.98399 Y129.63699 Z59.60000 E-0.31701 F2400.00000
G1 X134.56307 Y129.66373 Z59.60000 E-0.44299 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 332
G0 X131.85400 Y129.61800 Z60.00000 F20000.00000
G0 X127.39200 Y129.54201 Z60.00000 F20000.00000
G0 X127.39200 Y129.54201 Z59.80000 F20000.00000
G0 X127.39200 Y129.54201 Z59.60000 F20000.00000
; Layers: 333
G0 X127.39200 Y129.54201 Z59.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.49700 Y182.42200 Z59.60000 E1.74529 F2400.00000
G1 X108.31500 Y182.11400 Z59.60000 E0.60009 F2400.00000
G1 X109.21000 Y129.23500 Z59.60000 E1.74526 F2400.00000
G1 X115.27600 Y129.33701 Z59.60000 E0.20021 F2400.00000
G1 X127.39200 Y129.54201 Z59.60000 E0.39989 F2400.00000
G1 X126.62026 Y130.28806 Z59.60000 E0.03542 F2400.00000
G1 X125.75095 Y181.65025 Z59.60000 E1.69520 F2400.00000
G1 X109.08674 Y181.36796 Z59.60000 E0.55000 F2400.00000
G1 X109.95605 Y130.00665 Z59.60000 E1.69517 F2400.00000
G1 X115.26320 Y130.09590 Z59.60000 E0.17516 F2400.00000
G1 X126.62026 Y130.28806 Z59.60000 E0.37484 F2400.00000
G1 X127.00613 Y129.91503 Z59.60000 E0.01771 F2400.00000
G1 X126.12398 Y182.03612 Z59.60000 E1.72024 F2400.00000
G1 X108.70087 Y181.74098 Z59.60000 E0.57505 F2400.00000
G1 X109.58302 Y129.62083 Z59.60000 E1.72021 F2400.00000
G1 X115.26960 Y129.71645 Z59.60000 E0.18768 F2400.00000
G1 X127.00613 Y129.91503 Z59.60000 E0.38736 F2400.00000
G1 X127.39200 Y129.54201 Z59.60000 E0.01771 F2400.00000
G1 X127.29000 Y129.54100 Z59.60000 E0.00330 F2400.00000
; Layers: 334
G0 X127.29000 Y129.54100 Z59.80000 F2400.00000
G1 X126.39500 Y182.42000 Z59.80000 E1.74526 F2400.00000
G1 X108.20900 Y182.11200 Z59.80000 E0.60022 F2400.00000
G1 X109.10400 Y129.23300 Z59.80000 E1.74526 F2400.00000
G1 X115.23300 Y129.33701 Z59.80000 E0.20229 F2400.00000
G1 X127.29000 Y129.54100 Z59.80000 E0.39794 F2400.00000
G1 X126.51826 Y130.28705 Z59.80000 E0.03542 F2400.00000
G1 X125.64895 Y181.64825 Z59.80000 E1.69516 F2400.00000
G1 X108.98074 Y181.36596 Z59.80000 E0.55013 F2400.00000
G1 X109.85004 Y130.00477 Z59.80000 E1.69516 F2400.00000
G1 X115.22014 Y130.09590 Z59.80000 E0.17724 F2400.00000
G1 X126.51826 Y130.28705 Z59.80000 E0.37289 F2400.00000
G1 X126.90413 Y129.91403 Z59.80000 E0.01771 F2400.00000
G1 X126.02197 Y182.03413 Z59.80000 E1.72021 F2400.00000
G1 X108.59487 Y181.73898 Z59.80000 E0.57518 F2400.00000
G1 X109.47702 Y129.61889 Z59.80000 E1.72021 F2400.00000
G1 X115.22657 Y129.71645 Z59.80000 E0.18976 F2400.00000
G1 X126.90413 Y129.91403 Z59.80000 E0.38541 F2400.00000
G1 X127.29000 Y129.54100 Z59.80000 E0.01771 F2400.00000
G1 X127.24415 Y132.25006 Z59.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 335
G0 X127.29000 Y129.54100 Z60.20000 F20000.00000
G0 X131.95599 Y129.62000 Z60.20000 F20000.00000
G0 X131.95599 Y129.62000 Z60.00000 F20000.00000
G0 X131.95599 Y129.62000 Z59.80000 F20000.00000
; Layers: 336
G0 X131.95599 Y129.62000 Z59.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.16100 Y129.64000 Z59.80000 E0.03977 F2400.00000
G1 X148.26700 Y129.89600 Z59.80000 E0.49857 F2400.00000
G1 X147.37199 Y182.77499 Z59.80000 E1.74526 F2400.00000
G1 X131.06100 Y182.49899 Z59.80000 E0.53834 F2400.00000
G1 X131.95599 Y129.62000 Z59.80000 E1.74526 F2400.00000
G1 X132.70204 Y130.39148 Z59.80000 E0.03542 F2400.00000
G1 X133.14827 Y130.39889 Z59.80000 E0.01473 F2400.00000
G1 X147.49526 Y130.64203 Z59.80000 E0.47352 F2400.00000
G1 X146.62595 Y182.00326 Z59.80000 E1.69516 F2400.00000
G1 X131.83274 Y181.75294 Z59.80000 E0.48825 F2400.00000
G1 X132.70204 Y130.39148 Z59.80000 E1.69517 F2400.00000
G1 X132.32902 Y130.00574 Z59.80000 E0.01771 F2400.00000
G1 X133.15463 Y130.01945 Z59.80000 E0.02725 F2400.00000
G1 X147.88113 Y130.26901 Z59.80000 E0.48604 F2400.00000
G1 X146.99897 Y182.38913 Z59.80000 E1.72021 F2400.00000
G1 X131.44687 Y182.12597 Z59.80000 E0.51329 F2400.00000
G1 X132.32902 Y130.00574 Z59.80000 E1.72021 F2400.00000
G1 X131.95599 Y129.62000 Z59.80000 E0.01771 F2400.00000
G1 X132.05800 Y129.62100 Z59.80000 E0.00330 F2400.00000
; Layers: 337
G0 X132.05800 Y129.62100 Z60.00000 F2400.00000
G1 X133.33900 Y129.64301 Z60.00000 E0.04228 F2400.00000
G1 X148.37199 Y129.89700 Z60.00000 E0.49616 F2400.00000
G1 X147.47701 Y182.77699 Z60.00000 E1.74529 F2400.00000
G1 X131.16299 Y182.50101 Z60.00000 E0.53844 F2400.00000
G1 X132.05800 Y129.62100 Z60.00000 E1.74529 F2400.00000
G1 X132.80404 Y130.39293 Z60.00000 E0.03543 F2400.00000
G1 X133.32608 Y130.40190 Z60.00000 E0.01723 F2400.00000
G1 X147.60026 Y130.64307 Z60.00000 E0.47112 F2400.00000
G1 X146.73096 Y182.00526 Z60.00000 E1.69520 F2400.00000
G1 X131.93473 Y181.75495 Z60.00000 E0.48835 F2400.00000
G1 X132.80404 Y130.39293 Z60.00000 E1.69519 F2400.00000
G1 X132.43102 Y130.00697 Z60.00000 E0.01771 F2400.00000
G1 X133.33254 Y130.02245 Z60.00000 E0.02975 F2400.00000
G1 X147.98613 Y130.27004 Z60.00000 E0.48364 F2400.00000
G1 X147.10398 Y182.39113 Z60.00000 E1.72024 F2400.00000
G1 X131.54886 Y182.12798 Z60.00000 E0.51339 F2400.00000
G1 X132.43102 Y130.00697 Z60.00000 E1.72024 F2400.00000
G1 X132.05800 Y129.62100 Z60.00000 E0.01771 F2400.00000
G1 X133.33900 Y129.64301 Z60.00000 E-0.35938 F2400.00000
G1 X134.76705 Y129.66713 Z60.00000 E-0.40062 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 338
G0 X132.05800 Y129.62100 Z60.40000 F20000.00000
G0 X127.18800 Y129.53900 Z60.40000 F20000.00000
G0 X127.18800 Y129.53900 Z60.20000 F20000.00000
G0 X127.18800 Y129.53900 Z60.00000 F20000.00000
; Layers: 339
G0 X127.18800 Y129.53900 Z60.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.29300 Y182.41800 Z60.00000 E1.74526 F2400.00000
G1 X108.10300 Y182.11099 Z60.00000 E0.60036 F2400.00000
G1 X108.99800 Y129.23100 Z60.00000 E1.74529 F2400.00000
G1 X115.19000 Y129.33600 Z60.00000 E0.20437 F2400.00000
G1 X127.18800 Y129.53900 Z60.00000 E0.39599 F2400.00000
G1 X126.41627 Y130.28505 Z60.00000 E0.03542 F2400.00000
G1 X125.54695 Y181.64630 Z60.00000 E1.69516 F2400.00000
G1 X108.87473 Y181.36491 Z60.00000 E0.55026 F2400.00000
G1 X109.74405 Y130.00276 Z60.00000 E1.69519 F2400.00000
G1 X115.17715 Y130.09489 Z60.00000 E0.17932 F2400.00000
G1 X126.41627 Y130.28505 Z60.00000 E0.37094 F2400.00000
G1 X126.80214 Y129.91203 Z60.00000 E0.01771 F2400.00000
G1 X125.91998 Y182.03215 Z60.00000 E1.72021 F2400.00000
G1 X108.48886 Y181.73795 Z60.00000 E0.57531 F2400.00000
G1 X109.37102 Y129.61688 Z60.00000 E1.72024 F2400.00000
G1 X115.18358 Y129.71544 Z60.00000 E0.19184 F2400.00000
G1 X126.80214 Y129.91203 Z60.00000 E0.38347 F2400.00000
G1 X127.18800 Y129.53900 Z60.00000 E0.01771 F2400.00000
G1 X127.08500 Y129.53700 Z60.00000 E0.00333 F2400.00000
; Layers: 340
G0 X127.08500 Y129.53700 Z60.20000 F2400.00000
G1 X126.19000 Y182.41701 Z60.20000 E1.74529 F2400.00000
G1 X107.99700 Y182.10899 Z60.20000 E0.60046 F2400.00000
G1 X108.89200 Y129.22900 Z60.20000 E1.74529 F2400.00000
G1 X115.14600 Y129.33501 Z60.20000 E0.20641 F2400.00000
G1 X127.08500 Y129.53700 Z60.20000 E0.39404 F2400.00000
G1 X126.31326 Y130.28305 Z60.20000 E0.03542 F2400.00000
G1 X125.44396 Y181.64527 Z60.20000 E1.69520 F2400.00000
G1 X108.76874 Y181.36295 Z60.20000 E0.55036 F2400.00000
G1 X109.63805 Y130.00076 Z60.20000 E1.69520 F2400.00000
G1 X115.13315 Y130.09390 Z60.20000 E0.18136 F2400.00000
G1 X126.31326 Y130.28305 Z60.20000 E0.36900 F2400.00000
G1 X126.69913 Y129.91003 Z60.20000 E0.01771 F2400.00000
G1 X125.81698 Y182.03114 Z60.20000 E1.72024 F2400.00000
G1 X108.38287 Y181.73597 Z60.20000 E0.57541 F2400.00000
G1 X109.26502 Y129.61488 Z60.20000 E1.72024 F2400.00000
G1 X115.13958 Y129.71445 Z60.20000 E0.19389 F2400.00000
G1 X126.69913 Y129.91003 Z60.20000 E0.38152 F2400.00000
G1 X127.08500 Y129.53700 Z60.20000 E0.01771 F2400.00000
G1 X127.03915 Y132.24606 Z60.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 341
G0 X127.08500 Y129.53700 Z60.60000 F20000.00000
G0 X132.16000 Y129.62300 Z60.60000 F20000.00000
G0 X132.16000 Y129.62300 Z60.40000 F20000.00000
G0 X132.16000 Y129.62300 Z60.20000 F20000.00000
; Layers: 342
G0 X132.16000 Y129.62300 Z60.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.51700 Y129.64600 Z60.20000 E0.04479 F2400.00000
G1 X148.47600 Y129.89900 Z60.20000 E0.49372 F2400.00000
G1 X147.58200 Y182.77901 Z60.20000 E1.74529 F2400.00000
G1 X131.26500 Y182.50301 Z60.20000 E0.53854 F2400.00000
G1 X132.16000 Y129.62300 Z60.20000 E1.74529 F2400.00000
G1 X132.90605 Y130.39475 Z60.20000 E0.03542 F2400.00000
G1 X133.50415 Y130.40489 Z60.20000 E0.01974 F2400.00000
G1 X147.70428 Y130.64506 Z60.20000 E0.46867 F2400.00000
G1 X146.83594 Y182.00728 Z60.20000 E1.69520 F2400.00000
G1 X132.03674 Y181.75695 Z60.20000 E0.48844 F2400.00000
G1 X132.90605 Y130.39475 Z60.20000 E1.69520 F2400.00000
G1 X132.53303 Y130.00888 Z60.20000 E0.01771 F2400.00000
G1 X133.51057 Y130.02544 Z60.20000 E0.03226 F2400.00000
G1 X148.09014 Y130.27203 Z60.20000 E0.48119 F2400.00000
G1 X147.20897 Y182.39314 Z60.20000 E1.72024 F2400.00000
G1 X131.65087 Y182.12998 Z60.20000 E0.51349 F2400.00000
G1 X132.53303 Y130.00888 Z60.20000 E1.72024 F2400.00000
G1 X132.16000 Y129.62300 Z60.20000 E0.01771 F2400.00000
G1 X132.26100 Y129.62500 Z60.20000 E0.00327 F2400.00000
; Layers: 343
G0 X132.26100 Y129.62500 Z60.40000 F2400.00000
G1 X133.69400 Y129.64900 Z60.40000 E0.04730 F2400.00000
G1 X148.58099 Y129.90100 Z60.40000 E0.49134 F2400.00000
G1 X147.68600 Y182.78101 Z60.40000 E1.74529 F2400.00000
G1 X131.36700 Y182.50400 Z60.40000 E0.53860 F2400.00000
G1 X132.26100 Y129.62500 Z60.40000 E1.74526 F2400.00000
G1 X133.00706 Y130.39660 Z60.40000 E0.03542 F2400.00000
G1 X133.68122 Y130.40789 Z60.40000 E0.02225 F2400.00000
G1 X147.80926 Y130.64705 Z60.40000 E0.46629 F2400.00000
G1 X146.93996 Y182.00923 Z60.40000 E1.69519 F2400.00000
G1 X132.13873 Y181.75799 Z60.40000 E0.48851 F2400.00000
G1 X133.00706 Y130.39660 Z60.40000 E1.69517 F2400.00000
G1 X132.63403 Y130.01080 Z60.40000 E0.01771 F2400.00000
G1 X133.68761 Y130.02845 Z60.40000 E0.03477 F2400.00000
G1 X148.19513 Y130.27402 Z60.40000 E0.47882 F2400.00000
G1 X147.31298 Y182.39512 Z60.40000 E1.72024 F2400.00000
G1 X131.75286 Y182.13099 Z60.40000 E0.51356 F2400.00000
G1 X132.63403 Y130.01080 Z60.40000 E1.72021 F2400.00000
G1 X132.26100 Y129.62500 Z60.40000 E0.01771 F2400.00000
G1 X133.69400 Y129.64900 Z60.40000 E-0.40201 F2400.00000
G1 X134.97007 Y129.67060 Z60.40000 E-0.35799 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 344
G0 X132.26100 Y129.62500 Z60.80000 F20000.00000
G0 X126.98300 Y129.53500 Z60.80000 F20000.00000
G0 X126.98300 Y129.53500 Z60.60000 F20000.00000
G0 X126.98300 Y129.53500 Z60.40000 F20000.00000
; Layers: 345
G0 X126.98300 Y129.53500 Z60.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.08800 Y182.41499 Z60.40000 E1.74529 F2400.00000
G1 X107.89200 Y182.10699 Z60.40000 E0.60055 F2400.00000
G1 X108.78600 Y129.22701 Z60.40000 E1.74529 F2400.00000
G1 X115.10300 Y129.33400 Z60.40000 E0.20849 F2400.00000
G1 X126.98300 Y129.53500 Z60.40000 E0.39210 F2400.00000
G1 X126.21127 Y130.28105 Z60.40000 E0.03542 F2400.00000
G1 X125.34195 Y181.64326 Z60.40000 E1.69520 F2400.00000
G1 X108.66372 Y181.36095 Z60.40000 E0.55046 F2400.00000
G1 X109.53206 Y129.99875 Z60.40000 E1.69519 F2400.00000
G1 X115.09015 Y130.09289 Z60.40000 E0.18344 F2400.00000
G1 X126.21127 Y130.28105 Z60.40000 E0.36705 F2400.00000
G1 X126.59713 Y129.90803 Z60.40000 E0.01771 F2400.00000
G1 X125.71497 Y182.02912 Z60.40000 E1.72024 F2400.00000
G1 X108.27786 Y181.73397 Z60.40000 E0.57551 F2400.00000
G1 X109.15903 Y129.61288 Z60.40000 E1.72024 F2400.00000
G1 X115.09657 Y129.71345 Z60.40000 E0.19597 F2400.00000
G1 X126.59713 Y129.90803 Z60.40000 E0.37957 F2400.00000
G1 X126.98300 Y129.53500 Z60.40000 E0.01771 F2400.00000
G1 X126.88100 Y129.53400 Z60.40000 E0.00330 F2400.00000
; Layers: 346
G0 X126.88100 Y129.53400 Z60.60000 F2400.00000
G1 X125.98600 Y182.41299 Z60.60000 E1.74526 F2400.00000
G1 X107.78600 Y182.10500 Z60.60000 E0.60069 F2400.00000
G1 X108.68100 Y129.22600 Z60.60000 E1.74526 F2400.00000
G1 X115.05900 Y129.33400 Z60.60000 E0.21050 F2400.00000
G1 X126.88100 Y129.53400 Z60.60000 E0.39018 F2400.00000
G1 X126.10926 Y130.28005 Z60.60000 E0.03542 F2400.00000
G1 X125.23995 Y181.64126 Z60.60000 E1.69516 F2400.00000
G1 X108.55774 Y181.35895 Z60.60000 E0.55059 F2400.00000
G1 X109.42705 Y129.99774 Z60.60000 E1.69516 F2400.00000
G1 X115.04615 Y130.09289 Z60.60000 E0.18546 F2400.00000
G1 X126.10926 Y130.28005 Z60.60000 E0.36513 F2400.00000
G1 X126.49513 Y129.90702 Z60.60000 E0.01771 F2400.00000
G1 X125.61298 Y182.02713 Z60.60000 E1.72021 F2400.00000
G1 X108.17187 Y181.73197 Z60.60000 E0.57564 F2400.00000
G1 X109.05402 Y129.61187 Z60.60000 E1.72021 F2400.00000
G1 X115.05258 Y129.71345 Z60.60000 E0.19798 F2400.00000
G1 X126.49513 Y129.90702 Z60.60000 E0.37766 F2400.00000
G1 X126.88100 Y129.53400 Z60.60000 E0.01771 F2400.00000
G1 X126.83514 Y132.24306 Z60.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 347
G0 X126.88100 Y129.53400 Z61.00000 F20000.00000
G0 X132.36301 Y129.62601 Z61.00000 F20000.00000
G0 X132.36301 Y129.62601 Z60.80000 F20000.00000
G0 X132.36301 Y129.62601 Z60.60000 F20000.00000
; Layers: 348
G0 X132.36301 Y129.62601 Z60.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.87199 Y129.65199 Z60.60000 E0.04980 F2400.00000
G1 X148.68600 Y129.90300 Z60.60000 E0.48893 F2400.00000
G1 X147.79100 Y182.78200 Z60.60000 E1.74526 F2400.00000
G1 X131.46800 Y182.50600 Z60.60000 E0.53874 F2400.00000
G1 X132.36301 Y129.62601 Z60.60000 E1.74529 F2400.00000
G1 X133.10905 Y130.39797 Z60.60000 E0.03543 F2400.00000
G1 X133.85903 Y130.41088 Z60.60000 E0.02475 F2400.00000
G1 X147.91427 Y130.64903 Z60.60000 E0.46389 F2400.00000
G1 X147.04495 Y182.01027 Z60.60000 E1.69516 F2400.00000
G1 X132.23974 Y181.75994 Z60.60000 E0.48864 F2400.00000
G1 X133.10905 Y130.39797 Z60.60000 E1.69519 F2400.00000
G1 X132.73603 Y130.01199 Z60.60000 E0.01771 F2400.00000
G1 X133.86551 Y130.03144 Z60.60000 E0.03728 F2400.00000
G1 X148.30014 Y130.27602 Z60.60000 E0.47641 F2400.00000
G1 X147.41798 Y182.39614 Z60.60000 E1.72021 F2400.00000
G1 X131.85387 Y182.13297 Z60.60000 E0.51369 F2400.00000
G1 X132.73603 Y130.01199 Z60.60000 E1.72024 F2400.00000
G1 X132.36301 Y129.62601 Z60.60000 E0.01771 F2400.00000
G1 X132.46500 Y129.62801 Z60.60000 E0.00330 F2400.00000
; Layers: 349
G0 X132.46500 Y129.62801 Z60.80000 F2400.00000
G1 X134.05000 Y129.65500 Z60.80000 E0.05231 F2400.00000
G1 X148.78999 Y129.90401 Z60.80000 E0.48649 F2400.00000
G1 X147.89500 Y182.78400 Z60.80000 E1.74529 F2400.00000
G1 X131.57001 Y182.50800 Z60.80000 E0.53880 F2400.00000
G1 X132.46500 Y129.62801 Z60.80000 E1.74529 F2400.00000
G1 X133.21104 Y130.39982 Z60.80000 E0.03542 F2400.00000
G1 X134.03713 Y130.41389 Z60.80000 E0.02726 F2400.00000
G1 X148.01826 Y130.65008 Z60.80000 E0.46144 F2400.00000
G1 X147.14896 Y182.01227 Z60.80000 E1.69520 F2400.00000
G1 X132.34174 Y181.76193 Z60.80000 E0.48871 F2400.00000
G1 X133.21104 Y130.39982 Z60.80000 E1.69519 F2400.00000
G1 X132.83802 Y130.01391 Z60.80000 E0.01771 F2400.00000
G1 X134.04357 Y130.03444 Z60.80000 E0.03979 F2400.00000
G1 X148.40413 Y130.27704 Z60.80000 E0.47397 F2400.00000
G1 X147.52198 Y182.39814 Z60.80000 E1.72024 F2400.00000
G1 X131.95588 Y182.13497 Z60.80000 E0.51375 F2400.00000
G1 X132.83802 Y130.01391 Z60.80000 E1.72024 F2400.00000
G1 X132.46500 Y129.62801 Z60.80000 E0.01771 F2400.00000
G1 X134.05000 Y129.65500 Z60.80000 E-0.44466 F2400.00000
G1 X135.17405 Y129.67399 Z60.80000 E-0.31534 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 350
G0 X132.46500 Y129.62801 Z61.20000 F20000.00000
G0 X126.77900 Y129.53200 Z61.20000 F20000.00000
G0 X126.77900 Y129.53200 Z61.00000 F20000.00000
G0 X126.77900 Y129.53200 Z60.80000 F20000.00000
; Layers: 351
G0 X126.77900 Y129.53200 Z60.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.88400 Y182.41200 Z60.80000 E1.74529 F2400.00000
G1 X107.68000 Y182.10300 Z60.80000 E0.60082 F2400.00000
G1 X108.57500 Y129.22400 Z60.80000 E1.74526 F2400.00000
G1 X115.01600 Y129.33299 Z60.80000 E0.21258 F2400.00000
G1 X126.77900 Y129.53200 Z60.80000 E0.38823 F2400.00000
G1 X126.00726 Y130.27805 Z60.80000 E0.03542 F2400.00000
G1 X125.13796 Y181.64023 Z60.80000 E1.69519 F2400.00000
G1 X108.45174 Y181.35699 Z60.80000 E0.55072 F2400.00000
G1 X109.32104 Y129.99573 Z60.80000 E1.69516 F2400.00000
G1 X115.00316 Y130.09188 Z60.80000 E0.18754 F2400.00000
G1 X126.00726 Y130.27805 Z60.80000 E0.36319 F2400.00000
G1 X126.39313 Y129.90502 Z60.80000 E0.01771 F2400.00000
G1 X125.51098 Y182.02612 Z60.80000 E1.72024 F2400.00000
G1 X108.06587 Y181.72999 Z60.80000 E0.57577 F2400.00000
G1 X108.94802 Y129.60987 Z60.80000 E1.72021 F2400.00000
G1 X115.00958 Y129.71244 Z60.80000 E0.20006 F2400.00000
G1 X126.39313 Y129.90502 Z60.80000 E0.37571 F2400.00000
G1 X126.77900 Y129.53200 Z60.80000 E0.01771 F2400.00000
G1 X126.67700 Y129.53000 Z60.80000 E0.00330 F2400.00000
; Layers: 352
G0 X126.67700 Y129.53000 Z61.00000 F2400.00000
G1 X125.78200 Y182.41000 Z61.00000 E1.74529 F2400.00000
G1 X107.57400 Y182.10201 Z61.00000 E0.60095 F2400.00000
G1 X108.46900 Y129.22200 Z61.00000 E1.74529 F2400.00000
G1 X114.97300 Y129.33200 Z61.00000 E0.21466 F2400.00000
G1 X126.67700 Y129.53000 Z61.00000 E0.38629 F2400.00000
G1 X125.90527 Y130.27605 Z61.00000 E0.03542 F2400.00000
G1 X125.03595 Y181.63828 Z61.00000 E1.69520 F2400.00000
G1 X108.34573 Y181.35595 Z61.00000 E0.55086 F2400.00000
G1 X109.21505 Y129.99373 Z61.00000 E1.69520 F2400.00000
G1 X114.96016 Y130.09089 Z61.00000 E0.18962 F2400.00000
G1 X125.90527 Y130.27605 Z61.00000 E0.36124 F2400.00000
G1 X126.29113 Y129.90303 Z61.00000 E0.01771 F2400.00000
G1 X125.40897 Y182.02414 Z61.00000 E1.72024 F2400.00000
G1 X107.95987 Y181.72898 Z61.00000 E0.57590 F2400.00000
G1 X108.84203 Y129.60786 Z61.00000 E1.72024 F2400.00000
G1 X114.96658 Y129.71145 Z61.00000 E0.20214 F2400.00000
G1 X126.29113 Y129.90303 Z61.00000 E0.37376 F2400.00000
G1 X126.67700 Y129.53000 Z61.00000 E0.01771 F2400.00000
G1 X126.63115 Y132.23906 Z61.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 353
G0 X126.67700 Y129.53000 Z61.40000 F20000.00000
G0 X132.56700 Y129.63000 Z61.40000 F20000.00000
G0 X132.56700 Y129.63000 Z61.20000 F20000.00000
G0 X132.56700 Y129.63000 Z61.00000 F20000.00000
; Layers: 354
G0 X132.56700 Y129.63000 Z61.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.22701 Y129.65800 Z61.00000 E0.05479 F2400.00000
G1 X148.89500 Y129.90601 Z61.00000 E0.48411 F2400.00000
G1 X148.00000 Y182.78600 Z61.00000 E1.74529 F2400.00000
G1 X131.67200 Y182.50900 Z61.00000 E0.53890 F2400.00000
G1 X132.56700 Y129.63000 Z61.00000 E1.74526 F2400.00000
G1 X133.31305 Y130.40170 Z61.00000 E0.03542 F2400.00000
G1 X134.21419 Y130.41690 Z61.00000 E0.02974 F2400.00000
G1 X148.12327 Y130.65207 Z61.00000 E0.45907 F2400.00000
G1 X147.25395 Y182.01423 Z61.00000 E1.69519 F2400.00000
G1 X132.44373 Y181.76299 Z61.00000 E0.48881 F2400.00000
G1 X133.31305 Y130.40170 Z61.00000 E1.69517 F2400.00000
G1 X132.94003 Y130.01585 Z61.00000 E0.01771 F2400.00000
G1 X134.22060 Y130.03745 Z61.00000 E0.04226 F2400.00000
G1 X148.50914 Y130.27904 Z61.00000 E0.47159 F2400.00000
G1 X147.62698 Y182.40011 Z61.00000 E1.72024 F2400.00000
G1 X132.05786 Y182.13599 Z61.00000 E0.51385 F2400.00000
G1 X132.94003 Y130.01585 Z61.00000 E1.72021 F2400.00000
G1 X132.56700 Y129.63000 Z61.00000 E0.01771 F2400.00000
G1 X132.66901 Y129.63200 Z61.00000 E0.00330 F2400.00000
; Layers: 355
G0 X132.66901 Y129.63200 Z61.20000 F2400.00000
G1 X134.40500 Y129.66100 Z61.20000 E0.05730 F2400.00000
G1 X149.00000 Y129.90800 Z61.20000 E0.48170 F2400.00000
G1 X148.10500 Y182.78799 Z61.20000 E1.74529 F2400.00000
G1 X131.77400 Y182.51100 Z61.20000 E0.53900 F2400.00000
G1 X132.66901 Y129.63200 Z61.20000 E1.74526 F2400.00000
G1 X133.41506 Y130.40357 Z61.20000 E0.03542 F2400.00000
G1 X134.39224 Y130.41989 Z61.20000 E0.03225 F2400.00000
G1 X148.22826 Y130.65405 Z61.20000 E0.45665 F2400.00000
G1 X147.35895 Y182.01623 Z61.20000 E1.69519 F2400.00000
G1 X132.54574 Y181.76498 Z61.20000 E0.48891 F2400.00000
G1 X133.41506 Y130.40357 Z61.20000 E1.69517 F2400.00000
G1 X133.04203 Y130.01779 Z61.20000 E0.01771 F2400.00000
G1 X134.39862 Y130.04044 Z61.20000 E0.04477 F2400.00000
G1 X148.61413 Y130.28103 Z61.20000 E0.46918 F2400.00000
G1 X147.73197 Y182.40211 Z61.20000 E1.72024 F2400.00000
G1 X132.15987 Y182.13799 Z61.20000 E0.51395 F2400.00000
G1 X133.04203 Y130.01779 Z61.20000 E1.72021 F2400.00000
G1 X132.66901 Y129.63200 Z61.20000 E0.01771 F2400.00000
G1 X134.40500 Y129.66100 Z61.20000 E-0.48701 F2400.00000
G1 X135.37807 Y129.67746 Z61.20000 E-0.27299 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 356
G0 X132.66901 Y129.63200 Z61.60000 F20000.00000
G0 X126.57500 Y129.52901 Z61.60000 F20000.00000
G0 X126.57500 Y129.52901 Z61.40000 F20000.00000
G0 X126.57500 Y129.52901 Z61.20000 F20000.00000
; Layers: 357
G0 X126.57500 Y129.52901 Z61.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.68000 Y182.40800 Z61.20000 E1.74526 F2400.00000
G1 X107.46800 Y182.10001 Z61.20000 E0.60108 F2400.00000
G1 X108.36300 Y129.22000 Z61.20000 E1.74529 F2400.00000
G1 X114.92900 Y129.33099 Z61.20000 E0.21671 F2400.00000
G1 X126.57500 Y129.52901 Z61.20000 E0.38437 F2400.00000
G1 X125.80326 Y130.27500 Z61.20000 E0.03542 F2400.00000
G1 X124.93395 Y181.63628 Z61.20000 E1.69517 F2400.00000
G1 X108.23974 Y181.35395 Z61.20000 E0.55099 F2400.00000
G1 X109.10905 Y129.99172 Z61.20000 E1.69520 F2400.00000
G1 X114.91614 Y130.08988 Z61.20000 E0.19166 F2400.00000
G1 X125.80326 Y130.27500 Z61.20000 E0.35933 F2400.00000
G1 X126.18913 Y129.90200 Z61.20000 E0.01771 F2400.00000
G1 X125.30698 Y182.02214 Z61.20000 E1.72021 F2400.00000
G1 X107.85387 Y181.72698 Z61.20000 E0.57603 F2400.00000
G1 X108.73602 Y129.60586 Z61.20000 E1.72024 F2400.00000
G1 X114.92257 Y129.71044 Z61.20000 E0.20419 F2400.00000
G1 X126.18913 Y129.90200 Z61.20000 E0.37185 F2400.00000
G1 X126.57500 Y129.52901 Z61.20000 E0.01771 F2400.00000
G1 X126.47300 Y129.52699 Z61.20000 E0.00330 F2400.00000
; Layers: 358
G0 X126.47300 Y129.52699 Z61.40000 F2400.00000
G1 X125.57800 Y182.40601 Z61.40000 E1.74526 F2400.00000
G1 X107.36300 Y182.09801 Z61.40000 E0.60118 F2400.00000
G1 X108.25700 Y129.21899 Z61.40000 E1.74526 F2400.00000
G1 X114.88600 Y129.33099 Z61.40000 E0.21879 F2400.00000
G1 X126.47300 Y129.52699 Z61.40000 E0.38243 F2400.00000
G1 X125.70126 Y130.27305 Z61.40000 E0.03542 F2400.00000
G1 X124.83196 Y181.63428 Z61.40000 E1.69516 F2400.00000
G1 X108.13472 Y181.35195 Z61.40000 E0.55109 F2400.00000
G1 X109.00307 Y129.99071 Z61.40000 E1.69516 F2400.00000
G1 X114.87317 Y130.08989 Z61.40000 E0.19374 F2400.00000
G1 X125.70126 Y130.27305 Z61.40000 E0.35738 F2400.00000
G1 X126.08713 Y129.90002 Z61.40000 E0.01771 F2400.00000
G1 X125.20498 Y182.02014 Z61.40000 E1.72021 F2400.00000
G1 X107.74886 Y181.72498 Z61.40000 E0.57613 F2400.00000
G1 X108.63003 Y129.60485 Z61.40000 E1.72021 F2400.00000
G1 X114.87959 Y129.71044 Z61.40000 E0.20626 F2400.00000
G1 X126.08713 Y129.90002 Z61.40000 E0.36990 F2400.00000
G1 X126.47300 Y129.52699 Z61.40000 E0.01771 F2400.00000
G1 X126.42715 Y132.23605 Z61.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 359
G0 X126.47300 Y129.52699 Z61.80000 F20000.00000
G0 X132.77000 Y129.63300 Z61.80000 F20000.00000
G0 X132.77000 Y129.63300 Z61.60000 F20000.00000
G0 X132.77000 Y129.63300 Z61.40000 F20000.00000
; Layers: 360
G0 X132.77000 Y129.63300 Z61.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.58299 Y129.66400 Z61.40000 E0.05984 F2400.00000
G1 X149.10400 Y129.91000 Z61.40000 E0.47926 F2400.00000
G1 X148.20900 Y182.78900 Z61.40000 E1.74526 F2400.00000
G1 X131.87500 Y182.51300 Z61.40000 E0.53910 F2400.00000
G1 X132.77000 Y129.63300 Z61.40000 E1.74529 F2400.00000
G1 X133.51605 Y130.40487 Z61.40000 E0.03542 F2400.00000
G1 X134.57008 Y130.42289 Z61.40000 E0.03479 F2400.00000
G1 X148.33227 Y130.65604 Z61.40000 E0.45422 F2400.00000
G1 X147.46295 Y182.01729 Z61.40000 E1.69516 F2400.00000
G1 X132.64674 Y181.76693 Z61.40000 E0.48900 F2400.00000
G1 X133.51605 Y130.40487 Z61.40000 E1.69519 F2400.00000
G1 X133.14303 Y130.01893 Z61.40000 E0.01771 F2400.00000
G1 X134.57653 Y130.04345 Z61.40000 E0.04731 F2400.00000
G1 X148.71814 Y130.28302 Z61.40000 E0.46674 F2400.00000
G1 X147.83598 Y182.40314 Z61.40000 E1.72021 F2400.00000
G1 X132.26087 Y182.13997 Z61.40000 E0.51405 F2400.00000
G1 X133.14303 Y130.01893 Z61.40000 E1.72024 F2400.00000
G1 X132.77000 Y129.63300 Z61.40000 E0.01771 F2400.00000
G1 X132.87199 Y129.63499 Z61.40000 E0.00330 F2400.00000
; Layers: 361
G0 X132.87199 Y129.63499 Z61.60000 F2400.00000
G1 X134.75999 Y129.66701 Z61.60000 E0.06231 F2400.00000
G1 X149.20900 Y129.91200 Z61.60000 E0.47689 F2400.00000
G1 X148.31400 Y182.79100 Z61.60000 E1.74526 F2400.00000
G1 X131.97701 Y182.51500 Z61.60000 E0.53920 F2400.00000
G1 X132.87199 Y129.63499 Z61.60000 E1.74529 F2400.00000
G1 X133.61804 Y130.40675 Z61.60000 E0.03542 F2400.00000
G1 X134.74713 Y130.42590 Z61.60000 E0.03727 F2400.00000
G1 X148.43726 Y130.65803 Z61.60000 E0.45184 F2400.00000
G1 X147.56795 Y182.01929 Z61.60000 E1.69516 F2400.00000
G1 X132.74874 Y181.76893 Z61.60000 E0.48910 F2400.00000
G1 X133.61804 Y130.40675 Z61.60000 E1.69519 F2400.00000
G1 X133.24502 Y130.02087 Z61.60000 E0.01771 F2400.00000
G1 X134.75356 Y130.04645 Z61.60000 E0.04979 F2400.00000
G1 X148.82313 Y130.28501 Z61.60000 E0.46436 F2400.00000
G1 X147.94097 Y182.40514 Z61.60000 E1.72021 F2400.00000
G1 X132.36287 Y182.14196 Z61.60000 E0.51415 F2400.00000
G1 X133.24502 Y130.02087 Z61.60000 E1.72024 F2400.00000
G1 X132.87199 Y129.63499 Z61.60000 E0.01771 F2400.00000
G1 X134.75999 Y129.66701 Z61.60000 E-0.52966 F2400.00000
G1 X135.58105 Y129.68093 Z61.60000 E-0.23034 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 362
G0 X132.87199 Y129.63499 Z62.00000 F20000.00000
G0 X126.37100 Y129.52499 Z62.00000 F20000.00000
G0 X126.37100 Y129.52499 Z61.80000 F20000.00000
G0 X126.37100 Y129.52499 Z61.60000 F20000.00000
; Layers: 363
G0 X126.37100 Y129.52499 Z61.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.47600 Y182.40500 Z61.60000 E1.74529 F2400.00000
G1 X107.25700 Y182.09599 Z61.60000 E0.60131 F2400.00000
G1 X108.15200 Y129.21700 Z61.60000 E1.74526 F2400.00000
G1 X114.84200 Y129.33000 Z61.60000 E0.22080 F2400.00000
G1 X126.37100 Y129.52499 Z61.60000 E0.38051 F2400.00000
G1 X125.59927 Y130.27105 Z61.60000 E0.03542 F2400.00000
G1 X124.72995 Y181.63324 Z61.60000 E1.69519 F2400.00000
G1 X108.02874 Y181.34997 Z61.60000 E0.55122 F2400.00000
G1 X108.89805 Y129.98871 Z61.60000 E1.69516 F2400.00000
G1 X114.82918 Y130.08889 Z61.60000 E0.19576 F2400.00000
G1 X125.59927 Y130.27105 Z61.60000 E0.35546 F2400.00000
G1 X125.98513 Y129.89802 Z61.60000 E0.01771 F2400.00000
G1 X125.10297 Y182.01912 Z61.60000 E1.72024 F2400.00000
G1 X107.64287 Y181.72298 Z61.60000 E0.57627 F2400.00000
G1 X108.52502 Y129.60285 Z61.60000 E1.72021 F2400.00000
G1 X114.83559 Y129.70945 Z61.60000 E0.20828 F2400.00000
G1 X125.98513 Y129.89802 Z61.60000 E0.36799 F2400.00000
G1 X126.37100 Y129.52499 Z61.60000 E0.01771 F2400.00000
G1 X126.26800 Y129.52299 Z61.60000 E0.00333 F2400.00000
; Layers: 364
G0 X126.26800 Y129.52299 Z61.80000 F2400.00000
G1 X125.37300 Y182.40300 Z61.80000 E1.74529 F2400.00000
G1 X107.15100 Y182.09500 Z61.80000 E0.60141 F2400.00000
G1 X108.04600 Y129.21500 Z61.80000 E1.74529 F2400.00000
G1 X114.79900 Y129.32899 Z61.80000 E0.22288 F2400.00000
G1 X126.26800 Y129.52299 Z61.80000 E0.37853 F2400.00000
G1 X125.49626 Y130.26905 Z61.80000 E0.03542 F2400.00000
G1 X124.62695 Y181.63128 Z61.80000 E1.69520 F2400.00000
G1 X107.92274 Y181.34894 Z61.80000 E0.55132 F2400.00000
G1 X108.79205 Y129.98670 Z61.80000 E1.69520 F2400.00000
G1 X114.78618 Y130.08789 Z61.80000 E0.19783 F2400.00000
G1 X125.49626 Y130.26905 Z61.80000 E0.35348 F2400.00000
G1 X125.88213 Y129.89602 Z61.80000 E0.01771 F2400.00000
G1 X124.99998 Y182.01714 Z61.80000 E1.72024 F2400.00000
G1 X107.53687 Y181.72197 Z61.80000 E0.57636 F2400.00000
G1 X108.41902 Y129.60085 Z61.80000 E1.72024 F2400.00000
G1 X114.79259 Y129.70844 Z61.80000 E0.21036 F2400.00000
G1 X125.88213 Y129.89602 Z61.80000 E0.36601 F2400.00000
G1 X126.26800 Y129.52299 Z61.80000 E0.01771 F2400.00000
G1 X126.22215 Y132.23205 Z61.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 365
G0 X126.26800 Y129.52299 Z62.20000 F20000.00000
G0 X132.97400 Y129.63699 Z62.20000 F20000.00000
G0 X132.97400 Y129.63699 Z62.00000 F20000.00000
G0 X132.97400 Y129.63699 Z61.80000 F20000.00000
; Layers: 366
G0 X132.97400 Y129.63699 Z61.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.93800 Y129.67000 Z61.80000 E0.06482 F2400.00000
G1 X149.31300 Y129.91299 Z61.80000 E0.47444 F2400.00000
G1 X148.41901 Y182.79300 Z61.80000 E1.74529 F2400.00000
G1 X132.07899 Y182.51601 Z61.80000 E0.53930 F2400.00000
G1 X132.97400 Y129.63699 Z61.80000 E1.74526 F2400.00000
G1 X133.72005 Y130.40864 Z61.80000 E0.03542 F2400.00000
G1 X134.92521 Y130.42889 Z61.80000 E0.03978 F2400.00000
G1 X148.54128 Y130.65906 Z61.80000 E0.44939 F2400.00000
G1 X147.67295 Y182.02124 Z61.80000 E1.69519 F2400.00000
G1 X132.85073 Y181.76998 Z61.80000 E0.48920 F2400.00000
G1 X133.72005 Y130.40864 Z61.80000 E1.69517 F2400.00000
G1 X133.34702 Y130.02282 Z61.80000 E0.01771 F2400.00000
G1 X134.93161 Y130.04944 Z61.80000 E0.05230 F2400.00000
G1 X148.92714 Y130.28603 Z61.80000 E0.46192 F2400.00000
G1 X148.04598 Y182.40712 Z61.80000 E1.72024 F2400.00000
G1 X132.46486 Y182.14299 Z61.80000 E0.51425 F2400.00000
G1 X133.34702 Y130.02282 Z61.80000 E1.72021 F2400.00000
G1 X132.97400 Y129.63699 Z61.80000 E0.01771 F2400.00000
G1 X133.07600 Y129.63901 Z61.80000 E0.00330 F2400.00000
; Layers: 367
G0 X133.07600 Y129.63901 Z62.00000 F2400.00000
G1 X135.11600 Y129.67300 Z62.00000 E0.06733 F2400.00000
G1 X149.41800 Y129.91499 Z62.00000 E0.47203 F2400.00000
G1 X148.52299 Y182.79500 Z62.00000 E1.74529 F2400.00000
G1 X132.18100 Y182.51801 Z62.00000 E0.53936 F2400.00000
G1 X133.07600 Y129.63901 Z62.00000 E1.74526 F2400.00000
G1 X133.82205 Y130.41055 Z62.00000 E0.03542 F2400.00000
G1 X135.10325 Y130.43190 Z62.00000 E0.04229 F2400.00000
G1 X148.64626 Y130.66104 Z62.00000 E0.44698 F2400.00000
G1 X147.77695 Y182.02324 Z62.00000 E1.69520 F2400.00000
G1 X132.95274 Y181.77198 Z62.00000 E0.48927 F2400.00000
G1 X133.82205 Y130.41055 Z62.00000 E1.69517 F2400.00000
G1 X133.44903 Y130.02478 Z62.00000 E0.01771 F2400.00000
G1 X135.10963 Y130.05245 Z62.00000 E0.05481 F2400.00000
G1 X149.03213 Y130.28802 Z62.00000 E0.45951 F2400.00000
G1 X148.14997 Y182.40912 Z62.00000 E1.72024 F2400.00000
G1 X132.56687 Y182.14499 Z62.00000 E0.51432 F2400.00000
G1 X133.44903 Y130.02478 Z62.00000 E1.72021 F2400.00000
G1 X133.07600 Y129.63901 Z62.00000 E0.01771 F2400.00000
G1 X135.11600 Y129.67300 Z62.00000 E-0.57230 F2400.00000
G1 X135.78507 Y129.68432 Z62.00000 E-0.18770 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 368
G0 X133.07600 Y129.63901 Z62.40000 F20000.00000
G0 X126.16600 Y129.52200 Z62.40000 F20000.00000
G0 X126.16600 Y129.52200 Z62.20000 F20000.00000
G0 X126.16600 Y129.52200 Z62.00000 F20000.00000
; Layers: 369
G0 X126.16600 Y129.52200 Z62.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.27100 Y182.40100 Z62.00000 E1.74526 F2400.00000
G1 X107.04500 Y182.09300 Z62.00000 E0.60154 F2400.00000
G1 X107.94000 Y129.21300 Z62.00000 E1.74529 F2400.00000
G1 X114.75500 Y129.32800 Z62.00000 E0.22493 F2400.00000
G1 X126.16600 Y129.52200 Z62.00000 E0.37662 F2400.00000
G1 X125.39427 Y130.26799 Z62.00000 E0.03542 F2400.00000
G1 X124.52496 Y181.62929 Z62.00000 E1.69517 F2400.00000
G1 X107.81673 Y181.34694 Z62.00000 E0.55145 F2400.00000
G1 X108.68605 Y129.98470 Z62.00000 E1.69520 F2400.00000
G1 X114.74214 Y130.08689 Z62.00000 E0.19988 F2400.00000
G1 X125.39427 Y130.26799 Z62.00000 E0.35157 F2400.00000
G1 X125.78013 Y129.89500 Z62.00000 E0.01771 F2400.00000
G1 X124.89798 Y182.01514 Z62.00000 E1.72021 F2400.00000
G1 X107.43087 Y181.71997 Z62.00000 E0.57650 F2400.00000
G1 X108.31303 Y129.59885 Z62.00000 E1.72024 F2400.00000
G1 X114.74857 Y129.70745 Z62.00000 E0.21240 F2400.00000
G1 X125.78013 Y129.89500 Z62.00000 E0.36409 F2400.00000
G1 X126.16600 Y129.52200 Z62.00000 E0.01771 F2400.00000
G1 X126.06400 Y129.52000 Z62.00000 E0.00330 F2400.00000
; Layers: 370
G0 X126.06400 Y129.52000 Z62.20000 F2400.00000
G1 X125.16900 Y182.39900 Z62.20000 E1.74526 F2400.00000
G1 X106.93900 Y182.09100 Z62.20000 E0.60168 F2400.00000
G1 X107.83400 Y129.21100 Z62.20000 E1.74529 F2400.00000
G1 X114.71200 Y129.32800 Z62.20000 E0.22701 F2400.00000
G1 X126.06400 Y129.52000 Z62.20000 E0.37467 F2400.00000
G1 X125.29227 Y130.26606 Z62.20000 E0.03542 F2400.00000
G1 X124.42295 Y181.62729 Z62.20000 E1.69516 F2400.00000
G1 X107.71074 Y181.34493 Z62.20000 E0.55158 F2400.00000
G1 X108.58005 Y129.98280 Z62.20000 E1.69519 F2400.00000
G1 X114.69913 Y130.08689 Z62.20000 E0.20196 F2400.00000
G1 X125.29227 Y130.26606 Z62.20000 E0.34962 F2400.00000
G1 X125.67813 Y129.89303 Z62.20000 E0.01771 F2400.00000
G1 X124.79598 Y182.01315 Z62.20000 E1.72021 F2400.00000
G1 X107.32487 Y181.71797 Z62.20000 E0.57663 F2400.00000
G1 X108.20702 Y129.59690 Z62.20000 E1.72024 F2400.00000
G1 X114.70556 Y129.70745 Z62.20000 E0.21448 F2400.00000
G1 X125.67813 Y129.89303 Z62.20000 E0.36215 F2400.00000
G1 X126.06400 Y129.52000 Z62.20000 E0.01771 F2400.00000
G1 X126.01815 Y132.22906 Z62.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 371
G0 X126.06400 Y129.52000 Z62.60000 F20000.00000
G0 X133.17700 Y129.64000 Z62.60000 F20000.00000
G0 X133.17700 Y129.64000 Z62.40000 F20000.00000
G0 X133.17700 Y129.64000 Z62.20000 F20000.00000
; Layers: 372
G0 X133.17700 Y129.64000 Z62.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.29300 Y129.67599 Z62.20000 E0.06984 F2400.00000
G1 X149.52299 Y129.91701 Z62.20000 E0.46966 F2400.00000
G1 X148.62801 Y182.79601 Z62.20000 E1.74526 F2400.00000
G1 X132.28300 Y182.52000 Z62.20000 E0.53946 F2400.00000
G1 X133.17700 Y129.64000 Z62.20000 E1.74529 F2400.00000
G1 X133.92306 Y130.41180 Z62.20000 E0.03542 F2400.00000
G1 X135.28012 Y130.43489 Z62.20000 E0.04479 F2400.00000
G1 X148.75126 Y130.66305 Z62.20000 E0.44461 F2400.00000
G1 X147.88196 Y182.02430 Z62.20000 E1.69516 F2400.00000
G1 X133.05473 Y181.77393 Z62.20000 E0.48937 F2400.00000
G1 X133.92306 Y130.41180 Z62.20000 E1.69519 F2400.00000
G1 X133.55003 Y130.02590 Z62.20000 E0.01771 F2400.00000
G1 X135.28656 Y130.05544 Z62.20000 E0.05731 F2400.00000
G1 X149.13713 Y130.29003 Z62.20000 E0.45713 F2400.00000
G1 X148.25498 Y182.41015 Z62.20000 E1.72021 F2400.00000
G1 X132.66887 Y182.14697 Z62.20000 E0.51442 F2400.00000
G1 X133.55003 Y130.02590 Z62.20000 E1.72024 F2400.00000
G1 X133.17700 Y129.64000 Z62.20000 E0.01771 F2400.00000
G1 X133.27901 Y129.64200 Z62.20000 E0.00330 F2400.00000
; Layers: 373
G0 X133.27901 Y129.64200 Z62.40000 F2400.00000
G1 X135.47099 Y129.67900 Z62.40000 E0.07235 F2400.00000
G1 X149.62700 Y129.91901 Z62.40000 E0.46722 F2400.00000
G1 X148.73199 Y182.79800 Z62.40000 E1.74526 F2400.00000
G1 X132.38400 Y182.52200 Z62.40000 E0.53956 F2400.00000
G1 X133.27901 Y129.64200 Z62.40000 E1.74529 F2400.00000
G1 X134.02505 Y130.41370 Z62.40000 E0.03542 F2400.00000
G1 X135.45815 Y130.43789 Z62.40000 E0.04730 F2400.00000
G1 X148.85526 Y130.66503 Z62.40000 E0.44217 F2400.00000
G1 X147.98595 Y182.02630 Z62.40000 E1.69516 F2400.00000
G1 X133.15574 Y181.77592 Z62.40000 E0.48947 F2400.00000
G1 X134.02505 Y130.41370 Z62.40000 E1.69520 F2400.00000
G1 X133.65203 Y130.02785 Z62.40000 E0.01771 F2400.00000
G1 X135.46457 Y130.05845 Z62.40000 E0.05982 F2400.00000
G1 X149.24113 Y130.29202 Z62.40000 E0.45469 F2400.00000
G1 X148.35897 Y182.41215 Z62.40000 E1.72021 F2400.00000
G1 X132.76987 Y182.14896 Z62.40000 E0.51451 F2400.00000
G1 X133.65203 Y130.02785 Z62.40000 E1.72024 F2400.00000
G1 X133.27901 Y129.64200 Z62.40000 E0.01771 F2400.00000
G1 X135.47099 Y129.67900 Z62.40000 E-0.61494 F2400.00000
G1 X135.98807 Y129.68777 Z62.40000 E-0.14506 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 374
G0 X133.27901 Y129.64200 Z62.80000 F20000.00000
G0 X125.96200 Y129.51801 Z62.80000 F20000.00000
G0 X125.96200 Y129.51801 Z62.60000 F20000.00000
G0 X125.96200 Y129.51801 Z62.40000 F20000.00000
; Layers: 375
G0 X125.96200 Y129.51801 Z62.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.06700 Y182.39799 Z62.40000 E1.74529 F2400.00000
G1 X106.83400 Y182.08900 Z62.40000 E0.60178 F2400.00000
G1 X107.72900 Y129.21001 Z62.40000 E1.74526 F2400.00000
G1 X114.66900 Y129.32700 Z62.40000 E0.22905 F2400.00000
G1 X125.96200 Y129.51801 Z62.40000 E0.37272 F2400.00000
G1 X125.19026 Y130.26406 Z62.40000 E0.03542 F2400.00000
G1 X124.32095 Y181.62624 Z62.40000 E1.69519 F2400.00000
G1 X107.60574 Y181.34297 Z62.40000 E0.55168 F2400.00000
G1 X108.47504 Y129.98169 Z62.40000 E1.69517 F2400.00000
G1 X114.65618 Y130.08589 Z62.40000 E0.20401 F2400.00000
G1 X125.19026 Y130.26406 Z62.40000 E0.34767 F2400.00000
G1 X125.57613 Y129.89103 Z62.40000 E0.01771 F2400.00000
G1 X124.69398 Y182.01212 Z62.40000 E1.72024 F2400.00000
G1 X107.21987 Y181.71599 Z62.40000 E0.57673 F2400.00000
G1 X108.10202 Y129.59585 Z62.40000 E1.72021 F2400.00000
G1 X114.66259 Y129.70644 Z62.40000 E0.21653 F2400.00000
G1 X125.57613 Y129.89103 Z62.40000 E0.36020 F2400.00000
G1 X125.96200 Y129.51801 Z62.40000 E0.01771 F2400.00000
G1 X125.86000 Y129.51601 Z62.40000 E0.00330 F2400.00000
; Layers: 376
G0 X125.86000 Y129.51601 Z62.60000 F2400.00000
G1 X124.96500 Y182.39600 Z62.60000 E1.74529 F2400.00000
G1 X106.72800 Y182.08701 Z62.60000 E0.60191 F2400.00000
G1 X107.62300 Y129.20799 Z62.60000 E1.74526 F2400.00000
G1 X114.62500 Y129.32600 Z62.60000 E0.23110 F2400.00000
G1 X125.86000 Y129.51601 Z62.60000 E0.37081 F2400.00000
G1 X125.08826 Y130.26206 Z62.60000 E0.03542 F2400.00000
G1 X124.21895 Y181.62425 Z62.60000 E1.69519 F2400.00000
G1 X107.49973 Y181.34097 Z62.60000 E0.55181 F2400.00000
G1 X108.36905 Y129.97967 Z62.60000 E1.69517 F2400.00000
G1 X114.61219 Y130.08490 Z62.60000 E0.20605 F2400.00000
G1 X125.08826 Y130.26206 Z62.60000 E0.34576 F2400.00000
G1 X125.47413 Y129.88904 Z62.60000 E0.01771 F2400.00000
G1 X124.59197 Y182.01012 Z62.60000 E1.72024 F2400.00000
G1 X107.11386 Y181.71399 Z62.60000 E0.57686 F2400.00000
G1 X107.99602 Y129.59383 Z62.60000 E1.72021 F2400.00000
G1 X114.61859 Y129.70545 Z62.60000 E0.21858 F2400.00000
G1 X125.47413 Y129.88904 Z62.60000 E0.35828 F2400.00000
G1 X125.86000 Y129.51601 Z62.60000 E0.01771 F2400.00000
G1 X125.81415 Y132.22507 Z62.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 377
G0 X125.86000 Y129.51601 Z63.00000 F20000.00000
G0 X133.38100 Y129.64400 Z63.00000 F20000.00000
G0 X133.38100 Y129.64400 Z62.80000 F20000.00000
G0 X133.38100 Y129.64400 Z62.60000 F20000.00000
; Layers: 378
G0 X133.38100 Y129.64400 Z62.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.64900 Y129.68201 Z62.60000 E0.07485 F2400.00000
G1 X149.73199 Y129.92000 Z62.60000 E0.46481 F2400.00000
G1 X148.83701 Y182.80000 Z62.60000 E1.74529 F2400.00000
G1 X132.48599 Y182.52299 Z62.60000 E0.53966 F2400.00000
G1 X133.38100 Y129.64400 Z62.60000 E1.74526 F2400.00000
G1 X134.12705 Y130.41561 Z62.60000 E0.03542 F2400.00000
G1 X135.63623 Y130.44090 Z62.60000 E0.04981 F2400.00000
G1 X148.96026 Y130.66606 Z62.60000 E0.43976 F2400.00000
G1 X148.09096 Y182.02826 Z62.60000 E1.69520 F2400.00000
G1 X133.25773 Y181.77696 Z62.60000 E0.48957 F2400.00000
G1 X134.12705 Y130.41561 Z62.60000 E1.69517 F2400.00000
G1 X133.75402 Y130.02980 Z62.60000 E0.01771 F2400.00000
G1 X135.64262 Y130.06145 Z62.60000 E0.06233 F2400.00000
G1 X149.34613 Y130.29303 Z62.60000 E0.45228 F2400.00000
G1 X148.46398 Y182.41413 Z62.60000 E1.72024 F2400.00000
G1 X132.87186 Y182.14998 Z62.60000 E0.51461 F2400.00000
G1 X133.75402 Y130.02980 Z62.60000 E1.72021 F2400.00000
G1 X133.38100 Y129.64400 Z62.60000 E0.01771 F2400.00000
G1 X133.48300 Y129.64500 Z62.60000 E0.00330 F2400.00000
; Layers: 379
G0 X133.48300 Y129.64500 Z62.80000 F2400.00000
G1 X135.82600 Y129.68500 Z62.80000 E0.07733 F2400.00000
G1 X149.83600 Y129.92200 Z62.80000 E0.46240 F2400.00000
G1 X148.94200 Y182.80200 Z62.80000 E1.74529 F2400.00000
G1 X132.58800 Y182.52499 Z62.80000 E0.53976 F2400.00000
G1 X133.48300 Y129.64500 Z62.80000 E1.74529 F2400.00000
G1 X134.22905 Y130.41685 Z62.80000 E0.03542 F2400.00000
G1 X135.81311 Y130.44389 Z62.80000 E0.05228 F2400.00000
G1 X149.06428 Y130.66805 Z62.80000 E0.43735 F2400.00000
G1 X148.19594 Y182.03026 Z62.80000 E1.69519 F2400.00000
G1 X133.35973 Y181.77896 Z62.80000 E0.48967 F2400.00000
G1 X134.22905 Y130.41685 Z62.80000 E1.69519 F2400.00000
G1 X133.85602 Y130.03093 Z62.80000 E0.01771 F2400.00000
G1 X135.81956 Y130.06444 Z62.80000 E0.06481 F2400.00000
G1 X149.45014 Y130.29502 Z62.80000 E0.44987 F2400.00000
G1 X148.56897 Y182.41613 Z62.80000 E1.72024 F2400.00000
G1 X132.97387 Y182.15198 Z62.80000 E0.51471 F2400.00000
G1 X133.85602 Y130.03093 Z62.80000 E1.72024 F2400.00000
G1 X133.48300 Y129.64500 Z62.80000 E0.01771 F2400.00000
G1 X135.82600 Y129.68500 Z62.80000 E-0.65731 F2400.00000
G1 X136.19206 Y129.69119 Z62.80000 E-0.10269 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 380
G0 X133.48300 Y129.64500 Z63.20000 F20000.00000
G0 X125.75800 Y129.51500 Z63.20000 F20000.00000
G0 X125.75800 Y129.51500 Z63.00000 F20000.00000
G0 X125.75800 Y129.51500 Z62.80000 F20000.00000
; Layers: 381
G0 X125.75800 Y129.51500 Z62.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.86300 Y182.39400 Z62.80000 E1.74526 F2400.00000
G1 X106.62200 Y182.08600 Z62.80000 E0.60204 F2400.00000
G1 X107.51700 Y129.20599 Z62.80000 E1.74529 F2400.00000
G1 X114.58200 Y129.32600 Z62.80000 E0.23318 F2400.00000
G1 X125.75800 Y129.51500 Z62.80000 E0.36886 F2400.00000
G1 X124.98627 Y130.26106 Z62.80000 E0.03542 F2400.00000
G1 X124.11695 Y181.62229 Z62.80000 E1.69516 F2400.00000
G1 X107.39374 Y181.33992 Z62.80000 E0.55194 F2400.00000
G1 X108.26304 Y129.97778 Z62.80000 E1.69519 F2400.00000
G1 X114.56914 Y130.08490 Z62.80000 E0.20813 F2400.00000
G1 X124.98627 Y130.26106 Z62.80000 E0.34381 F2400.00000
G1 X125.37214 Y129.88803 Z62.80000 E0.01771 F2400.00000
G1 X124.48998 Y182.00814 Z62.80000 E1.72021 F2400.00000
G1 X107.00787 Y181.71296 Z62.80000 E0.57699 F2400.00000
G1 X107.89002 Y129.59188 Z62.80000 E1.72024 F2400.00000
G1 X114.57557 Y129.70545 Z62.80000 E0.22065 F2400.00000
G1 X125.37214 Y129.88803 Z62.80000 E0.35634 F2400.00000
G1 X125.75800 Y129.51500 Z62.80000 E0.01771 F2400.00000
G1 X125.65600 Y129.51300 Z62.80000 E0.00330 F2400.00000
; Layers: 382
G0 X125.65600 Y129.51300 Z63.00000 F2400.00000
G1 X124.76100 Y182.39301 Z63.00000 E1.74529 F2400.00000
G1 X106.51600 Y182.08400 Z63.00000 E0.60217 F2400.00000
G1 X107.41100 Y129.20399 Z63.00000 E1.74529 F2400.00000
G1 X114.53800 Y129.32500 Z63.00000 E0.23522 F2400.00000
G1 X125.65600 Y129.51300 Z63.00000 E0.36695 F2400.00000
G1 X124.88426 Y130.25906 Z63.00000 E0.03542 F2400.00000
G1 X124.01495 Y181.62126 Z63.00000 E1.69520 F2400.00000
G1 X107.28773 Y181.33796 Z63.00000 E0.55208 F2400.00000
G1 X108.15705 Y129.97577 Z63.00000 E1.69520 F2400.00000
G1 X114.52514 Y130.08389 Z63.00000 E0.21018 F2400.00000
G1 X124.88426 Y130.25906 Z63.00000 E0.34190 F2400.00000
G1 X125.27013 Y129.88603 Z63.00000 E0.01771 F2400.00000
G1 X124.38798 Y182.00713 Z63.00000 E1.72024 F2400.00000
G1 X106.90187 Y181.71098 Z63.00000 E0.57712 F2400.00000
G1 X107.78403 Y129.58988 Z63.00000 E1.72024 F2400.00000
G1 X114.53157 Y129.70444 Z63.00000 E0.22270 F2400.00000
G1 X125.27013 Y129.88603 Z63.00000 E0.35442 F2400.00000
G1 X125.65600 Y129.51300 Z63.00000 E0.01771 F2400.00000
G1 X125.61015 Y132.22206 Z63.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 383
G0 X125.65600 Y129.51300 Z63.40000 F20000.00000
G0 X133.58501 Y129.64700 Z63.40000 F20000.00000
G0 X133.58501 Y129.64700 Z63.20000 F20000.00000
G0 X133.58501 Y129.64700 Z63.00000 F20000.00000
; Layers: 384
G0 X133.58501 Y129.64700 Z63.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.00400 Y129.68800 Z63.00000 E0.07984 F2400.00000
G1 X149.94099 Y129.92400 Z63.00000 E0.45999 F2400.00000
G1 X149.04601 Y182.80400 Z63.00000 E1.74529 F2400.00000
G1 X132.69000 Y182.52699 Z63.00000 E0.53983 F2400.00000
G1 X133.58501 Y129.64700 Z63.00000 E1.74529 F2400.00000
G1 X134.33105 Y130.41876 Z63.00000 E0.03542 F2400.00000
G1 X135.99114 Y130.44689 Z63.00000 E0.05479 F2400.00000
G1 X149.16926 Y130.67004 Z63.00000 E0.43494 F2400.00000
G1 X148.29996 Y182.03226 Z63.00000 E1.69520 F2400.00000
G1 X133.46174 Y181.78095 Z63.00000 E0.48973 F2400.00000
G1 X134.33105 Y130.41876 Z63.00000 E1.69520 F2400.00000
G1 X133.95803 Y130.03288 Z63.00000 E0.01771 F2400.00000
G1 X135.99757 Y130.06745 Z63.00000 E0.06731 F2400.00000
G1 X149.55513 Y130.29702 Z63.00000 E0.44746 F2400.00000
G1 X148.67298 Y182.41813 Z63.00000 E1.72024 F2400.00000
G1 X133.07587 Y182.15397 Z63.00000 E0.51478 F2400.00000
G1 X133.95803 Y130.03288 Z63.00000 E1.72024 F2400.00000
G1 X133.58501 Y129.64700 Z63.00000 E0.01771 F2400.00000
G1 X133.68600 Y129.64900 Z63.00000 E0.00327 F2400.00000
; Layers: 385
G0 X133.68600 Y129.64900 Z63.20000 F2400.00000
G1 X136.18201 Y129.69099 Z63.20000 E0.08238 F2400.00000
G1 X150.04601 Y129.92599 Z63.20000 E0.45758 F2400.00000
G1 X149.15100 Y182.80499 Z63.20000 E1.74526 F2400.00000
G1 X132.79100 Y182.52800 Z63.20000 E0.53996 F2400.00000
G1 X133.68600 Y129.64900 Z63.20000 E1.74526 F2400.00000
G1 X134.43205 Y130.42066 Z63.20000 E0.03542 F2400.00000
G1 X136.16919 Y130.44989 Z63.20000 E0.05733 F2400.00000
G1 X149.27427 Y130.67202 Z63.20000 E0.43253 F2400.00000
G1 X148.40495 Y182.03325 Z63.20000 E1.69516 F2400.00000
G1 X133.56274 Y181.78196 Z63.20000 E0.48986 F2400.00000
G1 X134.43205 Y130.42066 Z63.20000 E1.69517 F2400.00000
G1 X134.05903 Y130.03483 Z63.20000 E0.01771 F2400.00000
G1 X136.17560 Y130.07044 Z63.20000 E0.06986 F2400.00000
G1 X149.66014 Y130.29901 Z63.20000 E0.44505 F2400.00000
G1 X148.77798 Y182.41912 Z63.20000 E1.72021 F2400.00000
G1 X133.17687 Y182.15498 Z63.20000 E0.51491 F2400.00000
G1 X134.05903 Y130.03483 Z63.20000 E1.72021 F2400.00000
G1 X133.68600 Y129.64900 Z63.20000 E0.01771 F2400.00000
G1 X136.18201 Y129.69099 Z63.20000 E-0.70023 F2400.00000
G1 X136.39507 Y129.69461 Z63.20000 E-0.05977 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 386
G0 X133.68600 Y129.64900 Z63.60000 F20000.00000
G0 X125.55400 Y129.51100 Z63.60000 F20000.00000
G0 X125.55400 Y129.51100 Z63.40000 F20000.00000
G0 X125.55400 Y129.51100 Z63.20000 F20000.00000
; Layers: 387
G0 X125.55400 Y129.51100 Z63.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.65900 Y182.39101 Z63.20000 E1.74529 F2400.00000
G1 X106.41000 Y182.08200 Z63.20000 E0.60230 F2400.00000
G1 X107.30500 Y129.20200 Z63.20000 E1.74529 F2400.00000
G1 X114.49500 Y129.32401 Z63.20000 E0.23730 F2400.00000
G1 X125.55400 Y129.51100 Z63.20000 E0.36500 F2400.00000
G1 X124.78226 Y130.25706 Z63.20000 E0.03542 F2400.00000
G1 X123.91295 Y181.61927 Z63.20000 E1.69520 F2400.00000
G1 X107.18174 Y181.33596 Z63.20000 E0.55221 F2400.00000
G1 X108.05105 Y129.97377 Z63.20000 E1.69520 F2400.00000
G1 X114.48215 Y130.08290 Z63.20000 E0.21226 F2400.00000
G1 X124.78226 Y130.25706 Z63.20000 E0.33995 F2400.00000
G1 X125.16813 Y129.88403 Z63.20000 E0.01771 F2400.00000
G1 X124.28597 Y182.00514 Z63.20000 E1.72024 F2400.00000
G1 X106.79587 Y181.70898 Z63.20000 E0.57726 F2400.00000
G1 X107.67802 Y129.58788 Z63.20000 E1.72024 F2400.00000
G1 X114.48858 Y129.70345 Z63.20000 E0.22478 F2400.00000
G1 X125.16813 Y129.88403 Z63.20000 E0.35248 F2400.00000
G1 X125.55400 Y129.51100 Z63.20000 E0.01771 F2400.00000
G1 X125.45100 Y129.50999 Z63.20000 E0.00333 F2400.00000
; Layers: 388
G0 X125.45100 Y129.50999 Z63.40000 F2400.00000
G1 X124.55600 Y182.38901 Z63.40000 E1.74526 F2400.00000
G1 X106.30500 Y182.08000 Z63.40000 E0.60237 F2400.00000
G1 X107.20000 Y129.20100 Z63.40000 E1.74526 F2400.00000
G1 X114.45200 Y129.32300 Z63.40000 E0.23935 F2400.00000
G1 X125.45100 Y129.50999 Z63.40000 E0.36302 F2400.00000
G1 X124.67926 Y130.25598 Z63.40000 E0.03542 F2400.00000
G1 X123.80995 Y181.61727 Z63.40000 E1.69517 F2400.00000
G1 X107.07674 Y181.33396 Z63.40000 E0.55228 F2400.00000
G1 X107.94605 Y129.97266 Z63.40000 E1.69517 F2400.00000
G1 X114.43917 Y130.08189 Z63.40000 E0.21430 F2400.00000
G1 X124.67926 Y130.25598 Z63.40000 E0.33797 F2400.00000
G1 X125.06513 Y129.88299 Z63.40000 E0.01771 F2400.00000
G1 X124.18298 Y182.00314 Z63.40000 E1.72021 F2400.00000
G1 X106.69087 Y181.70698 Z63.40000 E0.57732 F2400.00000
G1 X107.57302 Y129.58683 Z63.40000 E1.72021 F2400.00000
G1 X114.44559 Y129.70244 Z63.40000 E0.22683 F2400.00000
G1 X125.06513 Y129.88299 Z63.40000 E0.35050 F2400.00000
G1 X125.45100 Y129.50999 Z63.40000 E0.01771 F2400.00000
G1 X125.40514 Y132.21905 Z63.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 389
G0 X125.45100 Y129.50999 Z63.80000 F20000.00000
G0 X133.78799 Y129.65100 Z63.80000 F20000.00000
G0 X133.78799 Y129.65100 Z63.60000 F20000.00000
G0 X133.78799 Y129.65100 Z63.40000 F20000.00000
; Layers: 390
G0 X133.78799 Y129.65100 Z63.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.35899 Y129.69400 Z63.40000 E0.08485 F2400.00000
G1 X150.14999 Y129.92700 Z63.40000 E0.45517 F2400.00000
G1 X149.25500 Y182.80701 Z63.40000 E1.74529 F2400.00000
G1 X132.89301 Y182.53000 Z63.40000 E0.54002 F2400.00000
G1 X133.78799 Y129.65100 Z63.40000 E1.74526 F2400.00000
G1 X134.53404 Y130.42258 Z63.40000 E0.03542 F2400.00000
G1 X136.34624 Y130.45289 Z63.40000 E0.05981 F2400.00000
G1 X149.37826 Y130.67307 Z63.40000 E0.43012 F2400.00000
G1 X148.50896 Y182.03527 Z63.40000 E1.69520 F2400.00000
G1 X133.66474 Y181.78396 Z63.40000 E0.48993 F2400.00000
G1 X134.53404 Y130.42258 Z63.40000 E1.69517 F2400.00000
G1 X134.16102 Y130.03679 Z63.40000 E0.01771 F2400.00000
G1 X136.35262 Y130.07345 Z63.40000 E0.07233 F2400.00000
G1 X149.76413 Y130.30004 Z63.40000 E0.44264 F2400.00000
G1 X148.88198 Y182.42114 Z63.40000 E1.72024 F2400.00000
G1 X133.27887 Y182.15698 Z63.40000 E0.51498 F2400.00000
G1 X134.16102 Y130.03679 Z63.40000 E1.72021 F2400.00000
G1 X133.78799 Y129.65100 Z63.40000 E0.01771 F2400.00000
G1 X133.89000 Y129.65199 Z63.40000 E0.00330 F2400.00000
; Layers: 391
G0 X133.89000 Y129.65199 Z63.60000 F2400.00000
G1 X136.53700 Y129.69701 Z63.60000 E0.08736 F2400.00000
G1 X150.25500 Y129.92900 Z63.60000 E0.45276 F2400.00000
G1 X149.36000 Y182.80901 Z63.60000 E1.74529 F2400.00000
G1 X132.99500 Y182.53200 Z63.60000 E0.54012 F2400.00000
G1 X133.89000 Y129.65199 Z63.60000 E1.74529 F2400.00000
G1 X134.63605 Y130.42379 Z63.60000 E0.03542 F2400.00000
G1 X136.52413 Y130.45590 Z63.60000 E0.06232 F2400.00000
G1 X149.48327 Y130.67506 Z63.60000 E0.42771 F2400.00000
G1 X148.61395 Y182.03727 Z63.60000 E1.69520 F2400.00000
G1 X133.76673 Y181.78595 Z63.60000 E0.49003 F2400.00000
G1 X134.63605 Y130.42379 Z63.60000 E1.69519 F2400.00000
G1 X134.26302 Y130.03789 Z63.60000 E0.01771 F2400.00000
G1 X136.53057 Y130.07645 Z63.60000 E0.07484 F2400.00000
G1 X149.86914 Y130.30203 Z63.60000 E0.44024 F2400.00000
G1 X148.98698 Y182.42314 Z63.60000 E1.72024 F2400.00000
G1 X133.38086 Y182.15897 Z63.60000 E0.51508 F2400.00000
G1 X134.26302 Y130.03789 Z63.60000 E1.72024 F2400.00000
G1 X133.89000 Y129.65199 Z63.60000 E0.01771 F2400.00000
G1 X136.53700 Y129.69701 Z63.60000 E-0.74259 F2400.00000
G1 X136.59906 Y129.69806 Z63.60000 E-0.01741 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 392
G0 X133.89000 Y129.65199 Z64.00000 F20000.00000
G0 X125.34900 Y129.50800 Z64.00000 F20000.00000
G0 X125.34900 Y129.50800 Z63.80000 F20000.00000
G0 X125.34900 Y129.50800 Z63.60000 F20000.00000
; Layers: 393
G0 X125.34900 Y129.50800 Z63.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.45400 Y182.38699 Z63.60000 E1.74526 F2400.00000
G1 X106.19900 Y182.07800 Z63.60000 E0.60250 F2400.00000
G1 X107.09400 Y129.19901 Z63.60000 E1.74526 F2400.00000
G1 X114.40800 Y129.32300 Z63.60000 E0.24140 F2400.00000
G1 X125.34900 Y129.50800 Z63.60000 E0.36110 F2400.00000
G1 X124.57726 Y130.25406 Z63.60000 E0.03542 F2400.00000
G1 X123.70796 Y181.61526 Z63.60000 E1.69516 F2400.00000
G1 X106.97073 Y181.33196 Z63.60000 E0.55241 F2400.00000
G1 X107.84005 Y129.97076 Z63.60000 E1.69516 F2400.00000
G1 X114.39515 Y130.08189 Z63.60000 E0.21635 F2400.00000
G1 X124.57726 Y130.25406 Z63.60000 E0.33606 F2400.00000
G1 X124.96313 Y129.88103 Z63.60000 E0.01771 F2400.00000
G1 X124.08098 Y182.00113 Z63.60000 E1.72021 F2400.00000
G1 X106.58487 Y181.70498 Z63.60000 E0.57745 F2400.00000
G1 X107.46702 Y129.58488 Z63.60000 E1.72021 F2400.00000
G1 X114.40157 Y129.70244 Z63.60000 E0.22887 F2400.00000
G1 X124.96313 Y129.88103 Z63.60000 E0.34858 F2400.00000
G1 X125.34900 Y129.50800 Z63.60000 E0.01771 F2400.00000
G1 X125.24700 Y129.50600 Z63.60000 E0.00330 F2400.00000
; Layers: 394
G0 X125.24700 Y129.50600 Z63.80000 F2400.00000
G1 X124.35200 Y182.38600 Z63.80000 E1.74529 F2400.00000
G1 X106.09300 Y182.07700 Z63.80000 E0.60263 F2400.00000
G1 X106.98800 Y129.19701 Z63.80000 E1.74529 F2400.00000
G1 X114.36500 Y129.32201 Z63.80000 E0.24348 F2400.00000
G1 X125.24700 Y129.50600 Z63.80000 E0.35916 F2400.00000
G1 X124.47527 Y130.25206 Z63.80000 E0.03542 F2400.00000
G1 X123.60595 Y181.61427 Z63.80000 E1.69520 F2400.00000
G1 X106.86474 Y181.33095 Z63.80000 E0.55254 F2400.00000
G1 X107.73405 Y129.96876 Z63.80000 E1.69520 F2400.00000
G1 X114.35215 Y130.08090 Z63.80000 E0.21843 F2400.00000
G1 X124.47527 Y130.25206 Z63.80000 E0.33411 F2400.00000
G1 X124.86113 Y129.87903 Z63.80000 E0.01771 F2400.00000
G1 X123.97897 Y182.00013 Z63.80000 E1.72024 F2400.00000
G1 X106.47887 Y181.70397 Z63.80000 E0.57759 F2400.00000
G1 X107.36102 Y129.58288 Z63.80000 E1.72024 F2400.00000
G1 X114.35858 Y129.70145 Z63.80000 E0.23095 F2400.00000
G1 X124.86113 Y129.87903 Z63.80000 E0.34663 F2400.00000
G1 X125.24700 Y129.50600 Z63.80000 E0.01771 F2400.00000
G1 X125.20115 Y132.21506 Z63.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 395
G0 X125.24700 Y129.50600 Z64.20000 F20000.00000
G0 X133.99200 Y129.65401 Z64.20000 F20000.00000
G0 X133.99200 Y129.65401 Z64.00000 F20000.00000
G0 X133.99200 Y129.65401 Z63.80000 F20000.00000
; Layers: 396
G0 X133.99200 Y129.65401 Z63.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.71500 Y129.70000 Z63.80000 E0.08987 F2400.00000
G1 X150.36000 Y129.93100 Z63.80000 E0.45035 F2400.00000
G1 X149.46500 Y182.81100 Z63.80000 E1.74529 F2400.00000
G1 X133.09700 Y182.53400 Z63.80000 E0.54022 F2400.00000
G1 X133.99200 Y129.65401 Z63.80000 E1.74529 F2400.00000
G1 X134.73805 Y130.42572 Z63.80000 E0.03542 F2400.00000
G1 X136.70216 Y130.45889 Z63.80000 E0.06482 F2400.00000
G1 X149.58826 Y130.67704 Z63.80000 E0.42530 F2400.00000
G1 X148.71895 Y182.03927 Z63.80000 E1.69520 F2400.00000
G1 X133.86874 Y181.78795 Z63.80000 E0.49013 F2400.00000
G1 X134.73805 Y130.42572 Z63.80000 E1.69520 F2400.00000
G1 X134.36503 Y130.03986 Z63.80000 E0.01771 F2400.00000
G1 X136.70858 Y130.07944 Z63.80000 E0.07735 F2400.00000
G1 X149.97413 Y130.30402 Z63.80000 E0.43783 F2400.00000
G1 X149.09197 Y182.42514 Z63.80000 E1.72024 F2400.00000
G1 X133.48287 Y182.16097 Z63.80000 E0.51517 F2400.00000
G1 X134.36503 Y130.03986 Z63.80000 E1.72024 F2400.00000
G1 X133.99200 Y129.65401 Z63.80000 E0.01771 F2400.00000
G1 X134.09300 Y129.65601 Z63.80000 E0.00327 F2400.00000
; Layers: 397
G0 X134.09300 Y129.65601 Z64.00000 F2400.00000
G1 X136.89200 Y129.70300 Z64.00000 E0.09238 F2400.00000
G1 X150.46400 Y129.93300 Z64.00000 E0.44794 F2400.00000
G1 X149.56900 Y182.81200 Z64.00000 E1.74526 F2400.00000
G1 X133.19901 Y182.53500 Z64.00000 E0.54029 F2400.00000
G1 X134.09300 Y129.65601 Z64.00000 E1.74526 F2400.00000
G1 X134.83907 Y130.42764 Z64.00000 E0.03542 F2400.00000
G1 X136.87920 Y130.46189 Z64.00000 E0.06733 F2400.00000
G1 X149.69227 Y130.67903 Z64.00000 E0.42289 F2400.00000
G1 X148.82295 Y182.04026 Z64.00000 E1.69516 F2400.00000
G1 X133.97073 Y181.78895 Z64.00000 E0.49019 F2400.00000
G1 X134.83907 Y130.42764 Z64.00000 E1.69517 F2400.00000
G1 X134.46603 Y130.04182 Z64.00000 E0.01771 F2400.00000
G1 X136.88560 Y130.08245 Z64.00000 E0.07986 F2400.00000
G1 X150.07814 Y130.30601 Z64.00000 E0.43542 F2400.00000
G1 X149.19598 Y182.42613 Z64.00000 E1.72021 F2400.00000
G1 X133.58487 Y182.16198 Z64.00000 E0.51524 F2400.00000
G1 X134.46603 Y130.04182 Z64.00000 E1.72021 F2400.00000
G1 X134.09300 Y129.65601 Z64.00000 E0.01771 F2400.00000
G1 X136.80207 Y129.70149 Z64.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 398
G0 X134.09300 Y129.65601 Z64.40000 F20000.00000
G0 X125.14500 Y129.50400 Z64.40000 F20000.00000
G0 X125.14500 Y129.50400 Z64.20000 F20000.00000
G0 X125.14500 Y129.50400 Z64.00000 F20000.00000
; Layers: 399
G0 X125.14500 Y129.50400 Z64.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.25000 Y182.38400 Z64.00000 E1.74529 F2400.00000
G1 X105.98700 Y182.07500 Z64.00000 E0.60277 F2400.00000
G1 X106.88200 Y129.19501 Z64.00000 E1.74529 F2400.00000
G1 X114.32100 Y129.32100 Z64.00000 E0.24552 F2400.00000
G1 X125.14500 Y129.50400 Z64.00000 E0.35724 F2400.00000
G1 X124.37326 Y130.25006 Z64.00000 E0.03542 F2400.00000
G1 X123.50395 Y181.61227 Z64.00000 E1.69520 F2400.00000
G1 X106.75874 Y181.32895 Z64.00000 E0.55267 F2400.00000
G1 X107.62805 Y129.96675 Z64.00000 E1.69520 F2400.00000
G1 X114.30816 Y130.07989 Z64.00000 E0.22048 F2400.00000
G1 X124.37326 Y130.25006 Z64.00000 E0.33220 F2400.00000
G1 X124.75913 Y129.87703 Z64.00000 E0.01771 F2400.00000
G1 X123.87698 Y181.99814 Z64.00000 E1.72024 F2400.00000
G1 X106.37287 Y181.70197 Z64.00000 E0.57772 F2400.00000
G1 X107.25503 Y129.58088 Z64.00000 E1.72024 F2400.00000
G1 X114.31458 Y129.70044 Z64.00000 E0.23300 F2400.00000
G1 X124.75913 Y129.87703 Z64.00000 E0.34472 F2400.00000
G1 X125.14500 Y129.50400 Z64.00000 E0.01771 F2400.00000
G1 X125.04300 Y129.50301 Z64.00000 E0.00330 F2400.00000
; Layers: 400
G0 X125.04300 Y129.50301 Z64.20000 F2400.00000
G1 X124.14800 Y182.38200 Z64.20000 E1.74526 F2400.00000
G1 X105.88200 Y182.07300 Z64.20000 E0.60286 F2400.00000
G1 X106.77600 Y129.19299 Z64.20000 E1.74529 F2400.00000
G1 X114.27800 Y129.32001 Z64.20000 E0.24760 F2400.00000
G1 X125.04300 Y129.50301 Z64.20000 E0.35530 F2400.00000
G1 X124.27126 Y130.24900 Z64.20000 E0.03542 F2400.00000
G1 X123.40196 Y181.61027 Z64.20000 E1.69516 F2400.00000
G1 X106.65373 Y181.32694 Z64.20000 E0.55277 F2400.00000
G1 X107.52206 Y129.96473 Z64.20000 E1.69520 F2400.00000
G1 X114.26513 Y130.07890 Z64.20000 E0.22255 F2400.00000
G1 X124.27126 Y130.24900 Z64.20000 E0.33025 F2400.00000
G1 X124.65713 Y129.87600 Z64.20000 E0.01771 F2400.00000
G1 X123.77498 Y181.99614 Z64.20000 E1.72021 F2400.00000
G1 X106.26786 Y181.69997 Z64.20000 E0.57782 F2400.00000
G1 X107.14903 Y129.57886 Z64.20000 E1.72024 F2400.00000
G1 X114.27156 Y129.69945 Z64.20000 E0.23508 F2400.00000
G1 X124.65713 Y129.87600 Z64.20000 E0.34277 F2400.00000
G1 X125.04300 Y129.50301 Z64.20000 E0.01771 F2400.00000
G1 X124.99715 Y132.21207 Z64.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 401
G0 X125.04300 Y129.50301 Z64.60000 F20000.00000
G0 X134.19501 Y129.65700 Z64.60000 F20000.00000
G0 X134.19501 Y129.65700 Z64.40000 F20000.00000
G0 X134.19501 Y129.65700 Z64.20000 F20000.00000
; Layers: 402
G0 X134.19501 Y129.65700 Z64.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.07001 Y129.70599 Z64.20000 E0.09489 F2400.00000
G1 X150.56900 Y129.93500 Z64.20000 E0.44553 F2400.00000
G1 X149.67400 Y182.81400 Z64.20000 E1.74526 F2400.00000
G1 X133.30000 Y182.53700 Z64.20000 E0.54042 F2400.00000
G1 X134.19501 Y129.65700 Z64.20000 E1.74529 F2400.00000
G1 X134.94105 Y130.42882 Z64.20000 E0.03542 F2400.00000
G1 X137.05710 Y130.46488 Z64.20000 E0.06984 F2400.00000
G1 X149.79726 Y130.68101 Z64.20000 E0.42049 F2400.00000
G1 X148.92795 Y182.04227 Z64.20000 E1.69516 F2400.00000
G1 X134.07174 Y181.79095 Z64.20000 E0.49033 F2400.00000
G1 X134.94105 Y130.42882 Z64.20000 E1.69519 F2400.00000
G1 X134.56803 Y130.04291 Z64.20000 E0.01771 F2400.00000
G1 X137.06356 Y130.08544 Z64.20000 E0.08236 F2400.00000
G1 X150.18313 Y130.30801 Z64.20000 E0.43301 F2400.00000
G1 X149.30097 Y182.42813 Z64.20000 E1.72021 F2400.00000
G1 X133.68587 Y182.16398 Z64.20000 E0.51537 F2400.00000
G1 X134.56803 Y130.04291 Z64.20000 E1.72024 F2400.00000
G1 X134.19501 Y129.65700 Z64.20000 E0.01771 F2400.00000
G1 X134.29700 Y129.65900 Z64.20000 E0.00330 F2400.00000
; Layers: 403
G0 X134.29700 Y129.65900 Z64.40000 F2400.00000
G1 X137.24800 Y129.70900 Z64.40000 E0.09740 F2400.00000
G1 X150.67300 Y129.93600 Z64.40000 E0.44309 F2400.00000
G1 X149.77901 Y182.81599 Z64.40000 E1.74529 F2400.00000
G1 X133.40199 Y182.53900 Z64.40000 E0.54052 F2400.00000
G1 X134.29700 Y129.65900 Z64.40000 E1.74529 F2400.00000
G1 X135.04304 Y130.43075 Z64.40000 E0.03542 F2400.00000
G1 X137.23516 Y130.46789 Z64.40000 E0.07235 F2400.00000
G1 X149.90128 Y130.68206 Z64.40000 E0.41804 F2400.00000
G1 X149.03295 Y182.04427 Z64.40000 E1.69519 F2400.00000
G1 X134.17373 Y181.79295 Z64.40000 E0.49042 F2400.00000
G1 X135.04304 Y130.43075 Z64.40000 E1.69520 F2400.00000
G1 X134.67002 Y130.04487 Z64.40000 E0.01771 F2400.00000
G1 X137.24158 Y130.08845 Z64.40000 E0.08487 F2400.00000
G1 X150.28714 Y130.30903 Z64.40000 E0.43057 F2400.00000
G1 X149.40598 Y182.43013 Z64.40000 E1.72024 F2400.00000
G1 X133.78786 Y182.16597 Z64.40000 E0.51547 F2400.00000
G1 X134.67002 Y130.04487 Z64.40000 E1.72024 F2400.00000
G1 X134.29700 Y129.65900 Z64.40000 E0.01771 F2400.00000
G1 X137.00606 Y129.70490 Z64.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 404
G0 X134.29700 Y129.65900 Z64.80000 F20000.00000
G0 X124.94100 Y129.50101 Z64.80000 F20000.00000
G0 X124.94100 Y129.50101 Z64.60000 F20000.00000
G0 X124.94100 Y129.50101 Z64.40000 F20000.00000
; Layers: 405
G0 X124.94100 Y129.50101 Z64.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.04600 Y182.38000 Z64.40000 E1.74526 F2400.00000
G1 X105.77600 Y182.07100 Z64.40000 E0.60300 F2400.00000
G1 X106.67100 Y129.19200 Z64.40000 E1.74526 F2400.00000
G1 X114.23500 Y129.32001 Z64.40000 E0.24965 F2400.00000
G1 X124.94100 Y129.50101 Z64.40000 E0.35335 F2400.00000
G1 X124.16927 Y130.24707 Z64.40000 E0.03542 F2400.00000
G1 X123.29995 Y181.60828 Z64.40000 E1.69516 F2400.00000
G1 X106.54774 Y181.32494 Z64.40000 E0.55290 F2400.00000
G1 X107.41704 Y129.96374 Z64.40000 E1.69516 F2400.00000
G1 X114.22216 Y130.07890 Z64.40000 E0.22460 F2400.00000
G1 X124.16927 Y130.24707 Z64.40000 E0.32830 F2400.00000
G1 X124.55513 Y129.87404 Z64.40000 E0.01771 F2400.00000
G1 X123.67297 Y181.99414 Z64.40000 E1.72021 F2400.00000
G1 X106.16187 Y181.69797 Z64.40000 E0.57795 F2400.00000
G1 X107.04402 Y129.57787 Z64.40000 E1.72021 F2400.00000
G1 X114.22858 Y129.69945 Z64.40000 E0.23712 F2400.00000
G1 X124.55513 Y129.87404 Z64.40000 E0.34082 F2400.00000
G1 X124.94100 Y129.50101 Z64.40000 E0.01771 F2400.00000
G1 X124.83900 Y129.49899 Z64.40000 E0.00330 F2400.00000
; Layers: 406
G0 X124.83900 Y129.49899 Z64.60000 F2400.00000
G1 X123.94400 Y182.37900 Z64.60000 E1.74529 F2400.00000
G1 X105.67000 Y182.06900 Z64.60000 E0.60313 F2400.00000
G1 X106.56500 Y129.19000 Z64.60000 E1.74526 F2400.00000
G1 X114.19100 Y129.31900 Z64.60000 E0.25169 F2400.00000
G1 X124.83900 Y129.49899 Z64.60000 E0.35143 F2400.00000
G1 X124.06726 Y130.24506 Z64.60000 E0.03542 F2400.00000
G1 X123.19795 Y181.60723 Z64.60000 E1.69519 F2400.00000
G1 X106.44173 Y181.32298 Z64.60000 E0.55303 F2400.00000
G1 X107.31105 Y129.96173 Z64.60000 E1.69516 F2400.00000
G1 X114.17817 Y130.07789 Z64.60000 E0.22665 F2400.00000
G1 X124.06726 Y130.24506 Z64.60000 E0.32639 F2400.00000
G1 X124.45313 Y129.87202 Z64.60000 E0.01771 F2400.00000
G1 X123.57098 Y181.99312 Z64.60000 E1.72024 F2400.00000
G1 X106.05587 Y181.69599 Z64.60000 E0.57808 F2400.00000
G1 X106.93803 Y129.57587 Z64.60000 E1.72021 F2400.00000
G1 X114.18459 Y129.69845 Z64.60000 E0.23917 F2400.00000
G1 X124.45313 Y129.87202 Z64.60000 E0.33891 F2400.00000
G1 X124.83900 Y129.49899 Z64.60000 E0.01771 F2400.00000
G1 X124.79315 Y132.20805 Z64.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 407
G0 X124.83900 Y129.49899 Z65.00000 F20000.00000
G0 X134.39900 Y129.66100 Z65.00000 F20000.00000
G0 X134.39900 Y129.66100 Z64.80000 F20000.00000
G0 X134.39900 Y129.66100 Z64.60000 F20000.00000
; Layers: 408
G0 X134.39900 Y129.66100 Z64.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.42500 Y129.71201 Z64.60000 E0.09987 F2400.00000
G1 X150.77800 Y129.93800 Z64.60000 E0.44071 F2400.00000
G1 X149.88300 Y182.81799 Z64.60000 E1.74529 F2400.00000
G1 X133.50400 Y182.53999 Z64.60000 E0.54058 F2400.00000
G1 X134.39900 Y129.66100 Z64.60000 E1.74526 F2400.00000
G1 X135.14505 Y130.43268 Z64.60000 E0.03542 F2400.00000
G1 X137.41218 Y130.47090 Z64.60000 E0.07483 F2400.00000
G1 X150.00626 Y130.68405 Z64.60000 E0.41566 F2400.00000
G1 X149.13695 Y182.04622 Z64.60000 E1.69519 F2400.00000
G1 X134.27573 Y181.79398 Z64.60000 E0.49049 F2400.00000
G1 X135.14505 Y130.43268 Z64.60000 E1.69517 F2400.00000
G1 X134.77203 Y130.04684 Z64.60000 E0.01771 F2400.00000
G1 X137.41859 Y130.09145 Z64.60000 E0.08735 F2400.00000
G1 X150.39213 Y130.31103 Z64.60000 E0.42819 F2400.00000
G1 X149.50997 Y182.43211 Z64.60000 E1.72024 F2400.00000
G1 X133.88987 Y182.16699 Z64.60000 E0.51554 F2400.00000
G1 X134.77203 Y130.04684 Z64.60000 E1.72021 F2400.00000
G1 X134.39900 Y129.66100 Z64.60000 E0.01771 F2400.00000
G1 X134.50101 Y129.66299 Z64.60000 E0.00330 F2400.00000
; Layers: 409
G0 X134.50101 Y129.66299 Z64.80000 F2400.00000
G1 X137.60300 Y129.71500 Z64.80000 E0.10238 F2400.00000
G1 X150.88300 Y129.94000 Z64.80000 E0.43830 F2400.00000
G1 X149.98801 Y182.81900 Z64.80000 E1.74526 F2400.00000
G1 X133.60600 Y182.54201 Z64.80000 E0.54068 F2400.00000
G1 X134.50101 Y129.66299 Z64.80000 E1.74526 F2400.00000
G1 X135.24706 Y130.43461 Z64.80000 E0.03542 F2400.00000
G1 X137.59021 Y130.47389 Z64.80000 E0.07733 F2400.00000
G1 X150.11126 Y130.68604 Z64.80000 E0.41325 F2400.00000
G1 X149.24196 Y182.04728 Z64.80000 E1.69516 F2400.00000
G1 X134.37774 Y181.79595 Z64.80000 E0.49059 F2400.00000
G1 X135.24706 Y130.43461 Z64.80000 E1.69517 F2400.00000
G1 X134.87403 Y130.04880 Z64.80000 E0.01771 F2400.00000
G1 X137.59660 Y130.09444 Z64.80000 E0.08986 F2400.00000
G1 X150.49713 Y130.31302 Z64.80000 E0.42578 F2400.00000
G1 X149.61498 Y182.43314 Z64.80000 E1.72021 F2400.00000
G1 X133.99187 Y182.16898 Z64.80000 E0.51564 F2400.00000
G1 X134.87403 Y130.04880 Z64.80000 E1.72021 F2400.00000
G1 X134.50101 Y129.66299 Z64.80000 E0.01771 F2400.00000
G1 X137.21007 Y129.70841 Z64.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 410
G0 X134.50101 Y129.66299 Z65.20000 F20000.00000
G0 X124.73700 Y129.49699 Z65.20000 F20000.00000
G0 X124.73700 Y129.49699 Z65.00000 F20000.00000
G0 X124.73700 Y129.49699 Z64.80000 F20000.00000
; Layers: 411
G0 X124.73700 Y129.49699 Z64.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.84200 Y182.37700 Z64.80000 E1.74529 F2400.00000
G1 X105.56400 Y182.06799 Z64.80000 E0.60326 F2400.00000
G1 X106.45900 Y129.18800 Z64.80000 E1.74529 F2400.00000
G1 X114.14800 Y129.31799 Z64.80000 E0.25377 F2400.00000
G1 X124.73700 Y129.49699 Z64.80000 E0.34949 F2400.00000
G1 X123.96526 Y130.24306 Z64.80000 E0.03542 F2400.00000
G1 X123.09596 Y181.60528 Z64.80000 E1.69520 F2400.00000
G1 X106.33574 Y181.32193 Z64.80000 E0.55317 F2400.00000
G1 X107.20505 Y129.95972 Z64.80000 E1.69520 F2400.00000
G1 X114.13517 Y130.07688 Z64.80000 E0.22873 F2400.00000
G1 X123.96526 Y130.24306 Z64.80000 E0.32444 F2400.00000
G1 X124.35113 Y129.87003 Z64.80000 E0.01771 F2400.00000
G1 X123.46898 Y181.99114 Z64.80000 E1.72024 F2400.00000
G1 X105.94987 Y181.69496 Z64.80000 E0.57821 F2400.00000
G1 X106.83202 Y129.57386 Z64.80000 E1.72024 F2400.00000
G1 X114.14159 Y129.69744 Z64.80000 E0.24125 F2400.00000
G1 X124.35113 Y129.87003 Z64.80000 E0.33696 F2400.00000
G1 X124.73700 Y129.49699 Z64.80000 E0.01771 F2400.00000
G1 X124.63400 Y129.49600 Z64.80000 E0.00333 F2400.00000
; Layers: 412
G0 X124.63400 Y129.49600 Z65.00000 F2400.00000
G1 X123.74000 Y182.37500 Z65.00000 E1.74526 F2400.00000
G1 X105.45800 Y182.06599 Z65.00000 E0.60339 F2400.00000
G1 X106.35300 Y129.18600 Z65.00000 E1.74529 F2400.00000
G1 X114.10400 Y129.31700 Z65.00000 E0.25582 F2400.00000
G1 X124.63400 Y129.49600 Z65.00000 E0.34754 F2400.00000
G1 X123.86228 Y130.24199 Z65.00000 E0.03542 F2400.00000
G1 X122.99394 Y181.60328 Z65.00000 E1.69516 F2400.00000
G1 X106.22974 Y181.31993 Z65.00000 E0.55330 F2400.00000
G1 X107.09904 Y129.95772 Z65.00000 E1.69520 F2400.00000
G1 X114.09113 Y130.07589 Z65.00000 E0.23077 F2400.00000
G1 X123.86228 Y130.24199 Z65.00000 E0.32249 F2400.00000
G1 X124.24814 Y129.86900 Z65.00000 E0.01771 F2400.00000
G1 X123.36697 Y181.98914 Z65.00000 E1.72021 F2400.00000
G1 X105.84387 Y181.69296 Z65.00000 E0.57834 F2400.00000
G1 X106.72602 Y129.57186 Z65.00000 E1.72024 F2400.00000
G1 X114.09756 Y129.69645 Z65.00000 E0.24330 F2400.00000
G1 X124.24814 Y129.86900 Z65.00000 E0.33502 F2400.00000
G1 X124.63400 Y129.49600 Z65.00000 E0.01771 F2400.00000
G1 X124.58820 Y132.20506 Z65.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 413
G0 X124.63400 Y129.49600 Z65.40000 F20000.00000
G0 X134.60201 Y129.66400 Z65.40000 F20000.00000
G0 X134.60201 Y129.66400 Z65.20000 F20000.00000
G0 X134.60201 Y129.66400 Z65.00000 F20000.00000
; Layers: 414
G0 X134.60201 Y129.66400 Z65.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.78101 Y129.71800 Z65.00000 E0.10492 F2400.00000
G1 X150.98700 Y129.94200 Z65.00000 E0.43586 F2400.00000
G1 X150.09200 Y182.82100 Z65.00000 E1.74526 F2400.00000
G1 X133.70700 Y182.54401 Z65.00000 E0.54078 F2400.00000
G1 X134.60201 Y129.66400 Z65.00000 E1.74529 F2400.00000
G1 X135.34805 Y130.43578 Z65.00000 E0.03542 F2400.00000
G1 X137.76812 Y130.47689 Z65.00000 E0.07987 F2400.00000
G1 X150.21526 Y130.68802 Z65.00000 E0.41081 F2400.00000
G1 X149.34595 Y182.04928 Z65.00000 E1.69516 F2400.00000
G1 X134.47874 Y181.79794 Z65.00000 E0.49069 F2400.00000
G1 X135.34805 Y130.43578 Z65.00000 E1.69519 F2400.00000
G1 X134.97503 Y130.04989 Z65.00000 E0.01771 F2400.00000
G1 X137.77457 Y130.09745 Z65.00000 E0.09240 F2400.00000
G1 X150.60113 Y130.31501 Z65.00000 E0.42334 F2400.00000
G1 X149.71897 Y182.43514 Z65.00000 E1.72021 F2400.00000
G1 X134.09287 Y182.17098 Z65.00000 E0.51574 F2400.00000
G1 X134.97503 Y130.04989 Z65.00000 E1.72024 F2400.00000
G1 X134.60201 Y129.66400 Z65.00000 E0.01771 F2400.00000
G1 X134.70399 Y129.66600 Z65.00000 E0.00330 F2400.00000
; Layers: 415
G0 X134.70399 Y129.66600 Z65.20000 F2400.00000
G1 X137.95799 Y129.72099 Z65.20000 E0.10740 F2400.00000
G1 X151.09200 Y129.94299 Z65.20000 E0.43348 F2400.00000
G1 X150.19701 Y182.82300 Z65.20000 E1.74529 F2400.00000
G1 X133.80901 Y182.54601 Z65.20000 E0.54088 F2400.00000
G1 X134.70399 Y129.66600 Z65.20000 E1.74529 F2400.00000
G1 X135.45004 Y130.43772 Z65.20000 E0.03542 F2400.00000
G1 X137.94517 Y130.47988 Z65.20000 E0.08235 F2400.00000
G1 X150.32026 Y130.68906 Z65.20000 E0.40844 F2400.00000
G1 X149.45096 Y182.05128 Z65.20000 E1.69520 F2400.00000
G1 X134.58074 Y181.79994 Z65.20000 E0.49079 F2400.00000
G1 X135.45004 Y130.43772 Z65.20000 E1.69520 F2400.00000
G1 X135.07702 Y130.05186 Z65.20000 E0.01771 F2400.00000
G1 X137.95158 Y130.10044 Z65.20000 E0.09487 F2400.00000
G1 X150.70613 Y130.31603 Z65.20000 E0.42096 F2400.00000
G1 X149.82398 Y182.43714 Z65.20000 E1.72024 F2400.00000
G1 X134.19487 Y182.17297 Z65.20000 E0.51583 F2400.00000
G1 X135.07702 Y130.05186 Z65.20000 E1.72024 F2400.00000
G1 X134.70399 Y129.66600 Z65.20000 E0.01771 F2400.00000
G1 X137.41306 Y129.71178 Z65.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 416
G0 X134.70399 Y129.66600 Z65.60000 F20000.00000
G0 X124.53200 Y129.49400 Z65.60000 F20000.00000
G0 X124.53200 Y129.49400 Z65.40000 F20000.00000
G0 X124.53200 Y129.49400 Z65.20000 F20000.00000
; Layers: 417
G0 X124.53200 Y129.49400 Z65.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.63700 Y182.37399 Z65.20000 E1.74529 F2400.00000
G1 X105.35300 Y182.06400 Z65.20000 E0.60346 F2400.00000
G1 X106.24800 Y129.18500 Z65.20000 E1.74526 F2400.00000
G1 X114.06100 Y129.31700 Z65.20000 E0.25787 F2400.00000
G1 X124.53200 Y129.49400 Z65.20000 E0.34559 F2400.00000
G1 X123.76026 Y130.24007 Z65.20000 E0.03542 F2400.00000
G1 X122.89095 Y181.60223 Z65.20000 E1.69519 F2400.00000
G1 X106.12473 Y181.31797 Z65.20000 E0.55336 F2400.00000
G1 X106.99405 Y129.95671 Z65.20000 E1.69516 F2400.00000
G1 X114.04817 Y130.07589 Z65.20000 E0.23282 F2400.00000
G1 X123.76026 Y130.24007 Z65.20000 E0.32054 F2400.00000
G1 X124.14613 Y129.86703 Z65.20000 E0.01771 F2400.00000
G1 X123.26398 Y181.98811 Z65.20000 E1.72024 F2400.00000
G1 X105.73886 Y181.69098 Z65.20000 E0.57841 F2400.00000
G1 X106.62102 Y129.57085 Z65.20000 E1.72021 F2400.00000
G1 X114.05458 Y129.69645 Z65.20000 E0.24534 F2400.00000
G1 X124.14613 Y129.86703 Z65.20000 E0.33307 F2400.00000
G1 X124.53200 Y129.49400 Z65.20000 E0.01771 F2400.00000
G1 X124.43000 Y129.49200 Z65.20000 E0.00330 F2400.00000
; Layers: 418
G0 X124.43000 Y129.49200 Z65.40000 F2400.00000
G1 X123.53500 Y182.37199 Z65.40000 E1.74529 F2400.00000
G1 X105.24700 Y182.06200 Z65.40000 E0.60359 F2400.00000
G1 X106.14200 Y129.18300 Z65.40000 E1.74526 F2400.00000
G1 X114.01800 Y129.31599 Z65.40000 E0.25995 F2400.00000
G1 X124.43000 Y129.49200 Z65.40000 E0.34365 F2400.00000
G1 X123.65826 Y130.23807 Z65.40000 E0.03542 F2400.00000
G1 X122.78896 Y181.60024 Z65.40000 E1.69519 F2400.00000
G1 X106.01874 Y181.31597 Z65.40000 E0.55350 F2400.00000
G1 X106.88805 Y129.95470 Z65.40000 E1.69516 F2400.00000
G1 X114.00518 Y130.07489 Z65.40000 E0.23490 F2400.00000
G1 X123.65826 Y130.23807 Z65.40000 E0.31860 F2400.00000
G1 X124.04413 Y129.86504 Z65.40000 E0.01771 F2400.00000
G1 X123.16198 Y181.98612 Z65.40000 E1.72024 F2400.00000
G1 X105.63287 Y181.68898 Z65.40000 E0.57854 F2400.00000
G1 X106.51502 Y129.56885 Z65.40000 E1.72021 F2400.00000
G1 X114.01159 Y129.69544 Z65.40000 E0.24742 F2400.00000
G1 X124.04413 Y129.86504 Z65.40000 E0.33112 F2400.00000
G1 X124.43000 Y129.49200 Z65.40000 E0.01771 F2400.00000
G1 X124.38415 Y132.20106 Z65.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 419
G0 X124.43000 Y129.49200 Z65.80000 F20000.00000
G0 X134.80600 Y129.66800 Z65.80000 F20000.00000
G0 X134.80600 Y129.66800 Z65.60000 F20000.00000
G0 X134.80600 Y129.66800 Z65.40000 F20000.00000
; Layers: 420
G0 X134.80600 Y129.66800 Z65.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.13600 Y129.72400 Z65.40000 E0.10991 F2400.00000
G1 X151.19600 Y129.94501 Z65.40000 E0.43104 F2400.00000
G1 X150.30200 Y182.82500 Z65.40000 E1.74529 F2400.00000
G1 X133.91100 Y182.54700 Z65.40000 E0.54098 F2400.00000
G1 X134.80600 Y129.66800 Z65.40000 E1.74526 F2400.00000
G1 X135.55205 Y130.43965 Z65.40000 E0.03542 F2400.00000
G1 X138.12320 Y130.48289 Z65.40000 E0.08486 F2400.00000
G1 X150.42428 Y130.69106 Z65.40000 E0.40599 F2400.00000
G1 X149.55594 Y182.05323 Z65.40000 E1.69519 F2400.00000
G1 X134.68273 Y181.80098 Z65.40000 E0.49089 F2400.00000
G1 X135.55205 Y130.43965 Z65.40000 E1.69517 F2400.00000
G1 X135.17902 Y130.05383 Z65.40000 E0.01771 F2400.00000
G1 X138.12960 Y130.10345 Z65.40000 E0.09738 F2400.00000
G1 X150.81014 Y130.31803 Z65.40000 E0.41852 F2400.00000
G1 X149.92897 Y182.43912 Z65.40000 E1.72024 F2400.00000
G1 X134.29686 Y182.17399 Z65.40000 E0.51593 F2400.00000
G1 X135.17902 Y130.05383 Z65.40000 E1.72021 F2400.00000
G1 X134.80600 Y129.66800 Z65.40000 E0.01771 F2400.00000
G1 X134.90800 Y129.67000 Z65.40000 E0.00330 F2400.00000
; Layers: 421
G0 X134.90800 Y129.67000 Z65.60000 F2400.00000
G1 X138.31400 Y129.72701 Z65.60000 E0.11241 F2400.00000
G1 X151.30099 Y129.94701 Z65.60000 E0.42863 F2400.00000
G1 X150.40601 Y182.82700 Z65.60000 E1.74529 F2400.00000
G1 X134.01300 Y182.54900 Z65.60000 E0.54105 F2400.00000
G1 X134.90800 Y129.67000 Z65.60000 E1.74526 F2400.00000
G1 X135.65405 Y130.44159 Z65.60000 E0.03542 F2400.00000
G1 X138.30122 Y130.48590 Z65.60000 E0.08737 F2400.00000
G1 X150.52926 Y130.69304 Z65.60000 E0.40358 F2400.00000
G1 X149.65996 Y182.05523 Z65.60000 E1.69520 F2400.00000
G1 X134.78474 Y181.80297 Z65.60000 E0.49095 F2400.00000
G1 X135.65405 Y130.44159 Z65.60000 E1.69517 F2400.00000
G1 X135.28103 Y130.05579 Z65.60000 E0.01771 F2400.00000
G1 X138.30761 Y130.10645 Z65.60000 E0.09989 F2400.00000
G1 X150.91513 Y130.32002 Z65.60000 E0.41611 F2400.00000
G1 X150.03298 Y182.44112 Z65.60000 E1.72024 F2400.00000
G1 X134.39887 Y182.17599 Z65.60000 E0.51600 F2400.00000
G1 X135.28103 Y130.05579 Z65.60000 E1.72021 F2400.00000
G1 X134.90800 Y129.67000 Z65.60000 E0.01771 F2400.00000
G1 X137.61707 Y129.71534 Z65.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 422
G0 X134.90800 Y129.67000 Z66.00000 F20000.00000
G0 X124.32800 Y129.49001 Z66.00000 F20000.00000
G0 X124.32800 Y129.49001 Z65.80000 F20000.00000
G0 X124.32800 Y129.49001 Z65.60000 F20000.00000
; Layers: 423
G0 X124.32800 Y129.49001 Z65.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.43300 Y182.37000 Z65.60000 E1.74529 F2400.00000
G1 X105.14100 Y182.06100 Z65.60000 E0.60372 F2400.00000
G1 X106.03600 Y129.18100 Z65.60000 E1.74529 F2400.00000
G1 X113.97400 Y129.31500 Z65.60000 E0.26199 F2400.00000
G1 X124.32800 Y129.49001 Z65.60000 E0.34173 F2400.00000
G1 X123.55627 Y130.23607 Z65.60000 E0.03542 F2400.00000
G1 X122.68695 Y181.59828 Z65.60000 E1.69520 F2400.00000
G1 X105.91273 Y181.31493 Z65.60000 E0.55363 F2400.00000
G1 X106.78205 Y129.95270 Z65.60000 E1.69520 F2400.00000
G1 X113.96118 Y130.07389 Z65.60000 E0.23695 F2400.00000
G1 X123.55627 Y130.23607 Z65.60000 E0.31668 F2400.00000
G1 X123.94213 Y129.86304 Z65.60000 E0.01771 F2400.00000
G1 X123.05997 Y181.98414 Z65.60000 E1.72024 F2400.00000
G1 X105.52687 Y181.68797 Z65.60000 E0.57868 F2400.00000
G1 X106.40903 Y129.56685 Z65.60000 E1.72024 F2400.00000
G1 X113.96759 Y129.69445 Z65.60000 E0.24947 F2400.00000
G1 X123.94213 Y129.86304 Z65.60000 E0.32921 F2400.00000
G1 X124.32800 Y129.49001 Z65.60000 E0.01771 F2400.00000
G1 X124.22600 Y129.48900 Z65.60000 E0.00330 F2400.00000
; Layers: 424
G0 X124.22600 Y129.48900 Z65.80000 F2400.00000
G1 X123.33100 Y182.36800 Z65.80000 E1.74526 F2400.00000
G1 X105.03500 Y182.05901 Z65.80000 E0.60385 F2400.00000
G1 X105.93000 Y129.17900 Z65.80000 E1.74529 F2400.00000
G1 X113.93100 Y129.31500 Z65.80000 E0.26407 F2400.00000
G1 X124.22600 Y129.48900 Z65.80000 E0.33978 F2400.00000
G1 X123.45426 Y130.23506 Z65.80000 E0.03542 F2400.00000
G1 X122.58495 Y181.59629 Z65.80000 E1.69516 F2400.00000
G1 X105.80674 Y181.31293 Z65.80000 E0.55376 F2400.00000
G1 X106.67605 Y129.95079 Z65.80000 E1.69519 F2400.00000
G1 X113.91814 Y130.07389 Z65.80000 E0.23902 F2400.00000
G1 X123.45426 Y130.23506 Z65.80000 E0.31474 F2400.00000
G1 X123.84013 Y129.86203 Z65.80000 E0.01771 F2400.00000
G1 X122.95798 Y181.98214 Z65.80000 E1.72021 F2400.00000
G1 X105.42087 Y181.68597 Z65.80000 E0.57881 F2400.00000
G1 X106.30302 Y129.56490 Z65.80000 E1.72024 F2400.00000
G1 X113.92457 Y129.69445 Z65.80000 E0.25155 F2400.00000
G1 X123.84013 Y129.86203 Z65.80000 E0.32726 F2400.00000
G1 X124.22600 Y129.48900 Z65.80000 E0.01771 F2400.00000
G1 X124.18015 Y132.19806 Z65.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 425
G0 X124.22600 Y129.48900 Z66.20000 F20000.00000
G0 X135.00900 Y129.67101 Z66.20000 F20000.00000
G0 X135.00900 Y129.67101 Z66.00000 F20000.00000
G0 X135.00900 Y129.67101 Z65.80000 F20000.00000
; Layers: 426
G0 X135.00900 Y129.67101 Z65.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.49100 Y129.73000 Z65.80000 E0.11492 F2400.00000
G1 X151.40601 Y129.94901 Z65.80000 E0.42626 F2400.00000
G1 X150.51100 Y182.82800 Z65.80000 E1.74526 F2400.00000
G1 X134.11501 Y182.55099 Z65.80000 E0.54115 F2400.00000
G1 X135.00900 Y129.67101 Z65.80000 E1.74529 F2400.00000
G1 X135.75506 Y130.44275 Z65.80000 E0.03542 F2400.00000
G1 X138.47813 Y130.48889 Z65.80000 E0.08987 F2400.00000
G1 X150.63427 Y130.69503 Z65.80000 E0.40121 F2400.00000
G1 X149.76495 Y182.05629 Z65.80000 E1.69516 F2400.00000
G1 X134.88673 Y181.80492 Z65.80000 E0.49105 F2400.00000
G1 X135.75506 Y130.44275 Z65.80000 E1.69519 F2400.00000
G1 X135.38203 Y130.05688 Z65.80000 E0.01771 F2400.00000
G1 X138.48457 Y130.10944 Z65.80000 E0.10240 F2400.00000
G1 X151.02014 Y130.32202 Z65.80000 E0.41373 F2400.00000
G1 X150.13798 Y182.44215 Z65.80000 E1.72021 F2400.00000
G1 X134.50087 Y182.17796 Z65.80000 E0.51610 F2400.00000
G1 X135.38203 Y130.05688 Z65.80000 E1.72024 F2400.00000
G1 X135.00900 Y129.67101 Z65.80000 E0.01771 F2400.00000
G1 X135.11099 Y129.67300 Z65.80000 E0.00330 F2400.00000
; Layers: 427
G0 X135.11099 Y129.67300 Z66.00000 F2400.00000
G1 X138.66901 Y129.73300 Z66.00000 E0.11743 F2400.00000
G1 X151.50999 Y129.95100 Z66.00000 E0.42381 F2400.00000
G1 X150.61501 Y182.83000 Z66.00000 E1.74526 F2400.00000
G1 X134.21600 Y182.55299 Z66.00000 E0.54124 F2400.00000
G1 X135.11099 Y129.67300 Z66.00000 E1.74529 F2400.00000
G1 X135.85704 Y130.44469 Z66.00000 E0.03542 F2400.00000
G1 X138.65617 Y130.49189 Z66.00000 E0.09238 F2400.00000
G1 X150.73826 Y130.69701 Z66.00000 E0.39877 F2400.00000
G1 X149.86896 Y182.05829 Z66.00000 E1.69516 F2400.00000
G1 X134.98774 Y181.80692 Z66.00000 E0.49115 F2400.00000
G1 X135.85704 Y130.44469 Z66.00000 E1.69520 F2400.00000
G1 X135.48402 Y130.05885 Z66.00000 E0.01771 F2400.00000
G1 X138.66259 Y130.11245 Z66.00000 E0.10491 F2400.00000
G1 X151.12413 Y130.32401 Z66.00000 E0.41129 F2400.00000
G1 X150.24198 Y182.44415 Z66.00000 E1.72021 F2400.00000
G1 X134.60187 Y182.17996 Z66.00000 E0.51620 F2400.00000
G1 X135.48402 Y130.05885 Z66.00000 E1.72024 F2400.00000
G1 X135.11099 Y129.67300 Z66.00000 E0.01771 F2400.00000
G1 X137.82005 Y129.71869 Z66.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 428
G0 X135.11099 Y129.67300 Z66.40000 F20000.00000
G0 X124.12400 Y129.48700 Z66.40000 F20000.00000
G0 X124.12400 Y129.48700 Z66.20000 F20000.00000
G0 X124.12400 Y129.48700 Z66.00000 F20000.00000
; Layers: 429
G0 X124.12400 Y129.48700 Z66.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.22900 Y182.36700 Z66.00000 E1.74529 F2400.00000
G1 X104.92900 Y182.05701 Z66.00000 E0.60399 F2400.00000
G1 X105.82400 Y129.17700 Z66.00000 E1.74529 F2400.00000
G1 X113.88700 Y129.31400 Z66.00000 E0.26612 F2400.00000
G1 X124.12400 Y129.48700 Z66.00000 E0.33787 F2400.00000
G1 X123.35226 Y130.23307 Z66.00000 E0.03542 F2400.00000
G1 X122.48295 Y181.59526 Z66.00000 E1.69520 F2400.00000
G1 X105.70074 Y181.31097 Z66.00000 E0.55389 F2400.00000
G1 X106.57004 Y129.94879 Z66.00000 E1.69519 F2400.00000
G1 X113.87414 Y130.07289 Z66.00000 E0.24107 F2400.00000
G1 X123.35226 Y130.23307 Z66.00000 E0.31282 F2400.00000
G1 X123.73813 Y129.86003 Z66.00000 E0.01771 F2400.00000
G1 X122.85597 Y181.98113 Z66.00000 E1.72024 F2400.00000
G1 X105.31487 Y181.68399 Z66.00000 E0.57894 F2400.00000
G1 X106.19702 Y129.56289 Z66.00000 E1.72024 F2400.00000
G1 X113.88057 Y129.69344 Z66.00000 E0.25359 F2400.00000
G1 X123.73813 Y129.86003 Z66.00000 E0.32535 F2400.00000
G1 X124.12400 Y129.48700 Z66.00000 E0.01771 F2400.00000
G1 X124.02200 Y129.48500 Z66.00000 E0.00330 F2400.00000
; Layers: 430
G0 X124.02200 Y129.48500 Z66.20000 F2400.00000
G1 X123.12700 Y182.36501 Z66.20000 E1.74529 F2400.00000
G1 X104.82400 Y182.05499 Z66.20000 E0.60409 F2400.00000
G1 X105.71900 Y129.17599 Z66.20000 E1.74526 F2400.00000
G1 X113.84400 Y129.31300 Z66.20000 E0.26816 F2400.00000
G1 X124.02200 Y129.48500 Z66.20000 E0.33592 F2400.00000
G1 X123.25027 Y130.23107 Z66.20000 E0.03542 F2400.00000
G1 X122.38095 Y181.59326 Z66.20000 E1.69520 F2400.00000
G1 X105.59573 Y181.30896 Z66.20000 E0.55399 F2400.00000
G1 X106.46505 Y129.94768 Z66.20000 E1.69516 F2400.00000
G1 X113.83119 Y130.07190 Z66.20000 E0.24312 F2400.00000
G1 X123.25027 Y130.23107 Z66.20000 E0.31087 F2400.00000
G1 X123.63614 Y129.85803 Z66.20000 E0.01771 F2400.00000
G1 X122.75398 Y181.97913 Z66.20000 E1.72024 F2400.00000
G1 X105.20987 Y181.68197 Z66.20000 E0.57904 F2400.00000
G1 X106.09203 Y129.56184 Z66.20000 E1.72021 F2400.00000
G1 X113.83760 Y129.69245 Z66.20000 E0.25564 F2400.00000
G1 X123.63614 Y129.85803 Z66.20000 E0.32340 F2400.00000
G1 X124.02200 Y129.48500 Z66.20000 E0.01771 F2400.00000
G1 X123.97615 Y132.19406 Z66.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 431
G0 X124.02200 Y129.48500 Z66.60000 F20000.00000
G0 X135.21300 Y129.67500 Z66.60000 F20000.00000
G0 X135.21300 Y129.67500 Z66.40000 F20000.00000
G0 X135.21300 Y129.67500 Z66.20000 F20000.00000
; Layers: 432
G0 X135.21300 Y129.67500 Z66.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.84700 Y129.73599 Z66.20000 E0.11994 F2400.00000
G1 X151.61501 Y129.95200 Z66.20000 E0.42140 F2400.00000
G1 X150.72000 Y182.83200 Z66.20000 E1.74529 F2400.00000
G1 X134.31799 Y182.55400 Z66.20000 E0.54134 F2400.00000
G1 X135.21300 Y129.67500 Z66.20000 E1.74526 F2400.00000
G1 X135.95905 Y130.44663 Z66.20000 E0.03542 F2400.00000
G1 X138.83421 Y130.49488 Z66.20000 E0.09489 F2400.00000
G1 X150.84327 Y130.69805 Z66.20000 E0.39636 F2400.00000
G1 X149.97395 Y182.06025 Z66.20000 E1.69520 F2400.00000
G1 X135.08973 Y181.80797 Z66.20000 E0.49125 F2400.00000
G1 X135.95905 Y130.44663 Z66.20000 E1.69517 F2400.00000
G1 X135.58602 Y130.06082 Z66.20000 E0.01771 F2400.00000
G1 X138.84061 Y130.11544 Z66.20000 E0.10742 F2400.00000
G1 X151.22914 Y130.32502 Z66.20000 E0.40888 F2400.00000
G1 X150.34698 Y182.44612 Z66.20000 E1.72024 F2400.00000
G1 X134.70386 Y182.18099 Z66.20000 E0.51630 F2400.00000
G1 X135.58602 Y130.06082 Z66.20000 E1.72021 F2400.00000
G1 X135.21300 Y129.67500 Z66.20000 E0.01771 F2400.00000
G1 X135.31500 Y129.67599 Z66.20000 E0.00330 F2400.00000
; Layers: 433
G0 X135.31500 Y129.67599 Z66.40000 F2400.00000
G1 X139.02400 Y129.73900 Z66.40000 E0.12241 F2400.00000
G1 X151.72000 Y129.95399 Z66.40000 E0.41903 F2400.00000
G1 X150.82500 Y182.83400 Z66.40000 E1.74529 F2400.00000
G1 X134.42000 Y182.55600 Z66.40000 E0.54144 F2400.00000
G1 X135.31500 Y129.67599 Z66.40000 E1.74529 F2400.00000
G1 X136.06105 Y130.44778 Z66.40000 E0.03542 F2400.00000
G1 X139.01113 Y130.49789 Z66.40000 E0.09737 F2400.00000
G1 X150.94827 Y130.70003 Z66.40000 E0.39398 F2400.00000
G1 X150.07895 Y182.06225 Z66.40000 E1.69520 F2400.00000
G1 X135.19173 Y181.80997 Z66.40000 E0.49135 F2400.00000
G1 X136.06105 Y130.44778 Z66.40000 E1.69520 F2400.00000
G1 X135.68803 Y130.06189 Z66.40000 E0.01771 F2400.00000
G1 X139.01757 Y130.11844 Z66.40000 E0.10989 F2400.00000
G1 X151.33413 Y130.32701 Z66.40000 E0.40650 F2400.00000
G1 X150.45197 Y182.44812 Z66.40000 E1.72024 F2400.00000
G1 X134.80587 Y182.18298 Z66.40000 E0.51640 F2400.00000
G1 X135.68803 Y130.06189 Z66.40000 E1.72024 F2400.00000
G1 X135.31500 Y129.67599 Z66.40000 E0.01771 F2400.00000
G1 X138.02406 Y129.72201 Z66.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 434
G0 X135.31500 Y129.67599 Z66.80000 F20000.00000
G0 X123.92000 Y129.48399 Z66.80000 F20000.00000
G0 X123.92000 Y129.48399 Z66.60000 F20000.00000
G0 X123.92000 Y129.48399 Z66.40000 F20000.00000
; Layers: 435
G0 X123.92000 Y129.48399 Z66.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.02500 Y182.36301 Z66.40000 E1.74526 F2400.00000
G1 X104.71800 Y182.05299 Z66.40000 E0.60422 F2400.00000
G1 X105.61300 Y129.17400 Z66.40000 E1.74526 F2400.00000
G1 X113.80000 Y129.31200 Z66.40000 E0.27021 F2400.00000
G1 X123.92000 Y129.48399 Z66.40000 E0.33401 F2400.00000
G1 X123.14826 Y130.22999 Z66.40000 E0.03542 F2400.00000
G1 X122.27895 Y181.59126 Z66.40000 E1.69516 F2400.00000
G1 X105.48974 Y181.30695 Z66.40000 E0.55412 F2400.00000
G1 X106.35905 Y129.94568 Z66.40000 E1.69516 F2400.00000
G1 X113.78716 Y130.07089 Z66.40000 E0.24516 F2400.00000
G1 X123.14826 Y130.22999 Z66.40000 E0.30896 F2400.00000
G1 X123.53413 Y129.85699 Z66.40000 E0.01771 F2400.00000
G1 X122.65198 Y181.97714 Z66.40000 E1.72021 F2400.00000
G1 X105.10387 Y181.67997 Z66.40000 E0.57917 F2400.00000
G1 X105.98602 Y129.55984 Z66.40000 E1.72021 F2400.00000
G1 X113.79358 Y129.69144 Z66.40000 E0.25769 F2400.00000
G1 X123.53413 Y129.85699 Z66.40000 E0.32148 F2400.00000
G1 X123.92000 Y129.48399 Z66.40000 E0.01771 F2400.00000
G1 X123.81700 Y129.48199 Z66.40000 E0.00333 F2400.00000
; Layers: 436
G0 X123.81700 Y129.48199 Z66.60000 F2400.00000
G1 X122.92300 Y182.36099 Z66.60000 E1.74526 F2400.00000
G1 X104.61200 Y182.05200 Z66.60000 E0.60435 F2400.00000
G1 X105.50700 Y129.17200 Z66.60000 E1.74529 F2400.00000
G1 X113.75700 Y129.31200 Z66.60000 E0.27229 F2400.00000
G1 X123.81700 Y129.48199 Z66.60000 E0.33203 F2400.00000
G1 X123.04528 Y130.22806 Z66.60000 E0.03542 F2400.00000
G1 X122.17693 Y181.58929 Z66.60000 E1.69516 F2400.00000
G1 X105.38374 Y181.30592 Z66.60000 E0.55425 F2400.00000
G1 X106.25305 Y129.94377 Z66.60000 E1.69519 F2400.00000
G1 X113.74415 Y130.07089 Z66.60000 E0.24724 F2400.00000
G1 X123.04528 Y130.22806 Z66.60000 E0.30698 F2400.00000
G1 X123.43114 Y129.85503 Z66.60000 E0.01771 F2400.00000
G1 X122.54997 Y181.97514 Z66.60000 E1.72021 F2400.00000
G1 X104.99787 Y181.67896 Z66.60000 E0.57930 F2400.00000
G1 X105.88003 Y129.55788 Z66.60000 E1.72024 F2400.00000
G1 X113.75058 Y129.69144 Z66.60000 E0.25977 F2400.00000
G1 X123.43114 Y129.85503 Z66.60000 E0.31950 F2400.00000
G1 X123.81700 Y129.48199 Z66.60000 E0.01771 F2400.00000
G1 X123.77120 Y132.19105 Z66.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 437
G0 X123.81700 Y129.48199 Z67.00000 F20000.00000
G0 X135.41701 Y129.67799 Z67.00000 F20000.00000
G0 X135.41701 Y129.67799 Z66.80000 F20000.00000
G0 X135.41701 Y129.67799 Z66.60000 F20000.00000
; Layers: 438
G0 X135.41701 Y129.67799 Z66.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.20200 Y129.74200 Z66.60000 E0.12492 F2400.00000
G1 X151.82401 Y129.95599 Z66.60000 E0.41659 F2400.00000
G1 X150.92900 Y182.83501 Z66.60000 E1.74526 F2400.00000
G1 X134.52200 Y182.55800 Z66.60000 E0.54151 F2400.00000
G1 X135.41701 Y129.67799 Z66.60000 E1.74529 F2400.00000
G1 X136.16305 Y130.44972 Z66.60000 E0.03542 F2400.00000
G1 X139.18915 Y130.50090 Z66.60000 E0.09988 F2400.00000
G1 X151.05227 Y130.70202 Z66.60000 E0.39154 F2400.00000
G1 X150.18295 Y182.06330 Z66.60000 E1.69517 F2400.00000
G1 X135.29374 Y181.81192 Z66.60000 E0.49141 F2400.00000
G1 X136.16305 Y130.44972 Z66.60000 E1.69520 F2400.00000
G1 X135.79003 Y130.06386 Z66.60000 E0.01771 F2400.00000
G1 X139.19557 Y130.12145 Z66.60000 E0.11240 F2400.00000
G1 X151.43814 Y130.32901 Z66.60000 E0.40406 F2400.00000
G1 X150.55598 Y182.44915 Z66.60000 E1.72021 F2400.00000
G1 X134.90787 Y182.18496 Z66.60000 E0.51646 F2400.00000
G1 X135.79003 Y130.06386 Z66.60000 E1.72024 F2400.00000
G1 X135.41701 Y129.67799 Z66.60000 E0.01771 F2400.00000
G1 X135.51801 Y129.67999 Z66.60000 E0.00327 F2400.00000
; Layers: 439
G0 X135.51801 Y129.67999 Z66.80000 F2400.00000
G1 X139.38000 Y129.74500 Z66.80000 E0.12746 F2400.00000
G1 X151.92900 Y129.95799 Z66.80000 E0.41418 F2400.00000
G1 X151.03400 Y182.83701 Z66.80000 E1.74526 F2400.00000
G1 X134.62300 Y182.55901 Z66.80000 E0.54164 F2400.00000
G1 X135.51801 Y129.67999 Z66.80000 E1.74526 F2400.00000
G1 X136.26405 Y130.45166 Z66.80000 E0.03542 F2400.00000
G1 X139.36718 Y130.50389 Z66.80000 E0.10242 F2400.00000
G1 X151.15727 Y130.70400 Z66.80000 E0.38913 F2400.00000
G1 X150.28795 Y182.06526 Z66.80000 E1.69516 F2400.00000
G1 X135.39474 Y181.81297 Z66.80000 E0.49155 F2400.00000
G1 X136.26405 Y130.45166 Z66.80000 E1.69517 F2400.00000
G1 X135.89103 Y130.06582 Z66.80000 E0.01771 F2400.00000
G1 X139.37359 Y130.12444 Z66.80000 E0.11494 F2400.00000
G1 X151.54313 Y130.33100 Z66.80000 E0.40165 F2400.00000
G1 X150.66097 Y182.45113 Z66.80000 E1.72021 F2400.00000
G1 X135.00887 Y182.18599 Z66.80000 E0.51659 F2400.00000
G1 X135.89103 Y130.06582 Z66.80000 E1.72021 F2400.00000
G1 X135.51801 Y129.67999 Z66.80000 E0.01771 F2400.00000
G1 X138.22707 Y129.72559 Z66.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 440
G0 X135.51801 Y129.67999 Z67.20000 F20000.00000
G0 X123.71500 Y129.48000 Z67.20000 F20000.00000
G0 X123.71500 Y129.48000 Z67.00000 F20000.00000
G0 X123.71500 Y129.48000 Z66.80000 F20000.00000
; Layers: 441
G0 X123.71500 Y129.48000 Z66.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.82000 Y182.36000 Z66.80000 E1.74529 F2400.00000
G1 X104.50600 Y182.05000 Z66.80000 E0.60445 F2400.00000
G1 X105.40100 Y129.17000 Z66.80000 E1.74529 F2400.00000
G1 X113.71400 Y129.31100 Z66.80000 E0.27437 F2400.00000
G1 X123.71500 Y129.48000 Z66.80000 E0.33008 F2400.00000
G1 X122.94326 Y130.22606 Z66.80000 E0.03542 F2400.00000
G1 X122.07395 Y181.58826 Z66.80000 E1.69520 F2400.00000
G1 X105.27773 Y181.30396 Z66.80000 E0.55435 F2400.00000
G1 X106.14705 Y129.94176 Z66.80000 E1.69520 F2400.00000
G1 X113.70115 Y130.06990 Z66.80000 E0.24932 F2400.00000
G1 X122.94326 Y130.22606 Z66.80000 E0.30503 F2400.00000
G1 X123.32913 Y129.85303 Z66.80000 E0.01771 F2400.00000
G1 X122.44698 Y181.97413 Z66.80000 E1.72024 F2400.00000
G1 X104.89186 Y181.67698 Z66.80000 E0.57940 F2400.00000
G1 X105.77402 Y129.55588 Z66.80000 E1.72024 F2400.00000
G1 X113.70757 Y129.69045 Z66.80000 E0.26184 F2400.00000
G1 X123.32913 Y129.85303 Z66.80000 E0.31756 F2400.00000
G1 X123.71500 Y129.48000 Z66.80000 E0.01771 F2400.00000
G1 X123.61300 Y129.47800 Z66.80000 E0.00330 F2400.00000
; Layers: 442
G0 X123.61300 Y129.47800 Z67.00000 F2400.00000
G1 X122.71800 Y182.35800 Z67.00000 E1.74529 F2400.00000
G1 X104.40100 Y182.04800 Z67.00000 E0.60455 F2400.00000
G1 X105.29500 Y129.16800 Z67.00000 E1.74529 F2400.00000
G1 X113.67000 Y129.31000 Z67.00000 E0.27641 F2400.00000
G1 X123.61300 Y129.47800 Z67.00000 E0.32817 F2400.00000
G1 X122.84126 Y130.22407 Z67.00000 E0.03542 F2400.00000
G1 X121.97196 Y181.58627 Z67.00000 E1.69520 F2400.00000
G1 X105.17272 Y181.30196 Z67.00000 E0.55445 F2400.00000
G1 X106.04106 Y129.93976 Z67.00000 E1.69519 F2400.00000
G1 X113.65715 Y130.06889 Z67.00000 E0.25137 F2400.00000
G1 X122.84126 Y130.22407 Z67.00000 E0.30312 F2400.00000
G1 X123.22713 Y129.85103 Z67.00000 E0.01771 F2400.00000
G1 X122.34498 Y181.97213 Z67.00000 E1.72024 F2400.00000
G1 X104.78686 Y181.67498 Z67.00000 E0.57950 F2400.00000
G1 X105.66803 Y129.55388 Z67.00000 E1.72024 F2400.00000
G1 X113.66358 Y129.68944 Z67.00000 E0.26389 F2400.00000
G1 X123.22713 Y129.85103 Z67.00000 E0.31564 F2400.00000
G1 X123.61300 Y129.47800 Z67.00000 E0.01771 F2400.00000
G1 X123.56715 Y132.18706 Z67.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 443
G0 X123.61300 Y129.47800 Z67.40000 F20000.00000
G0 X135.62000 Y129.68201 Z67.40000 F20000.00000
G0 X135.62000 Y129.68201 Z67.20000 F20000.00000
G0 X135.62000 Y129.68201 Z67.00000 F20000.00000
; Layers: 444
G0 X135.62000 Y129.68201 Z67.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.55701 Y129.74800 Z67.00000 E0.12994 F2400.00000
G1 X152.03300 Y129.95900 Z67.00000 E0.41177 F2400.00000
G1 X151.13901 Y182.83900 Z67.00000 E1.74529 F2400.00000
G1 X134.72501 Y182.56100 Z67.00000 E0.54174 F2400.00000
G1 X135.62000 Y129.68201 Z67.00000 E1.74526 F2400.00000
G1 X136.36604 Y130.45362 Z67.00000 E0.03542 F2400.00000
G1 X139.54423 Y130.50689 Z67.00000 E0.10489 F2400.00000
G1 X151.26128 Y130.70506 Z67.00000 E0.38672 F2400.00000
G1 X150.39295 Y182.06726 Z67.00000 E1.69519 F2400.00000
G1 X135.49674 Y181.81497 Z67.00000 E0.49165 F2400.00000
G1 X136.36604 Y130.45362 Z67.00000 E1.69517 F2400.00000
G1 X135.99302 Y130.06781 Z67.00000 E0.01771 F2400.00000
G1 X139.55062 Y130.12745 Z67.00000 E0.11742 F2400.00000
G1 X151.64714 Y130.33203 Z67.00000 E0.39924 F2400.00000
G1 X150.76598 Y182.45313 Z67.00000 E1.72024 F2400.00000
G1 X135.11087 Y182.18799 Z67.00000 E0.51669 F2400.00000
G1 X135.99302 Y130.06781 Z67.00000 E1.72021 F2400.00000
G1 X135.62000 Y129.68201 Z67.00000 E0.01771 F2400.00000
G1 X135.72200 Y129.68300 Z67.00000 E0.00330 F2400.00000
; Layers: 445
G0 X135.72200 Y129.68300 Z67.20000 F2400.00000
G1 X139.73500 Y129.75101 Z67.20000 E0.13245 F2400.00000
G1 X152.13800 Y129.96100 Z67.20000 E0.40936 F2400.00000
G1 X151.24300 Y182.84100 Z67.20000 E1.74529 F2400.00000
G1 X134.82700 Y182.56300 Z67.20000 E0.54181 F2400.00000
G1 X135.72200 Y129.68300 Z67.20000 E1.74529 F2400.00000
G1 X136.46805 Y130.45475 Z67.20000 E0.03542 F2400.00000
G1 X139.72215 Y130.50990 Z67.20000 E0.10740 F2400.00000
G1 X151.36626 Y130.70704 Z67.20000 E0.38431 F2400.00000
G1 X150.49695 Y182.06926 Z67.20000 E1.69520 F2400.00000
G1 X135.59873 Y181.81696 Z67.20000 E0.49171 F2400.00000
G1 X136.46805 Y130.45475 Z67.20000 E1.69520 F2400.00000
G1 X136.09502 Y130.06887 Z67.20000 E0.01771 F2400.00000
G1 X139.72857 Y130.13045 Z67.20000 E0.11992 F2400.00000
G1 X151.75213 Y130.33402 Z67.20000 E0.39683 F2400.00000
G1 X150.86997 Y182.45513 Z67.20000 E1.72024 F2400.00000
G1 X135.21286 Y182.18998 Z67.20000 E0.51676 F2400.00000
G1 X136.09502 Y130.06887 Z67.20000 E1.72024 F2400.00000
G1 X135.72200 Y129.68300 Z67.20000 E0.01771 F2400.00000
G1 X138.43106 Y129.72891 Z67.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 446
G0 X135.72200 Y129.68300 Z67.60000 F20000.00000
G0 X123.51100 Y129.47701 Z67.60000 F20000.00000
G0 X123.51100 Y129.47701 Z67.40000 F20000.00000
G0 X123.51100 Y129.47701 Z67.20000 F20000.00000
; Layers: 447
G0 X123.51100 Y129.47701 Z67.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.61600 Y182.35600 Z67.20000 E1.74526 F2400.00000
G1 X104.29500 Y182.04601 Z67.20000 E0.60468 F2400.00000
G1 X105.19000 Y129.16701 Z67.20000 E1.74526 F2400.00000
G1 X113.62700 Y129.30901 Z67.20000 E0.27846 F2400.00000
G1 X123.51100 Y129.47701 Z67.20000 E0.32622 F2400.00000
G1 X122.73927 Y130.22300 Z67.20000 E0.03542 F2400.00000
G1 X121.86995 Y181.58427 Z67.20000 E1.69516 F2400.00000
G1 X105.06673 Y181.29995 Z67.20000 E0.55459 F2400.00000
G1 X105.93605 Y129.93867 Z67.20000 E1.69517 F2400.00000
G1 X113.61416 Y130.06790 Z67.20000 E0.25341 F2400.00000
G1 X122.73927 Y130.22300 Z67.20000 E0.30117 F2400.00000
G1 X123.12513 Y129.85000 Z67.20000 E0.01771 F2400.00000
G1 X122.24297 Y181.97014 Z67.20000 E1.72021 F2400.00000
G1 X104.68087 Y181.67298 Z67.20000 E0.57963 F2400.00000
G1 X105.56303 Y129.55284 Z67.20000 E1.72021 F2400.00000
G1 X113.62058 Y129.68845 Z67.20000 E0.26594 F2400.00000
G1 X123.12513 Y129.85000 Z67.20000 E0.31370 F2400.00000
G1 X123.51100 Y129.47701 Z67.20000 E0.01771 F2400.00000
G1 X123.40900 Y129.47501 Z67.20000 E0.00330 F2400.00000
; Layers: 448
G0 X123.40900 Y129.47501 Z67.40000 F2400.00000
G1 X122.51400 Y182.35500 Z67.40000 E1.74529 F2400.00000
G1 X104.18900 Y182.04401 Z67.40000 E0.60481 F2400.00000
G1 X105.08400 Y129.16499 Z67.40000 E1.74526 F2400.00000
G1 X113.58300 Y129.30901 Z67.40000 E0.28051 F2400.00000
G1 X123.40900 Y129.47501 Z67.40000 E0.32430 F2400.00000
G1 X122.63726 Y130.22108 Z67.40000 E0.03542 F2400.00000
G1 X121.76795 Y181.58323 Z67.40000 E1.69519 F2400.00000
G1 X104.96074 Y181.29799 Z67.40000 E0.55472 F2400.00000
G1 X105.83005 Y129.93674 Z67.40000 E1.69516 F2400.00000
G1 X113.57016 Y130.06790 Z67.40000 E0.25546 F2400.00000
G1 X122.63726 Y130.22108 Z67.40000 E0.29926 F2400.00000
G1 X123.02313 Y129.84804 Z67.40000 E0.01771 F2400.00000
G1 X122.14098 Y181.96911 Z67.40000 E1.72024 F2400.00000
G1 X104.57487 Y181.67100 Z67.40000 E0.57976 F2400.00000
G1 X105.45702 Y129.55087 Z67.40000 E1.72021 F2400.00000
G1 X113.57658 Y129.68845 Z67.40000 E0.26798 F2400.00000
G1 X123.02313 Y129.84804 Z67.40000 E0.31178 F2400.00000
G1 X123.40900 Y129.47501 Z67.40000 E0.01771 F2400.00000
G1 X123.36315 Y132.18407 Z67.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 449
G0 X123.40900 Y129.47501 Z67.80000 F20000.00000
G0 X135.82401 Y129.68500 Z67.80000 F20000.00000
G0 X135.82401 Y129.68500 Z67.60000 F20000.00000
G0 X135.82401 Y129.68500 Z67.40000 F20000.00000
; Layers: 450
G0 X135.82401 Y129.68500 Z67.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.91299 Y129.75400 Z67.40000 E0.13496 F2400.00000
G1 X152.24300 Y129.96300 Z67.40000 E0.40695 F2400.00000
G1 X151.34801 Y182.84200 Z67.40000 E1.74526 F2400.00000
G1 X134.92900 Y182.56500 Z67.40000 E0.54190 F2400.00000
G1 X135.82401 Y129.68500 Z67.40000 E1.74529 F2400.00000
G1 X136.57005 Y130.45669 Z67.40000 E0.03542 F2400.00000
G1 X139.90016 Y130.51289 Z67.40000 E0.10991 F2400.00000
G1 X151.47126 Y130.70903 Z67.40000 E0.38190 F2400.00000
G1 X150.60196 Y182.07030 Z67.40000 E1.69516 F2400.00000
G1 X135.70074 Y181.81891 Z67.40000 E0.49181 F2400.00000
G1 X136.57005 Y130.45669 Z67.40000 E1.69520 F2400.00000
G1 X136.19703 Y130.07085 Z67.40000 E0.01771 F2400.00000
G1 X139.90658 Y130.13344 Z67.40000 E0.12243 F2400.00000
G1 X151.85713 Y130.33601 Z67.40000 E0.39442 F2400.00000
G1 X150.97498 Y182.45615 Z67.40000 E1.72021 F2400.00000
G1 X135.31487 Y182.19196 Z67.40000 E0.51686 F2400.00000
G1 X136.19703 Y130.07085 Z67.40000 E1.72024 F2400.00000
G1 X135.82401 Y129.68500 Z67.40000 E0.01771 F2400.00000
G1 X135.92500 Y129.68700 Z67.40000 E0.00327 F2400.00000
; Layers: 451
G0 X135.92500 Y129.68700 Z67.60000 F2400.00000
G1 X140.09000 Y129.75700 Z67.60000 E0.13746 F2400.00000
G1 X152.34700 Y129.96500 Z67.60000 E0.40454 F2400.00000
G1 X151.45200 Y182.84399 Z67.60000 E1.74526 F2400.00000
G1 X135.03101 Y182.56599 Z67.60000 E0.54197 F2400.00000
G1 X135.92500 Y129.68700 Z67.60000 E1.74526 F2400.00000
G1 X136.67107 Y130.45864 Z67.60000 E0.03542 F2400.00000
G1 X140.07718 Y130.51590 Z67.60000 E0.11242 F2400.00000
G1 X151.57526 Y130.71101 Z67.60000 E0.37949 F2400.00000
G1 X150.70595 Y182.07226 Z67.60000 E1.69516 F2400.00000
G1 X135.80273 Y181.81995 Z67.60000 E0.49188 F2400.00000
G1 X136.67107 Y130.45864 Z67.60000 E1.69517 F2400.00000
G1 X136.29803 Y130.07282 Z67.60000 E0.01771 F2400.00000
G1 X140.08359 Y130.13645 Z67.60000 E0.12494 F2400.00000
G1 X151.96113 Y130.33800 Z67.60000 E0.39202 F2400.00000
G1 X151.07897 Y182.45812 Z67.60000 E1.72021 F2400.00000
G1 X135.41687 Y182.19297 Z67.60000 E0.51692 F2400.00000
G1 X136.29803 Y130.07282 Z67.60000 E1.72021 F2400.00000
G1 X135.92500 Y129.68700 Z67.60000 E0.01771 F2400.00000
G1 X138.63407 Y129.73253 Z67.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 452
G0 X135.92500 Y129.68700 Z68.00000 F20000.00000
G0 X123.30700 Y129.47301 Z68.00000 F20000.00000
G0 X123.30700 Y129.47301 Z67.80000 F20000.00000
G0 X123.30700 Y129.47301 Z67.60000 F20000.00000
; Layers: 453
G0 X123.30700 Y129.47301 Z67.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.41200 Y182.35300 Z67.60000 E1.74529 F2400.00000
G1 X104.08300 Y182.04300 Z67.60000 E0.60494 F2400.00000
G1 X104.97800 Y129.16299 Z67.60000 E1.74529 F2400.00000
G1 X113.54000 Y129.30800 Z67.60000 E0.28259 F2400.00000
G1 X123.30700 Y129.47301 Z67.60000 E0.32236 F2400.00000
G1 X122.53526 Y130.21908 Z67.60000 E0.03542 F2400.00000
G1 X121.66596 Y181.58127 Z67.60000 E1.69520 F2400.00000
G1 X104.85474 Y181.29694 Z67.60000 E0.55485 F2400.00000
G1 X105.72404 Y129.93474 Z67.60000 E1.69520 F2400.00000
G1 X113.52716 Y130.06689 Z67.60000 E0.25754 F2400.00000
G1 X122.53526 Y130.21908 Z67.60000 E0.29731 F2400.00000
G1 X122.92113 Y129.84604 Z67.60000 E0.01771 F2400.00000
G1 X122.03898 Y181.96713 Z67.60000 E1.72024 F2400.00000
G1 X104.46887 Y181.66997 Z67.60000 E0.57990 F2400.00000
G1 X105.35102 Y129.54887 Z67.60000 E1.72024 F2400.00000
G1 X113.53358 Y129.68744 Z67.60000 E0.27006 F2400.00000
G1 X122.92113 Y129.84604 Z67.60000 E0.30983 F2400.00000
G1 X123.30700 Y129.47301 Z67.60000 E0.01771 F2400.00000
G1 X123.20500 Y129.47099 Z67.60000 E0.00330 F2400.00000
; Layers: 454
G0 X123.20500 Y129.47099 Z67.80000 F2400.00000
G1 X122.31000 Y182.35100 Z67.80000 E1.74529 F2400.00000
G1 X103.97700 Y182.04100 Z67.80000 E0.60508 F2400.00000
G1 X104.87200 Y129.16100 Z67.80000 E1.74529 F2400.00000
G1 X113.49700 Y129.30701 Z67.80000 E0.28467 F2400.00000
G1 X123.20500 Y129.47099 Z67.80000 E0.32041 F2400.00000
G1 X122.43327 Y130.21707 Z67.80000 E0.03542 F2400.00000
G1 X121.56395 Y181.57927 Z67.80000 E1.69520 F2400.00000
G1 X104.74873 Y181.29494 Z67.80000 E0.55498 F2400.00000
G1 X105.61805 Y129.93273 Z67.80000 E1.69520 F2400.00000
G1 X113.48417 Y130.06590 Z67.80000 E0.25962 F2400.00000
G1 X122.43327 Y130.21707 Z67.80000 E0.29536 F2400.00000
G1 X122.81913 Y129.84403 Z67.80000 E0.01771 F2400.00000
G1 X121.93697 Y181.96514 Z67.80000 E1.72024 F2400.00000
G1 X104.36287 Y181.66797 Z67.80000 E0.58003 F2400.00000
G1 X105.24503 Y129.54686 Z67.80000 E1.72024 F2400.00000
G1 X113.49059 Y129.68645 Z67.80000 E0.27214 F2400.00000
G1 X122.81913 Y129.84403 Z67.80000 E0.30789 F2400.00000
G1 X123.20500 Y129.47099 Z67.80000 E0.01771 F2400.00000
G1 X123.15915 Y132.18005 Z67.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 455
G0 X123.20500 Y129.47099 Z68.20000 F20000.00000
G0 X136.02699 Y129.68800 Z68.20000 F20000.00000
G0 X136.02699 Y129.68800 Z68.00000 F20000.00000
G0 X136.02699 Y129.68800 Z67.80000 F20000.00000
; Layers: 456
G0 X136.02699 Y129.68800 Z67.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.26801 Y129.75999 Z67.80000 E0.13997 F2400.00000
G1 X152.45200 Y129.96600 Z67.80000 E0.40213 F2400.00000
G1 X151.55701 Y182.84599 Z67.80000 E1.74529 F2400.00000
G1 X135.13200 Y182.56799 Z67.80000 E0.54210 F2400.00000
G1 X136.02699 Y129.68800 Z67.80000 E1.74529 F2400.00000
G1 X136.77304 Y130.45978 Z67.80000 E0.03542 F2400.00000
G1 X140.25515 Y130.51889 Z67.80000 E0.11493 F2400.00000
G1 X151.68026 Y130.71206 Z67.80000 E0.37708 F2400.00000
G1 X150.81096 Y182.07426 Z67.80000 E1.69520 F2400.00000
G1 X135.90374 Y181.82195 Z67.80000 E0.49201 F2400.00000
G1 X136.77304 Y130.45978 Z67.80000 E1.69519 F2400.00000
G1 X136.40002 Y130.07389 Z67.80000 E0.01771 F2400.00000
G1 X140.26158 Y130.13944 Z67.80000 E0.12745 F2400.00000
G1 X152.06613 Y130.33903 Z67.80000 E0.38961 F2400.00000
G1 X151.18398 Y182.46013 Z67.80000 E1.72024 F2400.00000
G1 X135.51787 Y182.19497 Z67.80000 E0.51706 F2400.00000
G1 X136.40002 Y130.07389 Z67.80000 E1.72024 F2400.00000
G1 X136.02699 Y129.68800 Z67.80000 E0.01771 F2400.00000
G1 X136.12900 Y129.69000 Z67.80000 E0.00330 F2400.00000
; Layers: 457
G0 X136.12900 Y129.69000 Z68.00000 F2400.00000
G1 X140.44600 Y129.76300 Z68.00000 E0.14248 F2400.00000
G1 X152.55600 Y129.96800 Z68.00000 E0.39969 F2400.00000
G1 X151.66200 Y182.84801 Z68.00000 E1.74529 F2400.00000
G1 X135.23399 Y182.57001 Z68.00000 E0.54220 F2400.00000
G1 X136.12900 Y129.69000 Z68.00000 E1.74529 F2400.00000
G1 X136.87504 Y130.46173 Z68.00000 E0.03542 F2400.00000
G1 X140.43316 Y130.52189 Z68.00000 E0.11743 F2400.00000
G1 X151.78428 Y130.71405 Z68.00000 E0.37464 F2400.00000
G1 X150.91594 Y182.07627 Z68.00000 E1.69520 F2400.00000
G1 X136.00573 Y181.82396 Z68.00000 E0.49211 F2400.00000
G1 X136.87504 Y130.46173 Z68.00000 E1.69520 F2400.00000
G1 X136.50202 Y130.07586 Z68.00000 E0.01771 F2400.00000
G1 X140.43958 Y130.14245 Z68.00000 E0.12996 F2400.00000
G1 X152.17014 Y130.34102 Z68.00000 E0.38716 F2400.00000
G1 X151.28897 Y182.46214 Z68.00000 E1.72024 F2400.00000
G1 X135.61986 Y182.19698 Z68.00000 E0.51715 F2400.00000
G1 X136.50202 Y130.07586 Z68.00000 E1.72024 F2400.00000
G1 X136.12900 Y129.69000 Z68.00000 E0.01771 F2400.00000
G1 X138.83806 Y129.73581 Z68.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 458
G0 X136.12900 Y129.69000 Z68.40000 F20000.00000
G0 X123.10300 Y129.47000 Z68.40000 F20000.00000
G0 X123.10300 Y129.47000 Z68.20000 F20000.00000
G0 X123.10300 Y129.47000 Z68.00000 F20000.00000
; Layers: 459
G0 X123.10300 Y129.47000 Z68.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.20800 Y182.34900 Z68.00000 E1.74526 F2400.00000
G1 X103.87200 Y182.03900 Z68.00000 E0.60517 F2400.00000
G1 X104.76700 Y129.15900 Z68.00000 E1.74529 F2400.00000
G1 X113.45300 Y129.30600 Z68.00000 E0.28668 F2400.00000
G1 X123.10300 Y129.47000 Z68.00000 E0.31850 F2400.00000
G1 X122.33126 Y130.21600 Z68.00000 E0.03542 F2400.00000
G1 X121.46195 Y181.57728 Z68.00000 E1.69517 F2400.00000
G1 X104.64374 Y181.29294 Z68.00000 E0.55508 F2400.00000
G1 X105.51305 Y129.93073 Z68.00000 E1.69520 F2400.00000
G1 X113.44013 Y130.06489 Z68.00000 E0.26163 F2400.00000
G1 X122.33126 Y130.21600 Z68.00000 E0.29345 F2400.00000
G1 X122.71713 Y129.84300 Z68.00000 E0.01771 F2400.00000
G1 X121.83498 Y181.96314 Z68.00000 E1.72021 F2400.00000
G1 X104.25787 Y181.66597 Z68.00000 E0.58013 F2400.00000
G1 X105.14002 Y129.54486 Z68.00000 E1.72024 F2400.00000
G1 X113.44657 Y129.68545 Z68.00000 E0.27416 F2400.00000
G1 X122.71713 Y129.84300 Z68.00000 E0.30597 F2400.00000
G1 X123.10300 Y129.47000 Z68.00000 E0.01771 F2400.00000
G1 X123.00000 Y129.46800 Z68.00000 E0.00333 F2400.00000
; Layers: 460
G0 X123.00000 Y129.46800 Z68.20000 F2400.00000
G1 X122.10600 Y182.34801 Z68.20000 E1.74529 F2400.00000
G1 X103.76600 Y182.03700 Z68.20000 E0.60531 F2400.00000
G1 X104.66100 Y129.15800 Z68.20000 E1.74526 F2400.00000
G1 X113.41000 Y129.30600 Z68.20000 E0.28876 F2400.00000
G1 X123.00000 Y129.46800 Z68.20000 E0.31652 F2400.00000
G1 X122.22828 Y130.21407 Z68.20000 E0.03542 F2400.00000
G1 X121.35994 Y181.57625 Z68.20000 E1.69519 F2400.00000
G1 X104.53773 Y181.29098 Z68.20000 E0.55521 F2400.00000
G1 X105.40705 Y129.92973 Z68.20000 E1.69516 F2400.00000
G1 X113.39718 Y130.06489 Z68.20000 E0.26371 F2400.00000
G1 X122.22828 Y130.21407 Z68.20000 E0.29147 F2400.00000
G1 X122.61414 Y129.84104 Z68.20000 E0.01771 F2400.00000
G1 X121.73297 Y181.96213 Z68.20000 E1.72024 F2400.00000
G1 X104.15187 Y181.66399 Z68.20000 E0.58026 F2400.00000
G1 X105.03403 Y129.54387 Z68.20000 E1.72021 F2400.00000
G1 X113.40359 Y129.68545 Z68.20000 E0.27624 F2400.00000
G1 X122.61414 Y129.84104 Z68.20000 E0.30399 F2400.00000
G1 X123.00000 Y129.46800 Z68.20000 E0.01771 F2400.00000
G1 X122.95420 Y132.17706 Z68.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 461
G0 X123.00000 Y129.46800 Z68.60000 F20000.00000
G0 X136.23100 Y129.69200 Z68.60000 F20000.00000
G0 X136.23100 Y129.69200 Z68.40000 F20000.00000
G0 X136.23100 Y129.69200 Z68.20000 F20000.00000
; Layers: 462
G0 X136.23100 Y129.69200 Z68.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.62300 Y129.76601 Z68.20000 E0.14496 F2400.00000
G1 X152.66100 Y129.97000 Z68.20000 E0.39731 F2400.00000
G1 X151.76601 Y182.85001 Z68.20000 E1.74529 F2400.00000
G1 X135.33600 Y182.57100 Z68.20000 E0.54227 F2400.00000
G1 X136.23100 Y129.69200 Z68.20000 E1.74526 F2400.00000
G1 X136.97705 Y130.46368 Z68.20000 E0.03542 F2400.00000
G1 X140.61018 Y130.52490 Z68.20000 E0.11991 F2400.00000
G1 X151.88926 Y130.71603 Z68.20000 E0.37226 F2400.00000
G1 X151.01996 Y182.07823 Z68.20000 E1.69520 F2400.00000
G1 X136.10773 Y181.82499 Z68.20000 E0.49217 F2400.00000
G1 X136.97705 Y130.46368 Z68.20000 E1.69517 F2400.00000
G1 X136.60403 Y130.07784 Z68.20000 E0.01771 F2400.00000
G1 X140.61659 Y130.14545 Z68.20000 E0.13243 F2400.00000
G1 X152.27513 Y130.34302 Z68.20000 E0.38479 F2400.00000
G1 X151.39298 Y182.46412 Z68.20000 E1.72024 F2400.00000
G1 X135.72187 Y182.19800 Z68.20000 E0.51722 F2400.00000
G1 X136.60403 Y130.07784 Z68.20000 E1.72021 F2400.00000
G1 X136.23100 Y129.69200 Z68.20000 E0.01771 F2400.00000
G1 X136.33299 Y129.69400 Z68.20000 E0.00330 F2400.00000
; Layers: 463
G0 X136.33299 Y129.69400 Z68.40000 F2400.00000
G1 X140.80099 Y129.76900 Z68.40000 E0.14746 F2400.00000
G1 X152.76601 Y129.97200 Z68.40000 E0.39490 F2400.00000
G1 X151.87100 Y182.85100 Z68.40000 E1.74526 F2400.00000
G1 X135.43800 Y182.57300 Z68.40000 E0.54237 F2400.00000
G1 X136.33299 Y129.69400 Z68.40000 E1.74526 F2400.00000
G1 X137.07904 Y130.46563 Z68.40000 E0.03542 F2400.00000
G1 X140.78819 Y130.52789 Z68.40000 E0.12242 F2400.00000
G1 X151.99427 Y130.71802 Z68.40000 E0.36985 F2400.00000
G1 X151.12496 Y182.07927 Z68.40000 E1.69516 F2400.00000
G1 X136.20974 Y181.82695 Z68.40000 E0.49227 F2400.00000
G1 X137.07904 Y130.46563 Z68.40000 E1.69517 F2400.00000
G1 X136.70602 Y130.07982 Z68.40000 E0.01771 F2400.00000
G1 X140.79459 Y130.14844 Z68.40000 E0.13494 F2400.00000
G1 X152.38014 Y130.34501 Z68.40000 E0.38238 F2400.00000
G1 X151.49798 Y182.46513 Z68.40000 E1.72021 F2400.00000
G1 X135.82387 Y182.19997 Z68.40000 E0.51732 F2400.00000
G1 X136.70602 Y130.07982 Z68.40000 E1.72021 F2400.00000
G1 X136.33299 Y129.69400 Z68.40000 E0.01771 F2400.00000
G1 X139.04206 Y129.73947 Z68.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 464
G0 X136.33299 Y129.69400 Z68.80000 F20000.00000
G0 X122.89800 Y129.46600 Z68.80000 F20000.00000
G0 X122.89800 Y129.46600 Z68.60000 F20000.00000
G0 X122.89800 Y129.46600 Z68.40000 F20000.00000
; Layers: 465
G0 X122.89800 Y129.46600 Z68.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.00300 Y182.34599 Z68.40000 E1.74529 F2400.00000
G1 X103.66000 Y182.03500 Z68.40000 E0.60541 F2400.00000
G1 X104.55500 Y129.15601 Z68.40000 E1.74526 F2400.00000
G1 X113.36600 Y129.30499 Z68.40000 E0.29080 F2400.00000
G1 X122.89800 Y129.46600 Z68.40000 E0.31460 F2400.00000
G1 X122.12627 Y130.21208 Z68.40000 E0.03542 F2400.00000
G1 X121.25695 Y181.57424 Z68.40000 E1.69519 F2400.00000
G1 X104.43174 Y181.28898 Z68.40000 E0.55531 F2400.00000
G1 X105.30105 Y129.92773 Z68.40000 E1.69516 F2400.00000
G1 X113.35317 Y130.06388 Z68.40000 E0.26576 F2400.00000
G1 X122.12627 Y130.21208 Z68.40000 E0.28955 F2400.00000
G1 X122.51213 Y129.83904 Z68.40000 E0.01771 F2400.00000
G1 X121.62998 Y181.96011 Z68.40000 E1.72024 F2400.00000
G1 X104.04587 Y181.66199 Z68.40000 E0.58036 F2400.00000
G1 X104.92802 Y129.54187 Z68.40000 E1.72021 F2400.00000
G1 X113.35958 Y129.68444 Z68.40000 E0.27828 F2400.00000
G1 X122.51213 Y129.83904 Z68.40000 E0.30208 F2400.00000
G1 X122.89800 Y129.46600 Z68.40000 E0.01771 F2400.00000
G1 X122.79600 Y129.46500 Z68.40000 E0.00330 F2400.00000
; Layers: 466
G0 X122.79600 Y129.46500 Z68.60000 F2400.00000
G1 X121.90100 Y182.34399 Z68.60000 E1.74526 F2400.00000
G1 X103.55400 Y182.03400 Z68.60000 E0.60554 F2400.00000
G1 X104.44900 Y129.15401 Z68.60000 E1.74529 F2400.00000
G1 X113.32300 Y129.30400 Z68.60000 E0.29288 F2400.00000
G1 X122.79600 Y129.46500 Z68.60000 E0.31265 F2400.00000
G1 X122.02426 Y130.21099 Z68.60000 E0.03542 F2400.00000
G1 X121.15495 Y181.57228 Z68.60000 E1.69517 F2400.00000
G1 X104.32574 Y181.28793 Z68.60000 E0.55544 F2400.00000
G1 X105.19504 Y129.92573 Z68.60000 E1.69520 F2400.00000
G1 X113.31014 Y130.06289 Z68.60000 E0.26784 F2400.00000
G1 X122.02426 Y130.21099 Z68.60000 E0.28761 F2400.00000
G1 X122.41013 Y129.83799 Z68.60000 E0.01771 F2400.00000
G1 X121.52798 Y181.95814 Z68.60000 E1.72021 F2400.00000
G1 X103.93987 Y181.66096 Z68.60000 E0.58049 F2400.00000
G1 X104.82202 Y129.53987 Z68.60000 E1.72024 F2400.00000
G1 X113.31657 Y129.68345 Z68.60000 E0.28036 F2400.00000
G1 X122.41013 Y129.83799 Z68.60000 E0.30013 F2400.00000
G1 X122.79600 Y129.46500 Z68.60000 E0.01771 F2400.00000
G1 X122.75015 Y132.17406 Z68.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 467
G0 X122.79600 Y129.46500 Z69.00000 F20000.00000
G0 X136.43401 Y129.69501 Z69.00000 F20000.00000
G0 X136.43401 Y129.69501 Z68.80000 F20000.00000
G0 X136.43401 Y129.69501 Z68.60000 F20000.00000
; Layers: 468
G0 X136.43401 Y129.69501 Z68.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.97900 Y129.77200 Z68.60000 E0.15001 F2400.00000
G1 X152.87000 Y129.97400 Z68.60000 E0.39246 F2400.00000
G1 X151.97501 Y182.85300 Z68.60000 E1.74526 F2400.00000
G1 X135.53900 Y182.57500 Z68.60000 E0.54247 F2400.00000
G1 X136.43401 Y129.69501 Z68.60000 E1.74529 F2400.00000
G1 X137.18005 Y130.46675 Z68.60000 E0.03542 F2400.00000
G1 X140.96613 Y130.53089 Z68.60000 E0.12496 F2400.00000
G1 X152.09826 Y130.72000 Z68.60000 E0.36741 F2400.00000
G1 X151.22896 Y182.08127 Z68.60000 E1.69516 F2400.00000
G1 X136.31074 Y181.82894 Z68.60000 E0.49237 F2400.00000
G1 X137.18005 Y130.46675 Z68.60000 E1.69519 F2400.00000
G1 X136.80703 Y130.08088 Z68.60000 E0.01771 F2400.00000
G1 X140.97257 Y130.15145 Z68.60000 E0.13748 F2400.00000
G1 X152.48413 Y130.34700 Z68.60000 E0.37994 F2400.00000
G1 X151.60198 Y182.46713 Z68.60000 E1.72021 F2400.00000
G1 X135.92487 Y182.20197 Z68.60000 E0.51742 F2400.00000
G1 X136.80703 Y130.08088 Z68.60000 E1.72024 F2400.00000
G1 X136.43401 Y129.69501 Z68.60000 E0.01771 F2400.00000
G1 X136.53600 Y129.69701 Z68.60000 E0.00330 F2400.00000
; Layers: 469
G0 X136.53600 Y129.69701 Z68.80000 F2400.00000
G1 X141.15601 Y129.77499 Z68.80000 E0.15248 F2400.00000
G1 X152.97501 Y129.97501 Z68.80000 E0.39008 F2400.00000
G1 X152.08000 Y182.85500 Z68.80000 E1.74529 F2400.00000
G1 X135.64101 Y182.57700 Z68.80000 E0.54256 F2400.00000
G1 X136.53600 Y129.69701 Z68.80000 E1.74529 F2400.00000
G1 X137.28204 Y130.46871 Z68.80000 E0.03542 F2400.00000
G1 X141.14318 Y130.53389 Z68.80000 E0.12744 F2400.00000
G1 X152.20327 Y130.72105 Z68.80000 E0.36504 F2400.00000
G1 X151.33395 Y182.08327 Z68.80000 E1.69520 F2400.00000
G1 X136.41274 Y181.83094 Z68.80000 E0.49247 F2400.00000
G1 X137.28204 Y130.46871 Z68.80000 E1.69520 F2400.00000
G1 X136.90902 Y130.08286 Z68.80000 E0.01771 F2400.00000
G1 X141.14959 Y130.15444 Z68.80000 E0.13996 F2400.00000
G1 X152.58914 Y130.34803 Z68.80000 E0.37756 F2400.00000
G1 X151.70698 Y182.46913 Z68.80000 E1.72024 F2400.00000
G1 X136.02687 Y182.20397 Z68.80000 E0.51752 F2400.00000
G1 X136.90902 Y130.08286 Z68.80000 E1.72024 F2400.00000
G1 X136.53600 Y129.69701 Z68.80000 E0.01771 F2400.00000
G1 X139.24506 Y129.74274 Z68.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 470
G0 X136.53600 Y129.69701 Z69.20000 F20000.00000
G0 X122.69400 Y129.46300 Z69.20000 F20000.00000
G0 X122.69400 Y129.46300 Z69.00000 F20000.00000
G0 X122.69400 Y129.46300 Z68.80000 F20000.00000
; Layers: 471
G0 X122.69400 Y129.46300 Z68.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.79900 Y182.34200 Z68.80000 E1.74526 F2400.00000
G1 X103.44800 Y182.03200 Z68.80000 E0.60567 F2400.00000
G1 X104.34300 Y129.15199 Z68.80000 E1.74529 F2400.00000
G1 X113.28000 Y129.30400 Z68.80000 E0.29496 F2400.00000
G1 X122.69400 Y129.46300 Z68.80000 E0.31071 F2400.00000
G1 X121.92226 Y130.20907 Z68.80000 E0.03542 F2400.00000
G1 X121.05296 Y181.57028 Z68.80000 E1.69516 F2400.00000
G1 X104.21973 Y181.28593 Z68.80000 E0.55558 F2400.00000
G1 X105.08905 Y129.92379 Z68.80000 E1.69519 F2400.00000
G1 X113.26714 Y130.06289 Z68.80000 E0.26992 F2400.00000
G1 X121.92226 Y130.20907 Z68.80000 E0.28566 F2400.00000
G1 X122.30813 Y129.83603 Z68.80000 E0.01771 F2400.00000
G1 X121.42598 Y181.95614 Z68.80000 E1.72021 F2400.00000
G1 X103.83387 Y181.65896 Z68.80000 E0.58062 F2400.00000
G1 X104.71603 Y129.53789 Z68.80000 E1.72024 F2400.00000
G1 X113.27357 Y129.68345 Z68.80000 E0.28244 F2400.00000
G1 X122.30813 Y129.83603 Z68.80000 E0.29818 F2400.00000
G1 X122.69400 Y129.46300 Z68.80000 E0.01771 F2400.00000
G1 X122.59200 Y129.46100 Z68.80000 E0.00330 F2400.00000
; Layers: 472
G0 X122.59200 Y129.46100 Z69.00000 F2400.00000
G1 X121.69700 Y182.34100 Z69.00000 E1.74529 F2400.00000
G1 X103.34300 Y182.03000 Z69.00000 E0.60577 F2400.00000
G1 X104.23800 Y129.14999 Z69.00000 E1.74529 F2400.00000
G1 X113.23600 Y129.30299 Z69.00000 E0.29698 F2400.00000
G1 X122.59200 Y129.46100 Z69.00000 E0.30879 F2400.00000
G1 X121.82027 Y130.20707 Z69.00000 E0.03542 F2400.00000
G1 X120.95095 Y181.56925 Z69.00000 E1.69519 F2400.00000
G1 X104.11474 Y181.28397 Z69.00000 E0.55567 F2400.00000
G1 X104.98404 Y129.92179 Z69.00000 E1.69519 F2400.00000
G1 X113.22314 Y130.06188 Z69.00000 E0.27193 F2400.00000
G1 X121.82027 Y130.20707 Z69.00000 E0.28375 F2400.00000
G1 X122.20613 Y129.83404 Z69.00000 E0.01771 F2400.00000
G1 X121.32398 Y181.95513 Z69.00000 E1.72024 F2400.00000
G1 X103.72887 Y181.65698 Z69.00000 E0.58072 F2400.00000
G1 X104.61102 Y129.53589 Z69.00000 E1.72024 F2400.00000
G1 X113.22957 Y129.68244 Z69.00000 E0.28445 F2400.00000
G1 X122.20613 Y129.83404 Z69.00000 E0.29627 F2400.00000
G1 X122.59200 Y129.46100 Z69.00000 E0.01771 F2400.00000
G1 X122.54615 Y132.17006 Z69.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 473
G0 X122.59200 Y129.46100 Z69.40000 F20000.00000
G0 X136.63800 Y129.69901 Z69.40000 F20000.00000
G0 X136.63800 Y129.69901 Z69.20000 F20000.00000
G0 X136.63800 Y129.69901 Z69.00000 F20000.00000
; Layers: 474
G0 X136.63800 Y129.69901 Z69.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.33400 Y129.77800 Z69.00000 E0.15499 F2400.00000
G1 X153.08000 Y129.97701 Z69.00000 E0.38767 F2400.00000
G1 X152.18500 Y182.85699 Z69.00000 E1.74529 F2400.00000
G1 X135.74300 Y182.57800 Z69.00000 E0.54266 F2400.00000
G1 X136.63800 Y129.69901 Z69.00000 E1.74526 F2400.00000
G1 X137.38405 Y130.47066 Z69.00000 E0.03542 F2400.00000
G1 X141.32119 Y130.53689 Z69.00000 E0.12994 F2400.00000
G1 X152.30827 Y130.72304 Z69.00000 E0.36263 F2400.00000
G1 X151.43895 Y182.08523 Z69.00000 E1.69519 F2400.00000
G1 X136.51473 Y181.83199 Z69.00000 E0.49257 F2400.00000
G1 X137.38405 Y130.47066 Z69.00000 E1.69517 F2400.00000
G1 X137.01102 Y130.08483 Z69.00000 E0.01771 F2400.00000
G1 X141.32759 Y130.15745 Z69.00000 E0.14247 F2400.00000
G1 X152.69413 Y130.35002 Z69.00000 E0.37515 F2400.00000
G1 X151.81197 Y182.47111 Z69.00000 E1.72024 F2400.00000
G1 X136.12886 Y182.20500 Z69.00000 E0.51762 F2400.00000
G1 X137.01102 Y130.08483 Z69.00000 E1.72021 F2400.00000
G1 X136.63800 Y129.69901 Z69.00000 E0.01771 F2400.00000
G1 X136.74001 Y129.70100 Z69.00000 E0.00330 F2400.00000
; Layers: 475
G0 X136.74001 Y129.70100 Z69.20000 F2400.00000
G1 X141.51199 Y129.78101 Z69.20000 E0.15750 F2400.00000
G1 X153.18401 Y129.97900 Z69.20000 E0.38523 F2400.00000
G1 X152.28900 Y182.85800 Z69.20000 E1.74526 F2400.00000
G1 X135.84500 Y182.58000 Z69.20000 E0.54273 F2400.00000
G1 X136.74001 Y129.70100 Z69.20000 E1.74526 F2400.00000
G1 X137.48605 Y130.47262 Z69.20000 E0.03542 F2400.00000
G1 X141.49920 Y130.53990 Z69.20000 E0.13245 F2400.00000
G1 X152.41227 Y130.72502 Z69.20000 E0.36018 F2400.00000
G1 X151.54295 Y182.08628 Z69.20000 E1.69516 F2400.00000
G1 X136.61674 Y181.83394 Z69.20000 E0.49264 F2400.00000
G1 X137.48605 Y130.47262 Z69.20000 E1.69517 F2400.00000
G1 X137.11303 Y130.08681 Z69.20000 E0.01771 F2400.00000
G1 X141.50559 Y130.16045 Z69.20000 E0.14497 F2400.00000
G1 X152.79814 Y130.35201 Z69.20000 E0.37271 F2400.00000
G1 X151.91598 Y182.47214 Z69.20000 E1.72021 F2400.00000
G1 X136.23087 Y182.20697 Z69.20000 E0.51768 F2400.00000
G1 X137.11303 Y130.08681 Z69.20000 E1.72021 F2400.00000
G1 X136.74001 Y129.70100 Z69.20000 E0.01771 F2400.00000
G1 X139.44907 Y129.74642 Z69.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 476
G0 X136.74001 Y129.70100 Z69.60000 F20000.00000
G0 X122.49000 Y129.45900 Z69.60000 F20000.00000
G0 X122.49000 Y129.45900 Z69.40000 F20000.00000
G0 X122.49000 Y129.45900 Z69.20000 F20000.00000
; Layers: 477
G0 X122.49000 Y129.45900 Z69.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.59500 Y182.33900 Z69.20000 E1.74529 F2400.00000
G1 X103.23700 Y182.02800 Z69.20000 E0.60590 F2400.00000
G1 X104.13200 Y129.14900 Z69.20000 E1.74526 F2400.00000
G1 X113.19300 Y129.30200 Z69.20000 E0.29906 F2400.00000
G1 X122.49000 Y129.45900 Z69.20000 E0.30684 F2400.00000
G1 X121.71826 Y130.20508 Z69.20000 E0.03542 F2400.00000
G1 X120.84895 Y181.56726 Z69.20000 E1.69519 F2400.00000
G1 X104.00874 Y181.28197 Z69.20000 E0.55581 F2400.00000
G1 X104.87805 Y129.92071 Z69.20000 E1.69516 F2400.00000
G1 X113.18019 Y130.06089 Z69.20000 E0.27401 F2400.00000
G1 X121.71826 Y130.20508 Z69.20000 E0.28180 F2400.00000
G1 X122.10413 Y129.83204 Z69.20000 E0.01771 F2400.00000
G1 X121.22198 Y181.95313 Z69.20000 E1.72024 F2400.00000
G1 X103.62287 Y181.65498 Z69.20000 E0.58085 F2400.00000
G1 X104.50503 Y129.53485 Z69.20000 E1.72021 F2400.00000
G1 X113.18659 Y129.68145 Z69.20000 E0.28653 F2400.00000
G1 X122.10413 Y129.83204 Z69.20000 E0.29432 F2400.00000
G1 X122.49000 Y129.45900 Z69.20000 E0.01771 F2400.00000
G1 X122.38800 Y129.45799 Z69.20000 E0.00330 F2400.00000
; Layers: 478
G0 X122.38800 Y129.45799 Z69.40000 F2400.00000
G1 X121.49300 Y182.33701 Z69.40000 E1.74526 F2400.00000
G1 X103.13100 Y182.02600 Z69.40000 E0.60603 F2400.00000
G1 X104.02600 Y129.14700 Z69.40000 E1.74526 F2400.00000
G1 X113.14900 Y129.30099 Z69.40000 E0.30110 F2400.00000
G1 X122.38800 Y129.45799 Z69.40000 E0.30493 F2400.00000
G1 X121.61627 Y130.20399 Z69.40000 E0.03542 F2400.00000
G1 X120.74695 Y181.56526 Z69.40000 E1.69516 F2400.00000
G1 X103.90273 Y181.27996 Z69.40000 E0.55594 F2400.00000
G1 X104.77205 Y129.91870 Z69.40000 E1.69516 F2400.00000
G1 X113.13615 Y130.05989 Z69.40000 E0.27605 F2400.00000
G1 X121.61627 Y130.20399 Z69.40000 E0.27988 F2400.00000
G1 X122.00213 Y129.83099 Z69.40000 E0.01771 F2400.00000
G1 X121.11997 Y181.95113 Z69.40000 E1.72021 F2400.00000
G1 X103.51686 Y181.65298 Z69.40000 E0.58099 F2400.00000
G1 X104.39902 Y129.53285 Z69.40000 E1.72021 F2400.00000
G1 X113.14258 Y129.68044 Z69.40000 E0.28858 F2400.00000
G1 X122.00213 Y129.83099 Z69.40000 E0.29241 F2400.00000
G1 X122.38800 Y129.45799 Z69.40000 E0.01771 F2400.00000
G1 X122.34215 Y132.16705 Z69.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 479
G0 X122.38800 Y129.45799 Z69.80000 F20000.00000
G0 X136.84100 Y129.70200 Z69.80000 F20000.00000
G0 X136.84100 Y129.70200 Z69.60000 F20000.00000
G0 X136.84100 Y129.70200 Z69.40000 F20000.00000
; Layers: 480
G0 X136.84100 Y129.70200 Z69.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.68900 Y129.78400 Z69.40000 E0.16001 F2400.00000
G1 X153.28900 Y129.98100 Z69.40000 E0.38286 F2400.00000
G1 X152.39400 Y182.86000 Z69.40000 E1.74526 F2400.00000
G1 X135.94701 Y182.58200 Z69.40000 E0.54283 F2400.00000
G1 X136.84100 Y129.70200 Z69.40000 E1.74529 F2400.00000
G1 X137.58706 Y130.47372 Z69.40000 E0.03542 F2400.00000
G1 X141.67613 Y130.54289 Z69.40000 E0.13496 F2400.00000
G1 X152.51727 Y130.72701 Z69.40000 E0.35781 F2400.00000
G1 X151.64795 Y182.08828 Z69.40000 E1.69516 F2400.00000
G1 X136.71873 Y181.83594 Z69.40000 E0.49273 F2400.00000
G1 X137.58706 Y130.47372 Z69.40000 E1.69520 F2400.00000
G1 X137.21403 Y130.08786 Z69.40000 E0.01771 F2400.00000
G1 X141.68256 Y130.16344 Z69.40000 E0.14748 F2400.00000
G1 X152.90313 Y130.35400 Z69.40000 E0.37033 F2400.00000
G1 X152.02097 Y182.47414 Z69.40000 E1.72021 F2400.00000
G1 X136.33287 Y182.20897 Z69.40000 E0.51778 F2400.00000
G1 X137.21403 Y130.08786 Z69.40000 E1.72024 F2400.00000
G1 X136.84100 Y129.70200 Z69.40000 E0.01771 F2400.00000
G1 X136.94299 Y129.70399 Z69.40000 E0.00330 F2400.00000
; Layers: 481
G0 X136.94299 Y129.70399 Z69.60000 F2400.00000
G1 X141.86700 Y129.78700 Z69.60000 E0.16252 F2400.00000
G1 X153.39301 Y129.98199 Z69.60000 E0.38041 F2400.00000
G1 X152.49800 Y182.86200 Z69.60000 E1.74529 F2400.00000
G1 X136.04800 Y182.58400 Z69.60000 E0.54293 F2400.00000
G1 X136.94299 Y129.70399 Z69.60000 E1.74529 F2400.00000
G1 X137.68904 Y130.47568 Z69.60000 E0.03542 F2400.00000
G1 X141.85419 Y130.54589 Z69.60000 E0.13747 F2400.00000
G1 X152.62127 Y130.72805 Z69.60000 E0.35536 F2400.00000
G1 X151.75195 Y182.09028 Z69.60000 E1.69520 F2400.00000
G1 X136.81974 Y181.83793 Z69.60000 E0.49283 F2400.00000
G1 X137.68904 Y130.47568 Z69.60000 E1.69520 F2400.00000
G1 X137.31602 Y130.08984 Z69.60000 E0.01771 F2400.00000
G1 X141.86060 Y130.16645 Z69.60000 E0.14999 F2400.00000
G1 X153.00714 Y130.35502 Z69.60000 E0.36789 F2400.00000
G1 X152.12498 Y182.47614 Z69.60000 E1.72024 F2400.00000
G1 X136.43387 Y182.21097 Z69.60000 E0.51788 F2400.00000
G1 X137.31602 Y130.08984 Z69.60000 E1.72024 F2400.00000
G1 X136.94299 Y129.70399 Z69.60000 E0.01771 F2400.00000
G1 X139.65206 Y129.74966 Z69.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 482
G0 X136.94299 Y129.70399 Z70.00000 F20000.00000
G0 X122.28600 Y129.45599 Z70.00000 F20000.00000
G0 X122.28600 Y129.45599 Z69.80000 F20000.00000
G0 X122.28600 Y129.45599 Z69.60000 F20000.00000
; Layers: 483
G0 X122.28600 Y129.45599 Z69.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.39100 Y182.33600 Z69.60000 E1.74529 F2400.00000
G1 X103.02500 Y182.02499 Z69.60000 E0.60616 F2400.00000
G1 X103.92000 Y129.14500 Z69.60000 E1.74529 F2400.00000
G1 X113.10600 Y129.30099 Z69.60000 E0.30318 F2400.00000
G1 X122.28600 Y129.45599 Z69.60000 E0.30298 F2400.00000
G1 X121.51427 Y130.20207 Z69.60000 E0.03542 F2400.00000
G1 X120.64495 Y181.56426 Z69.60000 E1.69519 F2400.00000
G1 X103.79674 Y181.27895 Z69.60000 E0.55607 F2400.00000
G1 X104.66604 Y129.91678 Z69.60000 E1.69519 F2400.00000
G1 X113.09315 Y130.05989 Z69.60000 E0.27813 F2400.00000
G1 X121.51427 Y130.20207 Z69.60000 E0.27794 F2400.00000
G1 X121.90014 Y129.82903 Z69.60000 E0.01771 F2400.00000
G1 X121.01798 Y181.95013 Z69.60000 E1.72024 F2400.00000
G1 X103.41087 Y181.65197 Z69.60000 E0.58112 F2400.00000
G1 X104.29302 Y129.53089 Z69.60000 E1.72024 F2400.00000
G1 X113.09958 Y129.68044 Z69.60000 E0.29066 F2400.00000
G1 X121.90014 Y129.82903 Z69.60000 E0.29046 F2400.00000
G1 X122.28600 Y129.45599 Z69.60000 E0.01771 F2400.00000
G1 X122.18300 Y129.45399 Z69.60000 E0.00333 F2400.00000
; Layers: 484
G0 X122.18300 Y129.45399 Z69.80000 F2400.00000
G1 X121.28900 Y182.33400 Z69.80000 E1.74529 F2400.00000
G1 X102.92000 Y182.02299 Z69.80000 E0.60626 F2400.00000
G1 X103.81400 Y129.14301 Z69.80000 E1.74529 F2400.00000
G1 X113.06200 Y129.30000 Z69.80000 E0.30523 F2400.00000
G1 X122.18300 Y129.45399 Z69.80000 E0.30104 F2400.00000
G1 X121.41128 Y130.20007 Z69.80000 E0.03542 F2400.00000
G1 X120.54294 Y181.56226 Z69.80000 E1.69519 F2400.00000
G1 X103.69172 Y181.27695 Z69.80000 E0.55617 F2400.00000
G1 X104.56006 Y129.91478 Z69.80000 E1.69519 F2400.00000
G1 X113.04915 Y130.05889 Z69.80000 E0.28018 F2400.00000
G1 X121.41128 Y130.20007 Z69.80000 E0.27599 F2400.00000
G1 X121.79714 Y129.82703 Z69.80000 E0.01771 F2400.00000
G1 X120.91597 Y181.94813 Z69.80000 E1.72024 F2400.00000
G1 X103.30586 Y181.64997 Z69.80000 E0.58122 F2400.00000
G1 X104.18703 Y129.52889 Z69.80000 E1.72024 F2400.00000
G1 X113.05557 Y129.67945 Z69.80000 E0.29270 F2400.00000
G1 X121.79714 Y129.82703 Z69.80000 E0.28851 F2400.00000
G1 X122.18300 Y129.45399 Z69.80000 E0.01771 F2400.00000
G1 X122.13720 Y132.16306 Z69.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 485
G0 X122.18300 Y129.45399 Z70.20000 F20000.00000
G0 X137.04500 Y129.70599 Z70.20000 F20000.00000
G0 X137.04500 Y129.70599 Z70.00000 F20000.00000
G0 X137.04500 Y129.70599 Z69.80000 F20000.00000
; Layers: 486
G0 X137.04500 Y129.70599 Z69.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.04500 Y129.78999 Z69.80000 E0.16502 F2400.00000
G1 X153.49800 Y129.98399 Z69.80000 E0.37800 F2400.00000
G1 X152.60300 Y182.86400 Z69.80000 E1.74529 F2400.00000
G1 X136.14999 Y182.58501 Z69.80000 E0.54303 F2400.00000
G1 X137.04500 Y129.70599 Z69.80000 E1.74526 F2400.00000
G1 X137.79105 Y130.47763 Z69.80000 E0.03542 F2400.00000
G1 X142.03220 Y130.54889 Z69.80000 E0.13998 F2400.00000
G1 X152.72627 Y130.73003 Z69.80000 E0.35295 F2400.00000
G1 X151.85695 Y182.09224 Z69.80000 E1.69520 F2400.00000
G1 X136.92173 Y181.83898 Z69.80000 E0.49293 F2400.00000
G1 X137.79105 Y130.47763 Z69.80000 E1.69517 F2400.00000
G1 X137.41802 Y130.09181 Z69.80000 E0.01771 F2400.00000
G1 X142.03860 Y130.16944 Z69.80000 E0.15250 F2400.00000
G1 X153.11213 Y130.35701 Z69.80000 E0.36548 F2400.00000
G1 X152.22997 Y182.47812 Z69.80000 E1.72024 F2400.00000
G1 X136.53586 Y182.21200 Z69.80000 E0.51798 F2400.00000
G1 X137.41802 Y130.09181 Z69.80000 E1.72021 F2400.00000
G1 X137.04500 Y129.70599 Z69.80000 E0.01771 F2400.00000
G1 X137.14700 Y129.70700 Z69.80000 E0.00330 F2400.00000
; Layers: 487
G0 X137.14700 Y129.70700 Z70.00000 F2400.00000
G1 X142.22200 Y129.79300 Z70.00000 E0.16750 F2400.00000
G1 X153.60300 Y129.98599 Z70.00000 E0.37563 F2400.00000
G1 X152.70799 Y182.86501 Z70.00000 E1.74526 F2400.00000
G1 X136.25200 Y182.58701 Z70.00000 E0.54313 F2400.00000
G1 X137.14700 Y129.70700 Z70.00000 E1.74529 F2400.00000
G1 X137.89305 Y130.47875 Z70.00000 E0.03542 F2400.00000
G1 X142.20914 Y130.55189 Z70.00000 E0.14245 F2400.00000
G1 X152.83126 Y130.73201 Z70.00000 E0.35058 F2400.00000
G1 X151.96195 Y182.09329 Z70.00000 E1.69516 F2400.00000
G1 X137.02374 Y181.84093 Z70.00000 E0.49303 F2400.00000
G1 X137.89305 Y130.47875 Z70.00000 E1.69519 F2400.00000
G1 X137.52003 Y130.09288 Z70.00000 E0.01771 F2400.00000
G1 X142.21557 Y130.17244 Z70.00000 E0.15498 F2400.00000
G1 X153.21713 Y130.35900 Z70.00000 E0.36310 F2400.00000
G1 X152.33497 Y182.47915 Z70.00000 E1.72021 F2400.00000
G1 X136.63787 Y182.21397 Z70.00000 E0.51808 F2400.00000
G1 X137.52003 Y130.09288 Z70.00000 E1.72024 F2400.00000
G1 X137.14700 Y129.70700 Z70.00000 E0.01771 F2400.00000
G1 X139.85606 Y129.75291 Z70.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 488
G0 X137.14700 Y129.70700 Z70.40000 F20000.00000
G0 X122.08100 Y129.45200 Z70.40000 F20000.00000
G0 X122.08100 Y129.45200 Z70.20000 F20000.00000
G0 X122.08100 Y129.45200 Z70.00000 F20000.00000
; Layers: 489
G0 X122.08100 Y129.45200 Z70.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.18600 Y182.33200 Z70.00000 E1.74529 F2400.00000
G1 X102.81400 Y182.02100 Z70.00000 E0.60636 F2400.00000
G1 X103.70900 Y129.14200 Z70.00000 E1.74526 F2400.00000
G1 X113.01900 Y129.29900 Z70.00000 E0.30727 F2400.00000
G1 X122.08100 Y129.45200 Z70.00000 E0.29909 F2400.00000
G1 X121.30927 Y130.19807 Z70.00000 E0.03542 F2400.00000
G1 X120.43995 Y181.56026 Z70.00000 E1.69519 F2400.00000
G1 X103.58574 Y181.27495 Z70.00000 E0.55627 F2400.00000
G1 X104.45505 Y129.91369 Z70.00000 E1.69516 F2400.00000
G1 X113.00619 Y130.05789 Z70.00000 E0.28223 F2400.00000
G1 X121.30927 Y130.19807 Z70.00000 E0.27404 F2400.00000
G1 X121.69513 Y129.82504 Z70.00000 E0.01771 F2400.00000
G1 X120.81297 Y181.94613 Z70.00000 E1.72024 F2400.00000
G1 X103.19987 Y181.64797 Z70.00000 E0.58132 F2400.00000
G1 X104.08202 Y129.52784 Z70.00000 E1.72021 F2400.00000
G1 X113.01259 Y129.67844 Z70.00000 E0.29475 F2400.00000
G1 X121.69513 Y129.82504 Z70.00000 E0.28656 F2400.00000
G1 X122.08100 Y129.45200 Z70.00000 E0.01771 F2400.00000
G1 X121.97900 Y129.45100 Z70.00000 E0.00330 F2400.00000
; Layers: 490
G0 X121.97900 Y129.45100 Z70.20000 F2400.00000
G1 X121.08400 Y182.33000 Z70.20000 E1.74526 F2400.00000
G1 X102.70800 Y182.01900 Z70.20000 E0.60649 F2400.00000
G1 X103.60300 Y129.14000 Z70.20000 E1.74526 F2400.00000
G1 X112.97600 Y129.29800 Z70.20000 E0.30935 F2400.00000
G1 X121.97900 Y129.45100 Z70.20000 E0.29714 F2400.00000
G1 X121.20726 Y130.19700 Z70.20000 E0.03542 F2400.00000
G1 X120.33795 Y181.55827 Z70.20000 E1.69516 F2400.00000
G1 X103.47974 Y181.27295 Z70.20000 E0.55640 F2400.00000
G1 X104.34904 Y129.91168 Z70.20000 E1.69516 F2400.00000
G1 X112.96315 Y130.05690 Z70.20000 E0.28431 F2400.00000
G1 X121.20726 Y130.19700 Z70.20000 E0.27209 F2400.00000
G1 X121.59313 Y129.82400 Z70.20000 E0.01771 F2400.00000
G1 X120.71098 Y181.94413 Z70.20000 E1.72021 F2400.00000
G1 X103.09387 Y181.64597 Z70.20000 E0.58145 F2400.00000
G1 X103.97602 Y129.52584 Z70.20000 E1.72021 F2400.00000
G1 X112.96958 Y129.67745 Z70.20000 E0.29683 F2400.00000
G1 X121.59313 Y129.82400 Z70.20000 E0.28462 F2400.00000
G1 X121.97900 Y129.45100 Z70.20000 E0.01771 F2400.00000
G1 X121.93314 Y132.16006 Z70.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 491
G0 X121.97900 Y129.45100 Z70.60000 F20000.00000
G0 X137.24899 Y129.70900 Z70.60000 F20000.00000
G0 X137.24899 Y129.70900 Z70.40000 F20000.00000
G0 X137.24899 Y129.70900 Z70.20000 F20000.00000
; Layers: 492
G0 X137.24899 Y129.70900 Z70.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.39999 Y129.79601 Z70.20000 E0.17001 F2400.00000
G1 X153.70700 Y129.98801 Z70.20000 E0.37319 F2400.00000
G1 X152.81200 Y182.86700 Z70.20000 E1.74526 F2400.00000
G1 X136.35400 Y182.58900 Z70.20000 E0.54319 F2400.00000
G1 X137.24899 Y129.70900 Z70.20000 E1.74529 F2400.00000
G1 X137.99504 Y130.48071 Z70.20000 E0.03542 F2400.00000
G1 X142.38714 Y130.55490 Z70.20000 E0.14496 F2400.00000
G1 X152.93527 Y130.73401 Z70.20000 E0.34814 F2400.00000
G1 X152.06595 Y182.09529 Z70.20000 E1.69517 F2400.00000
G1 X137.12574 Y181.84293 Z70.20000 E0.49310 F2400.00000
G1 X137.99504 Y130.48071 Z70.20000 E1.69520 F2400.00000
G1 X137.62202 Y130.09485 Z70.20000 E0.01771 F2400.00000
G1 X142.39357 Y130.17545 Z70.20000 E0.15748 F2400.00000
G1 X153.32113 Y130.36101 Z70.20000 E0.36066 F2400.00000
G1 X152.43897 Y182.48115 Z70.20000 E1.72021 F2400.00000
G1 X136.73987 Y182.21597 Z70.20000 E0.51814 F2400.00000
G1 X137.62202 Y130.09485 Z70.20000 E1.72024 F2400.00000
G1 X137.24899 Y129.70900 Z70.20000 E0.01771 F2400.00000
G1 X137.35001 Y129.71100 Z70.20000 E0.00327 F2400.00000
; Layers: 493
G0 X137.35001 Y129.71100 Z70.40000 F2400.00000
G1 X142.57800 Y129.79900 Z70.40000 E0.17255 F2400.00000
G1 X153.81200 Y129.98900 Z70.40000 E0.37077 F2400.00000
G1 X152.91701 Y182.86900 Z70.40000 E1.74529 F2400.00000
G1 X136.45500 Y182.59000 Z70.40000 E0.54332 F2400.00000
G1 X137.35001 Y129.71100 Z70.40000 E1.74526 F2400.00000
G1 X138.09605 Y130.48266 Z70.40000 E0.03542 F2400.00000
G1 X142.56520 Y130.55789 Z70.40000 E0.14750 F2400.00000
G1 X153.04026 Y130.73505 Z70.40000 E0.34573 F2400.00000
G1 X152.17096 Y182.09725 Z70.40000 E1.69520 F2400.00000
G1 X137.22674 Y181.84397 Z70.40000 E0.49323 F2400.00000
G1 X138.09605 Y130.48266 Z70.40000 E1.69517 F2400.00000
G1 X137.72303 Y130.09683 Z70.40000 E0.01771 F2400.00000
G1 X142.57160 Y130.17844 Z70.40000 E0.16003 F2400.00000
G1 X153.42613 Y130.36203 Z70.40000 E0.35825 F2400.00000
G1 X152.54398 Y182.48313 Z70.40000 E1.72024 F2400.00000
G1 X136.84087 Y182.21698 Z70.40000 E0.51828 F2400.00000
G1 X137.72303 Y130.09683 Z70.40000 E1.72021 F2400.00000
G1 X137.35001 Y129.71100 Z70.40000 E0.01771 F2400.00000
G1 X140.05907 Y129.75660 Z70.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 494
G0 X137.35001 Y129.71100 Z70.80000 F20000.00000
G0 X121.87700 Y129.44901 Z70.80000 F20000.00000
G0 X121.87700 Y129.44901 Z70.60000 F20000.00000
G0 X121.87700 Y129.44901 Z70.40000 F20000.00000
; Layers: 495
G0 X121.87700 Y129.44901 Z70.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.98200 Y182.32899 Z70.40000 E1.74529 F2400.00000
G1 X102.60200 Y182.01801 Z70.40000 E0.60663 F2400.00000
G1 X103.49700 Y129.13800 Z70.40000 E1.74529 F2400.00000
G1 X112.93200 Y129.29800 Z70.40000 E0.31140 F2400.00000
G1 X121.87700 Y129.44901 Z70.40000 E0.29523 F2400.00000
G1 X121.10526 Y130.19509 Z70.40000 E0.03542 F2400.00000
G1 X120.23596 Y181.55726 Z70.40000 E1.69519 F2400.00000
G1 X103.37373 Y181.27195 Z70.40000 E0.55653 F2400.00000
G1 X104.24305 Y129.90976 Z70.40000 E1.69520 F2400.00000
G1 X112.91916 Y130.05690 Z70.40000 E0.28635 F2400.00000
G1 X121.10526 Y130.19509 Z70.40000 E0.27018 F2400.00000
G1 X121.49113 Y129.82205 Z70.40000 E0.01771 F2400.00000
G1 X120.60898 Y181.94313 Z70.40000 E1.72024 F2400.00000
G1 X102.98787 Y181.64498 Z70.40000 E0.58158 F2400.00000
G1 X103.87002 Y129.52388 Z70.40000 E1.72024 F2400.00000
G1 X112.92558 Y129.67745 Z70.40000 E0.29888 F2400.00000
G1 X121.49113 Y129.82205 Z70.40000 E0.28270 F2400.00000
G1 X121.87700 Y129.44901 Z70.40000 E0.01771 F2400.00000
G1 X121.77500 Y129.44701 Z70.40000 E0.00330 F2400.00000
; Layers: 496
G0 X121.77500 Y129.44701 Z70.60000 F2400.00000
G1 X120.88000 Y182.32700 Z70.60000 E1.74529 F2400.00000
G1 X102.49600 Y182.01601 Z70.60000 E0.60676 F2400.00000
G1 X103.39100 Y129.13600 Z70.60000 E1.74529 F2400.00000
G1 X121.77500 Y129.44701 Z70.60000 E0.60676 F2400.00000
G1 X121.00327 Y130.19306 Z70.60000 E0.03542 F2400.00000
G1 X120.13395 Y181.55527 Z70.60000 E1.69520 F2400.00000
G1 X103.26774 Y181.26995 Z70.60000 E0.55666 F2400.00000
G1 X104.13705 Y129.90773 Z70.60000 E1.69520 F2400.00000
G1 X121.00327 Y130.19306 Z70.60000 E0.55666 F2400.00000
G1 X121.38913 Y129.82003 Z70.60000 E0.01771 F2400.00000
G1 X120.50697 Y181.94113 Z70.60000 E1.72024 F2400.00000
G1 X102.88187 Y181.64298 Z70.60000 E0.58171 F2400.00000
G1 X103.76402 Y129.52187 Z70.60000 E1.72024 F2400.00000
G1 X121.38913 Y129.82003 Z70.60000 E0.58171 F2400.00000
G1 X121.77500 Y129.44701 Z70.60000 E0.01771 F2400.00000
G1 X121.72915 Y132.15607 Z70.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 497
G0 X121.77500 Y129.44701 Z71.00000 F20000.00000
G0 X137.45200 Y129.71300 Z71.00000 F20000.00000
G0 X137.45200 Y129.71300 Z70.80000 F20000.00000
G0 X137.45200 Y129.71300 Z70.60000 F20000.00000
; Layers: 498
G0 X137.45200 Y129.71300 Z70.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.75500 Y129.80200 Z70.60000 E0.17502 F2400.00000
G1 X153.91600 Y129.99100 Z70.60000 E0.36837 F2400.00000
G1 X153.02200 Y182.87100 Z70.60000 E1.74529 F2400.00000
G1 X136.55701 Y182.59200 Z70.60000 E0.54342 F2400.00000
G1 X137.45200 Y129.71300 Z70.60000 E1.74526 F2400.00000
G1 X138.19804 Y130.48463 Z70.60000 E0.03542 F2400.00000
G1 X142.74221 Y130.56089 Z70.60000 E0.14998 F2400.00000
G1 X153.14428 Y130.73704 Z70.60000 E0.34332 F2400.00000
G1 X152.27594 Y182.09925 Z70.60000 E1.69520 F2400.00000
G1 X137.32874 Y181.84596 Z70.60000 E0.49333 F2400.00000
G1 X138.19804 Y130.48463 Z70.60000 E1.69517 F2400.00000
G1 X137.82502 Y130.09881 Z70.60000 E0.01771 F2400.00000
G1 X142.74861 Y130.18145 Z70.60000 E0.16250 F2400.00000
G1 X153.53014 Y130.36402 Z70.60000 E0.35584 F2400.00000
G1 X152.64897 Y182.48513 Z70.60000 E1.72024 F2400.00000
G1 X136.94287 Y182.21898 Z70.60000 E0.51838 F2400.00000
G1 X137.82502 Y130.09881 Z70.60000 E1.72021 F2400.00000
G1 X137.45200 Y129.71300 Z70.60000 E0.01771 F2400.00000
G1 X137.55400 Y129.71400 Z70.60000 E0.00330 F2400.00000
; Layers: 499
G0 X137.55400 Y129.71400 Z70.80000 F2400.00000
G1 X142.93300 Y129.80499 Z70.80000 E0.17753 F2400.00000
G1 X154.02100 Y129.99300 Z70.80000 E0.36596 F2400.00000
G1 X153.12601 Y182.87300 Z70.80000 E1.74529 F2400.00000
G1 X136.65900 Y182.59399 Z70.80000 E0.54349 F2400.00000
G1 X137.55400 Y129.71400 Z70.80000 E1.74529 F2400.00000
G1 X138.30005 Y130.48573 Z70.80000 E0.03542 F2400.00000
G1 X142.92015 Y130.56388 Z70.80000 E0.15249 F2400.00000
G1 X153.24926 Y130.73902 Z70.80000 E0.34091 F2400.00000
G1 X152.37996 Y182.10125 Z70.80000 E1.69520 F2400.00000
G1 X137.43073 Y181.84796 Z70.80000 E0.49340 F2400.00000
G1 X138.30005 Y130.48573 Z70.80000 E1.69520 F2400.00000
G1 X137.92702 Y130.09987 Z70.80000 E0.01771 F2400.00000
G1 X142.92657 Y130.18444 Z70.80000 E0.16501 F2400.00000
G1 X153.63513 Y130.36601 Z70.80000 E0.35343 F2400.00000
G1 X152.75298 Y182.48713 Z70.80000 E1.72024 F2400.00000
G1 X137.04486 Y182.22098 Z70.80000 E0.51844 F2400.00000
G1 X137.92702 Y130.09987 Z70.80000 E1.72024 F2400.00000
G1 X137.55400 Y129.71400 Z70.80000 E0.01771 F2400.00000
G1 X140.26306 Y129.75983 Z70.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 500
G0 X137.55400 Y129.71400 Z71.20000 F20000.00000
G0 X121.67300 Y129.44600 Z71.20000 F20000.00000
G0 X121.67300 Y129.44600 Z71.00000 F20000.00000
G0 X121.67300 Y129.44600 Z70.80000 F20000.00000
; Layers: 501
G0 X121.67300 Y129.44600 Z70.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.77800 Y182.32500 Z70.80000 E1.74526 F2400.00000
G1 X102.39100 Y182.01401 Z70.80000 E0.60686 F2400.00000
G1 X103.28500 Y129.13400 Z70.80000 E1.74529 F2400.00000
G1 X121.67300 Y129.44600 Z70.80000 E0.60689 F2400.00000
G1 X120.90126 Y130.19201 Z70.80000 E0.03542 F2400.00000
G1 X120.03195 Y181.55327 Z70.80000 E1.69516 F2400.00000
G1 X103.16272 Y181.26795 Z70.80000 E0.55676 F2400.00000
G1 X104.03106 Y129.90577 Z70.80000 E1.69519 F2400.00000
G1 X120.90126 Y130.19201 Z70.80000 E0.55680 F2400.00000
G1 X121.28713 Y129.81901 Z70.80000 E0.01771 F2400.00000
G1 X120.40498 Y181.93913 Z70.80000 E1.72021 F2400.00000
G1 X102.77686 Y181.64098 Z70.80000 E0.58181 F2400.00000
G1 X103.65803 Y129.51989 Z70.80000 E1.72024 F2400.00000
G1 X121.28713 Y129.81901 Z70.80000 E0.58184 F2400.00000
G1 X121.67300 Y129.44600 Z70.80000 E0.01771 F2400.00000
G1 X121.57100 Y129.44400 Z70.80000 E0.00330 F2400.00000
; Layers: 502
G0 X121.57100 Y129.44400 Z71.00000 F2400.00000
G1 X120.67600 Y182.32300 Z71.00000 E1.74526 F2400.00000
G1 X102.28500 Y182.01199 Z71.00000 E0.60699 F2400.00000
G1 X103.18000 Y129.13300 Z71.00000 E1.74526 F2400.00000
G1 X103.23500 Y129.13400 Z71.00000 E0.00182 F2400.00000
G1 X121.57100 Y129.44400 Z71.00000 E0.60517 F2400.00000
G1 X120.79926 Y130.19006 Z71.00000 E0.03542 F2400.00000
G1 X119.92996 Y181.55127 Z71.00000 E1.69516 F2400.00000
G1 X103.05674 Y181.26594 Z71.00000 E0.55690 F2400.00000
G1 X103.92605 Y129.90479 Z71.00000 E1.69516 F2400.00000
G1 X120.79926 Y130.19006 Z71.00000 E0.55690 F2400.00000
G1 X121.18513 Y129.81703 Z71.00000 E0.01771 F2400.00000
G1 X120.30298 Y181.93714 Z71.00000 E1.72021 F2400.00000
G1 X102.67087 Y181.63896 Z71.00000 E0.58194 F2400.00000
G1 X103.55302 Y129.51893 Z71.00000 E1.72021 F2400.00000
G1 X121.18513 Y129.81703 Z71.00000 E0.58194 F2400.00000
G1 X121.57100 Y129.44400 Z71.00000 E0.01771 F2400.00000
G1 X121.52515 Y132.15306 Z71.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 503
G0 X121.57100 Y129.44400 Z71.40000 F20000.00000
G0 X137.65601 Y129.71600 Z71.40000 F20000.00000
G0 X137.65601 Y129.71600 Z71.20000 F20000.00000
G0 X137.65601 Y129.71600 Z71.00000 F20000.00000
; Layers: 504
G0 X137.65601 Y129.71600 Z71.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.11099 Y129.80800 Z71.00000 E0.18004 F2400.00000
G1 X154.12601 Y129.99500 Z71.00000 E0.36355 F2400.00000
G1 X153.23100 Y182.87399 Z71.00000 E1.74526 F2400.00000
G1 X136.76100 Y182.59599 Z71.00000 E0.54359 F2400.00000
G1 X137.65601 Y129.71600 Z71.00000 E1.74529 F2400.00000
G1 X138.40205 Y130.48769 Z71.00000 E0.03542 F2400.00000
G1 X143.09815 Y130.56689 Z71.00000 E0.15499 F2400.00000
G1 X153.35427 Y130.74100 Z71.00000 E0.33850 F2400.00000
G1 X152.48496 Y182.10229 Z71.00000 E1.69517 F2400.00000
G1 X137.53274 Y181.84991 Z71.00000 E0.49349 F2400.00000
G1 X138.40205 Y130.48769 Z71.00000 E1.69520 F2400.00000
G1 X138.02903 Y130.10185 Z71.00000 E0.01771 F2400.00000
G1 X143.10457 Y130.18744 Z71.00000 E0.16752 F2400.00000
G1 X153.74014 Y130.36800 Z71.00000 E0.35102 F2400.00000
G1 X152.85798 Y182.48814 Z71.00000 E1.72021 F2400.00000
G1 X137.14687 Y182.22295 Z71.00000 E0.51854 F2400.00000
G1 X138.02903 Y130.10185 Z71.00000 E1.72024 F2400.00000
G1 X137.65601 Y129.71600 Z71.00000 E0.01771 F2400.00000
G1 X137.75700 Y129.71800 Z71.00000 E0.00327 F2400.00000
; Layers: 505
G0 X137.75700 Y129.71800 Z71.20000 F2400.00000
G1 X143.28799 Y129.81100 Z71.20000 E0.18255 F2400.00000
G1 X154.23000 Y129.99699 Z71.20000 E0.36114 F2400.00000
G1 X153.33501 Y182.87601 Z71.20000 E1.74526 F2400.00000
G1 X136.86301 Y182.59700 Z71.20000 E0.54365 F2400.00000
G1 X137.75700 Y129.71800 Z71.20000 E1.74526 F2400.00000
G1 X138.50307 Y130.48965 Z71.20000 E0.03542 F2400.00000
G1 X143.27516 Y130.56990 Z71.20000 E0.15750 F2400.00000
G1 X153.45826 Y130.74299 Z71.20000 E0.33609 F2400.00000
G1 X152.58896 Y182.10426 Z71.20000 E1.69516 F2400.00000
G1 X137.63473 Y181.85096 Z71.20000 E0.49356 F2400.00000
G1 X138.50307 Y130.48965 Z71.20000 E1.69517 F2400.00000
G1 X138.13004 Y130.10383 Z71.20000 E0.01771 F2400.00000
G1 X143.28158 Y130.19045 Z71.20000 E0.17002 F2400.00000
G1 X153.84413 Y130.36999 Z71.20000 E0.34861 F2400.00000
G1 X152.96198 Y182.49013 Z71.20000 E1.72021 F2400.00000
G1 X137.24887 Y182.22398 Z71.20000 E0.51861 F2400.00000
G1 X138.13004 Y130.10383 Z71.20000 E1.72021 F2400.00000
G1 X137.75700 Y129.71800 Z71.20000 E0.01771 F2400.00000
G1 X140.46607 Y129.76355 Z71.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 506
G0 X137.75700 Y129.71800 Z71.60000 F20000.00000
G0 X121.46900 Y129.44200 Z71.60000 F20000.00000
G0 X121.46900 Y129.44200 Z71.40000 F20000.00000
G0 X121.46900 Y129.44200 Z71.20000 F20000.00000
; Layers: 507
G0 X121.46900 Y129.44200 Z71.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.57400 Y182.32201 Z71.20000 E1.74529 F2400.00000
G1 X102.17900 Y182.00999 Z71.20000 E0.60712 F2400.00000
G1 X103.07400 Y129.13100 Z71.20000 E1.74526 F2400.00000
G1 X103.25400 Y129.13400 Z71.20000 E0.00594 F2400.00000
G1 X121.46900 Y129.44200 Z71.20000 E0.60118 F2400.00000
G1 X120.69727 Y130.18806 Z71.20000 E0.03542 F2400.00000
G1 X119.82795 Y181.55024 Z71.20000 E1.69519 F2400.00000
G1 X102.95074 Y181.26398 Z71.20000 E0.55703 F2400.00000
G1 X103.82005 Y129.90268 Z71.20000 E1.69517 F2400.00000
G1 X120.69727 Y130.18806 Z71.20000 E0.55703 F2400.00000
G1 X121.08313 Y129.81503 Z71.20000 E0.01771 F2400.00000
G1 X120.20097 Y181.93612 Z71.20000 E1.72024 F2400.00000
G1 X102.56487 Y181.63698 Z71.20000 E0.58208 F2400.00000
G1 X103.44702 Y129.51682 Z71.20000 E1.72021 F2400.00000
G1 X121.08313 Y129.81503 Z71.20000 E0.58207 F2400.00000
G1 X121.46900 Y129.44200 Z71.20000 E0.01771 F2400.00000
G1 X121.36600 Y129.44000 Z71.20000 E0.00333 F2400.00000
; Layers: 508
G0 X121.36600 Y129.44000 Z71.40000 F2400.00000
G1 X120.47200 Y182.32001 Z71.40000 E1.74529 F2400.00000
G1 X102.07300 Y182.00900 Z71.40000 E0.60725 F2400.00000
G1 X102.96800 Y129.12900 Z71.40000 E1.74529 F2400.00000
G1 X103.27300 Y129.13400 Z71.40000 E0.01007 F2400.00000
G1 X121.36600 Y129.44000 Z71.40000 E0.59715 F2400.00000
G1 X120.59428 Y130.18606 Z71.40000 E0.03542 F2400.00000
G1 X119.72594 Y181.54829 Z71.40000 E1.69520 F2400.00000
G1 X102.84473 Y181.26294 Z71.40000 E0.55716 F2400.00000
G1 X103.71405 Y129.90057 Z71.40000 E1.69520 F2400.00000
G1 X120.59428 Y130.18606 Z71.40000 E0.55713 F2400.00000
G1 X120.98014 Y129.81303 Z71.40000 E0.01771 F2400.00000
G1 X120.09897 Y181.93415 Z71.40000 E1.72024 F2400.00000
G1 X102.45887 Y181.63597 Z71.40000 E0.58221 F2400.00000
G1 X103.34103 Y129.51471 Z71.40000 E1.72025 F2400.00000
G1 X120.98014 Y129.81303 Z71.40000 E0.58217 F2400.00000
G1 X121.36600 Y129.44000 Z71.40000 E0.01771 F2400.00000
G1 X121.32020 Y132.14906 Z71.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 509
G0 X121.36600 Y129.44000 Z71.80000 F20000.00000
G0 X137.85899 Y129.71899 Z71.80000 F20000.00000
G0 X137.85899 Y129.71899 Z71.60000 F20000.00000
G0 X137.85899 Y129.71899 Z71.40000 F20000.00000
; Layers: 510
G0 X137.85899 Y129.71899 Z71.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.46600 Y129.81400 Z71.40000 E0.18506 F2400.00000
G1 X154.33501 Y129.99800 Z71.40000 E0.35873 F2400.00000
G1 X153.44000 Y182.87801 Z71.40000 E1.74529 F2400.00000
G1 X136.96400 Y182.59900 Z71.40000 E0.54379 F2400.00000
G1 X137.85899 Y129.71899 Z71.40000 E1.74529 F2400.00000
G1 X138.60504 Y130.49074 Z71.40000 E0.03542 F2400.00000
G1 X143.45315 Y130.57289 Z71.40000 E0.16001 F2400.00000
G1 X153.56327 Y130.74404 Z71.40000 E0.33368 F2400.00000
G1 X152.69396 Y182.10626 Z71.40000 E1.69520 F2400.00000
G1 X137.73574 Y181.85296 Z71.40000 E0.49369 F2400.00000
G1 X138.60504 Y130.49074 Z71.40000 E1.69520 F2400.00000
G1 X138.23202 Y130.10487 Z71.40000 E0.01771 F2400.00000
G1 X143.45958 Y130.19344 Z71.40000 E0.17253 F2400.00000
G1 X153.94914 Y130.37102 Z71.40000 E0.34621 F2400.00000
G1 X153.06698 Y182.49213 Z71.40000 E1.72024 F2400.00000
G1 X137.34987 Y182.22598 Z71.40000 E0.51874 F2400.00000
G1 X138.23202 Y130.10487 Z71.40000 E1.72024 F2400.00000
G1 X137.85899 Y129.71899 Z71.40000 E0.01771 F2400.00000
G1 X137.96100 Y129.72099 Z71.40000 E0.00330 F2400.00000
; Layers: 511
G0 X137.96100 Y129.72099 Z71.60000 F2400.00000
G1 X143.64400 Y129.81700 Z71.60000 E0.18757 F2400.00000
G1 X154.44000 Y130.00000 Z71.60000 E0.35632 F2400.00000
G1 X153.54500 Y182.88000 Z71.60000 E1.74529 F2400.00000
G1 X137.06599 Y182.60100 Z71.60000 E0.54389 F2400.00000
G1 X137.96100 Y129.72099 Z71.60000 E1.74529 F2400.00000
G1 X138.70705 Y130.49271 Z71.60000 E0.03542 F2400.00000
G1 X143.63116 Y130.57589 Z71.60000 E0.16252 F2400.00000
G1 X153.66827 Y130.74603 Z71.60000 E0.33127 F2400.00000
G1 X152.79895 Y182.10826 Z71.60000 E1.69520 F2400.00000
G1 X137.83773 Y181.85496 Z71.60000 E0.49379 F2400.00000
G1 X138.70705 Y130.49271 Z71.60000 E1.69520 F2400.00000
G1 X138.33402 Y130.10685 Z71.60000 E0.01771 F2400.00000
G1 X143.63758 Y130.19645 Z71.60000 E0.17504 F2400.00000
G1 X154.05413 Y130.37301 Z71.60000 E0.34380 F2400.00000
G1 X153.17197 Y182.49413 Z71.60000 E1.72024 F2400.00000
G1 X137.45186 Y182.22798 Z71.60000 E0.51884 F2400.00000
G1 X138.33402 Y130.10685 Z71.60000 E1.72024 F2400.00000
G1 X137.96100 Y129.72099 Z71.60000 E0.01771 F2400.00000
G1 X140.67006 Y129.76676 Z71.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 512
G0 X137.96100 Y129.72099 Z72.00000 F20000.00000
G0 X121.26400 Y129.43900 Z72.00000 F20000.00000
G0 X121.26400 Y129.43900 Z71.80000 F20000.00000
G0 X121.26400 Y129.43900 Z71.60000 F20000.00000
; Layers: 513
G0 X121.26400 Y129.43900 Z71.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.36900 Y182.31799 Z71.60000 E1.74526 F2400.00000
G1 X101.96700 Y182.00700 Z71.60000 E0.60735 F2400.00000
G1 X102.86200 Y129.12700 Z71.60000 E1.74529 F2400.00000
G1 X103.29200 Y129.13400 Z71.60000 E0.01419 F2400.00000
G1 X121.26400 Y129.43900 Z71.60000 E0.59316 F2400.00000
G1 X120.49226 Y130.18501 Z71.60000 E0.03542 F2400.00000
G1 X119.62296 Y181.54628 Z71.60000 E1.69516 F2400.00000
G1 X102.73874 Y181.26094 Z71.60000 E0.55726 F2400.00000
G1 X103.60805 Y129.89848 Z71.60000 E1.69520 F2400.00000
G1 X120.49226 Y130.18501 Z71.60000 E0.55726 F2400.00000
G1 X120.87813 Y129.81200 Z71.60000 E0.01771 F2400.00000
G1 X119.99598 Y181.93213 Z71.60000 E1.72021 F2400.00000
G1 X102.35287 Y181.63397 Z71.60000 E0.58231 F2400.00000
G1 X103.23503 Y129.51263 Z71.60000 E1.72025 F2400.00000
G1 X103.28569 Y129.51345 Z71.60000 E0.00167 F2400.00000
G1 X120.87813 Y129.81200 Z71.60000 E0.58063 F2400.00000
G1 X121.26400 Y129.43900 Z71.60000 E0.01771 F2400.00000
G1 X121.16200 Y129.43700 Z71.60000 E0.00330 F2400.00000
; Layers: 514
G0 X121.16200 Y129.43700 Z71.80000 F2400.00000
G1 X120.26700 Y182.31599 Z71.80000 E1.74526 F2400.00000
G1 X101.86100 Y182.00500 Z71.80000 E0.60748 F2400.00000
G1 X102.75600 Y129.12500 Z71.80000 E1.74529 F2400.00000
G1 X103.31100 Y129.13499 Z71.80000 E0.01832 F2400.00000
G1 X121.16200 Y129.43700 Z71.80000 E0.58917 F2400.00000
G1 X120.39027 Y130.18305 Z71.80000 E0.03542 F2400.00000
G1 X119.52095 Y181.54428 Z71.80000 E1.69516 F2400.00000
G1 X102.63274 Y181.25894 Z71.80000 E0.55739 F2400.00000
G1 X103.50203 Y129.89734 Z71.80000 E1.69518 F2400.00000
G1 X120.39027 Y130.18305 Z71.80000 E0.55739 F2400.00000
G1 X120.77613 Y129.81002 Z71.80000 E0.01771 F2400.00000
G1 X119.89397 Y181.93014 Z71.80000 E1.72021 F2400.00000
G1 X102.24687 Y181.63197 Z71.80000 E0.58244 F2400.00000
G1 X103.12901 Y129.51128 Z71.80000 E1.72023 F2400.00000
G1 X103.30437 Y129.51444 Z71.80000 E0.00579 F2400.00000
G1 X120.77613 Y129.81002 Z71.80000 E0.57665 F2400.00000
G1 X121.16200 Y129.43700 Z71.80000 E0.01771 F2400.00000
G1 X121.11615 Y132.14606 Z71.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 515
G0 X121.16200 Y129.43700 Z72.20000 F20000.00000
G0 X138.06300 Y129.72301 Z72.20000 F20000.00000
G0 X138.06300 Y129.72301 Z72.00000 F20000.00000
G0 X138.06300 Y129.72301 Z71.80000 F20000.00000
; Layers: 516
G0 X138.06300 Y129.72301 Z71.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.82100 Y129.82001 Z71.80000 E0.19004 F2400.00000
G1 X154.54401 Y130.00200 Z71.80000 E0.35391 F2400.00000
G1 X153.64900 Y182.88100 Z71.80000 E1.74526 F2400.00000
G1 X137.16800 Y182.60300 Z71.80000 E0.54395 F2400.00000
G1 X138.06300 Y129.72301 Z71.80000 E1.74529 F2400.00000
G1 X138.80905 Y130.49468 Z71.80000 E0.03542 F2400.00000
G1 X143.80817 Y130.57890 Z71.80000 E0.16499 F2400.00000
G1 X153.77227 Y130.74801 Z71.80000 E0.32886 F2400.00000
G1 X152.90295 Y182.10930 Z71.80000 E1.69517 F2400.00000
G1 X137.93974 Y181.85691 Z71.80000 E0.49386 F2400.00000
G1 X138.80905 Y130.49468 Z71.80000 E1.69520 F2400.00000
G1 X138.43603 Y130.10885 Z71.80000 E0.01771 F2400.00000
G1 X143.81458 Y130.19945 Z71.80000 E0.17752 F2400.00000
G1 X154.15814 Y130.37500 Z71.80000 E0.34139 F2400.00000
G1 X153.27598 Y182.49515 Z71.80000 E1.72021 F2400.00000
G1 X137.55387 Y182.22995 Z71.80000 E0.51890 F2400.00000
G1 X138.43603 Y130.10885 Z71.80000 E1.72024 F2400.00000
G1 X138.06300 Y129.72301 Z71.80000 E0.01771 F2400.00000
G1 X138.16499 Y129.72501 Z71.80000 E0.00330 F2400.00000
; Layers: 517
G0 X138.16499 Y129.72501 Z72.00000 F2400.00000
G1 X143.99899 Y129.82300 Z72.00000 E0.19255 F2400.00000
G1 X154.64900 Y130.00400 Z72.00000 E0.35150 F2400.00000
G1 X153.75400 Y182.88300 Z72.00000 E1.74526 F2400.00000
G1 X137.27000 Y182.60400 Z72.00000 E0.54405 F2400.00000
G1 X138.16499 Y129.72501 Z72.00000 E1.74526 F2400.00000
G1 X138.91104 Y130.49664 Z72.00000 E0.03542 F2400.00000
G1 X143.98617 Y130.58189 Z72.00000 E0.16750 F2400.00000
G1 X153.87727 Y130.74999 Z72.00000 E0.32645 F2400.00000
G1 X153.00795 Y182.11126 Z72.00000 E1.69516 F2400.00000
G1 X138.04174 Y181.85796 Z72.00000 E0.49396 F2400.00000
G1 X138.91104 Y130.49664 Z72.00000 E1.69517 F2400.00000
G1 X138.53802 Y130.11083 Z72.00000 E0.01771 F2400.00000
G1 X143.99258 Y130.20244 Z72.00000 E0.18003 F2400.00000
G1 X154.26313 Y130.37699 Z72.00000 E0.33898 F2400.00000
G1 X153.38097 Y182.49713 Z72.00000 E1.72021 F2400.00000
G1 X137.65587 Y182.23098 Z72.00000 E0.51900 F2400.00000
G1 X138.53802 Y130.11083 Z72.00000 E1.72021 F2400.00000
G1 X138.16499 Y129.72501 Z72.00000 E0.01771 F2400.00000
G1 X140.87406 Y129.77051 Z72.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 518
G0 X138.16499 Y129.72501 Z72.40000 F20000.00000
G0 X121.06000 Y129.43500 Z72.40000 F20000.00000
G0 X121.06000 Y129.43500 Z72.20000 F20000.00000
G0 X121.06000 Y129.43500 Z72.00000 F20000.00000
; Layers: 519
G0 X121.06000 Y129.43500 Z72.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.16500 Y182.31500 Z72.00000 E1.74529 F2400.00000
G1 X101.75600 Y182.00301 Z72.00000 E0.60758 F2400.00000
G1 X102.65000 Y129.12399 Z72.00000 E1.74526 F2400.00000
G1 X103.33000 Y129.13499 Z72.00000 E0.02244 F2400.00000
G1 X121.06000 Y129.43500 Z72.00000 E0.58517 F2400.00000
G1 X120.28826 Y130.18105 Z72.00000 E0.03542 F2400.00000
G1 X119.41895 Y181.54325 Z72.00000 E1.69520 F2400.00000
G1 X102.52772 Y181.25698 Z72.00000 E0.55749 F2400.00000
G1 X103.39607 Y129.89522 Z72.00000 E1.69518 F2400.00000
G1 X120.28826 Y130.18105 Z72.00000 E0.55752 F2400.00000
G1 X120.67413 Y129.80802 Z72.00000 E0.01771 F2400.00000
G1 X119.79198 Y181.92913 Z72.00000 E1.72024 F2400.00000
G1 X102.14186 Y181.62999 Z72.00000 E0.58254 F2400.00000
G1 X103.02304 Y129.50958 Z72.00000 E1.72022 F2400.00000
G1 X103.32372 Y129.51444 Z72.00000 E0.00992 F2400.00000
G1 X120.67413 Y129.80802 Z72.00000 E0.57265 F2400.00000
G1 X121.06000 Y129.43500 Z72.00000 E0.01771 F2400.00000
G1 X120.95800 Y129.43300 Z72.00000 E0.00330 F2400.00000
; Layers: 520
G0 X120.95800 Y129.43300 Z72.20000 F2400.00000
G1 X120.06300 Y182.31300 Z72.20000 E1.74529 F2400.00000
G1 X101.65000 Y182.00101 Z72.20000 E0.60772 F2400.00000
G1 X102.54500 Y129.12199 Z72.20000 E1.74526 F2400.00000
G1 X103.34800 Y129.13499 Z72.20000 E0.02650 F2400.00000
G1 X120.95800 Y129.43300 Z72.20000 E0.58121 F2400.00000
G1 X120.18626 Y130.17905 Z72.20000 E0.03542 F2400.00000
G1 X119.31696 Y181.54125 Z72.20000 E1.69520 F2400.00000
G1 X102.42174 Y181.25497 Z72.20000 E0.55762 F2400.00000
G1 X103.29105 Y129.89317 Z72.20000 E1.69518 F2400.00000
G1 X103.33544 Y129.89389 Z72.20000 E0.00146 F2400.00000
G1 X120.18626 Y130.17905 Z72.20000 E0.55616 F2400.00000
G1 X120.57213 Y129.80602 Z72.20000 E0.01771 F2400.00000
G1 X119.68998 Y181.92713 Z72.20000 E1.72024 F2400.00000
G1 X102.03587 Y181.62799 Z72.20000 E0.58267 F2400.00000
G1 X102.91803 Y129.50758 Z72.20000 E1.72022 F2400.00000
G1 X103.34172 Y129.51444 Z72.20000 E0.01398 F2400.00000
G1 X120.57213 Y129.80602 Z72.20000 E0.56869 F2400.00000
G1 X120.95800 Y129.43300 Z72.20000 E0.01771 F2400.00000
G1 X120.91215 Y132.14206 Z72.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 521
G0 X120.95800 Y129.43300 Z72.60000 F20000.00000
G0 X138.26601 Y129.72600 Z72.60000 F20000.00000
G0 X138.26601 Y129.72600 Z72.40000 F20000.00000
G0 X138.26601 Y129.72600 Z72.20000 F20000.00000
; Layers: 522
G0 X138.26601 Y129.72600 Z72.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.17700 Y129.82600 Z72.20000 E0.19509 F2400.00000
G1 X154.75301 Y130.00500 Z72.20000 E0.34906 F2400.00000
G1 X153.85800 Y182.88499 Z72.20000 E1.74529 F2400.00000
G1 X137.37100 Y182.60600 Z72.20000 E0.54415 F2400.00000
G1 X138.26601 Y129.72600 Z72.20000 E1.74529 F2400.00000
G1 X139.01205 Y130.49773 Z72.20000 E0.03542 F2400.00000
G1 X144.16416 Y130.58490 Z72.20000 E0.17004 F2400.00000
G1 X153.98127 Y130.75105 Z72.20000 E0.32401 F2400.00000
G1 X153.11195 Y182.11326 Z72.20000 E1.69520 F2400.00000
G1 X138.14274 Y181.85995 Z72.20000 E0.49405 F2400.00000
G1 X139.01205 Y130.49773 Z72.20000 E1.69520 F2400.00000
G1 X138.63903 Y130.11186 Z72.20000 E0.01771 F2400.00000
G1 X144.17058 Y130.20545 Z72.20000 E0.18257 F2400.00000
G1 X154.36714 Y130.37803 Z72.20000 E0.33653 F2400.00000
G1 X153.48498 Y182.49913 Z72.20000 E1.72024 F2400.00000
G1 X137.75687 Y182.23298 Z72.20000 E0.51910 F2400.00000
G1 X138.63903 Y130.11186 Z72.20000 E1.72024 F2400.00000
G1 X138.26601 Y129.72600 Z72.20000 E0.01771 F2400.00000
G1 X138.36800 Y129.72800 Z72.20000 E0.00330 F2400.00000
; Layers: 523
G0 X138.36800 Y129.72800 Z72.40000 F2400.00000
G1 X144.35400 Y129.82899 Z72.40000 E0.19757 F2400.00000
G1 X154.85800 Y130.00700 Z72.40000 E0.34668 F2400.00000
G1 X153.96300 Y182.88699 Z72.40000 E1.74529 F2400.00000
G1 X137.47301 Y182.60800 Z72.40000 E0.54425 F2400.00000
G1 X138.36800 Y129.72800 Z72.40000 E1.74529 F2400.00000
G1 X139.11404 Y130.49969 Z72.40000 E0.03542 F2400.00000
G1 X144.34117 Y130.58789 Z72.40000 E0.17252 F2400.00000
G1 X154.08627 Y130.75303 Z72.40000 E0.32163 F2400.00000
G1 X153.21695 Y182.11526 Z72.40000 E1.69520 F2400.00000
G1 X138.24474 Y181.86195 Z72.40000 E0.49415 F2400.00000
G1 X139.11404 Y130.49969 Z72.40000 E1.69520 F2400.00000
G1 X138.74102 Y130.11384 Z72.40000 E0.01771 F2400.00000
G1 X144.34759 Y130.20844 Z72.40000 E0.18504 F2400.00000
G1 X154.47213 Y130.38002 Z72.40000 E0.33416 F2400.00000
G1 X153.58997 Y182.50113 Z72.40000 E1.72024 F2400.00000
G1 X137.85887 Y182.23498 Z72.40000 E0.51920 F2400.00000
G1 X138.74102 Y130.11384 Z72.40000 E1.72024 F2400.00000
G1 X138.36800 Y129.72800 Z72.40000 E0.01771 F2400.00000
G1 X141.07706 Y129.77371 Z72.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 524
G0 X138.36800 Y129.72800 Z72.80000 F20000.00000
G0 X120.85600 Y129.43201 Z72.80000 F20000.00000
G0 X120.85600 Y129.43201 Z72.60000 F20000.00000
G0 X120.85600 Y129.43201 Z72.40000 F20000.00000
; Layers: 525
G0 X120.85600 Y129.43201 Z72.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.96100 Y182.31100 Z72.40000 E1.74526 F2400.00000
G1 X101.54400 Y182.00000 Z72.40000 E0.60785 F2400.00000
G1 X102.43900 Y129.12000 Z72.40000 E1.74529 F2400.00000
G1 X103.36700 Y129.13600 Z72.40000 E0.03063 F2400.00000
G1 X120.85600 Y129.43201 Z72.40000 E0.57722 F2400.00000
G1 X120.08427 Y130.17805 Z72.40000 E0.03542 F2400.00000
G1 X119.21495 Y181.53930 Z72.40000 E1.69516 F2400.00000
G1 X102.31573 Y181.25392 Z72.40000 E0.55775 F2400.00000
G1 X103.18505 Y129.89198 Z72.40000 E1.69519 F2400.00000
G1 X103.35403 Y129.89489 Z72.40000 E0.00558 F2400.00000
G1 X120.08427 Y130.17805 Z72.40000 E0.55218 F2400.00000
G1 X120.47013 Y129.80503 Z72.40000 E0.01771 F2400.00000
G1 X119.58797 Y181.92515 Z72.40000 E1.72021 F2400.00000
G1 X101.92987 Y181.62696 Z72.40000 E0.58280 F2400.00000
G1 X102.81202 Y129.50599 Z72.40000 E1.72024 F2400.00000
G1 X103.36051 Y129.51545 Z72.40000 E0.01810 F2400.00000
G1 X120.47013 Y129.80503 Z72.40000 E0.56470 F2400.00000
G1 X120.85600 Y129.43201 Z72.40000 E0.01771 F2400.00000
G1 X120.75400 Y129.42999 Z72.40000 E0.00330 F2400.00000
; Layers: 526
G0 X120.75400 Y129.42999 Z72.60000 F2400.00000
G1 X119.85900 Y182.31000 Z72.60000 E1.74529 F2400.00000
G1 X101.43800 Y181.99800 Z72.60000 E0.60798 F2400.00000
G1 X102.33300 Y129.11800 Z72.60000 E1.74529 F2400.00000
G1 X103.38600 Y129.13600 Z72.60000 E0.03475 F2400.00000
G1 X120.75400 Y129.42999 Z72.60000 E0.57323 F2400.00000
G1 X119.98226 Y130.17604 Z72.60000 E0.03542 F2400.00000
G1 X119.11295 Y181.53825 Z72.60000 E1.69520 F2400.00000
G1 X102.20974 Y181.25196 Z72.60000 E0.55789 F2400.00000
G1 X103.07904 Y129.88986 Z72.60000 E1.69519 F2400.00000
G1 X103.37309 Y129.89489 Z72.60000 E0.00970 F2400.00000
G1 X119.98226 Y130.17604 Z72.60000 E0.54818 F2400.00000
G1 X120.36813 Y129.80302 Z72.60000 E0.01771 F2400.00000
G1 X119.48598 Y181.92413 Z72.60000 E1.72024 F2400.00000
G1 X101.82387 Y181.62498 Z72.60000 E0.58293 F2400.00000
G1 X102.70602 Y129.50393 Z72.60000 E1.72024 F2400.00000
G1 X103.37955 Y129.51545 Z72.60000 E0.02223 F2400.00000
G1 X120.36813 Y129.80302 Z72.60000 E0.56070 F2400.00000
G1 X120.75400 Y129.42999 Z72.60000 E0.01771 F2400.00000
G1 X120.70815 Y132.13905 Z72.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 527
G0 X120.75400 Y129.42999 Z73.00000 F20000.00000
G0 X138.47000 Y129.73000 Z73.00000 F20000.00000
G0 X138.47000 Y129.73000 Z72.80000 F20000.00000
G0 X138.47000 Y129.73000 Z72.60000 F20000.00000
; Layers: 528
G0 X138.47000 Y129.73000 Z72.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.53200 Y129.83200 Z72.60000 E0.20007 F2400.00000
G1 X154.96300 Y130.00900 Z72.60000 E0.34427 F2400.00000
G1 X154.06799 Y182.88901 Z72.60000 E1.74529 F2400.00000
G1 X137.57500 Y182.60899 Z72.60000 E0.54435 F2400.00000
G1 X138.47000 Y129.73000 Z72.60000 E1.74526 F2400.00000
G1 X139.21605 Y130.50166 Z72.60000 E0.03542 F2400.00000
G1 X144.51917 Y130.59089 Z72.60000 E0.17503 F2400.00000
G1 X154.19126 Y130.75502 Z72.60000 E0.31922 F2400.00000
G1 X153.32195 Y182.11723 Z72.60000 E1.69520 F2400.00000
G1 X138.34673 Y181.86299 Z72.60000 E0.49425 F2400.00000
G1 X139.21605 Y130.50166 Z72.60000 E1.69517 F2400.00000
G1 X138.84303 Y130.11583 Z72.60000 E0.01771 F2400.00000
G1 X144.52559 Y130.21145 Z72.60000 E0.18755 F2400.00000
G1 X154.57713 Y130.38201 Z72.60000 E0.33175 F2400.00000
G1 X153.69497 Y182.50312 Z72.60000 E1.72024 F2400.00000
G1 X137.96086 Y182.23599 Z72.60000 E0.51930 F2400.00000
G1 X138.84303 Y130.11583 Z72.60000 E1.72021 F2400.00000
G1 X138.47000 Y129.73000 Z72.60000 E0.01771 F2400.00000
G1 X138.57201 Y129.73199 Z72.60000 E0.00330 F2400.00000
; Layers: 529
G0 X138.57201 Y129.73199 Z72.80000 F2400.00000
G1 X144.71001 Y129.83501 Z72.80000 E0.20258 F2400.00000
G1 X155.06700 Y130.01100 Z72.80000 E0.34183 F2400.00000
G1 X154.17200 Y182.89000 Z72.80000 E1.74526 F2400.00000
G1 X137.67700 Y182.61099 Z72.80000 E0.54441 F2400.00000
G1 X138.57201 Y129.73199 Z72.80000 E1.74526 F2400.00000
G1 X139.31805 Y130.50362 Z72.80000 E0.03542 F2400.00000
G1 X144.69719 Y130.59390 Z72.80000 E0.17754 F2400.00000
G1 X154.29527 Y130.75700 Z72.80000 E0.31678 F2400.00000
G1 X153.42595 Y182.11827 Z72.80000 E1.69516 F2400.00000
G1 X138.44874 Y181.86494 Z72.80000 E0.49432 F2400.00000
G1 X139.31805 Y130.50362 Z72.80000 E1.69517 F2400.00000
G1 X138.94503 Y130.11781 Z72.80000 E0.01771 F2400.00000
G1 X144.70360 Y130.21445 Z72.80000 E0.19006 F2400.00000
G1 X154.68113 Y130.38400 Z72.80000 E0.32931 F2400.00000
G1 X153.79897 Y182.50414 Z72.80000 E1.72021 F2400.00000
G1 X138.06287 Y182.23796 Z72.80000 E0.51937 F2400.00000
G1 X138.94503 Y130.11781 Z72.80000 E1.72021 F2400.00000
G1 X138.57201 Y129.73199 Z72.80000 E0.01771 F2400.00000
G1 X141.28107 Y129.77746 Z72.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 530
G0 X138.57201 Y129.73199 Z73.20000 F20000.00000
G0 X120.65200 Y129.42799 Z73.20000 F20000.00000
G0 X120.65200 Y129.42799 Z73.00000 F20000.00000
G0 X120.65200 Y129.42799 Z72.80000 F20000.00000
; Layers: 531
G0 X120.65200 Y129.42799 Z72.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.75700 Y182.30800 Z72.80000 E1.74529 F2400.00000
G1 X101.33200 Y181.99600 Z72.80000 E0.60811 F2400.00000
G1 X102.22700 Y129.11600 Z72.80000 E1.74529 F2400.00000
G1 X103.40500 Y129.13600 Z72.80000 E0.03888 F2400.00000
G1 X120.65200 Y129.42799 Z72.80000 E0.56923 F2400.00000
G1 X119.88026 Y130.17404 Z72.80000 E0.03542 F2400.00000
G1 X119.01096 Y181.53626 Z72.80000 E1.69520 F2400.00000
G1 X102.10374 Y181.24996 Z72.80000 E0.55802 F2400.00000
G1 X102.97304 Y129.88778 Z72.80000 E1.69519 F2400.00000
G1 X103.39213 Y129.89489 Z72.80000 E0.01383 F2400.00000
G1 X119.88026 Y130.17404 Z72.80000 E0.54419 F2400.00000
G1 X120.26613 Y129.80102 Z72.80000 E0.01771 F2400.00000
G1 X119.38398 Y181.92213 Z72.80000 E1.72024 F2400.00000
G1 X101.71787 Y181.62298 Z72.80000 E0.58307 F2400.00000
G1 X102.60002 Y129.50189 Z72.80000 E1.72024 F2400.00000
G1 X103.39856 Y129.51545 Z72.80000 E0.02636 F2400.00000
G1 X120.26613 Y129.80102 Z72.80000 E0.55671 F2400.00000
G1 X120.65200 Y129.42799 Z72.80000 E0.01771 F2400.00000
G1 X120.54900 Y129.42700 Z72.80000 E0.00333 F2400.00000
; Layers: 532
G0 X120.54900 Y129.42700 Z73.00000 F2400.00000
G1 X119.65500 Y182.30600 Z73.00000 E1.74526 F2400.00000
G1 X101.22600 Y181.99400 Z73.00000 E0.60824 F2400.00000
G1 X102.12100 Y129.11501 Z73.00000 E1.74526 F2400.00000
G1 X103.42400 Y129.13699 Z73.00000 E0.04301 F2400.00000
G1 X120.54900 Y129.42700 Z73.00000 E0.56521 F2400.00000
G1 X119.77728 Y130.17304 Z73.00000 E0.03542 F2400.00000
G1 X118.90894 Y181.53426 Z73.00000 E1.69516 F2400.00000
G1 X101.99773 Y181.24796 Z73.00000 E0.55815 F2400.00000
G1 X102.86705 Y129.88670 Z73.00000 E1.69516 F2400.00000
G1 X103.41117 Y129.89588 Z73.00000 E0.01796 F2400.00000
G1 X119.77728 Y130.17304 Z73.00000 E0.54016 F2400.00000
G1 X120.16314 Y129.80002 Z73.00000 E0.01771 F2400.00000
G1 X119.28197 Y181.92013 Z73.00000 E1.72021 F2400.00000
G1 X101.61187 Y181.62098 Z73.00000 E0.58320 F2400.00000
G1 X102.49403 Y129.50085 Z73.00000 E1.72021 F2400.00000
G1 X103.41759 Y129.51644 Z73.00000 E0.03048 F2400.00000
G1 X120.16314 Y129.80002 Z73.00000 E0.55268 F2400.00000
G1 X120.54900 Y129.42700 Z73.00000 E0.01771 F2400.00000
G1 X120.50320 Y132.13606 Z73.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 533
G0 X120.54900 Y129.42700 Z73.40000 F20000.00000
G0 X138.67300 Y129.73300 Z73.40000 F20000.00000
G0 X138.67300 Y129.73300 Z73.20000 F20000.00000
G0 X138.67300 Y129.73300 Z73.00000 F20000.00000
; Layers: 534
G0 X138.67300 Y129.73300 Z73.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.88699 Y129.83800 Z73.00000 E0.20509 F2400.00000
G1 X155.17200 Y130.01199 Z73.00000 E0.33945 F2400.00000
G1 X154.27699 Y182.89200 Z73.00000 E1.74529 F2400.00000
G1 X137.77901 Y182.61301 Z73.00000 E0.54451 F2400.00000
G1 X138.67300 Y129.73300 Z73.00000 E1.74529 F2400.00000
G1 X139.41907 Y130.50472 Z73.00000 E0.03542 F2400.00000
G1 X144.87416 Y130.59689 Z73.00000 E0.18004 F2400.00000
G1 X154.40026 Y130.75805 Z73.00000 E0.31441 F2400.00000
G1 X153.53095 Y182.12027 Z73.00000 E1.69520 F2400.00000
G1 X138.55073 Y181.86695 Z73.00000 E0.49442 F2400.00000
G1 X139.41907 Y130.50472 Z73.00000 E1.69520 F2400.00000
G1 X139.04604 Y130.11886 Z73.00000 E0.01771 F2400.00000
G1 X144.88058 Y130.21744 Z73.00000 E0.19257 F2400.00000
G1 X154.78613 Y130.38502 Z73.00000 E0.32693 F2400.00000
G1 X153.90397 Y182.50614 Z73.00000 E1.72024 F2400.00000
G1 X138.16487 Y182.23998 Z73.00000 E0.51946 F2400.00000
G1 X139.04604 Y130.11886 Z73.00000 E1.72024 F2400.00000
G1 X138.67300 Y129.73300 Z73.00000 E0.01771 F2400.00000
G1 X138.77499 Y129.73500 Z73.00000 E0.00330 F2400.00000
; Layers: 535
G0 X138.77499 Y129.73500 Z73.20000 F2400.00000
G1 X145.06500 Y129.84100 Z73.20000 E0.20760 F2400.00000
G1 X155.27600 Y130.01401 Z73.20000 E0.33701 F2400.00000
G1 X154.38200 Y182.89400 Z73.20000 E1.74529 F2400.00000
G1 X137.88000 Y182.61501 Z73.20000 E0.54464 F2400.00000
G1 X138.77499 Y129.73500 Z73.20000 E1.74529 F2400.00000
G1 X139.52104 Y130.50668 Z73.20000 E0.03542 F2400.00000
G1 X145.05218 Y130.59990 Z73.20000 E0.18255 F2400.00000
G1 X154.50428 Y130.76004 Z73.20000 E0.31196 F2400.00000
G1 X153.63594 Y182.12228 Z73.20000 E1.69520 F2400.00000
G1 X138.65174 Y181.86894 Z73.20000 E0.49455 F2400.00000
G1 X139.52104 Y130.50668 Z73.20000 E1.69520 F2400.00000
G1 X139.14802 Y130.12084 Z73.20000 E0.01771 F2400.00000
G1 X145.05859 Y130.22045 Z73.20000 E0.19508 F2400.00000
G1 X154.89014 Y130.38702 Z73.20000 E0.32449 F2400.00000
G1 X154.00897 Y182.50814 Z73.20000 E1.72024 F2400.00000
G1 X138.26587 Y182.24197 Z73.20000 E0.51960 F2400.00000
G1 X139.14802 Y130.12084 Z73.20000 E1.72024 F2400.00000
G1 X138.77499 Y129.73500 Z73.20000 E0.01771 F2400.00000
G1 X141.48406 Y129.78066 Z73.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 536
G0 X138.77499 Y129.73500 Z73.60000 F20000.00000
G0 X120.44700 Y129.42500 Z73.60000 F20000.00000
G0 X120.44700 Y129.42500 Z73.40000 F20000.00000
G0 X120.44700 Y129.42500 Z73.20000 F20000.00000
; Layers: 537
G0 X120.44700 Y129.42500 Z73.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.55200 Y182.30400 Z73.20000 E1.74526 F2400.00000
G1 X101.12100 Y181.99200 Z73.20000 E0.60831 F2400.00000
G1 X102.01500 Y129.11301 Z73.20000 E1.74526 F2400.00000
G1 X103.44300 Y129.13699 Z73.20000 E0.04713 F2400.00000
G1 X120.44700 Y129.42500 Z73.20000 E0.56121 F2400.00000
G1 X119.67526 Y130.17104 Z73.20000 E0.03542 F2400.00000
G1 X118.80596 Y181.53226 Z73.20000 E1.69516 F2400.00000
G1 X101.89272 Y181.24596 Z73.20000 E0.55822 F2400.00000
G1 X102.76106 Y129.88465 Z73.20000 E1.69517 F2400.00000
G1 X103.43020 Y129.89589 Z73.20000 E0.02208 F2400.00000
G1 X119.67526 Y130.17104 Z73.20000 E0.53616 F2400.00000
G1 X120.06113 Y129.79802 Z73.20000 E0.01771 F2400.00000
G1 X119.17898 Y181.91813 Z73.20000 E1.72021 F2400.00000
G1 X101.50686 Y181.61898 Z73.20000 E0.58326 F2400.00000
G1 X102.38803 Y129.49883 Z73.20000 E1.72021 F2400.00000
G1 X103.43660 Y129.51644 Z73.20000 E0.03461 F2400.00000
G1 X120.06113 Y129.79802 Z73.20000 E0.54869 F2400.00000
G1 X120.44700 Y129.42500 Z73.20000 E0.01771 F2400.00000
G1 X120.34500 Y129.42300 Z73.20000 E0.00330 F2400.00000
; Layers: 538
G0 X120.34500 Y129.42300 Z73.40000 F2400.00000
G1 X119.45000 Y182.30299 Z73.40000 E1.74529 F2400.00000
G1 X101.01500 Y181.99100 Z73.40000 E0.60844 F2400.00000
G1 X101.91000 Y129.11099 Z73.40000 E1.74529 F2400.00000
G1 X103.46200 Y129.13699 Z73.40000 E0.05122 F2400.00000
G1 X120.34500 Y129.42300 Z73.40000 E0.55722 F2400.00000
G1 X119.57327 Y130.16904 Z73.40000 E0.03542 F2400.00000
G1 X118.70395 Y181.53126 Z73.40000 E1.69520 F2400.00000
G1 X101.78674 Y181.24495 Z73.40000 E0.55835 F2400.00000
G1 X102.65605 Y129.88260 Z73.40000 E1.69520 F2400.00000
G1 X103.44921 Y129.89589 Z73.40000 E0.02618 F2400.00000
G1 X119.57327 Y130.16904 Z73.40000 E0.53217 F2400.00000
G1 X119.95913 Y129.79602 Z73.40000 E0.01771 F2400.00000
G1 X119.07697 Y181.91713 Z73.40000 E1.72024 F2400.00000
G1 X101.40087 Y181.61797 Z73.40000 E0.58340 F2400.00000
G1 X102.28303 Y129.49680 Z73.40000 E1.72025 F2400.00000
G1 X103.45561 Y129.51644 Z73.40000 E0.03870 F2400.00000
G1 X119.95913 Y129.79602 Z73.40000 E0.54469 F2400.00000
G1 X120.34500 Y129.42300 Z73.40000 E0.01771 F2400.00000
G1 X120.29915 Y132.13206 Z73.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 539
G0 X120.34500 Y129.42300 Z73.80000 F20000.00000
G0 X138.87700 Y129.73700 Z73.80000 F20000.00000
G0 X138.87700 Y129.73700 Z73.60000 F20000.00000
G0 X138.87700 Y129.73700 Z73.40000 F20000.00000
; Layers: 540
G0 X138.87700 Y129.73700 Z73.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.24300 Y129.84399 Z73.40000 E0.21011 F2400.00000
G1 X155.38100 Y130.01601 Z73.40000 E0.33460 F2400.00000
G1 X154.48599 Y182.89600 Z73.40000 E1.74529 F2400.00000
G1 X137.98199 Y182.61600 Z73.40000 E0.54471 F2400.00000
G1 X138.87700 Y129.73700 Z73.40000 E1.74526 F2400.00000
G1 X139.62305 Y130.50865 Z73.40000 E0.03542 F2400.00000
G1 X145.23018 Y130.60289 Z73.40000 E0.18506 F2400.00000
G1 X154.60926 Y130.76202 Z73.40000 E0.30955 F2400.00000
G1 X153.73995 Y182.12423 Z73.40000 E1.69520 F2400.00000
G1 X138.75373 Y181.86998 Z73.40000 E0.49462 F2400.00000
G1 X139.62305 Y130.50865 Z73.40000 E1.69517 F2400.00000
G1 X139.25002 Y130.12282 Z73.40000 E0.01771 F2400.00000
G1 X145.23659 Y130.22344 Z73.40000 E0.19758 F2400.00000
G1 X154.99513 Y130.38901 Z73.40000 E0.32208 F2400.00000
G1 X154.11297 Y182.51011 Z73.40000 E1.72024 F2400.00000
G1 X138.36786 Y182.24299 Z73.40000 E0.51966 F2400.00000
G1 X139.25002 Y130.12282 Z73.40000 E1.72021 F2400.00000
G1 X138.87700 Y129.73700 Z73.40000 E0.01771 F2400.00000
G1 X138.97900 Y129.73801 Z73.40000 E0.00330 F2400.00000
; Layers: 541
G0 X138.97900 Y129.73801 Z73.60000 F2400.00000
G1 X145.42000 Y129.84700 Z73.60000 E0.21258 F2400.00000
G1 X155.48599 Y130.01801 Z73.60000 E0.33223 F2400.00000
G1 X154.59100 Y182.89700 Z73.60000 E1.74526 F2400.00000
G1 X138.08400 Y182.61800 Z73.60000 E0.54481 F2400.00000
G1 X138.97900 Y129.73801 Z73.60000 E1.74529 F2400.00000
G1 X139.72505 Y130.50974 Z73.60000 E0.03542 F2400.00000
G1 X145.40713 Y130.60589 Z73.60000 E0.18754 F2400.00000
G1 X154.71426 Y130.76400 Z73.60000 E0.30718 F2400.00000
G1 X153.84496 Y182.12528 Z73.60000 E1.69517 F2400.00000
G1 X138.85574 Y181.87193 Z73.60000 E0.49471 F2400.00000
G1 X139.72505 Y130.50974 Z73.60000 E1.69520 F2400.00000
G1 X139.35203 Y130.12387 Z73.60000 E0.01771 F2400.00000
G1 X145.41356 Y130.22645 Z73.60000 E0.20006 F2400.00000
G1 X155.10012 Y130.39100 Z73.60000 E0.31970 F2400.00000
G1 X154.21798 Y182.51114 Z73.60000 E1.72021 F2400.00000
G1 X138.46987 Y182.24496 Z73.60000 E0.51976 F2400.00000
G1 X139.35203 Y130.12387 Z73.60000 E1.72024 F2400.00000
G1 X138.97900 Y129.73801 Z73.60000 E0.01771 F2400.00000
G1 X141.68806 Y129.78385 Z73.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 542
G0 X138.97900 Y129.73801 Z74.00000 F20000.00000
G0 X120.24300 Y129.42101 Z74.00000 F20000.00000
G0 X120.24300 Y129.42101 Z73.80000 F20000.00000
G0 X120.24300 Y129.42101 Z73.60000 F20000.00000
; Layers: 543
G0 X120.24300 Y129.42101 Z73.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.34800 Y182.30099 Z73.60000 E1.74529 F2400.00000
G1 X100.90900 Y181.98900 Z73.60000 E0.60857 F2400.00000
G1 X101.80400 Y129.10899 Z73.60000 E1.74529 F2400.00000
G1 X103.48000 Y129.13800 Z73.60000 E0.05532 F2400.00000
G1 X120.24300 Y129.42101 Z73.60000 E0.55326 F2400.00000
G1 X119.47126 Y130.16708 Z73.60000 E0.03542 F2400.00000
G1 X118.60195 Y181.52926 Z73.60000 E1.69519 F2400.00000
G1 X101.68073 Y181.24295 Z73.60000 E0.55848 F2400.00000
G1 X102.55004 Y129.88102 Z73.60000 E1.69519 F2400.00000
G1 X103.46703 Y129.89689 Z73.60000 E0.03027 F2400.00000
G1 X119.47126 Y130.16708 Z73.60000 E0.52821 F2400.00000
G1 X119.85713 Y129.79404 Z73.60000 E0.01771 F2400.00000
G1 X118.97498 Y181.91513 Z73.60000 E1.72024 F2400.00000
G1 X101.29486 Y181.61597 Z73.60000 E0.58353 F2400.00000
G1 X102.17702 Y129.49501 Z73.60000 E1.72024 F2400.00000
G1 X103.47352 Y129.51745 Z73.60000 E0.04279 F2400.00000
G1 X119.85713 Y129.79404 Z73.60000 E0.54074 F2400.00000
G1 X120.24300 Y129.42101 Z73.60000 E0.01771 F2400.00000
G1 X120.14100 Y129.42000 Z73.60000 E0.00330 F2400.00000
; Layers: 544
G0 X120.14100 Y129.42000 Z73.80000 F2400.00000
G1 X119.24600 Y182.29900 Z73.80000 E1.74526 F2400.00000
G1 X100.80300 Y181.98700 Z73.80000 E0.60871 F2400.00000
G1 X101.69800 Y129.10800 Z73.80000 E1.74526 F2400.00000
G1 X103.49900 Y129.13800 Z73.80000 E0.05944 F2400.00000
G1 X120.14100 Y129.42000 Z73.80000 E0.54926 F2400.00000
G1 X119.36926 Y130.16603 Z73.80000 E0.03542 F2400.00000
G1 X118.49996 Y181.52727 Z73.80000 E1.69516 F2400.00000
G1 X101.57474 Y181.24095 Z73.80000 E0.55861 F2400.00000
G1 X102.44405 Y129.87953 Z73.80000 E1.69517 F2400.00000
G1 X103.48625 Y129.89689 Z73.80000 E0.03440 F2400.00000
G1 X119.36926 Y130.16603 Z73.80000 E0.52421 F2400.00000
G1 X119.75513 Y129.79301 Z73.80000 E0.01771 F2400.00000
G1 X118.87298 Y181.91313 Z73.80000 E1.72021 F2400.00000
G1 X101.18887 Y181.61397 Z73.80000 E0.58366 F2400.00000
G1 X102.07102 Y129.49377 Z73.80000 E1.72021 F2400.00000
G1 X103.49263 Y129.51745 Z73.80000 E0.04692 F2400.00000
G1 X119.75513 Y129.79301 Z73.80000 E0.53674 F2400.00000
G1 X120.14100 Y129.42000 Z73.80000 E0.01771 F2400.00000
G1 X120.09515 Y132.12906 Z73.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 545
G0 X120.14100 Y129.42000 Z74.20000 F20000.00000
G0 X139.08099 Y129.74001 Z74.20000 F20000.00000
G0 X139.08099 Y129.74001 Z74.00000 F20000.00000
G0 X139.08099 Y129.74001 Z73.80000 F20000.00000
; Layers: 546
G0 X139.08099 Y129.74001 Z73.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.59801 Y129.85001 Z73.80000 E0.21509 F2400.00000
G1 X155.59000 Y130.02000 Z73.80000 E0.32978 F2400.00000
G1 X154.69501 Y182.89900 Z73.80000 E1.74526 F2400.00000
G1 X138.18600 Y182.62000 Z73.80000 E0.54487 F2400.00000
G1 X139.08099 Y129.74001 Z73.80000 E1.74529 F2400.00000
G1 X139.82704 Y130.51171 Z73.80000 E0.03542 F2400.00000
G1 X145.58515 Y130.60890 Z73.80000 E0.19004 F2400.00000
G1 X154.81826 Y130.76598 Z73.80000 E0.30474 F2400.00000
G1 X153.94896 Y182.12729 Z73.80000 E1.69517 F2400.00000
G1 X138.95774 Y181.87393 Z73.80000 E0.49478 F2400.00000
G1 X139.82704 Y130.51171 Z73.80000 E1.69520 F2400.00000
G1 X139.45402 Y130.12586 Z73.80000 E0.01771 F2400.00000
G1 X145.59158 Y130.22945 Z73.80000 E0.20257 F2400.00000
G1 X155.20413 Y130.39299 Z73.80000 E0.31726 F2400.00000
G1 X154.32198 Y182.51314 Z73.80000 E1.72021 F2400.00000
G1 X138.57187 Y182.24696 Z73.80000 E0.51983 F2400.00000
G1 X139.45402 Y130.12586 Z73.80000 E1.72024 F2400.00000
G1 X139.08099 Y129.74001 Z73.80000 E0.01771 F2400.00000
G1 X139.18201 Y129.74200 Z73.80000 E0.00327 F2400.00000
; Layers: 547
G0 X139.18201 Y129.74200 Z74.00000 F2400.00000
G1 X145.77600 Y129.85300 Z74.00000 E0.21763 F2400.00000
G1 X155.69501 Y130.02100 Z74.00000 E0.32737 F2400.00000
G1 X154.80000 Y182.90100 Z74.00000 E1.74529 F2400.00000
G1 X138.28700 Y182.62100 Z74.00000 E0.54501 F2400.00000
G1 X139.18201 Y129.74200 Z74.00000 E1.74526 F2400.00000
G1 X139.92805 Y130.51367 Z74.00000 E0.03542 F2400.00000
G1 X145.76319 Y130.61189 Z74.00000 E0.19259 F2400.00000
G1 X154.92327 Y130.76703 Z74.00000 E0.30233 F2400.00000
G1 X154.05396 Y182.12924 Z74.00000 E1.69520 F2400.00000
G1 X139.05874 Y181.87498 Z74.00000 E0.49491 F2400.00000
G1 X139.92805 Y130.51367 Z74.00000 E1.69517 F2400.00000
G1 X139.55503 Y130.12784 Z74.00000 E0.01771 F2400.00000
G1 X145.76959 Y130.23244 Z74.00000 E0.20511 F2400.00000
G1 X155.30914 Y130.39402 Z74.00000 E0.31485 F2400.00000
G1 X154.42698 Y182.51512 Z74.00000 E1.72024 F2400.00000
G1 X138.67287 Y182.24799 Z74.00000 E0.51996 F2400.00000
G1 X139.55503 Y130.12784 Z74.00000 E1.72021 F2400.00000
G1 X139.18201 Y129.74200 Z74.00000 E0.01771 F2400.00000
G1 X141.89107 Y129.78760 Z74.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 548
G0 X139.18201 Y129.74200 Z74.40000 F20000.00000
G0 X120.03900 Y129.41800 Z74.40000 F20000.00000
G0 X120.03900 Y129.41800 Z74.20000 F20000.00000
G0 X120.03900 Y129.41800 Z74.00000 F20000.00000
; Layers: 549
G0 X120.03900 Y129.41800 Z74.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.14400 Y182.29700 Z74.00000 E1.74526 F2400.00000
G1 X100.69700 Y181.98500 Z74.00000 E0.60884 F2400.00000
G1 X101.59200 Y129.10600 Z74.00000 E1.74526 F2400.00000
G1 X103.51800 Y129.13800 Z74.00000 E0.06357 F2400.00000
G1 X120.03900 Y129.41800 Z74.00000 E0.54527 F2400.00000
G1 X119.26727 Y130.16403 Z74.00000 E0.03542 F2400.00000
G1 X118.39795 Y181.52527 Z74.00000 E1.69516 F2400.00000
G1 X101.46873 Y181.23894 Z74.00000 E0.55874 F2400.00000
G1 X102.33805 Y129.87750 Z74.00000 E1.69517 F2400.00000
G1 X103.50526 Y129.89689 Z74.00000 E0.03852 F2400.00000
G1 X119.26727 Y130.16403 Z74.00000 E0.52022 F2400.00000
G1 X119.65313 Y129.79101 Z74.00000 E0.01771 F2400.00000
G1 X118.77097 Y181.91113 Z74.00000 E1.72021 F2400.00000
G1 X101.08287 Y181.61197 Z74.00000 E0.58379 F2400.00000
G1 X101.96503 Y129.49175 Z74.00000 E1.72021 F2400.00000
G1 X103.51163 Y129.51745 Z74.00000 E0.05104 F2400.00000
G1 X119.65313 Y129.79101 Z74.00000 E0.53275 F2400.00000
G1 X120.03900 Y129.41800 Z74.00000 E0.01771 F2400.00000
G1 X119.93700 Y129.41600 Z74.00000 E0.00330 F2400.00000
; Layers: 550
G0 X119.93700 Y129.41600 Z74.20000 F2400.00000
G1 X119.04200 Y182.29601 Z74.20000 E1.74529 F2400.00000
G1 X100.59100 Y181.98399 Z74.20000 E0.60897 F2400.00000
G1 X101.48600 Y129.10400 Z74.20000 E1.74529 F2400.00000
G1 X103.53700 Y129.13901 Z74.20000 E0.06769 F2400.00000
G1 X119.93700 Y129.41600 Z74.20000 E0.54128 F2400.00000
G1 X119.16526 Y130.16207 Z74.20000 E0.03542 F2400.00000
G1 X118.29595 Y181.52428 Z74.20000 E1.69520 F2400.00000
G1 X101.36274 Y181.23794 Z74.20000 E0.55888 F2400.00000
G1 X102.23205 Y129.87585 Z74.20000 E1.69519 F2400.00000
G1 X103.52412 Y129.89790 Z74.20000 E0.04264 F2400.00000
G1 X119.16526 Y130.16207 Z74.20000 E0.51623 F2400.00000
G1 X119.55113 Y129.78904 Z74.20000 E0.01771 F2400.00000
G1 X118.66898 Y181.91014 Z74.20000 E1.72024 F2400.00000
G1 X100.97687 Y181.61096 Z74.20000 E0.58392 F2400.00000
G1 X101.85902 Y129.48993 Z74.20000 E1.72024 F2400.00000
G1 X103.53056 Y129.51845 Z74.20000 E0.05517 F2400.00000
G1 X119.55113 Y129.78904 Z74.20000 E0.52875 F2400.00000
G1 X119.93700 Y129.41600 Z74.20000 E0.01771 F2400.00000
G1 X119.89115 Y132.12506 Z74.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 551
G0 X119.93700 Y129.41600 Z74.60000 F20000.00000
G0 X139.28400 Y129.74400 Z74.60000 F20000.00000
G0 X139.28400 Y129.74400 Z74.40000 F20000.00000
G0 X139.28400 Y129.74400 Z74.20000 F20000.00000
; Layers: 552
G0 X139.28400 Y129.74400 Z74.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.95300 Y129.85600 Z74.20000 E0.22011 F2400.00000
G1 X155.80000 Y130.02299 Z74.20000 E0.32500 F2400.00000
G1 X154.90500 Y182.90300 Z74.20000 E1.74529 F2400.00000
G1 X138.38901 Y182.62300 Z74.20000 E0.54511 F2400.00000
G1 X139.28400 Y129.74400 Z74.20000 E1.74526 F2400.00000
G1 X140.03005 Y130.51564 Z74.20000 E0.03542 F2400.00000
G1 X145.94020 Y130.61489 Z74.20000 E0.19506 F2400.00000
G1 X155.02827 Y130.76902 Z74.20000 E0.29995 F2400.00000
G1 X154.15895 Y182.13124 Z74.20000 E1.69520 F2400.00000
G1 X139.16074 Y181.87698 Z74.20000 E0.49501 F2400.00000
G1 X140.03005 Y130.51564 Z74.20000 E1.69517 F2400.00000
G1 X139.65702 Y130.12982 Z74.20000 E0.01771 F2400.00000
G1 X145.94660 Y130.23545 Z74.20000 E0.20759 F2400.00000
G1 X155.41414 Y130.39601 Z74.20000 E0.31247 F2400.00000
G1 X154.53198 Y182.51712 Z74.20000 E1.72024 F2400.00000
G1 X138.77488 Y182.24999 Z74.20000 E0.52006 F2400.00000
G1 X139.65702 Y130.12982 Z74.20000 E1.72021 F2400.00000
G1 X139.28400 Y129.74400 Z74.20000 E0.01771 F2400.00000
G1 X139.38600 Y129.74500 Z74.20000 E0.00330 F2400.00000
; Layers: 553
G0 X139.38600 Y129.74500 Z74.40000 F2400.00000
G1 X146.13100 Y129.85899 Z74.40000 E0.22262 F2400.00000
G1 X155.90401 Y130.02499 Z74.40000 E0.32256 F2400.00000
G1 X155.00900 Y182.90401 Z74.40000 E1.74526 F2400.00000
G1 X138.49100 Y182.62500 Z74.40000 E0.54517 F2400.00000
G1 X139.38600 Y129.74500 Z74.40000 E1.74529 F2400.00000
G1 X140.13205 Y130.51671 Z74.40000 E0.03542 F2400.00000
G1 X146.11814 Y130.61788 Z74.40000 E0.19757 F2400.00000
G1 X155.13227 Y130.77099 Z74.40000 E0.29751 F2400.00000
G1 X154.26296 Y182.13230 Z74.40000 E1.69517 F2400.00000
G1 X139.26273 Y181.87893 Z74.40000 E0.49508 F2400.00000
G1 X140.13205 Y130.51671 Z74.40000 E1.69520 F2400.00000
G1 X139.75903 Y130.13085 Z74.40000 E0.01771 F2400.00000
G1 X146.12457 Y130.23844 Z74.40000 E0.21009 F2400.00000
G1 X155.51814 Y130.39799 Z74.40000 E0.31003 F2400.00000
G1 X154.63598 Y182.51815 Z74.40000 E1.72021 F2400.00000
G1 X138.87687 Y182.25196 Z74.40000 E0.52012 F2400.00000
G1 X139.75903 Y130.13085 Z74.40000 E1.72024 F2400.00000
G1 X139.38600 Y129.74500 Z74.40000 E0.01771 F2400.00000
G1 X142.09506 Y129.79078 Z74.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 554
G0 X139.38600 Y129.74500 Z74.80000 F20000.00000
G0 X119.83500 Y129.41400 Z74.80000 F20000.00000
G0 X119.83500 Y129.41400 Z74.60000 F20000.00000
G0 X119.83500 Y129.41400 Z74.40000 F20000.00000
; Layers: 555
G0 X119.83500 Y129.41400 Z74.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.94000 Y182.29401 Z74.40000 E1.74529 F2400.00000
G1 X100.48600 Y181.98199 Z74.40000 E0.60907 F2400.00000
G1 X101.38000 Y129.10201 Z74.40000 E1.74529 F2400.00000
G1 X103.55600 Y129.13901 Z74.40000 E0.07182 F2400.00000
G1 X119.83500 Y129.41400 Z74.40000 E0.53728 F2400.00000
G1 X119.06326 Y130.16007 Z74.40000 E0.03542 F2400.00000
G1 X118.19396 Y181.52228 Z74.40000 E1.69520 F2400.00000
G1 X101.25772 Y181.23593 Z74.40000 E0.55898 F2400.00000
G1 X102.12606 Y129.87380 Z74.40000 E1.69519 F2400.00000
G1 X103.54314 Y129.89790 Z74.40000 E0.04677 F2400.00000
G1 X119.06326 Y130.16007 Z74.40000 E0.51224 F2400.00000
G1 X119.44913 Y129.78704 Z74.40000 E0.01771 F2400.00000
G1 X118.56698 Y181.90815 Z74.40000 E1.72024 F2400.00000
G1 X100.87186 Y181.60896 Z74.40000 E0.58402 F2400.00000
G1 X101.75303 Y129.48790 Z74.40000 E1.72024 F2400.00000
G1 X103.54957 Y129.51845 Z74.40000 E0.05929 F2400.00000
G1 X119.44913 Y129.78704 Z74.40000 E0.52476 F2400.00000
G1 X119.83500 Y129.41400 Z74.40000 E0.01771 F2400.00000
G1 X119.73200 Y129.41299 Z74.40000 E0.00333 F2400.00000
; Layers: 556
G0 X119.73200 Y129.41299 Z74.60000 F2400.00000
G1 X118.83800 Y182.29201 Z74.60000 E1.74526 F2400.00000
G1 X100.38000 Y181.98000 Z74.60000 E0.60920 F2400.00000
G1 X101.27500 Y129.10001 Z74.60000 E1.74529 F2400.00000
G1 X103.57500 Y129.13901 Z74.60000 E0.07591 F2400.00000
G1 X119.73200 Y129.41299 Z74.60000 E0.53326 F2400.00000
G1 X118.96028 Y130.15902 Z74.60000 E0.03542 F2400.00000
G1 X118.09194 Y181.52029 Z74.60000 E1.69516 F2400.00000
G1 X101.15173 Y181.23393 Z74.60000 E0.55911 F2400.00000
G1 X102.02105 Y129.87177 Z74.60000 E1.69519 F2400.00000
G1 X103.56213 Y129.89790 Z74.60000 E0.05086 F2400.00000
G1 X118.96028 Y130.15902 Z74.60000 E0.50821 F2400.00000
G1 X119.34614 Y129.78601 Z74.60000 E0.01771 F2400.00000
G1 X118.46497 Y181.90615 Z74.60000 E1.72021 F2400.00000
G1 X100.76587 Y181.60696 Z74.60000 E0.58415 F2400.00000
G1 X101.64802 Y129.48589 Z74.60000 E1.72024 F2400.00000
G1 X103.56856 Y129.51845 Z74.60000 E0.06339 F2400.00000
G1 X119.34614 Y129.78601 Z74.60000 E0.52073 F2400.00000
G1 X119.73200 Y129.41299 Z74.60000 E0.01771 F2400.00000
G1 X119.68620 Y132.12205 Z74.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 557
G0 X119.73200 Y129.41299 Z75.00000 F20000.00000
G0 X139.48801 Y129.74699 Z75.00000 F20000.00000
G0 X139.48801 Y129.74699 Z74.80000 F20000.00000
G0 X139.48801 Y129.74699 Z74.60000 F20000.00000
; Layers: 558
G0 X139.48801 Y129.74699 Z74.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.30901 Y129.86200 Z74.60000 E0.22512 F2400.00000
G1 X156.00900 Y130.02699 Z74.60000 E0.32015 F2400.00000
G1 X155.11400 Y182.90601 Z74.60000 E1.74526 F2400.00000
G1 X138.59300 Y182.62700 Z74.60000 E0.54527 F2400.00000
G1 X139.48801 Y129.74699 Z74.60000 E1.74529 F2400.00000
G1 X140.23405 Y130.51868 Z74.60000 E0.03542 F2400.00000
G1 X146.29615 Y130.62089 Z74.60000 E0.20008 F2400.00000
G1 X155.23727 Y130.77298 Z74.60000 E0.29510 F2400.00000
G1 X154.36795 Y182.13430 Z74.60000 E1.69517 F2400.00000
G1 X139.36474 Y181.88092 Z74.60000 E0.49518 F2400.00000
G1 X140.23405 Y130.51868 Z74.60000 E1.69520 F2400.00000
G1 X139.86103 Y130.13284 Z74.60000 E0.01771 F2400.00000
G1 X146.30258 Y130.24145 Z74.60000 E0.21260 F2400.00000
G1 X155.62314 Y130.39998 Z74.60000 E0.30762 F2400.00000
G1 X154.74097 Y182.52015 Z74.60000 E1.72021 F2400.00000
G1 X138.97887 Y182.25396 Z74.60000 E0.52022 F2400.00000
G1 X139.86103 Y130.13284 Z74.60000 E1.72024 F2400.00000
G1 X139.48801 Y129.74699 Z74.60000 E0.01771 F2400.00000
G1 X139.58900 Y129.74899 Z74.60000 E0.00327 F2400.00000
; Layers: 559
G0 X139.58900 Y129.74899 Z74.80000 F2400.00000
G1 X146.48599 Y129.86501 Z74.80000 E0.22763 F2400.00000
G1 X156.11301 Y130.02800 Z74.80000 E0.31774 F2400.00000
G1 X155.21800 Y182.90800 Z74.80000 E1.74529 F2400.00000
G1 X138.69501 Y182.62801 Z74.80000 E0.54534 F2400.00000
G1 X139.58900 Y129.74899 Z74.80000 E1.74526 F2400.00000
G1 X140.33507 Y130.52065 Z74.80000 E0.03542 F2400.00000
G1 X146.47319 Y130.62390 Z74.80000 E0.20259 F2400.00000
G1 X155.34127 Y130.77404 Z74.80000 E0.29269 F2400.00000
G1 X154.47196 Y182.13625 Z74.80000 E1.69520 F2400.00000
G1 X139.46673 Y181.88197 Z74.80000 E0.49524 F2400.00000
G1 X140.33507 Y130.52065 Z74.80000 E1.69517 F2400.00000
G1 X139.96204 Y130.13482 Z74.80000 E0.01771 F2400.00000
G1 X146.47959 Y130.24445 Z74.80000 E0.21511 F2400.00000
G1 X155.72714 Y130.40102 Z74.80000 E0.30521 F2400.00000
G1 X154.84498 Y182.52213 Z74.80000 E1.72024 F2400.00000
G1 X139.08087 Y182.25499 Z74.80000 E0.52029 F2400.00000
G1 X139.96204 Y130.13482 Z74.80000 E1.72021 F2400.00000
G1 X139.58900 Y129.74899 Z74.80000 E0.01771 F2400.00000
G1 X142.29807 Y129.79456 Z74.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 560
G0 X139.58900 Y129.74899 Z75.20000 F20000.00000
G0 X119.63000 Y129.41100 Z75.20000 F20000.00000
G0 X119.63000 Y129.41100 Z75.00000 F20000.00000
G0 X119.63000 Y129.41100 Z74.80000 F20000.00000
; Layers: 561
G0 X119.63000 Y129.41100 Z74.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.73500 Y182.29100 Z74.80000 E1.74529 F2400.00000
G1 X100.27400 Y181.97800 Z74.80000 E0.60930 F2400.00000
G1 X101.16900 Y129.09900 Z74.80000 E1.74526 F2400.00000
G1 X103.59400 Y129.14000 Z74.80000 E0.08004 F2400.00000
G1 X119.63000 Y129.41100 Z74.80000 E0.52926 F2400.00000
G1 X118.85826 Y130.15706 Z74.80000 E0.03542 F2400.00000
G1 X117.98895 Y181.51924 Z74.80000 E1.69519 F2400.00000
G1 X101.04574 Y181.23197 Z74.80000 E0.55921 F2400.00000
G1 X101.91505 Y129.87072 Z74.80000 E1.69516 F2400.00000
G1 X103.58117 Y129.89889 Z74.80000 E0.05499 F2400.00000
G1 X118.85826 Y130.15706 Z74.80000 E0.50422 F2400.00000
G1 X119.24413 Y129.78403 Z74.80000 E0.01771 F2400.00000
G1 X118.36198 Y181.90512 Z74.80000 E1.72024 F2400.00000
G1 X100.65987 Y181.60498 Z74.80000 E0.58425 F2400.00000
G1 X101.54202 Y129.48486 Z74.80000 E1.72021 F2400.00000
G1 X103.58759 Y129.51945 Z74.80000 E0.06751 F2400.00000
G1 X119.24413 Y129.78403 Z74.80000 E0.51674 F2400.00000
G1 X119.63000 Y129.41100 Z74.80000 E0.01771 F2400.00000
G1 X119.52800 Y129.40900 Z74.80000 E0.00330 F2400.00000
; Layers: 562
G0 X119.52800 Y129.40900 Z75.00000 F2400.00000
G1 X118.63300 Y182.28900 Z75.00000 E1.74529 F2400.00000
G1 X100.16800 Y181.97600 Z75.00000 E0.60943 F2400.00000
G1 X101.06300 Y129.09700 Z75.00000 E1.74526 F2400.00000
G1 X103.61300 Y129.14000 Z75.00000 E0.08416 F2400.00000
G1 X119.52800 Y129.40900 Z75.00000 E0.52527 F2400.00000
G1 X118.75626 Y130.15506 Z75.00000 E0.03542 F2400.00000
G1 X117.88696 Y181.51725 Z75.00000 E1.69519 F2400.00000
G1 X100.93973 Y181.22997 Z75.00000 E0.55934 F2400.00000
G1 X101.80905 Y129.86869 Z75.00000 E1.69517 F2400.00000
G1 X103.60019 Y129.89889 Z75.00000 E0.05912 F2400.00000
G1 X118.75626 Y130.15506 Z75.00000 E0.50022 F2400.00000
G1 X119.14213 Y129.78203 Z75.00000 E0.01771 F2400.00000
G1 X118.25998 Y181.90312 Z75.00000 E1.72024 F2400.00000
G1 X100.55387 Y181.60298 Z75.00000 E0.58439 F2400.00000
G1 X101.43603 Y129.48284 Z75.00000 E1.72021 F2400.00000
G1 X103.60659 Y129.51945 Z75.00000 E0.07164 F2400.00000
G1 X119.14213 Y129.78203 Z75.00000 E0.51275 F2400.00000
G1 X119.52800 Y129.40900 Z75.00000 E0.01771 F2400.00000
G1 X119.48215 Y132.11806 Z75.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 563
G0 X119.52800 Y129.40900 Z75.40000 F20000.00000
G0 X139.69099 Y129.75000 Z75.40000 F20000.00000
G0 X139.69099 Y129.75000 Z75.20000 F20000.00000
G0 X139.69099 Y129.75000 Z75.00000 F20000.00000
; Layers: 564
G0 X139.69099 Y129.75000 Z75.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.66400 Y129.86800 Z75.00000 E0.23014 F2400.00000
G1 X156.21800 Y130.03000 Z75.00000 E0.31533 F2400.00000
G1 X155.32300 Y182.91000 Z75.00000 E1.74529 F2400.00000
G1 X138.79601 Y182.63000 Z75.00000 E0.54547 F2400.00000
G1 X139.69099 Y129.75000 Z75.00000 E1.74529 F2400.00000
G1 X140.43704 Y130.52173 Z75.00000 E0.03542 F2400.00000
G1 X146.65115 Y130.62689 Z75.00000 E0.20509 F2400.00000
G1 X155.44627 Y130.77602 Z75.00000 E0.29028 F2400.00000
G1 X154.57695 Y182.13826 Z75.00000 E1.69520 F2400.00000
G1 X139.56774 Y181.88397 Z75.00000 E0.49538 F2400.00000
G1 X140.43704 Y130.52173 Z75.00000 E1.69520 F2400.00000
G1 X140.06402 Y130.13587 Z75.00000 E0.01771 F2400.00000
G1 X146.65757 Y130.24744 Z75.00000 E0.21762 F2400.00000
G1 X155.83213 Y130.40301 Z75.00000 E0.30280 F2400.00000
G1 X154.94997 Y182.52413 Z75.00000 E1.72024 F2400.00000
G1 X139.18187 Y182.25699 Z75.00000 E0.52042 F2400.00000
G1 X140.06402 Y130.13587 Z75.00000 E1.72024 F2400.00000
G1 X139.69099 Y129.75000 Z75.00000 E0.01771 F2400.00000
G1 X139.79300 Y129.75200 Z75.00000 E0.00330 F2400.00000
; Layers: 565
G0 X139.79300 Y129.75200 Z75.20000 F2400.00000
G1 X146.84100 Y129.87100 Z75.20000 E0.23262 F2400.00000
G1 X156.32300 Y130.03200 Z75.20000 E0.31295 F2400.00000
G1 X155.42799 Y182.91200 Z75.20000 E1.74529 F2400.00000
G1 X138.89799 Y182.63200 Z75.20000 E0.54557 F2400.00000
G1 X139.79300 Y129.75200 Z75.20000 E1.74529 F2400.00000
G1 X140.53905 Y130.52370 Z75.20000 E0.03542 F2400.00000
G1 X146.82815 Y130.62989 Z75.20000 E0.20757 F2400.00000
G1 X155.55126 Y130.77800 Z75.20000 E0.28790 F2400.00000
G1 X154.68195 Y182.14026 Z75.20000 E1.69520 F2400.00000
G1 X139.66973 Y181.88597 Z75.20000 E0.49547 F2400.00000
G1 X140.53905 Y130.52370 Z75.20000 E1.69520 F2400.00000
G1 X140.16602 Y130.13785 Z75.20000 E0.01771 F2400.00000
G1 X146.83458 Y130.25045 Z75.20000 E0.22009 F2400.00000
G1 X155.93713 Y130.40500 Z75.20000 E0.30043 F2400.00000
G1 X155.05497 Y182.52613 Z75.20000 E1.72024 F2400.00000
G1 X139.28386 Y182.25899 Z75.20000 E0.52052 F2400.00000
G1 X140.16602 Y130.13785 Z75.20000 E1.72024 F2400.00000
G1 X139.79300 Y129.75200 Z75.20000 E0.01771 F2400.00000
G1 X142.50206 Y129.79774 Z75.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 566
G0 X139.79300 Y129.75200 Z75.60000 F20000.00000
G0 X119.42600 Y129.40800 Z75.60000 F20000.00000
G0 X119.42600 Y129.40800 Z75.40000 F20000.00000
G0 X119.42600 Y129.40800 Z75.20000 F20000.00000
; Layers: 567
G0 X119.42600 Y129.40800 Z75.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.53100 Y182.28700 Z75.20000 E1.74526 F2400.00000
G1 X100.06200 Y181.97501 Z75.20000 E0.60956 F2400.00000
G1 X100.95700 Y129.09500 Z75.20000 E1.74529 F2400.00000
G1 X103.63100 Y129.14000 Z75.20000 E0.08825 F2400.00000
G1 X119.42600 Y129.40800 Z75.20000 E0.52131 F2400.00000
G1 X118.65427 Y130.15402 Z75.20000 E0.03542 F2400.00000
G1 X117.78495 Y181.51529 Z75.20000 E1.69516 F2400.00000
G1 X100.83373 Y181.22893 Z75.20000 E0.55947 F2400.00000
G1 X101.70305 Y129.86666 Z75.20000 E1.69520 F2400.00000
G1 X103.61817 Y129.89889 Z75.20000 E0.06321 F2400.00000
G1 X118.65427 Y130.15402 Z75.20000 E0.49626 F2400.00000
G1 X119.04013 Y129.78101 Z75.20000 E0.01771 F2400.00000
G1 X118.15797 Y181.90115 Z75.20000 E1.72021 F2400.00000
G1 X100.44786 Y181.60197 Z75.20000 E0.58452 F2400.00000
G1 X101.33002 Y129.48083 Z75.20000 E1.72024 F2400.00000
G1 X103.62458 Y129.51945 Z75.20000 E0.07573 F2400.00000
G1 X119.04013 Y129.78101 Z75.20000 E0.50879 F2400.00000
G1 X119.42600 Y129.40800 Z75.20000 E0.01771 F2400.00000
G1 X119.32400 Y129.40601 Z75.20000 E0.00330 F2400.00000
; Layers: 568
G0 X119.32400 Y129.40601 Z75.40000 F2400.00000
G1 X118.42900 Y182.28500 Z75.40000 E1.74526 F2400.00000
G1 X99.95600 Y181.97301 Z75.40000 E0.60970 F2400.00000
G1 X100.85100 Y129.09300 Z75.40000 E1.74529 F2400.00000
G1 X103.65000 Y129.14101 Z75.40000 E0.09238 F2400.00000
G1 X119.32400 Y129.40601 Z75.40000 E0.51732 F2400.00000
G1 X118.55226 Y130.15207 Z75.40000 E0.03542 F2400.00000
G1 X117.68295 Y181.51330 Z75.40000 E1.69516 F2400.00000
G1 X100.72774 Y181.22693 Z75.40000 E0.55960 F2400.00000
G1 X101.59704 Y129.86491 Z75.40000 E1.69519 F2400.00000
G1 X103.63708 Y129.89990 Z75.40000 E0.06733 F2400.00000
G1 X118.55226 Y130.15207 Z75.40000 E0.49227 F2400.00000
G1 X118.93813 Y129.77904 Z75.40000 E0.01771 F2400.00000
G1 X118.05598 Y181.89915 Z75.40000 E1.72021 F2400.00000
G1 X100.34187 Y181.59997 Z75.40000 E0.58465 F2400.00000
G1 X101.22402 Y129.47896 Z75.40000 E1.72024 F2400.00000
G1 X103.64354 Y129.52045 Z75.40000 E0.07986 F2400.00000
G1 X118.93813 Y129.77904 Z75.40000 E0.50479 F2400.00000
G1 X119.32400 Y129.40601 Z75.40000 E0.01771 F2400.00000
G1 X119.27815 Y132.11507 Z75.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 569
G0 X119.32400 Y129.40601 Z75.80000 F20000.00000
G0 X139.89500 Y129.75400 Z75.80000 F20000.00000
G0 X139.89500 Y129.75400 Z75.60000 F20000.00000
G0 X139.89500 Y129.75400 Z75.40000 F20000.00000
; Layers: 570
G0 X139.89500 Y129.75400 Z75.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.01900 Y129.87500 Z75.40000 E0.23513 F2400.00000
G1 X156.42700 Y130.03400 Z75.40000 E0.31051 F2400.00000
G1 X155.53200 Y182.91299 Z75.40000 E1.74526 F2400.00000
G1 X139.00000 Y182.63400 Z75.40000 E0.54563 F2400.00000
G1 X139.89500 Y129.75400 Z75.40000 E1.74529 F2400.00000
G1 X140.64105 Y130.52578 Z75.40000 E0.03542 F2400.00000
G1 X147.00614 Y130.63389 Z75.40000 E0.21008 F2400.00000
G1 X155.65527 Y130.78006 Z75.40000 E0.28546 F2400.00000
G1 X154.78595 Y182.14130 Z75.40000 E1.69516 F2400.00000
G1 X139.77174 Y181.88792 Z75.40000 E0.49554 F2400.00000
G1 X140.64105 Y130.52578 Z75.40000 E1.69519 F2400.00000
G1 X140.26803 Y130.13989 Z75.40000 E0.01771 F2400.00000
G1 X147.01257 Y130.25445 Z75.40000 E0.22260 F2400.00000
G1 X156.04113 Y130.40703 Z75.40000 E0.29799 F2400.00000
G1 X155.15897 Y182.52715 Z75.40000 E1.72021 F2400.00000
G1 X139.38587 Y182.26096 Z75.40000 E0.52059 F2400.00000
G1 X140.26803 Y130.13989 Z75.40000 E1.72024 F2400.00000
G1 X139.89500 Y129.75400 Z75.40000 E0.01771 F2400.00000
G1 X139.99699 Y129.75600 Z75.40000 E0.00330 F2400.00000
; Layers: 571
G0 X139.99699 Y129.75600 Z75.60000 F2400.00000
G1 X147.19701 Y129.87801 Z75.60000 E0.23763 F2400.00000
G1 X156.53200 Y130.03500 Z75.60000 E0.30810 F2400.00000
G1 X155.63699 Y182.91499 Z75.60000 E1.74529 F2400.00000
G1 X139.10201 Y182.63499 Z75.60000 E0.54573 F2400.00000
G1 X139.99699 Y129.75600 Z75.60000 E1.74526 F2400.00000
G1 X140.74304 Y130.52775 Z75.60000 E0.03542 F2400.00000
G1 X147.18419 Y130.63690 Z75.60000 E0.21259 F2400.00000
G1 X155.76026 Y130.78113 Z75.60000 E0.28305 F2400.00000
G1 X154.89095 Y182.14325 Z75.60000 E1.69519 F2400.00000
G1 X139.87374 Y181.88895 Z75.60000 E0.49564 F2400.00000
G1 X140.74304 Y130.52775 Z75.60000 E1.69516 F2400.00000
G1 X140.37002 Y130.14187 Z75.60000 E0.01771 F2400.00000
G1 X147.19060 Y130.25745 Z75.60000 E0.22511 F2400.00000
G1 X156.14613 Y130.40807 Z75.60000 E0.29557 F2400.00000
G1 X155.26397 Y182.52912 Z75.60000 E1.72024 F2400.00000
G1 X139.48787 Y182.26197 Z75.60000 E0.52069 F2400.00000
G1 X140.37002 Y130.14187 Z75.60000 E1.72021 F2400.00000
G1 X139.99699 Y129.75600 Z75.60000 E0.01771 F2400.00000
G1 X142.70605 Y129.80190 Z75.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 572
G0 X139.99699 Y129.75600 Z76.00000 F20000.00000
G0 X119.22200 Y129.40401 Z76.00000 F20000.00000
G0 X119.22200 Y129.40401 Z75.80000 F20000.00000
G0 X119.22200 Y129.40401 Z75.60000 F20000.00000
; Layers: 573
G0 X119.22200 Y129.40401 Z75.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.32700 Y182.28400 Z75.60000 E1.74529 F2400.00000
G1 X99.85100 Y181.97099 Z75.60000 E0.60980 F2400.00000
G1 X100.74500 Y129.09100 Z75.60000 E1.74529 F2400.00000
G1 X103.66900 Y129.14101 Z75.60000 E0.09651 F2400.00000
G1 X119.22200 Y129.40401 Z75.60000 E0.51332 F2400.00000
G1 X118.45026 Y130.15007 Z75.60000 E0.03542 F2400.00000
G1 X117.58096 Y181.51225 Z75.60000 E1.69519 F2400.00000
G1 X100.62272 Y181.22496 Z75.60000 E0.55970 F2400.00000
G1 X101.49106 Y129.86287 Z75.60000 E1.69519 F2400.00000
G1 X103.65609 Y129.89990 Z75.60000 E0.07146 F2400.00000
G1 X118.45026 Y130.15007 Z75.60000 E0.48828 F2400.00000
G1 X118.83613 Y129.77704 Z75.60000 E0.01771 F2400.00000
G1 X117.95398 Y181.89812 Z75.60000 E1.72024 F2400.00000
G1 X100.23686 Y181.59798 Z75.60000 E0.58475 F2400.00000
G1 X101.11803 Y129.47694 Z75.60000 E1.72024 F2400.00000
G1 X103.66255 Y129.52045 Z75.60000 E0.08398 F2400.00000
G1 X118.83613 Y129.77704 Z75.60000 E0.50080 F2400.00000
G1 X119.22200 Y129.40401 Z75.60000 E0.01771 F2400.00000
G1 X119.12000 Y129.40199 Z75.60000 E0.00330 F2400.00000
; Layers: 574
G0 X119.12000 Y129.40199 Z75.80000 F2400.00000
G1 X118.22500 Y182.28200 Z75.80000 E1.74529 F2400.00000
G1 X99.74500 Y181.96899 Z75.80000 E0.60993 F2400.00000
G1 X100.64000 Y129.09000 Z75.80000 E1.74526 F2400.00000
G1 X103.68800 Y129.14101 Z75.80000 E0.10060 F2400.00000
G1 X119.12000 Y129.40199 Z75.80000 E0.50933 F2400.00000
G1 X118.34827 Y130.14805 Z75.80000 E0.03542 F2400.00000
G1 X117.47895 Y181.51025 Z75.80000 E1.69520 F2400.00000
G1 X100.51674 Y181.22296 Z75.80000 E0.55983 F2400.00000
G1 X101.38605 Y129.86159 Z75.80000 E1.69517 F2400.00000
G1 X103.67524 Y129.89990 Z75.80000 E0.07555 F2400.00000
G1 X118.34827 Y130.14805 Z75.80000 E0.48428 F2400.00000
G1 X118.73413 Y129.77502 Z75.80000 E0.01771 F2400.00000
G1 X117.85198 Y181.89613 Z75.80000 E1.72024 F2400.00000
G1 X100.13087 Y181.59598 Z75.80000 E0.58488 F2400.00000
G1 X101.01302 Y129.47579 Z75.80000 E1.72021 F2400.00000
G1 X103.68162 Y129.52045 Z75.80000 E0.08808 F2400.00000
G1 X118.73413 Y129.77502 Z75.80000 E0.49680 F2400.00000
G1 X119.12000 Y129.40199 Z75.80000 E0.01771 F2400.00000
G1 X119.07415 Y132.11105 Z75.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 575
G0 X119.12000 Y129.40199 Z76.20000 F20000.00000
G0 X140.09801 Y129.75700 Z76.20000 F20000.00000
G0 X140.09801 Y129.75700 Z76.00000 F20000.00000
G0 X140.09801 Y129.75700 Z75.80000 F20000.00000
; Layers: 576
G0 X140.09801 Y129.75700 Z75.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.37399 Y129.88100 Z75.80000 E0.24014 F2400.00000
G1 X156.63600 Y130.03700 Z75.80000 E0.30569 F2400.00000
G1 X155.74200 Y182.91701 Z75.80000 E1.74529 F2400.00000
G1 X139.20300 Y182.63699 Z75.80000 E0.54587 F2400.00000
G1 X140.09801 Y129.75700 Z75.80000 E1.74529 F2400.00000
G1 X140.84405 Y130.52883 Z75.80000 E0.03542 F2400.00000
G1 X147.36114 Y130.63989 Z75.80000 E0.21509 F2400.00000
G1 X155.86428 Y130.78311 Z75.80000 E0.28064 F2400.00000
G1 X154.99594 Y182.14527 Z75.80000 E1.69519 F2400.00000
G1 X139.97474 Y181.89095 Z75.80000 E0.49577 F2400.00000
G1 X140.84405 Y130.52883 Z75.80000 E1.69519 F2400.00000
G1 X140.47103 Y130.14292 Z75.80000 E0.01771 F2400.00000
G1 X147.36756 Y130.26044 Z75.80000 E0.22762 F2400.00000
G1 X156.25014 Y130.41006 Z75.80000 E0.29317 F2400.00000
G1 X155.36897 Y182.53114 Z75.80000 E1.72024 F2400.00000
G1 X139.58887 Y182.26397 Z75.80000 E0.52082 F2400.00000
G1 X140.47103 Y130.14292 Z75.80000 E1.72024 F2400.00000
G1 X140.09801 Y129.75700 Z75.80000 E0.01771 F2400.00000
G1 X140.20000 Y129.75900 Z75.80000 E0.00330 F2400.00000
; Layers: 577
G0 X140.20000 Y129.75900 Z76.00000 F2400.00000
G1 X147.55200 Y129.88400 Z76.00000 E0.24265 F2400.00000
G1 X156.74100 Y130.03900 Z76.00000 E0.30328 F2400.00000
G1 X155.84599 Y182.91901 Z76.00000 E1.74529 F2400.00000
G1 X139.30499 Y182.63901 Z76.00000 E0.54593 F2400.00000
G1 X140.20000 Y129.75900 Z76.00000 E1.74529 F2400.00000
G1 X140.94604 Y130.53080 Z76.00000 E0.03542 F2400.00000
G1 X147.53915 Y130.64289 Z76.00000 E0.21760 F2400.00000
G1 X155.96926 Y130.78509 Z76.00000 E0.27823 F2400.00000
G1 X155.09995 Y182.14727 Z76.00000 E1.69519 F2400.00000
G1 X140.07673 Y181.89296 Z76.00000 E0.49584 F2400.00000
G1 X140.94604 Y130.53080 Z76.00000 E1.69519 F2400.00000
G1 X140.57302 Y130.14490 Z76.00000 E0.01771 F2400.00000
G1 X147.54558 Y130.26345 Z76.00000 E0.23013 F2400.00000
G1 X156.35513 Y130.41205 Z76.00000 E0.29076 F2400.00000
G1 X155.47297 Y182.53314 Z76.00000 E1.72024 F2400.00000
G1 X139.69086 Y182.26599 Z76.00000 E0.52088 F2400.00000
G1 X140.57302 Y130.14490 Z76.00000 E1.72024 F2400.00000
G1 X140.20000 Y129.75900 Z76.00000 E0.01771 F2400.00000
G1 X142.90905 Y129.80506 Z76.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 578
G0 X140.20000 Y129.75900 Z76.40000 F20000.00000
G0 X119.01800 Y129.40100 Z76.40000 F20000.00000
G0 X119.01800 Y129.40100 Z76.20000 F20000.00000
G0 X119.01800 Y129.40100 Z76.00000 F20000.00000
; Layers: 579
G0 X119.01800 Y129.40100 Z76.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.12300 Y182.28000 Z76.00000 E1.74526 F2400.00000
G1 X99.63900 Y181.96700 Z76.00000 E0.61006 F2400.00000
G1 X100.53400 Y129.08800 Z76.00000 E1.74526 F2400.00000
G1 X103.70700 Y129.14200 Z76.00000 E0.10472 F2400.00000
G1 X119.01800 Y129.40100 Z76.00000 E0.50534 F2400.00000
G1 X118.24626 Y130.14705 Z76.00000 E0.03542 F2400.00000
G1 X117.37695 Y181.50826 Z76.00000 E1.69516 F2400.00000
G1 X100.41074 Y181.22095 Z76.00000 E0.55997 F2400.00000
G1 X101.28004 Y129.85980 Z76.00000 E1.69516 F2400.00000
G1 X103.69412 Y129.90089 Z76.00000 E0.07968 F2400.00000
G1 X118.24626 Y130.14705 Z76.00000 E0.48029 F2400.00000
G1 X118.63213 Y129.77403 Z76.00000 E0.01771 F2400.00000
G1 X117.74998 Y181.89413 Z76.00000 E1.72021 F2400.00000
G1 X100.02487 Y181.59398 Z76.00000 E0.58501 F2400.00000
G1 X100.90702 Y129.47390 Z76.00000 E1.72021 F2400.00000
G1 X103.70056 Y129.52144 Z76.00000 E0.09220 F2400.00000
G1 X118.63213 Y129.77403 Z76.00000 E0.49281 F2400.00000
G1 X119.01800 Y129.40100 Z76.00000 E0.01771 F2400.00000
G1 X118.91500 Y129.39900 Z76.00000 E0.00333 F2400.00000
; Layers: 580
G0 X118.91500 Y129.39900 Z76.20000 F2400.00000
G1 X118.02100 Y182.27800 Z76.20000 E1.74526 F2400.00000
G1 X99.53300 Y181.96600 Z76.20000 E0.61019 F2400.00000
G1 X100.42800 Y129.08600 Z76.20000 E1.74529 F2400.00000
G1 X103.72600 Y129.14200 Z76.20000 E0.10885 F2400.00000
G1 X118.91500 Y129.39900 Z76.20000 E0.50131 F2400.00000
G1 X118.14328 Y130.14505 Z76.20000 E0.03542 F2400.00000
G1 X117.27494 Y181.50630 Z76.20000 E1.69516 F2400.00000
G1 X100.30473 Y181.21992 Z76.20000 E0.56010 F2400.00000
G1 X101.17405 Y129.85778 Z76.20000 E1.69519 F2400.00000
G1 X103.71313 Y129.90089 Z76.20000 E0.08380 F2400.00000
G1 X118.14328 Y130.14505 Z76.20000 E0.47626 F2400.00000
G1 X118.52914 Y129.77203 Z76.20000 E0.01771 F2400.00000
G1 X117.64797 Y181.89215 Z76.20000 E1.72021 F2400.00000
G1 X99.91887 Y181.59296 Z76.20000 E0.58514 F2400.00000
G1 X100.80102 Y129.47189 Z76.20000 E1.72024 F2400.00000
G1 X103.71957 Y129.52144 Z76.20000 E0.09633 F2400.00000
G1 X118.52914 Y129.77203 Z76.20000 E0.48879 F2400.00000
G1 X118.91500 Y129.39900 Z76.20000 E0.01771 F2400.00000
G1 X118.86920 Y132.10806 Z76.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 581
G0 X118.91500 Y129.39900 Z76.60000 F20000.00000
G0 X140.30200 Y129.76100 Z76.60000 F20000.00000
G0 X140.30200 Y129.76100 Z76.40000 F20000.00000
G0 X140.30200 Y129.76100 Z76.20000 F20000.00000
; Layers: 582
G0 X140.30200 Y129.76100 Z76.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.73000 Y129.88699 Z76.20000 E0.24516 F2400.00000
G1 X156.84599 Y130.04100 Z76.20000 E0.30087 F2400.00000
G1 X155.95100 Y182.92000 Z76.20000 E1.74526 F2400.00000
G1 X139.40700 Y182.64000 Z76.20000 E0.54603 F2400.00000
G1 X140.30200 Y129.76100 Z76.20000 E1.74526 F2400.00000
G1 X141.04805 Y130.53277 Z76.20000 E0.03542 F2400.00000
G1 X147.71715 Y130.64588 Z76.20000 E0.22011 F2400.00000
G1 X156.07426 Y130.78707 Z76.20000 E0.27582 F2400.00000
G1 X155.20496 Y182.14826 Z76.20000 E1.69516 F2400.00000
G1 X140.17873 Y181.89395 Z76.20000 E0.49594 F2400.00000
G1 X141.04805 Y130.53277 Z76.20000 E1.69516 F2400.00000
G1 X140.67503 Y130.14688 Z76.20000 E0.01771 F2400.00000
G1 X147.72357 Y130.26644 Z76.20000 E0.23264 F2400.00000
G1 X156.46012 Y130.41404 Z76.20000 E0.28835 F2400.00000
G1 X155.57798 Y182.53413 Z76.20000 E1.72021 F2400.00000
G1 X139.79287 Y182.26698 Z76.20000 E0.52098 F2400.00000
G1 X140.67503 Y130.14688 Z76.20000 E1.72021 F2400.00000
G1 X140.30200 Y129.76100 Z76.20000 E0.01771 F2400.00000
G1 X140.40401 Y129.76300 Z76.20000 E0.00330 F2400.00000
; Layers: 583
G0 X140.40401 Y129.76300 Z76.40000 F2400.00000
G1 X147.90700 Y129.89000 Z76.40000 E0.24763 F2400.00000
G1 X156.95000 Y130.04300 Z76.40000 E0.29846 F2400.00000
G1 X156.05499 Y182.92200 Z76.40000 E1.74526 F2400.00000
G1 X139.50900 Y182.64200 Z76.40000 E0.54610 F2400.00000
G1 X140.40401 Y129.76300 Z76.40000 E1.74526 F2400.00000
G1 X141.15005 Y130.53474 Z76.40000 E0.03542 F2400.00000
G1 X147.89416 Y130.64889 Z76.40000 E0.22259 F2400.00000
G1 X156.17826 Y130.78905 Z76.40000 E0.27341 F2400.00000
G1 X155.30895 Y182.15026 Z76.40000 E1.69516 F2400.00000
G1 X140.28074 Y181.89595 Z76.40000 E0.49600 F2400.00000
G1 X141.15005 Y130.53474 Z76.40000 E1.69516 F2400.00000
G1 X140.77703 Y130.14887 Z76.40000 E0.01771 F2400.00000
G1 X147.90058 Y130.26945 Z76.40000 E0.23511 F2400.00000
G1 X156.56413 Y130.41603 Z76.40000 E0.28594 F2400.00000
G1 X155.68197 Y182.53613 Z76.40000 E1.72021 F2400.00000
G1 X139.89487 Y182.26897 Z76.40000 E0.52105 F2400.00000
G1 X140.77703 Y130.14887 Z76.40000 E1.72021 F2400.00000
G1 X140.40401 Y129.76300 Z76.40000 E0.01771 F2400.00000
G1 X143.11307 Y129.80886 Z76.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 584
G0 X140.40401 Y129.76300 Z76.80000 F20000.00000
G0 X118.81300 Y129.39700 Z76.80000 F20000.00000
G0 X118.81300 Y129.39700 Z76.60000 F20000.00000
G0 X118.81300 Y129.39700 Z76.40000 F20000.00000
; Layers: 585
G0 X118.81300 Y129.39700 Z76.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.91800 Y182.27699 Z76.40000 E1.74529 F2400.00000
G1 X99.42700 Y181.96400 Z76.40000 E0.61029 F2400.00000
G1 X100.32200 Y129.08400 Z76.40000 E1.74529 F2400.00000
G1 X103.74500 Y129.14200 Z76.40000 E0.11298 F2400.00000
G1 X118.81300 Y129.39700 Z76.40000 E0.49732 F2400.00000
G1 X118.04127 Y130.14305 Z76.40000 E0.03542 F2400.00000
G1 X117.17195 Y181.50526 Z76.40000 E1.69520 F2400.00000
G1 X100.19874 Y181.21796 Z76.40000 E0.56020 F2400.00000
G1 X101.06805 Y129.85575 Z76.40000 E1.69520 F2400.00000
G1 X103.73215 Y129.90089 Z76.40000 E0.08793 F2400.00000
G1 X118.04127 Y130.14305 Z76.40000 E0.47227 F2400.00000
G1 X118.42714 Y129.77003 Z76.40000 E0.01771 F2400.00000
G1 X117.54498 Y181.89112 Z76.40000 E1.72024 F2400.00000
G1 X99.81287 Y181.59098 Z76.40000 E0.58524 F2400.00000
G1 X100.69502 Y129.46987 Z76.40000 E1.72024 F2400.00000
G1 X103.73858 Y129.52144 Z76.40000 E0.10045 F2400.00000
G1 X118.42714 Y129.77003 Z76.40000 E0.48479 F2400.00000
G1 X118.81300 Y129.39700 Z76.40000 E0.01771 F2400.00000
G1 X118.71100 Y129.39500 Z76.40000 E0.00330 F2400.00000
; Layers: 586
G0 X118.71100 Y129.39500 Z76.60000 F2400.00000
G1 X117.81600 Y182.27499 Z76.60000 E1.74529 F2400.00000
G1 X99.32100 Y181.96201 Z76.60000 E0.61042 F2400.00000
G1 X100.21600 Y129.08200 Z76.60000 E1.74529 F2400.00000
G1 X103.76300 Y129.14200 Z76.60000 E0.11707 F2400.00000
G1 X118.71100 Y129.39500 Z76.60000 E0.49335 F2400.00000
G1 X117.93926 Y130.14105 Z76.60000 E0.03542 F2400.00000
G1 X117.06995 Y181.50326 Z76.60000 E1.69520 F2400.00000
G1 X100.09273 Y181.21596 Z76.60000 E0.56033 F2400.00000
G1 X100.96205 Y129.85373 Z76.60000 E1.69520 F2400.00000
G1 X103.75016 Y129.90089 Z76.60000 E0.09202 F2400.00000
G1 X117.93926 Y130.14105 Z76.60000 E0.46831 F2400.00000
G1 X118.32513 Y129.76803 Z76.60000 E0.01771 F2400.00000
G1 X117.44298 Y181.88913 Z76.60000 E1.72024 F2400.00000
G1 X99.70687 Y181.58898 Z76.60000 E0.58538 F2400.00000
G1 X100.58903 Y129.46786 Z76.60000 E1.72024 F2400.00000
G1 X103.75658 Y129.52144 Z76.60000 E0.10454 F2400.00000
G1 X118.32513 Y129.76803 Z76.60000 E0.48083 F2400.00000
G1 X118.71100 Y129.39500 Z76.60000 E0.01771 F2400.00000
G1 X118.66515 Y132.10406 Z76.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 587
G0 X118.71100 Y129.39500 Z77.00000 F20000.00000
G0 X140.50500 Y129.76401 Z77.00000 F20000.00000
G0 X140.50500 Y129.76401 Z76.80000 F20000.00000
G0 X140.50500 Y129.76401 Z76.60000 F20000.00000
; Layers: 588
G0 X140.50500 Y129.76401 Z76.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.08501 Y129.89301 Z76.60000 E0.25018 F2400.00000
G1 X157.05499 Y130.04401 Z76.60000 E0.29605 F2400.00000
G1 X156.16000 Y182.92400 Z76.60000 E1.74529 F2400.00000
G1 X139.61099 Y182.64400 Z76.60000 E0.54620 F2400.00000
G1 X140.50500 Y129.76401 Z76.60000 E1.74529 F2400.00000
G1 X141.25106 Y130.53581 Z76.60000 E0.03542 F2400.00000
G1 X148.07216 Y130.65190 Z76.60000 E0.22513 F2400.00000
G1 X156.28326 Y130.79012 Z76.60000 E0.27100 F2400.00000
G1 X155.41396 Y182.15226 Z76.60000 E1.69519 F2400.00000
G1 X140.38271 Y181.89795 Z76.60000 E0.49610 F2400.00000
G1 X141.25106 Y130.53581 Z76.60000 E1.69519 F2400.00000
G1 X140.87803 Y130.14991 Z76.60000 E0.01771 F2400.00000
G1 X148.07858 Y130.27245 Z76.60000 E0.23765 F2400.00000
G1 X156.66912 Y130.41706 Z76.60000 E0.28353 F2400.00000
G1 X155.78698 Y182.53813 Z76.60000 E1.72024 F2400.00000
G1 X139.99685 Y182.27097 Z76.60000 E0.52115 F2400.00000
G1 X140.87803 Y130.14991 Z76.60000 E1.72024 F2400.00000
G1 X140.50500 Y129.76401 Z76.60000 E0.01771 F2400.00000
G1 X140.60699 Y129.76601 Z76.60000 E0.00330 F2400.00000
; Layers: 589
G0 X140.60699 Y129.76601 Z76.80000 F2400.00000
G1 X148.26300 Y129.89600 Z76.80000 E0.25268 F2400.00000
G1 X157.16000 Y130.04601 Z76.80000 E0.29364 F2400.00000
G1 X156.26500 Y182.92599 Z76.80000 E1.74529 F2400.00000
G1 X139.71201 Y182.64600 Z76.80000 E0.54633 F2400.00000
G1 X140.60699 Y129.76601 Z76.80000 E1.74529 F2400.00000
G1 X141.35304 Y130.53778 Z76.80000 E0.03542 F2400.00000
G1 X148.25016 Y130.65489 Z76.80000 E0.22764 F2400.00000
G1 X156.38827 Y130.79210 Z76.80000 E0.26860 F2400.00000
G1 X155.51895 Y182.15427 Z76.80000 E1.69519 F2400.00000
G1 X140.48374 Y181.89994 Z76.80000 E0.49623 F2400.00000
G1 X141.35304 Y130.53778 Z76.80000 E1.69519 F2400.00000
G1 X140.98002 Y130.15189 Z76.80000 E0.01771 F2400.00000
G1 X148.25658 Y130.27544 Z76.80000 E0.24016 F2400.00000
G1 X156.77414 Y130.41905 Z76.80000 E0.28112 F2400.00000
G1 X155.89198 Y182.54013 Z76.80000 E1.72024 F2400.00000
G1 X140.09787 Y182.27297 Z76.80000 E0.52128 F2400.00000
G1 X140.98002 Y130.15189 Z76.80000 E1.72024 F2400.00000
G1 X140.60699 Y129.76601 Z76.80000 E0.01771 F2400.00000
G1 X143.31605 Y129.81200 Z76.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 590
G0 X140.60699 Y129.76601 Z77.20000 F20000.00000
G0 X118.60900 Y129.39400 Z77.20000 F20000.00000
G0 X118.60900 Y129.39400 Z77.00000 F20000.00000
G0 X118.60900 Y129.39400 Z76.80000 F20000.00000
; Layers: 591
G0 X118.60900 Y129.39400 Z76.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.71400 Y182.27299 Z76.80000 E1.74526 F2400.00000
G1 X99.21600 Y181.96001 Z76.80000 E0.61052 F2400.00000
G1 X100.11000 Y129.08099 Z76.80000 E1.74526 F2400.00000
G1 X103.78200 Y129.14301 Z76.80000 E0.12119 F2400.00000
G1 X118.60900 Y129.39400 Z76.80000 E0.48936 F2400.00000
G1 X117.83727 Y130.14004 Z76.80000 E0.03542 F2400.00000
G1 X116.96795 Y181.50126 Z76.80000 E1.69516 F2400.00000
G1 X99.98772 Y181.21396 Z76.80000 E0.56043 F2400.00000
G1 X100.85606 Y129.85270 Z76.80000 E1.69516 F2400.00000
G1 X103.76917 Y129.90190 Z76.80000 E0.09615 F2400.00000
G1 X117.83727 Y130.14004 Z76.80000 E0.46431 F2400.00000
G1 X118.22313 Y129.76702 Z76.80000 E0.01771 F2400.00000
G1 X117.34097 Y181.88713 Z76.80000 E1.72021 F2400.00000
G1 X99.60186 Y181.58698 Z76.80000 E0.58547 F2400.00000
G1 X100.48303 Y129.46685 Z76.80000 E1.72021 F2400.00000
G1 X103.77558 Y129.52245 Z76.80000 E0.10867 F2400.00000
G1 X118.22313 Y129.76702 Z76.80000 E0.47684 F2400.00000
G1 X118.60900 Y129.39400 Z76.80000 E0.01771 F2400.00000
G1 X118.50700 Y129.39200 Z76.80000 E0.00330 F2400.00000
; Layers: 592
G0 X118.50700 Y129.39200 Z77.00000 F2400.00000
G1 X117.61200 Y182.27200 Z77.00000 E1.74529 F2400.00000
G1 X99.11000 Y181.95799 Z77.00000 E0.61065 F2400.00000
G1 X100.00500 Y129.07899 Z77.00000 E1.74526 F2400.00000
G1 X103.80100 Y129.14301 Z77.00000 E0.12529 F2400.00000
G1 X118.50700 Y129.39200 Z77.00000 E0.48537 F2400.00000
G1 X117.73527 Y130.13804 Z77.00000 E0.03542 F2400.00000
G1 X116.86595 Y181.50023 Z77.00000 E1.69520 F2400.00000
G1 X99.88174 Y181.21198 Z77.00000 E0.56056 F2400.00000
G1 X100.75104 Y129.85068 Z77.00000 E1.69517 F2400.00000
G1 X103.78818 Y129.90190 Z77.00000 E0.10024 F2400.00000
G1 X117.73527 Y130.13804 Z77.00000 E0.46032 F2400.00000
G1 X118.12114 Y129.76502 Z77.00000 E0.01771 F2400.00000
G1 X117.23898 Y181.88612 Z77.00000 E1.72024 F2400.00000
G1 X99.49587 Y181.58499 Z77.00000 E0.58561 F2400.00000
G1 X100.37802 Y129.46484 Z77.00000 E1.72021 F2400.00000
G1 X103.79459 Y129.52245 Z77.00000 E0.11276 F2400.00000
G1 X118.12114 Y129.76502 Z77.00000 E0.47284 F2400.00000
G1 X118.50700 Y129.39200 Z77.00000 E0.01771 F2400.00000
G1 X118.46115 Y132.10106 Z77.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 593
G0 X118.50700 Y129.39200 Z77.40000 F20000.00000
G0 X140.70900 Y129.76801 Z77.40000 F20000.00000
G0 X140.70900 Y129.76801 Z77.20000 F20000.00000
G0 X140.70900 Y129.76801 Z77.00000 F20000.00000
; Layers: 594
G0 X140.70900 Y129.76801 Z77.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.44000 Y129.89900 Z77.00000 E0.25516 F2400.00000
G1 X157.26401 Y130.04800 Z77.00000 E0.29123 F2400.00000
G1 X156.36900 Y182.92700 Z77.00000 E1.74526 F2400.00000
G1 X139.81400 Y182.64700 Z77.00000 E0.54639 F2400.00000
G1 X140.70900 Y129.76801 Z77.00000 E1.74526 F2400.00000
G1 X141.45505 Y130.53976 Z77.00000 E0.03542 F2400.00000
G1 X148.42717 Y130.65789 Z77.00000 E0.23011 F2400.00000
G1 X156.49227 Y130.79408 Z77.00000 E0.26619 F2400.00000
G1 X155.62296 Y182.15528 Z77.00000 E1.69516 F2400.00000
G1 X140.58573 Y181.90095 Z77.00000 E0.49630 F2400.00000
G1 X141.45505 Y130.53976 Z77.00000 E1.69516 F2400.00000
G1 X141.08202 Y130.15388 Z77.00000 E0.01771 F2400.00000
G1 X148.43358 Y130.27845 Z77.00000 E0.24264 F2400.00000
G1 X156.87814 Y130.42104 Z77.00000 E0.27871 F2400.00000
G1 X155.99598 Y182.54114 Z77.00000 E1.72021 F2400.00000
G1 X140.19986 Y182.27398 Z77.00000 E0.52135 F2400.00000
G1 X141.08202 Y130.15388 Z77.00000 E1.72021 F2400.00000
G1 X140.70900 Y129.76801 Z77.00000 E0.01771 F2400.00000
G1 X140.81100 Y129.76900 Z77.00000 E0.00330 F2400.00000
; Layers: 595
G0 X140.81100 Y129.76900 Z77.20000 F2400.00000
G1 X148.61800 Y129.90199 Z77.20000 E0.25767 F2400.00000
G1 X157.36900 Y130.05000 Z77.20000 E0.28882 F2400.00000
G1 X156.47400 Y182.92900 Z77.20000 E1.74526 F2400.00000
G1 X139.91600 Y182.64900 Z77.20000 E0.54649 F2400.00000
G1 X140.81100 Y129.76900 Z77.20000 E1.74529 F2400.00000
G1 X141.55705 Y130.54082 Z77.20000 E0.03542 F2400.00000
G1 X148.60511 Y130.66088 Z77.20000 E0.23262 F2400.00000
G1 X156.59727 Y130.79606 Z77.20000 E0.26378 F2400.00000
G1 X155.72795 Y182.15728 Z77.20000 E1.69516 F2400.00000
G1 X140.68774 Y181.90294 Z77.20000 E0.49640 F2400.00000
G1 X141.55705 Y130.54082 Z77.20000 E1.69519 F2400.00000
G1 X141.18403 Y130.15491 Z77.20000 E0.01771 F2400.00000
G1 X148.61156 Y130.28144 Z77.20000 E0.24514 F2400.00000
G1 X156.98314 Y130.42303 Z77.20000 E0.27630 F2400.00000
G1 X156.10098 Y182.54314 Z77.20000 E1.72021 F2400.00000
G1 X140.30187 Y182.27597 Z77.20000 E0.52145 F2400.00000
G1 X141.18403 Y130.15491 Z77.20000 E1.72024 F2400.00000
G1 X140.81100 Y129.76900 Z77.20000 E0.01771 F2400.00000
G1 X143.52006 Y129.81515 Z77.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 596
G0 X140.81100 Y129.76900 Z77.60000 F20000.00000
G0 X118.40500 Y129.39000 Z77.60000 F20000.00000
G0 X118.40500 Y129.39000 Z77.40000 F20000.00000
G0 X118.40500 Y129.39000 Z77.20000 F20000.00000
; Layers: 597
G0 X118.40500 Y129.39000 Z77.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.51000 Y182.27000 Z77.20000 E1.74529 F2400.00000
G1 X99.00400 Y181.95700 Z77.20000 E0.61079 F2400.00000
G1 X99.89900 Y129.07700 Z77.20000 E1.74529 F2400.00000
G1 X103.82000 Y129.14301 Z77.20000 E0.12941 F2400.00000
G1 X118.40500 Y129.39000 Z77.20000 E0.48137 F2400.00000
G1 X117.63326 Y130.13604 Z77.20000 E0.03542 F2400.00000
G1 X116.76395 Y181.49828 Z77.20000 E1.69520 F2400.00000
G1 X99.77573 Y181.21095 Z77.20000 E0.56069 F2400.00000
G1 X100.64505 Y129.84866 Z77.20000 E1.69520 F2400.00000
G1 X103.80719 Y129.90190 Z77.20000 E0.10437 F2400.00000
G1 X117.63326 Y130.13604 Z77.20000 E0.45633 F2400.00000
G1 X118.01913 Y129.76302 Z77.20000 E0.01771 F2400.00000
G1 X117.13698 Y181.88414 Z77.20000 E1.72024 F2400.00000
G1 X99.38987 Y181.58397 Z77.20000 E0.58574 F2400.00000
G1 X100.27203 Y129.46283 Z77.20000 E1.72024 F2400.00000
G1 X103.81359 Y129.52245 Z77.20000 E0.11689 F2400.00000
G1 X118.01913 Y129.76302 Z77.20000 E0.46885 F2400.00000
G1 X118.40500 Y129.39000 Z77.20000 E0.01771 F2400.00000
G1 X118.30300 Y129.38901 Z77.20000 E0.00330 F2400.00000
; Layers: 598
G0 X118.30300 Y129.38901 Z77.40000 F2400.00000
G1 X117.40800 Y182.26801 Z77.40000 E1.74526 F2400.00000
G1 X98.89800 Y181.95500 Z77.40000 E0.61092 F2400.00000
G1 X99.79300 Y129.07500 Z77.40000 E1.74529 F2400.00000
G1 X103.83900 Y129.14400 Z77.40000 E0.13354 F2400.00000
G1 X118.30300 Y129.38901 Z77.40000 E0.47738 F2400.00000
G1 X117.53127 Y130.13504 Z77.40000 E0.03542 F2400.00000
G1 X116.66195 Y181.49628 Z77.40000 E1.69516 F2400.00000
G1 X99.66974 Y181.20894 Z77.40000 E0.56082 F2400.00000
G1 X100.53904 Y129.84683 Z77.40000 E1.69519 F2400.00000
G1 X103.82610 Y129.90289 Z77.40000 E0.10849 F2400.00000
G1 X117.53127 Y130.13504 Z77.40000 E0.45234 F2400.00000
G1 X117.91713 Y129.76203 Z77.40000 E0.01771 F2400.00000
G1 X117.03497 Y181.88214 Z77.40000 E1.72021 F2400.00000
G1 X99.28387 Y181.58197 Z77.40000 E0.58587 F2400.00000
G1 X100.16602 Y129.46091 Z77.40000 E1.72024 F2400.00000
G1 X103.83255 Y129.52344 Z77.40000 E0.12101 F2400.00000
G1 X117.91713 Y129.76203 Z77.40000 E0.46486 F2400.00000
G1 X118.30300 Y129.38901 Z77.40000 E0.01771 F2400.00000
G1 X118.25715 Y132.09807 Z77.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 599
G0 X118.30300 Y129.38901 Z77.80000 F20000.00000
G0 X140.91299 Y129.77100 Z77.80000 F20000.00000
G0 X140.91299 Y129.77100 Z77.60000 F20000.00000
G0 X140.91299 Y129.77100 Z77.40000 F20000.00000
; Layers: 600
G0 X140.91299 Y129.77100 Z77.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.79601 Y129.90500 Z77.40000 E0.26018 F2400.00000
G1 X157.47301 Y130.05099 Z77.40000 E0.28638 F2400.00000
G1 X156.57800 Y182.93100 Z77.40000 E1.74529 F2400.00000
G1 X140.01801 Y182.65100 Z77.40000 E0.54656 F2400.00000
G1 X140.91299 Y129.77100 Z77.40000 E1.74529 F2400.00000
G1 X141.65904 Y130.54279 Z77.40000 E0.03542 F2400.00000
G1 X148.78317 Y130.66389 Z77.40000 E0.23513 F2400.00000
G1 X156.70127 Y130.79712 Z77.40000 E0.26133 F2400.00000
G1 X155.83196 Y182.15928 Z77.40000 E1.69519 F2400.00000
G1 X140.78974 Y181.90494 Z77.40000 E0.49646 F2400.00000
G1 X141.65904 Y130.54279 Z77.40000 E1.69519 F2400.00000
G1 X141.28602 Y130.15689 Z77.40000 E0.01771 F2400.00000
G1 X148.78959 Y130.28444 Z77.40000 E0.24765 F2400.00000
G1 X157.08714 Y130.42406 Z77.40000 E0.27386 F2400.00000
G1 X156.20498 Y182.54514 Z77.40000 E1.72024 F2400.00000
G1 X140.40387 Y182.27797 Z77.40000 E0.52151 F2400.00000
G1 X141.28602 Y130.15689 Z77.40000 E1.72024 F2400.00000
G1 X140.91299 Y129.77100 Z77.40000 E0.01771 F2400.00000
G1 X141.01401 Y129.77299 Z77.40000 E0.00327 F2400.00000
; Layers: 601
G0 X141.01401 Y129.77299 Z77.60000 F2400.00000
G1 X148.97301 Y129.90800 Z77.60000 E0.26268 F2400.00000
G1 X157.57800 Y130.05299 Z77.60000 E0.28401 F2400.00000
G1 X156.68300 Y182.93300 Z77.60000 E1.74529 F2400.00000
G1 X140.11900 Y182.65199 Z77.60000 E0.54669 F2400.00000
G1 X141.01401 Y129.77299 Z77.60000 E1.74526 F2400.00000
G1 X141.76005 Y130.54476 Z77.60000 E0.03542 F2400.00000
G1 X148.96018 Y130.66690 Z77.60000 E0.23764 F2400.00000
G1 X156.80627 Y130.79910 Z77.60000 E0.25896 F2400.00000
G1 X155.93695 Y182.16123 Z77.60000 E1.69519 F2400.00000
G1 X140.89074 Y181.90598 Z77.60000 E0.49660 F2400.00000
G1 X141.76005 Y130.54476 Z77.60000 E1.69516 F2400.00000
G1 X141.38703 Y130.15888 Z77.60000 E0.01771 F2400.00000
G1 X148.96659 Y130.28745 Z77.60000 E0.25016 F2400.00000
G1 X157.19213 Y130.42605 Z77.60000 E0.27148 F2400.00000
G1 X156.30998 Y182.54712 Z77.60000 E1.72024 F2400.00000
G1 X140.50487 Y182.27898 Z77.60000 E0.52164 F2400.00000
G1 X141.38703 Y130.15888 Z77.60000 E1.72021 F2400.00000
G1 X141.01401 Y129.77299 Z77.60000 E0.01771 F2400.00000
G1 X143.72307 Y129.81895 Z77.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 602
G0 X141.01401 Y129.77299 Z78.00000 F20000.00000
G0 X118.20100 Y129.38699 Z78.00000 F20000.00000
G0 X118.20100 Y129.38699 Z77.80000 F20000.00000
G0 X118.20100 Y129.38699 Z77.60000 F20000.00000
; Layers: 603
G0 X118.20100 Y129.38699 Z77.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.30600 Y182.26601 Z77.60000 E1.74526 F2400.00000
G1 X98.79200 Y181.95300 Z77.60000 E0.61105 F2400.00000
G1 X99.68700 Y129.07300 Z77.60000 E1.74529 F2400.00000
G1 X103.85800 Y129.14400 Z77.60000 E0.13766 F2400.00000
G1 X118.20100 Y129.38699 Z77.60000 E0.47339 F2400.00000
G1 X117.42926 Y130.13303 Z77.60000 E0.03542 F2400.00000
G1 X116.55995 Y181.49429 Z77.60000 E1.69516 F2400.00000
G1 X99.56374 Y181.20694 Z77.60000 E0.56096 F2400.00000
G1 X100.43304 Y129.84481 Z77.60000 E1.69519 F2400.00000
G1 X103.84511 Y129.90289 Z77.60000 E0.11261 F2400.00000
G1 X117.42926 Y130.13303 Z77.60000 E0.44834 F2400.00000
G1 X117.81513 Y129.76001 Z77.60000 E0.01771 F2400.00000
G1 X116.93298 Y181.88015 Z77.60000 E1.72021 F2400.00000
G1 X99.17787 Y181.57997 Z77.60000 E0.58600 F2400.00000
G1 X100.06002 Y129.45890 Z77.60000 E1.72024 F2400.00000
G1 X103.85156 Y129.52344 Z77.60000 E0.12514 F2400.00000
G1 X117.81513 Y129.76001 Z77.60000 E0.46086 F2400.00000
G1 X118.20100 Y129.38699 Z77.60000 E0.01771 F2400.00000
G1 X118.09800 Y129.38499 Z77.60000 E0.00333 F2400.00000
; Layers: 604
G0 X118.09800 Y129.38499 Z77.80000 F2400.00000
G1 X117.20400 Y182.26500 Z77.80000 E1.74529 F2400.00000
G1 X98.68600 Y181.95100 Z77.80000 E0.61118 F2400.00000
G1 X99.58100 Y129.07201 Z77.80000 E1.74526 F2400.00000
G1 X103.87700 Y129.14400 Z77.80000 E0.14179 F2400.00000
G1 X118.09800 Y129.38499 Z77.80000 E0.46936 F2400.00000
G1 X117.32628 Y130.13103 Z77.80000 E0.03542 F2400.00000
G1 X116.45794 Y181.49324 Z77.80000 E1.69520 F2400.00000
G1 X99.45773 Y181.20498 Z77.80000 E0.56109 F2400.00000
G1 X100.32705 Y129.84361 Z77.80000 E1.69517 F2400.00000
G1 X103.86421 Y129.90289 Z77.80000 E0.11674 F2400.00000
G1 X117.32628 Y130.13103 Z77.80000 E0.44431 F2400.00000
G1 X117.71214 Y129.75801 Z77.80000 E0.01771 F2400.00000
G1 X116.83097 Y181.87912 Z77.80000 E1.72024 F2400.00000
G1 X99.07186 Y181.57799 Z77.80000 E0.58613 F2400.00000
G1 X99.95403 Y129.45781 Z77.80000 E1.72021 F2400.00000
G1 X103.87060 Y129.52344 Z77.80000 E0.12927 F2400.00000
G1 X117.71214 Y129.75801 Z77.80000 E0.45684 F2400.00000
G1 X118.09800 Y129.38499 Z77.80000 E0.01771 F2400.00000
G1 X118.05220 Y132.09405 Z77.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 605
G0 X118.09800 Y129.38499 Z78.20000 F20000.00000
G0 X141.11600 Y129.77499 Z78.20000 F20000.00000
G0 X141.11600 Y129.77499 Z78.00000 F20000.00000
G0 X141.11600 Y129.77499 Z77.80000 F20000.00000
; Layers: 606
G0 X141.11600 Y129.77499 Z77.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.15100 Y129.91100 Z77.80000 E0.26519 F2400.00000
G1 X157.68300 Y130.05499 Z77.80000 E0.28160 F2400.00000
G1 X156.78799 Y182.93500 Z77.80000 E1.74529 F2400.00000
G1 X140.22099 Y182.65401 Z77.80000 E0.54679 F2400.00000
G1 X141.11600 Y129.77499 Z77.80000 E1.74526 F2400.00000
G1 X141.86204 Y130.54673 Z77.80000 E0.03542 F2400.00000
G1 X149.13817 Y130.66989 Z77.80000 E0.24015 F2400.00000
G1 X156.91126 Y130.80108 Z77.80000 E0.25655 F2400.00000
G1 X156.04195 Y182.16323 Z77.80000 E1.69519 F2400.00000
G1 X140.99273 Y181.90799 Z77.80000 E0.49670 F2400.00000
G1 X141.86204 Y130.54673 Z77.80000 E1.69516 F2400.00000
G1 X141.48902 Y130.16086 Z77.80000 E0.01771 F2400.00000
G1 X149.14459 Y130.29044 Z77.80000 E0.25267 F2400.00000
G1 X157.29713 Y130.42803 Z77.80000 E0.26907 F2400.00000
G1 X156.41497 Y182.54912 Z77.80000 E1.72024 F2400.00000
G1 X140.60686 Y182.28100 Z77.80000 E0.52174 F2400.00000
G1 X141.48902 Y130.16086 Z77.80000 E1.72021 F2400.00000
G1 X141.11600 Y129.77499 Z77.80000 E0.01771 F2400.00000
G1 X141.21800 Y129.77600 Z77.80000 E0.00330 F2400.00000
; Layers: 607
G0 X141.21800 Y129.77600 Z78.00000 F2400.00000
G1 X149.32899 Y129.91400 Z78.00000 E0.26770 F2400.00000
G1 X157.78700 Y130.05701 Z78.00000 E0.27915 F2400.00000
G1 X156.89200 Y182.93600 Z78.00000 E1.74526 F2400.00000
G1 X140.32300 Y182.65601 Z78.00000 E0.54686 F2400.00000
G1 X141.21800 Y129.77600 Z78.00000 E1.74529 F2400.00000
G1 X141.96405 Y130.54780 Z78.00000 E0.03542 F2400.00000
G1 X149.31612 Y130.67289 Z78.00000 E0.24265 F2400.00000
G1 X157.01527 Y130.80307 Z78.00000 E0.25411 F2400.00000
G1 X156.14595 Y182.16429 Z78.00000 E1.69516 F2400.00000
G1 X141.09473 Y181.90994 Z78.00000 E0.49676 F2400.00000
G1 X141.96405 Y130.54780 Z78.00000 E1.69519 F2400.00000
G1 X141.59103 Y130.16190 Z78.00000 E0.01771 F2400.00000
G1 X149.32256 Y130.29345 Z78.00000 E0.25518 F2400.00000
G1 X157.40113 Y130.43004 Z78.00000 E0.26663 F2400.00000
G1 X156.51897 Y182.55015 Z78.00000 E1.72021 F2400.00000
G1 X140.70887 Y182.28297 Z78.00000 E0.52181 F2400.00000
G1 X141.59103 Y130.16190 Z78.00000 E1.72024 F2400.00000
G1 X141.21800 Y129.77600 Z78.00000 E0.01771 F2400.00000
G1 X143.92706 Y129.82209 Z78.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 608
G0 X141.21800 Y129.77600 Z78.40000 F20000.00000
G0 X117.99600 Y129.38300 Z78.40000 F20000.00000
G0 X117.99600 Y129.38300 Z78.20000 F20000.00000
G0 X117.99600 Y129.38300 Z78.00000 F20000.00000
; Layers: 609
G0 X117.99600 Y129.38300 Z78.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.10100 Y182.26300 Z78.00000 E1.74529 F2400.00000
G1 X98.58000 Y181.94901 Z78.00000 E0.61128 F2400.00000
G1 X99.47500 Y129.07001 Z78.00000 E1.74526 F2400.00000
G1 X103.89600 Y129.14500 Z78.00000 E0.14591 F2400.00000
G1 X117.99600 Y129.38300 Z78.00000 E0.46537 F2400.00000
G1 X117.22427 Y130.12908 Z78.00000 E0.03542 F2400.00000
G1 X116.35495 Y181.49124 Z78.00000 E1.69519 F2400.00000
G1 X99.35174 Y181.20298 Z78.00000 E0.56119 F2400.00000
G1 X100.22104 Y129.84177 Z78.00000 E1.69516 F2400.00000
G1 X103.88316 Y129.90390 Z78.00000 E0.12087 F2400.00000
G1 X117.22427 Y130.12908 Z78.00000 E0.44032 F2400.00000
G1 X117.61013 Y129.75604 Z78.00000 E0.01771 F2400.00000
G1 X116.72797 Y181.87712 Z78.00000 E1.72024 F2400.00000
G1 X98.96587 Y181.57599 Z78.00000 E0.58623 F2400.00000
G1 X99.84802 Y129.45589 Z78.00000 E1.72021 F2400.00000
G1 X103.88958 Y129.52445 Z78.00000 E0.13339 F2400.00000
G1 X117.61013 Y129.75604 Z78.00000 E0.45284 F2400.00000
G1 X117.99600 Y129.38300 Z78.00000 E0.01771 F2400.00000
G1 X117.89400 Y129.38200 Z78.00000 E0.00330 F2400.00000
; Layers: 610
G0 X117.89400 Y129.38200 Z78.20000 F2400.00000
G1 X116.99900 Y182.26100 Z78.20000 E1.74526 F2400.00000
G1 X98.47500 Y181.94800 Z78.20000 E0.61138 F2400.00000
G1 X99.37000 Y129.06799 Z78.20000 E1.74529 F2400.00000
G1 X103.91400 Y129.14500 Z78.20000 E0.14997 F2400.00000
G1 X117.89400 Y129.38200 Z78.20000 E0.46141 F2400.00000
G1 X117.12226 Y130.12803 Z78.20000 E0.03542 F2400.00000
G1 X116.25295 Y181.48929 Z78.20000 E1.69516 F2400.00000
G1 X99.24673 Y181.20193 Z78.20000 E0.56129 F2400.00000
G1 X100.11605 Y129.83975 Z78.20000 E1.69519 F2400.00000
G1 X103.90114 Y129.90390 Z78.20000 E0.12493 F2400.00000
G1 X117.12226 Y130.12803 Z78.20000 E0.43636 F2400.00000
G1 X117.50813 Y129.75502 Z78.20000 E0.01771 F2400.00000
G1 X116.62598 Y181.87514 Z78.20000 E1.72021 F2400.00000
G1 X98.86087 Y181.57496 Z78.20000 E0.58633 F2400.00000
G1 X99.74303 Y129.45387 Z78.20000 E1.72024 F2400.00000
G1 X103.90757 Y129.52445 Z78.20000 E0.13745 F2400.00000
G1 X117.50813 Y129.75502 Z78.20000 E0.44888 F2400.00000
G1 X117.89400 Y129.38200 Z78.20000 E0.01771 F2400.00000
G1 X117.84815 Y132.09106 Z78.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 611
G0 X117.89400 Y129.38200 Z78.60000 F20000.00000
G0 X141.32001 Y129.77800 Z78.60000 F20000.00000
G0 X141.32001 Y129.77800 Z78.40000 F20000.00000
G0 X141.32001 Y129.77800 Z78.20000 F20000.00000
; Layers: 612
G0 X141.32001 Y129.77800 Z78.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.50600 Y129.91701 Z78.20000 E0.27018 F2400.00000
G1 X157.89200 Y130.05901 Z78.20000 E0.27678 F2400.00000
G1 X156.99699 Y182.93800 Z78.20000 E1.74526 F2400.00000
G1 X140.42500 Y182.65800 Z78.20000 E0.54695 F2400.00000
G1 X141.32001 Y129.77800 Z78.20000 E1.74529 F2400.00000
G1 X142.06605 Y130.54978 Z78.20000 E0.03542 F2400.00000
G1 X149.49313 Y130.67590 Z78.20000 E0.24513 F2400.00000
G1 X157.12026 Y130.80505 Z78.20000 E0.25173 F2400.00000
G1 X156.25095 Y182.16629 Z78.20000 E1.69516 F2400.00000
G1 X141.19674 Y181.91194 Z78.20000 E0.49686 F2400.00000
G1 X142.06605 Y130.54978 Z78.20000 E1.69519 F2400.00000
G1 X141.69303 Y130.16389 Z78.20000 E0.01771 F2400.00000
G1 X149.49956 Y130.29645 Z78.20000 E0.25765 F2400.00000
G1 X157.50613 Y130.43203 Z78.20000 E0.26425 F2400.00000
G1 X156.62397 Y182.55215 Z78.20000 E1.72021 F2400.00000
G1 X140.81087 Y182.28497 Z78.20000 E0.52191 F2400.00000
G1 X141.69303 Y130.16389 Z78.20000 E1.72024 F2400.00000
G1 X141.32001 Y129.77800 Z78.20000 E0.01771 F2400.00000
G1 X141.42101 Y129.78000 Z78.20000 E0.00327 F2400.00000
; Layers: 613
G0 X141.42101 Y129.78000 Z78.40000 F2400.00000
G1 X149.68401 Y129.92000 Z78.40000 E0.27272 F2400.00000
G1 X157.99600 Y130.06000 Z78.40000 E0.27433 F2400.00000
G1 X157.10201 Y182.94000 Z78.40000 E1.74529 F2400.00000
G1 X140.52699 Y182.65900 Z78.40000 E0.54705 F2400.00000
G1 X141.42101 Y129.78000 Z78.40000 E1.74526 F2400.00000
G1 X142.16707 Y130.55175 Z78.40000 E0.03542 F2400.00000
G1 X149.67119 Y130.67889 Z78.40000 E0.24767 F2400.00000
G1 X157.22428 Y130.80611 Z78.40000 E0.24929 F2400.00000
G1 X156.35594 Y182.16824 Z78.40000 E1.69519 F2400.00000
G1 X141.29871 Y181.91297 Z78.40000 E0.49696 F2400.00000
G1 X142.16707 Y130.55175 Z78.40000 E1.69516 F2400.00000
G1 X141.79404 Y130.16587 Z78.40000 E0.01771 F2400.00000
G1 X149.67760 Y130.29944 Z78.40000 E0.26019 F2400.00000
G1 X157.61014 Y130.43305 Z78.40000 E0.26181 F2400.00000
G1 X156.72897 Y182.55412 Z78.40000 E1.72024 F2400.00000
G1 X140.91285 Y182.28598 Z78.40000 E0.52201 F2400.00000
G1 X141.79404 Y130.16587 Z78.40000 E1.72021 F2400.00000
G1 X141.42101 Y129.78000 Z78.40000 E0.01771 F2400.00000
G1 X144.13006 Y129.82590 Z78.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 614
G0 X141.42101 Y129.78000 Z78.80000 F20000.00000
G0 X117.79200 Y129.38000 Z78.80000 F20000.00000
G0 X117.79200 Y129.38000 Z78.60000 F20000.00000
G0 X117.79200 Y129.38000 Z78.40000 F20000.00000
; Layers: 615
G0 X117.79200 Y129.38000 Z78.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.89700 Y182.25900 Z78.40000 E1.74526 F2400.00000
G1 X98.36900 Y181.94600 Z78.40000 E0.61151 F2400.00000
G1 X99.26400 Y129.06599 Z78.40000 E1.74529 F2400.00000
G1 X103.93300 Y129.14500 Z78.40000 E0.15410 F2400.00000
G1 X117.79200 Y129.38000 Z78.40000 E0.45741 F2400.00000
G1 X117.02026 Y130.12603 Z78.40000 E0.03542 F2400.00000
G1 X116.15096 Y181.48729 Z78.40000 E1.69516 F2400.00000
G1 X99.14074 Y181.19993 Z78.40000 E0.56142 F2400.00000
G1 X100.01005 Y129.83773 Z78.40000 E1.69520 F2400.00000
G1 X103.92014 Y129.90390 Z78.40000 E0.12905 F2400.00000
G1 X117.02026 Y130.12603 Z78.40000 E0.43237 F2400.00000
G1 X117.40613 Y129.75302 Z78.40000 E0.01771 F2400.00000
G1 X116.52398 Y181.87315 Z78.40000 E1.72021 F2400.00000
G1 X98.75487 Y181.57296 Z78.40000 E0.58646 F2400.00000
G1 X99.63702 Y129.45186 Z78.40000 E1.72024 F2400.00000
G1 X103.92657 Y129.52445 Z78.40000 E0.14158 F2400.00000
G1 X117.40613 Y129.75302 Z78.40000 E0.44489 F2400.00000
G1 X117.79200 Y129.38000 Z78.40000 E0.01771 F2400.00000
G1 X117.69000 Y129.37801 Z78.40000 E0.00330 F2400.00000
; Layers: 616
G0 X117.69000 Y129.37801 Z78.60000 F2400.00000
G1 X116.79500 Y182.25800 Z78.60000 E1.74529 F2400.00000
G1 X98.26300 Y181.94400 Z78.60000 E0.61164 F2400.00000
G1 X99.15800 Y129.06500 Z78.60000 E1.74526 F2400.00000
G1 X103.95200 Y129.14600 Z78.60000 E0.15822 F2400.00000
G1 X117.69000 Y129.37801 Z78.60000 E0.45342 F2400.00000
G1 X116.91827 Y130.12408 Z78.60000 E0.03542 F2400.00000
G1 X116.04895 Y181.48625 Z78.60000 E1.69519 F2400.00000
G1 X99.03474 Y181.19797 Z78.60000 E0.56155 F2400.00000
G1 X99.90404 Y129.83672 Z78.60000 E1.69516 F2400.00000
G1 X103.93918 Y129.90489 Z78.60000 E0.13318 F2400.00000
G1 X116.91827 Y130.12408 Z78.60000 E0.42837 F2400.00000
G1 X117.30413 Y129.75104 Z78.60000 E0.01771 F2400.00000
G1 X116.42197 Y181.87212 Z78.60000 E1.72024 F2400.00000
G1 X98.64887 Y181.57098 Z78.60000 E0.58660 F2400.00000
G1 X99.53102 Y129.45086 Z78.60000 E1.72021 F2400.00000
G1 X103.94559 Y129.52544 Z78.60000 E0.14570 F2400.00000
G1 X117.30413 Y129.75104 Z78.60000 E0.44089 F2400.00000
G1 X117.69000 Y129.37801 Z78.60000 E0.01771 F2400.00000
G1 X117.64415 Y132.08707 Z78.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 617
G0 X117.69000 Y129.37801 Z79.00000 F20000.00000
G0 X141.52299 Y129.78101 Z79.00000 F20000.00000
G0 X141.52299 Y129.78101 Z78.80000 F20000.00000
G0 X141.52299 Y129.78101 Z78.60000 F20000.00000
; Layers: 618
G0 X141.52299 Y129.78101 Z78.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.86200 Y129.92300 Z78.60000 E0.27523 F2400.00000
G1 X158.10100 Y130.06200 Z78.60000 E0.27193 F2400.00000
G1 X157.20599 Y182.94200 Z78.60000 E1.74529 F2400.00000
G1 X140.62801 Y182.66100 Z78.60000 E0.54715 F2400.00000
G1 X141.52299 Y129.78101 Z78.60000 E1.74529 F2400.00000
G1 X142.26904 Y130.55282 Z78.60000 E0.03542 F2400.00000
G1 X149.84914 Y130.68190 Z78.60000 E0.25018 F2400.00000
G1 X157.32926 Y130.80809 Z78.60000 E0.24688 F2400.00000
G1 X156.45995 Y182.17025 Z78.60000 E1.69519 F2400.00000
G1 X141.39974 Y181.91497 Z78.60000 E0.49706 F2400.00000
G1 X142.26904 Y130.55282 Z78.60000 E1.69519 F2400.00000
G1 X141.89602 Y130.16691 Z78.60000 E0.01771 F2400.00000
G1 X149.85557 Y130.30245 Z78.60000 E0.26270 F2400.00000
G1 X157.71513 Y130.43504 Z78.60000 E0.25940 F2400.00000
G1 X156.83297 Y182.55612 Z78.60000 E1.72024 F2400.00000
G1 X141.01387 Y182.28798 Z78.60000 E0.52211 F2400.00000
G1 X141.89602 Y130.16691 Z78.60000 E1.72024 F2400.00000
G1 X141.52299 Y129.78101 Z78.60000 E0.01771 F2400.00000
G1 X141.62500 Y129.78300 Z78.60000 E0.00330 F2400.00000
; Layers: 619
G0 X141.62500 Y129.78300 Z78.80000 F2400.00000
G1 X150.03900 Y129.92599 Z78.80000 E0.27770 F2400.00000
G1 X158.20599 Y130.06400 Z78.80000 E0.26955 F2400.00000
G1 X157.31100 Y182.94299 Z78.80000 E1.74526 F2400.00000
G1 X140.73000 Y182.66299 Z78.80000 E0.54725 F2400.00000
G1 X141.62500 Y129.78300 Z78.80000 E1.74529 F2400.00000
G1 X142.37105 Y130.55479 Z78.80000 E0.03542 F2400.00000
G1 X150.02614 Y130.68489 Z78.80000 E0.25265 F2400.00000
G1 X157.43426 Y130.81006 Z78.80000 E0.24450 F2400.00000
G1 X156.56496 Y182.17129 Z78.80000 E1.69516 F2400.00000
G1 X141.50173 Y181.91692 Z78.80000 E0.49716 F2400.00000
G1 X142.37105 Y130.55479 Z78.80000 E1.69519 F2400.00000
G1 X141.99802 Y130.16890 Z78.80000 E0.01771 F2400.00000
G1 X150.03257 Y130.30544 Z78.80000 E0.26518 F2400.00000
G1 X157.82013 Y130.43703 Z78.80000 E0.25703 F2400.00000
G1 X156.93798 Y182.55714 Z78.80000 E1.72021 F2400.00000
G1 X141.11586 Y182.28996 Z78.80000 E0.52220 F2400.00000
G1 X141.99802 Y130.16890 Z78.80000 E1.72024 F2400.00000
G1 X141.62500 Y129.78300 Z78.80000 E0.01771 F2400.00000
G1 X144.33406 Y129.82904 Z78.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 620
G0 X141.62500 Y129.78300 Z79.20000 F20000.00000
G0 X117.58800 Y129.37601 Z79.20000 F20000.00000
G0 X117.58800 Y129.37601 Z79.00000 F20000.00000
G0 X117.58800 Y129.37601 Z78.80000 F20000.00000
; Layers: 621
G0 X117.58800 Y129.37601 Z78.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.69300 Y182.25600 Z78.80000 E1.74529 F2400.00000
G1 X98.15700 Y181.94200 Z78.80000 E0.61178 F2400.00000
G1 X99.05200 Y129.06300 Z78.80000 E1.74526 F2400.00000
G1 X103.97100 Y129.14600 Z78.80000 E0.16235 F2400.00000
G1 X117.58800 Y129.37601 Z78.80000 E0.44942 F2400.00000
G1 X116.81626 Y130.12208 Z78.80000 E0.03542 F2400.00000
G1 X115.94695 Y181.48425 Z78.80000 E1.69519 F2400.00000
G1 X98.92873 Y181.19597 Z78.80000 E0.56168 F2400.00000
G1 X99.79805 Y129.83470 Z78.80000 E1.69516 F2400.00000
G1 X103.95819 Y129.90489 Z78.80000 E0.13730 F2400.00000
G1 X116.81626 Y130.12208 Z78.80000 E0.42438 F2400.00000
G1 X117.20213 Y129.74904 Z78.80000 E0.01771 F2400.00000
G1 X116.31998 Y181.87012 Z78.80000 E1.72024 F2400.00000
G1 X98.54287 Y181.56898 Z78.80000 E0.58673 F2400.00000
G1 X99.42503 Y129.44885 Z78.80000 E1.72021 F2400.00000
G1 X103.96459 Y129.52544 Z78.80000 E0.14983 F2400.00000
G1 X117.20213 Y129.74904 Z78.80000 E0.43690 F2400.00000
G1 X117.58800 Y129.37601 Z78.80000 E0.01771 F2400.00000
G1 X117.48600 Y129.37500 Z78.80000 E0.00330 F2400.00000
; Layers: 622
G0 X117.48600 Y129.37500 Z79.00000 F2400.00000
G1 X116.59100 Y182.25400 Z79.00000 E1.74526 F2400.00000
G1 X98.05100 Y181.94099 Z79.00000 E0.61191 F2400.00000
G1 X98.94600 Y129.06100 Z79.00000 E1.74529 F2400.00000
G1 X103.99000 Y129.14600 Z79.00000 E0.16648 F2400.00000
G1 X117.48600 Y129.37500 Z79.00000 E0.44543 F2400.00000
G1 X116.71426 Y130.12101 Z79.00000 E0.03542 F2400.00000
G1 X115.84496 Y181.48229 Z79.00000 E1.69516 F2400.00000
G1 X98.82274 Y181.19492 Z79.00000 E0.56181 F2400.00000
G1 X99.69205 Y129.83268 Z79.00000 E1.69520 F2400.00000
G1 X103.97717 Y129.90489 Z79.00000 E0.14143 F2400.00000
G1 X116.71426 Y130.12101 Z79.00000 E0.42038 F2400.00000
G1 X117.10013 Y129.74801 Z79.00000 E0.01771 F2400.00000
G1 X116.21798 Y181.86815 Z79.00000 E1.72021 F2400.00000
G1 X98.43687 Y181.56795 Z79.00000 E0.58686 F2400.00000
G1 X99.31902 Y129.44684 Z79.00000 E1.72024 F2400.00000
G1 X103.98358 Y129.52544 Z79.00000 E0.15395 F2400.00000
G1 X117.10013 Y129.74801 Z79.00000 E0.43291 F2400.00000
G1 X117.48600 Y129.37500 Z79.00000 E0.01771 F2400.00000
G1 X117.44015 Y132.08406 Z79.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 623
G0 X117.48600 Y129.37500 Z79.40000 F20000.00000
G0 X141.72701 Y129.78500 Z79.40000 F20000.00000
G0 X141.72701 Y129.78500 Z79.20000 F20000.00000
G0 X141.72701 Y129.78500 Z79.00000 F20000.00000
; Layers: 624
G0 X141.72701 Y129.78500 Z79.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.13499 Y129.92700 Z79.00000 E0.27750 F2400.00000
G1 X158.31000 Y130.06599 Z79.00000 E0.26981 F2400.00000
G1 X157.41499 Y182.94501 Z79.00000 E1.74526 F2400.00000
G1 X140.83200 Y182.66499 Z79.00000 E0.54732 F2400.00000
G1 X141.72701 Y129.78500 Z79.00000 E1.74529 F2400.00000
G1 X142.47305 Y130.55671 Z79.00000 E0.03542 F2400.00000
G1 X150.12213 Y130.68589 Z79.00000 E0.25246 F2400.00000
G1 X157.53826 Y130.81198 Z79.00000 E0.24477 F2400.00000
G1 X156.66895 Y182.17330 Z79.00000 E1.69517 F2400.00000
G1 X141.60374 Y181.91892 Z79.00000 E0.49722 F2400.00000
G1 X142.47305 Y130.55671 Z79.00000 E1.69520 F2400.00000
G1 X142.10003 Y130.17086 Z79.00000 E0.01771 F2400.00000
G1 X150.12856 Y130.30645 Z79.00000 E0.26498 F2400.00000
G1 X157.92413 Y130.43899 Z79.00000 E0.25729 F2400.00000
G1 X157.04197 Y182.55915 Z79.00000 E1.72021 F2400.00000
G1 X141.21787 Y182.29195 Z79.00000 E0.52227 F2400.00000
G1 X142.10003 Y130.17086 Z79.00000 E1.72024 F2400.00000
G1 X141.72701 Y129.78500 Z79.00000 E0.01771 F2400.00000
G1 X141.82899 Y129.78700 Z79.00000 E0.00330 F2400.00000
; Layers: 625
G0 X141.82899 Y129.78700 Z79.20000 F2400.00000
G1 X150.16100 Y129.92799 Z79.20000 E0.27500 F2400.00000
G1 X158.41499 Y130.06700 Z79.20000 E0.27242 F2400.00000
G1 X157.52000 Y182.94701 Z79.20000 E1.74529 F2400.00000
G1 X140.93401 Y182.66600 Z79.20000 E0.54742 F2400.00000
G1 X141.82899 Y129.78700 Z79.20000 E1.74526 F2400.00000
G1 X142.57504 Y130.55874 Z79.20000 E0.03542 F2400.00000
G1 X150.14818 Y130.68689 Z79.20000 E0.24995 F2400.00000
G1 X157.64326 Y130.81311 Z79.20000 E0.24737 F2400.00000
G1 X156.77396 Y182.17526 Z79.20000 E1.69519 F2400.00000
G1 X141.70574 Y181.91997 Z79.20000 E0.49732 F2400.00000
G1 X142.57504 Y130.55874 Z79.20000 E1.69516 F2400.00000
G1 X142.20202 Y130.17287 Z79.20000 E0.01771 F2400.00000
G1 X150.15459 Y130.30744 Z79.20000 E0.26247 F2400.00000
G1 X158.02913 Y130.44006 Z79.20000 E0.25990 F2400.00000
G1 X157.14698 Y182.56113 Z79.20000 E1.72024 F2400.00000
G1 X141.31987 Y182.29298 Z79.20000 E0.52237 F2400.00000
G1 X142.20202 Y130.17287 Z79.20000 E1.72021 F2400.00000
G1 X141.82899 Y129.78700 Z79.20000 E0.01771 F2400.00000
G1 X144.53805 Y129.83284 Z79.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 626
G0 X141.82899 Y129.78700 Z79.60000 F20000.00000
G0 X117.38400 Y129.37300 Z79.60000 F20000.00000
G0 X117.38400 Y129.37300 Z79.40000 F20000.00000
G0 X117.38400 Y129.37300 Z79.20000 F20000.00000
; Layers: 627
G0 X117.38400 Y129.37300 Z79.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.48900 Y182.25301 Z79.20000 E1.74529 F2400.00000
G1 X97.94500 Y181.93900 Z79.20000 E0.61204 F2400.00000
G1 X98.84000 Y129.05901 Z79.20000 E1.74529 F2400.00000
G1 X104.00900 Y129.14700 Z79.20000 E0.17060 F2400.00000
G1 X117.38400 Y129.37300 Z79.20000 E0.44144 F2400.00000
G1 X116.61227 Y130.11907 Z79.20000 E0.03542 F2400.00000
G1 X115.74295 Y181.48126 Z79.20000 E1.69520 F2400.00000
G1 X98.71674 Y181.19295 Z79.20000 E0.56195 F2400.00000
G1 X99.58604 Y129.83082 Z79.20000 E1.69519 F2400.00000
G1 X103.99613 Y129.90589 Z79.20000 E0.14555 F2400.00000
G1 X116.61227 Y130.11907 Z79.20000 E0.41639 F2400.00000
G1 X116.99813 Y129.74604 Z79.20000 E0.01771 F2400.00000
G1 X116.11598 Y181.86714 Z79.20000 E1.72024 F2400.00000
G1 X98.33087 Y181.56597 Z79.20000 E0.58699 F2400.00000
G1 X99.21302 Y129.44491 Z79.20000 E1.72024 F2400.00000
G1 X104.00257 Y129.52645 Z79.20000 E0.15808 F2400.00000
G1 X116.99813 Y129.74604 Z79.20000 E0.42891 F2400.00000
G1 X117.38400 Y129.37300 Z79.20000 E0.01771 F2400.00000
G1 X117.28200 Y129.37100 Z79.20000 E0.00330 F2400.00000
; Layers: 628
G0 X117.28200 Y129.37100 Z79.40000 F2400.00000
G1 X116.38700 Y182.25101 Z79.40000 E1.74529 F2400.00000
G1 X97.84000 Y181.93700 Z79.40000 E0.61214 F2400.00000
G1 X98.73500 Y129.05701 Z79.40000 E1.74529 F2400.00000
G1 X104.02800 Y129.14700 Z79.40000 E0.17469 F2400.00000
G1 X117.28200 Y129.37100 Z79.40000 E0.43744 F2400.00000
G1 X116.51026 Y130.11707 Z79.40000 E0.03542 F2400.00000
G1 X115.64095 Y181.47927 Z79.40000 E1.69520 F2400.00000
G1 X98.61173 Y181.19095 Z79.40000 E0.56204 F2400.00000
G1 X99.48105 Y129.82880 Z79.40000 E1.69519 F2400.00000
G1 X104.01514 Y129.90589 Z79.40000 E0.14965 F2400.00000
G1 X116.51026 Y130.11707 Z79.40000 E0.41240 F2400.00000
G1 X116.89613 Y129.74404 Z79.40000 E0.01771 F2400.00000
G1 X116.01398 Y181.86514 Z79.40000 E1.72024 F2400.00000
G1 X98.22586 Y181.56398 Z79.40000 E0.58709 F2400.00000
G1 X99.10802 Y129.44290 Z79.40000 E1.72024 F2400.00000
G1 X104.02157 Y129.52645 Z79.40000 E0.16217 F2400.00000
G1 X116.89613 Y129.74404 Z79.40000 E0.42492 F2400.00000
G1 X117.28200 Y129.37100 Z79.40000 E0.01771 F2400.00000
G1 X117.23615 Y132.08006 Z79.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 629
G0 X117.28200 Y129.37100 Z79.80000 F20000.00000
G0 X141.92999 Y129.78799 Z79.80000 F20000.00000
G0 X141.92999 Y129.78799 Z79.60000 F20000.00000
G0 X141.92999 Y129.78799 Z79.40000 F20000.00000
; Layers: 630
G0 X141.92999 Y129.78799 Z79.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.18700 Y129.92799 Z79.40000 E0.27252 F2400.00000
G1 X158.52000 Y130.06900 Z79.40000 E0.27503 F2400.00000
G1 X157.62500 Y182.94901 Z79.40000 E1.74529 F2400.00000
G1 X141.03500 Y182.66800 Z79.40000 E0.54755 F2400.00000
G1 X141.92999 Y129.78799 Z79.40000 E1.74529 F2400.00000
G1 X142.67604 Y130.55975 Z79.40000 E0.03542 F2400.00000
G1 X150.17414 Y130.68688 Z79.40000 E0.24747 F2400.00000
G1 X157.74827 Y130.81505 Z79.40000 E0.24998 F2400.00000
G1 X156.87895 Y182.17726 Z79.40000 E1.69520 F2400.00000
G1 X141.80674 Y181.92196 Z79.40000 E0.49745 F2400.00000
G1 X142.67604 Y130.55975 Z79.40000 E1.69520 F2400.00000
G1 X142.30302 Y130.17387 Z79.40000 E0.01771 F2400.00000
G1 X150.18057 Y130.30744 Z79.40000 E0.26000 F2400.00000
G1 X158.13414 Y130.44203 Z79.40000 E0.26251 F2400.00000
G1 X157.25198 Y182.56313 Z79.40000 E1.72024 F2400.00000
G1 X141.42087 Y182.29498 Z79.40000 E0.52250 F2400.00000
G1 X142.30302 Y130.17387 Z79.40000 E1.72024 F2400.00000
G1 X141.92999 Y129.78799 Z79.40000 E0.01771 F2400.00000
G1 X142.03200 Y129.78999 Z79.40000 E0.00330 F2400.00000
; Layers: 631
G0 X142.03200 Y129.78999 Z79.60000 F2400.00000
G1 X150.21300 Y129.92900 Z79.60000 E0.27001 F2400.00000
G1 X158.62399 Y130.07100 Z79.60000 E0.27760 F2400.00000
G1 X157.72900 Y182.95000 Z79.60000 E1.74526 F2400.00000
G1 X141.13699 Y182.67000 Z79.60000 E0.54761 F2400.00000
G1 X142.03200 Y129.78999 Z79.60000 E1.74529 F2400.00000
G1 X142.77804 Y130.56178 Z79.60000 E0.03542 F2400.00000
G1 X150.20014 Y130.68789 Z79.60000 E0.24496 F2400.00000
G1 X157.85226 Y130.81708 Z79.60000 E0.25256 F2400.00000
G1 X156.98296 Y182.17830 Z79.60000 E1.69516 F2400.00000
G1 X141.90873 Y181.92391 Z79.60000 E0.49752 F2400.00000
G1 X142.77804 Y130.56178 Z79.60000 E1.69519 F2400.00000
G1 X142.40502 Y130.17589 Z79.60000 E0.01771 F2400.00000
G1 X150.20657 Y130.30845 Z79.60000 E0.25749 F2400.00000
G1 X158.23812 Y130.44404 Z79.60000 E0.26508 F2400.00000
G1 X157.35598 Y182.56415 Z79.60000 E1.72021 F2400.00000
G1 X141.52286 Y182.29696 Z79.60000 E0.52257 F2400.00000
G1 X142.40502 Y130.17589 Z79.60000 E1.72024 F2400.00000
G1 X142.03200 Y129.78999 Z79.60000 E0.01771 F2400.00000
G1 X144.74105 Y129.83602 Z79.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 632
G0 X142.03200 Y129.78999 Z80.00000 F20000.00000
G0 X117.18000 Y129.37000 Z80.00000 F20000.00000
G0 X117.18000 Y129.37000 Z79.80000 F20000.00000
G0 X117.18000 Y129.37000 Z79.60000 F20000.00000
; Layers: 633
G0 X117.18000 Y129.37000 Z79.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.28500 Y182.24899 Z79.60000 E1.74526 F2400.00000
G1 X97.73400 Y181.93500 Z79.60000 E0.61227 F2400.00000
G1 X98.62900 Y129.05600 Z79.60000 E1.74526 F2400.00000
G1 X104.04600 Y129.14700 Z79.60000 E0.17879 F2400.00000
G1 X117.18000 Y129.37000 Z79.60000 E0.43348 F2400.00000
G1 X116.40827 Y130.11600 Z79.60000 E0.03542 F2400.00000
G1 X115.53896 Y181.47726 Z79.60000 E1.69516 F2400.00000
G1 X98.50574 Y181.18895 Z79.60000 E0.56218 F2400.00000
G1 X99.37505 Y129.82764 Z79.60000 E1.69517 F2400.00000
G1 X104.03318 Y129.90589 Z79.60000 E0.15374 F2400.00000
G1 X116.40827 Y130.11600 Z79.60000 E0.40844 F2400.00000
G1 X116.79413 Y129.74300 Z79.60000 E0.01771 F2400.00000
G1 X115.91198 Y181.86312 Z79.60000 E1.72021 F2400.00000
G1 X98.11987 Y181.56197 Z79.60000 E0.58722 F2400.00000
G1 X99.00202 Y129.44182 Z79.60000 E1.72021 F2400.00000
G1 X104.03959 Y129.52645 Z79.60000 E0.16626 F2400.00000
G1 X116.79413 Y129.74300 Z79.60000 E0.42096 F2400.00000
G1 X117.18000 Y129.37000 Z79.60000 E0.01771 F2400.00000
G1 X117.07800 Y129.36800 Z79.60000 E0.00330 F2400.00000
; Layers: 634
G0 X117.07800 Y129.36800 Z79.80000 F2400.00000
G1 X116.18300 Y182.24699 Z79.80000 E1.74526 F2400.00000
G1 X97.62800 Y181.93300 Z79.80000 E0.61240 F2400.00000
G1 X98.52300 Y129.05400 Z79.80000 E1.74526 F2400.00000
G1 X104.06500 Y129.14799 Z79.80000 E0.18291 F2400.00000
G1 X117.07800 Y129.36800 Z79.80000 E0.42949 F2400.00000
G1 X116.30627 Y130.11406 Z79.80000 E0.03542 F2400.00000
G1 X115.43695 Y181.47526 Z79.80000 E1.69516 F2400.00000
G1 X98.39973 Y181.18695 Z79.80000 E0.56231 F2400.00000
G1 X99.26905 Y129.82576 Z79.80000 E1.69516 F2400.00000
G1 X104.05215 Y129.90689 Z79.80000 E0.15787 F2400.00000
G1 X116.30627 Y130.11406 Z79.80000 E0.40444 F2400.00000
G1 X116.69213 Y129.74103 Z79.80000 E0.01771 F2400.00000
G1 X115.80998 Y181.86113 Z79.80000 E1.72021 F2400.00000
G1 X98.01387 Y181.55997 Z79.80000 E0.58736 F2400.00000
G1 X98.89603 Y129.43988 Z79.80000 E1.72021 F2400.00000
G1 X104.05858 Y129.52744 Z79.80000 E0.17039 F2400.00000
G1 X116.69213 Y129.74103 Z79.80000 E0.41697 F2400.00000
G1 X117.07800 Y129.36800 Z79.80000 E0.01771 F2400.00000
G1 X117.03215 Y132.07706 Z79.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 635
G0 X117.07800 Y129.36800 Z80.20000 F20000.00000
G0 X142.13400 Y129.79201 Z80.20000 F20000.00000
G0 X142.13400 Y129.79201 Z80.00000 F20000.00000
G0 X142.13400 Y129.79201 Z79.80000 F20000.00000
; Layers: 636
G0 X142.13400 Y129.79201 Z79.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.23801 Y129.92900 Z79.80000 E0.26747 F2400.00000
G1 X158.72900 Y130.07300 Z79.80000 E0.28024 F2400.00000
G1 X157.83400 Y182.95200 Z79.80000 E1.74526 F2400.00000
G1 X141.23900 Y182.67101 Z79.80000 E0.54771 F2400.00000
G1 X142.13400 Y129.79201 Z79.80000 E1.74526 F2400.00000
G1 X142.88005 Y130.56373 Z79.80000 E0.03542 F2400.00000
G1 X150.22516 Y130.68789 Z79.80000 E0.24242 F2400.00000
G1 X157.95727 Y130.81902 Z79.80000 E0.25520 F2400.00000
G1 X157.08795 Y182.18025 Z79.80000 E1.69516 F2400.00000
G1 X142.01073 Y181.92496 Z79.80000 E0.49762 F2400.00000
G1 X142.88005 Y130.56373 Z79.80000 E1.69516 F2400.00000
G1 X142.50703 Y130.17787 Z79.80000 E0.01771 F2400.00000
G1 X150.23158 Y130.30845 Z79.80000 E0.25495 F2400.00000
G1 X158.34314 Y130.44601 Z79.80000 E0.26772 F2400.00000
G1 X157.46098 Y182.56613 Z79.80000 E1.72021 F2400.00000
G1 X141.62487 Y182.29798 Z79.80000 E0.52267 F2400.00000
G1 X142.50703 Y130.17787 Z79.80000 E1.72021 F2400.00000
G1 X142.13400 Y129.79201 Z79.80000 E0.01771 F2400.00000
G1 X142.23599 Y129.79401 Z79.80000 E0.00330 F2400.00000
; Layers: 637
G0 X142.23599 Y129.79401 Z80.00000 F2400.00000
G1 X150.26401 Y129.92900 Z80.00000 E0.26496 F2400.00000
G1 X158.83299 Y130.07401 Z80.00000 E0.28282 F2400.00000
G1 X157.93800 Y182.95399 Z80.00000 E1.74529 F2400.00000
G1 X141.34100 Y182.67300 Z80.00000 E0.54778 F2400.00000
G1 X142.23599 Y129.79401 Z80.00000 E1.74526 F2400.00000
G1 X142.98204 Y130.56566 Z80.00000 E0.03542 F2400.00000
G1 X150.25121 Y130.68789 Z80.00000 E0.23992 F2400.00000
G1 X158.06126 Y130.82005 Z80.00000 E0.25777 F2400.00000
G1 X157.19196 Y182.18226 Z80.00000 E1.69520 F2400.00000
G1 X142.11274 Y181.92696 Z80.00000 E0.49769 F2400.00000
G1 X142.98204 Y130.56566 Z80.00000 E1.69517 F2400.00000
G1 X142.60902 Y130.17983 Z80.00000 E0.01771 F2400.00000
G1 X150.25761 Y130.30845 Z80.00000 E0.25244 F2400.00000
G1 X158.44712 Y130.44703 Z80.00000 E0.27029 F2400.00000
G1 X157.56498 Y182.56813 Z80.00000 E1.72024 F2400.00000
G1 X141.72687 Y182.29998 Z80.00000 E0.52273 F2400.00000
G1 X142.60902 Y130.17983 Z80.00000 E1.72021 F2400.00000
G1 X142.23599 Y129.79401 Z80.00000 E0.01771 F2400.00000
G1 X144.94506 Y129.83956 Z80.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 638
G0 X142.23599 Y129.79401 Z80.40000 F20000.00000
G0 X116.97500 Y129.36600 Z80.40000 F20000.00000
G0 X116.97500 Y129.36600 Z80.20000 F20000.00000
G0 X116.97500 Y129.36600 Z80.00000 F20000.00000
; Layers: 639
G0 X116.97500 Y129.36600 Z80.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.08100 Y182.24600 Z80.00000 E1.74529 F2400.00000
G1 X97.52200 Y181.93201 Z80.00000 E0.61253 F2400.00000
G1 X98.41700 Y129.05200 Z80.00000 E1.74529 F2400.00000
G1 X104.08400 Y129.14799 Z80.00000 E0.18704 F2400.00000
G1 X116.97500 Y129.36600 Z80.00000 E0.42546 F2400.00000
G1 X116.20328 Y130.11206 Z80.00000 E0.03542 F2400.00000
G1 X115.33494 Y181.47427 Z80.00000 E1.69520 F2400.00000
G1 X98.29374 Y181.18596 Z80.00000 E0.56244 F2400.00000
G1 X99.16305 Y129.82375 Z80.00000 E1.69520 F2400.00000
G1 X104.07116 Y129.90689 Z80.00000 E0.16199 F2400.00000
G1 X116.20328 Y130.11206 Z80.00000 E0.40042 F2400.00000
G1 X116.58914 Y129.73903 Z80.00000 E0.01771 F2400.00000
G1 X115.70797 Y181.86014 Z80.00000 E1.72024 F2400.00000
G1 X97.90787 Y181.55898 Z80.00000 E0.58749 F2400.00000
G1 X98.79002 Y129.43788 Z80.00000 E1.72024 F2400.00000
G1 X104.07758 Y129.52744 Z80.00000 E0.17451 F2400.00000
G1 X116.58914 Y129.73903 Z80.00000 E0.41294 F2400.00000
G1 X116.97500 Y129.36600 Z80.00000 E0.01771 F2400.00000
G1 X116.87300 Y129.36400 Z80.00000 E0.00330 F2400.00000
; Layers: 640
G0 X116.87300 Y129.36400 Z80.20000 F2400.00000
G1 X115.97800 Y182.24400 Z80.20000 E1.74529 F2400.00000
G1 X97.41600 Y181.92999 Z80.20000 E0.61263 F2400.00000
G1 X98.31100 Y129.05000 Z80.20000 E1.74529 F2400.00000
G1 X104.10300 Y129.14799 Z80.20000 E0.19116 F2400.00000
G1 X116.87300 Y129.36400 Z80.20000 E0.42147 F2400.00000
G1 X116.10127 Y130.11005 Z80.20000 E0.03542 F2400.00000
G1 X115.23195 Y181.47227 Z80.20000 E1.69520 F2400.00000
G1 X98.18774 Y181.18394 Z80.20000 E0.56254 F2400.00000
G1 X99.05704 Y129.82173 Z80.20000 E1.69520 F2400.00000
G1 X104.09016 Y129.90689 Z80.20000 E0.16612 F2400.00000
G1 X116.10127 Y130.11005 Z80.20000 E0.39642 F2400.00000
G1 X116.48713 Y129.73703 Z80.20000 E0.01771 F2400.00000
G1 X115.60497 Y181.85814 Z80.20000 E1.72024 F2400.00000
G1 X97.80187 Y181.55697 Z80.20000 E0.58759 F2400.00000
G1 X98.68402 Y129.43587 Z80.20000 E1.72024 F2400.00000
G1 X104.09658 Y129.52744 Z80.20000 E0.17864 F2400.00000
G1 X116.48713 Y129.73703 Z80.20000 E0.40895 F2400.00000
G1 X116.87300 Y129.36400 Z80.20000 E0.01771 F2400.00000
G1 X116.82715 Y132.07306 Z80.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 641
G0 X116.87300 Y129.36400 Z80.60000 F20000.00000
G0 X142.33701 Y129.79500 Z80.60000 F20000.00000
G0 X142.33701 Y129.79500 Z80.40000 F20000.00000
G0 X142.33701 Y129.79500 Z80.20000 F20000.00000
; Layers: 642
G0 X142.33701 Y129.79500 Z80.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.28999 Y129.92999 Z80.20000 E0.26249 F2400.00000
G1 X158.93800 Y130.07600 Z80.20000 E0.28543 F2400.00000
G1 X158.04300 Y182.95599 Z80.20000 E1.74529 F2400.00000
G1 X141.44299 Y182.67500 Z80.20000 E0.54788 F2400.00000
G1 X142.33701 Y129.79500 Z80.20000 E1.74529 F2400.00000
G1 X143.08307 Y130.56677 Z80.20000 E0.03542 F2400.00000
G1 X150.27715 Y130.68888 Z80.20000 E0.23744 F2400.00000
G1 X158.16627 Y130.82208 Z80.20000 E0.26038 F2400.00000
G1 X157.29695 Y182.18426 Z80.20000 E1.69519 F2400.00000
G1 X142.21471 Y181.92896 Z80.20000 E0.49779 F2400.00000
G1 X143.08307 Y130.56677 Z80.20000 E1.69519 F2400.00000
G1 X142.71004 Y130.18088 Z80.20000 E0.01771 F2400.00000
G1 X150.28357 Y130.30944 Z80.20000 E0.24996 F2400.00000
G1 X158.55214 Y130.44904 Z80.20000 E0.27290 F2400.00000
G1 X157.66998 Y182.57013 Z80.20000 E1.72024 F2400.00000
G1 X141.82885 Y182.30198 Z80.20000 E0.52283 F2400.00000
G1 X142.71004 Y130.18088 Z80.20000 E1.72024 F2400.00000
G1 X142.33701 Y129.79500 Z80.20000 E0.01771 F2400.00000
G1 X142.43900 Y129.79700 Z80.20000 E0.00330 F2400.00000
; Layers: 643
G0 X142.43900 Y129.79700 Z80.40000 F2400.00000
G1 X150.31599 Y129.92999 Z80.40000 E0.25998 F2400.00000
G1 X159.04300 Y130.07800 Z80.40000 E0.28803 F2400.00000
G1 X158.14799 Y182.95799 Z80.40000 E1.74529 F2400.00000
G1 X141.54401 Y182.67700 Z80.40000 E0.54801 F2400.00000
G1 X142.43900 Y129.79700 Z80.40000 E1.74529 F2400.00000
G1 X143.18504 Y130.56870 Z80.40000 E0.03542 F2400.00000
G1 X150.30315 Y130.68888 Z80.40000 E0.23493 F2400.00000
G1 X158.27126 Y130.82402 Z80.40000 E0.26299 F2400.00000
G1 X157.40195 Y182.18626 Z80.40000 E1.69520 F2400.00000
G1 X142.31574 Y181.93095 Z80.40000 E0.49792 F2400.00000
G1 X143.18504 Y130.56870 Z80.40000 E1.69520 F2400.00000
G1 X142.81202 Y130.18285 Z80.40000 E0.01771 F2400.00000
G1 X150.30957 Y130.30944 Z80.40000 E0.24745 F2400.00000
G1 X158.65713 Y130.45101 Z80.40000 E0.27551 F2400.00000
G1 X157.77497 Y182.57213 Z80.40000 E1.72024 F2400.00000
G1 X141.92987 Y182.30398 Z80.40000 E0.52296 F2400.00000
G1 X142.81202 Y130.18285 Z80.40000 E1.72024 F2400.00000
G1 X142.43900 Y129.79700 Z80.40000 E0.01771 F2400.00000
G1 X145.14806 Y129.84274 Z80.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 644
G0 X142.43900 Y129.79700 Z80.80000 F20000.00000
G0 X116.77100 Y129.36301 Z80.80000 F20000.00000
G0 X116.77100 Y129.36301 Z80.60000 F20000.00000
G0 X116.77100 Y129.36301 Z80.40000 F20000.00000
; Layers: 645
G0 X116.77100 Y129.36301 Z80.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.87600 Y182.24200 Z80.40000 E1.74526 F2400.00000
G1 X97.31000 Y181.92799 Z80.40000 E0.61277 F2400.00000
G1 X98.20500 Y129.04800 Z80.40000 E1.74529 F2400.00000
G1 X104.12200 Y129.14900 Z80.40000 E0.19529 F2400.00000
G1 X116.77100 Y129.36301 Z80.40000 E0.41748 F2400.00000
G1 X115.99927 Y130.10906 Z80.40000 E0.03542 F2400.00000
G1 X115.12995 Y181.47028 Z80.40000 E1.69516 F2400.00000
G1 X98.08173 Y181.18194 Z80.40000 E0.56267 F2400.00000
G1 X98.95105 Y129.81985 Z80.40000 E1.69519 F2400.00000
G1 X104.10911 Y129.90789 Z80.40000 E0.17024 F2400.00000
G1 X115.99927 Y130.10906 Z80.40000 E0.39243 F2400.00000
G1 X116.38514 Y129.73603 Z80.40000 E0.01771 F2400.00000
G1 X115.50298 Y181.85614 Z80.40000 E1.72021 F2400.00000
G1 X97.69587 Y181.55497 Z80.40000 E0.58772 F2400.00000
G1 X98.57802 Y129.43393 Z80.40000 E1.72024 F2400.00000
G1 X104.11555 Y129.52845 Z80.40000 E0.18277 F2400.00000
G1 X116.38514 Y129.73603 Z80.40000 E0.40495 F2400.00000
G1 X116.77100 Y129.36301 Z80.40000 E0.01771 F2400.00000
G1 X116.66900 Y129.36099 Z80.40000 E0.00330 F2400.00000
; Layers: 646
G0 X116.66900 Y129.36099 Z80.60000 F2400.00000
G1 X115.77400 Y182.24001 Z80.60000 E1.74526 F2400.00000
G1 X97.20500 Y181.92599 Z80.60000 E0.61286 F2400.00000
G1 X98.10000 Y129.04700 Z80.60000 E1.74526 F2400.00000
G1 X104.14100 Y129.14900 Z80.60000 E0.19938 F2400.00000
G1 X116.66900 Y129.36099 Z80.60000 E0.41348 F2400.00000
G1 X115.89726 Y130.10704 Z80.60000 E0.03542 F2400.00000
G1 X115.02796 Y181.46828 Z80.60000 E1.69516 F2400.00000
G1 X97.97674 Y181.17994 Z80.60000 E0.56277 F2400.00000
G1 X98.84605 Y129.81870 Z80.60000 E1.69516 F2400.00000
G1 X104.12817 Y129.90789 Z80.60000 E0.17433 F2400.00000
G1 X115.89726 Y130.10704 Z80.60000 E0.38844 F2400.00000
G1 X116.28313 Y129.73402 Z80.60000 E0.01771 F2400.00000
G1 X115.40098 Y181.85414 Z80.60000 E1.72021 F2400.00000
G1 X97.59087 Y181.55297 Z80.60000 E0.58782 F2400.00000
G1 X98.47302 Y129.43285 Z80.60000 E1.72021 F2400.00000
G1 X104.13458 Y129.52845 Z80.60000 E0.18686 F2400.00000
G1 X116.28313 Y129.73402 Z80.60000 E0.40096 F2400.00000
G1 X116.66900 Y129.36099 Z80.60000 E0.01771 F2400.00000
G1 X116.62315 Y132.07005 Z80.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 647
G0 X116.66900 Y129.36099 Z81.00000 F20000.00000
G0 X142.54100 Y129.79900 Z81.00000 F20000.00000
G0 X142.54100 Y129.79900 Z80.80000 F20000.00000
G0 X142.54100 Y129.79900 Z80.60000 F20000.00000
; Layers: 648
G0 X142.54100 Y129.79900 Z80.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.34200 Y129.93100 Z80.60000 E0.25747 F2400.00000
G1 X159.14700 Y130.08000 Z80.60000 E0.29061 F2400.00000
G1 X158.25200 Y182.95900 Z80.60000 E1.74526 F2400.00000
G1 X141.64600 Y182.67799 Z80.60000 E0.54808 F2400.00000
G1 X142.54100 Y129.79900 Z80.60000 E1.74526 F2400.00000
G1 X143.28705 Y130.57073 Z80.60000 E0.03542 F2400.00000
G1 X150.32915 Y130.68989 Z80.60000 E0.23242 F2400.00000
G1 X158.37527 Y130.82605 Z80.60000 E0.26556 F2400.00000
G1 X157.50595 Y182.18727 Z80.60000 E1.69516 F2400.00000
G1 X142.41773 Y181.93194 Z80.60000 E0.49798 F2400.00000
G1 X143.28705 Y130.57073 Z80.60000 E1.69516 F2400.00000
G1 X142.91402 Y130.18486 Z80.60000 E0.01771 F2400.00000
G1 X150.33557 Y130.31045 Z80.60000 E0.24495 F2400.00000
G1 X158.76114 Y130.45303 Z80.60000 E0.27808 F2400.00000
G1 X157.87898 Y182.57313 Z80.60000 E1.72021 F2400.00000
G1 X142.03186 Y182.30497 Z80.60000 E0.52303 F2400.00000
G1 X142.91402 Y130.18486 Z80.60000 E1.72021 F2400.00000
G1 X142.54100 Y129.79900 Z80.60000 E0.01771 F2400.00000
G1 X142.64301 Y129.80000 Z80.60000 E0.00330 F2400.00000
; Layers: 649
G0 X142.64301 Y129.80000 Z80.80000 F2400.00000
G1 X150.36800 Y129.93100 Z80.80000 E0.25496 F2400.00000
G1 X159.25200 Y130.08200 Z80.80000 E0.29321 F2400.00000
G1 X158.35699 Y182.96100 Z80.80000 E1.74526 F2400.00000
G1 X141.74800 Y182.67999 Z80.80000 E0.54818 F2400.00000
G1 X142.64301 Y129.80000 Z80.80000 E1.74529 F2400.00000
G1 X143.38905 Y130.57176 Z80.80000 E0.03542 F2400.00000
G1 X150.35511 Y130.68989 Z80.80000 E0.22991 F2400.00000
G1 X158.48026 Y130.82799 Z80.80000 E0.26817 F2400.00000
G1 X157.61095 Y182.18927 Z80.80000 E1.69516 F2400.00000
G1 X142.51974 Y181.93394 Z80.80000 E0.49808 F2400.00000
G1 X143.38905 Y130.57176 Z80.80000 E1.69519 F2400.00000
G1 X143.01603 Y130.18588 Z80.80000 E0.01771 F2400.00000
G1 X150.36155 Y130.31045 Z80.80000 E0.24244 F2400.00000
G1 X158.86613 Y130.45500 Z80.80000 E0.28069 F2400.00000
G1 X157.98397 Y182.57513 Z80.80000 E1.72021 F2400.00000
G1 X142.13387 Y182.30697 Z80.80000 E0.52313 F2400.00000
G1 X143.01603 Y130.18588 Z80.80000 E1.72024 F2400.00000
G1 X142.64301 Y129.80000 Z80.80000 E0.01771 F2400.00000
G1 X145.35206 Y129.84594 Z80.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 650
G0 X142.64301 Y129.80000 Z81.20000 F20000.00000
G0 X116.56700 Y129.35899 Z81.20000 F20000.00000
G0 X116.56700 Y129.35899 Z81.00000 F20000.00000
G0 X116.56700 Y129.35899 Z80.80000 F20000.00000
; Layers: 651
G0 X116.56700 Y129.35899 Z80.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.67200 Y182.23900 Z80.80000 E1.74529 F2400.00000
G1 X97.09900 Y181.92400 Z80.80000 E0.61300 F2400.00000
G1 X97.99400 Y129.04500 Z80.80000 E1.74526 F2400.00000
G1 X104.16000 Y129.14900 Z80.80000 E0.20351 F2400.00000
G1 X116.56700 Y129.35899 Z80.80000 E0.40949 F2400.00000
G1 X115.79527 Y130.10504 Z80.80000 E0.03542 F2400.00000
G1 X114.92595 Y181.46724 Z80.80000 E1.69520 F2400.00000
G1 X97.87073 Y181.17798 Z80.80000 E0.56290 F2400.00000
G1 X98.74005 Y129.81669 Z80.80000 E1.69517 F2400.00000
G1 X104.14718 Y129.90789 Z80.80000 E0.17846 F2400.00000
G1 X115.79527 Y130.10504 Z80.80000 E0.38444 F2400.00000
G1 X116.18113 Y129.73202 Z80.80000 E0.01771 F2400.00000
G1 X115.29897 Y181.85312 Z80.80000 E1.72024 F2400.00000
G1 X97.48487 Y181.55099 Z80.80000 E0.58795 F2400.00000
G1 X98.36703 Y129.43084 Z80.80000 E1.72021 F2400.00000
G1 X104.15359 Y129.52845 Z80.80000 E0.19098 F2400.00000
G1 X116.18113 Y129.73202 Z80.80000 E0.39697 F2400.00000
G1 X116.56700 Y129.35899 Z80.80000 E0.01771 F2400.00000
G1 X116.46500 Y129.35699 Z80.80000 E0.00330 F2400.00000
; Layers: 652
G0 X116.46500 Y129.35699 Z81.00000 F2400.00000
G1 X115.57000 Y182.23700 Z81.00000 E1.74529 F2400.00000
G1 X96.99300 Y181.92300 Z81.00000 E0.61313 F2400.00000
G1 X97.88800 Y129.04300 Z81.00000 E1.74529 F2400.00000
G1 X104.17900 Y129.14900 Z81.00000 E0.20763 F2400.00000
G1 X116.46500 Y129.35699 Z81.00000 E0.40550 F2400.00000
G1 X115.69326 Y130.10304 Z81.00000 E0.03542 F2400.00000
G1 X114.82395 Y181.46528 Z81.00000 E1.69520 F2400.00000
G1 X97.76473 Y181.17694 Z81.00000 E0.56303 F2400.00000
G1 X98.63405 Y129.81468 Z81.00000 E1.69520 F2400.00000
G1 X104.16618 Y129.90789 Z81.00000 E0.18259 F2400.00000
G1 X115.69326 Y130.10304 Z81.00000 E0.38045 F2400.00000
G1 X116.07913 Y129.73002 Z81.00000 E0.01771 F2400.00000
G1 X115.19698 Y181.85114 Z81.00000 E1.72024 F2400.00000
G1 X97.37886 Y181.54997 Z81.00000 E0.58808 F2400.00000
G1 X98.26102 Y129.42884 Z81.00000 E1.72024 F2400.00000
G1 X104.17259 Y129.52845 Z81.00000 E0.19511 F2400.00000
G1 X116.07913 Y129.73002 Z81.00000 E0.39297 F2400.00000
G1 X116.46500 Y129.35699 Z81.00000 E0.01771 F2400.00000
G1 X116.41915 Y132.06605 Z81.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 653
G0 X116.46500 Y129.35699 Z81.40000 F20000.00000
G0 X142.74500 Y129.80200 Z81.40000 F20000.00000
G0 X142.74500 Y129.80200 Z81.20000 F20000.00000
G0 X142.74500 Y129.80200 Z81.00000 F20000.00000
; Layers: 654
G0 X142.74500 Y129.80200 Z81.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.39400 Y129.93201 Z81.00000 E0.25245 F2400.00000
G1 X159.35600 Y130.08299 Z81.00000 E0.29579 F2400.00000
G1 X158.46201 Y182.96300 Z81.00000 E1.74529 F2400.00000
G1 X141.85001 Y182.68201 Z81.00000 E0.54827 F2400.00000
G1 X142.74500 Y129.80200 Z81.00000 E1.74529 F2400.00000
G1 X143.49104 Y130.57379 Z81.00000 E0.03542 F2400.00000
G1 X150.38116 Y130.69090 Z81.00000 E0.22741 F2400.00000
G1 X158.58428 Y130.82910 Z81.00000 E0.27074 F2400.00000
G1 X157.71594 Y182.19127 Z81.00000 E1.69519 F2400.00000
G1 X142.62174 Y181.93595 Z81.00000 E0.49818 F2400.00000
G1 X143.49104 Y130.57379 Z81.00000 E1.69519 F2400.00000
G1 X143.11802 Y130.18790 Z81.00000 E0.01771 F2400.00000
G1 X150.38758 Y130.31145 Z81.00000 E0.23993 F2400.00000
G1 X158.97014 Y130.45605 Z81.00000 E0.28326 F2400.00000
G1 X158.08897 Y182.57713 Z81.00000 E1.72024 F2400.00000
G1 X142.23587 Y182.30898 Z81.00000 E0.52323 F2400.00000
G1 X143.11802 Y130.18790 Z81.00000 E1.72024 F2400.00000
G1 X142.74500 Y129.80200 Z81.00000 E0.01771 F2400.00000
G1 X142.84599 Y129.80400 Z81.00000 E0.00327 F2400.00000
; Layers: 655
G0 X142.84599 Y129.80400 Z81.20000 F2400.00000
G1 X150.41901 Y129.93201 Z81.20000 E0.24995 F2400.00000
G1 X159.46100 Y130.08501 Z81.20000 E0.29843 F2400.00000
G1 X158.56599 Y182.96500 Z81.20000 E1.74529 F2400.00000
G1 X141.95100 Y182.68300 Z81.20000 E0.54837 F2400.00000
G1 X142.84599 Y129.80400 Z81.20000 E1.74526 F2400.00000
G1 X143.59204 Y130.57572 Z81.20000 E0.03542 F2400.00000
G1 X150.40617 Y130.69090 Z81.20000 E0.22490 F2400.00000
G1 X158.68926 Y130.83106 Z81.20000 E0.27338 F2400.00000
G1 X157.81995 Y182.19322 Z81.20000 E1.69519 F2400.00000
G1 X142.72274 Y181.93699 Z81.20000 E0.49828 F2400.00000
G1 X143.59204 Y130.57572 Z81.20000 E1.69516 F2400.00000
G1 X143.21902 Y130.18986 Z81.20000 E0.01771 F2400.00000
G1 X150.41259 Y130.31145 Z81.20000 E0.23742 F2400.00000
G1 X159.07513 Y130.45803 Z81.20000 E0.28590 F2400.00000
G1 X158.19297 Y182.57911 Z81.20000 E1.72024 F2400.00000
G1 X142.33687 Y182.30999 Z81.20000 E0.52333 F2400.00000
G1 X143.21902 Y130.18986 Z81.20000 E1.72021 F2400.00000
G1 X142.84599 Y129.80400 Z81.20000 E0.01771 F2400.00000
G1 X145.55505 Y129.84979 Z81.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 656
G0 X142.84599 Y129.80400 Z81.60000 F20000.00000
G0 X116.36300 Y129.35600 Z81.60000 F20000.00000
G0 X116.36300 Y129.35600 Z81.40000 F20000.00000
G0 X116.36300 Y129.35600 Z81.20000 F20000.00000
; Layers: 657
G0 X116.36300 Y129.35600 Z81.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.46800 Y182.23500 Z81.20000 E1.74526 F2400.00000
G1 X96.88700 Y181.92101 Z81.20000 E0.61326 F2400.00000
G1 X97.78200 Y129.04100 Z81.20000 E1.74529 F2400.00000
G1 X104.19700 Y129.14999 Z81.20000 E0.21173 F2400.00000
G1 X116.36300 Y129.35600 Z81.20000 E0.40154 F2400.00000
G1 X115.59126 Y130.10204 Z81.20000 E0.03542 F2400.00000
G1 X114.72196 Y181.46328 Z81.20000 E1.69516 F2400.00000
G1 X97.65874 Y181.17494 Z81.20000 E0.56317 F2400.00000
G1 X98.52804 Y129.81279 Z81.20000 E1.69519 F2400.00000
G1 X104.18413 Y129.90888 Z81.20000 E0.18668 F2400.00000
G1 X115.59126 Y130.10204 Z81.20000 E0.37649 F2400.00000
G1 X115.97713 Y129.72902 Z81.20000 E0.01771 F2400.00000
G1 X115.09498 Y181.84914 Z81.20000 E1.72021 F2400.00000
G1 X97.27287 Y181.54797 Z81.20000 E0.58821 F2400.00000
G1 X98.15502 Y129.42689 Z81.20000 E1.72024 F2400.00000
G1 X104.19056 Y129.52944 Z81.20000 E0.19920 F2400.00000
G1 X115.97713 Y129.72902 Z81.20000 E0.38901 F2400.00000
G1 X116.36300 Y129.35600 Z81.20000 E0.01771 F2400.00000
G1 X116.26100 Y129.35400 Z81.20000 E0.00330 F2400.00000
; Layers: 658
G0 X116.26100 Y129.35400 Z81.40000 F2400.00000
G1 X115.36600 Y182.23399 Z81.40000 E1.74529 F2400.00000
G1 X96.78100 Y181.91901 Z81.40000 E0.61339 F2400.00000
G1 X97.67600 Y129.03900 Z81.40000 E1.74529 F2400.00000
G1 X104.21600 Y129.14999 Z81.40000 E0.21585 F2400.00000
G1 X116.26100 Y129.35400 Z81.40000 E0.39754 F2400.00000
G1 X115.48927 Y130.10004 Z81.40000 E0.03542 F2400.00000
G1 X114.61995 Y181.46224 Z81.40000 E1.69520 F2400.00000
G1 X97.55273 Y181.17298 Z81.40000 E0.56330 F2400.00000
G1 X98.42205 Y129.81077 Z81.40000 E1.69520 F2400.00000
G1 X104.20314 Y129.90888 Z81.40000 E0.19080 F2400.00000
G1 X115.48927 Y130.10004 Z81.40000 E0.37250 F2400.00000
G1 X115.87513 Y129.72702 Z81.40000 E0.01771 F2400.00000
G1 X114.99297 Y181.84812 Z81.40000 E1.72024 F2400.00000
G1 X97.16687 Y181.54599 Z81.40000 E0.58835 F2400.00000
G1 X98.04903 Y129.42489 Z81.40000 E1.72024 F2400.00000
G1 X104.20957 Y129.52944 Z81.40000 E0.20333 F2400.00000
G1 X115.87513 Y129.72702 Z81.40000 E0.38502 F2400.00000
G1 X116.26100 Y129.35400 Z81.40000 E0.01771 F2400.00000
G1 X116.21515 Y132.06306 Z81.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 659
G0 X116.26100 Y129.35400 Z81.80000 F20000.00000
G0 X142.94800 Y129.80600 Z81.80000 F20000.00000
G0 X142.94800 Y129.80600 Z81.60000 F20000.00000
G0 X142.94800 Y129.80600 Z81.40000 F20000.00000
; Layers: 660
G0 X142.94800 Y129.80600 Z81.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.44501 Y129.93201 Z81.40000 E0.24744 F2400.00000
G1 X159.56599 Y130.08701 Z81.40000 E0.30104 F2400.00000
G1 X158.67101 Y182.96600 Z81.40000 E1.74526 F2400.00000
G1 X142.05299 Y182.68500 Z81.40000 E0.54847 F2400.00000
G1 X142.94800 Y129.80600 Z81.40000 E1.74526 F2400.00000
G1 X143.69405 Y130.57765 Z81.40000 E0.03542 F2400.00000
G1 X150.43218 Y130.69090 Z81.40000 E0.22239 F2400.00000
G1 X158.79426 Y130.83300 Z81.40000 E0.27599 F2400.00000
G1 X157.92496 Y182.19428 Z81.40000 E1.69516 F2400.00000
G1 X142.82473 Y181.93894 Z81.40000 E0.49838 F2400.00000
G1 X143.69405 Y130.57765 Z81.40000 E1.69517 F2400.00000
G1 X143.32102 Y130.19182 Z81.40000 E0.01771 F2400.00000
G1 X150.43859 Y130.31145 Z81.40000 E0.23491 F2400.00000
G1 X159.18013 Y130.46000 Z81.40000 E0.28851 F2400.00000
G1 X158.29798 Y182.58014 Z81.40000 E1.72021 F2400.00000
G1 X142.43886 Y182.31197 Z81.40000 E0.52343 F2400.00000
G1 X143.32102 Y130.19182 Z81.40000 E1.72021 F2400.00000
G1 X142.94800 Y129.80600 Z81.40000 E0.01771 F2400.00000
G1 X143.05000 Y129.80701 Z81.40000 E0.00330 F2400.00000
; Layers: 661
G0 X143.05000 Y129.80701 Z81.60000 F2400.00000
G1 X150.47099 Y129.93300 Z81.60000 E0.24493 F2400.00000
G1 X159.67000 Y130.08900 Z81.60000 E0.30361 F2400.00000
G1 X158.77499 Y182.96800 Z81.60000 E1.74526 F2400.00000
G1 X142.15500 Y182.68700 Z81.60000 E0.54854 F2400.00000
G1 X143.05000 Y129.80701 Z81.60000 E1.74529 F2400.00000
G1 X143.79605 Y130.57878 Z81.60000 E0.03542 F2400.00000
G1 X150.45812 Y130.69189 Z81.60000 E0.21988 F2400.00000
G1 X158.89826 Y130.83503 Z81.60000 E0.27856 F2400.00000
G1 X158.02895 Y182.19628 Z81.60000 E1.69516 F2400.00000
G1 X142.92673 Y181.94094 Z81.60000 E0.49844 F2400.00000
G1 X143.79605 Y130.57878 Z81.60000 E1.69519 F2400.00000
G1 X143.42303 Y130.19289 Z81.60000 E0.01771 F2400.00000
G1 X150.46455 Y130.31244 Z81.60000 E0.23240 F2400.00000
G1 X159.28413 Y130.46202 Z81.60000 E0.29109 F2400.00000
G1 X158.40197 Y182.58214 Z81.60000 E1.72021 F2400.00000
G1 X142.54087 Y182.31397 Z81.60000 E0.52349 F2400.00000
G1 X143.42303 Y130.19289 Z81.60000 E1.72024 F2400.00000
G1 X143.05000 Y129.80701 Z81.60000 E0.01771 F2400.00000
G1 X145.75906 Y129.85300 Z81.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 662
G0 X143.05000 Y129.80701 Z82.00000 F20000.00000
G0 X116.15900 Y129.35201 Z82.00000 F20000.00000
G0 X116.15900 Y129.35201 Z81.80000 F20000.00000
G0 X116.15900 Y129.35201 Z81.60000 F20000.00000
; Layers: 663
G0 X116.15900 Y129.35201 Z81.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.26400 Y182.23199 Z81.60000 E1.74529 F2400.00000
G1 X96.67500 Y181.91701 Z81.60000 E0.61352 F2400.00000
G1 X97.57000 Y129.03799 Z81.60000 E1.74526 F2400.00000
G1 X104.23500 Y129.14999 Z81.60000 E0.21998 F2400.00000
G1 X116.15900 Y129.35201 Z81.60000 E0.39355 F2400.00000
G1 X115.38726 Y130.09804 Z81.60000 E0.03542 F2400.00000
G1 X114.51795 Y181.46024 Z81.60000 E1.69520 F2400.00000
G1 X97.44674 Y181.17098 Z81.60000 E0.56343 F2400.00000
G1 X98.31605 Y129.80964 Z81.60000 E1.69517 F2400.00000
G1 X104.22220 Y129.90889 Z81.60000 E0.19493 F2400.00000
G1 X115.38726 Y130.09804 Z81.60000 E0.36850 F2400.00000
G1 X115.77313 Y129.72502 Z81.60000 E0.01771 F2400.00000
G1 X114.89098 Y181.84612 Z81.60000 E1.72024 F2400.00000
G1 X97.06087 Y181.54399 Z81.60000 E0.58848 F2400.00000
G1 X97.94302 Y129.42382 Z81.60000 E1.72021 F2400.00000
G1 X104.22860 Y129.52944 Z81.60000 E0.20745 F2400.00000
G1 X115.77313 Y129.72502 Z81.60000 E0.38102 F2400.00000
G1 X116.15900 Y129.35201 Z81.60000 E0.01771 F2400.00000
G1 X116.05700 Y129.35100 Z81.60000 E0.00330 F2400.00000
; Layers: 664
G0 X116.05700 Y129.35100 Z81.80000 F2400.00000
G1 X115.16200 Y182.23000 Z81.80000 E1.74526 F2400.00000
G1 X96.57000 Y181.91499 Z81.80000 E0.61362 F2400.00000
G1 X97.46500 Y129.03600 Z81.80000 E1.74526 F2400.00000
G1 X104.25400 Y129.15100 Z81.80000 E0.22407 F2400.00000
G1 X116.05700 Y129.35100 Z81.80000 E0.38955 F2400.00000
G1 X115.28526 Y130.09703 Z81.80000 E0.03542 F2400.00000
G1 X114.41596 Y181.45825 Z81.80000 E1.69516 F2400.00000
G1 X97.34174 Y181.16896 Z81.80000 E0.56353 F2400.00000
G1 X98.21104 Y129.80774 Z81.80000 E1.69516 F2400.00000
G1 X104.24114 Y129.90989 Z81.80000 E0.19902 F2400.00000
G1 X115.28526 Y130.09703 Z81.80000 E0.36451 F2400.00000
G1 X115.67113 Y129.72401 Z81.80000 E0.01771 F2400.00000
G1 X114.78898 Y181.84412 Z81.80000 E1.72021 F2400.00000
G1 X96.95587 Y181.54198 Z81.80000 E0.58858 F2400.00000
G1 X97.83802 Y129.42187 Z81.80000 E1.72021 F2400.00000
G1 X104.24757 Y129.53045 Z81.80000 E0.21155 F2400.00000
G1 X115.67113 Y129.72401 Z81.80000 E0.37703 F2400.00000
G1 X116.05700 Y129.35100 Z81.80000 E0.01771 F2400.00000
G1 X116.01115 Y132.06006 Z81.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 665
G0 X116.05700 Y129.35100 Z82.20000 F20000.00000
G0 X143.15199 Y129.80901 Z82.20000 F20000.00000
G0 X143.15199 Y129.80901 Z82.00000 F20000.00000
G0 X143.15199 Y129.80901 Z81.80000 F20000.00000
; Layers: 666
G0 X143.15199 Y129.80901 Z81.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.49699 Y129.93300 Z81.80000 E0.24242 F2400.00000
G1 X159.77499 Y130.09000 Z81.80000 E0.30622 F2400.00000
G1 X158.88000 Y182.97000 Z81.80000 E1.74529 F2400.00000
G1 X142.25700 Y182.68900 Z81.80000 E0.54864 F2400.00000
G1 X143.15199 Y129.80901 Z81.80000 E1.74529 F2400.00000
G1 X143.89804 Y130.58071 Z81.80000 E0.03542 F2400.00000
G1 X150.48417 Y130.69189 Z81.80000 E0.21737 F2400.00000
G1 X159.00326 Y130.83605 Z81.80000 E0.28117 F2400.00000
G1 X158.13396 Y182.19828 Z81.80000 E1.69520 F2400.00000
G1 X143.02874 Y181.94293 Z81.80000 E0.49854 F2400.00000
G1 X143.89804 Y130.58071 Z81.80000 E1.69520 F2400.00000
G1 X143.52502 Y130.19486 Z81.80000 E0.01771 F2400.00000
G1 X150.49058 Y130.31244 Z81.80000 E0.22990 F2400.00000
G1 X159.38913 Y130.46302 Z81.80000 E0.29369 F2400.00000
G1 X158.50698 Y182.58414 Z81.80000 E1.72024 F2400.00000
G1 X142.64287 Y182.31596 Z81.80000 E0.52359 F2400.00000
G1 X143.52502 Y130.19486 Z81.80000 E1.72024 F2400.00000
G1 X143.15199 Y129.80901 Z81.80000 E0.01771 F2400.00000
G1 X143.25301 Y129.81100 Z81.80000 E0.00327 F2400.00000
; Layers: 667
G0 X143.25301 Y129.81100 Z82.00000 F2400.00000
G1 X150.52299 Y129.93401 Z82.00000 E0.23994 F2400.00000
G1 X159.88000 Y130.09200 Z82.00000 E0.30883 F2400.00000
G1 X158.98500 Y182.97200 Z82.00000 E1.74529 F2400.00000
G1 X142.35899 Y182.69000 Z82.00000 E0.54874 F2400.00000
G1 X143.25301 Y129.81100 Z82.00000 E1.74526 F2400.00000
G1 X143.99907 Y130.58274 Z82.00000 E0.03542 F2400.00000
G1 X150.51017 Y130.69290 Z82.00000 E0.21490 F2400.00000
G1 X159.10827 Y130.83807 Z82.00000 E0.28378 F2400.00000
G1 X158.23895 Y182.20024 Z82.00000 E1.69519 F2400.00000
G1 X143.13071 Y181.94398 Z82.00000 E0.49864 F2400.00000
G1 X143.99907 Y130.58274 Z82.00000 E1.69516 F2400.00000
G1 X143.62604 Y130.19687 Z82.00000 E0.01771 F2400.00000
G1 X150.51658 Y130.31345 Z82.00000 E0.22742 F2400.00000
G1 X159.49414 Y130.46503 Z82.00000 E0.29630 F2400.00000
G1 X158.61198 Y182.58612 Z82.00000 E1.72024 F2400.00000
G1 X142.74485 Y182.31699 Z82.00000 E0.52369 F2400.00000
G1 X143.62604 Y130.19687 Z82.00000 E1.72021 F2400.00000
G1 X143.25301 Y129.81100 Z82.00000 E0.01771 F2400.00000
G1 X145.96207 Y129.85684 Z82.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 668
G0 X143.25301 Y129.81100 Z82.40000 F20000.00000
G0 X115.95500 Y129.34900 Z82.40000 F20000.00000
G0 X115.95500 Y129.34900 Z82.20000 F20000.00000
G0 X115.95500 Y129.34900 Z82.00000 F20000.00000
; Layers: 669
G0 X115.95500 Y129.34900 Z82.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.06000 Y182.22800 Z82.00000 E1.74526 F2400.00000
G1 X96.46400 Y181.91400 Z82.00000 E0.61376 F2400.00000
G1 X97.35900 Y129.03400 Z82.00000 E1.74529 F2400.00000
G1 X104.27300 Y129.15100 Z82.00000 E0.22819 F2400.00000
G1 X115.95500 Y129.34900 Z82.00000 E0.38556 F2400.00000
G1 X115.18327 Y130.09503 Z82.00000 E0.03542 F2400.00000
G1 X114.31395 Y181.45629 Z82.00000 E1.69516 F2400.00000
G1 X97.23573 Y181.16792 Z82.00000 E0.56366 F2400.00000
G1 X98.10505 Y129.80573 Z82.00000 E1.69520 F2400.00000
G1 X104.26015 Y129.90989 Z82.00000 E0.20315 F2400.00000
G1 X115.18327 Y130.09503 Z82.00000 E0.36051 F2400.00000
G1 X115.56913 Y129.72201 Z82.00000 E0.01771 F2400.00000
G1 X114.68697 Y181.84214 Z82.00000 E1.72021 F2400.00000
G1 X96.84986 Y181.54096 Z82.00000 E0.58871 F2400.00000
G1 X97.73202 Y129.41986 Z82.00000 E1.72024 F2400.00000
G1 X104.26658 Y129.53045 Z82.00000 E0.21567 F2400.00000
G1 X115.56913 Y129.72201 Z82.00000 E0.37304 F2400.00000
G1 X115.95500 Y129.34900 Z82.00000 E0.01771 F2400.00000
G1 X115.85300 Y129.34700 Z82.00000 E0.00330 F2400.00000
; Layers: 670
G0 X115.85300 Y129.34700 Z82.20000 F2400.00000
G1 X114.95800 Y182.22701 Z82.20000 E1.74529 F2400.00000
G1 X96.35800 Y181.91200 Z82.20000 E0.61389 F2400.00000
G1 X97.25300 Y129.03200 Z82.20000 E1.74529 F2400.00000
G1 X104.29200 Y129.15100 Z82.20000 E0.23232 F2400.00000
G1 X115.85300 Y129.34700 Z82.20000 E0.38157 F2400.00000
G1 X115.08126 Y130.09303 Z82.20000 E0.03542 F2400.00000
G1 X114.21195 Y181.45526 Z82.20000 E1.69520 F2400.00000
G1 X97.12974 Y181.16596 Z82.20000 E0.56379 F2400.00000
G1 X97.99905 Y129.80372 Z82.20000 E1.69520 F2400.00000
G1 X104.27915 Y129.90989 Z82.20000 E0.20727 F2400.00000
G1 X115.08126 Y130.09303 Z82.20000 E0.35652 F2400.00000
G1 X115.46713 Y129.72001 Z82.20000 E0.01771 F2400.00000
G1 X114.58498 Y181.84113 Z82.20000 E1.72024 F2400.00000
G1 X96.74387 Y181.53898 Z82.20000 E0.58884 F2400.00000
G1 X97.62602 Y129.41786 Z82.20000 E1.72024 F2400.00000
G1 X104.28558 Y129.53045 Z82.20000 E0.21980 F2400.00000
G1 X115.46713 Y129.72001 Z82.20000 E0.36904 F2400.00000
G1 X115.85300 Y129.34700 Z82.20000 E0.01771 F2400.00000
G1 X115.80715 Y132.05606 Z82.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 671
G0 X115.85300 Y129.34700 Z82.60000 F20000.00000
G0 X143.35500 Y129.81200 Z82.60000 F20000.00000
G0 X143.35500 Y129.81200 Z82.40000 F20000.00000
G0 X143.35500 Y129.81200 Z82.20000 F20000.00000
; Layers: 672
G0 X143.35500 Y129.81200 Z82.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.54900 Y129.93401 Z82.20000 E0.23744 F2400.00000
G1 X159.98399 Y130.09399 Z82.20000 E0.31140 F2400.00000
G1 X159.08900 Y182.97301 Z82.20000 E1.74526 F2400.00000
G1 X142.46001 Y182.69200 Z82.20000 E0.54884 F2400.00000
G1 X143.35500 Y129.81200 Z82.20000 E1.74529 F2400.00000
G1 X144.10104 Y130.58376 Z82.20000 E0.03542 F2400.00000
G1 X150.53613 Y130.69290 Z82.20000 E0.21239 F2400.00000
G1 X159.21226 Y130.84002 Z82.20000 E0.28635 F2400.00000
G1 X158.34296 Y182.20129 Z82.20000 E1.69516 F2400.00000
G1 X143.23174 Y181.94593 Z82.20000 E0.49874 F2400.00000
G1 X144.10104 Y130.58376 Z82.20000 E1.69519 F2400.00000
G1 X143.72802 Y130.19788 Z82.20000 E0.01771 F2400.00000
G1 X150.54256 Y130.31345 Z82.20000 E0.22491 F2400.00000
G1 X159.59813 Y130.46701 Z82.20000 E0.29888 F2400.00000
G1 X158.71598 Y182.58715 Z82.20000 E1.72021 F2400.00000
G1 X142.84587 Y182.31897 Z82.20000 E0.52379 F2400.00000
G1 X143.72802 Y130.19788 Z82.20000 E1.72024 F2400.00000
G1 X143.35500 Y129.81200 Z82.20000 E0.01771 F2400.00000
G1 X143.45700 Y129.81400 Z82.20000 E0.00330 F2400.00000
; Layers: 673
G0 X143.45700 Y129.81400 Z82.40000 F2400.00000
G1 X150.57401 Y129.93500 Z82.40000 E0.23490 F2400.00000
G1 X160.08900 Y130.09599 Z82.40000 E0.31404 F2400.00000
G1 X159.19400 Y182.97501 Z82.40000 E1.74526 F2400.00000
G1 X142.56200 Y182.69400 Z82.40000 E0.54893 F2400.00000
G1 X143.45700 Y129.81400 Z82.40000 E1.74529 F2400.00000
G1 X144.20305 Y130.58579 Z82.40000 E0.03542 F2400.00000
G1 X150.56113 Y130.69389 Z82.40000 E0.20985 F2400.00000
G1 X159.31727 Y130.84204 Z82.40000 E0.28899 F2400.00000
G1 X158.44795 Y182.20329 Z82.40000 E1.69516 F2400.00000
G1 X143.33373 Y181.94793 Z82.40000 E0.49884 F2400.00000
G1 X144.20305 Y130.58579 Z82.40000 E1.69519 F2400.00000
G1 X143.83002 Y130.19989 Z82.40000 E0.01771 F2400.00000
G1 X150.56757 Y130.31444 Z82.40000 E0.22237 F2400.00000
G1 X159.70314 Y130.46902 Z82.40000 E0.30152 F2400.00000
G1 X158.82098 Y182.58915 Z82.40000 E1.72021 F2400.00000
G1 X142.94786 Y182.32097 Z82.40000 E0.52389 F2400.00000
G1 X143.83002 Y130.19989 Z82.40000 E1.72024 F2400.00000
G1 X143.45700 Y129.81400 Z82.40000 E0.01771 F2400.00000
G1 X146.16606 Y129.86005 Z82.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 674
G0 X143.45700 Y129.81400 Z82.80000 F20000.00000
G0 X115.75100 Y129.34500 Z82.80000 F20000.00000
G0 X115.75100 Y129.34500 Z82.60000 F20000.00000
G0 X115.75100 Y129.34500 Z82.40000 F20000.00000
; Layers: 675
G0 X115.75100 Y129.34500 Z82.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.85600 Y182.22501 Z82.40000 E1.74529 F2400.00000
G1 X96.25200 Y181.91000 Z82.40000 E0.61402 F2400.00000
G1 X97.14700 Y129.03101 Z82.40000 E1.74526 F2400.00000
G1 X104.31100 Y129.15199 Z82.40000 E0.23645 F2400.00000
G1 X115.75100 Y129.34500 Z82.40000 E0.37757 F2400.00000
G1 X114.97926 Y130.09109 Z82.40000 E0.03542 F2400.00000
G1 X114.10996 Y181.45327 Z82.40000 E1.69519 F2400.00000
G1 X97.02373 Y181.16396 Z82.40000 E0.56393 F2400.00000
G1 X97.89305 Y129.80271 Z82.40000 E1.69516 F2400.00000
G1 X104.29819 Y129.91088 Z82.40000 E0.21140 F2400.00000
G1 X114.97926 Y130.09109 Z82.40000 E0.35253 F2400.00000
G1 X115.36513 Y129.71805 Z82.40000 E0.01771 F2400.00000
G1 X114.48298 Y181.83914 Z82.40000 E1.72024 F2400.00000
G1 X96.63787 Y181.53698 Z82.40000 E0.58897 F2400.00000
G1 X97.52003 Y129.41686 Z82.40000 E1.72021 F2400.00000
G1 X104.30459 Y129.53144 Z82.40000 E0.22392 F2400.00000
G1 X115.36513 Y129.71805 Z82.40000 E0.36505 F2400.00000
G1 X115.75100 Y129.34500 Z82.40000 E0.01771 F2400.00000
G1 X115.64900 Y129.34399 Z82.40000 E0.00330 F2400.00000
; Layers: 676
G0 X115.64900 Y129.34399 Z82.60000 F2400.00000
G1 X114.75400 Y182.22301 Z82.60000 E1.74526 F2400.00000
G1 X96.14600 Y181.90800 Z82.60000 E0.61415 F2400.00000
G1 X97.04100 Y129.02901 Z82.60000 E1.74526 F2400.00000
G1 X104.32900 Y129.15199 Z82.60000 E0.24054 F2400.00000
G1 X115.64900 Y129.34399 Z82.60000 E0.37361 F2400.00000
G1 X114.87727 Y130.09001 Z82.60000 E0.03542 F2400.00000
G1 X114.00795 Y181.45127 Z82.60000 E1.69516 F2400.00000
G1 X96.91774 Y181.16196 Z82.60000 E0.56406 F2400.00000
G1 X97.78705 Y129.80070 Z82.60000 E1.69516 F2400.00000
G1 X104.31616 Y129.91088 Z82.60000 E0.21549 F2400.00000
G1 X114.87727 Y130.09001 Z82.60000 E0.34857 F2400.00000
G1 X115.26313 Y129.71700 Z82.60000 E0.01771 F2400.00000
G1 X114.38097 Y181.83714 Z82.60000 E1.72021 F2400.00000
G1 X96.53187 Y181.53498 Z82.60000 E0.58910 F2400.00000
G1 X97.41402 Y129.41486 Z82.60000 E1.72021 F2400.00000
G1 X104.32258 Y129.53144 Z82.60000 E0.22801 F2400.00000
G1 X115.26313 Y129.71700 Z82.60000 E0.36109 F2400.00000
G1 X115.64900 Y129.34399 Z82.60000 E0.01771 F2400.00000
G1 X115.60315 Y132.05305 Z82.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 677
G0 X115.64900 Y129.34399 Z83.00000 F20000.00000
G0 X143.55901 Y129.81599 Z83.00000 F20000.00000
G0 X143.55901 Y129.81599 Z82.80000 F20000.00000
G0 X143.55901 Y129.81599 Z82.60000 F20000.00000
; Layers: 678
G0 X143.55901 Y129.81599 Z82.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.60001 Y129.93500 Z82.60000 E0.23239 F2400.00000
G1 X160.19299 Y130.09700 Z82.60000 E0.31661 F2400.00000
G1 X159.29800 Y182.97701 Z82.60000 E1.74529 F2400.00000
G1 X142.66400 Y182.69600 Z82.60000 E0.54900 F2400.00000
G1 X143.55901 Y129.81599 Z82.60000 E1.74529 F2400.00000
G1 X144.30505 Y130.58771 Z82.60000 E0.03542 F2400.00000
G1 X150.58718 Y130.69389 Z82.60000 E0.20734 F2400.00000
G1 X159.42126 Y130.84308 Z82.60000 E0.29157 F2400.00000
G1 X158.55196 Y182.20529 Z82.60000 E1.69520 F2400.00000
G1 X143.43574 Y181.94993 Z82.60000 E0.49891 F2400.00000
G1 X144.30505 Y130.58771 Z82.60000 E1.69520 F2400.00000
G1 X143.93203 Y130.20185 Z82.60000 E0.01771 F2400.00000
G1 X150.59360 Y130.31444 Z82.60000 E0.21986 F2400.00000
G1 X159.80713 Y130.47004 Z82.60000 E0.30409 F2400.00000
G1 X158.92498 Y182.59115 Z82.60000 E1.72024 F2400.00000
G1 X143.04987 Y182.32296 Z82.60000 E0.52395 F2400.00000
G1 X143.93203 Y130.20185 Z82.60000 E1.72024 F2400.00000
G1 X143.55901 Y129.81599 Z82.60000 E0.01771 F2400.00000
G1 X143.66100 Y129.81799 Z82.60000 E0.00330 F2400.00000
; Layers: 679
G0 X143.66100 Y129.81799 Z82.80000 F2400.00000
G1 X150.62601 Y129.93600 Z82.80000 E0.22988 F2400.00000
G1 X160.29800 Y130.09900 Z82.80000 E0.31922 F2400.00000
G1 X159.40300 Y182.97900 Z82.80000 E1.74529 F2400.00000
G1 X142.76601 Y182.69701 Z82.80000 E0.54910 F2400.00000
G1 X143.66100 Y129.81799 Z82.80000 E1.74526 F2400.00000
G1 X144.40704 Y130.58974 Z82.80000 E0.03542 F2400.00000
G1 X150.61318 Y130.69490 Z82.80000 E0.20483 F2400.00000
G1 X159.52627 Y130.84510 Z82.80000 E0.29417 F2400.00000
G1 X158.65695 Y182.20725 Z82.80000 E1.69519 F2400.00000
G1 X143.53774 Y181.95098 Z82.80000 E0.49901 F2400.00000
G1 X144.40704 Y130.58974 Z82.80000 E1.69516 F2400.00000
G1 X144.03402 Y130.20387 Z82.80000 E0.01771 F2400.00000
G1 X150.61960 Y130.31545 Z82.80000 E0.21736 F2400.00000
G1 X159.91214 Y130.47205 Z82.80000 E0.30670 F2400.00000
G1 X159.02998 Y182.59313 Z82.80000 E1.72024 F2400.00000
G1 X143.15187 Y182.32399 Z82.80000 E0.52405 F2400.00000
G1 X144.03402 Y130.20387 Z82.80000 E1.72021 F2400.00000
G1 X143.66100 Y129.81799 Z82.80000 E0.01771 F2400.00000
G1 X146.37005 Y129.86389 Z82.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 680
G0 X143.66100 Y129.81799 Z83.20000 F20000.00000
G0 X115.54700 Y129.34200 Z83.20000 F20000.00000
G0 X115.54700 Y129.34200 Z83.00000 F20000.00000
G0 X115.54700 Y129.34200 Z82.80000 F20000.00000
; Layers: 681
G0 X115.54700 Y129.34200 Z82.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.65200 Y182.22099 Z82.80000 E1.74526 F2400.00000
G1 X96.04000 Y181.90601 Z82.80000 E0.61428 F2400.00000
G1 X96.93500 Y129.02699 Z82.80000 E1.74526 F2400.00000
G1 X104.34800 Y129.15199 Z82.80000 E0.24466 F2400.00000
G1 X115.54700 Y129.34200 Z82.80000 E0.36962 F2400.00000
G1 X114.77526 Y130.08801 Z82.80000 E0.03542 F2400.00000
G1 X113.90595 Y181.44926 Z82.80000 E1.69516 F2400.00000
G1 X96.81174 Y181.15996 Z82.80000 E0.56419 F2400.00000
G1 X97.68105 Y129.79868 Z82.80000 E1.69516 F2400.00000
G1 X104.33516 Y129.91088 Z82.80000 E0.21962 F2400.00000
G1 X114.77526 Y130.08801 Z82.80000 E0.34457 F2400.00000
G1 X115.16113 Y129.71500 Z82.80000 E0.01771 F2400.00000
G1 X114.27898 Y181.83513 Z82.80000 E1.72021 F2400.00000
G1 X96.42587 Y181.53298 Z82.80000 E0.58924 F2400.00000
G1 X97.30802 Y129.41284 Z82.80000 E1.72021 F2400.00000
G1 X104.34158 Y129.53144 Z82.80000 E0.23214 F2400.00000
G1 X115.16113 Y129.71500 Z82.80000 E0.35710 F2400.00000
G1 X115.54700 Y129.34200 Z82.80000 E0.01771 F2400.00000
G1 X115.44500 Y129.34000 Z82.80000 E0.00330 F2400.00000
; Layers: 682
G0 X115.44500 Y129.34000 Z83.00000 F2400.00000
G1 X114.55000 Y182.22000 Z83.00000 E1.74529 F2400.00000
G1 X95.93500 Y181.90500 Z83.00000 E0.61438 F2400.00000
G1 X96.83000 Y129.02499 Z83.00000 E1.74529 F2400.00000
G1 X104.36700 Y129.15300 Z83.00000 E0.24876 F2400.00000
G1 X115.44500 Y129.34000 Z83.00000 E0.36563 F2400.00000
G1 X114.67326 Y130.08608 Z83.00000 E0.03542 F2400.00000
G1 X113.80396 Y181.44827 Z83.00000 E1.69520 F2400.00000
G1 X96.70673 Y181.15895 Z83.00000 E0.56429 F2400.00000
G1 X97.57605 Y129.79677 Z83.00000 E1.69519 F2400.00000
G1 X104.35415 Y129.91189 Z83.00000 E0.22371 F2400.00000
G1 X114.67326 Y130.08608 Z83.00000 E0.34058 F2400.00000
G1 X115.05913 Y129.71304 Z83.00000 E0.01771 F2400.00000
G1 X114.17698 Y181.83413 Z83.00000 E1.72024 F2400.00000
G1 X96.32087 Y181.53197 Z83.00000 E0.58934 F2400.00000
G1 X97.20302 Y129.41088 Z83.00000 E1.72024 F2400.00000
G1 X104.36057 Y129.53245 Z83.00000 E0.23623 F2400.00000
G1 X115.05913 Y129.71304 Z83.00000 E0.35310 F2400.00000
G1 X115.44500 Y129.34000 Z83.00000 E0.01771 F2400.00000
G1 X115.39915 Y132.04906 Z83.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 683
G0 X115.44500 Y129.34000 Z83.40000 F20000.00000
G0 X143.76199 Y129.81900 Z83.40000 F20000.00000
G0 X143.76199 Y129.81900 Z83.20000 F20000.00000
G0 X143.76199 Y129.81900 Z83.00000 F20000.00000
; Layers: 684
G0 X143.76199 Y129.81900 Z83.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.65199 Y129.93600 Z83.00000 E0.22740 F2400.00000
G1 X160.40300 Y130.10100 Z83.00000 E0.32183 F2400.00000
G1 X159.50800 Y182.98100 Z83.00000 E1.74529 F2400.00000
G1 X142.86700 Y182.69901 Z83.00000 E0.54923 F2400.00000
G1 X143.76199 Y129.81900 Z83.00000 E1.74529 F2400.00000
G1 X144.50804 Y130.59078 Z83.00000 E0.03542 F2400.00000
G1 X150.63913 Y130.69490 Z83.00000 E0.20236 F2400.00000
G1 X159.63126 Y130.84705 Z83.00000 E0.29678 F2400.00000
G1 X158.76195 Y182.20925 Z83.00000 E1.69520 F2400.00000
G1 X143.63874 Y181.95297 Z83.00000 E0.49914 F2400.00000
G1 X144.50804 Y130.59078 Z83.00000 E1.69520 F2400.00000
G1 X144.13502 Y130.20489 Z83.00000 E0.01771 F2400.00000
G1 X150.64556 Y130.31545 Z83.00000 E0.21488 F2400.00000
G1 X160.01713 Y130.47402 Z83.00000 E0.30931 F2400.00000
G1 X159.13497 Y182.59513 Z83.00000 E1.72024 F2400.00000
G1 X143.25287 Y182.32599 Z83.00000 E0.52418 F2400.00000
G1 X144.13502 Y130.20489 Z83.00000 E1.72024 F2400.00000
G1 X143.76199 Y129.81900 Z83.00000 E0.01771 F2400.00000
G1 X143.86400 Y129.82100 Z83.00000 E0.00330 F2400.00000
; Layers: 685
G0 X143.86400 Y129.82100 Z83.20000 F2400.00000
G1 X150.67799 Y129.93600 Z83.20000 E0.22489 F2400.00000
G1 X160.50700 Y130.10300 Z83.20000 E0.32440 F2400.00000
G1 X159.61200 Y182.98199 Z83.20000 E1.74526 F2400.00000
G1 X142.96899 Y182.70100 Z83.20000 E0.54930 F2400.00000
G1 X143.86400 Y129.82100 Z83.20000 E1.74529 F2400.00000
G1 X144.61005 Y130.59270 Z83.20000 E0.03542 F2400.00000
G1 X150.66514 Y130.69490 Z83.20000 E0.19985 F2400.00000
G1 X159.73527 Y130.84899 Z83.20000 E0.29936 F2400.00000
G1 X158.86595 Y182.21029 Z83.20000 E1.69517 F2400.00000
G1 X143.74073 Y181.95493 Z83.20000 E0.49920 F2400.00000
G1 X144.61005 Y130.59270 Z83.20000 E1.69520 F2400.00000
G1 X144.23702 Y130.20685 Z83.20000 E0.01771 F2400.00000
G1 X150.67157 Y130.31545 Z83.20000 E0.21237 F2400.00000
G1 X160.12114 Y130.47600 Z83.20000 E0.31188 F2400.00000
G1 X159.23898 Y182.59614 Z83.20000 E1.72021 F2400.00000
G1 X143.35486 Y182.32796 Z83.20000 E0.52425 F2400.00000
G1 X144.23702 Y130.20685 Z83.20000 E1.72024 F2400.00000
G1 X143.86400 Y129.82100 Z83.20000 E0.01771 F2400.00000
G1 X146.57306 Y129.86672 Z83.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 686
G0 X143.86400 Y129.82100 Z83.60000 F20000.00000
G0 X115.34200 Y129.33800 Z83.60000 F20000.00000
G0 X115.34200 Y129.33800 Z83.40000 F20000.00000
G0 X115.34200 Y129.33800 Z83.20000 F20000.00000
; Layers: 687
G0 X115.34200 Y129.33800 Z83.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.44800 Y182.21800 Z83.20000 E1.74529 F2400.00000
G1 X95.82900 Y181.90300 Z83.20000 E0.61451 F2400.00000
G1 X96.72400 Y129.02299 Z83.20000 E1.74529 F2400.00000
G1 X104.38600 Y129.15300 Z83.20000 E0.25288 F2400.00000
G1 X115.34200 Y129.33800 Z83.20000 E0.36160 F2400.00000
G1 X114.57028 Y130.08407 Z83.20000 E0.03542 F2400.00000
G1 X113.70194 Y181.44627 Z83.20000 E1.69519 F2400.00000
G1 X96.60074 Y181.15695 Z83.20000 E0.56442 F2400.00000
G1 X97.47005 Y129.79476 Z83.20000 E1.69519 F2400.00000
G1 X104.37316 Y129.91189 Z83.20000 E0.22784 F2400.00000
G1 X114.57028 Y130.08407 Z83.20000 E0.33655 F2400.00000
G1 X114.95614 Y129.71104 Z83.20000 E0.01771 F2400.00000
G1 X114.07497 Y181.83214 Z83.20000 E1.72024 F2400.00000
G1 X96.21487 Y181.52997 Z83.20000 E0.58947 F2400.00000
G1 X97.09702 Y129.40888 Z83.20000 E1.72024 F2400.00000
G1 X104.37958 Y129.53245 Z83.20000 E0.24036 F2400.00000
G1 X114.95614 Y129.71104 Z83.20000 E0.34908 F2400.00000
G1 X115.34200 Y129.33800 Z83.20000 E0.01771 F2400.00000
G1 X115.24000 Y129.33701 Z83.20000 E0.00330 F2400.00000
; Layers: 688
G0 X115.24000 Y129.33701 Z83.40000 F2400.00000
G1 X114.34600 Y182.21600 Z83.40000 E1.74526 F2400.00000
G1 X95.72300 Y181.90100 Z83.40000 E0.61465 F2400.00000
G1 X96.61800 Y129.02200 Z83.40000 E1.74526 F2400.00000
G1 X104.40500 Y129.15300 Z83.40000 E0.25701 F2400.00000
G1 X115.24000 Y129.33701 Z83.40000 E0.35761 F2400.00000
G1 X114.46828 Y130.08301 Z83.40000 E0.03542 F2400.00000
G1 X113.59994 Y181.44428 Z83.40000 E1.69516 F2400.00000
G1 X96.49474 Y181.15495 Z83.40000 E0.56455 F2400.00000
G1 X97.36404 Y129.79366 Z83.40000 E1.69517 F2400.00000
G1 X104.39217 Y129.91189 Z83.40000 E0.23196 F2400.00000
G1 X114.46828 Y130.08301 Z83.40000 E0.33256 F2400.00000
G1 X114.85414 Y129.71001 Z83.40000 E0.01771 F2400.00000
G1 X113.97297 Y181.83014 Z83.40000 E1.72021 F2400.00000
G1 X96.10887 Y181.52797 Z83.40000 E0.58960 F2400.00000
G1 X96.99102 Y129.40783 Z83.40000 E1.72021 F2400.00000
G1 X104.39859 Y129.53245 Z83.40000 E0.24448 F2400.00000
G1 X114.85414 Y129.71001 Z83.40000 E0.34508 F2400.00000
G1 X115.24000 Y129.33701 Z83.40000 E0.01771 F2400.00000
G1 X115.19420 Y132.04607 Z83.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 689
G0 X115.24000 Y129.33701 Z83.80000 F20000.00000
G0 X143.96600 Y129.82300 Z83.80000 F20000.00000
G0 X143.96600 Y129.82300 Z83.60000 F20000.00000
G0 X143.96600 Y129.82300 Z83.40000 F20000.00000
; Layers: 690
G0 X143.96600 Y129.82300 Z83.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.70399 Y129.93700 Z83.40000 E0.22239 F2400.00000
G1 X160.61200 Y130.10500 Z83.40000 E0.32701 F2400.00000
G1 X159.71700 Y182.98399 Z83.40000 E1.74526 F2400.00000
G1 X143.07100 Y182.70200 Z83.40000 E0.54940 F2400.00000
G1 X143.96600 Y129.82300 Z83.40000 E1.74526 F2400.00000
G1 X144.71205 Y130.59473 Z83.40000 E0.03542 F2400.00000
G1 X150.69114 Y130.69589 Z83.40000 E0.19734 F2400.00000
G1 X159.84026 Y130.85102 Z83.40000 E0.30196 F2400.00000
G1 X158.97095 Y182.21225 Z83.40000 E1.69516 F2400.00000
G1 X143.84273 Y181.95596 Z83.40000 E0.49930 F2400.00000
G1 X144.71205 Y130.59473 Z83.40000 E1.69516 F2400.00000
G1 X144.33903 Y130.20886 Z83.40000 E0.01771 F2400.00000
G1 X150.69757 Y130.31644 Z83.40000 E0.20986 F2400.00000
G1 X160.22613 Y130.47801 Z83.40000 E0.31449 F2400.00000
G1 X159.34397 Y182.59812 Z83.40000 E1.72021 F2400.00000
G1 X143.45687 Y182.32898 Z83.40000 E0.52435 F2400.00000
G1 X144.33903 Y130.20886 Z83.40000 E1.72021 F2400.00000
G1 X143.96600 Y129.82300 Z83.40000 E0.01771 F2400.00000
G1 X144.06799 Y129.82500 Z83.40000 E0.00330 F2400.00000
; Layers: 691
G0 X144.06799 Y129.82500 Z83.60000 F2400.00000
G1 X150.73000 Y129.93700 Z83.60000 E0.21988 F2400.00000
G1 X160.71600 Y130.10600 Z83.60000 E0.32959 F2400.00000
G1 X159.82201 Y182.98599 Z83.60000 E1.74529 F2400.00000
G1 X143.17300 Y182.70399 Z83.60000 E0.54950 F2400.00000
G1 X144.06799 Y129.82500 Z83.60000 E1.74526 F2400.00000
G1 X144.81404 Y130.59665 Z83.60000 E0.03542 F2400.00000
G1 X150.71719 Y130.69589 Z83.60000 E0.19483 F2400.00000
G1 X159.94428 Y130.85205 Z83.60000 E0.30454 F2400.00000
G1 X159.07595 Y182.21425 Z83.60000 E1.69519 F2400.00000
G1 X143.94474 Y181.95796 Z83.60000 E0.49940 F2400.00000
G1 X144.81404 Y130.59665 Z83.60000 E1.69517 F2400.00000
G1 X144.44102 Y130.21082 Z83.60000 E0.01771 F2400.00000
G1 X150.72360 Y130.31644 Z83.60000 E0.20735 F2400.00000
G1 X160.33014 Y130.47903 Z83.60000 E0.31706 F2400.00000
G1 X159.44898 Y182.60012 Z83.60000 E1.72024 F2400.00000
G1 X143.55887 Y182.33098 Z83.60000 E0.52445 F2400.00000
G1 X144.44102 Y130.21082 Z83.60000 E1.72021 F2400.00000
G1 X144.06799 Y129.82500 Z83.60000 E0.01771 F2400.00000
G1 X146.77706 Y129.87054 Z83.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 692
G0 X144.06799 Y129.82500 Z84.00000 F20000.00000
G0 X115.13800 Y129.33501 Z84.00000 F20000.00000
G0 X115.13800 Y129.33501 Z83.80000 F20000.00000
G0 X115.13800 Y129.33501 Z83.60000 F20000.00000
; Layers: 693
G0 X115.13800 Y129.33501 Z83.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.24300 Y182.21500 Z83.60000 E1.74529 F2400.00000
G1 X95.61700 Y181.89900 Z83.60000 E0.61475 F2400.00000
G1 X96.51200 Y129.02000 Z83.60000 E1.74526 F2400.00000
G1 X104.42400 Y129.15401 Z83.60000 E0.26113 F2400.00000
G1 X115.13800 Y129.33501 Z83.60000 E0.35361 F2400.00000
G1 X114.36626 Y130.08108 Z83.60000 E0.03542 F2400.00000
G1 X113.49695 Y181.44323 Z83.60000 E1.69519 F2400.00000
G1 X96.38873 Y181.15299 Z83.60000 E0.56465 F2400.00000
G1 X97.25805 Y129.79175 Z83.60000 E1.69516 F2400.00000
G1 X104.41117 Y129.91290 Z83.60000 E0.23609 F2400.00000
G1 X114.36626 Y130.08108 Z83.60000 E0.32857 F2400.00000
G1 X114.75213 Y129.70804 Z83.60000 E0.01771 F2400.00000
G1 X113.86997 Y181.82911 Z83.60000 E1.72024 F2400.00000
G1 X96.00286 Y181.52599 Z83.60000 E0.58970 F2400.00000
G1 X96.88502 Y129.40588 Z83.60000 E1.72021 F2400.00000
G1 X104.41759 Y129.53345 Z83.60000 E0.24861 F2400.00000
G1 X114.75213 Y129.70804 Z83.60000 E0.34109 F2400.00000
G1 X115.13800 Y129.33501 Z83.60000 E0.01771 F2400.00000
G1 X115.03600 Y129.33299 Z83.60000 E0.00330 F2400.00000
; Layers: 694
G0 X115.03600 Y129.33299 Z83.80000 F2400.00000
G1 X114.14100 Y182.21300 Z83.80000 E1.74529 F2400.00000
G1 X95.51100 Y181.89799 Z83.80000 E0.61488 F2400.00000
G1 X96.40600 Y129.01801 Z83.80000 E1.74529 F2400.00000
G1 X104.44300 Y129.15401 Z83.80000 E0.26526 F2400.00000
G1 X115.03600 Y129.33299 Z83.80000 E0.34962 F2400.00000
G1 X114.26427 Y130.07906 Z83.80000 E0.03542 F2400.00000
G1 X113.39495 Y181.44127 Z83.80000 E1.69520 F2400.00000
G1 X96.28274 Y181.15194 Z83.80000 E0.56478 F2400.00000
G1 X97.15205 Y129.78974 Z83.80000 E1.69520 F2400.00000
G1 X104.43017 Y129.91290 Z83.80000 E0.24021 F2400.00000
G1 X114.26427 Y130.07906 Z83.80000 E0.32457 F2400.00000
G1 X114.65014 Y129.70603 Z83.80000 E0.01771 F2400.00000
G1 X113.76798 Y181.82714 Z83.80000 E1.72024 F2400.00000
G1 X95.89687 Y181.52497 Z83.80000 E0.58983 F2400.00000
G1 X96.77902 Y129.40387 Z83.80000 E1.72024 F2400.00000
G1 X104.43658 Y129.53345 Z83.80000 E0.25274 F2400.00000
G1 X114.65014 Y129.70603 Z83.80000 E0.33710 F2400.00000
G1 X115.03600 Y129.33299 Z83.80000 E0.01771 F2400.00000
G1 X114.99015 Y132.04205 Z83.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 695
G0 X115.03600 Y129.33299 Z84.20000 F20000.00000
G0 X144.16901 Y129.82600 Z84.20000 F20000.00000
G0 X144.16901 Y129.82600 Z84.00000 F20000.00000
G0 X144.16901 Y129.82600 Z83.80000 F20000.00000
; Layers: 696
G0 X144.16901 Y129.82600 Z83.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.75500 Y129.93800 Z83.80000 E0.21737 F2400.00000
G1 X160.82100 Y130.10800 Z83.80000 E0.33223 F2400.00000
G1 X159.92599 Y182.98801 Z83.80000 E1.74529 F2400.00000
G1 X143.27499 Y182.70599 Z83.80000 E0.54956 F2400.00000
G1 X144.16901 Y129.82600 Z83.80000 E1.74529 F2400.00000
G1 X144.91507 Y130.59780 Z83.80000 E0.03542 F2400.00000
G1 X150.74214 Y130.69689 Z83.80000 E0.19232 F2400.00000
G1 X160.04926 Y130.85408 Z83.80000 E0.30718 F2400.00000
G1 X159.17995 Y182.21626 Z83.80000 E1.69519 F2400.00000
G1 X144.04672 Y181.95996 Z83.80000 E0.49947 F2400.00000
G1 X144.91507 Y130.59780 Z83.80000 E1.69519 F2400.00000
G1 X144.54204 Y130.21190 Z83.80000 E0.01771 F2400.00000
G1 X150.74857 Y130.31745 Z83.80000 E0.20485 F2400.00000
G1 X160.43513 Y130.48104 Z83.80000 E0.31970 F2400.00000
G1 X159.55297 Y182.60213 Z83.80000 E1.72024 F2400.00000
G1 X143.66085 Y182.33297 Z83.80000 E0.52452 F2400.00000
G1 X144.54204 Y130.21190 Z83.80000 E1.72024 F2400.00000
G1 X144.16901 Y129.82600 Z83.80000 E0.01771 F2400.00000
G1 X144.27100 Y129.82800 Z83.80000 E0.00330 F2400.00000
; Layers: 697
G0 X144.27100 Y129.82800 Z84.00000 F2400.00000
G1 X150.78101 Y129.93800 Z84.00000 E0.21486 F2400.00000
G1 X160.92599 Y130.11000 Z84.00000 E0.33483 F2400.00000
G1 X160.03101 Y182.98900 Z84.00000 E1.74526 F2400.00000
G1 X143.37601 Y182.70799 Z84.00000 E0.54969 F2400.00000
G1 X144.27100 Y129.82800 Z84.00000 E1.74529 F2400.00000
G1 X145.01704 Y130.59972 Z84.00000 E0.03542 F2400.00000
G1 X150.76816 Y130.69689 Z84.00000 E0.18981 F2400.00000
G1 X160.15426 Y130.85603 Z84.00000 E0.30979 F2400.00000
G1 X159.28496 Y182.21730 Z84.00000 E1.69516 F2400.00000
G1 X144.14774 Y181.96191 Z84.00000 E0.49960 F2400.00000
G1 X145.01704 Y130.59972 Z84.00000 E1.69519 F2400.00000
G1 X144.64402 Y130.21386 Z84.00000 E0.01771 F2400.00000
G1 X150.77458 Y130.31745 Z84.00000 E0.20234 F2400.00000
G1 X160.54013 Y130.48301 Z84.00000 E0.32231 F2400.00000
G1 X159.65798 Y182.60315 Z84.00000 E1.72021 F2400.00000
G1 X143.76188 Y182.33495 Z84.00000 E0.52465 F2400.00000
G1 X144.64402 Y130.21386 Z84.00000 E1.72024 F2400.00000
G1 X144.27100 Y129.82800 Z84.00000 E0.01771 F2400.00000
G1 X146.98006 Y129.87378 Z84.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 698
G0 X144.27100 Y129.82800 Z84.40000 F20000.00000
G0 X114.93400 Y129.33200 Z84.40000 F20000.00000
G0 X114.93400 Y129.33200 Z84.20000 F20000.00000
G0 X114.93400 Y129.33200 Z84.00000 F20000.00000
; Layers: 699
G0 X114.93400 Y129.33200 Z84.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.03900 Y182.21100 Z84.00000 E1.74526 F2400.00000
G1 X95.40500 Y181.89600 Z84.00000 E0.61501 F2400.00000
G1 X96.30000 Y129.01601 Z84.00000 E1.74529 F2400.00000
G1 X104.46200 Y129.15401 Z84.00000 E0.26938 F2400.00000
G1 X114.93400 Y129.33200 Z84.00000 E0.34563 F2400.00000
G1 X114.16226 Y130.07799 Z84.00000 E0.03542 F2400.00000
G1 X113.29295 Y181.43928 Z84.00000 E1.69517 F2400.00000
G1 X96.17673 Y181.14993 Z84.00000 E0.56492 F2400.00000
G1 X97.04605 Y129.78773 Z84.00000 E1.69520 F2400.00000
G1 X104.44913 Y129.91290 Z84.00000 E0.24434 F2400.00000
G1 X114.16226 Y130.07799 Z84.00000 E0.32058 F2400.00000
G1 X114.54813 Y129.70500 Z84.00000 E0.01771 F2400.00000
G1 X113.66598 Y181.82514 Z84.00000 E1.72021 F2400.00000
G1 X95.79087 Y181.52296 Z84.00000 E0.58996 F2400.00000
G1 X96.67303 Y129.40187 Z84.00000 E1.72024 F2400.00000
G1 X104.45557 Y129.53345 Z84.00000 E0.25686 F2400.00000
G1 X114.54813 Y129.70500 Z84.00000 E0.33310 F2400.00000
G1 X114.93400 Y129.33200 Z84.00000 E0.01771 F2400.00000
G1 X114.83200 Y129.33000 Z84.00000 E0.00330 F2400.00000
; Layers: 700
G0 X114.83200 Y129.33000 Z84.20000 F2400.00000
G1 X113.93700 Y182.20900 Z84.20000 E1.74526 F2400.00000
G1 X95.30000 Y181.89400 Z84.20000 E0.61511 F2400.00000
G1 X96.19400 Y129.01401 Z84.20000 E1.74529 F2400.00000
G1 X104.48000 Y129.15500 Z84.20000 E0.27348 F2400.00000
G1 X114.83200 Y129.33000 Z84.20000 E0.34166 F2400.00000
G1 X114.06026 Y130.07606 Z84.20000 E0.03542 F2400.00000
G1 X113.19095 Y181.43728 Z84.20000 E1.69516 F2400.00000
G1 X96.07172 Y181.14793 Z84.20000 E0.56502 F2400.00000
G1 X96.94006 Y129.78581 Z84.20000 E1.69519 F2400.00000
G1 X104.46713 Y129.91389 Z84.20000 E0.24843 F2400.00000
G1 X114.06026 Y130.07606 Z84.20000 E0.31662 F2400.00000
G1 X114.44613 Y129.70303 Z84.20000 E0.01771 F2400.00000
G1 X113.56397 Y181.82314 Z84.20000 E1.72021 F2400.00000
G1 X95.68586 Y181.52096 Z84.20000 E0.59006 F2400.00000
G1 X96.56703 Y129.39991 Z84.20000 E1.72024 F2400.00000
G1 X104.47357 Y129.53444 Z84.20000 E0.26095 F2400.00000
G1 X114.44613 Y129.70303 Z84.20000 E0.32914 F2400.00000
G1 X114.83200 Y129.33000 Z84.20000 E0.01771 F2400.00000
G1 X114.78615 Y132.03906 Z84.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 701
G0 X114.83200 Y129.33000 Z84.60000 F20000.00000
G0 X144.37300 Y129.83000 Z84.60000 F20000.00000
G0 X144.37300 Y129.83000 Z84.40000 F20000.00000
G0 X144.37300 Y129.83000 Z84.20000 F20000.00000
; Layers: 702
G0 X144.37300 Y129.83000 Z84.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.80701 Y129.93900 Z84.20000 E0.21235 F2400.00000
G1 X161.03000 Y130.11200 Z84.20000 E0.33741 F2400.00000
G1 X160.13499 Y182.99100 Z84.20000 E1.74526 F2400.00000
G1 X143.47800 Y182.70900 Z84.20000 E0.54976 F2400.00000
G1 X144.37300 Y129.83000 Z84.20000 E1.74526 F2400.00000
G1 X145.11905 Y130.60175 Z84.20000 E0.03542 F2400.00000
G1 X150.79416 Y130.69789 Z84.20000 E0.18731 F2400.00000
G1 X160.25826 Y130.85805 Z84.20000 E0.31236 F2400.00000
G1 X159.38895 Y182.21926 Z84.20000 E1.69516 F2400.00000
G1 X144.24973 Y181.96296 Z84.20000 E0.49967 F2400.00000
G1 X145.11905 Y130.60175 Z84.20000 E1.69516 F2400.00000
G1 X144.74602 Y130.21588 Z84.20000 E0.01771 F2400.00000
G1 X150.80058 Y130.31844 Z84.20000 E0.19983 F2400.00000
G1 X160.64413 Y130.48502 Z84.20000 E0.32488 F2400.00000
G1 X159.76197 Y182.60513 Z84.20000 E1.72021 F2400.00000
G1 X143.86386 Y182.33598 Z84.20000 E0.52471 F2400.00000
G1 X144.74602 Y130.21588 Z84.20000 E1.72021 F2400.00000
G1 X144.37300 Y129.83000 Z84.20000 E0.01771 F2400.00000
G1 X144.47501 Y129.83099 Z84.20000 E0.00330 F2400.00000
; Layers: 703
G0 X144.47501 Y129.83099 Z84.40000 F2400.00000
G1 X150.83299 Y129.93900 Z84.40000 E0.20984 F2400.00000
G1 X161.13499 Y130.11301 Z84.40000 E0.34001 F2400.00000
G1 X160.24001 Y182.99300 Z84.40000 E1.74529 F2400.00000
G1 X143.58000 Y182.71100 Z84.40000 E0.54986 F2400.00000
G1 X144.47501 Y129.83099 Z84.40000 E1.74529 F2400.00000
G1 X145.22105 Y130.60278 Z84.40000 E0.03542 F2400.00000
G1 X150.82014 Y130.69789 Z84.40000 E0.18480 F2400.00000
G1 X160.36326 Y130.85908 Z84.40000 E0.31497 F2400.00000
G1 X159.49396 Y182.22126 Z84.40000 E1.69519 F2400.00000
G1 X144.35174 Y181.96495 Z84.40000 E0.49976 F2400.00000
G1 X145.22105 Y130.60278 Z84.40000 E1.69519 F2400.00000
G1 X144.84803 Y130.21688 Z84.40000 E0.01771 F2400.00000
G1 X150.82657 Y130.31844 Z84.40000 E0.19732 F2400.00000
G1 X160.74913 Y130.48604 Z84.40000 E0.32749 F2400.00000
G1 X159.86698 Y182.60713 Z84.40000 E1.72024 F2400.00000
G1 X143.96587 Y182.33798 Z84.40000 E0.52481 F2400.00000
G1 X144.84803 Y130.21688 Z84.40000 E1.72024 F2400.00000
G1 X144.47501 Y129.83099 Z84.40000 E0.01771 F2400.00000
G1 X147.18406 Y129.87701 Z84.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 704
G0 X144.47501 Y129.83099 Z84.80000 F20000.00000
G0 X114.73000 Y129.32800 Z84.80000 F20000.00000
G0 X114.73000 Y129.32800 Z84.60000 F20000.00000
G0 X114.73000 Y129.32800 Z84.40000 F20000.00000
; Layers: 705
G0 X114.73000 Y129.32800 Z84.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.83500 Y182.20799 Z84.40000 E1.74529 F2400.00000
G1 X95.19400 Y181.89200 Z84.40000 E0.61524 F2400.00000
G1 X96.08900 Y129.01300 Z84.40000 E1.74526 F2400.00000
G1 X104.49900 Y129.15500 Z84.40000 E0.27757 F2400.00000
G1 X114.73000 Y129.32800 Z84.40000 E0.33767 F2400.00000
G1 X113.95827 Y130.07406 Z84.40000 E0.03542 F2400.00000
G1 X113.08895 Y181.43624 Z84.40000 E1.69519 F2400.00000
G1 X95.96574 Y181.14597 Z84.40000 E0.56515 F2400.00000
G1 X96.83504 Y129.78471 Z84.40000 E1.69516 F2400.00000
G1 X104.48618 Y129.91389 Z84.40000 E0.25252 F2400.00000
G1 X113.95827 Y130.07406 Z84.40000 E0.31262 F2400.00000
G1 X114.34414 Y129.70103 Z84.40000 E0.01771 F2400.00000
G1 X113.46198 Y181.82211 Z84.40000 E1.72024 F2400.00000
G1 X95.57987 Y181.51898 Z84.40000 E0.59019 F2400.00000
G1 X96.46202 Y129.39885 Z84.40000 E1.72021 F2400.00000
G1 X104.49259 Y129.53444 Z84.40000 E0.26505 F2400.00000
G1 X114.34414 Y129.70103 Z84.40000 E0.32515 F2400.00000
G1 X114.73000 Y129.32800 Z84.40000 E0.01771 F2400.00000
G1 X114.62800 Y129.32600 Z84.40000 E0.00330 F2400.00000
; Layers: 706
G0 X114.62800 Y129.32600 Z84.60000 F2400.00000
G1 X113.73300 Y182.20599 Z84.60000 E1.74529 F2400.00000
G1 X95.08800 Y181.89000 Z84.60000 E0.61537 F2400.00000
G1 X95.98300 Y129.01100 Z84.60000 E1.74526 F2400.00000
G1 X104.51800 Y129.15500 Z84.60000 E0.28169 F2400.00000
G1 X114.62800 Y129.32600 Z84.60000 E0.33368 F2400.00000
G1 X113.85626 Y130.07206 Z84.60000 E0.03542 F2400.00000
G1 X112.98695 Y181.43424 Z84.60000 E1.69519 F2400.00000
G1 X95.85973 Y181.14397 Z84.60000 E0.56528 F2400.00000
G1 X96.72905 Y129.78270 Z84.60000 E1.69516 F2400.00000
G1 X104.50518 Y129.91389 Z84.60000 E0.25665 F2400.00000
G1 X113.85626 Y130.07206 Z84.60000 E0.30863 F2400.00000
G1 X114.24213 Y129.69903 Z84.60000 E0.01771 F2400.00000
G1 X113.35998 Y181.82012 Z84.60000 E1.72024 F2400.00000
G1 X95.47387 Y181.51698 Z84.60000 E0.59033 F2400.00000
G1 X96.35603 Y129.39685 Z84.60000 E1.72021 F2400.00000
G1 X104.51159 Y129.53444 Z84.60000 E0.26917 F2400.00000
G1 X114.24213 Y129.69903 Z84.60000 E0.32115 F2400.00000
G1 X114.62800 Y129.32600 Z84.60000 E0.01771 F2400.00000
G1 X114.58215 Y132.03506 Z84.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 707
G0 X114.62800 Y129.32600 Z85.00000 F20000.00000
G0 X144.57700 Y129.83299 Z85.00000 F20000.00000
G0 X144.57700 Y129.83299 Z84.80000 F20000.00000
G0 X144.57700 Y129.83299 Z84.60000 F20000.00000
; Layers: 708
G0 X144.57700 Y129.83299 Z84.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.85899 Y129.93900 Z84.60000 E0.20734 F2400.00000
G1 X161.24001 Y130.11501 Z84.60000 E0.34262 F2400.00000
G1 X160.34500 Y182.99500 Z84.60000 E1.74529 F2400.00000
G1 X143.68201 Y182.71300 Z84.60000 E0.54996 F2400.00000
G1 X144.57700 Y129.83299 Z84.60000 E1.74529 F2400.00000
G1 X145.32304 Y130.60469 Z84.60000 E0.03542 F2400.00000
G1 X150.84616 Y130.69789 Z84.60000 E0.18229 F2400.00000
G1 X160.46827 Y130.86103 Z84.60000 E0.31758 F2400.00000
G1 X159.59895 Y182.22326 Z84.60000 E1.69520 F2400.00000
G1 X144.45374 Y181.96695 Z84.60000 E0.49986 F2400.00000
G1 X145.32304 Y130.60469 Z84.60000 E1.69520 F2400.00000
G1 X144.95002 Y130.21884 Z84.60000 E0.01771 F2400.00000
G1 X150.85258 Y130.31844 Z84.60000 E0.19481 F2400.00000
G1 X160.85414 Y130.48802 Z84.60000 E0.33010 F2400.00000
G1 X159.97198 Y182.60913 Z84.60000 E1.72024 F2400.00000
G1 X144.06787 Y182.33997 Z84.60000 E0.52491 F2400.00000
G1 X144.95002 Y130.21884 Z84.60000 E1.72024 F2400.00000
G1 X144.57700 Y129.83299 Z84.60000 E0.01771 F2400.00000
G1 X144.67799 Y129.83501 Z84.60000 E0.00327 F2400.00000
; Layers: 709
G0 X144.67799 Y129.83501 Z84.80000 F2400.00000
G1 X150.88499 Y129.94000 Z84.80000 E0.20486 F2400.00000
G1 X161.34399 Y130.11700 Z84.80000 E0.34520 F2400.00000
G1 X160.44901 Y182.99699 Z84.80000 E1.74529 F2400.00000
G1 X143.78300 Y182.71400 Z84.80000 E0.55006 F2400.00000
G1 X144.67799 Y129.83501 Z84.80000 E1.74526 F2400.00000
G1 X145.42404 Y130.60674 Z84.80000 E0.03542 F2400.00000
G1 X150.87215 Y130.69889 Z84.80000 E0.17981 F2400.00000
G1 X160.57226 Y130.86305 Z84.80000 E0.32015 F2400.00000
G1 X159.70296 Y182.22522 Z84.80000 E1.69519 F2400.00000
G1 X144.55474 Y181.96800 Z84.80000 E0.49996 F2400.00000
G1 X145.42404 Y130.60674 Z84.80000 E1.69516 F2400.00000
G1 X145.05102 Y130.22087 Z84.80000 E0.01771 F2400.00000
G1 X150.87857 Y130.31945 Z84.80000 E0.19234 F2400.00000
G1 X160.95813 Y130.49003 Z84.80000 E0.33267 F2400.00000
G1 X160.07598 Y182.61111 Z84.80000 E1.72024 F2400.00000
G1 X144.16887 Y182.34100 Z84.80000 E0.52501 F2400.00000
G1 X145.05102 Y130.22087 Z84.80000 E1.72021 F2400.00000
G1 X144.67799 Y129.83501 Z84.80000 E0.01771 F2400.00000
G1 X147.38705 Y129.88083 Z84.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 710
G0 X144.67799 Y129.83501 Z85.20000 F20000.00000
G0 X114.52600 Y129.32500 Z85.20000 F20000.00000
G0 X114.52600 Y129.32500 Z85.00000 F20000.00000
G0 X114.52600 Y129.32500 Z84.80000 F20000.00000
; Layers: 711
G0 X114.52600 Y129.32500 Z84.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.63100 Y182.20399 Z84.80000 E1.74526 F2400.00000
G1 X94.98200 Y181.88901 Z84.80000 E0.61550 F2400.00000
G1 X95.87700 Y129.00900 Z84.80000 E1.74529 F2400.00000
G1 X104.53700 Y129.15601 Z84.80000 E0.28582 F2400.00000
G1 X114.52600 Y129.32500 Z84.80000 E0.32968 F2400.00000
G1 X113.75426 Y130.07105 Z84.80000 E0.03542 F2400.00000
G1 X112.88495 Y181.43229 Z84.80000 E1.69516 F2400.00000
G1 X95.75374 Y181.14293 Z84.80000 E0.56541 F2400.00000
G1 X96.62305 Y129.78078 Z84.80000 E1.69519 F2400.00000
G1 X104.52414 Y129.91490 Z84.80000 E0.26077 F2400.00000
G1 X113.75426 Y130.07105 Z84.80000 E0.30464 F2400.00000
G1 X114.14013 Y129.69802 Z84.80000 E0.01771 F2400.00000
G1 X113.25797 Y181.81814 Z84.80000 E1.72021 F2400.00000
G1 X95.36787 Y181.51597 Z84.80000 E0.59046 F2400.00000
G1 X96.25002 Y129.39489 Z84.80000 E1.72024 F2400.00000
G1 X104.53057 Y129.53545 Z84.80000 E0.27330 F2400.00000
G1 X114.14013 Y129.69802 Z84.80000 E0.31716 F2400.00000
G1 X114.52600 Y129.32500 Z84.80000 E0.01771 F2400.00000
G1 X114.42400 Y129.32300 Z84.80000 E0.00330 F2400.00000
; Layers: 712
G0 X114.42400 Y129.32300 Z85.00000 F2400.00000
G1 X113.52900 Y182.20200 Z85.00000 E1.74526 F2400.00000
G1 X94.87600 Y181.88699 Z85.00000 E0.61564 F2400.00000
G1 X95.77100 Y129.00700 Z85.00000 E1.74529 F2400.00000
G1 X104.55600 Y129.15601 Z85.00000 E0.28995 F2400.00000
G1 X114.42400 Y129.32300 Z85.00000 E0.32569 F2400.00000
G1 X113.65227 Y130.06905 Z85.00000 E0.03542 F2400.00000
G1 X112.78295 Y181.43029 Z85.00000 E1.69516 F2400.00000
G1 X95.64774 Y181.14092 Z85.00000 E0.56554 F2400.00000
G1 X96.51705 Y129.77877 Z85.00000 E1.69519 F2400.00000
G1 X104.54314 Y129.91490 Z85.00000 E0.26490 F2400.00000
G1 X113.65227 Y130.06905 Z85.00000 E0.30064 F2400.00000
G1 X114.03814 Y129.69602 Z85.00000 E0.01771 F2400.00000
G1 X113.15598 Y181.81614 Z85.00000 E1.72021 F2400.00000
G1 X95.26187 Y181.51396 Z85.00000 E0.59059 F2400.00000
G1 X96.14403 Y129.39289 Z85.00000 E1.72024 F2400.00000
G1 X104.54957 Y129.53545 Z85.00000 E0.27742 F2400.00000
G1 X114.03814 Y129.69602 Z85.00000 E0.31317 F2400.00000
G1 X114.42400 Y129.32300 Z85.00000 E0.01771 F2400.00000
G1 X114.37815 Y132.03206 Z85.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 713
G0 X114.42400 Y129.32300 Z85.40000 F20000.00000
G0 X144.78000 Y129.83701 Z85.40000 F20000.00000
G0 X144.78000 Y129.83701 Z85.20000 F20000.00000
G0 X144.78000 Y129.83701 Z85.00000 F20000.00000
; Layers: 714
G0 X144.78000 Y129.83701 Z85.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.91000 Y129.94000 Z85.00000 E0.20232 F2400.00000
G1 X161.44901 Y130.11900 Z85.00000 E0.34784 F2400.00000
G1 X160.55400 Y182.99800 Z85.00000 E1.74526 F2400.00000
G1 X143.88499 Y182.71600 Z85.00000 E0.55016 F2400.00000
G1 X144.78000 Y129.83701 Z85.00000 E1.74526 F2400.00000
G1 X145.52605 Y130.60865 Z85.00000 E0.03542 F2400.00000
G1 X150.89718 Y130.69889 Z85.00000 E0.17727 F2400.00000
G1 X160.67727 Y130.86501 Z85.00000 E0.32279 F2400.00000
G1 X159.80795 Y182.22627 Z85.00000 E1.69516 F2400.00000
G1 X144.65673 Y181.96995 Z85.00000 E0.50006 F2400.00000
G1 X145.52605 Y130.60865 Z85.00000 E1.69517 F2400.00000
G1 X145.15302 Y130.22283 Z85.00000 E0.01771 F2400.00000
G1 X150.90359 Y130.31945 Z85.00000 E0.18980 F2400.00000
G1 X161.06314 Y130.49200 Z85.00000 E0.33531 F2400.00000
G1 X160.18098 Y182.61214 Z85.00000 E1.72021 F2400.00000
G1 X144.27086 Y182.34298 Z85.00000 E0.52511 F2400.00000
G1 X145.15302 Y130.22283 Z85.00000 E1.72021 F2400.00000
G1 X144.78000 Y129.83701 Z85.00000 E0.01771 F2400.00000
G1 X144.88200 Y129.83800 Z85.00000 E0.00330 F2400.00000
; Layers: 715
G0 X144.88200 Y129.83800 Z85.20000 F2400.00000
G1 X150.93600 Y129.94099 Z85.20000 E0.19981 F2400.00000
G1 X161.55299 Y130.12000 Z85.20000 E0.35041 F2400.00000
G1 X160.65800 Y183.00000 Z85.20000 E1.74529 F2400.00000
G1 X143.98700 Y182.71800 Z85.20000 E0.55022 F2400.00000
G1 X144.88200 Y129.83800 Z85.20000 E1.74529 F2400.00000
G1 X145.62805 Y130.60980 Z85.20000 E0.03542 F2400.00000
G1 X150.92315 Y130.69989 Z85.20000 E0.17476 F2400.00000
G1 X160.78126 Y130.86609 Z85.20000 E0.32536 F2400.00000
G1 X159.91196 Y182.22827 Z85.20000 E1.69519 F2400.00000
G1 X144.75874 Y181.97195 Z85.20000 E0.50013 F2400.00000
G1 X145.62805 Y130.60980 Z85.20000 E1.69519 F2400.00000
G1 X145.25503 Y130.22390 Z85.20000 E0.01771 F2400.00000
G1 X150.92958 Y130.32044 Z85.20000 E0.18729 F2400.00000
G1 X161.16713 Y130.49304 Z85.20000 E0.33789 F2400.00000
G1 X160.28498 Y182.61414 Z85.20000 E1.72024 F2400.00000
G1 X144.37287 Y182.34498 Z85.20000 E0.52517 F2400.00000
G1 X145.25503 Y130.22390 Z85.20000 E1.72024 F2400.00000
G1 X144.88200 Y129.83800 Z85.20000 E0.01771 F2400.00000
G1 X147.59106 Y129.88409 Z85.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 716
G0 X144.88200 Y129.83800 Z85.60000 F20000.00000
G0 X114.32200 Y129.32100 Z85.60000 F20000.00000
G0 X114.32200 Y129.32100 Z85.40000 F20000.00000
G0 X114.32200 Y129.32100 Z85.20000 F20000.00000
; Layers: 717
G0 X114.32200 Y129.32100 Z85.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.42700 Y182.20100 Z85.20000 E1.74529 F2400.00000
G1 X94.77000 Y181.88499 Z85.20000 E0.61577 F2400.00000
G1 X95.66500 Y129.00500 Z85.20000 E1.74529 F2400.00000
G1 X104.57500 Y129.15601 Z85.20000 E0.29407 F2400.00000
G1 X114.32200 Y129.32100 Z85.20000 E0.32170 F2400.00000
G1 X113.55026 Y130.06704 Z85.20000 E0.03542 F2400.00000
G1 X112.68096 Y181.42926 Z85.20000 E1.69520 F2400.00000
G1 X95.54173 Y181.13896 Z85.20000 E0.56568 F2400.00000
G1 X96.41105 Y129.77676 Z85.20000 E1.69520 F2400.00000
G1 X104.56214 Y129.91490 Z85.20000 E0.26902 F2400.00000
G1 X113.55026 Y130.06704 Z85.20000 E0.29665 F2400.00000
G1 X113.93613 Y129.69402 Z85.20000 E0.01771 F2400.00000
G1 X113.05398 Y181.81513 Z85.20000 E1.72024 F2400.00000
G1 X95.15586 Y181.51198 Z85.20000 E0.59072 F2400.00000
G1 X96.03802 Y129.39088 Z85.20000 E1.72024 F2400.00000
G1 X104.56857 Y129.53545 Z85.20000 E0.28155 F2400.00000
G1 X113.93613 Y129.69402 Z85.20000 E0.30917 F2400.00000
G1 X114.32200 Y129.32100 Z85.20000 E0.01771 F2400.00000
G1 X114.22000 Y129.31900 Z85.20000 E0.00330 F2400.00000
; Layers: 718
G0 X114.22000 Y129.31900 Z85.40000 F2400.00000
G1 X113.32500 Y182.19901 Z85.40000 E1.74529 F2400.00000
G1 X94.66500 Y181.88300 Z85.40000 E0.61587 F2400.00000
G1 X95.55900 Y129.00400 Z85.40000 E1.74526 F2400.00000
G1 X104.59400 Y129.15700 Z85.40000 E0.29820 F2400.00000
G1 X114.22000 Y129.31900 Z85.40000 E0.31770 F2400.00000
G1 X113.44826 Y130.06512 Z85.40000 E0.03542 F2400.00000
G1 X112.57895 Y181.42726 Z85.40000 E1.69519 F2400.00000
G1 X95.43672 Y181.13696 Z85.40000 E0.56577 F2400.00000
G1 X96.30506 Y129.77574 Z85.40000 E1.69516 F2400.00000
G1 X104.58119 Y129.91589 Z85.40000 E0.27315 F2400.00000
G1 X113.44826 Y130.06512 Z85.40000 E0.29265 F2400.00000
G1 X113.83413 Y129.69206 Z85.40000 E0.01771 F2400.00000
G1 X112.95197 Y181.81313 Z85.40000 E1.72024 F2400.00000
G1 X95.05086 Y181.50998 Z85.40000 E0.59082 F2400.00000
G1 X95.93203 Y129.38987 Z85.40000 E1.72021 F2400.00000
G1 X104.58760 Y129.53644 Z85.40000 E0.28567 F2400.00000
G1 X113.83413 Y129.69206 Z85.40000 E0.30518 F2400.00000
G1 X114.22000 Y129.31900 Z85.40000 E0.01771 F2400.00000
G1 X114.17415 Y132.02806 Z85.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 719
G0 X114.22000 Y129.31900 Z85.80000 F20000.00000
G0 X144.98399 Y129.84000 Z85.80000 F20000.00000
G0 X144.98399 Y129.84000 Z85.60000 F20000.00000
G0 X144.98399 Y129.84000 Z85.40000 F20000.00000
; Layers: 720
; --- LbL -> Helical Transition Wedge (extrude 0 -> 1) ---
G0 X144.98399 Y129.84000 Z85.30000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.96201 Y129.94099 Z85.30146 E0.10009 F2400.00000
G1 X161.65800 Y130.12199 Z85.30406 E0.18368 F2400.00000
G1 X160.76300 Y183.00200 Z85.31695 E1.02055 F2400.00000
G1 X144.08900 Y182.72000 Z85.32101 E0.33298 F2400.00000
G1 X144.98399 Y129.84000 Z85.33390 E1.16846 F2400.00000
G1 X145.73004 Y130.61171 Z85.33416 E0.02376 F2400.00000
G1 X150.94917 Y130.69989 Z85.33543 E0.11664 F2400.00000
G1 X160.88627 Y130.86804 Z85.33786 E0.22606 F2400.00000
G1 X160.01695 Y182.23027 Z85.35037 E1.27453 F2400.00000
G1 X144.86074 Y181.97394 Z85.35406 E0.38533 F2400.00000
G1 X145.73004 Y130.61171 Z85.36658 E1.41192 F2400.00000
G1 X145.35702 Y130.22585 Z85.36671 E0.01476 F2400.00000
G1 X150.95559 Y130.32044 Z85.36808 E0.15528 F2400.00000
G1 X161.27214 Y130.49502 Z85.37059 E0.29042 F2400.00000
G1 X160.38998 Y182.61614 Z85.38329 E1.57651 F2400.00000
G1 X144.47487 Y182.34697 Z85.38717 E0.49157 F2400.00000
G1 X145.35702 Y130.22585 Z85.39987 E1.71912 F2400.00000
G1 X144.98399 Y129.84000 Z85.40000 E0.01771 F2400.00000
G1 X145.08501 Y129.84200 Z85.40000 E0.00327 F2400.00000
; Layers: 721
G0 X145.08501 Y129.84200 Z85.40000 F2400.00000
G1 X150.98801 Y129.94200 Z85.40288 E0.09881 F2400.00000
G1 X161.76300 Y130.12399 Z85.40813 E0.18504 F2400.00000
G1 X160.86800 Y183.00400 Z85.43390 E1.02055 F2400.00000
G1 X144.19099 Y182.72099 Z85.44203 E0.33304 F2400.00000
G1 X145.08501 Y129.84200 Z85.46780 E1.16844 F2400.00000
G1 X145.83107 Y130.61374 Z85.46832 E0.02376 F2400.00000
G1 X150.97517 Y130.70089 Z85.47083 E0.11495 F2400.00000
G1 X160.99126 Y130.87007 Z85.47571 E0.22786 F2400.00000
G1 X160.12195 Y182.23223 Z85.50074 E1.27453 F2400.00000
G1 X144.96272 Y181.97498 Z85.50813 E0.38541 F2400.00000
G1 X145.83107 Y130.61374 Z85.53316 E1.41190 F2400.00000
G1 X145.45804 Y130.22787 Z85.53342 E0.01476 F2400.00000
G1 X150.98159 Y130.32145 Z85.53611 E0.15319 F2400.00000
G1 X161.37713 Y130.49703 Z85.54118 E0.29265 F2400.00000
G1 X160.49497 Y182.61811 Z85.56658 E1.57652 F2400.00000
G1 X144.57685 Y182.34799 Z85.57434 E0.49167 F2400.00000
G1 X145.45804 Y130.22787 Z85.59974 E1.71909 F2400.00000
G1 X145.08501 Y129.84200 Z85.60000 E0.01771 F2400.00000
G1 X145.18700 Y129.84300 Z85.60000 E0.00330 F2400.00000
; Layers: 722
G0 X145.18700 Y129.84300 Z85.60000 F2400.00000
G1 X151.01401 Y129.94200 Z85.60284 E0.19232 F2400.00000
G1 X161.86700 Y130.12601 Z85.60813 E0.35820 F2400.00000
G1 X160.97200 Y183.00500 Z85.63390 E1.74526 F2400.00000
G1 X144.29201 Y182.72301 Z85.64203 E0.55052 F2400.00000
G1 X145.18700 Y129.84300 Z85.66780 E1.74529 F2400.00000
G1 X145.93304 Y130.61479 Z85.66832 E0.03542 F2400.00000
G1 X151.00113 Y130.70089 Z85.67079 E0.16727 F2400.00000
G1 X161.09527 Y130.87203 Z85.67571 E0.33315 F2400.00000
G1 X160.22595 Y182.23328 Z85.70074 E1.69516 F2400.00000
G1 X145.06374 Y181.97695 Z85.70813 E0.50042 F2400.00000
G1 X145.93304 Y130.61479 Z85.73316 E1.69519 F2400.00000
G1 X145.56002 Y130.22889 Z85.73342 E0.01771 F2400.00000
G1 X151.00757 Y130.32145 Z85.73608 E0.17980 F2400.00000
G1 X161.48114 Y130.49902 Z85.74118 E0.34568 F2400.00000
G1 X160.59898 Y182.61914 Z85.76658 E1.72021 F2400.00000
G1 X144.67788 Y182.34998 Z85.77434 E0.52547 F2400.00000
G1 X145.56002 Y130.22889 Z85.79974 E1.72024 F2400.00000
G1 X145.18700 Y129.84300 Z85.80000 E0.01771 F2400.00000
G1 X145.28900 Y129.84500 Z85.80000 E0.00330 F2400.00000
; Layers: 723
G0 X145.28900 Y129.84500 Z85.80000 F2400.00000
G1 X151.03999 Y129.94299 Z85.80280 E0.18981 F2400.00000
G1 X161.97200 Y130.12801 Z85.80813 E0.36081 F2400.00000
G1 X161.07700 Y183.00700 Z85.83390 E1.74526 F2400.00000
G1 X144.39400 Y182.72501 Z85.84203 E0.55062 F2400.00000
G1 X145.28900 Y129.84500 Z85.86780 E1.74529 F2400.00000
G1 X146.03505 Y130.61682 Z85.86832 E0.03542 F2400.00000
G1 X151.02711 Y130.70188 Z85.87075 E0.16476 F2400.00000
G1 X161.20026 Y130.87405 Z85.87571 E0.33576 F2400.00000
G1 X160.33095 Y182.23528 Z85.90074 E1.69516 F2400.00000
G1 X145.16573 Y181.97894 Z85.90813 E0.50052 F2400.00000
G1 X146.03505 Y130.61682 Z85.93316 E1.69519 F2400.00000
G1 X145.66202 Y130.23091 Z85.93342 E0.01771 F2400.00000
G1 X151.03355 Y130.32244 Z85.93604 E0.17729 F2400.00000
G1 X161.58613 Y130.50103 Z85.94118 E0.34829 F2400.00000
G1 X160.70397 Y182.62114 Z85.96658 E1.72021 F2400.00000
G1 X144.77987 Y182.35197 Z85.97434 E0.52557 F2400.00000
G1 X145.66202 Y130.23091 Z85.99974 E1.72024 F2400.00000
G1 X145.28900 Y129.84500 Z86.00000 E0.01771 F2400.00000
G1 X145.39101 Y129.84700 Z86.00000 E0.00330 F2400.00000
; Layers: 724
G0 X145.39101 Y129.84700 Z86.00000 F2400.00000
G1 X151.06500 Y129.94299 Z86.00276 E0.18727 F2400.00000
G1 X162.07600 Y130.12900 Z86.00813 E0.36341 F2400.00000
G1 X161.18201 Y183.00900 Z86.03390 E1.74529 F2400.00000
G1 X144.49600 Y182.72701 Z86.04203 E0.55072 F2400.00000
G1 X145.39101 Y129.84700 Z86.06779 E1.74529 F2400.00000
G1 X146.13705 Y130.61873 Z86.06832 E0.03542 F2400.00000
G1 X151.05217 Y130.70188 Z86.07071 E0.16222 F2400.00000
G1 X161.30428 Y130.87507 Z86.07571 E0.33837 F2400.00000
G1 X160.43595 Y182.23729 Z86.10074 E1.69520 F2400.00000
G1 X145.26774 Y181.98094 Z86.10813 E0.50062 F2400.00000
G1 X146.13705 Y130.61873 Z86.13316 E1.69520 F2400.00000
G1 X145.76403 Y130.23287 Z86.13342 E0.01771 F2400.00000
G1 X151.05859 Y130.32244 Z86.13600 E0.17475 F2400.00000
G1 X161.69014 Y130.50203 Z86.14118 E0.35089 F2400.00000
G1 X160.80898 Y182.62314 Z86.16658 E1.72024 F2400.00000
G1 X144.88187 Y182.35397 Z86.17434 E0.52567 F2400.00000
G1 X145.76403 Y130.23287 Z86.19974 E1.72024 F2400.00000
G1 X145.39101 Y129.84700 Z86.20000 E0.01771 F2400.00000
G1 X145.49300 Y129.84900 Z86.20000 E0.00330 F2400.00000
; Layers: 725
G0 X145.49300 Y129.84900 Z86.20000 F2400.00000
G1 X151.09100 Y129.94299 Z86.20273 E0.18476 F2400.00000
G1 X162.18100 Y130.13100 Z86.20813 E0.36602 F2400.00000
G1 X161.28600 Y183.01100 Z86.23390 E1.74529 F2400.00000
G1 X144.59801 Y182.72800 Z86.24203 E0.55078 F2400.00000
G1 X145.49300 Y129.84900 Z86.26780 E1.74526 F2400.00000
G1 X146.23904 Y130.62063 Z86.26832 E0.03542 F2400.00000
G1 X151.07820 Y130.70189 Z86.27068 E0.15971 F2400.00000
G1 X161.40926 Y130.87702 Z86.27571 E0.34097 F2400.00000
G1 X160.53995 Y182.23924 Z86.30074 E1.69520 F2400.00000
G1 X145.36974 Y181.98198 Z86.30813 E0.50069 F2400.00000
G1 X146.23904 Y130.62063 Z86.33316 E1.69517 F2400.00000
G1 X145.86602 Y130.23482 Z86.33342 E0.01771 F2400.00000
G1 X151.08460 Y130.32244 Z86.33596 E0.17224 F2400.00000
G1 X161.79513 Y130.50401 Z86.34118 E0.35350 F2400.00000
G1 X160.91297 Y182.62512 Z86.36658 E1.72024 F2400.00000
G1 X144.98387 Y182.35499 Z86.37434 E0.52574 F2400.00000
G1 X145.86602 Y130.23482 Z86.39974 E1.72021 F2400.00000
G1 X145.49300 Y129.84900 Z86.40000 E0.01771 F2400.00000
G1 X145.59399 Y129.85001 Z86.40000 E0.00327 F2400.00000
; Layers: 726
G0 X145.59399 Y129.85001 Z86.40000 F2400.00000
G1 X151.11700 Y129.94400 Z86.40269 E0.18229 F2400.00000
G1 X162.28600 Y130.13300 Z86.40813 E0.36863 F2400.00000
G1 X161.39101 Y183.01199 Z86.43390 E1.74526 F2400.00000
G1 X144.69901 Y182.73000 Z86.44203 E0.55091 F2400.00000
G1 X145.59399 Y129.85001 Z86.46780 E1.74529 F2400.00000
G1 X146.34004 Y130.62181 Z86.46832 E0.03542 F2400.00000
G1 X151.10413 Y130.70289 Z86.47064 E0.15724 F2400.00000
G1 X161.51426 Y130.87905 Z86.47571 E0.34358 F2400.00000
G1 X160.64496 Y182.24028 Z86.50074 E1.69516 F2400.00000
G1 X145.47074 Y181.98393 Z86.50813 E0.50082 F2400.00000
G1 X146.34004 Y130.62181 Z86.53316 E1.69519 F2400.00000
G1 X145.96702 Y130.23591 Z86.53342 E0.01771 F2400.00000
G1 X151.11057 Y130.32345 Z86.53593 E0.16976 F2400.00000
G1 X161.90013 Y130.50602 Z86.54118 E0.35611 F2400.00000
G1 X161.01798 Y182.62614 Z86.56658 E1.72021 F2400.00000
G1 X145.08487 Y182.35696 Z86.57434 E0.52587 F2400.00000
G1 X145.96702 Y130.23591 Z86.59974 E1.72024 F2400.00000
G1 X145.59399 Y129.85001 Z86.60000 E0.01771 F2400.00000
G1 X145.69600 Y129.85201 Z86.60000 E0.00330 F2400.00000
; Layers: 727
G0 X145.69600 Y129.85201 Z86.60000 F2400.00000
G1 X151.14301 Y129.94400 Z86.60266 E0.17978 F2400.00000
G1 X162.39000 Y130.13499 Z86.60814 E0.37120 F2400.00000
G1 X161.49500 Y183.01401 Z86.63390 E1.74526 F2400.00000
G1 X144.80099 Y182.73199 Z86.64204 E0.55098 F2400.00000
G1 X145.69600 Y129.85201 Z86.66780 E1.74529 F2400.00000
G1 X146.44205 Y130.62371 Z86.66832 E0.03542 F2400.00000
G1 X151.13015 Y130.70289 Z86.67061 E0.15473 F2400.00000
G1 X161.61826 Y130.88100 Z86.67572 E0.34616 F2400.00000
G1 X160.74895 Y182.24230 Z86.70074 E1.69517 F2400.00000
G1 X145.57273 Y181.98592 Z86.70814 E0.50089 F2400.00000
G1 X146.44205 Y130.62371 Z86.73316 E1.69520 F2400.00000
G1 X146.06902 Y130.23786 Z86.73342 E0.01771 F2400.00000
G1 X151.13658 Y130.32345 Z86.73589 E0.16725 F2400.00000
G1 X162.00413 Y130.50800 Z86.74119 E0.35868 F2400.00000
G1 X161.12197 Y182.62815 Z86.76658 E1.72021 F2400.00000
G1 X145.18686 Y182.35896 Z86.77435 E0.52593 F2400.00000
G1 X146.06902 Y130.23786 Z86.79974 E1.72024 F2400.00000
G1 X145.69600 Y129.85201 Z86.80000 E0.01771 F2400.00000
G1 X145.79800 Y129.85400 Z86.80000 E0.00330 F2400.00000
; Layers: 728
G0 X145.79800 Y129.85400 Z86.80000 F2400.00000
G1 X151.16901 Y129.94501 Z86.80262 E0.17727 F2400.00000
G1 X162.49500 Y130.13600 Z86.80813 E0.37381 F2400.00000
G1 X161.60001 Y183.01601 Z86.83390 E1.74529 F2400.00000
G1 X144.90300 Y182.73300 Z86.84203 E0.55108 F2400.00000
G1 X145.79800 Y129.85400 Z86.86780 E1.74526 F2400.00000
G1 X146.54405 Y130.62575 Z86.86832 E0.03542 F2400.00000
G1 X151.15618 Y130.70390 Z86.87057 E0.15222 F2400.00000
G1 X161.72326 Y130.88210 Z86.87572 E0.34876 F2400.00000
G1 X160.85396 Y182.24425 Z86.90074 E1.69519 F2400.00000
G1 X145.67474 Y181.98697 Z86.90814 E0.50099 F2400.00000
G1 X146.54405 Y130.62575 Z86.93316 E1.69516 F2400.00000
G1 X146.17103 Y130.23988 Z86.93342 E0.01771 F2400.00000
G1 X151.16259 Y130.32445 Z86.93585 E0.16475 F2400.00000
G1 X162.10913 Y130.50905 Z86.94119 E0.36129 F2400.00000
G1 X161.22698 Y182.63013 Z86.96658 E1.72024 F2400.00000
G1 X145.28887 Y182.35999 Z86.97434 E0.52603 F2400.00000
G1 X146.17103 Y130.23988 Z86.99974 E1.72021 F2400.00000
G1 X145.79800 Y129.85400 Z87.00000 E0.01771 F2400.00000
G1 X145.89999 Y129.85600 Z87.00000 E0.00330 F2400.00000
; Layers: 729
G0 X145.89999 Y129.85600 Z87.00000 F2400.00000
G1 X151.19501 Y129.94501 Z87.00258 E0.17476 F2400.00000
G1 X162.60001 Y130.13800 Z87.00813 E0.37642 F2400.00000
G1 X161.70500 Y183.01801 Z87.03390 E1.74529 F2400.00000
G1 X145.00500 Y182.73500 Z87.04203 E0.55118 F2400.00000
G1 X145.89999 Y129.85600 Z87.06779 E1.74526 F2400.00000
G1 X146.64604 Y130.62765 Z87.06832 E0.03542 F2400.00000
G1 X151.18221 Y130.70390 Z87.07053 E0.14971 F2400.00000
G1 X161.82827 Y130.88405 Z87.07571 E0.35137 F2400.00000
G1 X160.95896 Y182.24625 Z87.10074 E1.69520 F2400.00000
G1 X145.77674 Y181.98897 Z87.10813 E0.50109 F2400.00000
G1 X146.64604 Y130.62765 Z87.13316 E1.69517 F2400.00000
G1 X146.27302 Y130.24183 Z87.13342 E0.01771 F2400.00000
G1 X151.18861 Y130.32445 Z87.13581 E0.16224 F2400.00000
G1 X162.21414 Y130.51103 Z87.14118 E0.36389 F2400.00000
G1 X161.33198 Y182.63213 Z87.16658 E1.72024 F2400.00000
G1 X145.39087 Y182.36199 Z87.17434 E0.52613 F2400.00000
G1 X146.27302 Y130.24183 Z87.19974 E1.72021 F2400.00000
G1 X145.89999 Y129.85600 Z87.20000 E0.01771 F2400.00000
G1 X146.00101 Y129.85699 Z87.20000 E0.00327 F2400.00000
; Layers: 730
G0 X146.00101 Y129.85699 Z87.20000 F2400.00000
G1 X151.22099 Y129.94600 Z87.20254 E0.17228 F2400.00000
G1 X162.70399 Y130.14000 Z87.20814 E0.37899 F2400.00000
G1 X161.80901 Y183.02000 Z87.23390 E1.74529 F2400.00000
G1 X145.10699 Y182.73700 Z87.24204 E0.55125 F2400.00000
G1 X146.00101 Y129.85699 Z87.26780 E1.74529 F2400.00000
G1 X146.74707 Y130.62883 Z87.26832 E0.03542 F2400.00000
G1 X151.20811 Y130.70489 Z87.27049 E0.14724 F2400.00000
G1 X161.93226 Y130.88607 Z87.27572 E0.35395 F2400.00000
G1 X161.06296 Y182.24825 Z87.30074 E1.69520 F2400.00000
G1 X145.87872 Y181.99097 Z87.30814 E0.50115 F2400.00000
G1 X146.74707 Y130.62883 Z87.33316 E1.69519 F2400.00000
G1 X146.37404 Y130.24291 Z87.33342 E0.01771 F2400.00000
G1 X151.21455 Y130.32544 Z87.33578 E0.15976 F2400.00000
G1 X162.31813 Y130.51303 Z87.34119 E0.36647 F2400.00000
G1 X161.43598 Y182.63413 Z87.36658 E1.72024 F2400.00000
G1 X145.49286 Y182.36398 Z87.37435 E0.52620 F2400.00000
G1 X146.37404 Y130.24291 Z87.39974 E1.72024 F2400.00000
G1 X146.00101 Y129.85699 Z87.40000 E0.01771 F2400.00000
G1 X146.10300 Y129.85899 Z87.40000 E0.00330 F2400.00000
; Layers: 731
G0 X146.10300 Y129.85899 Z87.40000 F2400.00000
G1 X151.24600 Y129.94600 Z87.40250 E0.16974 F2400.00000
G1 X162.80901 Y130.14200 Z87.40814 E0.38163 F2400.00000
G1 X161.91400 Y183.02100 Z87.43390 E1.74526 F2400.00000
G1 X145.20799 Y182.73900 Z87.44203 E0.55138 F2400.00000
G1 X146.10300 Y129.85899 Z87.46780 E1.74529 F2400.00000
G1 X146.84904 Y130.63072 Z87.46832 E0.03542 F2400.00000
G1 X151.23315 Y130.70489 Z87.47045 E0.14470 F2400.00000
G1 X162.03727 Y130.88803 Z87.47572 E0.35659 F2400.00000
G1 X161.16795 Y182.24929 Z87.50074 E1.69516 F2400.00000
G1 X145.97973 Y181.99292 Z87.50814 E0.50128 F2400.00000
G1 X146.84904 Y130.63072 Z87.53316 E1.69520 F2400.00000
G1 X146.47602 Y130.24486 Z87.53342 E0.01771 F2400.00000
G1 X151.23958 Y130.32544 Z87.53574 E0.15722 F2400.00000
G1 X162.42314 Y130.51501 Z87.54119 E0.36911 F2400.00000
G1 X161.54098 Y182.63515 Z87.56658 E1.72021 F2400.00000
G1 X145.59386 Y182.36596 Z87.57435 E0.52633 F2400.00000
G1 X146.47602 Y130.24486 Z87.59974 E1.72024 F2400.00000
G1 X146.10300 Y129.85899 Z87.60000 E0.01771 F2400.00000
G1 X146.20500 Y129.86099 Z87.60000 E0.00330 F2400.00000
; Layers: 732
G0 X146.20500 Y129.86099 Z87.60000 F2400.00000
G1 X151.27200 Y129.94600 Z87.60247 E0.16723 F2400.00000
G1 X162.91299 Y130.14301 Z87.60814 E0.38421 F2400.00000
G1 X162.01801 Y183.02299 Z87.63390 E1.74529 F2400.00000
G1 X145.31000 Y182.74001 Z87.64204 E0.55144 F2400.00000
G1 X146.20500 Y129.86099 Z87.66780 E1.74526 F2400.00000
G1 X146.95105 Y130.63262 Z87.66832 E0.03542 F2400.00000
G1 X151.25922 Y130.70489 Z87.67042 E0.14219 F2400.00000
G1 X162.14126 Y130.88905 Z87.67572 E0.35916 F2400.00000
G1 X161.27196 Y182.25125 Z87.70074 E1.69520 F2400.00000
G1 X146.08173 Y181.99397 Z87.70814 E0.50135 F2400.00000
G1 X146.95105 Y130.63262 Z87.73316 E1.69517 F2400.00000
G1 X146.57803 Y130.24680 Z87.73342 E0.01771 F2400.00000
G1 X151.26561 Y130.32545 Z87.73571 E0.15471 F2400.00000
G1 X162.52713 Y130.51603 Z87.74119 E0.37168 F2400.00000
G1 X161.64498 Y182.63712 Z87.76658 E1.72024 F2400.00000
G1 X145.69587 Y182.36699 Z87.77435 E0.52640 F2400.00000
G1 X146.57803 Y130.24680 Z87.79974 E1.72021 F2400.00000
G1 X146.20500 Y129.86099 Z87.80000 E0.01771 F2400.00000
G1 X146.30701 Y129.86200 Z87.80000 E0.00330 F2400.00000
; Layers: 733
G0 X146.30701 Y129.86200 Z87.80000 F2400.00000
G1 X151.29800 Y129.94701 Z87.80243 E0.16473 F2400.00000
G1 X163.01801 Y130.14500 Z87.80814 E0.38682 F2400.00000
G1 X162.12300 Y183.02499 Z87.83390 E1.74529 F2400.00000
G1 X145.41200 Y182.74200 Z87.84204 E0.55154 F2400.00000
G1 X146.30701 Y129.86200 Z87.86780 E1.74529 F2400.00000
G1 X147.05305 Y130.63382 Z87.86832 E0.03542 F2400.00000
G1 X151.28513 Y130.70590 Z87.87038 E0.13968 F2400.00000
G1 X162.24627 Y130.89107 Z87.87572 E0.36177 F2400.00000
G1 X161.37695 Y182.25325 Z87.90074 E1.69519 F2400.00000
G1 X146.18374 Y181.99596 Z87.90814 E0.50145 F2400.00000
G1 X147.05305 Y130.63382 Z87.93316 E1.69519 F2400.00000
G1 X146.68003 Y130.24791 Z87.93342 E0.01771 F2400.00000
G1 X151.29157 Y130.32645 Z87.93567 E0.15220 F2400.00000
G1 X162.63214 Y130.51804 Z87.94119 E0.37429 F2400.00000
G1 X161.74998 Y182.63912 Z87.96658 E1.72024 F2400.00000
G1 X145.79787 Y182.36898 Z87.97435 E0.52650 F2400.00000
G1 X146.68003 Y130.24791 Z87.99974 E1.72024 F2400.00000
G1 X146.30701 Y129.86200 Z88.00000 E0.01771 F2400.00000
G1 X146.40900 Y129.86400 Z88.00000 E0.00330 F2400.00000
; Layers: 734
G0 X146.40900 Y129.86400 Z88.00000 F2400.00000
G1 X151.32401 Y129.94701 Z88.00239 E0.16222 F2400.00000
G1 X163.12300 Y130.14700 Z88.00814 E0.38942 F2400.00000
G1 X162.22800 Y183.02699 Z88.03390 E1.74529 F2400.00000
G1 X145.51401 Y182.74400 Z88.04204 E0.55164 F2400.00000
G1 X146.40900 Y129.86400 Z88.06779 E1.74529 F2400.00000
G1 X147.15504 Y130.63571 Z88.06832 E0.03542 F2400.00000
G1 X151.31117 Y130.70590 Z88.07034 E0.13717 F2400.00000
G1 X162.35127 Y130.89303 Z88.07572 E0.36438 F2400.00000
G1 X161.48195 Y182.25525 Z88.10074 E1.69520 F2400.00000
G1 X146.28574 Y181.99796 Z88.10814 E0.50155 F2400.00000
G1 X147.15504 Y130.63571 Z88.13316 E1.69520 F2400.00000
G1 X146.78202 Y130.24985 Z88.13342 E0.01771 F2400.00000
G1 X151.31759 Y130.32645 Z88.13563 E0.14969 F2400.00000
G1 X162.73713 Y130.52002 Z88.14119 E0.37690 F2400.00000
G1 X161.85497 Y182.64112 Z88.16658 E1.72024 F2400.00000
G1 X145.89988 Y182.37098 Z88.17435 E0.52659 F2400.00000
G1 X146.78202 Y130.24985 Z88.19974 E1.72024 F2400.00000
G1 X146.40900 Y129.86400 Z88.20000 E0.01771 F2400.00000
G1 X146.50999 Y129.86600 Z88.20000 E0.00327 F2400.00000
; Layers: 735
G0 X146.50999 Y129.86600 Z88.20000 F2400.00000
G1 X151.35001 Y129.94800 Z88.20236 E0.15974 F2400.00000
G1 X163.22701 Y130.14900 Z88.20814 E0.39200 F2400.00000
G1 X162.33200 Y183.02800 Z88.23390 E1.74526 F2400.00000
G1 X145.61501 Y182.74500 Z88.24204 E0.55174 F2400.00000
G1 X146.50999 Y129.86600 Z88.26780 E1.74526 F2400.00000
G1 X147.25604 Y130.63775 Z88.26832 E0.03542 F2400.00000
G1 X151.33716 Y130.70689 Z88.27031 E0.13470 F2400.00000
G1 X162.45527 Y130.89505 Z88.27572 E0.36695 F2400.00000
G1 X161.58595 Y182.25626 Z88.30074 E1.69516 F2400.00000
G1 X146.38674 Y181.99895 Z88.30814 E0.50165 F2400.00000
G1 X147.25604 Y130.63775 Z88.33316 E1.69516 F2400.00000
G1 X146.88302 Y130.25187 Z88.33342 E0.01771 F2400.00000
G1 X151.34358 Y130.32744 Z88.33559 E0.14722 F2400.00000
G1 X162.84114 Y130.52203 Z88.34119 E0.37947 F2400.00000
G1 X161.95898 Y182.64213 Z88.36658 E1.72021 F2400.00000
G1 X146.00087 Y182.37197 Z88.37435 E0.52669 F2400.00000
G1 X146.88302 Y130.25187 Z88.39974 E1.72021 F2400.00000
G1 X146.50999 Y129.86600 Z88.40000 E0.01771 F2400.00000
G1 X146.61200 Y129.86800 Z88.40000 E0.00330 F2400.00000
; Layers: 736
G0 X146.61200 Y129.86800 Z88.40000 F2400.00000
G1 X151.37601 Y129.94800 Z88.40232 E0.15723 F2400.00000
G1 X163.33200 Y130.15100 Z88.40814 E0.39460 F2400.00000
G1 X162.43700 Y183.03000 Z88.43390 E1.74526 F2400.00000
G1 X145.71700 Y182.74699 Z88.44204 E0.55184 F2400.00000
G1 X146.61200 Y129.86800 Z88.46780 E1.74526 F2400.00000
G1 X147.35805 Y130.63963 Z88.46832 E0.03542 F2400.00000
G1 X151.36319 Y130.70689 Z88.47027 E0.13219 F2400.00000
G1 X162.56027 Y130.89701 Z88.47572 E0.36956 F2400.00000
G1 X161.69095 Y182.25826 Z88.50074 E1.69516 F2400.00000
G1 X146.48873 Y182.00095 Z88.50814 E0.50175 F2400.00000
G1 X147.35805 Y130.63963 Z88.53316 E1.69517 F2400.00000
G1 X146.98502 Y130.25381 Z88.53342 E0.01771 F2400.00000
G1 X151.36960 Y130.32744 Z88.53555 E0.14471 F2400.00000
G1 X162.94613 Y130.52400 Z88.54119 E0.38208 F2400.00000
G1 X162.06397 Y182.64413 Z88.56658 E1.72021 F2400.00000
G1 X146.10286 Y182.37397 Z88.57435 E0.52679 F2400.00000
G1 X146.98502 Y130.25381 Z88.59974 E1.72021 F2400.00000
G1 X146.61200 Y129.86800 Z88.60000 E0.01771 F2400.00000
G1 X146.71400 Y129.86900 Z88.60000 E0.00330 F2400.00000
; Layers: 737
G0 X146.71400 Y129.86900 Z88.60000 F2400.00000
G1 X151.40100 Y129.94901 Z88.60229 E0.15469 F2400.00000
G1 X163.43600 Y130.15199 Z88.60815 E0.39721 F2400.00000
G1 X162.54201 Y183.03200 Z88.63390 E1.74529 F2400.00000
G1 X145.81900 Y182.74899 Z88.64205 E0.55194 F2400.00000
G1 X146.71400 Y129.86900 Z88.66780 E1.74529 F2400.00000
G1 X147.46005 Y130.64085 Z88.66832 E0.03542 F2400.00000
G1 X151.38812 Y130.70790 Z88.67024 E0.12965 F2400.00000
G1 X162.66428 Y130.89808 Z88.67573 E0.37217 F2400.00000
G1 X161.79595 Y182.26026 Z88.70074 E1.69519 F2400.00000
G1 X146.59074 Y182.00294 Z88.70815 E0.50184 F2400.00000
G1 X147.46005 Y130.64085 Z88.73316 E1.69519 F2400.00000
G1 X147.08703 Y130.25493 Z88.73342 E0.01771 F2400.00000
G1 X151.39456 Y130.32845 Z88.73552 E0.14217 F2400.00000
G1 X163.05014 Y130.52504 Z88.74120 E0.38469 F2400.00000
G1 X162.16898 Y182.64613 Z88.76658 E1.72024 F2400.00000
G1 X146.20487 Y182.37597 Z88.77436 E0.52689 F2400.00000
G1 X147.08703 Y130.25493 Z88.79974 E1.72024 F2400.00000
G1 X146.71400 Y129.86900 Z88.80000 E0.01771 F2400.00000
G1 X146.81599 Y129.87100 Z88.80000 E0.00330 F2400.00000
; Layers: 738
G0 X146.81599 Y129.87100 Z88.80000 F2400.00000
G1 X151.42700 Y129.94901 Z88.80225 E0.15219 F2400.00000
G1 X163.54100 Y130.15401 Z88.80815 E0.39982 F2400.00000
G1 X162.64600 Y183.03400 Z88.83390 E1.74529 F2400.00000
G1 X145.92101 Y182.75101 Z88.84204 E0.55200 F2400.00000
G1 X146.81599 Y129.87100 Z88.86780 E1.74529 F2400.00000
G1 X147.56204 Y130.64273 Z88.86832 E0.03542 F2400.00000
G1 X151.41416 Y130.70790 Z88.87020 E0.12714 F2400.00000
G1 X162.76926 Y130.90006 Z88.87573 E0.37477 F2400.00000
G1 X161.89995 Y182.26226 Z88.90074 E1.69520 F2400.00000
G1 X146.69274 Y182.00496 Z88.90815 E0.50191 F2400.00000
G1 X147.56204 Y130.64273 Z88.93316 E1.69520 F2400.00000
G1 X147.18902 Y130.25687 Z88.93342 E0.01771 F2400.00000
G1 X151.42058 Y130.32845 Z88.93548 E0.13966 F2400.00000
G1 X163.15513 Y130.52703 Z88.94120 E0.38730 F2400.00000
G1 X162.27297 Y182.64813 Z88.96658 E1.72024 F2400.00000
G1 X146.30687 Y182.37798 Z88.97436 E0.52696 F2400.00000
G1 X147.18902 Y130.25687 Z88.99974 E1.72024 F2400.00000
G1 X146.81599 Y129.87100 Z89.00000 E0.01771 F2400.00000
G1 X146.91701 Y129.87300 Z89.00000 E0.00327 F2400.00000
; Layers: 739
G0 X146.91701 Y129.87300 Z89.00000 F2400.00000
G1 X151.45300 Y129.95000 Z89.00221 E0.14971 F2400.00000
G1 X163.64600 Y130.15601 Z89.00814 E0.40243 F2400.00000
G1 X162.75101 Y183.03500 Z89.03390 E1.74526 F2400.00000
G1 X146.02299 Y182.75200 Z89.04204 E0.55210 F2400.00000
G1 X146.91701 Y129.87300 Z89.06779 E1.74526 F2400.00000
G1 X147.66307 Y130.64477 Z89.06832 E0.03542 F2400.00000
G1 X151.44015 Y130.70889 Z89.07016 E0.12466 F2400.00000
G1 X162.87426 Y130.90208 Z89.07572 E0.37738 F2400.00000
G1 X162.00496 Y182.26327 Z89.10074 E1.69516 F2400.00000
G1 X146.79472 Y182.00595 Z89.10814 E0.50201 F2400.00000
G1 X147.66307 Y130.64477 Z89.13316 E1.69516 F2400.00000
G1 X147.29004 Y130.25889 Z89.13342 E0.01771 F2400.00000
G1 X151.44658 Y130.32944 Z89.13544 E0.13719 F2400.00000
G1 X163.26013 Y130.52904 Z89.14119 E0.38990 F2400.00000
G1 X162.37798 Y182.64914 Z89.16658 E1.72021 F2400.00000
G1 X146.40886 Y182.37897 Z89.17435 E0.52706 F2400.00000
G1 X147.29004 Y130.25889 Z89.19974 E1.72021 F2400.00000
G1 X146.91701 Y129.87300 Z89.20000 E0.01771 F2400.00000
G1 X147.01900 Y129.87500 Z89.20000 E0.00330 F2400.00000
; Layers: 740
G0 X147.01900 Y129.87500 Z89.20000 F2400.00000
G1 X151.47900 Y129.95000 Z89.20217 E0.14720 F2400.00000
G1 X163.75000 Y130.15800 Z89.20815 E0.40500 F2400.00000
G1 X162.85500 Y183.03700 Z89.23390 E1.74526 F2400.00000
G1 X146.12399 Y182.75400 Z89.24205 E0.55220 F2400.00000
G1 X147.01900 Y129.87500 Z89.26780 E1.74526 F2400.00000
G1 X147.76505 Y130.64665 Z89.26832 E0.03542 F2400.00000
G1 X151.46619 Y130.70889 Z89.27012 E0.12216 F2400.00000
G1 X162.97826 Y130.90403 Z89.27573 E0.37995 F2400.00000
G1 X162.10895 Y182.26527 Z89.30074 E1.69516 F2400.00000
G1 X146.89573 Y182.00794 Z89.30815 E0.50211 F2400.00000
G1 X147.76505 Y130.64665 Z89.33316 E1.69517 F2400.00000
G1 X147.39202 Y130.26083 Z89.33342 E0.01771 F2400.00000
G1 X151.47260 Y130.32944 Z89.33541 E0.13468 F2400.00000
G1 X163.36413 Y130.53102 Z89.34120 E0.39248 F2400.00000
G1 X162.48197 Y182.65114 Z89.36658 E1.72021 F2400.00000
G1 X146.50986 Y182.38097 Z89.37436 E0.52716 F2400.00000
G1 X147.39202 Y130.26083 Z89.39974 E1.72021 F2400.00000
G1 X147.01900 Y129.87500 Z89.40000 E0.01771 F2400.00000
G1 X147.12100 Y129.87601 Z89.40000 E0.00330 F2400.00000
; Layers: 741
G0 X147.12100 Y129.87601 Z89.40000 F2400.00000
G1 X151.50500 Y129.95000 Z89.40213 E0.14469 F2400.00000
G1 X163.85500 Y130.15900 Z89.40815 E0.40761 F2400.00000
G1 X162.96001 Y183.03900 Z89.43390 E1.74529 F2400.00000
G1 X146.22600 Y182.75600 Z89.44205 E0.55230 F2400.00000
G1 X147.12100 Y129.87601 Z89.46779 E1.74529 F2400.00000
G1 X147.86705 Y130.64771 Z89.46832 E0.03542 F2400.00000
G1 X151.49218 Y130.70889 Z89.47008 E0.11965 F2400.00000
G1 X163.08326 Y130.90505 Z89.47573 E0.38256 F2400.00000
G1 X162.21396 Y182.26728 Z89.50074 E1.69520 F2400.00000
G1 X146.99773 Y182.00994 Z89.50815 E0.50221 F2400.00000
G1 X147.86705 Y130.64771 Z89.53316 E1.69520 F2400.00000
G1 X147.49403 Y130.26186 Z89.53342 E0.01771 F2400.00000
G1 X151.49859 Y130.32944 Z89.53537 E0.13217 F2400.00000
G1 X163.46913 Y130.53202 Z89.54120 E0.39508 F2400.00000
G1 X162.58698 Y182.65314 Z89.56658 E1.72024 F2400.00000
G1 X146.61187 Y182.38297 Z89.57436 E0.52725 F2400.00000
G1 X147.49403 Y130.26186 Z89.59974 E1.72024 F2400.00000
G1 X147.12100 Y129.87601 Z89.60000 E0.01771 F2400.00000
G1 X147.22301 Y129.87801 Z89.60000 E0.00330 F2400.00000
; Layers: 742
G0 X147.22301 Y129.87801 Z89.60000 F2400.00000
G1 X151.53101 Y129.95100 Z89.60210 E0.14218 F2400.00000
G1 X163.96001 Y130.16100 Z89.60815 E0.41022 F2400.00000
G1 X163.06500 Y183.04100 Z89.63390 E1.74529 F2400.00000
G1 X146.32800 Y182.75800 Z89.64205 E0.55240 F2400.00000
G1 X147.22301 Y129.87801 Z89.66780 E1.74529 F2400.00000
G1 X147.96905 Y130.64976 Z89.66832 E0.03542 F2400.00000
G1 X151.51817 Y130.70990 Z89.67005 E0.11714 F2400.00000
G1 X163.18827 Y130.90707 Z89.67573 E0.38517 F2400.00000
G1 X162.31896 Y182.26928 Z89.70074 E1.69520 F2400.00000
G1 X147.09974 Y182.01194 Z89.70815 E0.50231 F2400.00000
G1 X147.96905 Y130.64976 Z89.73316 E1.69519 F2400.00000
G1 X147.59603 Y130.26388 Z89.73342 E0.01771 F2400.00000
G1 X151.52459 Y130.33045 Z89.73534 E0.12966 F2400.00000
G1 X163.57414 Y130.53403 Z89.74120 E0.39769 F2400.00000
G1 X162.69198 Y182.65514 Z89.76658 E1.72024 F2400.00000
G1 X146.71387 Y182.38497 Z89.77436 E0.52735 F2400.00000
G1 X147.59603 Y130.26388 Z89.79974 E1.72024 F2400.00000
G1 X147.22301 Y129.87801 Z89.80000 E0.01771 F2400.00000
G1 X147.32500 Y129.88000 Z89.80000 E0.00330 F2400.00000
; Layers: 743
G0 X147.32500 Y129.88000 Z89.80000 F2400.00000
G1 X151.55600 Y129.95100 Z89.80206 E0.13964 F2400.00000
G1 X164.06400 Y130.16299 Z89.80815 E0.41282 F2400.00000
G1 X163.16901 Y183.04300 Z89.83390 E1.74529 F2400.00000
G1 X146.42999 Y182.75900 Z89.84205 E0.55247 F2400.00000
G1 X147.32500 Y129.88000 Z89.86780 E1.74526 F2400.00000
G1 X148.07105 Y130.65163 Z89.86832 E0.03542 F2400.00000
G1 X151.54320 Y130.70990 Z89.87001 E0.11460 F2400.00000
G1 X163.29226 Y130.90902 Z89.87573 E0.38777 F2400.00000
G1 X162.42296 Y182.27123 Z89.90074 E1.69520 F2400.00000
G1 X147.20173 Y182.01299 Z89.90815 E0.50237 F2400.00000
G1 X148.07105 Y130.65163 Z89.93316 E1.69517 F2400.00000
G1 X147.69802 Y130.26582 Z89.93342 E0.01771 F2400.00000
G1 X151.54960 Y130.33045 Z89.93530 E0.12712 F2400.00000
G1 X163.67813 Y130.53601 Z89.94120 E0.40030 F2400.00000
G1 X162.79598 Y182.65712 Z89.96658 E1.72024 F2400.00000
G1 X146.81586 Y182.38599 Z89.97436 E0.52742 F2400.00000
G1 X147.69802 Y130.26582 Z89.99974 E1.72021 F2400.00000
G1 X147.32500 Y129.88000 Z90.00000 E0.01771 F2400.00000
G1 X147.42599 Y129.88100 Z90.00000 E0.00327 F2400.00000
; Layers: 744
G0 X147.42599 Y129.88100 Z90.00000 F2400.00000
G1 X151.58200 Y129.95200 Z90.00202 E0.13717 F2400.00000
G1 X164.16901 Y130.16499 Z90.00815 E0.41543 F2400.00000
G1 X163.27400 Y183.04401 Z90.03389 E1.74526 F2400.00000
G1 X146.53101 Y182.76100 Z90.04205 E0.55260 F2400.00000
G1 X147.42599 Y129.88100 Z90.06779 E1.74529 F2400.00000
G1 X148.17204 Y130.65285 Z90.06832 E0.03542 F2400.00000
G1 X151.56910 Y130.71089 Z90.06997 E0.11212 F2400.00000
G1 X163.39727 Y130.91104 Z90.07573 E0.39039 F2400.00000
G1 X162.52796 Y182.27229 Z90.10074 E1.69516 F2400.00000
G1 X147.30274 Y182.01494 Z90.10815 E0.50250 F2400.00000
G1 X148.17204 Y130.65285 Z90.13316 E1.69519 F2400.00000
G1 X147.79902 Y130.26692 Z90.13342 E0.01771 F2400.00000
G1 X151.57555 Y130.33144 Z90.13526 E0.12464 F2400.00000
G1 X163.78314 Y130.53802 Z90.14120 E0.40291 F2400.00000
G1 X162.90098 Y182.65815 Z90.16658 E1.72021 F2400.00000
G1 X146.91687 Y182.38797 Z90.17436 E0.52755 F2400.00000
G1 X147.79902 Y130.26692 Z90.19974 E1.72024 F2400.00000
G1 X147.42599 Y129.88100 Z90.20000 E0.01771 F2400.00000
G1 X147.52800 Y129.88300 Z90.20000 E0.00330 F2400.00000
; Layers: 745
G0 X147.52800 Y129.88300 Z90.20000 F2400.00000
G1 X151.60800 Y129.95200 Z90.20199 E0.13466 F2400.00000
G1 X164.27299 Y130.16701 Z90.20815 E0.41801 F2400.00000
G1 X163.37801 Y183.04601 Z90.23390 E1.74526 F2400.00000
G1 X146.63300 Y182.76300 Z90.24205 E0.55266 F2400.00000
G1 X147.52800 Y129.88300 Z90.26780 E1.74529 F2400.00000
G1 X148.27405 Y130.65472 Z90.26832 E0.03542 F2400.00000
G1 X151.59514 Y130.71089 Z90.26994 E0.10961 F2400.00000
G1 X163.50126 Y130.91302 Z90.27573 E0.39296 F2400.00000
G1 X162.63196 Y182.27429 Z90.30074 E1.69516 F2400.00000
G1 X147.40473 Y182.01694 Z90.30815 E0.50257 F2400.00000
G1 X148.27405 Y130.65472 Z90.33316 E1.69520 F2400.00000
G1 X147.90102 Y130.26886 Z90.33342 E0.01771 F2400.00000
G1 X151.60157 Y130.33144 Z90.33522 E0.12214 F2400.00000
G1 X163.88713 Y130.54001 Z90.34121 E0.40548 F2400.00000
G1 X163.00498 Y182.66015 Z90.36658 E1.72021 F2400.00000
G1 X147.01886 Y182.38997 Z90.37436 E0.52762 F2400.00000
G1 X147.90102 Y130.26886 Z90.39974 E1.72024 F2400.00000
G1 X147.52800 Y129.88300 Z90.40000 E0.01771 F2400.00000
G1 X147.63000 Y129.88499 Z90.40000 E0.00330 F2400.00000
; Layers: 746
G0 X147.63000 Y129.88499 Z90.40000 F2400.00000
G1 X151.63400 Y129.95300 Z90.40195 E0.13215 F2400.00000
G1 X164.37801 Y130.16800 Z90.40815 E0.42061 F2400.00000
G1 X163.48300 Y183.04800 Z90.43390 E1.74529 F2400.00000
G1 X146.73500 Y182.76401 Z90.44205 E0.55276 F2400.00000
G1 X147.63000 Y129.88499 Z90.46779 E1.74526 F2400.00000
G1 X148.37605 Y130.65678 Z90.46832 E0.03542 F2400.00000
G1 X151.62116 Y130.71189 Z90.46990 E0.10710 F2400.00000
G1 X163.60627 Y130.91409 Z90.47573 E0.39557 F2400.00000
G1 X162.73696 Y182.27624 Z90.50074 E1.69519 F2400.00000
G1 X147.50674 Y182.01798 Z90.50815 E0.50267 F2400.00000
G1 X148.37605 Y130.65678 Z90.53316 E1.69516 F2400.00000
G1 X148.00303 Y130.27089 Z90.53342 E0.01771 F2400.00000
G1 X151.62758 Y130.33245 Z90.53518 E0.11963 F2400.00000
G1 X163.99214 Y130.54104 Z90.54120 E0.40809 F2400.00000
G1 X163.10998 Y182.66212 Z90.56658 E1.72024 F2400.00000
G1 X147.12087 Y182.39100 Z90.57436 E0.52772 F2400.00000
G1 X148.00303 Y130.27089 Z90.59974 E1.72021 F2400.00000
G1 X147.63000 Y129.88499 Z90.60000 E0.01771 F2400.00000
G1 X147.73199 Y129.88699 Z90.60000 E0.00330 F2400.00000
; Layers: 747
G0 X147.73199 Y129.88699 Z90.60000 F2400.00000
G1 X151.66000 Y129.95300 Z90.60192 E0.12964 F2400.00000
G1 X164.48300 Y130.17000 Z90.60816 E0.42322 F2400.00000
G1 X163.58800 Y183.05000 Z90.63390 E1.74529 F2400.00000
G1 X146.83701 Y182.76601 Z90.64206 E0.55286 F2400.00000
G1 X147.73199 Y129.88699 Z90.66780 E1.74526 F2400.00000
G1 X148.47804 Y130.65864 Z90.66832 E0.03542 F2400.00000
G1 X151.64721 Y130.71190 Z90.66986 E0.10460 F2400.00000
G1 X163.71127 Y130.91605 Z90.67574 E0.39817 F2400.00000
G1 X162.84195 Y182.27825 Z90.70074 E1.69520 F2400.00000
G1 X147.60874 Y182.01998 Z90.70816 E0.50277 F2400.00000
G1 X148.47804 Y130.65864 Z90.73316 E1.69517 F2400.00000
G1 X148.10502 Y130.27282 Z90.73342 E0.01771 F2400.00000
G1 X151.65360 Y130.33245 Z90.73515 E0.11712 F2400.00000
G1 X164.09713 Y130.54302 Z90.74121 E0.41070 F2400.00000
G1 X163.21497 Y182.66412 Z90.76658 E1.72024 F2400.00000
G1 X147.22287 Y182.39299 Z90.77437 E0.52782 F2400.00000
G1 X148.10502 Y130.27282 Z90.79974 E1.72021 F2400.00000
G1 X147.73199 Y129.88699 Z90.80000 E0.01771 F2400.00000
G1 X147.83299 Y129.88800 Z90.80000 E0.00327 F2400.00000
; Layers: 748
G0 X147.83299 Y129.88800 Z90.80000 F2400.00000
G1 X151.68600 Y129.95300 Z90.80188 E0.12717 F2400.00000
G1 X164.58701 Y130.17200 Z90.80816 E0.42579 F2400.00000
G1 X163.69200 Y183.05099 Z90.83390 E1.74526 F2400.00000
G1 X146.93900 Y182.76801 Z90.84205 E0.55293 F2400.00000
G1 X147.83299 Y129.88800 Z90.86780 E1.74529 F2400.00000
G1 X148.57905 Y130.65969 Z90.86832 E0.03542 F2400.00000
G1 X151.67316 Y130.71189 Z90.86982 E0.10212 F2400.00000
G1 X163.81527 Y130.91801 Z90.87574 E0.40075 F2400.00000
G1 X162.94595 Y182.27928 Z90.90074 E1.69517 F2400.00000
G1 X147.71072 Y182.02193 Z90.90816 E0.50283 F2400.00000
G1 X148.57905 Y130.65969 Z90.93316 E1.69520 F2400.00000
G1 X148.20602 Y130.27385 Z90.93342 E0.01771 F2400.00000
G1 X151.67958 Y130.33245 Z90.93511 E0.11464 F2400.00000
G1 X164.20114 Y130.54500 Z90.94121 E0.41327 F2400.00000
G1 X163.31898 Y182.66514 Z90.96658 E1.72021 F2400.00000
G1 X147.32486 Y182.39497 Z90.97437 E0.52788 F2400.00000
G1 X148.20602 Y130.27385 Z90.99974 E1.72024 F2400.00000
G1 X147.83299 Y129.88800 Z91.00000 E0.01771 F2400.00000
G1 X147.93500 Y129.89000 Z91.00000 E0.00330 F2400.00000
; Layers: 749
G0 X147.93500 Y129.89000 Z91.00000 F2400.00000
G1 X151.71201 Y129.95399 Z91.00184 E0.12466 F2400.00000
G1 X164.69200 Y130.17400 Z91.00815 E0.42840 F2400.00000
G1 X163.79700 Y183.05299 Z91.03389 E1.74526 F2400.00000
G1 X147.03999 Y182.77000 Z91.04205 E0.55306 F2400.00000
G1 X147.93500 Y129.89000 Z91.06779 E1.74529 F2400.00000
G1 X148.68104 Y130.66175 Z91.06832 E0.03542 F2400.00000
G1 X151.69915 Y130.71289 Z91.06978 E0.09961 F2400.00000
G1 X163.92027 Y130.92002 Z91.07573 E0.40335 F2400.00000
G1 X163.05095 Y182.28129 Z91.10074 E1.69516 F2400.00000
G1 X147.81173 Y182.02393 Z91.10815 E0.50297 F2400.00000
G1 X148.68104 Y130.66175 Z91.13316 E1.69519 F2400.00000
G1 X148.30802 Y130.27587 Z91.13342 E0.01771 F2400.00000
G1 X151.70558 Y130.33344 Z91.13507 E0.11214 F2400.00000
G1 X164.30613 Y130.54701 Z91.14121 E0.41588 F2400.00000
G1 X163.42397 Y182.66714 Z91.16658 E1.72021 F2400.00000
G1 X147.42586 Y182.39697 Z91.17436 E0.52801 F2400.00000
G1 X148.30802 Y130.27587 Z91.19974 E1.72024 F2400.00000
G1 X147.93500 Y129.89000 Z91.20000 E0.01771 F2400.00000
G1 X148.03700 Y129.89200 Z91.20000 E0.00330 F2400.00000
; Layers: 750
G0 X148.03700 Y129.89200 Z91.20000 F2400.00000
G1 X151.73700 Y129.95399 Z91.20180 E0.12212 F2400.00000
G1 X164.79601 Y130.17500 Z91.20816 E0.43101 F2400.00000
G1 X163.90199 Y183.05499 Z91.23390 E1.74529 F2400.00000
G1 X147.14200 Y182.77100 Z91.24206 E0.55316 F2400.00000
G1 X148.03700 Y129.89200 Z91.26780 E1.74526 F2400.00000
G1 X148.78305 Y130.66361 Z91.26832 E0.03542 F2400.00000
G1 X151.72422 Y130.71289 Z91.26975 E0.09707 F2400.00000
G1 X164.02428 Y130.92105 Z91.27574 E0.40596 F2400.00000
G1 X163.15593 Y182.28324 Z91.30074 E1.69519 F2400.00000
G1 X147.91373 Y182.02496 Z91.30816 E0.50306 F2400.00000
G1 X148.78305 Y130.66361 Z91.33316 E1.69517 F2400.00000
G1 X148.41003 Y130.27780 Z91.33342 E0.01771 F2400.00000
G1 X151.73061 Y130.33344 Z91.33504 E0.10959 F2400.00000
G1 X164.41014 Y130.54803 Z91.34121 E0.41848 F2400.00000
G1 X163.52896 Y182.66912 Z91.36658 E1.72024 F2400.00000
G1 X147.52787 Y182.39798 Z91.37437 E0.52811 F2400.00000
G1 X148.41003 Y130.27780 Z91.39974 E1.72021 F2400.00000
G1 X148.03700 Y129.89200 Z91.40000 E0.01771 F2400.00000
G1 X148.13901 Y129.89301 Z91.40000 E0.00330 F2400.00000
; Layers: 751
G0 X148.13901 Y129.89301 Z91.40000 F2400.00000
G1 X151.76300 Y129.95500 Z91.40176 E0.11961 F2400.00000
G1 X164.90100 Y130.17700 Z91.40816 E0.43362 F2400.00000
G1 X164.00600 Y183.05701 Z91.43390 E1.74529 F2400.00000
G1 X147.24400 Y182.77299 Z91.44206 E0.55323 F2400.00000
G1 X148.13901 Y129.89301 Z91.46779 E1.74529 F2400.00000
G1 X148.88505 Y130.66488 Z91.46832 E0.03543 F2400.00000
G1 X151.75010 Y130.71389 Z91.46971 E0.09456 F2400.00000
G1 X164.12926 Y130.92307 Z91.47574 E0.40857 F2400.00000
G1 X163.25995 Y182.28526 Z91.50074 E1.69520 F2400.00000
G1 X148.01574 Y182.02696 Z91.50816 E0.50313 F2400.00000
G1 X148.88505 Y130.66488 Z91.53316 E1.69519 F2400.00000
G1 X148.51203 Y130.27894 Z91.53342 E0.01771 F2400.00000
G1 X151.75655 Y130.33445 Z91.53500 E0.10708 F2400.00000
G1 X164.51513 Y130.55004 Z91.54121 E0.42109 F2400.00000
G1 X163.63297 Y182.67113 Z91.56658 E1.72024 F2400.00000
G1 X147.62987 Y182.39998 Z91.57437 E0.52818 F2400.00000
G1 X148.51203 Y130.27894 Z91.59974 E1.72024 F2400.00000
G1 X148.13901 Y129.89301 Z91.60000 E0.01771 F2400.00000
G1 X148.24100 Y129.89500 Z91.60000 E0.00330 F2400.00000
; Layers: 752
G0 X148.24100 Y129.89500 Z91.60000 F2400.00000
G1 X151.78900 Y129.95500 Z91.60173 E0.11710 F2400.00000
G1 X165.00600 Y130.17900 Z91.60816 E0.43622 F2400.00000
G1 X164.11099 Y183.05800 Z91.63390 E1.74526 F2400.00000
G1 X147.34599 Y182.77499 Z91.64206 E0.55332 F2400.00000
G1 X148.24100 Y129.89500 Z91.66780 E1.74529 F2400.00000
G1 X148.98704 Y130.66673 Z91.66832 E0.03542 F2400.00000
G1 X151.77615 Y130.71389 Z91.66968 E0.09205 F2400.00000
G1 X164.23426 Y130.92503 Z91.67574 E0.41118 F2400.00000
G1 X163.36495 Y182.28630 Z91.70074 E1.69516 F2400.00000
G1 X148.11773 Y182.02891 Z91.70816 E0.50323 F2400.00000
G1 X148.98704 Y130.66673 Z91.73316 E1.69520 F2400.00000
G1 X148.61402 Y130.28087 Z91.73342 E0.01771 F2400.00000
G1 X151.78258 Y130.33445 Z91.73497 E0.10458 F2400.00000
G1 X164.62013 Y130.55202 Z91.74121 E0.42370 F2400.00000
G1 X163.73797 Y182.67215 Z91.76658 E1.72021 F2400.00000
G1 X147.73186 Y182.40195 Z91.77437 E0.52828 F2400.00000
G1 X148.61402 Y130.28087 Z91.79974 E1.72024 F2400.00000
G1 X148.24100 Y129.89500 Z91.80000 E0.01771 F2400.00000
G1 X148.34200 Y129.89700 Z91.80000 E0.00327 F2400.00000
; Layers: 753
G0 X148.34200 Y129.89700 Z91.80000 F2400.00000
G1 X151.81500 Y129.95599 Z91.80169 E0.11463 F2400.00000
G1 X165.11000 Y130.18100 Z91.80816 E0.43880 F2400.00000
G1 X164.21500 Y183.06000 Z91.83390 E1.74526 F2400.00000
G1 X147.44701 Y182.77600 Z91.84206 E0.55342 F2400.00000
G1 X148.34200 Y129.89700 Z91.86780 E1.74526 F2400.00000
G1 X149.08804 Y130.66878 Z91.86832 E0.03542 F2400.00000
G1 X151.80214 Y130.71488 Z91.86964 E0.08958 F2400.00000
G1 X164.33826 Y130.92705 Z91.87574 E0.41375 F2400.00000
G1 X163.46895 Y182.28825 Z91.90074 E1.69516 F2400.00000
G1 X148.21874 Y182.02996 Z91.90816 E0.50333 F2400.00000
G1 X149.08804 Y130.66878 Z91.93316 E1.69516 F2400.00000
G1 X148.71502 Y130.28289 Z91.93342 E0.01771 F2400.00000
G1 X151.80857 Y130.33544 Z91.93493 E0.10210 F2400.00000
G1 X164.72413 Y130.55402 Z91.94121 E0.42627 F2400.00000
G1 X163.84197 Y182.67413 Z91.96658 E1.72021 F2400.00000
G1 X147.83287 Y182.40298 Z91.97437 E0.52838 F2400.00000
G1 X148.71502 Y130.28289 Z91.99974 E1.72021 F2400.00000
G1 X148.34200 Y129.89700 Z92.00000 E0.01771 F2400.00000
G1 X148.44400 Y129.89900 Z92.00000 E0.00330 F2400.00000
; Layers: 754
G0 X148.44400 Y129.89900 Z92.00000 F2400.00000
G1 X151.84100 Y129.95599 Z92.00165 E0.11212 F2400.00000
G1 X165.21500 Y130.18201 Z92.00816 E0.44140 F2400.00000
G1 X164.32001 Y183.06200 Z92.03390 E1.74529 F2400.00000
G1 X147.54900 Y182.77800 Z92.04206 E0.55352 F2400.00000
G1 X148.44400 Y129.89900 Z92.06779 E1.74526 F2400.00000
G1 X149.19005 Y130.67063 Z92.06832 E0.03542 F2400.00000
G1 X151.82823 Y130.71489 Z92.06960 E0.08707 F2400.00000
G1 X164.44326 Y130.92807 Z92.07574 E0.41636 F2400.00000
G1 X163.57396 Y182.29025 Z92.10074 E1.69519 F2400.00000
G1 X148.32073 Y182.03196 Z92.10816 E0.50343 F2400.00000
G1 X149.19005 Y130.67063 Z92.13316 E1.69517 F2400.00000
G1 X148.81702 Y130.28481 Z92.13342 E0.01771 F2400.00000
G1 X151.83461 Y130.33544 Z92.13489 E0.09959 F2400.00000
G1 X164.82913 Y130.55504 Z92.14121 E0.42888 F2400.00000
G1 X163.94698 Y182.67613 Z92.16658 E1.72024 F2400.00000
G1 X147.93486 Y182.40498 Z92.17437 E0.52848 F2400.00000
G1 X148.81702 Y130.28481 Z92.19974 E1.72021 F2400.00000
G1 X148.44400 Y129.89900 Z92.20000 E0.01771 F2400.00000
G1 X148.54601 Y129.89999 Z92.20000 E0.00330 F2400.00000
; Layers: 755
G0 X148.54601 Y129.89999 Z92.20000 F2400.00000
G1 X151.86700 Y129.95700 Z92.20162 E0.10961 F2400.00000
G1 X165.32001 Y130.18401 Z92.20816 E0.44401 F2400.00000
G1 X164.42500 Y183.06400 Z92.23390 E1.74529 F2400.00000
G1 X147.65100 Y182.78000 Z92.24206 E0.55362 F2400.00000
G1 X148.54601 Y129.89999 Z92.26780 E1.74529 F2400.00000
G1 X149.29205 Y130.67191 Z92.26832 E0.03543 F2400.00000
G1 X151.85409 Y130.71589 Z92.26957 E0.08456 F2400.00000
G1 X164.54827 Y130.93009 Z92.27574 E0.41897 F2400.00000
G1 X163.67896 Y182.29226 Z92.30074 E1.69519 F2400.00000
G1 X148.42274 Y182.03396 Z92.30816 E0.50353 F2400.00000
G1 X149.29205 Y130.67191 Z92.33316 E1.69519 F2400.00000
G1 X148.91903 Y130.28595 Z92.33342 E0.01771 F2400.00000
G1 X151.86055 Y130.33645 Z92.33485 E0.09708 F2400.00000
G1 X164.93414 Y130.55705 Z92.34122 E0.43149 F2400.00000
G1 X164.05198 Y182.67813 Z92.36658 E1.72024 F2400.00000
G1 X148.03687 Y182.40698 Z92.37438 E0.52857 F2400.00000
G1 X148.91903 Y130.28595 Z92.39974 E1.72024 F2400.00000
G1 X148.54601 Y129.89999 Z92.40000 E0.01771 F2400.00000
G1 X148.64799 Y129.90199 Z92.40000 E0.00330 F2400.00000
; Layers: 756
G0 X148.64799 Y129.90199 Z92.40000 F2400.00000
G1 X151.89200 Y129.95700 Z92.40158 E0.10707 F2400.00000
G1 X165.42400 Y130.18600 Z92.40816 E0.44662 F2400.00000
G1 X164.52901 Y183.06599 Z92.43390 E1.74529 F2400.00000
G1 X147.75301 Y182.78200 Z92.44206 E0.55369 F2400.00000
G1 X148.64799 Y129.90199 Z92.46779 E1.74529 F2400.00000
G1 X149.39404 Y130.67375 Z92.46832 E0.03542 F2400.00000
G1 X151.87914 Y130.71589 Z92.46953 E0.08202 F2400.00000
G1 X164.65226 Y130.93205 Z92.47574 E0.42157 F2400.00000
G1 X163.78296 Y182.29426 Z92.50074 E1.69520 F2400.00000
G1 X148.52474 Y182.03595 Z92.50816 E0.50359 F2400.00000
G1 X149.39404 Y130.67375 Z92.53316 E1.69520 F2400.00000
G1 X149.02102 Y130.28787 Z92.53342 E0.01771 F2400.00000
G1 X151.88557 Y130.33645 Z92.53481 E0.09454 F2400.00000
G1 X165.03813 Y130.55903 Z92.54121 E0.43410 F2400.00000
G1 X164.15598 Y182.68013 Z92.56658 E1.72024 F2400.00000
G1 X148.13887 Y182.40898 Z92.57437 E0.52864 F2400.00000
G1 X149.02102 Y130.28787 Z92.59974 E1.72024 F2400.00000
G1 X148.64799 Y129.90199 Z92.60000 E0.01771 F2400.00000
G1 X148.74899 Y129.90401 Z92.60000 E0.00327 F2400.00000
; Layers: 757
G0 X148.74899 Y129.90401 Z92.60000 F2400.00000
G1 X151.91800 Y129.95700 Z92.60155 E0.10459 F2400.00000
G1 X165.52901 Y130.18800 Z92.60817 E0.44923 F2400.00000
G1 X164.63400 Y183.06700 Z92.63390 E1.74526 F2400.00000
G1 X147.85500 Y182.78300 Z92.64207 E0.55379 F2400.00000
G1 X148.74899 Y129.90401 Z92.66780 E1.74526 F2400.00000
G1 X149.49506 Y130.67559 Z92.66832 E0.03542 F2400.00000
G1 X151.90521 Y130.71589 Z92.66949 E0.07955 F2400.00000
G1 X164.75727 Y130.93402 Z92.67575 E0.42418 F2400.00000
G1 X163.88796 Y182.29527 Z92.70074 E1.69516 F2400.00000
G1 X148.62672 Y182.03696 Z92.70817 E0.50369 F2400.00000
G1 X149.49506 Y130.67559 Z92.73316 E1.69517 F2400.00000
G1 X149.12202 Y130.28980 Z92.73342 E0.01771 F2400.00000
G1 X151.91161 Y130.33645 Z92.73478 E0.09207 F2400.00000
G1 X165.14314 Y130.56101 Z92.74122 E0.43670 F2400.00000
G1 X164.26098 Y182.68113 Z92.76658 E1.72021 F2400.00000
G1 X148.24086 Y182.40998 Z92.77438 E0.52874 F2400.00000
G1 X149.12202 Y130.28980 Z92.79974 E1.72021 F2400.00000
G1 X148.74899 Y129.90401 Z92.80000 E0.01771 F2400.00000
G1 X148.85100 Y129.90601 Z92.80000 E0.00330 F2400.00000
; Layers: 758
G0 X148.85100 Y129.90601 Z92.80000 F2400.00000
G1 X151.94400 Y129.95799 Z92.80151 E0.10208 F2400.00000
G1 X165.63300 Y130.19000 Z92.80817 E0.45180 F2400.00000
G1 X164.73801 Y183.06900 Z92.83390 E1.74526 F2400.00000
G1 X147.95599 Y182.78500 Z92.84206 E0.55389 F2400.00000
G1 X148.85100 Y129.90601 Z92.86780 E1.74526 F2400.00000
G1 X149.59705 Y130.67765 Z92.86832 E0.03542 F2400.00000
G1 X151.93119 Y130.71688 Z92.86945 E0.07704 F2400.00000
G1 X164.86126 Y130.93603 Z92.87575 E0.42675 F2400.00000
G1 X163.99196 Y182.29727 Z92.90074 E1.69516 F2400.00000
G1 X148.72773 Y182.03895 Z92.90817 E0.50379 F2400.00000
G1 X149.59705 Y130.67765 Z92.93316 E1.69517 F2400.00000
G1 X149.22402 Y130.29183 Z92.93342 E0.01771 F2400.00000
G1 X151.93760 Y130.33744 Z92.93474 E0.08956 F2400.00000
G1 X165.24713 Y130.56302 Z92.94122 E0.43928 F2400.00000
G1 X164.36498 Y182.68313 Z92.96658 E1.72021 F2400.00000
G1 X148.34186 Y182.41198 Z92.97438 E0.52884 F2400.00000
G1 X149.22402 Y130.29183 Z92.99974 E1.72021 F2400.00000
G1 X148.85100 Y129.90601 Z93.00000 E0.01771 F2400.00000
G1 X148.95300 Y129.90700 Z93.00000 E0.00330 F2400.00000
; Layers: 759
G0 X148.95300 Y129.90700 Z93.00000 F2400.00000
G1 X151.97000 Y129.95799 Z93.00146 E0.09958 F2400.00000
G1 X165.73801 Y130.19099 Z93.00816 E0.45441 F2400.00000
G1 X164.84300 Y183.07100 Z93.03389 E1.74529 F2400.00000
G1 X148.05800 Y182.78700 Z93.04206 E0.55398 F2400.00000
G1 X148.95300 Y129.90700 Z93.06779 E1.74529 F2400.00000
G1 X149.69905 Y130.67872 Z93.06831 E0.03542 F2400.00000
G1 X151.95717 Y130.71688 Z93.06941 E0.07453 F2400.00000
G1 X164.96627 Y130.93704 Z93.07574 E0.42936 F2400.00000
G1 X164.09696 Y182.29927 Z93.10074 E1.69520 F2400.00000
G1 X148.82973 Y182.04095 Z93.10816 E0.50389 F2400.00000
G1 X149.69905 Y130.67872 Z93.13316 E1.69520 F2400.00000
G1 X149.32603 Y130.29286 Z93.13342 E0.01771 F2400.00000
G1 X151.96358 Y130.33744 Z93.13470 E0.08705 F2400.00000
G1 X165.35214 Y130.56402 Z93.14122 E0.44189 F2400.00000
G1 X164.46998 Y182.68513 Z93.16658 E1.72024 F2400.00000
G1 X148.44387 Y182.41398 Z93.17437 E0.52894 F2400.00000
G1 X149.32603 Y130.29286 Z93.19974 E1.72024 F2400.00000
G1 X148.95300 Y129.90700 Z93.20000 E0.01771 F2400.00000
G1 X149.05499 Y129.90900 Z93.20000 E0.00330 F2400.00000
; Layers: 760
G0 X149.05499 Y129.90900 Z93.20000 F2400.00000
G1 X151.99600 Y129.95900 Z93.20143 E0.09707 F2400.00000
G1 X165.84300 Y130.19299 Z93.20817 E0.45702 F2400.00000
G1 X164.94800 Y183.07300 Z93.23390 E1.74529 F2400.00000
G1 X148.16000 Y182.78900 Z93.24207 E0.55408 F2400.00000
G1 X149.05499 Y129.90900 Z93.26780 E1.74529 F2400.00000
G1 X149.80104 Y130.68079 Z93.26832 E0.03542 F2400.00000
G1 X151.98314 Y130.71789 Z93.26938 E0.07202 F2400.00000
G1 X165.07127 Y130.93906 Z93.27575 E0.43197 F2400.00000
G1 X164.20195 Y182.30127 Z93.30074 E1.69520 F2400.00000
G1 X148.93174 Y182.04295 Z93.30817 E0.50399 F2400.00000
G1 X149.80104 Y130.68079 Z93.33316 E1.69519 F2400.00000
G1 X149.42802 Y130.29489 Z93.33342 E0.01771 F2400.00000
G1 X151.98957 Y130.33845 Z93.33467 E0.08454 F2400.00000
G1 X165.45713 Y130.56603 Z93.34122 E0.44449 F2400.00000
G1 X164.57497 Y182.68713 Z93.36658 E1.72024 F2400.00000
G1 X148.54587 Y182.41597 Z93.37438 E0.52904 F2400.00000
G1 X149.42802 Y130.29489 Z93.39974 E1.72024 F2400.00000
G1 X149.05499 Y129.90900 Z93.40000 E0.01771 F2400.00000
G1 X149.15700 Y129.91100 Z93.40000 E0.00330 F2400.00000
; Layers: 761
G0 X149.15700 Y129.91100 Z93.40000 F2400.00000
G1 X152.02200 Y129.95900 Z93.40139 E0.09456 F2400.00000
G1 X165.94701 Y130.19501 Z93.40817 E0.45959 F2400.00000
G1 X165.05200 Y183.07401 Z93.43390 E1.74526 F2400.00000
G1 X148.26199 Y182.78999 Z93.44207 E0.55415 F2400.00000
G1 X149.15700 Y129.91100 Z93.46779 E1.74526 F2400.00000
G1 X149.90305 Y130.68260 Z93.46832 E0.03542 F2400.00000
G1 X152.00921 Y130.71789 Z93.46934 E0.06951 F2400.00000
G1 X165.17527 Y130.94104 Z93.47575 E0.43454 F2400.00000
G1 X164.30596 Y182.30228 Z93.50074 E1.69516 F2400.00000
G1 X149.03373 Y182.04394 Z93.50817 E0.50406 F2400.00000
G1 X149.90305 Y130.68260 Z93.53316 E1.69517 F2400.00000
G1 X149.53002 Y130.29680 Z93.53342 E0.01771 F2400.00000
G1 X152.01561 Y130.33845 Z93.53463 E0.08204 F2400.00000
G1 X165.56114 Y130.56802 Z93.54122 E0.44707 F2400.00000
G1 X164.67898 Y182.68814 Z93.56658 E1.72021 F2400.00000
G1 X148.64786 Y182.41697 Z93.57438 E0.52910 F2400.00000
G1 X149.53002 Y130.29680 Z93.59974 E1.72021 F2400.00000
G1 X149.15700 Y129.91100 Z93.60000 E0.01771 F2400.00000
G1 X149.25800 Y129.91200 Z93.60000 E0.00327 F2400.00000
; Layers: 762
G0 X149.25800 Y129.91200 Z93.60000 F2400.00000
G1 X152.04700 Y129.96001 Z93.60136 E0.09205 F2400.00000
G1 X166.05200 Y130.19701 Z93.60817 E0.46223 F2400.00000
G1 X165.15700 Y183.07600 Z93.63390 E1.74526 F2400.00000
G1 X148.36301 Y182.79201 Z93.64207 E0.55428 F2400.00000
G1 X149.25800 Y129.91200 Z93.66780 E1.74529 F2400.00000
G1 X150.00404 Y130.68396 Z93.66832 E0.03543 F2400.00000
G1 X152.03404 Y130.71890 Z93.66931 E0.06700 F2400.00000
G1 X165.28027 Y130.94306 Z93.67575 E0.43719 F2400.00000
G1 X164.41095 Y182.30428 Z93.70074 E1.69516 F2400.00000
G1 X149.13474 Y182.04595 Z93.70817 E0.50419 F2400.00000
G1 X150.00404 Y130.68396 Z93.73316 E1.69519 F2400.00000
G1 X149.63102 Y130.29798 Z93.73342 E0.01771 F2400.00000
G1 X152.04052 Y130.33945 Z93.73460 E0.07953 F2400.00000
G1 X165.66613 Y130.57003 Z93.74122 E0.44971 F2400.00000
G1 X164.78397 Y182.69014 Z93.76658 E1.72021 F2400.00000
G1 X148.74887 Y182.41898 Z93.77438 E0.52923 F2400.00000
G1 X149.63102 Y130.29798 Z93.79974 E1.72024 F2400.00000
G1 X149.25800 Y129.91200 Z93.80000 E0.01771 F2400.00000
G1 X149.36000 Y129.91400 Z93.80000 E0.00330 F2400.00000
; Layers: 763
G0 X149.36000 Y129.91400 Z93.80000 F2400.00000
G1 X152.07300 Y129.96001 Z93.80132 E0.08954 F2400.00000
G1 X166.15601 Y130.19800 Z93.80817 E0.46481 F2400.00000
G1 X165.26199 Y183.07800 Z93.83390 E1.74529 F2400.00000
G1 X148.46500 Y182.79401 Z93.84207 E0.55438 F2400.00000
G1 X149.36000 Y129.91400 Z93.86780 E1.74529 F2400.00000
G1 X150.10605 Y130.68576 Z93.86832 E0.03542 F2400.00000
G1 X152.06015 Y130.71890 Z93.86927 E0.06449 F2400.00000
G1 X165.38428 Y130.94406 Z93.87575 E0.43976 F2400.00000
G1 X164.51593 Y182.30628 Z93.90074 E1.69520 F2400.00000
G1 X149.23673 Y182.04795 Z93.90817 E0.50429 F2400.00000
G1 X150.10605 Y130.68576 Z93.93316 E1.69520 F2400.00000
G1 X149.73302 Y130.29988 Z93.93342 E0.01771 F2400.00000
G1 X152.06657 Y130.33945 Z93.93456 E0.07702 F2400.00000
G1 X165.77014 Y130.57103 Z93.94122 E0.45228 F2400.00000
G1 X164.88896 Y182.69214 Z93.96658 E1.72024 F2400.00000
G1 X148.85086 Y182.42098 Z93.97438 E0.52933 F2400.00000
G1 X149.73302 Y130.29988 Z93.99974 E1.72024 F2400.00000
G1 X149.36000 Y129.91400 Z94.00000 E0.01771 F2400.00000
G1 X149.46201 Y129.91600 Z94.00000 E0.00330 F2400.00000
; Layers: 764
G0 X149.46201 Y129.91600 Z94.00000 F2400.00000
G1 X152.09900 Y129.96001 Z94.00128 E0.08703 F2400.00000
G1 X166.26100 Y130.20000 Z94.00817 E0.46741 F2400.00000
G1 X165.36600 Y183.08000 Z94.03389 E1.74529 F2400.00000
G1 X148.56700 Y182.79500 Z94.04207 E0.55445 F2400.00000
G1 X149.46201 Y129.91600 Z94.06779 E1.74526 F2400.00000
G1 X150.20806 Y130.68756 Z94.06831 E0.03542 F2400.00000
G1 X152.08624 Y130.71890 Z94.06923 E0.06199 F2400.00000
G1 X165.48927 Y130.94603 Z94.07575 E0.44236 F2400.00000
G1 X164.61995 Y182.30824 Z94.10074 E1.69520 F2400.00000
G1 X149.33874 Y182.04898 Z94.10817 E0.50435 F2400.00000
G1 X150.20806 Y130.68756 Z94.13316 E1.69517 F2400.00000
G1 X149.83503 Y130.30178 Z94.13342 E0.01771 F2400.00000
G1 X152.09262 Y130.33945 Z94.13452 E0.07451 F2400.00000
G1 X165.87513 Y130.57301 Z94.14122 E0.45489 F2400.00000
G1 X164.99297 Y182.69412 Z94.16658 E1.72024 F2400.00000
G1 X148.95287 Y182.42199 Z94.17438 E0.52940 F2400.00000
G1 X149.83503 Y130.30178 Z94.19974 E1.72021 F2400.00000
G1 X149.46201 Y129.91600 Z94.20000 E0.01771 F2400.00000
G1 X149.56400 Y129.91800 Z94.20000 E0.00330 F2400.00000
; Layers: 765
G0 X149.56400 Y129.91800 Z94.20000 F2400.00000
G1 X152.12500 Y129.96100 Z94.20125 E0.08453 F2400.00000
G1 X166.36600 Y130.20200 Z94.20818 E0.47002 F2400.00000
G1 X165.47099 Y183.08099 Z94.23390 E1.74526 F2400.00000
G1 X148.66901 Y182.79700 Z94.24207 E0.55454 F2400.00000
G1 X149.56400 Y129.91800 Z94.26780 E1.74526 F2400.00000
G1 X150.31004 Y130.68963 Z94.26832 E0.03542 F2400.00000
G1 X152.11221 Y130.71989 Z94.26920 E0.05948 F2400.00000
G1 X165.59426 Y130.94804 Z94.27575 E0.44497 F2400.00000
G1 X164.72495 Y182.30928 Z94.30074 E1.69516 F2400.00000
G1 X149.44074 Y182.05093 Z94.30818 E0.50445 F2400.00000
G1 X150.31004 Y130.68963 Z94.33316 E1.69517 F2400.00000
G1 X149.93702 Y130.30382 Z94.33342 E0.01771 F2400.00000
G1 X152.11860 Y130.34044 Z94.33448 E0.07200 F2400.00000
G1 X165.98013 Y130.57502 Z94.34123 E0.45750 F2400.00000
G1 X165.09797 Y182.69513 Z94.36658 E1.72021 F2400.00000
G1 X149.05487 Y182.42397 Z94.37439 E0.52950 F2400.00000
G1 X149.93702 Y130.30382 Z94.39974 E1.72021 F2400.00000
G1 X149.56400 Y129.91800 Z94.40000 E0.01771 F2400.00000
G1 X149.66499 Y129.91901 Z94.40000 E0.00327 F2400.00000
; Layers: 766
G0 X149.66499 Y129.91901 Z94.40000 F2400.00000
G1 X152.15100 Y129.96100 Z94.40121 E0.08205 F2400.00000
G1 X166.47000 Y130.20399 Z94.40817 E0.47260 F2400.00000
G1 X165.57500 Y183.08299 Z94.43390 E1.74526 F2400.00000
G1 X148.77000 Y182.79900 Z94.44207 E0.55464 F2400.00000
G1 X149.66499 Y129.91901 Z94.46779 E1.74529 F2400.00000
G1 X150.41104 Y130.69072 Z94.46832 E0.03542 F2400.00000
G1 X152.13815 Y130.71989 Z94.46916 E0.05700 F2400.00000
G1 X165.69827 Y130.95001 Z94.47575 E0.44755 F2400.00000
G1 X164.82895 Y182.31128 Z94.50074 E1.69516 F2400.00000
G1 X149.54174 Y182.05293 Z94.50817 E0.50455 F2400.00000
G1 X150.41104 Y130.69072 Z94.53316 E1.69520 F2400.00000
G1 X150.03802 Y130.30486 Z94.53342 E0.01771 F2400.00000
G1 X152.14458 Y130.34044 Z94.53444 E0.06953 F2400.00000
G1 X166.08413 Y130.57700 Z94.54122 E0.46007 F2400.00000
G1 X165.20197 Y182.69713 Z94.56658 E1.72021 F2400.00000
G1 X149.15587 Y182.42596 Z94.57438 E0.52960 F2400.00000
G1 X150.03802 Y130.30486 Z94.59974 E1.72024 F2400.00000
G1 X149.66499 Y129.91901 Z94.60000 E0.01771 F2400.00000
G1 X149.76700 Y129.92101 Z94.60000 E0.00330 F2400.00000
; Layers: 767
G0 X149.76700 Y129.92101 Z94.60000 F2400.00000
G1 X152.17700 Y129.96201 Z94.60118 E0.07954 F2400.00000
G1 X166.57500 Y130.20500 Z94.60818 E0.47520 F2400.00000
G1 X165.67999 Y183.08501 Z94.63390 E1.74529 F2400.00000
G1 X148.87199 Y182.80099 Z94.64208 E0.55474 F2400.00000
G1 X149.76700 Y129.92101 Z94.66780 E1.74529 F2400.00000
G1 X150.51304 Y130.69281 Z94.66832 E0.03542 F2400.00000
G1 X152.16414 Y130.72090 Z94.66912 E0.05449 F2400.00000
G1 X165.80326 Y130.95109 Z94.67576 E0.45016 F2400.00000
G1 X164.93395 Y182.31329 Z94.70074 E1.69520 F2400.00000
G1 X149.64373 Y182.05493 Z94.70818 E0.50465 F2400.00000
G1 X150.51304 Y130.69281 Z94.73316 E1.69519 F2400.00000
G1 X150.14002 Y130.30691 Z94.73342 E0.01771 F2400.00000
G1 X152.17057 Y130.34145 Z94.73441 E0.06702 F2400.00000
G1 X166.18913 Y130.57804 Z94.74123 E0.46268 F2400.00000
G1 X165.30697 Y182.69915 Z94.76658 E1.72024 F2400.00000
G1 X149.25786 Y182.42796 Z94.77439 E0.52970 F2400.00000
G1 X150.14002 Y130.30691 Z94.79974 E1.72024 F2400.00000
G1 X149.76700 Y129.92101 Z94.80000 E0.01771 F2400.00000
G1 X149.86900 Y129.92300 Z94.80000 E0.00330 F2400.00000
; Layers: 768
G0 X149.86900 Y129.92300 Z94.80000 F2400.00000
G1 X152.20300 Y129.96201 Z94.80114 E0.07703 F2400.00000
G1 X166.67999 Y130.20700 Z94.80818 E0.47781 F2400.00000
G1 X165.78500 Y183.08701 Z94.83390 E1.74529 F2400.00000
G1 X148.97400 Y182.80200 Z94.84207 E0.55484 F2400.00000
G1 X149.86900 Y129.92300 Z94.86780 E1.74526 F2400.00000
G1 X150.61505 Y130.69458 Z94.86832 E0.03542 F2400.00000
G1 X152.19024 Y130.72090 Z94.86908 E0.05199 F2400.00000
G1 X165.90826 Y130.95305 Z94.87576 E0.45276 F2400.00000
G1 X165.03896 Y182.31525 Z94.90074 E1.69520 F2400.00000
G1 X149.74573 Y182.05598 Z94.90818 E0.50475 F2400.00000
G1 X150.61505 Y130.69458 Z94.93316 E1.69517 F2400.00000
G1 X150.24203 Y130.30879 Z94.93342 E0.01771 F2400.00000
G1 X152.19662 Y130.34145 Z94.93437 E0.06451 F2400.00000
G1 X166.29412 Y130.58003 Z94.94123 E0.46528 F2400.00000
G1 X165.41198 Y182.70113 Z94.96658 E1.72024 F2400.00000
G1 X149.35987 Y182.42899 Z94.97439 E0.52980 F2400.00000
G1 X150.24203 Y130.30879 Z94.99974 E1.72021 F2400.00000
G1 X149.86900 Y129.92300 Z95.00000 E0.01771 F2400.00000
G1 X149.97099 Y129.92400 Z95.00000 E0.00330 F2400.00000
; Layers: 769
G0 X149.97099 Y129.92400 Z95.00000 F2400.00000
G1 X152.22800 Y129.96300 Z95.00109 E0.07449 F2400.00000
G1 X166.78400 Y130.20900 Z95.00817 E0.48042 F2400.00000
G1 X165.88901 Y183.08900 Z95.03389 E1.74529 F2400.00000
G1 X149.07600 Y182.80400 Z95.04207 E0.55491 F2400.00000
G1 X149.97099 Y129.92400 Z95.06779 E1.74529 F2400.00000
G1 X150.71704 Y130.69600 Z95.06831 E0.03543 F2400.00000
G1 X152.21503 Y130.72189 Z95.06904 E0.04944 F2400.00000
G1 X166.01226 Y130.95507 Z95.07575 E0.45537 F2400.00000
G1 X165.14296 Y182.31725 Z95.10074 E1.69520 F2400.00000
G1 X149.84774 Y182.05797 Z95.10817 E0.50481 F2400.00000
G1 X150.71704 Y130.69600 Z95.13316 E1.69519 F2400.00000
G1 X150.34401 Y130.31000 Z95.13342 E0.01771 F2400.00000
G1 X152.22151 Y130.34244 Z95.13433 E0.06197 F2400.00000
G1 X166.39813 Y130.58203 Z95.14123 E0.46790 F2400.00000
G1 X165.51598 Y182.70313 Z95.16658 E1.72024 F2400.00000
G1 X149.46187 Y182.43099 Z95.17439 E0.52986 F2400.00000
G1 X150.34401 Y130.31000 Z95.19974 E1.72024 F2400.00000
G1 X149.97099 Y129.92400 Z95.20000 E0.01771 F2400.00000
G1 X150.07300 Y129.92599 Z95.20000 E0.00330 F2400.00000
; Layers: 770
G0 X150.07300 Y129.92599 Z95.20000 F2400.00000
G1 X152.25400 Y129.96300 Z95.20106 E0.07198 F2400.00000
G1 X166.88901 Y130.21100 Z95.20818 E0.48302 F2400.00000
G1 X165.99400 Y183.09000 Z95.23390 E1.74526 F2400.00000
G1 X149.17799 Y182.80600 Z95.24208 E0.55501 F2400.00000
G1 X150.07300 Y129.92599 Z95.26780 E1.74529 F2400.00000
G1 X150.81904 Y130.69776 Z95.26832 E0.03542 F2400.00000
G1 X152.24113 Y130.72189 Z95.26901 E0.04694 F2400.00000
G1 X166.11727 Y130.95703 Z95.27576 E0.45798 F2400.00000
G1 X165.24796 Y182.31829 Z95.30074 E1.69516 F2400.00000
G1 X149.94973 Y182.05992 Z95.30818 E0.50491 F2400.00000
G1 X150.81904 Y130.69776 Z95.33316 E1.69519 F2400.00000
G1 X150.44602 Y130.31188 Z95.33342 E0.01771 F2400.00000
G1 X152.24756 Y130.34244 Z95.33430 E0.05946 F2400.00000
G1 X166.50314 Y130.58401 Z95.34123 E0.47050 F2400.00000
G1 X165.62098 Y182.70414 Z95.36658 E1.72021 F2400.00000
G1 X149.56386 Y182.43296 Z95.37439 E0.52996 F2400.00000
G1 X150.44602 Y130.31188 Z95.39974 E1.72024 F2400.00000
G1 X150.07300 Y129.92599 Z95.40000 E0.01771 F2400.00000
G1 X150.17400 Y129.92799 Z95.40000 E0.00327 F2400.00000
; Layers: 771
G0 X150.17400 Y129.92799 Z95.40000 F2400.00000
G1 X152.28000 Y129.96400 Z95.40102 E0.06951 F2400.00000
G1 X166.99300 Y130.21300 Z95.40818 E0.48560 F2400.00000
G1 X166.09801 Y183.09200 Z95.43390 E1.74526 F2400.00000
G1 X149.27901 Y182.80701 Z95.44208 E0.55511 F2400.00000
G1 X150.17400 Y129.92799 Z95.46779 E1.74526 F2400.00000
G1 X150.92004 Y130.69986 Z95.46832 E0.03542 F2400.00000
G1 X152.26709 Y130.72289 Z95.46897 E0.04446 F2400.00000
G1 X166.22126 Y130.95905 Z95.47576 E0.46055 F2400.00000
G1 X165.35196 Y182.32024 Z95.50074 E1.69516 F2400.00000
G1 X150.05074 Y182.06097 Z95.50818 E0.50501 F2400.00000
G1 X150.92004 Y130.69986 Z95.53316 E1.69516 F2400.00000
G1 X150.54702 Y130.31393 Z95.53342 E0.01771 F2400.00000
G1 X152.27354 Y130.34345 Z95.53426 E0.05698 F2400.00000
G1 X166.60713 Y130.58602 Z95.54123 E0.47308 F2400.00000
G1 X165.72498 Y182.70612 Z95.56658 E1.72021 F2400.00000
G1 X149.66487 Y182.43399 Z95.57439 E0.53006 F2400.00000
G1 X150.54702 Y130.31393 Z95.59974 E1.72021 F2400.00000
G1 X150.17400 Y129.92799 Z95.60000 E0.01771 F2400.00000
G1 X150.27600 Y129.92999 Z95.60000 E0.00330 F2400.00000
; Layers: 772
G0 X150.27600 Y129.92999 Z95.60000 F2400.00000
G1 X152.30600 Y129.96400 Z95.60099 E0.06700 F2400.00000
G1 X167.09801 Y130.21400 Z95.60818 E0.48821 F2400.00000
G1 X166.20300 Y183.09399 Z95.63390 E1.74529 F2400.00000
G1 X149.38100 Y182.80901 Z95.64208 E0.55521 F2400.00000
G1 X150.27600 Y129.92999 Z95.66780 E1.74526 F2400.00000
G1 X151.02205 Y130.70160 Z95.66832 E0.03542 F2400.00000
G1 X152.29323 Y130.72290 Z95.66894 E0.04195 F2400.00000
G1 X166.32627 Y130.96007 Z95.67576 E0.46316 F2400.00000
G1 X165.45696 Y182.32225 Z95.70074 E1.69519 F2400.00000
G1 X150.15273 Y182.06297 Z95.70818 E0.50511 F2400.00000
G1 X151.02205 Y130.70160 Z95.73316 E1.69517 F2400.00000
G1 X150.64903 Y130.31580 Z95.73342 E0.01771 F2400.00000
G1 X152.29961 Y130.34345 Z95.73423 E0.05448 F2400.00000
G1 X166.71214 Y130.58704 Z95.74124 E0.47568 F2400.00000
G1 X165.82998 Y182.70812 Z95.76658 E1.72024 F2400.00000
G1 X149.76686 Y182.43599 Z95.77439 E0.53016 F2400.00000
G1 X150.64903 Y130.31580 Z95.79974 E1.72021 F2400.00000
G1 X150.27600 Y129.92999 Z95.80000 E0.01771 F2400.00000
G1 X150.37801 Y129.93100 Z95.80000 E0.00330 F2400.00000
; Layers: 773
G0 X150.37801 Y129.93100 Z95.80000 F2400.00000
G1 X152.33200 Y129.96400 Z95.80095 E0.06449 F2400.00000
G1 X167.20300 Y130.21600 Z95.80818 E0.49081 F2400.00000
G1 X166.30800 Y183.09599 Z95.83390 E1.74529 F2400.00000
G1 X149.48300 Y182.81100 Z95.84208 E0.55530 F2400.00000
G1 X150.37801 Y129.93100 Z95.86779 E1.74529 F2400.00000
G1 X151.12405 Y130.70271 Z95.86832 E0.03542 F2400.00000
G1 X152.31916 Y130.72290 Z95.86890 E0.03944 F2400.00000
G1 X166.43127 Y130.96203 Z95.87576 E0.46577 F2400.00000
G1 X165.56195 Y182.32425 Z95.90074 E1.69520 F2400.00000
G1 X150.25474 Y182.06497 Z95.90818 E0.50521 F2400.00000
G1 X151.12405 Y130.70271 Z95.93316 E1.69520 F2400.00000
G1 X150.75103 Y130.31685 Z95.93342 E0.01771 F2400.00000
G1 X152.32558 Y130.34345 Z95.93419 E0.05197 F2400.00000
G1 X166.81714 Y130.58902 Z95.94123 E0.47829 F2400.00000
G1 X165.93498 Y182.71012 Z95.96658 E1.72024 F2400.00000
G1 X149.86887 Y182.43799 Z95.97439 E0.53026 F2400.00000
G1 X150.75103 Y130.31685 Z95.99974 E1.72024 F2400.00000
G1 X150.37801 Y129.93100 Z96.00000 E0.01771 F2400.00000
G1 X150.48000 Y129.93300 Z96.00000 E0.00330 F2400.00000
; Layers: 774
G0 X150.48000 Y129.93300 Z96.00000 F2400.00000
G1 X152.35800 Y129.96500 Z96.00091 E0.06198 F2400.00000
G1 X167.30701 Y130.21800 Z96.00818 E0.49339 F2400.00000
G1 X166.41200 Y183.09700 Z96.03389 E1.74526 F2400.00000
G1 X149.58501 Y182.81300 Z96.04208 E0.55537 F2400.00000
G1 X150.48000 Y129.93300 Z96.06779 E1.74529 F2400.00000
G1 X151.22604 Y130.70482 Z96.06831 E0.03542 F2400.00000
G1 X152.34511 Y130.72389 Z96.06886 E0.03693 F2400.00000
G1 X166.53527 Y130.96405 Z96.07576 E0.46834 F2400.00000
G1 X165.66596 Y182.32530 Z96.10073 E1.69516 F2400.00000
G1 X150.35674 Y182.06692 Z96.10818 E0.50528 F2400.00000
G1 X151.22604 Y130.70482 Z96.13316 E1.69519 F2400.00000
G1 X150.85302 Y130.31891 Z96.13342 E0.01771 F2400.00000
G1 X152.35156 Y130.34444 Z96.13415 E0.04946 F2400.00000
G1 X166.92114 Y130.59103 Z96.14123 E0.48087 F2400.00000
G1 X166.03898 Y182.71115 Z96.16658 E1.72021 F2400.00000
G1 X149.97087 Y182.43996 Z96.17439 E0.53032 F2400.00000
G1 X150.85302 Y130.31891 Z96.19974 E1.72024 F2400.00000
G1 X150.48000 Y129.93300 Z96.20000 E0.01771 F2400.00000
G1 X150.58099 Y129.93500 Z96.20000 E0.00327 F2400.00000
; Layers: 775
G0 X150.58099 Y129.93500 Z96.20000 F2400.00000
G1 X152.38300 Y129.96500 Z96.20088 E0.05947 F2400.00000
G1 X167.41200 Y130.22000 Z96.20819 E0.49603 F2400.00000
G1 X166.51700 Y183.09900 Z96.23390 E1.74526 F2400.00000
G1 X149.68600 Y182.81400 Z96.24208 E0.55550 F2400.00000
G1 X150.58099 Y129.93500 Z96.26780 E1.74526 F2400.00000
G1 X151.32704 Y130.70652 Z96.26832 E0.03542 F2400.00000
G1 X152.37024 Y130.72389 Z96.26883 E0.03443 F2400.00000
G1 X166.64027 Y130.96602 Z96.27576 E0.47098 F2400.00000
G1 X165.77095 Y182.32726 Z96.30074 E1.69516 F2400.00000
G1 X150.45774 Y182.06795 Z96.30819 E0.50541 F2400.00000
G1 X151.32704 Y130.70652 Z96.33316 E1.69517 F2400.00000
G1 X150.95402 Y130.32076 Z96.33342 E0.01771 F2400.00000
G1 X152.37662 Y130.34444 Z96.33411 E0.04695 F2400.00000
G1 X167.02613 Y130.59301 Z96.34124 E0.48350 F2400.00000
G1 X166.14398 Y182.71313 Z96.36658 E1.72021 F2400.00000
G1 X150.07187 Y182.44097 Z96.37440 E0.53046 F2400.00000
G1 X150.95402 Y130.32076 Z96.39974 E1.72021 F2400.00000
G1 X150.58099 Y129.93500 Z96.40000 E0.01771 F2400.00000
G1 X150.68300 Y129.93700 Z96.40000 E0.00330 F2400.00000
; Layers: 776
G0 X150.68300 Y129.93700 Z96.40000 F2400.00000
G1 X152.40900 Y129.96600 Z96.40084 E0.05697 F2400.00000
G1 X167.51601 Y130.22099 Z96.40818 E0.49860 F2400.00000
G1 X166.62199 Y183.10100 Z96.43390 E1.74529 F2400.00000
G1 X149.78799 Y182.81599 Z96.44208 E0.55560 F2400.00000
G1 X150.68300 Y129.93700 Z96.46779 E1.74526 F2400.00000
G1 X151.42905 Y130.70864 Z96.46832 E0.03542 F2400.00000
G1 X152.39622 Y130.72490 Z96.46879 E0.03192 F2400.00000
G1 X166.74428 Y130.96708 Z96.47576 E0.47355 F2400.00000
G1 X165.87593 Y182.32926 Z96.50074 E1.69519 F2400.00000
G1 X150.55973 Y182.06995 Z96.50818 E0.50551 F2400.00000
G1 X151.42905 Y130.70864 Z96.53316 E1.69517 F2400.00000
G1 X151.05602 Y130.32282 Z96.53342 E0.01771 F2400.00000
G1 X152.40261 Y130.34545 Z96.53407 E0.04444 F2400.00000
G1 X167.13015 Y130.59403 Z96.54123 E0.48608 F2400.00000
G1 X166.24896 Y182.71513 Z96.56658 E1.72024 F2400.00000
G1 X150.17386 Y182.44297 Z96.57439 E0.53055 F2400.00000
G1 X151.05602 Y130.32282 Z96.59974 E1.72021 F2400.00000
G1 X150.68300 Y129.93700 Z96.60000 E0.01771 F2400.00000
G1 X150.78500 Y129.93800 Z96.60000 E0.00330 F2400.00000
; Layers: 777
G0 X150.78500 Y129.93800 Z96.60000 F2400.00000
G1 X152.43500 Y129.96600 Z96.60081 E0.05446 F2400.00000
G1 X167.62100 Y130.22301 Z96.60819 E0.50121 F2400.00000
G1 X166.72600 Y183.10300 Z96.63390 E1.74529 F2400.00000
G1 X149.89000 Y182.81799 Z96.64209 E0.55567 F2400.00000
G1 X150.78500 Y129.93800 Z96.66780 E1.74529 F2400.00000
G1 X151.53105 Y130.70977 Z96.66832 E0.03542 F2400.00000
G1 X152.42214 Y130.72489 Z96.66875 E0.02941 F2400.00000
G1 X166.84927 Y130.96906 Z96.67577 E0.47616 F2400.00000
G1 X165.97995 Y182.33126 Z96.70074 E1.69520 F2400.00000
G1 X150.66174 Y182.07195 Z96.70819 E0.50557 F2400.00000
G1 X151.53105 Y130.70977 Z96.73316 E1.69519 F2400.00000
G1 X151.15803 Y130.32389 Z96.73342 E0.01771 F2400.00000
G1 X152.42857 Y130.34545 Z96.73404 E0.04193 F2400.00000
G1 X167.23513 Y130.59603 Z96.74124 E0.48869 F2400.00000
G1 X166.35297 Y182.71713 Z96.76658 E1.72024 F2400.00000
G1 X150.27587 Y182.44497 Z96.77440 E0.53062 F2400.00000
G1 X151.15803 Y130.32389 Z96.79974 E1.72024 F2400.00000
G1 X150.78500 Y129.93800 Z96.80000 E0.01771 F2400.00000
G1 X150.88699 Y129.94000 Z96.80000 E0.00330 F2400.00000
; Layers: 778
G0 X150.88699 Y129.94000 Z96.80000 F2400.00000
G1 X152.46100 Y129.96700 Z96.80077 E0.05195 F2400.00000
G1 X167.72600 Y130.22501 Z96.80819 E0.50382 F2400.00000
G1 X166.83099 Y183.10500 Z96.83390 E1.74529 F2400.00000
G1 X149.99200 Y182.82001 Z96.84208 E0.55577 F2400.00000
G1 X150.88699 Y129.94000 Z96.86779 E1.74529 F2400.00000
G1 X151.63304 Y130.71191 Z96.86832 E0.03543 F2400.00000
G1 X152.44808 Y130.72589 Z96.86871 E0.02690 F2400.00000
G1 X166.95426 Y130.97107 Z96.87577 E0.47877 F2400.00000
G1 X166.08495 Y182.33326 Z96.90074 E1.69520 F2400.00000
G1 X150.76374 Y182.07396 Z96.90819 E0.50567 F2400.00000
G1 X151.63304 Y130.71191 Z96.93316 E1.69519 F2400.00000
G1 X151.26002 Y130.32596 Z96.93342 E0.01771 F2400.00000
G1 X152.45454 Y130.34644 Z96.93400 E0.03943 F2400.00000
G1 X167.34013 Y130.59804 Z96.94124 E0.49129 F2400.00000
G1 X166.45797 Y182.71913 Z96.96658 E1.72024 F2400.00000
G1 X150.37787 Y182.44698 Z96.97440 E0.53072 F2400.00000
G1 X151.26002 Y130.32596 Z96.99974 E1.72024 F2400.00000
G1 X150.88699 Y129.94000 Z97.00000 E0.01771 F2400.00000
G1 X150.98900 Y129.94200 Z97.00000 E0.00330 F2400.00000
; Layers: 779
G0 X150.98900 Y129.94200 Z97.00000 F2400.00000
G1 X152.48700 Y129.96700 Z97.00073 E0.04944 F2400.00000
G1 X167.83000 Y130.22701 Z97.00818 E0.50639 F2400.00000
G1 X166.93500 Y183.10600 Z97.03389 E1.74526 F2400.00000
G1 X150.09399 Y182.82100 Z97.04208 E0.55583 F2400.00000
G1 X150.98900 Y129.94200 Z97.06779 E1.74526 F2400.00000
G1 X151.73505 Y130.71355 Z97.06831 E0.03542 F2400.00000
G1 X152.47424 Y130.72589 Z97.06867 E0.02440 F2400.00000
G1 X167.05827 Y130.97304 Z97.07576 E0.48134 F2400.00000
G1 X166.18895 Y182.33427 Z97.10073 E1.69516 F2400.00000
G1 X150.86573 Y182.07495 Z97.10818 E0.50574 F2400.00000
G1 X151.73505 Y130.71355 Z97.13316 E1.69517 F2400.00000
G1 X151.36202 Y130.32778 Z97.13342 E0.01771 F2400.00000
G1 X152.48062 Y130.34644 Z97.13396 E0.03692 F2400.00000
G1 X167.44413 Y130.60002 Z97.14124 E0.49387 F2400.00000
G1 X166.56197 Y182.72014 Z97.16658 E1.72021 F2400.00000
G1 X150.47986 Y182.44797 Z97.17440 E0.53079 F2400.00000
G1 X151.36202 Y130.32778 Z97.19974 E1.72021 F2400.00000
G1 X150.98900 Y129.94200 Z97.20000 E0.01771 F2400.00000
G1 X151.09000 Y129.94299 Z97.20000 E0.00327 F2400.00000
; Layers: 780
G0 X151.09000 Y129.94299 Z97.20000 F2400.00000
G1 X152.51300 Y129.96700 Z97.20069 E0.04697 F2400.00000
G1 X167.93500 Y130.22800 Z97.20819 E0.50900 F2400.00000
G1 X167.03999 Y183.10800 Z97.23390 E1.74529 F2400.00000
G1 X150.19501 Y182.82300 Z97.24209 E0.55596 F2400.00000
G1 X151.09000 Y129.94299 Z97.26780 E1.74529 F2400.00000
G1 X151.83604 Y130.71468 Z97.26832 E0.03542 F2400.00000
G1 X152.50018 Y130.72589 Z97.26864 E0.02192 F2400.00000
G1 X167.16326 Y130.97404 Z97.27577 E0.48395 F2400.00000
G1 X166.29395 Y182.33627 Z97.30074 E1.69520 F2400.00000
G1 X150.96674 Y182.07695 Z97.30819 E0.50587 F2400.00000
G1 X151.83604 Y130.71468 Z97.33316 E1.69520 F2400.00000
G1 X151.46302 Y130.32884 Z97.33342 E0.01771 F2400.00000
G1 X152.50659 Y130.34644 Z97.33393 E0.03444 F2400.00000
G1 X167.54913 Y130.60102 Z97.34124 E0.49647 F2400.00000
G1 X166.66697 Y182.72214 Z97.36658 E1.72024 F2400.00000
G1 X150.58088 Y182.44997 Z97.37440 E0.53092 F2400.00000
G1 X151.46302 Y130.32884 Z97.39974 E1.72024 F2400.00000
G1 X151.09000 Y129.94299 Z97.40000 E0.01771 F2400.00000
G1 X151.19200 Y129.94501 Z97.40000 E0.00330 F2400.00000
; Layers: 781
G0 X151.19200 Y129.94501 Z97.40000 F2400.00000
G1 X152.53799 Y129.96800 Z97.40065 E0.04442 F2400.00000
G1 X168.03900 Y130.23000 Z97.40819 E0.51161 F2400.00000
G1 X167.14500 Y183.11000 Z97.43390 E1.74529 F2400.00000
G1 X150.29700 Y182.82500 Z97.44209 E0.55606 F2400.00000
G1 X151.19200 Y129.94501 Z97.46779 E1.74529 F2400.00000
G1 X151.93805 Y130.71686 Z97.46831 E0.03542 F2400.00000
G1 X152.52510 Y130.72689 Z97.46860 E0.01938 F2400.00000
G1 X167.26728 Y130.97606 Z97.47577 E0.48656 F2400.00000
G1 X166.39894 Y182.33827 Z97.50074 E1.69520 F2400.00000
G1 X151.06873 Y182.07894 Z97.50819 E0.50597 F2400.00000
G1 X151.93805 Y130.71686 Z97.53316 E1.69519 F2400.00000
G1 X151.56502 Y130.33094 Z97.53342 E0.01771 F2400.00000
G1 X152.53155 Y130.34745 Z97.53389 E0.03190 F2400.00000
G1 X167.65314 Y130.60303 Z97.54124 E0.49908 F2400.00000
G1 X166.77197 Y182.72414 Z97.56658 E1.72024 F2400.00000
G1 X150.68286 Y182.45197 Z97.57440 E0.53102 F2400.00000
G1 X151.56502 Y130.33094 Z97.59974 E1.72024 F2400.00000
G1 X151.19200 Y129.94501 Z97.60000 E0.01771 F2400.00000
G1 X151.29401 Y129.94701 Z97.60000 E0.00330 F2400.00000
; Layers: 782
G0 X151.29401 Y129.94701 Z97.60000 F2400.00000
G1 X152.56400 Y129.96800 Z97.60062 E0.04192 F2400.00000
G1 X168.14400 Y130.23199 Z97.60819 E0.51421 F2400.00000
G1 X167.24899 Y183.11200 Z97.63390 E1.74529 F2400.00000
G1 X150.39900 Y182.82600 Z97.64209 E0.55613 F2400.00000
G1 X151.29401 Y129.94701 Z97.66780 E1.74526 F2400.00000
G1 X152.04006 Y130.71844 Z97.66832 E0.03541 F2400.00000
G1 X152.55129 Y130.72690 Z97.66857 E0.01687 F2400.00000
G1 X167.37226 Y130.97803 Z97.67577 E0.48916 F2400.00000
G1 X166.50295 Y182.34023 Z97.70074 E1.69520 F2400.00000
G1 X151.17074 Y182.07999 Z97.70819 E0.50604 F2400.00000
G1 X152.04006 Y130.71844 Z97.73316 E1.69517 F2400.00000
G1 X151.66703 Y130.33273 Z97.73342 E0.01771 F2400.00000
G1 X152.55764 Y130.34745 Z97.73386 E0.02939 F2400.00000
G1 X167.75813 Y130.60501 Z97.74125 E0.50169 F2400.00000
G1 X166.87597 Y182.72611 Z97.76658 E1.72024 F2400.00000
G1 X150.78487 Y182.45300 Z97.77441 E0.53108 F2400.00000
G1 X151.66703 Y130.33273 Z97.79974 E1.72022 F2400.00000
G1 X151.29401 Y129.94701 Z97.80000 E0.01771 F2400.00000
G1 X151.39600 Y129.94901 Z97.80000 E0.00330 F2400.00000
; Layers: 783
G0 X151.39600 Y129.94901 Z97.80000 F2400.00000
G1 X152.59000 Y129.96899 Z97.80058 E0.03941 F2400.00000
G1 X168.24899 Y130.23399 Z97.80819 E0.51682 F2400.00000
G1 X167.35400 Y183.11301 Z97.83390 E1.74526 F2400.00000
G1 X150.50101 Y182.82800 Z97.84209 E0.55623 F2400.00000
G1 X151.39600 Y129.94901 Z97.86779 E1.74526 F2400.00000
G1 X152.14205 Y130.72060 Z97.86832 E0.03542 F2400.00000
G1 X152.57722 Y130.72789 Z97.86853 E0.01436 F2400.00000
G1 X167.47726 Y130.98004 Z97.87577 E0.49177 F2400.00000
G1 X166.60796 Y182.34128 Z97.90074 E1.69516 F2400.00000
G1 X151.27274 Y182.08195 Z97.90819 E0.50613 F2400.00000
G1 X152.14205 Y130.72060 Z97.93316 E1.69517 F2400.00000
G1 X151.76902 Y130.33480 Z97.93342 E0.01771 F2400.00000
G1 X152.58361 Y130.34844 Z97.93382 E0.02689 F2400.00000
G1 X167.86313 Y130.60702 Z97.94124 E0.50430 F2400.00000
G1 X166.98098 Y182.72714 Z97.96658 E1.72021 F2400.00000
G1 X150.88688 Y182.45497 Z97.97440 E0.53118 F2400.00000
G1 X151.76902 Y130.33480 Z97.99974 E1.72021 F2400.00000
G1 X151.39600 Y129.94901 Z98.00000 E0.01771 F2400.00000
G1 X151.49699 Y129.95000 Z98.00000 E0.00327 F2400.00000
; Layers: 784
G0 X151.49699 Y129.95000 Z98.00000 F2400.00000
G1 X152.61600 Y129.96899 Z98.00054 E0.03693 F2400.00000
G1 X168.35300 Y130.23599 Z98.00819 E0.51940 F2400.00000
G1 X167.45799 Y183.11501 Z98.03389 E1.74526 F2400.00000
G1 X150.60201 Y182.83000 Z98.04209 E0.55633 F2400.00000
G1 X151.49699 Y129.95000 Z98.06779 E1.74529 F2400.00000
G1 X152.24304 Y130.72177 Z98.06831 E0.03542 F2400.00000
G1 X152.60312 Y130.72788 Z98.06849 E0.01188 F2400.00000
G1 X167.58126 Y130.98201 Z98.07577 E0.49435 F2400.00000
G1 X166.71195 Y182.34328 Z98.10073 E1.69517 F2400.00000
G1 X151.37374 Y182.08394 Z98.10819 E0.50623 F2400.00000
G1 X152.24304 Y130.72177 Z98.13316 E1.69519 F2400.00000
G1 X151.87002 Y130.33588 Z98.13342 E0.01771 F2400.00000
G1 X152.60956 Y130.34844 Z98.13378 E0.02441 F2400.00000
G1 X167.96713 Y130.60900 Z98.14124 E0.50687 F2400.00000
G1 X167.08497 Y182.72914 Z98.16658 E1.72021 F2400.00000
G1 X150.98787 Y182.45697 Z98.17440 E0.53128 F2400.00000
G1 X151.87002 Y130.33588 Z98.19974 E1.72024 F2400.00000
G1 X151.49699 Y129.95000 Z98.20000 E0.01771 F2400.00000
G1 X151.59900 Y129.95200 Z98.20000 E0.00330 F2400.00000
; Layers: 785
G0 X151.59900 Y129.95200 Z98.20000 F2400.00000
G1 X152.64200 Y129.97000 Z98.20051 E0.03442 F2400.00000
G1 X168.45799 Y130.23700 Z98.20820 E0.52200 F2400.00000
G1 X167.56300 Y183.11700 Z98.23390 E1.74529 F2400.00000
G1 X150.70399 Y182.83200 Z98.24209 E0.55643 F2400.00000
G1 X151.59900 Y129.95200 Z98.26780 E1.74529 F2400.00000
G1 X152.34504 Y130.72399 Z98.26832 E0.03543 F2400.00000
G1 X152.62904 Y130.72889 Z98.26846 E0.00937 F2400.00000
G1 X167.68626 Y130.98308 Z98.27577 E0.49696 F2400.00000
G1 X166.81696 Y182.34528 Z98.30074 E1.69520 F2400.00000
G1 X151.47573 Y182.08594 Z98.30820 E0.50633 F2400.00000
G1 X152.34504 Y130.72399 Z98.33316 E1.69519 F2400.00000
G1 X151.97202 Y130.33799 Z98.33342 E0.01771 F2400.00000
G1 X152.63552 Y130.34945 Z98.33374 E0.02190 F2400.00000
G1 X168.07212 Y130.61004 Z98.34125 E0.50948 F2400.00000
G1 X167.18998 Y182.73114 Z98.36658 E1.72024 F2400.00000
G1 X151.08986 Y182.45897 Z98.37441 E0.53138 F2400.00000
G1 X151.97202 Y130.33799 Z98.39974 E1.72024 F2400.00000
G1 X151.59900 Y129.95200 Z98.40000 E0.01771 F2400.00000
G1 X151.70100 Y129.95399 Z98.40000 E0.00330 F2400.00000
; Layers: 786
G0 X151.70100 Y129.95399 Z98.40000 F2400.00000
G1 X152.66800 Y129.97000 Z98.40047 E0.03192 F2400.00000
G1 X168.56300 Y130.23900 Z98.40819 E0.52461 F2400.00000
G1 X167.66800 Y183.11900 Z98.43390 E1.74529 F2400.00000
G1 X150.80600 Y182.83299 Z98.44209 E0.55653 F2400.00000
G1 X151.70100 Y129.95399 Z98.46779 E1.74526 F2400.00000
G1 X152.44706 Y130.72545 Z98.46831 E0.03542 F2400.00000
G1 X152.65530 Y130.72889 Z98.46842 E0.00687 F2400.00000
G1 X167.79127 Y130.98505 Z98.47577 E0.49956 F2400.00000
G1 X166.92195 Y182.34724 Z98.50074 E1.69520 F2400.00000
G1 X151.57774 Y182.08697 Z98.50819 E0.50643 F2400.00000
G1 X152.44706 Y130.72545 Z98.53316 E1.69517 F2400.00000
G1 X152.07403 Y130.33972 Z98.53342 E0.01771 F2400.00000
G1 X152.66165 Y130.34945 Z98.53370 E0.01939 F2400.00000
G1 X168.17714 Y130.61202 Z98.54125 E0.51208 F2400.00000
G1 X167.29498 Y182.73312 Z98.56658 E1.72024 F2400.00000
G1 X151.19187 Y182.45998 Z98.57441 E0.53148 F2400.00000
G1 X152.07403 Y130.33972 Z98.59974 E1.72022 F2400.00000
G1 X151.70100 Y129.95399 Z98.60000 E0.01771 F2400.00000
G1 X151.80299 Y129.95500 Z98.60000 E0.00330 F2400.00000
; Layers: 787
G0 X151.80299 Y129.95500 Z98.60000 F2400.00000
G1 X152.69400 Y129.97099 Z98.60044 E0.02941 F2400.00000
G1 X168.66701 Y130.24100 Z98.60820 E0.52718 F2400.00000
G1 X167.77200 Y183.12000 Z98.63390 E1.74526 F2400.00000
G1 X150.90800 Y182.83501 Z98.64210 E0.55659 F2400.00000
G1 X151.80299 Y129.95500 Z98.66780 E1.74529 F2400.00000
G1 X152.54903 Y130.72751 Z98.66832 E0.03544 F2400.00000
G1 X152.68078 Y130.72988 Z98.66838 E0.00435 F2400.00000
G1 X167.89527 Y130.98706 Z98.67578 E0.50215 F2400.00000
G1 X167.02596 Y182.34828 Z98.70074 E1.69516 F2400.00000
G1 X151.67974 Y182.08894 Z98.70820 E0.50650 F2400.00000
G1 X152.54903 Y130.72751 Z98.73316 E1.69517 F2400.00000
G1 X152.17601 Y130.34126 Z98.73342 E0.01772 F2400.00000
G1 X152.68739 Y130.35044 Z98.73367 E0.01688 F2400.00000
G1 X168.28114 Y130.61403 Z98.74125 E0.51467 F2400.00000
G1 X167.39898 Y182.73414 Z98.76658 E1.72021 F2400.00000
G1 X151.29387 Y182.46197 Z98.77441 E0.53154 F2400.00000
G1 X152.17601 Y130.34126 Z98.79974 E1.72023 F2400.00000
G1 X151.80299 Y129.95500 Z98.80000 E0.01772 F2400.00000
G1 X151.90500 Y129.95700 Z98.80000 E0.00330 F2400.00000
; Layers: 788
G0 X151.90500 Y129.95700 Z98.80000 F2400.00000
G1 X152.71899 Y129.97099 Z98.80040 E0.02687 F2400.00000
G1 X168.77200 Y130.24300 Z98.80820 E0.52983 F2400.00000
G1 X167.87700 Y183.12199 Z98.83390 E1.74526 F2400.00000
G1 X151.00999 Y182.83701 Z98.84209 E0.55669 F2400.00000
G1 X151.90500 Y129.95700 Z98.86779 E1.74529 F2400.00000
G1 X152.65104 Y130.72894 Z98.86832 E0.03543 F2400.00000
G1 X152.70604 Y130.72988 Z98.86834 E0.00182 F2400.00000
G1 X168.00027 Y130.98903 Z98.87578 E0.50478 F2400.00000
G1 X167.13095 Y182.35028 Z98.90074 E1.69516 F2400.00000
G1 X151.78173 Y182.09094 Z98.90820 E0.50660 F2400.00000
G1 X152.65104 Y130.72894 Z98.93316 E1.69519 F2400.00000
G1 X152.27802 Y130.34297 Z98.93342 E0.01771 F2400.00000
G1 X152.71252 Y130.35044 Z98.93363 E0.01434 F2400.00000
G1 X168.38614 Y130.61601 Z98.94125 E0.51730 F2400.00000
G1 X167.50398 Y182.73614 Z98.96658 E1.72021 F2400.00000
G1 X151.39586 Y182.46397 Z98.97441 E0.53164 F2400.00000
G1 X152.27802 Y130.34297 Z98.99974 E1.72024 F2400.00000
G1 X151.90500 Y129.95700 Z99.00000 E0.01771 F2400.00000
G1 X152.00600 Y129.95900 Z99.00000 E0.00327 F2400.00000
; Layers: 789
G0 X152.00600 Y129.95900 Z99.00000 F2400.00000
G1 X152.74500 Y129.97099 Z99.00036 E0.02439 F2400.00000
G1 X168.87601 Y130.24400 Z99.00820 E0.53240 F2400.00000
G1 X167.98199 Y183.12399 Z99.03389 E1.74529 F2400.00000
G1 X151.11099 Y182.83800 Z99.04209 E0.55682 F2400.00000
G1 X152.00600 Y129.95900 Z99.06779 E1.74526 F2400.00000
G1 X152.75205 Y130.73022 Z99.06831 E0.03541 F2400.00000
G1 X168.10429 Y130.99005 Z99.07577 E0.50670 F2400.00000
G1 X167.23593 Y182.35224 Z99.10073 E1.69519 F2400.00000
G1 X151.88273 Y182.09197 Z99.10820 E0.50673 F2400.00000
G1 X152.75205 Y130.73022 Z99.13316 E1.69518 F2400.00000
G1 X152.37902 Y130.34460 Z99.13342 E0.01771 F2400.00000
G1 X152.73871 Y130.35044 Z99.13359 E0.01187 F2400.00000
G1 X168.49015 Y130.61703 Z99.14125 E0.51987 F2400.00000
G1 X167.60896 Y182.73811 Z99.16658 E1.72024 F2400.00000
G1 X151.49686 Y182.46498 Z99.17441 E0.53178 F2400.00000
G1 X152.37902 Y130.34460 Z99.19974 E1.72022 F2400.00000
G1 X152.00600 Y129.95900 Z99.20000 E0.01770 F2400.00000
G1 X152.10800 Y129.96100 Z99.20000 E0.00330 F2400.00000
; Layers: 790
G0 X152.10800 Y129.96100 Z99.20000 F2400.00000
G1 X152.77100 Y129.97200 Z99.20032 E0.02188 F2400.00000
G1 X168.98100 Y130.24600 Z99.20820 E0.53501 F2400.00000
G1 X168.08600 Y183.12601 Z99.23390 E1.74529 F2400.00000
G1 X151.21300 Y182.84000 Z99.24210 E0.55689 F2400.00000
G1 X152.10800 Y129.96100 Z99.26780 E1.74526 F2400.00000
G1 X152.85405 Y130.73251 Z99.26832 E0.03542 F2400.00000
G1 X168.20927 Y130.99207 Z99.27578 E0.50679 F2400.00000
G1 X167.33995 Y182.35425 Z99.30074 E1.69520 F2400.00000
G1 X151.98473 Y182.09397 Z99.30820 E0.50680 F2400.00000
G1 X152.85405 Y130.73251 Z99.33316 E1.69517 F2400.00000
G1 X152.48103 Y130.34674 Z99.33342 E0.01771 F2400.00000
G1 X152.76464 Y130.35145 Z99.33356 E0.00936 F2400.00000
G1 X168.59513 Y130.61903 Z99.34125 E0.52248 F2400.00000
G1 X167.71298 Y182.74013 Z99.36658 E1.72024 F2400.00000
G1 X151.59887 Y182.46698 Z99.37441 E0.53184 F2400.00000
G1 X152.48103 Y130.34674 Z99.39974 E1.72021 F2400.00000
G1 X152.10800 Y129.96100 Z99.40000 E0.01771 F2400.00000
G1 X152.21001 Y129.96201 Z99.40000 E0.00330 F2400.00000
; Layers: 791
G0 X152.21001 Y129.96201 Z99.40000 F2400.00000
G1 X152.79700 Y129.97200 Z99.40028 E0.01937 F2400.00000
G1 X169.08600 Y130.24800 Z99.40820 E0.53761 F2400.00000
G1 X168.19099 Y183.12801 Z99.43390 E1.74529 F2400.00000
G1 X151.31500 Y182.84200 Z99.44210 E0.55699 F2400.00000
G1 X152.21001 Y129.96201 Z99.46779 E1.74529 F2400.00000
G1 X152.95605 Y130.73380 Z99.46831 E0.03542 F2400.00000
G1 X168.31426 Y130.99403 Z99.47578 E0.50689 F2400.00000
G1 X167.44495 Y182.35625 Z99.50074 E1.69520 F2400.00000
G1 X152.08674 Y182.09597 Z99.50820 E0.50689 F2400.00000
G1 X152.95605 Y130.73380 Z99.53316 E1.69519 F2400.00000
G1 X152.58303 Y130.34791 Z99.53342 E0.01771 F2400.00000
G1 X152.79055 Y130.35145 Z99.53352 E0.00685 F2400.00000
G1 X168.70013 Y130.62102 Z99.54125 E0.52509 F2400.00000
G1 X167.81797 Y182.74213 Z99.56658 E1.72024 F2400.00000
G1 X151.70087 Y182.46898 Z99.57441 E0.53194 F2400.00000
G1 X152.58303 Y130.34791 Z99.59974 E1.72024 F2400.00000
G1 X152.21001 Y129.96201 Z99.60000 E0.01771 F2400.00000
G1 X152.31200 Y129.96400 Z99.60000 E0.00330 F2400.00000
; Layers: 792
G0 X152.31200 Y129.96400 Z99.60000 F2400.00000
G1 X152.82300 Y129.97301 Z99.60025 E0.01687 F2400.00000
G1 X169.19000 Y130.25000 Z99.60820 E0.54019 F2400.00000
G1 X168.29500 Y183.12900 Z99.63390 E1.74526 F2400.00000
G1 X151.41701 Y182.84399 Z99.64210 E0.55705 F2400.00000
G1 X152.31200 Y129.96400 Z99.66780 E1.74529 F2400.00000
G1 X153.05804 Y130.73609 Z99.66832 E0.03543 F2400.00000
G1 X168.41827 Y130.99605 Z99.67578 E0.50696 F2400.00000
G1 X167.54895 Y182.35729 Z99.70074 E1.69516 F2400.00000
G1 X152.18874 Y182.09792 Z99.70820 E0.50696 F2400.00000
G1 X153.05804 Y130.73609 Z99.73316 E1.69518 F2400.00000
G1 X152.68502 Y130.35014 Z99.73342 E0.01771 F2400.00000
G1 X152.81644 Y130.35245 Z99.73349 E0.00434 F2400.00000
G1 X168.80413 Y130.62302 Z99.74126 E0.52767 F2400.00000
G1 X167.92197 Y182.74314 Z99.76658 E1.72021 F2400.00000
G1 X151.80288 Y182.47096 Z99.77442 E0.53201 F2400.00000
G1 X152.68502 Y130.35014 Z99.79974 E1.72023 F2400.00000
G1 X152.31200 Y129.96400 Z99.80000 E0.01772 F2400.00000
G1 X152.41299 Y129.96600 Z99.80000 E0.00327 F2400.00000
; Layers: 793
G0 X152.41299 Y129.96600 Z99.80000 F2400.00000
G1 X152.84900 Y129.97301 Z99.80021 E0.01439 F2400.00000
G1 X169.29500 Y130.25101 Z99.80820 E0.54280 F2400.00000
G1 X168.39999 Y183.13100 Z99.83390 E1.74529 F2400.00000
G1 X151.51801 Y182.84500 Z99.84210 E0.55719 F2400.00000
G1 X152.41299 Y129.96600 Z99.86779 E1.74526 F2400.00000
G1 X153.15905 Y130.73736 Z99.86832 E0.03541 F2400.00000
G1 X168.52326 Y130.99707 Z99.87578 E0.50709 F2400.00000
G1 X167.65395 Y182.35925 Z99.90074 E1.69519 F2400.00000
G1 X152.28974 Y182.09897 Z99.90820 E0.50709 F2400.00000
G1 X153.15905 Y130.73736 Z99.93316 E1.69518 F2400.00000
G1 X152.78602 Y130.35154 Z99.93342 E0.01771 F2400.00000
G1 X152.84274 Y130.35246 Z99.93345 E0.00187 F2400.00000
G1 X168.90913 Y130.62404 Z99.94125 E0.53027 F2400.00000
G1 X168.02697 Y182.74512 Z99.96658 E1.72024 F2400.00000
G1 X151.90387 Y182.47198 Z99.97441 E0.53214 F2400.00000
G1 X152.78602 Y130.35154 Z99.99974 E1.72022 F2400.00000
G1 X152.41299 Y129.96600 Z100.00000 E0.01770 F2400.00000
G1 X152.51500 Y129.96800 Z100.00000 E0.00330 F2400.00000
; Layers: 794
G0 X152.51500 Y129.96800 Z100.00000 F2400.00000
G1 X152.87399 Y129.97400 Z100.00017 E0.01185 F2400.00000
G1 X169.39900 Y130.25301 Z100.00820 E0.54540 F2400.00000
G1 X168.50500 Y183.13300 Z100.03389 E1.74529 F2400.00000
G1 X151.62000 Y182.84700 Z100.04210 E0.55729 F2400.00000
G1 X152.51500 Y129.96800 Z100.06779 E1.74526 F2400.00000
G1 X153.26105 Y130.73964 Z100.06831 E0.03542 F2400.00000
G1 X168.62728 Y130.99908 Z100.07578 E0.50716 F2400.00000
G1 X167.75894 Y182.36125 Z100.10073 E1.69519 F2400.00000
G1 X152.39173 Y182.10096 Z100.10820 E0.50719 F2400.00000
G1 X153.26105 Y130.73964 Z100.13316 E1.69517 F2400.00000
G1 X152.88802 Y130.35379 Z100.13342 E0.01771 F2400.00000
G1 X169.01314 Y130.62605 Z100.14125 E0.53220 F2400.00000
G1 X168.13197 Y182.74712 Z100.16658 E1.72024 F2400.00000
G1 X152.00586 Y182.47398 Z100.17441 E0.53224 F2400.00000
G1 X152.88802 Y130.35379 Z100.19974 E1.72021 F2400.00000
G1 X152.51500 Y129.96800 Z100.20000 E0.01771 F2400.00000
G1 X152.61700 Y129.96899 Z100.20000 E0.00330 F2400.00000
; Layers: 795
G0 X152.61700 Y129.96899 Z100.20000 F2400.00000
G1 X152.89999 Y129.97400 Z100.20014 E0.00934 F2400.00000
G1 X169.50400 Y130.25500 Z100.20821 E0.54801 F2400.00000
G1 X168.60899 Y183.13499 Z100.23390 E1.74529 F2400.00000
G1 X151.72200 Y182.84900 Z100.24210 E0.55735 F2400.00000
G1 X152.61700 Y129.96899 Z100.26780 E1.74529 F2400.00000
G1 X153.36305 Y130.74094 Z100.26832 E0.03543 F2400.00000
G1 X168.73226 Y131.00105 Z100.27578 E0.50726 F2400.00000
G1 X167.86295 Y182.36325 Z100.30074 E1.69520 F2400.00000
G1 X152.49374 Y182.10296 Z100.30821 E0.50726 F2400.00000
G1 X153.36305 Y130.74094 Z100.33316 E1.69519 F2400.00000
G1 X152.99002 Y130.35508 Z100.33342 E0.01771 F2400.00000
G1 X169.11813 Y130.62803 Z100.34126 E0.53230 F2400.00000
G1 X168.23597 Y182.74912 Z100.36658 E1.72024 F2400.00000
G1 X152.10787 Y182.47598 Z100.37442 E0.53230 F2400.00000
G1 X152.99002 Y130.35508 Z100.39974 E1.72024 F2400.00000
G1 X152.61700 Y129.96899 Z100.40000 E0.01772 F2400.00000
G1 X152.71899 Y129.97099 Z100.40000 E0.00330 F2400.00000
; Layers: 796
G0 X152.71899 Y129.97099 Z100.40000 F2400.00000
G1 X152.92599 Y129.97400 Z100.40010 E0.00683 F2400.00000
G1 X169.60899 Y130.25700 Z100.40820 E0.55062 F2400.00000
G1 X168.71400 Y183.13600 Z100.43390 E1.74526 F2400.00000
G1 X151.82401 Y182.85100 Z100.44210 E0.55745 F2400.00000
G1 X152.71899 Y129.97099 Z100.46779 E1.74529 F2400.00000
G1 X153.46505 Y130.74225 Z100.46831 E0.03541 F2400.00000
G1 X168.83726 Y131.00302 Z100.47578 E0.50736 F2400.00000
G1 X167.96796 Y182.36430 Z100.50074 E1.69517 F2400.00000
G1 X152.59574 Y182.10491 Z100.50820 E0.50736 F2400.00000
G1 X153.46505 Y130.74225 Z100.53316 E1.69521 F2400.00000
G1 X153.09203 Y130.35637 Z100.53342 E0.01771 F2400.00000
G1 X169.22313 Y130.63001 Z100.54126 E0.53240 F2400.00000
G1 X168.34098 Y182.75015 Z100.56658 E1.72021 F2400.00000
G1 X152.20987 Y182.47796 Z100.57442 E0.53240 F2400.00000
G1 X153.09203 Y130.35637 Z100.59974 E1.72026 F2400.00000
G1 X152.71899 Y129.97099 Z100.60000 E0.01770 F2400.00000
G1 X152.82001 Y129.97301 Z100.60000 E0.00327 F2400.00000
; Layers: 797
G0 X152.82001 Y129.97301 Z100.60000 F2400.00000
G1 X152.95200 Y129.97501 Z100.60007 E0.00436 F2400.00000
G1 X169.71300 Y130.25900 Z100.60821 E0.55319 F2400.00000
G1 X168.81799 Y183.13800 Z100.63390 E1.74526 F2400.00000
G1 X151.92599 Y182.85201 Z100.64211 E0.55752 F2400.00000
G1 X152.82001 Y129.97301 Z100.66780 E1.74526 F2400.00000
G1 X153.56607 Y130.74452 Z100.66832 E0.03542 F2400.00000
G1 X168.94126 Y131.00504 Z100.67579 E0.50745 F2400.00000
G1 X168.07195 Y182.36626 Z100.70074 E1.69516 F2400.00000
G1 X152.69772 Y182.10596 Z100.70821 E0.50742 F2400.00000
G1 X153.56607 Y130.74452 Z100.73316 E1.69517 F2400.00000
G1 X153.19304 Y130.35864 Z100.73342 E0.01771 F2400.00000
G1 X169.32713 Y130.63202 Z100.74126 E0.53250 F2400.00000
G1 X168.44497 Y182.75213 Z100.76658 E1.72021 F2400.00000
G1 X152.31186 Y182.47898 Z100.77442 E0.53247 F2400.00000
G1 X153.19304 Y130.35864 Z100.79974 E1.72022 F2400.00000
G1 X152.82001 Y129.97301 Z100.80000 E0.01771 F2400.00000
G1 X152.92200 Y129.97400 Z100.80000 E0.00330 F2400.00000
; Layers: 798
G0 X152.92200 Y129.97400 Z100.80000 F2400.00000
G1 X152.97800 Y129.97501 Z100.80003 E0.00185 F2400.00000
G1 X169.81799 Y130.25999 Z100.80821 E0.55580 F2400.00000
G1 X168.92300 Y183.14000 Z100.83390 E1.74529 F2400.00000
G1 X152.02699 Y182.85400 Z100.84210 E0.55765 F2400.00000
G1 X152.92200 Y129.97400 Z100.86779 E1.74529 F2400.00000
G1 X153.66804 Y130.74579 Z100.86832 E0.03542 F2400.00000
G1 X169.04626 Y131.00604 Z100.87579 E0.50755 F2400.00000
G1 X168.17696 Y182.36826 Z100.90074 E1.69520 F2400.00000
G1 X152.79873 Y182.10796 Z100.90821 E0.50755 F2400.00000
G1 X153.66804 Y130.74579 Z100.93316 E1.69519 F2400.00000
G1 X153.29502 Y130.35993 Z100.93342 E0.01771 F2400.00000
G1 X169.43213 Y130.63302 Z100.94126 E0.53260 F2400.00000
G1 X168.54998 Y182.75413 Z100.96658 E1.72024 F2400.00000
G1 X152.41286 Y182.48098 Z100.97442 E0.53260 F2400.00000
G1 X153.29502 Y130.35993 Z100.99974 E1.72024 F2400.00000
G1 X152.92200 Y129.97400 Z101.00000 E0.01771 F2400.00000
G1 X153.02400 Y129.97600 Z101.00000 E0.00330 F2400.00000
; Layers: 799
G0 X153.02400 Y129.97600 Z101.00000 F2400.00000
G1 X169.92300 Y130.26199 Z101.00821 E0.55775 F2400.00000
G1 X169.02800 Y183.14200 Z101.03389 E1.74529 F2400.00000
G1 X152.12900 Y182.85600 Z101.04210 E0.55775 F2400.00000
G1 X153.02400 Y129.97600 Z101.06779 E1.74529 F2400.00000
G1 X153.77005 Y130.74773 Z101.06831 E0.03542 F2400.00000
G1 X169.15127 Y131.00804 Z101.07578 E0.50765 F2400.00000
G1 X168.28195 Y182.37026 Z101.10073 E1.69520 F2400.00000
G1 X152.90073 Y182.10995 Z101.10821 E0.50765 F2400.00000
G1 X153.77005 Y130.74773 Z101.13316 E1.69520 F2400.00000
G1 X153.39703 Y130.36187 Z101.13342 E0.01771 F2400.00000
G1 X169.53714 Y130.63502 Z101.14126 E0.53270 F2400.00000
G1 X168.65498 Y182.75613 Z101.16658 E1.72024 F2400.00000
G1 X152.51487 Y182.48298 Z101.17442 E0.53270 F2400.00000
G1 X153.39703 Y130.36187 Z101.19974 E1.72024 F2400.00000
G1 X153.02400 Y129.97600 Z101.20000 E0.01771 F2400.00000
; --- Helical -> LbL Transition Wedge (extrude 1 -> 0) ---
G1 X169.92300 Y130.26199 Z101.20000 E0.53485 F2400.00000
G1 X169.02800 Y183.14200 Z101.20000 E1.44949 F2400.00000
G1 X152.12900 Y182.85600 Z101.20000 E0.44032 F2400.00000
G1 X153.02400 Y129.97600 Z101.20000 E1.15369 F2400.00000
G1 X153.77005 Y130.74773 Z101.20000 E0.02332 F2400.00000
G1 X169.15127 Y131.00804 Z101.20000 E0.31529 F2400.00000
G1 X168.28195 Y182.37026 Z101.20000 E0.84135 F2400.00000
G1 X152.90073 Y182.10995 Z101.20000 E0.23299 F2400.00000
G1 X153.77005 Y130.74773 Z101.20000 E0.56654 F2400.00000
G1 X153.39703 Y130.36187 Z101.20000 E0.00590 F2400.00000
G1 X169.53714 Y130.63502 Z101.20000 E0.15645 F2400.00000
G1 X168.65498 Y182.75613 Z101.20000 E0.28745 F2400.00000
G1 X152.51487 Y182.48298 Z101.20000 E0.06813 F2400.00000
G1 X153.39703 Y130.36187 Z101.20000 E0.00224 F2400.00000
G0 X153.02400 Y129.97600 Z101.20000 F2400.00000
G1 X153.12601 Y129.97800 Z101.20000 E0.00330 F2400.00000
; Layers: 800
G0 X153.12601 Y129.97800 Z101.40000 F2400.00000
G1 X170.02699 Y130.26401 Z101.40000 E0.55781 F2400.00000
G1 X169.13200 Y183.14301 Z101.40000 E1.74526 F2400.00000
G1 X152.23100 Y182.85699 Z101.40000 E0.55781 F2400.00000
G1 X153.12601 Y129.97800 Z101.40000 E1.74526 F2400.00000
G1 X153.87205 Y130.74973 Z101.40000 E0.03542 F2400.00000
G1 X169.25526 Y131.01006 Z101.40000 E0.50772 F2400.00000
G1 X168.38596 Y182.37127 Z101.40000 E1.69516 F2400.00000
G1 X153.00274 Y182.11095 Z101.40000 E0.50772 F2400.00000
G1 X153.87205 Y130.74973 Z101.40000 E1.69516 F2400.00000
G1 X153.49903 Y130.36386 Z101.40000 E0.01771 F2400.00000
G1 X169.64112 Y130.63703 Z101.40000 E0.53277 F2400.00000
G1 X168.75898 Y182.75714 Z101.40000 E1.72021 F2400.00000
G1 X152.61687 Y182.48397 Z101.40000 E0.53277 F2400.00000
G1 X153.49903 Y130.36386 Z101.40000 E1.72021 F2400.00000
G1 X153.12601 Y129.97800 Z101.40000 E0.01771 F2400.00000
G1 X153.22800 Y129.98000 Z101.40000 E0.00330 F2400.00000
; Layers: 801
G0 X153.22800 Y129.98000 Z101.60000 F2400.00000
G1 X170.13200 Y130.26601 Z101.60000 E0.55791 F2400.00000
G1 X169.23700 Y183.14500 Z101.60000 E1.74526 F2400.00000
G1 X152.33299 Y182.85899 Z101.60000 E0.55791 F2400.00000
G1 X153.22800 Y129.98000 Z101.60000 E1.74526 F2400.00000
G1 X153.97404 Y130.75173 Z101.60000 E0.03542 F2400.00000
G1 X169.36027 Y131.01206 Z101.60000 E0.50782 F2400.00000
G1 X168.49095 Y182.37327 Z101.60000 E1.69516 F2400.00000
G1 X153.10473 Y182.11294 Z101.60000 E0.50782 F2400.00000
G1 X153.97404 Y130.75173 Z101.60000 E1.69516 F2400.00000
G1 X153.60102 Y130.36586 Z101.60000 E0.01771 F2400.00000
G1 X169.74614 Y130.63903 Z101.60000 E0.53287 F2400.00000
G1 X168.86398 Y182.75914 Z101.60000 E1.72021 F2400.00000
G1 X152.71886 Y182.48597 Z101.60000 E0.53287 F2400.00000
G1 X153.60102 Y130.36586 Z101.60000 E1.72021 F2400.00000
G1 X153.22800 Y129.98000 Z101.60000 E0.01771 F2400.00000
G1 X155.93706 Y130.02583 Z101.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 802
G0 X153.22800 Y129.98000 Z102.00000 F20000.00000
G0 X114.11800 Y129.31799 Z102.00000 F20000.00000
G0 X114.11800 Y129.31799 Z85.80000 F20000.00000
G0 X114.11800 Y129.31799 Z85.60000 F20000.00000
; Layers: 803
; --- LbL -> Helical Transition Wedge (extrude 0 -> 1) ---
G0 X114.11800 Y129.31799 Z85.50000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.22300 Y182.19701 Z85.51252 E0.98190 F2400.00000
G1 X94.55900 Y181.88100 Z85.51694 E0.36018 F2400.00000
G1 X95.45400 Y129.00200 Z85.52946 E1.12973 F2400.00000
G1 X104.61200 Y129.15700 Z85.53163 E0.19893 F2400.00000
G1 X114.11800 Y129.31799 Z85.53388 E0.21002 F2400.00000
G1 X113.34626 Y130.06403 Z85.53414 E0.02376 F2400.00000
G1 X112.47695 Y181.42527 Z85.54630 E1.24001 F2400.00000
G1 X95.33073 Y181.13495 Z85.55036 E0.42545 F2400.00000
G1 X96.20005 Y129.77373 Z85.56252 E1.37750 F2400.00000
G1 X104.59915 Y129.91589 Z85.56451 E0.22802 F2400.00000
G1 X113.34626 Y130.06403 Z85.56658 E0.24046 F2400.00000
G1 X113.73213 Y129.69101 Z85.56671 E0.01476 F2400.00000
G1 X112.84998 Y181.81114 Z85.57905 E1.54003 F2400.00000
G1 X94.94487 Y181.50798 Z85.58329 E0.54158 F2400.00000
G1 X95.82703 Y129.38787 Z85.59563 E1.68265 F2400.00000
G1 X104.60558 Y129.53644 Z85.59771 E0.28642 F2400.00000
G1 X113.73213 Y129.69101 Z85.59987 E0.30103 F2400.00000
G1 X114.11800 Y129.31799 Z85.60000 E0.01771 F2400.00000
G1 X114.01600 Y129.31599 Z85.60000 E0.00330 F2400.00000
; Layers: 804
G0 X114.01600 Y129.31599 Z85.60000 F2400.00000
G1 X113.12100 Y182.19600 Z85.62505 E0.98191 F2400.00000
G1 X94.45300 Y181.88000 Z85.63389 E0.36026 F2400.00000
G1 X95.34800 Y129.00000 Z85.65893 E1.12975 F2400.00000
G1 X104.63100 Y129.15700 Z85.66332 E0.20169 F2400.00000
G1 X114.01600 Y129.31599 Z85.66777 E0.20735 F2400.00000
G1 X113.24426 Y130.06203 Z85.66828 E0.02376 F2400.00000
G1 X112.37496 Y181.42426 Z85.69260 E1.24002 F2400.00000
G1 X95.22474 Y181.13396 Z85.70072 E0.42555 F2400.00000
G1 X96.09405 Y129.77173 Z85.72505 E1.37753 F2400.00000
G1 X104.61815 Y129.91589 Z85.72908 E0.23145 F2400.00000
G1 X113.24426 Y130.06203 Z85.73317 E0.23713 F2400.00000
G1 X113.63013 Y129.68901 Z85.73342 E0.01476 F2400.00000
G1 X112.74798 Y181.81013 Z85.75810 E1.54005 F2400.00000
G1 X94.83887 Y181.50698 Z85.76659 E0.54170 F2400.00000
G1 X95.72102 Y129.38586 Z85.79127 E1.68268 F2400.00000
G1 X104.62457 Y129.53644 Z85.79548 E0.29054 F2400.00000
G1 X113.63013 Y129.68901 Z85.79975 E0.29704 F2400.00000
G1 X114.01600 Y129.31599 Z85.80000 E0.01771 F2400.00000
G1 X113.91400 Y129.31400 Z85.80000 E0.00330 F2400.00000
; Layers: 805
G0 X113.91400 Y129.31400 Z85.80000 F2400.00000
G1 X113.01900 Y182.19400 Z85.82504 E1.74529 F2400.00000
G1 X94.34700 Y181.87801 Z85.83388 E0.61626 F2400.00000
G1 X95.24200 Y128.99800 Z85.85892 E1.74529 F2400.00000
G1 X104.65000 Y129.15700 Z85.86338 E0.31051 F2400.00000
G1 X113.91400 Y129.31400 Z85.86777 E0.30576 F2400.00000
G1 X113.14227 Y130.06003 Z85.86827 E0.03542 F2400.00000
G1 X112.27295 Y181.42227 Z85.89260 E1.69520 F2400.00000
G1 X95.11874 Y181.13196 Z85.90072 E0.56617 F2400.00000
G1 X95.98804 Y129.76972 Z85.92504 E1.69520 F2400.00000
G1 X104.63716 Y129.91589 Z85.92914 E0.28546 F2400.00000
G1 X113.14227 Y130.06003 Z85.93316 E0.28071 F2400.00000
G1 X113.52813 Y129.68701 Z85.93342 E0.01771 F2400.00000
G1 X112.64597 Y181.80813 Z85.95810 E1.72024 F2400.00000
G1 X94.73287 Y181.50498 Z85.96658 E0.59122 F2400.00000
G1 X95.61502 Y129.38386 Z85.99126 E1.72024 F2400.00000
G1 X104.64358 Y129.53644 Z85.99554 E0.29799 F2400.00000
G1 X113.52813 Y129.68701 Z85.99975 E0.29323 F2400.00000
G1 X113.91400 Y129.31400 Z86.00000 E0.01771 F2400.00000
G1 X113.81200 Y129.31300 Z86.00000 E0.00330 F2400.00000
; Layers: 806
G0 X113.81200 Y129.31300 Z86.00000 F2400.00000
G1 X112.91700 Y182.19200 Z86.02504 E1.74526 F2400.00000
G1 X94.24100 Y181.87601 Z86.03388 E0.61640 F2400.00000
G1 X95.13600 Y128.99600 Z86.05892 E1.74529 F2400.00000
G1 X104.66900 Y129.15800 Z86.06343 E0.31463 F2400.00000
G1 X113.81200 Y129.31300 Z86.06776 E0.30176 F2400.00000
G1 X113.04026 Y130.05903 Z86.06827 E0.03542 F2400.00000
G1 X112.17095 Y181.42027 Z86.09259 E1.69516 F2400.00000
G1 X95.01273 Y181.12996 Z86.10072 E0.56630 F2400.00000
G1 X95.88205 Y129.76779 Z86.12504 E1.69519 F2400.00000
G1 X104.65612 Y129.91690 Z86.12919 E0.28959 F2400.00000
G1 X113.04026 Y130.05903 Z86.13316 E0.27672 F2400.00000
G1 X113.42613 Y129.68602 Z86.13341 E0.01771 F2400.00000
G1 X112.54398 Y181.80614 Z86.15809 E1.72021 F2400.00000
G1 X94.62687 Y181.50298 Z86.16658 E0.59135 F2400.00000
G1 X95.50902 Y129.38190 Z86.19126 E1.72024 F2400.00000
G1 X104.66256 Y129.53745 Z86.19559 E0.30211 F2400.00000
G1 X113.42613 Y129.68602 Z86.19974 E0.28924 F2400.00000
G1 X113.81200 Y129.31300 Z86.20000 E0.01771 F2400.00000
G1 X113.71000 Y129.31100 Z86.20000 E0.00330 F2400.00000
; Layers: 807
G0 X113.71000 Y129.31100 Z86.20000 F2400.00000
G1 X112.81500 Y182.19000 Z86.22504 E1.74526 F2400.00000
G1 X94.13500 Y181.87399 Z86.23388 E0.61653 F2400.00000
G1 X95.03000 Y128.99500 Z86.25892 E1.74526 F2400.00000
G1 X104.68800 Y129.15800 Z86.26349 E0.31876 F2400.00000
G1 X113.71000 Y129.31100 Z86.26777 E0.29777 F2400.00000
G1 X112.93826 Y130.05703 Z86.26827 E0.03542 F2400.00000
G1 X112.06896 Y181.41827 Z86.29259 E1.69516 F2400.00000
G1 X94.90674 Y181.12794 Z86.30072 E0.56643 F2400.00000
G1 X95.77605 Y129.76670 Z86.32504 E1.69516 F2400.00000
G1 X104.67516 Y129.91690 Z86.32925 E0.29371 F2400.00000
G1 X112.93826 Y130.05703 Z86.33317 E0.27272 F2400.00000
G1 X113.32413 Y129.68402 Z86.33342 E0.01771 F2400.00000
G1 X112.44198 Y181.80414 Z86.35810 E1.72021 F2400.00000
G1 X94.52087 Y181.50097 Z86.36658 E0.59148 F2400.00000
G1 X95.40302 Y129.38085 Z86.39126 E1.72021 F2400.00000
G1 X104.68158 Y129.53745 Z86.39566 E0.30624 F2400.00000
G1 X113.32413 Y129.68402 Z86.39975 E0.28525 F2400.00000
G1 X113.71000 Y129.31100 Z86.40000 E0.01771 F2400.00000
G1 X113.60700 Y129.30901 Z86.40000 E0.00333 F2400.00000
; Layers: 808
G0 X113.60700 Y129.30901 Z86.40000 F2400.00000
G1 X112.71300 Y182.18900 Z86.42504 E1.74529 F2400.00000
G1 X94.03000 Y181.87199 Z86.43388 E0.61663 F2400.00000
G1 X94.92400 Y128.99300 Z86.45892 E1.74526 F2400.00000
G1 X104.70700 Y129.15800 Z86.46355 E0.32288 F2400.00000
G1 X113.60700 Y129.30901 Z86.46776 E0.29374 F2400.00000
G1 X112.83528 Y130.05502 Z86.46827 E0.03542 F2400.00000
G1 X111.96694 Y181.41723 Z86.49259 E1.69520 F2400.00000
G1 X94.80172 Y181.12598 Z86.50072 E0.56653 F2400.00000
G1 X95.67007 Y129.76469 Z86.52504 E1.69517 F2400.00000
G1 X104.69416 Y129.91690 Z86.52931 E0.29784 F2400.00000
G1 X112.83528 Y130.05502 Z86.53316 E0.26870 F2400.00000
G1 X113.22114 Y129.68201 Z86.53342 E0.01771 F2400.00000
G1 X112.33997 Y181.80311 Z86.55809 E1.72024 F2400.00000
G1 X94.41586 Y181.49899 Z86.56658 E0.59158 F2400.00000
G1 X95.29703 Y129.37884 Z86.59126 E1.72021 F2400.00000
G1 X104.70058 Y129.53745 Z86.59571 E0.31036 F2400.00000
G1 X113.22114 Y129.68201 Z86.59974 E0.28122 F2400.00000
G1 X113.60700 Y129.30901 Z86.60000 E0.01771 F2400.00000
G1 X113.50500 Y129.30701 Z86.60000 E0.00330 F2400.00000
; Layers: 809
G0 X113.50500 Y129.30701 Z86.60000 F2400.00000
G1 X112.61100 Y182.18700 Z86.62504 E1.74529 F2400.00000
G1 X93.92400 Y181.87100 Z86.63389 E0.61676 F2400.00000
G1 X94.81900 Y128.99100 Z86.65892 E1.74529 F2400.00000
G1 X104.72600 Y129.15900 Z86.66361 E0.32698 F2400.00000
G1 X113.50500 Y129.30701 Z86.66777 E0.28975 F2400.00000
G1 X112.73328 Y130.05310 Z86.66828 E0.03542 F2400.00000
G1 X111.86494 Y181.41527 Z86.69259 E1.69519 F2400.00000
G1 X94.69574 Y181.12494 Z86.70072 E0.56666 F2400.00000
G1 X95.56505 Y129.76276 Z86.72504 E1.69520 F2400.00000
G1 X104.71317 Y129.91789 Z86.72937 E0.30193 F2400.00000
G1 X112.73328 Y130.05310 Z86.73317 E0.26470 F2400.00000
G1 X113.11914 Y129.68006 Z86.73342 E0.01771 F2400.00000
G1 X112.23797 Y181.80113 Z86.75810 E1.72024 F2400.00000
G1 X94.30987 Y181.49797 Z86.76659 E0.59171 F2400.00000
G1 X95.19202 Y129.37688 Z86.79126 E1.72024 F2400.00000
G1 X104.71958 Y129.53844 Z86.79577 E0.31445 F2400.00000
G1 X113.11914 Y129.68006 Z86.79975 E0.27722 F2400.00000
G1 X113.50500 Y129.30701 Z86.80000 E0.01771 F2400.00000
G1 X113.40300 Y129.30600 Z86.80000 E0.00330 F2400.00000
; Layers: 810
G0 X113.40300 Y129.30600 Z86.80000 F2400.00000
G1 X112.50800 Y182.18500 Z86.82503 E1.74526 F2400.00000
G1 X93.81800 Y181.86900 Z86.83388 E0.61686 F2400.00000
G1 X94.71300 Y128.98900 Z86.85892 E1.74529 F2400.00000
G1 X104.74500 Y129.15900 Z86.86367 E0.33110 F2400.00000
G1 X113.40300 Y129.30600 Z86.86777 E0.28576 F2400.00000
G1 X112.63126 Y130.05201 Z86.86827 E0.03542 F2400.00000
G1 X111.76196 Y181.41328 Z86.89259 E1.69516 F2400.00000
G1 X94.58974 Y181.12294 Z86.90072 E0.56676 F2400.00000
G1 X95.45904 Y129.76075 Z86.92503 E1.69520 F2400.00000
G1 X104.73213 Y129.91789 Z86.92942 E0.30606 F2400.00000
G1 X112.63126 Y130.05201 Z86.93316 E0.26071 F2400.00000
G1 X113.01713 Y129.67900 Z86.93342 E0.01771 F2400.00000
G1 X112.13498 Y181.79914 Z86.95809 E1.72021 F2400.00000
G1 X94.20387 Y181.49597 Z86.96658 E0.59181 F2400.00000
G1 X95.08602 Y129.37487 Z86.99126 E1.72024 F2400.00000
G1 X104.73857 Y129.53844 Z86.99583 E0.31858 F2400.00000
G1 X113.01713 Y129.67900 Z86.99975 E0.27323 F2400.00000
G1 X113.40300 Y129.30600 Z87.00000 E0.01771 F2400.00000
G1 X113.30100 Y129.30400 Z87.00000 E0.00330 F2400.00000
; Layers: 811
G0 X113.30100 Y129.30400 Z87.00000 F2400.00000
G1 X112.40600 Y182.18300 Z87.02503 E1.74526 F2400.00000
G1 X93.71200 Y181.86700 Z87.03388 E0.61699 F2400.00000
G1 X94.60700 Y128.98801 Z87.05891 E1.74526 F2400.00000
G1 X104.76300 Y129.15900 Z87.06372 E0.33520 F2400.00000
G1 X113.30100 Y129.30400 Z87.06776 E0.28179 F2400.00000
G1 X112.52927 Y130.05000 Z87.06827 E0.03542 F2400.00000
G1 X111.65995 Y181.41128 Z87.09258 E1.69517 F2400.00000
G1 X94.48373 Y181.12094 Z87.10072 E0.56690 F2400.00000
G1 X95.35305 Y129.75967 Z87.12503 E1.69516 F2400.00000
G1 X104.75017 Y129.91789 Z87.12948 E0.31015 F2400.00000
G1 X112.52927 Y130.05000 Z87.13316 E0.25675 F2400.00000
G1 X112.91513 Y129.67700 Z87.13341 E0.01771 F2400.00000
G1 X112.03297 Y181.79714 Z87.15809 E1.72021 F2400.00000
G1 X94.09787 Y181.49397 Z87.16658 E0.59194 F2400.00000
G1 X94.98003 Y129.37384 Z87.19125 E1.72021 F2400.00000
G1 X104.75658 Y129.53844 Z87.19588 E0.32267 F2400.00000
G1 X112.91513 Y129.67700 Z87.19974 E0.26927 F2400.00000
G1 X113.30100 Y129.30400 Z87.20000 E0.01771 F2400.00000
G1 X113.19900 Y129.30200 Z87.20000 E0.00330 F2400.00000
; Layers: 812
G0 X113.19900 Y129.30200 Z87.20000 F2400.00000
G1 X112.30400 Y182.18201 Z87.22503 E1.74529 F2400.00000
G1 X93.60600 Y181.86501 Z87.23388 E0.61712 F2400.00000
G1 X94.50100 Y128.98599 Z87.25892 E1.74526 F2400.00000
G1 X104.78200 Y129.16000 Z87.26378 E0.33932 F2400.00000
G1 X113.19900 Y129.30200 Z87.26777 E0.27780 F2400.00000
G1 X112.42726 Y130.04809 Z87.26827 E0.03542 F2400.00000
G1 X111.55795 Y181.41025 Z87.29259 E1.69519 F2400.00000
G1 X94.37774 Y181.11898 Z87.30072 E0.56703 F2400.00000
G1 X95.24705 Y129.75773 Z87.32503 E1.69516 F2400.00000
G1 X104.76917 Y129.91890 Z87.32954 E0.31428 F2400.00000
G1 X112.42726 Y130.04809 Z87.33317 E0.25275 F2400.00000
G1 X112.81313 Y129.67505 Z87.33342 E0.01771 F2400.00000
G1 X111.93098 Y181.79613 Z87.35809 E1.72024 F2400.00000
G1 X93.99187 Y181.49199 Z87.36658 E0.59208 F2400.00000
G1 X94.87402 Y129.37186 Z87.39126 E1.72021 F2400.00000
G1 X104.77559 Y129.53945 Z87.39594 E0.32680 F2400.00000
G1 X112.81313 Y129.67505 Z87.39975 E0.26528 F2400.00000
G1 X113.19900 Y129.30200 Z87.40000 E0.01771 F2400.00000
G1 X113.09700 Y129.30000 Z87.40000 E0.00330 F2400.00000
; Layers: 813
G0 X113.09700 Y129.30000 Z87.40000 F2400.00000
G1 X112.20200 Y182.17999 Z87.42503 E1.74529 F2400.00000
G1 X93.50000 Y181.86400 Z87.43388 E0.61725 F2400.00000
G1 X94.39500 Y128.98399 Z87.45891 E1.74529 F2400.00000
G1 X104.80100 Y129.16000 Z87.46384 E0.34345 F2400.00000
G1 X113.09700 Y129.30000 Z87.46776 E0.27381 F2400.00000
G1 X112.32526 Y130.04609 Z87.46827 E0.03542 F2400.00000
G1 X111.45596 Y181.40828 Z87.49258 E1.69520 F2400.00000
G1 X94.27174 Y181.11793 Z87.50072 E0.56716 F2400.00000
G1 X95.14104 Y129.75572 Z87.52503 E1.69520 F2400.00000
G1 X104.78818 Y129.91890 Z87.52959 E0.31840 F2400.00000
G1 X112.32526 Y130.04609 Z87.53316 E0.24876 F2400.00000
G1 X112.71113 Y129.67305 Z87.53342 E0.01771 F2400.00000
G1 X111.82898 Y181.79414 Z87.55809 E1.72024 F2400.00000
G1 X93.88587 Y181.49096 Z87.56658 E0.59221 F2400.00000
G1 X94.76802 Y129.36986 Z87.59125 E1.72024 F2400.00000
G1 X104.79459 Y129.53945 Z87.59600 E0.33092 F2400.00000
G1 X112.71113 Y129.67305 Z87.59974 E0.26128 F2400.00000
G1 X113.09700 Y129.30000 Z87.60000 E0.01771 F2400.00000
G1 X112.99500 Y129.29900 Z87.60000 E0.00330 F2400.00000
; Layers: 814
G0 X112.99500 Y129.29900 Z87.60000 F2400.00000
G1 X112.10000 Y182.17799 Z87.62503 E1.74526 F2400.00000
G1 X93.39500 Y181.86200 Z87.63388 E0.61735 F2400.00000
G1 X94.28900 Y128.98199 Z87.65891 E1.74529 F2400.00000
G1 X104.82000 Y129.16000 Z87.66390 E0.34757 F2400.00000
G1 X112.99500 Y129.29900 Z87.66777 E0.26981 F2400.00000
G1 X112.22327 Y130.04498 Z87.66828 E0.03542 F2400.00000
G1 X111.35395 Y181.40628 Z87.69259 E1.69517 F2400.00000
G1 X94.16672 Y181.11593 Z87.70072 E0.56726 F2400.00000
G1 X95.03506 Y129.75371 Z87.72503 E1.69520 F2400.00000
G1 X104.80713 Y129.91889 Z87.72966 E0.32252 F2400.00000
G1 X112.22327 Y130.04498 Z87.73317 E0.24477 F2400.00000
G1 X112.60914 Y129.67199 Z87.73342 E0.01771 F2400.00000
G1 X111.72697 Y181.79214 Z87.75809 E1.72021 F2400.00000
G1 X93.78086 Y181.48896 Z87.76658 E0.59231 F2400.00000
G1 X94.66203 Y129.36785 Z87.79125 E1.72024 F2400.00000
G1 X104.81357 Y129.53945 Z87.79606 E0.33505 F2400.00000
G1 X112.60914 Y129.67199 Z87.79975 E0.25729 F2400.00000
G1 X112.99500 Y129.29900 Z87.80000 E0.01771 F2400.00000
G1 X112.89300 Y129.29700 Z87.80000 E0.00330 F2400.00000
; Layers: 815
G0 X112.89300 Y129.29700 Z87.80000 F2400.00000
G1 X111.99800 Y182.17700 Z87.82503 E1.74529 F2400.00000
G1 X93.28900 Y181.86000 Z87.83388 E0.61749 F2400.00000
G1 X94.18400 Y128.98000 Z87.85891 E1.74529 F2400.00000
G1 X104.83900 Y129.16100 Z87.86395 E0.35167 F2400.00000
G1 X112.89300 Y129.29700 Z87.86776 E0.26582 F2400.00000
G1 X112.12126 Y130.04307 Z87.86827 E0.03542 F2400.00000
G1 X111.25195 Y181.40525 Z87.89258 E1.69519 F2400.00000
G1 X94.06074 Y181.11397 Z87.90072 E0.56739 F2400.00000
G1 X94.93004 Y129.75178 Z87.92503 E1.69520 F2400.00000
G1 X104.82614 Y129.91989 Z87.92971 E0.32662 F2400.00000
G1 X112.12126 Y130.04307 Z87.93316 E0.24077 F2400.00000
G1 X112.50713 Y129.67004 Z87.93342 E0.01771 F2400.00000
G1 X111.62498 Y181.79113 Z87.95809 E1.72024 F2400.00000
G1 X93.67487 Y181.48698 Z87.96658 E0.59244 F2400.00000
G1 X94.55702 Y129.36589 Z87.99125 E1.72024 F2400.00000
G1 X104.83257 Y129.54044 Z87.99611 E0.33914 F2400.00000
G1 X112.50713 Y129.67004 Z87.99975 E0.25330 F2400.00000
G1 X112.89300 Y129.29700 Z88.00000 E0.01771 F2400.00000
G1 X112.79100 Y129.29500 Z88.00000 E0.00330 F2400.00000
; Layers: 816
G0 X112.79100 Y129.29500 Z88.00000 F2400.00000
G1 X111.89600 Y182.17500 Z88.02502 E1.74529 F2400.00000
G1 X93.18300 Y181.85800 Z88.03388 E0.61762 F2400.00000
G1 X94.07800 Y128.97900 Z88.05891 E1.74526 F2400.00000
G1 X104.85800 Y129.16100 Z88.06401 E0.35579 F2400.00000
G1 X112.79100 Y129.29500 Z88.06776 E0.26183 F2400.00000
G1 X112.01926 Y130.04107 Z88.06827 E0.03542 F2400.00000
G1 X111.14996 Y181.40326 Z88.09258 E1.69520 F2400.00000
G1 X93.95473 Y181.11197 Z88.10072 E0.56752 F2400.00000
G1 X94.82405 Y129.75071 Z88.12502 E1.69516 F2400.00000
G1 X104.84519 Y129.91989 Z88.12977 E0.33074 F2400.00000
G1 X112.01926 Y130.04107 Z88.13316 E0.23678 F2400.00000
G1 X112.40513 Y129.66803 Z88.13341 E0.01771 F2400.00000
G1 X111.52298 Y181.78913 Z88.15808 E1.72024 F2400.00000
G1 X93.56887 Y181.48498 Z88.16658 E0.59257 F2400.00000
G1 X94.45103 Y129.36486 Z88.19125 E1.72021 F2400.00000
G1 X104.85159 Y129.54044 Z88.19617 E0.34327 F2400.00000
G1 X112.40513 Y129.66803 Z88.19974 E0.24930 F2400.00000
G1 X112.79100 Y129.29500 Z88.20000 E0.01771 F2400.00000
G1 X112.68900 Y129.29401 Z88.20000 E0.00330 F2400.00000
; Layers: 817
G0 X112.68900 Y129.29401 Z88.20000 F2400.00000
G1 X111.79400 Y182.17300 Z88.22503 E1.74526 F2400.00000
G1 X93.07700 Y181.85600 Z88.23388 E0.61775 F2400.00000
G1 X93.97200 Y128.97701 Z88.25891 E1.74526 F2400.00000
G1 X104.87700 Y129.16100 Z88.26407 E0.35992 F2400.00000
G1 X112.68900 Y129.29401 Z88.26777 E0.25783 F2400.00000
G1 X111.91727 Y130.03998 Z88.26827 E0.03542 F2400.00000
G1 X111.04795 Y181.40126 Z88.29258 E1.69517 F2400.00000
G1 X93.84874 Y181.10996 Z88.30072 E0.56766 F2400.00000
G1 X94.71805 Y129.74870 Z88.32503 E1.69516 F2400.00000
G1 X104.86414 Y129.91989 Z88.32983 E0.33487 F2400.00000
G1 X111.91727 Y130.03998 Z88.33317 E0.23279 F2400.00000
G1 X112.30314 Y129.66699 Z88.33342 E0.01771 F2400.00000
G1 X111.42098 Y181.78713 Z88.35808 E1.72021 F2400.00000
G1 X93.46287 Y181.48298 Z88.36658 E0.59270 F2400.00000
G1 X94.34502 Y129.36285 Z88.39125 E1.72021 F2400.00000
G1 X104.87057 Y129.54044 Z88.39623 E0.34739 F2400.00000
G1 X112.30314 Y129.66699 Z88.39975 E0.24531 F2400.00000
G1 X112.68900 Y129.29401 Z88.40000 E0.01771 F2400.00000
G1 X112.58700 Y129.29201 Z88.40000 E0.00330 F2400.00000
; Layers: 818
G0 X112.58700 Y129.29201 Z88.40000 F2400.00000
G1 X111.69200 Y182.17101 Z88.42502 E1.74526 F2400.00000
G1 X92.97100 Y181.85500 Z88.43388 E0.61788 F2400.00000
G1 X93.86600 Y128.97501 Z88.45890 E1.74529 F2400.00000
G1 X104.89500 Y129.16200 Z88.46412 E0.36401 F2400.00000
G1 X112.58700 Y129.29201 Z88.46776 E0.25387 F2400.00000
G1 X111.81526 Y130.03807 Z88.46827 E0.03542 F2400.00000
G1 X110.94595 Y181.39930 Z88.49258 E1.69516 F2400.00000
G1 X93.74274 Y181.10891 Z88.50072 E0.56779 F2400.00000
G1 X94.61204 Y129.74676 Z88.52502 E1.69519 F2400.00000
G1 X104.88215 Y129.92089 Z88.52988 E0.33896 F2400.00000
G1 X111.81526 Y130.03807 Z88.53316 E0.22883 F2400.00000
G1 X112.20113 Y129.66504 Z88.53342 E0.01771 F2400.00000
G1 X111.31898 Y181.78515 Z88.55808 E1.72021 F2400.00000
G1 X93.35687 Y181.48196 Z88.56658 E0.59283 F2400.00000
G1 X94.23902 Y129.36089 Z88.59124 E1.72024 F2400.00000
G1 X104.88857 Y129.54145 Z88.59628 E0.35149 F2400.00000
G1 X112.20113 Y129.66504 Z88.59974 E0.24135 F2400.00000
G1 X112.58700 Y129.29201 Z88.60000 E0.01771 F2400.00000
G1 X112.48500 Y129.28999 Z88.60000 E0.00330 F2400.00000
; Layers: 819
G0 X112.48500 Y129.28999 Z88.60000 F2400.00000
G1 X111.59000 Y182.17000 Z88.62502 E1.74529 F2400.00000
G1 X92.86500 Y181.85300 Z88.63389 E0.61801 F2400.00000
G1 X93.76000 Y128.97301 Z88.65891 E1.74529 F2400.00000
G1 X104.91400 Y129.16200 Z88.66419 E0.36813 F2400.00000
G1 X112.48500 Y129.28999 Z88.66777 E0.24988 F2400.00000
G1 X111.71326 Y130.03606 Z88.66828 E0.03542 F2400.00000
G1 X110.84395 Y181.39826 Z88.69258 E1.69520 F2400.00000
G1 X93.63673 Y181.10695 Z88.70072 E0.56792 F2400.00000
G1 X94.50605 Y129.74476 Z88.72502 E1.69520 F2400.00000
G1 X104.90116 Y129.92089 Z88.72994 E0.34309 F2400.00000
G1 X111.71326 Y130.03606 Z88.73317 E0.22483 F2400.00000
G1 X112.09913 Y129.66302 Z88.73342 E0.01771 F2400.00000
G1 X111.21697 Y181.78413 Z88.75808 E1.72024 F2400.00000
G1 X93.25087 Y181.47997 Z88.76659 E0.59297 F2400.00000
G1 X94.13303 Y129.35888 Z88.79125 E1.72024 F2400.00000
G1 X104.90758 Y129.54145 Z88.79635 E0.35561 F2400.00000
G1 X112.09913 Y129.66302 Z88.79975 E0.23736 F2400.00000
G1 X112.48500 Y129.28999 Z88.80000 E0.01771 F2400.00000
G1 X112.38300 Y129.28799 Z88.80000 E0.00330 F2400.00000
; Layers: 820
G0 X112.38300 Y129.28799 Z88.80000 F2400.00000
G1 X111.48800 Y182.16800 Z88.82502 E1.74529 F2400.00000
G1 X92.76000 Y181.85100 Z88.83388 E0.61811 F2400.00000
G1 X93.65400 Y128.97099 Z88.85890 E1.74529 F2400.00000
G1 X104.93300 Y129.16200 Z88.86424 E0.37226 F2400.00000
G1 X112.38300 Y129.28799 Z88.86776 E0.24589 F2400.00000
G1 X111.61127 Y130.03405 Z88.86827 E0.03542 F2400.00000
G1 X110.74195 Y181.39626 Z88.89257 E1.69520 F2400.00000
G1 X93.53172 Y181.10495 Z88.90072 E0.56802 F2400.00000
G1 X94.40006 Y129.74274 Z88.92502 E1.69520 F2400.00000
G1 X104.92016 Y129.92089 Z88.93000 E0.34721 F2400.00000
G1 X111.61127 Y130.03405 Z88.93316 E0.22084 F2400.00000
G1 X111.99714 Y129.66102 Z88.93342 E0.01771 F2400.00000
G1 X111.11498 Y181.78213 Z88.95808 E1.72024 F2400.00000
G1 X93.14586 Y181.47797 Z88.96658 E0.59307 F2400.00000
G1 X94.02703 Y129.35686 Z88.99124 E1.72024 F2400.00000
G1 X104.92658 Y129.54145 Z88.99640 E0.35974 F2400.00000
G1 X111.99714 Y129.66102 Z88.99975 E0.23336 F2400.00000
G1 X112.38300 Y129.28799 Z89.00000 E0.01771 F2400.00000
G1 X112.28100 Y129.28700 Z89.00000 E0.00330 F2400.00000
; Layers: 821
G0 X112.28100 Y129.28700 Z89.00000 F2400.00000
G1 X111.38600 Y182.16600 Z89.02502 E1.74526 F2400.00000
G1 X92.65400 Y181.84900 Z89.03388 E0.61824 F2400.00000
G1 X93.54900 Y128.97000 Z89.05890 E1.74526 F2400.00000
G1 X104.95200 Y129.16299 Z89.06429 E0.37635 F2400.00000
G1 X112.28100 Y129.28700 Z89.06776 E0.24189 F2400.00000
G1 X111.50926 Y130.03305 Z89.06827 E0.03542 F2400.00000
G1 X110.63995 Y181.39427 Z89.09257 E1.69516 F2400.00000
G1 X93.42574 Y181.10295 Z89.10072 E0.56815 F2400.00000
G1 X94.29505 Y129.74174 Z89.12502 E1.69516 F2400.00000
G1 X104.93916 Y129.92189 Z89.13005 E0.35131 F2400.00000
G1 X111.50926 Y130.03305 Z89.13316 E0.21684 F2400.00000
G1 X111.89513 Y129.66003 Z89.13341 E0.01771 F2400.00000
G1 X111.01298 Y181.78013 Z89.15808 E1.72021 F2400.00000
G1 X93.03987 Y181.47597 Z89.16658 E0.59320 F2400.00000
G1 X93.92203 Y129.35587 Z89.19124 E1.72021 F2400.00000
G1 X104.94558 Y129.54244 Z89.19645 E0.36383 F2400.00000
G1 X111.89513 Y129.66003 Z89.19974 E0.22937 F2400.00000
G1 X112.28100 Y129.28700 Z89.20000 E0.01771 F2400.00000
G1 X112.17900 Y129.28500 Z89.20000 E0.00330 F2400.00000
; Layers: 822
G0 X112.17900 Y129.28500 Z89.20000 F2400.00000
G1 X111.28400 Y182.16400 Z89.22502 E1.74526 F2400.00000
G1 X92.54800 Y181.84700 Z89.23388 E0.61838 F2400.00000
G1 X93.44300 Y128.96800 Z89.25890 E1.74526 F2400.00000
G1 X104.97100 Y129.16299 Z89.26436 E0.38048 F2400.00000
G1 X112.17900 Y129.28500 Z89.26777 E0.23790 F2400.00000
G1 X111.40726 Y130.03105 Z89.26827 E0.03542 F2400.00000
G1 X110.53795 Y181.39227 Z89.29257 E1.69516 F2400.00000
G1 X93.31973 Y181.10095 Z89.30072 E0.56828 F2400.00000
G1 X94.18905 Y129.73973 Z89.32502 E1.69516 F2400.00000
G1 X104.95816 Y129.92189 Z89.33011 E0.35543 F2400.00000
G1 X111.40726 Y130.03105 Z89.33317 E0.21285 F2400.00000
G1 X111.79313 Y129.65803 Z89.33342 E0.01771 F2400.00000
G1 X110.91097 Y181.77814 Z89.35808 E1.72021 F2400.00000
G1 X92.93386 Y181.47397 Z89.36658 E0.59333 F2400.00000
G1 X93.81602 Y129.35387 Z89.39124 E1.72021 F2400.00000
G1 X104.96458 Y129.54244 Z89.39652 E0.36796 F2400.00000
G1 X111.79313 Y129.65803 Z89.39975 E0.22537 F2400.00000
G1 X112.17900 Y129.28500 Z89.40000 E0.01771 F2400.00000
G1 X112.07700 Y129.28300 Z89.40000 E0.00330 F2400.00000
; Layers: 823
G0 X112.07700 Y129.28300 Z89.40000 F2400.00000
G1 X111.18200 Y182.16299 Z89.42502 E1.74529 F2400.00000
G1 X92.44200 Y181.84599 Z89.43388 E0.61851 F2400.00000
G1 X93.33700 Y128.96600 Z89.45890 E1.74529 F2400.00000
G1 X104.99000 Y129.16299 Z89.46441 E0.38460 F2400.00000
G1 X112.07700 Y129.28300 Z89.46776 E0.23390 F2400.00000
G1 X111.30527 Y130.02905 Z89.46827 E0.03542 F2400.00000
G1 X110.43595 Y181.39127 Z89.49257 E1.69520 F2400.00000
G1 X93.21374 Y181.09994 Z89.50072 E0.56841 F2400.00000
G1 X94.08305 Y129.73772 Z89.52502 E1.69520 F2400.00000
G1 X104.97716 Y129.92189 Z89.53017 E0.35956 F2400.00000
G1 X111.30527 Y130.02905 Z89.53316 E0.20886 F2400.00000
G1 X111.69114 Y129.65602 Z89.53342 E0.01771 F2400.00000
G1 X110.80898 Y181.77713 Z89.55807 E1.72024 F2400.00000
G1 X92.82787 Y181.47297 Z89.56658 E0.59346 F2400.00000
G1 X93.71002 Y129.35186 Z89.59124 E1.72024 F2400.00000
G1 X104.98358 Y129.54244 Z89.59657 E0.37208 F2400.00000
G1 X111.69114 Y129.65602 Z89.59974 E0.22138 F2400.00000
G1 X112.07700 Y129.28300 Z89.60000 E0.01771 F2400.00000
G1 X111.97500 Y129.28101 Z89.60000 E0.00330 F2400.00000
; Layers: 824
G0 X111.97500 Y129.28101 Z89.60000 F2400.00000
G1 X111.08000 Y182.16100 Z89.62502 E1.74529 F2400.00000
G1 X92.33600 Y181.84399 Z89.63389 E0.61864 F2400.00000
G1 X93.23100 Y128.96400 Z89.65890 E1.74529 F2400.00000
G1 X105.00900 Y129.16400 Z89.66447 E0.38873 F2400.00000
G1 X111.97500 Y129.28101 Z89.66777 E0.22991 F2400.00000
G1 X111.20326 Y130.02715 Z89.66827 E0.03542 F2400.00000
G1 X110.33395 Y181.38927 Z89.69257 E1.69519 F2400.00000
G1 X93.10773 Y181.09794 Z89.70072 E0.56855 F2400.00000
G1 X93.97705 Y129.73578 Z89.72502 E1.69519 F2400.00000
G1 X104.99619 Y129.92289 Z89.73023 E0.36368 F2400.00000
G1 X111.20326 Y130.02715 Z89.73317 E0.20486 F2400.00000
G1 X111.58913 Y129.65408 Z89.73342 E0.01771 F2400.00000
G1 X110.70698 Y181.77513 Z89.75808 E1.72024 F2400.00000
G1 X92.72187 Y181.47097 Z89.76659 E0.59359 F2400.00000
G1 X93.60403 Y129.34989 Z89.79124 E1.72024 F2400.00000
G1 X105.00259 Y129.54345 Z89.79663 E0.37621 F2400.00000
G1 X111.58913 Y129.65408 Z89.79975 E0.21739 F2400.00000
G1 X111.97500 Y129.28101 Z89.80000 E0.01771 F2400.00000
G1 X111.87200 Y129.28000 Z89.80000 E0.00333 F2400.00000
; Layers: 825
G0 X111.87200 Y129.28000 Z89.80000 F2400.00000
G1 X110.97800 Y182.15900 Z89.82501 E1.74526 F2400.00000
G1 X92.23000 Y181.84200 Z89.83388 E0.61877 F2400.00000
G1 X93.12500 Y128.96201 Z89.85890 E1.74529 F2400.00000
G1 X105.02800 Y129.16400 Z89.86453 E0.39286 F2400.00000
G1 X111.87200 Y129.28000 Z89.86776 E0.22588 F2400.00000
G1 X111.10028 Y130.02603 Z89.86827 E0.03542 F2400.00000
G1 X110.23194 Y181.38727 Z89.89257 E1.69516 F2400.00000
G1 X93.00174 Y181.09594 Z89.90072 E0.56868 F2400.00000
G1 X93.87105 Y129.73378 Z89.92501 E1.69519 F2400.00000
G1 X105.01513 Y129.92289 Z89.93029 E0.36781 F2400.00000
G1 X111.10028 Y130.02603 Z89.93316 E0.20084 F2400.00000
G1 X111.48614 Y129.65301 Z89.93342 E0.01771 F2400.00000
G1 X110.60497 Y181.77313 Z89.95807 E1.72021 F2400.00000
G1 X92.61587 Y181.46897 Z89.96658 E0.59373 F2400.00000
G1 X93.49802 Y129.34789 Z89.99124 E1.72024 F2400.00000
G1 X105.02156 Y129.54345 Z89.99669 E0.38033 F2400.00000
G1 X111.48614 Y129.65301 Z89.99975 E0.21336 F2400.00000
G1 X111.87200 Y129.28000 Z90.00000 E0.01771 F2400.00000
G1 X111.77000 Y129.27800 Z90.00000 E0.00330 F2400.00000
; Layers: 826
G0 X111.77000 Y129.27800 Z90.00000 F2400.00000
G1 X110.87600 Y182.15800 Z90.02501 E1.74529 F2400.00000
G1 X92.12500 Y181.84000 Z90.03388 E0.61887 F2400.00000
G1 X93.01900 Y128.96100 Z90.05889 E1.74526 F2400.00000
G1 X105.04600 Y129.16400 Z90.06458 E0.39695 F2400.00000
G1 X111.77000 Y129.27800 Z90.06776 E0.22192 F2400.00000
G1 X110.99828 Y130.02403 Z90.06827 E0.03542 F2400.00000
G1 X110.12994 Y181.38624 Z90.09256 E1.69520 F2400.00000
G1 X92.89672 Y181.09398 Z90.10072 E0.56878 F2400.00000
G1 X93.76506 Y129.73270 Z90.12501 E1.69516 F2400.00000
G1 X105.03316 Y129.92289 Z90.13034 E0.37190 F2400.00000
G1 X110.99828 Y130.02403 Z90.13316 E0.19688 F2400.00000
G1 X111.38414 Y129.65101 Z90.13341 E0.01771 F2400.00000
G1 X110.50297 Y181.77212 Z90.15807 E1.72024 F2400.00000
G1 X92.51086 Y181.46699 Z90.16658 E0.59383 F2400.00000
G1 X93.39203 Y129.34685 Z90.19123 E1.72021 F2400.00000
G1 X105.03958 Y129.54345 Z90.19674 E0.38442 F2400.00000
G1 X111.38414 Y129.65101 Z90.19974 E0.20940 F2400.00000
G1 X111.77000 Y129.27800 Z90.20000 E0.01771 F2400.00000
G1 X111.66800 Y129.27600 Z90.20000 E0.00330 F2400.00000
; Layers: 827
G0 X111.66800 Y129.27600 Z90.20000 F2400.00000
G1 X110.77300 Y182.15601 Z90.22501 E1.74529 F2400.00000
G1 X92.01900 Y181.83800 Z90.23388 E0.61897 F2400.00000
G1 X92.91400 Y128.95900 Z90.25890 E1.74526 F2400.00000
G1 X105.06500 Y129.16499 Z90.26464 E0.40104 F2400.00000
G1 X111.66800 Y129.27600 Z90.26777 E0.21793 F2400.00000
G1 X110.89626 Y130.02213 Z90.26827 E0.03542 F2400.00000
G1 X110.02696 Y181.38425 Z90.29257 E1.69519 F2400.00000
G1 X92.79073 Y181.09197 Z90.30072 E0.56888 F2400.00000
G1 X93.66005 Y129.73076 Z90.32501 E1.69516 F2400.00000
G1 X105.05219 Y129.92389 Z90.33040 E0.37599 F2400.00000
G1 X110.89626 Y130.02213 Z90.33317 E0.19288 F2400.00000
G1 X111.28213 Y129.64907 Z90.33342 E0.01771 F2400.00000
G1 X110.39998 Y181.77013 Z90.35807 E1.72024 F2400.00000
G1 X92.40486 Y181.46499 Z90.36658 E0.59392 F2400.00000
G1 X93.28702 Y129.34488 Z90.39124 E1.72021 F2400.00000
G1 X105.05860 Y129.54444 Z90.39680 E0.38852 F2400.00000
G1 X111.28213 Y129.64907 Z90.39975 E0.20541 F2400.00000
G1 X111.66800 Y129.27600 Z90.40000 E0.01771 F2400.00000
G1 X111.56600 Y129.27499 Z90.40000 E0.00330 F2400.00000
; Layers: 828
G0 X111.56600 Y129.27499 Z90.40000 F2400.00000
G1 X110.67100 Y182.15401 Z90.42501 E1.74526 F2400.00000
G1 X91.91300 Y181.83701 Z90.43388 E0.61910 F2400.00000
G1 X92.80800 Y128.95700 Z90.45889 E1.74529 F2400.00000
G1 X105.08400 Y129.16499 Z90.46470 E0.40517 F2400.00000
G1 X111.56600 Y129.27499 Z90.46776 E0.21394 F2400.00000
G1 X110.79427 Y130.02101 Z90.46827 E0.03542 F2400.00000
G1 X109.92495 Y181.38229 Z90.49256 E1.69517 F2400.00000
G1 X92.68474 Y181.09094 Z90.50072 E0.56901 F2400.00000
G1 X93.55405 Y129.72875 Z90.52501 E1.69520 F2400.00000
G1 X105.07113 Y129.92388 Z90.53046 E0.38012 F2400.00000
G1 X110.79427 Y130.02101 Z90.53316 E0.18889 F2400.00000
G1 X111.18013 Y129.64800 Z90.53342 E0.01771 F2400.00000
G1 X110.29797 Y181.76815 Z90.55807 E1.72021 F2400.00000
G1 X92.29887 Y181.46397 Z90.56658 E0.59406 F2400.00000
G1 X93.18102 Y129.34288 Z90.59123 E1.72024 F2400.00000
G1 X105.07757 Y129.54444 Z90.59686 E0.39264 F2400.00000
G1 X111.18013 Y129.64800 Z90.59974 E0.20141 F2400.00000
G1 X111.56600 Y129.27499 Z90.60000 E0.01771 F2400.00000
G1 X111.46400 Y129.27299 Z90.60000 E0.00330 F2400.00000
; Layers: 829
G0 X111.46400 Y129.27299 Z90.60000 F2400.00000
G1 X110.56900 Y182.15199 Z90.62501 E1.74526 F2400.00000
G1 X91.80700 Y181.83501 Z90.63388 E0.61923 F2400.00000
G1 X92.70200 Y128.95500 Z90.65889 E1.74529 F2400.00000
G1 X105.10300 Y129.16499 Z90.66476 E0.40929 F2400.00000
G1 X111.46400 Y129.27299 Z90.66777 E0.20994 F2400.00000
G1 X110.69226 Y130.01900 Z90.66827 E0.03542 F2400.00000
G1 X109.82295 Y181.38028 Z90.69257 E1.69517 F2400.00000
G1 X92.57874 Y181.08894 Z90.70072 E0.56914 F2400.00000
G1 X93.44805 Y129.72674 Z90.72501 E1.69520 F2400.00000
G1 X105.09013 Y129.92388 Z90.73052 E0.38424 F2400.00000
G1 X110.69226 Y130.01900 Z90.73317 E0.18490 F2400.00000
G1 X111.07813 Y129.64600 Z90.73342 E0.01771 F2400.00000
G1 X110.19598 Y181.76614 Z90.75807 E1.72021 F2400.00000
G1 X92.19287 Y181.46197 Z90.76658 E0.59419 F2400.00000
G1 X93.07503 Y129.34087 Z90.79123 E1.72024 F2400.00000
G1 X105.09656 Y129.54444 Z90.79692 E0.39677 F2400.00000
G1 X111.07813 Y129.64600 Z90.79975 E0.19742 F2400.00000
G1 X111.46400 Y129.27299 Z90.80000 E0.01771 F2400.00000
G1 X111.36200 Y129.27100 Z90.80000 E0.00330 F2400.00000
; Layers: 830
G0 X111.36200 Y129.27100 Z90.80000 F2400.00000
G1 X110.46700 Y182.15100 Z90.82501 E1.74529 F2400.00000
G1 X91.70100 Y181.83299 Z90.83388 E0.61937 F2400.00000
G1 X92.59600 Y128.95300 Z90.85889 E1.74529 F2400.00000
G1 X105.12200 Y129.16499 Z90.86481 E0.41342 F2400.00000
G1 X111.36200 Y129.27100 Z90.86776 E0.20595 F2400.00000
G1 X110.59026 Y130.01700 Z90.86827 E0.03542 F2400.00000
G1 X109.72096 Y181.37925 Z90.89256 E1.69520 F2400.00000
G1 X92.47273 Y181.08696 Z90.90072 E0.56927 F2400.00000
G1 X93.34205 Y129.72474 Z90.92501 E1.69520 F2400.00000
G1 X105.10913 Y129.92388 Z90.93057 E0.38837 F2400.00000
G1 X110.59026 Y130.01700 Z90.93316 E0.18090 F2400.00000
G1 X110.97613 Y129.64400 Z90.93342 E0.01771 F2400.00000
G1 X110.09398 Y181.76513 Z90.95807 E1.72024 F2400.00000
G1 X92.08686 Y181.45998 Z90.96658 E0.59432 F2400.00000
G1 X92.96902 Y129.33887 Z90.99123 E1.72024 F2400.00000
G1 X105.11557 Y129.54444 Z90.99697 E0.40089 F2400.00000
G1 X110.97613 Y129.64400 Z90.99975 E0.19343 F2400.00000
G1 X111.36200 Y129.27100 Z91.00000 E0.01771 F2400.00000
G1 X111.26000 Y129.26900 Z91.00000 E0.00330 F2400.00000
; Layers: 831
G0 X111.26000 Y129.26900 Z91.00000 F2400.00000
G1 X110.36500 Y182.14900 Z91.02500 E1.74529 F2400.00000
G1 X91.59500 Y181.83099 Z91.03388 E0.61950 F2400.00000
G1 X92.49000 Y128.95200 Z91.05888 E1.74526 F2400.00000
G1 X105.14100 Y129.16600 Z91.06487 E0.41754 F2400.00000
G1 X111.26000 Y129.26900 Z91.06776 E0.20196 F2400.00000
G1 X110.48827 Y130.01511 Z91.06827 E0.03542 F2400.00000
G1 X109.61895 Y181.37725 Z91.09256 E1.69519 F2400.00000
G1 X92.36674 Y181.08496 Z91.10071 E0.56940 F2400.00000
G1 X93.23604 Y129.72372 Z91.12500 E1.69516 F2400.00000
G1 X105.12819 Y129.92489 Z91.13063 E0.39250 F2400.00000
G1 X110.48827 Y130.01511 Z91.13316 E0.17691 F2400.00000
G1 X110.87413 Y129.64206 Z91.13341 E0.01771 F2400.00000
G1 X109.99197 Y181.76313 Z91.15806 E1.72024 F2400.00000
G1 X91.98087 Y181.45798 Z91.16658 E0.59445 F2400.00000
G1 X92.86302 Y129.33786 Z91.19123 E1.72021 F2400.00000
G1 X105.13460 Y129.54545 Z91.19703 E0.40502 F2400.00000
G1 X110.87413 Y129.64206 Z91.19974 E0.18943 F2400.00000
G1 X111.26000 Y129.26900 Z91.20000 E0.01771 F2400.00000
G1 X111.15800 Y129.26801 Z91.20000 E0.00330 F2400.00000
; Layers: 832
G0 X111.15800 Y129.26801 Z91.20000 F2400.00000
G1 X110.26300 Y182.14700 Z91.22501 E1.74526 F2400.00000
G1 X91.49000 Y181.82899 Z91.23388 E0.61960 F2400.00000
G1 X92.38400 Y128.95000 Z91.25889 E1.74526 F2400.00000
G1 X105.16000 Y129.16600 Z91.26493 E0.42167 F2400.00000
G1 X111.15800 Y129.26801 Z91.26777 E0.19796 F2400.00000
G1 X110.38626 Y130.01399 Z91.26827 E0.03542 F2400.00000
G1 X109.51695 Y181.37526 Z91.29256 E1.69516 F2400.00000
G1 X92.26172 Y181.08296 Z91.30072 E0.56950 F2400.00000
G1 X93.13006 Y129.72172 Z91.32501 E1.69516 F2400.00000
G1 X105.14714 Y129.92489 Z91.33069 E0.39662 F2400.00000
G1 X110.38626 Y130.01399 Z91.33317 E0.17292 F2400.00000
G1 X110.77213 Y129.64100 Z91.33342 E0.01771 F2400.00000
G1 X109.88998 Y181.76113 Z91.35807 E1.72021 F2400.00000
G1 X91.87586 Y181.45598 Z91.36658 E0.59455 F2400.00000
G1 X92.75703 Y129.33586 Z91.39123 E1.72021 F2400.00000
G1 X105.15357 Y129.54545 Z91.39709 E0.40914 F2400.00000
G1 X110.77213 Y129.64100 Z91.39975 E0.18544 F2400.00000
G1 X111.15800 Y129.26801 Z91.40000 E0.01771 F2400.00000
G1 X111.05600 Y129.26601 Z91.40000 E0.00330 F2400.00000
; Layers: 833
G0 X111.05600 Y129.26601 Z91.40000 F2400.00000
G1 X110.16100 Y182.14500 Z91.42500 E1.74526 F2400.00000
G1 X91.38400 Y181.82800 Z91.43388 E0.61973 F2400.00000
G1 X92.27900 Y128.94800 Z91.45888 E1.74529 F2400.00000
G1 X105.17900 Y129.16600 Z91.46498 E0.42576 F2400.00000
G1 X111.05600 Y129.26601 Z91.46776 E0.19397 F2400.00000
G1 X110.28427 Y130.01198 Z91.46827 E0.03542 F2400.00000
G1 X109.41496 Y181.37330 Z91.49256 E1.69517 F2400.00000
G1 X92.15574 Y181.08192 Z91.50072 E0.56964 F2400.00000
G1 X93.02505 Y129.71971 Z91.52500 E1.69520 F2400.00000
G1 X105.16613 Y129.92489 Z91.53074 E0.40071 F2400.00000
G1 X110.28427 Y130.01198 Z91.53316 E0.16892 F2400.00000
G1 X110.67013 Y129.63900 Z91.53342 E0.01771 F2400.00000
G1 X109.78798 Y181.75915 Z91.55806 E1.72021 F2400.00000
G1 X91.76987 Y181.45496 Z91.56658 E0.59468 F2400.00000
G1 X92.65202 Y129.33386 Z91.59123 E1.72024 F2400.00000
G1 X105.17257 Y129.54545 Z91.59715 E0.41324 F2400.00000
G1 X110.67013 Y129.63900 Z91.59974 E0.18145 F2400.00000
G1 X111.05600 Y129.26601 Z91.60000 E0.01771 F2400.00000
G1 X110.95400 Y129.26401 Z91.60000 E0.00330 F2400.00000
; Layers: 834
G0 X110.95400 Y129.26401 Z91.60000 F2400.00000
G1 X110.05900 Y182.14400 Z91.62501 E1.74529 F2400.00000
G1 X91.27800 Y181.82600 Z91.63388 E0.61986 F2400.00000
G1 X92.17300 Y128.94600 Z91.65889 E1.74529 F2400.00000
G1 X105.19700 Y129.16701 Z91.66504 E0.42985 F2400.00000
G1 X110.95400 Y129.26401 Z91.66777 E0.19001 F2400.00000
G1 X110.18227 Y130.01011 Z91.66827 E0.03542 F2400.00000
G1 X109.31295 Y181.37226 Z91.69256 E1.69519 F2400.00000
G1 X92.04974 Y181.07996 Z91.70072 E0.56977 F2400.00000
G1 X92.91904 Y129.71777 Z91.72501 E1.69520 F2400.00000
G1 X105.18417 Y129.92590 Z91.73080 E0.40481 F2400.00000
G1 X110.18227 Y130.01011 Z91.73317 E0.16496 F2400.00000
G1 X110.56813 Y129.63706 Z91.73342 E0.01771 F2400.00000
G1 X109.68597 Y181.75813 Z91.75806 E1.72024 F2400.00000
G1 X91.66387 Y181.45298 Z91.76659 E0.59481 F2400.00000
G1 X92.54602 Y129.33188 Z91.79123 E1.72024 F2400.00000
G1 X105.19058 Y129.54645 Z91.79721 E0.41733 F2400.00000
G1 X110.56813 Y129.63706 Z91.79975 E0.17748 F2400.00000
G1 X110.95400 Y129.26401 Z91.80000 E0.01771 F2400.00000
G1 X110.85200 Y129.26199 Z91.80000 E0.00330 F2400.00000
; Layers: 835
G0 X110.85200 Y129.26199 Z91.80000 F2400.00000
G1 X109.95700 Y182.14200 Z91.82500 E1.74529 F2400.00000
G1 X91.17200 Y181.82401 Z91.83388 E0.61999 F2400.00000
G1 X92.06700 Y128.94501 Z91.85888 E1.74526 F2400.00000
G1 X105.21600 Y129.16701 Z91.86510 E0.43398 F2400.00000
G1 X110.85200 Y129.26199 Z91.86776 E0.18601 F2400.00000
G1 X110.08026 Y130.00809 Z91.86827 E0.03542 F2400.00000
G1 X109.21095 Y181.37026 Z91.89255 E1.69519 F2400.00000
G1 X91.94373 Y181.07796 Z91.90072 E0.56990 F2400.00000
G1 X92.81305 Y129.71671 Z91.92500 E1.69516 F2400.00000
G1 X105.20320 Y129.92590 Z91.93086 E0.40893 F2400.00000
G1 X110.08026 Y130.00809 Z91.93316 E0.16097 F2400.00000
G1 X110.46613 Y129.63504 Z91.93342 E0.01771 F2400.00000
G1 X109.58398 Y181.75613 Z91.95806 E1.72024 F2400.00000
G1 X91.55787 Y181.45098 Z91.96658 E0.59495 F2400.00000
G1 X92.44002 Y129.33086 Z91.99122 E1.72021 F2400.00000
G1 X105.20960 Y129.54645 Z91.99726 E0.42146 F2400.00000
G1 X110.46613 Y129.63504 Z91.99975 E0.17349 F2400.00000
G1 X110.85200 Y129.26199 Z92.00000 E0.01771 F2400.00000
G1 X110.75000 Y129.26100 Z92.00000 E0.00330 F2400.00000
; Layers: 836
G0 X110.75000 Y129.26100 Z92.00000 F2400.00000
G1 X109.85500 Y182.14000 Z92.02500 E1.74526 F2400.00000
G1 X91.06600 Y181.82201 Z92.03388 E0.62013 F2400.00000
G1 X91.96100 Y128.94299 Z92.05888 E1.74526 F2400.00000
G1 X105.23500 Y129.16701 Z92.06515 E0.43810 F2400.00000
G1 X110.75000 Y129.26100 Z92.06776 E0.18202 F2400.00000
G1 X109.97827 Y130.00696 Z92.06827 E0.03542 F2400.00000
G1 X109.10896 Y181.36826 Z92.09255 E1.69517 F2400.00000
G1 X91.83774 Y181.07596 Z92.10071 E0.57003 F2400.00000
G1 X92.70705 Y129.71469 Z92.12500 E1.69516 F2400.00000
G1 X105.22213 Y129.92590 Z92.13091 E0.41306 F2400.00000
G1 X109.97827 Y130.00696 Z92.13316 E0.15698 F2400.00000
G1 X110.36413 Y129.63398 Z92.13341 E0.01771 F2400.00000
G1 X109.48198 Y181.75413 Z92.15806 E1.72021 F2400.00000
G1 X91.45187 Y181.44898 Z92.16658 E0.59508 F2400.00000
G1 X92.33402 Y129.32884 Z92.19122 E1.72021 F2400.00000
G1 X105.22857 Y129.54645 Z92.19732 E0.42558 F2400.00000
G1 X110.36413 Y129.63398 Z92.19974 E0.16950 F2400.00000
G1 X110.75000 Y129.26100 Z92.20000 E0.01771 F2400.00000
G1 X110.64800 Y129.25900 Z92.20000 E0.00330 F2400.00000
; Layers: 837
G0 X110.64800 Y129.25900 Z92.20000 F2400.00000
G1 X109.75300 Y182.13901 Z92.22500 E1.74529 F2400.00000
G1 X90.96000 Y181.82100 Z92.23388 E0.62026 F2400.00000
G1 X91.85500 Y128.94099 Z92.25888 E1.74529 F2400.00000
G1 X105.25400 Y129.16800 Z92.26522 E0.44223 F2400.00000
G1 X110.64800 Y129.25900 Z92.26776 E0.17803 F2400.00000
G1 X109.87627 Y130.00509 Z92.26827 E0.03542 F2400.00000
G1 X109.00695 Y181.36727 Z92.29255 E1.69520 F2400.00000
G1 X91.73173 Y181.07495 Z92.30072 E0.57016 F2400.00000
G1 X92.60105 Y129.71274 Z92.32500 E1.69520 F2400.00000
G1 X105.24117 Y129.92689 Z92.33097 E0.41718 F2400.00000
G1 X109.87627 Y130.00509 Z92.33317 E0.15298 F2400.00000
G1 X110.26213 Y129.63205 Z92.33342 E0.01771 F2400.00000
G1 X109.37997 Y181.75314 Z92.35806 E1.72024 F2400.00000
G1 X91.34587 Y181.44797 Z92.36658 E0.59521 F2400.00000
G1 X92.22803 Y129.32687 Z92.39122 E1.72024 F2400.00000
G1 X105.24758 Y129.54745 Z92.39738 E0.42971 F2400.00000
G1 X110.26213 Y129.63205 Z92.39975 E0.16550 F2400.00000
G1 X110.64800 Y129.25900 Z92.40000 E0.01771 F2400.00000
G1 X110.54600 Y129.25700 Z92.40000 E0.00330 F2400.00000
; Layers: 838
G0 X110.54600 Y129.25700 Z92.40000 F2400.00000
G1 X109.65100 Y182.13699 Z92.42500 E1.74529 F2400.00000
G1 X90.85500 Y181.81900 Z92.43388 E0.62036 F2400.00000
G1 X91.74900 Y128.93900 Z92.45888 E1.74529 F2400.00000
G1 X105.27300 Y129.16800 Z92.46527 E0.44636 F2400.00000
G1 X110.54600 Y129.25700 Z92.46776 E0.17403 F2400.00000
G1 X109.77426 Y130.00309 Z92.46827 E0.03542 F2400.00000
G1 X108.90495 Y181.36526 Z92.49255 E1.69519 F2400.00000
G1 X91.62672 Y181.07295 Z92.50072 E0.57026 F2400.00000
G1 X92.49506 Y129.71074 Z92.52499 E1.69520 F2400.00000
G1 X105.26017 Y129.92689 Z92.53103 E0.42131 F2400.00000
G1 X109.77426 Y130.00309 Z92.53316 E0.14899 F2400.00000
G1 X110.16013 Y129.63004 Z92.53342 E0.01771 F2400.00000
G1 X109.27798 Y181.75113 Z92.55805 E1.72024 F2400.00000
G1 X91.24086 Y181.44597 Z92.56658 E0.59531 F2400.00000
G1 X92.12203 Y129.32487 Z92.59122 E1.72024 F2400.00000
G1 X105.26659 Y129.54745 Z92.59743 E0.43383 F2400.00000
G1 X110.16013 Y129.63004 Z92.59974 E0.16151 F2400.00000
G1 X110.54600 Y129.25700 Z92.60000 E0.01771 F2400.00000
G1 X110.44400 Y129.25600 Z92.60000 E0.00330 F2400.00000
; Layers: 839
G0 X110.44400 Y129.25600 Z92.60000 F2400.00000
G1 X109.54900 Y182.13499 Z92.62500 E1.74526 F2400.00000
G1 X90.74900 Y181.81700 Z92.63388 E0.62049 F2400.00000
G1 X91.64400 Y128.93700 Z92.65888 E1.74529 F2400.00000
G1 X105.29200 Y129.16800 Z92.66533 E0.45045 F2400.00000
G1 X110.44400 Y129.25600 Z92.66777 E0.17004 F2400.00000
G1 X109.67227 Y130.00193 Z92.66827 E0.03542 F2400.00000
G1 X108.80296 Y181.36327 Z92.69255 E1.69517 F2400.00000
G1 X91.52074 Y181.07095 Z92.70072 E0.57039 F2400.00000
G1 X92.39004 Y129.70873 Z92.72500 E1.69520 F2400.00000
G1 X105.27910 Y129.92689 Z92.73109 E0.42540 F2400.00000
G1 X109.67227 Y130.00193 Z92.73317 E0.14500 F2400.00000
G1 X110.05813 Y129.62896 Z92.73342 E0.01771 F2400.00000
G1 X109.17598 Y181.74913 Z92.75806 E1.72021 F2400.00000
G1 X91.13487 Y181.44397 Z92.76658 E0.59544 F2400.00000
G1 X92.01702 Y129.32286 Z92.79122 E1.72024 F2400.00000
G1 X105.28555 Y129.54744 Z92.79749 E0.43792 F2400.00000
G1 X110.05813 Y129.62896 Z92.79975 E0.15752 F2400.00000
G1 X110.44400 Y129.25600 Z92.80000 E0.01771 F2400.00000
G1 X110.34200 Y129.25400 Z92.80000 E0.00330 F2400.00000
; Layers: 840
G0 X110.34200 Y129.25400 Z92.80000 F2400.00000
G1 X109.44700 Y182.13300 Z92.82499 E1.74526 F2400.00000
G1 X90.64300 Y181.81500 Z92.83388 E0.62062 F2400.00000
G1 X91.53800 Y128.93600 Z92.85888 E1.74526 F2400.00000
G1 X105.31100 Y129.16901 Z92.86539 E0.45457 F2400.00000
G1 X110.34200 Y129.25400 Z92.86776 E0.16605 F2400.00000
G1 X109.57027 Y130.00007 Z92.86827 E0.03542 F2400.00000
G1 X108.70095 Y181.36127 Z92.89255 E1.69516 F2400.00000
G1 X91.41473 Y181.06894 Z92.90072 E0.57053 F2400.00000
G1 X92.28405 Y129.70773 Z92.92499 E1.69516 F2400.00000
G1 X105.29817 Y129.92790 Z92.93114 E0.42953 F2400.00000
G1 X109.57027 Y130.00007 Z92.93316 E0.14100 F2400.00000
G1 X109.95613 Y129.62703 Z92.93342 E0.01771 F2400.00000
G1 X109.07398 Y181.74713 Z92.95805 E1.72021 F2400.00000
G1 X91.02887 Y181.44197 Z92.96658 E0.59557 F2400.00000
G1 X91.91103 Y129.32187 Z92.99122 E1.72021 F2400.00000
G1 X105.30458 Y129.54845 Z92.99755 E0.44205 F2400.00000
G1 X109.95613 Y129.62703 Z92.99975 E0.15352 F2400.00000
G1 X110.34200 Y129.25400 Z93.00000 E0.01771 F2400.00000
G1 X110.24000 Y129.25200 Z93.00000 E0.00330 F2400.00000
; Layers: 841
G0 X110.24000 Y129.25200 Z93.00000 F2400.00000
G1 X109.34500 Y182.13200 Z93.02499 E1.74529 F2400.00000
G1 X90.53700 Y181.81300 Z93.03388 E0.62075 F2400.00000
G1 X91.43200 Y128.93401 Z93.05887 E1.74526 F2400.00000
G1 X105.32900 Y129.16901 Z93.06544 E0.45867 F2400.00000
G1 X110.24000 Y129.25200 Z93.06776 E0.16209 F2400.00000
G1 X109.46826 Y129.99807 Z93.06827 E0.03542 F2400.00000
G1 X108.59895 Y181.36024 Z93.09254 E1.69519 F2400.00000
G1 X91.30874 Y181.06698 Z93.10071 E0.57066 F2400.00000
G1 X92.17805 Y129.70573 Z93.12499 E1.69516 F2400.00000
G1 X105.31617 Y129.92790 Z93.13120 E0.43362 F2400.00000
G1 X109.46826 Y129.99807 Z93.13316 E0.13704 F2400.00000
G1 X109.85413 Y129.62503 Z93.13341 E0.01771 F2400.00000
G1 X108.97198 Y181.74612 Z93.15805 E1.72024 F2400.00000
G1 X90.92287 Y181.43999 Z93.16658 E0.59571 F2400.00000
G1 X91.80502 Y129.31987 Z93.19121 E1.72021 F2400.00000
G1 X105.32259 Y129.54845 Z93.19760 E0.44614 F2400.00000
G1 X109.85413 Y129.62503 Z93.19974 E0.14956 F2400.00000
G1 X110.24000 Y129.25200 Z93.20000 E0.01771 F2400.00000
G1 X110.13700 Y129.25000 Z93.20000 E0.00333 F2400.00000
; Layers: 842
G0 X110.13700 Y129.25000 Z93.20000 F2400.00000
G1 X109.24300 Y182.13000 Z93.22499 E1.74529 F2400.00000
G1 X90.43100 Y181.81200 Z93.23388 E0.62088 F2400.00000
G1 X91.32600 Y128.93201 Z93.25887 E1.74529 F2400.00000
G1 X105.34800 Y129.16901 Z93.26550 E0.46279 F2400.00000
G1 X110.13700 Y129.25000 Z93.26776 E0.15806 F2400.00000
G1 X109.36528 Y129.99606 Z93.26827 E0.03542 F2400.00000
G1 X108.49693 Y181.35828 Z93.29255 E1.69520 F2400.00000
G1 X91.20274 Y181.06593 Z93.30072 E0.57079 F2400.00000
G1 X92.07204 Y129.70372 Z93.32499 E1.69520 F2400.00000
G1 X105.33517 Y129.92790 Z93.33126 E0.43775 F2400.00000
G1 X109.36528 Y129.99606 Z93.33317 E0.13301 F2400.00000
G1 X109.75114 Y129.62303 Z93.33342 E0.01771 F2400.00000
G1 X108.86997 Y181.74414 Z93.35805 E1.72024 F2400.00000
G1 X90.81687 Y181.43897 Z93.36658 E0.59584 F2400.00000
G1 X91.69902 Y129.31787 Z93.39122 E1.72024 F2400.00000
G1 X105.34158 Y129.54845 Z93.39766 E0.45027 F2400.00000
G1 X109.75114 Y129.62303 Z93.39975 E0.14554 F2400.00000
G1 X110.13700 Y129.25000 Z93.40000 E0.01771 F2400.00000
G1 X110.03500 Y129.24899 Z93.40000 E0.00330 F2400.00000
; Layers: 843
G0 X110.03500 Y129.24899 Z93.40000 F2400.00000
G1 X109.14000 Y182.12801 Z93.42499 E1.74526 F2400.00000
G1 X90.32500 Y181.81000 Z93.43388 E0.62098 F2400.00000
G1 X91.22000 Y128.92999 Z93.45887 E1.74529 F2400.00000
G1 X105.36700 Y129.17000 Z93.46556 E0.46692 F2400.00000
G1 X110.03500 Y129.24899 Z93.46776 E0.15407 F2400.00000
G1 X109.26327 Y129.99504 Z93.46827 E0.03542 F2400.00000
G1 X108.39395 Y181.35629 Z93.49254 E1.69516 F2400.00000
G1 X91.09673 Y181.06393 Z93.50072 E0.57089 F2400.00000
G1 X91.96605 Y129.70176 Z93.52499 E1.69519 F2400.00000
G1 X105.35414 Y129.92889 Z93.53132 E0.44187 F2400.00000
G1 X109.26327 Y129.99504 Z93.53316 E0.12902 F2400.00000
G1 X109.64914 Y129.62202 Z93.53342 E0.01771 F2400.00000
G1 X108.76698 Y181.74215 Z93.55805 E1.72021 F2400.00000
G1 X90.71086 Y181.43697 Z93.56658 E0.59594 F2400.00000
G1 X91.59302 Y129.31588 Z93.59121 E1.72024 F2400.00000
G1 X105.36057 Y129.54944 Z93.59772 E0.45439 F2400.00000
G1 X109.64914 Y129.62202 Z93.59974 E0.14154 F2400.00000
G1 X110.03500 Y129.24899 Z93.60000 E0.01771 F2400.00000
G1 X109.93300 Y129.24699 Z93.60000 E0.00330 F2400.00000
; Layers: 844
G0 X109.93300 Y129.24699 Z93.60000 F2400.00000
G1 X109.03800 Y182.12601 Z93.62499 E1.74526 F2400.00000
G1 X90.22000 Y181.80800 Z93.63388 E0.62108 F2400.00000
G1 X91.11400 Y128.92799 Z93.65887 E1.74529 F2400.00000
G1 X105.38600 Y129.17000 Z93.66562 E0.47104 F2400.00000
G1 X109.93300 Y129.24699 Z93.66777 E0.15007 F2400.00000
G1 X109.16126 Y129.99303 Z93.66827 E0.03542 F2400.00000
G1 X108.29195 Y181.35429 Z93.69254 E1.69516 F2400.00000
G1 X90.99172 Y181.06193 Z93.70072 E0.57099 F2400.00000
G1 X91.86006 Y129.69975 Z93.72499 E1.69519 F2400.00000
G1 X105.37314 Y129.92889 Z93.73138 E0.44600 F2400.00000
G1 X109.16126 Y129.99303 Z93.73317 E0.12503 F2400.00000
G1 X109.54713 Y129.62001 Z93.73342 E0.01771 F2400.00000
G1 X108.66498 Y181.74015 Z93.75805 E1.72021 F2400.00000
G1 X90.60586 Y181.43497 Z93.76658 E0.59604 F2400.00000
G1 X91.48703 Y129.31387 Z93.79122 E1.72024 F2400.00000
G1 X105.37957 Y129.54944 Z93.79778 E0.45852 F2400.00000
G1 X109.54713 Y129.62001 Z93.79975 E0.13755 F2400.00000
G1 X109.93300 Y129.24699 Z93.80000 E0.01771 F2400.00000
G1 X109.83100 Y129.24500 Z93.80000 E0.00330 F2400.00000
; Layers: 845
G0 X109.83100 Y129.24500 Z93.80000 F2400.00000
G1 X108.93600 Y182.12500 Z93.82499 E1.74529 F2400.00000
G1 X90.11400 Y181.80600 Z93.83388 E0.62122 F2400.00000
G1 X91.00900 Y128.92700 Z93.85887 E1.74526 F2400.00000
G1 X105.40500 Y129.17000 Z93.86567 E0.47514 F2400.00000
G1 X109.83100 Y129.24500 Z93.86776 E0.14608 F2400.00000
G1 X109.05927 Y129.99103 Z93.86827 E0.03542 F2400.00000
G1 X108.18995 Y181.35325 Z93.89254 E1.69520 F2400.00000
G1 X90.88573 Y181.05997 Z93.90072 E0.57112 F2400.00000
G1 X91.75505 Y129.69870 Z93.92499 E1.69516 F2400.00000
G1 X105.39216 Y129.92889 Z93.93143 E0.45009 F2400.00000
G1 X109.05927 Y129.99103 Z93.93316 E0.12103 F2400.00000
G1 X109.44513 Y129.61801 Z93.93342 E0.01771 F2400.00000
G1 X108.56297 Y181.73912 Z93.95805 E1.72024 F2400.00000
G1 X90.49987 Y181.43299 Z93.96658 E0.59617 F2400.00000
G1 X91.38203 Y129.31285 Z93.99121 E1.72021 F2400.00000
G1 X105.39858 Y129.54944 Z93.99783 E0.46261 F2400.00000
G1 X109.44513 Y129.61801 Z93.99975 E0.13356 F2400.00000
G1 X109.83100 Y129.24500 Z94.00000 E0.01771 F2400.00000
G1 X109.72900 Y129.24300 Z94.00000 E0.00330 F2400.00000
; Layers: 846
G0 X109.72900 Y129.24300 Z94.00000 F2400.00000
G1 X108.83400 Y182.12300 Z94.02498 E1.74529 F2400.00000
G1 X90.00800 Y181.80400 Z94.03388 E0.62135 F2400.00000
G1 X90.90300 Y128.92500 Z94.05886 E1.74526 F2400.00000
G1 X105.42400 Y129.17101 Z94.06573 E0.47926 F2400.00000
G1 X109.72900 Y129.24300 Z94.06776 E0.14208 F2400.00000
G1 X108.95726 Y129.98920 Z94.06827 E0.03543 F2400.00000
G1 X108.08795 Y181.35125 Z94.09254 E1.69519 F2400.00000
G1 X90.77974 Y181.05797 Z94.10071 E0.57125 F2400.00000
G1 X91.64905 Y129.69675 Z94.12498 E1.69516 F2400.00000
G1 X105.41123 Y129.92990 Z94.13149 E0.45422 F2400.00000
G1 X108.95726 Y129.98920 Z94.13316 E0.11704 F2400.00000
G1 X109.34313 Y129.61610 Z94.13341 E0.01771 F2400.00000
G1 X108.46098 Y181.73713 Z94.15804 E1.72024 F2400.00000
G1 X90.39387 Y181.43098 Z94.16658 E0.59630 F2400.00000
G1 X91.27602 Y129.31088 Z94.19121 E1.72021 F2400.00000
G1 X105.41762 Y129.55045 Z94.19789 E0.46674 F2400.00000
G1 X109.34313 Y129.61610 Z94.19974 E0.12956 F2400.00000
G1 X109.72900 Y129.24300 Z94.20000 E0.01771 F2400.00000
G1 X109.62700 Y129.24200 Z94.20000 E0.00330 F2400.00000
; Layers: 847
G0 X109.62700 Y129.24200 Z94.20000 F2400.00000
G1 X108.73200 Y182.12100 Z94.22499 E1.74526 F2400.00000
G1 X89.90200 Y181.80299 Z94.23388 E0.62148 F2400.00000
G1 X90.79700 Y128.92300 Z94.25887 E1.74529 F2400.00000
G1 X105.44300 Y129.17101 Z94.26579 E0.48339 F2400.00000
G1 X109.62700 Y129.24200 Z94.26776 E0.13809 F2400.00000
G1 X108.85526 Y129.98802 Z94.26827 E0.03542 F2400.00000
G1 X107.98595 Y181.34929 Z94.29254 E1.69517 F2400.00000
G1 X90.67374 Y181.05692 Z94.30072 E0.57138 F2400.00000
G1 X91.54304 Y129.69475 Z94.32499 E1.69519 F2400.00000
G1 X105.43014 Y129.92990 Z94.33155 E0.45834 F2400.00000
G1 X108.85526 Y129.98802 Z94.33317 E0.11305 F2400.00000
G1 X109.24113 Y129.61501 Z94.33342 E0.01771 F2400.00000
G1 X108.35898 Y181.73515 Z94.35805 E1.72021 F2400.00000
G1 X90.28787 Y181.42996 Z94.36658 E0.59643 F2400.00000
G1 X91.17002 Y129.30887 Z94.39121 E1.72024 F2400.00000
G1 X105.43657 Y129.55045 Z94.39795 E0.47086 F2400.00000
G1 X109.24113 Y129.61501 Z94.39975 E0.12557 F2400.00000
G1 X109.62700 Y129.24200 Z94.40000 E0.01771 F2400.00000
G1 X109.52500 Y129.24001 Z94.40000 E0.00330 F2400.00000
; Layers: 848
G0 X109.52500 Y129.24001 Z94.40000 F2400.00000
G1 X108.63000 Y182.12000 Z94.42498 E1.74529 F2400.00000
G1 X89.79600 Y181.80099 Z94.43388 E0.62161 F2400.00000
G1 X90.69100 Y128.92101 Z94.45886 E1.74529 F2400.00000
G1 X105.46200 Y129.17101 Z94.46584 E0.48751 F2400.00000
G1 X109.52500 Y129.24001 Z94.46776 E0.13410 F2400.00000
G1 X108.75327 Y129.98601 Z94.46827 E0.03542 F2400.00000
G1 X107.88395 Y181.34825 Z94.49253 E1.69520 F2400.00000
G1 X90.56773 Y181.05496 Z94.50072 E0.57152 F2400.00000
G1 X91.43705 Y129.69274 Z94.52498 E1.69520 F2400.00000
G1 X105.44913 Y129.92990 Z94.53160 E0.46247 F2400.00000
G1 X108.75327 Y129.98601 Z94.53316 E0.10905 F2400.00000
G1 X109.13913 Y129.61301 Z94.53342 E0.01771 F2400.00000
G1 X108.25697 Y181.73412 Z94.55804 E1.72024 F2400.00000
G1 X90.18187 Y181.42798 Z94.56658 E0.59656 F2400.00000
G1 X91.06403 Y129.30687 Z94.59121 E1.72024 F2400.00000
G1 X105.45556 Y129.55045 Z94.59800 E0.47499 F2400.00000
G1 X109.13913 Y129.61301 Z94.59974 E0.12158 F2400.00000
G1 X109.52500 Y129.24001 Z94.60000 E0.01771 F2400.00000
G1 X109.42300 Y129.23801 Z94.60000 E0.00330 F2400.00000
; Layers: 849
G0 X109.42300 Y129.23801 Z94.60000 F2400.00000
G1 X108.52800 Y182.11800 Z94.62498 E1.74529 F2400.00000
G1 X89.69000 Y181.79900 Z94.63388 E0.62174 F2400.00000
G1 X90.58500 Y128.91901 Z94.65887 E1.74529 F2400.00000
G1 X105.48000 Y129.17200 Z94.66590 E0.49161 F2400.00000
G1 X109.42300 Y129.23801 Z94.66777 E0.13014 F2400.00000
G1 X108.65126 Y129.98419 Z94.66827 E0.03543 F2400.00000
G1 X107.78195 Y181.34625 Z94.69254 E1.69519 F2400.00000
G1 X90.46174 Y181.05296 Z94.70072 E0.57165 F2400.00000
G1 X91.33105 Y129.69079 Z94.72498 E1.69519 F2400.00000
G1 X105.46721 Y129.93089 Z94.73166 E0.46656 F2400.00000
G1 X108.65126 Y129.98419 Z94.73317 E0.10509 F2400.00000
G1 X109.03713 Y129.61110 Z94.73342 E0.01771 F2400.00000
G1 X108.15498 Y181.73213 Z94.75804 E1.72024 F2400.00000
G1 X90.07587 Y181.42598 Z94.76659 E0.59670 F2400.00000
G1 X90.95802 Y129.30490 Z94.79121 E1.72024 F2400.00000
G1 X105.47360 Y129.55144 Z94.79807 E0.47908 F2400.00000
G1 X109.03713 Y129.61110 Z94.79975 E0.11761 F2400.00000
G1 X109.42300 Y129.23801 Z94.80000 E0.01771 F2400.00000
G1 X109.32100 Y129.23700 Z94.80000 E0.00330 F2400.00000
; Layers: 850
G0 X109.32100 Y129.23700 Z94.80000 F2400.00000
G1 X108.42600 Y182.11600 Z94.82498 E1.74526 F2400.00000
G1 X89.58400 Y181.79700 Z94.83388 E0.62188 F2400.00000
G1 X90.47900 Y128.91800 Z94.85886 E1.74526 F2400.00000
G1 X105.49900 Y129.17200 Z94.86596 E0.49573 F2400.00000
G1 X109.32100 Y129.23700 Z94.86776 E0.12614 F2400.00000
G1 X108.54926 Y129.98298 Z94.86827 E0.03542 F2400.00000
G1 X107.67996 Y181.34426 Z94.89253 E1.69516 F2400.00000
G1 X90.35574 Y181.05095 Z94.90072 E0.57178 F2400.00000
G1 X91.22504 Y129.68972 Z94.92498 E1.69516 F2400.00000
G1 X105.48613 Y129.93089 Z94.93172 E0.47068 F2400.00000
G1 X108.54926 Y129.98298 Z94.93316 E0.10110 F2400.00000
G1 X108.93513 Y129.60999 Z94.93342 E0.01771 F2400.00000
G1 X108.05298 Y181.73013 Z94.95804 E1.72021 F2400.00000
G1 X89.96987 Y181.42398 Z94.96658 E0.59683 F2400.00000
G1 X90.85202 Y129.30386 Z94.99120 E1.72021 F2400.00000
G1 X105.49257 Y129.55144 Z94.99812 E0.48321 F2400.00000
G1 X108.93513 Y129.60999 Z94.99975 E0.11362 F2400.00000
G1 X109.32100 Y129.23700 Z95.00000 E0.01771 F2400.00000
G1 X109.21900 Y129.23500 Z95.00000 E0.00330 F2400.00000
; Layers: 851
G0 X109.21900 Y129.23500 Z95.00000 F2400.00000
G1 X108.32400 Y182.11400 Z95.02498 E1.74526 F2400.00000
G1 X89.47900 Y181.79500 Z95.03388 E0.62197 F2400.00000
G1 X90.37400 Y128.91600 Z95.05886 E1.74526 F2400.00000
G1 X105.51800 Y129.17200 Z95.06601 E0.49982 F2400.00000
G1 X109.21900 Y129.23500 Z95.06776 E0.12215 F2400.00000
G1 X108.44727 Y129.98097 Z95.06827 E0.03542 F2400.00000
G1 X107.57795 Y181.34226 Z95.09253 E1.69517 F2400.00000
G1 X90.25073 Y181.04895 Z95.10071 E0.57188 F2400.00000
G1 X91.12005 Y129.68772 Z95.12498 E1.69516 F2400.00000
G1 X105.50512 Y129.93089 Z95.13177 E0.47478 F2400.00000
G1 X108.44727 Y129.98097 Z95.13316 E0.09710 F2400.00000
G1 X108.83313 Y129.60799 Z95.13341 E0.01771 F2400.00000
G1 X107.95097 Y181.72813 Z95.15804 E1.72021 F2400.00000
G1 X89.86486 Y181.42198 Z95.16658 E0.59693 F2400.00000
G1 X90.74702 Y129.30186 Z95.19120 E1.72021 F2400.00000
G1 X105.51156 Y129.55144 Z95.19817 E0.48730 F2400.00000
G1 X108.83313 Y129.60799 Z95.19974 E0.10963 F2400.00000
G1 X109.21900 Y129.23500 Z95.20000 E0.01771 F2400.00000
G1 X109.11700 Y129.23300 Z95.20000 E0.00330 F2400.00000
; Layers: 852
G0 X109.11700 Y129.23300 Z95.20000 F2400.00000
G1 X108.22200 Y182.11301 Z95.22498 E1.74529 F2400.00000
G1 X89.37300 Y181.79401 Z95.23388 E0.62211 F2400.00000
G1 X90.26800 Y128.91400 Z95.25886 E1.74529 F2400.00000
G1 X105.53700 Y129.17200 Z95.26607 E0.50395 F2400.00000
G1 X109.11700 Y129.23300 Z95.26776 E0.11816 F2400.00000
G1 X108.34526 Y129.97896 Z95.26827 E0.03542 F2400.00000
G1 X107.47595 Y181.34127 Z95.29253 E1.69520 F2400.00000
G1 X90.14474 Y181.04796 Z95.30072 E0.57201 F2400.00000
G1 X91.01405 Y129.68572 Z95.32498 E1.69520 F2400.00000
G1 X105.52413 Y129.93089 Z95.33183 E0.47890 F2400.00000
G1 X108.34526 Y129.97896 Z95.33317 E0.09311 F2400.00000
G1 X108.73113 Y129.60598 Z95.33342 E0.01771 F2400.00000
G1 X107.84898 Y181.72714 Z95.35804 E1.72024 F2400.00000
G1 X89.75887 Y181.42098 Z95.36658 E0.59706 F2400.00000
G1 X90.64102 Y129.29986 Z95.39120 E1.72024 F2400.00000
G1 X105.53056 Y129.55144 Z95.39824 E0.49143 F2400.00000
G1 X108.73113 Y129.60598 Z95.39975 E0.10563 F2400.00000
G1 X109.11700 Y129.23300 Z95.40000 E0.01771 F2400.00000
G1 X109.01500 Y129.23100 Z95.40000 E0.00330 F2400.00000
; Layers: 853
G0 X109.01500 Y129.23100 Z95.40000 F2400.00000
G1 X108.12000 Y182.11099 Z95.42497 E1.74529 F2400.00000
G1 X89.26700 Y181.79201 Z95.43388 E0.62224 F2400.00000
G1 X90.16200 Y128.91200 Z95.45886 E1.74529 F2400.00000
G1 X105.55600 Y129.17300 Z95.46613 E0.50807 F2400.00000
G1 X109.01500 Y129.23100 Z95.46776 E0.11416 F2400.00000
G1 X108.24326 Y129.97717 Z95.46827 E0.03542 F2400.00000
G1 X107.37396 Y181.33926 Z95.49253 E1.69519 F2400.00000
G1 X90.03873 Y181.04596 Z95.50072 E0.57214 F2400.00000
G1 X90.90805 Y129.68376 Z95.52497 E1.69520 F2400.00000
G1 X105.54320 Y129.93190 Z95.53189 E0.48303 F2400.00000
G1 X108.24326 Y129.97717 Z95.53316 E0.08911 F2400.00000
G1 X108.62913 Y129.60409 Z95.53342 E0.01771 F2400.00000
G1 X107.74698 Y181.72513 Z95.55803 E1.72024 F2400.00000
G1 X89.65287 Y181.41898 Z95.56658 E0.59719 F2400.00000
G1 X90.53503 Y129.29788 Z95.59120 E1.72024 F2400.00000
G1 X105.54960 Y129.55245 Z95.59829 E0.49555 F2400.00000
G1 X108.62913 Y129.60409 Z95.59974 E0.10164 F2400.00000
G1 X109.01500 Y129.23100 Z95.60000 E0.01771 F2400.00000
G1 X108.91300 Y129.23000 Z95.60000 E0.00330 F2400.00000
; Layers: 854
G0 X108.91300 Y129.23000 Z95.60000 F2400.00000
G1 X108.01800 Y182.10899 Z95.62498 E1.74526 F2400.00000
G1 X89.16100 Y181.78999 Z95.63388 E0.62237 F2400.00000
G1 X90.05600 Y128.91000 Z95.65886 E1.74529 F2400.00000
G1 X105.57500 Y129.17300 Z95.66619 E0.51220 F2400.00000
G1 X108.91300 Y129.23000 Z95.66777 E0.11017 F2400.00000
G1 X108.14127 Y129.97593 Z95.66827 E0.03542 F2400.00000
G1 X107.27195 Y181.33726 Z95.69253 E1.69517 F2400.00000
G1 X89.93274 Y181.04394 Z95.70072 E0.57228 F2400.00000
G1 X90.80205 Y129.68176 Z95.72498 E1.69520 F2400.00000
G1 X105.56209 Y129.93189 Z95.73195 E0.48715 F2400.00000
G1 X108.14127 Y129.97593 Z95.73317 E0.08513 F2400.00000
G1 X108.52713 Y129.60296 Z95.73342 E0.01771 F2400.00000
G1 X107.64497 Y181.72313 Z95.75804 E1.72021 F2400.00000
G1 X89.54687 Y181.41697 Z95.76659 E0.59732 F2400.00000
G1 X90.42902 Y129.29588 Z95.79120 E1.72024 F2400.00000
G1 X105.56854 Y129.55245 Z95.79835 E0.49968 F2400.00000
G1 X108.52713 Y129.60296 Z95.79975 E0.09765 F2400.00000
G1 X108.91300 Y129.23000 Z95.80000 E0.01771 F2400.00000
G1 X108.81100 Y129.22800 Z95.80000 E0.00330 F2400.00000
; Layers: 855
G0 X108.81100 Y129.22800 Z95.80000 F2400.00000
G1 X107.91600 Y182.10699 Z95.82497 E1.74526 F2400.00000
G1 X89.05500 Y181.78799 Z95.83388 E0.62250 F2400.00000
G1 X89.95000 Y128.90900 Z95.85885 E1.74526 F2400.00000
G1 X105.59400 Y129.17300 Z95.86624 E0.51633 F2400.00000
G1 X108.81100 Y129.22800 Z95.86776 E0.10618 F2400.00000
G1 X108.03926 Y129.97392 Z95.86827 E0.03542 F2400.00000
G1 X107.16995 Y181.33527 Z95.89253 E1.69517 F2400.00000
G1 X89.82674 Y181.04194 Z95.90072 E0.57241 F2400.00000
G1 X90.69604 Y129.68069 Z95.92497 E1.69516 F2400.00000
G1 X105.58111 Y129.93189 Z95.93200 E0.49128 F2400.00000
G1 X108.03926 Y129.97392 Z95.93316 E0.08113 F2400.00000
G1 X108.42513 Y129.60096 Z95.93342 E0.01771 F2400.00000
G1 X107.54298 Y181.72113 Z95.95803 E1.72021 F2400.00000
G1 X89.44087 Y181.41497 Z95.96658 E0.59746 F2400.00000
G1 X90.32302 Y129.29485 Z95.99120 E1.72021 F2400.00000
G1 X105.58756 Y129.55245 Z95.99841 E0.50380 F2400.00000
G1 X108.42513 Y129.60096 Z95.99975 E0.09365 F2400.00000
G1 X108.81100 Y129.22800 Z96.00000 E0.01771 F2400.00000
G1 X108.70900 Y129.22600 Z96.00000 E0.00330 F2400.00000
; Layers: 856
G0 X108.70900 Y129.22600 Z96.00000 F2400.00000
G1 X107.81400 Y182.10600 Z96.02497 E1.74529 F2400.00000
G1 X88.94900 Y181.78600 Z96.03388 E0.62263 F2400.00000
G1 X89.84400 Y128.90700 Z96.05885 E1.74526 F2400.00000
G1 X105.61200 Y129.17400 Z96.06630 E0.52042 F2400.00000
G1 X108.70900 Y129.22600 Z96.06776 E0.10222 F2400.00000
G1 X107.93726 Y129.97215 Z96.06827 E0.03542 F2400.00000
G1 X107.06796 Y181.33424 Z96.09252 E1.69519 F2400.00000
G1 X89.72073 Y181.03998 Z96.10071 E0.57254 F2400.00000
G1 X90.59005 Y129.67874 Z96.12497 E1.69516 F2400.00000
G1 X105.59920 Y129.93289 Z96.13206 E0.49537 F2400.00000
G1 X107.93726 Y129.97215 Z96.13316 E0.07717 F2400.00000
G1 X108.32313 Y129.59907 Z96.13341 E0.01771 F2400.00000
G1 X107.44098 Y181.72012 Z96.15803 E1.72024 F2400.00000
G1 X89.33487 Y181.41299 Z96.16658 E0.59759 F2400.00000
G1 X90.21703 Y129.29287 Z96.19119 E1.72021 F2400.00000
G1 X105.60560 Y129.55344 Z96.19846 E0.50790 F2400.00000
G1 X108.32313 Y129.59907 Z96.19974 E0.08969 F2400.00000
G1 X108.70900 Y129.22600 Z96.20000 E0.01771 F2400.00000
G1 X108.60700 Y129.22400 Z96.20000 E0.00330 F2400.00000
; Layers: 857
G0 X108.60700 Y129.22400 Z96.20000 F2400.00000
G1 X107.71200 Y182.10400 Z96.22497 E1.74529 F2400.00000
G1 X88.84400 Y181.78500 Z96.23388 E0.62273 F2400.00000
G1 X89.73900 Y128.90500 Z96.25885 E1.74529 F2400.00000
G1 X105.63100 Y129.17400 Z96.26636 E0.52451 F2400.00000
G1 X108.60700 Y129.22400 Z96.26776 E0.09822 F2400.00000
G1 X107.83526 Y129.97014 Z96.26827 E0.03542 F2400.00000
G1 X106.96595 Y181.33228 Z96.29253 E1.69519 F2400.00000
G1 X89.61574 Y181.03894 Z96.30072 E0.57264 F2400.00000
G1 X90.48505 Y129.67674 Z96.32497 E1.69520 F2400.00000
G1 X105.61820 Y129.93289 Z96.33212 E0.49947 F2400.00000
G1 X107.83526 Y129.97014 Z96.33317 E0.07317 F2400.00000
G1 X108.22113 Y129.59707 Z96.33342 E0.01771 F2400.00000
G1 X107.33897 Y181.71814 Z96.35803 E1.72024 F2400.00000
G1 X89.22987 Y181.41197 Z96.36658 E0.59769 F2400.00000
G1 X90.11202 Y129.29087 Z96.39120 E1.72024 F2400.00000
G1 X105.62460 Y129.55344 Z96.39852 E0.51199 F2400.00000
G1 X108.22113 Y129.59707 Z96.39975 E0.08570 F2400.00000
G1 X108.60700 Y129.22400 Z96.40000 E0.01771 F2400.00000
G1 X108.50400 Y129.22301 Z96.40000 E0.00333 F2400.00000
; Layers: 858
G0 X108.50400 Y129.22301 Z96.40000 F2400.00000
G1 X107.61000 Y182.10201 Z96.42497 E1.74526 F2400.00000
G1 X88.73800 Y181.78300 Z96.43388 E0.62287 F2400.00000
G1 X89.63300 Y128.90300 Z96.45885 E1.74529 F2400.00000
G1 X105.65000 Y129.17400 Z96.46641 E0.52864 F2400.00000
G1 X108.50400 Y129.22301 Z96.46776 E0.09420 F2400.00000
G1 X107.73228 Y129.96887 Z96.46827 E0.03542 F2400.00000
G1 X106.86394 Y181.33029 Z96.49252 E1.69517 F2400.00000
G1 X89.50973 Y181.03694 Z96.50072 E0.57277 F2400.00000
G1 X90.37905 Y129.67473 Z96.52497 E1.69520 F2400.00000
G1 X105.63707 Y129.93289 Z96.53217 E0.50359 F2400.00000
G1 X107.73228 Y129.96887 Z96.53316 E0.06915 F2400.00000
G1 X108.11814 Y129.59594 Z96.53342 E0.01771 F2400.00000
G1 X107.23697 Y181.71615 Z96.55803 E1.72021 F2400.00000
G1 X89.12387 Y181.40997 Z96.56658 E0.59782 F2400.00000
G1 X90.00603 Y129.28887 Z96.59119 E1.72024 F2400.00000
G1 X105.64353 Y129.55344 Z96.59858 E0.51611 F2400.00000
G1 X108.11814 Y129.59594 Z96.59975 E0.08167 F2400.00000
G1 X108.50400 Y129.22301 Z96.60000 E0.01771 F2400.00000
G1 X108.40200 Y129.22099 Z96.60000 E0.00330 F2400.00000
; Layers: 859
G0 X108.40200 Y129.22099 Z96.60000 F2400.00000
G1 X107.50800 Y182.10100 Z96.62497 E1.74529 F2400.00000
G1 X88.63200 Y181.78101 Z96.63388 E0.62300 F2400.00000
G1 X89.52700 Y128.90199 Z96.65885 E1.74526 F2400.00000
G1 X105.66900 Y129.17500 Z96.66647 E0.53276 F2400.00000
G1 X108.40200 Y129.22099 Z96.66777 E0.09020 F2400.00000
G1 X107.63028 Y129.96711 Z96.66827 E0.03542 F2400.00000
G1 X106.76194 Y181.32924 Z96.69252 E1.69519 F2400.00000
G1 X89.40374 Y181.03498 Z96.70072 E0.57290 F2400.00000
G1 X90.27305 Y129.67372 Z96.72497 E1.69516 F2400.00000
G1 X105.65620 Y129.93390 Z96.73224 E0.50772 F2400.00000
G1 X107.63028 Y129.96711 Z96.73317 E0.06515 F2400.00000
G1 X108.01614 Y129.59405 Z96.73342 E0.01771 F2400.00000
G1 X107.13497 Y181.71512 Z96.75803 E1.72024 F2400.00000
G1 X89.01787 Y181.40799 Z96.76659 E0.59795 F2400.00000
G1 X89.90002 Y129.28786 Z96.79120 E1.72021 F2400.00000
G1 X105.66260 Y129.55445 Z96.79864 E0.52024 F2400.00000
G1 X108.01614 Y129.59405 Z96.79975 E0.07768 F2400.00000
G1 X108.40200 Y129.22099 Z96.80000 E0.01771 F2400.00000
G1 X108.30000 Y129.21899 Z96.80000 E0.00330 F2400.00000
; Layers: 860
G0 X108.30000 Y129.21899 Z96.80000 F2400.00000
G1 X107.40500 Y182.09900 Z96.82497 E1.74529 F2400.00000
G1 X88.52600 Y181.77901 Z96.83388 E0.62310 F2400.00000
G1 X89.42100 Y128.89999 Z96.85885 E1.74526 F2400.00000
G1 X105.68800 Y129.17500 Z96.86653 E0.53689 F2400.00000
G1 X108.30000 Y129.21899 Z96.86776 E0.08621 F2400.00000
G1 X107.52827 Y129.96510 Z96.86827 E0.03542 F2400.00000
G1 X106.65895 Y181.32724 Z96.89252 E1.69519 F2400.00000
G1 X89.29774 Y181.03298 Z96.90072 E0.57300 F2400.00000
G1 X90.16704 Y129.67171 Z96.92497 E1.69516 F2400.00000
G1 X105.67520 Y129.93390 Z96.93229 E0.51184 F2400.00000
G1 X107.52827 Y129.96510 Z96.93316 E0.06116 F2400.00000
G1 X107.91413 Y129.59205 Z96.93342 E0.01771 F2400.00000
G1 X107.03198 Y181.71312 Z96.95803 E1.72024 F2400.00000
G1 X88.91187 Y181.40599 Z96.96658 E0.59805 F2400.00000
G1 X89.79402 Y129.28585 Z96.99119 E1.72021 F2400.00000
G1 X105.68160 Y129.55445 Z96.99869 E0.52437 F2400.00000
G1 X107.91413 Y129.59205 Z96.99975 E0.07368 F2400.00000
G1 X108.30000 Y129.21899 Z97.00000 E0.01771 F2400.00000
G1 X108.19800 Y129.21800 Z97.00000 E0.00330 F2400.00000
; Layers: 861
G0 X108.19800 Y129.21800 Z97.00000 F2400.00000
G1 X107.30300 Y182.09700 Z97.02496 E1.74526 F2400.00000
G1 X88.42000 Y181.77800 Z97.03388 E0.62323 F2400.00000
G1 X89.31500 Y128.89799 Z97.05884 E1.74529 F2400.00000
G1 X105.70700 Y129.17500 Z97.06658 E0.54101 F2400.00000
G1 X108.19800 Y129.21800 Z97.06776 E0.08222 F2400.00000
G1 X107.42627 Y129.96379 Z97.06827 E0.03542 F2400.00000
G1 X106.55695 Y181.32529 Z97.09251 E1.69517 F2400.00000
G1 X89.19173 Y181.03193 Z97.10071 E0.57313 F2400.00000
G1 X90.06105 Y129.66971 Z97.12496 E1.69520 F2400.00000
G1 X105.69404 Y129.93389 Z97.13234 E0.51596 F2400.00000
G1 X107.42627 Y129.96379 Z97.13316 E0.05717 F2400.00000
G1 X107.81213 Y129.59090 Z97.13341 E0.01771 F2400.00000
G1 X106.92998 Y181.71114 Z97.15802 E1.72021 F2400.00000
G1 X88.80587 Y181.40496 Z97.16658 E0.59818 F2400.00000
G1 X89.68803 Y129.28385 Z97.19119 E1.72024 F2400.00000
G1 X105.70052 Y129.55445 Z97.19875 E0.52849 F2400.00000
G1 X107.81213 Y129.59090 Z97.19974 E0.06969 F2400.00000
G1 X108.19800 Y129.21800 Z97.20000 E0.01771 F2400.00000
G1 X108.09600 Y129.21600 Z97.20000 E0.00330 F2400.00000
; Layers: 862
G0 X108.09600 Y129.21600 Z97.20000 F2400.00000
G1 X107.20100 Y182.09500 Z97.22497 E1.74526 F2400.00000
G1 X88.31400 Y181.77600 Z97.23388 E0.62336 F2400.00000
G1 X89.20900 Y128.89600 Z97.25885 E1.74529 F2400.00000
G1 X105.72600 Y129.17599 Z97.26664 E0.54514 F2400.00000
G1 X108.09600 Y129.21600 Z97.26776 E0.07822 F2400.00000
G1 X107.32426 Y129.96208 Z97.26827 E0.03542 F2400.00000
G1 X106.45495 Y181.32329 Z97.29252 E1.69516 F2400.00000
G1 X89.08574 Y181.02993 Z97.30072 E0.57327 F2400.00000
G1 X89.95505 Y129.66775 Z97.32497 E1.69519 F2400.00000
G1 X105.71316 Y129.93489 Z97.33241 E0.52009 F2400.00000
G1 X107.32426 Y129.96208 Z97.33317 E0.05317 F2400.00000
G1 X107.71013 Y129.58904 Z97.33342 E0.01771 F2400.00000
G1 X106.82797 Y181.70915 Z97.35803 E1.72021 F2400.00000
G1 X88.69987 Y181.40296 Z97.36658 E0.59831 F2400.00000
G1 X89.58202 Y129.28187 Z97.39119 E1.72024 F2400.00000
G1 X105.71958 Y129.55544 Z97.39881 E0.53262 F2400.00000
G1 X107.71013 Y129.58904 Z97.39975 E0.06570 F2400.00000
G1 X108.09600 Y129.21600 Z97.40000 E0.01771 F2400.00000
G1 X107.99400 Y129.21400 Z97.40000 E0.00330 F2400.00000
; Layers: 863
G0 X107.99400 Y129.21400 Z97.40000 F2400.00000
G1 X107.09900 Y182.09399 Z97.42496 E1.74529 F2400.00000
G1 X88.20900 Y181.77400 Z97.43388 E0.62346 F2400.00000
G1 X89.10400 Y128.89400 Z97.45884 E1.74529 F2400.00000
G1 X105.74500 Y129.17599 Z97.46670 E0.54923 F2400.00000
G1 X107.99400 Y129.21400 Z97.46776 E0.07423 F2400.00000
G1 X107.22227 Y129.96007 Z97.46827 E0.03542 F2400.00000
G1 X106.35295 Y181.32225 Z97.49251 E1.69519 F2400.00000
G1 X88.98074 Y181.02797 Z97.50071 E0.57337 F2400.00000
G1 X89.85004 Y129.66575 Z97.52496 E1.69520 F2400.00000
G1 X105.73216 Y129.93489 Z97.53246 E0.52419 F2400.00000
G1 X107.22227 Y129.96007 Z97.53316 E0.04918 F2400.00000
G1 X107.60814 Y129.58704 Z97.53342 E0.01771 F2400.00000
G1 X106.72598 Y181.70812 Z97.55802 E1.72024 F2400.00000
G1 X88.59487 Y181.40098 Z97.56658 E0.59841 F2400.00000
G1 X89.47702 Y129.27987 Z97.59119 E1.72024 F2400.00000
G1 X105.73858 Y129.55544 Z97.59886 E0.53671 F2400.00000
G1 X107.60814 Y129.58704 Z97.59975 E0.06170 F2400.00000
G1 X107.99400 Y129.21400 Z97.60000 E0.01771 F2400.00000
G1 X107.89200 Y129.21201 Z97.60000 E0.00330 F2400.00000
; Layers: 864
G0 X107.89200 Y129.21201 Z97.60000 F2400.00000
G1 X106.99700 Y182.09200 Z97.62497 E1.74529 F2400.00000
G1 X88.10300 Y181.77200 Z97.63388 E0.62359 F2400.00000
G1 X88.99800 Y128.89301 Z97.65885 E1.74526 F2400.00000
G1 X105.76300 Y129.17599 Z97.66676 E0.55332 F2400.00000
G1 X107.89200 Y129.21201 Z97.66776 E0.07027 F2400.00000
G1 X107.12026 Y129.95806 Z97.66827 E0.03542 F2400.00000
G1 X106.25095 Y181.32025 Z97.69252 E1.69520 F2400.00000
G1 X88.87473 Y181.02596 Z97.70072 E0.57350 F2400.00000
G1 X89.74405 Y129.66471 Z97.72497 E1.69516 F2400.00000
G1 X105.75018 Y129.93489 Z97.73252 E0.52828 F2400.00000
G1 X107.12026 Y129.95806 Z97.73317 E0.04522 F2400.00000
G1 X107.50613 Y129.58503 Z97.73342 E0.01771 F2400.00000
G1 X106.62398 Y181.70612 Z97.75802 E1.72024 F2400.00000
G1 X88.48886 Y181.39898 Z97.76659 E0.59854 F2400.00000
G1 X89.37102 Y129.27886 Z97.79119 E1.72021 F2400.00000
G1 X105.75659 Y129.55544 Z97.79892 E0.54080 F2400.00000
G1 X107.50613 Y129.58503 Z97.79975 E0.05774 F2400.00000
G1 X107.89200 Y129.21201 Z97.80000 E0.01771 F2400.00000
G1 X107.79000 Y129.21100 Z97.80000 E0.00330 F2400.00000
; Layers: 865
G0 X107.79000 Y129.21100 Z97.80000 F2400.00000
G1 X106.89500 Y182.09000 Z97.82496 E1.74526 F2400.00000
G1 X87.99700 Y181.77000 Z97.83388 E0.62372 F2400.00000
G1 X88.89200 Y128.89101 Z97.85884 E1.74526 F2400.00000
G1 X105.78200 Y129.17700 Z97.86681 E0.55745 F2400.00000
G1 X107.79000 Y129.21100 Z97.86776 E0.06627 F2400.00000
G1 X107.01827 Y129.95704 Z97.86827 E0.03542 F2400.00000
G1 X106.14895 Y181.31826 Z97.89251 E1.69516 F2400.00000
G1 X88.76874 Y181.02396 Z97.90072 E0.57363 F2400.00000
G1 X89.63804 Y129.66275 Z97.92496 E1.69516 F2400.00000
G1 X105.76915 Y129.93589 Z97.93257 E0.53240 F2400.00000
G1 X107.01827 Y129.95704 Z97.93316 E0.04123 F2400.00000
G1 X107.40413 Y129.58402 Z97.93342 E0.01771 F2400.00000
G1 X106.52197 Y181.70413 Z97.95802 E1.72021 F2400.00000
G1 X88.38287 Y181.39698 Z97.96658 E0.59868 F2400.00000
G1 X89.26502 Y129.27688 Z97.99118 E1.72021 F2400.00000
G1 X105.77557 Y129.55645 Z97.99898 E0.54493 F2400.00000
G1 X107.40413 Y129.58402 Z97.99975 E0.05375 F2400.00000
G1 X107.79000 Y129.21100 Z98.00000 E0.01771 F2400.00000
G1 X107.68800 Y129.20900 Z98.00000 E0.00330 F2400.00000
; Layers: 866
G0 X107.68800 Y129.20900 Z98.00000 F2400.00000
G1 X106.79300 Y182.08800 Z98.02496 E1.74526 F2400.00000
G1 X87.89100 Y181.76900 Z98.03388 E0.62385 F2400.00000
G1 X88.78600 Y128.88901 Z98.05884 E1.74529 F2400.00000
G1 X105.80100 Y129.17700 Z98.06687 E0.56158 F2400.00000
G1 X107.68800 Y129.20900 Z98.06776 E0.06228 F2400.00000
G1 X106.91627 Y129.95502 Z98.06827 E0.03542 F2400.00000
G1 X106.04695 Y181.31630 Z98.09251 E1.69517 F2400.00000
G1 X88.66274 Y181.02291 Z98.10071 E0.57376 F2400.00000
G1 X89.53205 Y129.66074 Z98.12496 E1.69519 F2400.00000
G1 X105.78815 Y129.93589 Z98.13263 E0.53653 F2400.00000
G1 X106.91627 Y129.95502 Z98.13316 E0.03723 F2400.00000
G1 X107.30214 Y129.58201 Z98.13341 E0.01771 F2400.00000
G1 X106.41998 Y181.70215 Z98.15802 E1.72021 F2400.00000
G1 X88.27687 Y181.39596 Z98.16658 E0.59881 F2400.00000
G1 X89.15903 Y129.27488 Z98.19118 E1.72024 F2400.00000
G1 X105.79457 Y129.55645 Z98.19903 E0.54905 F2400.00000
G1 X107.30214 Y129.58201 Z98.19974 E0.04976 F2400.00000
G1 X107.68800 Y129.20900 Z98.20000 E0.01771 F2400.00000
G1 X107.58600 Y129.20700 Z98.20000 E0.00330 F2400.00000
; Layers: 867
G0 X107.58600 Y129.20700 Z98.20000 F2400.00000
G1 X106.69100 Y182.08701 Z98.22496 E1.74529 F2400.00000
G1 X87.78500 Y181.76700 Z98.23388 E0.62399 F2400.00000
G1 X88.68000 Y128.88699 Z98.25884 E1.74529 F2400.00000
G1 X105.82000 Y129.17700 Z98.26693 E0.56570 F2400.00000
G1 X107.58600 Y129.20700 Z98.26776 E0.05829 F2400.00000
G1 X106.81426 Y129.95300 Z98.26827 E0.03542 F2400.00000
G1 X105.94495 Y181.31527 Z98.29251 E1.69520 F2400.00000
G1 X88.55674 Y181.02095 Z98.30072 E0.57389 F2400.00000
G1 X89.42605 Y129.65873 Z98.32496 E1.69520 F2400.00000
G1 X105.80713 Y129.93589 Z98.33269 E0.54065 F2400.00000
G1 X106.81426 Y129.95300 Z98.33317 E0.03324 F2400.00000
G1 X107.20013 Y129.58000 Z98.33342 E0.01771 F2400.00000
G1 X106.31798 Y181.70114 Z98.35802 E1.72024 F2400.00000
G1 X88.17087 Y181.39398 Z98.36658 E0.59894 F2400.00000
G1 X89.05302 Y129.27286 Z98.39118 E1.72024 F2400.00000
G1 X105.81357 Y129.55645 Z98.39909 E0.55318 F2400.00000
G1 X107.20013 Y129.58000 Z98.39975 E0.04576 F2400.00000
G1 X107.58600 Y129.20700 Z98.40000 E0.01771 F2400.00000
G1 X107.48400 Y129.20500 Z98.40000 E0.00330 F2400.00000
; Layers: 868
G0 X107.48400 Y129.20500 Z98.40000 F2400.00000
G1 X106.58900 Y182.08501 Z98.42495 E1.74529 F2400.00000
G1 X87.67900 Y181.76500 Z98.43388 E0.62412 F2400.00000
G1 X88.57400 Y128.88499 Z98.45884 E1.74529 F2400.00000
G1 X105.83900 Y129.17799 Z98.46698 E0.56983 F2400.00000
G1 X107.48400 Y129.20500 Z98.46776 E0.05429 F2400.00000
G1 X106.71226 Y129.95143 Z98.46827 E0.03543 F2400.00000
G1 X105.84295 Y181.31327 Z98.49251 E1.69518 F2400.00000
G1 X88.45074 Y181.01895 Z98.50071 E0.57403 F2400.00000
G1 X89.32004 Y129.65676 Z98.52495 E1.69520 F2400.00000
G1 X105.82633 Y129.93689 Z98.53274 E0.54479 F2400.00000
G1 X106.71226 Y129.95143 Z98.53316 E0.02924 F2400.00000
G1 X107.09813 Y129.57822 Z98.53342 E0.01772 F2400.00000
G1 X106.21597 Y181.69914 Z98.55801 E1.72024 F2400.00000
G1 X88.06487 Y181.39197 Z98.56658 E0.59907 F2400.00000
G1 X88.94702 Y129.27088 Z98.59118 E1.72024 F2400.00000
G1 X105.83266 Y129.55744 Z98.59915 E0.55731 F2400.00000
G1 X107.09813 Y129.57822 Z98.59975 E0.04177 F2400.00000
G1 X107.48400 Y129.20500 Z98.60000 E0.01772 F2400.00000
G1 X107.38200 Y129.20399 Z98.60000 E0.00330 F2400.00000
; Layers: 869
G0 X107.38200 Y129.20399 Z98.60000 F2400.00000
G1 X106.48700 Y182.08299 Z98.62496 E1.74526 F2400.00000
G1 X87.57400 Y181.76300 Z98.63388 E0.62422 F2400.00000
G1 X88.46900 Y128.88400 Z98.65884 E1.74526 F2400.00000
G1 X105.85800 Y129.17799 Z98.66705 E0.57392 F2400.00000
G1 X107.38200 Y129.20399 Z98.66776 E0.05030 F2400.00000
G1 X106.61027 Y129.94994 Z98.66827 E0.03542 F2400.00000
G1 X105.74095 Y181.31126 Z98.69251 E1.69517 F2400.00000
G1 X88.34573 Y181.01695 Z98.70072 E0.57412 F2400.00000
G1 X89.21505 Y129.65572 Z98.72496 E1.69516 F2400.00000
G1 X105.84511 Y129.93688 Z98.73281 E0.54887 F2400.00000
G1 X106.61027 Y129.94994 Z98.73317 E0.02525 F2400.00000
G1 X106.99614 Y129.57697 Z98.73342 E0.01771 F2400.00000
G1 X106.11398 Y181.69713 Z98.75802 E1.72021 F2400.00000
G1 X87.95987 Y181.38997 Z98.76659 E0.59917 F2400.00000
G1 X88.84203 Y129.26986 Z98.79118 E1.72021 F2400.00000
G1 X105.85156 Y129.55744 Z98.79921 E0.56139 F2400.00000
G1 X106.99614 Y129.57697 Z98.79975 E0.03778 F2400.00000
G1 X107.38200 Y129.20399 Z98.80000 E0.01771 F2400.00000
G1 X107.28000 Y129.20200 Z98.80000 E0.00330 F2400.00000
; Layers: 870
G0 X107.28000 Y129.20200 Z98.80000 F2400.00000
G1 X106.38500 Y182.08200 Z98.82495 E1.74529 F2400.00000
G1 X87.46800 Y181.76100 Z98.83388 E0.62435 F2400.00000
G1 X88.36300 Y128.88200 Z98.85883 E1.74526 F2400.00000
G1 X105.87700 Y129.17799 Z98.86710 E0.57804 F2400.00000
G1 X107.28000 Y129.20200 Z98.86776 E0.04631 F2400.00000
G1 X106.50827 Y129.94790 Z98.86827 E0.03542 F2400.00000
G1 X105.63896 Y181.31023 Z98.89251 E1.69520 F2400.00000
G1 X88.23974 Y181.01499 Z98.90072 E0.57426 F2400.00000
G1 X89.10905 Y129.65372 Z98.92495 E1.69516 F2400.00000
G1 X105.86409 Y129.93688 Z98.93286 E0.55300 F2400.00000
G1 X106.50827 Y129.94790 Z98.93316 E0.02126 F2400.00000
G1 X106.89413 Y129.57495 Z98.93342 E0.01771 F2400.00000
G1 X106.01198 Y181.69612 Z98.95801 E1.72025 F2400.00000
G1 X87.85387 Y181.38799 Z98.96658 E0.59930 F2400.00000
G1 X88.73602 Y129.26786 Z98.99118 E1.72021 F2400.00000
G1 X105.87055 Y129.55744 Z98.99926 E0.56552 F2400.00000
G1 X106.89413 Y129.57495 Z98.99975 E0.03378 F2400.00000
G1 X107.28000 Y129.20200 Z99.00000 E0.01771 F2400.00000
G1 X107.17800 Y129.20000 Z99.00000 E0.00330 F2400.00000
; Layers: 871
G0 X107.17800 Y129.20000 Z99.00000 F2400.00000
G1 X106.28300 Y182.08000 Z99.02495 E1.74529 F2400.00000
G1 X87.36200 Y181.75999 Z99.03388 E0.62448 F2400.00000
G1 X88.25700 Y128.88000 Z99.05883 E1.74529 F2400.00000
G1 X105.89500 Y129.17900 Z99.06715 E0.58214 F2400.00000
G1 X107.17800 Y129.20000 Z99.06776 E0.04234 F2400.00000
G1 X106.40626 Y129.94647 Z99.06826 E0.03543 F2400.00000
G1 X105.53695 Y181.30828 Z99.09250 E1.69518 F2400.00000
G1 X88.13374 Y181.01394 Z99.10071 E0.57439 F2400.00000
G1 X89.00305 Y129.65176 Z99.12495 E1.69519 F2400.00000
G1 X105.88235 Y129.93790 Z99.13291 E0.55710 F2400.00000
G1 X106.40626 Y129.94647 Z99.13316 E0.01729 F2400.00000
G1 X106.79213 Y129.57323 Z99.13341 E0.01772 F2400.00000
G1 X105.90997 Y181.69414 Z99.15801 E1.72024 F2400.00000
G1 X87.74787 Y181.38697 Z99.16658 E0.59944 F2400.00000
G1 X88.63003 Y129.26588 Z99.19117 E1.72024 F2400.00000
G1 X105.88868 Y129.55845 Z99.19932 E0.56962 F2400.00000
G1 X106.79213 Y129.57323 Z99.19974 E0.02982 F2400.00000
G1 X107.17800 Y129.20000 Z99.20000 E0.01772 F2400.00000
G1 X107.07600 Y129.19901 Z99.20000 E0.00330 F2400.00000
; Layers: 872
G0 X107.07600 Y129.19901 Z99.20000 F2400.00000
G1 X106.18100 Y182.07800 Z99.22495 E1.74526 F2400.00000
G1 X87.25600 Y181.75800 Z99.23388 E0.62461 F2400.00000
G1 X88.15100 Y128.87801 Z99.25883 E1.74529 F2400.00000
G1 X105.91400 Y129.17900 Z99.26721 E0.58626 F2400.00000
G1 X107.07600 Y129.19901 Z99.26776 E0.03835 F2400.00000
G1 X106.30426 Y129.94483 Z99.26827 E0.03542 F2400.00000
G1 X105.43495 Y181.30628 Z99.29250 E1.69517 F2400.00000
G1 X88.02773 Y181.01194 Z99.30072 E0.57452 F2400.00000
G1 X88.89705 Y129.64976 Z99.32495 E1.69519 F2400.00000
G1 X105.90104 Y129.93789 Z99.33298 E0.56121 F2400.00000
G1 X106.30426 Y129.94483 Z99.33317 E0.01331 F2400.00000
G1 X106.69013 Y129.57192 Z99.33342 E0.01771 F2400.00000
G1 X105.80798 Y181.69214 Z99.35801 E1.72021 F2400.00000
G1 X87.64186 Y181.38497 Z99.36658 E0.59957 F2400.00000
G1 X88.52402 Y129.26388 Z99.39118 E1.72024 F2400.00000
G1 X105.90752 Y129.55845 Z99.39938 E0.57374 F2400.00000
G1 X106.69013 Y129.57192 Z99.39975 E0.02583 F2400.00000
G1 X107.07600 Y129.19901 Z99.40000 E0.01771 F2400.00000
G1 X106.97400 Y129.19701 Z99.40000 E0.00330 F2400.00000
; Layers: 873
G0 X106.97400 Y129.19701 Z99.40000 F2400.00000
G1 X106.07900 Y182.07600 Z99.42495 E1.74526 F2400.00000
G1 X87.15000 Y181.75600 Z99.43388 E0.62475 F2400.00000
G1 X88.04500 Y128.87601 Z99.45883 E1.74529 F2400.00000
G1 X105.93300 Y129.17900 Z99.46727 E0.59039 F2400.00000
G1 X106.97400 Y129.19701 Z99.46776 E0.03436 F2400.00000
G1 X106.20227 Y129.94277 Z99.46827 E0.03542 F2400.00000
G1 X105.33296 Y181.30428 Z99.49250 E1.69517 F2400.00000
G1 X87.92174 Y181.00993 Z99.50071 E0.57465 F2400.00000
G1 X88.79105 Y129.64775 Z99.52495 E1.69519 F2400.00000
G1 X105.92001 Y129.93789 Z99.53303 E0.56534 F2400.00000
G1 X106.20227 Y129.94277 Z99.53316 E0.00932 F2400.00000
G1 X106.58813 Y129.56989 Z99.53342 E0.01771 F2400.00000
G1 X105.70598 Y181.69014 Z99.55801 E1.72021 F2400.00000
G1 X87.53587 Y181.38297 Z99.56658 E0.59970 F2400.00000
G1 X88.41802 Y129.26188 Z99.59117 E1.72024 F2400.00000
G1 X105.92650 Y129.55845 Z99.59943 E0.57786 F2400.00000
G1 X106.58813 Y129.56989 Z99.59975 E0.02184 F2400.00000
G1 X106.97400 Y129.19701 Z99.60000 E0.01771 F2400.00000
G1 X106.87200 Y129.19501 Z99.60000 E0.00330 F2400.00000
; Layers: 874
G0 X106.87200 Y129.19501 Z99.60000 F2400.00000
G1 X105.97700 Y182.07500 Z99.62495 E1.74529 F2400.00000
G1 X87.04400 Y181.75400 Z99.63388 E0.62488 F2400.00000
G1 X87.93900 Y128.87500 Z99.65883 E1.74526 F2400.00000
G1 X105.95200 Y129.17999 Z99.66733 E0.59451 F2400.00000
G1 X106.87200 Y129.19501 Z99.66776 E0.03036 F2400.00000
G1 X106.10026 Y129.94151 Z99.66827 E0.03543 F2400.00000
G1 X105.23095 Y181.30324 Z99.69250 E1.69518 F2400.00000
G1 X87.81573 Y181.00797 Z99.70072 E0.57478 F2400.00000
G1 X88.68505 Y129.64674 Z99.72495 E1.69516 F2400.00000
G1 X105.93939 Y129.93889 Z99.73309 E0.56947 F2400.00000
G1 X106.10026 Y129.94151 Z99.73317 E0.00531 F2400.00000
G1 X106.48613 Y129.56826 Z99.73342 E0.01772 F2400.00000
G1 X105.60397 Y181.68912 Z99.75801 E1.72023 F2400.00000
G1 X87.42987 Y181.38099 Z99.76659 E0.59983 F2400.00000
G1 X88.31203 Y129.26087 Z99.79118 E1.72021 F2400.00000
G1 X105.94569 Y129.55944 Z99.79949 E0.58199 F2400.00000
G1 X106.48613 Y129.56826 Z99.79975 E0.01784 F2400.00000
G1 X106.87200 Y129.19501 Z99.80000 E0.01772 F2400.00000
G1 X106.76900 Y129.19299 Z99.80000 E0.00333 F2400.00000
; Layers: 875
G0 X106.76900 Y129.19299 Z99.80000 F2400.00000
G1 X105.87500 Y182.07300 Z99.82495 E1.74529 F2400.00000
G1 X86.93900 Y181.75200 Z99.83388 E0.62498 F2400.00000
G1 X87.83400 Y128.87300 Z99.85883 E1.74526 F2400.00000
G1 X105.97100 Y129.17999 Z99.86738 E0.59861 F2400.00000
G1 X106.76900 Y129.19299 Z99.86776 E0.02634 F2400.00000
G1 X105.99727 Y129.93952 Z99.86827 E0.03543 F2400.00000
G1 X105.12894 Y181.30124 Z99.89250 E1.69518 F2400.00000
G1 X87.71074 Y181.00597 Z99.90072 E0.57488 F2400.00000
G1 X88.58005 Y129.64474 Z99.92495 E1.69516 F2400.00000
G1 X105.95840 Y129.93889 Z99.93315 E0.57357 F2400.00000
G1 X105.99727 Y129.93952 Z99.93316 E0.00128 F2400.00000
G1 X106.38313 Y129.56626 Z99.93342 E0.01772 F2400.00000
G1 X105.50197 Y181.68712 Z99.95801 E1.72023 F2400.00000
G1 X87.32487 Y181.37899 Z99.96658 E0.59993 F2400.00000
G1 X88.20702 Y129.25887 Z99.99117 E1.72021 F2400.00000
G1 X105.96470 Y129.55944 Z99.99955 E0.58609 F2400.00000
G1 X106.38313 Y129.56626 Z99.99975 E0.01381 F2400.00000
G1 X106.76900 Y129.19299 Z100.00000 E0.01772 F2400.00000
G1 X106.66700 Y129.19200 Z100.00000 E0.00330 F2400.00000
; Layers: 876
G0 X106.66700 Y129.19200 Z100.00000 F2400.00000
G1 X105.77300 Y182.07100 Z100.02009 E1.74526 F2400.00000
G1 X86.83300 Y181.75101 Z100.02729 E0.62511 F2400.00000
G1 X87.72800 Y128.87100 Z100.04739 E1.74529 F2400.00000
G1 X105.99000 Y129.17999 Z100.05433 E0.60273 F2400.00000
G1 X106.66700 Y129.19200 Z100.05459 E0.02234 F2400.00000
G1 X105.02694 Y181.29929 Z100.07440 E1.72039 F2400.00000
G1 X87.60474 Y181.00494 Z100.08102 E0.57501 F2400.00000
G1 X88.47404 Y129.64273 Z100.10054 E1.69520 F2400.00000
G1 X105.89529 Y129.93750 Z100.10717 E0.57498 F2400.00000
G1 X105.02694 Y181.29929 Z100.12669 E1.69518 F2400.00000
G1 X106.28114 Y129.56472 Z100.14635 E1.70774 F2400.00000
G1 X105.39997 Y181.68514 Z100.16616 E1.72022 F2400.00000
G1 X87.21887 Y181.37797 Z100.17307 E0.60006 F2400.00000
G1 X88.10102 Y129.25687 Z100.19288 E1.72024 F2400.00000
G1 X105.98342 Y129.55944 Z100.19968 E0.59020 F2400.00000
G1 X106.28114 Y129.56472 Z100.19979 E0.00983 F2400.00000
G1 X106.66700 Y129.19200 Z100.20000 E0.01770 F2400.00000
G1 X106.56500 Y129.19000 Z100.20000 E0.00330 F2400.00000
; Layers: 877
G0 X106.56500 Y129.19000 Z100.20000 F2400.00000
G1 X105.67000 Y182.06900 Z100.22010 E1.74526 F2400.00000
G1 X86.72700 Y181.74899 Z100.22730 E0.62521 F2400.00000
G1 X87.62200 Y128.86900 Z100.24740 E1.74529 F2400.00000
G1 X106.00900 Y129.17999 Z100.25438 E0.60686 F2400.00000
G1 X106.56500 Y129.19000 Z100.25460 E0.01835 F2400.00000
G1 X104.92395 Y181.29729 Z100.27441 E1.72039 F2400.00000
G1 X87.49873 Y181.00292 Z100.28103 E0.57511 F2400.00000
G1 X88.36805 Y129.64073 Z100.30055 E1.69520 F2400.00000
G1 X105.79328 Y129.93545 Z100.30717 E0.57511 F2400.00000
G1 X104.92395 Y181.29729 Z100.32669 E1.69518 F2400.00000
G1 X106.17914 Y129.56262 Z100.34636 E1.70775 F2400.00000
G1 X105.29697 Y181.68314 Z100.36617 E1.72022 F2400.00000
G1 X87.11287 Y181.37596 Z100.37308 E0.60016 F2400.00000
G1 X87.99503 Y129.25487 Z100.39289 E1.72024 F2400.00000
G1 X106.00238 Y129.55943 Z100.39973 E0.59433 F2400.00000
G1 X106.17914 Y129.56262 Z100.39980 E0.00583 F2400.00000
G1 X106.56500 Y129.19000 Z100.40000 E0.01770 F2400.00000
G1 X106.46300 Y129.18800 Z100.40000 E0.00330 F2400.00000
; Layers: 878
G0 X106.46300 Y129.18800 Z100.40000 F2400.00000
G1 X105.56800 Y182.06799 Z100.42010 E1.74529 F2400.00000
G1 X86.62100 Y181.74699 Z100.42730 E0.62534 F2400.00000
G1 X87.51600 Y128.86800 Z100.44739 E1.74526 F2400.00000
G1 X106.02800 Y129.18100 Z100.45443 E0.61098 F2400.00000
G1 X106.46300 Y129.18800 Z100.45459 E0.01436 F2400.00000
G1 X104.82195 Y181.29624 Z100.47440 E1.72042 F2400.00000
G1 X87.39274 Y181.00096 Z100.48103 E0.57525 F2400.00000
G1 X88.26205 Y129.63972 Z100.50055 E1.69516 F2400.00000
G1 X105.69126 Y129.93441 Z100.50717 E0.57525 F2400.00000
G1 X104.82195 Y181.29624 Z100.52669 E1.69518 F2400.00000
G1 X106.07712 Y129.56134 Z100.54635 E1.70775 F2400.00000
G1 X105.19498 Y181.68212 Z100.56616 E1.72023 F2400.00000
G1 X87.00687 Y181.37398 Z100.57307 E0.60029 F2400.00000
G1 X87.88902 Y129.25386 Z100.59288 E1.72021 F2400.00000
G1 X106.02174 Y129.56045 Z100.59977 E0.59847 F2400.00000
G1 X106.07712 Y129.56134 Z100.59979 E0.00183 F2400.00000
G1 X106.46300 Y129.18800 Z100.60000 E0.01772 F2400.00000
G1 X106.36100 Y129.18600 Z100.60000 E0.00330 F2400.00000
; Layers: 879
G0 X106.36100 Y129.18600 Z100.60000 F2400.00000
G1 X105.46600 Y182.06599 Z100.62007 E1.74529 F2400.00000
G1 X86.51500 Y181.74500 Z100.62726 E0.62547 F2400.00000
G1 X87.41000 Y128.86600 Z100.64733 E1.74526 F2400.00000
G1 X106.04600 Y129.18100 Z100.65440 E0.61508 F2400.00000
G1 X106.36100 Y129.18600 Z100.65452 E0.01040 F2400.00000
G1 X104.71996 Y181.29425 Z100.67430 E1.72042 F2400.00000
G1 X87.28674 Y180.99896 Z100.68092 E0.57538 F2400.00000
G1 X88.15605 Y129.63772 Z100.70041 E1.69516 F2400.00000
G1 X105.58926 Y129.93239 Z100.70702 E0.57538 F2400.00000
G1 X104.71996 Y181.29425 Z100.72651 E1.69518 F2400.00000
G1 X105.09298 Y181.68012 Z100.72672 E0.01771 F2400.00000
G1 X86.90087 Y181.37198 Z100.73362 E0.60043 F2400.00000
G1 X87.78303 Y129.25186 Z100.75340 E1.72021 F2400.00000
G1 X105.97513 Y129.55936 Z100.76030 E0.60043 F2400.00000
G1 X105.09298 Y181.68012 Z100.78008 E1.72023 F2400.00000
G1 X106.36100 Y129.18600 Z100.80000 E1.73281 F2400.00000
G1 X106.25900 Y129.18500 Z100.80000 E0.00330 F2400.00000
; Layers: 880
G0 X106.25900 Y129.18500 Z100.80000 F2400.00000
G1 X105.36400 Y182.06400 Z100.82007 E1.74526 F2400.00000
G1 X86.40900 Y181.74400 Z100.82726 E0.62560 F2400.00000
G1 X87.30400 Y128.86400 Z100.84732 E1.74529 F2400.00000
G1 X106.06500 Y129.18100 Z100.85444 E0.61920 F2400.00000
G1 X106.25900 Y129.18500 Z100.85452 E0.00640 F2400.00000
G1 X104.61795 Y181.29229 Z100.87430 E1.72039 F2400.00000
G1 X87.18073 Y180.99792 Z100.88091 E0.57551 F2400.00000
G1 X88.05005 Y129.63571 Z100.90040 E1.69520 F2400.00000
G1 X105.48728 Y129.93035 Z100.90702 E0.57551 F2400.00000
G1 X104.61795 Y181.29229 Z100.92651 E1.69519 F2400.00000
G1 X104.99097 Y181.67814 Z100.92671 E0.01771 F2400.00000
G1 X86.79486 Y181.37096 Z100.93362 E0.60056 F2400.00000
G1 X87.67702 Y129.24986 Z100.95340 E1.72024 F2400.00000
G1 X105.87315 Y129.55731 Z100.96030 E0.60056 F2400.00000
G1 X104.99097 Y181.67814 Z100.98008 E1.72023 F2400.00000
G1 X106.25900 Y129.18500 Z101.00000 E1.73278 F2400.00000
G1 X106.15700 Y129.18300 Z101.00000 E0.00330 F2400.00000
; Layers: 881
G0 X106.15700 Y129.18300 Z101.00000 F2400.00000
G1 X105.26200 Y182.06300 Z101.02006 E1.74529 F2400.00000
G1 X86.30400 Y181.74200 Z101.02726 E0.62570 F2400.00000
G1 X87.19800 Y128.86200 Z101.04732 E1.74529 F2400.00000
G1 X106.08400 Y129.18201 Z101.05449 E0.62333 F2400.00000
G1 X106.15700 Y129.18300 Z101.05451 E0.00241 F2400.00000
G1 X104.51595 Y181.29126 Z101.07429 E1.72043 F2400.00000
G1 X87.07572 Y180.99596 Z101.08091 E0.57561 F2400.00000
G1 X87.94406 Y129.63375 Z101.10040 E1.69520 F2400.00000
G1 X105.38526 Y129.92928 Z101.10702 E0.57564 F2400.00000
G1 X104.51595 Y181.29126 Z101.12651 E1.69519 F2400.00000
G1 X104.88898 Y181.67713 Z101.12671 E0.01771 F2400.00000
G1 X86.68986 Y181.36898 Z101.13362 E0.60066 F2400.00000
G1 X87.57103 Y129.24787 Z101.15339 E1.72024 F2400.00000
G1 X105.77113 Y129.55626 Z101.16030 E0.60069 F2400.00000
G1 X104.88898 Y181.67713 Z101.18008 E1.72024 F2400.00000
G1 X106.15700 Y129.18300 Z101.20000 E1.73281 F2400.00000
G1 X106.05500 Y129.18100 Z101.20000 E0.00330 F2400.00000
; Layers: 882
G0 X106.05500 Y129.18100 Z101.20000 F2400.00000
G1 X105.16000 Y182.06100 Z101.22494 E1.74529 F2400.00000
G1 X86.19800 Y181.74001 Z101.23388 E0.62584 F2400.00000
G1 X87.09300 Y128.86000 Z101.25882 E1.74529 F2400.00000
G1 X106.05500 Y129.18100 Z101.26776 E0.62584 F2400.00000
G1 X105.28326 Y129.92704 Z101.26827 E0.03542 F2400.00000
G1 X104.41396 Y181.28927 Z101.29249 E1.69520 F2400.00000
G1 X86.96973 Y180.99396 Z101.30072 E0.57574 F2400.00000
G1 X87.83905 Y129.63174 Z101.32494 E1.69520 F2400.00000
G1 X105.28326 Y129.92704 Z101.33317 E0.57574 F2400.00000
G1 X105.66913 Y129.55402 Z101.33342 E0.01771 F2400.00000
G1 X104.78698 Y181.67514 Z101.35800 E1.72024 F2400.00000
G1 X86.58387 Y181.36698 Z101.36658 E0.60079 F2400.00000
G1 X87.46603 Y129.24587 Z101.39116 E1.72024 F2400.00000
G1 X105.66913 Y129.55402 Z101.39975 E0.60079 F2400.00000
G1 X106.05500 Y129.18100 Z101.40000 E0.01771 F2400.00000
G1 X105.95300 Y129.17999 Z101.40000 E0.00330 F2400.00000
; Layers: 883
G0 X105.95300 Y129.17999 Z101.40000 F2400.00000
G1 X105.05800 Y182.05901 Z101.42493 E1.74526 F2400.00000
G1 X86.09200 Y181.73801 Z101.43388 E0.62597 F2400.00000
G1 X86.98700 Y128.85899 Z101.45882 E1.74526 F2400.00000
G1 X105.95300 Y129.17999 Z101.46776 E0.62597 F2400.00000
G1 X105.18127 Y129.92604 Z101.46827 E0.03542 F2400.00000
G1 X104.31195 Y181.28727 Z101.49249 E1.69516 F2400.00000
G1 X86.86374 Y180.99196 Z101.50071 E0.57587 F2400.00000
G1 X87.73305 Y129.63073 Z101.52493 E1.69516 F2400.00000
G1 X105.18127 Y129.92604 Z101.53316 E0.57587 F2400.00000
G1 X105.56713 Y129.55302 Z101.53342 E0.01771 F2400.00000
G1 X104.68498 Y181.67314 Z101.55799 E1.72021 F2400.00000
G1 X86.47787 Y181.36498 Z101.56658 E0.60092 F2400.00000
G1 X87.36002 Y129.24486 Z101.59116 E1.72021 F2400.00000
G1 X105.56713 Y129.55302 Z101.59975 E0.60092 F2400.00000
G1 X105.95300 Y129.17999 Z101.60000 E0.01771 F2400.00000
; --- Helical -> LbL Transition Wedge (extrude 1 -> 0) ---
G1 X105.05800 Y182.05901 Z101.60000 E1.52765 F2400.00000
G1 X86.09200 Y181.73801 Z101.60000 E0.51993 F2400.00000
G1 X86.98700 Y128.85899 Z101.60000 E1.23200 F2400.00000
G1 X105.95300 Y129.17999 Z101.60000 E0.41389 F2400.00000
G1 X105.18127 Y129.92604 Z101.60000 E0.02333 F2400.00000
G1 X104.31195 Y181.28727 Z101.60000 E0.91126 F2400.00000
G1 X86.86374 Y180.99196 Z101.60000 E0.28588 F2400.00000
G1 X87.73305 Y129.63073 Z101.60000 E0.63622 F2400.00000
G1 X105.18127 Y129.92604 Z101.60000 E0.19244 F2400.00000
G1 X105.56713 Y129.55302 Z101.60000 E0.00590 F2400.00000
G1 X104.68498 Y181.67314 Z101.60000 E0.36128 F2400.00000
G1 X86.47787 Y181.36498 Z101.60000 E0.10041 F2400.00000
G1 X87.36002 Y129.24486 Z101.60000 E0.07603 F2400.00000
G1 X105.56713 Y129.55302 Z101.60000 E0.00076 F2400.00000
G0 X105.95300 Y129.17999 Z101.60000 F2400.00000
G1 X105.90715 Y131.88905 Z101.40128 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000

M106 S0
M106 P2 S0
M981 S0 P20000 ; close spaghetti detector
; FEATURE: Custom
; MACHINE_END_GCODE_START
; filament end gcode 

;===== date: 20230428 =====================
M400 ; wait for buffer to clear
G92 E0 ; zero the extruder
G1 E-0.8 F1800 ; retract
G1 Z120.0 F900 ; lower z a little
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

    G1 Z185.6 F600
    G1 Z183.6

M400 P100
M17 R ; restore z current

M220 S100  ; Reset feedrate magnitude
M201.2 K1.0 ; Reset acc magnitude
M73.2   R1.0 ;Reset left time magnitude
M1002 set_gcode_claim_speed_level : 0

M17 X0.8 Y0.8 Z0.5 ; lower motor current to 45% power
M73 P100 R0
; EXECUTABLE_BLOCK_END
