; Pipeline: multi-wall with helical, sensitivity of Nb
; Source input: X(GenBambu).gcode
; LayerHeight: 0.200000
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

M73 P0 R330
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
M73 P0 R329
G1 E50 F2400
M400
M104 S220
G92 E0
M73 P1 R325
G1 E50 F2400
M400
M106 P1 S255
G92 E0
G1 E5 F2400
M109 S200 
G92 E0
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
M73 P1 R324
G1 Z10
G1 F30000
G1 X230 Y15
G29.2 S1 
M106 S0 


M1002 judge_flag g29_before_print_flag
M622 J1

    M1002 gcode_claim_action : 1
    G29 A X79.9137 Y95.932 I96.0339 J64.1335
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
G1 X146.959 Y96.943
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X147.394 Y96.472 E.02386
G1 X147.893 Y96.07 E.0239
G1 X148.444 Y95.747 E.02378
G1 X149.288 Y95.435 E.03353
G1 X149.917 Y95.315 E.02384
G1 X150.549 Y95.287 E.02357
G1 X171.346 Y95.648 E.77472
G1 X171.994 Y95.707 E.02422
G1 X172.614 Y95.859 E.02377
G1 X173.45 Y96.23 E.0341
G1 X174.062 Y96.637 E.02737
G1 X174.533 Y97.071 E.02386
G1 X174.936 Y97.571 E.0239
G1 X175.259 Y98.122 E.0238
G1 X175.557 Y98.914 E.0315
G1 X175.691 Y99.596 E.02589
G1 X175.719 Y100.174 E.02155
G1 X174.795 Y153.464 E1.98515
G1 X174.735 Y154.112 E.02422
G1 X174.584 Y154.732 E.02377
G1 X174.213 Y155.568 E.0341
G1 X173.805 Y156.18 E.02737
G1 X173.371 Y156.651 E.02386
G1 X172.872 Y157.054 E.0239
G1 X172.32 Y157.377 E.0238
G1 X171.529 Y157.675 E.0315
G1 X170.847 Y157.809 E.02589
G1 X170.269 Y157.837 E.02155
G1 X149.419 Y157.475 E.7767
G1 X148.771 Y157.416 E.02422
G1 X148.151 Y157.265 E.02377
G1 X147.315 Y156.893 E.0341
G1 X146.703 Y156.486 E.02737
G1 X146.232 Y156.052 E.02386
G1 X145.829 Y155.552 E.0239
G1 X145.506 Y155.001 E.0238
G1 X145.208 Y154.209 E.0315
G1 X145.074 Y153.527 E.02589
G1 X145.046 Y152.949 E.02155
G1 X145.97 Y99.659 E1.98515
G1 X146.029 Y99.012 E.02422
G1 X146.181 Y98.392 E.02377
G1 X146.552 Y97.555 E.0341
G1 X146.926 Y96.993 E.02513
M73 P1 R323
G1 X147.307 Y97.247 F20000
G1 F2400
G1 X147.314 Y97.236 E.00049
G1 X147.715 Y96.8 E.02203
G1 X148.162 Y96.442 E.02138
G1 X148.652 Y96.157 E.02107
G1 X149.401 Y95.88 E.02974
G1 X149.98 Y95.769 E.02198
G1 X150.559 Y95.745 E.0216
G1 X171.316 Y96.105 E.77323
G1 X171.908 Y96.158 E.02213
G1 X172.477 Y96.298 E.02181
G1 X173.239 Y96.639 E.0311
G1 X173.77 Y96.992 E.02375
G1 X174.191 Y97.378 E.02128
G1 X174.552 Y97.824 E.02138
G1 X174.849 Y98.331 E.02189
G1 X175.118 Y99.051 E.02861
G1 X175.234 Y99.642 E.02245
G1 X175.262 Y100.177 E.01995
G1 X174.338 Y153.434 E1.98393
G1 X174.284 Y154.026 E.02213
G1 X174.145 Y154.595 E.02181
G1 X173.804 Y155.357 E.0311
M73 P2 R323
G1 X173.451 Y155.888 E.02375
G1 X173.05 Y156.323 E.02203
G1 X172.602 Y156.682 E.02138
G1 X172.112 Y156.967 E.02114
G1 X171.414 Y157.229 E.02777
G1 X170.781 Y157.354 E.02403
G1 X170.257 Y157.38 E.01955
G1 X149.449 Y157.019 E.77515
G1 X148.857 Y156.965 E.02213
G1 X148.288 Y156.825 E.02181
G1 X147.546 Y156.496 E.03024
G1 X146.995 Y156.132 E.02461
G1 X146.574 Y155.746 E.02128
G1 X146.213 Y155.3 E.02138
G1 X145.916 Y154.792 E.02189
G1 X145.653 Y154.095 E.02777
G1 X145.531 Y153.481 E.02329
G1 X145.503 Y152.946 E.01995
G1 X146.427 Y99.689 E1.98393
G1 X146.481 Y99.097 E.02213
G1 X146.62 Y98.529 E.02181
G1 X146.961 Y97.766 E.0311
G1 X147.273 Y97.297 E.02102
G1 X147.654 Y97.552 F20000
G1 F2400
G1 X147.682 Y97.511 E.00183
G1 X148.036 Y97.129 E.01939
G1 X148.431 Y96.814 E.01881
G1 X148.858 Y96.568 E.01838
G1 X149.513 Y96.326 E.026
G1 X150.043 Y96.224 E.02011
G1 X150.569 Y96.202 E.01962
G1 X171.287 Y96.561 E.77175
G1 X171.822 Y96.61 E.02004
G1 X172.339 Y96.737 E.01983
G1 X173.027 Y97.047 E.0281
G1 X173.478 Y97.347 E.02018
G1 X173.85 Y97.685 E.01871
G1 X174.181 Y98.093 E.01958
G1 X174.439 Y98.539 E.01917
G1 X174.679 Y99.186 E.02572
G1 X174.777 Y99.688 E.01906
G1 X174.804 Y100.18 E.01834
G1 X173.881 Y153.405 E1.98271
G1 X173.833 Y153.94 E.02004
G1 X173.706 Y154.457 E.01983
G1 X173.396 Y155.145 E.0281
G1 X173.083 Y155.612 E.02095
G1 X172.729 Y155.994 E.01939
G1 X172.334 Y156.309 E.01881
G1 X171.904 Y156.557 E.01848
G1 X171.299 Y156.784 E.02409
G1 X170.715 Y156.9 E.02216
G1 X170.245 Y156.922 E.01753
G1 X149.478 Y156.562 E.77361
G1 X148.942 Y156.514 E.02004
G1 X148.425 Y156.386 E.01984
G1 X147.777 Y156.098 E.02642
G1 X147.286 Y155.776 E.02186
G1 X146.915 Y155.438 E.01869
G1 X146.596 Y155.047 E.01881
G1 X146.326 Y154.584 E.01996
G1 X146.098 Y153.979 E.02409
G1 X145.988 Y153.434 E.02069
G1 X145.961 Y152.943 E.01832
G1 X146.883 Y99.719 E1.98271
G1 X146.932 Y99.183 E.02004
G1 X147.059 Y98.666 E.01983
G1 X147.369 Y97.978 E.0281
G1 X147.621 Y97.602 E.01688
G1 X148.001 Y97.858 F20000
G1 F2400
G1 X148.049 Y97.787 E.00319
G1 X148.355 Y97.459 E.01674
G1 X148.697 Y97.188 E.01624
G1 X149.064 Y96.979 E.01571
G1 X149.626 Y96.772 E.02231
G1 X150.106 Y96.679 E.01823
G1 X150.579 Y96.659 E.01763
G1 X171.257 Y97.018 E.77028
G1 X171.736 Y97.061 E.01792
G1 X172.201 Y97.176 E.01783
G1 X172.815 Y97.454 E.0251
G1 X173.188 Y97.702 E.01668
G1 X173.509 Y97.993 E.01612
G1 X173.796 Y98.345 E.01695
G1 X174.028 Y98.745 E.01721
G1 X174.239 Y99.321 E.02286
G1 X174.323 Y99.755 E.01644
G1 X174.346 Y100.184 E.016
G1 X173.425 Y153.375 E1.98147
G1 X173.382 Y153.854 E.01792
G1 X173.267 Y154.319 E.01783
G1 X172.989 Y154.932 E.02508
G1 X172.716 Y155.336 E.01815
G1 X172.409 Y155.665 E.01674
G1 X172.067 Y155.935 E.01624
G1 X171.698 Y156.146 E.01584
G1 X171.184 Y156.339 E.02046
G1 X170.65 Y156.445 E.02028
G1 X170.234 Y156.465 E.0155
G1 X149.508 Y156.105 E.77209
G1 X149.028 Y156.063 E.01793
G1 X148.563 Y155.947 E.01787
G1 X148.007 Y155.7 E.02266
G1 X147.576 Y155.42 E.01914
G1 X147.255 Y155.13 E.0161
G1 X146.98 Y154.794 E.01619
G1 X146.736 Y154.376 E.01801
G1 X146.543 Y153.862 E.02045
G1 X146.444 Y153.386 E.01812
G1 X146.418 Y152.94 E.01665
G1 X147.34 Y99.748 E1.98148
G1 X147.383 Y99.269 E.01792
G1 X147.498 Y98.804 E.01783
G1 X147.776 Y98.191 E.02508
G1 X147.967 Y97.908 E.01273
G1 X148.346 Y98.166 F20000
G1 F2400
G1 X148.415 Y98.065 E.00455
G1 X148.674 Y97.789 E.01409
G1 X148.963 Y97.563 E.01365
G1 X149.268 Y97.391 E.01305
G1 X149.739 Y97.217 E.01868
G1 X150.17 Y97.134 E.01636
G1 X150.589 Y97.117 E.01563
G1 X171.228 Y97.474 E.76883
G1 X171.671 Y97.515 E.01658
G1 X172.062 Y97.615 E.01502
G1 X172.602 Y97.861 E.0221
G1 X172.898 Y98.059 E.01326
G1 X173.169 Y98.301 E.01355
G1 X173.425 Y98.615 E.01508
G1 X173.617 Y98.951 E.01441
G1 X173.8 Y99.455 E.01998
G1 X173.869 Y99.82 E.01384
G1 X173.889 Y100.187 E.01369
G1 X172.968 Y153.346 E1.98025
G1 X172.927 Y153.789 E.01657
G1 X172.828 Y154.18 E.01502
G1 X172.582 Y154.718 E.02204
G1 X172.35 Y155.058 E.01535
G1 X172.091 Y155.334 E.0141
G1 X171.802 Y155.56 E.01366
G1 X171.493 Y155.735 E.01322
G1 X171.047 Y155.9 E.01771
G1 X170.584 Y155.991 E.01758
G1 X170.223 Y156.008 E.01346
G1 X149.537 Y155.649 E.77058
G1 X149.094 Y155.608 E.01658
G1 X148.701 Y155.508 E.01511
G1 X148.236 Y155.302 E.01894
G1 X147.865 Y155.062 E.01644
G1 X147.595 Y154.82 E.01351
G1 X147.363 Y154.541 E.01353
G1 X147.146 Y154.169 E.01604
G1 X146.987 Y153.745 E.01685
G1 X146.901 Y153.336 E.01557
G1 X146.876 Y152.925 E.01533
G1 X147.797 Y99.778 E1.97984
G1 X147.838 Y99.335 E.01657
G1 X147.937 Y98.944 E.01502
G1 X148.183 Y98.405 E.02204
G1 X148.312 Y98.215 E.00856
G1 X148.669 Y98.504 F20000
G1 F2400
G1 X148.878 Y98.247 E.01233
G1 X149.182 Y97.98 E.01507
G1 X149.608 Y97.749 E.01805
G1 X150.093 Y97.611 E.01879
G1 X150.278 Y97.587 E.00696
G1 X171.353 Y97.939 E.78505
G1 X171.724 Y97.996 E.01397
G1 X171.964 Y98.063 E.0093
G1 X172.532 Y98.364 E.02394
G1 X172.63 Y98.435 E.00451
G1 X172.851 Y98.645 E.01134
G1 X173.021 Y98.854 E.01005
G1 X173.119 Y99.012 E.00694
G1 X173.336 Y99.495 E.01971
G1 X173.399 Y99.772 E.01056
G1 X173.434 Y100.162 E.01458
G1 X172.51 Y153.392 E1.98293
G1 X172.446 Y153.842 E.01694
G1 X172.38 Y154.082 E.00926
G1 X172.078 Y154.65 E.02395
G1 X172.007 Y154.748 E.00451
G1 X171.798 Y154.969 E.01133
G1 X171.589 Y155.139 E.01006
G1 X171.43 Y155.237 E.00693
G1 X170.947 Y155.454 E.01971
G1 X170.671 Y155.517 E.01057
G1 X170.281 Y155.551 E.01457
G1 X149.491 Y155.191 E.77448
G1 X149.04 Y155.127 E.01694
G1 X148.801 Y155.061 E.00926
G1 X148.233 Y154.759 E.02395
G1 X148.135 Y154.688 E.00451
G1 X147.914 Y154.478 E.01133
G1 X147.743 Y154.269 E.01006
G1 X147.646 Y154.111 E.00693
G1 X147.429 Y153.628 E.01971
G1 X147.366 Y153.351 E.01057
G1 X147.331 Y152.962 E.01457
G1 X148.255 Y99.733 E1.98286
G1 X148.354 Y99.155 E.02185
G1 X148.393 Y99.031 E.00486
G1 X148.632 Y98.551 E.01995
G1 X148.993 Y98.83 F20000
G1 F2400
G1 X149.178 Y98.592 E.01123
G1 X149.429 Y98.364 E.01264
G1 X149.531 Y98.297 E.00454
G1 X149.82 Y98.153 E.01205
G1 X150.213 Y98.052 E.01511
G1 X150.327 Y98.041 E.00426
G1 X171.274 Y98.39 E.7803
G1 X171.662 Y98.449 E.01461
G1 X171.845 Y98.504 E.00713
G1 X172.315 Y98.766 E.02004
G1 X172.497 Y98.934 E.0092
G1 X172.637 Y99.101 E.00812
G1 X172.704 Y99.202 E.00453
G1 X172.89 Y99.596 E.01622
G1 X172.943 Y99.809 E.00818
G1 X172.977 Y100.146 E.01263
G1 X172.053 Y153.393 E1.98352
G1 X171.993 Y153.78 E.01459
G1 X171.939 Y153.963 E.00712
G1 X171.676 Y154.433 E.02004
G1 X171.509 Y154.614 E.0092
G1 X171.342 Y154.755 E.00812
G1 X171.24 Y154.822 E.00453
G1 X170.847 Y155.008 E.01622
G1 X170.634 Y155.061 E.00818
G1 X170.296 Y155.095 E.01263
G1 X149.49 Y154.734 E.77507
G1 X149.103 Y154.674 E.01459
G1 X148.92 Y154.619 E.00712
G1 X148.45 Y154.357 E.02004
G1 X148.268 Y154.189 E.0092
G1 X148.128 Y154.023 E.00812
G1 X148.061 Y153.921 E.00453
G1 X147.875 Y153.527 E.01622
G1 X147.822 Y153.314 E.00818
G1 X147.788 Y152.977 E.01263
G1 X148.712 Y99.731 E1.98352
G1 X148.804 Y99.23 E.01895
G1 X148.966 Y98.884 E.01426
G1 X149.344 Y99.124 F20000
G1 F2400
G1 X149.547 Y98.862 E.01234
G1 X149.727 Y98.71 E.00878
G1 X150.037 Y98.556 E.01289
G1 X150.312 Y98.498 E.01047
G1 X171.276 Y98.847 E.78093
G1 X171.592 Y98.901 E.01194
G1 X171.709 Y98.94 E.00461
G1 X172.01 Y99.106 E.01281
G1 X172.141 Y99.221 E.00649
G1 X172.292 Y99.401 E.00875
G1 X172.448 Y99.713 E.01299
G1 X172.488 Y99.852 E.0054
G1 X172.52 Y100.131 E.01043
G1 X171.596 Y153.394 E1.98416
G1 X171.542 Y153.71 E.01192
G1 X171.503 Y153.827 E.00461
G1 X171.336 Y154.128 E.01281
G1 X171.221 Y154.259 E.0065
G1 X171.042 Y154.41 E.00875
G1 X170.73 Y154.566 E.01299
G1 X170.59 Y154.606 E.0054
G1 X170.312 Y154.638 E.01043
G1 X149.489 Y154.277 E.77571
G1 X149.173 Y154.222 E.01192
G1 X149.056 Y154.183 E.00461
G1 X148.755 Y154.017 E.01281
G1 X148.624 Y153.902 E.0065
G1 X148.473 Y153.722 E.00875
G1 X148.316 Y153.41 E.01299
G1 X148.277 Y153.271 E.0054
G1 X148.245 Y152.993 E.01043
G1 X149.169 Y99.729 E1.98416
G1 X149.223 Y99.414 E.01192
G1 X149.321 Y99.179 E.00947
G1 X149.731 Y99.375 F20000
G1 F2400
G1 X149.763 Y99.308 E.00277
G1 X149.894 Y99.157 E.00743
G1 X150.009 Y99.069 E.00541
G1 X150.237 Y98.967 E.0093
G1 X150.372 Y98.95 E.00504
G1 X171.279 Y99.304 E.77882
G1 X171.508 Y99.35 E.00873
G1 X171.698 Y99.441 E.00783
G1 X171.848 Y99.572 E.00743
G1 X171.937 Y99.687 E.00541
G1 X172.035 Y99.906 E.00892
G1 X172.063 Y100.114 E.00781
G1 X171.139 Y153.397 E1.98489
G1 X171.093 Y153.626 E.00871
G1 X171.002 Y153.816 E.00783
G1 X170.871 Y153.966 E.00743
G1 X170.755 Y154.054 E.00541
G1 X170.537 Y154.152 E.00892
G1 X170.329 Y154.181 E.00781
G1 X149.486 Y153.819 E.77643
G1 X149.257 Y153.773 E.00871
G1 X149.067 Y153.683 E.00783
G1 X148.917 Y153.551 E.00743
G1 X148.828 Y153.436 E.00541
G1 X148.73 Y153.217 E.00892
G1 X148.702 Y153.01 E.00781
G1 X149.626 Y99.727 E1.98489
G1 X149.672 Y99.497 E.00871
G1 X149.705 Y99.429 E.00282
G1 X150.114 Y99.612 F20000
G1 F2400
G1 X150.162 Y99.528 E.00361
G1 X150.301 Y99.421 E.00652
G1 X150.354 Y99.407 E.00206
G1 X171.283 Y99.761 E.77964
G1 X171.393 Y99.792 E.00426
G1 X171.477 Y99.84 E.00361
G1 X171.584 Y99.979 E.00652
G1 X171.606 Y100.095 E.00442
G1 X170.682 Y153.401 E1.98574
G1 X170.651 Y153.511 E.00426
G1 X170.603 Y153.595 E.00361
G1 X170.464 Y153.702 E.00652
G1 X170.347 Y153.724 E.00442
G1 X149.482 Y153.362 E.77729
G1 X149.371 Y153.332 E.00426
G1 X149.288 Y153.283 E.00361
G1 X149.181 Y153.145 E.00652
G1 X149.159 Y153.028 E.00442
G1 X150.083 Y99.722 E1.98574
G1 X150.098 Y99.67 E.00202
G1 X150.162 Y99.528 E-.05914
G1 X150.301 Y99.421 E-.06648
G1 X150.354 Y99.407 E-.02101
G1 X151.968 Y99.434 E-.61336
G1 E-.04 F2400
G1 X144.336 Y99.367 Z.6 F20000
G1 X113.351 Y99.092 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X112.427 Y152.382 E1.98515
G1 X112.368 Y153.03 E.02422
G1 X112.217 Y153.649 E.02373
G1 X111.798 Y154.569 E.03764
G1 X111.438 Y155.097 E.02381
G1 X111.004 Y155.569 E.0239
G1 X110.504 Y155.972 E.0239
G1 X109.953 Y156.295 E.0238
G1 X109.161 Y156.593 E.0315
G1 X108.479 Y156.727 E.02589
G1 X107.901 Y156.755 E.02155
G1 X84.515 Y156.35 E.87116
G1 X83.868 Y156.29 E.02422
G1 X83.248 Y156.139 E.02377
G1 X82.411 Y155.768 E.0341
G1 X81.799 Y155.36 E.02737
G1 X81.328 Y154.926 E.02386
G1 X80.925 Y154.426 E.0239
G1 X80.602 Y153.875 E.0238
G1 X80.305 Y153.084 E.0315
G1 X80.171 Y152.401 E.02589
G1 X80.142 Y151.823 E.02155
G1 X81.067 Y98.533 E1.98515
G1 X81.126 Y97.886 E.02422
G1 X81.277 Y97.267 E.02373
G1 X81.696 Y96.347 E.03764
G1 X82.055 Y95.818 E.02381
G1 X82.49 Y95.347 E.0239
G1 X82.99 Y94.944 E.0239
G1 X83.541 Y94.621 E.0238
G1 X84.333 Y94.323 E.0315
G1 X85.015 Y94.189 E.02589
G1 X85.593 Y94.161 E.02155
G1 X108.886 Y94.565 E.86771
G1 X109.627 Y94.626 E.02769
G1 X110.246 Y94.777 E.02373
G1 X111.083 Y95.148 E.0341
G1 X111.694 Y95.556 E.02737
G1 X112.165 Y95.99 E.02386
G1 X112.568 Y96.489 E.0239
G1 X112.891 Y97.041 E.0238
G1 X113.189 Y97.832 E.0315
G1 X113.323 Y98.514 E.02589
G1 X113.348 Y99.033 E.01932
G1 X112.891 Y99.054 F20000
G1 F2400
G1 X112.894 Y99.104 E.00185
G1 X111.97 Y152.353 E1.9836
G1 X111.916 Y152.944 E.02213
G1 X111.777 Y153.51 E.02171
G1 X111.391 Y154.353 E.03453
G1 X111.072 Y154.82 E.02105
G1 X110.682 Y155.241 E.02137
G1 X110.235 Y155.6 E.02138
G1 X109.744 Y155.885 E.02114
G1 X109.046 Y156.148 E.02777
G1 X108.413 Y156.273 E.02403
G1 X107.889 Y156.298 E.01955
G1 X84.545 Y155.893 E.86961
G1 X83.953 Y155.839 E.02213
G1 X83.385 Y155.7 E.02181
G1 X82.643 Y155.37 E.03024
G1 X82.092 Y155.006 E.02461
G1 X81.67 Y154.62 E.02128
G1 X81.309 Y154.174 E.02138
G1 X81.012 Y153.667 E.02189
G1 X80.75 Y152.969 E.02777
G1 X80.627 Y152.356 E.02329
G1 X80.6 Y151.821 E.01995
G1 X81.523 Y98.563 E1.98393
G1 X81.577 Y97.972 E.02213
G1 X81.716 Y97.405 E.02171
G1 X82.102 Y96.563 E.03453
G1 X82.421 Y96.096 E.02105
G1 X82.811 Y95.675 E.02137
G1 X83.259 Y95.316 E.02138
G1 X83.749 Y95.03 E.02114
G1 X84.447 Y94.768 E.02777
G1 X85.08 Y94.643 E.02403
G1 X85.605 Y94.618 E.01955
G1 X108.859 Y95.021 E.86626
G1 X109.543 Y95.077 E.02556
G1 X110.109 Y95.216 E.02171
G1 X110.851 Y95.546 E.03024
G1 X111.419 Y95.923 E.02541
G1 X111.837 Y96.311 E.02123
G1 X112.185 Y96.742 E.02062
G1 X112.471 Y97.228 E.02102
G1 X112.744 Y97.947 E.02864
G1 X112.869 Y98.58 E.02403
G1 X112.889 Y98.995 E.01546
G1 X112.432 Y99.018 F20000
G1 F2400
G1 X112.436 Y99.107 E.00331
G1 X111.514 Y152.323 E1.98239
G1 X111.465 Y152.858 E.02003
G1 X111.338 Y153.371 E.01967
G1 X110.985 Y154.137 E.03142
G1 X110.707 Y154.542 E.01828
G1 X110.362 Y154.912 E.01885
G1 X109.967 Y155.227 E.01884
G1 X109.537 Y155.475 E.01848
G1 X108.931 Y155.703 E.02409
G1 X108.348 Y155.818 E.02216
G1 X107.877 Y155.841 E.01753
G1 X84.575 Y155.436 E.86807
G1 X84.039 Y155.388 E.02004
G1 X83.522 Y155.261 E.01984
G1 X82.873 Y154.973 E.02642
G1 X82.383 Y154.65 E.02186
G1 X82.012 Y154.313 E.01869
G1 X81.693 Y153.921 E.01881
G1 X81.422 Y153.459 E.01996
G1 X81.195 Y152.853 E.02409
G1 X81.084 Y152.309 E.02069
G1 X81.057 Y151.818 E.01832
G1 X81.98 Y98.593 E1.98271
G1 X82.028 Y98.057 E.02003
G1 X82.155 Y97.545 E.01967
G1 X82.508 Y96.779 E.03142
G1 X82.786 Y96.374 E.01828
G1 X83.131 Y96.004 E.01885
G1 X83.527 Y95.689 E.01884
G1 X83.957 Y95.441 E.01848
G1 X84.562 Y95.213 E.02409
G1 X85.146 Y95.098 E.02216
G1 X85.616 Y95.075 E.01753
G1 X108.832 Y95.478 E.86482
G1 X109.458 Y95.529 E.02343
G1 X109.972 Y95.655 E.01969
G1 X110.64 Y95.954 E.02725
G1 X111.126 Y96.277 E.02175
G1 X111.495 Y96.617 E.01866
G1 X111.801 Y96.995 E.01814
G1 X112.052 Y97.416 E.01825
G1 X112.299 Y98.062 E.02576
G1 X112.412 Y98.626 E.0214
G1 X112.429 Y98.958 E.0124
G1 X111.972 Y98.983 F20000
G1 F2400
G1 X111.979 Y99.11 E.00473
G1 X111.057 Y152.293 E1.98118
G1 X111.014 Y152.772 E.01791
G1 X110.9 Y153.231 E.01761
G1 X110.58 Y153.92 E.02829
G1 X110.343 Y154.262 E.01551
G1 X110.043 Y154.582 E.01632
G1 X109.7 Y154.853 E.0163
G1 X109.33 Y155.064 E.01584
G1 X108.816 Y155.258 E.02046
G1 X108.282 Y155.364 E.02028
G1 X107.866 Y155.383 E.0155
G1 X84.604 Y154.98 E.86655
G1 X84.125 Y154.937 E.01793
G1 X83.659 Y154.822 E.01787
G1 X83.103 Y154.575 E.02266
G1 X82.673 Y154.294 E.01914
G1 X82.352 Y154.004 E.0161
G1 X82.076 Y153.668 E.01619
G1 X81.832 Y153.251 E.01801
G1 X81.639 Y152.737 E.02045
G1 X81.541 Y152.26 E.01812
G1 X81.515 Y151.814 E.01665
G1 X82.436 Y98.623 E1.98147
G1 X82.479 Y98.144 E.01791
G1 X82.594 Y97.685 E.01761
G1 X82.914 Y96.996 E.02829
G1 X83.151 Y96.654 E.01551
G1 X83.451 Y96.334 E.01632
G1 X83.794 Y96.062 E.0163
G1 X84.163 Y95.852 E.01584
G1 X84.677 Y95.658 E.02046
G1 X85.212 Y95.552 E.02028
G1 X85.627 Y95.533 E.0155
G1 X108.805 Y95.935 E.86339
G1 X109.374 Y95.981 E.02128
G1 X109.834 Y96.094 E.01765
G1 X110.428 Y96.362 E.02426
G1 X110.834 Y96.632 E.01817
G1 X111.153 Y96.924 E.0161
G1 X111.419 Y97.249 E.01566
G1 X111.633 Y97.606 E.01549
G1 X111.854 Y98.179 E.02288
G1 X111.955 Y98.673 E.01877
G1 X111.969 Y98.923 E.00933
G1 X111.512 Y98.95 F20000
G1 F2400
G1 X111.521 Y99.113 E.00611
G1 X110.6 Y152.264 E1.97995
G1 X110.563 Y152.685 E.01577
G1 X110.461 Y153.09 E.01554
G1 X110.175 Y153.702 E.02515
G1 X109.979 Y153.982 E.01272
G1 X109.725 Y154.251 E.0138
G1 X109.434 Y154.479 E.01376
G1 X109.125 Y154.653 E.01322
G1 X108.679 Y154.819 E.01771
G1 X108.216 Y154.909 E.01758
G1 X107.855 Y154.926 E.01346
G1 X84.634 Y154.523 E.86504
G1 X84.19 Y154.482 E.01658
G1 X83.797 Y154.383 E.01511
G1 X83.332 Y154.176 E.01894
G1 X82.961 Y153.937 E.01644
G1 X82.691 Y153.695 E.01351
G1 X82.459 Y153.415 E.01353
G1 X82.243 Y153.043 E.01604
G1 X82.083 Y152.619 E.01685
G1 X81.997 Y152.21 E.01557
G1 X81.972 Y151.8 E.01533
G1 X82.893 Y98.652 E1.97984
G1 X82.931 Y98.23 E.01577
G1 X83.032 Y97.826 E.01554
G1 X83.318 Y97.214 E.02515
G1 X83.514 Y96.934 E.01272
G1 X83.769 Y96.665 E.0138
G1 X84.059 Y96.437 E.01376
G1 X84.368 Y96.263 E.01322
G1 X84.814 Y96.097 E.01771
G1 X85.277 Y96.007 E.01758
G1 X85.639 Y95.99 E.01346
G1 X108.778 Y96.391 E.86198
G1 X109.289 Y96.433 E.01912
G1 X109.696 Y96.533 E.01559
G1 X110.215 Y96.77 E.02127
M73 P2 R322
G1 X110.543 Y96.988 E.01466
G1 X110.813 Y97.232 E.01356
G1 X111.038 Y97.505 E.01317
G1 X111.214 Y97.797 E.01272
G1 X111.41 Y98.298 E.02001
G1 X111.498 Y98.721 E.01613
G1 X111.508 Y98.89 E.00628
G1 X111.052 Y98.93 F20000
G1 F2400
G1 X111.066 Y99.08 E.00559
G1 X110.142 Y152.31 E1.98293
G1 X110.078 Y152.761 E.01694
G1 X110.012 Y153 E.00926
G1 X109.713 Y153.564 E.02376
G1 X109.48 Y153.839 E.01344
G1 X109.281 Y154.012 E.00981
G1 X108.698 Y154.329 E.02471
G1 X108.298 Y154.435 E.01544
G1 X107.913 Y154.47 E.01438
G1 X84.587 Y154.065 E.86894
G1 X84.137 Y154.001 E.01694
G1 X83.897 Y153.935 E.00926
G1 X83.334 Y153.636 E.02376
G1 X83.058 Y153.403 E.01344
G1 X82.886 Y153.204 E.00981
G1 X82.569 Y152.621 E.02471
G1 X82.462 Y152.22 E.01544
G1 X82.428 Y151.836 E.01438
G1 X83.351 Y98.607 E1.98286
G1 X83.45 Y98.029 E.02185
G1 X83.49 Y97.905 E.00486
G1 X83.73 Y97.423 E.02007
G1 X83.974 Y97.121 E.01444
G1 X84.278 Y96.854 E.01507
G1 X84.704 Y96.623 E.01805
G1 X85.19 Y96.485 E.01879
G1 X85.375 Y96.461 E.00697
G1 X108.905 Y96.851 E.87654
G1 X109.356 Y96.915 E.01697
G1 X109.596 Y96.981 E.00926
G1 X110.159 Y97.28 E.02375
G1 X110.435 Y97.513 E.01345
G1 X110.608 Y97.712 E.00981
G1 X110.925 Y98.295 E.02471
G1 X111.031 Y98.695 E.01544
G1 X111.047 Y98.871 E.00655
G1 X110.594 Y98.915 F20000
G1 F2400
G1 X110.609 Y99.065 E.00559
G1 X109.685 Y152.311 E1.98352
G1 X109.626 Y152.698 E.01459
G1 X109.571 Y152.881 E.00712
G1 X109.309 Y153.351 E.02004
G1 X109.141 Y153.533 E.0092
G1 X108.979 Y153.669 E.00791
G1 X108.576 Y153.888 E.01709
G1 X108.263 Y153.98 E.01212
G1 X107.928 Y154.013 E.01253
G1 X84.586 Y153.608 E.86953
G1 X84.199 Y153.548 E.01459
G1 X84.016 Y153.494 E.00712
G1 X83.546 Y153.231 E.02004
G1 X83.365 Y153.064 E.0092
G1 X83.228 Y152.901 E.00791
G1 X83.009 Y152.498 E.01709
G1 X82.918 Y152.186 E.01212
G1 X82.885 Y151.851 E.01253
G1 X83.808 Y98.605 E1.98352
G1 X83.901 Y98.105 E.01895
G1 X84.084 Y97.711 E.01617
G1 X84.274 Y97.466 E.01155
G1 X84.525 Y97.238 E.01264
G1 X84.627 Y97.171 E.00454
G1 X84.917 Y97.027 E.01205
G1 X85.31 Y96.926 E.01511
G1 X85.424 Y96.915 E.00426
G1 X108.906 Y97.308 E.87476
G1 X109.294 Y97.368 E.01461
G1 X109.477 Y97.422 E.00713
G1 X109.947 Y97.685 E.02004
G1 X110.129 Y97.852 E.0092
G1 X110.265 Y98.015 E.00791
G1 X110.484 Y98.418 E.01708
G1 X110.576 Y98.73 E.01212
G1 X110.588 Y98.856 E.00471
G1 X110.136 Y98.907 F20000
G1 F2400
G1 X110.152 Y99.049 E.00532
G1 X109.228 Y152.312 E1.98416
G1 X109.174 Y152.628 E.01192
G1 X109.135 Y152.745 E.00461
G1 X108.968 Y153.046 E.01281
G1 X108.854 Y153.177 E.0065
G1 X108.674 Y153.328 E.00875
G1 X108.362 Y153.485 E.01299
G1 X108.223 Y153.524 E.0054
G1 X107.944 Y153.556 E.01043
G1 X84.585 Y153.151 E.87017
G1 X84.27 Y153.097 E.01192
G1 X84.152 Y153.058 E.00461
G1 X83.851 Y152.891 E.01281
G1 X83.72 Y152.776 E.0065
G1 X83.569 Y152.597 E.00875
G1 X83.413 Y152.285 E.01299
G1 X83.373 Y152.145 E.0054
G1 X83.342 Y151.867 E.01043
G1 X84.265 Y98.603 E1.98416
G1 X84.319 Y98.288 E.01192
G1 X84.441 Y97.998 E.01171
G1 X84.643 Y97.736 E.01234
G1 X84.824 Y97.584 E.00878
G1 X85.133 Y97.43 E.01289
G1 X85.408 Y97.372 E.01047
G1 X108.908 Y97.765 E.8754
G1 X109.224 Y97.819 E.01193
G1 X109.341 Y97.858 E.00461
G1 X109.642 Y98.025 E.01281
G1 X109.773 Y98.14 E.00649
G1 X109.924 Y98.319 E.00875
G1 X110.081 Y98.631 E.01299
G1 X110.12 Y98.771 E.0054
G1 X110.129 Y98.847 E.00288
G1 X109.678 Y98.909 F20000
G1 F2400
G1 X109.695 Y99.032 E.00463
G1 X108.771 Y152.315 E1.98489
G1 X108.725 Y152.544 E.00871
G1 X108.634 Y152.734 E.00783
G1 X108.503 Y152.884 E.00743
G1 X108.388 Y152.973 E.00541
G1 X108.169 Y153.071 E.00892
G1 X107.961 Y153.099 E.00781
G1 X84.583 Y152.694 E.87089
G1 X84.353 Y152.648 E.00871
G1 X84.164 Y152.557 E.00783
G1 X84.013 Y152.425 E.00743
G1 X83.925 Y152.31 E.00541
G1 X83.827 Y152.092 E.00892
G1 X83.798 Y151.884 E.00781
G1 X84.723 Y98.601 E1.98489
G1 X84.769 Y98.372 E.00871
G1 X84.859 Y98.182 E.00783
G1 X84.991 Y98.032 E.00743
G1 X85.106 Y97.943 E.00541
G1 X85.334 Y97.841 E.0093
G1 X85.468 Y97.825 E.00504
G1 X108.911 Y98.222 E.87328
G1 X109.14 Y98.268 E.00872
G1 X109.33 Y98.359 E.00783
G1 X109.48 Y98.49 E.00743
G1 X109.569 Y98.606 E.00541
G1 X109.667 Y98.824 E.00892
G1 X109.67 Y98.849 E.00095
G1 X109.223 Y98.934 F20000
G1 F2400
G1 X109.238 Y99.014 E.00301
G1 X108.314 Y152.32 E1.98574
G1 X108.283 Y152.43 E.00426
G1 X108.235 Y152.514 E.00361
G1 X108.096 Y152.62 E.00652
G1 X107.98 Y152.642 E.00442
G1 X84.578 Y152.236 E.87175
G1 X84.468 Y152.206 E.00426
G1 X84.384 Y152.158 E.00361
G1 X84.277 Y152.019 E.00652
G1 X84.255 Y151.902 E.00442
G1 X85.18 Y98.596 E1.98574
G1 X85.21 Y98.486 E.00426
G1 X85.259 Y98.402 E.00361
G1 X85.397 Y98.296 E.00652
G1 X85.451 Y98.281 E.00206
G1 X108.916 Y98.679 E.8741
G1 X109.026 Y98.71 E.00426
G1 X109.11 Y98.758 E.00361
G1 X109.203 Y98.879 E.00569
G1 X109.238 Y99.014 E-.05275
G1 X109.206 Y100.875 E-.70725
G1 E-.04 F2400
G1 X116.838 Y100.825 Z.6 F20000
G1 X151.254 Y100.6 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X170.406 Y100.932 E.71344
G1 X169.511 Y152.524 E1.9219
G1 X150.359 Y152.192 E.71344
G1 X151.253 Y100.66 E1.91966
G1 X150.805 Y100.135 F20000
G1 F2400
G1 X150.954 Y100.137 E.00556
G1 X170.871 Y100.483 E.74194
G1 X169.96 Y152.989 E1.95594
G1 X149.894 Y152.641 E.74749
G1 X150.804 Y100.195 E1.95371
G1 X150.954 Y100.137 E-.06111
G1 X152.793 Y100.169 E-.69889
G1 E-.04 F2400
G1 X160.413 Y100.597 Z.6 F20000
G1 X169.277 Y101.095 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X170.002 Y101.82 E.03831
G1 X169.991 Y102.457 E.02381
G1 X168.826 Y101.293 E.06152
G1 X168.167 Y101.281 E.02465
G1 X169.98 Y103.095 E.0958
G1 X169.969 Y103.732 E.02381
G1 X167.507 Y101.27 E.13007
G1 X166.847 Y101.258 E.02465
G1 X169.958 Y104.369 E.16434
G1 X169.947 Y105.006 E.02381
G1 X166.187 Y101.247 E.19861
G1 X165.528 Y101.236 E.02465
G1 X169.936 Y105.644 E.23288
G1 X169.925 Y106.281 E.02381
G1 X164.868 Y101.224 E.26715
G1 X164.208 Y101.213 E.02465
G1 X169.914 Y106.918 E.30142
G1 X169.902 Y107.555 E.02381
G1 X163.548 Y101.201 E.33569
G1 X162.888 Y101.19 E.02465
G1 X169.891 Y108.193 E.36996
G1 X169.88 Y108.83 E.02381
G1 X162.229 Y101.178 E.40423
G1 X161.569 Y101.167 E.02465
G1 X169.869 Y109.467 E.4385
G1 X169.858 Y110.105 E.02381
G1 X160.909 Y101.155 E.47278
G1 X160.249 Y101.144 E.02465
G1 X169.847 Y110.742 E.50705
G1 X169.836 Y111.379 E.02381
G1 X159.59 Y101.133 E.54132
G1 X158.93 Y101.121 E.02465
G1 X169.825 Y112.016 E.57559
G1 X169.814 Y112.654 E.02381
G1 X158.27 Y101.11 E.60986
G1 X157.61 Y101.098 E.02465
G1 X169.803 Y113.291 E.64413
G1 X169.792 Y113.928 E.02381
G1 X156.951 Y101.087 E.6784
G1 X156.291 Y101.075 E.02465
G1 X169.781 Y114.565 E.71267
G1 X169.77 Y115.203 E.02381
G1 X155.631 Y101.064 E.74694
G1 X154.971 Y101.053 E.02465
G1 X169.759 Y115.84 E.78122
G1 X169.748 Y116.477 E.02381
G1 X154.312 Y101.041 E.81549
G1 X153.652 Y101.03 E.02465
G1 X169.737 Y117.114 E.84976
G1 X169.726 Y117.752 E.02381
G1 X152.992 Y101.018 E.88403
G1 X152.332 Y101.007 E.02465
G1 X169.715 Y118.389 E.9183
G1 X169.704 Y119.026 E.02381
G1 X151.673 Y100.995 E.95257
G1 X151.636 Y100.995 E.00138
G1 X151.625 Y101.596 E.02247
G1 X169.692 Y119.664 E.95449
G1 X169.681 Y120.301 E.02381
G1 X151.614 Y102.233 E.95449
G1 X151.603 Y102.871 E.02381
G1 X169.67 Y120.938 E.95449
G1 X169.659 Y121.575 E.02381
G1 X151.592 Y103.508 E.95449
G1 X151.581 Y104.145 E.02381
G1 X169.648 Y122.213 E.95449
G1 X169.637 Y122.85 E.02381
G1 X151.57 Y104.782 E.95449
G1 X151.559 Y105.42 E.02381
G1 X169.626 Y123.487 E.95449
G1 X169.615 Y124.124 E.02381
G1 X151.548 Y106.057 E.95449
G1 X151.537 Y106.694 E.02381
G1 X169.604 Y124.762 E.95449
G1 X169.593 Y125.399 E.02381
G1 X151.526 Y107.332 E.95449
G1 X151.515 Y107.969 E.02381
G1 X169.582 Y126.036 E.95449
G1 X169.571 Y126.673 E.02381
G1 X151.503 Y108.606 E.95449
G1 X151.492 Y109.243 E.02381
G1 X169.56 Y127.311 E.95449
G1 X169.549 Y127.948 E.02381
G1 X151.481 Y109.881 E.95449
G1 X151.47 Y110.518 E.02381
G1 X169.538 Y128.585 E.95449
G1 X169.527 Y129.223 E.02381
G1 X151.459 Y111.155 E.95449
G1 X151.448 Y111.792 E.02381
G1 X169.516 Y129.86 E.95449
G1 X169.505 Y130.497 E.02381
G1 X151.437 Y112.43 E.95449
G1 X151.426 Y113.067 E.02381
G1 X169.494 Y131.134 E.95449
G1 X169.482 Y131.772 E.02381
G1 X151.415 Y113.704 E.95449
G1 X151.404 Y114.341 E.02381
G1 X169.471 Y132.409 E.95449
G1 X169.46 Y133.046 E.02381
G1 X151.393 Y114.979 E.95449
G1 X151.382 Y115.616 E.02381
G1 X169.449 Y133.683 E.95449
G1 X169.438 Y134.321 E.02381
G1 X151.371 Y116.253 E.95449
G1 X151.36 Y116.891 E.02381
G1 X169.427 Y134.958 E.95449
G1 X169.416 Y135.595 E.02381
G1 X151.349 Y117.528 E.95449
G1 X151.338 Y118.165 E.02381
G1 X169.405 Y136.232 E.95449
G1 X169.394 Y136.87 E.02381
G1 X151.327 Y118.802 E.95449
G1 X151.316 Y119.44 E.02381
G1 X169.383 Y137.507 E.95449
G1 X169.372 Y138.144 E.02381
G1 X151.305 Y120.077 E.95449
G1 X151.293 Y120.714 E.02381
G1 X169.361 Y138.781 E.95449
G1 X169.35 Y139.419 E.02381
G1 X151.282 Y121.351 E.95449
G1 X151.271 Y121.989 E.02381
G1 X169.339 Y140.056 E.95449
G1 X169.328 Y140.693 E.02381
G1 X151.26 Y122.626 E.95449
G1 X151.249 Y123.263 E.02381
G1 X169.317 Y141.331 E.95449
G1 X169.306 Y141.968 E.02381
G1 X151.238 Y123.9 E.95449
G1 X151.227 Y124.538 E.02381
G1 X169.295 Y142.605 E.95449
G1 X169.283 Y143.242 E.02381
G1 X151.216 Y125.175 E.95449
G1 X151.205 Y125.812 E.02381
G1 X169.272 Y143.88 E.95449
G1 X169.261 Y144.517 E.02381
G1 X151.194 Y126.449 E.95449
G1 X151.183 Y127.087 E.02381
G1 X169.25 Y145.154 E.95449
G1 X169.239 Y145.791 E.02381
G1 X151.172 Y127.724 E.95449
G1 X151.161 Y128.361 E.02381
G1 X169.228 Y146.429 E.95449
G1 X169.217 Y147.066 E.02381
G1 X151.15 Y128.999 E.95449
G1 X151.139 Y129.636 E.02381
G1 X169.206 Y147.703 E.95449
G1 X169.195 Y148.34 E.02381
G1 X151.128 Y130.273 E.95449
G1 X151.117 Y130.91 E.02381
G1 X169.184 Y148.978 E.95449
G1 X169.173 Y149.615 E.02381
G1 X151.106 Y131.548 E.95449
G1 X151.095 Y132.185 E.02381
G1 X169.162 Y150.252 E.95449
G1 X169.151 Y150.89 E.02381
G1 X151.083 Y132.822 E.95449
G1 X151.072 Y133.459 E.02381
G1 X169.14 Y151.527 E.95449
G1 X169.129 Y152.129 E.02249
G1 X169.093 Y152.128 E.00137
M73 P2 R321
G1 X151.061 Y134.097 E.95259
G1 X151.05 Y134.734 E.02381
G1 X168.433 Y152.117 E.91832
G1 X167.773 Y152.105 E.02465
G1 X151.039 Y135.371 E.88405
G1 X151.028 Y136.008 E.02381
G1 X167.113 Y152.094 E.84978
G1 X166.454 Y152.082 E.02465
G1 X151.017 Y136.646 E.81551
G1 X151.006 Y137.283 E.02381
G1 X165.794 Y152.071 E.78124
G1 X165.134 Y152.059 E.02465
G1 X150.995 Y137.92 E.74696
G1 X150.984 Y138.558 E.02381
G1 X164.474 Y152.048 E.71269
G1 X163.815 Y152.036 E.02465
G1 X150.973 Y139.195 E.67842
G1 X150.962 Y139.832 E.02381
G1 X163.155 Y152.025 E.64415
G1 X162.495 Y152.014 E.02465
G1 X150.951 Y140.469 E.60988
G1 X150.94 Y141.107 E.02381
G1 X161.835 Y152.002 E.57561
G1 X161.176 Y151.991 E.02465
G1 X150.929 Y141.744 E.54134
G1 X150.918 Y142.381 E.02381
G1 X160.516 Y151.979 E.50707
G1 X159.856 Y151.968 E.02465
G1 X150.907 Y143.018 E.4728
G1 X150.896 Y143.656 E.02381
G1 X159.196 Y151.956 E.43853
G1 X158.537 Y151.945 E.02465
G1 X150.885 Y144.293 E.40425
G1 X150.873 Y144.93 E.02381
G1 X157.877 Y151.933 E.36998
G1 X157.217 Y151.922 E.02465
G1 X150.862 Y145.567 E.33571
G1 X150.851 Y146.205 E.02381
G1 X156.557 Y151.911 E.30144
G1 X155.898 Y151.899 E.02465
G1 X150.84 Y146.842 E.26717
G1 X150.829 Y147.479 E.02381
G1 X155.238 Y151.888 E.2329
G1 X154.578 Y151.876 E.02465
G1 X150.818 Y148.116 E.19863
G1 X150.807 Y148.754 E.02381
G1 X153.918 Y151.865 E.16436
G1 X153.258 Y151.853 E.02465
G1 X150.796 Y149.391 E.13009
G1 X150.785 Y150.028 E.02381
G1 X152.599 Y151.842 E.09582
G1 X151.939 Y151.831 E.02465
G1 X150.774 Y150.666 E.06154
G1 X150.763 Y151.303 E.02381
G1 X151.489 Y152.028 E.03833
G1 X150.763 Y151.303 E-.38993
G1 X150.774 Y150.666 E-.2422
G1 X151.012 Y150.903 E-.12787
G1 E-.04 F2400
G1 X146.097 Y145.064 Z.6 F20000
G1 X108.038 Y99.85 Z.6
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X107.143 Y151.442 E1.9219
G1 X85.456 Y151.066 E.8079
G1 X86.35 Y99.474 E1.9219
G1 X107.978 Y99.849 E.80567
G1 X108.503 Y99.401 F20000
G1 F2400
G1 X107.592 Y151.907 E1.95594
G1 X84.991 Y151.515 E.84195
G1 X85.901 Y99.009 E1.95594
G1 X85.997 Y99.011 E.00358
G1 X108.443 Y99.4 E.83614
G1 X108.411 Y101.4 E-.76
G1 E-.04 F2400
G1 X106.91 Y100.013 Z.6 F20000
G1 Z.2
G1 E.8 F2400
G1 F2400
G1 X107.634 Y100.737 E.03819
G1 X107.623 Y101.373 E.02374
G1 X106.461 Y100.211 E.06132
G1 X105.802 Y100.2 E.02458
G1 X107.612 Y102.01 E.09549
G1 X107.601 Y102.646 E.02374
G1 X105.143 Y100.188 E.12967
G1 X104.484 Y100.177 E.02458
G1 X107.59 Y103.283 E.16384
G1 X107.579 Y103.919 E.02374
G1 X103.825 Y100.165 E.19802
G1 X103.167 Y100.154 E.02458
G1 X107.568 Y104.555 E.2322
G1 X107.557 Y105.192 E.02374
G1 X102.508 Y100.143 E.26637
G1 X101.849 Y100.131 E.02458
G1 X107.546 Y105.828 E.30055
G1 X107.535 Y106.464 E.02374
G1 X101.19 Y100.12 E.33472
G1 X100.531 Y100.108 E.02458
G1 X107.524 Y107.101 E.3689
G1 X107.513 Y107.737 E.02374
G1 X99.872 Y100.097 E.40307
G1 X99.214 Y100.085 E.02458
G1 X107.502 Y108.374 E.43725
G1 X107.491 Y109.01 E.02374
G1 X98.555 Y100.074 E.47142
G1 X97.896 Y100.063 E.02458
G1 X107.48 Y109.646 E.5056
G1 X107.469 Y110.283 E.02374
G1 X97.237 Y100.051 E.53977
G1 X96.578 Y100.04 E.02458
G1 X107.458 Y110.919 E.57395
G1 X107.447 Y111.555 E.02374
G1 X95.919 Y100.028 E.60813
G1 X95.261 Y100.017 E.02458
G1 X107.435 Y112.192 E.6423
G1 X107.424 Y112.828 E.02374
G1 X94.602 Y100.005 E.67648
G1 X93.943 Y99.994 E.02458
G1 X107.413 Y113.465 E.71065
G1 X107.402 Y114.101 E.02374
G1 X93.284 Y99.983 E.74483
G1 X92.625 Y99.971 E.02458
G1 X107.391 Y114.737 E.779
G1 X107.38 Y115.374 E.02374
G1 X91.966 Y99.96 E.81318
G1 X91.307 Y99.948 E.02458
G1 X107.369 Y116.01 E.84735
G1 X107.358 Y116.646 E.02374
G1 X90.649 Y99.937 E.88153
G1 X89.99 Y99.925 E.02458
G1 X107.347 Y117.283 E.9157
G1 X107.336 Y117.919 E.02374
G1 X89.331 Y99.914 E.94988
G1 X88.672 Y99.903 E.02458
G1 X107.325 Y118.556 E.98405
G1 X107.314 Y119.192 E.02374
G1 X88.013 Y99.891 E1.01823
G1 X87.354 Y99.88 E.02458
G1 X107.303 Y119.828 E1.05241
G1 X107.292 Y120.465 E.02374
G1 X86.731 Y99.904 E1.08469
G1 X86.72 Y100.54 E.02374
G1 X107.281 Y121.101 E1.08469
G1 X107.27 Y121.737 E.02374
G1 X86.709 Y101.177 E1.08469
G1 X86.698 Y101.813 E.02374
G1 X107.259 Y122.374 E1.08469
G1 X107.248 Y123.01 E.02374
G1 X86.687 Y102.45 E1.08469
G1 X86.676 Y103.086 E.02374
G1 X107.237 Y123.647 E1.08469
G1 X107.226 Y124.283 E.02374
G1 X86.665 Y103.722 E1.08469
G1 X86.654 Y104.359 E.02374
G1 X107.215 Y124.919 E1.08469
G1 X107.204 Y125.556 E.02374
G1 X86.643 Y104.995 E1.08469
G1 X86.632 Y105.631 E.02374
G1 X107.193 Y126.192 E1.08469
G1 X107.182 Y126.828 E.02374
G1 X86.621 Y106.268 E1.08469
G1 X86.61 Y106.904 E.02374
G1 X107.171 Y127.465 E1.08469
G1 X107.16 Y128.101 E.02374
G1 X86.599 Y107.541 E1.08469
G1 X86.588 Y108.177 E.02374
G1 X107.148 Y128.738 E1.08469
G1 X107.137 Y129.374 E.02374
G1 X86.577 Y108.813 E1.08469
G1 X86.566 Y109.45 E.02374
G1 X107.126 Y130.01 E1.08469
G1 X107.115 Y130.647 E.02374
G1 X86.555 Y110.086 E1.08469
G1 X86.544 Y110.722 E.02374
G1 X107.104 Y131.283 E1.08469
G1 X107.093 Y131.919 E.02374
G1 X86.533 Y111.359 E1.08469
G1 X86.522 Y111.995 E.02374
G1 X107.082 Y132.556 E1.08469
G1 X107.071 Y133.192 E.02374
G1 X86.511 Y112.632 E1.08469
G1 X86.5 Y113.268 E.02374
G1 X107.06 Y133.829 E1.08469
G1 X107.049 Y134.465 E.02374
G1 X86.489 Y113.904 E1.08469
G1 X86.478 Y114.541 E.02374
G1 X107.038 Y135.101 E1.08469
G1 X107.027 Y135.738 E.02374
G1 X86.466 Y115.177 E1.08469
G1 X86.455 Y115.813 E.02374
G1 X107.016 Y136.374 E1.08469
G1 X107.005 Y137.01 E.02374
G1 X86.444 Y116.45 E1.08469
G1 X86.433 Y117.086 E.02374
G1 X106.994 Y137.647 E1.08469
G1 X106.983 Y138.283 E.02374
G1 X86.422 Y117.723 E1.08469
G1 X86.411 Y118.359 E.02374
G1 X106.972 Y138.92 E1.08469
G1 X106.961 Y139.556 E.02374
G1 X86.4 Y118.995 E1.08469
G1 X86.389 Y119.632 E.02374
G1 X106.95 Y140.192 E1.08469
G1 X106.939 Y140.829 E.02374
G1 X86.378 Y120.268 E1.08469
G1 X86.367 Y120.904 E.02374
G1 X106.928 Y141.465 E1.08469
G1 X106.917 Y142.101 E.02374
G1 X86.356 Y121.541 E1.08469
G1 X86.345 Y122.177 E.02374
G1 X106.906 Y142.738 E1.08469
G1 X106.895 Y143.374 E.02374
G1 X86.334 Y122.814 E1.08469
G1 X86.323 Y123.45 E.02374
G1 X106.884 Y144.011 E1.08469
G1 X106.873 Y144.647 E.02374
G1 X86.312 Y124.086 E1.08469
G1 X86.301 Y124.723 E.02374
G1 X106.862 Y145.283 E1.08469
G1 X106.85 Y145.92 E.02374
G1 X86.29 Y125.359 E1.08469
G1 X86.279 Y125.995 E.02374
G1 X106.839 Y146.556 E1.08469
G1 X106.828 Y147.192 E.02374
G1 X86.268 Y126.632 E1.08469
G1 X86.257 Y127.268 E.02374
G1 X106.817 Y147.829 E1.08469
G1 X106.806 Y148.465 E.02374
G1 X86.246 Y127.905 E1.08469
M73 P2 R320
G1 X86.235 Y128.541 E.02374
G1 X106.795 Y149.102 E1.08469
G1 X106.784 Y149.738 E.02374
G1 X86.224 Y129.177 E1.08469
G1 X86.213 Y129.814 E.02374
G1 X106.773 Y150.374 E1.08469
G1 X106.762 Y151.011 E.02374
G1 X86.202 Y130.45 E1.08469
G1 X86.191 Y131.086 E.02374
G1 X106.14 Y151.036 E1.05246
G1 X105.481 Y151.025 E.02458
G1 X86.179 Y131.723 E1.01829
G1 X86.168 Y132.359 E.02374
G1 X104.823 Y151.013 E.98411
G1 X104.164 Y151.002 E.02458
G1 X86.157 Y132.996 E.94994
G1 X86.146 Y133.632 E.02374
G1 X103.505 Y150.99 E.91576
G1 X102.846 Y150.979 E.02458
G1 X86.135 Y134.268 E.88159
G1 X86.124 Y134.905 E.02374
G1 X102.187 Y150.968 E.84741
G1 X101.528 Y150.956 E.02458
G1 X86.113 Y135.541 E.81324
G1 X86.102 Y136.177 E.02374
G1 X100.87 Y150.945 E.77906
G1 X100.211 Y150.933 E.02458
G1 X86.091 Y136.814 E.74489
G1 X86.08 Y137.45 E.02374
G1 X99.552 Y150.922 E.71071
G1 X98.893 Y150.91 E.02458
G1 X86.069 Y138.087 E.67653
G1 X86.058 Y138.723 E.02374
G1 X98.234 Y150.899 E.64236
G1 X97.575 Y150.888 E.02458
G1 X86.047 Y139.359 E.60818
G1 X86.036 Y139.996 E.02374
G1 X96.916 Y150.876 E.57401
G1 X96.258 Y150.865 E.02458
G1 X86.025 Y140.632 E.53983
G1 X86.014 Y141.268 E.02374
G1 X95.599 Y150.853 E.50566
G1 X94.94 Y150.842 E.02458
G1 X86.003 Y141.905 E.47148
G1 X85.992 Y142.541 E.02374
G1 X94.281 Y150.83 E.43731
G1 X93.622 Y150.819 E.02458
G1 X85.981 Y143.178 E.40313
G1 X85.97 Y143.814 E.02374
G1 X92.963 Y150.808 E.36896
G1 X92.305 Y150.796 E.02458
G1 X85.959 Y144.45 E.33478
G1 X85.948 Y145.087 E.02374
G1 X91.646 Y150.785 E.30061
G1 X90.987 Y150.773 E.02458
G1 X85.937 Y145.723 E.26643
M73 P3 R320
G1 X85.926 Y146.359 E.02374
G1 X90.328 Y150.762 E.23225
G1 X89.669 Y150.75 E.02458
G1 X85.915 Y146.996 E.19808
G1 X85.904 Y147.632 E.02374
G1 X89.01 Y150.739 E.1639
G1 X88.352 Y150.728 E.02458
G1 X85.893 Y148.269 E.12973
G1 X85.881 Y148.905 E.02374
G1 X87.693 Y150.716 E.09555
G1 X87.034 Y150.705 E.02458
G1 X85.87 Y149.541 E.06138
G1 X85.859 Y150.178 E.02374
G1 X86.584 Y150.903 E.03825
; CHANGE_LAYER
G1 F2400
G1 X85.859 Y150.178 E-.3896
G1 X85.87 Y149.541 E-.24186
G1 X86.11 Y149.781 E-.12854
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
G1 X150.891 Y100.338
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X170.548 Y100.679 E.65215
G1 X169.644 Y152.781 E1.72858
G1 X149.987 Y152.44 E.65215
G1 X150.89 Y100.398 E1.72659
G1 X150.506 Y99.939 F20000
G1 F2400
G1 X170.947 Y100.294 E.62818
G1 X170.029 Y153.18 E1.62528
G1 X149.588 Y152.825 E.62818
G1 X150.505 Y99.999 E1.62344
G1 X152.505 Y100.028 E-.76
G1 E-.04 F2400
G1 X151.038 Y101.284 Z.8 F20000
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X151.638 Y100.684 E.02616
G1 X152.164 Y100.694 E.01621
G1 X151.201 Y101.656 E.04196
G1 X151.192 Y102.201 E.01678
G1 X152.69 Y100.703 E.0653
G1 X153.216 Y100.712 E.01621
G1 X151.182 Y102.745 E.08863
G1 X151.173 Y103.289 E.01678
G1 X153.741 Y100.721 E.11197
G1 X154.267 Y100.73 E.01621
G1 X151.164 Y103.834 E.1353
G1 X151.154 Y104.378 E.01678
G1 X154.793 Y100.739 E.15864
G1 X155.319 Y100.748 E.01621
G1 X151.145 Y104.923 E.18197
G1 X151.135 Y105.467 E.01678
G1 X155.845 Y100.757 E.20531
G1 X156.371 Y100.766 E.01621
G1 X151.126 Y106.011 E.22864
G1 X151.116 Y106.556 E.01678
G1 X156.897 Y100.776 E.25198
G1 X157.422 Y100.785 E.01621
G1 X151.107 Y107.1 E.27531
G1 X151.097 Y107.645 E.01678
G1 X157.948 Y100.794 E.29865
G1 X158.474 Y100.803 E.01621
G1 X151.088 Y108.189 E.32198
G1 X151.079 Y108.733 E.01678
G1 X159 Y100.812 E.34532
G1 X159.526 Y100.821 E.01621
G1 X151.069 Y109.278 E.36865
G1 X151.06 Y109.822 E.01678
G1 X160.052 Y100.83 E.39199
G1 X160.578 Y100.839 E.01621
G1 X151.05 Y110.367 E.41532
G1 X151.041 Y110.911 E.01678
G1 X161.103 Y100.849 E.43866
G1 X161.629 Y100.858 E.01621
G1 X151.031 Y111.456 E.46199
G1 X151.022 Y112 E.01678
G1 X162.155 Y100.867 E.48533
G1 X162.681 Y100.876 E.01621
G1 X151.012 Y112.544 E.50866
G1 X151.003 Y113.089 E.01678
G1 X163.207 Y100.885 E.532
G1 X163.733 Y100.894 E.01621
G1 X150.994 Y113.633 E.55533
G1 X150.984 Y114.178 E.01678
G1 X164.258 Y100.903 E.57867
G1 X164.784 Y100.912 E.01621
G1 X150.975 Y114.722 E.602
G1 X150.965 Y115.266 E.01678
G1 X165.31 Y100.922 E.62534
G1 X165.836 Y100.931 E.01621
G1 X150.956 Y115.811 E.64867
G1 X150.946 Y116.355 E.01678
G1 X166.362 Y100.94 E.67201
G1 X166.888 Y100.949 E.01621
G1 X150.937 Y116.9 E.69534
G1 X150.927 Y117.444 E.01678
G1 X167.414 Y100.958 E.71868
G1 X167.939 Y100.967 E.01621
G1 X150.918 Y117.988 E.74201
G1 X150.909 Y118.533 E.01678
G1 X168.465 Y100.976 E.76535
G1 X168.991 Y100.985 E.01621
G1 X150.899 Y119.077 E.78868
G1 X150.89 Y119.622 E.01678
G1 X169.517 Y100.994 E.81202
G1 X170.043 Y101.004 E.01621
G1 X150.88 Y120.166 E.83535
G1 X150.871 Y120.711 E.01678
G1 X170.202 Y101.379 E.84272
G1 X170.193 Y101.923 E.01678
G1 X150.861 Y121.255 E.84272
G1 X150.852 Y121.799 E.01678
G1 X170.184 Y102.468 E.84272
G1 X170.174 Y103.012 E.01678
G1 X150.843 Y122.344 E.84272
G1 X150.833 Y122.888 E.01678
G1 X170.165 Y103.557 E.84272
G1 X170.155 Y104.101 E.01678
G1 X150.824 Y123.433 E.84272
G1 X150.814 Y123.977 E.01678
G1 X170.146 Y104.645 E.84272
G1 X170.136 Y105.19 E.01678
G1 X150.805 Y124.521 E.84272
G1 X150.795 Y125.066 E.01678
G1 X170.127 Y105.734 E.84272
G1 X170.117 Y106.279 E.01678
G1 X150.786 Y125.61 E.84272
G1 X150.776 Y126.155 E.01678
G1 X170.108 Y106.823 E.84272
G1 X170.099 Y107.367 E.01678
G1 X150.767 Y126.699 E.84272
G1 X150.758 Y127.243 E.01678
G1 X170.089 Y107.912 E.84272
G1 X170.08 Y108.456 E.01678
G1 X150.748 Y127.788 E.84272
G1 X150.739 Y128.332 E.01678
G1 X170.07 Y109.001 E.84272
G1 X170.061 Y109.545 E.01678
G1 X150.729 Y128.877 E.84272
G1 X150.72 Y129.421 E.01678
G1 X170.051 Y110.09 E.84272
G1 X170.042 Y110.634 E.01678
G1 X150.71 Y129.966 E.84272
G1 X150.701 Y130.51 E.01678
G1 X170.032 Y111.178 E.84272
G1 X170.023 Y111.723 E.01678
G1 X150.691 Y131.054 E.84272
G1 X150.682 Y131.599 E.01678
G1 X170.014 Y112.267 E.84272
G1 X170.004 Y112.812 E.01678
G1 X150.673 Y132.143 E.84272
G1 X150.663 Y132.688 E.01678
G1 X169.995 Y113.356 E.84272
G1 X169.985 Y113.9 E.01678
G1 X150.654 Y133.232 E.84272
G1 X150.644 Y133.776 E.01678
G1 X169.976 Y114.445 E.84272
G1 X169.966 Y114.989 E.01678
G1 X150.635 Y134.321 E.84272
G1 X150.625 Y134.865 E.01678
G1 X169.957 Y115.534 E.84272
G1 X169.947 Y116.078 E.01678
G1 X150.616 Y135.41 E.84272
G1 X150.606 Y135.954 E.01678
G1 X169.938 Y116.622 E.84272
G1 X169.929 Y117.167 E.01678
G1 X150.597 Y136.498 E.84272
G1 X150.588 Y137.043 E.01678
G1 X169.919 Y117.711 E.84272
G1 X169.91 Y118.256 E.01678
G1 X150.578 Y137.587 E.84272
G1 X150.569 Y138.132 E.01678
G1 X169.9 Y118.8 E.84272
M73 P3 R319
G1 X169.891 Y119.345 E.01678
G1 X150.559 Y138.676 E.84272
G1 X150.55 Y139.22 E.01678
G1 X169.881 Y119.889 E.84272
G1 X169.872 Y120.433 E.01678
G1 X150.54 Y139.765 E.84272
G1 X150.531 Y140.309 E.01678
G1 X169.862 Y120.978 E.84272
G1 X169.853 Y121.522 E.01678
G1 X150.521 Y140.854 E.84272
G1 X150.512 Y141.398 E.01678
G1 X169.844 Y122.067 E.84272
G1 X169.834 Y122.611 E.01678
G1 X150.503 Y141.943 E.84272
G1 X150.493 Y142.487 E.01678
G1 X169.825 Y123.155 E.84272
G1 X169.815 Y123.7 E.01678
G1 X150.484 Y143.031 E.84272
G1 X150.474 Y143.576 E.01678
G1 X169.806 Y124.244 E.84272
G1 X169.796 Y124.789 E.01678
G1 X150.465 Y144.12 E.84272
G1 X150.455 Y144.665 E.01678
G1 X169.787 Y125.333 E.84272
G1 X169.777 Y125.877 E.01678
G1 X150.446 Y145.209 E.84272
G1 X150.436 Y145.753 E.01678
G1 X169.768 Y126.422 E.84272
G1 X169.759 Y126.966 E.01678
G1 X150.427 Y146.298 E.84272
G1 X150.418 Y146.842 E.01678
G1 X169.749 Y127.511 E.84272
G1 X169.74 Y128.055 E.01678
G1 X150.408 Y147.387 E.84272
G1 X150.399 Y147.931 E.01678
G1 X169.73 Y128.6 E.84272
G1 X169.721 Y129.144 E.01678
G1 X150.389 Y148.475 E.84272
G1 X150.38 Y149.02 E.01678
G1 X169.711 Y129.688 E.84272
G1 X169.702 Y130.233 E.01678
G1 X150.37 Y149.564 E.84272
G1 X150.361 Y150.109 E.01678
G1 X169.693 Y130.777 E.84272
G1 X169.683 Y131.322 E.01678
G1 X150.351 Y150.653 E.84272
G1 X150.342 Y151.198 E.01678
G1 X169.674 Y131.866 E.84272
G1 X169.664 Y132.41 E.01678
G1 X150.333 Y151.742 E.84272
G1 X150.326 Y152.113 E.01143
G1 X150.494 Y152.116 E.00517
G1 X169.655 Y132.955 E.83529
G1 X169.645 Y133.499 E.01678
G1 X151.02 Y152.125 E.81195
G1 X151.545 Y152.134 E.01621
G1 X169.636 Y134.044 E.78862
G1 X169.626 Y134.588 E.01678
G1 X152.071 Y152.143 E.76528
G1 X152.597 Y152.152 E.01621
G1 X169.617 Y135.132 E.74195
G1 X169.608 Y135.677 E.01678
G1 X153.123 Y152.161 E.71861
G1 X153.649 Y152.17 E.01621
G1 X169.598 Y136.221 E.69528
G1 X169.589 Y136.766 E.01678
G1 X154.175 Y152.18 E.67194
G1 X154.701 Y152.189 E.01621
G1 X169.579 Y137.31 E.64861
G1 X169.57 Y137.854 E.01678
G1 X155.226 Y152.198 E.62527
G1 X155.752 Y152.207 E.01621
G1 X169.56 Y138.399 E.60194
G1 X169.551 Y138.943 E.01678
G1 X156.278 Y152.216 E.5786
G1 X156.804 Y152.225 E.01621
G1 X169.541 Y139.488 E.55527
G1 X169.532 Y140.032 E.01678
G1 X157.33 Y152.234 E.53193
G1 X157.856 Y152.243 E.01621
G1 X169.523 Y140.577 E.5086
G1 X169.513 Y141.121 E.01678
G1 X158.382 Y152.253 E.48526
G1 X158.907 Y152.262 E.01621
G1 X169.504 Y141.665 E.46193
G1 X169.494 Y142.21 E.01678
G1 X159.433 Y152.271 E.43859
G1 X159.959 Y152.28 E.01621
G1 X169.485 Y142.754 E.41526
G1 X169.475 Y143.299 E.01678
G1 X160.485 Y152.289 E.39192
G1 X161.011 Y152.298 E.01621
G1 X169.466 Y143.843 E.36859
G1 X169.456 Y144.387 E.01678
G1 X161.537 Y152.307 E.34525
G1 X162.062 Y152.316 E.01621
G1 X169.447 Y144.932 E.32192
G1 X169.438 Y145.476 E.01678
G1 X162.588 Y152.326 E.29858
G1 X163.114 Y152.335 E.01621
G1 X169.428 Y146.021 E.27525
G1 X169.419 Y146.565 E.01678
G1 X163.64 Y152.344 E.25191
G1 X164.166 Y152.353 E.01621
G1 X169.409 Y147.109 E.22858
G1 X169.4 Y147.654 E.01678
G1 X164.692 Y152.362 E.20524
G1 X165.218 Y152.371 E.01621
G1 X169.39 Y148.198 E.18191
G1 X169.381 Y148.743 E.01678
G1 X165.743 Y152.38 E.15857
G1 X166.269 Y152.389 E.01621
G1 X169.371 Y149.287 E.13524
G1 X169.362 Y149.832 E.01678
G1 X166.795 Y152.398 E.1119
G1 X167.321 Y152.408 E.01621
G1 X169.353 Y150.376 E.08857
G1 X169.343 Y150.92 E.01678
G1 X167.847 Y152.417 E.06523
G1 X168.373 Y152.426 E.01621
G1 X169.334 Y151.465 E.0419
G1 X169.324 Y152.009 E.01678
G1 X168.732 Y152.602 E.02583
G1 X169.324 Y152.009 E-.31846
G1 X169.334 Y151.465 E-.20691
G1 X168.897 Y151.901 E-.23463
G1 E-.04 F2400
G1 X163.124 Y146.909 Z.8 F20000
G1 X108.415 Y99.601 Z.8
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X107.511 Y151.703 E1.72858
G1 X85.316 Y151.318 E.73637
G1 X86.22 Y99.217 E1.72858
G1 X108.355 Y99.6 E.73438
G1 X108.814 Y99.216 F20000
G1 F2400
G1 X107.896 Y152.102 E1.62528
G1 X84.917 Y151.704 E.70619
G1 X85.834 Y98.818 E1.62528
G1 X108.743 Y99.215 E.70403
G1 X108.754 Y99.215 E.00032
G1 X108.721 Y101.215 E-.76
G1 E-.04 F2400
G1 X101.116 Y100.574 Z.8 F20000
G1 X87.131 Y99.396 Z.8
G1 Z.4
G1 E.8 F2400
G1 F2400
G1 X86.539 Y99.988 E.02577
G1 X86.53 Y100.531 E.01674
G1 X87.49 Y99.572 E.04178
G1 X88.015 Y99.581 E.01617
G1 X86.521 Y101.075 E.06506
G1 X86.511 Y101.619 E.01674
G1 X88.54 Y99.59 E.08834
G1 X89.065 Y99.599 E.01617
G1 X86.502 Y102.163 E.11161
G1 X86.492 Y102.706 E.01674
G1 X89.59 Y99.608 E.13489
G1 X90.116 Y99.617 E.01617
G1 X86.483 Y103.25 E.15817
G1 X86.473 Y103.794 E.01674
G1 X90.641 Y99.626 E.18144
G1 X91.166 Y99.636 E.01617
G1 X86.464 Y104.338 E.20472
G1 X86.455 Y104.881 E.01674
G1 X91.691 Y99.645 E.228
G1 X92.216 Y99.654 E.01617
G1 X86.445 Y105.425 E.25128
G1 X86.436 Y105.969 E.01674
G1 X92.742 Y99.663 E.27455
G1 X93.267 Y99.672 E.01617
G1 X86.426 Y106.512 E.29783
G1 X86.417 Y107.056 E.01674
G1 X93.792 Y99.681 E.32111
G1 X94.317 Y99.69 E.01617
G1 X86.407 Y107.6 E.34438
G1 X86.398 Y108.144 E.01674
G1 X94.842 Y99.699 E.36766
G1 X95.368 Y99.708 E.01617
G1 X86.388 Y108.687 E.39094
G1 X86.379 Y109.231 E.01674
G1 X95.893 Y99.718 E.41421
G1 X96.418 Y99.727 E.01617
G1 X86.37 Y109.775 E.43749
G1 X86.36 Y110.319 E.01674
G1 X96.943 Y99.736 E.46077
G1 X97.468 Y99.745 E.01617
G1 X86.351 Y110.862 E.48405
G1 X86.341 Y111.406 E.01674
G1 X97.993 Y99.754 E.50732
G1 X98.519 Y99.763 E.01617
G1 X86.332 Y111.95 E.5306
G1 X86.322 Y112.494 E.01674
G1 X99.044 Y99.772 E.55388
G1 X99.569 Y99.781 E.01617
G1 X86.313 Y113.037 E.57715
G1 X86.304 Y113.581 E.01674
G1 X100.094 Y99.79 E.60043
G1 X100.619 Y99.8 E.01617
G1 X86.294 Y114.125 E.62371
G1 X86.285 Y114.669 E.01674
G1 X101.145 Y99.809 E.64699
G1 X101.67 Y99.818 E.01617
G1 X86.275 Y115.212 E.67026
G1 X86.266 Y115.756 E.01674
G1 X102.195 Y99.827 E.69354
G1 X102.72 Y99.836 E.01617
G1 X86.256 Y116.3 E.71682
G1 X86.247 Y116.843 E.01674
G1 X103.245 Y99.845 E.74009
G1 X103.771 Y99.854 E.01617
G1 X86.238 Y117.387 E.76337
G1 X86.228 Y117.931 E.01674
G1 X104.296 Y99.863 E.78665
G1 X104.821 Y99.872 E.01617
G1 X86.219 Y118.475 E.80993
G1 X86.209 Y119.018 E.01674
G1 X105.346 Y99.881 E.8332
G1 X105.871 Y99.891 E.01617
G1 X86.2 Y119.562 E.85648
G1 X86.19 Y120.106 E.01674
G1 X106.397 Y99.9 E.87976
G1 X106.922 Y99.909 E.01617
G1 X86.181 Y120.65 E.90303
G1 X86.172 Y121.193 E.01674
G1 X107.447 Y99.918 E.92631
G1 X107.972 Y99.927 E.01617
G1 X86.162 Y121.737 E.94959
G1 X86.153 Y122.281 E.01674
G1 X108.068 Y100.365 E.95418
M73 P3 R318
G1 X108.059 Y100.909 E.01674
G1 X86.143 Y122.825 E.95418
G1 X86.134 Y123.368 E.01674
G1 X108.049 Y101.453 E.95418
G1 X108.04 Y101.996 E.01674
G1 X86.124 Y123.912 E.95418
G1 X86.115 Y124.456 E.01674
G1 X108.031 Y102.54 E.95418
G1 X108.021 Y103.084 E.01674
G1 X86.106 Y124.999 E.95418
G1 X86.096 Y125.543 E.01674
G1 X108.012 Y103.628 E.95418
G1 X108.002 Y104.171 E.01674
G1 X86.087 Y126.087 E.95418
G1 X86.077 Y126.631 E.01674
G1 X107.993 Y104.715 E.95418
G1 X107.983 Y105.259 E.01674
G1 X86.068 Y127.174 E.95418
G1 X86.058 Y127.718 E.01674
G1 X107.974 Y105.803 E.95418
G1 X107.965 Y106.346 E.01674
G1 X86.049 Y128.262 E.95418
G1 X86.04 Y128.806 E.01674
G1 X107.955 Y106.89 E.95418
G1 X107.946 Y107.434 E.01674
G1 X86.03 Y129.349 E.95418
G1 X86.021 Y129.893 E.01674
G1 X107.936 Y107.978 E.95418
G1 X107.927 Y108.521 E.01674
G1 X86.011 Y130.437 E.95418
G1 X86.002 Y130.981 E.01674
G1 X107.917 Y109.065 E.95418
G1 X107.908 Y109.609 E.01674
G1 X85.992 Y131.524 E.95418
G1 X85.983 Y132.068 E.01674
G1 X107.899 Y110.152 E.95418
G1 X107.889 Y110.696 E.01674
G1 X85.974 Y132.612 E.95418
G1 X85.964 Y133.155 E.01674
G1 X107.88 Y111.24 E.95418
G1 X107.87 Y111.784 E.01674
G1 X85.955 Y133.699 E.95418
G1 X85.945 Y134.243 E.01674
G1 X107.861 Y112.327 E.95418
G1 X107.851 Y112.871 E.01674
G1 X85.936 Y134.787 E.95418
G1 X85.926 Y135.33 E.01674
G1 X107.842 Y113.415 E.95418
G1 X107.833 Y113.959 E.01674
G1 X85.917 Y135.874 E.95418
G1 X85.908 Y136.418 E.01674
G1 X107.823 Y114.502 E.95418
G1 X107.814 Y115.046 E.01674
G1 X85.898 Y136.962 E.95418
G1 X85.889 Y137.505 E.01674
G1 X107.804 Y115.59 E.95418
G1 X107.795 Y116.134 E.01674
G1 X85.879 Y138.049 E.95418
G1 X85.87 Y138.593 E.01674
G1 X107.785 Y116.677 E.95418
G1 X107.776 Y117.221 E.01674
G1 X85.86 Y139.137 E.95418
G1 X85.851 Y139.68 E.01674
G1 X107.767 Y117.765 E.95418
G1 X107.757 Y118.308 E.01674
G1 X85.842 Y140.224 E.95418
G1 X85.832 Y140.768 E.01674
G1 X107.748 Y118.852 E.95418
G1 X107.738 Y119.396 E.01674
G1 X85.823 Y141.312 E.95418
G1 X85.813 Y141.855 E.01674
G1 X107.729 Y119.94 E.95418
G1 X107.719 Y120.483 E.01674
G1 X85.804 Y142.399 E.95418
G1 X85.794 Y142.943 E.01674
G1 X107.71 Y121.027 E.95418
G1 X107.701 Y121.571 E.01674
G1 X85.785 Y143.486 E.95418
G1 X85.775 Y144.03 E.01674
G1 X107.691 Y122.115 E.95418
G1 X107.682 Y122.658 E.01674
G1 X85.766 Y144.574 E.95418
G1 X85.757 Y145.118 E.01674
G1 X107.672 Y123.202 E.95418
G1 X107.663 Y123.746 E.01674
G1 X85.747 Y145.661 E.95418
G1 X85.738 Y146.205 E.01674
G1 X107.653 Y124.29 E.95418
G1 X107.644 Y124.833 E.01674
G1 X85.728 Y146.749 E.95418
G1 X85.719 Y147.293 E.01674
G1 X107.634 Y125.377 E.95418
G1 X107.625 Y125.921 E.01674
G1 X85.709 Y147.836 E.95418
G1 X85.7 Y148.38 E.01674
G1 X107.616 Y126.464 E.95418
G1 X107.606 Y127.008 E.01674
G1 X85.691 Y148.924 E.95418
G1 X85.681 Y149.468 E.01674
G1 X107.597 Y127.552 E.95418
G1 X107.587 Y128.096 E.01674
G1 X85.672 Y150.011 E.95418
G1 X85.662 Y150.555 E.01674
G1 X107.578 Y128.639 E.95418
G1 X107.568 Y129.183 E.01674
G1 X85.759 Y150.993 E.94958
G1 X86.284 Y151.002 E.01617
G1 X107.559 Y129.727 E.9263
G1 X107.55 Y130.271 E.01674
G1 X86.809 Y151.011 E.90302
G1 X87.334 Y151.02 E.01617
G1 X107.54 Y130.814 E.87975
G1 X107.531 Y131.358 E.01674
G1 X87.859 Y151.029 E.85647
G1 X88.385 Y151.039 E.01617
G1 X107.521 Y131.902 E.83319
G1 X107.512 Y132.446 E.01674
G1 X88.91 Y151.048 E.80992
G1 X89.435 Y151.057 E.01617
G1 X107.502 Y132.989 E.78664
G1 X107.493 Y133.533 E.01674
G1 X89.96 Y151.066 E.76336
G1 X90.485 Y151.075 E.01617
G1 X107.484 Y134.077 E.74008
G1 X107.474 Y134.621 E.01674
G1 X91.011 Y151.084 E.71681
G1 X91.536 Y151.093 E.01617
G1 X107.465 Y135.164 E.69353
G1 X107.455 Y135.708 E.01674
G1 X92.061 Y151.102 E.67025
G1 X92.586 Y151.111 E.01617
G1 X107.446 Y136.252 E.64698
G1 X107.436 Y136.795 E.01674
G1 X93.111 Y151.12 E.6237
G1 X93.637 Y151.13 E.01617
G1 X107.427 Y137.339 E.60042
G1 X107.418 Y137.883 E.01674
G1 X94.162 Y151.139 E.57714
G1 X94.687 Y151.148 E.01617
G1 X107.408 Y138.427 E.55387
G1 X107.399 Y138.97 E.01674
G1 X95.212 Y151.157 E.53059
G1 X95.737 Y151.166 E.01617
G1 X107.389 Y139.514 E.50731
G1 X107.38 Y140.058 E.01674
G1 X96.263 Y151.175 E.48404
G1 X96.788 Y151.184 E.01617
G1 X107.37 Y140.602 E.46076
G1 X107.361 Y141.145 E.01674
G1 X97.313 Y151.193 E.43748
G1 X97.838 Y151.202 E.01617
G1 X107.352 Y141.689 E.4142
G1 X107.342 Y142.233 E.01674
G1 X98.363 Y151.212 E.39093
G1 X98.889 Y151.221 E.01617
G1 X107.333 Y142.777 E.36765
G1 X107.323 Y143.32 E.01674
G1 X99.414 Y151.23 E.34437
G1 X99.939 Y151.239 E.01617
G1 X107.314 Y143.864 E.3211
G1 X107.304 Y144.408 E.01674
G1 X100.464 Y151.248 E.29782
G1 X100.989 Y151.257 E.01617
G1 X107.295 Y144.951 E.27454
G1 X107.286 Y145.495 E.01674
G1 X101.515 Y151.266 E.25126
M73 P3 R317
G1 X102.04 Y151.275 E.01617
G1 X107.276 Y146.039 E.22799
G1 X107.267 Y146.583 E.01674
G1 X102.565 Y151.284 E.20471
G1 X103.09 Y151.294 E.01617
G1 X107.257 Y147.126 E.18143
G1 X107.248 Y147.67 E.01674
G1 X103.615 Y151.303 E.15816
G1 X104.14 Y151.312 E.01617
G1 X107.238 Y148.214 E.13488
G1 X107.229 Y148.758 E.01674
G1 X104.666 Y151.321 E.1116
G1 X105.191 Y151.33 E.01617
G1 X107.22 Y149.301 E.08833
G1 X107.21 Y149.845 E.01674
G1 X105.716 Y151.339 E.06505
G1 X106.241 Y151.348 E.01617
G1 X107.201 Y150.389 E.04177
G1 X107.191 Y150.933 E.01674
G1 X106.6 Y151.524 E.02576
; CHANGE_LAYER
G1 F2400
G1 X107.191 Y150.933 E-.31792
G1 X107.201 Y150.389 E-.20665
G1 X106.763 Y150.827 E-.23544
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
G1 X150.779 Y100.336
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X170.43 Y100.677 E.65198
G1 X169.527 Y152.779 E1.72858
G1 X149.875 Y152.438 E.65198
G1 X150.778 Y100.396 E1.72659
G1 X150.393 Y99.937 F20000
G1 F2400
G1 X150.47 Y99.939 E.00235
G1 X170.829 Y100.292 E.62568
G1 X169.912 Y153.178 E1.62528
G1 X149.476 Y152.823 E.62803
G1 X150.392 Y99.997 E1.62344
G1 X150.47 Y99.939 E-.03693
G1 X152.372 Y99.972 E-.72307
G1 E-.04 F2400
G1 X159.974 Y100.66 Z1 F20000
G1 X170.251 Y101.59 Z1
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X169.658 Y100.997 E.02588
G1 X169.113 Y100.987 E.01681
G1 X170.075 Y101.949 E.04197
G1 X170.066 Y102.476 E.01623
G1 X168.568 Y100.978 E.06534
G1 X168.023 Y100.969 E.01681
G1 X170.057 Y103.002 E.0887
G1 X170.048 Y103.528 E.01624
G1 X167.479 Y100.959 E.11207
G1 X166.934 Y100.95 E.01681
G1 X170.039 Y104.054 E.13544
G1 X170.029 Y104.581 E.01624
G1 X166.389 Y100.94 E.15881
G1 X165.844 Y100.931 E.01681
G1 X170.02 Y105.107 E.18218
G1 X170.011 Y105.633 E.01624
G1 X165.299 Y100.921 E.20555
G1 X164.755 Y100.912 E.01681
G1 X170.002 Y106.159 E.22891
G1 X169.993 Y106.685 E.01623
G1 X164.21 Y100.902 E.25228
G1 X163.665 Y100.893 E.01681
G1 X169.984 Y107.212 E.27565
G1 X169.975 Y107.738 E.01623
G1 X163.12 Y100.884 E.29902
G1 X162.575 Y100.874 E.01681
G1 X169.966 Y108.264 E.32239
G1 X169.956 Y108.79 E.01623
G1 X162.031 Y100.865 E.34576
G1 X161.486 Y100.855 E.01681
G1 X169.947 Y109.317 E.36912
G1 X169.938 Y109.843 E.01623
G1 X160.941 Y100.846 E.39249
G1 X160.396 Y100.836 E.01681
G1 X169.929 Y110.369 E.41586
G1 X169.92 Y110.895 E.01623
G1 X159.851 Y100.827 E.43923
G1 X159.307 Y100.817 E.01681
G1 X169.911 Y111.422 E.4626
G1 X169.902 Y111.948 E.01623
G1 X158.762 Y100.808 E.48597
G1 X158.217 Y100.798 E.01681
G1 X169.892 Y112.474 E.50933
G1 X169.883 Y113 E.01623
G1 X157.672 Y100.789 E.5327
G1 X157.127 Y100.78 E.01681
G1 X169.874 Y113.526 E.55607
G1 X169.865 Y114.053 E.01624
G1 X156.583 Y100.77 E.57944
G1 X156.038 Y100.761 E.01681
G1 X169.856 Y114.579 E.60281
G1 X169.847 Y115.105 E.01624
G1 X155.493 Y100.751 E.62618
G1 X154.948 Y100.742 E.01681
G1 X169.838 Y115.631 E.64954
G1 X169.829 Y116.158 E.01623
G1 X154.403 Y100.732 E.67291
G1 X153.859 Y100.723 E.01681
G1 X169.819 Y116.684 E.69628
G1 X169.81 Y117.21 E.01624
G1 X153.314 Y100.713 E.71965
G1 X152.769 Y100.704 E.01681
G1 X169.801 Y117.736 E.74302
G1 X169.792 Y118.262 E.01623
G1 X152.224 Y100.695 E.76639
G1 X151.679 Y100.685 E.01681
G1 X169.783 Y118.789 E.78975
G1 X169.774 Y119.315 E.01624
G1 X151.135 Y100.676 E.81312
G1 X151.106 Y100.675 E.00088
G1 X151.097 Y101.174 E.01538
G1 X169.765 Y119.841 E.81435
G1 X169.756 Y120.367 E.01623
G1 X151.088 Y101.7 E.81435
G1 X151.079 Y102.226 E.01624
G1 X169.746 Y120.894 E.81435
G1 X169.737 Y121.42 E.01624
G1 X151.07 Y102.752 E.81435
G1 X151.061 Y103.279 E.01623
G1 X169.728 Y121.946 E.81435
G1 X169.719 Y122.472 E.01623
G1 X151.052 Y103.805 E.81435
G1 X151.043 Y104.331 E.01623
G1 X169.71 Y122.998 E.81435
G1 X169.701 Y123.525 E.01624
G1 X151.033 Y104.857 E.81435
G1 X151.024 Y105.383 E.01623
G1 X169.692 Y124.051 E.81435
G1 X169.683 Y124.577 E.01623
G1 X151.015 Y105.91 E.81435
G1 X151.006 Y106.436 E.01623
G1 X169.673 Y125.103 E.81435
G1 X169.664 Y125.63 E.01623
G1 X150.997 Y106.962 E.81435
G1 X150.988 Y107.488 E.01623
G1 X169.655 Y126.156 E.81435
G1 X169.646 Y126.682 E.01623
G1 X150.979 Y108.015 E.81435
G1 X150.97 Y108.541 E.01623
G1 X169.637 Y127.208 E.81435
G1 X169.628 Y127.734 E.01624
G1 X150.96 Y109.067 E.81435
G1 X150.951 Y109.593 E.01623
G1 X169.619 Y128.261 E.81435
G1 X169.61 Y128.787 E.01624
G1 X150.942 Y110.119 E.81435
G1 X150.933 Y110.646 E.01623
G1 X169.6 Y129.313 E.81435
G1 X169.591 Y129.839 E.01623
G1 X150.924 Y111.172 E.81435
G1 X150.915 Y111.698 E.01623
G1 X169.582 Y130.366 E.81435
G1 X169.573 Y130.892 E.01623
G1 X150.906 Y112.224 E.81435
G1 X150.897 Y112.751 E.01623
G1 X169.564 Y131.418 E.81435
G1 X169.555 Y131.944 E.01623
G1 X150.887 Y113.277 E.81435
G1 X150.878 Y113.803 E.01624
G1 X169.546 Y132.47 E.81435
G1 X169.537 Y132.997 E.01623
G1 X150.869 Y114.329 E.81435
G1 X150.86 Y114.855 E.01624
G1 X169.527 Y133.523 E.81435
G1 X169.518 Y134.049 E.01623
G1 X150.851 Y115.382 E.81435
G1 X150.842 Y115.908 E.01624
G1 X169.509 Y134.575 E.81435
G1 X169.5 Y135.102 E.01624
G1 X150.833 Y116.434 E.81435
G1 X150.823 Y116.96 E.01623
G1 X169.491 Y135.628 E.81435
G1 X169.482 Y136.154 E.01623
G1 X150.814 Y117.487 E.81435
G1 X150.805 Y118.013 E.01624
G1 X169.473 Y136.68 E.81435
G1 X169.464 Y137.206 E.01624
G1 X150.796 Y118.539 E.81435
G1 X150.787 Y119.065 E.01623
M73 P4 R317
G1 X169.454 Y137.733 E.81435
G1 X169.445 Y138.259 E.01624
G1 X150.778 Y119.592 E.81435
G1 X150.769 Y120.118 E.01624
G1 X169.436 Y138.785 E.81435
G1 X169.427 Y139.311 E.01624
G1 X150.76 Y120.644 E.81435
G1 X150.75 Y121.17 E.01623
G1 X169.418 Y139.838 E.81435
G1 X169.409 Y140.364 E.01623
G1 X150.741 Y121.696 E.81435
G1 X150.732 Y122.223 E.01624
G1 X169.4 Y140.89 E.81435
G1 X169.39 Y141.416 E.01623
G1 X150.723 Y122.749 E.81435
G1 X150.714 Y123.275 E.01623
G1 X169.381 Y141.942 E.81435
G1 X169.372 Y142.469 E.01623
G1 X150.705 Y123.801 E.81435
G1 X150.696 Y124.328 E.01623
G1 X169.363 Y142.995 E.81435
G1 X169.354 Y143.521 E.01623
G1 X150.687 Y124.854 E.81435
G1 X150.677 Y125.38 E.01623
G1 X169.345 Y144.047 E.81435
G1 X169.336 Y144.574 E.01623
G1 X150.668 Y125.906 E.81435
G1 X150.659 Y126.432 E.01623
G1 X169.327 Y145.1 E.81435
G1 X169.317 Y145.626 E.01623
G1 X150.65 Y126.959 E.81435
G1 X150.641 Y127.485 E.01623
G1 X169.308 Y146.152 E.81435
G1 X169.299 Y146.678 E.01623
G1 X150.632 Y128.011 E.81435
G1 X150.623 Y128.537 E.01623
G1 X169.29 Y147.205 E.81435
G1 X169.281 Y147.731 E.01623
G1 X150.614 Y129.064 E.81435
G1 X150.604 Y129.59 E.01624
G1 X169.272 Y148.257 E.81435
G1 X169.263 Y148.783 E.01623
G1 X150.595 Y130.116 E.81435
G1 X150.586 Y130.642 E.01624
G1 X169.254 Y149.31 E.81435
G1 X169.244 Y149.836 E.01623
G1 X150.577 Y131.168 E.81435
G1 X150.568 Y131.695 E.01624
G1 X169.235 Y150.362 E.81435
G1 X169.226 Y150.888 E.01624
G1 X150.559 Y132.221 E.81435
G1 X150.55 Y132.747 E.01623
G1 X169.217 Y151.414 E.81435
G1 X169.208 Y151.941 E.01624
G1 X150.541 Y133.273 E.81435
G1 X150.531 Y133.8 E.01624
G1 X169.172 Y152.44 E.81316
G1 X168.627 Y152.43 E.01681
G1 X150.522 Y134.326 E.7898
G1 X150.513 Y134.852 E.01623
G1 X168.082 Y152.421 E.76643
M73 P4 R316
G1 X167.537 Y152.411 E.01681
G1 X150.504 Y135.378 E.74306
G1 X150.495 Y135.904 E.01624
G1 X166.992 Y152.402 E.71969
G1 X166.448 Y152.392 E.01681
G1 X150.486 Y136.431 E.69632
G1 X150.477 Y136.957 E.01623
G1 X165.903 Y152.383 E.67295
G1 X165.358 Y152.374 E.01681
G1 X150.468 Y137.483 E.64959
G1 X150.458 Y138.009 E.01624
G1 X164.813 Y152.364 E.62622
G1 X164.268 Y152.355 E.01681
G1 X150.449 Y138.536 E.60285
G1 X150.44 Y139.062 E.01623
G1 X163.724 Y152.345 E.57948
G1 X163.179 Y152.336 E.01681
G1 X150.431 Y139.588 E.55611
G1 X150.422 Y140.114 E.01623
G1 X162.634 Y152.326 E.53274
G1 X162.089 Y152.317 E.01681
G1 X150.413 Y140.64 E.50938
G1 X150.404 Y141.167 E.01623
G1 X161.544 Y152.307 E.48601
G1 X161 Y152.298 E.01681
G1 X150.395 Y141.693 E.46264
G1 X150.385 Y142.219 E.01623
G1 X160.455 Y152.289 E.43927
G1 X159.91 Y152.279 E.01681
G1 X150.376 Y142.745 E.4159
G1 X150.367 Y143.272 E.01623
G1 X159.365 Y152.27 E.39253
G1 X158.82 Y152.26 E.01681
G1 X150.358 Y143.798 E.36916
G1 X150.349 Y144.324 E.01623
G1 X158.276 Y152.251 E.3458
G1 X157.731 Y152.241 E.01681
G1 X150.34 Y144.85 E.32243
G1 X150.331 Y145.376 E.01624
G1 X157.186 Y152.232 E.29906
G1 X156.641 Y152.222 E.01681
G1 X150.322 Y145.903 E.27569
G1 X150.312 Y146.429 E.01623
G1 X156.096 Y152.213 E.25232
G1 X155.552 Y152.203 E.01681
G1 X150.303 Y146.955 E.22896
G1 X150.294 Y147.481 E.01623
G1 X155.007 Y152.194 E.20559
G1 X154.462 Y152.185 E.01681
G1 X150.285 Y148.008 E.18222
G1 X150.276 Y148.534 E.01623
G1 X153.917 Y152.175 E.15885
G1 X153.372 Y152.166 E.01681
G1 X150.267 Y149.06 E.13548
G1 X150.258 Y149.586 E.01623
G1 X152.828 Y152.156 E.11211
G1 X152.283 Y152.147 E.01681
G1 X150.249 Y150.112 E.08874
G1 X150.239 Y150.639 E.01624
G1 X151.738 Y152.137 E.06538
G1 X151.193 Y152.128 E.01681
G1 X150.23 Y151.165 E.04201
G1 X150.221 Y151.691 E.01624
G1 X150.821 Y152.291 E.02617
G1 X150.221 Y151.691 E-.32243
G1 X150.23 Y151.165 E-.2
G1 X150.672 Y151.607 E-.23758
G1 E-.04 F2400
G1 X145.867 Y145.677 Z1 F20000
G1 X108.532 Y99.604 Z1
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X107.628 Y151.705 E1.72858
G1 X85.436 Y151.321 E.73629
G1 X86.339 Y99.219 E1.72858
G1 X108.472 Y99.602 E.7343
G1 X108.931 Y99.218 F20000
G1 F2400
G1 X108.014 Y152.104 E1.62528
G1 X85.037 Y151.706 E.70612
G1 X85.954 Y98.82 E1.62528
G1 X108.674 Y99.214 E.69822
G1 X108.871 Y99.217 E.00606
G1 X108.839 Y101.217 E-.76
G1 E-.04 F2400
G1 X108.353 Y100.515 Z1 F20000
G1 Z.6
G1 E.8 F2400
G1 F2400
G1 X107.762 Y99.923 E.02573
G1 X107.218 Y99.914 E.01673
G1 X108.177 Y100.873 E.04173
G1 X108.168 Y101.398 E.01616
G1 X106.675 Y99.905 E.06498
G1 X106.131 Y99.895 E.01673
G1 X108.159 Y101.923 E.08824
G1 X108.15 Y102.448 E.01616
G1 X105.588 Y99.886 E.1115
G1 X105.044 Y99.876 E.01673
G1 X108.14 Y102.973 E.13475
G1 X108.131 Y103.498 E.01616
G1 X104.501 Y99.867 E.15801
G1 X103.957 Y99.857 E.01673
G1 X108.122 Y104.022 E.18126
G1 X108.113 Y104.547 E.01616
G1 X103.414 Y99.848 E.20452
G1 X102.87 Y99.839 E.01673
G1 X108.104 Y105.072 E.22778
G1 X108.095 Y105.597 E.01616
G1 X102.327 Y99.829 E.25103
G1 X101.783 Y99.82 E.01673
G1 X108.086 Y106.122 E.27429
G1 X108.077 Y106.647 E.01616
G1 X101.24 Y99.81 E.29754
G1 X100.696 Y99.801 E.01673
G1 X108.068 Y107.172 E.3208
G1 X108.059 Y107.697 E.01616
G1 X100.153 Y99.791 E.34406
G1 X99.609 Y99.782 E.01673
G1 X108.049 Y108.222 E.36731
G1 X108.04 Y108.747 E.01616
G1 X99.066 Y99.773 E.39057
G1 X98.522 Y99.763 E.01673
G1 X108.031 Y109.272 E.41382
G1 X108.022 Y109.797 E.01616
G1 X97.979 Y99.754 E.43708
G1 X97.435 Y99.744 E.01673
G1 X108.013 Y110.322 E.46034
G1 X108.004 Y110.847 E.01616
G1 X96.892 Y99.735 E.48359
G1 X96.348 Y99.725 E.01673
G1 X107.995 Y111.372 E.50685
G1 X107.986 Y111.897 E.01616
G1 X95.805 Y99.716 E.53011
G1 X95.261 Y99.707 E.01673
G1 X107.977 Y112.422 E.55336
G1 X107.967 Y112.947 E.01616
G1 X94.718 Y99.697 E.57662
G1 X94.174 Y99.688 E.01673
G1 X107.958 Y113.472 E.59987
G1 X107.949 Y113.997 E.01616
G1 X93.631 Y99.678 E.62313
G1 X93.087 Y99.669 E.01673
G1 X107.94 Y114.522 E.64639
G1 X107.931 Y115.047 E.01616
G1 X92.544 Y99.659 E.66964
G1 X92 Y99.65 E.01673
G1 X107.922 Y115.572 E.6929
G1 X107.913 Y116.097 E.01616
G1 X91.457 Y99.641 E.71615
G1 X90.913 Y99.631 E.01673
G1 X107.904 Y116.621 E.73941
G1 X107.895 Y117.146 E.01616
G1 X90.37 Y99.622 E.76267
G1 X89.826 Y99.612 E.01673
G1 X107.886 Y117.671 E.78592
G1 X107.876 Y118.196 E.01616
G1 X89.283 Y99.603 E.80918
G1 X88.739 Y99.593 E.01673
G1 X107.867 Y118.721 E.83243
G1 X107.858 Y119.246 E.01616
G1 X88.196 Y99.584 E.85569
G1 X87.652 Y99.575 E.01673
G1 X107.849 Y119.771 E.87895
G1 X107.84 Y120.296 E.01616
G1 X87.109 Y99.565 E.9022
G1 X86.667 Y99.557 E.01361
G1 X86.665 Y99.655 E.00301
G1 X107.831 Y120.821 E.92113
G1 X107.822 Y121.346 E.01616
G1 X86.656 Y100.18 E.92113
G1 X86.647 Y100.705 E.01616
G1 X107.813 Y121.871 E.92113
G1 X107.804 Y122.396 E.01616
G1 X86.638 Y101.23 E.92113
G1 X86.629 Y101.755 E.01616
G1 X107.794 Y122.921 E.92113
G1 X107.785 Y123.446 E.01616
G1 X86.619 Y102.28 E.92113
G1 X86.61 Y102.805 E.01616
G1 X107.776 Y123.971 E.92113
G1 X107.767 Y124.496 E.01616
G1 X86.601 Y103.33 E.92113
G1 X86.592 Y103.855 E.01616
G1 X107.758 Y125.021 E.92113
G1 X107.749 Y125.546 E.01616
G1 X86.583 Y104.38 E.92113
G1 X86.574 Y104.905 E.01616
G1 X107.74 Y126.071 E.92113
G1 X107.731 Y126.596 E.01616
G1 X86.565 Y105.43 E.92113
G1 X86.556 Y105.955 E.01616
G1 X107.722 Y127.121 E.92113
G1 X107.713 Y127.646 E.01616
G1 X86.547 Y106.48 E.92113
G1 X86.537 Y107.005 E.01616
G1 X107.703 Y128.171 E.92113
G1 X107.694 Y128.696 E.01616
G1 X86.528 Y107.53 E.92113
G1 X86.519 Y108.055 E.01616
G1 X107.685 Y129.22 E.92113
G1 X107.676 Y129.745 E.01616
G1 X86.51 Y108.579 E.92113
G1 X86.501 Y109.104 E.01616
G1 X107.667 Y130.27 E.92113
G1 X107.658 Y130.795 E.01616
G1 X86.492 Y109.629 E.92113
G1 X86.483 Y110.154 E.01616
G1 X107.649 Y131.32 E.92113
G1 X107.64 Y131.845 E.01616
G1 X86.474 Y110.679 E.92113
G1 X86.465 Y111.204 E.01616
G1 X107.631 Y132.37 E.92113
G1 X107.621 Y132.895 E.01616
G1 X86.456 Y111.729 E.92113
G1 X86.446 Y112.254 E.01616
G1 X107.612 Y133.42 E.92113
G1 X107.603 Y133.945 E.01616
G1 X86.437 Y112.779 E.92113
G1 X86.428 Y113.304 E.01616
G1 X107.594 Y134.47 E.92113
G1 X107.585 Y134.995 E.01616
G1 X86.419 Y113.829 E.92113
G1 X86.41 Y114.354 E.01616
G1 X107.576 Y135.52 E.92113
G1 X107.567 Y136.045 E.01616
G1 X86.401 Y114.879 E.92113
G1 X86.392 Y115.404 E.01616
G1 X107.558 Y136.57 E.92113
G1 X107.549 Y137.095 E.01616
G1 X86.383 Y115.929 E.92113
G1 X86.374 Y116.454 E.01616
G1 X107.54 Y137.62 E.92113
G1 X107.53 Y138.145 E.01616
G1 X86.364 Y116.979 E.92113
G1 X86.355 Y117.504 E.01616
G1 X107.521 Y138.67 E.92113
G1 X107.512 Y139.195 E.01616
G1 X86.346 Y118.029 E.92113
G1 X86.337 Y118.554 E.01616
G1 X107.503 Y139.72 E.92113
G1 X107.494 Y140.245 E.01616
G1 X86.328 Y119.079 E.92113
M73 P4 R315
G1 X86.319 Y119.604 E.01616
G1 X107.485 Y140.77 E.92113
G1 X107.476 Y141.295 E.01616
G1 X86.31 Y120.129 E.92113
G1 X86.301 Y120.654 E.01616
G1 X107.467 Y141.819 E.92113
G1 X107.458 Y142.344 E.01616
G1 X86.292 Y121.178 E.92113
G1 X86.283 Y121.703 E.01616
G1 X107.449 Y142.869 E.92113
G1 X107.439 Y143.394 E.01616
G1 X86.273 Y122.228 E.92113
G1 X86.264 Y122.753 E.01616
G1 X107.43 Y143.919 E.92113
G1 X107.421 Y144.444 E.01616
G1 X86.255 Y123.278 E.92113
G1 X86.246 Y123.803 E.01616
G1 X107.412 Y144.969 E.92113
G1 X107.403 Y145.494 E.01616
G1 X86.237 Y124.328 E.92113
G1 X86.228 Y124.853 E.01616
G1 X107.394 Y146.019 E.92113
G1 X107.385 Y146.544 E.01616
G1 X86.219 Y125.378 E.92113
G1 X86.21 Y125.903 E.01616
G1 X107.376 Y147.069 E.92113
G1 X107.367 Y147.594 E.01616
G1 X86.201 Y126.428 E.92113
G1 X86.191 Y126.953 E.01616
G1 X107.357 Y148.119 E.92113
G1 X107.348 Y148.644 E.01616
G1 X86.182 Y127.478 E.92113
G1 X86.173 Y128.003 E.01616
G1 X107.339 Y149.169 E.92113
G1 X107.33 Y149.694 E.01616
G1 X86.164 Y128.528 E.92113
G1 X86.155 Y129.053 E.01616
G1 X107.321 Y150.219 E.92113
G1 X107.312 Y150.744 E.01616
G1 X86.146 Y129.578 E.92113
G1 X86.137 Y130.103 E.01616
G1 X107.303 Y151.269 E.92113
G1 X107.301 Y151.367 E.00301
G1 X106.859 Y151.359 E.01361
G1 X86.128 Y130.628 E.90221
G1 X86.119 Y131.153 E.01616
G1 X106.315 Y151.349 E.87895
G1 X105.772 Y151.34 E.01673
G1 X86.11 Y131.678 E.8557
G1 X86.1 Y132.203 E.01616
G1 X105.228 Y151.331 E.83244
G1 X104.685 Y151.321 E.01673
G1 X86.091 Y132.728 E.80919
G1 X86.082 Y133.253 E.01616
G1 X104.141 Y151.312 E.78593
G1 X103.598 Y151.302 E.01673
G1 X86.073 Y133.777 E.76267
G1 X86.064 Y134.302 E.01616
G1 X103.055 Y151.293 E.73942
G1 X102.511 Y151.284 E.01673
G1 X86.055 Y134.827 E.71616
G1 X86.046 Y135.352 E.01616
G1 X101.968 Y151.274 E.6929
G1 X101.424 Y151.265 E.01673
G1 X86.037 Y135.877 E.66965
G1 X86.028 Y136.402 E.01616
G1 X100.881 Y151.255 E.64639
G1 X100.337 Y151.246 E.01673
G1 X86.018 Y136.927 E.62314
G1 X86.009 Y137.452 E.01616
G1 X99.794 Y151.236 E.59988
G1 X99.25 Y151.227 E.01673
G1 X86 Y137.977 E.57662
G1 X85.991 Y138.502 E.01616
G1 X98.707 Y151.218 E.55337
G1 X98.163 Y151.208 E.01673
G1 X85.982 Y139.027 E.53011
G1 X85.973 Y139.552 E.01616
G1 X97.62 Y151.199 E.50686
G1 X97.076 Y151.189 E.01673
G1 X85.964 Y140.077 E.4836
G1 X85.955 Y140.602 E.01616
G1 X96.533 Y151.18 E.46034
G1 X95.989 Y151.17 E.01673
G1 X85.946 Y141.127 E.43709
G1 X85.937 Y141.652 E.01616
G1 X95.446 Y151.161 E.41383
G1 X94.902 Y151.152 E.01673
G1 X85.927 Y142.177 E.39057
G1 X85.918 Y142.702 E.01616
G1 X94.359 Y151.142 E.36732
G1 X93.815 Y151.133 E.01673
G1 X85.909 Y143.227 E.34406
G1 X85.9 Y143.752 E.01616
G1 X93.272 Y151.123 E.32081
G1 X92.728 Y151.114 E.01673
G1 X85.891 Y144.277 E.29755
G1 X85.882 Y144.802 E.01616
G1 X92.185 Y151.104 E.27429
G1 X91.641 Y151.095 E.01673
G1 X85.873 Y145.327 E.25104
G1 X85.864 Y145.852 E.01616
G1 X91.098 Y151.086 E.22778
G1 X90.554 Y151.076 E.01673
G1 X85.855 Y146.376 E.20453
G1 X85.845 Y146.901 E.01616
G1 X90.011 Y151.067 E.18127
G1 X89.467 Y151.057 E.01673
G1 X85.836 Y147.426 E.15801
G1 X85.827 Y147.951 E.01616
G1 X88.924 Y151.048 E.13476
G1 X88.38 Y151.038 E.01673
G1 X85.818 Y148.476 E.1115
G1 X85.809 Y149.001 E.01616
G1 X87.837 Y151.029 E.08824
G1 X87.293 Y151.02 E.01673
G1 X85.8 Y149.526 E.06499
G1 X85.791 Y150.051 E.01616
G1 X86.75 Y151.01 E.04173
G1 X86.206 Y151.001 E.01673
G1 X85.615 Y150.409 E.02574
; CHANGE_LAYER
; LAYER_HEIGHT: 0.200000
; LINE_WIDTH: 0.379500
G1 X108.931000 Y99.218002 Z0.600000 F20000.000000 E-.8
; Layers: 9
M106 S255
M106 P2 S178
M106 P3 S150
; --- LbL -> Helical Transition Wedge (extrude 0 -> 1) ---
G0 X109.047997 Y99.220001 Z0.700000 F2400.000000
G1 E0.80000 F1800.00000
G1 X108.13100 Y152.10600 Z0.73486 E1.17697 F2400.00000
G1 X85.15700 Y151.70799 Z0.75000 E0.56869 F2400.00000
G1 X86.07400 Y98.82200 Z0.78486 E1.61335 F2400.00000
G1 X108.60400 Y99.21300 Z0.79971 E0.74251 F2400.00000
G1 X109.04800 Y99.22000 Z0.80000 E0.01465 F2400.00000
G1 X109.16600 Y99.22200 Z0.80000 E0.00380 F2400.00000
; Layers: 10
G0 X109.16600 Y99.22200 Z0.80000 F2400.00000
G1 X108.24800 Y152.10800 Z0.86972 E1.17698 F2400.00000
G1 X85.27600 Y151.71001 Z0.90000 E0.56864 F2400.00000
G1 X86.19400 Y98.82400 Z0.96972 E1.61336 F2400.00000
G1 X108.53500 Y99.21100 Z0.99917 E0.73583 F2400.00000
G1 X109.16600 Y99.22200 Z1.00000 E0.02083 F2400.00000
G1 X109.28300 Y99.22400 Z1.00000 E0.00377 F2400.00000
; Layers: 11
G0 X109.28300 Y99.22400 Z1.00000 F2400.00000
G1 X108.36600 Y152.11000 Z1.06972 E1.74550 F2400.00000
G1 X85.39600 Y151.71201 Z1.10000 E0.75812 F2400.00000
G1 X86.31300 Y98.82600 Z1.16972 E1.74550 F2400.00000
G1 X108.46600 Y99.21000 Z1.19892 E0.73116 F2400.00000
G1 X109.28300 Y99.22400 Z1.20000 E0.02696 F2400.00000
G1 X109.40000 Y99.22600 Z1.20000 E0.00377 F2400.00000
; Layers: 12
G0 X109.40000 Y99.22600 Z1.20000 F2400.00000
G1 X108.48300 Y152.11200 Z1.26972 E1.74550 F2400.00000
G1 X85.51600 Y151.71400 Z1.30000 E0.75803 F2400.00000
G1 X86.43300 Y98.82800 Z1.36972 E1.74550 F2400.00000
G1 X108.39600 Y99.20900 Z1.39868 E0.72489 F2400.00000
G1 X109.40000 Y99.22600 Z1.40000 E0.03314 F2400.00000
G1 X109.51800 Y99.22800 Z1.40000 E0.00380 F2400.00000
; Layers: 13
G0 X109.51800 Y99.22800 Z1.40000 F2400.00000
G1 X108.60100 Y152.11400 Z1.46972 E1.74550 F2400.00000
G1 X85.63600 Y151.71600 Z1.50000 E0.75796 F2400.00000
G1 X86.55300 Y98.83000 Z1.56972 E1.74550 F2400.00000
G1 X108.32700 Y99.20800 Z1.59843 E0.71865 F2400.00000
G1 X109.51800 Y99.22800 Z1.60000 E0.03931 F2400.00000
G1 X109.63500 Y99.23100 Z1.60000 E0.00377 F2400.00000
; Layers: 14
G0 X109.63500 Y99.23100 Z1.60000 F2400.00000
G1 X108.71800 Y152.11700 Z1.66973 E1.74550 F2400.00000
G1 X85.75500 Y151.71800 Z1.70000 E0.75789 F2400.00000
G1 X86.67300 Y98.83200 Z1.76973 E1.74550 F2400.00000
G1 X108.25700 Y99.20700 Z1.79818 E0.71238 F2400.00000
G1 X109.63500 Y99.23100 Z1.80000 E0.04548 F2400.00000
G1 X109.75300 Y99.23300 Z1.80000 E0.00380 F2400.00000
; Layers: 15
G0 X109.75300 Y99.23300 Z1.80000 F2400.00000
G1 X108.83500 Y152.11900 Z1.86973 E1.74550 F2400.00000
G1 X85.87500 Y151.72000 Z1.90000 E0.75780 F2400.00000
G1 X86.79200 Y98.83400 Z1.96973 E1.74550 F2400.00000
G1 X108.18800 Y99.20500 Z1.99794 E0.70617 F2400.00000
G1 X109.75300 Y99.23300 Z2.00000 E0.05165 F2400.00000
G1 X109.87000 Y99.23500 Z2.00000 E0.00377 F2400.00000
; Layers: 16
G0 X109.87000 Y99.23500 Z2.00000 F2400.00000
G1 X108.95300 Y152.12100 Z2.06973 E1.74550 F2400.00000
G1 X85.99500 Y151.72200 Z2.10000 E0.75773 F2400.00000
G1 X86.91200 Y98.83600 Z2.16973 E1.74550 F2400.00000
G1 X108.11800 Y99.20400 Z2.19769 E0.69990 F2400.00000
G1 X109.87000 Y99.23500 Z2.20000 E0.05783 F2400.00000
G1 X109.98700 Y99.23700 Z2.20000 E0.00377 F2400.00000
; Layers: 17
G0 X109.98700 Y99.23700 Z2.20000 F2400.00000
G1 X109.07000 Y152.12300 Z2.26973 E1.74550 F2400.00000
G1 X86.11500 Y151.72400 Z2.30000 E0.75763 F2400.00000
G1 X87.03200 Y98.83800 Z2.36973 E1.74550 F2400.00000
G1 X108.04900 Y99.20300 Z2.39744 E0.69367 F2400.00000
G1 X109.98700 Y99.23700 Z2.40000 E0.06396 F2400.00000
G1 X110.10500 Y99.23900 Z2.40000 E0.00380 F2400.00000
; Layers: 18
G0 X110.10500 Y99.23900 Z2.40000 F2400.00000
G1 X109.18700 Y152.12500 Z2.46973 E1.74550 F2400.00000
G1 X86.23400 Y151.72701 Z2.50000 E0.75756 F2400.00000
G1 X87.15200 Y98.84100 Z2.56973 E1.74550 F2400.00000
G1 X107.98000 Y99.20200 Z2.59720 E0.68743 F2400.00000
G1 X110.10500 Y99.23900 Z2.60000 E0.07014 F2400.00000
G1 X110.22200 Y99.24100 Z2.60000 E0.00377 F2400.00000
; Layers: 19
G0 X110.22200 Y99.24100 Z2.60000 F2400.00000
G1 X109.30500 Y152.12700 Z2.66974 E1.74550 F2400.00000
G1 X86.35400 Y151.72900 Z2.70000 E0.75750 F2400.00000
G1 X87.27100 Y98.84300 Z2.76974 E1.74550 F2400.00000
G1 X107.91000 Y99.20100 Z2.79695 E0.68119 F2400.00000
G1 X110.22200 Y99.24100 Z2.80000 E0.07631 F2400.00000
G1 X110.33900 Y99.24300 Z2.80000 E0.00377 F2400.00000
; Layers: 20
G0 X110.33900 Y99.24300 Z2.80000 F2400.00000
G1 X109.42200 Y152.12900 Z2.86974 E1.74550 F2400.00000
G1 X86.47400 Y151.73100 Z2.90000 E0.75740 F2400.00000
G1 X87.39100 Y98.84500 Z2.96974 E1.74550 F2400.00000
G1 X107.84100 Y99.19900 Z2.99671 E0.67495 F2400.00000
G1 X110.33900 Y99.24300 Z3.00000 E0.08245 F2400.00000
G1 X110.45700 Y99.24500 Z3.00000 E0.00380 F2400.00000
; Layers: 21
G0 X110.45700 Y99.24500 Z3.00000 F2400.00000
G1 X109.53900 Y152.13100 Z3.06974 E1.74550 F2400.00000
G1 X86.59400 Y151.73300 Z3.10000 E0.75730 F2400.00000
G1 X87.51100 Y98.84700 Z3.16974 E1.74550 F2400.00000
G1 X107.77100 Y99.19800 Z3.19646 E0.66868 F2400.00000
G1 X110.45700 Y99.24500 Z3.20000 E0.08865 F2400.00000
G1 X110.57400 Y99.24700 Z3.20000 E0.00377 F2400.00000
; Layers: 22
G0 X110.57400 Y99.24700 Z3.20000 F2400.00000
G1 X109.65700 Y152.13300 Z3.26974 E1.74550 F2400.00000
G1 X86.71300 Y151.73500 Z3.30000 E0.75727 F2400.00000
G1 X87.63100 Y98.84900 Z3.36974 E1.74550 F2400.00000
G1 X107.70200 Y99.19700 Z3.39621 E0.66244 F2400.00000
G1 X110.57400 Y99.24700 Z3.40000 E0.09479 F2400.00000
G1 X110.69100 Y99.24900 Z3.40000 E0.00377 F2400.00000
; Layers: 23
G0 X110.69100 Y99.24900 Z3.40000 F2400.00000
G1 X109.77400 Y152.13499 Z3.46975 E1.74550 F2400.00000
G1 X86.83300 Y151.73700 Z3.50000 E0.75717 F2400.00000
G1 X87.75000 Y98.85100 Z3.56975 E1.74550 F2400.00000
G1 X107.63200 Y99.19600 Z3.59597 E0.65621 F2400.00000
G1 X110.69100 Y99.24900 Z3.60000 E0.10096 F2400.00000
G1 X110.80900 Y99.25100 Z3.60000 E0.00380 F2400.00000
; Layers: 24
G0 X110.80900 Y99.25100 Z3.60000 F2400.00000
G1 X109.89200 Y152.13699 Z3.66975 E1.74550 F2400.00000
G1 X86.95300 Y151.73900 Z3.70000 E0.75710 F2400.00000
G1 X87.87000 Y98.85300 Z3.76975 E1.74550 F2400.00000
G1 X107.56300 Y99.19500 Z3.79572 E0.64997 F2400.00000
G1 X110.80900 Y99.25100 Z3.80000 E0.10713 F2400.00000
G1 X110.92600 Y99.25300 Z3.80000 E0.00377 F2400.00000
; Layers: 25
G0 X110.92600 Y99.25300 Z3.80000 F2400.00000
G1 X110.00900 Y152.13901 Z3.86975 E1.74550 F2400.00000
G1 X87.07300 Y151.74100 Z3.90000 E0.75700 F2400.00000
G1 X87.99000 Y98.85500 Z3.96975 E1.74550 F2400.00000
G1 X107.49400 Y99.19300 Z3.99547 E0.64373 F2400.00000
G1 X110.92600 Y99.25300 Z4.00000 E0.11327 F2400.00000
G1 X111.04400 Y99.25500 Z4.00000 E0.00380 F2400.00000
; Layers: 26
G0 X111.04400 Y99.25500 Z4.00000 F2400.00000
G1 X110.12600 Y152.14101 Z4.06975 E1.74550 F2400.00000
G1 X87.19200 Y151.74300 Z4.10000 E0.75694 F2400.00000
G1 X88.11000 Y98.85700 Z4.16975 E1.74550 F2400.00000
G1 X107.42400 Y99.19200 Z4.19523 E0.63746 F2400.00000
G1 X111.04400 Y99.25500 Z4.20000 E0.11948 F2400.00000
G1 X111.16100 Y99.25700 Z4.20000 E0.00377 F2400.00000
; Layers: 27
G0 X111.16100 Y99.25700 Z4.20000 F2400.00000
G1 X110.24400 Y152.14301 Z4.26975 E1.74550 F2400.00000
G1 X87.31200 Y151.74500 Z4.30000 E0.75687 F2400.00000
G1 X88.22900 Y98.85900 Z4.36975 E1.74550 F2400.00000
G1 X107.35500 Y99.19100 Z4.39498 E0.63125 F2400.00000
G1 X111.16100 Y99.25700 Z4.40000 E0.12562 F2400.00000
G1 X111.27800 Y99.25900 Z4.40000 E0.00377 F2400.00000
; Layers: 28
G0 X111.27800 Y99.25900 Z4.40000 F2400.00000
G1 X110.36100 Y152.14500 Z4.46976 E1.74550 F2400.00000
G1 X87.43200 Y151.74699 Z4.50000 E0.75677 F2400.00000
G1 X88.34900 Y98.86100 Z4.56976 E1.74550 F2400.00000
G1 X107.28500 Y99.19000 Z4.59473 E0.62498 F2400.00000
G1 X111.27800 Y99.25900 Z4.60000 E0.13179 F2400.00000
G1 X111.39600 Y99.26100 Z4.60000 E0.00380 F2400.00000
; Layers: 29
G0 X111.39600 Y99.26100 Z4.60000 F2400.00000
G1 X110.47800 Y152.14700 Z4.66976 E1.74550 F2400.00000
G1 X87.55200 Y151.74899 Z4.70000 E0.75667 F2400.00000
G1 X88.46900 Y98.86300 Z4.76976 E1.74550 F2400.00000
G1 X107.21600 Y99.18900 Z4.79449 E0.61875 F2400.00000
G1 X111.39600 Y99.26100 Z4.80000 E0.13796 F2400.00000
G1 X111.51300 Y99.26300 Z4.80000 E0.00377 F2400.00000
; Layers: 30
G0 X111.51300 Y99.26300 Z4.80000 F2400.00000
G1 X110.59600 Y152.14900 Z4.86976 E1.74550 F2400.00000
G1 X87.67100 Y151.75101 Z4.90000 E0.75664 F2400.00000
G1 X88.58900 Y98.86500 Z4.96976 E1.74550 F2400.00000
G1 X107.14600 Y99.18700 Z4.99424 E0.61247 F2400.00000
G1 X111.51300 Y99.26300 Z5.00000 E0.14413 F2400.00000
G1 X111.63000 Y99.26500 Z5.00000 E0.00377 F2400.00000
; Layers: 31
G0 X111.63000 Y99.26500 Z5.00000 F2400.00000
G1 X110.71300 Y152.15100 Z5.06976 E1.74550 F2400.00000
G1 X87.79100 Y151.75400 Z5.10000 E0.75654 F2400.00000
G1 X88.70800 Y98.86800 Z5.16976 E1.74550 F2400.00000
G1 X107.07700 Y99.18600 Z5.19399 E0.60627 F2400.00000
G1 X111.63000 Y99.26500 Z5.20000 E0.15027 F2400.00000
G1 X111.74800 Y99.26700 Z5.20000 E0.00380 F2400.00000
; Layers: 32
G0 X111.74800 Y99.26700 Z5.20000 F2400.00000
G1 X110.83100 Y152.15300 Z5.26977 E1.74550 F2400.00000
G1 X87.91100 Y151.75600 Z5.30000 E0.75647 F2400.00000
G1 X88.82800 Y98.87000 Z5.36977 E1.74550 F2400.00000
G1 X107.00800 Y99.18500 Z5.39375 E0.60003 F2400.00000
G1 X111.74800 Y99.26700 Z5.40000 E0.15644 F2400.00000
G1 X111.86500 Y99.26900 Z5.40000 E0.00377 F2400.00000
; Layers: 33
G0 X111.86500 Y99.26900 Z5.40000 F2400.00000
G1 X110.94800 Y152.15500 Z5.46977 E1.74550 F2400.00000
G1 X88.03100 Y151.75800 Z5.50000 E0.75638 F2400.00000
G1 X88.94800 Y98.87200 Z5.56977 E1.74550 F2400.00000
G1 X106.93800 Y99.18400 Z5.59350 E0.59376 F2400.00000
G1 X111.86500 Y99.26900 Z5.60000 E0.16262 F2400.00000
G1 X111.98300 Y99.27100 Z5.60000 E0.00380 F2400.00000
; Layers: 34
G0 X111.98300 Y99.27100 Z5.60000 F2400.00000
G1 X111.06500 Y152.15700 Z5.66977 E1.74550 F2400.00000
G1 X88.15000 Y151.75999 Z5.70000 E0.75631 F2400.00000
G1 X89.06800 Y98.87400 Z5.76977 E1.74550 F2400.00000
G1 X106.86900 Y99.18300 Z5.79325 E0.58752 F2400.00000
G1 X111.98300 Y99.27100 Z5.80000 E0.16879 F2400.00000
G1 X112.10000 Y99.27300 Z5.80000 E0.00377 F2400.00000
; Layers: 35
G0 X112.10000 Y99.27300 Z5.80000 F2400.00000
G1 X111.18300 Y152.15900 Z5.86977 E1.74550 F2400.00000
G1 X88.27000 Y151.76199 Z5.90000 E0.75624 F2400.00000
G1 X89.18700 Y98.87600 Z5.96977 E1.74550 F2400.00000
G1 X106.79900 Y99.18100 Z5.99301 E0.58128 F2400.00000
G1 X112.10000 Y99.27300 Z6.00000 E0.17496 F2400.00000
G1 X112.21700 Y99.27500 Z6.00000 E0.00377 F2400.00000
; Layers: 36
G0 X112.21700 Y99.27500 Z6.00000 F2400.00000
G1 X111.30000 Y152.16100 Z6.06977 E1.74550 F2400.00000
G1 X88.39000 Y151.76401 Z6.10000 E0.75614 F2400.00000
G1 X89.30700 Y98.87800 Z6.16977 E1.74550 F2400.00000
G1 X106.73000 Y99.18000 Z6.19276 E0.57505 F2400.00000
G1 X112.21700 Y99.27500 Z6.20000 E0.18110 F2400.00000
G1 X112.33500 Y99.27700 Z6.20000 E0.00380 F2400.00000
; Layers: 37
G0 X112.33500 Y99.27700 Z6.20000 F2400.00000
G1 X111.41700 Y152.16299 Z6.26978 E1.74550 F2400.00000
G1 X88.51000 Y151.76601 Z6.30000 E0.75605 F2400.00000
G1 X89.42700 Y98.88000 Z6.36978 E1.74550 F2400.00000
G1 X106.66000 Y99.17900 Z6.39251 E0.56878 F2400.00000
G1 X112.33500 Y99.27700 Z6.40000 E0.18730 F2400.00000
G1 X112.45200 Y99.27900 Z6.40000 E0.00377 F2400.00000
; Layers: 38
G0 X112.45200 Y99.27900 Z6.40000 F2400.00000
G1 X111.53500 Y152.16499 Z6.46978 E1.74550 F2400.00000
G1 X88.62900 Y151.76801 Z6.50000 E0.75601 F2400.00000
G1 X89.54700 Y98.88200 Z6.56978 E1.74550 F2400.00000
G1 X106.59100 Y99.17800 Z6.59227 E0.56254 F2400.00000
G1 X112.45200 Y99.27900 Z6.60000 E0.19344 F2400.00000
G1 X112.56900 Y99.28100 Z6.60000 E0.00377 F2400.00000
; Layers: 39
G0 X112.56900 Y99.28100 Z6.60000 F2400.00000
G1 X111.65200 Y152.16701 Z6.66978 E1.74550 F2400.00000
G1 X88.74900 Y151.77000 Z6.70000 E0.75591 F2400.00000
G1 X89.66600 Y98.88400 Z6.76978 E1.74550 F2400.00000
G1 X106.52100 Y99.17700 Z6.79202 E0.55630 F2400.00000
G1 X112.56900 Y99.28100 Z6.80000 E0.19961 F2400.00000
G1 X112.68700 Y99.28300 Z6.80000 E0.00380 F2400.00000
; Layers: 40
G0 X112.68700 Y99.28300 Z6.80000 F2400.00000
G1 X111.77000 Y152.16901 Z6.86978 E1.74550 F2400.00000
G1 X88.86900 Y151.77200 Z6.90000 E0.75585 F2400.00000
G1 X89.78600 Y98.88600 Z6.96978 E1.74550 F2400.00000
G1 X106.45200 Y99.17500 Z6.99177 E0.55006 F2400.00000
G1 X112.68700 Y99.28300 Z7.00000 E0.20579 F2400.00000
G1 X112.80400 Y99.28500 Z7.00000 E0.00377 F2400.00000
; Layers: 41
G0 X112.80400 Y99.28500 Z7.00000 F2400.00000
G1 X111.88700 Y152.17101 Z7.06978 E1.74550 F2400.00000
G1 X88.98900 Y151.77400 Z7.10000 E0.75575 F2400.00000
G1 X89.90600 Y98.88800 Z7.16978 E1.74550 F2400.00000
G1 X106.38300 Y99.17400 Z7.19153 E0.54382 F2400.00000
G1 X112.80400 Y99.28500 Z7.20000 E0.21192 F2400.00000
G1 X112.92200 Y99.28800 Z7.20000 E0.00380 F2400.00000
; Layers: 42
G0 X112.92200 Y99.28800 Z7.20000 F2400.00000
G1 X112.00400 Y152.17400 Z7.26979 E1.74550 F2400.00000
G1 X89.10800 Y151.77600 Z7.30000 E0.75568 F2400.00000
G1 X90.02600 Y98.89000 Z7.36979 E1.74550 F2400.00000
G1 X106.31300 Y99.17300 Z7.39128 E0.53755 F2400.00000
G1 X112.92200 Y99.28800 Z7.40000 E0.21813 F2400.00000
G1 X113.03900 Y99.29000 Z7.40000 E0.00377 F2400.00000
; Layers: 43
G0 X113.03900 Y99.29000 Z7.40000 F2400.00000
G1 X112.12200 Y152.17599 Z7.46979 E1.74550 F2400.00000
G1 X89.22800 Y151.77800 Z7.50000 E0.75562 F2400.00000
G1 X90.14500 Y98.89200 Z7.56979 E1.74550 F2400.00000
G1 X106.24400 Y99.17200 Z7.59103 E0.53135 F2400.00000
G1 X113.03900 Y99.29000 Z7.60000 E0.22427 F2400.00000
G1 X113.15600 Y99.29200 Z7.60000 E0.00377 F2400.00000
; Layers: 44
G0 X113.15600 Y99.29200 Z7.60000 F2400.00000
G1 X112.23900 Y152.17799 Z7.66979 E1.74550 F2400.00000
G1 X89.34800 Y151.78101 Z7.70000 E0.75552 F2400.00000
G1 X90.26500 Y98.89500 Z7.76979 E1.74550 F2400.00000
G1 X106.17400 Y99.17000 Z7.79079 E0.52508 F2400.00000
G1 X113.15600 Y99.29200 Z7.80000 E0.23044 F2400.00000
G1 X113.27400 Y99.29400 Z7.80000 E0.00380 F2400.00000
; Layers: 45
G0 X113.27400 Y99.29400 Z7.80000 F2400.00000
G1 X112.35600 Y152.17999 Z7.86979 E1.74550 F2400.00000
G1 X89.46700 Y151.78300 Z7.90000 E0.75545 F2400.00000
G1 X90.38500 Y98.89700 Z7.96979 E1.74550 F2400.00000
G1 X106.10500 Y99.16900 Z7.99054 E0.51884 F2400.00000
G1 X113.27400 Y99.29400 Z8.00000 E0.23661 F2400.00000
G1 X113.39100 Y99.29600 Z8.00000 E0.00377 F2400.00000
; Layers: 46
G0 X113.39100 Y99.29600 Z8.00000 F2400.00000
G1 X112.47400 Y152.18201 Z8.06980 E1.74550 F2400.00000
G1 X89.58700 Y151.78500 Z8.10000 E0.75539 F2400.00000
G1 X90.50500 Y98.89900 Z8.16980 E1.74550 F2400.00000
G1 X106.03500 Y99.16800 Z8.19029 E0.51257 F2400.00000
G1 X113.39100 Y99.29600 Z8.20000 E0.24278 F2400.00000
G1 X113.50800 Y99.29800 Z8.20000 E0.00377 F2400.00000
; Layers: 47
G0 X113.50800 Y99.29800 Z8.20000 F2400.00000
G1 X112.59100 Y152.18401 Z8.26980 E1.74550 F2400.00000
G1 X89.70700 Y151.78700 Z8.30000 E0.75529 F2400.00000
G1 X90.62400 Y98.90100 Z8.36980 E1.74550 F2400.00000
G1 X105.96600 Y99.16700 Z8.39005 E0.50636 F2400.00000
G1 X113.50800 Y99.29800 Z8.40000 E0.24892 F2400.00000
G1 X113.62600 Y99.30000 Z8.40000 E0.00380 F2400.00000
; Layers: 48
G0 X113.62600 Y99.30000 Z8.40000 F2400.00000
G1 X112.70800 Y152.18600 Z8.46980 E1.74550 F2400.00000
G1 X89.82700 Y151.78900 Z8.50000 E0.75519 F2400.00000
G1 X90.74400 Y98.90300 Z8.56980 E1.74550 F2400.00000
G1 X105.89700 Y99.16600 Z8.58980 E0.50012 F2400.00000
G1 X113.62600 Y99.30000 Z8.60000 E0.25510 F2400.00000
G1 X113.74300 Y99.30200 Z8.60000 E0.00377 F2400.00000
; Layers: 49
G0 X113.74300 Y99.30200 Z8.60000 F2400.00000
G1 X112.82600 Y152.18800 Z8.66980 E1.74550 F2400.00000
G1 X89.94600 Y151.79100 Z8.70000 E0.75515 F2400.00000
G1 X90.86400 Y98.90500 Z8.76980 E1.74550 F2400.00000
G1 X105.82700 Y99.16400 Z8.78955 E0.49385 F2400.00000
G1 X113.74300 Y99.30200 Z8.80000 E0.26127 F2400.00000
G1 X113.86000 Y99.30400 Z8.80000 E0.00377 F2400.00000
; Layers: 50
G0 X113.86000 Y99.30400 Z8.80000 F2400.00000
G1 X112.94300 Y152.19000 Z8.86980 E1.74550 F2400.00000
G1 X90.06600 Y151.79300 Z8.90000 E0.75506 F2400.00000
G1 X90.98400 Y98.90700 Z8.96981 E1.74550 F2400.00000
G1 X105.75800 Y99.16300 Z8.98931 E0.48762 F2400.00000
G1 X113.86000 Y99.30400 Z9.00000 E0.26741 F2400.00000
G1 X113.97800 Y99.30600 Z9.00000 E0.00380 F2400.00000
; Layers: 51
G0 X113.97800 Y99.30600 Z9.00000 F2400.00000
G1 X113.06100 Y152.19200 Z9.06981 E1.74550 F2400.00000
G1 X90.18600 Y151.79500 Z9.10000 E0.75499 F2400.00000
G1 X91.10300 Y98.90900 Z9.16981 E1.74550 F2400.00000
G1 X105.68800 Y99.16200 Z9.18906 E0.48138 F2400.00000
G1 X113.97800 Y99.30600 Z9.20000 E0.27361 F2400.00000
G1 X114.09500 Y99.30800 Z9.20000 E0.00377 F2400.00000
; Layers: 52
G0 X114.09500 Y99.30800 Z9.20000 F2400.00000
G1 X113.17800 Y152.19400 Z9.26981 E1.74550 F2400.00000
G1 X90.30600 Y151.79700 Z9.30000 E0.75489 F2400.00000
G1 X91.22300 Y98.91100 Z9.36981 E1.74550 F2400.00000
G1 X105.61900 Y99.16100 Z9.38881 E0.47514 F2400.00000
G1 X114.09500 Y99.30800 Z9.40000 E0.27975 F2400.00000
; --- Helical -> LbL Transition Wedge (extrude 1 -> 0) ---
G1 X113.17800 Y152.19400 Z9.40000 E1.13624 F2400.00000
G1 X90.30600 Y151.79700 Z9.40000 E0.37744 F2400.00000
G1 X91.22300 Y98.91100 Z9.40000 E0.26349 F2400.00000
G1 X105.61900 Y99.16100 Z9.40000 E0.02658 F2400.00000
G0 X114.09500 Y99.30800 Z9.40000 F2400.00000
G1 X114.21300 Y99.31000 Z9.40000 E0.00380 F2400.00000
; Layers: 53
G0 X114.21300 Y99.31000 Z9.60000 F2400.00000
G1 X113.29500 Y152.19600 Z9.60000 E1.74550 F2400.00000
G1 X90.42500 Y151.79900 Z9.60000 E0.75482 F2400.00000
G1 X91.34300 Y98.91300 Z9.60000 E1.74550 F2400.00000
G1 X105.54900 Y99.16000 Z9.60000 E0.46887 F2400.00000
G1 X114.21300 Y99.31000 Z9.60000 E0.28595 F2400.00000
G1 X114.33000 Y99.31200 Z9.60000 E0.00377 F2400.00000
; Layers: 54
G0 X114.33000 Y99.31200 Z9.80000 F2400.00000
G1 X113.41300 Y152.19800 Z9.80000 E1.74550 F2400.00000
G1 X90.54500 Y151.80099 Z9.80000 E0.75476 F2400.00000
G1 X91.46300 Y98.91500 Z9.80000 E1.74550 F2400.00000
G1 X105.48000 Y99.15800 Z9.80000 E0.46263 F2400.00000
G1 X114.33000 Y99.31200 Z9.80000 E0.29209 F2400.00000
G1 X114.28303 Y102.02104 Z9.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 55
G0 X114.33000 Y99.31200 Z10.20000 F20000.00000
G0 X150.28101 Y99.93500 Z10.20000 F20000.00000
G0 X150.28101 Y99.93500 Z1.00000 F20000.00000
G0 X150.28101 Y99.93500 Z0.80000 F20000.00000
; Layers: 56
; --- LbL -> Helical Transition Wedge (extrude 0 -> 1) ---
G0 X150.28101 Y99.93500 Z0.70000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.47400 Y99.93900 Z0.70013 E0.00319 F2400.00000
G1 X170.71201 Y100.29000 Z0.71393 E0.38051 F2400.00000
G1 X169.79401 Y153.17599 Z0.75000 E1.30913 F2400.00000
G1 X149.36400 Y152.82100 Z0.76393 E0.55269 F2400.00000
G1 X150.28101 Y99.93500 Z0.80000 E1.74550 F2400.00000
G1 X150.16901 Y99.93400 Z0.80000 E0.00361 F2400.00000
; Layers: 57
G0 X150.16901 Y99.93400 Z0.80000 F2400.00000
G1 X150.47800 Y99.93900 Z0.80042 E0.00511 F2400.00000
G1 X170.59399 Y100.28800 Z0.82786 E0.37821 F2400.00000
G1 X169.67700 Y153.17400 Z0.90000 E1.30912 F2400.00000
G1 X149.25101 Y152.82001 Z0.92786 E0.55258 F2400.00000
G1 X150.16901 Y99.93400 Z1.00000 E1.74550 F2400.00000
G1 X150.05600 Y99.93200 Z1.00000 E0.00365 F2400.00000
; Layers: 58
G0 X150.05600 Y99.93200 Z1.00000 F2400.00000
G1 X150.48199 Y99.93900 Z1.00058 E0.01406 F2400.00000
G1 X170.47701 Y100.28600 Z1.02786 E0.65994 F2400.00000
G1 X169.55901 Y153.17200 Z1.10000 E1.74550 F2400.00000
G1 X149.13901 Y152.81799 Z1.12786 E0.67396 F2400.00000
G1 X150.05600 Y99.93200 Z1.20000 E1.74550 F2400.00000
G1 X149.94400 Y99.93000 Z1.20000 E0.00361 F2400.00000
; Layers: 59
G0 X149.94400 Y99.93000 Z1.20000 F2400.00000
G1 X150.48599 Y99.93900 Z1.20074 E0.01789 F2400.00000
G1 X170.35899 Y100.28400 Z1.22785 E0.65591 F2400.00000
G1 X169.44200 Y153.17000 Z1.30000 E1.74550 F2400.00000
G1 X149.02699 Y152.81599 Z1.32785 E0.67380 F2400.00000
G1 X149.94400 Y99.93000 Z1.40000 E1.74550 F2400.00000
G1 X149.83200 Y99.92800 Z1.40000 E0.00361 F2400.00000
; Layers: 60
G0 X149.83200 Y99.92800 Z1.40000 F2400.00000
G1 X150.49001 Y99.93900 Z1.40090 E0.02172 F2400.00000
G1 X170.24200 Y100.28200 Z1.42785 E0.65191 F2400.00000
G1 X169.32500 Y153.16800 Z1.50000 E1.74550 F2400.00000
G1 X148.91400 Y152.81400 Z1.52785 E0.67366 F2400.00000
G1 X149.83200 Y99.92800 Z1.60000 E1.74550 F2400.00000
G1 X149.71899 Y99.92600 Z1.60000 E0.00365 F2400.00000
; Layers: 61
G0 X149.71899 Y99.92600 Z1.60000 F2400.00000
G1 X150.49400 Y99.93900 Z1.60106 E0.02558 F2400.00000
G1 X170.12399 Y100.28000 Z1.62784 E0.64789 F2400.00000
G1 X169.20700 Y153.16600 Z1.70000 E1.74550 F2400.00000
G1 X148.80200 Y152.81200 Z1.72784 E0.67347 F2400.00000
G1 X149.71899 Y99.92600 Z1.80000 E1.74550 F2400.00000
G1 X149.60699 Y99.92400 Z1.80000 E0.00361 F2400.00000
; Layers: 62
G0 X149.60699 Y99.92400 Z1.80000 F2400.00000
G1 X150.49800 Y99.93900 Z1.80122 E0.02941 F2400.00000
G1 X170.00700 Y100.27800 Z1.82784 E0.64389 F2400.00000
G1 X169.09000 Y153.16400 Z1.90000 E1.74550 F2400.00000
G1 X148.69000 Y152.81000 Z1.92784 E0.67330 F2400.00000
G1 X149.60699 Y99.92400 Z2.00000 E1.74550 F2400.00000
G1 X149.49500 Y99.92200 Z2.00000 E0.00361 F2400.00000
; Layers: 63
G0 X149.49500 Y99.92200 Z2.00000 F2400.00000
G1 X150.50200 Y99.93900 Z2.00137 E0.03324 F2400.00000
G1 X169.88901 Y100.27600 Z2.02783 E0.63987 F2400.00000
G1 X168.97200 Y153.16200 Z2.10000 E1.74550 F2400.00000
G1 X148.57700 Y152.80800 Z2.12783 E0.67314 F2400.00000
G1 X149.49500 Y99.92200 Z2.20000 E1.74550 F2400.00000
G1 X149.38200 Y99.92000 Z2.20000 E0.00365 F2400.00000
; Layers: 64
G0 X149.38200 Y99.92000 Z2.20000 F2400.00000
G1 X150.50600 Y99.93900 Z2.20153 E0.03710 F2400.00000
G1 X169.77200 Y100.27400 Z2.22783 E0.63587 F2400.00000
G1 X168.85500 Y153.16000 Z2.30000 E1.74550 F2400.00000
G1 X148.46500 Y152.80600 Z2.32783 E0.67297 F2400.00000
G1 X149.38200 Y99.92000 Z2.40000 E1.74550 F2400.00000
G1 X149.27000 Y99.91800 Z2.40000 E0.00361 F2400.00000
; Layers: 65
G0 X149.27000 Y99.91800 Z2.40000 F2400.00000
G1 X150.50999 Y99.93900 Z2.40169 E0.04093 F2400.00000
G1 X169.65500 Y100.27200 Z2.42782 E0.63188 F2400.00000
G1 X168.73700 Y153.15800 Z2.50000 E1.74550 F2400.00000
G1 X148.35300 Y152.80400 Z2.52782 E0.67277 F2400.00000
G1 X149.27000 Y99.91800 Z2.60000 E1.74550 F2400.00000
G1 X149.15700 Y99.91600 Z2.60000 E0.00365 F2400.00000
; Layers: 66
G0 X149.15700 Y99.91600 Z2.60000 F2400.00000
G1 X150.51401 Y99.94000 Z2.60185 E0.04479 F2400.00000
G1 X169.53700 Y100.26900 Z2.62782 E0.62785 F2400.00000
G1 X168.62000 Y153.15500 Z2.70000 E1.74550 F2400.00000
G1 X148.24001 Y152.80200 Z2.72782 E0.67264 F2400.00000
G1 X149.15700 Y99.91600 Z2.80000 E1.74550 F2400.00000
G1 X149.04500 Y99.91400 Z2.80000 E0.00361 F2400.00000
; Layers: 67
G0 X149.04500 Y99.91400 Z2.80000 F2400.00000
G1 X150.51801 Y99.94000 Z2.80201 E0.04862 F2400.00000
G1 X169.42000 Y100.26700 Z2.82781 E0.62386 F2400.00000
G1 X168.50200 Y153.15300 Z2.90000 E1.74550 F2400.00000
G1 X148.12801 Y152.80000 Z2.92781 E0.67244 F2400.00000
G1 X149.04500 Y99.91400 Z3.00000 E1.74550 F2400.00000
G1 X148.93300 Y99.91200 Z3.00000 E0.00361 F2400.00000
; Layers: 68
G0 X148.93300 Y99.91200 Z3.00000 F2400.00000
G1 X150.52200 Y99.94000 Z3.00217 E0.05245 F2400.00000
G1 X169.30200 Y100.26500 Z3.02781 E0.61983 F2400.00000
G1 X168.38499 Y153.15100 Z3.10000 E1.74550 F2400.00000
G1 X148.01601 Y152.79800 Z3.12781 E0.67228 F2400.00000
G1 X148.93300 Y99.91200 Z3.20000 E1.74550 F2400.00000
G1 X148.82001 Y99.91000 Z3.20000 E0.00365 F2400.00000
; Layers: 69
G0 X148.82001 Y99.91000 Z3.20000 F2400.00000
G1 X150.52600 Y99.94000 Z3.20233 E0.05631 F2400.00000
G1 X169.18500 Y100.26300 Z3.22780 E0.61584 F2400.00000
G1 X168.26700 Y153.14900 Z3.30000 E1.74550 F2400.00000
G1 X147.90300 Y152.79601 Z3.32780 E0.67211 F2400.00000
G1 X148.82001 Y99.91000 Z3.40000 E1.74550 F2400.00000
G1 X148.70799 Y99.90800 Z3.40000 E0.00361 F2400.00000
; Layers: 70
G0 X148.70799 Y99.90800 Z3.40000 F2400.00000
G1 X150.53000 Y99.94000 Z3.40249 E0.06014 F2400.00000
G1 X169.06700 Y100.26100 Z3.42780 E0.61181 F2400.00000
G1 X168.14999 Y153.14700 Z3.50000 E1.74550 F2400.00000
G1 X147.79100 Y152.79401 Z3.52780 E0.67195 F2400.00000
G1 X148.70799 Y99.90800 Z3.60000 E1.74550 F2400.00000
G1 X148.59599 Y99.90600 Z3.60000 E0.00361 F2400.00000
; Layers: 71
G0 X148.59599 Y99.90600 Z3.60000 F2400.00000
G1 X150.53400 Y99.94000 Z3.60265 E0.06396 F2400.00000
G1 X168.95000 Y100.25900 Z3.62779 E0.60782 F2400.00000
G1 X168.03300 Y153.14500 Z3.70000 E1.74550 F2400.00000
G1 X147.67799 Y152.79201 Z3.72779 E0.67182 F2400.00000
G1 X148.59599 Y99.90600 Z3.80000 E1.74550 F2400.00000
G1 X148.48300 Y99.90400 Z3.80000 E0.00365 F2400.00000
; Layers: 72
G0 X148.48300 Y99.90400 Z3.80000 F2400.00000
G1 X150.53799 Y99.94000 Z3.80281 E0.06783 F2400.00000
G1 X168.83200 Y100.25700 Z3.82779 E0.60379 F2400.00000
G1 X167.91499 Y153.14301 Z3.90000 E1.74550 F2400.00000
G1 X147.56599 Y152.78999 Z3.92779 E0.67162 F2400.00000
G1 X148.48300 Y99.90400 Z4.00000 E1.74550 F2400.00000
G1 X148.37100 Y99.90200 Z4.00000 E0.00361 F2400.00000
; Layers: 73
G0 X148.37100 Y99.90200 Z4.00000 F2400.00000
G1 X150.54201 Y99.94000 Z4.00296 E0.07165 F2400.00000
G1 X168.71500 Y100.25500 Z4.02778 E0.59980 F2400.00000
G1 X167.79800 Y153.14101 Z4.10000 E1.74550 F2400.00000
G1 X147.45399 Y152.78799 Z4.12778 E0.67145 F2400.00000
G1 X148.37100 Y99.90200 Z4.20000 E1.74550 F2400.00000
G1 X148.25900 Y99.90000 Z4.20000 E0.00361 F2400.00000
; Layers: 74
G0 X148.25900 Y99.90000 Z4.20000 F2400.00000
G1 X150.54601 Y99.94000 Z4.20312 E0.07548 F2400.00000
G1 X168.59801 Y100.25300 Z4.22778 E0.59581 F2400.00000
G1 X167.67999 Y153.13901 Z4.30000 E1.74550 F2400.00000
G1 X147.34100 Y152.78600 Z4.32778 E0.67129 F2400.00000
G1 X148.25900 Y99.90000 Z4.40000 E1.74550 F2400.00000
G1 X148.14600 Y99.89800 Z4.40000 E0.00365 F2400.00000
; Layers: 75
G0 X148.14600 Y99.89800 Z4.40000 F2400.00000
G1 X150.55099 Y99.94000 Z4.40328 E0.07938 F2400.00000
G1 X168.48000 Y100.25100 Z4.42777 E0.59175 F2400.00000
G1 X167.56300 Y153.13699 Z4.50000 E1.74550 F2400.00000
G1 X147.22900 Y152.78400 Z4.52777 E0.67112 F2400.00000
G1 X148.14600 Y99.89800 Z4.60000 E1.74550 F2400.00000
G1 X148.03400 Y99.89700 Z4.60000 E0.00361 F2400.00000
; Layers: 76
G0 X148.03400 Y99.89700 Z4.60000 F2400.00000
G1 X150.55499 Y99.94000 Z4.60344 E0.08321 F2400.00000
G1 X168.36301 Y100.24900 Z4.62777 E0.58775 F2400.00000
G1 X167.44501 Y153.13499 Z4.70000 E1.74550 F2400.00000
G1 X147.11700 Y152.78300 Z4.72777 E0.67093 F2400.00000
G1 X148.03400 Y99.89700 Z4.80000 E1.74550 F2400.00000
G1 X147.92200 Y99.89500 Z4.80000 E0.00361 F2400.00000
; Layers: 77
G0 X147.92200 Y99.89500 Z4.80000 F2400.00000
G1 X150.55901 Y99.94000 Z4.80360 E0.08703 F2400.00000
G1 X168.24500 Y100.24700 Z4.82776 E0.58373 F2400.00000
G1 X167.32800 Y153.13300 Z4.90000 E1.74550 F2400.00000
G1 X147.00400 Y152.78101 Z4.92776 E0.67079 F2400.00000
G1 X147.92200 Y99.89500 Z5.00000 E1.74550 F2400.00000
G1 X147.80901 Y99.89300 Z5.00000 E0.00365 F2400.00000
; Layers: 78
G0 X147.80901 Y99.89300 Z5.00000 F2400.00000
G1 X150.56300 Y99.94000 Z5.00376 E0.09090 F2400.00000
G1 X168.12801 Y100.24500 Z5.02776 E0.57973 F2400.00000
G1 X167.21001 Y153.13100 Z5.10000 E1.74550 F2400.00000
G1 X146.89200 Y152.77901 Z5.12776 E0.67060 F2400.00000
G1 X147.80901 Y99.89300 Z5.20000 E1.74550 F2400.00000
G1 X147.69701 Y99.89100 Z5.20000 E0.00361 F2400.00000
; Layers: 79
G0 X147.69701 Y99.89100 Z5.20000 F2400.00000
G1 X150.56700 Y99.94000 Z5.20392 E0.09472 F2400.00000
G1 X168.00999 Y100.24300 Z5.22775 E0.57571 F2400.00000
G1 X167.09300 Y153.12900 Z5.30000 E1.74550 F2400.00000
G1 X146.78000 Y152.77699 Z5.32775 E0.67043 F2400.00000
G1 X147.69701 Y99.89100 Z5.40000 E1.74550 F2400.00000
G1 X147.58501 Y99.88900 Z5.40000 E0.00361 F2400.00000
; Layers: 80
G0 X147.58501 Y99.88900 Z5.40000 F2400.00000
G1 X150.57100 Y99.94100 Z5.40408 E0.09855 F2400.00000
G1 X167.89301 Y100.24100 Z5.42775 E0.57171 F2400.00000
G1 X166.97600 Y153.12700 Z5.50000 E1.74550 F2400.00000
G1 X146.66701 Y152.77499 Z5.52775 E0.67030 F2400.00000
G1 X147.58501 Y99.88900 Z5.60000 E1.74550 F2400.00000
G1 X147.47200 Y99.88700 Z5.60000 E0.00365 F2400.00000
; Layers: 81
G0 X147.47200 Y99.88700 Z5.60000 F2400.00000
G1 X150.57500 Y99.94100 Z5.60424 E0.10241 F2400.00000
G1 X167.77499 Y100.23900 Z5.62774 E0.56769 F2400.00000
G1 X166.85800 Y153.12500 Z5.70000 E1.74550 F2400.00000
G1 X146.55499 Y152.77299 Z5.72774 E0.67010 F2400.00000
G1 X147.47200 Y99.88700 Z5.80000 E1.74550 F2400.00000
G1 X147.36000 Y99.88500 Z5.80000 E0.00361 F2400.00000
; Layers: 82
G0 X147.36000 Y99.88500 Z5.80000 F2400.00000
G1 X150.57899 Y99.94100 Z5.80440 E0.10624 F2400.00000
G1 X167.65800 Y100.23700 Z5.82774 E0.56369 F2400.00000
G1 X166.74100 Y153.12300 Z5.90000 E1.74550 F2400.00000
G1 X146.44299 Y152.77100 Z5.92774 E0.66994 F2400.00000
G1 X147.36000 Y99.88500 Z6.00000 E1.74550 F2400.00000
G1 X147.24699 Y99.88300 Z6.00000 E0.00365 F2400.00000
; Layers: 83
G0 X147.24699 Y99.88300 Z6.00000 F2400.00000
G1 X150.58299 Y99.94100 Z6.00456 E0.11010 F2400.00000
G1 X167.53999 Y100.23500 Z6.02773 E0.55967 F2400.00000
G1 X166.62300 Y153.12100 Z6.10000 E1.74550 F2400.00000
G1 X146.33000 Y152.76900 Z6.12773 E0.66977 F2400.00000
G1 X147.24699 Y99.88300 Z6.20000 E1.74550 F2400.00000
G1 X147.13499 Y99.88100 Z6.20000 E0.00361 F2400.00000
; Layers: 84
G0 X147.13499 Y99.88100 Z6.20000 F2400.00000
G1 X150.58701 Y99.94100 Z6.20472 E0.11393 F2400.00000
G1 X167.42300 Y100.23300 Z6.22773 E0.55567 F2400.00000
G1 X166.50600 Y153.11900 Z6.30000 E1.74550 F2400.00000
G1 X146.21800 Y152.76700 Z6.32773 E0.66961 F2400.00000
G1 X147.13499 Y99.88100 Z6.40000 E1.74550 F2400.00000
G1 X147.02299 Y99.87900 Z6.40000 E0.00361 F2400.00000
; Layers: 85
G0 X147.02299 Y99.87900 Z6.40000 F2400.00000
G1 X150.59100 Y99.94100 Z6.40488 E0.11776 F2400.00000
G1 X167.30600 Y100.23100 Z6.42772 E0.55168 F2400.00000
G1 X166.38800 Y153.11700 Z6.50000 E1.74550 F2400.00000
G1 X146.10500 Y152.76500 Z6.52772 E0.66944 F2400.00000
G1 X147.02299 Y99.87900 Z6.60000 E1.74550 F2400.00000
G1 X146.91000 Y99.87700 Z6.60000 E0.00365 F2400.00000
; Layers: 86
G0 X146.91000 Y99.87700 Z6.60000 F2400.00000
G1 X150.59500 Y99.94100 Z6.60504 E0.12162 F2400.00000
G1 X167.18800 Y100.22900 Z6.62772 E0.54765 F2400.00000
G1 X166.27100 Y153.11501 Z6.70000 E1.74550 F2400.00000
G1 X145.99300 Y152.76300 Z6.72772 E0.66928 F2400.00000
G1 X146.91000 Y99.87700 Z6.80000 E1.74550 F2400.00000
G1 X146.79800 Y99.87500 Z6.80000 E0.00361 F2400.00000
; Layers: 87
G0 X146.79800 Y99.87500 Z6.80000 F2400.00000
G1 X150.59900 Y99.94100 Z6.80520 E0.12545 F2400.00000
G1 X167.07100 Y100.22700 Z6.82771 E0.54366 F2400.00000
G1 X166.15300 Y153.11301 Z6.90000 E1.74550 F2400.00000
G1 X145.88100 Y152.76100 Z6.92771 E0.66908 F2400.00000
G1 X146.79800 Y99.87500 Z7.00000 E1.74550 F2400.00000
G1 X146.68600 Y99.87300 Z7.00000 E0.00361 F2400.00000
; Layers: 88
G0 X146.68600 Y99.87300 Z7.00000 F2400.00000
G1 X150.60300 Y99.94100 Z7.00535 E0.12928 F2400.00000
G1 X166.95300 Y100.22500 Z7.02770 E0.53963 F2400.00000
G1 X166.03600 Y153.11099 Z7.10000 E1.74550 F2400.00000
G1 X145.76801 Y152.75900 Z7.12771 E0.66895 F2400.00000
G1 X146.68600 Y99.87300 Z7.20000 E1.74550 F2400.00000
G1 X146.57300 Y99.87100 Z7.20000 E0.00365 F2400.00000
; Layers: 89
G0 X146.57300 Y99.87100 Z7.20000 F2400.00000
G1 X150.60699 Y99.94100 Z7.20551 E0.13314 F2400.00000
G1 X166.83600 Y100.22300 Z7.22770 E0.53564 F2400.00000
G1 X165.91800 Y153.10899 Z7.30000 E1.74550 F2400.00000
G1 X145.65601 Y152.75700 Z7.32770 E0.66875 F2400.00000
G1 X146.57300 Y99.87100 Z7.40000 E1.74550 F2400.00000
G1 X146.46100 Y99.86900 Z7.40000 E0.00361 F2400.00000
; Layers: 90
G0 X146.46100 Y99.86900 Z7.40000 F2400.00000
G1 X150.61099 Y99.94100 Z7.40567 E0.13697 F2400.00000
G1 X166.71800 Y100.22100 Z7.42769 E0.53161 F2400.00000
G1 X165.80099 Y153.10699 Z7.50000 E1.74550 F2400.00000
G1 X145.54401 Y152.75500 Z7.52769 E0.66858 F2400.00000
G1 X146.46100 Y99.86900 Z7.60000 E1.74550 F2400.00000
G1 X146.34900 Y99.86700 Z7.60000 E0.00361 F2400.00000
; Layers: 91
G0 X146.34900 Y99.86700 Z7.60000 F2400.00000
G1 X150.61501 Y99.94100 Z7.60583 E0.14080 F2400.00000
G1 X166.60100 Y100.21900 Z7.62769 E0.52762 F2400.00000
G1 X165.68401 Y153.10500 Z7.70000 E1.74550 F2400.00000
G1 X145.43100 Y152.75301 Z7.72769 E0.66845 F2400.00000
G1 X146.34900 Y99.86700 Z7.80000 E1.74550 F2400.00000
G1 X146.23599 Y99.86500 Z7.80000 E0.00365 F2400.00000
; Layers: 92
G0 X146.23599 Y99.86500 Z7.80000 F2400.00000
G1 X150.61900 Y99.94100 Z7.80599 E0.14466 F2400.00000
G1 X166.48300 Y100.21700 Z7.82769 E0.52359 F2400.00000
G1 X165.56599 Y153.10300 Z7.90000 E1.74550 F2400.00000
G1 X145.31900 Y152.75101 Z7.92769 E0.66825 F2400.00000
G1 X146.23599 Y99.86500 Z8.00000 E1.74550 F2400.00000
G1 X146.12399 Y99.86300 Z8.00000 E0.00361 F2400.00000
; Layers: 93
G0 X146.12399 Y99.86300 Z8.00000 F2400.00000
G1 X150.62300 Y99.94100 Z8.00615 E0.14849 F2400.00000
G1 X166.36600 Y100.21400 Z8.02768 E0.51960 F2400.00000
G1 X165.44901 Y153.10001 Z8.10000 E1.74550 F2400.00000
G1 X145.20700 Y152.74899 Z8.12768 E0.66809 F2400.00000
G1 X146.12399 Y99.86300 Z8.20000 E1.74550 F2400.00000
G1 X146.01199 Y99.86100 Z8.20000 E0.00361 F2400.00000
; Layers: 94
G0 X146.01199 Y99.86100 Z8.20000 F2400.00000
G1 X150.62700 Y99.94200 Z8.20631 E0.15232 F2400.00000
G1 X166.24800 Y100.21200 Z8.22767 E0.51557 F2400.00000
G1 X165.33099 Y153.09801 Z8.30000 E1.74550 F2400.00000
G1 X145.09399 Y152.74699 Z8.32767 E0.66792 F2400.00000
G1 X146.01199 Y99.86100 Z8.40000 E1.74550 F2400.00000
G1 X145.89900 Y99.85900 Z8.40000 E0.00365 F2400.00000
; Layers: 95
G0 X145.89900 Y99.85900 Z8.40000 F2400.00000
G1 X150.63100 Y99.94200 Z8.40647 E0.15618 F2400.00000
G1 X166.13100 Y100.21000 Z8.42767 E0.51158 F2400.00000
G1 X165.21400 Y153.09599 Z8.50000 E1.74550 F2400.00000
G1 X144.98199 Y152.74500 Z8.52767 E0.66776 F2400.00000
G1 X145.89900 Y99.85900 Z8.60000 E1.74550 F2400.00000
G1 X145.78700 Y99.85800 Z8.60000 E0.00361 F2400.00000
; Layers: 96
G0 X145.78700 Y99.85800 Z8.60000 F2400.00000
G1 X150.63499 Y99.94200 Z8.60663 E0.16001 F2400.00000
G1 X166.01401 Y100.20800 Z8.62767 E0.50758 F2400.00000
G1 X165.09599 Y153.09399 Z8.70000 E1.74550 F2400.00000
G1 X144.87000 Y152.74400 Z8.72767 E0.66756 F2400.00000
G1 X145.78700 Y99.85800 Z8.80000 E1.74550 F2400.00000
G1 X145.67400 Y99.85600 Z8.80000 E0.00365 F2400.00000
; Layers: 97
G0 X145.67400 Y99.85600 Z8.80000 F2400.00000
G1 X150.63901 Y99.94200 Z8.80679 E0.16387 F2400.00000
G1 X165.89600 Y100.20600 Z8.82766 E0.50356 F2400.00000
G1 X164.97900 Y153.09200 Z8.90000 E1.74550 F2400.00000
G1 X144.75700 Y152.74200 Z8.92766 E0.66743 F2400.00000
G1 X145.67400 Y99.85600 Z9.00000 E1.74550 F2400.00000
G1 X145.56200 Y99.85400 Z9.00000 E0.00361 F2400.00000
; Layers: 98
G0 X145.56200 Y99.85400 Z9.00000 F2400.00000
G1 X150.64301 Y99.94200 Z9.00695 E0.16770 F2400.00000
G1 X165.77901 Y100.20400 Z9.02766 E0.49956 F2400.00000
G1 X164.86099 Y153.09000 Z9.10000 E1.74550 F2400.00000
G1 X144.64500 Y152.74001 Z9.12765 E0.66723 F2400.00000
G1 X145.56200 Y99.85400 Z9.20000 E1.74550 F2400.00000
G1 X145.45000 Y99.85200 Z9.20000 E0.00361 F2400.00000
; Layers: 99
G0 X145.45000 Y99.85200 Z9.20000 F2400.00000
G1 X150.64700 Y99.94200 Z9.20711 E0.17153 F2400.00000
G1 X165.66100 Y100.20200 Z9.22765 E0.49554 F2400.00000
G1 X164.74400 Y153.08800 Z9.30000 E1.74550 F2400.00000
G1 X144.53200 Y152.73801 Z9.32765 E0.66710 F2400.00000
G1 X145.45000 Y99.85200 Z9.40000 E1.74550 F2400.00000
G1 X145.33701 Y99.85000 Z9.40000 E0.00365 F2400.00000
; Layers: 100
G0 X145.33701 Y99.85000 Z9.40000 F2400.00000
G1 X150.65100 Y99.94200 Z9.40727 E0.17539 F2400.00000
G1 X165.54401 Y100.20000 Z9.42765 E0.49154 F2400.00000
G1 X164.62601 Y153.08600 Z9.50000 E1.74550 F2400.00000
G1 X144.42000 Y152.73599 Z9.52765 E0.66690 F2400.00000
G1 X145.33701 Y99.85000 Z9.60000 E1.74550 F2400.00000
; --- Helical -> LbL Transition Wedge (extrude 1 -> 0) ---
G1 X150.65100 Y99.94200 Z9.60000 E0.16901 F2400.00000
G1 X165.54401 Y100.20000 Z9.60000 E0.42360 F2400.00000
G1 X164.62601 Y153.08600 Z9.60000 E0.87274 F2400.00000
G1 X144.42000 Y152.73599 Z9.60000 E0.24127 F2400.00000
G0 X145.33701 Y99.85000 Z9.60000 F2400.00000
G1 X145.22501 Y99.84800 Z9.60000 E0.00361 F2400.00000
; Layers: 101
G0 X145.22501 Y99.84800 Z9.80000 F2400.00000
G1 X150.65500 Y99.94200 Z9.80000 E0.17922 F2400.00000
G1 X165.42599 Y100.19800 Z9.80000 E0.48752 F2400.00000
G1 X164.50900 Y153.08400 Z9.80000 E1.74550 F2400.00000
G1 X144.30800 Y152.73399 Z9.80000 E0.66673 F2400.00000
G1 X145.22501 Y99.84800 Z9.80000 E1.74550 F2400.00000
G1 X145.11301 Y99.84600 Z9.80000 E0.00361 F2400.00000
; Layers: 102
G0 X145.11301 Y99.84600 Z10.00000 F2400.00000
G1 X150.65900 Y99.94200 Z10.00000 E0.18305 F2400.00000
G1 X165.30901 Y100.19600 Z10.00000 E0.48352 F2400.00000
G1 X164.39200 Y153.08200 Z10.00000 E1.74550 F2400.00000
G1 X144.19501 Y152.73199 Z10.00000 E0.66660 F2400.00000
G1 X145.11301 Y99.84600 Z10.00000 E1.74550 F2400.00000
G1 X147.82205 Y99.89289 Z10.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 103
G0 X145.11301 Y99.84600 Z10.40000 F20000.00000
G0 X114.44700 Y99.31400 Z10.40000 F20000.00000
G0 X114.44700 Y99.31400 Z10.20000 F20000.00000
G0 X114.44700 Y99.31400 Z10.00000 F20000.00000
; Layers: 104
G0 X114.44700 Y99.31400 Z10.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.53000 Y152.20000 Z10.00000 E1.74550 F2400.00000
G1 X90.66500 Y151.80299 Z10.00000 E0.75466 F2400.00000
G1 X91.58200 Y98.91700 Z10.00000 E1.74550 F2400.00000
G1 X105.41100 Y99.15700 Z10.00000 E0.45643 F2400.00000
G1 X114.44700 Y99.31400 Z10.00000 E0.29823 F2400.00000
G1 X114.56500 Y99.31600 Z10.00000 E0.00380 F2400.00000
; Layers: 105
G0 X114.56500 Y99.31600 Z10.20000 F2400.00000
G1 X113.64700 Y152.20200 Z10.20000 E1.74550 F2400.00000
G1 X90.78500 Y151.80499 Z10.20000 E0.75456 F2400.00000
G1 X91.70200 Y98.91900 Z10.20000 E1.74550 F2400.00000
G1 X105.34100 Y99.15600 Z10.20000 E0.45015 F2400.00000
G1 X114.56500 Y99.31600 Z10.20000 E0.30444 F2400.00000
G1 X114.51798 Y102.02504 Z10.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 106
G0 X114.56500 Y99.31600 Z10.60000 F20000.00000
G0 X145.00000 Y99.84400 Z10.60000 F20000.00000
G0 X145.00000 Y99.84400 Z10.40000 F20000.00000
G0 X145.00000 Y99.84400 Z10.20000 F20000.00000
; Layers: 107
G0 X145.00000 Y99.84400 Z10.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.66299 Y99.94200 Z10.20000 E0.18691 F2400.00000
G1 X165.19099 Y100.19400 Z10.20000 E0.47950 F2400.00000
G1 X164.27400 Y153.08000 Z10.20000 E1.74550 F2400.00000
G1 X144.08299 Y152.73000 Z10.20000 E0.66640 F2400.00000
G1 X145.00000 Y99.84400 Z10.20000 E1.74550 F2400.00000
G1 X144.88800 Y99.84200 Z10.20000 E0.00361 F2400.00000
; Layers: 108
G0 X144.88800 Y99.84200 Z10.40000 F2400.00000
G1 X150.66701 Y99.94200 Z10.40000 E0.19074 F2400.00000
G1 X165.07401 Y100.19200 Z10.40000 E0.47550 F2400.00000
G1 X164.15700 Y153.07800 Z10.40000 E1.74550 F2400.00000
G1 X143.97099 Y152.72800 Z10.40000 E0.66624 F2400.00000
G1 X144.88800 Y99.84200 Z10.40000 E1.74550 F2400.00000
G1 X147.59704 Y99.88888 Z10.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 109
G0 X144.88800 Y99.84200 Z10.80000 F20000.00000
G0 X114.68200 Y99.31800 Z10.80000 F20000.00000
G0 X114.68200 Y99.31800 Z10.60000 F20000.00000
G0 X114.68200 Y99.31800 Z10.40000 F20000.00000
; Layers: 110
G0 X114.68200 Y99.31800 Z10.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X113.76500 Y152.20399 Z10.40000 E1.74550 F2400.00000
G1 X90.90400 Y151.80800 Z10.40000 E0.75453 F2400.00000
G1 X91.82200 Y98.92200 Z10.40000 E1.74550 F2400.00000
G1 X105.27200 Y99.15500 Z10.40000 E0.44392 F2400.00000
G1 X114.68200 Y99.31800 Z10.40000 E0.31058 F2400.00000
G1 X114.79900 Y99.32000 Z10.40000 E0.00377 F2400.00000
; Layers: 111
G0 X114.79900 Y99.32000 Z10.60000 F2400.00000
G1 X113.88200 Y152.20599 Z10.60000 E1.74550 F2400.00000
G1 X91.02400 Y151.81000 Z10.60000 E0.75443 F2400.00000
G1 X91.94100 Y98.92400 Z10.60000 E1.74550 F2400.00000
G1 X105.20200 Y99.15400 Z10.60000 E0.43768 F2400.00000
G1 X114.79900 Y99.32000 Z10.60000 E0.31675 F2400.00000
G1 X114.75203 Y102.02904 Z10.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 112
G0 X114.79900 Y99.32000 Z11.00000 F20000.00000
G0 X144.77600 Y99.84000 Z11.00000 F20000.00000
G0 X144.77600 Y99.84000 Z10.80000 F20000.00000
G0 X144.77600 Y99.84000 Z10.60000 F20000.00000
; Layers: 113
G0 X144.77600 Y99.84000 Z10.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.67200 Y99.94200 Z10.60000 E0.19460 F2400.00000
G1 X164.95599 Y100.19000 Z10.60000 E0.47144 F2400.00000
G1 X164.03900 Y153.07600 Z10.60000 E1.74550 F2400.00000
G1 X143.85800 Y152.72600 Z10.60000 E0.66607 F2400.00000
G1 X144.77600 Y99.84000 Z10.60000 E1.74550 F2400.00000
G1 X144.66299 Y99.83800 Z10.60000 E0.00365 F2400.00000
; Layers: 114
G0 X144.66299 Y99.83800 Z10.80000 F2400.00000
G1 X150.67599 Y99.94200 Z10.80000 E0.19846 F2400.00000
G1 X164.83900 Y100.18800 Z10.80000 E0.46745 F2400.00000
G1 X163.92200 Y153.07401 Z10.80000 E1.74550 F2400.00000
G1 X143.74600 Y152.72400 Z10.80000 E0.66591 F2400.00000
G1 X144.66299 Y99.83800 Z10.80000 E1.74550 F2400.00000
G1 X147.37204 Y99.88485 Z10.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 115
G0 X144.66299 Y99.83800 Z11.20000 F20000.00000
G0 X114.91700 Y99.32200 Z11.20000 F20000.00000
G0 X114.91700 Y99.32200 Z11.00000 F20000.00000
G0 X114.91700 Y99.32200 Z10.80000 F20000.00000
; Layers: 116
G0 X114.91700 Y99.32200 Z10.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.00000 Y152.20799 Z10.80000 E1.74550 F2400.00000
G1 X91.14400 Y151.81200 Z10.80000 E0.75436 F2400.00000
G1 X92.06100 Y98.92600 Z10.80000 E1.74550 F2400.00000
G1 X105.13300 Y99.15200 Z10.80000 E0.43144 F2400.00000
G1 X114.91700 Y99.32200 Z10.80000 E0.32292 F2400.00000
G1 X115.03400 Y99.32400 Z10.80000 E0.00377 F2400.00000
; Layers: 117
G0 X115.03400 Y99.32400 Z11.00000 F2400.00000
G1 X114.11700 Y152.21001 Z11.00000 E1.74550 F2400.00000
G1 X91.26400 Y151.81400 Z11.00000 E0.75426 F2400.00000
G1 X92.18100 Y98.92800 Z11.00000 E1.74550 F2400.00000
G1 X105.06300 Y99.15100 Z11.00000 E0.42517 F2400.00000
G1 X115.03400 Y99.32400 Z11.00000 E0.32909 F2400.00000
G1 X114.98702 Y102.03304 Z11.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 118
G0 X115.03400 Y99.32400 Z11.40000 F20000.00000
G0 X144.55099 Y99.83600 Z11.40000 F20000.00000
G0 X144.55099 Y99.83600 Z11.20000 F20000.00000
G0 X144.55099 Y99.83600 Z11.00000 F20000.00000
; Layers: 119
G0 X144.55099 Y99.83600 Z11.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.67999 Y99.94200 Z11.00000 E0.20229 F2400.00000
G1 X164.72200 Y100.18600 Z11.00000 E0.46346 F2400.00000
G1 X163.80400 Y153.07201 Z11.00000 E1.74550 F2400.00000
G1 X143.63400 Y152.72200 Z11.00000 E0.66571 F2400.00000
G1 X144.55099 Y99.83600 Z11.00000 E1.74550 F2400.00000
G1 X144.43900 Y99.83400 Z11.00000 E0.00361 F2400.00000
; Layers: 120
G0 X144.43900 Y99.83400 Z11.20000 F2400.00000
G1 X150.68401 Y99.94200 Z11.20000 E0.20612 F2400.00000
G1 X164.60400 Y100.18400 Z11.20000 E0.45943 F2400.00000
G1 X163.68700 Y153.07001 Z11.20000 E1.74550 F2400.00000
G1 X143.52100 Y152.72000 Z11.20000 E0.66558 F2400.00000
G1 X144.43900 Y99.83400 Z11.20000 E1.74550 F2400.00000
G1 X147.14804 Y99.88085 Z11.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 121
G0 X144.43900 Y99.83400 Z11.60000 F20000.00000
G0 X115.15200 Y99.32600 Z11.60000 F20000.00000
G0 X115.15200 Y99.32600 Z11.40000 F20000.00000
G0 X115.15200 Y99.32600 Z11.20000 F20000.00000
; Layers: 122
G0 X115.15200 Y99.32600 Z11.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.23400 Y152.21201 Z11.20000 E1.74550 F2400.00000
G1 X91.38300 Y151.81599 Z11.20000 E0.75420 F2400.00000
G1 X92.30100 Y98.93000 Z11.20000 E1.74550 F2400.00000
G1 X104.99400 Y99.15000 Z11.20000 E0.41893 F2400.00000
G1 X115.15200 Y99.32600 Z11.20000 E0.33526 F2400.00000
G1 X115.26900 Y99.32800 Z11.20000 E0.00377 F2400.00000
; Layers: 123
G0 X115.26900 Y99.32800 Z11.40000 F2400.00000
G1 X114.35200 Y152.21400 Z11.40000 E1.74550 F2400.00000
G1 X91.50300 Y151.81799 Z11.40000 E0.75413 F2400.00000
G1 X92.42000 Y98.93200 Z11.40000 E1.74550 F2400.00000
G1 X104.92500 Y99.14900 Z11.40000 E0.41273 F2400.00000
G1 X115.26900 Y99.32800 Z11.40000 E0.34140 F2400.00000
G1 X115.22202 Y102.03704 Z11.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 124
G0 X115.26900 Y99.32800 Z11.80000 F20000.00000
G0 X144.32600 Y99.83200 Z11.80000 F20000.00000
G0 X144.32600 Y99.83200 Z11.60000 F20000.00000
G0 X144.32600 Y99.83200 Z11.40000 F20000.00000
; Layers: 125
G0 X144.32600 Y99.83200 Z11.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.68800 Y99.94300 Z11.40000 E0.20998 F2400.00000
G1 X164.48700 Y100.18200 Z11.40000 E0.45544 F2400.00000
G1 X163.56900 Y153.06799 Z11.40000 E1.74550 F2400.00000
G1 X143.40900 Y152.71800 Z11.40000 E0.66538 F2400.00000
G1 X144.32600 Y99.83200 Z11.40000 E1.74550 F2400.00000
G1 X144.21400 Y99.83000 Z11.40000 E0.00361 F2400.00000
; Layers: 126
G0 X144.21400 Y99.83000 Z11.60000 F2400.00000
G1 X150.69200 Y99.94300 Z11.60000 E0.21381 F2400.00000
G1 X164.36900 Y100.18000 Z11.60000 E0.45141 F2400.00000
G1 X163.45200 Y153.06599 Z11.60000 E1.74550 F2400.00000
G1 X143.29700 Y152.71600 Z11.60000 E0.66522 F2400.00000
G1 X144.21400 Y99.83000 Z11.60000 E1.74550 F2400.00000
G1 X146.92304 Y99.87726 Z11.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 127
G0 X144.21400 Y99.83000 Z12.00000 F20000.00000
G0 X115.38600 Y99.33000 Z12.00000 F20000.00000
G0 X115.38600 Y99.33000 Z11.80000 F20000.00000
G0 X115.38600 Y99.33000 Z11.60000 F20000.00000
; Layers: 128
G0 X115.38600 Y99.33000 Z11.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.46900 Y152.21600 Z11.60000 E1.74550 F2400.00000
G1 X91.62300 Y151.82001 Z11.60000 E0.75403 F2400.00000
G1 X92.54000 Y98.93400 Z11.60000 E1.74550 F2400.00000
G1 X104.85500 Y99.14800 Z11.60000 E0.40646 F2400.00000
G1 X115.38600 Y99.33000 Z11.60000 E0.34757 F2400.00000
G1 X115.50400 Y99.33200 Z11.60000 E0.00380 F2400.00000
; Layers: 129
G0 X115.50400 Y99.33200 Z11.80000 F2400.00000
G1 X114.58600 Y152.21800 Z11.80000 E1.74550 F2400.00000
G1 X91.74300 Y151.82201 Z11.80000 E0.75393 F2400.00000
G1 X92.66000 Y98.93600 Z11.80000 E1.74550 F2400.00000
G1 X104.78600 Y99.14600 Z11.80000 E0.40022 F2400.00000
G1 X115.50400 Y99.33200 Z11.80000 E0.35375 F2400.00000
G1 X115.45697 Y102.04104 Z11.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 130
G0 X115.50400 Y99.33200 Z12.20000 F20000.00000
G0 X144.10100 Y99.82800 Z12.20000 F20000.00000
G0 X144.10100 Y99.82800 Z12.00000 F20000.00000
G0 X144.10100 Y99.82800 Z11.80000 F20000.00000
; Layers: 131
G0 X144.10100 Y99.82800 Z11.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.69600 Y99.94300 Z11.80000 E0.21767 F2400.00000
G1 X164.25200 Y100.17800 Z11.80000 E0.44742 F2400.00000
G1 X163.33400 Y153.06400 Z11.80000 E1.74550 F2400.00000
G1 X143.18401 Y152.71400 Z11.80000 E0.66505 F2400.00000
G1 X144.10100 Y99.82800 Z11.80000 E1.74550 F2400.00000
G1 X143.98900 Y99.82600 Z11.80000 E0.00361 F2400.00000
; Layers: 132
G0 X143.98900 Y99.82600 Z12.00000 F2400.00000
G1 X150.70000 Y99.94300 Z12.00000 E0.22150 F2400.00000
G1 X164.13400 Y100.17600 Z12.00000 E0.44339 F2400.00000
G1 X163.21700 Y153.06200 Z12.00000 E1.74550 F2400.00000
G1 X143.07201 Y152.71201 Z12.00000 E0.66488 F2400.00000
G1 X143.98900 Y99.82600 Z12.00000 E1.74550 F2400.00000
G1 X146.69803 Y99.87323 Z12.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 133
G0 X143.98900 Y99.82600 Z12.40000 F20000.00000
G0 X115.62100 Y99.33400 Z12.40000 F20000.00000
G0 X115.62100 Y99.33400 Z12.20000 F20000.00000
G0 X115.62100 Y99.33400 Z12.00000 F20000.00000
; Layers: 134
G0 X115.62100 Y99.33400 Z12.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.70400 Y152.22000 Z12.00000 E1.74550 F2400.00000
G1 X91.86200 Y151.82401 Z12.00000 E0.75390 F2400.00000
G1 X92.78000 Y98.93800 Z12.00000 E1.74550 F2400.00000
G1 X104.71600 Y99.14500 Z12.00000 E0.39395 F2400.00000
G1 X115.62100 Y99.33400 Z12.00000 E0.35992 F2400.00000
G1 X115.73800 Y99.33600 Z12.00000 E0.00377 F2400.00000
; Layers: 135
G0 X115.73800 Y99.33600 Z12.20000 F2400.00000
G1 X114.82100 Y152.22200 Z12.20000 E1.74550 F2400.00000
G1 X91.98200 Y151.82600 Z12.20000 E0.75380 F2400.00000
G1 X92.89900 Y98.94000 Z12.20000 E1.74550 F2400.00000
G1 X104.64700 Y99.14400 Z12.20000 E0.38774 F2400.00000
G1 X115.73800 Y99.33600 Z12.20000 E0.36606 F2400.00000
G1 X115.69103 Y102.04504 Z12.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 136
G0 X115.73800 Y99.33600 Z12.60000 F20000.00000
G0 X143.87700 Y99.82400 Z12.60000 F20000.00000
G0 X143.87700 Y99.82400 Z12.40000 F20000.00000
G0 X143.87700 Y99.82400 Z12.20000 F20000.00000
; Layers: 137
G0 X143.87700 Y99.82400 Z12.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.70399 Y99.94300 Z12.20000 E0.22533 F2400.00000
G1 X164.01700 Y100.17400 Z12.20000 E0.43940 F2400.00000
G1 X163.10001 Y153.06000 Z12.20000 E1.74550 F2400.00000
G1 X142.95900 Y152.71001 Z12.20000 E0.66475 F2400.00000
G1 X143.87700 Y99.82400 Z12.20000 E1.74550 F2400.00000
G1 X143.76401 Y99.82200 Z12.20000 E0.00365 F2400.00000
; Layers: 138
G0 X143.76401 Y99.82200 Z12.40000 F2400.00000
G1 X150.70799 Y99.94300 Z12.40000 E0.22919 F2400.00000
G1 X163.89900 Y100.17200 Z12.40000 E0.43537 F2400.00000
G1 X162.98199 Y153.05800 Z12.40000 E1.74550 F2400.00000
G1 X142.84700 Y152.70799 Z12.40000 E0.66456 F2400.00000
G1 X143.76401 Y99.82200 Z12.40000 E1.74550 F2400.00000
G1 X146.47304 Y99.86920 Z12.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 139
G0 X143.76401 Y99.82200 Z12.80000 F20000.00000
G0 X115.85600 Y99.33800 Z12.80000 F20000.00000
G0 X115.85600 Y99.33800 Z12.60000 F20000.00000
G0 X115.85600 Y99.33800 Z12.40000 F20000.00000
; Layers: 140
G0 X115.85600 Y99.33800 Z12.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X114.93800 Y152.22400 Z12.40000 E1.74550 F2400.00000
G1 X92.10200 Y151.82800 Z12.40000 E0.75370 F2400.00000
G1 X93.01900 Y98.94200 Z12.40000 E1.74550 F2400.00000
G1 X104.57700 Y99.14300 Z12.40000 E0.38147 F2400.00000
G1 X115.85600 Y99.33800 Z12.40000 E0.37226 F2400.00000
G1 X115.97300 Y99.34000 Z12.40000 E0.00377 F2400.00000
; Layers: 141
G0 X115.97300 Y99.34000 Z12.60000 F2400.00000
G1 X115.05600 Y152.22600 Z12.60000 E1.74550 F2400.00000
G1 X92.22200 Y151.83000 Z12.60000 E0.75364 F2400.00000
G1 X93.13900 Y98.94400 Z12.60000 E1.74550 F2400.00000
G1 X104.50800 Y99.14200 Z12.60000 E0.37523 F2400.00000
G1 X115.97300 Y99.34000 Z12.60000 E0.37840 F2400.00000
G1 X115.92603 Y102.04904 Z12.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 142
G0 X115.97300 Y99.34000 Z13.00000 F20000.00000
G0 X143.65199 Y99.82100 Z13.00000 F20000.00000
G0 X143.65199 Y99.82100 Z12.80000 F20000.00000
G0 X143.65199 Y99.82100 Z12.60000 F20000.00000
; Layers: 143
G0 X143.65199 Y99.82100 Z12.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.71201 Y99.94300 Z12.60000 E0.23302 F2400.00000
G1 X163.78200 Y100.17000 Z12.60000 E0.43137 F2400.00000
G1 X162.86501 Y153.05600 Z12.60000 E1.74550 F2400.00000
G1 X142.73500 Y152.70700 Z12.60000 E0.66439 F2400.00000
G1 X143.65199 Y99.82100 Z12.60000 E1.74550 F2400.00000
G1 X143.53999 Y99.81900 Z12.60000 E0.00361 F2400.00000
; Layers: 144
G0 X143.53999 Y99.81900 Z12.80000 F2400.00000
G1 X150.71600 Y99.94300 Z12.80000 E0.23684 F2400.00000
G1 X163.66400 Y100.16800 Z12.80000 E0.42735 F2400.00000
G1 X162.74699 Y153.05400 Z12.80000 E1.74550 F2400.00000
G1 X142.62199 Y152.70500 Z12.80000 E0.66422 F2400.00000
G1 X143.53999 Y99.81900 Z12.80000 E1.74550 F2400.00000
G1 X146.24904 Y99.86581 Z12.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 145
G0 X143.53999 Y99.81900 Z13.20000 F20000.00000
G0 X116.09100 Y99.34200 Z13.20000 F20000.00000
G0 X116.09100 Y99.34200 Z13.00000 F20000.00000
G0 X116.09100 Y99.34200 Z12.80000 F20000.00000
; Layers: 146
G0 X116.09100 Y99.34200 Z12.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.17300 Y152.22800 Z12.80000 E1.74550 F2400.00000
G1 X92.34100 Y151.83200 Z12.80000 E0.75357 F2400.00000
G1 X93.25900 Y98.94600 Z12.80000 E1.74550 F2400.00000
G1 X104.43800 Y99.14000 Z12.80000 E0.36896 F2400.00000
G1 X116.09100 Y99.34200 Z12.80000 E0.38461 F2400.00000
G1 X116.20800 Y99.34500 Z12.80000 E0.00377 F2400.00000
; Layers: 147
G0 X116.20800 Y99.34500 Z13.00000 F2400.00000
G1 X115.29100 Y152.23100 Z13.00000 E1.74550 F2400.00000
G1 X92.46100 Y151.83501 Z13.00000 E0.75350 F2400.00000
G1 X93.37800 Y98.94900 Z13.00000 E1.74550 F2400.00000
G1 X104.36900 Y99.13900 Z13.00000 E0.36276 F2400.00000
G1 X116.20800 Y99.34500 Z13.00000 E0.39075 F2400.00000
G1 X116.16103 Y102.05404 Z13.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 148
G0 X116.20800 Y99.34500 Z13.40000 F20000.00000
G0 X143.42700 Y99.81700 Z13.40000 F20000.00000
G0 X143.42700 Y99.81700 Z13.20000 F20000.00000
G0 X143.42700 Y99.81700 Z13.00000 F20000.00000
; Layers: 149
G0 X143.42700 Y99.81700 Z13.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.72000 Y99.94300 Z13.00000 E0.24070 F2400.00000
G1 X163.54700 Y100.16600 Z13.00000 E0.42335 F2400.00000
G1 X162.63000 Y153.05200 Z13.00000 E1.74550 F2400.00000
G1 X142.50999 Y152.70300 Z13.00000 E0.66406 F2400.00000
G1 X143.42700 Y99.81700 Z13.00000 E1.74550 F2400.00000
G1 X143.31500 Y99.81500 Z13.00000 E0.00361 F2400.00000
; Layers: 150
G0 X143.31500 Y99.81500 Z13.20000 F2400.00000
G1 X150.72400 Y99.94300 Z13.20000 E0.24453 F2400.00000
G1 X163.42999 Y100.16400 Z13.20000 E0.41936 F2400.00000
G1 X162.51199 Y153.05000 Z13.20000 E1.74550 F2400.00000
G1 X142.39799 Y152.70100 Z13.20000 E0.66386 F2400.00000
G1 X143.31500 Y99.81500 Z13.20000 E1.74550 F2400.00000
G1 X146.02405 Y99.86180 Z13.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 151
G0 X143.31500 Y99.81500 Z13.60000 F20000.00000
G0 X116.32500 Y99.34700 Z13.60000 F20000.00000
G0 X116.32500 Y99.34700 Z13.40000 F20000.00000
G0 X116.32500 Y99.34700 Z13.20000 F20000.00000
; Layers: 152
G0 X116.32500 Y99.34700 Z13.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.40800 Y152.23300 Z13.20000 E1.74550 F2400.00000
G1 X92.58100 Y151.83701 Z13.20000 E0.75340 F2400.00000
G1 X93.49800 Y98.95100 Z13.20000 E1.74550 F2400.00000
G1 X104.30000 Y99.13800 Z13.20000 E0.35652 F2400.00000
G1 X116.32500 Y99.34700 Z13.20000 E0.39688 F2400.00000
G1 X116.44300 Y99.34900 Z13.20000 E0.00380 F2400.00000
; Layers: 153
G0 X116.44300 Y99.34900 Z13.40000 F2400.00000
G1 X115.52500 Y152.23500 Z13.40000 E1.74550 F2400.00000
G1 X92.70100 Y151.83900 Z13.40000 E0.75331 F2400.00000
G1 X93.61800 Y98.95300 Z13.40000 E1.74550 F2400.00000
G1 X104.23000 Y99.13700 Z13.40000 E0.35025 F2400.00000
G1 X116.44300 Y99.34900 Z13.40000 E0.40309 F2400.00000
G1 X116.39598 Y102.05804 Z13.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 154
G0 X116.44300 Y99.34900 Z13.80000 F20000.00000
G0 X143.20300 Y99.81300 Z13.80000 F20000.00000
G0 X143.20300 Y99.81300 Z13.60000 F20000.00000
G0 X143.20300 Y99.81300 Z13.40000 F20000.00000
; Layers: 155
G0 X143.20300 Y99.81300 Z13.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.72800 Y99.94300 Z13.40000 E0.24836 F2400.00000
G1 X163.31200 Y100.16200 Z13.40000 E0.41533 F2400.00000
G1 X162.39500 Y153.04800 Z13.40000 E1.74550 F2400.00000
G1 X142.28500 Y152.69901 Z13.40000 E0.66373 F2400.00000
G1 X143.20300 Y99.81300 Z13.40000 E1.74550 F2400.00000
G1 X143.09000 Y99.81100 Z13.40000 E0.00365 F2400.00000
; Layers: 156
G0 X143.09000 Y99.81100 Z13.60000 F2400.00000
G1 X150.73199 Y99.94300 Z13.60000 E0.25222 F2400.00000
G1 X163.19501 Y100.15900 Z13.60000 E0.41134 F2400.00000
G1 X162.27699 Y153.04500 Z13.60000 E1.74550 F2400.00000
G1 X142.17300 Y152.69701 Z13.60000 E0.66353 F2400.00000
G1 X143.09000 Y99.81100 Z13.60000 E1.74550 F2400.00000
G1 X145.79904 Y99.85779 Z13.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 157
G0 X143.09000 Y99.81100 Z14.00000 F20000.00000
G0 X116.56000 Y99.35100 Z14.00000 F20000.00000
G0 X116.56000 Y99.35100 Z13.80000 F20000.00000
G0 X116.56000 Y99.35100 Z13.60000 F20000.00000
; Layers: 158
G0 X116.56000 Y99.35100 Z13.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.64300 Y152.23700 Z13.60000 E1.74550 F2400.00000
G1 X92.82000 Y151.84100 Z13.60000 E0.75327 F2400.00000
G1 X93.73800 Y98.95500 Z13.60000 E1.74550 F2400.00000
G1 X104.16100 Y99.13600 Z13.60000 E0.34401 F2400.00000
G1 X116.56000 Y99.35100 Z13.60000 E0.40923 F2400.00000
G1 X116.67700 Y99.35300 Z13.60000 E0.00377 F2400.00000
; Layers: 159
G0 X116.67700 Y99.35300 Z13.80000 F2400.00000
G1 X115.76000 Y152.23900 Z13.80000 E1.74550 F2400.00000
G1 X92.94000 Y151.84300 Z13.80000 E0.75317 F2400.00000
G1 X93.85700 Y98.95700 Z13.80000 E1.74550 F2400.00000
G1 X104.09100 Y99.13400 Z13.80000 E0.33777 F2400.00000
G1 X116.67700 Y99.35300 Z13.80000 E0.41540 F2400.00000
G1 X116.63003 Y102.06204 Z13.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 160
G0 X116.67700 Y99.35300 Z14.20000 F20000.00000
G0 X142.97800 Y99.80900 Z14.20000 F20000.00000
G0 X142.97800 Y99.80900 Z14.00000 F20000.00000
G0 X142.97800 Y99.80900 Z13.80000 F20000.00000
; Layers: 161
G0 X142.97800 Y99.80900 Z13.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.73599 Y99.94300 Z13.80000 E0.25605 F2400.00000
G1 X163.07700 Y100.15700 Z13.80000 E0.40731 F2400.00000
G1 X162.16000 Y153.04300 Z13.80000 E1.74550 F2400.00000
G1 X142.06100 Y152.69501 Z13.80000 E0.66337 F2400.00000
G1 X142.97800 Y99.80900 Z13.80000 E1.74550 F2400.00000
G1 X142.86600 Y99.80700 Z13.80000 E0.00361 F2400.00000
; Layers: 162
G0 X142.86600 Y99.80700 Z14.00000 F2400.00000
G1 X150.74001 Y99.94300 Z14.00000 E0.25988 F2400.00000
G1 X162.96001 Y100.15500 Z14.00000 E0.40332 F2400.00000
G1 X162.04201 Y153.04100 Z14.00000 E1.74550 F2400.00000
G1 X141.94800 Y152.69299 Z14.00000 E0.66320 F2400.00000
G1 X142.86600 Y99.80700 Z14.00000 E1.74550 F2400.00000
G1 X145.57504 Y99.85379 Z14.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 163
G0 X142.86600 Y99.80700 Z14.40000 F20000.00000
G0 X116.79500 Y99.35500 Z14.40000 F20000.00000
G0 X116.79500 Y99.35500 Z14.20000 F20000.00000
G0 X116.79500 Y99.35500 Z14.00000 F20000.00000
; Layers: 164
G0 X116.79500 Y99.35500 Z14.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X115.87700 Y152.24100 Z14.00000 E1.74550 F2400.00000
G1 X93.06000 Y151.84500 Z14.00000 E0.75307 F2400.00000
G1 X93.97700 Y98.95900 Z14.00000 E1.74550 F2400.00000
G1 X104.02200 Y99.13300 Z14.00000 E0.33153 F2400.00000
G1 X116.79500 Y99.35500 Z14.00000 E0.42157 F2400.00000
G1 X116.91200 Y99.35700 Z14.00000 E0.00377 F2400.00000
; Layers: 165
G0 X116.91200 Y99.35700 Z14.20000 F2400.00000
G1 X115.99500 Y152.24300 Z14.20000 E1.74550 F2400.00000
G1 X93.18000 Y151.84700 Z14.20000 E0.75301 F2400.00000
G1 X94.09700 Y98.96100 Z14.20000 E1.74550 F2400.00000
G1 X103.95200 Y99.13200 Z14.20000 E0.32526 F2400.00000
G1 X116.91200 Y99.35700 Z14.20000 E0.42774 F2400.00000
G1 X116.86503 Y102.06604 Z14.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 166
G0 X116.91200 Y99.35700 Z14.60000 F20000.00000
G0 X142.75301 Y99.80500 Z14.60000 F20000.00000
G0 X142.75301 Y99.80500 Z14.40000 F20000.00000
G0 X142.75301 Y99.80500 Z14.20000 F20000.00000
; Layers: 167
G0 X142.75301 Y99.80500 Z14.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.74400 Y99.94400 Z14.20000 E0.26374 F2400.00000
G1 X162.84200 Y100.15300 Z14.20000 E0.39929 F2400.00000
G1 X161.92500 Y153.03900 Z14.20000 E1.74550 F2400.00000
G1 X141.83600 Y152.69099 Z14.20000 E0.66304 F2400.00000
G1 X142.75301 Y99.80500 Z14.20000 E1.74550 F2400.00000
G1 X142.64101 Y99.80300 Z14.20000 E0.00361 F2400.00000
; Layers: 168
G0 X142.64101 Y99.80300 Z14.40000 F2400.00000
G1 X150.74800 Y99.94400 Z14.40000 E0.26757 F2400.00000
G1 X162.72501 Y100.15100 Z14.40000 E0.39530 F2400.00000
G1 X161.80800 Y153.03700 Z14.40000 E1.74550 F2400.00000
G1 X141.72400 Y152.68900 Z14.40000 E0.66287 F2400.00000
G1 X142.64101 Y99.80300 Z14.40000 E1.74550 F2400.00000
G1 X145.35004 Y99.85012 Z14.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 169
G0 X142.64101 Y99.80300 Z14.80000 F20000.00000
G0 X117.02900 Y99.35900 Z14.80000 F20000.00000
G0 X117.02900 Y99.35900 Z14.60000 F20000.00000
G0 X117.02900 Y99.35900 Z14.40000 F20000.00000
; Layers: 170
G0 X117.02900 Y99.35900 Z14.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.11200 Y152.24500 Z14.40000 E1.74550 F2400.00000
G1 X93.29900 Y151.84900 Z14.40000 E0.75294 F2400.00000
G1 X94.21700 Y98.96300 Z14.40000 E1.74550 F2400.00000
G1 X103.88300 Y99.13100 Z14.40000 E0.31903 F2400.00000
G1 X117.02900 Y99.35900 Z14.40000 E0.43388 F2400.00000
G1 X117.14700 Y99.36100 Z14.40000 E0.00380 F2400.00000
; Layers: 171
G0 X117.14700 Y99.36100 Z14.60000 F2400.00000
G1 X116.23000 Y152.24699 Z14.60000 E1.74550 F2400.00000
G1 X93.41900 Y151.85100 Z14.60000 E0.75288 F2400.00000
G1 X94.33600 Y98.96500 Z14.60000 E1.74550 F2400.00000
G1 X103.81400 Y99.13000 Z14.60000 E0.31282 F2400.00000
G1 X117.14700 Y99.36100 Z14.60000 E0.44006 F2400.00000
G1 X117.10003 Y102.07004 Z14.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 172
G0 X117.14700 Y99.36100 Z15.00000 F20000.00000
G0 X142.52800 Y99.80100 Z15.00000 F20000.00000
G0 X142.52800 Y99.80100 Z14.80000 F20000.00000
G0 X142.52800 Y99.80100 Z14.60000 F20000.00000
; Layers: 173
G0 X142.52800 Y99.80100 Z14.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.75200 Y99.94400 Z14.60000 E0.27143 F2400.00000
G1 X162.60699 Y100.14900 Z14.60000 E0.39127 F2400.00000
G1 X161.69000 Y153.03500 Z14.60000 E1.74550 F2400.00000
G1 X141.61099 Y152.68700 Z14.60000 E0.66271 F2400.00000
G1 X142.52800 Y99.80100 Z14.60000 E1.74550 F2400.00000
G1 X142.41600 Y99.79900 Z14.60000 E0.00361 F2400.00000
; Layers: 174
G0 X142.41600 Y99.79900 Z14.80000 F2400.00000
G1 X150.75600 Y99.94400 Z14.80000 E0.27526 F2400.00000
G1 X162.49001 Y100.14700 Z14.80000 E0.38728 F2400.00000
G1 X161.57300 Y153.03300 Z14.80000 E1.74550 F2400.00000
G1 X141.49899 Y152.68500 Z14.80000 E0.66254 F2400.00000
G1 X142.41600 Y99.79900 Z14.80000 E1.74550 F2400.00000
G1 X145.12504 Y99.84610 Z14.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 175
G0 X142.41600 Y99.79900 Z15.20000 F20000.00000
G0 X117.26400 Y99.36300 Z15.20000 F20000.00000
G0 X117.26400 Y99.36300 Z15.00000 F20000.00000
G0 X117.26400 Y99.36300 Z14.80000 F20000.00000
; Layers: 176
G0 X117.26400 Y99.36300 Z14.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.34700 Y152.24899 Z14.80000 E1.74550 F2400.00000
G1 X93.53900 Y151.85300 Z14.80000 E0.75278 F2400.00000
G1 X94.45600 Y98.96700 Z14.80000 E1.74550 F2400.00000
G1 X103.74400 Y99.12800 Z14.80000 E0.30655 F2400.00000
G1 X117.26400 Y99.36300 Z14.80000 E0.44623 F2400.00000
G1 X117.38200 Y99.36500 Z14.80000 E0.00380 F2400.00000
; Layers: 177
G0 X117.38200 Y99.36500 Z15.00000 F2400.00000
G1 X116.46400 Y152.25101 Z15.00000 E1.74550 F2400.00000
G1 X93.65900 Y151.85500 Z15.00000 E0.75268 F2400.00000
G1 X94.57600 Y98.96900 Z15.00000 E1.74550 F2400.00000
G1 X103.67500 Y99.12700 Z15.00000 E0.30031 F2400.00000
G1 X117.38200 Y99.36500 Z15.00000 E0.45240 F2400.00000
G1 X117.33498 Y102.07404 Z15.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 178
G0 X117.38200 Y99.36500 Z15.40000 F20000.00000
G0 X142.30400 Y99.79700 Z15.40000 F20000.00000
G0 X142.30400 Y99.79700 Z15.20000 F20000.00000
G0 X142.30400 Y99.79700 Z15.00000 F20000.00000
; Layers: 179
G0 X142.30400 Y99.79700 Z15.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.75999 Y99.94400 Z15.00000 E0.27909 F2400.00000
G1 X162.37199 Y100.14500 Z15.00000 E0.38325 F2400.00000
G1 X161.45500 Y153.03101 Z15.00000 E1.74550 F2400.00000
G1 X141.38600 Y152.68300 Z15.00000 E0.66238 F2400.00000
G1 X142.30400 Y99.79700 Z15.00000 E1.74550 F2400.00000
G1 X142.19099 Y99.79500 Z15.00000 E0.00365 F2400.00000
; Layers: 180
G0 X142.19099 Y99.79500 Z15.20000 F2400.00000
G1 X150.76401 Y99.94400 Z15.20000 E0.28295 F2400.00000
G1 X162.25500 Y100.14300 Z15.20000 E0.37926 F2400.00000
G1 X161.33800 Y153.02901 Z15.20000 E1.74550 F2400.00000
G1 X141.27400 Y152.68100 Z15.20000 E0.66221 F2400.00000
G1 X142.19099 Y99.79500 Z15.20000 E1.74550 F2400.00000
G1 X144.90003 Y99.84208 Z15.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 181
G0 X142.19099 Y99.79500 Z15.60000 F20000.00000
G0 X117.49900 Y99.36700 Z15.60000 F20000.00000
G0 X117.49900 Y99.36700 Z15.40000 F20000.00000
G0 X117.49900 Y99.36700 Z15.20000 F20000.00000
; Layers: 182
G0 X117.49900 Y99.36700 Z15.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.58200 Y152.25301 Z15.20000 E1.74550 F2400.00000
G1 X93.77800 Y151.85699 Z15.20000 E0.75265 F2400.00000
G1 X94.69600 Y98.97100 Z15.20000 E1.74550 F2400.00000
G1 X103.60500 Y99.12600 Z15.20000 E0.29404 F2400.00000
G1 X117.49900 Y99.36700 Z15.20000 E0.45857 F2400.00000
G1 X117.61600 Y99.36900 Z15.20000 E0.00377 F2400.00000
; Layers: 183
G0 X117.61600 Y99.36900 Z15.40000 F2400.00000
G1 X116.69900 Y152.25500 Z15.40000 E1.74550 F2400.00000
G1 X93.89800 Y151.85899 Z15.40000 E0.75255 F2400.00000
G1 X94.81500 Y98.97300 Z15.40000 E1.74550 F2400.00000
G1 X103.53600 Y99.12500 Z15.40000 E0.28784 F2400.00000
G1 X117.61600 Y99.36900 Z15.40000 E0.46471 F2400.00000
G1 X117.56902 Y102.07804 Z15.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 184
G0 X117.61600 Y99.36900 Z15.80000 F20000.00000
G0 X142.07899 Y99.79300 Z15.80000 F20000.00000
G0 X142.07899 Y99.79300 Z15.60000 F20000.00000
G0 X142.07899 Y99.79300 Z15.40000 F20000.00000
; Layers: 185
G0 X142.07899 Y99.79300 Z15.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.76801 Y99.94400 Z15.40000 E0.28678 F2400.00000
G1 X162.13800 Y100.14100 Z15.40000 E0.37527 F2400.00000
G1 X161.22000 Y153.02699 Z15.40000 E1.74550 F2400.00000
G1 X141.16200 Y152.67900 Z15.40000 E0.66201 F2400.00000
G1 X142.07899 Y99.79300 Z15.40000 E1.74550 F2400.00000
G1 X141.96700 Y99.79100 Z15.40000 E0.00361 F2400.00000
; Layers: 186
G0 X141.96700 Y99.79100 Z15.60000 F2400.00000
G1 X150.77200 Y99.94400 Z15.60000 E0.29061 F2400.00000
G1 X162.02000 Y100.13900 Z15.60000 E0.37124 F2400.00000
G1 X161.10300 Y153.02499 Z15.60000 E1.74550 F2400.00000
G1 X141.04900 Y152.67700 Z15.60000 E0.66188 F2400.00000
G1 X141.96700 Y99.79100 Z15.60000 E1.74550 F2400.00000
G1 X144.67603 Y99.83807 Z15.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 187
G0 X141.96700 Y99.79100 Z16.00000 F20000.00000
G0 X117.73400 Y99.37100 Z16.00000 F20000.00000
G0 X117.73400 Y99.37100 Z15.80000 F20000.00000
G0 X117.73400 Y99.37100 Z15.60000 F20000.00000
; Layers: 188
G0 X117.73400 Y99.37100 Z15.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X116.81600 Y152.25700 Z15.60000 E1.74550 F2400.00000
G1 X94.01800 Y151.86200 Z15.60000 E0.75245 F2400.00000
G1 X94.93500 Y98.97600 Z15.60000 E1.74550 F2400.00000
G1 X103.46600 Y99.12400 Z15.60000 E0.28157 F2400.00000
G1 X117.73400 Y99.37100 Z15.60000 E0.47091 F2400.00000
G1 X117.85100 Y99.37300 Z15.60000 E0.00377 F2400.00000
; Layers: 189
G0 X117.85100 Y99.37300 Z15.80000 F2400.00000
G1 X116.93400 Y152.25900 Z15.80000 E1.74550 F2400.00000
G1 X94.13800 Y151.86400 Z15.80000 E0.75238 F2400.00000
G1 X95.05500 Y98.97800 Z15.80000 E1.74550 F2400.00000
G1 X103.39700 Y99.12200 Z15.80000 E0.27533 F2400.00000
G1 X117.85100 Y99.37300 Z15.80000 E0.47705 F2400.00000
G1 X117.80403 Y102.08204 Z15.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 190
G0 X117.85100 Y99.37300 Z16.20000 F20000.00000
G0 X141.85400 Y99.78900 Z16.20000 F20000.00000
G0 X141.85400 Y99.78900 Z16.00000 F20000.00000
G0 X141.85400 Y99.78900 Z15.80000 F20000.00000
; Layers: 191
G0 X141.85400 Y99.78900 Z15.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.77600 Y99.94400 Z15.80000 E0.29447 F2400.00000
G1 X161.90300 Y100.13700 Z15.80000 E0.36725 F2400.00000
G1 X160.98500 Y153.02299 Z15.80000 E1.74550 F2400.00000
G1 X140.93700 Y152.67500 Z15.80000 E0.66168 F2400.00000
G1 X141.85400 Y99.78900 Z15.80000 E1.74550 F2400.00000
G1 X141.74200 Y99.78700 Z15.80000 E0.00361 F2400.00000
; Layers: 192
G0 X141.74200 Y99.78700 Z16.00000 F2400.00000
G1 X150.78000 Y99.94400 Z16.00000 E0.29830 F2400.00000
G1 X161.78500 Y100.13500 Z16.00000 E0.36322 F2400.00000
G1 X160.86800 Y153.02100 Z16.00000 E1.74550 F2400.00000
G1 X140.82500 Y152.67300 Z16.00000 E0.66152 F2400.00000
G1 X141.74200 Y99.78700 Z16.00000 E1.74550 F2400.00000
G1 X144.45104 Y99.83406 Z16.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 193
G0 X141.74200 Y99.78700 Z16.40000 F20000.00000
G0 X117.96800 Y99.37500 Z16.40000 F20000.00000
G0 X117.96800 Y99.37500 Z16.20000 F20000.00000
G0 X117.96800 Y99.37500 Z16.00000 F20000.00000
; Layers: 194
G0 X117.96800 Y99.37500 Z16.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.05100 Y152.26100 Z16.00000 E1.74550 F2400.00000
G1 X94.25700 Y151.86600 Z16.00000 E0.75231 F2400.00000
G1 X95.17500 Y98.98000 Z16.00000 E1.74550 F2400.00000
G1 X103.32800 Y99.12100 Z16.00000 E0.26909 F2400.00000
G1 X117.96800 Y99.37500 Z16.00000 E0.48319 F2400.00000
G1 X118.08600 Y99.37700 Z16.00000 E0.00380 F2400.00000
; Layers: 195
G0 X118.08600 Y99.37700 Z16.20000 F2400.00000
G1 X117.16900 Y152.26300 Z16.20000 E1.74550 F2400.00000
G1 X94.37700 Y151.86800 Z16.20000 E0.75225 F2400.00000
G1 X95.29400 Y98.98200 Z16.20000 E1.74550 F2400.00000
G1 X103.25800 Y99.12000 Z16.20000 E0.26285 F2400.00000
G1 X118.08600 Y99.37700 Z16.20000 E0.48940 F2400.00000
G1 X118.03903 Y102.08604 Z16.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 196
G0 X118.08600 Y99.37700 Z16.60000 F20000.00000
G0 X141.63000 Y99.78500 Z16.60000 F20000.00000
G0 X141.63000 Y99.78500 Z16.40000 F20000.00000
G0 X141.63000 Y99.78500 Z16.20000 F20000.00000
; Layers: 197
G0 X141.63000 Y99.78500 Z16.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.78400 Y99.94400 Z16.20000 E0.30213 F2400.00000
G1 X161.66800 Y100.13300 Z16.20000 E0.35923 F2400.00000
G1 X160.75000 Y153.01900 Z16.20000 E1.74550 F2400.00000
G1 X140.71201 Y152.67101 Z16.20000 E0.66135 F2400.00000
G1 X141.63000 Y99.78500 Z16.20000 E1.74550 F2400.00000
G1 X141.51700 Y99.78300 Z16.20000 E0.00365 F2400.00000
; Layers: 198
G0 X141.51700 Y99.78300 Z16.40000 F2400.00000
G1 X150.78900 Y99.94400 Z16.40000 E0.30602 F2400.00000
G1 X161.55000 Y100.13100 Z16.40000 E0.35517 F2400.00000
G1 X160.63300 Y153.01700 Z16.40000 E1.74550 F2400.00000
G1 X140.60001 Y152.66901 Z16.40000 E0.66119 F2400.00000
G1 X141.51700 Y99.78300 Z16.40000 E1.74550 F2400.00000
G1 X144.22604 Y99.83004 Z16.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 199
G0 X141.51700 Y99.78300 Z16.80000 F20000.00000
G0 X118.20300 Y99.37900 Z16.80000 F20000.00000
G0 X118.20300 Y99.37900 Z16.60000 F20000.00000
G0 X118.20300 Y99.37900 Z16.40000 F20000.00000
; Layers: 200
G0 X118.20300 Y99.37900 Z16.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.28600 Y152.26500 Z16.40000 E1.74550 F2400.00000
G1 X94.49700 Y151.87000 Z16.40000 E0.75215 F2400.00000
G1 X95.41400 Y98.98400 Z16.40000 E1.74550 F2400.00000
G1 X103.18900 Y99.11900 Z16.40000 E0.25661 F2400.00000
G1 X118.20300 Y99.37900 Z16.40000 E0.49554 F2400.00000
G1 X118.32100 Y99.38100 Z16.40000 E0.00380 F2400.00000
; Layers: 201
G0 X118.32100 Y99.38100 Z16.60000 F2400.00000
G1 X117.40300 Y152.26700 Z16.60000 E1.74550 F2400.00000
G1 X94.61700 Y151.87199 Z16.60000 E0.75205 F2400.00000
G1 X95.53400 Y98.98600 Z16.60000 E1.74550 F2400.00000
G1 X103.11900 Y99.11800 Z16.60000 E0.25034 F2400.00000
G1 X118.32100 Y99.38100 Z16.60000 E0.50174 F2400.00000
G1 X118.27398 Y102.09004 Z16.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 202
G0 X118.32100 Y99.38100 Z17.00000 F20000.00000
G0 X141.40500 Y99.78200 Z17.00000 F20000.00000
G0 X141.40500 Y99.78200 Z16.80000 F20000.00000
G0 X141.40500 Y99.78200 Z16.60000 F20000.00000
; Layers: 203
G0 X141.40500 Y99.78200 Z16.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.79300 Y99.94400 Z16.60000 E0.30985 F2400.00000
G1 X161.43300 Y100.12900 Z16.60000 E0.35117 F2400.00000
G1 X160.51601 Y153.01500 Z16.60000 E1.74550 F2400.00000
G1 X140.48801 Y152.66800 Z16.60000 E0.66102 F2400.00000
G1 X141.40500 Y99.78200 Z16.60000 E1.74550 F2400.00000
G1 X141.29300 Y99.78000 Z16.60000 E0.00361 F2400.00000
; Layers: 204
G0 X141.29300 Y99.78000 Z16.80000 F2400.00000
G1 X150.79700 Y99.94400 Z16.80000 E0.31368 F2400.00000
G1 X161.31500 Y100.12700 Z16.80000 E0.34715 F2400.00000
G1 X160.39799 Y153.01300 Z16.80000 E1.74550 F2400.00000
G1 X140.37500 Y152.66600 Z16.80000 E0.66086 F2400.00000
G1 X141.29300 Y99.78000 Z16.80000 E1.74550 F2400.00000
G1 X144.00204 Y99.82675 Z16.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 205
G0 X141.29300 Y99.78000 Z17.20000 F20000.00000
G0 X118.43800 Y99.38300 Z17.20000 F20000.00000
G0 X118.43800 Y99.38300 Z17.00000 F20000.00000
G0 X118.43800 Y99.38300 Z16.80000 F20000.00000
; Layers: 206
G0 X118.43800 Y99.38300 Z16.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.52100 Y152.26900 Z16.80000 E1.74550 F2400.00000
G1 X94.73600 Y151.87399 Z16.80000 E0.75202 F2400.00000
G1 X95.65400 Y98.98800 Z16.80000 E1.74550 F2400.00000
G1 X103.05000 Y99.11600 Z16.80000 E0.24410 F2400.00000
G1 X118.43800 Y99.38300 Z16.80000 E0.50788 F2400.00000
G1 X118.55500 Y99.38500 Z16.80000 E0.00377 F2400.00000
; Layers: 207
G0 X118.55500 Y99.38500 Z17.00000 F2400.00000
G1 X117.63800 Y152.27100 Z17.00000 E1.74550 F2400.00000
G1 X94.85600 Y151.87601 Z17.00000 E0.75192 F2400.00000
G1 X95.77300 Y98.99000 Z17.00000 E1.74550 F2400.00000
G1 X102.98000 Y99.11500 Z17.00000 E0.23787 F2400.00000
G1 X118.55500 Y99.38500 Z17.00000 E0.51405 F2400.00000
G1 X118.50803 Y102.09404 Z17.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 208
G0 X118.55500 Y99.38500 Z17.40000 F20000.00000
G0 X141.17999 Y99.77800 Z17.40000 F20000.00000
G0 X141.17999 Y99.77800 Z17.20000 F20000.00000
G0 X141.17999 Y99.77800 Z17.00000 F20000.00000
; Layers: 209
G0 X141.17999 Y99.77800 Z17.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.80099 Y99.94500 Z17.00000 E0.31754 F2400.00000
G1 X161.19800 Y100.12500 Z17.00000 E0.34315 F2400.00000
G1 X160.28101 Y153.01100 Z17.00000 E1.74550 F2400.00000
G1 X140.26300 Y152.66400 Z17.00000 E0.66069 F2400.00000
G1 X141.17999 Y99.77800 Z17.00000 E1.74550 F2400.00000
G1 X141.06799 Y99.77600 Z17.00000 E0.00361 F2400.00000
; Layers: 210
G0 X141.06799 Y99.77600 Z17.20000 F2400.00000
G1 X150.80499 Y99.94500 Z17.20000 E0.32137 F2400.00000
G1 X161.08099 Y100.12300 Z17.20000 E0.33916 F2400.00000
G1 X160.16299 Y153.00900 Z17.20000 E1.74550 F2400.00000
G1 X140.15100 Y152.66200 Z17.20000 E0.66050 F2400.00000
G1 X141.06799 Y99.77600 Z17.20000 E1.74550 F2400.00000
G1 X143.77703 Y99.82302 Z17.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 211
G0 X141.06799 Y99.77600 Z17.60000 F20000.00000
G0 X118.67300 Y99.38700 Z17.60000 F20000.00000
G0 X118.67300 Y99.38700 Z17.40000 F20000.00000
G0 X118.67300 Y99.38700 Z17.20000 F20000.00000
; Layers: 212
G0 X118.67300 Y99.38700 Z17.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.75500 Y152.27299 Z17.20000 E1.74550 F2400.00000
G1 X94.97600 Y151.87801 Z17.20000 E0.75182 F2400.00000
G1 X95.89300 Y98.99200 Z17.20000 E1.74550 F2400.00000
G1 X102.91100 Y99.11400 Z17.20000 E0.23163 F2400.00000
G1 X118.67300 Y99.38700 Z17.20000 E0.52022 F2400.00000
G1 X118.79000 Y99.38900 Z17.20000 E0.00377 F2400.00000
; Layers: 213
G0 X118.79000 Y99.38900 Z17.40000 F2400.00000
G1 X117.87300 Y152.27499 Z17.40000 E1.74550 F2400.00000
G1 X95.09600 Y151.88000 Z17.40000 E0.75175 F2400.00000
G1 X96.01300 Y98.99400 Z17.40000 E1.74550 F2400.00000
G1 X102.84200 Y99.11300 Z17.40000 E0.22539 F2400.00000
G1 X118.79000 Y99.38900 Z17.40000 E0.52636 F2400.00000
G1 X118.74303 Y102.09804 Z17.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 214
G0 X118.79000 Y99.38900 Z17.80000 F20000.00000
G0 X140.95599 Y99.77400 Z17.80000 F20000.00000
G0 X140.95599 Y99.77400 Z17.60000 F20000.00000
G0 X140.95599 Y99.77400 Z17.40000 F20000.00000
; Layers: 215
G0 X140.95599 Y99.77400 Z17.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.80901 Y99.94500 Z17.40000 E0.32520 F2400.00000
G1 X160.96300 Y100.12100 Z17.40000 E0.33513 F2400.00000
G1 X160.04601 Y153.00700 Z17.40000 E1.74550 F2400.00000
G1 X140.03799 Y152.66000 Z17.40000 E0.66036 F2400.00000
G1 X140.95599 Y99.77400 Z17.40000 E1.74550 F2400.00000
G1 X140.84300 Y99.77200 Z17.40000 E0.00365 F2400.00000
; Layers: 216
G0 X140.84300 Y99.77200 Z17.60000 F2400.00000
G1 X150.81300 Y99.94500 Z17.60000 E0.32906 F2400.00000
G1 X160.84599 Y100.11900 Z17.60000 E0.33114 F2400.00000
G1 X159.92799 Y153.00500 Z17.60000 E1.74550 F2400.00000
G1 X139.92599 Y152.65800 Z17.60000 E0.66017 F2400.00000
G1 X140.84300 Y99.77200 Z17.60000 E1.74550 F2400.00000
G1 X143.55204 Y99.81901 Z17.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 217
G0 X140.84300 Y99.77200 Z18.00000 F20000.00000
G0 X118.90700 Y99.39100 Z18.00000 F20000.00000
G0 X118.90700 Y99.39100 Z17.80000 F20000.00000
G0 X118.90700 Y99.39100 Z17.60000 F20000.00000
; Layers: 218
G0 X118.90700 Y99.39100 Z17.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X117.99000 Y152.27699 Z17.60000 E1.74550 F2400.00000
G1 X95.21500 Y151.88200 Z17.60000 E0.75169 F2400.00000
G1 X96.13300 Y98.99600 Z17.60000 E1.74550 F2400.00000
G1 X102.77200 Y99.11100 Z17.60000 E0.21912 F2400.00000
G1 X118.90700 Y99.39100 Z17.60000 E0.53253 F2400.00000
G1 X119.02500 Y99.39300 Z17.60000 E0.00380 F2400.00000
; Layers: 219
G0 X119.02500 Y99.39300 Z17.80000 F2400.00000
G1 X118.10700 Y152.27901 Z17.80000 E1.74550 F2400.00000
G1 X95.33500 Y151.88400 Z17.80000 E0.75159 F2400.00000
G1 X96.25200 Y98.99800 Z17.80000 E1.74550 F2400.00000
G1 X102.70300 Y99.11000 Z17.80000 E0.21292 F2400.00000
G1 X119.02500 Y99.39300 Z17.80000 E0.53871 F2400.00000
G1 X118.97798 Y102.10204 Z17.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 220
G0 X119.02500 Y99.39300 Z18.20000 F20000.00000
G0 X140.73100 Y99.77000 Z18.20000 F20000.00000
G0 X140.73100 Y99.77000 Z18.00000 F20000.00000
G0 X140.73100 Y99.77000 Z17.80000 F20000.00000
; Layers: 221
G0 X140.73100 Y99.77000 Z17.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.81700 Y99.94500 Z17.80000 E0.33289 F2400.00000
G1 X160.72800 Y100.11700 Z17.80000 E0.32711 F2400.00000
G1 X159.81100 Y153.00301 Z17.80000 E1.74550 F2400.00000
G1 X139.81400 Y152.65601 Z17.80000 E0.66000 F2400.00000
G1 X140.73100 Y99.77000 Z17.80000 E1.74550 F2400.00000
G1 X140.61800 Y99.76800 Z17.80000 E0.00365 F2400.00000
; Layers: 222
G0 X140.61800 Y99.76800 Z18.00000 F2400.00000
G1 X150.82100 Y99.94500 Z18.00000 E0.33675 F2400.00000
G1 X160.61099 Y100.11500 Z18.00000 E0.32312 F2400.00000
G1 X159.69299 Y153.00101 Z18.00000 E1.74550 F2400.00000
G1 X139.70100 Y152.65401 Z18.00000 E0.65984 F2400.00000
G1 X140.61800 Y99.76800 Z18.00000 E1.74550 F2400.00000
G1 X143.32704 Y99.81499 Z18.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 223
G0 X140.61800 Y99.76800 Z18.40000 F20000.00000
G0 X119.14200 Y99.39500 Z18.40000 F20000.00000
G0 X119.14200 Y99.39500 Z18.20000 F20000.00000
G0 X119.14200 Y99.39500 Z18.00000 F20000.00000
; Layers: 224
G0 X119.14200 Y99.39500 Z18.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.22500 Y152.28101 Z18.00000 E1.74550 F2400.00000
G1 X95.45500 Y151.88600 Z18.00000 E0.75152 F2400.00000
G1 X96.37200 Y99.00000 Z18.00000 E1.74550 F2400.00000
G1 X102.63300 Y99.10900 Z18.00000 E0.20664 F2400.00000
G1 X119.14200 Y99.39500 Z18.00000 E0.54488 F2400.00000
G1 X119.25900 Y99.39700 Z18.00000 E0.00377 F2400.00000
; Layers: 225
G0 X119.25900 Y99.39700 Z18.20000 F2400.00000
G1 X118.34200 Y152.28300 Z18.20000 E1.74550 F2400.00000
G1 X95.57500 Y151.88901 Z18.20000 E0.75142 F2400.00000
G1 X96.49200 Y99.00300 Z18.20000 E1.74550 F2400.00000
G1 X102.56400 Y99.10800 Z18.20000 E0.20041 F2400.00000
G1 X119.25900 Y99.39700 Z18.20000 E0.55102 F2400.00000
G1 X119.21203 Y102.10604 Z18.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 226
G0 X119.25900 Y99.39700 Z18.60000 F20000.00000
G0 X140.50600 Y99.76600 Z18.60000 F20000.00000
G0 X140.50600 Y99.76600 Z18.40000 F20000.00000
G0 X140.50600 Y99.76600 Z18.20000 F20000.00000
; Layers: 227
G0 X140.50600 Y99.76600 Z18.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.61400 Y99.94100 Z18.20000 E0.33361 F2400.00000
G1 X160.49300 Y100.11300 Z18.20000 E0.32606 F2400.00000
G1 X159.57600 Y152.99899 Z18.20000 E1.74550 F2400.00000
G1 X139.58900 Y152.65199 Z18.20000 E0.65967 F2400.00000
G1 X140.50600 Y99.76600 Z18.20000 E1.74550 F2400.00000
G1 X140.39400 Y99.76400 Z18.20000 E0.00361 F2400.00000
; Layers: 228
G0 X140.39400 Y99.76400 Z18.40000 F2400.00000
G1 X150.38499 Y99.93700 Z18.40000 E0.32975 F2400.00000
G1 X160.37601 Y100.11100 Z18.40000 E0.32975 F2400.00000
G1 X159.45900 Y152.99699 Z18.40000 E1.74550 F2400.00000
G1 X139.47600 Y152.64999 Z18.40000 E0.65954 F2400.00000
G1 X140.39400 Y99.76400 Z18.40000 E1.74550 F2400.00000
G1 X143.10304 Y99.81091 Z18.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 229
G0 X140.39400 Y99.76400 Z18.80000 F20000.00000
G0 X119.37700 Y99.39900 Z18.80000 F20000.00000
G0 X119.37700 Y99.39900 Z18.60000 F20000.00000
G0 X119.37700 Y99.39900 Z18.40000 F20000.00000
; Layers: 230
G0 X119.37700 Y99.39900 Z18.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.46000 Y152.28500 Z18.40000 E1.74550 F2400.00000
G1 X95.69400 Y151.89101 Z18.40000 E0.75139 F2400.00000
G1 X96.61200 Y99.00500 Z18.40000 E1.74550 F2400.00000
G1 X102.49400 Y99.10700 Z18.40000 E0.19414 F2400.00000
G1 X119.37700 Y99.39900 Z18.40000 E0.55722 F2400.00000
G1 X119.49400 Y99.40200 Z18.40000 E0.00377 F2400.00000
; Layers: 231
G0 X119.49400 Y99.40200 Z18.60000 F2400.00000
G1 X118.57700 Y152.28799 Z18.60000 E1.74550 F2400.00000
G1 X95.81400 Y151.89301 Z18.60000 E0.75129 F2400.00000
G1 X96.73100 Y99.00700 Z18.60000 E1.74550 F2400.00000
G1 X102.42500 Y99.10500 Z18.60000 E0.18793 F2400.00000
G1 X119.49400 Y99.40200 Z18.60000 E0.56336 F2400.00000
G1 X119.44703 Y102.11104 Z18.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 232
G0 X119.49400 Y99.40200 Z19.00000 F20000.00000
G0 X140.28101 Y99.76200 Z19.00000 F20000.00000
G0 X140.28101 Y99.76200 Z18.80000 F20000.00000
G0 X140.28101 Y99.76200 Z18.60000 F20000.00000
; Layers: 233
G0 X140.28101 Y99.76200 Z18.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X150.15700 Y99.93300 Z18.60000 E0.32596 F2400.00000
G1 X160.25800 Y100.10900 Z18.60000 E0.33338 F2400.00000
G1 X159.34100 Y152.99500 Z18.60000 E1.74550 F2400.00000
G1 X139.36400 Y152.64799 Z18.60000 E0.65934 F2400.00000
G1 X140.28101 Y99.76200 Z18.60000 E1.74550 F2400.00000
G1 X140.16901 Y99.76000 Z18.60000 E0.00361 F2400.00000
; Layers: 234
G0 X140.16901 Y99.76000 Z18.80000 F2400.00000
G1 X149.92799 Y99.92900 Z18.80000 E0.32209 F2400.00000
G1 X160.14101 Y100.10700 Z18.80000 E0.33708 F2400.00000
G1 X159.22400 Y152.99300 Z18.80000 E1.74550 F2400.00000
G1 X139.25200 Y152.64600 Z18.80000 E0.65918 F2400.00000
G1 X140.16901 Y99.76000 Z18.80000 E1.74550 F2400.00000
G1 X142.87805 Y99.80692 Z18.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 235
G0 X140.16901 Y99.76000 Z19.20000 F20000.00000
G0 X119.61200 Y99.40400 Z19.20000 F20000.00000
G0 X119.61200 Y99.40400 Z19.00000 F20000.00000
G0 X119.61200 Y99.40400 Z18.80000 F20000.00000
; Layers: 236
G0 X119.61200 Y99.40400 Z18.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.69400 Y152.28999 Z18.80000 E1.74550 F2400.00000
G1 X95.93400 Y151.89500 Z18.80000 E0.75119 F2400.00000
G1 X96.85100 Y99.00900 Z18.80000 E1.74550 F2400.00000
G1 X102.35600 Y99.10400 Z18.80000 E0.18169 F2400.00000
G1 X119.61200 Y99.40400 Z18.80000 E0.56953 F2400.00000
G1 X119.72900 Y99.40600 Z18.80000 E0.00377 F2400.00000
; Layers: 237
G0 X119.72900 Y99.40600 Z19.00000 F2400.00000
G1 X118.81200 Y152.29201 Z19.00000 E1.74550 F2400.00000
G1 X96.05400 Y151.89700 Z19.00000 E0.75113 F2400.00000
G1 X96.97100 Y99.01100 Z19.00000 E1.74550 F2400.00000
G1 X102.28600 Y99.10300 Z19.00000 E0.17542 F2400.00000
G1 X119.72900 Y99.40600 Z19.00000 E0.57571 F2400.00000
G1 X119.68202 Y102.11504 Z19.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 238
G0 X119.72900 Y99.40600 Z19.40000 F20000.00000
G0 X140.05701 Y99.75800 Z19.40000 F20000.00000
G0 X140.05701 Y99.75800 Z19.20000 F20000.00000
G0 X140.05701 Y99.75800 Z19.00000 F20000.00000
; Layers: 239
G0 X140.05701 Y99.75800 Z19.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.69901 Y99.92500 Z19.00000 E0.31823 F2400.00000
G1 X160.02299 Y100.10400 Z19.00000 E0.34074 F2400.00000
G1 X159.10600 Y152.99001 Z19.00000 E1.74550 F2400.00000
G1 X139.13901 Y152.64400 Z19.00000 E0.65901 F2400.00000
G1 X140.05701 Y99.75800 Z19.00000 E1.74550 F2400.00000
G1 X139.94400 Y99.75600 Z19.00000 E0.00365 F2400.00000
; Layers: 240
G0 X139.94400 Y99.75600 Z19.20000 F2400.00000
G1 X149.47099 Y99.92100 Z19.20000 E0.31444 F2400.00000
G1 X159.90601 Y100.10200 Z19.20000 E0.34441 F2400.00000
G1 X158.98900 Y152.98801 Z19.20000 E1.74550 F2400.00000
G1 X139.02699 Y152.64200 Z19.20000 E0.65885 F2400.00000
G1 X139.94400 Y99.75600 Z19.20000 E1.74550 F2400.00000
G1 X142.65304 Y99.80292 Z19.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 241
G0 X139.94400 Y99.75600 Z19.60000 F20000.00000
G0 X119.84600 Y99.40800 Z19.60000 F20000.00000
G0 X119.84600 Y99.40800 Z19.40000 F20000.00000
G0 X119.84600 Y99.40800 Z19.20000 F20000.00000
; Layers: 242
G0 X119.84600 Y99.40800 Z19.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X118.92900 Y152.29401 Z19.20000 E1.74550 F2400.00000
G1 X96.17300 Y151.89900 Z19.20000 E0.75106 F2400.00000
G1 X97.09100 Y99.01300 Z19.20000 E1.74550 F2400.00000
G1 X102.21700 Y99.10200 Z19.20000 E0.16918 F2400.00000
G1 X119.84600 Y99.40800 Z19.20000 E0.58184 F2400.00000
G1 X119.96400 Y99.41000 Z19.20000 E0.00380 F2400.00000
; Layers: 243
G0 X119.96400 Y99.41000 Z19.40000 F2400.00000
G1 X119.04600 Y152.29601 Z19.40000 E1.74550 F2400.00000
G1 X96.29300 Y151.90100 Z19.40000 E0.75096 F2400.00000
G1 X97.21000 Y99.01500 Z19.40000 E1.74550 F2400.00000
G1 X102.14700 Y99.10100 Z19.40000 E0.16295 F2400.00000
G1 X119.96400 Y99.41000 Z19.40000 E0.58805 F2400.00000
G1 X119.91697 Y102.11904 Z19.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 244
G0 X119.96400 Y99.41000 Z19.80000 F20000.00000
G0 X139.83200 Y99.75400 Z19.80000 F20000.00000
G0 X139.83200 Y99.75400 Z19.60000 F20000.00000
G0 X139.83200 Y99.75400 Z19.40000 F20000.00000
; Layers: 245
G0 X139.83200 Y99.75400 Z19.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X149.24200 Y99.91700 Z19.40000 E0.31058 F2400.00000
G1 X159.78900 Y100.10000 Z19.40000 E0.34810 F2400.00000
G1 X158.87100 Y152.98599 Z19.40000 E1.74550 F2400.00000
G1 X138.91499 Y152.64000 Z19.40000 E0.65865 F2400.00000
G1 X139.83200 Y99.75400 Z19.40000 E1.74550 F2400.00000
G1 X139.72000 Y99.75200 Z19.40000 E0.00361 F2400.00000
; Layers: 246
G0 X139.72000 Y99.75200 Z19.60000 F2400.00000
G1 X149.01401 Y99.91400 Z19.60000 E0.30675 F2400.00000
G1 X159.67101 Y100.09800 Z19.60000 E0.35173 F2400.00000
G1 X158.75400 Y152.98399 Z19.60000 E1.74550 F2400.00000
G1 X138.80200 Y152.63800 Z19.60000 E0.65851 F2400.00000
G1 X139.72000 Y99.75200 Z19.60000 E1.74550 F2400.00000
G1 X142.42904 Y99.79922 Z19.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 247
G0 X139.72000 Y99.75200 Z20.00000 F20000.00000
G0 X120.08100 Y99.41200 Z20.00000 F20000.00000
G0 X120.08100 Y99.41200 Z19.80000 F20000.00000
G0 X120.08100 Y99.41200 Z19.60000 F20000.00000
; Layers: 248
G0 X120.08100 Y99.41200 Z19.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.16400 Y152.29800 Z19.60000 E1.74550 F2400.00000
G1 X96.41300 Y151.90300 Z19.60000 E0.75090 F2400.00000
G1 X97.33000 Y99.01700 Z19.60000 E1.74550 F2400.00000
G1 X102.07800 Y99.09900 Z19.60000 E0.15671 F2400.00000
G1 X120.08100 Y99.41200 Z19.60000 E0.59419 F2400.00000
G1 X120.19800 Y99.41400 Z19.60000 E0.00377 F2400.00000
; Layers: 249
G0 X120.19800 Y99.41400 Z19.80000 F2400.00000
G1 X119.28100 Y152.30000 Z19.80000 E1.74550 F2400.00000
G1 X96.53300 Y151.90500 Z19.80000 E0.75080 F2400.00000
G1 X97.45000 Y99.01900 Z19.80000 E1.74550 F2400.00000
G1 X102.00800 Y99.09800 Z19.80000 E0.15044 F2400.00000
G1 X120.19800 Y99.41400 Z19.80000 E0.60036 F2400.00000
G1 X120.15103 Y102.12304 Z19.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 250
G0 X120.19800 Y99.41400 Z20.20000 F20000.00000
G0 X139.60699 Y99.75000 Z20.20000 F20000.00000
G0 X139.60699 Y99.75000 Z20.00000 F20000.00000
G0 X139.60699 Y99.75000 Z19.80000 F20000.00000
; Layers: 251
G0 X139.60699 Y99.75000 Z19.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.78500 Y99.91000 Z19.80000 E0.30292 F2400.00000
G1 X159.55400 Y100.09600 Z19.80000 E0.35543 F2400.00000
G1 X158.63600 Y152.98199 Z19.80000 E1.74550 F2400.00000
G1 X138.69000 Y152.63600 Z19.80000 E0.65832 F2400.00000
G1 X139.60699 Y99.75000 Z19.80000 E1.74550 F2400.00000
G1 X139.49500 Y99.74800 Z19.80000 E0.00361 F2400.00000
; Layers: 252
G0 X139.49500 Y99.74800 Z20.00000 F2400.00000
G1 X148.55600 Y99.90600 Z20.00000 E0.29906 F2400.00000
G1 X159.43600 Y100.09400 Z20.00000 E0.35909 F2400.00000
G1 X158.51900 Y152.98000 Z20.00000 E1.74550 F2400.00000
G1 X138.57800 Y152.63400 Z20.00000 E0.65815 F2400.00000
G1 X139.49500 Y99.74800 Z20.00000 E1.74550 F2400.00000
G1 X142.20403 Y99.79524 Z20.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 253
G0 X139.49500 Y99.74800 Z20.40000 F20000.00000
G0 X120.31600 Y99.41600 Z20.40000 F20000.00000
G0 X120.31600 Y99.41600 Z20.20000 F20000.00000
G0 X120.31600 Y99.41600 Z20.00000 F20000.00000
; Layers: 254
G0 X120.31600 Y99.41600 Z20.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.39900 Y152.30200 Z20.00000 E1.74550 F2400.00000
G1 X96.65200 Y151.90700 Z20.00000 E0.75076 F2400.00000
G1 X97.57000 Y99.02100 Z20.00000 E1.74550 F2400.00000
G1 X101.93900 Y99.09700 Z20.00000 E0.14420 F2400.00000
G1 X120.31600 Y99.41600 Z20.00000 E0.60653 F2400.00000
G1 X120.43300 Y99.41800 Z20.00000 E0.00377 F2400.00000
; Layers: 255
G0 X120.43300 Y99.41800 Z20.20000 F2400.00000
G1 X119.51600 Y152.30400 Z20.20000 E1.74550 F2400.00000
G1 X96.77200 Y151.90900 Z20.20000 E0.75067 F2400.00000
G1 X97.68900 Y99.02300 Z20.20000 E1.74550 F2400.00000
G1 X101.86900 Y99.09600 Z20.20000 E0.13796 F2400.00000
G1 X120.43300 Y99.41800 Z20.20000 E0.61270 F2400.00000
G1 X120.38603 Y102.12704 Z20.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 256
G0 X120.43300 Y99.41800 Z20.60000 F20000.00000
G0 X139.38300 Y99.74600 Z20.60000 F20000.00000
G0 X139.38300 Y99.74600 Z20.40000 F20000.00000
G0 X139.38300 Y99.74600 Z20.20000 F20000.00000
; Layers: 257
G0 X139.38300 Y99.74600 Z20.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X148.32800 Y99.90200 Z20.20000 E0.29523 F2400.00000
G1 X159.31900 Y100.09200 Z20.20000 E0.36276 F2400.00000
G1 X158.40100 Y152.97800 Z20.20000 E1.74550 F2400.00000
G1 X138.46500 Y152.63200 Z20.20000 E0.65799 F2400.00000
G1 X139.38300 Y99.74600 Z20.20000 E1.74550 F2400.00000
G1 X139.27000 Y99.74500 Z20.20000 E0.00364 F2400.00000
; Layers: 258
G0 X139.27000 Y99.74500 Z20.40000 F2400.00000
G1 X148.09900 Y99.89800 Z20.40000 E0.29140 F2400.00000
G1 X159.20100 Y100.09000 Z20.40000 E0.36642 F2400.00000
G1 X158.28400 Y152.97600 Z20.40000 E1.74550 F2400.00000
G1 X138.35300 Y152.63100 Z20.40000 E0.65782 F2400.00000
G1 X139.27000 Y99.74500 Z20.40000 E1.74550 F2400.00000
G1 X141.97904 Y99.79195 Z20.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 259
G0 X139.27000 Y99.74500 Z20.80000 F20000.00000
G0 X120.55100 Y99.42000 Z20.80000 F20000.00000
G0 X120.55100 Y99.42000 Z20.60000 F20000.00000
G0 X120.55100 Y99.42000 Z20.40000 F20000.00000
; Layers: 260
G0 X120.55100 Y99.42000 Z20.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.63300 Y152.30600 Z20.40000 E1.74550 F2400.00000
G1 X96.89200 Y151.91100 Z20.40000 E0.75057 F2400.00000
G1 X97.80900 Y99.02500 Z20.40000 E1.74550 F2400.00000
G1 X101.80000 Y99.09500 Z20.40000 E0.13172 F2400.00000
G1 X120.55100 Y99.42000 Z20.40000 E0.61888 F2400.00000
G1 X120.66800 Y99.42200 Z20.40000 E0.00377 F2400.00000
; Layers: 261
G0 X120.66800 Y99.42200 Z20.60000 F2400.00000
G1 X119.75100 Y152.30800 Z20.60000 E1.74550 F2400.00000
G1 X97.01200 Y151.91299 Z20.60000 E0.75050 F2400.00000
G1 X97.92900 Y99.02700 Z20.60000 E1.74550 F2400.00000
G1 X101.73100 Y99.09300 Z20.60000 E0.12548 F2400.00000
G1 X120.66800 Y99.42200 Z20.60000 E0.62502 F2400.00000
G1 X120.62103 Y102.13104 Z20.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 262
G0 X120.66800 Y99.42200 Z21.00000 F20000.00000
G0 X139.15800 Y99.74300 Z21.00000 F20000.00000
G0 X139.15800 Y99.74300 Z20.80000 F20000.00000
G0 X139.15800 Y99.74300 Z20.60000 F20000.00000
; Layers: 263
G0 X139.15800 Y99.74300 Z20.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.87000 Y99.89400 Z20.60000 E0.28754 F2400.00000
G1 X159.08400 Y100.08800 Z20.60000 E0.37012 F2400.00000
G1 X158.16701 Y152.97400 Z20.60000 E1.74550 F2400.00000
G1 X138.24100 Y152.62900 Z20.60000 E0.65766 F2400.00000
G1 X139.15800 Y99.74300 Z20.60000 E1.74550 F2400.00000
G1 X139.04500 Y99.74100 Z20.60000 E0.00365 F2400.00000
; Layers: 264
G0 X139.04500 Y99.74100 Z20.80000 F2400.00000
G1 X147.64200 Y99.89000 Z20.80000 E0.28374 F2400.00000
G1 X158.96600 Y100.08600 Z20.80000 E0.37375 F2400.00000
G1 X158.04900 Y152.97200 Z20.80000 E1.74550 F2400.00000
G1 X138.12801 Y152.62700 Z20.80000 E0.65749 F2400.00000
G1 X139.04500 Y99.74100 Z20.80000 E1.74550 F2400.00000
G1 X141.75404 Y99.78795 Z20.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 265
G0 X139.04500 Y99.74100 Z21.20000 F20000.00000
G0 X120.78500 Y99.42400 Z21.20000 F20000.00000
G0 X120.78500 Y99.42400 Z21.00000 F20000.00000
G0 X120.78500 Y99.42400 Z20.80000 F20000.00000
; Layers: 266
G0 X120.78500 Y99.42400 Z20.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X119.86800 Y152.31000 Z20.80000 E1.74550 F2400.00000
G1 X97.13100 Y151.91600 Z20.80000 E0.75043 F2400.00000
G1 X98.04900 Y99.03000 Z20.80000 E1.74550 F2400.00000
G1 X101.66100 Y99.09200 Z20.80000 E0.11921 F2400.00000
G1 X120.78500 Y99.42400 Z20.80000 E0.63119 F2400.00000
G1 X120.90300 Y99.42600 Z20.80000 E0.00380 F2400.00000
; Layers: 267
G0 X120.90300 Y99.42600 Z21.00000 F2400.00000
G1 X119.98500 Y152.31200 Z21.00000 E1.74550 F2400.00000
G1 X97.25100 Y151.91800 Z21.00000 E0.75033 F2400.00000
G1 X98.16800 Y99.03200 Z21.00000 E1.74550 F2400.00000
G1 X101.59200 Y99.09100 Z21.00000 E0.11301 F2400.00000
G1 X120.90300 Y99.42600 Z21.00000 E0.63736 F2400.00000
G1 X120.85598 Y102.13504 Z21.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 268
G0 X120.90300 Y99.42600 Z21.40000 F20000.00000
G0 X138.93300 Y99.73900 Z21.40000 F20000.00000
G0 X138.93300 Y99.73900 Z21.20000 F20000.00000
G0 X138.93300 Y99.73900 Z21.00000 F20000.00000
; Layers: 269
G0 X138.93300 Y99.73900 Z21.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X147.41299 Y99.88600 Z21.00000 E0.27988 F2400.00000
G1 X158.84900 Y100.08400 Z21.00000 E0.37744 F2400.00000
G1 X157.93201 Y152.97000 Z21.00000 E1.74550 F2400.00000
G1 X138.01601 Y152.62500 Z21.00000 E0.65733 F2400.00000
G1 X138.93300 Y99.73900 Z21.00000 E1.74550 F2400.00000
G1 X138.82100 Y99.73700 Z21.00000 E0.00361 F2400.00000
; Layers: 270
G0 X138.82100 Y99.73700 Z21.20000 F2400.00000
G1 X147.18401 Y99.88200 Z21.20000 E0.27602 F2400.00000
G1 X158.73100 Y100.08200 Z21.20000 E0.38111 F2400.00000
G1 X157.81400 Y152.96800 Z21.20000 E1.74550 F2400.00000
G1 X137.90300 Y152.62300 Z21.20000 E0.65716 F2400.00000
G1 X138.82100 Y99.73700 Z21.20000 E1.74550 F2400.00000
G1 X141.53004 Y99.78397 Z21.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 271
G0 X138.82100 Y99.73700 Z21.60000 F20000.00000
G0 X121.02000 Y99.42800 Z21.60000 F20000.00000
G0 X121.02000 Y99.42800 Z21.40000 F20000.00000
G0 X121.02000 Y99.42800 Z21.20000 F20000.00000
; Layers: 272
G0 X121.02000 Y99.42800 Z21.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.10300 Y152.31400 Z21.20000 E1.74550 F2400.00000
G1 X97.37100 Y151.92000 Z21.20000 E0.75027 F2400.00000
G1 X98.28800 Y99.03400 Z21.20000 E1.74550 F2400.00000
G1 X101.52200 Y99.09000 Z21.20000 E0.10674 F2400.00000
G1 X121.02000 Y99.42800 Z21.20000 E0.64353 F2400.00000
G1 X121.13700 Y99.43000 Z21.20000 E0.00377 F2400.00000
; Layers: 273
G0 X121.13700 Y99.43000 Z21.40000 F2400.00000
G1 X120.22000 Y152.31599 Z21.40000 E1.74550 F2400.00000
G1 X97.49100 Y151.92200 Z21.40000 E0.75017 F2400.00000
G1 X98.40800 Y99.03600 Z21.40000 E1.74550 F2400.00000
G1 X101.45300 Y99.08900 Z21.40000 E0.10050 F2400.00000
G1 X121.13700 Y99.43000 Z21.40000 E0.64967 F2400.00000
G1 X121.09003 Y102.13904 Z21.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 274
G0 X121.13700 Y99.43000 Z21.80000 F20000.00000
G0 X138.70799 Y99.73500 Z21.80000 F20000.00000
G0 X138.70799 Y99.73500 Z21.60000 F20000.00000
G0 X138.70799 Y99.73500 Z21.40000 F20000.00000
; Layers: 275
G0 X138.70799 Y99.73500 Z21.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.95599 Y99.87800 Z21.40000 E0.27222 F2400.00000
G1 X158.61400 Y100.08000 Z21.40000 E0.38477 F2400.00000
G1 X157.69701 Y152.96600 Z21.40000 E1.74550 F2400.00000
G1 X137.79100 Y152.62100 Z21.40000 E0.65700 F2400.00000
G1 X138.70799 Y99.73500 Z21.40000 E1.74550 F2400.00000
G1 X138.59599 Y99.73300 Z21.40000 E0.00361 F2400.00000
; Layers: 276
G0 X138.59599 Y99.73300 Z21.60000 F2400.00000
G1 X146.72701 Y99.87400 Z21.60000 E0.26836 F2400.00000
G1 X158.49699 Y100.07800 Z21.60000 E0.38847 F2400.00000
G1 X157.57899 Y152.96400 Z21.60000 E1.74550 F2400.00000
G1 X137.67900 Y152.61900 Z21.60000 E0.65680 F2400.00000
G1 X138.59599 Y99.73300 Z21.60000 E1.74550 F2400.00000
G1 X141.30503 Y99.77998 Z21.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 277
G0 X138.59599 Y99.73300 Z22.00000 F20000.00000
G0 X121.25500 Y99.43200 Z22.00000 F20000.00000
G0 X121.25500 Y99.43200 Z21.80000 F20000.00000
G0 X121.25500 Y99.43200 Z21.60000 F20000.00000
; Layers: 278
G0 X121.25500 Y99.43200 Z21.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.33800 Y152.31799 Z21.60000 E1.74550 F2400.00000
G1 X97.61000 Y151.92400 Z21.60000 E0.75014 F2400.00000
G1 X98.52800 Y99.03800 Z21.60000 E1.74550 F2400.00000
G1 X101.38300 Y99.08700 Z21.60000 E0.09423 F2400.00000
G1 X121.25500 Y99.43200 Z21.60000 E0.65587 F2400.00000
G1 X121.37200 Y99.43400 Z21.60000 E0.00377 F2400.00000
; Layers: 279
G0 X121.37200 Y99.43400 Z21.80000 F2400.00000
G1 X120.45500 Y152.32001 Z21.80000 E1.74550 F2400.00000
G1 X97.73000 Y151.92599 Z21.80000 E0.75004 F2400.00000
G1 X98.64700 Y99.04000 Z21.80000 E1.74550 F2400.00000
G1 X101.31400 Y99.08600 Z21.80000 E0.08802 F2400.00000
G1 X121.37200 Y99.43400 Z21.80000 E0.66201 F2400.00000
G1 X121.32503 Y102.14304 Z21.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 280
G0 X121.37200 Y99.43400 Z22.20000 F20000.00000
G0 X138.48399 Y99.73100 Z22.20000 F20000.00000
G0 X138.48399 Y99.73100 Z22.00000 F20000.00000
G0 X138.48399 Y99.73100 Z21.80000 F20000.00000
; Layers: 281
G0 X138.48399 Y99.73100 Z21.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.49800 Y99.87000 Z21.80000 E0.26450 F2400.00000
G1 X158.37900 Y100.07600 Z21.80000 E0.39213 F2400.00000
G1 X157.46201 Y152.96201 Z21.80000 E1.74550 F2400.00000
G1 X137.56599 Y152.61700 Z21.80000 E0.65667 F2400.00000
G1 X138.48399 Y99.73100 Z21.80000 E1.74550 F2400.00000
G1 X138.37100 Y99.72900 Z21.80000 E0.00365 F2400.00000
; Layers: 282
G0 X138.37100 Y99.72900 Z22.00000 F2400.00000
G1 X146.27000 Y99.86600 Z22.00000 E0.26071 F2400.00000
G1 X158.26199 Y100.07400 Z22.00000 E0.39580 F2400.00000
G1 X157.34399 Y152.96001 Z22.00000 E1.74550 F2400.00000
G1 X137.45399 Y152.61501 Z22.00000 E0.65647 F2400.00000
G1 X138.37100 Y99.72900 Z22.00000 E1.74550 F2400.00000
G1 X141.08004 Y99.77598 Z22.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 283
G0 X138.37100 Y99.72900 Z22.40000 F20000.00000
G0 X121.49000 Y99.43600 Z22.40000 F20000.00000
G0 X121.49000 Y99.43600 Z22.20000 F20000.00000
G0 X121.49000 Y99.43600 Z22.00000 F20000.00000
; Layers: 284
G0 X121.49000 Y99.43600 Z22.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.57200 Y152.32201 Z22.00000 E1.74550 F2400.00000
G1 X97.85000 Y151.92799 Z22.00000 E0.74994 F2400.00000
G1 X98.76700 Y99.04200 Z22.00000 E1.74550 F2400.00000
G1 X101.24500 Y99.08500 Z22.00000 E0.08179 F2400.00000
G1 X121.49000 Y99.43600 Z22.00000 E0.66819 F2400.00000
G1 X121.60700 Y99.43800 Z22.00000 E0.00377 F2400.00000
; Layers: 285
G0 X121.60700 Y99.43800 Z22.20000 F2400.00000
G1 X120.69000 Y152.32401 Z22.20000 E1.74550 F2400.00000
G1 X97.97000 Y151.92999 Z22.20000 E0.74987 F2400.00000
G1 X98.88700 Y99.04400 Z22.20000 E1.74550 F2400.00000
G1 X101.17500 Y99.08400 Z22.20000 E0.07552 F2400.00000
G1 X121.60700 Y99.43800 Z22.20000 E0.67436 F2400.00000
G1 X121.56003 Y102.14704 Z22.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 286
G0 X121.60700 Y99.43800 Z22.60000 F20000.00000
G0 X138.25900 Y99.72700 Z22.60000 F20000.00000
G0 X138.25900 Y99.72700 Z22.40000 F20000.00000
G0 X138.25900 Y99.72700 Z22.20000 F20000.00000
; Layers: 287
G0 X138.25900 Y99.72700 Z22.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X146.04100 Y99.86200 Z22.20000 E0.25684 F2400.00000
G1 X158.14400 Y100.07200 Z22.20000 E0.39946 F2400.00000
G1 X157.22701 Y152.95799 Z22.20000 E1.74550 F2400.00000
G1 X137.34200 Y152.61301 Z22.20000 E0.65630 F2400.00000
G1 X138.25900 Y99.72700 Z22.20000 E1.74550 F2400.00000
G1 X138.14700 Y99.72500 Z22.20000 E0.00361 F2400.00000
; Layers: 288
G0 X138.14700 Y99.72500 Z22.40000 F2400.00000
G1 X145.81300 Y99.85800 Z22.40000 E0.25302 F2400.00000
G1 X158.02699 Y100.07000 Z22.40000 E0.40312 F2400.00000
G1 X157.10899 Y152.95599 Z22.40000 E1.74550 F2400.00000
G1 X137.22900 Y152.61099 Z22.40000 E0.65614 F2400.00000
G1 X138.14700 Y99.72500 Z22.40000 E1.74550 F2400.00000
G1 X140.85604 Y99.77200 Z22.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 289
G0 X138.14700 Y99.72500 Z22.80000 F20000.00000
G0 X121.72400 Y99.44000 Z22.80000 F20000.00000
G0 X121.72400 Y99.44000 Z22.60000 F20000.00000
G0 X121.72400 Y99.44000 Z22.40000 F20000.00000
; Layers: 290
G0 X121.72400 Y99.44000 Z22.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X120.80700 Y152.32600 Z22.40000 E1.74550 F2400.00000
G1 X98.08900 Y151.93201 Z22.40000 E0.74981 F2400.00000
G1 X99.00700 Y99.04600 Z22.40000 E1.74550 F2400.00000
G1 X101.10600 Y99.08300 Z22.40000 E0.06928 F2400.00000
G1 X121.72400 Y99.44000 Z22.40000 E0.68050 F2400.00000
G1 X121.84200 Y99.44200 Z22.40000 E0.00380 F2400.00000
; Layers: 291
G0 X121.84200 Y99.44200 Z22.60000 F2400.00000
G1 X120.92400 Y152.32800 Z22.60000 E1.74550 F2400.00000
G1 X98.20900 Y151.93401 Z22.60000 E0.74971 F2400.00000
G1 X99.12600 Y99.04800 Z22.60000 E1.74550 F2400.00000
G1 X101.03600 Y99.08100 Z22.60000 E0.06304 F2400.00000
G1 X121.84200 Y99.44200 Z22.60000 E0.68670 F2400.00000
G1 X121.79498 Y102.15104 Z22.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 292
G0 X121.84200 Y99.44200 Z23.00000 F20000.00000
G0 X138.03400 Y99.72300 Z23.00000 F20000.00000
G0 X138.03400 Y99.72300 Z22.80000 F20000.00000
G0 X138.03400 Y99.72300 Z22.60000 F20000.00000
; Layers: 293
G0 X138.03400 Y99.72300 Z22.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.58400 Y99.85400 Z22.60000 E0.24919 F2400.00000
G1 X157.90900 Y100.06800 Z22.60000 E0.40679 F2400.00000
G1 X156.99200 Y152.95399 Z22.60000 E1.74550 F2400.00000
G1 X137.11700 Y152.60899 Z22.60000 E0.65597 F2400.00000
G1 X138.03400 Y99.72300 Z22.60000 E1.74550 F2400.00000
G1 X137.92200 Y99.72100 Z22.60000 E0.00361 F2400.00000
; Layers: 294
G0 X137.92200 Y99.72100 Z22.80000 F2400.00000
G1 X145.35500 Y99.85000 Z22.80000 E0.24533 F2400.00000
G1 X157.79201 Y100.06600 Z22.80000 E0.41048 F2400.00000
G1 X156.87500 Y152.95200 Z22.80000 E1.74550 F2400.00000
G1 X137.00500 Y152.60699 Z22.80000 E0.65581 F2400.00000
G1 X137.92200 Y99.72100 Z22.80000 E1.74550 F2400.00000
G1 X140.63104 Y99.76802 Z22.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 295
G0 X137.92200 Y99.72100 Z23.20000 F20000.00000
G0 X121.95900 Y99.44400 Z23.20000 F20000.00000
G0 X121.95900 Y99.44400 Z23.00000 F20000.00000
G0 X121.95900 Y99.44400 Z22.80000 F20000.00000
; Layers: 296
G0 X121.95900 Y99.44400 Z22.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.04200 Y152.33000 Z22.80000 E1.74550 F2400.00000
G1 X98.32900 Y151.93600 Z22.80000 E0.74964 F2400.00000
G1 X99.24600 Y99.05000 Z22.80000 E1.74550 F2400.00000
G1 X100.96700 Y99.08000 Z22.80000 E0.05680 F2400.00000
G1 X121.95900 Y99.44400 Z22.80000 E0.69284 F2400.00000
G1 X122.07600 Y99.44600 Z22.80000 E0.00377 F2400.00000
; Layers: 297
G0 X122.07600 Y99.44600 Z23.00000 F2400.00000
G1 X121.15900 Y152.33200 Z23.00000 E1.74550 F2400.00000
G1 X98.44900 Y151.93800 Z23.00000 E0.74954 F2400.00000
G1 X99.36600 Y99.05200 Z23.00000 E1.74550 F2400.00000
G1 X100.89700 Y99.07900 Z23.00000 E0.05053 F2400.00000
G1 X122.07600 Y99.44600 Z23.00000 E0.69901 F2400.00000
G1 X122.02902 Y102.15504 Z23.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 298
G0 X122.07600 Y99.44600 Z23.40000 F20000.00000
G0 X137.81000 Y99.71900 Z23.40000 F20000.00000
G0 X137.81000 Y99.71900 Z23.20000 F20000.00000
G0 X137.81000 Y99.71900 Z23.00000 F20000.00000
; Layers: 299
G0 X137.81000 Y99.71900 Z23.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X145.12700 Y99.84600 Z23.00000 E0.24150 F2400.00000
G1 X157.67400 Y100.06400 Z23.00000 E0.41411 F2400.00000
G1 X156.75700 Y152.95000 Z23.00000 E1.74550 F2400.00000
G1 X136.89200 Y152.60500 Z23.00000 E0.65564 F2400.00000
G1 X137.81000 Y99.71900 Z23.00000 E1.74550 F2400.00000
G1 X137.69701 Y99.71700 Z23.00000 E0.00365 F2400.00000
; Layers: 300
G0 X137.69701 Y99.71700 Z23.20000 F2400.00000
G1 X144.89799 Y99.84200 Z23.20000 E0.23767 F2400.00000
G1 X157.55701 Y100.06200 Z23.20000 E0.41781 F2400.00000
G1 X156.64000 Y152.94800 Z23.20000 E1.74550 F2400.00000
G1 X136.78000 Y152.60300 Z23.20000 E0.65548 F2400.00000
G1 X137.69701 Y99.71700 Z23.20000 E1.74550 F2400.00000
G1 X140.40605 Y99.76403 Z23.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 301
G0 X137.69701 Y99.71700 Z23.60000 F20000.00000
G0 X122.19400 Y99.44800 Z23.60000 F20000.00000
G0 X122.19400 Y99.44800 Z23.40000 F20000.00000
G0 X122.19400 Y99.44800 Z23.20000 F20000.00000
; Layers: 302
G0 X122.19400 Y99.44800 Z23.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.27600 Y152.33400 Z23.20000 E1.74550 F2400.00000
G1 X98.56800 Y151.94000 Z23.20000 E0.74948 F2400.00000
G1 X99.48600 Y99.05400 Z23.20000 E1.74550 F2400.00000
G1 X100.82800 Y99.07800 Z23.20000 E0.04429 F2400.00000
G1 X122.19400 Y99.44800 Z23.20000 E0.70518 F2400.00000
G1 X122.31100 Y99.45000 Z23.20000 E0.00377 F2400.00000
; Layers: 303
G0 X122.31100 Y99.45000 Z23.40000 F2400.00000
G1 X121.39400 Y152.33600 Z23.40000 E1.74550 F2400.00000
G1 X98.68800 Y151.94299 Z23.40000 E0.74941 F2400.00000
G1 X99.60500 Y99.05700 Z23.40000 E1.74550 F2400.00000
G1 X100.75900 Y99.07700 Z23.40000 E0.03809 F2400.00000
G1 X122.31100 Y99.45000 Z23.40000 E0.71132 F2400.00000
G1 X122.26402 Y102.15904 Z23.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 304
G0 X122.31100 Y99.45000 Z23.80000 F20000.00000
G0 X137.58501 Y99.71500 Z23.80000 F20000.00000
G0 X137.58501 Y99.71500 Z23.60000 F20000.00000
G0 X137.58501 Y99.71500 Z23.40000 F20000.00000
; Layers: 305
G0 X137.58501 Y99.71500 Z23.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.66901 Y99.83800 Z23.40000 E0.23381 F2400.00000
G1 X157.43900 Y100.06000 Z23.40000 E0.42147 F2400.00000
G1 X156.52200 Y152.94600 Z23.40000 E1.74550 F2400.00000
G1 X136.66800 Y152.60100 Z23.40000 E0.65528 F2400.00000
G1 X137.58501 Y99.71500 Z23.40000 E1.74550 F2400.00000
G1 X137.47200 Y99.71300 Z23.40000 E0.00365 F2400.00000
; Layers: 306
G0 X137.47200 Y99.71300 Z23.60000 F2400.00000
G1 X144.44099 Y99.83400 Z23.60000 E0.23001 F2400.00000
G1 X157.32201 Y100.05800 Z23.60000 E0.42514 F2400.00000
G1 X156.40500 Y152.94400 Z23.60000 E1.74550 F2400.00000
G1 X136.55499 Y152.59900 Z23.60000 E0.65515 F2400.00000
G1 X137.47200 Y99.71300 Z23.60000 E1.74550 F2400.00000
G1 X140.18104 Y99.76003 Z23.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 307
G0 X137.47200 Y99.71300 Z24.00000 F20000.00000
G0 X122.42800 Y99.45200 Z24.00000 F20000.00000
G0 X122.42800 Y99.45200 Z23.80000 F20000.00000
G0 X122.42800 Y99.45200 Z23.60000 F20000.00000
; Layers: 308
G0 X122.42800 Y99.45200 Z23.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.51100 Y152.33800 Z23.60000 E1.74550 F2400.00000
G1 X98.80800 Y151.94501 Z23.60000 E0.74931 F2400.00000
G1 X99.72500 Y99.05900 Z23.60000 E1.74550 F2400.00000
G1 X100.68900 Y99.07500 Z23.60000 E0.03182 F2400.00000
G1 X122.42800 Y99.45200 Z23.60000 E0.71749 F2400.00000
G1 X122.54600 Y99.45400 Z23.60000 E0.00380 F2400.00000
; Layers: 309
G0 X122.54600 Y99.45400 Z23.80000 F2400.00000
G1 X121.62900 Y152.34000 Z23.80000 E1.74550 F2400.00000
G1 X98.92800 Y151.94701 Z23.80000 E0.74925 F2400.00000
G1 X99.84500 Y99.06100 Z23.80000 E1.74550 F2400.00000
G1 X100.62000 Y99.07400 Z23.80000 E0.02558 F2400.00000
G1 X122.54600 Y99.45400 Z23.80000 E0.72367 F2400.00000
G1 X122.49903 Y102.16304 Z23.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 310
G0 X122.54600 Y99.45400 Z24.20000 F20000.00000
G0 X137.36000 Y99.71100 Z24.20000 F20000.00000
G0 X137.36000 Y99.71100 Z24.00000 F20000.00000
G0 X137.36000 Y99.71100 Z23.80000 F20000.00000
; Layers: 311
G0 X137.36000 Y99.71100 Z23.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X144.21201 Y99.83000 Z23.80000 E0.22615 F2400.00000
G1 X157.20500 Y100.05600 Z23.80000 E0.42883 F2400.00000
G1 X156.28700 Y152.94200 Z23.80000 E1.74550 F2400.00000
G1 X136.44299 Y152.59700 Z23.80000 E0.65495 F2400.00000
G1 X137.36000 Y99.71100 Z23.80000 E1.74550 F2400.00000
G1 X137.24800 Y99.70900 Z23.80000 E0.00361 F2400.00000
; Layers: 312
G0 X137.24800 Y99.70900 Z24.00000 F2400.00000
G1 X143.98300 Y99.82600 Z24.00000 E0.22229 F2400.00000
G1 X157.08701 Y100.05400 Z24.00000 E0.43250 F2400.00000
G1 X156.17000 Y152.94000 Z24.00000 E1.74550 F2400.00000
G1 X136.33000 Y152.59500 Z24.00000 E0.65482 F2400.00000
G1 X137.24800 Y99.70900 Z24.00000 E1.74550 F2400.00000
G1 X139.95704 Y99.75606 Z24.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 313
G0 X137.24800 Y99.70900 Z24.40000 F20000.00000
G0 X122.66300 Y99.45600 Z24.40000 F20000.00000
G0 X122.66300 Y99.45600 Z24.20000 F20000.00000
G0 X122.66300 Y99.45600 Z24.00000 F20000.00000
; Layers: 314
G0 X122.66300 Y99.45600 Z24.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.74600 Y152.34200 Z24.00000 E1.74550 F2400.00000
G1 X99.04700 Y151.94901 Z24.00000 E0.74918 F2400.00000
G1 X99.96500 Y99.06300 Z24.00000 E1.74550 F2400.00000
G1 X100.55000 Y99.07300 Z24.00000 E0.01931 F2400.00000
G1 X122.66300 Y99.45600 Z24.00000 E0.72984 F2400.00000
G1 X122.78100 Y99.45900 Z24.00000 E0.00380 F2400.00000
; Layers: 315
G0 X122.78100 Y99.45900 Z24.20000 F2400.00000
G1 X121.86300 Y152.34500 Z24.20000 E1.74550 F2400.00000
G1 X99.16700 Y151.95100 Z24.20000 E0.74908 F2400.00000
G1 X100.08400 Y99.06500 Z24.20000 E1.74550 F2400.00000
G1 X100.48100 Y99.07200 Z24.20000 E0.01310 F2400.00000
G1 X122.78100 Y99.45900 Z24.20000 E0.73601 F2400.00000
G1 X122.73397 Y102.16804 Z24.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 316
G0 X122.78100 Y99.45900 Z24.60000 F20000.00000
G0 X137.13499 Y99.70700 Z24.60000 F20000.00000
G0 X137.13499 Y99.70700 Z24.40000 F20000.00000
G0 X137.13499 Y99.70700 Z24.20000 F20000.00000
; Layers: 317
G0 X137.13499 Y99.70700 Z24.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.75500 Y99.82200 Z24.20000 E0.21849 F2400.00000
G1 X156.97000 Y100.05200 Z24.20000 E0.43616 F2400.00000
G1 X156.05200 Y152.93800 Z24.20000 E1.74550 F2400.00000
G1 X136.21800 Y152.59300 Z24.20000 E0.65462 F2400.00000
G1 X137.13499 Y99.70700 Z24.20000 E1.74550 F2400.00000
G1 X137.02299 Y99.70600 Z24.20000 E0.00361 F2400.00000
; Layers: 318
G0 X137.02299 Y99.70600 Z24.40000 F2400.00000
G1 X143.52600 Y99.81800 Z24.40000 E0.21463 F2400.00000
G1 X156.85201 Y100.04900 Z24.40000 E0.43982 F2400.00000
G1 X155.93500 Y152.93500 Z24.40000 E1.74550 F2400.00000
G1 X136.10600 Y152.59200 Z24.40000 E0.65445 F2400.00000
G1 X137.02299 Y99.70600 Z24.40000 E1.74550 F2400.00000
G1 X139.73204 Y99.75266 Z24.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 319
G0 X137.02299 Y99.70600 Z24.80000 F20000.00000
G0 X122.89800 Y99.46100 Z24.80000 F20000.00000
G0 X122.89800 Y99.46100 Z24.60000 F20000.00000
G0 X122.89800 Y99.46100 Z24.40000 F20000.00000
; Layers: 320
G0 X122.89800 Y99.46100 Z24.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X121.98100 Y152.34700 Z24.40000 E1.74550 F2400.00000
G1 X99.28700 Y151.95300 Z24.40000 E0.74901 F2400.00000
G1 X100.20400 Y99.06700 Z24.40000 E1.74550 F2400.00000
G1 X100.41100 Y99.07100 Z24.40000 E0.00683 F2400.00000
G1 X122.89800 Y99.46100 Z24.40000 E0.74218 F2400.00000
G1 X123.01500 Y99.46300 Z24.40000 E0.00377 F2400.00000
; Layers: 321
G0 X123.01500 Y99.46300 Z24.60000 F2400.00000
G1 X122.09800 Y152.34900 Z24.60000 E1.74550 F2400.00000
G1 X99.40700 Y151.95500 Z24.60000 E0.74892 F2400.00000
G1 X100.32400 Y99.06900 Z24.60000 E1.74550 F2400.00000
G1 X100.34200 Y99.06900 Z24.60000 E0.00059 F2400.00000
G1 X123.01500 Y99.46300 Z24.60000 E0.74832 F2400.00000
G1 X122.96803 Y102.17204 Z24.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 322
G0 X123.01500 Y99.46300 Z25.00000 F20000.00000
G0 X136.91100 Y99.70400 Z25.00000 F20000.00000
G0 X136.91100 Y99.70400 Z24.80000 F20000.00000
G0 X136.91100 Y99.70400 Z24.60000 F20000.00000
; Layers: 323
G0 X136.91100 Y99.70400 Z24.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X143.29800 Y99.81400 Z24.60000 E0.21080 F2400.00000
G1 X156.73500 Y100.04700 Z24.60000 E0.44349 F2400.00000
G1 X155.81700 Y152.93300 Z24.60000 E1.74550 F2400.00000
G1 X135.99300 Y152.59000 Z24.60000 E0.65429 F2400.00000
G1 X136.91100 Y99.70400 Z24.60000 E1.74550 F2400.00000
G1 X136.79800 Y99.70200 Z24.60000 E0.00365 F2400.00000
; Layers: 324
G0 X136.79800 Y99.70200 Z24.80000 F2400.00000
G1 X143.06900 Y99.81000 Z24.80000 E0.20697 F2400.00000
G1 X156.61700 Y100.04500 Z24.80000 E0.44715 F2400.00000
G1 X155.70000 Y152.93100 Z24.80000 E1.74550 F2400.00000
G1 X135.88100 Y152.58800 Z24.80000 E0.65412 F2400.00000
G1 X136.79800 Y99.70200 Z24.80000 E1.74550 F2400.00000
G1 X139.50705 Y99.74866 Z24.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 325
G0 X136.79800 Y99.70200 Z25.20000 F20000.00000
G0 X123.13300 Y99.46500 Z25.20000 F20000.00000
G0 X123.13300 Y99.46500 Z25.00000 F20000.00000
G0 X123.13300 Y99.46500 Z24.80000 F20000.00000
; Layers: 326
G0 X123.13300 Y99.46500 Z24.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.21500 Y152.35100 Z24.80000 E1.74550 F2400.00000
G1 X99.52600 Y151.95700 Z24.80000 E0.74885 F2400.00000
G1 X100.44400 Y99.07100 Z24.80000 E1.74550 F2400.00000
G1 X123.13300 Y99.46500 Z24.80000 E0.74885 F2400.00000
G1 X123.25000 Y99.46700 Z24.80000 E0.00377 F2400.00000
; Layers: 327
G0 X123.25000 Y99.46700 Z25.00000 F2400.00000
G1 X122.33300 Y152.35300 Z25.00000 E1.74550 F2400.00000
G1 X99.64600 Y151.95900 Z25.00000 E0.74878 F2400.00000
G1 X100.56300 Y99.07300 Z25.00000 E1.74550 F2400.00000
G1 X111.98100 Y99.27100 Z25.00000 E0.37685 F2400.00000
G1 X123.25000 Y99.46700 Z25.00000 E0.37193 F2400.00000
G1 X123.20303 Y102.17604 Z25.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 328
G0 X123.25000 Y99.46700 Z25.40000 F20000.00000
G0 X136.68600 Y99.70000 Z25.40000 F20000.00000
G0 X136.68600 Y99.70000 Z25.20000 F20000.00000
G0 X136.68600 Y99.70000 Z25.00000 F20000.00000
; Layers: 329
G0 X136.68600 Y99.70000 Z25.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.84000 Y99.80600 Z25.00000 E0.20311 F2400.00000
G1 X156.50000 Y100.04300 Z25.00000 E0.45085 F2400.00000
G1 X155.58299 Y152.92900 Z25.00000 E1.74550 F2400.00000
G1 X135.76900 Y152.58600 Z25.00000 E0.65396 F2400.00000
G1 X136.68600 Y99.70000 Z25.00000 E1.74550 F2400.00000
G1 X136.57401 Y99.69800 Z25.00000 E0.00361 F2400.00000
; Layers: 330
G0 X136.57401 Y99.69800 Z25.20000 F2400.00000
G1 X142.61200 Y99.80200 Z25.20000 E0.19928 F2400.00000
G1 X156.38300 Y100.04100 Z25.20000 E0.45451 F2400.00000
G1 X155.46500 Y152.92700 Z25.20000 E1.74550 F2400.00000
G1 X135.65601 Y152.58400 Z25.20000 E0.65379 F2400.00000
G1 X136.57401 Y99.69800 Z25.20000 E1.74550 F2400.00000
G1 X139.28305 Y99.74466 Z25.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 331
G0 X136.57401 Y99.69800 Z25.60000 F20000.00000
G0 X123.36700 Y99.46900 Z25.60000 F20000.00000
G0 X123.36700 Y99.46900 Z25.40000 F20000.00000
G0 X123.36700 Y99.46900 Z25.20000 F20000.00000
; Layers: 332
G0 X123.36700 Y99.46900 Z25.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.45000 Y152.35500 Z25.20000 E1.74550 F2400.00000
G1 X99.76600 Y151.96100 Z25.20000 E0.74868 F2400.00000
G1 X100.68300 Y99.07500 Z25.20000 E1.74550 F2400.00000
G1 X112.00600 Y99.27200 Z25.20000 E0.37372 F2400.00000
G1 X123.36700 Y99.46900 Z25.20000 E0.37497 F2400.00000
G1 X123.48500 Y99.47100 Z25.20000 E0.00380 F2400.00000
; Layers: 333
G0 X123.48500 Y99.47100 Z25.40000 F2400.00000
G1 X122.56800 Y152.35699 Z25.40000 E1.74550 F2400.00000
G1 X99.88600 Y151.96300 Z25.40000 E0.74862 F2400.00000
G1 X100.80300 Y99.07700 Z25.40000 E1.74550 F2400.00000
G1 X112.03100 Y99.27200 Z25.40000 E0.37058 F2400.00000
G1 X123.48500 Y99.47100 Z25.40000 E0.37804 F2400.00000
G1 X123.43803 Y102.18004 Z25.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 334
G0 X123.48500 Y99.47100 Z25.80000 F20000.00000
G0 X136.46100 Y99.69600 Z25.80000 F20000.00000
G0 X136.46100 Y99.69600 Z25.60000 F20000.00000
G0 X136.46100 Y99.69600 Z25.40000 F20000.00000
; Layers: 335
G0 X136.46100 Y99.69600 Z25.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.38300 Y99.79900 Z25.40000 E0.19546 F2400.00000
G1 X156.26500 Y100.03900 Z25.40000 E0.45817 F2400.00000
G1 X155.34801 Y152.92500 Z25.40000 E1.74550 F2400.00000
G1 X135.54401 Y152.58200 Z25.40000 E0.65363 F2400.00000
G1 X136.46100 Y99.69600 Z25.40000 E1.74550 F2400.00000
G1 X136.34900 Y99.69400 Z25.40000 E0.00361 F2400.00000
; Layers: 336
G0 X136.34900 Y99.69400 Z25.60000 F2400.00000
G1 X142.15401 Y99.79500 Z25.60000 E0.19159 F2400.00000
G1 X156.14799 Y100.03700 Z25.60000 E0.46187 F2400.00000
G1 X155.23100 Y152.92300 Z25.60000 E1.74550 F2400.00000
G1 X135.43201 Y152.58000 Z25.60000 E0.65346 F2400.00000
G1 X136.34900 Y99.69400 Z25.60000 E1.74550 F2400.00000
G1 X139.05804 Y99.74113 Z25.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 337
G0 X136.34900 Y99.69400 Z26.00000 F20000.00000
G0 X123.60200 Y99.47300 Z26.00000 F20000.00000
G0 X123.60200 Y99.47300 Z25.80000 F20000.00000
G0 X123.60200 Y99.47300 Z25.60000 F20000.00000
; Layers: 338
G0 X123.60200 Y99.47300 Z25.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.68500 Y152.35899 Z25.60000 E1.74550 F2400.00000
G1 X100.00600 Y151.96500 Z25.60000 E0.74852 F2400.00000
G1 X100.92300 Y99.07900 Z25.60000 E1.74550 F2400.00000
G1 X112.05600 Y99.27300 Z25.60000 E0.36744 F2400.00000
G1 X123.60200 Y99.47300 Z25.60000 E0.38108 F2400.00000
G1 X123.72000 Y99.47500 Z25.60000 E0.00380 F2400.00000
; Layers: 339
G0 X123.72000 Y99.47500 Z25.80000 F2400.00000
G1 X122.80200 Y152.36099 Z25.80000 E1.74550 F2400.00000
G1 X100.12500 Y151.96700 Z25.80000 E0.74845 F2400.00000
G1 X101.04300 Y99.08100 Z25.80000 E1.74550 F2400.00000
G1 X112.08100 Y99.27300 Z25.80000 E0.36431 F2400.00000
G1 X123.72000 Y99.47500 Z25.80000 E0.38414 F2400.00000
G1 X123.67298 Y102.18404 Z25.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 340
G0 X123.72000 Y99.47500 Z26.20000 F20000.00000
G0 X136.23700 Y99.69200 Z26.20000 F20000.00000
G0 X136.23700 Y99.69200 Z26.00000 F20000.00000
G0 X136.23700 Y99.69200 Z25.80000 F20000.00000
; Layers: 341
G0 X136.23700 Y99.69200 Z25.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.92599 Y99.79100 Z25.80000 E0.18777 F2400.00000
G1 X156.03101 Y100.03500 Z25.80000 E0.46554 F2400.00000
G1 X155.11301 Y152.92101 Z25.80000 E1.74550 F2400.00000
G1 X135.31900 Y152.57800 Z25.80000 E0.65330 F2400.00000
G1 X136.23700 Y99.69200 Z25.80000 E1.74550 F2400.00000
G1 X136.12399 Y99.69000 Z25.80000 E0.00365 F2400.00000
; Layers: 342
G0 X136.12399 Y99.69000 Z26.00000 F2400.00000
G1 X141.69701 Y99.78700 Z26.00000 E0.18394 F2400.00000
G1 X155.91299 Y100.03300 Z26.00000 E0.46920 F2400.00000
G1 X154.99600 Y152.91901 Z26.00000 E1.74550 F2400.00000
G1 X135.20700 Y152.57600 Z26.00000 E0.65314 F2400.00000
G1 X136.12399 Y99.69000 Z26.00000 E1.74550 F2400.00000
G1 X138.83303 Y99.73715 Z26.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 343
G0 X136.12399 Y99.69000 Z26.40000 F20000.00000
G0 X123.83700 Y99.47700 Z26.40000 F20000.00000
G0 X123.83700 Y99.47700 Z26.20000 F20000.00000
G0 X123.83700 Y99.47700 Z26.00000 F20000.00000
; Layers: 344
G0 X123.83700 Y99.47700 Z26.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X122.92000 Y152.36301 Z26.00000 E1.74550 F2400.00000
G1 X100.24500 Y151.97000 Z26.00000 E0.74839 F2400.00000
G1 X101.16200 Y99.08400 Z26.00000 E1.74550 F2400.00000
G1 X112.10600 Y99.27300 Z26.00000 E0.36121 F2400.00000
G1 X123.83700 Y99.47700 Z26.00000 E0.38718 F2400.00000
G1 X123.95400 Y99.47900 Z26.00000 E0.00377 F2400.00000
; Layers: 345
G0 X123.95400 Y99.47900 Z26.20000 F2400.00000
G1 X123.03700 Y152.36501 Z26.20000 E1.74550 F2400.00000
G1 X100.36500 Y151.97200 Z26.20000 E0.74829 F2400.00000
G1 X101.28200 Y99.08600 Z26.20000 E1.74550 F2400.00000
G1 X112.13200 Y99.27400 Z26.20000 E0.35810 F2400.00000
G1 X123.95400 Y99.47900 Z26.20000 E0.39018 F2400.00000
G1 X123.90703 Y102.18804 Z26.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 346
G0 X123.95400 Y99.47900 Z26.60000 F20000.00000
G0 X136.01199 Y99.68800 Z26.60000 F20000.00000
G0 X136.01199 Y99.68800 Z26.40000 F20000.00000
G0 X136.01199 Y99.68800 Z26.20000 F20000.00000
; Layers: 347
G0 X136.01199 Y99.68800 Z26.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.46800 Y99.78300 Z26.20000 E0.18008 F2400.00000
G1 X155.79601 Y100.03100 Z26.20000 E0.47289 F2400.00000
G1 X154.87900 Y152.91701 Z26.20000 E1.74550 F2400.00000
G1 X135.09500 Y152.57401 Z26.20000 E0.65297 F2400.00000
G1 X136.01199 Y99.68800 Z26.20000 E1.74550 F2400.00000
G1 X135.89900 Y99.68600 Z26.20000 E0.00365 F2400.00000
; Layers: 348
G0 X135.89900 Y99.68600 Z26.40000 F2400.00000
G1 X141.24001 Y99.77900 Z26.40000 E0.17628 F2400.00000
G1 X155.67900 Y100.02900 Z26.40000 E0.47656 F2400.00000
G1 X154.76100 Y152.91499 Z26.40000 E1.74550 F2400.00000
G1 X134.98199 Y152.57201 Z26.40000 E0.65281 F2400.00000
G1 X135.89900 Y99.68600 Z26.40000 E1.74550 F2400.00000
G1 X138.60804 Y99.73317 Z26.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 349
G0 X135.89900 Y99.68600 Z26.80000 F20000.00000
G0 X124.07200 Y99.48100 Z26.80000 F20000.00000
G0 X124.07200 Y99.48100 Z26.60000 F20000.00000
G0 X124.07200 Y99.48100 Z26.40000 F20000.00000
; Layers: 350
G0 X124.07200 Y99.48100 Z26.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.15400 Y152.36700 Z26.40000 E1.74550 F2400.00000
G1 X100.48500 Y151.97400 Z26.40000 E0.74819 F2400.00000
G1 X101.40200 Y99.08800 Z26.40000 E1.74550 F2400.00000
G1 X112.15700 Y99.27400 Z26.40000 E0.35497 F2400.00000
G1 X124.07200 Y99.48100 Z26.40000 E0.39325 F2400.00000
G1 X124.18900 Y99.48300 Z26.40000 E0.00377 F2400.00000
; Layers: 351
G0 X124.18900 Y99.48300 Z26.60000 F2400.00000
G1 X123.27200 Y152.36900 Z26.60000 E1.74550 F2400.00000
G1 X100.60500 Y151.97600 Z26.60000 E0.74812 F2400.00000
G1 X101.52200 Y99.09000 Z26.60000 E1.74550 F2400.00000
G1 X112.18200 Y99.27500 Z26.60000 E0.35183 F2400.00000
G1 X124.18900 Y99.48300 Z26.60000 E0.39629 F2400.00000
G1 X124.14203 Y102.19204 Z26.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 352
G0 X124.18900 Y99.48300 Z27.00000 F20000.00000
G0 X135.78700 Y99.68400 Z27.00000 F20000.00000
G0 X135.78700 Y99.68400 Z26.80000 F20000.00000
G0 X135.78700 Y99.68400 Z26.60000 F20000.00000
; Layers: 353
G0 X135.78700 Y99.68400 Z26.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.01100 Y99.77500 Z26.60000 E0.17242 F2400.00000
G1 X155.56100 Y100.02700 Z26.60000 E0.48022 F2400.00000
G1 X154.64400 Y152.91299 Z26.60000 E1.74550 F2400.00000
G1 X134.87000 Y152.57001 Z26.60000 E0.65264 F2400.00000
G1 X135.78700 Y99.68400 Z26.60000 E1.74550 F2400.00000
G1 X135.67500 Y99.68200 Z26.60000 E0.00361 F2400.00000
; Layers: 354
G0 X135.67500 Y99.68200 Z26.80000 F2400.00000
G1 X140.78200 Y99.77100 Z26.80000 E0.16856 F2400.00000
G1 X155.44400 Y100.02500 Z26.80000 E0.48392 F2400.00000
G1 X154.52699 Y152.91100 Z26.80000 E1.74550 F2400.00000
G1 X134.75700 Y152.56799 Z26.80000 E0.65251 F2400.00000
G1 X135.67500 Y99.68200 Z26.80000 E1.74550 F2400.00000
G1 X138.38404 Y99.72921 Z26.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 355
G0 X135.67500 Y99.68200 Z27.20000 F20000.00000
G0 X124.30600 Y99.48500 Z27.20000 F20000.00000
G0 X124.30600 Y99.48500 Z27.00000 F20000.00000
G0 X124.30600 Y99.48500 Z26.80000 F20000.00000
; Layers: 356
G0 X124.30600 Y99.48500 Z26.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.38900 Y152.37100 Z26.80000 E1.74550 F2400.00000
G1 X100.72400 Y151.97800 Z26.80000 E0.74806 F2400.00000
G1 X101.64200 Y99.09200 Z26.80000 E1.74550 F2400.00000
G1 X112.20700 Y99.27500 Z26.80000 E0.34870 F2400.00000
G1 X124.30600 Y99.48500 Z26.80000 E0.39933 F2400.00000
G1 X124.42400 Y99.48700 Z26.80000 E0.00380 F2400.00000
; Layers: 357
G0 X124.42400 Y99.48700 Z27.00000 F2400.00000
G1 X123.50600 Y152.37300 Z27.00000 E1.74550 F2400.00000
G1 X100.84400 Y151.98000 Z27.00000 E0.74796 F2400.00000
G1 X101.76200 Y99.09400 Z27.00000 E1.74550 F2400.00000
G1 X112.23200 Y99.27600 Z27.00000 E0.34556 F2400.00000
G1 X124.42400 Y99.48700 Z27.00000 E0.40240 F2400.00000
G1 X124.37698 Y102.19604 Z27.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 358
G0 X124.42400 Y99.48700 Z27.40000 F20000.00000
G0 X135.56200 Y99.68000 Z27.40000 F20000.00000
G0 X135.56200 Y99.68000 Z27.20000 F20000.00000
G0 X135.56200 Y99.68000 Z27.00000 F20000.00000
; Layers: 359
G0 X135.56200 Y99.68000 Z27.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.55400 Y99.76700 Z27.00000 E0.16476 F2400.00000
G1 X155.32700 Y100.02300 Z27.00000 E0.48758 F2400.00000
G1 X154.40900 Y152.90900 Z27.00000 E1.74550 F2400.00000
G1 X134.64500 Y152.56599 Z27.00000 E0.65231 F2400.00000
G1 X135.56200 Y99.68000 Z27.00000 E1.74550 F2400.00000
G1 X135.45000 Y99.67800 Z27.00000 E0.00361 F2400.00000
; Layers: 360
G0 X135.45000 Y99.67800 Z27.20000 F2400.00000
G1 X140.32500 Y99.76300 Z27.20000 E0.16090 F2400.00000
G1 X155.20900 Y100.02100 Z27.20000 E0.49125 F2400.00000
G1 X154.29201 Y152.90700 Z27.20000 E1.74550 F2400.00000
G1 X134.53300 Y152.56400 Z27.20000 E0.65215 F2400.00000
G1 X135.45000 Y99.67800 Z27.20000 E1.74550 F2400.00000
G1 X138.15903 Y99.72524 Z27.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 361
G0 X135.45000 Y99.67800 Z27.60000 F20000.00000
G0 X124.54100 Y99.48900 Z27.60000 F20000.00000
G0 X124.54100 Y99.48900 Z27.40000 F20000.00000
G0 X124.54100 Y99.48900 Z27.20000 F20000.00000
; Layers: 362
G0 X124.54100 Y99.48900 Z27.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.62400 Y152.37500 Z27.20000 E1.74550 F2400.00000
G1 X100.96400 Y151.98199 Z27.20000 E0.74789 F2400.00000
G1 X101.88100 Y99.09600 Z27.20000 E1.74550 F2400.00000
G1 X112.25700 Y99.27600 Z27.20000 E0.34246 F2400.00000
G1 X124.54100 Y99.48900 Z27.20000 E0.40543 F2400.00000
G1 X124.65900 Y99.49100 Z27.20000 E0.00380 F2400.00000
; Layers: 363
G0 X124.65900 Y99.49100 Z27.40000 F2400.00000
G1 X123.74100 Y152.37700 Z27.40000 E1.74550 F2400.00000
G1 X101.08400 Y151.98399 Z27.40000 E0.74779 F2400.00000
G1 X102.00100 Y99.09800 Z27.40000 E1.74550 F2400.00000
G1 X112.28300 Y99.27600 Z27.40000 E0.33936 F2400.00000
G1 X124.65900 Y99.49100 Z27.40000 E0.40847 F2400.00000
G1 X124.61197 Y102.20004 Z27.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 364
G0 X124.65900 Y99.49100 Z27.80000 F20000.00000
G0 X135.33800 Y99.67600 Z27.80000 F20000.00000
G0 X135.33800 Y99.67600 Z27.60000 F20000.00000
G0 X135.33800 Y99.67600 Z27.40000 F20000.00000
; Layers: 365
G0 X135.33800 Y99.67600 Z27.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.09700 Y99.75900 Z27.40000 E0.15707 F2400.00000
G1 X155.09200 Y100.01900 Z27.40000 E0.49491 F2400.00000
G1 X154.17500 Y152.90500 Z27.40000 E1.74550 F2400.00000
G1 X134.42000 Y152.56200 Z27.40000 E0.65201 F2400.00000
G1 X135.33800 Y99.67600 Z27.40000 E1.74550 F2400.00000
G1 X135.22501 Y99.67400 Z27.40000 E0.00365 F2400.00000
; Layers: 366
G0 X135.22501 Y99.67400 Z27.60000 F2400.00000
G1 X139.86800 Y99.75500 Z27.60000 E0.15324 F2400.00000
G1 X154.97501 Y100.01700 Z27.60000 E0.49861 F2400.00000
G1 X154.05701 Y152.90300 Z27.60000 E1.74550 F2400.00000
G1 X134.30800 Y152.56000 Z27.60000 E0.65182 F2400.00000
G1 X135.22501 Y99.67400 Z27.60000 E1.74550 F2400.00000
G1 X137.93404 Y99.72126 Z27.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 367
G0 X135.22501 Y99.67400 Z28.00000 F20000.00000
G0 X124.77600 Y99.49300 Z28.00000 F20000.00000
G0 X124.77600 Y99.49300 Z27.80000 F20000.00000
G0 X124.77600 Y99.49300 Z27.60000 F20000.00000
; Layers: 368
G0 X124.77600 Y99.49300 Z27.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X123.85900 Y152.37900 Z27.60000 E1.74550 F2400.00000
G1 X101.20400 Y151.98599 Z27.60000 E0.74773 F2400.00000
G1 X102.12100 Y99.10000 Z27.60000 E1.74550 F2400.00000
G1 X112.30800 Y99.27700 Z27.60000 E0.33622 F2400.00000
G1 X124.77600 Y99.49300 Z27.60000 E0.41151 F2400.00000
G1 X124.89300 Y99.49500 Z27.60000 E0.00377 F2400.00000
; Layers: 369
G0 X124.89300 Y99.49500 Z27.80000 F2400.00000
G1 X123.97600 Y152.38100 Z27.80000 E1.74550 F2400.00000
G1 X101.32400 Y151.98801 Z27.80000 E0.74763 F2400.00000
G1 X102.24100 Y99.10200 Z27.80000 E1.74550 F2400.00000
G1 X112.33300 Y99.27700 Z27.80000 E0.33309 F2400.00000
G1 X124.89300 Y99.49500 Z27.80000 E0.41454 F2400.00000
G1 X124.84603 Y102.20404 Z27.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 370
G0 X124.89300 Y99.49500 Z28.20000 F20000.00000
G0 X135.11301 Y99.67200 Z28.20000 F20000.00000
G0 X135.11301 Y99.67200 Z28.00000 F20000.00000
G0 X135.11301 Y99.67200 Z27.80000 F20000.00000
; Layers: 371
G0 X135.11301 Y99.67200 Z27.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.63901 Y99.75100 Z27.80000 E0.14938 F2400.00000
G1 X154.85699 Y100.01500 Z27.80000 E0.50227 F2400.00000
G1 X153.94000 Y152.90100 Z27.80000 E1.74550 F2400.00000
G1 X134.19600 Y152.55800 Z27.80000 E0.65165 F2400.00000
G1 X135.11301 Y99.67200 Z27.80000 E1.74550 F2400.00000
G1 X135.00101 Y99.67000 Z27.80000 E0.00361 F2400.00000
; Layers: 372
G0 X135.00101 Y99.67000 Z28.00000 F2400.00000
G1 X139.41100 Y99.74700 Z28.00000 E0.14555 F2400.00000
G1 X154.74001 Y100.01300 Z28.00000 E0.50593 F2400.00000
G1 X153.82300 Y152.89900 Z28.00000 E1.74550 F2400.00000
G1 X134.08299 Y152.55600 Z28.00000 E0.65152 F2400.00000
G1 X135.00101 Y99.67000 Z28.00000 E1.74550 F2400.00000
G1 X137.71004 Y99.71730 Z28.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 373
G0 X135.00101 Y99.67000 Z28.40000 F20000.00000
G0 X125.01100 Y99.49700 Z28.40000 F20000.00000
G0 X125.01100 Y99.49700 Z28.20000 F20000.00000
G0 X125.01100 Y99.49700 Z28.00000 F20000.00000
; Layers: 374
G0 X125.01100 Y99.49700 Z28.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.09300 Y152.38300 Z28.00000 E1.74550 F2400.00000
G1 X101.44300 Y151.99001 Z28.00000 E0.74756 F2400.00000
G1 X102.36100 Y99.10400 Z28.00000 E1.74550 F2400.00000
G1 X112.35800 Y99.27800 Z28.00000 E0.32995 F2400.00000
G1 X125.01100 Y99.49700 Z28.00000 E0.41761 F2400.00000
G1 X125.12800 Y99.49900 Z28.00000 E0.00377 F2400.00000
; Layers: 375
G0 X125.12800 Y99.49900 Z28.20000 F2400.00000
G1 X124.21100 Y152.38499 Z28.20000 E1.74550 F2400.00000
G1 X101.56300 Y151.99200 Z28.20000 E0.74750 F2400.00000
G1 X102.48000 Y99.10600 Z28.20000 E1.74550 F2400.00000
G1 X112.38300 Y99.27800 Z28.20000 E0.32685 F2400.00000
G1 X125.12800 Y99.49900 Z28.20000 E0.42065 F2400.00000
G1 X125.08103 Y102.20804 Z28.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 376
G0 X125.12800 Y99.49900 Z28.60000 F20000.00000
G0 X134.88800 Y99.66900 Z28.60000 F20000.00000
G0 X134.88800 Y99.66900 Z28.40000 F20000.00000
G0 X134.88800 Y99.66900 Z28.20000 F20000.00000
; Layers: 377
G0 X134.88800 Y99.66900 Z28.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.18201 Y99.74300 Z28.20000 E0.14172 F2400.00000
G1 X154.62300 Y100.01100 Z28.20000 E0.50963 F2400.00000
G1 X153.70500 Y152.89700 Z28.20000 E1.74550 F2400.00000
G1 X133.97099 Y152.55499 Z28.20000 E0.65132 F2400.00000
G1 X134.88800 Y99.66900 Z28.20000 E1.74550 F2400.00000
G1 X134.77600 Y99.66700 Z28.20000 E0.00361 F2400.00000
; Layers: 378
G0 X134.77600 Y99.66700 Z28.40000 F2400.00000
G1 X138.95300 Y99.73900 Z28.40000 E0.13786 F2400.00000
G1 X154.50500 Y100.00900 Z28.40000 E0.51329 F2400.00000
G1 X153.58800 Y152.89500 Z28.40000 E1.74550 F2400.00000
G1 X133.85899 Y152.55299 Z28.40000 E0.65115 F2400.00000
G1 X134.77600 Y99.66700 Z28.40000 E1.74550 F2400.00000
G1 X137.48505 Y99.71370 Z28.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 379
G0 X134.77600 Y99.66700 Z28.80000 F20000.00000
G0 X125.24500 Y99.50100 Z28.80000 F20000.00000
G0 X125.24500 Y99.50100 Z28.60000 F20000.00000
G0 X125.24500 Y99.50100 Z28.40000 F20000.00000
; Layers: 380
G0 X125.24500 Y99.50100 Z28.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.32800 Y152.38699 Z28.40000 E1.74550 F2400.00000
G1 X101.68300 Y151.99400 Z28.40000 E0.74740 F2400.00000
G1 X102.60000 Y99.10900 Z28.40000 E1.74547 F2400.00000
G1 X112.40800 Y99.27900 Z28.40000 E0.32371 F2400.00000
G1 X125.24500 Y99.50100 Z28.40000 E0.42368 F2400.00000
G1 X125.36300 Y99.50300 Z28.40000 E0.00380 F2400.00000
; Layers: 381
G0 X125.36300 Y99.50300 Z28.60000 F2400.00000
G1 X124.44500 Y152.38901 Z28.60000 E1.74550 F2400.00000
G1 X101.80300 Y151.99699 Z28.60000 E0.74730 F2400.00000
G1 X102.72000 Y99.11100 Z28.60000 E1.74550 F2400.00000
G1 X112.43400 Y99.27900 Z28.60000 E0.32061 F2400.00000
G1 X125.36300 Y99.50300 Z28.60000 E0.42672 F2400.00000
G1 X125.31598 Y102.21204 Z28.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 382
G0 X125.36300 Y99.50300 Z29.00000 F20000.00000
G0 X134.66400 Y99.66500 Z29.00000 F20000.00000
G0 X134.66400 Y99.66500 Z28.80000 F20000.00000
G0 X134.66400 Y99.66500 Z28.60000 F20000.00000
; Layers: 383
G0 X134.66400 Y99.66500 Z28.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.72501 Y99.73500 Z28.60000 E0.13403 F2400.00000
G1 X154.38800 Y100.00700 Z28.60000 E0.51696 F2400.00000
G1 X153.47099 Y152.89301 Z28.60000 E1.74550 F2400.00000
G1 X133.74600 Y152.55099 Z28.60000 E0.65102 F2400.00000
G1 X134.66400 Y99.66500 Z28.60000 E1.74550 F2400.00000
G1 X134.55099 Y99.66300 Z28.60000 E0.00365 F2400.00000
; Layers: 384
G0 X134.55099 Y99.66300 Z28.80000 F2400.00000
G1 X138.49600 Y99.73100 Z28.80000 E0.13020 F2400.00000
G1 X154.27100 Y100.00500 Z28.80000 E0.52065 F2400.00000
G1 X153.35300 Y152.89101 Z28.80000 E1.74550 F2400.00000
G1 X133.63400 Y152.54900 Z28.80000 E0.65082 F2400.00000
G1 X134.55099 Y99.66300 Z28.80000 E1.74550 F2400.00000
G1 X137.26004 Y99.70970 Z28.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 385
G0 X134.55099 Y99.66300 Z29.20000 F20000.00000
G0 X125.48000 Y99.50500 Z29.20000 F20000.00000
G0 X125.48000 Y99.50500 Z29.00000 F20000.00000
G0 X125.48000 Y99.50500 Z28.80000 F20000.00000
; Layers: 386
G0 X125.48000 Y99.50500 Z28.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.56300 Y152.39101 Z28.80000 E1.74550 F2400.00000
G1 X101.92300 Y151.99899 Z28.80000 E0.74723 F2400.00000
G1 X102.84000 Y99.11300 Z28.80000 E1.74550 F2400.00000
G1 X112.45900 Y99.27900 Z28.80000 E0.31747 F2400.00000
G1 X125.48000 Y99.50500 Z28.80000 E0.42976 F2400.00000
G1 X125.59700 Y99.50700 Z28.80000 E0.00377 F2400.00000
; Layers: 387
G0 X125.59700 Y99.50700 Z29.00000 F2400.00000
G1 X124.68000 Y152.39301 Z29.00000 E1.74550 F2400.00000
G1 X102.04200 Y152.00101 Z29.00000 E0.74717 F2400.00000
G1 X102.96000 Y99.11500 Z29.00000 E1.74550 F2400.00000
G1 X112.48400 Y99.28000 Z29.00000 E0.31434 F2400.00000
G1 X125.59700 Y99.50700 Z29.00000 E0.43279 F2400.00000
G1 X125.55003 Y102.21604 Z29.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 388
G0 X125.59700 Y99.50700 Z29.40000 F20000.00000
G0 X134.43900 Y99.66100 Z29.40000 F20000.00000
G0 X134.43900 Y99.66100 Z29.20000 F20000.00000
G0 X134.43900 Y99.66100 Z29.00000 F20000.00000
; Layers: 389
G0 X134.43900 Y99.66100 Z29.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.26700 Y99.72700 Z29.00000 E0.12634 F2400.00000
G1 X154.15300 Y100.00300 Z29.00000 E0.52432 F2400.00000
G1 X153.23599 Y152.88901 Z29.00000 E1.74550 F2400.00000
G1 X133.52200 Y152.54700 Z29.00000 E0.65066 F2400.00000
G1 X134.43900 Y99.66100 Z29.00000 E1.74550 F2400.00000
G1 X134.32600 Y99.65900 Z29.00000 E0.00365 F2400.00000
; Layers: 390
G0 X134.32600 Y99.65900 Z29.20000 F2400.00000
G1 X138.03900 Y99.72300 Z29.20000 E0.12255 F2400.00000
G1 X154.03600 Y100.00100 Z29.20000 E0.52798 F2400.00000
G1 X153.11900 Y152.88699 Z29.20000 E1.74550 F2400.00000
G1 X133.40900 Y152.54500 Z29.20000 E0.65053 F2400.00000
G1 X134.32600 Y99.65900 Z29.20000 E1.74550 F2400.00000
G1 X137.03505 Y99.70569 Z29.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 391
G0 X134.32600 Y99.65900 Z29.60000 F20000.00000
G0 X125.71500 Y99.50900 Z29.60000 F20000.00000
G0 X125.71500 Y99.50900 Z29.40000 F20000.00000
G0 X125.71500 Y99.50900 Z29.20000 F20000.00000
; Layers: 392
G0 X125.71500 Y99.50900 Z29.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X124.79800 Y152.39500 Z29.20000 E1.74550 F2400.00000
G1 X102.16200 Y152.00301 Z29.20000 E0.74710 F2400.00000
G1 X103.08000 Y99.11700 Z29.20000 E1.74550 F2400.00000
G1 X112.50900 Y99.28000 Z29.20000 E0.31120 F2400.00000
G1 X125.71500 Y99.50900 Z29.20000 E0.43586 F2400.00000
G1 X125.83200 Y99.51100 Z29.20000 E0.00377 F2400.00000
; Layers: 393
G0 X125.83200 Y99.51100 Z29.40000 F2400.00000
G1 X124.91500 Y152.39700 Z29.40000 E1.74550 F2400.00000
G1 X102.28200 Y152.00500 Z29.40000 E0.74700 F2400.00000
G1 X103.19900 Y99.11900 Z29.40000 E1.74550 F2400.00000
G1 X112.53400 Y99.28100 Z29.40000 E0.30810 F2400.00000
G1 X125.83200 Y99.51100 Z29.40000 E0.43890 F2400.00000
G1 X125.78503 Y102.22004 Z29.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 394
G0 X125.83200 Y99.51100 Z29.80000 F20000.00000
G0 X134.21400 Y99.65700 Z29.80000 F20000.00000
G0 X134.21400 Y99.65700 Z29.60000 F20000.00000
G0 X134.21400 Y99.65700 Z29.40000 F20000.00000
; Layers: 395
G0 X134.21400 Y99.65700 Z29.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.81000 Y99.71900 Z29.40000 E0.11869 F2400.00000
G1 X153.91901 Y99.99900 Z29.40000 E0.53168 F2400.00000
G1 X153.00101 Y152.88499 Z29.40000 E1.74550 F2400.00000
G1 X133.29700 Y152.54300 Z29.40000 E0.65033 F2400.00000
G1 X134.21400 Y99.65700 Z29.40000 E1.74550 F2400.00000
G1 X134.10201 Y99.65500 Z29.40000 E0.00361 F2400.00000
; Layers: 396
G0 X134.10201 Y99.65500 Z29.60000 F2400.00000
G1 X137.58099 Y99.71500 Z29.60000 E0.11482 F2400.00000
G1 X153.80099 Y99.99700 Z29.60000 E0.53534 F2400.00000
G1 X152.88400 Y152.88300 Z29.60000 E1.74550 F2400.00000
G1 X133.18500 Y152.54100 Z29.60000 E0.65017 F2400.00000
G1 X134.10201 Y99.65500 Z29.60000 E1.74550 F2400.00000
G1 X136.81105 Y99.70172 Z29.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 397
G0 X134.10201 Y99.65500 Z30.00000 F20000.00000
G0 X125.95000 Y99.51300 Z30.00000 F20000.00000
G0 X125.95000 Y99.51300 Z29.80000 F20000.00000
G0 X125.95000 Y99.51300 Z29.60000 F20000.00000
; Layers: 398
G0 X125.95000 Y99.51300 Z29.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.03200 Y152.39900 Z29.60000 E1.74550 F2400.00000
G1 X102.40200 Y152.00700 Z29.60000 E0.74690 F2400.00000
G1 X103.31900 Y99.12100 Z29.60000 E1.74550 F2400.00000
G1 X112.55900 Y99.28100 Z29.60000 E0.30497 F2400.00000
G1 X125.95000 Y99.51300 Z29.60000 E0.44197 F2400.00000
G1 X126.06700 Y99.51600 Z29.60000 E0.00377 F2400.00000
; Layers: 399
G0 X126.06700 Y99.51600 Z29.80000 F2400.00000
G1 X125.15000 Y152.40199 Z29.80000 E1.74550 F2400.00000
G1 X102.52200 Y152.00900 Z29.80000 E0.74684 F2400.00000
G1 X103.43900 Y99.12300 Z29.80000 E1.74550 F2400.00000
G1 X112.58500 Y99.28200 Z29.80000 E0.30186 F2400.00000
G1 X126.06700 Y99.51600 Z29.80000 E0.44497 F2400.00000
G1 X126.02003 Y102.22504 Z29.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 400
G0 X126.06700 Y99.51600 Z30.20000 F20000.00000
G0 X133.98900 Y99.65300 Z30.20000 F20000.00000
G0 X133.98900 Y99.65300 Z30.00000 F20000.00000
G0 X133.98900 Y99.65300 Z29.80000 F20000.00000
; Layers: 401
G0 X133.98900 Y99.65300 Z29.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.35300 Y99.71100 Z29.80000 E0.11103 F2400.00000
G1 X153.68401 Y99.99500 Z29.80000 E0.53900 F2400.00000
G1 X152.76700 Y152.88100 Z29.80000 E1.74550 F2400.00000
G1 X133.07201 Y152.53900 Z29.80000 E0.65003 F2400.00000
G1 X133.98900 Y99.65300 Z29.80000 E1.74550 F2400.00000
G1 X133.87700 Y99.65100 Z29.80000 E0.00361 F2400.00000
; Layers: 402
G0 X133.87700 Y99.65100 Z30.00000 F2400.00000
G1 X137.12399 Y99.70700 Z30.00000 E0.10717 F2400.00000
G1 X153.56700 Y99.99200 Z30.00000 E0.54270 F2400.00000
G1 X152.64900 Y152.87801 Z30.00000 E1.74550 F2400.00000
G1 X132.96001 Y152.53700 Z30.00000 E0.64983 F2400.00000
G1 X133.87700 Y99.65100 Z30.00000 E1.74550 F2400.00000
G1 X136.58604 Y99.69772 Z30.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 403
G0 X133.87700 Y99.65100 Z30.40000 F20000.00000
G0 X126.18400 Y99.51800 Z30.40000 F20000.00000
G0 X126.18400 Y99.51800 Z30.20000 F20000.00000
G0 X126.18400 Y99.51800 Z30.00000 F20000.00000
; Layers: 404
G0 X126.18400 Y99.51800 Z30.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.26700 Y152.40401 Z30.00000 E1.74550 F2400.00000
G1 X102.64200 Y152.01100 Z30.00000 E0.74674 F2400.00000
G1 X103.55900 Y99.12500 Z30.00000 E1.74550 F2400.00000
G1 X112.61000 Y99.28200 Z30.00000 E0.29873 F2400.00000
G1 X126.18400 Y99.51800 Z30.00000 E0.44801 F2400.00000
G1 X126.30200 Y99.52000 Z30.00000 E0.00380 F2400.00000
; Layers: 405
G0 X126.30200 Y99.52000 Z30.20000 F2400.00000
G1 X125.38400 Y152.40601 Z30.20000 E1.74550 F2400.00000
G1 X102.76100 Y152.01300 Z30.20000 E0.74667 F2400.00000
G1 X103.67900 Y99.12700 Z30.20000 E1.74550 F2400.00000
G1 X112.63500 Y99.28300 Z30.20000 E0.29559 F2400.00000
G1 X126.30200 Y99.52000 Z30.20000 E0.45108 F2400.00000
G1 X126.25498 Y102.22904 Z30.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 406
G0 X126.30200 Y99.52000 Z30.60000 F20000.00000
G0 X133.76500 Y99.64900 Z30.60000 F20000.00000
G0 X133.76500 Y99.64900 Z30.40000 F20000.00000
G0 X133.76500 Y99.64900 Z30.20000 F20000.00000
; Layers: 407
G0 X133.76500 Y99.64900 Z30.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.89600 Y99.70300 Z30.20000 E0.10334 F2400.00000
G1 X153.44901 Y99.99000 Z30.20000 E0.54633 F2400.00000
G1 X152.53200 Y152.87601 Z30.20000 E1.74550 F2400.00000
G1 X132.84700 Y152.53500 Z30.20000 E0.64970 F2400.00000
G1 X133.76500 Y99.64900 Z30.20000 E1.74550 F2400.00000
G1 X133.65199 Y99.64700 Z30.20000 E0.00365 F2400.00000
; Layers: 408
G0 X133.65199 Y99.64700 Z30.40000 F2400.00000
G1 X136.66701 Y99.69900 Z30.40000 E0.09951 F2400.00000
G1 X153.33200 Y99.98800 Z30.40000 E0.55003 F2400.00000
G1 X152.41499 Y152.87399 Z30.40000 E1.74550 F2400.00000
G1 X132.73500 Y152.53300 Z30.40000 E0.64954 F2400.00000
G1 X133.65199 Y99.64700 Z30.40000 E1.74550 F2400.00000
G1 X136.36104 Y99.69372 Z30.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 409
G0 X133.65199 Y99.64700 Z30.80000 F20000.00000
G0 X126.41900 Y99.52200 Z30.80000 F20000.00000
G0 X126.41900 Y99.52200 Z30.60000 F20000.00000
G0 X126.41900 Y99.52200 Z30.40000 F20000.00000
; Layers: 410
G0 X126.41900 Y99.52200 Z30.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.50200 Y152.40800 Z30.40000 E1.74550 F2400.00000
G1 X102.88100 Y152.01500 Z30.40000 E0.74661 F2400.00000
G1 X103.79800 Y99.12900 Z30.40000 E1.74550 F2400.00000
G1 X112.66000 Y99.28300 Z30.40000 E0.29249 F2400.00000
G1 X126.41900 Y99.52200 Z30.40000 E0.45412 F2400.00000
G1 X126.53600 Y99.52400 Z30.40000 E0.00377 F2400.00000
; Layers: 411
G0 X126.53600 Y99.52400 Z30.60000 F2400.00000
G1 X125.61900 Y152.41000 Z30.60000 E1.74550 F2400.00000
G1 X103.00100 Y152.01700 Z30.60000 E0.74651 F2400.00000
G1 X103.91800 Y99.13100 Z30.60000 E1.74550 F2400.00000
G1 X112.68500 Y99.28300 Z30.60000 E0.28935 F2400.00000
G1 X126.53600 Y99.52400 Z30.60000 E0.45715 F2400.00000
G1 X126.48903 Y102.23304 Z30.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 412
G0 X126.53600 Y99.52400 Z31.00000 F20000.00000
G0 X133.53999 Y99.64500 Z31.00000 F20000.00000
G0 X133.53999 Y99.64500 Z30.80000 F20000.00000
G0 X133.53999 Y99.64500 Z30.60000 F20000.00000
; Layers: 413
G0 X133.53999 Y99.64500 Z30.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.43800 Y99.69500 Z30.60000 E0.09565 F2400.00000
G1 X153.21500 Y99.98600 Z30.60000 E0.55372 F2400.00000
G1 X152.29700 Y152.87199 Z30.60000 E1.74550 F2400.00000
G1 X132.62300 Y152.53101 Z30.60000 E0.64934 F2400.00000
G1 X133.53999 Y99.64500 Z30.60000 E1.74550 F2400.00000
G1 X133.42799 Y99.64300 Z30.60000 E0.00361 F2400.00000
; Layers: 414
G0 X133.42799 Y99.64300 Z30.80000 F2400.00000
G1 X136.21001 Y99.69100 Z30.80000 E0.09182 F2400.00000
G1 X153.09700 Y99.98400 Z30.80000 E0.55735 F2400.00000
G1 X152.17999 Y152.87000 Z30.80000 E1.74550 F2400.00000
G1 X132.50999 Y152.52901 Z30.80000 E0.64921 F2400.00000
G1 X133.42799 Y99.64300 Z30.80000 E1.74550 F2400.00000
G1 X136.13704 Y99.68974 Z30.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 415
G0 X133.42799 Y99.64300 Z31.20000 F20000.00000
G0 X126.65400 Y99.52600 Z31.20000 F20000.00000
G0 X126.65400 Y99.52600 Z31.00000 F20000.00000
G0 X126.65400 Y99.52600 Z30.80000 F20000.00000
; Layers: 416
G0 X126.65400 Y99.52600 Z30.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.73700 Y152.41200 Z30.80000 E1.74550 F2400.00000
G1 X103.12100 Y152.01900 Z30.80000 E0.74644 F2400.00000
G1 X104.03800 Y99.13300 Z30.80000 E1.74550 F2400.00000
G1 X112.71000 Y99.28400 Z30.80000 E0.28622 F2400.00000
G1 X126.65400 Y99.52600 Z30.80000 E0.46022 F2400.00000
G1 X126.77100 Y99.52800 Z30.80000 E0.00377 F2400.00000
; Layers: 417
G0 X126.77100 Y99.52800 Z31.00000 F2400.00000
G1 X125.85400 Y152.41400 Z31.00000 E1.74550 F2400.00000
G1 X103.24100 Y152.02200 Z31.00000 E0.74634 F2400.00000
G1 X104.15800 Y99.13600 Z31.00000 E1.74550 F2400.00000
G1 X112.73600 Y99.28400 Z31.00000 E0.28312 F2400.00000
G1 X126.77100 Y99.52800 Z31.00000 E0.46323 F2400.00000
G1 X126.72403 Y102.23704 Z31.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 418
G0 X126.77100 Y99.52800 Z31.40000 F20000.00000
G0 X133.31500 Y99.64100 Z31.40000 F20000.00000
G0 X133.31500 Y99.64100 Z31.20000 F20000.00000
G0 X133.31500 Y99.64100 Z31.00000 F20000.00000
; Layers: 419
G0 X133.31500 Y99.64100 Z31.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.98100 Y99.68700 Z31.00000 E0.08799 F2400.00000
G1 X152.98000 Y99.98200 Z31.00000 E0.56105 F2400.00000
G1 X152.06300 Y152.86800 Z31.00000 E1.74550 F2400.00000
G1 X132.39799 Y152.52699 Z31.00000 E0.64904 F2400.00000
G1 X133.31500 Y99.64100 Z31.00000 E1.74550 F2400.00000
G1 X133.20300 Y99.63900 Z31.00000 E0.00361 F2400.00000
; Layers: 420
G0 X133.20300 Y99.63900 Z31.20000 F2400.00000
G1 X135.75200 Y99.68400 Z31.20000 E0.08413 F2400.00000
G1 X152.86301 Y99.98000 Z31.20000 E0.56475 F2400.00000
G1 X151.94501 Y152.86600 Z31.20000 E1.74550 F2400.00000
G1 X132.28600 Y152.52499 Z31.20000 E0.64884 F2400.00000
G1 X133.20300 Y99.63900 Z31.20000 E1.74550 F2400.00000
G1 X135.75200 Y99.68400 Z31.20000 E-0.71510 F2400.00000
G1 X135.91203 Y99.68677 Z31.20000 E-0.04490 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 421
G0 X133.20300 Y99.63900 Z31.60000 F20000.00000
G0 X126.88900 Y99.53000 Z31.60000 F20000.00000
G0 X126.88900 Y99.53000 Z31.40000 F20000.00000
G0 X126.88900 Y99.53000 Z31.20000 F20000.00000
; Layers: 422
G0 X126.88900 Y99.53000 Z31.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X125.97100 Y152.41600 Z31.20000 E1.74550 F2400.00000
G1 X103.36000 Y152.02400 Z31.20000 E0.74628 F2400.00000
G1 X104.27800 Y99.13800 Z31.20000 E1.74550 F2400.00000
G1 X112.76100 Y99.28500 Z31.20000 E0.27998 F2400.00000
G1 X126.88900 Y99.53000 Z31.20000 E0.46629 F2400.00000
G1 X127.00600 Y99.53200 Z31.20000 E0.00377 F2400.00000
; Layers: 423
G0 X127.00600 Y99.53200 Z31.40000 F2400.00000
G1 X126.08900 Y152.41800 Z31.40000 E1.74550 F2400.00000
G1 X103.48000 Y152.02600 Z31.40000 E0.74621 F2400.00000
G1 X104.39800 Y99.14000 Z31.40000 E1.74550 F2400.00000
G1 X112.78600 Y99.28500 Z31.40000 E0.27685 F2400.00000
G1 X127.00600 Y99.53200 Z31.40000 E0.46933 F2400.00000
G1 X126.95902 Y102.24104 Z31.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 424
G0 X127.00600 Y99.53200 Z31.80000 F20000.00000
G0 X133.09100 Y99.63700 Z31.80000 F20000.00000
G0 X133.09100 Y99.63700 Z31.60000 F20000.00000
G0 X133.09100 Y99.63700 Z31.40000 F20000.00000
; Layers: 425
G0 X133.09100 Y99.63700 Z31.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.52400 Y99.68000 Z31.40000 E0.08030 F2400.00000
G1 X152.74500 Y99.97800 Z31.40000 E0.56838 F2400.00000
G1 X151.82800 Y152.86400 Z31.40000 E1.74550 F2400.00000
G1 X132.17300 Y152.52299 Z31.40000 E0.64871 F2400.00000
G1 X133.09100 Y99.63700 Z31.40000 E1.74550 F2400.00000
G1 X132.97800 Y99.63500 Z31.40000 E0.00365 F2400.00000
; Layers: 426
G0 X132.97800 Y99.63500 Z31.60000 F2400.00000
G1 X135.29500 Y99.67600 Z31.60000 E0.07647 F2400.00000
G1 X152.62801 Y99.97600 Z31.60000 E0.57207 F2400.00000
G1 X151.71100 Y152.86200 Z31.60000 E1.74550 F2400.00000
G1 X132.06100 Y152.52100 Z31.60000 E0.64855 F2400.00000
G1 X132.97800 Y99.63500 Z31.60000 E1.74550 F2400.00000
G1 X135.29500 Y99.67600 Z31.60000 E-0.65002 F2400.00000
G1 X135.68702 Y99.68279 Z31.60000 E-0.10998 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 427
G0 X132.97800 Y99.63500 Z32.00000 F20000.00000
G0 X127.12300 Y99.53400 Z32.00000 F20000.00000
G0 X127.12300 Y99.53400 Z31.80000 F20000.00000
G0 X127.12300 Y99.53400 Z31.60000 F20000.00000
; Layers: 428
G0 X127.12300 Y99.53400 Z31.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.20600 Y152.42000 Z31.60000 E1.74550 F2400.00000
G1 X103.60000 Y152.02800 Z31.60000 E0.74611 F2400.00000
G1 X104.51700 Y99.14200 Z31.60000 E1.74550 F2400.00000
G1 X112.81100 Y99.28600 Z31.60000 E0.27374 F2400.00000
G1 X127.12300 Y99.53400 Z31.60000 E0.47237 F2400.00000
G1 X127.24100 Y99.53600 Z31.60000 E0.00380 F2400.00000
; Layers: 429
G0 X127.24100 Y99.53600 Z31.80000 F2400.00000
G1 X126.32300 Y152.42200 Z31.80000 E1.74550 F2400.00000
G1 X103.72000 Y152.03000 Z31.80000 E0.74601 F2400.00000
G1 X104.63700 Y99.14400 Z31.80000 E1.74550 F2400.00000
G1 X112.83600 Y99.28600 Z31.80000 E0.27061 F2400.00000
G1 X127.24100 Y99.53600 Z31.80000 E0.47544 F2400.00000
G1 X127.19397 Y102.24504 Z31.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 430
G0 X127.24100 Y99.53600 Z32.20000 F20000.00000
G0 X132.86600 Y99.63300 Z32.20000 F20000.00000
G0 X132.86600 Y99.63300 Z32.00000 F20000.00000
G0 X132.86600 Y99.63300 Z31.80000 F20000.00000
; Layers: 431
G0 X132.86600 Y99.63300 Z31.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.06599 Y99.67200 Z31.80000 E0.07261 F2400.00000
G1 X152.51100 Y99.97400 Z31.80000 E0.57577 F2400.00000
G1 X151.59300 Y152.86000 Z31.80000 E1.74550 F2400.00000
G1 X131.94901 Y152.51900 Z31.80000 E0.64835 F2400.00000
G1 X132.86600 Y99.63300 Z31.80000 E1.74550 F2400.00000
G1 X132.75400 Y99.63100 Z31.80000 E0.00361 F2400.00000
; Layers: 432
G0 X132.75400 Y99.63100 Z32.00000 F2400.00000
G1 X134.83800 Y99.66800 Z32.00000 E0.06878 F2400.00000
G1 X152.39301 Y99.97200 Z32.00000 E0.57940 F2400.00000
G1 X151.47600 Y152.85800 Z32.00000 E1.74550 F2400.00000
G1 X131.83600 Y152.51700 Z32.00000 E0.64822 F2400.00000
G1 X132.75400 Y99.63100 Z32.00000 E1.74550 F2400.00000
G1 X134.83800 Y99.66800 Z32.00000 E-0.58465 F2400.00000
G1 X135.46302 Y99.67882 Z32.00000 E-0.17535 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 433
G0 X132.75400 Y99.63100 Z32.40000 F20000.00000
G0 X127.35800 Y99.53800 Z32.40000 F20000.00000
G0 X127.35800 Y99.53800 Z32.20000 F20000.00000
G0 X127.35800 Y99.53800 Z32.00000 F20000.00000
; Layers: 434
G0 X127.35800 Y99.53800 Z32.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.44100 Y152.42400 Z32.00000 E1.74550 F2400.00000
G1 X103.84000 Y152.03200 Z32.00000 E0.74595 F2400.00000
G1 X104.75700 Y99.14600 Z32.00000 E1.74550 F2400.00000
G1 X112.86100 Y99.28600 Z32.00000 E0.26747 F2400.00000
G1 X127.35800 Y99.53800 Z32.00000 E0.47847 F2400.00000
G1 X127.47500 Y99.54000 Z32.00000 E0.00377 F2400.00000
; Layers: 435
G0 X127.47500 Y99.54000 Z32.20000 F2400.00000
G1 X126.55800 Y152.42599 Z32.20000 E1.74550 F2400.00000
G1 X103.96000 Y152.03400 Z32.20000 E0.74585 F2400.00000
G1 X104.87700 Y99.14800 Z32.20000 E1.74550 F2400.00000
G1 X112.88700 Y99.28700 Z32.20000 E0.26437 F2400.00000
G1 X127.47500 Y99.54000 Z32.20000 E0.48148 F2400.00000
G1 X127.42803 Y102.24904 Z32.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 436
G0 X127.47500 Y99.54000 Z32.60000 F20000.00000
G0 X132.64101 Y99.63000 Z32.60000 F20000.00000
G0 X132.64101 Y99.63000 Z32.40000 F20000.00000
G0 X132.64101 Y99.63000 Z32.20000 F20000.00000
; Layers: 437
G0 X132.64101 Y99.63000 Z32.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.60899 Y99.66400 Z32.20000 E0.06495 F2400.00000
G1 X152.27600 Y99.97000 Z32.20000 E0.58310 F2400.00000
G1 X151.35899 Y152.85600 Z32.20000 E1.74550 F2400.00000
G1 X131.72400 Y152.51601 Z32.20000 E0.64805 F2400.00000
G1 X132.64101 Y99.63000 Z32.20000 E1.74550 F2400.00000
G1 X132.52901 Y99.62800 Z32.20000 E0.00361 F2400.00000
; Layers: 438
G0 X132.52901 Y99.62800 Z32.40000 F2400.00000
G1 X134.38100 Y99.66000 Z32.40000 E0.06112 F2400.00000
G1 X152.15800 Y99.96800 Z32.40000 E0.58673 F2400.00000
G1 X151.24100 Y152.85400 Z32.40000 E1.74550 F2400.00000
G1 X131.61200 Y152.51401 Z32.40000 E0.64785 F2400.00000
G1 X132.52901 Y99.62800 Z32.40000 E1.74550 F2400.00000
G1 X134.38100 Y99.66000 Z32.40000 E-0.51956 F2400.00000
G1 X135.23805 Y99.67485 Z32.40000 E-0.24044 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 439
G0 X132.52901 Y99.62800 Z32.80000 F20000.00000
G0 X127.59300 Y99.54200 Z32.80000 F20000.00000
G0 X127.59300 Y99.54200 Z32.60000 F20000.00000
G0 X127.59300 Y99.54200 Z32.40000 F20000.00000
; Layers: 440
G0 X127.59300 Y99.54200 Z32.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.67500 Y152.42799 Z32.40000 E1.74550 F2400.00000
G1 X104.07900 Y152.03600 Z32.40000 E0.74578 F2400.00000
G1 X104.99700 Y99.15000 Z32.40000 E1.74550 F2400.00000
G1 X112.91200 Y99.28700 Z32.40000 E0.26123 F2400.00000
G1 X127.59300 Y99.54200 Z32.40000 E0.48455 F2400.00000
G1 X127.71000 Y99.54400 Z32.40000 E0.00377 F2400.00000
; Layers: 441
G0 X127.71000 Y99.54400 Z32.60000 F2400.00000
G1 X126.79300 Y152.42999 Z32.60000 E1.74550 F2400.00000
G1 X104.19900 Y152.03799 Z32.60000 E0.74571 F2400.00000
G1 X105.11600 Y99.15200 Z32.60000 E1.74550 F2400.00000
G1 X112.93700 Y99.28800 Z32.60000 E0.25813 F2400.00000
G1 X127.71000 Y99.54400 Z32.60000 E0.48758 F2400.00000
G1 X127.66303 Y102.25304 Z32.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 442
G0 X127.71000 Y99.54400 Z33.00000 F20000.00000
G0 X132.41600 Y99.62600 Z33.00000 F20000.00000
G0 X132.41600 Y99.62600 Z32.80000 F20000.00000
G0 X132.41600 Y99.62600 Z32.60000 F20000.00000
; Layers: 443
G0 X132.41600 Y99.62600 Z32.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.15199 Y99.65600 Z32.60000 E0.05730 F2400.00000
G1 X152.04100 Y99.96600 Z32.60000 E0.59043 F2400.00000
G1 X151.12399 Y152.85201 Z32.60000 E1.74550 F2400.00000
G1 X131.49899 Y152.51199 Z32.60000 E0.64772 F2400.00000
G1 X132.41600 Y99.62600 Z32.60000 E1.74550 F2400.00000
G1 X132.30400 Y99.62400 Z32.60000 E0.00361 F2400.00000
; Layers: 444
G0 X132.30400 Y99.62400 Z32.80000 F2400.00000
G1 X133.92300 Y99.65200 Z32.80000 E0.05344 F2400.00000
G1 X151.92400 Y99.96400 Z32.80000 E0.59412 F2400.00000
G1 X151.00700 Y152.85001 Z32.80000 E1.74550 F2400.00000
G1 X131.38699 Y152.50999 Z32.80000 E0.64756 F2400.00000
G1 X132.30400 Y99.62400 Z32.80000 E1.74550 F2400.00000
G1 X133.92300 Y99.65200 Z32.80000 E-0.45420 F2400.00000
G1 X135.01304 Y99.67089 Z32.80000 E-0.30580 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 445
G0 X132.30400 Y99.62400 Z33.20000 F20000.00000
G0 X127.82800 Y99.54600 Z33.20000 F20000.00000
G0 X127.82800 Y99.54600 Z33.00000 F20000.00000
G0 X127.82800 Y99.54600 Z32.80000 F20000.00000
; Layers: 446
G0 X127.82800 Y99.54600 Z32.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X126.91000 Y152.43201 Z32.80000 E1.74550 F2400.00000
G1 X104.31900 Y152.03999 Z32.80000 E0.74562 F2400.00000
G1 X105.23600 Y99.15400 Z32.80000 E1.74550 F2400.00000
G1 X112.96200 Y99.28800 Z32.80000 E0.25500 F2400.00000
G1 X127.82800 Y99.54600 Z32.80000 E0.49065 F2400.00000
G1 X127.94500 Y99.54800 Z32.80000 E0.00377 F2400.00000
; Layers: 447
G0 X127.94500 Y99.54800 Z33.00000 F2400.00000
G1 X127.02800 Y152.43401 Z33.00000 E1.74550 F2400.00000
G1 X104.43900 Y152.04201 Z33.00000 E0.74555 F2400.00000
G1 X105.35600 Y99.15600 Z33.00000 E1.74550 F2400.00000
G1 X112.98700 Y99.28900 Z33.00000 E0.25186 F2400.00000
G1 X127.94500 Y99.54800 Z33.00000 E0.49369 F2400.00000
G1 X127.89803 Y102.25704 Z33.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 448
G0 X127.94500 Y99.54800 Z33.40000 F20000.00000
G0 X132.19200 Y99.62200 Z33.40000 F20000.00000
G0 X132.19200 Y99.62200 Z33.20000 F20000.00000
G0 X132.19200 Y99.62200 Z33.00000 F20000.00000
; Layers: 449
G0 X132.19200 Y99.62200 Z33.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.69501 Y99.64800 Z33.00000 E0.04961 F2400.00000
G1 X151.80600 Y99.96200 Z33.00000 E0.59775 F2400.00000
G1 X150.88901 Y152.84801 Z33.00000 E1.74550 F2400.00000
G1 X131.27400 Y152.50800 Z33.00000 E0.64739 F2400.00000
G1 X132.19200 Y99.62200 Z33.00000 E1.74550 F2400.00000
G1 X132.07899 Y99.62000 Z33.00000 E0.00365 F2400.00000
; Layers: 450
G0 X132.07899 Y99.62000 Z33.20000 F2400.00000
G1 X133.46600 Y99.64400 Z33.20000 E0.04578 F2400.00000
G1 X151.68900 Y99.96000 Z33.20000 E0.60145 F2400.00000
G1 X150.77200 Y152.84599 Z33.20000 E1.74550 F2400.00000
G1 X131.16200 Y152.50600 Z33.20000 E0.64723 F2400.00000
G1 X132.07899 Y99.62000 Z33.20000 E1.74550 F2400.00000
G1 X133.46600 Y99.64400 Z33.20000 E-0.38911 F2400.00000
G1 X134.78804 Y99.66692 Z33.20000 E-0.37089 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 451
G0 X132.07899 Y99.62000 Z33.60000 F20000.00000
G0 X128.06200 Y99.55000 Z33.60000 F20000.00000
G0 X128.06200 Y99.55000 Z33.40000 F20000.00000
G0 X128.06200 Y99.55000 Z33.20000 F20000.00000
; Layers: 452
G0 X128.06200 Y99.55000 Z33.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.14500 Y152.43600 Z33.20000 E1.74550 F2400.00000
G1 X104.55900 Y152.04401 Z33.20000 E0.74545 F2400.00000
G1 X105.47600 Y99.15800 Z33.20000 E1.74550 F2400.00000
G1 X113.01200 Y99.28900 Z33.20000 E0.24873 F2400.00000
G1 X128.06200 Y99.55000 Z33.20000 E0.49672 F2400.00000
G1 X128.17999 Y99.55200 Z33.20000 E0.00380 F2400.00000
; Layers: 453
G0 X128.17999 Y99.55200 Z33.40000 F2400.00000
G1 X127.26200 Y152.43800 Z33.40000 E1.74550 F2400.00000
G1 X104.67800 Y152.04601 Z33.40000 E0.74538 F2400.00000
G1 X105.59600 Y99.16000 Z33.40000 E1.74550 F2400.00000
G1 X113.03800 Y99.29000 Z33.40000 E0.24562 F2400.00000
G1 X128.17999 Y99.55200 Z33.40000 E0.49976 F2400.00000
G1 X128.13297 Y102.26104 Z33.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 454
G0 X128.17999 Y99.55200 Z33.80000 F20000.00000
G0 X131.96700 Y99.61800 Z33.80000 F20000.00000
G0 X131.96700 Y99.61800 Z33.60000 F20000.00000
G0 X131.96700 Y99.61800 Z33.40000 F20000.00000
; Layers: 455
G0 X131.96700 Y99.61800 Z33.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.23700 Y99.64000 Z33.40000 E0.04192 F2400.00000
G1 X151.57201 Y99.95800 Z33.40000 E0.60515 F2400.00000
G1 X150.65500 Y152.84399 Z33.40000 E1.74550 F2400.00000
G1 X131.05000 Y152.50400 Z33.40000 E0.64706 F2400.00000
G1 X131.96700 Y99.61800 Z33.40000 E1.74550 F2400.00000
G1 X131.85500 Y99.61600 Z33.40000 E0.00361 F2400.00000
; Layers: 456
G0 X131.85500 Y99.61600 Z33.60000 F2400.00000
G1 X133.00900 Y99.63600 Z33.60000 E0.03809 F2400.00000
G1 X151.45399 Y99.95600 Z33.60000 E0.60878 F2400.00000
G1 X150.53700 Y152.84200 Z33.60000 E1.74550 F2400.00000
G1 X130.93700 Y152.50200 Z33.60000 E0.64690 F2400.00000
G1 X131.85500 Y99.61600 Z33.60000 E1.74550 F2400.00000
G1 X133.00900 Y99.63600 Z33.60000 E-0.32375 F2400.00000
G1 X134.56404 Y99.66298 Z33.60000 E-0.43625 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 457
G0 X131.85500 Y99.61600 Z34.00000 F20000.00000
G0 X128.29700 Y99.55400 Z34.00000 F20000.00000
G0 X128.29700 Y99.55400 Z33.80000 F20000.00000
G0 X128.29700 Y99.55400 Z33.60000 F20000.00000
; Layers: 458
G0 X128.29700 Y99.55400 Z33.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.38000 Y152.44000 Z33.60000 E1.74550 F2400.00000
G1 X104.79800 Y152.04900 Z33.60000 E0.74532 F2400.00000
G1 X105.71600 Y99.16300 Z33.60000 E1.74550 F2400.00000
G1 X113.06300 Y99.29000 Z33.60000 E0.24249 F2400.00000
G1 X128.29700 Y99.55400 Z33.60000 E0.50280 F2400.00000
G1 X128.41400 Y99.55600 Z33.60000 E0.00377 F2400.00000
; Layers: 459
G0 X128.41400 Y99.55600 Z33.80000 F2400.00000
G1 X127.49700 Y152.44200 Z33.80000 E1.74550 F2400.00000
G1 X104.91800 Y152.05099 Z33.80000 E0.74522 F2400.00000
G1 X105.83500 Y99.16500 Z33.80000 E1.74550 F2400.00000
G1 X113.08800 Y99.29000 Z33.80000 E0.23938 F2400.00000
G1 X128.41400 Y99.55600 Z33.80000 E0.50583 F2400.00000
G1 X128.36703 Y102.26504 Z33.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 460
G0 X128.41400 Y99.55600 Z34.20000 F20000.00000
G0 X131.74200 Y99.61400 Z34.20000 F20000.00000
G0 X131.74200 Y99.61400 Z34.00000 F20000.00000
G0 X131.74200 Y99.61400 Z33.80000 F20000.00000
; Layers: 461
G0 X131.74200 Y99.61400 Z33.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.78000 Y99.63200 Z33.80000 E0.03426 F2400.00000
G1 X151.33701 Y99.95400 Z33.80000 E0.61247 F2400.00000
G1 X150.42000 Y152.84000 Z33.80000 E1.74550 F2400.00000
G1 X130.82500 Y152.50000 Z33.80000 E0.64673 F2400.00000
G1 X131.74200 Y99.61400 Z33.80000 E1.74550 F2400.00000
G1 X131.63000 Y99.61200 Z33.80000 E0.00361 F2400.00000
; Layers: 462
G0 X131.63000 Y99.61200 Z34.00000 F2400.00000
G1 X132.55099 Y99.62800 Z34.00000 E0.03040 F2400.00000
G1 X151.22000 Y99.95200 Z34.00000 E0.61617 F2400.00000
G1 X150.30299 Y152.83800 Z34.00000 E1.74550 F2400.00000
G1 X130.71300 Y152.49800 Z34.00000 E0.64657 F2400.00000
G1 X131.63000 Y99.61200 Z34.00000 E1.74550 F2400.00000
G1 X132.55099 Y99.62800 Z34.00000 E-0.25838 F2400.00000
G1 X134.33904 Y99.65903 Z34.00000 E-0.50162 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 463
G0 X131.63000 Y99.61200 Z34.40000 F20000.00000
G0 X128.53200 Y99.55800 Z34.40000 F20000.00000
G0 X128.53200 Y99.55800 Z34.20000 F20000.00000
G0 X128.53200 Y99.55800 Z34.00000 F20000.00000
; Layers: 464
G0 X128.53200 Y99.55800 Z34.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.61400 Y152.44400 Z34.00000 E1.74550 F2400.00000
G1 X105.03800 Y152.05299 Z34.00000 E0.74512 F2400.00000
G1 X105.95500 Y99.16700 Z34.00000 E1.74550 F2400.00000
G1 X113.11300 Y99.29100 Z34.00000 E0.23625 F2400.00000
G1 X128.53200 Y99.55800 Z34.00000 E0.50890 F2400.00000
G1 X128.64900 Y99.56000 Z34.00000 E0.00377 F2400.00000
; Layers: 465
G0 X128.64900 Y99.56000 Z34.20000 F2400.00000
G1 X127.73200 Y152.44600 Z34.20000 E1.74550 F2400.00000
G1 X105.15800 Y152.05499 Z34.20000 E0.74505 F2400.00000
G1 X106.07500 Y99.16900 Z34.20000 E1.74550 F2400.00000
G1 X113.13800 Y99.29100 Z34.20000 E0.23311 F2400.00000
G1 X128.64900 Y99.56000 Z34.20000 E0.51194 F2400.00000
G1 X128.60203 Y102.26904 Z34.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 466
G0 X128.64900 Y99.56000 Z34.60000 F20000.00000
G0 X131.51801 Y99.61000 Z34.60000 F20000.00000
G0 X131.51801 Y99.61000 Z34.40000 F20000.00000
G0 X131.51801 Y99.61000 Z34.20000 F20000.00000
; Layers: 467
G0 X131.51801 Y99.61000 Z34.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.32300 Y99.62400 Z34.20000 E0.02657 F2400.00000
G1 X151.10201 Y99.95000 Z34.20000 E0.61980 F2400.00000
G1 X150.18500 Y152.83600 Z34.20000 E1.74550 F2400.00000
G1 X130.60001 Y152.49600 Z34.20000 E0.64640 F2400.00000
G1 X131.51801 Y99.61000 Z34.20000 E1.74550 F2400.00000
G1 X131.40500 Y99.60800 Z34.20000 E0.00365 F2400.00000
; Layers: 468
G0 X131.40500 Y99.60800 Z34.40000 F2400.00000
G1 X132.09399 Y99.62000 Z34.40000 E0.02274 F2400.00000
G1 X150.98500 Y99.94800 Z34.40000 E0.62350 F2400.00000
G1 X150.06799 Y152.83400 Z34.40000 E1.74550 F2400.00000
G1 X130.48801 Y152.49400 Z34.40000 E0.64624 F2400.00000
G1 X131.40500 Y99.60800 Z34.40000 E1.74550 F2400.00000
G1 X132.09399 Y99.62000 Z34.40000 E-0.19329 F2400.00000
G1 X134.11404 Y99.65508 Z34.40000 E-0.56671 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 469
G0 X131.40500 Y99.60800 Z34.80000 F20000.00000
G0 X128.76601 Y99.56200 Z34.80000 F20000.00000
G0 X128.76601 Y99.56200 Z34.60000 F20000.00000
G0 X128.76601 Y99.56200 Z34.40000 F20000.00000
; Layers: 470
G0 X128.76601 Y99.56200 Z34.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.84900 Y152.44800 Z34.40000 E1.74550 F2400.00000
G1 X105.27800 Y152.05701 Z34.40000 E0.74495 F2400.00000
G1 X106.19500 Y99.17100 Z34.40000 E1.74550 F2400.00000
G1 X113.16300 Y99.29200 Z34.40000 E0.22998 F2400.00000
G1 X128.76601 Y99.56200 Z34.40000 E0.51498 F2400.00000
G1 X128.88400 Y99.56400 Z34.40000 E0.00380 F2400.00000
; Layers: 471
G0 X128.88400 Y99.56400 Z34.60000 F2400.00000
G1 X127.96700 Y152.45000 Z34.60000 E1.74550 F2400.00000
G1 X105.39700 Y152.05901 Z34.60000 E0.74492 F2400.00000
G1 X106.31500 Y99.17300 Z34.60000 E1.74550 F2400.00000
G1 X113.18900 Y99.29200 Z34.60000 E0.22688 F2400.00000
G1 X128.88400 Y99.56400 Z34.60000 E0.51801 F2400.00000
G1 X128.83703 Y102.27304 Z34.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 472
G0 X128.88400 Y99.56400 Z35.00000 F20000.00000
G0 X131.29300 Y99.60600 Z35.00000 F20000.00000
G0 X131.29300 Y99.60600 Z34.80000 F20000.00000
G0 X131.29300 Y99.60600 Z34.60000 F20000.00000
; Layers: 473
G0 X131.29300 Y99.60600 Z34.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.86501 Y99.61600 Z34.60000 E0.01888 F2400.00000
G1 X150.86800 Y99.94600 Z34.60000 E0.62719 F2400.00000
G1 X149.95100 Y152.83200 Z34.60000 E1.74550 F2400.00000
G1 X130.37601 Y152.49200 Z34.60000 E0.64607 F2400.00000
G1 X131.29300 Y99.60600 Z34.60000 E1.74550 F2400.00000
G1 X131.18100 Y99.60400 Z34.60000 E0.00361 F2400.00000
; Layers: 474
G0 X131.18100 Y99.60400 Z34.80000 F2400.00000
G1 X131.63699 Y99.61200 Z34.80000 E0.01505 F2400.00000
G1 X150.75000 Y99.94400 Z34.80000 E0.63082 F2400.00000
G1 X149.83299 Y152.83000 Z34.80000 E1.74550 F2400.00000
G1 X130.26300 Y152.49001 Z34.80000 E0.64591 F2400.00000
G1 X131.18100 Y99.60400 Z34.80000 E1.74550 F2400.00000
G1 X131.63699 Y99.61200 Z34.80000 E-0.12793 F2400.00000
G1 X133.89004 Y99.65114 Z34.80000 E-0.63207 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 475
G0 X131.18100 Y99.60400 Z35.20000 F20000.00000
G0 X129.00101 Y99.56600 Z35.20000 F20000.00000
G0 X129.00101 Y99.56600 Z35.00000 F20000.00000
G0 X129.00101 Y99.56600 Z34.80000 F20000.00000
; Layers: 476
G0 X129.00101 Y99.56600 Z34.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X128.08400 Y152.45200 Z34.80000 E1.74550 F2400.00000
G1 X105.51700 Y152.06100 Z34.80000 E0.74482 F2400.00000
G1 X106.43400 Y99.17500 Z34.80000 E1.74550 F2400.00000
G1 X113.21400 Y99.29300 Z34.80000 E0.22377 F2400.00000
G1 X129.00101 Y99.56600 Z34.80000 E0.52105 F2400.00000
G1 X129.11900 Y99.56800 Z34.80000 E0.00380 F2400.00000
; Layers: 477
G0 X129.11900 Y99.56800 Z35.00000 F2400.00000
G1 X128.20100 Y152.45399 Z35.00000 E1.74550 F2400.00000
G1 X105.63700 Y152.06300 Z35.00000 E0.74472 F2400.00000
G1 X106.55400 Y99.17700 Z35.00000 E1.74550 F2400.00000
G1 X113.23900 Y99.29300 Z35.00000 E0.22064 F2400.00000
G1 X129.11900 Y99.56800 Z35.00000 E0.52412 F2400.00000
G1 X129.07198 Y102.27704 Z35.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 478
G0 X129.11900 Y99.56800 Z35.40000 F20000.00000
G0 X131.06799 Y99.60200 Z35.40000 F20000.00000
G0 X131.06799 Y99.60200 Z35.20000 F20000.00000
G0 X131.06799 Y99.60200 Z35.00000 F20000.00000
; Layers: 479
G0 X131.06799 Y99.60200 Z35.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.40800 Y99.60800 Z35.00000 E0.01122 F2400.00000
G1 X150.63300 Y99.94200 Z35.00000 E0.63452 F2400.00000
G1 X149.71600 Y152.82800 Z35.00000 E1.74550 F2400.00000
G1 X130.15100 Y152.48801 Z35.00000 E0.64574 F2400.00000
G1 X131.06799 Y99.60200 Z35.00000 E1.74550 F2400.00000
G1 X131.17999 Y99.60400 Z35.00000 E0.00361 F2400.00000
; Layers: 480
G0 X131.17999 Y99.60400 Z35.20000 F2400.00000
G1 X150.51601 Y99.94000 Z35.20000 E0.63818 F2400.00000
G1 X149.59801 Y152.82600 Z35.20000 E1.74550 F2400.00000
G1 X130.03900 Y152.48599 Z35.20000 E0.64554 F2400.00000
G1 X130.95599 Y99.60000 Z35.20000 E1.74550 F2400.00000
G1 X131.17999 Y99.60400 Z35.20000 E0.00739 F2400.00000
G1 X133.88903 Y99.65107 Z35.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 481
G0 X131.17999 Y99.60400 Z35.60000 F20000.00000
G0 X129.23599 Y99.57000 Z35.60000 F20000.00000
G0 X129.23599 Y99.57000 Z35.40000 F20000.00000
G0 X129.23599 Y99.57000 Z35.20000 F20000.00000
; Layers: 482
G0 X129.23599 Y99.57000 Z35.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X128.31900 Y152.45599 Z35.20000 E1.74550 F2400.00000
G1 X105.75700 Y152.06500 Z35.20000 E0.74466 F2400.00000
G1 X106.67400 Y99.17900 Z35.20000 E1.74550 F2400.00000
G1 X113.26400 Y99.29300 Z35.20000 E0.21750 F2400.00000
G1 X129.23599 Y99.57000 Z35.20000 E0.52716 F2400.00000
G1 X129.35300 Y99.57300 Z35.20000 E0.00377 F2400.00000
; Layers: 483
; --- Pre-Floor Helical Wall Cap ---
G0 X129.35300 Y99.57300 Z35.40000 F20000.00000
G0 X129.35300 Y99.57300 Z35.40000 F2400.00000
G1 X128.43600 Y152.45900 Z35.40000 E1.74550 F2400.00000
G1 X105.87700 Y152.06700 Z35.40000 E0.74456 F2400.00000
G1 X106.79400 Y99.18100 Z35.40000 E1.74550 F2400.00000
G1 X113.28900 Y99.29400 Z35.40000 E0.21437 F2400.00000
G1 X129.35300 Y99.57300 Z35.40000 E0.53019 F2400.00000
G0 X129.35300 Y99.57300 Z35.40000 F2400.00000
G1 X129.30602 Y102.28204 Z35.40000 E-0.76000 F2400.00000
G1 X129.30602 Y102.28204 Z35.40000 E-0.04000 F2400.00000
G0 X129.30602 Y102.28204 Z35.60000 F20000.00000
G0 X129.00558 Y99.90857 Z35.60000 F20000.00000
G0 X129.00558 Y99.90857 Z35.40000 F20000.00000
G0 X129.00558 Y99.90857 Z35.40000 F20000.00000
G1 X128.10043 Y152.11157 Z35.40000 E1.72296 F1800.00000
G1 X106.22442 Y151.73144 Z35.40000 E0.72202 F1800.00000
G1 X107.12958 Y99.52844 Z35.40000 E1.72296 F1800.00000
G1 X113.28307 Y99.63550 Z35.40000 E0.20310 F1800.00000
G1 X129.00558 Y99.90857 Z35.40000 E0.51892 F1800.00000
G0 X129.00558 Y99.90857 Z35.40000 F20000.00000
G1 X128.65816 Y100.24413 Z35.40000 E0.01594 F1800.00000
G1 X127.76485 Y151.76413 Z35.40000 E1.70042 F1800.00000
G1 X106.57184 Y151.39587 Z35.40000 E0.69947 F1800.00000
G1 X107.46515 Y99.87588 Z35.40000 E1.70042 F1800.00000
G1 X113.27713 Y99.97700 Z35.40000 E0.19182 F1800.00000
G1 X128.65816 Y100.24413 Z35.40000 E0.50765 F1800.00000
G0 X128.65816 Y100.24413 Z35.40000 F20000.00000
G1 X128.31074 Y100.57970 Z35.40000 E0.01594 F1700.00000
G1 X127.42927 Y151.41670 Z35.40000 E1.67787 F1700.00000
G1 X106.91926 Y151.06031 Z35.40000 E0.67693 F1700.00000
G1 X107.80073 Y100.22332 Z35.40000 E1.67787 F1700.00000
G1 X113.27119 Y100.31849 Z35.40000 E0.18055 F1700.00000
G1 X128.31074 Y100.57970 Z35.40000 E0.49638 F1700.00000
G0 X128.31074 Y100.57970 Z35.40000 F20000.00000
G1 X127.96332 Y100.91527 Z35.40000 E0.01594 F1700.00000
G1 X127.09370 Y151.06927 Z35.40000 E1.65533 F1700.00000
G1 X107.26668 Y150.72474 Z35.40000 E0.65439 F1700.00000
G1 X108.13631 Y100.57076 Z35.40000 E1.65533 F1700.00000
G1 X113.26526 Y100.65999 Z35.40000 E0.16928 F1700.00000
G1 X127.96332 Y100.91527 Z35.40000 E0.48511 F1700.00000
G0 X127.96332 Y100.91527 Z35.40000 F20000.00000
G1 X127.61590 Y101.25084 Z35.40000 E0.01594 F1700.00000
G1 X126.75812 Y150.72184 Z35.40000 E1.63279 F1700.00000
G1 X107.61410 Y150.38918 Z35.40000 E0.63185 F1700.00000
G1 X108.47188 Y100.91820 Z35.40000 E1.63279 F1700.00000
G1 X113.25932 Y101.00149 Z35.40000 E0.15801 F1700.00000
G1 X127.61590 Y101.25084 Z35.40000 E0.47384 F1700.00000
G0 X127.61590 Y101.25084 Z35.40000 F20000.00000
G1 X127.26848 Y101.58640 Z35.40000 E0.01594 F1700.00000
G1 X126.42254 Y150.37440 Z35.40000 E1.61025 F1700.00000
G1 X107.96152 Y150.05361 Z35.40000 E0.60931 F1700.00000
G1 X108.80746 Y101.26564 Z35.40000 E1.61025 F1700.00000
G1 X113.25338 Y101.34299 Z35.40000 E0.14674 F1700.00000
G1 X127.26848 Y101.58640 Z35.40000 E0.46257 F1700.00000
G0 X127.26848 Y101.58640 Z35.40000 F20000.00000
G1 X126.92106 Y101.92197 Z35.40000 E0.01594 F1600.00000
G1 X126.08696 Y150.02697 Z35.40000 E1.58770 F1600.00000
G1 X108.30894 Y149.71805 Z35.40000 E0.58676 F1600.00000
G1 X109.14304 Y101.61308 Z35.40000 E1.58770 F1600.00000
G1 X113.24745 Y101.68449 Z35.40000 E0.13547 F1600.00000
G1 X126.92106 Y101.92197 Z35.40000 E0.45130 F1600.00000
G0 X126.92106 Y101.92197 Z35.40000 F20000.00000
G1 X126.57364 Y102.25754 Z35.40000 E0.01594 F1600.00000
G1 X125.75139 Y149.67954 Z35.40000 E1.56516 F1600.00000
G1 X108.65636 Y149.38248 Z35.40000 E0.56422 F1600.00000
G1 X109.47861 Y101.96052 Z35.40000 E1.56516 F1600.00000
G1 X113.24151 Y102.02599 Z35.40000 E0.12419 F1600.00000
G1 X126.57364 Y102.25754 Z35.40000 E0.44003 F1600.00000
G0 X126.57364 Y102.25754 Z35.40000 F20000.00000
G1 X126.22622 Y102.59311 Z35.40000 E0.01594 F1600.00000
G1 X125.41581 Y149.33210 Z35.40000 E1.54262 F1600.00000
G1 X109.00378 Y149.04692 Z35.40000 E0.54168 F1600.00000
G1 X109.81419 Y102.30796 Z35.40000 E1.54262 F1600.00000
G1 X113.23558 Y102.36748 Z35.40000 E0.11292 F1600.00000
G1 X126.22622 Y102.59311 Z35.40000 E0.42876 F1600.00000
G0 X126.22622 Y102.59311 Z35.40000 F20000.00000
G1 X125.87880 Y102.92867 Z35.40000 E0.01594 F1500.00000
G1 X125.08023 Y148.98467 Z35.40000 E1.52008 F1500.00000
G1 X109.35120 Y148.71136 Z35.40000 E0.51914 F1500.00000
G1 X110.14977 Y102.65540 Z35.40000 E1.52007 F1500.00000
G1 X113.22964 Y102.70898 Z35.40000 E0.10165 F1500.00000
G1 X125.87880 Y102.92867 Z35.40000 E0.41749 F1500.00000
G0 X125.87880 Y102.92867 Z35.40000 F20000.00000
G1 X125.53138 Y103.26424 Z35.40000 E0.01594 F1500.00000
G1 X124.74466 Y148.63724 Z35.40000 E1.49753 F1500.00000
G1 X109.69862 Y148.37579 Z35.40000 E0.49659 F1500.00000
G1 X110.48535 Y103.00284 Z35.40000 E1.49753 F1500.00000
G1 X113.22370 Y103.05048 Z35.40000 E0.09038 F1500.00000
G1 X125.53138 Y103.26424 Z35.40000 E0.40621 F1500.00000
G0 X125.53138 Y103.26424 Z35.40000 F20000.00000
G1 X125.18396 Y103.59981 Z35.40000 E0.01594 F1500.00000
G1 X124.40908 Y148.28981 Z35.40000 E1.47499 F1500.00000
G1 X110.04604 Y148.04023 Z35.40000 E0.47405 F1500.00000
G1 X110.82092 Y103.35028 Z35.40000 E1.47499 F1500.00000
G1 X113.21777 Y103.39198 Z35.40000 E0.07911 F1500.00000
G1 X125.18396 Y103.59981 Z35.40000 E0.39494 F1500.00000
G0 X125.18396 Y103.59981 Z35.40000 F20000.00000
G1 X124.83654 Y103.93538 Z35.40000 E0.01594 F1500.00000
G1 X124.07350 Y147.94237 Z35.40000 E1.45245 F1500.00000
G1 X110.39346 Y147.70466 Z35.40000 E0.45151 F1500.00000
G1 X111.15650 Y103.69772 Z35.40000 E1.45245 F1500.00000
G1 X113.21183 Y103.73348 Z35.40000 E0.06784 F1500.00000
G1 X124.83654 Y103.93538 Z35.40000 E0.38367 F1500.00000
G0 X124.83654 Y103.93538 Z35.40000 F20000.00000
G1 X124.48912 Y104.27094 Z35.40000 E0.01594 F1400.00000
G1 X123.73792 Y147.59494 Z35.40000 E1.42991 F1400.00000
G1 X110.74088 Y147.36910 Z35.40000 E0.42897 F1400.00000
G1 X111.49208 Y104.04516 Z35.40000 E1.42990 F1400.00000
G1 X113.20589 Y104.07498 Z35.40000 E0.05656 F1400.00000
G1 X124.48912 Y104.27094 Z35.40000 E0.37240 F1400.00000
G0 X124.48912 Y104.27094 Z35.40000 F20000.00000
G1 X124.14170 Y104.60651 Z35.40000 E0.01594 F1400.00000
G1 X123.40235 Y147.24751 Z35.40000 E1.40736 F1400.00000
G1 X111.08830 Y147.03353 Z35.40000 E0.40643 F1400.00000
G1 X111.82765 Y104.39260 Z35.40000 E1.40736 F1400.00000
G1 X113.19996 Y104.41647 Z35.40000 E0.04529 F1400.00000
G1 X124.14170 Y104.60651 Z35.40000 E0.36113 F1400.00000
G0 X124.14170 Y104.60651 Z35.40000 F20000.00000
G1 X123.79428 Y104.94208 Z35.40000 E0.01594 F1400.00000
G1 X123.06677 Y146.90008 Z35.40000 E1.38482 F1400.00000
G1 X111.43571 Y146.69797 Z35.40000 E0.38388 F1400.00000
G1 X112.16323 Y104.74004 Z35.40000 E1.38482 F1400.00000
G1 X113.19402 Y104.75797 Z35.40000 E0.03402 F1400.00000
G1 X123.79428 Y104.94208 Z35.40000 E0.34986 F1400.00000
G0 X123.79428 Y104.94208 Z35.40000 F20000.00000
G1 X123.44686 Y105.27765 Z35.40000 E0.01594 F1300.00000
G1 X122.73119 Y146.55264 Z35.40000 E1.36228 F1300.00000
G1 X111.78313 Y146.36240 Z35.40000 E0.36134 F1300.00000
G1 X112.49881 Y105.08748 Z35.40000 E1.36228 F1300.00000
G1 X113.18809 Y105.09947 Z35.40000 E0.02275 F1300.00000
G1 X123.44686 Y105.27765 Z35.40000 E0.33859 F1300.00000
G0 X123.44686 Y105.27765 Z35.40000 F20000.00000
G1 X123.09944 Y105.61321 Z35.40000 E0.01594 F1300.00000
G1 X122.39562 Y146.20521 Z35.40000 E1.33974 F1300.00000
G1 X112.13055 Y146.02684 Z35.40000 E0.33880 F1300.00000
G1 X112.83438 Y105.43492 Z35.40000 E1.33973 F1300.00000
G1 X113.18215 Y105.44097 Z35.40000 E0.01148 F1300.00000
G1 X123.09944 Y105.61321 Z35.40000 E0.32732 F1300.00000
G0 X123.09944 Y105.61321 Z35.40000 F20000.00000
G1 X122.75202 Y105.94878 Z35.40000 E0.01594 F1300.00000
G1 X122.06004 Y145.85778 Z35.40000 E1.31719 F1300.00000
G1 X112.47797 Y145.69127 Z35.40000 E0.31626 F1300.00000
G1 X113.16996 Y105.78236 Z35.40000 E1.31719 F1300.00000
G1 X113.17621 Y105.78247 Z35.40000 E0.00021 F1300.00000
G1 X122.75202 Y105.94878 Z35.40000 E0.31605 F1300.00000
G0 X122.75202 Y105.94878 Z35.40000 F20000.00000
G1 X122.40460 Y106.28435 Z35.40000 E0.01594 F1300.00000
G1 X121.72446 Y145.51034 Z35.40000 E1.29465 F1300.00000
G1 X112.82539 Y145.35571 Z35.40000 E0.29371 F1300.00000
G1 X113.50554 Y106.12979 Z35.40000 E1.29465 F1300.00000
G1 X122.40460 Y106.28435 Z35.40000 E0.29371 F1300.00000
G0 X122.40460 Y106.28435 Z35.40000 F20000.00000
G1 X122.05718 Y106.61992 Z35.40000 E0.01594 F1200.00000
G1 X121.38888 Y145.16291 Z35.40000 E1.27211 F1200.00000
G1 X113.17281 Y145.02014 Z35.40000 E0.27117 F1200.00000
G1 X113.84112 Y106.47722 Z35.40000 E1.27211 F1200.00000
G1 X122.05718 Y106.61992 Z35.40000 E0.27117 F1200.00000
G0 X122.05718 Y106.61992 Z35.40000 F20000.00000
G1 X121.70976 Y106.95548 Z35.40000 E0.01594 F1200.00000
G1 X121.05331 Y144.81548 Z35.40000 E1.24957 F1200.00000
G1 X113.52023 Y144.68458 Z35.40000 E0.24863 F1200.00000
G1 X114.17669 Y106.82465 Z35.40000 E1.24957 F1200.00000
G1 X121.70976 Y106.95548 Z35.40000 E0.24863 F1200.00000
G0 X121.70976 Y106.95548 Z35.40000 F20000.00000
G1 X121.36234 Y107.29105 Z35.40000 E0.01594 F1200.00000
G1 X120.71773 Y144.46805 Z35.40000 E1.22703 F1200.00000
G1 X113.86765 Y144.34902 Z35.40000 E0.22609 F1200.00000
G1 X114.51227 Y107.17208 Z35.40000 E1.22702 F1200.00000
G1 X121.36234 Y107.29105 Z35.40000 E0.22609 F1200.00000
G0 X121.36234 Y107.29105 Z35.40000 F20000.00000
G1 X121.01492 Y107.62662 Z35.40000 E0.01594 F1100.00000
G1 X120.38215 Y144.12061 Z35.40000 E1.20448 F1100.00000
G1 X114.21507 Y144.01345 Z35.40000 E0.20354 F1100.00000
G1 X114.84785 Y107.51951 Z35.40000 E1.20448 F1100.00000
G1 X121.01492 Y107.62662 Z35.40000 E0.20354 F1100.00000
G0 X121.01492 Y107.62662 Z35.40000 F20000.00000
G1 X120.66750 Y107.96219 Z35.40000 E0.01594 F1100.00000
G1 X120.04657 Y143.77318 Z35.40000 E1.18194 F1100.00000
G1 X114.56249 Y143.67789 Z35.40000 E0.18100 F1100.00000
G1 X115.18343 Y107.86694 Z35.40000 E1.18194 F1100.00000
G1 X120.66750 Y107.96219 Z35.40000 E0.18100 F1100.00000
G0 X120.66750 Y107.96219 Z35.40000 F20000.00000
G1 X120.32008 Y108.29775 Z35.40000 E0.01594 F1100.00000
G1 X119.71100 Y143.42575 Z35.40000 E1.15940 F1100.00000
G1 X114.90991 Y143.34232 Z35.40000 E0.15846 F1100.00000
G1 X115.51900 Y108.21437 Z35.40000 E1.15940 F1100.00000
G1 X120.32008 Y108.29775 Z35.40000 E0.15846 F1100.00000
G0 X120.32008 Y108.29775 Z35.40000 F20000.00000
G1 X119.97266 Y108.63332 Z35.40000 E0.01594 F1100.00000
G1 X119.37542 Y143.07832 Z35.40000 E1.13686 F1100.00000
G1 X115.25733 Y143.00676 Z35.40000 E0.13592 F1100.00000
G1 X115.85458 Y108.56180 Z35.40000 E1.13685 F1100.00000
G1 X119.97266 Y108.63332 Z35.40000 E0.13592 F1100.00000
G0 X119.97266 Y108.63332 Z35.40000 F20000.00000
G1 X119.62524 Y108.96889 Z35.40000 E0.01594 F1000.00000
G1 X119.03984 Y142.73088 Z35.40000 E1.11431 F1000.00000
G1 X115.60475 Y142.67119 Z35.40000 E0.11338 F1000.00000
G1 X116.19016 Y108.90923 Z35.40000 E1.11431 F1000.00000
G1 X119.62524 Y108.96889 Z35.40000 E0.11337 F1000.00000
G0 X119.62524 Y108.96889 Z35.40000 F20000.00000
G1 X119.27782 Y109.30446 Z35.40000 E0.01594 F1000.00000
G1 X118.70427 Y142.38345 Z35.40000 E1.09177 F1000.00000
G1 X115.95217 Y142.33563 Z35.40000 E0.09083 F1000.00000
G1 X116.52573 Y109.25666 Z35.40000 E1.09177 F1000.00000
G1 X119.27782 Y109.30446 Z35.40000 E0.09083 F1000.00000
G0 X119.27782 Y109.30446 Z35.40000 F20000.00000
G1 E-0.76000 F2400.00000
G1 E-0.04000 F2400.00000
; Layers: 484
G0 X129.35300 Y99.57300 Z35.80000 F20000.00000
G0 X130.95100 Y99.60000 Z35.80000 F20000.00000
G0 X130.95100 Y99.60000 Z35.60000 F20000.00000
G0 X130.95100 Y99.60000 Z35.40000 F20000.00000
; Layers: 485
; --- Pre-Floor Helical Wall Cap ---
G0 X130.95100 Y99.60000 Z35.40000 F20000.00000
G0 X130.95100 Y99.60000 Z35.40000 F2400.00000
G1 X130.95100 Y99.60000 Z35.40000 E0.80000 F2400.00000
G1 X150.39799 Y99.93800 Z35.40000 E0.64185 F2400.00000
G1 X149.48100 Y152.82401 Z35.40000 E1.74550 F2400.00000
G1 X129.92599 Y152.48399 Z35.40000 E0.64541 F2400.00000
G1 X130.84300 Y99.59800 Z35.40000 E1.74550 F2400.00000
G1 X130.95100 Y99.60000 Z35.40000 E0.00356 F2400.00000
G0 X130.95100 Y99.60000 Z35.40000 F2400.00000
G1 X130.73100 Y99.59600 Z35.40000 E0.00694 F2400.00000
G1 X131.17858 Y99.94556 Z35.40000 E0.01874 F1800.00000
G1 X150.05058 Y100.27357 Z35.40000 E0.62287 F1800.00000
G0 X150.05058 Y100.27357 Z35.40000 F20000.00000
G1 X149.14543 Y152.47657 Z35.40000 E1.72296 F1800.00000
G1 X130.27341 Y152.14843 Z35.40000 E0.62287 F1800.00000
G1 X131.17858 Y99.94556 Z35.40000 E1.72295 F1800.00000
G1 X131.51415 Y100.29299 Z35.40000 E0.01594 F1800.00000
G1 X149.70316 Y100.60913 Z35.40000 E0.60033 F1800.00000
G0 X149.70316 Y100.60913 Z35.40000 F20000.00000
G1 X148.80985 Y152.12913 Z35.40000 E1.70042 F1800.00000
G1 X130.62083 Y151.81287 Z35.40000 E0.60033 F1800.00000
G1 X131.51415 Y100.29299 Z35.40000 E1.70041 F1800.00000
G1 X131.84973 Y100.64042 Z35.40000 E0.01594 F1700.00000
G1 X149.35574 Y100.94469 Z35.40000 E0.57779 F1700.00000
G0 X149.35574 Y100.94469 Z35.40000 F20000.00000
G1 X148.47427 Y151.78170 Z35.40000 E1.67787 F1700.00000
G1 X130.96825 Y151.47731 Z35.40000 E0.57779 F1700.00000
G1 X131.84973 Y100.64042 Z35.40000 E1.67787 F1700.00000
G1 X132.18531 Y100.98786 Z35.40000 E0.01594 F1700.00000
G1 X149.00832 Y101.28026 Z35.40000 E0.55524 F1700.00000
G0 X149.00832 Y101.28026 Z35.40000 F20000.00000
G1 X148.13869 Y151.43426 Z35.40000 E1.65533 F1700.00000
G1 X131.31567 Y151.14175 Z35.40000 E0.55524 F1700.00000
G1 X132.18531 Y100.98786 Z35.40000 E1.65533 F1700.00000
G1 X132.52089 Y101.33529 Z35.40000 E0.01594 F1700.00000
G1 X148.66090 Y101.61582 Z35.40000 E0.53270 F1700.00000
G0 X148.66090 Y101.61582 Z35.40000 F20000.00000
G1 X147.80312 Y151.08682 Z35.40000 E1.63279 F1700.00000
G1 X131.66309 Y150.80619 Z35.40000 E0.53270 F1700.00000
G1 X132.52089 Y101.33529 Z35.40000 E1.63278 F1700.00000
G1 X132.85646 Y101.68273 Z35.40000 E0.01594 F1600.00000
G1 X148.31348 Y101.95138 Z35.40000 E0.51016 F1600.00000
G0 X148.31348 Y101.95138 Z35.40000 F20000.00000
G1 X147.46754 Y150.73939 Z35.40000 E1.61025 F1600.00000
G1 X132.01051 Y150.47063 Z35.40000 E0.51016 F1600.00000
G1 X132.85646 Y101.68273 Z35.40000 E1.61024 F1600.00000
G1 X133.19204 Y102.03016 Z35.40000 E0.01594 F1600.00000
G1 X147.96606 Y102.28695 Z35.40000 E0.48762 F1600.00000
G0 X147.96606 Y102.28695 Z35.40000 F20000.00000
G1 X147.13196 Y150.39195 Z35.40000 E1.58770 F1600.00000
G1 X132.35793 Y150.13507 Z35.40000 E0.48762 F1600.00000
G1 X133.19204 Y102.03016 Z35.40000 E1.58770 F1600.00000
G1 X133.52762 Y102.37759 Z35.40000 E0.01594 F1600.00000
G1 X147.61864 Y102.62251 Z35.40000 E0.46507 F1600.00000
G0 X147.61864 Y102.62251 Z35.40000 F20000.00000
G1 X146.79639 Y150.04451 Z35.40000 E1.56516 F1600.00000
G1 X132.70535 Y149.79951 Z35.40000 E0.46507 F1600.00000
G1 X133.52762 Y102.37759 Z35.40000 E1.56516 F1600.00000
G1 X133.86319 Y102.72503 Z35.40000 E0.01594 F1500.00000
G1 X147.27122 Y102.95807 Z35.40000 E0.44253 F1500.00000
G0 X147.27122 Y102.95807 Z35.40000 F20000.00000
G1 X146.46081 Y149.69708 Z35.40000 E1.54262 F1500.00000
G1 X133.05277 Y149.46395 Z35.40000 E0.44253 F1500.00000
G1 X133.86319 Y102.72503 Z35.40000 E1.54262 F1500.00000
G1 X134.19877 Y103.07246 Z35.40000 E0.01594 F1500.00000
G1 X146.92380 Y103.29363 Z35.40000 E0.41999 F1500.00000
G0 X146.92380 Y103.29363 Z35.40000 F20000.00000
G1 X146.12523 Y149.34964 Z35.40000 E1.52008 F1500.00000
G1 X133.40019 Y149.12838 Z35.40000 E0.41999 F1500.00000
G1 X134.19877 Y103.07246 Z35.40000 E1.52007 F1500.00000
G1 X134.53435 Y103.41990 Z35.40000 E0.01594 F1500.00000
G1 X146.57638 Y103.62920 Z35.40000 E0.39745 F1500.00000
G0 X146.57638 Y103.62920 Z35.40000 F20000.00000
G1 X145.78965 Y149.00220 Z35.40000 E1.49753 F1500.00000
G1 X133.74761 Y148.79282 Z35.40000 E0.39745 F1500.00000
G1 X134.53435 Y103.41990 Z35.40000 E1.49753 F1500.00000
G1 X134.86992 Y103.76733 Z35.40000 E0.01594 F1400.00000
G1 X146.22896 Y103.96476 Z35.40000 E0.37490 F1400.00000
G0 X146.22896 Y103.96476 Z35.40000 F20000.00000
G1 X145.45408 Y148.65477 Z35.40000 E1.47499 F1400.00000
G1 X134.09503 Y148.45726 Z35.40000 E0.37491 F1400.00000
G1 X134.86992 Y103.76733 Z35.40000 E1.47499 F1400.00000
G1 X135.20550 Y104.11477 Z35.40000 E0.01594 F1400.00000
G1 X145.88154 Y104.30032 Z35.40000 E0.35236 F1400.00000
G0 X145.88154 Y104.30032 Z35.40000 F20000.00000
G1 X145.11850 Y148.30733 Z35.40000 E1.45245 F1400.00000
G1 X134.44245 Y148.12170 Z35.40000 E0.35236 F1400.00000
G1 X135.20550 Y104.11477 Z35.40000 E1.45245 F1400.00000
G1 X135.54108 Y104.46220 Z35.40000 E0.01594 F1300.00000
G1 X145.53412 Y104.63589 Z35.40000 E0.32982 F1300.00000
G0 X145.53412 Y104.63589 Z35.40000 F20000.00000
G1 X144.78292 Y147.95989 Z35.40000 E1.42991 F1300.00000
G1 X134.78987 Y147.78614 Z35.40000 E0.32982 F1300.00000
G1 X135.54108 Y104.46220 Z35.40000 E1.42990 F1300.00000
G1 X135.87666 Y104.80963 Z35.40000 E0.01594 F1300.00000
G1 X145.18670 Y104.97145 Z35.40000 E0.30728 F1300.00000
G0 X145.18670 Y104.97145 Z35.40000 F20000.00000
G1 X144.44735 Y147.61246 Z35.40000 E1.40736 F1300.00000
G1 X135.13729 Y147.45058 Z35.40000 E0.30728 F1300.00000
G1 X135.87666 Y104.80963 Z35.40000 E1.40736 F1300.00000
G1 X136.21223 Y105.15707 Z35.40000 E0.01594 F1300.00000
G1 X144.83928 Y105.30701 Z35.40000 E0.28474 F1300.00000
G0 X144.83928 Y105.30701 Z35.40000 F20000.00000
G1 X144.11177 Y147.26502 Z35.40000 E1.38482 F1300.00000
G1 X135.48471 Y147.11502 Z35.40000 E0.28474 F1300.00000
G1 X136.21223 Y105.15707 Z35.40000 E1.38482 F1300.00000
G1 X136.54781 Y105.50450 Z35.40000 E0.01594 F1200.00000
G1 X144.49186 Y105.64258 Z35.40000 E0.26219 F1200.00000
G0 X144.49186 Y105.64258 Z35.40000 F20000.00000
G1 X143.77619 Y146.91759 Z35.40000 E1.36228 F1200.00000
G1 X135.83213 Y146.77946 Z35.40000 E0.26219 F1200.00000
G1 X136.54781 Y105.50450 Z35.40000 E1.36228 F1200.00000
G1 X136.88339 Y105.85194 Z35.40000 E0.01594 F1200.00000
G1 X144.14444 Y105.97814 Z35.40000 E0.23965 F1200.00000
G0 X144.14444 Y105.97814 Z35.40000 F20000.00000
G1 X143.44061 Y146.57015 Z35.40000 E1.33974 F1200.00000
G1 X136.17955 Y146.44390 Z35.40000 E0.23965 F1200.00000
G1 X136.88339 Y105.85194 Z35.40000 E1.33974 F1200.00000
G1 X137.21896 Y106.19937 Z35.40000 E0.01594 F1200.00000
G1 X143.79702 Y106.31370 Z35.40000 E0.21711 F1200.00000
G0 X143.79702 Y106.31370 Z35.40000 F20000.00000
G1 X143.10504 Y146.22271 Z35.40000 E1.31720 F1200.00000
G1 X136.52697 Y146.10834 Z35.40000 E0.21711 F1200.00000
G1 X137.21896 Y106.19937 Z35.40000 E1.31719 F1200.00000
G1 X137.55454 Y106.54681 Z35.40000 E0.01594 F1100.00000
G1 X143.44960 Y106.64927 Z35.40000 E0.19457 F1100.00000
G0 X143.44960 Y106.64927 Z35.40000 F20000.00000
G1 X142.76946 Y145.87528 Z35.40000 E1.29465 F1100.00000
G1 X136.87439 Y145.77278 Z35.40000 E0.19457 F1100.00000
G1 X137.55454 Y106.54681 Z35.40000 E1.29465 F1100.00000
G1 X137.89012 Y106.89424 Z35.40000 E0.01594 F1100.00000
G1 X143.10218 Y106.98483 Z35.40000 E0.17202 F1100.00000
G0 X143.10218 Y106.98483 Z35.40000 F20000.00000
G1 X142.43388 Y145.52784 Z35.40000 E1.27211 F1100.00000
G1 X137.22181 Y145.43721 Z35.40000 E0.17202 F1100.00000
G1 X137.89012 Y106.89424 Z35.40000 E1.27211 F1100.00000
G1 X138.22570 Y107.24167 Z35.40000 E0.01594 F1100.00000
G1 X142.75476 Y107.32039 Z35.40000 E0.14948 F1100.00000
G0 X142.75476 Y107.32039 Z35.40000 F20000.00000
G1 X142.09831 Y145.18040 Z35.40000 E1.24957 F1100.00000
G1 X137.56923 Y145.10165 Z35.40000 E0.14948 F1100.00000
G1 X138.22570 Y107.24167 Z35.40000 E1.24957 F1100.00000
G1 X138.56127 Y107.58911 Z35.40000 E0.01594 F1000.00000
G1 X142.40734 Y107.65596 Z35.40000 E0.12694 F1000.00000
G0 X142.40734 Y107.65596 Z35.40000 F20000.00000
G1 X141.76273 Y144.83297 Z35.40000 E1.22703 F1000.00000
G1 X137.91665 Y144.76609 Z35.40000 E0.12694 F1000.00000
G1 X138.56127 Y107.58911 Z35.40000 E1.22702 F1000.00000
G1 X138.89685 Y107.93654 Z35.40000 E0.01594 F1000.00000
G1 X142.05992 Y107.99152 Z35.40000 E0.10440 F1000.00000
G0 X142.05992 Y107.99152 Z35.40000 F20000.00000
G1 X141.42715 Y144.48553 Z35.40000 E1.20448 F1000.00000
G1 X138.26407 Y144.43053 Z35.40000 E0.10440 F1000.00000
G1 X138.89685 Y107.93654 Z35.40000 E1.20448 F1000.00000
G1 E-0.76000 F2400.00000
G1 E-0.04000 F2400.00000
; Layers: 486
G1 Z35.60000
; Move to next
G0 X130.73100 Y99.59600 Z35.60000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X130.73100 Y99.59600 Z35.60000 F20000.00000
G1 E0.80000 F1800.00000
G1 X150.28101 Y99.93600 Z35.60000 E0.64525 F2400.00000
G1 X149.36400 Y152.82100 Z35.60000 E1.74547 F2400.00000
G1 X129.81400 Y152.48199 Z35.60000 E0.64525 F2400.00000
G1 X130.73100 Y99.59600 Z35.60000 E1.74550 F2400.00000
G1 X130.73100 Y99.59600 Z35.60000 E-0.76000 F2400.00000
G1 X130.73100 Y99.59600 Z35.60000 E-0.00000 F2400.00000
G1 X130.73100 Y99.59600 Z35.60000 E-0.04000 F2400.00000
G0 X133.44004 Y99.64311 Z35.60000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z35.90000 F20000.00000
G0 X133.96827 Y100.04836 F20000.00000
G0 Z35.60000 F20000.00000
G0 X133.96827 Y100.04836 Z35.60000 F20000.00000
G1 E0.80000 F2400.00000
G1 X149.61175 Y115.69183 Z35.60000 E0.73007 F2400.00000
G1 X149.57139 Y118.01903 Z35.60000 E0.07681 F2400.00000
G1 X130.47653 Y137.11389 Z35.60000 E0.89114 F2400.00000
G1 X130.39695 Y141.70358 Z35.60000 E0.15148 F2400.00000
G1 X140.97280 Y152.27943 Z35.60000 E0.49356 F2400.00000
G1 X137.97622 Y152.22747 Z35.60000 E0.09890 F2400.00000
G1 X149.17237 Y141.03133 Z35.60000 E0.52251 F2400.00000
G1 X149.22632 Y137.91969 Z35.60000 E0.10270 F2400.00000
G1 X130.78236 Y119.47572 Z35.60000 E0.86076 F2400.00000
G1 X130.87555 Y114.10160 Z35.60000 E0.17737 F2400.00000
G1 X144.74143 Y100.23572 Z35.60000 E0.64711 F2400.00000
G1 X149.31061 Y100.31518 Z35.60000 E0.15081 F2400.00000
G1 X149.86869 Y100.87327 Z35.60000 E0.02605 F2400.00000
G1 X149.83741 Y102.67749 Z35.60000 E0.05955 F2400.00000
G1 X130.74254 Y121.77236 Z35.60000 E0.89114 F2400.00000
G1 X130.65389 Y126.88501 Z35.60000 E0.16874 F2400.00000
G1 X149.09785 Y145.32897 Z35.60000 E0.86076 F2400.00000
G1 X149.03936 Y148.70209 Z35.60000 E0.11133 F2400.00000
G1 X145.38550 Y152.35595 Z35.60000 E0.17052 F2400.00000
G1 X148.64357 Y152.41245 Z35.60000 E0.10753 F2400.00000
G1 X130.52542 Y134.29430 Z35.60000 E0.84556 F2400.00000
G1 X130.60953 Y129.44313 Z35.60000 E0.16011 F2400.00000
G1 X149.70440 Y110.34826 Z35.60000 E0.89114 F2400.00000
G1 X149.74022 Y108.28255 Z35.60000 E0.06818 F2400.00000
G1 X141.63944 Y100.18177 Z35.60000 E0.37806 F2400.00000
G1 X137.33252 Y100.10687 Z35.60000 E0.14215 F2400.00000
G1 X131.00855 Y106.43084 Z35.60000 E0.29513 F2400.00000
G1 X130.91083 Y112.06644 Z35.60000 E0.18600 F2400.00000
G1 X149.35480 Y130.51040 Z35.60000 E0.86076 F2400.00000
G1 X149.30538 Y133.36056 Z35.60000 E0.09407 F2400.00000
G1 X130.56694 Y152.09899 Z35.60000 E0.87450 F2400.00000
G1 X133.30202 Y152.14642 Z35.60000 E0.09027 F2400.00000
G1 X130.26847 Y149.11287 Z35.60000 E0.14157 F2400.00000
G1 X130.34352 Y144.78466 Z35.60000 E0.14285 F2400.00000
G1 X149.43838 Y125.68979 Z35.60000 E0.89114 F2400.00000
G1 X149.48327 Y123.10112 Z35.60000 E0.08544 F2400.00000
G1 X131.03931 Y104.65715 Z35.60000 E0.86076 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 487
G0 X130.73100 Y99.59600 Z36.00000 F20000.00000
G0 X129.47099 Y99.57500 Z36.00000 F20000.00000
G0 X129.47099 Y99.57500 Z35.80000 F20000.00000
G0 X129.47099 Y99.57500 Z35.60000 F20000.00000
; Layers: 488
G1 Z35.60000
; Move to next
G0 X129.47099 Y99.57500 Z35.60000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X129.47099 Y99.57500 Z35.60000 F20000.00000
G1 E0.80000 F1800.00000
G1 X128.55299 Y152.46100 Z35.60000 E1.74550 F2400.00000
G1 X105.99600 Y152.06900 Z35.60000 E0.74449 F2400.00000
G1 X106.91400 Y99.18300 Z35.60000 E1.74550 F2400.00000
G1 X113.31400 Y99.29400 Z35.60000 E0.21123 F2400.00000
G1 X129.47099 Y99.57500 Z35.60000 E0.53326 F2400.00000
G1 X129.58800 Y99.57700 Z35.60000 E0.00377 F2400.00000
G1 X129.42397 Y102.28404 Z35.60000 E-0.76000 F2400.00000
G1 X129.42397 Y102.28404 Z35.60000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z35.90000 F20000.00000
G0 X129.05282 Y100.84881 F20000.00000
G0 Z35.60000 F20000.00000
G0 X129.05282 Y100.84881 Z35.60000 F20000.00000
G1 E0.80000 F2400.00000
G1 X106.89656 Y123.00507 Z35.60000 E1.03401 F2400.00000
G1 X106.84988 Y125.69427 Z35.60000 E0.08876 F2400.00000
G1 X128.25009 Y147.09448 Z35.60000 E0.99873 F2400.00000
G1 X128.25391 Y146.87427 Z35.60000 E0.00727 F2400.00000
G1 X123.15701 Y151.97117 Z35.60000 E0.23787 F2400.00000
G1 X125.63202 Y152.01418 Z35.60000 E0.08169 F2400.00000
G1 X106.72127 Y133.10342 Z35.60000 E0.88255 F2400.00000
G1 X106.76340 Y130.67598 Z35.60000 E0.08012 F2400.00000
G1 X128.91967 Y108.51972 Z35.60000 E1.03401 F2400.00000
G1 X128.89313 Y110.04873 Z35.60000 E0.05047 F2400.00000
G1 X118.62685 Y99.78246 Z35.60000 E0.47912 F2400.00000
G1 X115.10491 Y99.72121 Z35.60000 E0.11624 F2400.00000
G1 X107.16286 Y107.66325 Z35.60000 E0.37065 F2400.00000
G1 X107.10709 Y110.87597 Z35.60000 E0.10604 F2400.00000
G1 X128.50730 Y132.27618 Z35.60000 E0.99873 F2400.00000
G1 X128.52021 Y131.53245 Z35.60000 E0.02455 F2400.00000
G1 X108.33900 Y151.71366 Z35.60000 E0.94184 F2400.00000
G1 X110.28989 Y151.74756 Z35.60000 E0.06439 F2400.00000
G1 X106.46405 Y147.92172 Z35.60000 E0.17855 F2400.00000
G1 X106.49710 Y146.01780 Z35.60000 E0.06284 F2400.00000
G1 X128.65337 Y123.86154 Z35.60000 E1.03401 F2400.00000
G1 X128.63591 Y124.86703 Z35.60000 E0.03319 F2400.00000
G1 X107.23570 Y103.46682 Z35.60000 E0.99873 F2400.00000
G1 X107.29601 Y99.99234 Z35.60000 E0.11468 F2400.00000
G1 X107.69574 Y99.59262 Z35.60000 E0.01865 F2400.00000
G1 X110.95580 Y99.64916 Z35.60000 E0.10760 F2400.00000
G1 X128.76452 Y117.45788 Z35.60000 E0.83112 F2400.00000
G1 X128.78652 Y116.19063 Z35.60000 E0.04183 F2400.00000
G1 X106.63025 Y138.34689 Z35.60000 E1.03401 F2400.00000
G1 X106.59266 Y140.51257 Z35.60000 E0.07148 F2400.00000
G1 X117.96096 Y151.88087 Z35.60000 E0.53055 F2400.00000
G1 X115.74801 Y151.84241 Z35.60000 E0.07304 F2400.00000
G1 X128.38706 Y139.20336 Z35.60000 E0.58985 F2400.00000
G1 X128.37870 Y139.68533 Z35.60000 E0.01591 F2400.00000
G1 X106.97848 Y118.28512 Z35.60000 E0.99873 F2400.00000
G1 X107.02971 Y115.33416 Z35.60000 E0.09740 F2400.00000
G1 X122.51381 Y99.85006 Z35.60000 E0.72263 F2400.00000
G1 X126.29803 Y99.91587 Z35.60000 E0.12490 F2400.00000
G1 X129.02174 Y102.63958 Z35.60000 E0.12711 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 489
G1 Z35.80000
; Move to next
G0 X129.58800 Y99.57700 Z35.80000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X129.58800 Y99.57700 Z35.80000 F20000.00000
G1 E0.80000 F1800.00000
G1 X128.67101 Y152.46300 Z35.80000 E1.74550 F2400.00000
G1 X106.11600 Y152.07100 Z35.80000 E0.74443 F2400.00000
G1 X107.03400 Y99.18500 Z35.80000 E1.74550 F2400.00000
G1 X113.34000 Y99.29500 Z35.80000 E0.20813 F2400.00000
G1 X129.58800 Y99.57700 Z35.80000 E0.53626 F2400.00000
G1 X129.58800 Y99.57700 Z35.80000 E-0.76000 F2400.00000
G1 X129.58800 Y99.57700 Z35.80000 E-0.04000 F2400.00000
G0 X129.54103 Y102.28604 Z35.80000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z36.10000 F20000.00000
G0 X129.13684 Y102.75469 F20000.00000
G0 Z35.80000 F20000.00000
G0 X129.13684 Y102.75469 Z35.80000 F20000.00000
G1 E0.80000 F2400.00000
G1 X126.29812 Y99.91596 Z35.80000 E0.13248 F2400.00000
G1 X122.51359 Y99.85028 Z35.80000 E0.12491 F2400.00000
G1 X107.15186 Y115.21201 Z35.80000 E0.71692 F2400.00000
G1 X107.09647 Y118.40310 Z35.80000 E0.10532 F2400.00000
G1 X128.49449 Y139.80113 Z35.80000 E0.99863 F2400.00000
G1 X128.50693 Y139.08349 Z35.80000 E0.02369 F2400.00000
G1 X115.74808 Y151.84234 Z35.80000 E0.59544 F2400.00000
G1 X117.96089 Y151.88080 Z35.80000 E0.07303 F2400.00000
G1 X106.71064 Y140.63055 Z35.80000 E0.52504 F2400.00000
G1 X106.75240 Y138.22474 Z35.80000 E0.07940 F2400.00000
G1 X128.90594 Y116.07120 Z35.80000 E1.03388 F2400.00000
G1 X128.87990 Y117.57326 Z35.80000 E0.04958 F2400.00000
G1 X110.95611 Y99.64947 Z35.80000 E0.83649 F2400.00000
G1 X107.69575 Y99.59260 Z35.80000 E0.10761 F2400.00000
G1 X107.41816 Y99.87019 Z35.80000 E0.01295 F2400.00000
G1 X107.35368 Y103.58480 Z35.80000 E0.12260 F2400.00000
G1 X128.75143 Y124.98255 Z35.80000 E0.99861 F2400.00000
G1 X128.77294 Y123.74196 Z35.80000 E0.04095 F2400.00000
G1 X106.61925 Y145.89565 Z35.80000 E1.03389 F2400.00000
G1 X106.58203 Y148.03970 Z35.80000 E0.07076 F2400.00000
G1 X110.28981 Y151.74748 Z35.80000 E0.17304 F2400.00000
G1 X108.33909 Y151.71358 Z35.80000 E0.06438 F2400.00000
G1 X128.63994 Y131.41272 Z35.80000 E0.94742 F2400.00000
G1 X128.62296 Y132.39184 Z35.80000 E0.03232 F2400.00000
G1 X107.22508 Y110.99395 Z35.80000 E0.99862 F2400.00000
G1 X107.28501 Y107.54110 Z35.80000 E0.11396 F2400.00000
G1 X115.10443 Y99.72168 Z35.80000 E0.36492 F2400.00000
G1 X118.62722 Y99.78282 Z35.80000 E0.11627 F2400.00000
G1 X129.00837 Y110.16397 Z35.80000 E0.48448 F2400.00000
G1 X129.03895 Y108.40044 Z35.80000 E0.05821 F2400.00000
G1 X106.88555 Y130.55383 Z35.80000 E1.03388 F2400.00000
G1 X106.83925 Y133.22140 Z35.80000 E0.08804 F2400.00000
G1 X125.63197 Y152.01412 Z35.80000 E0.87704 F2400.00000
G1 X123.15707 Y151.97111 Z35.80000 E0.08168 F2400.00000
G1 X128.37393 Y146.75425 Z35.80000 E0.24347 F2400.00000
G1 X128.36602 Y147.21042 Z35.80000 E0.01506 F2400.00000
G1 X106.96786 Y125.81225 Z35.80000 E0.99863 F2400.00000
G1 X107.01871 Y122.88292 Z35.80000 E0.09668 F2400.00000
G1 X129.17195 Y100.72968 Z35.80000 E1.03387 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 490
G0 X129.58800 Y99.57700 Z36.20000 F20000.00000
G0 X130.61900 Y99.59400 Z36.20000 F20000.00000
G0 X130.61900 Y99.59400 Z36.00000 F20000.00000
G0 X130.61900 Y99.59400 Z35.80000 F20000.00000
; Layers: 491
G1 Z35.80000
; Move to next
G0 X130.61900 Y99.59400 Z35.80000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X130.61900 Y99.59400 Z35.80000 F20000.00000
G1 E0.80000 F1800.00000
G1 X150.16400 Y99.93300 Z35.80000 E0.64508 F2400.00000
G1 X149.24600 Y152.81900 Z35.80000 E1.74550 F2400.00000
G1 X129.70100 Y152.48000 Z35.80000 E0.64508 F2400.00000
G1 X130.61900 Y99.59400 Z35.80000 E1.74550 F2400.00000
G1 X147.33697 Y99.88401 Z35.80000 E-0.76000 F2400.00000
G1 X147.33697 Y99.88401 Z35.80000 E-0.04000 F2400.00000
G0 X133.32804 Y99.64099 Z35.80000 F20000.00000
G0 X150.04601 Y99.93100 Z35.80000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z36.10000 F20000.00000
G0 X149.30967 Y100.31424 F20000.00000
G0 Z35.80000 F20000.00000
G0 X149.30967 Y100.31424 Z35.80000 F20000.00000
G1 E0.80000 F2400.00000
G1 X149.75362 Y100.75819 Z35.80000 E0.02072 F2400.00000
G1 X144.74213 Y100.23502 Z35.80000 E0.16628 F2400.00000
G1 X130.76126 Y114.21589 Z35.80000 E0.65247 F2400.00000
G1 X130.67187 Y119.36523 Z35.80000 E0.16995 F2400.00000
G1 X149.11058 Y137.80394 Z35.80000 E0.86052 F2400.00000
G1 X149.05247 Y141.15122 Z35.80000 E0.11048 F2400.00000
G1 X137.97623 Y152.22747 Z35.80000 E0.51692 F2400.00000
G1 X140.97281 Y152.27944 Z35.80000 E0.09890 F2400.00000
G1 X130.28605 Y141.59268 Z35.80000 E0.49874 F2400.00000
G1 X130.15744 Y149.00183 Z35.80000 E0.24454 F2400.00000
G1 X133.30200 Y152.14639 Z35.80000 E0.14675 F2400.00000
G1 X130.56698 Y152.09896 Z35.80000 E0.09027 F2400.00000
G1 X149.18562 Y133.48031 Z35.80000 E0.86891 F2400.00000
G1 X149.23918 Y130.39479 Z35.80000 E0.10184 F2400.00000
G1 X130.80048 Y111.95609 Z35.80000 E0.86052 F2400.00000
G1 X130.89441 Y106.54498 Z35.80000 E0.17859 F2400.00000
G1 X137.33288 Y100.10651 Z35.80000 E0.30048 F2400.00000
G1 X141.63887 Y100.18119 Z35.80000 E0.14212 F2400.00000
G1 X149.62501 Y108.16734 Z35.80000 E0.37271 F2400.00000
G1 X149.58508 Y110.46758 Z35.80000 E0.07592 F2400.00000
G1 X130.49495 Y129.55771 Z35.80000 E0.89092 F2400.00000
G1 X130.36180 Y137.22862 Z35.80000 E0.25318 F2400.00000
G1 X149.45193 Y118.13849 Z35.80000 E0.89092 F2400.00000
G1 X149.49640 Y115.57649 Z35.80000 E0.08456 F2400.00000
G1 X133.96806 Y100.04815 Z35.80000 E0.72469 F2400.00000
G1 X130.92909 Y104.54694 Z35.80000 E0.17916 F2400.00000
G1 X149.36779 Y122.98564 Z35.80000 E0.86052 F2400.00000
G1 X149.31878 Y125.80940 Z35.80000 E0.09320 F2400.00000
G1 X130.22865 Y144.89953 Z35.80000 E0.89092 F2400.00000
G1 X130.41466 Y134.18353 Z35.80000 E0.35368 F2400.00000
G1 X148.64361 Y152.41249 Z35.80000 E0.85073 F2400.00000
G1 X145.38547 Y152.35598 Z35.80000 E0.10753 F2400.00000
G1 X148.91932 Y148.82213 Z35.80000 E0.16492 F2400.00000
G1 X148.98197 Y145.21309 Z35.80000 E0.11912 F2400.00000
G1 X130.54326 Y126.77438 Z35.80000 E0.86052 F2400.00000
G1 X130.62810 Y121.88680 Z35.80000 E0.16131 F2400.00000
G1 X149.71823 Y102.79667 Z35.80000 E0.89092 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 492
; --- LbL -> Helical Transition Wedge (extrude 0 -> 1) ---
G0 X150.04601 Y99.93100 Z35.90000 F20000.00000
G1 E0.80000 F1800.00000
G1 X149.12900 Y152.81700 Z35.92761 E1.11370 F2400.00000
G1 X129.29201 Y152.47301 Z35.93796 E0.45164 F2400.00000
G1 X129.08099 Y152.47000 Z35.93807 E0.00481 F2400.00000
G1 X106.23600 Y152.07300 Z35.95000 E0.56550 F2400.00000
G1 X107.15300 Y99.18700 Z35.97761 E1.55008 F2400.00000
G1 X113.36500 Y99.29500 Z35.98085 E0.18540 F2400.00000
G1 X129.99800 Y99.58400 Z35.98953 E0.52024 F2400.00000
G1 X130.20900 Y99.58700 Z35.98964 E0.00660 F2400.00000
G1 X150.04601 Y99.93100 Z36.00000 E0.65472 F2400.00000
G1 X149.92900 Y99.92900 Z36.00000 E0.00377 F2400.00000
; Layers: 493
G0 X149.92900 Y99.92900 Z36.00000 F2400.00000
G1 X149.01199 Y152.81500 Z36.05535 E1.11430 F2400.00000
G1 X106.35600 Y152.07600 Z36.10000 E1.05589 F2400.00000
G1 X107.27300 Y99.19000 Z36.15535 E1.55068 F2400.00000
G1 X113.39000 Y99.29600 Z36.16176 E0.18259 F2400.00000
G1 X149.92900 Y99.92900 Z36.20000 E1.20597 F2400.00000
G1 X149.81200 Y99.92700 Z36.20000 E0.00377 F2400.00000
; Layers: 494
G0 X149.81200 Y99.92700 Z36.20000 F2400.00000
G1 X148.89400 Y152.81300 Z36.25549 E1.74550 F2400.00000
G1 X106.47600 Y152.07800 Z36.30000 E1.40000 F2400.00000
G1 X107.39300 Y99.19200 Z36.35549 E1.74550 F2400.00000
G1 X113.41500 Y99.29600 Z36.36181 E0.19876 F2400.00000
G1 X149.81200 Y99.92700 Z36.40000 E1.20128 F2400.00000
G1 X149.69400 Y99.92500 Z36.40000 E0.00380 F2400.00000
; Layers: 495
G0 X149.69400 Y99.92500 Z36.40000 F2400.00000
G1 X148.77699 Y152.81100 Z36.45563 E1.74550 F2400.00000
G1 X106.59600 Y152.08000 Z36.50000 E1.39218 F2400.00000
G1 X107.51300 Y99.19400 Z36.55563 E1.74550 F2400.00000
G1 X113.44000 Y99.29700 Z36.56186 E0.19562 F2400.00000
G1 X149.69400 Y99.92500 Z36.60000 E1.19656 F2400.00000
G1 X149.57700 Y99.92300 Z36.60000 E0.00377 F2400.00000
; Layers: 496
G0 X149.57700 Y99.92300 Z36.60000 F2400.00000
G1 X148.66000 Y152.80901 Z36.65577 E1.74550 F2400.00000
G1 X106.71500 Y152.08200 Z36.70000 E1.38439 F2400.00000
G1 X107.63300 Y99.19600 Z36.75577 E1.74550 F2400.00000
G1 X113.46500 Y99.29700 Z36.76192 E0.19248 F2400.00000
G1 X149.57700 Y99.92300 Z36.80000 E1.19188 F2400.00000
G1 X149.46001 Y99.92100 Z36.80000 E0.00377 F2400.00000
; Layers: 497
G0 X149.46001 Y99.92100 Z36.80000 F2400.00000
G1 X148.54201 Y152.80701 Z36.85591 E1.74550 F2400.00000
G1 X106.83500 Y152.08400 Z36.90000 E1.37654 F2400.00000
G1 X107.75200 Y99.19800 Z36.95591 E1.74550 F2400.00000
G1 X113.49100 Y99.29700 Z36.96198 E0.18942 F2400.00000
G1 X149.46001 Y99.92100 Z37.00000 E1.18716 F2400.00000
G1 X149.34200 Y99.91900 Z37.00000 E0.00380 F2400.00000
; Layers: 498
G0 X149.34200 Y99.91900 Z37.00000 F2400.00000
G1 X148.42500 Y152.80499 Z37.05605 E1.74550 F2400.00000
G1 X106.95500 Y152.08600 Z37.10000 E1.36872 F2400.00000
G1 X107.87200 Y99.20000 Z37.15605 E1.74550 F2400.00000
G1 X113.51600 Y99.29800 Z37.16203 E0.18628 F2400.00000
G1 X149.34200 Y99.91900 Z37.20000 E1.18244 F2400.00000
G1 X149.22501 Y99.91700 Z37.20000 E0.00377 F2400.00000
; Layers: 499
G0 X149.22501 Y99.91700 Z37.20000 F2400.00000
G1 X148.30800 Y152.80299 Z37.25619 E1.74550 F2400.00000
G1 X107.07500 Y152.08800 Z37.30000 E1.36089 F2400.00000
G1 X107.99200 Y99.20200 Z37.35619 E1.74550 F2400.00000
G1 X113.54100 Y99.29800 Z37.36209 E0.18314 F2400.00000
G1 X149.22501 Y99.91700 Z37.40000 E1.17775 F2400.00000
G1 X149.10800 Y99.91500 Z37.40000 E0.00377 F2400.00000
; Layers: 500
G0 X149.10800 Y99.91500 Z37.40000 F2400.00000
G1 X148.19000 Y152.80099 Z37.45633 E1.74550 F2400.00000
G1 X107.19500 Y152.09000 Z37.50000 E1.35304 F2400.00000
G1 X108.11200 Y99.20400 Z37.55633 E1.74550 F2400.00000
G1 X113.56600 Y99.29900 Z37.56214 E0.18001 F2400.00000
G1 X149.10800 Y99.91500 Z37.60000 E1.17306 F2400.00000
G1 X148.99001 Y99.91300 Z37.60000 E0.00380 F2400.00000
; Layers: 501
G0 X148.99001 Y99.91300 Z37.60000 F2400.00000
G1 X148.07300 Y152.79900 Z37.65647 E1.74550 F2400.00000
G1 X107.31400 Y152.09200 Z37.70000 E1.34525 F2400.00000
G1 X108.23200 Y99.20600 Z37.75648 E1.74550 F2400.00000
G1 X113.59100 Y99.29900 Z37.76220 E0.17687 F2400.00000
G1 X148.99001 Y99.91300 Z37.80000 E1.16834 F2400.00000
G1 X148.87300 Y99.91100 Z37.80000 E0.00377 F2400.00000
; Layers: 502
G0 X148.87300 Y99.91100 Z37.80000 F2400.00000
G1 X147.95599 Y152.79700 Z37.85662 E1.74550 F2400.00000
G1 X107.43400 Y152.09399 Z37.90000 E1.33743 F2400.00000
G1 X108.35200 Y99.20800 Z37.95662 E1.74550 F2400.00000
G1 X113.61600 Y99.30000 Z37.96225 E0.17374 F2400.00000
G1 X148.87300 Y99.91100 Z38.00000 E1.16366 F2400.00000
G1 X148.75600 Y99.90900 Z38.00000 E0.00377 F2400.00000
; Layers: 503
G0 X148.75600 Y99.90900 Z38.00000 F2400.00000
G1 X147.83800 Y152.79500 Z38.05676 E1.74550 F2400.00000
G1 X107.55400 Y152.09599 Z38.10000 E1.32957 F2400.00000
G1 X108.47100 Y99.21000 Z38.15676 E1.74550 F2400.00000
G1 X113.64200 Y99.30000 Z38.16231 E0.17067 F2400.00000
G1 X148.75600 Y99.90900 Z38.20000 E1.15894 F2400.00000
G1 X148.63800 Y99.90700 Z38.20000 E0.00380 F2400.00000
; Layers: 504
G0 X148.63800 Y99.90700 Z38.20000 F2400.00000
G1 X147.72099 Y152.79300 Z38.25691 E1.74550 F2400.00000
G1 X107.67400 Y152.09801 Z38.30000 E1.32175 F2400.00000
G1 X108.59100 Y99.21200 Z38.35691 E1.74550 F2400.00000
G1 X113.66700 Y99.30000 Z38.36237 E0.16753 F2400.00000
G1 X148.63800 Y99.90700 Z38.40000 E1.15422 F2400.00000
G1 X148.52100 Y99.90500 Z38.40000 E0.00377 F2400.00000
; Layers: 505
G0 X148.52100 Y99.90500 Z38.40000 F2400.00000
G1 X147.60400 Y152.79100 Z38.45705 E1.74550 F2400.00000
G1 X107.79400 Y152.10001 Z38.50000 E1.31393 F2400.00000
G1 X108.71100 Y99.21400 Z38.55705 E1.74550 F2400.00000
G1 X113.69200 Y99.30100 Z38.56243 E0.16440 F2400.00000
G1 X148.52100 Y99.90500 Z38.60000 E1.14953 F2400.00000
G1 X148.40401 Y99.90300 Z38.60000 E0.00377 F2400.00000
; Layers: 506
G0 X148.40401 Y99.90300 Z38.60000 F2400.00000
G1 X147.48599 Y152.78900 Z38.65720 E1.74550 F2400.00000
G1 X107.91400 Y152.10300 Z38.70000 E1.30607 F2400.00000
G1 X108.83100 Y99.21700 Z38.75720 E1.74550 F2400.00000
G1 X113.71700 Y99.30100 Z38.76248 E0.16126 F2400.00000
G1 X148.40401 Y99.90300 Z38.80000 E1.14484 F2400.00000
G1 X148.28600 Y99.90100 Z38.80000 E0.00380 F2400.00000
; Layers: 507
G0 X148.28600 Y99.90100 Z38.80000 F2400.00000
G1 X147.36900 Y152.78700 Z38.85735 E1.74550 F2400.00000
G1 X108.03300 Y152.10500 Z38.90000 E1.29828 F2400.00000
G1 X108.95100 Y99.21900 Z38.95735 E1.74550 F2400.00000
G1 X113.74200 Y99.30200 Z38.96254 E0.15813 F2400.00000
G1 X148.28600 Y99.90100 Z39.00000 E1.14012 F2400.00000
G1 X148.16901 Y99.89900 Z39.00000 E0.00377 F2400.00000
; Layers: 508
G0 X148.16901 Y99.89900 Z39.00000 F2400.00000
G1 X147.25200 Y152.78500 Z39.05749 E1.74550 F2400.00000
G1 X108.15300 Y152.10699 Z39.10000 E1.29046 F2400.00000
G1 X109.07000 Y99.22100 Z39.15749 E1.74550 F2400.00000
G1 X113.76700 Y99.30200 Z39.16260 E0.15502 F2400.00000
G1 X148.16901 Y99.89900 Z39.20000 E1.13544 F2400.00000
G1 X148.05200 Y99.89700 Z39.20000 E0.00377 F2400.00000
; Layers: 509
G0 X148.05200 Y99.89700 Z39.20000 F2400.00000
G1 X147.13400 Y152.78300 Z39.25764 E1.74550 F2400.00000
G1 X108.27300 Y152.10899 Z39.30000 E1.28261 F2400.00000
G1 X109.19000 Y99.22300 Z39.35764 E1.74550 F2400.00000
G1 X113.79300 Y99.30300 Z39.36266 E0.15192 F2400.00000
G1 X148.05200 Y99.89700 Z39.40000 E1.13072 F2400.00000
G1 X147.93401 Y99.89500 Z39.40000 E0.00380 F2400.00000
; Layers: 510
G0 X147.93401 Y99.89500 Z39.40000 F2400.00000
G1 X147.01700 Y152.78101 Z39.45779 E1.74550 F2400.00000
G1 X108.39300 Y152.11099 Z39.50000 E1.27478 F2400.00000
G1 X109.31000 Y99.22500 Z39.55779 E1.74550 F2400.00000
G1 X113.81800 Y99.30300 Z39.56272 E0.14879 F2400.00000
G1 X147.93401 Y99.89500 Z39.60000 E1.12600 F2400.00000
G1 X147.81700 Y99.89300 Z39.60000 E0.00377 F2400.00000
; Layers: 511
G0 X147.81700 Y99.89300 Z39.60000 F2400.00000
G1 X146.89999 Y152.77901 Z39.65794 E1.74550 F2400.00000
G1 X108.51300 Y152.11301 Z39.70000 E1.26696 F2400.00000
G1 X109.43000 Y99.22700 Z39.75794 E1.74550 F2400.00000
G1 X113.84300 Y99.30400 Z39.76278 E0.14565 F2400.00000
G1 X147.81700 Y99.89300 Z39.80000 E1.12131 F2400.00000
G1 X147.70000 Y99.89100 Z39.80000 E0.00377 F2400.00000
; Layers: 512
G0 X147.70000 Y99.89100 Z39.80000 F2400.00000
G1 X146.78200 Y152.77699 Z39.85809 E1.74550 F2400.00000
G1 X108.63200 Y152.11501 Z39.90000 E1.25914 F2400.00000
G1 X109.55000 Y99.22900 Z39.95809 E1.74550 F2400.00000
G1 X113.86800 Y99.30400 Z39.96284 E0.14252 F2400.00000
G1 X147.70000 Y99.89100 Z40.00000 E1.11662 F2400.00000
G1 X147.58200 Y99.88900 Z40.00000 E0.00380 F2400.00000
; Layers: 513
G0 X147.58200 Y99.88900 Z40.00000 F2400.00000
G1 X146.66499 Y152.77499 Z40.05825 E1.74550 F2400.00000
G1 X108.75200 Y152.11700 Z40.10000 E1.25132 F2400.00000
G1 X109.67000 Y99.23100 Z40.15825 E1.74550 F2400.00000
G1 X113.89300 Y99.30400 Z40.16290 E0.13938 F2400.00000
G1 X147.58200 Y99.88900 Z40.20000 E1.11191 F2400.00000
G1 X147.46500 Y99.88700 Z40.20000 E0.00377 F2400.00000
; Layers: 514
G0 X147.46500 Y99.88700 Z40.20000 F2400.00000
G1 X146.54800 Y152.77299 Z40.25840 E1.74550 F2400.00000
G1 X108.87200 Y152.11900 Z40.30000 E1.24350 F2400.00000
G1 X109.78900 Y99.23300 Z40.35840 E1.74550 F2400.00000
G1 X113.91800 Y99.30500 Z40.36296 E0.13628 F2400.00000
G1 X147.46500 Y99.88700 Z40.40000 E1.10722 F2400.00000
G1 X147.34801 Y99.88500 Z40.40000 E0.00377 F2400.00000
; Layers: 515
G0 X147.34801 Y99.88500 Z40.40000 F2400.00000
G1 X146.42999 Y152.77100 Z40.45855 E1.74550 F2400.00000
G1 X108.99200 Y152.12100 Z40.50000 E1.23564 F2400.00000
G1 X109.90900 Y99.23500 Z40.55855 E1.74550 F2400.00000
G1 X113.94400 Y99.30500 Z40.56302 E0.13318 F2400.00000
G1 X147.34801 Y99.88500 Z40.60000 E1.10250 F2400.00000
G1 X147.23000 Y99.88300 Z40.60000 E0.00380 F2400.00000
; Layers: 516
G0 X147.23000 Y99.88300 Z40.60000 F2400.00000
G1 X146.31300 Y152.76900 Z40.65870 E1.74550 F2400.00000
G1 X109.11200 Y152.12300 Z40.70000 E1.22782 F2400.00000
G1 X110.02900 Y99.23700 Z40.75870 E1.74550 F2400.00000
G1 X113.96900 Y99.30600 Z40.76308 E0.13004 F2400.00000
G1 X147.23000 Y99.88300 Z40.80000 E1.09778 F2400.00000
G1 X147.11301 Y99.88100 Z40.80000 E0.00377 F2400.00000
; Layers: 517
G0 X147.11301 Y99.88100 Z40.80000 F2400.00000
G1 X146.19600 Y152.76700 Z40.85886 E1.74550 F2400.00000
G1 X109.23200 Y152.12500 Z40.90000 E1.22000 F2400.00000
G1 X110.14900 Y99.23900 Z40.95886 E1.74550 F2400.00000
G1 X113.99400 Y99.30600 Z40.96314 E0.12690 F2400.00000
G1 X147.11301 Y99.88100 Z41.00000 E1.09309 F2400.00000
G1 X146.99600 Y99.87900 Z41.00000 E0.00377 F2400.00000
; Layers: 518
G0 X146.99600 Y99.87900 Z41.00000 F2400.00000
G1 X146.07800 Y152.76500 Z41.05902 E1.74550 F2400.00000
G1 X109.35100 Y152.12700 Z41.10000 E1.21217 F2400.00000
G1 X110.26900 Y99.24200 Z41.15902 E1.74547 F2400.00000
G1 X114.01900 Y99.30700 Z41.16320 E0.12377 F2400.00000
G1 X146.99600 Y99.87900 Z41.20000 E1.08841 F2400.00000
G1 X146.87801 Y99.87600 Z41.20000 E0.00380 F2400.00000
; Layers: 519
G0 X146.87801 Y99.87600 Z41.20000 F2400.00000
G1 X145.96100 Y152.76199 Z41.25917 E1.74550 F2400.00000
G1 X109.47100 Y152.13000 Z41.30000 E1.20435 F2400.00000
G1 X110.38800 Y99.24400 Z41.35917 E1.74550 F2400.00000
G1 X114.04400 Y99.30700 Z41.36326 E0.12067 F2400.00000
G1 X146.87801 Y99.87600 Z41.40000 E1.08369 F2400.00000
G1 X146.76100 Y99.87400 Z41.40000 E0.00377 F2400.00000
; Layers: 520
G0 X146.76100 Y99.87400 Z41.40000 F2400.00000
G1 X145.84399 Y152.75999 Z41.45933 E1.74550 F2400.00000
G1 X109.59100 Y152.13200 Z41.50000 E1.19653 F2400.00000
G1 X110.50800 Y99.24600 Z41.55933 E1.74550 F2400.00000
G1 X114.06900 Y99.30700 Z41.56332 E0.11753 F2400.00000
G1 X146.76100 Y99.87400 Z41.60000 E1.07900 F2400.00000
G1 X146.64400 Y99.87200 Z41.60000 E0.00377 F2400.00000
; Layers: 521
G0 X146.64400 Y99.87200 Z41.60000 F2400.00000
G1 X145.72600 Y152.75800 Z41.65949 E1.74550 F2400.00000
G1 X109.71100 Y152.13400 Z41.70000 E1.18867 F2400.00000
G1 X110.62800 Y99.24800 Z41.75949 E1.74550 F2400.00000
G1 X114.09500 Y99.30800 Z41.76339 E0.11443 F2400.00000
G1 X146.64400 Y99.87200 Z41.80000 E1.07428 F2400.00000
G1 X146.52600 Y99.87000 Z41.80000 E0.00380 F2400.00000
; Layers: 522
G0 X146.52600 Y99.87000 Z41.80000 F2400.00000
G1 X145.60899 Y152.75600 Z41.85965 E1.74550 F2400.00000
G1 X109.83100 Y152.13600 Z41.90000 E1.18085 F2400.00000
G1 X110.74800 Y99.25000 Z41.95965 E1.74550 F2400.00000
G1 X114.12000 Y99.30800 Z41.96345 E0.11129 F2400.00000
G1 X146.52600 Y99.87000 Z42.00000 E1.06956 F2400.00000
G1 X146.40900 Y99.86800 Z42.00000 E0.00377 F2400.00000
; Layers: 523
G0 X146.40900 Y99.86800 Z42.00000 F2400.00000
G1 X145.49200 Y152.75400 Z42.05981 E1.74550 F2400.00000
G1 X109.95000 Y152.13800 Z42.10000 E1.17306 F2400.00000
G1 X110.86800 Y99.25200 Z42.15981 E1.74550 F2400.00000
G1 X114.14500 Y99.30900 Z42.16351 E0.10816 F2400.00000
G1 X146.40900 Y99.86800 Z42.20000 E1.06487 F2400.00000
G1 X146.29201 Y99.86600 Z42.20000 E0.00377 F2400.00000
; Layers: 524
G0 X146.29201 Y99.86600 Z42.20000 F2400.00000
G1 X145.37399 Y152.75200 Z42.25997 E1.74550 F2400.00000
G1 X110.07000 Y152.14000 Z42.30000 E1.16521 F2400.00000
G1 X110.98800 Y99.25400 Z42.35997 E1.74550 F2400.00000
G1 X114.17000 Y99.30900 Z42.36358 E0.10502 F2400.00000
G1 X146.29201 Y99.86600 Z42.40000 E1.06019 F2400.00000
G1 X146.17400 Y99.86400 Z42.40000 E0.00380 F2400.00000
; Layers: 525
G0 X146.17400 Y99.86400 Z42.40000 F2400.00000
G1 X145.25700 Y152.75000 Z42.46013 E1.74550 F2400.00000
G1 X110.19000 Y152.14200 Z42.50000 E1.15739 F2400.00000
G1 X111.10700 Y99.25600 Z42.56013 E1.74550 F2400.00000
G1 X114.19500 Y99.31000 Z42.56364 E0.10192 F2400.00000
G1 X146.17400 Y99.86400 Z42.60000 E1.05547 F2400.00000
G1 X146.05701 Y99.86200 Z42.60000 E0.00377 F2400.00000
; Layers: 526
G0 X146.05701 Y99.86200 Z42.60000 F2400.00000
G1 X145.14000 Y152.74800 Z42.66029 E1.74550 F2400.00000
G1 X110.31000 Y152.14400 Z42.70000 E1.14956 F2400.00000
G1 X111.22700 Y99.25800 Z42.76029 E1.74550 F2400.00000
G1 X114.22000 Y99.31000 Z42.76370 E0.09878 F2400.00000
G1 X146.05701 Y99.86200 Z42.80000 E1.05078 F2400.00000
G1 X145.94000 Y99.86000 Z42.80000 E0.00377 F2400.00000
; Layers: 527
G0 X145.94000 Y99.86000 Z42.80000 F2400.00000
G1 X145.02200 Y152.74600 Z42.86046 E1.74550 F2400.00000
G1 X110.43000 Y152.14600 Z42.90000 E1.14171 F2400.00000
G1 X111.34700 Y99.26000 Z42.96046 E1.74550 F2400.00000
G1 X114.24600 Y99.31000 Z42.96377 E0.09568 F2400.00000
G1 X145.94000 Y99.86000 Z43.00000 E1.04606 F2400.00000
G1 X145.82201 Y99.85800 Z43.00000 E0.00380 F2400.00000
; Layers: 528
G0 X145.82201 Y99.85800 Z43.00000 F2400.00000
G1 X144.90500 Y152.74400 Z43.06062 E1.74550 F2400.00000
G1 X110.55000 Y152.14799 Z43.10000 E1.13389 F2400.00000
G1 X111.46700 Y99.26200 Z43.16062 E1.74550 F2400.00000
G1 X114.27100 Y99.31100 Z43.16384 E0.09255 F2400.00000
G1 X145.82201 Y99.85800 Z43.20000 E1.04134 F2400.00000
G1 X145.70500 Y99.85600 Z43.20000 E0.00377 F2400.00000
; Layers: 529
G0 X145.70500 Y99.85600 Z43.20000 F2400.00000
G1 X144.78799 Y152.74200 Z43.26079 E1.74550 F2400.00000
G1 X110.66900 Y152.14999 Z43.30000 E1.12610 F2400.00000
G1 X111.58700 Y99.26400 Z43.36079 E1.74550 F2400.00000
G1 X114.29600 Y99.31100 Z43.36390 E0.08941 F2400.00000
G1 X145.70500 Y99.85600 Z43.40000 E1.03665 F2400.00000
G1 X145.58800 Y99.85400 Z43.40000 E0.00377 F2400.00000
; Layers: 530
G0 X145.58800 Y99.85400 Z43.40000 F2400.00000
G1 X144.67000 Y152.74001 Z43.46095 E1.74550 F2400.00000
G1 X110.78900 Y152.15199 Z43.50000 E1.11824 F2400.00000
G1 X111.70600 Y99.26600 Z43.56095 E1.74550 F2400.00000
G1 X114.32100 Y99.31200 Z43.56396 E0.08631 F2400.00000
G1 X145.58800 Y99.85400 Z43.60000 E1.03197 F2400.00000
G1 X145.47000 Y99.85200 Z43.60000 E0.00380 F2400.00000
; Layers: 531
G0 X145.47000 Y99.85200 Z43.60000 F2400.00000
G1 X144.55299 Y152.73801 Z43.66112 E1.74550 F2400.00000
G1 X110.90900 Y152.15500 Z43.70000 E1.11042 F2400.00000
G1 X111.82600 Y99.26900 Z43.76112 E1.74550 F2400.00000
G1 X114.34600 Y99.31200 Z43.76403 E0.08317 F2400.00000
G1 X145.47000 Y99.85200 Z43.80000 E1.02725 F2400.00000
G1 X145.35300 Y99.85000 Z43.80000 E0.00377 F2400.00000
; Layers: 532
G0 X145.35300 Y99.85000 Z43.80000 F2400.00000
G1 X144.43600 Y152.73599 Z43.86129 E1.74550 F2400.00000
G1 X111.02900 Y152.15700 Z43.90000 E1.10260 F2400.00000
G1 X111.94600 Y99.27100 Z43.96129 E1.74550 F2400.00000
G1 X114.37100 Y99.31300 Z43.96410 E0.08004 F2400.00000
G1 X145.35300 Y99.85000 Z44.00000 E1.02256 F2400.00000
G1 X145.23599 Y99.84800 Z44.00000 E0.00377 F2400.00000
; Layers: 533
G0 X145.23599 Y99.84800 Z44.00000 F2400.00000
G1 X144.31799 Y152.73399 Z44.06146 E1.74550 F2400.00000
G1 X111.14900 Y152.15900 Z44.10000 E1.09474 F2400.00000
G1 X112.06600 Y99.27300 Z44.16146 E1.74550 F2400.00000
G1 X114.39700 Y99.31300 Z44.16416 E0.07693 F2400.00000
G1 X145.23599 Y99.84800 Z44.20000 E1.01784 F2400.00000
G1 X145.11800 Y99.84600 Z44.20000 E0.00380 F2400.00000
; Layers: 534
G0 X145.11800 Y99.84600 Z44.20000 F2400.00000
G1 X144.20100 Y152.73199 Z44.26163 E1.74550 F2400.00000
G1 X111.26800 Y152.16100 Z44.30000 E1.08695 F2400.00000
G1 X112.18600 Y99.27500 Z44.36163 E1.74550 F2400.00000
G1 X114.42200 Y99.31400 Z44.36423 E0.07380 F2400.00000
G1 X145.11800 Y99.84600 Z44.40000 E1.01312 F2400.00000
G1 X145.00101 Y99.84400 Z44.40000 E0.00377 F2400.00000
; Layers: 535
G0 X145.00101 Y99.84400 Z44.40000 F2400.00000
G1 X144.08400 Y152.73000 Z44.46179 E1.74550 F2400.00000
G1 X111.38800 Y152.16299 Z44.50000 E1.07913 F2400.00000
G1 X112.30600 Y99.27700 Z44.56180 E1.74550 F2400.00000
G1 X114.44700 Y99.31400 Z44.56430 E0.07066 F2400.00000
G1 X145.00101 Y99.84400 Z44.60000 E1.00843 F2400.00000
G1 X144.88400 Y99.84200 Z44.60000 E0.00377 F2400.00000
; Layers: 536
G0 X144.88400 Y99.84200 Z44.60000 F2400.00000
G1 X143.96600 Y152.72800 Z44.66197 E1.74550 F2400.00000
G1 X111.50800 Y152.16499 Z44.70000 E1.07128 F2400.00000
G1 X112.42500 Y99.27900 Z44.76197 E1.74550 F2400.00000
G1 X114.47200 Y99.31400 Z44.76436 E0.06756 F2400.00000
G1 X144.88400 Y99.84200 Z44.80000 E1.00375 F2400.00000
G1 X144.76601 Y99.84000 Z44.80000 E0.00380 F2400.00000
; Layers: 537
G0 X144.76601 Y99.84000 Z44.80000 F2400.00000
G1 X143.84900 Y152.72600 Z44.86214 E1.74550 F2400.00000
G1 X111.62800 Y152.16701 Z44.90000 E1.06345 F2400.00000
G1 X112.54500 Y99.28100 Z44.96214 E1.74550 F2400.00000
G1 X114.49700 Y99.31500 Z44.96443 E0.06443 F2400.00000
G1 X144.76601 Y99.84000 Z45.00000 E0.99903 F2400.00000
G1 X144.64900 Y99.83800 Z45.00000 E0.00377 F2400.00000
; Layers: 538
G0 X144.64900 Y99.83800 Z45.00000 F2400.00000
G1 X143.73199 Y152.72400 Z45.06231 E1.74550 F2400.00000
G1 X111.74800 Y152.16901 Z45.10000 E1.05563 F2400.00000
G1 X112.66500 Y99.28300 Z45.16231 E1.74550 F2400.00000
G1 X114.52200 Y99.31500 Z45.16450 E0.06129 F2400.00000
G1 X144.64900 Y99.83800 Z45.20000 E0.99434 F2400.00000
G1 X144.53200 Y99.83600 Z45.20000 E0.00377 F2400.00000
; Layers: 539
G0 X144.53200 Y99.83600 Z45.20000 F2400.00000
G1 X143.61400 Y152.72200 Z45.26249 E1.74550 F2400.00000
G1 X111.86800 Y152.17101 Z45.30000 E1.04778 F2400.00000
G1 X112.78500 Y99.28500 Z45.36249 E1.74550 F2400.00000
G1 X114.54800 Y99.31600 Z45.36457 E0.05819 F2400.00000
G1 X144.53200 Y99.83600 Z45.40000 E0.98962 F2400.00000
G1 X144.41400 Y99.83400 Z45.40000 E0.00380 F2400.00000
; Layers: 540
G0 X144.41400 Y99.83400 Z45.40000 F2400.00000
G1 X143.49699 Y152.72000 Z45.46266 E1.74550 F2400.00000
G1 X111.98700 Y152.17300 Z45.50000 E1.03999 F2400.00000
G1 X112.90500 Y99.28700 Z45.56266 E1.74550 F2400.00000
G1 X114.57300 Y99.31600 Z45.56464 E0.05505 F2400.00000
G1 X144.41400 Y99.83400 Z45.60000 E0.98490 F2400.00000
G1 X144.29700 Y99.83200 Z45.60000 E0.00377 F2400.00000
; Layers: 541
G0 X144.29700 Y99.83200 Z45.60000 F2400.00000
G1 X143.38000 Y152.71800 Z45.66284 E1.74550 F2400.00000
G1 X112.10700 Y152.17500 Z45.70000 E1.03217 F2400.00000
G1 X113.02400 Y99.28900 Z45.76284 E1.74550 F2400.00000
G1 X114.59800 Y99.31700 Z45.76471 E0.05195 F2400.00000
G1 X144.29700 Y99.83200 Z45.80000 E0.98021 F2400.00000
G1 X144.17999 Y99.83000 Z45.80000 E0.00377 F2400.00000
; Layers: 542
G0 X144.17999 Y99.83000 Z45.80000 F2400.00000
G1 X143.26199 Y152.71600 Z45.86302 E1.74550 F2400.00000
G1 X112.22700 Y152.17700 Z45.90000 E1.02431 F2400.00000
G1 X113.14400 Y99.29100 Z45.96302 E1.74550 F2400.00000
G1 X114.62300 Y99.31700 Z45.96478 E0.04881 F2400.00000
G1 X144.17999 Y99.83000 Z46.00000 E0.97553 F2400.00000
G1 X144.06200 Y99.82800 Z46.00000 E0.00380 F2400.00000
; Layers: 543
G0 X144.06200 Y99.82800 Z46.00000 F2400.00000
G1 X143.14500 Y152.71400 Z46.06320 E1.74550 F2400.00000
G1 X112.34700 Y152.17900 Z46.10000 E1.01649 F2400.00000
G1 X113.26400 Y99.29300 Z46.16320 E1.74550 F2400.00000
G1 X114.64800 Y99.31700 Z46.16485 E0.04568 F2400.00000
G1 X144.06200 Y99.82800 Z46.20000 E0.97081 F2400.00000
G1 X143.94501 Y99.82600 Z46.20000 E0.00377 F2400.00000
; Layers: 544
G0 X143.94501 Y99.82600 Z46.20000 F2400.00000
G1 X143.02800 Y152.71201 Z46.26338 E1.74550 F2400.00000
G1 X112.46700 Y152.18201 Z46.30000 E1.00867 F2400.00000
G1 X113.38400 Y99.29600 Z46.36338 E1.74550 F2400.00000
G1 X114.67300 Y99.31800 Z46.36492 E0.04254 F2400.00000
G1 X143.94501 Y99.82600 Z46.40000 E0.96612 F2400.00000
G1 X143.82700 Y99.82400 Z46.40000 E0.00380 F2400.00000
; Layers: 545
G0 X143.82700 Y99.82400 Z46.40000 F2400.00000
G1 X142.91000 Y152.71001 Z46.46356 E1.74550 F2400.00000
G1 X112.58600 Y152.18401 Z46.50000 E1.00084 F2400.00000
G1 X113.50400 Y99.29800 Z46.56356 E1.74550 F2400.00000
G1 X114.69900 Y99.31800 Z46.56499 E0.03944 F2400.00000
G1 X143.82700 Y99.82400 Z46.60000 E0.96137 F2400.00000
G1 X143.71001 Y99.82200 Z46.60000 E0.00377 F2400.00000
; Layers: 546
G0 X143.71001 Y99.82200 Z46.60000 F2400.00000
G1 X142.79300 Y152.70799 Z46.66374 E1.74550 F2400.00000
G1 X112.70600 Y152.18600 Z46.70000 E0.99302 F2400.00000
G1 X113.62400 Y99.30000 Z46.76374 E1.74550 F2400.00000
G1 X114.72400 Y99.31900 Z46.76506 E0.03631 F2400.00000
G1 X143.71001 Y99.82200 Z46.80000 E0.95668 F2400.00000
G1 X143.59300 Y99.81900 Z46.80000 E0.00377 F2400.00000
; Layers: 547
G0 X143.59300 Y99.81900 Z46.80000 F2400.00000
G1 X142.67599 Y152.70500 Z46.86392 E1.74550 F2400.00000
G1 X112.82600 Y152.18800 Z46.90000 E0.98520 F2400.00000
G1 X113.74300 Y99.30200 Z46.96392 E1.74550 F2400.00000
G1 X114.74900 Y99.31900 Z46.96514 E0.03320 F2400.00000
G1 X143.59300 Y99.81900 Z47.00000 E0.95200 F2400.00000
G1 X143.47501 Y99.81700 Z47.00000 E0.00380 F2400.00000
; Layers: 548
G0 X143.47501 Y99.81700 Z47.00000 F2400.00000
G1 X142.55800 Y152.70300 Z47.06411 E1.74550 F2400.00000
G1 X112.94600 Y152.19000 Z47.10000 E0.97734 F2400.00000
G1 X113.86300 Y99.30400 Z47.16411 E1.74550 F2400.00000
G1 X114.77400 Y99.32000 Z47.16521 E0.03007 F2400.00000
G1 X143.47501 Y99.81700 Z47.20000 E0.94728 F2400.00000
G1 X143.35800 Y99.81500 Z47.20000 E0.00377 F2400.00000
; Layers: 549
G0 X143.35800 Y99.81500 Z47.20000 F2400.00000
G1 X142.44099 Y152.70100 Z47.26429 E1.74550 F2400.00000
G1 X113.06600 Y152.19200 Z47.30000 E0.96952 F2400.00000
G1 X113.98300 Y99.30600 Z47.36429 E1.74550 F2400.00000
G1 X114.79900 Y99.32000 Z47.36528 E0.02693 F2400.00000
G1 X143.35800 Y99.81500 Z47.40000 E0.94259 F2400.00000
G1 X143.24100 Y99.81300 Z47.40000 E0.00377 F2400.00000
; Layers: 550
G0 X143.24100 Y99.81300 Z47.40000 F2400.00000
G1 X142.32401 Y152.69901 Z47.46447 E1.74550 F2400.00000
G1 X113.18600 Y152.19400 Z47.50000 E0.96170 F2400.00000
G1 X114.10300 Y99.30800 Z47.56447 E1.74550 F2400.00000
G1 X114.82400 Y99.32100 Z47.56535 E0.02380 F2400.00000
G1 X143.24100 Y99.81300 Z47.60000 E0.93790 F2400.00000
G1 X143.12300 Y99.81100 Z47.60000 E0.00380 F2400.00000
; Layers: 551
G0 X143.12300 Y99.81100 Z47.60000 F2400.00000
G1 X142.20599 Y152.69701 Z47.66466 E1.74550 F2400.00000
G1 X113.30500 Y152.19600 Z47.70000 E0.95388 F2400.00000
G1 X114.22300 Y99.31000 Z47.76466 E1.74550 F2400.00000
G1 X114.85000 Y99.32100 Z47.76543 E0.02069 F2400.00000
G1 X143.12300 Y99.81100 Z47.80000 E0.93315 F2400.00000
G1 X143.00600 Y99.80900 Z47.80000 E0.00377 F2400.00000
; Layers: 552
G0 X143.00600 Y99.80900 Z47.80000 F2400.00000
G1 X142.08900 Y152.69501 Z47.86485 E1.74550 F2400.00000
G1 X113.42500 Y152.19800 Z47.90000 E0.94605 F2400.00000
G1 X114.34200 Y99.31200 Z47.96485 E1.74550 F2400.00000
G1 X114.87500 Y99.32100 Z47.96550 E0.01759 F2400.00000
G1 X143.00600 Y99.80900 Z48.00000 E0.92846 F2400.00000
G1 X142.88901 Y99.80700 Z48.00000 E0.00377 F2400.00000
; Layers: 553
G0 X142.88901 Y99.80700 Z48.00000 F2400.00000
G1 X141.97200 Y152.69299 Z48.06504 E1.74550 F2400.00000
G1 X113.54500 Y152.20000 Z48.10000 E0.93823 F2400.00000
G1 X114.46200 Y99.31400 Z48.16504 E1.74550 F2400.00000
G1 X114.90000 Y99.32200 Z48.16558 E0.01446 F2400.00000
G1 X142.88901 Y99.80700 Z48.20000 E0.92378 F2400.00000
G1 X142.77100 Y99.80500 Z48.20000 E0.00380 F2400.00000
; Layers: 554
G0 X142.77100 Y99.80500 Z48.20000 F2400.00000
G1 X141.85400 Y152.69099 Z48.26523 E1.74550 F2400.00000
G1 X113.66500 Y152.20200 Z48.30000 E0.93038 F2400.00000
G1 X114.58200 Y99.31600 Z48.36523 E1.74550 F2400.00000
G1 X114.92500 Y99.32200 Z48.36566 E0.01132 F2400.00000
G1 X142.77100 Y99.80500 Z48.40000 E0.91906 F2400.00000
G1 X142.65401 Y99.80300 Z48.40000 E0.00377 F2400.00000
; Layers: 555
G0 X142.65401 Y99.80300 Z48.40000 F2400.00000
G1 X141.73700 Y152.68900 Z48.46542 E1.74550 F2400.00000
G1 X113.78500 Y152.20399 Z48.50000 E0.92256 F2400.00000
G1 X114.70200 Y99.31800 Z48.56542 E1.74550 F2400.00000
G1 X114.95000 Y99.32300 Z48.56573 E0.00819 F2400.00000
G1 X142.65401 Y99.80300 Z48.60000 E0.91437 F2400.00000
G1 X142.53700 Y99.80100 Z48.60000 E0.00377 F2400.00000
; Layers: 556
G0 X142.53700 Y99.80100 Z48.60000 F2400.00000
G1 X141.61900 Y152.68700 Z48.66561 E1.74550 F2400.00000
G1 X113.90400 Y152.20599 Z48.70000 E0.91473 F2400.00000
G1 X114.82200 Y99.32000 Z48.76561 E1.74550 F2400.00000
G1 X114.97500 Y99.32300 Z48.76580 E0.00505 F2400.00000
G1 X142.53700 Y99.80100 Z48.80000 E0.90968 F2400.00000
G1 X142.41901 Y99.79900 Z48.80000 E0.00380 F2400.00000
; Layers: 557
G0 X142.41901 Y99.79900 Z48.80000 F2400.00000
G1 X141.50200 Y152.68500 Z48.86581 E1.74550 F2400.00000
G1 X114.02400 Y152.20900 Z48.90000 E0.90691 F2400.00000
G1 X114.94200 Y99.32300 Z48.96581 E1.74550 F2400.00000
G1 X115.00000 Y99.32400 Z48.96588 E0.00191 F2400.00000
G1 X142.41901 Y99.79900 Z49.00000 E0.90496 F2400.00000
G1 X142.30200 Y99.79700 Z49.00000 E0.00377 F2400.00000
; Layers: 558
G0 X142.30200 Y99.79700 Z49.00000 F2400.00000
G1 X141.38499 Y152.68300 Z49.06600 E1.74550 F2400.00000
G1 X114.14400 Y152.21100 Z49.10000 E0.89909 F2400.00000
G1 X115.06100 Y99.32500 Z49.16600 E1.74550 F2400.00000
G1 X142.30200 Y99.79700 Z49.20000 E0.89909 F2400.00000
G1 X142.33400 Y99.79800 Z49.20000 E0.00105 F2400.00000
; Layers: 559
G0 X142.33400 Y99.79800 Z49.20000 F2400.00000
G1 X141.41600 Y152.68401 Z49.26608 E1.74550 F2400.00000
G1 X114.26400 Y152.21300 Z49.30000 E0.89615 F2400.00000
G1 X115.18100 Y99.32700 Z49.36608 E1.74550 F2400.00000
G1 X142.33400 Y99.79800 Z49.40000 E0.89618 F2400.00000
G1 X142.45200 Y99.80000 Z49.40000 E0.00380 F2400.00000
; Layers: 560
G0 X142.45200 Y99.80000 Z49.40000 F2400.00000
G1 X141.53400 Y152.68600 Z49.46604 E1.74550 F2400.00000
G1 X114.34500 Y152.21400 Z49.50000 E0.89737 F2400.00000
G1 X115.26300 Y99.32800 Z49.56604 E1.74550 F2400.00000
G1 X142.45200 Y99.80000 Z49.60000 E0.89737 F2400.00000
G1 X142.57001 Y99.80200 Z49.60000 E0.00380 F2400.00000
; Layers: 561
G0 X142.57001 Y99.80200 Z49.60000 F2400.00000
G1 X141.65199 Y152.68800 Z49.66585 E1.74550 F2400.00000
G1 X114.22300 Y152.21201 Z49.70000 E0.90529 F2400.00000
G1 X115.14000 Y99.32600 Z49.76585 E1.74550 F2400.00000
G1 X115.26900 Y99.32800 Z49.76601 E0.00426 F2400.00000
G1 X142.57001 Y99.80200 Z49.80000 E0.90107 F2400.00000
G1 X142.68800 Y99.80400 Z49.80000 E0.00380 F2400.00000
; Layers: 562
G0 X142.68800 Y99.80400 Z49.80000 F2400.00000
G1 X141.77100 Y152.69000 Z49.86565 E1.74550 F2400.00000
G1 X114.10100 Y152.21001 Z49.90000 E0.91325 F2400.00000
G1 X115.01800 Y99.32400 Z49.96565 E1.74550 F2400.00000
G1 X115.43900 Y99.33100 Z49.96617 E0.01390 F2400.00000
G1 X142.68800 Y99.80400 Z50.00000 E0.89935 F2400.00000
G1 X142.80600 Y99.80600 Z50.00000 E0.00380 F2400.00000
; Layers: 563
G0 X142.80600 Y99.80600 Z50.00000 F2400.00000
G1 X141.88901 Y152.69200 Z50.06546 E1.74550 F2400.00000
G1 X113.97900 Y152.20799 Z50.10000 E0.92117 F2400.00000
G1 X114.89600 Y99.32200 Z50.16546 E1.74550 F2400.00000
G1 X115.61000 Y99.33400 Z50.16634 E0.02357 F2400.00000
G1 X142.80600 Y99.80600 Z50.20000 E0.89760 F2400.00000
G1 X142.92400 Y99.80800 Z50.20000 E0.00380 F2400.00000
; Layers: 564
G0 X142.92400 Y99.80800 Z50.20000 F2400.00000
G1 X142.00700 Y152.69400 Z50.26526 E1.74550 F2400.00000
G1 X113.85700 Y152.20599 Z50.30000 E0.92909 F2400.00000
G1 X114.77400 Y99.32000 Z50.36526 E1.74550 F2400.00000
G1 X115.78000 Y99.33700 Z50.36651 E0.03320 F2400.00000
G1 X142.92400 Y99.80800 Z50.40000 E0.89589 F2400.00000
G1 X143.04201 Y99.81000 Z50.40000 E0.00380 F2400.00000
; Layers: 565
G0 X143.04201 Y99.81000 Z50.40000 F2400.00000
G1 X142.12500 Y152.69600 Z50.46507 E1.74550 F2400.00000
G1 X113.73500 Y152.20399 Z50.50000 E0.93701 F2400.00000
G1 X114.65200 Y99.31800 Z50.56507 E1.74550 F2400.00000
G1 X115.95000 Y99.34000 Z50.56667 E0.04284 F2400.00000
G1 X143.04201 Y99.81000 Z50.60000 E0.89417 F2400.00000
G1 X143.16000 Y99.81200 Z50.60000 E0.00380 F2400.00000
; Layers: 566
G0 X143.16000 Y99.81200 Z50.60000 F2400.00000
G1 X142.24300 Y152.69800 Z50.66488 E1.74550 F2400.00000
G1 X113.61300 Y152.20100 Z50.70000 E0.94493 F2400.00000
G1 X114.53000 Y99.31500 Z50.76488 E1.74550 F2400.00000
G1 X116.12000 Y99.34300 Z50.76683 E0.05248 F2400.00000
G1 X143.16000 Y99.81200 Z50.80000 E0.89245 F2400.00000
G1 X143.27800 Y99.81400 Z50.80000 E0.00380 F2400.00000
; Layers: 567
G0 X143.27800 Y99.81400 Z50.80000 F2400.00000
G1 X142.36099 Y152.70000 Z50.86469 E1.74550 F2400.00000
G1 X113.49000 Y152.19901 Z50.90000 E0.95289 F2400.00000
G1 X114.40800 Y99.31300 Z50.96469 E1.74550 F2400.00000
G1 X116.29100 Y99.34600 Z50.96699 E0.06215 F2400.00000
G1 X143.27800 Y99.81400 Z51.00000 E0.89071 F2400.00000
G1 X143.39600 Y99.81600 Z51.00000 E0.00380 F2400.00000
; Layers: 568
G0 X143.39600 Y99.81600 Z51.00000 F2400.00000
G1 X142.47900 Y152.70200 Z51.06450 E1.74550 F2400.00000
G1 X113.36800 Y152.19701 Z51.10000 E0.96081 F2400.00000
G1 X114.28600 Y99.31100 Z51.16450 E1.74550 F2400.00000
G1 X116.46100 Y99.34900 Z51.16715 E0.07179 F2400.00000
G1 X143.39600 Y99.81600 Z51.20000 E0.88899 F2400.00000
G1 X143.51401 Y99.81800 Z51.20000 E0.00380 F2400.00000
; Layers: 569
G0 X143.51401 Y99.81800 Z51.20000 F2400.00000
G1 X142.59700 Y152.70399 Z51.26431 E1.74550 F2400.00000
G1 X113.24600 Y152.19501 Z51.30000 E0.96873 F2400.00000
G1 X114.16300 Y99.30900 Z51.36431 E1.74550 F2400.00000
G1 X116.63100 Y99.35200 Z51.36731 E0.08146 F2400.00000
G1 X143.51401 Y99.81800 Z51.40000 E0.88727 F2400.00000
G1 X143.63300 Y99.82000 Z51.40000 E0.00383 F2400.00000
; Layers: 570
G0 X143.63300 Y99.82000 Z51.40000 F2400.00000
G1 X142.71500 Y152.70599 Z51.46412 E1.74550 F2400.00000
G1 X113.12400 Y152.19299 Z51.50000 E0.97665 F2400.00000
G1 X114.04100 Y99.30700 Z51.56412 E1.74550 F2400.00000
G1 X116.80100 Y99.35500 Z51.56747 E0.09109 F2400.00000
G1 X143.63300 Y99.82000 Z51.60000 E0.88559 F2400.00000
G1 X143.75101 Y99.82200 Z51.60000 E0.00380 F2400.00000
; Layers: 571
G0 X143.75101 Y99.82200 Z51.60000 F2400.00000
G1 X142.83299 Y152.70799 Z51.66393 E1.74550 F2400.00000
G1 X113.00200 Y152.19099 Z51.70000 E0.98457 F2400.00000
G1 X113.91900 Y99.30500 Z51.76393 E1.74550 F2400.00000
G1 X116.97200 Y99.35800 Z51.76763 E0.10076 F2400.00000
G1 X143.75101 Y99.82200 Z51.80000 E0.88384 F2400.00000
G1 X143.86900 Y99.82400 Z51.80000 E0.00380 F2400.00000
; Layers: 572
G0 X143.86900 Y99.82400 Z51.80000 F2400.00000
G1 X142.95100 Y152.71001 Z51.86375 E1.74550 F2400.00000
G1 X112.88000 Y152.18900 Z51.90000 E0.99249 F2400.00000
G1 X113.79700 Y99.30300 Z51.96375 E1.74550 F2400.00000
G1 X117.14200 Y99.36100 Z51.96778 E0.11040 F2400.00000
G1 X143.86900 Y99.82400 Z52.00000 E0.88212 F2400.00000
G1 X143.98700 Y99.82600 Z52.00000 E0.00380 F2400.00000
; Layers: 573
G0 X143.98700 Y99.82600 Z52.00000 F2400.00000
G1 X143.06900 Y152.71201 Z52.06357 E1.74550 F2400.00000
G1 X112.75800 Y152.18700 Z52.10000 E1.00041 F2400.00000
G1 X113.67500 Y99.30100 Z52.16357 E1.74550 F2400.00000
G1 X117.31200 Y99.36400 Z52.16794 E0.12004 F2400.00000
G1 X143.98700 Y99.82600 Z52.20000 E0.88041 F2400.00000
G1 X144.10500 Y99.82800 Z52.20000 E0.00380 F2400.00000
; Layers: 574
G0 X144.10500 Y99.82800 Z52.20000 F2400.00000
G1 X143.18800 Y152.71400 Z52.26339 E1.74550 F2400.00000
G1 X112.63600 Y152.18401 Z52.30000 E1.00837 F2400.00000
G1 X113.55300 Y99.29800 Z52.36339 E1.74550 F2400.00000
G1 X117.48200 Y99.36700 Z52.36809 E0.12968 F2400.00000
G1 X144.10500 Y99.82800 Z52.40000 E0.87869 F2400.00000
G1 X144.22301 Y99.83000 Z52.40000 E0.00380 F2400.00000
; Layers: 575
G0 X144.22301 Y99.83000 Z52.40000 F2400.00000
G1 X143.30600 Y152.71600 Z52.46320 E1.74550 F2400.00000
G1 X112.51300 Y152.18201 Z52.50000 E1.01632 F2400.00000
G1 X113.43100 Y99.29600 Z52.56320 E1.74550 F2400.00000
G1 X117.65200 Y99.37000 Z52.56824 E0.13931 F2400.00000
G1 X144.22301 Y99.83000 Z52.60000 E0.87698 F2400.00000
G1 X144.34100 Y99.83200 Z52.60000 E0.00380 F2400.00000
; Layers: 576
G0 X144.34100 Y99.83200 Z52.60000 F2400.00000
G1 X143.42400 Y152.71800 Z52.66302 E1.74550 F2400.00000
G1 X112.39100 Y152.17999 Z52.70000 E1.02424 F2400.00000
G1 X113.30900 Y99.29400 Z52.76302 E1.74550 F2400.00000
G1 X117.82300 Y99.37300 Z52.76840 E0.14898 F2400.00000
G1 X144.34100 Y99.83200 Z52.80000 E0.87523 F2400.00000
G1 X144.45900 Y99.83500 Z52.80000 E0.00380 F2400.00000
; Layers: 577
G0 X144.45900 Y99.83500 Z52.80000 F2400.00000
G1 X143.54201 Y152.72099 Z52.86284 E1.74550 F2400.00000
G1 X112.26900 Y152.17799 Z52.90000 E1.03217 F2400.00000
G1 X113.18600 Y99.29200 Z52.96284 E1.74550 F2400.00000
G1 X117.99300 Y99.37500 Z52.96855 E0.15865 F2400.00000
G1 X144.45900 Y99.83500 Z53.00000 E0.87351 F2400.00000
G1 X144.57700 Y99.83700 Z53.00000 E0.00380 F2400.00000
; Layers: 578
G0 X144.57700 Y99.83700 Z53.00000 F2400.00000
G1 X143.66000 Y152.72301 Z53.06266 E1.74550 F2400.00000
G1 X112.14700 Y152.17599 Z53.10000 E1.04009 F2400.00000
G1 X113.06400 Y99.29000 Z53.16266 E1.74550 F2400.00000
G1 X118.16300 Y99.37800 Z53.16870 E0.16829 F2400.00000
G1 X144.57700 Y99.83700 Z53.20000 E0.87179 F2400.00000
G1 X144.69501 Y99.83900 Z53.20000 E0.00380 F2400.00000
; Layers: 579
G0 X144.69501 Y99.83900 Z53.20000 F2400.00000
G1 X143.77800 Y152.72501 Z53.26249 E1.74550 F2400.00000
G1 X112.02500 Y152.17400 Z53.30000 E1.04801 F2400.00000
G1 X112.94200 Y99.28800 Z53.36249 E1.74550 F2400.00000
G1 X118.33300 Y99.38100 Z53.36886 E0.17793 F2400.00000
G1 X144.69501 Y99.83900 Z53.40000 E0.87008 F2400.00000
G1 X144.81300 Y99.84100 Z53.40000 E0.00380 F2400.00000
; Layers: 580
G0 X144.81300 Y99.84100 Z53.40000 F2400.00000
G1 X143.89600 Y152.72701 Z53.46231 E1.74550 F2400.00000
G1 X111.90300 Y152.17200 Z53.50000 E1.05593 F2400.00000
G1 X112.82000 Y99.28600 Z53.56231 E1.74550 F2400.00000
G1 X118.50400 Y99.38400 Z53.56900 E0.18760 F2400.00000
G1 X144.81300 Y99.84100 Z53.60000 E0.86833 F2400.00000
G1 X144.93100 Y99.84300 Z53.60000 E0.00380 F2400.00000
; Layers: 581
G0 X144.93100 Y99.84300 Z53.60000 F2400.00000
G1 X144.01401 Y152.72900 Z53.66213 E1.74550 F2400.00000
G1 X111.78100 Y152.17000 Z53.70000 E1.06385 F2400.00000
G1 X112.69800 Y99.28400 Z53.76213 E1.74550 F2400.00000
G1 X118.67400 Y99.38700 Z53.76915 E0.19724 F2400.00000
G1 X144.93100 Y99.84300 Z53.80000 E0.86661 F2400.00000
G1 X145.05000 Y99.84500 Z53.80000 E0.00383 F2400.00000
; Layers: 582
G0 X145.05000 Y99.84500 Z53.80000 F2400.00000
G1 X144.13200 Y152.73100 Z53.86196 E1.74550 F2400.00000
G1 X111.65900 Y152.16800 Z53.90000 E1.07177 F2400.00000
G1 X112.57600 Y99.28200 Z53.96196 E1.74550 F2400.00000
G1 X118.84400 Y99.39000 Z53.96930 E0.20688 F2400.00000
G1 X145.05000 Y99.84500 Z54.00000 E0.86493 F2400.00000
G1 X145.16800 Y99.84700 Z54.00000 E0.00380 F2400.00000
; Layers: 583
G0 X145.16800 Y99.84700 Z54.00000 F2400.00000
G1 X144.25000 Y152.73300 Z54.06178 E1.74550 F2400.00000
G1 X111.53600 Y152.16499 Z54.10000 E1.07973 F2400.00000
G1 X112.45400 Y99.27900 Z54.16178 E1.74550 F2400.00000
G1 X119.01400 Y99.39300 Z54.16945 E0.21651 F2400.00000
G1 X145.16800 Y99.84700 Z54.20000 E0.86321 F2400.00000
G1 X145.28600 Y99.84900 Z54.20000 E0.00380 F2400.00000
; Layers: 584
G0 X145.28600 Y99.84900 Z54.20000 F2400.00000
G1 X144.36800 Y152.73500 Z54.26161 E1.74550 F2400.00000
G1 X111.41400 Y152.16299 Z54.30000 E1.08765 F2400.00000
G1 X112.33200 Y99.27700 Z54.36161 E1.74550 F2400.00000
G1 X119.18500 Y99.39600 Z54.36959 E0.22618 F2400.00000
G1 X145.28600 Y99.84900 Z54.40000 E0.86146 F2400.00000
G1 X145.40401 Y99.85100 Z54.40000 E0.00380 F2400.00000
; Layers: 585
G0 X145.40401 Y99.85100 Z54.40000 F2400.00000
G1 X144.48599 Y152.73700 Z54.46144 E1.74550 F2400.00000
G1 X111.29200 Y152.16100 Z54.50000 E1.09557 F2400.00000
G1 X112.20900 Y99.27500 Z54.56144 E1.74550 F2400.00000
G1 X119.35500 Y99.39900 Z54.56974 E0.23585 F2400.00000
G1 X145.40401 Y99.85100 Z54.60000 E0.85975 F2400.00000
G1 X145.52200 Y99.85300 Z54.60000 E0.00380 F2400.00000
; Layers: 586
G0 X145.52200 Y99.85300 Z54.60000 F2400.00000
G1 X144.60500 Y152.73900 Z54.66127 E1.74550 F2400.00000
G1 X111.17000 Y152.15900 Z54.70000 E1.10352 F2400.00000
G1 X112.08700 Y99.27300 Z54.76127 E1.74550 F2400.00000
G1 X119.52500 Y99.40200 Z54.76988 E0.24549 F2400.00000
G1 X145.52200 Y99.85300 Z54.80000 E0.85803 F2400.00000
G1 X145.64000 Y99.85500 Z54.80000 E0.00380 F2400.00000
; Layers: 587
G0 X145.64000 Y99.85500 Z54.80000 F2400.00000
G1 X144.72301 Y152.74100 Z54.86110 E1.74550 F2400.00000
G1 X111.04800 Y152.15700 Z54.90000 E1.11144 F2400.00000
G1 X111.96500 Y99.27100 Z54.96110 E1.74550 F2400.00000
G1 X119.69500 Y99.40500 Z54.97003 E0.25513 F2400.00000
G1 X145.64000 Y99.85500 Z55.00000 E0.85631 F2400.00000
G1 X145.75800 Y99.85700 Z55.00000 E0.00380 F2400.00000
; Layers: 588
G0 X145.75800 Y99.85700 Z55.00000 F2400.00000
G1 X144.84100 Y152.74300 Z55.06093 E1.74550 F2400.00000
G1 X110.92600 Y152.15500 Z55.10000 E1.11936 F2400.00000
G1 X111.84300 Y99.26900 Z55.16093 E1.74550 F2400.00000
G1 X119.86500 Y99.40800 Z55.17017 E0.26477 F2400.00000
G1 X145.75800 Y99.85700 Z55.20000 E0.85460 F2400.00000
G1 X145.87601 Y99.85900 Z55.20000 E0.00380 F2400.00000
; Layers: 589
G0 X145.87601 Y99.85900 Z55.20000 F2400.00000
G1 X144.95900 Y152.74500 Z55.26076 E1.74550 F2400.00000
G1 X110.80400 Y152.15300 Z55.30000 E1.12728 F2400.00000
G1 X111.72100 Y99.26700 Z55.36076 E1.74550 F2400.00000
G1 X120.03600 Y99.41100 Z55.37031 E0.27444 F2400.00000
G1 X145.87601 Y99.85900 Z55.40000 E0.85285 F2400.00000
G1 X145.99400 Y99.86100 Z55.40000 E0.00380 F2400.00000
; Layers: 590
G0 X145.99400 Y99.86100 Z55.40000 F2400.00000
G1 X145.07700 Y152.74699 Z55.46059 E1.74550 F2400.00000
G1 X110.68200 Y152.15100 Z55.50000 E1.13521 F2400.00000
G1 X111.59900 Y99.26500 Z55.56059 E1.74550 F2400.00000
G1 X120.20600 Y99.41400 Z55.57045 E0.28407 F2400.00000
G1 X145.99400 Y99.86100 Z55.60000 E0.85113 F2400.00000
G1 X146.11200 Y99.86300 Z55.60000 E0.00380 F2400.00000
; Layers: 591
G0 X146.11200 Y99.86300 Z55.60000 F2400.00000
G1 X145.19501 Y152.74899 Z55.66043 E1.74550 F2400.00000
G1 X110.55900 Y152.14799 Z55.70000 E1.14316 F2400.00000
G1 X111.47700 Y99.26200 Z55.76043 E1.74550 F2400.00000
G1 X120.37600 Y99.41700 Z55.77059 E0.29371 F2400.00000
G1 X146.11200 Y99.86300 Z55.80000 E0.84942 F2400.00000
G1 X146.23000 Y99.86500 Z55.80000 E0.00380 F2400.00000
; Layers: 592
G0 X146.23000 Y99.86500 Z55.80000 F2400.00000
G1 X145.31300 Y152.75101 Z55.86026 E1.74550 F2400.00000
G1 X110.43700 Y152.14600 Z55.90000 E1.15108 F2400.00000
G1 X111.35500 Y99.26000 Z55.96026 E1.74550 F2400.00000
G1 X120.54600 Y99.42000 Z55.97073 E0.30335 F2400.00000
G1 X146.23000 Y99.86500 Z56.00000 E0.84770 F2400.00000
G1 X146.34801 Y99.86700 Z56.00000 E0.00380 F2400.00000
; Layers: 593
G0 X146.34801 Y99.86700 Z56.00000 F2400.00000
G1 X145.43100 Y152.75301 Z56.06010 E1.74550 F2400.00000
G1 X110.31500 Y152.14400 Z56.10000 E1.15900 F2400.00000
G1 X111.23300 Y99.25800 Z56.16010 E1.74550 F2400.00000
G1 X120.71700 Y99.42300 Z56.17088 E0.31302 F2400.00000
G1 X146.34801 Y99.86700 Z56.20000 E0.84595 F2400.00000
G1 X146.46700 Y99.86900 Z56.20000 E0.00383 F2400.00000
; Layers: 594
G0 X146.46700 Y99.86900 Z56.20000 F2400.00000
G1 X145.54900 Y152.75500 Z56.25993 E1.74550 F2400.00000
G1 X110.19300 Y152.14200 Z56.30000 E1.16692 F2400.00000
G1 X111.11000 Y99.25600 Z56.35993 E1.74550 F2400.00000
G1 X120.88700 Y99.42600 Z56.37101 E0.32269 F2400.00000
G1 X146.46700 Y99.86900 Z56.40000 E0.84427 F2400.00000
G1 X146.58501 Y99.87100 Z56.40000 E0.00380 F2400.00000
; Layers: 595
G0 X146.58501 Y99.87100 Z56.40000 F2400.00000
G1 X145.66701 Y152.75700 Z56.45977 E1.74550 F2400.00000
G1 X110.07100 Y152.14000 Z56.50000 E1.17485 F2400.00000
G1 X110.98800 Y99.25400 Z56.55977 E1.74550 F2400.00000
G1 X121.05700 Y99.42900 Z56.57115 E0.33233 F2400.00000
G1 X146.58501 Y99.87100 Z56.60000 E0.84255 F2400.00000
G1 X146.70300 Y99.87300 Z56.60000 E0.00380 F2400.00000
; Layers: 596
G0 X146.70300 Y99.87300 Z56.60000 F2400.00000
G1 X145.78500 Y152.75900 Z56.65961 E1.74550 F2400.00000
G1 X109.94900 Y152.13800 Z56.70000 E1.18277 F2400.00000
G1 X110.86600 Y99.25200 Z56.75961 E1.74550 F2400.00000
G1 X121.22700 Y99.43200 Z56.77128 E0.34196 F2400.00000
G1 X146.70300 Y99.87300 Z56.80000 E0.84083 F2400.00000
G1 X146.82100 Y99.87500 Z56.80000 E0.00380 F2400.00000
; Layers: 597
G0 X146.82100 Y99.87500 Z56.80000 F2400.00000
G1 X145.90300 Y152.76100 Z56.85945 E1.74550 F2400.00000
G1 X109.82700 Y152.13600 Z56.90000 E1.19069 F2400.00000
G1 X110.74400 Y99.25000 Z56.95945 E1.74550 F2400.00000
G1 X121.39800 Y99.43500 Z56.97142 E0.35164 F2400.00000
G1 X146.82100 Y99.87500 Z57.00000 E0.83909 F2400.00000
G1 X146.93900 Y99.87800 Z57.00000 E0.00380 F2400.00000
; Layers: 598
G0 X146.93900 Y99.87800 Z57.00000 F2400.00000
G1 X146.02200 Y152.76401 Z57.05929 E1.74550 F2400.00000
G1 X109.70500 Y152.13400 Z57.10000 E1.19864 F2400.00000
G1 X110.62200 Y99.24800 Z57.15929 E1.74550 F2400.00000
G1 X121.56800 Y99.43700 Z57.17156 E0.36127 F2400.00000
G1 X146.93900 Y99.87800 Z57.20000 E0.83737 F2400.00000
G1 X147.05701 Y99.88000 Z57.20000 E0.00380 F2400.00000
; Layers: 599
G0 X147.05701 Y99.88000 Z57.20000 F2400.00000
G1 X146.14000 Y152.76601 Z57.25913 E1.74550 F2400.00000
G1 X109.58200 Y152.13200 Z57.30000 E1.20660 F2400.00000
G1 X110.50000 Y99.24600 Z57.35913 E1.74550 F2400.00000
G1 X121.73800 Y99.44000 Z57.37169 E0.37091 F2400.00000
G1 X147.05701 Y99.88000 Z57.40000 E0.83565 F2400.00000
G1 X147.17500 Y99.88200 Z57.40000 E0.00380 F2400.00000
; Layers: 600
G0 X147.17500 Y99.88200 Z57.40000 F2400.00000
G1 X146.25800 Y152.76801 Z57.45897 E1.74550 F2400.00000
G1 X109.46000 Y152.12900 Z57.50000 E1.21452 F2400.00000
G1 X110.37800 Y99.24300 Z57.55897 E1.74550 F2400.00000
G1 X121.90800 Y99.44300 Z57.57182 E0.38055 F2400.00000
G1 X147.17500 Y99.88200 Z57.60000 E0.83394 F2400.00000
G1 X147.29300 Y99.88400 Z57.60000 E0.00380 F2400.00000
; Layers: 601
G0 X147.29300 Y99.88400 Z57.60000 F2400.00000
G1 X146.37601 Y152.77000 Z57.65881 E1.74550 F2400.00000
G1 X109.33800 Y152.12700 Z57.70000 E1.22244 F2400.00000
G1 X110.25600 Y99.24100 Z57.75881 E1.74550 F2400.00000
G1 X122.07800 Y99.44600 Z57.77196 E0.39019 F2400.00000
G1 X147.29300 Y99.88400 Z57.80000 E0.83222 F2400.00000
G1 X147.41100 Y99.88600 Z57.80000 E0.00380 F2400.00000
; Layers: 602
G0 X147.41100 Y99.88600 Z57.80000 F2400.00000
G1 X146.49400 Y152.77200 Z57.85866 E1.74550 F2400.00000
G1 X109.21600 Y152.12500 Z57.90000 E1.23036 F2400.00000
G1 X110.13300 Y99.23900 Z57.95866 E1.74550 F2400.00000
G1 X122.24900 Y99.44900 Z57.97209 E0.39989 F2400.00000
G1 X147.41100 Y99.88600 Z58.00000 E0.83047 F2400.00000
G1 X147.52901 Y99.88800 Z58.00000 E0.00380 F2400.00000
; Layers: 603
G0 X147.52901 Y99.88800 Z58.00000 F2400.00000
G1 X146.61200 Y152.77400 Z58.05850 E1.74550 F2400.00000
G1 X109.09400 Y152.12300 Z58.10000 E1.23828 F2400.00000
G1 X110.01100 Y99.23700 Z58.15850 E1.74550 F2400.00000
G1 X122.41900 Y99.45200 Z58.17223 E0.40953 F2400.00000
G1 X147.52901 Y99.88800 Z58.20000 E0.82876 F2400.00000
G1 X147.64700 Y99.89000 Z58.20000 E0.00380 F2400.00000
; Layers: 604
G0 X147.64700 Y99.89000 Z58.20000 F2400.00000
G1 X146.73000 Y152.77600 Z58.25835 E1.74550 F2400.00000
G1 X108.97200 Y152.12100 Z58.30000 E1.24620 F2400.00000
G1 X109.88900 Y99.23500 Z58.35835 E1.74550 F2400.00000
G1 X122.58900 Y99.45500 Z58.37236 E0.41916 F2400.00000
G1 X147.64700 Y99.89000 Z58.40000 E0.82704 F2400.00000
G1 X147.76500 Y99.89200 Z58.40000 E0.00380 F2400.00000
; Layers: 605
G0 X147.76500 Y99.89200 Z58.40000 F2400.00000
G1 X146.84801 Y152.77800 Z58.45819 E1.74550 F2400.00000
G1 X108.85000 Y152.11900 Z58.50000 E1.25412 F2400.00000
G1 X109.76700 Y99.23300 Z58.55819 E1.74550 F2400.00000
G1 X122.75900 Y99.45800 Z58.57248 E0.42880 F2400.00000
G1 X147.76500 Y99.89200 Z58.60000 E0.82532 F2400.00000
G1 X147.88400 Y99.89400 Z58.60000 E0.00383 F2400.00000
; Layers: 606
G0 X147.88400 Y99.89400 Z58.60000 F2400.00000
G1 X146.96600 Y152.78000 Z58.65804 E1.74550 F2400.00000
G1 X108.72800 Y152.11700 Z58.70000 E1.26204 F2400.00000
G1 X109.64500 Y99.23100 Z58.75804 E1.74550 F2400.00000
G1 X122.93000 Y99.46100 Z58.77261 E0.43847 F2400.00000
G1 X147.88400 Y99.89400 Z58.80000 E0.82361 F2400.00000
G1 X148.00200 Y99.89600 Z58.80000 E0.00380 F2400.00000
; Layers: 607
G0 X148.00200 Y99.89600 Z58.80000 F2400.00000
G1 X147.08400 Y152.78200 Z58.85788 E1.74550 F2400.00000
G1 X108.60600 Y152.11501 Z58.90000 E1.26997 F2400.00000
G1 X109.52300 Y99.22900 Z58.95788 E1.74550 F2400.00000
G1 X123.10000 Y99.46400 Z58.97274 E0.44811 F2400.00000
G1 X148.00200 Y99.89600 Z59.00000 E0.82189 F2400.00000
G1 X148.12000 Y99.89800 Z59.00000 E0.00380 F2400.00000
; Layers: 608
G0 X148.12000 Y99.89800 Z59.00000 F2400.00000
G1 X147.20200 Y152.78400 Z59.05773 E1.74550 F2400.00000
G1 X108.48300 Y152.11200 Z59.10000 E1.27792 F2400.00000
G1 X109.40100 Y99.22600 Z59.15773 E1.74550 F2400.00000
G1 X123.27000 Y99.46700 Z59.17287 E0.45775 F2400.00000
G1 X148.12000 Y99.89800 Z59.20000 E0.82017 F2400.00000
G1 X148.23801 Y99.90000 Z59.20000 E0.00380 F2400.00000
; Layers: 609
G0 X148.23801 Y99.90000 Z59.20000 F2400.00000
G1 X147.32001 Y152.78600 Z59.25758 E1.74550 F2400.00000
G1 X108.36100 Y152.11000 Z59.30000 E1.28584 F2400.00000
G1 X109.27900 Y99.22400 Z59.35758 E1.74550 F2400.00000
G1 X123.44000 Y99.47000 Z59.37300 E0.46738 F2400.00000
G1 X148.23801 Y99.90000 Z59.40000 E0.81846 F2400.00000
G1 X148.35600 Y99.90200 Z59.40000 E0.00380 F2400.00000
; Layers: 610
G0 X148.35600 Y99.90200 Z59.40000 F2400.00000
G1 X147.43900 Y152.78799 Z59.45743 E1.74550 F2400.00000
G1 X108.23900 Y152.10800 Z59.50000 E1.29380 F2400.00000
G1 X109.15600 Y99.22200 Z59.55743 E1.74550 F2400.00000
G1 X123.61000 Y99.47300 Z59.57313 E0.47705 F2400.00000
G1 X148.35600 Y99.90200 Z59.60000 E0.81674 F2400.00000
G1 X148.47400 Y99.90400 Z59.60000 E0.00380 F2400.00000
; Layers: 611
G0 X148.47400 Y99.90400 Z59.60000 F2400.00000
G1 X147.55701 Y152.78999 Z59.65728 E1.74550 F2400.00000
G1 X108.11700 Y152.10600 Z59.70000 E1.30172 F2400.00000
G1 X109.03400 Y99.22000 Z59.75728 E1.74550 F2400.00000
G1 X123.78100 Y99.47600 Z59.77325 E0.48672 F2400.00000
G1 X148.47400 Y99.90400 Z59.80000 E0.81499 F2400.00000
G1 X148.59200 Y99.90600 Z59.80000 E0.00380 F2400.00000
; Layers: 612
G0 X148.59200 Y99.90600 Z59.80000 F2400.00000
G1 X147.67500 Y152.79201 Z59.85713 E1.74550 F2400.00000
G1 X107.99500 Y152.10400 Z59.90000 E1.30964 F2400.00000
G1 X108.91200 Y99.21800 Z59.95713 E1.74550 F2400.00000
G1 X123.95100 Y99.47900 Z59.97338 E0.49636 F2400.00000
G1 X148.59200 Y99.90600 Z60.00000 E0.81328 F2400.00000
G1 X148.71001 Y99.90800 Z60.00000 E0.00380 F2400.00000
; Layers: 613
G0 X148.71001 Y99.90800 Z60.00000 F2400.00000
G1 X147.79300 Y152.79401 Z60.05699 E1.74550 F2400.00000
G1 X107.87300 Y152.10201 Z60.10000 E1.31756 F2400.00000
G1 X108.79000 Y99.21600 Z60.15699 E1.74550 F2400.00000
G1 X124.12100 Y99.48200 Z60.17351 E0.50600 F2400.00000
G1 X148.71001 Y99.90800 Z60.20000 E0.81156 F2400.00000
G1 X148.82800 Y99.91000 Z60.20000 E0.00380 F2400.00000
; Layers: 614
G0 X148.82800 Y99.91000 Z60.20000 F2400.00000
G1 X147.91100 Y152.79601 Z60.25684 E1.74550 F2400.00000
G1 X107.75100 Y152.10001 Z60.30000 E1.32548 F2400.00000
G1 X108.66800 Y99.21400 Z60.35684 E1.74550 F2400.00000
G1 X124.29100 Y99.48500 Z60.37363 E0.51564 F2400.00000
G1 X148.82800 Y99.91000 Z60.40000 E0.80984 F2400.00000
G1 X148.94600 Y99.91200 Z60.40000 E0.00380 F2400.00000
; Layers: 615
G0 X148.94600 Y99.91200 Z60.40000 F2400.00000
G1 X148.02901 Y152.79800 Z60.45669 E1.74550 F2400.00000
G1 X107.62900 Y152.09801 Z60.50000 E1.33340 F2400.00000
G1 X108.54600 Y99.21200 Z60.55669 E1.74550 F2400.00000
G1 X124.46200 Y99.48800 Z60.57375 E0.52531 F2400.00000
G1 X148.94600 Y99.91200 Z60.60000 E0.80809 F2400.00000
G1 X149.06400 Y99.91400 Z60.60000 E0.00380 F2400.00000
; Layers: 616
G0 X149.06400 Y99.91400 Z60.60000 F2400.00000
G1 X148.14700 Y152.80000 Z60.65655 E1.74550 F2400.00000
G1 X107.50600 Y152.09500 Z60.70000 E1.34136 F2400.00000
G1 X108.42400 Y99.21000 Z60.75655 E1.74547 F2400.00000
G1 X124.63200 Y99.49100 Z60.77388 E0.53494 F2400.00000
G1 X149.06400 Y99.91400 Z60.80000 E0.80638 F2400.00000
G1 X149.18201 Y99.91600 Z60.80000 E0.00380 F2400.00000
; Layers: 617
G0 X149.18201 Y99.91600 Z60.80000 F2400.00000
G1 X148.26500 Y152.80200 Z60.85640 E1.74550 F2400.00000
G1 X107.38400 Y152.09300 Z60.90000 E1.34928 F2400.00000
G1 X108.30200 Y99.20700 Z60.95640 E1.74550 F2400.00000
G1 X124.80200 Y99.49400 Z60.97400 E0.54458 F2400.00000
G1 X149.18201 Y99.91600 Z61.00000 E0.80466 F2400.00000
G1 X149.30099 Y99.91800 Z61.00000 E0.00383 F2400.00000
; Layers: 618
G0 X149.30099 Y99.91800 Z61.00000 F2400.00000
G1 X148.38300 Y152.80400 Z61.05626 E1.74550 F2400.00000
G1 X107.26200 Y152.09100 Z61.10000 E1.35720 F2400.00000
G1 X108.17900 Y99.20500 Z61.15626 E1.74550 F2400.00000
G1 X124.97200 Y99.49700 Z61.17412 E0.55425 F2400.00000
G1 X149.30099 Y99.91800 Z61.20000 E0.80298 F2400.00000
G1 X149.41901 Y99.92100 Z61.20000 E0.00380 F2400.00000
; Layers: 619
G0 X149.41901 Y99.92100 Z61.20000 F2400.00000
G1 X148.50101 Y152.80701 Z61.25612 E1.74550 F2400.00000
G1 X107.14000 Y152.08900 Z61.30000 E1.36512 F2400.00000
G1 X108.05700 Y99.20300 Z61.35611 E1.74550 F2400.00000
G1 X125.14300 Y99.49900 Z61.37424 E0.56392 F2400.00000
G1 X149.41901 Y99.92100 Z61.40000 E0.80123 F2400.00000
G1 X149.53700 Y99.92300 Z61.40000 E0.00380 F2400.00000
; Layers: 620
G0 X149.53700 Y99.92300 Z61.40000 F2400.00000
G1 X148.61900 Y152.80901 Z61.45597 E1.74550 F2400.00000
G1 X107.01800 Y152.08701 Z61.50000 E1.37304 F2400.00000
G1 X107.93500 Y99.20100 Z61.55597 E1.74550 F2400.00000
G1 X125.31300 Y99.50200 Z61.57436 E0.57356 F2400.00000
G1 X149.53700 Y99.92300 Z61.60000 E0.79951 F2400.00000
G1 X149.65500 Y99.92500 Z61.60000 E0.00380 F2400.00000
; Layers: 621
G0 X149.65500 Y99.92500 Z61.60000 F2400.00000
G1 X148.73700 Y152.81100 Z61.65583 E1.74550 F2400.00000
G1 X106.89600 Y152.08501 Z61.70000 E1.38096 F2400.00000
G1 X107.81300 Y99.19900 Z61.75583 E1.74550 F2400.00000
G1 X125.48300 Y99.50500 Z61.77448 E0.58320 F2400.00000
G1 X149.65500 Y99.92500 Z61.80000 E0.79780 F2400.00000
G1 X149.77299 Y99.92700 Z61.80000 E0.00380 F2400.00000
; Layers: 622
G0 X149.77299 Y99.92700 Z61.80000 F2400.00000
G1 X148.85600 Y152.81300 Z61.85569 E1.74550 F2400.00000
G1 X106.77400 Y152.08299 Z61.90000 E1.38892 F2400.00000
G1 X107.69100 Y99.19700 Z61.95569 E1.74550 F2400.00000
G1 X125.65300 Y99.50800 Z61.97460 E0.59284 F2400.00000
G1 X149.77299 Y99.92700 Z62.00000 E0.79608 F2400.00000
G1 X149.89101 Y99.92900 Z62.00000 E0.00380 F2400.00000
; Layers: 623
G0 X149.89101 Y99.92900 Z62.00000 F2400.00000
G1 X148.97400 Y152.81500 Z62.05555 E1.74550 F2400.00000
G1 X106.65200 Y152.08099 Z62.10000 E1.39684 F2400.00000
G1 X107.56900 Y99.19500 Z62.15555 E1.74550 F2400.00000
G1 X125.82300 Y99.51100 Z62.17472 E0.60247 F2400.00000
G1 X149.89101 Y99.92900 Z62.20000 E0.79436 F2400.00000
G1 X150.00900 Y99.93100 Z62.20000 E0.00380 F2400.00000
; Layers: 624
G0 X150.00900 Y99.93100 Z62.20000 F2400.00000
G1 X149.09200 Y152.81700 Z62.25541 E1.74550 F2400.00000
G1 X106.52900 Y152.07899 Z62.30000 E1.40479 F2400.00000
G1 X107.44700 Y99.19300 Z62.35541 E1.74550 F2400.00000
G1 X125.99400 Y99.51400 Z62.37484 E0.61214 F2400.00000
G1 X150.00900 Y99.93100 Z62.40000 E0.79261 F2400.00000
G1 X150.12700 Y99.93300 Z62.40000 E0.00380 F2400.00000
; Layers: 625
G0 X150.12700 Y99.93300 Z62.40000 F2400.00000
G1 X149.21001 Y152.81900 Z62.45527 E1.74550 F2400.00000
G1 X106.40700 Y152.07600 Z62.50000 E1.41271 F2400.00000
G1 X107.32500 Y99.19000 Z62.55527 E1.74550 F2400.00000
G1 X126.16400 Y99.51700 Z62.57496 E0.62178 F2400.00000
G1 X150.12700 Y99.93300 Z62.60000 E0.79090 F2400.00000
G1 X150.24500 Y99.93500 Z62.60000 E0.00380 F2400.00000
; Layers: 626
G0 X150.24500 Y99.93500 Z62.60000 F2400.00000
G1 X149.32800 Y152.82100 Z62.65513 E1.74550 F2400.00000
G1 X106.28500 Y152.07401 Z62.70000 E1.42063 F2400.00000
G1 X107.20200 Y99.18800 Z62.75513 E1.74550 F2400.00000
G1 X126.33400 Y99.52000 Z62.77507 E0.63145 F2400.00000
G1 X150.24500 Y99.93500 Z62.80000 E0.78918 F2400.00000
; --- Helical -> LbL Transition Wedge (extrude 1 -> 0) ---
G1 X149.32800 Y152.82100 Z62.80000 E1.26435 F2400.00000
G1 X106.28500 Y152.07401 Z62.80000 E0.71032 F2400.00000
G1 X107.20200 Y99.18800 Z62.80000 E0.39160 F2400.00000
G1 X126.33400 Y99.52000 Z62.80000 E0.07870 F2400.00000
G0 X150.24500 Y99.93500 Z62.80000 F2400.00000
G1 X150.36301 Y99.93700 Z62.80000 E0.00380 F2400.00000
; Layers: 627
; --- Pre-Floor Helical Wall Cap ---
G0 X150.36301 Y99.93700 Z63.00000 F20000.00000
G0 X150.36301 Y99.93700 Z63.00000 F2400.00000
G1 X149.44600 Y152.82300 Z63.00000 E1.74550 F2400.00000
G1 X106.16300 Y152.07201 Z63.00000 E1.42855 F2400.00000
G1 X107.08000 Y99.18600 Z63.00000 E1.74550 F2400.00000
G1 X126.50400 Y99.52300 Z63.00000 E0.64109 F2400.00000
G1 X150.36301 Y99.93700 Z63.00000 E0.78747 F2400.00000
G0 X150.36301 Y99.93700 Z63.00000 F2400.00000
G1 X150.48100 Y99.93900 Z63.00000 E0.00380 F2400.00000
G0 X150.48100 Y99.93900 Z63.20000 F20000.00000
G0 X150.01559 Y100.27257 Z63.20000 F20000.00000
G0 X150.01559 Y100.27257 Z63.00000 F20000.00000
G0 X150.01559 Y100.27257 Z63.00000 F20000.00000
G1 X149.11042 Y152.47557 Z63.00000 E1.72296 F1800.00000
G1 X106.51042 Y151.73643 Z63.00000 E1.40601 F1800.00000
G1 X107.41558 Y99.53342 Z63.00000 E1.72296 F1800.00000
G1 X126.49807 Y99.86450 Z63.00000 E0.62982 F1800.00000
G1 X150.01559 Y100.27257 Z63.00000 E0.77619 F1800.00000
G0 X150.01559 Y100.27257 Z63.00000 F20000.00000
G1 X149.66817 Y100.60814 Z63.00000 E0.01594 F1800.00000
G1 X148.77484 Y152.12815 Z63.00000 E1.70042 F1800.00000
G1 X106.85784 Y151.40086 Z63.00000 E1.38347 F1800.00000
G1 X107.75116 Y99.88084 Z63.00000 E1.70042 F1800.00000
G1 X126.49215 Y100.20600 Z63.00000 E0.61855 F1800.00000
G1 X149.66817 Y100.60814 Z63.00000 E0.76492 F1800.00000
G0 X149.66817 Y100.60814 Z63.00000 F20000.00000
G1 X149.32075 Y100.94372 Z63.00000 E0.01594 F1800.00000
G1 X148.43927 Y151.78073 Z63.00000 E1.67787 F1800.00000
G1 X107.20526 Y151.06529 Z63.00000 E1.36093 F1800.00000
G1 X108.08673 Y100.22827 Z63.00000 E1.67787 F1800.00000
G1 X126.48622 Y100.54750 Z63.00000 E0.60727 F1800.00000
G1 X149.32075 Y100.94372 Z63.00000 E0.75365 F1800.00000
G0 X149.32075 Y100.94372 Z63.00000 F20000.00000
G1 X148.97333 Y101.27929 Z63.00000 E0.01594 F1800.00000
G1 X148.10369 Y151.43330 Z63.00000 E1.65533 F1800.00000
G1 X107.55268 Y150.72971 Z63.00000 E1.33838 F1800.00000
G1 X108.42231 Y100.57569 Z63.00000 E1.65533 F1800.00000
G1 X126.48030 Y100.88900 Z63.00000 E0.59600 F1800.00000
G1 X148.97333 Y101.27929 Z63.00000 E0.74238 F1800.00000
G0 X148.97333 Y101.27929 Z63.00000 F20000.00000
G1 X148.62591 Y101.61486 Z63.00000 E0.01594 F1700.00000
G1 X147.76811 Y151.08588 Z63.00000 E1.63279 F1700.00000
G1 X107.90010 Y150.39414 Z63.00000 E1.31584 F1700.00000
G1 X108.75789 Y100.92312 Z63.00000 E1.63279 F1700.00000
G1 X126.47437 Y101.23050 Z63.00000 E0.58473 F1700.00000
G1 X148.62591 Y101.61486 Z63.00000 E0.73111 F1700.00000
G0 X148.62591 Y101.61486 Z63.00000 F20000.00000
G1 X148.27849 Y101.95044 Z63.00000 E0.01594 F1700.00000
G1 X147.43254 Y150.73845 Z63.00000 E1.61025 F1700.00000
G1 X108.24752 Y150.05857 Z63.00000 E1.29330 F1700.00000
G1 X109.09347 Y101.27054 Z63.00000 E1.61025 F1700.00000
G1 X126.46845 Y101.57199 Z63.00000 E0.57346 F1700.00000
G1 X148.27849 Y101.95044 Z63.00000 E0.71984 F1700.00000
G0 X148.27849 Y101.95044 Z63.00000 F20000.00000
G1 X147.93107 Y102.28601 Z63.00000 E0.01594 F1700.00000
G1 X147.09696 Y150.39103 Z63.00000 E1.58770 F1700.00000
G1 X108.59494 Y149.72299 Z63.00000 E1.27076 F1700.00000
G1 X109.42904 Y101.61796 Z63.00000 E1.58770 F1700.00000
G1 X126.46252 Y101.91349 Z63.00000 E0.56219 F1700.00000
G1 X147.93107 Y102.28601 Z63.00000 E0.70857 F1700.00000
G0 X147.93107 Y102.28601 Z63.00000 F20000.00000
G1 X147.58365 Y102.62158 Z63.00000 E0.01594 F1700.00000
G1 X146.76138 Y150.04361 Z63.00000 E1.56516 F1700.00000
G1 X108.94236 Y149.38742 Z63.00000 E1.24822 F1700.00000
G1 X109.76462 Y101.96539 Z63.00000 E1.56516 F1700.00000
G1 X126.45660 Y102.25499 Z63.00000 E0.55092 F1700.00000
G1 X147.58365 Y102.62158 Z63.00000 E0.69730 F1700.00000
G0 X147.58365 Y102.62158 Z63.00000 F20000.00000
G1 X147.23623 Y102.95715 Z63.00000 E0.01594 F1700.00000
G1 X146.42580 Y149.69618 Z63.00000 E1.54262 F1700.00000
G1 X109.28978 Y149.05185 Z63.00000 E1.22567 F1700.00000
G1 X110.10020 Y102.31281 Z63.00000 E1.54262 F1700.00000
G1 X126.45067 Y102.59649 Z63.00000 E0.53965 F1700.00000
G1 X147.23623 Y102.95715 Z63.00000 E0.68603 F1700.00000
G0 X147.23623 Y102.95715 Z63.00000 F20000.00000
G1 X146.88881 Y103.29273 Z63.00000 E0.01594 F1700.00000
G1 X146.09023 Y149.34876 Z63.00000 E1.52008 F1700.00000
G1 X109.63720 Y148.71627 Z63.00000 E1.20313 F1700.00000
G1 X110.43577 Y102.66023 Z63.00000 E1.52008 F1700.00000
G1 X126.44474 Y102.93799 Z63.00000 E0.52838 F1700.00000
G1 X146.88881 Y103.29273 Z63.00000 E0.67476 F1700.00000
G0 X146.88881 Y103.29273 Z63.00000 F20000.00000
G1 X146.54139 Y103.62830 Z63.00000 E0.01594 F1700.00000
G1 X145.75465 Y149.00133 Z63.00000 E1.49754 F1700.00000
G1 X109.98462 Y148.38070 Z63.00000 E1.18059 F1700.00000
G1 X110.77135 Y103.00766 Z63.00000 E1.49754 F1700.00000
G1 X126.43882 Y103.27949 Z63.00000 E0.51710 F1700.00000
G1 X146.54139 Y103.62830 Z63.00000 E0.66348 F1700.00000
G0 X146.54139 Y103.62830 Z63.00000 F20000.00000
G1 X146.19397 Y103.96387 Z63.00000 E0.01594 F1600.00000
G1 X145.41907 Y148.65391 Z63.00000 E1.47499 F1600.00000
G1 X110.33204 Y148.04513 Z63.00000 E1.15805 F1600.00000
G1 X111.10693 Y103.35508 Z63.00000 E1.47499 F1600.00000
G1 X126.43289 Y103.62099 Z63.00000 E0.50583 F1600.00000
G1 X146.19397 Y103.96387 Z63.00000 E0.65221 F1600.00000
G0 X146.19397 Y103.96387 Z63.00000 F20000.00000
G1 X145.84655 Y104.29945 Z63.00000 E0.01594 F1600.00000
G1 X145.08349 Y148.30649 Z63.00000 E1.45245 F1600.00000
G1 X110.67946 Y147.70955 Z63.00000 E1.13550 F1600.00000
G1 X111.44251 Y103.70250 Z63.00000 E1.45245 F1600.00000
G1 X126.42697 Y103.96248 Z63.00000 E0.49456 F1600.00000
G1 X145.84655 Y104.29945 Z63.00000 E0.64094 F1600.00000
G0 X145.84655 Y104.29945 Z63.00000 F20000.00000
G1 X145.49913 Y104.63502 Z63.00000 E0.01594 F1600.00000
G1 X144.74792 Y147.95906 Z63.00000 E1.42991 F1600.00000
G1 X111.02688 Y147.37398 Z63.00000 E1.11296 F1600.00000
G1 X111.77808 Y104.04993 Z63.00000 E1.42991 F1600.00000
G1 X126.42104 Y104.30398 Z63.00000 E0.48329 F1600.00000
G1 X145.49913 Y104.63502 Z63.00000 E0.62967 F1600.00000
G0 X145.49913 Y104.63502 Z63.00000 F20000.00000
G1 X145.15171 Y104.97059 Z63.00000 E0.01594 F1600.00000
G1 X144.41234 Y147.61164 Z63.00000 E1.40737 F1600.00000
G1 X111.37430 Y147.03840 Z63.00000 E1.09042 F1600.00000
G1 X112.11366 Y104.39735 Z63.00000 E1.40737 F1600.00000
G1 X126.41512 Y104.64548 Z63.00000 E0.47202 F1600.00000
G1 X145.15171 Y104.97059 Z63.00000 E0.61840 F1600.00000
G0 X145.15171 Y104.97059 Z63.00000 F20000.00000
G1 X144.80429 Y105.30617 Z63.00000 E0.01594 F1600.00000
G1 X144.07676 Y147.26422 Z63.00000 E1.38482 F1600.00000
G1 X111.72172 Y146.70283 Z63.00000 E1.06788 F1600.00000
G1 X112.44924 Y104.74478 Z63.00000 E1.38482 F1600.00000
G1 X126.40919 Y104.98698 Z63.00000 E0.46075 F1600.00000
G1 X144.80429 Y105.30617 Z63.00000 E0.60713 F1600.00000
G0 X144.80429 Y105.30617 Z63.00000 F20000.00000
G1 X144.45687 Y105.64174 Z63.00000 E0.01594 F1600.00000
G1 X143.74119 Y146.91679 Z63.00000 E1.36228 F1600.00000
G1 X112.06914 Y146.36726 Z63.00000 E1.04533 F1600.00000
G1 X112.78482 Y105.09220 Z63.00000 E1.36228 F1600.00000
G1 X126.40327 Y105.32848 Z63.00000 E0.44948 F1600.00000
G1 X144.45687 Y105.64174 Z63.00000 E0.59586 F1600.00000
G0 X144.45687 Y105.64174 Z63.00000 F20000.00000
G1 X144.10945 Y105.97731 Z63.00000 E0.01594 F1600.00000
G1 X143.40561 Y146.56937 Z63.00000 E1.33974 F1600.00000
G1 X112.41656 Y146.03168 Z63.00000 E1.02279 F1600.00000
G1 X113.12039 Y105.43962 Z63.00000 E1.33974 F1600.00000
G1 X126.39734 Y105.66998 Z63.00000 E0.43821 F1600.00000
G1 X144.10945 Y105.97731 Z63.00000 E0.58459 F1600.00000
G0 X144.10945 Y105.97731 Z63.00000 F20000.00000
G1 X143.76203 Y106.31289 Z63.00000 E0.01594 F1600.00000
G1 X143.07003 Y146.22194 Z63.00000 E1.31720 F1600.00000
G1 X112.76398 Y145.69611 Z63.00000 E1.00025 F1600.00000
G1 X113.45597 Y105.78705 Z63.00000 E1.31720 F1600.00000
G1 X126.39142 Y106.01148 Z63.00000 E0.42693 F1600.00000
G1 X143.76203 Y106.31289 Z63.00000 E0.57332 F1600.00000
G0 X143.76203 Y106.31289 Z63.00000 F20000.00000
G1 X143.41461 Y106.64846 Z63.00000 E0.01594 F1500.00000
G1 X142.73445 Y145.87452 Z63.00000 E1.29465 F1500.00000
G1 X113.11140 Y145.36054 Z63.00000 E0.97771 F1500.00000
G1 X113.79155 Y106.13447 Z63.00000 E1.29465 F1500.00000
G1 X126.38549 Y106.35297 Z63.00000 E0.41566 F1500.00000
G1 X143.41461 Y106.64846 Z63.00000 E0.56205 F1500.00000
G0 X143.41461 Y106.64846 Z63.00000 F20000.00000
G1 X143.06719 Y106.98403 Z63.00000 E0.01594 F1500.00000
G1 X142.39888 Y145.52710 Z63.00000 E1.27211 F1500.00000
G1 X113.45882 Y145.02496 Z63.00000 E0.95517 F1500.00000
G1 X114.12713 Y106.48189 Z63.00000 E1.27211 F1500.00000
G1 X126.37957 Y106.69447 Z63.00000 E0.40439 F1500.00000
G1 X143.06719 Y106.98403 Z63.00000 E0.55077 F1500.00000
G0 X143.06719 Y106.98403 Z63.00000 F20000.00000
G1 X142.71977 Y107.31960 Z63.00000 E0.01594 F1500.00000
G1 X142.06330 Y145.17967 Z63.00000 E1.24957 F1500.00000
G1 X113.80624 Y144.68939 Z63.00000 E0.93262 F1500.00000
G1 X114.46270 Y106.82932 Z63.00000 E1.24957 F1500.00000
G1 X126.37364 Y107.03597 Z63.00000 E0.39312 F1500.00000
G1 X142.71977 Y107.31960 Z63.00000 E0.53950 F1500.00000
G0 X142.71977 Y107.31960 Z63.00000 F20000.00000
G1 X142.37235 Y107.65518 Z63.00000 E0.01594 F1500.00000
G1 X141.72772 Y144.83225 Z63.00000 E1.22703 F1500.00000
G1 X114.15366 Y144.35382 Z63.00000 E0.91008 F1500.00000
G1 X114.79828 Y107.17674 Z63.00000 E1.22703 F1500.00000
G1 X126.36772 Y107.37747 Z63.00000 E0.38185 F1500.00000
G1 X142.37235 Y107.65518 Z63.00000 E0.52823 F1500.00000
G0 X142.37235 Y107.65518 Z63.00000 F20000.00000
G1 X142.02493 Y107.99075 Z63.00000 E0.01594 F1500.00000
G1 X141.39215 Y144.48482 Z63.00000 E1.20449 F1500.00000
G1 X114.50108 Y144.01824 Z63.00000 E0.88754 F1500.00000
G1 X115.13386 Y107.52416 Z63.00000 E1.20449 F1500.00000
G1 X126.36179 Y107.71897 Z63.00000 E0.37058 F1500.00000
G1 X142.02493 Y107.99075 Z63.00000 E0.51696 F1500.00000
G0 X142.02493 Y107.99075 Z63.00000 F20000.00000
G1 X141.67751 Y108.32632 Z63.00000 E0.01594 F1500.00000
G1 X141.05657 Y144.13740 Z63.00000 E1.18194 F1500.00000
G1 X114.84850 Y143.68267 Z63.00000 E0.86500 F1500.00000
G1 X115.46943 Y107.87159 Z63.00000 E1.18194 F1500.00000
G1 X126.35587 Y108.06047 Z63.00000 E0.35931 F1500.00000
G1 X141.67751 Y108.32632 Z63.00000 E0.50569 F1500.00000
G0 X141.67751 Y108.32632 Z63.00000 F20000.00000
G1 X141.33009 Y108.66190 Z63.00000 E0.01594 F1500.00000
G1 X140.72099 Y143.78998 Z63.00000 E1.15940 F1500.00000
G1 X115.19592 Y143.34710 Z63.00000 E0.84245 F1500.00000
G1 X115.80501 Y108.21901 Z63.00000 E1.15940 F1500.00000
G1 X126.34994 Y108.40197 Z63.00000 E0.34804 F1500.00000
G1 X141.33009 Y108.66190 Z63.00000 E0.49442 F1500.00000
G0 X141.33009 Y108.66190 Z63.00000 F20000.00000
G1 X140.98267 Y108.99747 Z63.00000 E0.01594 F1400.00000
G1 X140.38541 Y143.44255 Z63.00000 E1.13686 F1400.00000
G1 X115.54334 Y143.01152 Z63.00000 E0.81991 F1400.00000
G1 X116.14059 Y108.56644 Z63.00000 E1.13686 F1400.00000
G1 X126.34402 Y108.74346 Z63.00000 E0.33676 F1400.00000
G1 X140.98267 Y108.99747 Z63.00000 E0.48315 F1400.00000
G0 X140.98267 Y108.99747 Z63.00000 F20000.00000
G1 X140.63525 Y109.33304 Z63.00000 E0.01594 F1400.00000
G1 X140.04984 Y143.09513 Z63.00000 E1.11432 F1400.00000
G1 X115.89076 Y142.67595 Z63.00000 E0.79737 F1400.00000
G1 X116.47617 Y108.91386 Z63.00000 E1.11432 F1400.00000
G1 X126.33809 Y109.08496 Z63.00000 E0.32549 F1400.00000
G1 X140.63525 Y109.33304 Z63.00000 E0.47188 F1400.00000
G0 X140.63525 Y109.33304 Z63.00000 F20000.00000
G1 X140.28783 Y109.66862 Z63.00000 E0.01594 F1400.00000
G1 X139.71426 Y142.74770 Z63.00000 E1.09177 F1400.00000
G1 X116.23818 Y142.34038 Z63.00000 E0.77483 F1400.00000
G1 X116.81174 Y109.26128 Z63.00000 E1.09177 F1400.00000
G1 X126.33216 Y109.42646 Z63.00000 E0.31422 F1400.00000
G1 X140.28783 Y109.66862 Z63.00000 E0.46061 F1400.00000
G0 X140.28783 Y109.66862 Z63.00000 F20000.00000
G1 X139.94041 Y110.00419 Z63.00000 E0.01594 F1400.00000
G1 X139.37868 Y142.40028 Z63.00000 E1.06923 F1400.00000
G1 X116.58560 Y142.00480 Z63.00000 E0.75228 F1400.00000
G1 X117.14732 Y109.60871 Z63.00000 E1.06923 F1400.00000
G1 X126.32624 Y109.76796 Z63.00000 E0.30295 F1400.00000
G1 X139.94041 Y110.00419 Z63.00000 E0.44934 F1400.00000
G0 X139.94041 Y110.00419 Z63.00000 F20000.00000
G1 X139.59299 Y110.33976 Z63.00000 E0.01594 F1400.00000
G1 X139.04310 Y142.05286 Z63.00000 E1.04669 F1400.00000
G1 X116.93302 Y141.66923 Z63.00000 E0.72974 F1400.00000
G1 X117.48290 Y109.95613 Z63.00000 E1.04669 F1400.00000
G1 X126.32031 Y110.10946 Z63.00000 E0.29168 F1400.00000
G1 X139.59299 Y110.33976 Z63.00000 E0.43806 F1400.00000
G0 X139.59299 Y110.33976 Z63.00000 F20000.00000
G1 X139.24557 Y110.67534 Z63.00000 E0.01594 F1400.00000
G1 X138.70753 Y141.70543 Z63.00000 E1.02415 F1400.00000
G1 X117.28044 Y141.33366 Z63.00000 E0.70720 F1400.00000
G1 X117.81848 Y110.30355 Z63.00000 E1.02415 F1400.00000
G1 X126.31439 Y110.45096 Z63.00000 E0.28041 F1400.00000
G1 X139.24557 Y110.67534 Z63.00000 E0.42679 F1400.00000
G0 X139.24557 Y110.67534 Z63.00000 F20000.00000
G1 X138.89815 Y111.01091 Z63.00000 E0.01594 F1400.00000
G1 X138.37195 Y141.35801 Z63.00000 E1.00160 F1400.00000
G1 X117.62786 Y140.99808 Z63.00000 E0.68466 F1400.00000
G1 X118.15405 Y110.65098 Z63.00000 E1.00161 F1400.00000
G1 X126.30846 Y110.79246 Z63.00000 E0.26914 F1400.00000
G1 X138.89815 Y111.01091 Z63.00000 E0.41552 F1400.00000
G0 X138.89815 Y111.01091 Z63.00000 F20000.00000
G1 X138.55073 Y111.34648 Z63.00000 E0.01594 F1300.00000
G1 X138.03637 Y141.01058 Z63.00000 E0.97906 F1300.00000
G1 X117.97528 Y140.66251 Z63.00000 E0.66212 F1300.00000
G1 X118.48963 Y110.99840 Z63.00000 E0.97906 F1300.00000
G1 X126.30254 Y111.13396 Z63.00000 E0.25786 F1300.00000
G1 X138.55073 Y111.34648 Z63.00000 E0.40425 F1300.00000
G0 X138.55073 Y111.34648 Z63.00000 F20000.00000
G1 X138.20331 Y111.68205 Z63.00000 E0.01594 F1300.00000
G1 X137.70080 Y140.66316 Z63.00000 E0.95652 F1300.00000
G1 X118.32270 Y140.32694 Z63.00000 E0.63957 F1300.00000
G1 X118.82521 Y111.34582 Z63.00000 E0.95652 F1300.00000
G1 X126.29661 Y111.47545 Z63.00000 E0.24659 F1300.00000
G1 X138.20331 Y111.68205 Z63.00000 E0.39298 F1300.00000
G0 X138.20331 Y111.68205 Z63.00000 F20000.00000
G1 X137.85589 Y112.01763 Z63.00000 E0.01594 F1300.00000
G1 X137.36522 Y140.31574 Z63.00000 E0.93398 F1300.00000
G1 X118.67012 Y139.99136 Z63.00000 E0.61703 F1300.00000
G1 X119.16078 Y111.69325 Z63.00000 E0.93398 F1300.00000
G1 X126.29069 Y111.81695 Z63.00000 E0.23532 F1300.00000
G1 X137.85589 Y112.01763 Z63.00000 E0.38171 F1300.00000
G0 X137.85589 Y112.01763 Z63.00000 F20000.00000
G1 X137.50847 Y112.35320 Z63.00000 E0.01594 F1300.00000
G1 X137.02964 Y139.96831 Z63.00000 E0.91144 F1300.00000
G1 X119.01754 Y139.65579 Z63.00000 E0.59449 F1300.00000
G1 X119.49636 Y112.04067 Z63.00000 E0.91144 F1300.00000
G1 X126.28476 Y112.15845 Z63.00000 E0.22405 F1300.00000
G1 X137.50847 Y112.35320 Z63.00000 E0.37044 F1300.00000
G0 X137.50847 Y112.35320 Z63.00000 F20000.00000
G1 X137.16105 Y112.68877 Z63.00000 E0.01594 F1300.00000
G1 X136.69406 Y139.62089 Z63.00000 E0.88889 F1300.00000
G1 X119.36496 Y139.32022 Z63.00000 E0.57195 F1300.00000
G1 X119.83194 Y112.38810 Z63.00000 E0.88889 F1300.00000
G1 X126.27884 Y112.49995 Z63.00000 E0.21278 F1300.00000
G1 X137.16105 Y112.68877 Z63.00000 E0.35917 F1300.00000
G0 X137.16105 Y112.68877 Z63.00000 F20000.00000
G1 X136.81363 Y113.02435 Z63.00000 E0.01594 F1300.00000
G1 X136.35849 Y139.27347 Z63.00000 E0.86635 F1300.00000
G1 X119.71238 Y138.98464 Z63.00000 E0.54940 F1300.00000
G1 X120.16752 Y112.73552 Z63.00000 E0.86635 F1300.00000
G1 X126.27291 Y112.84145 Z63.00000 E0.20151 F1300.00000
G1 X136.81363 Y113.02435 Z63.00000 E0.34790 F1300.00000
G0 X136.81363 Y113.02435 Z63.00000 F20000.00000
G1 X136.46621 Y113.35992 Z63.00000 E0.01594 F1300.00000
G1 X136.02291 Y138.92604 Z63.00000 E0.84381 F1300.00000
G1 X120.05980 Y138.64907 Z63.00000 E0.52686 F1300.00000
G1 X120.50309 Y113.08294 Z63.00000 E0.84381 F1300.00000
G1 X126.26699 Y113.18295 Z63.00000 E0.19024 F1300.00000
G1 X136.46621 Y113.35992 Z63.00000 E0.33662 F1300.00000
G0 X136.46621 Y113.35992 Z63.00000 F20000.00000
G1 X136.11879 Y113.69549 Z63.00000 E0.01594 F1200.00000
G1 X135.68733 Y138.57862 Z63.00000 E0.82127 F1200.00000
G1 X120.40722 Y138.31350 Z63.00000 E0.50432 F1200.00000
G1 X120.83867 Y113.43037 Z63.00000 E0.82127 F1200.00000
G1 X126.26106 Y113.52445 Z63.00000 E0.17897 F1200.00000
G1 X136.11879 Y113.69549 Z63.00000 E0.32535 F1200.00000
G0 X136.11879 Y113.69549 Z63.00000 F20000.00000
G1 X135.77137 Y114.03107 Z63.00000 E0.01594 F1200.00000
G1 X135.35175 Y138.23119 Z63.00000 E0.79872 F1200.00000
G1 X120.75464 Y137.97792 Z63.00000 E0.48178 F1200.00000
G1 X121.17425 Y113.77779 Z63.00000 E0.79872 F1200.00000
G1 X126.25514 Y113.86594 Z63.00000 E0.16769 F1200.00000
G1 X135.77137 Y114.03107 Z63.00000 E0.31408 F1200.00000
G0 X135.77137 Y114.03107 Z63.00000 F20000.00000
G1 X135.42395 Y114.36664 Z63.00000 E0.01594 F1200.00000
G1 X135.01618 Y137.88377 Z63.00000 E0.77618 F1200.00000
G1 X121.10206 Y137.64235 Z63.00000 E0.45924 F1200.00000
G1 X121.50983 Y114.12521 Z63.00000 E0.77618 F1200.00000
G1 X126.24921 Y114.20744 Z63.00000 E0.15642 F1200.00000
G1 X135.42395 Y114.36664 Z63.00000 E0.30281 F1200.00000
G0 X135.42395 Y114.36664 Z63.00000 F20000.00000
G1 X135.07653 Y114.70221 Z63.00000 E0.01594 F1200.00000
G1 X134.68060 Y137.53635 Z63.00000 E0.75364 F1200.00000
G1 X121.44948 Y137.30678 Z63.00000 E0.43669 F1200.00000
G1 X121.84540 Y114.47264 Z63.00000 E0.75364 F1200.00000
G1 X126.24329 Y114.54894 Z63.00000 E0.14515 F1200.00000
G1 X135.07653 Y114.70221 Z63.00000 E0.29154 F1200.00000
G0 X135.07653 Y114.70221 Z63.00000 F20000.00000
G1 X134.72911 Y115.03779 Z63.00000 E0.01594 F1200.00000
G1 X134.34502 Y137.18892 Z63.00000 E0.73110 F1200.00000
G1 X121.79690 Y136.97120 Z63.00000 E0.41415 F1200.00000
G1 X122.18098 Y114.82006 Z63.00000 E0.73110 F1200.00000
G1 X126.23736 Y114.89044 Z63.00000 E0.13388 F1200.00000
G1 X134.72911 Y115.03779 Z63.00000 E0.28027 F1200.00000
G0 X134.72911 Y115.03779 Z63.00000 F20000.00000
G1 X134.38169 Y115.37336 Z63.00000 E0.01594 F1200.00000
G1 X134.00945 Y136.84150 Z63.00000 E0.70856 F1200.00000
G1 X122.14432 Y136.63563 Z63.00000 E0.39161 F1200.00000
G1 X122.51656 Y115.16749 Z63.00000 E0.70856 F1200.00000
G1 X126.23143 Y115.23194 Z63.00000 E0.12261 F1200.00000
G1 X134.38169 Y115.37336 Z63.00000 E0.26900 F1200.00000
G0 X134.38169 Y115.37336 Z63.00000 F20000.00000
G1 X134.03427 Y115.70893 Z63.00000 E0.01594 F1200.00000
G1 X133.67387 Y136.49407 Z63.00000 E0.68601 F1200.00000
G1 X122.49174 Y136.30006 Z63.00000 E0.36907 F1200.00000
G1 X122.85213 Y115.51491 Z63.00000 E0.68601 F1200.00000
G1 X126.22551 Y115.57344 Z63.00000 E0.11134 F1200.00000
G1 X134.03427 Y115.70893 Z63.00000 E0.25773 F1200.00000
G0 X134.03427 Y115.70893 Z63.00000 F20000.00000
G1 X133.68685 Y116.04450 Z63.00000 E0.01594 F1200.00000
G1 X133.33829 Y136.14665 Z63.00000 E0.66347 F1200.00000
G1 X122.83916 Y135.96448 Z63.00000 E0.34652 F1200.00000
G1 X123.18771 Y115.86233 Z63.00000 E0.66347 F1200.00000
G1 X126.21958 Y115.91494 Z63.00000 E0.10007 F1200.00000
G1 X133.68685 Y116.04450 Z63.00000 E0.24646 F1200.00000
G0 X133.68685 Y116.04450 Z63.00000 F20000.00000
G1 X133.33943 Y116.38008 Z63.00000 E0.01594 F1100.00000
G1 X133.00271 Y135.79923 Z63.00000 E0.64093 F1100.00000
G1 X123.18658 Y135.62891 Z63.00000 E0.32398 F1100.00000
G1 X123.52329 Y116.20976 Z63.00000 E0.64093 F1100.00000
G1 X126.21366 Y116.25643 Z63.00000 E0.08880 F1100.00000
G1 X133.33943 Y116.38008 Z63.00000 E0.23519 F1100.00000
G0 X133.33943 Y116.38008 Z63.00000 F20000.00000
G1 X132.99201 Y116.71565 Z63.00000 E0.01594 F1100.00000
G1 X132.66714 Y135.45180 Z63.00000 E0.61839 F1100.00000
G1 X123.53400 Y135.29334 Z63.00000 E0.30144 F1100.00000
G1 X123.85887 Y116.55718 Z63.00000 E0.61839 F1100.00000
G1 X126.20773 Y116.59793 Z63.00000 E0.07752 F1100.00000
G1 X132.99201 Y116.71565 Z63.00000 E0.22391 F1100.00000
G0 X132.99201 Y116.71565 Z63.00000 F20000.00000
G1 X132.64459 Y117.05122 Z63.00000 E0.01594 F1100.00000
G1 X132.33156 Y135.10438 Z63.00000 E0.59584 F1100.00000
G1 X123.88142 Y134.95776 Z63.00000 E0.27890 F1100.00000
G1 X124.19444 Y116.90460 Z63.00000 E0.59584 F1100.00000
G1 X126.20181 Y116.93943 Z63.00000 E0.06625 F1100.00000
G1 X132.64459 Y117.05122 Z63.00000 E0.21264 F1100.00000
G0 X132.64459 Y117.05122 Z63.00000 F20000.00000
G1 X132.29717 Y117.38680 Z63.00000 E0.01594 F1100.00000
G1 X131.99598 Y134.75695 Z63.00000 E0.57330 F1100.00000
G1 X124.22884 Y134.62219 Z63.00000 E0.25635 F1100.00000
G1 X124.53002 Y117.25203 Z63.00000 E0.57330 F1100.00000
G1 X126.19588 Y117.28093 Z63.00000 E0.05498 F1100.00000
G1 X132.29717 Y117.38680 Z63.00000 E0.20137 F1100.00000
G0 X132.29717 Y117.38680 Z63.00000 F20000.00000
G1 X131.94975 Y117.72237 Z63.00000 E0.01594 F1100.00000
G1 X131.66041 Y134.40953 Z63.00000 E0.55076 F1100.00000
G1 X124.57626 Y134.28662 Z63.00000 E0.23381 F1100.00000
G1 X124.86560 Y117.59945 Z63.00000 E0.55076 F1100.00000
G1 X126.18996 Y117.62243 Z63.00000 E0.04371 F1100.00000
G1 X131.94975 Y117.72237 Z63.00000 E0.19010 F1100.00000
G0 X131.94975 Y117.72237 Z63.00000 F20000.00000
G1 X131.60233 Y118.05794 Z63.00000 E0.01594 F1100.00000
G1 X131.32483 Y134.06211 Z63.00000 E0.52822 F1100.00000
G1 X124.92368 Y133.95104 Z63.00000 E0.21127 F1100.00000
G1 X125.20118 Y117.94687 Z63.00000 E0.52822 F1100.00000
G1 X126.18403 Y117.96393 Z63.00000 E0.03244 F1100.00000
G1 X131.60233 Y118.05794 Z63.00000 E0.17883 F1100.00000
G0 X131.60233 Y118.05794 Z63.00000 F20000.00000
G1 X131.25491 Y118.39352 Z63.00000 E0.01594 F1100.00000
G1 X130.98925 Y133.71468 Z63.00000 E0.50567 F1100.00000
G1 X125.27110 Y133.61547 Z63.00000 E0.18873 F1100.00000
G1 X125.53675 Y118.29430 Z63.00000 E0.50567 F1100.00000
G1 X126.17811 Y118.30543 Z63.00000 E0.02117 F1100.00000
G1 X131.25491 Y118.39352 Z63.00000 E0.16756 F1100.00000
G0 X131.25491 Y118.39352 Z63.00000 F20000.00000
G1 X130.90749 Y118.72909 Z63.00000 E0.01594 F1000.00000
G1 X130.65367 Y133.36726 Z63.00000 E0.48313 F1000.00000
G1 X125.61852 Y133.27989 Z63.00000 E0.16619 F1000.00000
G1 X125.87233 Y118.64172 Z63.00000 E0.48313 F1000.00000
G1 X126.17218 Y118.64692 Z63.00000 E0.00990 F1000.00000
G1 X130.90749 Y118.72909 Z63.00000 E0.15629 F1000.00000
G0 X130.90749 Y118.72909 Z63.00000 F20000.00000
G1 X130.56007 Y119.06466 Z63.00000 E0.01594 F1000.00000
G1 X130.31810 Y133.01983 Z63.00000 E0.46059 F1000.00000
G1 X125.96594 Y132.94432 Z63.00000 E0.14364 F1000.00000
G1 X126.20791 Y118.98915 Z63.00000 E0.46059 F1000.00000
G1 X130.56007 Y119.06466 Z63.00000 E0.14364 F1000.00000
G0 X130.56007 Y119.06466 Z63.00000 F20000.00000
G1 X130.21265 Y119.40024 Z63.00000 E0.01594 F1000.00000
G1 X129.98252 Y132.67241 Z63.00000 E0.43805 F1000.00000
G1 X126.31336 Y132.60875 Z63.00000 E0.12110 F1000.00000
G1 X126.54349 Y119.33657 Z63.00000 E0.43805 F1000.00000
G1 X130.21265 Y119.40024 Z63.00000 E0.12110 F1000.00000
G0 X130.21265 Y119.40024 Z63.00000 F20000.00000
G1 X129.86523 Y119.73581 Z63.00000 E0.01594 F1000.00000
G1 X129.64694 Y132.32499 Z63.00000 E0.41551 F1000.00000
G1 X126.66078 Y132.27317 Z63.00000 E0.09856 F1000.00000
G1 X126.87906 Y119.68399 Z63.00000 E0.41551 F1000.00000
G1 X129.86523 Y119.73581 Z63.00000 E0.09856 F1000.00000
G0 X129.86523 Y119.73581 Z63.00000 F20000.00000
G1 E-0.76000 F2400.00000
G1 E-0.04000 F2400.00000
; Layers: 628
G1 Z63.20000
; Move to next
G0 X150.48100 Y99.93900 Z63.20000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X150.48100 Y99.93900 Z63.20000 F20000.00000
G1 E0.80000 F1800.00000
G1 X149.56400 Y152.82500 Z63.20000 E1.74550 F2400.00000
G1 X106.04100 Y152.07001 Z63.20000 E1.43647 F2400.00000
G1 X106.95800 Y99.18400 Z63.20000 E1.74550 F2400.00000
G1 X126.67500 Y99.52600 Z63.20000 E0.65076 F2400.00000
G1 X150.48100 Y99.93900 Z63.20000 E0.78572 F2400.00000
G1 X150.59900 Y99.94100 Z63.20000 E0.00380 F2400.00000
G1 X150.43403 Y102.64804 Z63.20000 E-0.76000 F2400.00000
G1 X150.43403 Y102.64804 Z63.20000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z63.50000 F20000.00000
G0 X150.06533 Y101.06991 F20000.00000
G0 Z63.20000 F20000.00000
G0 X150.06533 Y101.06991 Z63.20000 F20000.00000
G1 E0.80000 F2400.00000
G1 X149.31018 Y100.31475 Z63.20000 E0.03524 F2400.00000
G1 X144.74165 Y100.23549 Z63.20000 E0.15078 F2400.00000
G1 X106.67580 Y138.30135 Z63.20000 E1.77650 F2400.00000
G1 X106.63669 Y140.55661 Z63.20000 E0.07443 F2400.00000
G1 X117.96081 Y151.88072 Z63.20000 E0.52849 F2400.00000
G1 X115.74808 Y151.84234 Z63.20000 E0.07303 F2400.00000
G1 X149.77498 Y117.81544 Z63.20000 E1.58800 F2400.00000
G1 X149.80839 Y115.88848 Z63.20000 E0.06360 F2400.00000
G1 X133.96851 Y100.04859 Z63.20000 E0.73923 F2400.00000
G1 X129.92322 Y99.97841 Z63.20000 E0.13351 F2400.00000
G1 X106.94181 Y122.95982 Z63.20000 E1.07252 F2400.00000
G1 X106.89363 Y125.73803 Z63.20000 E0.09169 F2400.00000
G1 X133.30245 Y152.14685 Z63.20000 E1.23247 F2400.00000
G1 X130.56655 Y152.09939 Z63.20000 E0.09030 F2400.00000
G1 X149.50897 Y133.15697 Z63.20000 E0.88402 F2400.00000
G1 X149.55145 Y130.70705 Z63.20000 E0.08086 F2400.00000
G1 X118.62686 Y99.78246 Z63.20000 E1.44322 F2400.00000
G1 X115.10474 Y99.72137 Z63.20000 E0.11625 F2400.00000
G1 X107.20782 Y107.61830 Z63.20000 E0.36854 F2400.00000
G1 X107.15058 Y110.91946 Z63.20000 E0.10895 F2400.00000
G1 X148.64410 Y152.41298 Z63.20000 E1.93646 F2400.00000
G1 X145.38501 Y152.35644 Z63.20000 E0.10757 F2400.00000
G1 X149.24295 Y148.49850 Z63.20000 E0.18005 F2400.00000
G1 X149.29450 Y145.52562 Z63.20000 E0.09812 F2400.00000
G1 X107.27905 Y103.51017 Z63.20000 E1.96082 F2400.00000
G1 X107.34082 Y99.94753 Z63.20000 E0.11758 F2400.00000
G1 X107.69550 Y99.59285 Z63.20000 E0.01655 F2400.00000
G1 X110.95604 Y99.64941 Z63.20000 E0.10761 F2400.00000
G1 X149.42297 Y138.11634 Z63.20000 E1.79522 F2400.00000
G1 X149.37596 Y140.82773 Z63.20000 E0.08949 F2400.00000
G1 X137.97578 Y152.22792 Z63.20000 E0.53204 F2400.00000
G1 X140.97328 Y152.27991 Z63.20000 E0.09893 F2400.00000
G1 X107.02211 Y118.32874 Z63.20000 E1.58447 F2400.00000
G1 X107.07481 Y115.28906 Z63.20000 E0.10032 F2400.00000
G1 X122.51398 Y99.84989 Z63.20000 E0.72053 F2400.00000
G1 X126.29767 Y99.91552 Z63.20000 E0.12488 F2400.00000
G1 X149.67992 Y123.29776 Z63.20000 E1.09123 F2400.00000
G1 X149.64197 Y125.48621 Z63.20000 E0.07223 F2400.00000
G1 X123.15731 Y151.97086 Z63.20000 E1.23601 F2400.00000
G1 X125.63163 Y152.01378 Z63.20000 E0.08166 F2400.00000
G1 X106.76516 Y133.14732 Z63.20000 E0.88048 F2400.00000
G1 X106.80880 Y130.63058 Z63.20000 E0.08306 F2400.00000
G1 X137.33243 Y100.10695 Z63.20000 E1.42451 F2400.00000
G1 X141.63934 Y100.18167 Z63.20000 E0.14215 F2400.00000
G1 X149.93686 Y108.47919 Z63.20000 E0.38724 F2400.00000
G1 X149.90798 Y110.14468 Z63.20000 E0.05497 F2400.00000
G1 X108.33885 Y151.71381 Z63.20000 E1.93999 F2400.00000
G1 X110.28998 Y151.74765 Z63.20000 E0.06440 F2400.00000
G1 X106.50822 Y147.96589 Z63.20000 E0.17649 F2400.00000
G1 X106.54279 Y145.97211 Z63.20000 E0.06580 F2400.00000
G1 X150.04099 Y102.47391 Z63.20000 E2.03002 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 629
G1 Z63.40000
; Move to next
G0 X150.59900 Y99.94100 Z63.40000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X150.59900 Y99.94100 Z63.40000 F20000.00000
G1 E0.80000 F1800.00000
G1 X149.68201 Y152.82700 Z63.40000 E1.74550 F2400.00000
G1 X105.91900 Y152.06799 Z63.40000 E1.44440 F2400.00000
G1 X106.83600 Y99.18200 Z63.40000 E1.74550 F2400.00000
G1 X126.84500 Y99.52900 Z63.40000 E0.66040 F2400.00000
G1 X150.59900 Y99.94100 Z63.40000 E0.78400 F2400.00000
G1 X126.94325 Y149.98737 Z63.40000 E-0.76000 F2400.00000
G1 X126.94325 Y149.98737 Z63.40000 E-0.04000 F2400.00000
G0 X150.55203 Y102.65004 Z63.40000 F20000.00000
G0 X125.73400 Y152.41200 Z63.40000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z63.70000 F20000.00000
G0 X125.63167 Y152.01382 F20000.00000
G0 Z63.40000 F20000.00000
G0 X125.63167 Y152.01382 Z63.40000 F20000.00000
G1 E0.80000 F2400.00000
G1 X106.64521 Y133.02736 Z63.40000 E0.88608 F2400.00000
G1 X106.68461 Y130.75477 Z63.40000 E0.07501 F2400.00000
G1 X137.33243 Y100.10696 Z63.40000 E1.43030 F2400.00000
G1 X141.63933 Y100.18166 Z63.40000 E0.14215 F2400.00000
G1 X150.05288 Y108.59521 Z63.40000 E0.39265 F2400.00000
G1 X150.02810 Y110.02456 Z63.40000 E0.04718 F2400.00000
G1 X108.33876 Y151.71390 Z63.40000 E1.94560 F2400.00000
G1 X110.29007 Y151.74774 Z63.40000 E0.06440 F2400.00000
G1 X106.38827 Y147.84594 Z63.40000 E0.18209 F2400.00000
G1 X106.41860 Y146.09630 Z63.40000 E0.05775 F2400.00000
G1 X150.16110 Y102.35380 Z63.40000 E2.04142 F2400.00000
G1 X150.18135 Y101.18592 Z63.40000 E0.03855 F2400.00000
G1 X149.31014 Y100.31471 Z63.40000 E0.04066 F2400.00000
G1 X144.74168 Y100.23547 Z63.40000 E0.15078 F2400.00000
G1 X106.55161 Y138.42554 Z63.40000 E1.78229 F2400.00000
G1 X106.51674 Y140.43665 Z63.40000 E0.06638 F2400.00000
G1 X117.96087 Y151.88078 Z63.40000 E0.53409 F2400.00000
G1 X115.74802 Y151.84240 Z63.40000 E0.07304 F2400.00000
G1 X149.89510 Y117.69532 Z63.40000 E1.59361 F2400.00000
G1 X149.92441 Y116.00450 Z63.40000 E0.05581 F2400.00000
G1 X133.96853 Y100.04861 Z63.40000 E0.74465 F2400.00000
G1 X129.92318 Y99.97845 Z63.40000 E0.13352 F2400.00000
G1 X106.81762 Y123.08401 Z63.40000 E1.07831 F2400.00000
G1 X106.77368 Y125.61807 Z63.40000 E0.08364 F2400.00000
G1 X133.30246 Y152.14686 Z63.40000 E1.23807 F2400.00000
G1 X130.56653 Y152.09941 Z63.40000 E0.09030 F2400.00000
G1 X149.62909 Y133.03685 Z63.40000 E0.88963 F2400.00000
G1 X149.66747 Y130.82308 Z63.40000 E0.07307 F2400.00000
G1 X118.62694 Y99.78254 Z63.40000 E1.44863 F2400.00000
G1 X115.10466 Y99.72146 Z63.40000 E0.11625 F2400.00000
G1 X107.08363 Y107.74248 Z63.40000 E0.37433 F2400.00000
G1 X107.03062 Y110.79950 Z63.40000 E0.10090 F2400.00000
G1 X148.64406 Y152.41293 Z63.40000 E1.94206 F2400.00000
G1 X145.38504 Y152.35641 Z63.40000 E0.10756 F2400.00000
G1 X149.36308 Y148.37837 Z63.40000 E0.18565 F2400.00000
G1 X149.41053 Y145.64166 Z63.40000 E0.09033 F2400.00000
G1 X107.15909 Y103.39021 Z63.40000 E1.97183 F2400.00000
G1 X107.21663 Y100.07172 Z63.40000 E0.10953 F2400.00000
G1 X107.69539 Y99.59296 Z63.40000 E0.02234 F2400.00000
G1 X110.95615 Y99.64951 Z63.40000 E0.10762 F2400.00000
G1 X149.53900 Y138.23237 Z63.40000 E1.80063 F2400.00000
G1 X149.49609 Y140.70761 Z63.40000 E0.08170 F2400.00000
G1 X137.97578 Y152.22791 Z63.40000 E0.53764 F2400.00000
G1 X140.97326 Y152.27990 Z63.40000 E0.09893 F2400.00000
G1 X106.90215 Y118.20879 Z63.40000 E1.59007 F2400.00000
G1 X106.95062 Y115.41325 Z63.40000 E0.09227 F2400.00000
G1 X122.51392 Y99.84995 Z63.40000 E0.72632 F2400.00000
G1 X126.29772 Y99.91557 Z63.40000 E0.12488 F2400.00000
G1 X149.79594 Y123.41379 Z63.40000 E1.09664 F2400.00000
G1 X149.76209 Y125.36608 Z63.40000 E0.06444 F2400.00000
G1 X123.15727 Y151.97091 Z63.40000 E1.24162 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 630
G0 X125.73400 Y152.41200 Z63.60000 F20000.00000
G1 E0.80000 F1800.00000
G1 X105.79700 Y152.06599 Z63.60000 E0.65802 F2400.00000
G1 X106.71400 Y99.18000 Z63.60000 E1.74550 F2400.00000
G1 X126.65100 Y99.52600 Z63.60000 E0.65802 F2400.00000
G1 X125.73400 Y152.41200 Z63.60000 E1.74550 F2400.00000
G1 X123.02496 Y152.36499 Z63.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 631
G0 X125.73400 Y152.41200 Z64.00000 F20000.00000
G0 X126.87000 Y152.43100 Z64.00000 F20000.00000
G0 X126.87000 Y152.43100 Z63.80000 F20000.00000
G0 X126.87000 Y152.43100 Z63.60000 F20000.00000
; Layers: 632
G0 X126.87000 Y152.43100 Z63.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X127.78700 Y99.54500 Z63.60000 E1.74550 F2400.00000
G1 X150.71800 Y99.94300 Z63.60000 E0.75684 F2400.00000
G1 X149.80000 Y152.82899 Z63.60000 E1.74550 F2400.00000
G1 X126.87000 Y152.43100 Z63.60000 E0.75680 F2400.00000
G1 X126.98800 Y152.43300 Z63.60000 E0.00380 F2400.00000
; Layers: 633
G0 X126.98800 Y152.43300 Z63.80000 F2400.00000
G1 X127.90500 Y99.54700 Z63.80000 E1.74550 F2400.00000
G1 X127.99700 Y99.54900 Z63.80000 E0.00304 F2400.00000
G1 X150.83600 Y99.94500 Z63.80000 E0.75380 F2400.00000
G1 X149.91800 Y152.83099 Z63.80000 E1.74550 F2400.00000
G1 X126.98800 Y152.43300 Z63.80000 E0.75680 F2400.00000
G1 X127.03497 Y149.72396 Z63.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 634
G0 X126.98800 Y152.43300 Z64.20000 F20000.00000
G0 X125.61700 Y152.41000 Z64.20000 F20000.00000
G0 X125.61700 Y152.41000 Z64.00000 F20000.00000
G0 X125.61700 Y152.41000 Z63.80000 F20000.00000
; Layers: 635
G0 X125.61700 Y152.41000 Z63.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.67500 Y152.06400 Z63.80000 E0.65818 F2400.00000
G1 X106.59200 Y99.17800 Z63.80000 E1.74550 F2400.00000
G1 X126.22100 Y99.51800 Z63.80000 E0.64785 F2400.00000
G1 X126.53400 Y99.52400 Z63.80000 E0.01033 F2400.00000
G1 X125.61700 Y152.41000 Z63.80000 E1.74550 F2400.00000
G1 X125.50000 Y152.40800 Z63.80000 E0.00377 F2400.00000
; Layers: 636
G0 X125.50000 Y152.40800 Z64.00000 F2400.00000
G1 X105.55200 Y152.06200 Z64.00000 E0.65838 F2400.00000
G1 X106.47000 Y99.17600 Z64.00000 E1.74550 F2400.00000
G1 X125.76400 Y99.51000 Z64.00000 E0.63680 F2400.00000
G1 X126.41700 Y99.52200 Z64.00000 E0.02155 F2400.00000
G1 X125.50000 Y152.40800 Z64.00000 E1.74550 F2400.00000
G1 X122.79096 Y152.36102 Z64.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 637
G0 X125.50000 Y152.40800 Z64.40000 F20000.00000
G0 X127.10600 Y152.43500 Z64.40000 F20000.00000
G0 X127.10600 Y152.43500 Z64.20000 F20000.00000
G0 X127.10600 Y152.43500 Z64.00000 F20000.00000
; Layers: 638
G0 X127.10600 Y152.43500 Z64.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X128.02299 Y99.54900 Z64.00000 E1.74550 F2400.00000
G1 X128.30901 Y99.55400 Z64.00000 E0.00944 F2400.00000
G1 X150.95399 Y99.94700 Z64.00000 E0.74740 F2400.00000
G1 X150.03600 Y152.83299 Z64.00000 E1.74550 F2400.00000
G1 X127.10600 Y152.43500 Z64.00000 E0.75680 F2400.00000
G1 X127.22300 Y152.43700 Z64.00000 E0.00377 F2400.00000
; Layers: 639
G0 X127.22300 Y152.43700 Z64.20000 F2400.00000
G1 X128.14101 Y99.55100 Z64.20000 E1.74550 F2400.00000
G1 X128.62100 Y99.56000 Z64.20000 E0.01584 F2400.00000
G1 X151.07201 Y99.94900 Z64.20000 E0.74099 F2400.00000
G1 X150.15401 Y152.83501 Z64.20000 E1.74550 F2400.00000
G1 X127.22300 Y152.43700 Z64.20000 E0.75684 F2400.00000
G1 X127.27002 Y149.72796 Z64.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 640
G0 X127.22300 Y152.43700 Z64.60000 F20000.00000
G0 X125.38300 Y152.40601 Z64.60000 F20000.00000
G0 X125.38300 Y152.40601 Z64.40000 F20000.00000
G0 X125.38300 Y152.40601 Z64.20000 F20000.00000
; Layers: 641
G0 X125.38300 Y152.40601 Z64.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.43000 Y152.05901 Z64.20000 E0.65855 F2400.00000
G1 X106.34800 Y99.17300 Z64.20000 E1.74550 F2400.00000
G1 X125.30700 Y99.50200 Z64.20000 E0.62574 F2400.00000
G1 X126.30000 Y99.52000 Z64.20000 E0.03277 F2400.00000
G1 X125.38300 Y152.40601 Z64.20000 E1.74550 F2400.00000
G1 X125.26600 Y152.40401 Z64.20000 E0.00377 F2400.00000
; Layers: 642
G0 X125.26600 Y152.40401 Z64.40000 F2400.00000
G1 X105.30800 Y152.05701 Z64.40000 E0.65871 F2400.00000
G1 X106.22500 Y99.17100 Z64.40000 E1.74550 F2400.00000
G1 X124.84900 Y99.49400 Z64.40000 E0.61468 F2400.00000
G1 X126.18300 Y99.51800 Z64.40000 E0.04403 F2400.00000
G1 X125.26600 Y152.40401 Z64.40000 E1.74550 F2400.00000
G1 X122.55696 Y152.35691 Z64.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 643
G0 X125.26600 Y152.40401 Z64.80000 F20000.00000
G0 X127.34100 Y152.44000 Z64.80000 F20000.00000
G0 X127.34100 Y152.44000 Z64.60000 F20000.00000
G0 X127.34100 Y152.44000 Z64.40000 F20000.00000
; Layers: 644
G0 X127.34100 Y152.44000 Z64.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X128.25900 Y99.55400 Z64.40000 E1.74550 F2400.00000
G1 X128.93401 Y99.56500 Z64.40000 E0.02228 F2400.00000
G1 X151.19000 Y99.95100 Z64.40000 E0.73456 F2400.00000
G1 X150.27299 Y152.83701 Z64.40000 E1.74550 F2400.00000
G1 X127.34100 Y152.44000 Z64.40000 E0.75687 F2400.00000
G1 X127.45900 Y152.44200 Z64.40000 E0.00380 F2400.00000
; Layers: 645
G0 X127.45900 Y152.44200 Z64.60000 F2400.00000
G1 X128.37700 Y99.55600 Z64.60000 E1.74550 F2400.00000
G1 X129.24600 Y99.57100 Z64.60000 E0.02868 F2400.00000
G1 X151.30800 Y99.95300 Z64.60000 E0.72816 F2400.00000
G1 X150.39101 Y152.83900 Z64.60000 E1.74550 F2400.00000
G1 X127.45900 Y152.44200 Z64.60000 E0.75687 F2400.00000
G1 X127.50602 Y149.73296 Z64.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 646
G0 X127.45900 Y152.44200 Z65.00000 F20000.00000
G0 X125.14900 Y152.40100 Z65.00000 F20000.00000
G0 X125.14900 Y152.40100 Z64.80000 F20000.00000
G0 X125.14900 Y152.40100 Z64.60000 F20000.00000
; Layers: 647
G0 X125.14900 Y152.40100 Z64.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X105.18600 Y152.05499 Z64.60000 E0.65888 F2400.00000
G1 X106.10300 Y99.16900 Z64.60000 E1.74550 F2400.00000
G1 X124.39200 Y99.48600 Z64.60000 E0.60363 F2400.00000
G1 X126.06600 Y99.51600 Z64.60000 E0.05525 F2400.00000
G1 X125.14900 Y152.40100 Z64.60000 E1.74547 F2400.00000
G1 X125.03200 Y152.39900 Z64.60000 E0.00377 F2400.00000
; Layers: 648
G0 X125.03200 Y152.39900 Z64.80000 F2400.00000
G1 X105.06400 Y152.05299 Z64.80000 E0.65904 F2400.00000
G1 X105.98100 Y99.16700 Z64.80000 E1.74550 F2400.00000
G1 X123.93500 Y99.47900 Z64.80000 E0.59257 F2400.00000
G1 X125.94900 Y99.51300 Z64.80000 E0.06647 F2400.00000
G1 X125.03200 Y152.39900 Z64.80000 E1.74550 F2400.00000
G1 X122.32296 Y152.35206 Z64.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 649
G0 X125.03200 Y152.39900 Z65.20000 F20000.00000
G0 X127.57700 Y152.44400 Z65.20000 F20000.00000
G0 X127.57700 Y152.44400 Z65.00000 F20000.00000
G0 X127.57700 Y152.44400 Z64.80000 F20000.00000
; Layers: 650
G0 X127.57700 Y152.44400 Z64.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X128.49400 Y99.55800 Z64.80000 E1.74550 F2400.00000
G1 X129.55800 Y99.57600 Z64.80000 E0.03512 F2400.00000
G1 X151.42599 Y99.95500 Z64.80000 E0.72175 F2400.00000
G1 X150.50900 Y152.84100 Z64.80000 E1.74550 F2400.00000
G1 X127.57700 Y152.44400 Z64.80000 E0.75687 F2400.00000
G1 X127.69500 Y152.44600 Z64.80000 E0.00380 F2400.00000
; Layers: 651
G0 X127.69500 Y152.44600 Z65.00000 F2400.00000
G1 X128.61200 Y99.56000 Z65.00000 E1.74550 F2400.00000
G1 X129.87000 Y99.58100 Z65.00000 E0.04152 F2400.00000
G1 X151.54401 Y99.95700 Z65.00000 E0.71535 F2400.00000
G1 X150.62700 Y152.84300 Z65.00000 E1.74550 F2400.00000
G1 X127.69500 Y152.44600 Z65.00000 E0.75687 F2400.00000
G1 X127.74197 Y149.73696 Z65.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 652
G0 X127.69500 Y152.44600 Z65.40000 F20000.00000
G0 X124.91500 Y152.39700 Z65.40000 F20000.00000
G0 X124.91500 Y152.39700 Z65.20000 F20000.00000
G0 X124.91500 Y152.39700 Z65.00000 F20000.00000
; Layers: 653
G0 X124.91500 Y152.39700 Z65.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.94200 Y152.05099 Z65.00000 E0.65921 F2400.00000
G1 X105.85900 Y99.16500 Z65.00000 E1.74550 F2400.00000
G1 X123.47700 Y99.47100 Z65.00000 E0.58148 F2400.00000
G1 X125.83200 Y99.51100 Z65.00000 E0.07773 F2400.00000
G1 X124.91500 Y152.39700 Z65.00000 E1.74550 F2400.00000
G1 X124.79800 Y152.39500 Z65.00000 E0.00377 F2400.00000
; Layers: 654
G0 X124.79800 Y152.39500 Z65.20000 F2400.00000
G1 X104.82000 Y152.04900 Z65.20000 E0.65937 F2400.00000
G1 X105.73700 Y99.16300 Z65.20000 E1.74550 F2400.00000
G1 X123.02000 Y99.46300 Z65.20000 E0.57042 F2400.00000
G1 X125.71500 Y99.50900 Z65.20000 E0.08895 F2400.00000
G1 X124.79800 Y152.39500 Z65.20000 E1.74550 F2400.00000
G1 X122.08896 Y152.34809 Z65.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 655
G0 X124.79800 Y152.39500 Z65.60000 F20000.00000
G0 X127.81300 Y152.44800 Z65.60000 F20000.00000
G0 X127.81300 Y152.44800 Z65.40000 F20000.00000
G0 X127.81300 Y152.44800 Z65.20000 F20000.00000
; Layers: 656
G0 X127.81300 Y152.44800 Z65.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X128.73000 Y99.56200 Z65.20000 E1.74550 F2400.00000
G1 X130.18201 Y99.58700 Z65.20000 E0.04792 F2400.00000
G1 X151.66200 Y99.95900 Z65.20000 E0.70895 F2400.00000
G1 X150.74500 Y152.84500 Z65.20000 E1.74550 F2400.00000
G1 X127.81300 Y152.44800 Z65.20000 E0.75687 F2400.00000
G1 X127.93100 Y152.45000 Z65.20000 E0.00380 F2400.00000
; Layers: 657
G0 X127.93100 Y152.45000 Z65.40000 F2400.00000
G1 X128.84801 Y99.56400 Z65.40000 E1.74550 F2400.00000
G1 X130.49400 Y99.59200 Z65.40000 E0.05433 F2400.00000
G1 X151.78000 Y99.96200 Z65.40000 E0.70254 F2400.00000
G1 X150.86301 Y152.84700 Z65.40000 E1.74547 F2400.00000
G1 X127.93100 Y152.45000 Z65.40000 E0.75687 F2400.00000
G1 X127.97797 Y149.74096 Z65.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 658
G0 X127.93100 Y152.45000 Z65.80000 F20000.00000
G0 X124.68000 Y152.39301 Z65.80000 F20000.00000
G0 X124.68000 Y152.39301 Z65.60000 F20000.00000
G0 X124.68000 Y152.39301 Z65.40000 F20000.00000
; Layers: 659
G0 X124.68000 Y152.39301 Z65.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.69800 Y152.04700 Z65.40000 E0.65950 F2400.00000
G1 X105.61500 Y99.16100 Z65.40000 E1.74550 F2400.00000
G1 X122.56300 Y99.45500 Z65.40000 E0.55937 F2400.00000
G1 X125.59800 Y99.50700 Z65.40000 E0.10017 F2400.00000
G1 X124.68000 Y152.39301 Z65.40000 E1.74550 F2400.00000
G1 X124.56300 Y152.39101 Z65.40000 E0.00377 F2400.00000
; Layers: 660
G0 X124.56300 Y152.39101 Z65.60000 F2400.00000
G1 X104.57500 Y152.04500 Z65.60000 E0.65970 F2400.00000
G1 X105.49300 Y99.15900 Z65.60000 E1.74550 F2400.00000
G1 X122.10600 Y99.44700 Z65.60000 E0.54831 F2400.00000
G1 X125.48100 Y99.50500 Z65.60000 E0.11139 F2400.00000
G1 X124.56300 Y152.39101 Z65.60000 E1.74550 F2400.00000
G1 X121.85396 Y152.34411 Z65.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 661
G0 X124.56300 Y152.39101 Z66.00000 F20000.00000
G0 X128.04900 Y152.45200 Z66.00000 F20000.00000
G0 X128.04900 Y152.45200 Z65.80000 F20000.00000
G0 X128.04900 Y152.45200 Z65.60000 F20000.00000
; Layers: 662
G0 X128.04900 Y152.45200 Z65.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X128.96600 Y99.56600 Z65.60000 E1.74550 F2400.00000
G1 X130.80701 Y99.59800 Z65.60000 E0.06076 F2400.00000
G1 X151.89799 Y99.96400 Z65.60000 E0.69611 F2400.00000
G1 X150.98100 Y152.85001 Z65.60000 E1.74550 F2400.00000
G1 X128.04900 Y152.45200 Z65.60000 E0.75687 F2400.00000
G1 X128.16701 Y152.45399 Z65.60000 E0.00380 F2400.00000
; Layers: 663
G0 X128.16701 Y152.45399 Z65.80000 F2400.00000
G1 X129.08400 Y99.56800 Z65.80000 E1.74550 F2400.00000
G1 X131.11900 Y99.60300 Z65.80000 E0.06717 F2400.00000
G1 X152.01601 Y99.96600 Z65.80000 E0.68971 F2400.00000
G1 X151.09900 Y152.85201 Z65.80000 E1.74550 F2400.00000
G1 X128.16701 Y152.45399 Z65.80000 E0.75687 F2400.00000
G1 X128.21398 Y149.74495 Z65.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 664
G0 X128.16701 Y152.45399 Z66.20000 F20000.00000
G0 X124.44600 Y152.38901 Z66.20000 F20000.00000
G0 X124.44600 Y152.38901 Z66.00000 F20000.00000
G0 X124.44600 Y152.38901 Z65.80000 F20000.00000
; Layers: 665
G0 X124.44600 Y152.38901 Z65.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.45300 Y152.04300 Z65.80000 E0.65987 F2400.00000
G1 X105.37100 Y99.15700 Z65.80000 E1.74550 F2400.00000
G1 X121.64800 Y99.43900 Z65.80000 E0.53722 F2400.00000
G1 X125.36400 Y99.50300 Z65.80000 E0.12265 F2400.00000
G1 X124.44600 Y152.38901 Z65.80000 E1.74550 F2400.00000
G1 X124.32900 Y152.38699 Z65.80000 E0.00377 F2400.00000
; Layers: 666
G0 X124.32900 Y152.38699 Z66.00000 F2400.00000
G1 X104.33100 Y152.03999 Z66.00000 E0.66003 F2400.00000
G1 X105.24900 Y99.15400 Z66.00000 E1.74550 F2400.00000
G1 X121.19100 Y99.43100 Z66.00000 E0.52617 F2400.00000
G1 X125.24700 Y99.50100 Z66.00000 E0.13387 F2400.00000
G1 X124.32900 Y152.38699 Z66.00000 E1.74550 F2400.00000
G1 X121.61996 Y152.33999 Z66.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 667
G0 X124.32900 Y152.38699 Z66.40000 F20000.00000
G0 X128.28400 Y152.45599 Z66.40000 F20000.00000
G0 X128.28400 Y152.45599 Z66.20000 F20000.00000
G0 X128.28400 Y152.45599 Z66.00000 F20000.00000
; Layers: 668
G0 X128.28400 Y152.45599 Z66.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X129.20200 Y99.57000 Z66.00000 E1.74550 F2400.00000
G1 X131.43100 Y99.60900 Z66.00000 E0.07357 F2400.00000
G1 X152.13499 Y99.96800 Z66.00000 E0.68333 F2400.00000
G1 X151.21700 Y152.85400 Z66.00000 E1.74550 F2400.00000
G1 X128.28400 Y152.45599 Z66.00000 E0.75690 F2400.00000
G1 X128.40199 Y152.45799 Z66.00000 E0.00380 F2400.00000
; Layers: 669
G0 X128.40199 Y152.45799 Z66.20000 F2400.00000
G1 X129.32001 Y99.57200 Z66.20000 E1.74550 F2400.00000
G1 X131.74300 Y99.61400 Z66.20000 E0.07997 F2400.00000
G1 X152.25301 Y99.97000 Z66.20000 E0.67693 F2400.00000
G1 X151.33501 Y152.85600 Z66.20000 E1.74550 F2400.00000
G1 X128.40199 Y152.45799 Z66.20000 E0.75690 F2400.00000
G1 X128.44902 Y149.74895 Z66.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 670
G0 X128.40199 Y152.45799 Z66.60000 F20000.00000
G0 X124.21200 Y152.38499 Z66.60000 F20000.00000
G0 X124.21200 Y152.38499 Z66.40000 F20000.00000
G0 X124.21200 Y152.38499 Z66.20000 F20000.00000
; Layers: 671
G0 X124.21200 Y152.38499 Z66.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X104.20900 Y152.03799 Z66.20000 E0.66020 F2400.00000
G1 X105.12600 Y99.15200 Z66.20000 E1.74550 F2400.00000
G1 X120.73400 Y99.42300 Z66.20000 E0.51514 F2400.00000
G1 X125.13000 Y99.49900 Z66.20000 E0.14509 F2400.00000
G1 X124.21200 Y152.38499 Z66.20000 E1.74550 F2400.00000
G1 X124.09500 Y152.38300 Z66.20000 E0.00377 F2400.00000
; Layers: 672
G0 X124.09500 Y152.38300 Z66.40000 F2400.00000
G1 X104.08700 Y152.03600 Z66.40000 E0.66036 F2400.00000
G1 X105.00400 Y99.15000 Z66.40000 E1.74550 F2400.00000
G1 X120.27600 Y99.41500 Z66.40000 E0.50405 F2400.00000
G1 X125.01300 Y99.49700 Z66.40000 E0.15634 F2400.00000
G1 X124.09500 Y152.38300 Z66.40000 E1.74550 F2400.00000
G1 X121.38596 Y152.33601 Z66.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 673
G0 X124.09500 Y152.38300 Z66.80000 F20000.00000
G0 X128.52000 Y152.46001 Z66.80000 F20000.00000
G0 X128.52000 Y152.46001 Z66.60000 F20000.00000
G0 X128.52000 Y152.46001 Z66.40000 F20000.00000
; Layers: 674
G0 X128.52000 Y152.46001 Z66.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X129.43700 Y99.57400 Z66.40000 E1.74550 F2400.00000
G1 X132.05499 Y99.61900 Z66.40000 E0.08641 F2400.00000
G1 X152.37100 Y99.97200 Z66.40000 E0.67053 F2400.00000
G1 X151.45300 Y152.85800 Z66.40000 E1.74550 F2400.00000
G1 X128.52000 Y152.46001 Z66.40000 E0.75690 F2400.00000
G1 X128.63800 Y152.46201 Z66.40000 E0.00380 F2400.00000
; Layers: 675
G0 X128.63800 Y152.46201 Z66.60000 F2400.00000
G1 X129.55499 Y99.57600 Z66.60000 E1.74550 F2400.00000
G1 X132.36700 Y99.62500 Z66.60000 E0.09281 F2400.00000
G1 X152.48900 Y99.97400 Z66.60000 E0.66413 F2400.00000
G1 X151.57100 Y152.86000 Z66.60000 E1.74550 F2400.00000
G1 X128.63800 Y152.46201 Z66.60000 E0.75690 F2400.00000
G1 X128.68497 Y149.75297 Z66.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 676
G0 X128.63800 Y152.46201 Z67.00000 F20000.00000
G0 X123.97800 Y152.38100 Z67.00000 F20000.00000
G0 X123.97800 Y152.38100 Z66.80000 F20000.00000
G0 X123.97800 Y152.38100 Z66.60000 F20000.00000
; Layers: 677
G0 X123.97800 Y152.38100 Z66.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.96500 Y152.03400 Z66.60000 E0.66053 F2400.00000
G1 X104.88200 Y99.14800 Z66.60000 E1.74550 F2400.00000
G1 X119.81900 Y99.40700 Z66.60000 E0.49299 F2400.00000
G1 X124.89600 Y99.49500 Z66.60000 E0.16757 F2400.00000
G1 X123.97800 Y152.38100 Z66.60000 E1.74550 F2400.00000
G1 X123.86100 Y152.37900 Z66.60000 E0.00377 F2400.00000
; Layers: 678
G0 X123.86100 Y152.37900 Z66.80000 F2400.00000
G1 X103.84300 Y152.03200 Z66.80000 E0.66069 F2400.00000
G1 X104.76000 Y99.14600 Z66.80000 E1.74550 F2400.00000
G1 X119.36200 Y99.39900 Z66.80000 E0.48194 F2400.00000
G1 X124.77900 Y99.49300 Z66.80000 E0.17879 F2400.00000
G1 X123.86100 Y152.37900 Z66.80000 E1.74550 F2400.00000
G1 X121.15196 Y152.33204 Z66.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 679
G0 X123.86100 Y152.37900 Z67.20000 F20000.00000
G0 X128.75600 Y152.46400 Z67.20000 F20000.00000
G0 X128.75600 Y152.46400 Z67.00000 F20000.00000
G0 X128.75600 Y152.46400 Z66.80000 F20000.00000
; Layers: 680
G0 X128.75600 Y152.46400 Z66.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X129.67300 Y99.57800 Z66.80000 E1.74550 F2400.00000
G1 X132.67999 Y99.63000 Z66.80000 E0.09925 F2400.00000
G1 X152.60699 Y99.97600 Z66.80000 E0.65769 F2400.00000
G1 X151.69000 Y152.86200 Z66.80000 E1.74550 F2400.00000
G1 X128.75600 Y152.46400 Z66.80000 E0.75694 F2400.00000
G1 X128.87399 Y152.46600 Z66.80000 E0.00380 F2400.00000
; Layers: 681
G0 X128.87399 Y152.46600 Z67.00000 F2400.00000
G1 X129.79100 Y99.58000 Z67.00000 E1.74550 F2400.00000
G1 X132.99200 Y99.63600 Z67.00000 E0.10565 F2400.00000
G1 X152.72501 Y99.97800 Z67.00000 E0.65129 F2400.00000
G1 X151.80800 Y152.86400 Z67.00000 E1.74550 F2400.00000
G1 X128.87399 Y152.46600 Z67.00000 E0.75694 F2400.00000
G1 X128.92097 Y149.75696 Z67.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 682
G0 X128.87399 Y152.46600 Z67.40000 F20000.00000
G0 X123.74400 Y152.37700 Z67.40000 F20000.00000
G0 X123.74400 Y152.37700 Z67.20000 F20000.00000
G0 X123.74400 Y152.37700 Z67.00000 F20000.00000
; Layers: 683
G0 X123.74400 Y152.37700 Z67.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.72100 Y152.03000 Z67.00000 E0.66086 F2400.00000
G1 X104.63800 Y99.14400 Z67.00000 E1.74550 F2400.00000
G1 X118.90400 Y99.39100 Z67.00000 E0.47085 F2400.00000
G1 X124.66200 Y99.49100 Z67.00000 E0.19004 F2400.00000
G1 X123.74400 Y152.37700 Z67.00000 E1.74550 F2400.00000
G1 X123.62700 Y152.37500 Z67.00000 E0.00377 F2400.00000
; Layers: 684
G0 X123.62700 Y152.37500 Z67.20000 F2400.00000
G1 X103.59800 Y152.02800 Z67.20000 E0.66106 F2400.00000
G1 X104.51600 Y99.14200 Z67.20000 E1.74550 F2400.00000
G1 X118.44700 Y99.38300 Z67.20000 E0.45979 F2400.00000
G1 X124.54400 Y99.48900 Z67.20000 E0.20123 F2400.00000
G1 X123.62700 Y152.37500 Z67.20000 E1.74550 F2400.00000
G1 X120.91796 Y152.32807 Z67.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 685
G0 X123.62700 Y152.37500 Z67.60000 F20000.00000
G0 X128.99200 Y152.46800 Z67.60000 F20000.00000
G0 X128.99200 Y152.46800 Z67.40000 F20000.00000
G0 X128.99200 Y152.46800 Z67.20000 F20000.00000
; Layers: 686
G0 X128.99200 Y152.46800 Z67.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X129.90900 Y99.58200 Z67.20000 E1.74550 F2400.00000
G1 X133.30400 Y99.64100 Z67.20000 E0.11205 F2400.00000
G1 X152.84300 Y99.98000 Z67.20000 E0.64488 F2400.00000
G1 X151.92599 Y152.86600 Z67.20000 E1.74550 F2400.00000
G1 X128.99200 Y152.46800 Z67.20000 E0.75694 F2400.00000
G1 X129.11000 Y152.47000 Z67.20000 E0.00380 F2400.00000
; Layers: 687
G0 X129.11000 Y152.47000 Z67.40000 F2400.00000
G1 X130.02699 Y99.58400 Z67.40000 E1.74550 F2400.00000
G1 X133.61600 Y99.64600 Z67.40000 E0.11845 F2400.00000
G1 X152.96100 Y99.98200 Z67.40000 E0.63848 F2400.00000
G1 X152.04401 Y152.86800 Z67.40000 E1.74550 F2400.00000
G1 X129.11000 Y152.47000 Z67.40000 E0.75694 F2400.00000
G1 X129.15697 Y149.76096 Z67.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 688
G0 X129.11000 Y152.47000 Z67.80000 F20000.00000
G0 X123.51000 Y152.37300 Z67.80000 F20000.00000
G0 X123.51000 Y152.37300 Z67.60000 F20000.00000
G0 X123.51000 Y152.37300 Z67.40000 F20000.00000
; Layers: 689
G0 X123.51000 Y152.37300 Z67.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.47600 Y152.02600 Z67.40000 E0.66122 F2400.00000
G1 X104.39400 Y99.14000 Z67.40000 E1.74550 F2400.00000
G1 X117.99000 Y99.37500 Z67.40000 E0.44874 F2400.00000
G1 X124.42700 Y99.48700 Z67.40000 E0.21245 F2400.00000
G1 X123.51000 Y152.37300 Z67.40000 E1.74550 F2400.00000
G1 X123.39300 Y152.37100 Z67.40000 E0.00377 F2400.00000
; Layers: 690
G0 X123.39300 Y152.37100 Z67.60000 F2400.00000
G1 X103.35400 Y152.02299 Z67.60000 E0.66139 F2400.00000
G1 X104.27200 Y99.13700 Z67.60000 E1.74550 F2400.00000
G1 X117.53300 Y99.36700 Z67.60000 E0.43768 F2400.00000
G1 X124.31000 Y99.48500 Z67.60000 E0.22367 F2400.00000
G1 X123.39300 Y152.37100 Z67.60000 E1.74550 F2400.00000
G1 X120.68396 Y152.32396 Z67.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 691
G0 X123.39300 Y152.37100 Z68.00000 F20000.00000
G0 X129.22701 Y152.47200 Z68.00000 F20000.00000
G0 X129.22701 Y152.47200 Z67.80000 F20000.00000
G0 X129.22701 Y152.47200 Z67.60000 F20000.00000
; Layers: 692
G0 X129.22701 Y152.47200 Z67.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X130.14500 Y99.58600 Z67.60000 E1.74550 F2400.00000
G1 X133.92799 Y99.65200 Z67.60000 E0.12486 F2400.00000
G1 X153.07899 Y99.98400 Z67.60000 E0.63208 F2400.00000
G1 X152.16200 Y152.87000 Z67.60000 E1.74550 F2400.00000
G1 X129.22701 Y152.47200 Z67.60000 E0.75697 F2400.00000
G1 X129.34500 Y152.47400 Z67.60000 E0.00380 F2400.00000
; Layers: 693
G0 X129.34500 Y152.47400 Z67.80000 F2400.00000
G1 X130.26300 Y99.58800 Z67.80000 E1.74550 F2400.00000
G1 X134.24001 Y99.65700 Z67.80000 E0.13126 F2400.00000
G1 X153.19701 Y99.98600 Z67.80000 E0.62568 F2400.00000
G1 X152.28000 Y152.87199 Z67.80000 E1.74550 F2400.00000
G1 X129.34500 Y152.47400 Z67.80000 E0.75697 F2400.00000
G1 X129.39202 Y149.76496 Z67.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 694
G0 X129.34500 Y152.47400 Z68.20000 F20000.00000
G0 X123.27600 Y152.36900 Z68.20000 F20000.00000
G0 X123.27600 Y152.36900 Z68.00000 F20000.00000
G0 X123.27600 Y152.36900 Z67.80000 F20000.00000
; Layers: 695
G0 X123.27600 Y152.36900 Z67.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X103.23200 Y152.02100 Z67.80000 E0.66155 F2400.00000
G1 X104.14900 Y99.13500 Z67.80000 E1.74550 F2400.00000
G1 X117.07500 Y99.36000 Z67.80000 E0.42662 F2400.00000
G1 X124.19300 Y99.48300 Z67.80000 E0.23493 F2400.00000
G1 X123.27600 Y152.36900 Z67.80000 E1.74550 F2400.00000
G1 X123.15900 Y152.36700 Z67.80000 E0.00377 F2400.00000
; Layers: 696
G0 X123.15900 Y152.36700 Z68.00000 F2400.00000
G1 X103.11000 Y152.01900 Z68.00000 E0.66172 F2400.00000
G1 X104.02700 Y99.13300 Z68.00000 E1.74550 F2400.00000
G1 X116.61800 Y99.35200 Z68.00000 E0.41557 F2400.00000
G1 X124.07600 Y99.48100 Z68.00000 E0.24615 F2400.00000
G1 X123.15900 Y152.36700 Z68.00000 E1.74550 F2400.00000
G1 X120.44996 Y152.31998 Z68.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 697
G0 X123.15900 Y152.36700 Z68.40000 F20000.00000
G0 X129.46300 Y152.47600 Z68.40000 F20000.00000
G0 X129.46300 Y152.47600 Z68.20000 F20000.00000
G0 X129.46300 Y152.47600 Z68.00000 F20000.00000
; Layers: 698
G0 X129.46300 Y152.47600 Z68.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X130.38000 Y99.59000 Z68.00000 E1.74550 F2400.00000
G1 X134.55299 Y99.66300 Z68.00000 E0.13773 F2400.00000
G1 X153.31500 Y99.98800 Z68.00000 E0.61924 F2400.00000
G1 X152.39799 Y152.87399 Z68.00000 E1.74550 F2400.00000
G1 X129.46300 Y152.47600 Z68.00000 E0.75697 F2400.00000
G1 X129.58099 Y152.47800 Z68.00000 E0.00380 F2400.00000
; Layers: 699
G0 X129.58099 Y152.47800 Z68.20000 F2400.00000
G1 X130.49800 Y99.59200 Z68.20000 E1.74550 F2400.00000
G1 X134.86501 Y99.66800 Z68.20000 E0.14413 F2400.00000
G1 X153.43300 Y99.99000 Z68.20000 E0.61284 F2400.00000
G1 X152.51601 Y152.87601 Z68.20000 E1.74550 F2400.00000
G1 X129.58099 Y152.47800 Z68.20000 E0.75697 F2400.00000
G1 X129.62797 Y149.76896 Z68.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 700
G0 X129.58099 Y152.47800 Z68.60000 F20000.00000
G0 X123.04200 Y152.36501 Z68.60000 F20000.00000
G0 X123.04200 Y152.36501 Z68.40000 F20000.00000
G0 X123.04200 Y152.36501 Z68.20000 F20000.00000
; Layers: 701
G0 X123.04200 Y152.36501 Z68.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.98800 Y152.01700 Z68.20000 E0.66188 F2400.00000
G1 X103.90500 Y99.13100 Z68.20000 E1.74550 F2400.00000
G1 X116.16100 Y99.34400 Z68.20000 E0.40451 F2400.00000
G1 X123.95900 Y99.47900 Z68.20000 E0.25737 F2400.00000
G1 X123.04200 Y152.36501 Z68.20000 E1.74550 F2400.00000
G1 X122.92500 Y152.36301 Z68.20000 E0.00377 F2400.00000
; Layers: 702
G0 X122.92500 Y152.36301 Z68.40000 F2400.00000
G1 X102.86600 Y152.01500 Z68.40000 E0.66205 F2400.00000
G1 X103.78300 Y99.12900 Z68.40000 E1.74550 F2400.00000
G1 X115.70300 Y99.33600 Z68.40000 E0.39342 F2400.00000
G1 X123.84200 Y99.47700 Z68.40000 E0.26863 F2400.00000
G1 X122.92500 Y152.36301 Z68.40000 E1.74550 F2400.00000
G1 X120.21596 Y152.31601 Z68.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 703
G0 X122.92500 Y152.36301 Z68.80000 F20000.00000
G0 X129.69901 Y152.48000 Z68.80000 F20000.00000
G0 X129.69901 Y152.48000 Z68.60000 F20000.00000
G0 X129.69901 Y152.48000 Z68.40000 F20000.00000
; Layers: 704
G0 X129.69901 Y152.48000 Z68.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X130.61600 Y99.59400 Z68.40000 E1.74550 F2400.00000
G1 X135.17700 Y99.67400 Z68.40000 E0.15054 F2400.00000
G1 X153.55200 Y99.99200 Z68.40000 E0.60647 F2400.00000
G1 X152.63400 Y152.87801 Z68.40000 E1.74550 F2400.00000
G1 X129.69901 Y152.48000 Z68.40000 E0.75697 F2400.00000
G1 X129.81700 Y152.48199 Z68.40000 E0.00380 F2400.00000
; Layers: 705
G0 X129.81700 Y152.48199 Z68.60000 F2400.00000
G1 X130.73399 Y99.59600 Z68.60000 E1.74550 F2400.00000
G1 X135.48900 Y99.67900 Z68.60000 E0.15694 F2400.00000
G1 X153.67000 Y99.99400 Z68.60000 E0.60006 F2400.00000
G1 X152.75200 Y152.88000 Z68.60000 E1.74550 F2400.00000
G1 X129.81700 Y152.48199 Z68.60000 E0.75697 F2400.00000
G1 X129.86397 Y149.77295 Z68.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 706
G0 X129.81700 Y152.48199 Z69.00000 F20000.00000
G0 X122.80800 Y152.36099 Z69.00000 F20000.00000
G0 X122.80800 Y152.36099 Z68.80000 F20000.00000
G0 X122.80800 Y152.36099 Z68.60000 F20000.00000
; Layers: 707
G0 X122.80800 Y152.36099 Z68.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.74400 Y152.01300 Z68.60000 E0.66221 F2400.00000
G1 X103.66100 Y99.12700 Z68.60000 E1.74550 F2400.00000
G1 X115.24600 Y99.32800 Z68.60000 E0.38236 F2400.00000
G1 X123.72500 Y99.47500 Z68.60000 E0.27985 F2400.00000
G1 X122.80800 Y152.36099 Z68.60000 E1.74550 F2400.00000
G1 X122.69100 Y152.35899 Z68.60000 E0.00377 F2400.00000
; Layers: 708
G0 X122.69100 Y152.35899 Z68.80000 F2400.00000
G1 X102.62200 Y152.01100 Z68.80000 E0.66238 F2400.00000
G1 X103.53900 Y99.12500 Z68.80000 E1.74550 F2400.00000
G1 X114.78900 Y99.32000 Z68.80000 E0.37131 F2400.00000
G1 X123.60800 Y99.47300 Z68.80000 E0.29107 F2400.00000
G1 X122.69100 Y152.35899 Z68.80000 E1.74550 F2400.00000
G1 X119.98196 Y152.31202 Z68.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 709
G0 X122.69100 Y152.35899 Z69.20000 F20000.00000
G0 X129.93500 Y152.48500 Z69.20000 F20000.00000
G0 X129.93500 Y152.48500 Z69.00000 F20000.00000
G0 X129.93500 Y152.48500 Z68.80000 F20000.00000
; Layers: 710
G0 X129.93500 Y152.48500 Z68.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X130.85201 Y99.59900 Z68.80000 E1.74550 F2400.00000
G1 X135.80099 Y99.68400 Z68.80000 E0.16334 F2400.00000
G1 X153.78799 Y99.99600 Z68.80000 E0.59366 F2400.00000
G1 X152.87000 Y152.88200 Z68.80000 E1.74550 F2400.00000
G1 X129.93500 Y152.48500 Z68.80000 E0.75697 F2400.00000
G1 X130.05299 Y152.48700 Z68.80000 E0.00380 F2400.00000
; Layers: 711
G0 X130.05299 Y152.48700 Z69.00000 F2400.00000
G1 X130.97000 Y99.60100 Z69.00000 E1.74550 F2400.00000
G1 X136.11301 Y99.69000 Z69.00000 E0.16974 F2400.00000
G1 X153.90601 Y99.99800 Z69.00000 E0.58726 F2400.00000
G1 X152.98801 Y152.88400 Z69.00000 E1.74550 F2400.00000
G1 X130.05299 Y152.48700 Z69.00000 E0.75697 F2400.00000
G1 X130.09997 Y149.77796 Z69.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 712
G0 X130.05299 Y152.48700 Z69.40000 F20000.00000
G0 X122.57400 Y152.35699 Z69.40000 F20000.00000
G0 X122.57400 Y152.35699 Z69.20000 F20000.00000
G0 X122.57400 Y152.35699 Z69.00000 F20000.00000
; Layers: 713
G0 X122.57400 Y152.35699 Z69.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.49900 Y152.00900 Z69.00000 E0.66257 F2400.00000
G1 X103.41700 Y99.12300 Z69.00000 E1.74550 F2400.00000
G1 X114.33100 Y99.31200 Z69.00000 E0.36022 F2400.00000
G1 X123.49100 Y99.47100 Z69.00000 E0.30233 F2400.00000
G1 X122.57400 Y152.35699 Z69.00000 E1.74550 F2400.00000
G1 X122.45700 Y152.35500 Z69.00000 E0.00377 F2400.00000
; Layers: 714
G0 X122.45700 Y152.35500 Z69.20000 F2400.00000
G1 X102.37700 Y152.00700 Z69.20000 E0.66274 F2400.00000
G1 X103.29500 Y99.12100 Z69.20000 E1.74550 F2400.00000
G1 X113.87400 Y99.30400 Z69.20000 E0.34916 F2400.00000
G1 X123.37400 Y99.46900 Z69.20000 E0.31355 F2400.00000
G1 X122.45700 Y152.35500 Z69.20000 E1.74550 F2400.00000
G1 X119.74796 Y152.30805 Z69.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 715
G0 X122.45700 Y152.35500 Z69.60000 F20000.00000
G0 X130.17101 Y152.48900 Z69.60000 F20000.00000
G0 X130.17101 Y152.48900 Z69.40000 F20000.00000
G0 X130.17101 Y152.48900 Z69.20000 F20000.00000
; Layers: 716
G0 X130.17101 Y152.48900 Z69.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.08800 Y99.60300 Z69.20000 E1.74550 F2400.00000
G1 X136.42500 Y99.69500 Z69.20000 E0.17615 F2400.00000
G1 X154.02400 Y100.00000 Z69.20000 E0.58085 F2400.00000
G1 X153.10699 Y152.88600 Z69.20000 E1.74550 F2400.00000
G1 X130.17101 Y152.48900 Z69.20000 E0.75700 F2400.00000
G1 X130.28799 Y152.49100 Z69.20000 E0.00377 F2400.00000
; Layers: 717
G0 X130.28799 Y152.49100 Z69.40000 F2400.00000
G1 X131.20599 Y99.60500 Z69.40000 E1.74550 F2400.00000
G1 X136.73801 Y99.70100 Z69.40000 E0.18258 F2400.00000
G1 X154.14200 Y100.00200 Z69.40000 E0.57442 F2400.00000
G1 X153.22501 Y152.88800 Z69.40000 E1.74550 F2400.00000
G1 X130.28799 Y152.49100 Z69.40000 E0.75703 F2400.00000
G1 X130.33502 Y149.78196 Z69.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 718
G0 X130.28799 Y152.49100 Z69.80000 F20000.00000
G0 X122.34000 Y152.35300 Z69.80000 F20000.00000
G0 X122.34000 Y152.35300 Z69.60000 F20000.00000
G0 X122.34000 Y152.35300 Z69.40000 F20000.00000
; Layers: 719
G0 X122.34000 Y152.35300 Z69.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.25500 Y152.00400 Z69.40000 E0.66291 F2400.00000
G1 X103.17200 Y99.11800 Z69.40000 E1.74550 F2400.00000
G1 X113.41700 Y99.29600 Z69.40000 E0.33814 F2400.00000
G1 X123.25700 Y99.46700 Z69.40000 E0.32477 F2400.00000
G1 X122.34000 Y152.35300 Z69.40000 E1.74550 F2400.00000
G1 X122.22300 Y152.35100 Z69.40000 E0.00377 F2400.00000
; Layers: 720
G0 X122.22300 Y152.35100 Z69.60000 F2400.00000
G1 X102.13300 Y152.00200 Z69.60000 E0.66307 F2400.00000
G1 X103.05000 Y99.11600 Z69.60000 E1.74550 F2400.00000
G1 X112.96000 Y99.28800 Z69.60000 E0.32708 F2400.00000
G1 X123.14000 Y99.46500 Z69.60000 E0.33599 F2400.00000
G1 X122.22300 Y152.35100 Z69.60000 E1.74550 F2400.00000
G1 X119.51396 Y152.30394 Z69.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 721
G0 X122.22300 Y152.35100 Z70.00000 F20000.00000
G0 X130.40601 Y152.49300 Z70.00000 F20000.00000
G0 X130.40601 Y152.49300 Z69.80000 F20000.00000
G0 X130.40601 Y152.49300 Z69.60000 F20000.00000
; Layers: 722
G0 X130.40601 Y152.49300 Z69.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.32401 Y99.60700 Z69.60000 E1.74550 F2400.00000
G1 X137.05000 Y99.70600 Z69.60000 E0.18899 F2400.00000
G1 X154.25999 Y100.00500 Z69.60000 E0.56802 F2400.00000
G1 X153.34300 Y152.89101 Z69.60000 E1.74550 F2400.00000
G1 X130.40601 Y152.49300 Z69.60000 E0.75703 F2400.00000
G1 X130.52400 Y152.49500 Z69.60000 E0.00380 F2400.00000
; Layers: 723
G0 X130.52400 Y152.49500 Z69.80000 F2400.00000
G1 X131.44099 Y99.60900 Z69.80000 E1.74550 F2400.00000
G1 X137.36200 Y99.71100 Z69.80000 E0.19542 F2400.00000
G1 X154.37801 Y100.00700 Z69.80000 E0.56161 F2400.00000
G1 X153.46100 Y152.89301 Z69.80000 E1.74550 F2400.00000
G1 X130.52400 Y152.49500 Z69.80000 E0.75703 F2400.00000
G1 X130.57097 Y149.78595 Z69.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 724
G0 X130.52400 Y152.49500 Z70.20000 F20000.00000
G0 X122.10600 Y152.34900 Z70.20000 F20000.00000
G0 X122.10600 Y152.34900 Z70.00000 F20000.00000
G0 X122.10600 Y152.34900 Z69.80000 F20000.00000
; Layers: 725
G0 X122.10600 Y152.34900 Z69.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X102.01100 Y152.00000 Z69.80000 E0.66324 F2400.00000
G1 X102.92800 Y99.11400 Z69.80000 E1.74550 F2400.00000
G1 X112.50200 Y99.28000 Z69.80000 E0.31599 F2400.00000
G1 X123.02300 Y99.46300 Z69.80000 E0.34725 F2400.00000
G1 X122.10600 Y152.34900 Z69.80000 E1.74550 F2400.00000
G1 X121.98900 Y152.34700 Z69.80000 E0.00377 F2400.00000
; Layers: 726
G0 X121.98900 Y152.34700 Z70.00000 F2400.00000
G1 X101.88900 Y151.99800 Z70.00000 E0.66340 F2400.00000
G1 X102.80600 Y99.11200 Z70.00000 E1.74550 F2400.00000
G1 X112.04500 Y99.27200 Z70.00000 E0.30493 F2400.00000
G1 X122.90600 Y99.46100 Z70.00000 E0.35847 F2400.00000
G1 X121.98900 Y152.34700 Z70.00000 E1.74550 F2400.00000
G1 X119.27996 Y152.29996 Z70.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 727
G0 X121.98900 Y152.34700 Z70.40000 F20000.00000
G0 X130.64200 Y152.49699 Z70.40000 F20000.00000
G0 X130.64200 Y152.49699 Z70.20000 F20000.00000
G0 X130.64200 Y152.49699 Z70.00000 F20000.00000
; Layers: 728
G0 X130.64200 Y152.49699 Z70.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.55901 Y99.61100 Z70.00000 E1.74550 F2400.00000
G1 X137.67400 Y99.71700 Z70.00000 E0.20182 F2400.00000
G1 X154.49600 Y100.00900 Z70.00000 E0.55521 F2400.00000
G1 X153.57899 Y152.89500 Z70.00000 E1.74550 F2400.00000
G1 X130.64200 Y152.49699 Z70.00000 E0.75703 F2400.00000
G1 X130.75999 Y152.49899 Z70.00000 E0.00380 F2400.00000
; Layers: 729
G0 X130.75999 Y152.49899 Z70.20000 F2400.00000
G1 X131.67700 Y99.61300 Z70.20000 E1.74550 F2400.00000
G1 X137.98599 Y99.72200 Z70.20000 E0.20823 F2400.00000
G1 X154.61400 Y100.01100 Z70.20000 E0.54881 F2400.00000
G1 X153.69701 Y152.89700 Z70.20000 E1.74550 F2400.00000
G1 X130.75999 Y152.49899 Z70.20000 E0.75704 F2400.00000
G1 X130.80697 Y149.78995 Z70.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 730
G0 X130.75999 Y152.49899 Z70.60000 F20000.00000
G0 X121.87200 Y152.34500 Z70.60000 F20000.00000
G0 X121.87200 Y152.34500 Z70.40000 F20000.00000
G0 X121.87200 Y152.34500 Z70.20000 F20000.00000
; Layers: 731
G0 X121.87200 Y152.34500 Z70.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.76700 Y151.99600 Z70.20000 E0.66357 F2400.00000
G1 X102.68400 Y99.11000 Z70.20000 E1.74550 F2400.00000
G1 X111.58800 Y99.26400 Z70.20000 E0.29388 F2400.00000
G1 X122.78900 Y99.45900 Z70.20000 E0.36969 F2400.00000
G1 X121.87200 Y152.34500 Z70.20000 E1.74550 F2400.00000
G1 X121.75500 Y152.34300 Z70.20000 E0.00377 F2400.00000
; Layers: 732
G0 X121.75500 Y152.34300 Z70.40000 F2400.00000
G1 X101.64500 Y151.99400 Z70.40000 E0.66373 F2400.00000
G1 X102.56200 Y99.10800 Z70.40000 E1.74550 F2400.00000
G1 X111.13000 Y99.25600 Z70.40000 E0.28279 F2400.00000
G1 X122.67200 Y99.45700 Z70.40000 E0.38094 F2400.00000
G1 X121.75500 Y152.34300 Z70.40000 E1.74550 F2400.00000
G1 X119.04596 Y152.29599 Z70.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 733
G0 X121.75500 Y152.34300 Z70.80000 F20000.00000
G0 X130.87801 Y152.50101 Z70.80000 F20000.00000
G0 X130.87801 Y152.50101 Z70.60000 F20000.00000
G0 X130.87801 Y152.50101 Z70.40000 F20000.00000
; Layers: 734
G0 X130.87801 Y152.50101 Z70.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X131.79500 Y99.61500 Z70.40000 E1.74550 F2400.00000
G1 X138.29800 Y99.72800 Z70.40000 E0.21463 F2400.00000
G1 X154.73199 Y100.01300 Z70.40000 E0.54240 F2400.00000
G1 X153.81500 Y152.89900 Z70.40000 E1.74550 F2400.00000
G1 X130.87801 Y152.50101 Z70.40000 E0.75703 F2400.00000
G1 X130.99600 Y152.50301 Z70.40000 E0.00380 F2400.00000
; Layers: 735
G0 X130.99600 Y152.50301 Z70.60000 F2400.00000
G1 X131.91299 Y99.61700 Z70.60000 E1.74550 F2400.00000
G1 X138.61099 Y99.73300 Z70.60000 E0.22107 F2400.00000
G1 X154.85001 Y100.01500 Z70.60000 E0.53597 F2400.00000
G1 X153.93300 Y152.90100 Z70.60000 E1.74550 F2400.00000
G1 X130.99600 Y152.50301 Z70.60000 E0.75703 F2400.00000
G1 X131.04297 Y149.79397 Z70.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 736
G0 X130.99600 Y152.50301 Z71.00000 F20000.00000
G0 X121.63800 Y152.34100 Z71.00000 F20000.00000
G0 X121.63800 Y152.34100 Z70.80000 F20000.00000
G0 X121.63800 Y152.34100 Z70.60000 F20000.00000
; Layers: 737
G0 X121.63800 Y152.34100 Z70.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.52200 Y151.99200 Z70.60000 E0.66393 F2400.00000
G1 X102.44000 Y99.10600 Z70.60000 E1.74550 F2400.00000
G1 X110.67300 Y99.24900 Z70.60000 E0.27173 F2400.00000
G1 X122.55500 Y99.45500 Z70.60000 E0.39217 F2400.00000
G1 X121.63800 Y152.34100 Z70.60000 E1.74550 F2400.00000
G1 X121.52100 Y152.33900 Z70.60000 E0.00377 F2400.00000
; Layers: 738
G0 X121.52100 Y152.33900 Z70.80000 F2400.00000
G1 X101.40000 Y151.99001 Z70.80000 E0.66409 F2400.00000
G1 X102.31800 Y99.10400 Z70.80000 E1.74550 F2400.00000
G1 X110.21600 Y99.24100 Z70.80000 E0.26067 F2400.00000
G1 X122.43800 Y99.45300 Z70.80000 E0.40339 F2400.00000
G1 X121.52100 Y152.33900 Z70.80000 E1.74550 F2400.00000
G1 X118.81196 Y152.29202 Z70.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 739
G0 X121.52100 Y152.33900 Z71.20000 F20000.00000
G0 X131.11400 Y152.50500 Z71.20000 F20000.00000
G0 X131.11400 Y152.50500 Z71.00000 F20000.00000
G0 X131.11400 Y152.50500 Z70.80000 F20000.00000
; Layers: 740
G0 X131.11400 Y152.50500 Z70.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.03101 Y99.61900 Z70.80000 E1.74550 F2400.00000
G1 X138.92300 Y99.73800 Z70.80000 E0.22747 F2400.00000
G1 X154.96899 Y100.01700 Z70.80000 E0.52960 F2400.00000
G1 X154.05099 Y152.90300 Z70.80000 E1.74550 F2400.00000
G1 X131.11400 Y152.50500 Z70.80000 E0.75703 F2400.00000
G1 X131.23100 Y152.50700 Z70.80000 E0.00377 F2400.00000
; Layers: 741
G0 X131.23100 Y152.50700 Z71.00000 F2400.00000
G1 X132.14900 Y99.62100 Z71.00000 E1.74550 F2400.00000
G1 X139.23500 Y99.74400 Z71.00000 E0.23387 F2400.00000
G1 X155.08701 Y100.01900 Z71.00000 E0.52319 F2400.00000
G1 X154.16901 Y152.90500 Z71.00000 E1.74550 F2400.00000
G1 X131.23100 Y152.50700 Z71.00000 E0.75707 F2400.00000
G1 X131.27803 Y149.79796 Z71.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 742
G0 X131.23100 Y152.50700 Z71.40000 F20000.00000
G0 X121.40400 Y152.33701 Z71.40000 F20000.00000
G0 X121.40400 Y152.33701 Z71.20000 F20000.00000
G0 X121.40400 Y152.33701 Z71.00000 F20000.00000
; Layers: 743
G0 X121.40400 Y152.33701 Z71.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.27800 Y151.98700 Z71.00000 E0.66426 F2400.00000
G1 X102.19500 Y99.10100 Z71.00000 E1.74550 F2400.00000
G1 X109.75800 Y99.23300 Z71.00000 E0.24962 F2400.00000
G1 X122.32100 Y99.45100 Z71.00000 E0.41464 F2400.00000
G1 X121.40400 Y152.33701 Z71.00000 E1.74550 F2400.00000
G1 X121.28700 Y152.33501 Z71.00000 E0.00377 F2400.00000
; Layers: 744
G0 X121.28700 Y152.33501 Z71.20000 F2400.00000
G1 X101.15600 Y151.98500 Z71.20000 E0.66442 F2400.00000
G1 X102.07300 Y99.09900 Z71.20000 E1.74550 F2400.00000
G1 X109.30100 Y99.22500 Z71.20000 E0.23856 F2400.00000
G1 X122.20400 Y99.44900 Z71.20000 E0.42586 F2400.00000
G1 X121.28700 Y152.33501 Z71.20000 E1.74550 F2400.00000
G1 X118.57796 Y152.28791 Z71.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 745
G0 X121.28700 Y152.33501 Z71.60000 F20000.00000
G0 X131.34900 Y152.50900 Z71.60000 F20000.00000
G0 X131.34900 Y152.50900 Z71.40000 F20000.00000
G0 X131.34900 Y152.50900 Z71.20000 F20000.00000
; Layers: 746
G0 X131.34900 Y152.50900 Z71.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.26700 Y99.62300 Z71.20000 E1.74550 F2400.00000
G1 X139.54700 Y99.74900 Z71.20000 E0.24028 F2400.00000
G1 X155.20500 Y100.02100 Z71.20000 E0.51679 F2400.00000
G1 X154.28700 Y152.90700 Z71.20000 E1.74550 F2400.00000
G1 X131.34900 Y152.50900 Z71.20000 E0.75707 F2400.00000
G1 X131.46700 Y152.51100 Z71.20000 E0.00380 F2400.00000
; Layers: 747
G0 X131.46700 Y152.51100 Z71.40000 F2400.00000
G1 X132.38400 Y99.62500 Z71.40000 E1.74550 F2400.00000
G1 X139.85899 Y99.75500 Z71.40000 E0.24671 F2400.00000
G1 X155.32300 Y100.02300 Z71.40000 E0.51039 F2400.00000
G1 X154.40500 Y152.90900 Z71.40000 E1.74550 F2400.00000
G1 X131.46700 Y152.51100 Z71.40000 E0.75707 F2400.00000
G1 X131.51397 Y149.80196 Z71.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 748
G0 X131.46700 Y152.51100 Z71.80000 F20000.00000
G0 X121.16900 Y152.33200 Z71.80000 F20000.00000
G0 X121.16900 Y152.33200 Z71.60000 F20000.00000
G0 X121.16900 Y152.33200 Z71.40000 F20000.00000
; Layers: 749
G0 X121.16900 Y152.33200 Z71.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X101.03400 Y151.98300 Z71.40000 E0.66455 F2400.00000
G1 X101.95100 Y99.09700 Z71.40000 E1.74550 F2400.00000
G1 X108.84400 Y99.21700 Z71.40000 E0.22750 F2400.00000
G1 X122.08700 Y99.44600 Z71.40000 E0.43708 F2400.00000
G1 X121.16900 Y152.33200 Z71.40000 E1.74550 F2400.00000
G1 X121.05200 Y152.33000 Z71.40000 E0.00377 F2400.00000
; Layers: 750
G0 X121.05200 Y152.33000 Z71.60000 F2400.00000
G1 X100.91200 Y151.98100 Z71.60000 E0.66472 F2400.00000
G1 X101.82900 Y99.09500 Z71.60000 E1.74550 F2400.00000
G1 X108.38700 Y99.20900 Z71.60000 E0.21645 F2400.00000
G1 X121.97000 Y99.44400 Z71.60000 E0.44831 F2400.00000
G1 X121.05200 Y152.33000 Z71.60000 E1.74550 F2400.00000
G1 X118.34296 Y152.28306 Z71.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 751
G0 X121.05200 Y152.33000 Z72.00000 F20000.00000
G0 X131.58501 Y152.51300 Z72.00000 F20000.00000
G0 X131.58501 Y152.51300 Z71.80000 F20000.00000
G0 X131.58501 Y152.51300 Z71.60000 F20000.00000
; Layers: 752
G0 X131.58501 Y152.51300 Z71.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.50200 Y99.62700 Z71.60000 E1.74550 F2400.00000
G1 X140.17101 Y99.76000 Z71.60000 E0.25312 F2400.00000
G1 X155.44099 Y100.02500 Z71.60000 E0.50399 F2400.00000
G1 X154.52400 Y152.91100 Z71.60000 E1.74550 F2400.00000
G1 X131.58501 Y152.51300 Z71.60000 E0.75710 F2400.00000
G1 X131.70300 Y152.51500 Z71.60000 E0.00380 F2400.00000
; Layers: 753
G0 X131.70300 Y152.51500 Z71.80000 F2400.00000
G1 X132.62000 Y99.62900 Z71.80000 E1.74550 F2400.00000
G1 X140.48399 Y99.76600 Z71.80000 E0.25955 F2400.00000
G1 X155.55901 Y100.02700 Z71.80000 E0.49755 F2400.00000
G1 X154.64200 Y152.91299 Z71.80000 E1.74550 F2400.00000
G1 X131.70300 Y152.51500 Z71.80000 E0.75710 F2400.00000
G1 X131.74998 Y149.80596 Z71.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 754
G0 X131.70300 Y152.51500 Z72.20000 F20000.00000
G0 X120.93500 Y152.32800 Z72.20000 F20000.00000
G0 X120.93500 Y152.32800 Z72.00000 F20000.00000
G0 X120.93500 Y152.32800 Z71.80000 F20000.00000
; Layers: 755
G0 X120.93500 Y152.32800 Z71.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.79000 Y151.97900 Z71.80000 E0.66488 F2400.00000
G1 X101.70700 Y99.09300 Z71.80000 E1.74550 F2400.00000
G1 X107.92900 Y99.20100 Z71.80000 E0.20536 F2400.00000
G1 X121.85300 Y99.44200 Z71.80000 E0.45956 F2400.00000
G1 X120.93500 Y152.32800 Z71.80000 E1.74550 F2400.00000
G1 X120.81800 Y152.32600 Z71.80000 E0.00377 F2400.00000
; Layers: 756
G0 X120.81800 Y152.32600 Z72.00000 F2400.00000
G1 X100.66800 Y151.97701 Z72.00000 E0.66505 F2400.00000
G1 X101.58500 Y99.09100 Z72.00000 E1.74550 F2400.00000
G1 X107.47200 Y99.19300 Z72.00000 E0.19430 F2400.00000
G1 X121.73600 Y99.44000 Z72.00000 E0.47078 F2400.00000
G1 X120.81800 Y152.32600 Z72.00000 E1.74550 F2400.00000
G1 X118.10896 Y152.27908 Z72.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 757
G0 X120.81800 Y152.32600 Z72.40000 F20000.00000
G0 X131.82100 Y152.51700 Z72.40000 F20000.00000
G0 X131.82100 Y152.51700 Z72.20000 F20000.00000
G0 X131.82100 Y152.51700 Z72.00000 F20000.00000
; Layers: 758
G0 X131.82100 Y152.51700 Z72.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.73801 Y99.63100 Z72.00000 E1.74550 F2400.00000
G1 X140.79601 Y99.77100 Z72.00000 E0.26595 F2400.00000
G1 X155.67700 Y100.02900 Z72.00000 E0.49115 F2400.00000
G1 X154.75999 Y152.91499 Z72.00000 E1.74550 F2400.00000
G1 X131.82100 Y152.51700 Z72.00000 E0.75710 F2400.00000
G1 X131.93900 Y152.51900 Z72.00000 E0.00380 F2400.00000
; Layers: 759
G0 X131.93900 Y152.51900 Z72.20000 F2400.00000
G1 X132.85600 Y99.63300 Z72.20000 E1.74550 F2400.00000
G1 X141.10800 Y99.77600 Z72.20000 E0.27236 F2400.00000
G1 X155.79500 Y100.03100 Z72.20000 E0.48474 F2400.00000
G1 X154.87801 Y152.91701 Z72.20000 E1.74550 F2400.00000
G1 X131.93900 Y152.51900 Z72.20000 E0.75710 F2400.00000
G1 X131.98597 Y149.80996 Z72.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 760
G0 X131.93900 Y152.51900 Z72.60000 F20000.00000
G0 X120.70100 Y152.32401 Z72.60000 F20000.00000
G0 X120.70100 Y152.32401 Z72.40000 F20000.00000
G0 X120.70100 Y152.32401 Z72.20000 F20000.00000
; Layers: 761
G0 X120.70100 Y152.32401 Z72.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.54500 Y151.97501 Z72.20000 E0.66525 F2400.00000
G1 X101.46300 Y99.08900 Z72.20000 E1.74550 F2400.00000
G1 X107.01500 Y99.18500 Z72.20000 E0.18324 F2400.00000
G1 X121.61900 Y99.43800 Z72.20000 E0.48200 F2400.00000
G1 X120.70100 Y152.32401 Z72.20000 E1.74550 F2400.00000
G1 X120.58400 Y152.32201 Z72.20000 E0.00377 F2400.00000
; Layers: 762
G0 X120.58400 Y152.32201 Z72.40000 F2400.00000
G1 X100.42300 Y151.97301 Z72.40000 E0.66541 F2400.00000
G1 X101.34100 Y99.08700 Z72.40000 E1.74550 F2400.00000
G1 X106.55700 Y99.17700 Z72.40000 E0.17215 F2400.00000
G1 X121.50200 Y99.43600 Z72.40000 E0.49326 F2400.00000
G1 X120.58400 Y152.32201 Z72.40000 E1.74550 F2400.00000
G1 X117.87496 Y152.27511 Z72.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 763
G0 X120.58400 Y152.32201 Z72.80000 F20000.00000
G0 X132.05701 Y152.52100 Z72.80000 F20000.00000
G0 X132.05701 Y152.52100 Z72.60000 F20000.00000
G0 X132.05701 Y152.52100 Z72.40000 F20000.00000
; Layers: 764
G0 X132.05701 Y152.52100 Z72.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X132.97400 Y99.63500 Z72.40000 E1.74550 F2400.00000
G1 X141.42000 Y99.78200 Z72.40000 E0.27876 F2400.00000
G1 X155.91299 Y100.03300 Z72.40000 E0.47834 F2400.00000
G1 X154.99600 Y152.91901 Z72.40000 E1.74550 F2400.00000
G1 X132.05701 Y152.52100 Z72.40000 E0.75710 F2400.00000
G1 X132.17400 Y152.52299 Z72.40000 E0.00377 F2400.00000
; Layers: 765
G0 X132.17400 Y152.52299 Z72.60000 F2400.00000
G1 X133.09200 Y99.63700 Z72.60000 E1.74550 F2400.00000
G1 X141.73199 Y99.78700 Z72.60000 E0.28516 F2400.00000
G1 X156.03101 Y100.03500 Z72.60000 E0.47194 F2400.00000
G1 X155.11400 Y152.92101 Z72.60000 E1.74550 F2400.00000
G1 X132.17400 Y152.52299 Z72.60000 E0.75713 F2400.00000
G1 X132.22102 Y149.81396 Z72.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 766
G0 X132.17400 Y152.52299 Z73.00000 F20000.00000
G0 X120.46700 Y152.32001 Z73.00000 F20000.00000
G0 X120.46700 Y152.32001 Z72.80000 F20000.00000
G0 X120.46700 Y152.32001 Z72.60000 F20000.00000
; Layers: 767
G0 X120.46700 Y152.32001 Z72.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.30100 Y151.97099 Z72.60000 E0.66558 F2400.00000
G1 X101.21800 Y99.08500 Z72.60000 E1.74550 F2400.00000
G1 X106.10000 Y99.16900 Z72.60000 E0.16113 F2400.00000
G1 X121.38500 Y99.43400 Z72.60000 E0.50448 F2400.00000
G1 X120.46700 Y152.32001 Z72.60000 E1.74550 F2400.00000
G1 X120.35000 Y152.31799 Z72.60000 E0.00377 F2400.00000
; Layers: 768
G0 X120.35000 Y152.31799 Z72.80000 F2400.00000
G1 X100.17900 Y151.96800 Z72.80000 E0.66574 F2400.00000
G1 X101.09600 Y99.08200 Z72.80000 E1.74550 F2400.00000
G1 X105.64300 Y99.16100 Z72.80000 E0.15007 F2400.00000
G1 X121.26800 Y99.43200 Z72.80000 E0.51570 F2400.00000
G1 X120.35000 Y152.31799 Z72.80000 E1.74550 F2400.00000
G1 X117.64096 Y152.27099 Z72.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 769
G0 X120.35000 Y152.31799 Z73.20000 F20000.00000
G0 X132.29201 Y152.52499 Z73.20000 F20000.00000
G0 X132.29201 Y152.52499 Z73.00000 F20000.00000
G0 X132.29201 Y152.52499 Z72.80000 F20000.00000
; Layers: 770
G0 X132.29201 Y152.52499 Z72.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.21001 Y99.63900 Z72.80000 E1.74550 F2400.00000
G1 X142.04401 Y99.79300 Z72.80000 E0.29157 F2400.00000
G1 X156.14900 Y100.03700 Z72.80000 E0.46553 F2400.00000
G1 X155.23199 Y152.92300 Z72.80000 E1.74550 F2400.00000
G1 X132.29201 Y152.52499 Z72.80000 E0.75713 F2400.00000
G1 X132.41000 Y152.52699 Z72.80000 E0.00380 F2400.00000
; Layers: 771
G0 X132.41000 Y152.52699 Z73.00000 F2400.00000
G1 X133.32800 Y99.64100 Z73.00000 E1.74550 F2400.00000
G1 X142.35699 Y99.79800 Z73.00000 E0.29800 F2400.00000
G1 X156.26700 Y100.03900 Z73.00000 E0.45910 F2400.00000
G1 X155.35001 Y152.92500 Z73.00000 E1.74550 F2400.00000
G1 X132.41000 Y152.52699 Z73.00000 E0.75713 F2400.00000
G1 X132.45703 Y149.81795 Z73.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 772
G0 X132.41000 Y152.52699 Z73.40000 F20000.00000
G0 X120.23300 Y152.31599 Z73.40000 F20000.00000
G0 X120.23300 Y152.31599 Z73.20000 F20000.00000
G0 X120.23300 Y152.31599 Z73.00000 F20000.00000
; Layers: 773
G0 X120.23300 Y152.31599 Z73.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X100.05700 Y151.96600 Z73.00000 E0.66591 F2400.00000
G1 X100.97400 Y99.08000 Z73.00000 E1.74550 F2400.00000
G1 X105.18500 Y99.15300 Z73.00000 E0.13898 F2400.00000
G1 X121.15000 Y99.43000 Z73.00000 E0.52692 F2400.00000
G1 X120.23300 Y152.31599 Z73.00000 E1.74550 F2400.00000
G1 X120.11600 Y152.31400 Z73.00000 E0.00377 F2400.00000
; Layers: 774
G0 X120.11600 Y152.31400 Z73.20000 F2400.00000
G1 X99.93500 Y151.96400 Z73.20000 E0.66607 F2400.00000
G1 X100.85200 Y99.07800 Z73.20000 E1.74550 F2400.00000
G1 X104.72800 Y99.14500 Z73.20000 E0.12793 F2400.00000
G1 X121.03300 Y99.42800 Z73.20000 E0.53815 F2400.00000
G1 X120.11600 Y152.31400 Z73.20000 E1.74550 F2400.00000
G1 X117.40696 Y152.26701 Z73.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 775
G0 X120.11600 Y152.31400 Z73.60000 F20000.00000
G0 X132.52800 Y152.52901 Z73.60000 F20000.00000
G0 X132.52800 Y152.52901 Z73.40000 F20000.00000
G0 X132.52800 Y152.52901 Z73.20000 F20000.00000
; Layers: 776
G0 X132.52800 Y152.52901 Z73.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.44501 Y99.64300 Z73.20000 E1.74550 F2400.00000
G1 X142.66901 Y99.80300 Z73.20000 E0.30444 F2400.00000
G1 X156.38600 Y100.04100 Z73.20000 E0.45273 F2400.00000
G1 X155.46800 Y152.92700 Z73.20000 E1.74550 F2400.00000
G1 X132.52800 Y152.52901 Z73.20000 E0.75713 F2400.00000
G1 X132.64600 Y152.53200 Z73.20000 E0.00380 F2400.00000
; Layers: 777
G0 X132.64600 Y152.53200 Z73.40000 F2400.00000
G1 X133.56300 Y99.64600 Z73.40000 E1.74550 F2400.00000
G1 X142.98100 Y99.80900 Z73.40000 E0.31084 F2400.00000
G1 X156.50400 Y100.04300 Z73.40000 E0.44633 F2400.00000
G1 X155.58600 Y152.92900 Z73.40000 E1.74550 F2400.00000
G1 X132.64600 Y152.53200 Z73.40000 E0.75713 F2400.00000
G1 X132.69297 Y149.82296 Z73.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 778
G0 X132.64600 Y152.53200 Z73.80000 F20000.00000
G0 X119.99900 Y152.31200 Z73.80000 F20000.00000
G0 X119.99900 Y152.31200 Z73.60000 F20000.00000
G0 X119.99900 Y152.31200 Z73.40000 F20000.00000
; Layers: 779
G0 X119.99900 Y152.31200 Z73.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.81300 Y151.96201 Z73.40000 E0.66624 F2400.00000
G1 X100.73000 Y99.07600 Z73.40000 E1.74550 F2400.00000
G1 X104.27100 Y99.13700 Z73.40000 E0.11687 F2400.00000
G1 X120.91600 Y99.42600 Z73.40000 E0.54937 F2400.00000
G1 X119.99900 Y152.31200 Z73.40000 E1.74550 F2400.00000
G1 X119.88200 Y152.31000 Z73.40000 E0.00377 F2400.00000
; Layers: 780
G0 X119.88200 Y152.31000 Z73.60000 F2400.00000
G1 X99.69100 Y151.96001 Z73.60000 E0.66640 F2400.00000
G1 X100.60800 Y99.07400 Z73.60000 E1.74550 F2400.00000
G1 X103.81300 Y99.13000 Z73.60000 E0.10578 F2400.00000
G1 X120.79900 Y99.42400 Z73.60000 E0.56062 F2400.00000
G1 X119.88200 Y152.31000 Z73.60000 E1.74550 F2400.00000
G1 X117.17296 Y152.26304 Z73.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 781
G0 X119.88200 Y152.31000 Z74.00000 F20000.00000
G0 X132.76401 Y152.53400 Z74.00000 F20000.00000
G0 X132.76401 Y152.53400 Z73.80000 F20000.00000
G0 X132.76401 Y152.53400 Z73.60000 F20000.00000
; Layers: 782
G0 X132.76401 Y152.53400 Z73.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.68100 Y99.64800 Z73.60000 E1.74550 F2400.00000
G1 X143.29300 Y99.81400 Z73.60000 E0.31724 F2400.00000
G1 X156.62199 Y100.04500 Z73.60000 E0.43992 F2400.00000
G1 X155.70399 Y152.93100 Z73.60000 E1.74550 F2400.00000
G1 X132.76401 Y152.53400 Z73.60000 E0.75713 F2400.00000
G1 X132.88200 Y152.53600 Z73.60000 E0.00380 F2400.00000
; Layers: 783
G0 X132.88200 Y152.53600 Z73.80000 F2400.00000
G1 X133.79900 Y99.65000 Z73.80000 E1.74550 F2400.00000
G1 X143.60500 Y99.82000 Z73.80000 E0.32365 F2400.00000
G1 X156.74001 Y100.04800 Z73.80000 E0.43352 F2400.00000
G1 X155.82201 Y152.93401 Z73.80000 E1.74550 F2400.00000
G1 X132.88200 Y152.53600 Z73.80000 E0.75713 F2400.00000
G1 X132.92898 Y149.82696 Z73.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 784
G0 X132.88200 Y152.53600 Z74.20000 F20000.00000
G0 X119.76500 Y152.30800 Z74.20000 F20000.00000
G0 X119.76500 Y152.30800 Z74.00000 F20000.00000
G0 X119.76500 Y152.30800 Z73.80000 F20000.00000
; Layers: 785
G0 X119.76500 Y152.30800 Z73.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.56800 Y151.95799 Z73.80000 E0.66660 F2400.00000
G1 X100.48600 Y99.07200 Z73.80000 E1.74550 F2400.00000
G1 X103.35600 Y99.12200 Z73.80000 E0.09472 F2400.00000
G1 X120.68200 Y99.42200 Z73.80000 E0.57184 F2400.00000
G1 X119.76500 Y152.30800 Z73.80000 E1.74550 F2400.00000
G1 X119.64800 Y152.30600 Z73.80000 E0.00377 F2400.00000
; Layers: 786
G0 X119.64800 Y152.30600 Z74.00000 F2400.00000
G1 X99.44600 Y151.95599 Z74.00000 E0.66677 F2400.00000
G1 X100.36400 Y99.07000 Z74.00000 E1.74550 F2400.00000
G1 X102.89900 Y99.11400 Z74.00000 E0.08367 F2400.00000
G1 X120.56500 Y99.42000 Z74.00000 E0.58307 F2400.00000
G1 X119.64800 Y152.30600 Z74.00000 E1.74550 F2400.00000
G1 X116.93896 Y152.25906 Z74.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 787
G0 X119.64800 Y152.30600 Z74.40000 F20000.00000
G0 X133.00000 Y152.53799 Z74.40000 F20000.00000
G0 X133.00000 Y152.53799 Z74.20000 F20000.00000
G0 X133.00000 Y152.53799 Z74.00000 F20000.00000
; Layers: 788
G0 X133.00000 Y152.53799 Z74.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X133.91701 Y99.65200 Z74.00000 E1.74550 F2400.00000
G1 X143.91701 Y99.82500 Z74.00000 E0.33005 F2400.00000
G1 X156.85800 Y100.05000 Z74.00000 E0.42712 F2400.00000
G1 X155.94099 Y152.93600 Z74.00000 E1.74550 F2400.00000
G1 X133.00000 Y152.53799 Z74.00000 E0.75717 F2400.00000
G1 X133.11800 Y152.53999 Z74.00000 E0.00380 F2400.00000
; Layers: 789
G0 X133.11800 Y152.53999 Z74.20000 F2400.00000
G1 X134.03500 Y99.65400 Z74.20000 E1.74550 F2400.00000
G1 X144.22900 Y99.83100 Z74.20000 E0.33645 F2400.00000
G1 X156.97600 Y100.05200 Z74.20000 E0.42071 F2400.00000
G1 X156.05901 Y152.93800 Z74.20000 E1.74550 F2400.00000
G1 X133.11800 Y152.53999 Z74.20000 E0.75717 F2400.00000
G1 X133.16497 Y149.83095 Z74.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 790
G0 X133.11800 Y152.53999 Z74.60000 F20000.00000
G0 X119.53100 Y152.30400 Z74.60000 F20000.00000
G0 X119.53100 Y152.30400 Z74.40000 F20000.00000
G0 X119.53100 Y152.30400 Z74.20000 F20000.00000
; Layers: 791
G0 X119.53100 Y152.30400 Z74.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.32400 Y151.95399 Z74.20000 E0.66693 F2400.00000
G1 X100.24100 Y99.06800 Z74.20000 E1.74550 F2400.00000
G1 X102.44200 Y99.10600 Z74.20000 E0.07264 F2400.00000
G1 X120.44800 Y99.41800 Z74.20000 E0.59429 F2400.00000
G1 X119.53100 Y152.30400 Z74.20000 E1.74550 F2400.00000
G1 X119.41400 Y152.30200 Z74.20000 E0.00377 F2400.00000
; Layers: 792
G0 X119.41400 Y152.30200 Z74.40000 F2400.00000
G1 X99.20200 Y151.95100 Z74.40000 E0.66710 F2400.00000
G1 X100.11900 Y99.06500 Z74.40000 E1.74550 F2400.00000
G1 X101.98400 Y99.09800 Z74.40000 E0.06155 F2400.00000
G1 X120.33100 Y99.41600 Z74.40000 E0.60554 F2400.00000
G1 X119.41400 Y152.30200 Z74.40000 E1.74550 F2400.00000
G1 X116.70496 Y152.25496 Z74.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 793
G0 X119.41400 Y152.30200 Z74.80000 F20000.00000
G0 X133.23500 Y152.54201 Z74.80000 F20000.00000
G0 X133.23500 Y152.54201 Z74.60000 F20000.00000
G0 X133.23500 Y152.54201 Z74.40000 F20000.00000
; Layers: 794
G0 X133.23500 Y152.54201 Z74.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.15300 Y99.65600 Z74.40000 E1.74550 F2400.00000
G1 X144.54201 Y99.83600 Z74.40000 E0.34289 F2400.00000
G1 X157.09399 Y100.05400 Z74.40000 E0.41428 F2400.00000
G1 X156.17700 Y152.94000 Z74.40000 E1.74550 F2400.00000
G1 X133.23500 Y152.54201 Z74.40000 E0.75720 F2400.00000
G1 X133.35300 Y152.54401 Z74.40000 E0.00380 F2400.00000
; Layers: 795
G0 X133.35300 Y152.54401 Z74.60000 F2400.00000
G1 X134.27100 Y99.65800 Z74.60000 E1.74550 F2400.00000
G1 X144.85400 Y99.84100 Z74.60000 E0.34929 F2400.00000
G1 X157.21201 Y100.05600 Z74.60000 E0.40788 F2400.00000
G1 X156.29500 Y152.94200 Z74.60000 E1.74550 F2400.00000
G1 X133.35300 Y152.54401 Z74.60000 E0.75720 F2400.00000
G1 X133.40002 Y149.83497 Z74.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 796
G0 X133.35300 Y152.54401 Z75.00000 F20000.00000
G0 X119.29700 Y152.30000 Z75.00000 F20000.00000
G0 X119.29700 Y152.30000 Z74.80000 F20000.00000
G0 X119.29700 Y152.30000 Z74.60000 F20000.00000
; Layers: 797
G0 X119.29700 Y152.30000 Z74.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X99.08000 Y151.94901 Z74.60000 E0.66726 F2400.00000
G1 X99.99700 Y99.06300 Z74.60000 E1.74550 F2400.00000
G1 X101.52700 Y99.09000 Z74.60000 E0.05050 F2400.00000
G1 X120.21400 Y99.41400 Z74.60000 E0.61676 F2400.00000
G1 X119.29700 Y152.30000 Z74.60000 E1.74550 F2400.00000
G1 X119.18000 Y152.29800 Z74.60000 E0.00377 F2400.00000
; Layers: 798
G0 X119.18000 Y152.29800 Z74.80000 F2400.00000
G1 X98.95800 Y151.94701 Z74.80000 E0.66743 F2400.00000
G1 X99.87500 Y99.06100 Z74.80000 E1.74550 F2400.00000
G1 X101.07000 Y99.08200 Z74.80000 E0.03944 F2400.00000
G1 X120.09700 Y99.41200 Z74.80000 E0.62799 F2400.00000
G1 X119.18000 Y152.29800 Z74.80000 E1.74550 F2400.00000
G1 X116.47096 Y152.25098 Z74.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 799
G0 X119.18000 Y152.29800 Z75.20000 F20000.00000
G0 X133.47099 Y152.54601 Z75.20000 F20000.00000
G0 X133.47099 Y152.54601 Z75.00000 F20000.00000
G0 X133.47099 Y152.54601 Z74.80000 F20000.00000
; Layers: 800
G0 X133.47099 Y152.54601 Z74.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.38800 Y99.66000 Z74.80000 E1.74550 F2400.00000
G1 X145.16600 Y99.84700 Z74.80000 E0.35573 F2400.00000
G1 X157.33000 Y100.05800 Z74.80000 E0.40147 F2400.00000
G1 X156.41299 Y152.94400 Z74.80000 E1.74550 F2400.00000
G1 X133.47099 Y152.54601 Z74.80000 E0.75720 F2400.00000
G1 X133.58900 Y152.54800 Z74.80000 E0.00380 F2400.00000
; Layers: 801
G0 X133.58900 Y152.54800 Z75.00000 F2400.00000
G1 X134.50600 Y99.66200 Z75.00000 E1.74550 F2400.00000
G1 X145.47800 Y99.85200 Z75.00000 E0.36213 F2400.00000
G1 X157.44800 Y100.06000 Z75.00000 E0.39507 F2400.00000
G1 X156.53101 Y152.94600 Z75.00000 E1.74550 F2400.00000
G1 X133.58900 Y152.54800 Z75.00000 E0.75720 F2400.00000
G1 X133.63598 Y149.83896 Z75.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 802
G0 X133.58900 Y152.54800 Z75.40000 F20000.00000
G0 X119.06300 Y152.29601 Z75.40000 F20000.00000
G0 X119.06300 Y152.29601 Z75.20000 F20000.00000
G0 X119.06300 Y152.29601 Z75.00000 F20000.00000
; Layers: 803
G0 X119.06300 Y152.29601 Z75.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.83600 Y151.94501 Z75.00000 E0.66759 F2400.00000
G1 X99.75300 Y99.05900 Z75.00000 E1.74550 F2400.00000
G1 X100.61200 Y99.07400 Z75.00000 E0.02835 F2400.00000
G1 X119.98000 Y99.41000 Z75.00000 E0.63924 F2400.00000
G1 X119.06300 Y152.29601 Z75.00000 E1.74550 F2400.00000
G1 X118.94600 Y152.29401 Z75.00000 E0.00377 F2400.00000
; Layers: 804
G0 X118.94600 Y152.29401 Z75.20000 F2400.00000
G1 X98.71400 Y151.94299 Z75.20000 E0.66776 F2400.00000
G1 X99.63100 Y99.05700 Z75.20000 E1.74550 F2400.00000
G1 X100.15500 Y99.06600 Z75.20000 E0.01729 F2400.00000
G1 X119.86300 Y99.40800 Z75.20000 E0.65046 F2400.00000
G1 X118.94600 Y152.29401 Z75.20000 E1.74550 F2400.00000
G1 X116.23696 Y152.24701 Z75.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 805
G0 X118.94600 Y152.29401 Z75.60000 F20000.00000
G0 X133.70700 Y152.55000 Z75.60000 F20000.00000
G0 X133.70700 Y152.55000 Z75.40000 F20000.00000
G0 X133.70700 Y152.55000 Z75.20000 F20000.00000
; Layers: 806
G0 X133.70700 Y152.55000 Z75.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.62399 Y99.66400 Z75.20000 E1.74550 F2400.00000
G1 X145.78999 Y99.85800 Z75.20000 E0.36853 F2400.00000
G1 X157.56599 Y100.06200 Z75.20000 E0.38867 F2400.00000
G1 X156.64900 Y152.94800 Z75.20000 E1.74550 F2400.00000
G1 X133.70700 Y152.55000 Z75.20000 E0.75720 F2400.00000
G1 X133.82500 Y152.55200 Z75.20000 E0.00380 F2400.00000
; Layers: 807
G0 X133.82500 Y152.55200 Z75.40000 F2400.00000
G1 X134.74200 Y99.66600 Z75.40000 E1.74550 F2400.00000
G1 X146.10201 Y99.86300 Z75.40000 E0.37494 F2400.00000
G1 X157.68401 Y100.06400 Z75.40000 E0.38226 F2400.00000
G1 X156.76700 Y152.95000 Z75.40000 E1.74550 F2400.00000
G1 X133.82500 Y152.55200 Z75.40000 E0.75720 F2400.00000
G1 X133.87197 Y149.84296 Z75.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 808
G0 X133.82500 Y152.55200 Z75.80000 F20000.00000
G0 X118.82900 Y152.29201 Z75.80000 F20000.00000
G0 X118.82900 Y152.29201 Z75.60000 F20000.00000
G0 X118.82900 Y152.29201 Z75.40000 F20000.00000
; Layers: 809
G0 X118.82900 Y152.29201 Z75.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.59100 Y151.94099 Z75.40000 E0.66795 F2400.00000
G1 X99.50900 Y99.05500 Z75.40000 E1.74550 F2400.00000
G1 X99.69800 Y99.05800 Z75.40000 E0.00624 F2400.00000
G1 X119.74600 Y99.40600 Z75.40000 E0.66168 F2400.00000
G1 X118.82900 Y152.29201 Z75.40000 E1.74550 F2400.00000
G1 X118.71200 Y152.28999 Z75.40000 E0.00377 F2400.00000
; Layers: 810
G0 X118.71200 Y152.28999 Z75.60000 F2400.00000
G1 X98.46900 Y151.93900 Z75.60000 E0.66812 F2400.00000
G1 X99.38700 Y99.05300 Z75.60000 E1.74550 F2400.00000
G1 X119.62900 Y99.40400 Z75.60000 E0.66809 F2400.00000
G1 X118.71200 Y152.28999 Z75.60000 E1.74550 F2400.00000
G1 X116.00296 Y152.24302 Z75.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 811
G0 X118.71200 Y152.28999 Z76.00000 F20000.00000
G0 X133.94299 Y152.55400 Z76.00000 F20000.00000
G0 X133.94299 Y152.55400 Z75.80000 F20000.00000
G0 X133.94299 Y152.55400 Z75.60000 F20000.00000
; Layers: 812
G0 X133.94299 Y152.55400 Z75.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X134.86000 Y99.66800 Z75.60000 E1.74550 F2400.00000
G1 X146.25700 Y99.86600 Z75.60000 E0.37616 F2400.00000
G1 X157.80299 Y100.06600 Z75.60000 E0.38107 F2400.00000
G1 X156.88499 Y152.95200 Z75.60000 E1.74550 F2400.00000
G1 X133.94299 Y152.55400 Z75.60000 E0.75720 F2400.00000
G1 X134.06100 Y152.55600 Z75.60000 E0.00380 F2400.00000
; Layers: 813
G0 X134.06100 Y152.55600 Z75.80000 F2400.00000
G1 X134.97800 Y99.67000 Z75.80000 E1.74550 F2400.00000
G1 X146.28600 Y99.86600 Z75.80000 E0.37322 F2400.00000
G1 X157.92101 Y100.06800 Z75.80000 E0.38401 F2400.00000
G1 X157.00301 Y152.95399 Z75.80000 E1.74550 F2400.00000
G1 X134.06100 Y152.55600 Z75.80000 E0.75720 F2400.00000
G1 X134.10798 Y149.84696 Z75.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 814
G0 X134.06100 Y152.55600 Z76.20000 F20000.00000
G0 X118.59500 Y152.28799 Z76.20000 F20000.00000
G0 X118.59500 Y152.28799 Z76.00000 F20000.00000
G0 X118.59500 Y152.28799 Z75.80000 F20000.00000
; Layers: 815
G0 X118.59500 Y152.28799 Z75.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.34700 Y151.93700 Z75.80000 E0.66828 F2400.00000
G1 X99.26500 Y99.05100 Z75.80000 E1.74550 F2400.00000
G1 X99.29100 Y99.05100 Z75.80000 E0.00086 F2400.00000
G1 X119.51200 Y99.40200 Z75.80000 E0.66739 F2400.00000
G1 X118.59500 Y152.28799 Z75.80000 E1.74550 F2400.00000
G1 X118.47800 Y152.28600 Z75.80000 E0.00377 F2400.00000
; Layers: 816
G0 X118.47800 Y152.28600 Z76.00000 F2400.00000
G1 X98.22500 Y151.93500 Z76.00000 E0.66845 F2400.00000
G1 X99.14200 Y99.04900 Z76.00000 E1.74550 F2400.00000
G1 X99.46100 Y99.05400 Z76.00000 E0.01053 F2400.00000
G1 X119.39500 Y99.40000 Z76.00000 E0.65792 F2400.00000
G1 X118.47800 Y152.28600 Z76.00000 E1.74550 F2400.00000
G1 X115.76896 Y152.23905 Z76.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 817
G0 X118.47800 Y152.28600 Z76.40000 F20000.00000
G0 X134.17799 Y152.55800 Z76.40000 F20000.00000
G0 X134.17799 Y152.55800 Z76.20000 F20000.00000
G0 X134.17799 Y152.55800 Z76.00000 F20000.00000
; Layers: 818
G0 X134.17799 Y152.55800 Z76.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.09599 Y99.67200 Z76.00000 E1.74550 F2400.00000
G1 X146.31500 Y99.86700 Z76.00000 E0.37028 F2400.00000
G1 X158.03900 Y100.07000 Z76.00000 E0.38695 F2400.00000
G1 X157.12100 Y152.95599 Z76.00000 E1.74550 F2400.00000
G1 X134.17799 Y152.55800 Z76.00000 E0.75723 F2400.00000
G1 X134.29601 Y152.56000 Z76.00000 E0.00380 F2400.00000
; Layers: 819
G0 X134.29601 Y152.56000 Z76.20000 F2400.00000
G1 X135.21400 Y99.67400 Z76.20000 E1.74550 F2400.00000
G1 X146.34399 Y99.86700 Z76.20000 E0.36734 F2400.00000
G1 X158.15700 Y100.07200 Z76.20000 E0.38989 F2400.00000
G1 X157.23900 Y152.95799 Z76.20000 E1.74550 F2400.00000
G1 X134.29601 Y152.56000 Z76.20000 E0.75723 F2400.00000
G1 X134.34303 Y149.85096 Z76.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 820
G0 X134.29601 Y152.56000 Z76.60000 F20000.00000
G0 X118.36100 Y152.28400 Z76.60000 F20000.00000
G0 X118.36100 Y152.28400 Z76.40000 F20000.00000
G0 X118.36100 Y152.28400 Z76.20000 F20000.00000
; Layers: 821
G0 X118.36100 Y152.28400 Z76.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X98.10300 Y151.93201 Z76.20000 E0.66862 F2400.00000
G1 X99.02000 Y99.04600 Z76.20000 E1.74550 F2400.00000
G1 X99.63200 Y99.05700 Z76.20000 E0.02020 F2400.00000
G1 X119.27800 Y99.39800 Z76.20000 E0.64842 F2400.00000
G1 X118.36100 Y152.28400 Z76.20000 E1.74550 F2400.00000
G1 X118.24400 Y152.28200 Z76.20000 E0.00377 F2400.00000
; Layers: 822
G0 X118.24400 Y152.28200 Z76.40000 F2400.00000
G1 X97.98100 Y151.92999 Z76.40000 E0.66878 F2400.00000
G1 X98.89800 Y99.04400 Z76.40000 E1.74550 F2400.00000
G1 X99.80200 Y99.06000 Z76.40000 E0.02984 F2400.00000
G1 X119.16100 Y99.39600 Z76.40000 E0.63894 F2400.00000
G1 X118.24400 Y152.28200 Z76.40000 E1.74550 F2400.00000
G1 X115.53496 Y152.23494 Z76.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 823
G0 X118.24400 Y152.28200 Z76.80000 F20000.00000
G0 X134.41400 Y152.56200 Z76.80000 F20000.00000
G0 X134.41400 Y152.56200 Z76.60000 F20000.00000
G0 X134.41400 Y152.56200 Z76.40000 F20000.00000
; Layers: 824
G0 X134.41400 Y152.56200 Z76.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.33099 Y99.67600 Z76.40000 E1.74550 F2400.00000
G1 X146.37300 Y99.86800 Z76.40000 E0.36444 F2400.00000
G1 X158.27499 Y100.07400 Z76.40000 E0.39282 F2400.00000
G1 X157.35800 Y152.96001 Z76.40000 E1.74550 F2400.00000
G1 X134.41400 Y152.56200 Z76.40000 E0.75727 F2400.00000
G1 X134.53200 Y152.56400 Z76.40000 E0.00380 F2400.00000
; Layers: 825
G0 X134.53200 Y152.56400 Z76.60000 F2400.00000
G1 X135.44901 Y99.67800 Z76.60000 E1.74550 F2400.00000
G1 X146.40199 Y99.86800 Z76.60000 E0.36150 F2400.00000
G1 X158.39301 Y100.07600 Z76.60000 E0.39576 F2400.00000
G1 X157.47600 Y152.96201 Z76.60000 E1.74550 F2400.00000
G1 X134.53200 Y152.56400 Z76.60000 E0.75727 F2400.00000
G1 X134.57897 Y149.85496 Z76.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 826
G0 X134.53200 Y152.56400 Z77.00000 F20000.00000
G0 X118.12700 Y152.28000 Z77.00000 F20000.00000
G0 X118.12700 Y152.28000 Z76.80000 F20000.00000
G0 X118.12700 Y152.28000 Z76.60000 F20000.00000
; Layers: 827
G0 X118.12700 Y152.28000 Z76.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X97.85900 Y151.92799 Z76.60000 E0.66894 F2400.00000
G1 X98.77600 Y99.04200 Z76.60000 E1.74550 F2400.00000
G1 X99.97200 Y99.06300 Z76.60000 E0.03947 F2400.00000
G1 X119.04400 Y99.39400 Z76.60000 E0.62947 F2400.00000
G1 X118.12700 Y152.28000 Z76.60000 E1.74550 F2400.00000
G1 X118.01000 Y152.27800 Z76.60000 E0.00377 F2400.00000
; Layers: 828
G0 X118.01000 Y152.27800 Z76.80000 F2400.00000
G1 X97.73700 Y151.92599 Z76.80000 E0.66911 F2400.00000
G1 X98.65400 Y99.04000 Z76.80000 E1.74550 F2400.00000
G1 X100.14200 Y99.06600 Z76.80000 E0.04911 F2400.00000
G1 X118.92700 Y99.39200 Z76.80000 E0.62000 F2400.00000
G1 X118.01000 Y152.27800 Z76.80000 E1.74550 F2400.00000
G1 X115.30096 Y152.23096 Z76.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 829
G0 X118.01000 Y152.27800 Z77.20000 F20000.00000
G0 X134.64999 Y152.56599 Z77.20000 F20000.00000
G0 X134.64999 Y152.56599 Z77.00000 F20000.00000
G0 X134.64999 Y152.56599 Z76.80000 F20000.00000
; Layers: 830
G0 X134.64999 Y152.56599 Z76.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.56700 Y99.68000 Z76.80000 E1.74550 F2400.00000
G1 X146.43100 Y99.86900 Z76.80000 E0.35857 F2400.00000
G1 X158.51100 Y100.07800 Z76.80000 E0.39870 F2400.00000
G1 X157.59399 Y152.96400 Z76.80000 E1.74550 F2400.00000
G1 X134.64999 Y152.56599 Z76.80000 E0.75727 F2400.00000
G1 X134.76801 Y152.56799 Z76.80000 E0.00380 F2400.00000
; Layers: 831
G0 X134.76801 Y152.56799 Z77.00000 F2400.00000
G1 X135.68500 Y99.68200 Z77.00000 E1.74550 F2400.00000
G1 X146.46001 Y99.86900 Z77.00000 E0.35563 F2400.00000
G1 X158.62900 Y100.08000 Z77.00000 E0.40164 F2400.00000
G1 X157.71201 Y152.96600 Z77.00000 E1.74550 F2400.00000
G1 X134.76801 Y152.56799 Z77.00000 E0.75727 F2400.00000
G1 X134.81498 Y149.85895 Z77.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 832
G0 X134.76801 Y152.56799 Z77.40000 F20000.00000
G0 X117.89300 Y152.27600 Z77.40000 F20000.00000
G0 X117.89300 Y152.27600 Z77.20000 F20000.00000
G0 X117.89300 Y152.27600 Z77.00000 F20000.00000
; Layers: 833
G0 X117.89300 Y152.27600 Z77.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X97.61500 Y151.92400 Z77.00000 E0.66927 F2400.00000
G1 X98.53200 Y99.03800 Z77.00000 E1.74550 F2400.00000
G1 X100.31300 Y99.06900 Z77.00000 E0.05878 F2400.00000
G1 X118.81000 Y99.39000 Z77.00000 E0.61049 F2400.00000
G1 X117.89300 Y152.27600 Z77.00000 E1.74550 F2400.00000
G1 X117.77600 Y152.27400 Z77.00000 E0.00377 F2400.00000
; Layers: 834
G0 X117.77600 Y152.27400 Z77.20000 F2400.00000
G1 X97.49300 Y151.92200 Z77.20000 E0.66944 F2400.00000
G1 X98.41000 Y99.03600 Z77.20000 E1.74550 F2400.00000
G1 X100.48300 Y99.07200 Z77.20000 E0.06842 F2400.00000
G1 X118.69300 Y99.38800 Z77.20000 E0.60102 F2400.00000
G1 X117.77600 Y152.27400 Z77.20000 E1.74550 F2400.00000
G1 X115.06696 Y152.22699 Z77.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 835
G0 X117.77600 Y152.27400 Z77.60000 F20000.00000
G0 X134.88600 Y152.57001 Z77.60000 F20000.00000
G0 X134.88600 Y152.57001 Z77.40000 F20000.00000
G0 X134.88600 Y152.57001 Z77.20000 F20000.00000
; Layers: 836
G0 X134.88600 Y152.57001 Z77.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X135.80299 Y99.68400 Z77.20000 E1.74550 F2400.00000
G1 X146.48900 Y99.87000 Z77.20000 E0.35269 F2400.00000
G1 X158.74699 Y100.08200 Z77.20000 E0.40457 F2400.00000
G1 X157.83000 Y152.96800 Z77.20000 E1.74550 F2400.00000
G1 X134.88600 Y152.57001 Z77.20000 E0.75727 F2400.00000
G1 X135.00400 Y152.57201 Z77.20000 E0.00380 F2400.00000
; Layers: 837
G0 X135.00400 Y152.57201 Z77.40000 F2400.00000
G1 X135.92101 Y99.68600 Z77.40000 E1.74550 F2400.00000
G1 X146.51801 Y99.87000 Z77.40000 E0.34975 F2400.00000
G1 X158.86501 Y100.08400 Z77.40000 E0.40751 F2400.00000
G1 X157.94800 Y152.97000 Z77.40000 E1.74550 F2400.00000
G1 X135.00400 Y152.57201 Z77.40000 E0.75727 F2400.00000
G1 X135.05097 Y149.86297 Z77.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 838
G0 X135.00400 Y152.57201 Z77.80000 F20000.00000
G0 X117.65800 Y152.27200 Z77.80000 F20000.00000
G0 X117.65800 Y152.27200 Z77.60000 F20000.00000
G0 X117.65800 Y152.27200 Z77.40000 F20000.00000
; Layers: 839
G0 X117.65800 Y152.27200 Z77.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X97.37100 Y151.92000 Z77.40000 E0.66957 F2400.00000
G1 X98.28800 Y99.03400 Z77.40000 E1.74550 F2400.00000
G1 X100.65300 Y99.07500 Z77.40000 E0.07806 F2400.00000
G1 X118.57600 Y99.38600 Z77.40000 E0.59155 F2400.00000
G1 X117.65800 Y152.27200 Z77.40000 E1.74550 F2400.00000
G1 X117.54100 Y152.27000 Z77.40000 E0.00377 F2400.00000
; Layers: 840
G0 X117.54100 Y152.27000 Z77.60000 F2400.00000
G1 X97.24900 Y151.91800 Z77.60000 E0.66974 F2400.00000
G1 X98.16600 Y99.03200 Z77.60000 E1.74550 F2400.00000
G1 X100.82300 Y99.07800 Z77.60000 E0.08769 F2400.00000
G1 X118.45900 Y99.38400 Z77.60000 E0.58208 F2400.00000
G1 X117.54100 Y152.27000 Z77.60000 E1.74550 F2400.00000
G1 X114.83196 Y152.22301 Z77.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 841
G0 X117.54100 Y152.27000 Z78.00000 F20000.00000
G0 X135.12199 Y152.57401 Z78.00000 F20000.00000
G0 X135.12199 Y152.57401 Z77.80000 F20000.00000
G0 X135.12199 Y152.57401 Z77.60000 F20000.00000
; Layers: 842
G0 X135.12199 Y152.57401 Z77.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.03900 Y99.68800 Z77.60000 E1.74550 F2400.00000
G1 X146.54601 Y99.87100 Z77.60000 E0.34678 F2400.00000
G1 X158.98300 Y100.08600 Z77.60000 E0.41048 F2400.00000
G1 X158.06599 Y152.97200 Z77.60000 E1.74550 F2400.00000
G1 X135.12199 Y152.57401 Z77.60000 E0.75727 F2400.00000
G1 X135.23900 Y152.57700 Z77.60000 E0.00377 F2400.00000
; Layers: 843
G0 X135.23900 Y152.57700 Z77.80000 F2400.00000
G1 X136.15700 Y99.69100 Z77.80000 E1.74550 F2400.00000
G1 X146.57500 Y99.87100 Z77.80000 E0.34385 F2400.00000
G1 X159.10100 Y100.08800 Z77.80000 E0.41342 F2400.00000
G1 X158.18401 Y152.97400 Z77.80000 E1.74550 F2400.00000
G1 X135.23900 Y152.57700 Z77.80000 E0.75730 F2400.00000
G1 X135.28602 Y149.86796 Z77.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 844
G0 X135.23900 Y152.57700 Z78.20000 F20000.00000
G0 X117.42400 Y152.26801 Z78.20000 F20000.00000
G0 X117.42400 Y152.26801 Z78.00000 F20000.00000
G0 X117.42400 Y152.26801 Z77.80000 F20000.00000
; Layers: 845
G0 X117.42400 Y152.26801 Z77.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X97.12600 Y151.91499 Z77.80000 E0.66994 F2400.00000
G1 X98.04400 Y99.02900 Z77.80000 E1.74550 F2400.00000
G1 X100.99400 Y99.08100 Z77.80000 E0.09737 F2400.00000
G1 X118.34200 Y99.38200 Z77.80000 E0.57257 F2400.00000
G1 X117.42400 Y152.26801 Z77.80000 E1.74550 F2400.00000
G1 X117.30700 Y152.26500 Z77.80000 E0.00377 F2400.00000
; Layers: 846
G0 X117.30700 Y152.26500 Z78.00000 F2400.00000
G1 X97.00400 Y151.91299 Z78.00000 E0.67010 F2400.00000
G1 X97.92200 Y99.02700 Z78.00000 E1.74550 F2400.00000
G1 X101.16400 Y99.08400 Z78.00000 E0.10700 F2400.00000
G1 X118.22500 Y99.38000 Z78.00000 E0.56310 F2400.00000
G1 X117.30700 Y152.26500 Z78.00000 E1.74547 F2400.00000
G1 X114.59796 Y152.21803 Z78.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 847
G0 X117.30700 Y152.26500 Z78.40000 F20000.00000
G0 X135.35699 Y152.57899 Z78.40000 F20000.00000
G0 X135.35699 Y152.57899 Z78.20000 F20000.00000
G0 X135.35699 Y152.57899 Z78.00000 F20000.00000
; Layers: 848
G0 X135.35699 Y152.57899 Z78.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.27499 Y99.69300 Z78.00000 E1.74550 F2400.00000
G1 X146.60400 Y99.87200 Z78.00000 E0.34091 F2400.00000
G1 X159.22000 Y100.09100 Z78.00000 E0.41639 F2400.00000
G1 X158.30200 Y152.97701 Z78.00000 E1.74550 F2400.00000
G1 X135.35699 Y152.57899 Z78.00000 E0.75730 F2400.00000
G1 X135.47501 Y152.58099 Z78.00000 E0.00380 F2400.00000
; Layers: 849
G0 X135.47501 Y152.58099 Z78.20000 F2400.00000
G1 X136.39200 Y99.69500 Z78.20000 E1.74550 F2400.00000
G1 X146.63300 Y99.87200 Z78.20000 E0.33800 F2400.00000
G1 X159.33800 Y100.09300 Z78.20000 E0.41933 F2400.00000
G1 X158.42000 Y152.97900 Z78.20000 E1.74550 F2400.00000
G1 X135.47501 Y152.58099 Z78.20000 E0.75730 F2400.00000
G1 X135.52198 Y149.87195 Z78.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 850
G0 X135.47501 Y152.58099 Z78.60000 F20000.00000
G0 X117.19000 Y152.26300 Z78.60000 F20000.00000
G0 X117.19000 Y152.26300 Z78.40000 F20000.00000
G0 X117.19000 Y152.26300 Z78.20000 F20000.00000
; Layers: 851
G0 X117.19000 Y152.26300 Z78.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X96.88200 Y151.91100 Z78.20000 E0.67026 F2400.00000
G1 X97.80000 Y99.02500 Z78.20000 E1.74550 F2400.00000
G1 X101.33400 Y99.08700 Z78.20000 E0.11664 F2400.00000
G1 X118.10800 Y99.37700 Z78.20000 E0.55362 F2400.00000
G1 X117.19000 Y152.26300 Z78.20000 E1.74550 F2400.00000
G1 X117.07300 Y152.26100 Z78.20000 E0.00377 F2400.00000
; Layers: 852
G0 X117.07300 Y152.26100 Z78.40000 F2400.00000
G1 X96.76000 Y151.90900 Z78.40000 E0.67043 F2400.00000
G1 X97.67800 Y99.02300 Z78.40000 E1.74550 F2400.00000
G1 X101.50400 Y99.08900 Z78.40000 E0.12628 F2400.00000
G1 X117.99100 Y99.37500 Z78.40000 E0.54415 F2400.00000
G1 X117.07300 Y152.26100 Z78.40000 E1.74550 F2400.00000
G1 X114.36396 Y152.21406 Z78.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 853
G0 X117.07300 Y152.26100 Z78.80000 F20000.00000
G0 X135.59300 Y152.58299 Z78.80000 F20000.00000
G0 X135.59300 Y152.58299 Z78.60000 F20000.00000
G0 X135.59300 Y152.58299 Z78.40000 F20000.00000
; Layers: 854
G0 X135.59300 Y152.58299 Z78.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.50999 Y99.69700 Z78.40000 E1.74550 F2400.00000
G1 X146.66200 Y99.87300 Z78.40000 E0.33507 F2400.00000
G1 X159.45599 Y100.09500 Z78.40000 E0.42227 F2400.00000
G1 X158.53799 Y152.98100 Z78.40000 E1.74550 F2400.00000
G1 X135.59300 Y152.58299 Z78.40000 E0.75730 F2400.00000
G1 X135.71100 Y152.58501 Z78.40000 E0.00380 F2400.00000
; Layers: 855
G0 X135.71100 Y152.58501 Z78.60000 F2400.00000
G1 X136.62801 Y99.69900 Z78.60000 E1.74550 F2400.00000
G1 X146.69099 Y99.87300 Z78.60000 E0.33213 F2400.00000
G1 X159.57401 Y100.09700 Z78.60000 E0.42520 F2400.00000
G1 X158.65601 Y152.98300 Z78.60000 E1.74550 F2400.00000
G1 X135.71100 Y152.58501 Z78.60000 E0.75730 F2400.00000
G1 X135.75797 Y149.87597 Z78.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 856
G0 X135.71100 Y152.58501 Z79.00000 F20000.00000
G0 X116.95600 Y152.25900 Z79.00000 F20000.00000
G0 X116.95600 Y152.25900 Z78.80000 F20000.00000
G0 X116.95600 Y152.25900 Z78.60000 F20000.00000
; Layers: 857
G0 X116.95600 Y152.25900 Z78.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X96.63800 Y151.90700 Z78.60000 E0.67059 F2400.00000
G1 X97.55500 Y99.02100 Z78.60000 E1.74550 F2400.00000
G1 X101.67400 Y99.09200 Z78.60000 E0.13595 F2400.00000
G1 X117.87400 Y99.37300 Z78.60000 E0.53468 F2400.00000
G1 X116.95600 Y152.25900 Z78.60000 E1.74550 F2400.00000
G1 X116.83900 Y152.25700 Z78.60000 E0.00377 F2400.00000
; Layers: 858
G0 X116.83900 Y152.25700 Z78.80000 F2400.00000
G1 X96.51600 Y151.90500 Z78.80000 E0.67076 F2400.00000
G1 X97.43300 Y99.01900 Z78.80000 E1.74550 F2400.00000
G1 X101.84500 Y99.09500 Z78.80000 E0.14562 F2400.00000
G1 X117.75700 Y99.37100 Z78.80000 E0.52518 F2400.00000
G1 X116.83900 Y152.25700 Z78.80000 E1.74550 F2400.00000
G1 X114.12996 Y152.21008 Z78.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 859
G0 X116.83900 Y152.25700 Z79.20000 F20000.00000
G0 X135.82899 Y152.58701 Z79.20000 F20000.00000
G0 X135.82899 Y152.58701 Z79.00000 F20000.00000
G0 X135.82899 Y152.58701 Z78.80000 F20000.00000
; Layers: 860
G0 X135.82899 Y152.58701 Z78.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.74600 Y99.70100 Z78.80000 E1.74550 F2400.00000
G1 X146.72000 Y99.87400 Z78.80000 E0.32919 F2400.00000
G1 X159.69200 Y100.09900 Z78.80000 E0.42814 F2400.00000
G1 X158.77499 Y152.98500 Z78.80000 E1.74550 F2400.00000
G1 X135.82899 Y152.58701 Z78.80000 E0.75733 F2400.00000
G1 X135.94701 Y152.58900 Z78.80000 E0.00380 F2400.00000
; Layers: 861
G0 X135.94701 Y152.58900 Z79.00000 F2400.00000
G1 X136.86400 Y99.70300 Z79.00000 E1.74550 F2400.00000
G1 X146.74899 Y99.87400 Z79.00000 E0.32625 F2400.00000
G1 X159.81000 Y100.10100 Z79.00000 E0.43108 F2400.00000
G1 X158.89301 Y152.98700 Z79.00000 E1.74550 F2400.00000
G1 X135.94701 Y152.58900 Z79.00000 E0.75733 F2400.00000
G1 X135.99398 Y149.87996 Z79.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 862
G0 X135.94701 Y152.58900 Z79.40000 F20000.00000
G0 X116.72200 Y152.25500 Z79.40000 F20000.00000
G0 X116.72200 Y152.25500 Z79.20000 F20000.00000
G0 X116.72200 Y152.25500 Z79.00000 F20000.00000
; Layers: 863
G0 X116.72200 Y152.25500 Z79.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X96.39400 Y151.90300 Z79.00000 E0.67092 F2400.00000
G1 X97.31100 Y99.01700 Z79.00000 E1.74550 F2400.00000
G1 X102.01500 Y99.09800 Z79.00000 E0.15526 F2400.00000
G1 X117.63900 Y99.36900 Z79.00000 E0.51567 F2400.00000
G1 X116.72200 Y152.25500 Z79.00000 E1.74550 F2400.00000
G1 X116.60500 Y152.25301 Z79.00000 E0.00377 F2400.00000
; Layers: 864
G0 X116.60500 Y152.25301 Z79.20000 F2400.00000
G1 X96.27200 Y151.90100 Z79.20000 E0.67109 F2400.00000
G1 X97.18900 Y99.01500 Z79.20000 E1.74550 F2400.00000
G1 X102.18500 Y99.10100 Z79.20000 E0.16489 F2400.00000
G1 X117.52200 Y99.36700 Z79.20000 E0.50620 F2400.00000
G1 X116.60500 Y152.25301 Z79.20000 E1.74550 F2400.00000
G1 X113.89596 Y152.20611 Z79.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 865
G0 X116.60500 Y152.25301 Z79.60000 F20000.00000
G0 X136.06500 Y152.59100 Z79.60000 F20000.00000
G0 X136.06500 Y152.59100 Z79.40000 F20000.00000
G0 X136.06500 Y152.59100 Z79.20000 F20000.00000
; Layers: 866
G0 X136.06500 Y152.59100 Z79.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X136.98199 Y99.70500 Z79.20000 E1.74550 F2400.00000
G1 X146.77800 Y99.87500 Z79.20000 E0.32332 F2400.00000
G1 X159.92799 Y100.10300 Z79.20000 E0.43402 F2400.00000
G1 X159.01100 Y152.98900 Z79.20000 E1.74550 F2400.00000
G1 X136.06500 Y152.59100 Z79.20000 E0.75733 F2400.00000
G1 X136.18201 Y152.59300 Z79.20000 E0.00377 F2400.00000
; Layers: 867
G0 X136.18201 Y152.59300 Z79.40000 F2400.00000
G1 X137.10001 Y99.70700 Z79.40000 E1.74550 F2400.00000
G1 X146.80701 Y99.87500 Z79.40000 E0.32038 F2400.00000
G1 X160.04601 Y100.10500 Z79.40000 E0.43695 F2400.00000
G1 X159.12900 Y152.99100 Z79.40000 E1.74550 F2400.00000
G1 X136.18201 Y152.59300 Z79.40000 E0.75736 F2400.00000
G1 X136.22903 Y149.88396 Z79.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 868
G0 X136.18201 Y152.59300 Z79.80000 F20000.00000
G0 X116.48800 Y152.25101 Z79.80000 F20000.00000
G0 X116.48800 Y152.25101 Z79.60000 F20000.00000
G0 X116.48800 Y152.25101 Z79.40000 F20000.00000
; Layers: 869
G0 X116.48800 Y152.25101 Z79.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X96.15000 Y151.89900 Z79.40000 E0.67125 F2400.00000
G1 X97.06700 Y99.01300 Z79.40000 E1.74550 F2400.00000
G1 X102.35500 Y99.10400 Z79.40000 E0.17453 F2400.00000
G1 X117.40500 Y99.36500 Z79.40000 E0.49672 F2400.00000
G1 X116.48800 Y152.25101 Z79.40000 E1.74550 F2400.00000
G1 X116.37100 Y152.24899 Z79.40000 E0.00377 F2400.00000
; Layers: 870
G0 X116.37100 Y152.24899 Z79.60000 F2400.00000
G1 X96.02800 Y151.89600 Z79.60000 E0.67142 F2400.00000
G1 X96.94500 Y99.01000 Z79.60000 E1.74550 F2400.00000
G1 X102.52600 Y99.10700 Z79.60000 E0.18420 F2400.00000
G1 X117.28800 Y99.36300 Z79.60000 E0.48722 F2400.00000
G1 X116.37100 Y152.24899 Z79.60000 E1.74550 F2400.00000
G1 X113.66196 Y152.20198 Z79.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 871
G0 X116.37100 Y152.24899 Z80.00000 F20000.00000
G0 X136.30000 Y152.59500 Z80.00000 F20000.00000
G0 X136.30000 Y152.59500 Z79.80000 F20000.00000
G0 X136.30000 Y152.59500 Z79.60000 F20000.00000
; Layers: 872
G0 X136.30000 Y152.59500 Z79.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.21800 Y99.70900 Z79.60000 E1.74550 F2400.00000
G1 X146.83501 Y99.87600 Z79.60000 E0.31741 F2400.00000
G1 X160.16400 Y100.10700 Z79.60000 E0.43992 F2400.00000
G1 X159.24699 Y152.99300 Z79.60000 E1.74550 F2400.00000
G1 X136.30000 Y152.59500 Z79.60000 E0.75736 F2400.00000
G1 X136.41800 Y152.59700 Z79.60000 E0.00380 F2400.00000
; Layers: 873
G0 X136.41800 Y152.59700 Z79.80000 F2400.00000
G1 X137.33501 Y99.71100 Z79.80000 E1.74550 F2400.00000
G1 X146.86400 Y99.87600 Z79.80000 E0.31450 F2400.00000
G1 X160.28200 Y100.10900 Z79.80000 E0.44286 F2400.00000
G1 X159.36501 Y152.99500 Z79.80000 E1.74550 F2400.00000
G1 X136.41800 Y152.59700 Z79.80000 E0.75737 F2400.00000
G1 X136.46497 Y149.88796 Z79.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 874
G0 X136.41800 Y152.59700 Z80.20000 F20000.00000
G0 X116.25400 Y152.24699 Z80.20000 F20000.00000
G0 X116.25400 Y152.24699 Z80.00000 F20000.00000
G0 X116.25400 Y152.24699 Z79.80000 F20000.00000
; Layers: 875
G0 X116.25400 Y152.24699 Z79.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X95.90600 Y151.89400 Z79.80000 E0.67159 F2400.00000
G1 X96.82300 Y99.00800 Z79.80000 E1.74550 F2400.00000
G1 X102.69600 Y99.11000 Z79.80000 E0.19384 F2400.00000
G1 X117.17100 Y99.36100 Z79.80000 E0.47775 F2400.00000
G1 X116.25400 Y152.24699 Z79.80000 E1.74550 F2400.00000
G1 X116.13700 Y152.24500 Z79.80000 E0.00377 F2400.00000
; Layers: 876
G0 X116.13700 Y152.24500 Z80.00000 F2400.00000
G1 X95.78400 Y151.89200 Z80.00000 E0.67175 F2400.00000
G1 X96.70100 Y99.00600 Z80.00000 E1.74550 F2400.00000
G1 X102.86600 Y99.11300 Z80.00000 E0.20348 F2400.00000
G1 X117.05400 Y99.35900 Z80.00000 E0.46827 F2400.00000
G1 X116.13700 Y152.24500 Z80.00000 E1.74550 F2400.00000
G1 X113.42796 Y152.19801 Z80.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 877
G0 X116.13700 Y152.24500 Z80.40000 F20000.00000
G0 X136.53600 Y152.59900 Z80.40000 F20000.00000
G0 X136.53600 Y152.59900 Z80.20000 F20000.00000
G0 X136.53600 Y152.59900 Z80.00000 F20000.00000
; Layers: 878
G0 X136.53600 Y152.59900 Z80.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.45300 Y99.71300 Z80.00000 E1.74550 F2400.00000
G1 X146.89301 Y99.87700 Z80.00000 E0.31157 F2400.00000
G1 X160.39999 Y100.11100 Z80.00000 E0.44580 F2400.00000
G1 X159.48300 Y152.99699 Z80.00000 E1.74550 F2400.00000
G1 X136.53600 Y152.59900 Z80.00000 E0.75737 F2400.00000
G1 X136.65401 Y152.60100 Z80.00000 E0.00380 F2400.00000
; Layers: 879
G0 X136.65401 Y152.60100 Z80.20000 F2400.00000
G1 X137.57100 Y99.71500 Z80.20000 E1.74550 F2400.00000
G1 X146.92200 Y99.87700 Z80.20000 E0.30863 F2400.00000
G1 X160.51801 Y100.11300 Z80.20000 E0.44874 F2400.00000
G1 X159.60100 Y152.99899 Z80.20000 E1.74550 F2400.00000
G1 X136.65401 Y152.60100 Z80.20000 E0.75736 F2400.00000
G1 X136.70098 Y149.89196 Z80.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 880
G0 X136.65401 Y152.60100 Z80.60000 F20000.00000
G0 X116.02000 Y152.24300 Z80.60000 F20000.00000
G0 X116.02000 Y152.24300 Z80.40000 F20000.00000
G0 X116.02000 Y152.24300 Z80.20000 F20000.00000
; Layers: 881
G0 X116.02000 Y152.24300 Z80.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X95.66200 Y151.89000 Z80.20000 E0.67191 F2400.00000
G1 X96.57900 Y99.00400 Z80.20000 E1.74550 F2400.00000
G1 X103.03600 Y99.11600 Z80.20000 E0.21311 F2400.00000
G1 X116.93700 Y99.35700 Z80.20000 E0.45880 F2400.00000
G1 X116.02000 Y152.24300 Z80.20000 E1.74550 F2400.00000
G1 X115.90300 Y152.24100 Z80.20000 E0.00377 F2400.00000
; Layers: 882
G0 X115.90300 Y152.24100 Z80.40000 F2400.00000
G1 X95.53900 Y151.88800 Z80.40000 E0.67211 F2400.00000
G1 X96.45700 Y99.00200 Z80.40000 E1.74550 F2400.00000
G1 X103.20600 Y99.11900 Z80.40000 E0.22275 F2400.00000
G1 X116.82000 Y99.35500 Z80.40000 E0.44933 F2400.00000
G1 X115.90300 Y152.24100 Z80.40000 E1.74550 F2400.00000
G1 X113.19396 Y152.19404 Z80.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 883
G0 X115.90300 Y152.24100 Z80.80000 F20000.00000
G0 X136.77200 Y152.60300 Z80.80000 F20000.00000
G0 X136.77200 Y152.60300 Z80.60000 F20000.00000
G0 X136.77200 Y152.60300 Z80.40000 F20000.00000
; Layers: 884
G0 X136.77200 Y152.60300 Z80.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.68900 Y99.71700 Z80.40000 E1.74550 F2400.00000
G1 X146.95100 Y99.87800 Z80.40000 E0.30569 F2400.00000
G1 X160.63699 Y100.11500 Z80.40000 E0.45171 F2400.00000
G1 X159.71899 Y153.00101 Z80.40000 E1.74550 F2400.00000
G1 X136.77200 Y152.60300 Z80.40000 E0.75736 F2400.00000
G1 X136.89000 Y152.60500 Z80.40000 E0.00380 F2400.00000
; Layers: 885
G0 X136.89000 Y152.60500 Z80.60000 F2400.00000
G1 X137.80701 Y99.71900 Z80.60000 E1.74550 F2400.00000
G1 X146.98000 Y99.87800 Z80.60000 E0.30275 F2400.00000
G1 X160.75500 Y100.11700 Z80.60000 E0.45464 F2400.00000
G1 X159.83701 Y153.00301 Z80.60000 E1.74550 F2400.00000
G1 X136.89000 Y152.60500 Z80.60000 E0.75737 F2400.00000
G1 X136.93697 Y149.89596 Z80.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 886
G0 X136.89000 Y152.60500 Z81.00000 F20000.00000
G0 X115.78600 Y152.23900 Z81.00000 F20000.00000
G0 X115.78600 Y152.23900 Z80.80000 F20000.00000
G0 X115.78600 Y152.23900 Z80.60000 F20000.00000
; Layers: 887
G0 X115.78600 Y152.23900 Z80.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X95.41700 Y151.88600 Z80.60000 E0.67228 F2400.00000
G1 X96.33500 Y99.00000 Z80.60000 E1.74550 F2400.00000
G1 X103.37700 Y99.12200 Z80.60000 E0.23242 F2400.00000
G1 X116.70300 Y99.35300 Z80.60000 E0.43982 F2400.00000
G1 X115.78600 Y152.23900 Z80.60000 E1.74550 F2400.00000
G1 X115.66900 Y152.23700 Z80.60000 E0.00377 F2400.00000
; Layers: 888
G0 X115.66900 Y152.23700 Z80.80000 F2400.00000
G1 X95.29500 Y151.88400 Z80.80000 E0.67244 F2400.00000
G1 X96.21300 Y98.99800 Z80.80000 E1.74550 F2400.00000
G1 X103.54700 Y99.12500 Z80.80000 E0.24206 F2400.00000
G1 X116.58600 Y99.35100 Z80.80000 E0.43035 F2400.00000
G1 X115.66900 Y152.23700 Z80.80000 E1.74550 F2400.00000
G1 X112.95996 Y152.19006 Z80.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 889
G0 X115.66900 Y152.23700 Z81.20000 F20000.00000
G0 X137.00800 Y152.60699 Z81.20000 F20000.00000
G0 X137.00800 Y152.60699 Z81.00000 F20000.00000
G0 X137.00800 Y152.60699 Z80.80000 F20000.00000
; Layers: 890
G0 X137.00800 Y152.60699 Z80.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X137.92500 Y99.72100 Z80.80000 E1.74550 F2400.00000
G1 X147.00900 Y99.87900 Z80.80000 E0.29982 F2400.00000
G1 X160.87300 Y100.11900 Z80.80000 E0.45758 F2400.00000
G1 X159.95500 Y153.00500 Z80.80000 E1.74550 F2400.00000
G1 X137.00800 Y152.60699 Z80.80000 E0.75737 F2400.00000
G1 X137.12500 Y152.60899 Z80.80000 E0.00377 F2400.00000
; Layers: 891
G0 X137.12500 Y152.60899 Z81.00000 F2400.00000
G1 X138.04300 Y99.72300 Z81.00000 E1.74550 F2400.00000
G1 X147.03799 Y99.87900 Z81.00000 E0.29688 F2400.00000
G1 X160.99100 Y100.12100 Z81.00000 E0.46052 F2400.00000
G1 X160.07300 Y153.00700 Z81.00000 E1.74550 F2400.00000
G1 X137.12500 Y152.60899 Z81.00000 E0.75740 F2400.00000
G1 X137.17202 Y149.89995 Z81.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 892
G0 X137.12500 Y152.60899 Z81.40000 F20000.00000
G0 X115.55200 Y152.23500 Z81.40000 F20000.00000
G0 X115.55200 Y152.23500 Z81.20000 F20000.00000
G0 X115.55200 Y152.23500 Z81.00000 F20000.00000
; Layers: 893
G0 X115.55200 Y152.23500 Z81.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X95.17300 Y151.88200 Z81.00000 E0.67261 F2400.00000
G1 X96.09100 Y98.99600 Z81.00000 E1.74550 F2400.00000
G1 X103.71700 Y99.12800 Z81.00000 E0.25170 F2400.00000
G1 X116.46900 Y99.34900 Z81.00000 E0.42088 F2400.00000
G1 X115.55200 Y152.23500 Z81.00000 E1.74550 F2400.00000
G1 X115.43500 Y152.23300 Z81.00000 E0.00377 F2400.00000
; Layers: 894
G0 X115.43500 Y152.23300 Z81.20000 F2400.00000
G1 X95.05100 Y151.87900 Z81.20000 E0.67277 F2400.00000
G1 X95.96800 Y98.99300 Z81.20000 E1.74550 F2400.00000
G1 X103.88700 Y99.13100 Z81.20000 E0.26137 F2400.00000
G1 X116.35200 Y99.34700 Z81.20000 E0.41141 F2400.00000
G1 X115.43500 Y152.23300 Z81.20000 E1.74550 F2400.00000
G1 X112.72596 Y152.18595 Z81.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 895
G0 X115.43500 Y152.23300 Z81.60000 F20000.00000
G0 X137.24300 Y152.61099 Z81.60000 F20000.00000
G0 X137.24300 Y152.61099 Z81.40000 F20000.00000
G0 X137.24300 Y152.61099 Z81.20000 F20000.00000
; Layers: 896
G0 X137.24300 Y152.61099 Z81.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.16100 Y99.72500 Z81.20000 E1.74550 F2400.00000
G1 X147.06700 Y99.88000 Z81.20000 E0.29394 F2400.00000
G1 X161.10899 Y100.12300 Z81.20000 E0.46346 F2400.00000
G1 X160.19200 Y153.00900 Z81.20000 E1.74550 F2400.00000
G1 X137.24300 Y152.61099 Z81.20000 E0.75743 F2400.00000
G1 X137.36099 Y152.61301 Z81.20000 E0.00380 F2400.00000
; Layers: 897
G0 X137.36099 Y152.61301 Z81.40000 F2400.00000
G1 X138.27901 Y99.72700 Z81.40000 E1.74550 F2400.00000
G1 X147.09599 Y99.88000 Z81.40000 E0.29100 F2400.00000
G1 X161.22701 Y100.12500 Z81.40000 E0.46639 F2400.00000
G1 X160.31000 Y153.01100 Z81.40000 E1.74550 F2400.00000
G1 X137.36099 Y152.61301 Z81.40000 E0.75743 F2400.00000
G1 X137.40802 Y149.90397 Z81.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 898
G0 X137.36099 Y152.61301 Z81.80000 F20000.00000
G0 X115.31800 Y152.23100 Z81.80000 F20000.00000
G0 X115.31800 Y152.23100 Z81.60000 F20000.00000
G0 X115.31800 Y152.23100 Z81.40000 F20000.00000
; Layers: 899
G0 X115.31800 Y152.23100 Z81.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X94.92900 Y151.87700 Z81.40000 E0.67294 F2400.00000
G1 X95.84600 Y98.99100 Z81.40000 E1.74550 F2400.00000
G1 X104.05800 Y99.13400 Z81.40000 E0.27104 F2400.00000
G1 X116.23500 Y99.34500 Z81.40000 E0.40190 F2400.00000
G1 X115.31800 Y152.23100 Z81.40000 E1.74550 F2400.00000
G1 X115.20100 Y152.22900 Z81.40000 E0.00377 F2400.00000
; Layers: 900
G0 X115.20100 Y152.22900 Z81.60000 F2400.00000
G1 X94.80700 Y151.87500 Z81.60000 E0.67310 F2400.00000
G1 X95.72400 Y98.98900 Z81.60000 E1.74550 F2400.00000
G1 X104.22800 Y99.13700 Z81.60000 E0.28067 F2400.00000
G1 X116.11800 Y99.34300 Z81.60000 E0.39243 F2400.00000
G1 X115.20100 Y152.22900 Z81.60000 E1.74550 F2400.00000
G1 X112.49196 Y152.18198 Z81.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 901
G0 X115.20100 Y152.22900 Z82.00000 F20000.00000
G0 X137.47900 Y152.61501 Z82.00000 F20000.00000
G0 X137.47900 Y152.61501 Z81.80000 F20000.00000
G0 X137.47900 Y152.61501 Z81.60000 F20000.00000
; Layers: 902
G0 X137.47900 Y152.61501 Z81.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.39600 Y99.72900 Z81.60000 E1.74550 F2400.00000
G1 X147.12399 Y99.88100 Z81.60000 E0.28807 F2400.00000
G1 X161.34500 Y100.12700 Z81.60000 E0.46936 F2400.00000
G1 X160.42799 Y153.01300 Z81.60000 E1.74550 F2400.00000
G1 X137.47900 Y152.61501 Z81.60000 E0.75743 F2400.00000
G1 X137.59700 Y152.61700 Z81.60000 E0.00380 F2400.00000
; Layers: 903
G0 X137.59700 Y152.61700 Z81.80000 F2400.00000
G1 X138.51401 Y99.73100 Z81.80000 E1.74550 F2400.00000
G1 X147.15300 Y99.88100 Z81.80000 E0.28513 F2400.00000
G1 X161.46300 Y100.12900 Z81.80000 E0.47230 F2400.00000
G1 X160.54601 Y153.01500 Z81.80000 E1.74550 F2400.00000
G1 X137.59700 Y152.61700 Z81.80000 E0.75743 F2400.00000
G1 X137.64397 Y149.90796 Z81.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 904
G0 X137.59700 Y152.61700 Z82.20000 F20000.00000
G0 X115.08400 Y152.22701 Z82.20000 F20000.00000
G0 X115.08400 Y152.22701 Z82.00000 F20000.00000
G0 X115.08400 Y152.22701 Z81.80000 F20000.00000
; Layers: 905
G0 X115.08400 Y152.22701 Z81.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X94.68500 Y151.87300 Z81.80000 E0.67327 F2400.00000
G1 X95.60200 Y98.98700 Z81.80000 E1.74550 F2400.00000
G1 X104.39800 Y99.14000 Z81.80000 E0.29031 F2400.00000
G1 X116.00100 Y99.34100 Z81.80000 E0.38296 F2400.00000
G1 X115.08400 Y152.22701 Z81.80000 E1.74550 F2400.00000
G1 X114.96700 Y152.22501 Z81.80000 E0.00377 F2400.00000
; Layers: 906
G0 X114.96700 Y152.22501 Z82.00000 F2400.00000
G1 X94.56300 Y151.87100 Z82.00000 E0.67343 F2400.00000
G1 X95.48000 Y98.98500 Z82.00000 E1.74550 F2400.00000
G1 X104.56800 Y99.14300 Z82.00000 E0.29995 F2400.00000
G1 X115.88400 Y99.33900 Z82.00000 E0.37348 F2400.00000
G1 X114.96700 Y152.22501 Z82.00000 E1.74550 F2400.00000
G1 X112.25796 Y152.17800 Z82.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 907
G0 X114.96700 Y152.22501 Z82.40000 F20000.00000
G0 X137.71500 Y152.61900 Z82.40000 F20000.00000
G0 X137.71500 Y152.61900 Z82.20000 F20000.00000
G0 X137.71500 Y152.61900 Z82.00000 F20000.00000
; Layers: 908
G0 X137.71500 Y152.61900 Z82.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.63200 Y99.73300 Z82.00000 E1.74550 F2400.00000
G1 X147.18201 Y99.88200 Z82.00000 E0.28219 F2400.00000
G1 X161.58099 Y100.13100 Z82.00000 E0.47524 F2400.00000
G1 X160.66400 Y153.01700 Z82.00000 E1.74550 F2400.00000
G1 X137.71500 Y152.61900 Z82.00000 E0.75743 F2400.00000
G1 X137.83299 Y152.62100 Z82.00000 E0.00380 F2400.00000
; Layers: 909
G0 X137.83299 Y152.62100 Z82.20000 F2400.00000
G1 X138.75000 Y99.73500 Z82.20000 E1.74550 F2400.00000
G1 X147.21100 Y99.88200 Z82.20000 E0.27926 F2400.00000
G1 X161.69901 Y100.13400 Z82.20000 E0.47818 F2400.00000
G1 X160.78200 Y153.02000 Z82.20000 E1.74550 F2400.00000
G1 X137.83299 Y152.62100 Z82.20000 E0.75743 F2400.00000
G1 X137.87997 Y149.91196 Z82.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 910
G0 X137.83299 Y152.62100 Z82.60000 F20000.00000
G0 X114.85000 Y152.22301 Z82.60000 F20000.00000
G0 X114.85000 Y152.22301 Z82.40000 F20000.00000
G0 X114.85000 Y152.22301 Z82.20000 F20000.00000
; Layers: 911
G0 X114.85000 Y152.22301 Z82.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X94.44100 Y151.86900 Z82.20000 E0.67360 F2400.00000
G1 X95.35800 Y98.98300 Z82.20000 E1.74550 F2400.00000
G1 X104.73900 Y99.14600 Z82.20000 E0.30962 F2400.00000
G1 X115.76700 Y99.33700 Z82.20000 E0.36398 F2400.00000
G1 X114.85000 Y152.22301 Z82.20000 E1.74550 F2400.00000
G1 X114.73300 Y152.22099 Z82.20000 E0.00377 F2400.00000
; Layers: 912
G0 X114.73300 Y152.22099 Z82.40000 F2400.00000
G1 X94.31900 Y151.86700 Z82.40000 E0.67376 F2400.00000
G1 X95.23600 Y98.98100 Z82.40000 E1.74550 F2400.00000
G1 X104.90900 Y99.14900 Z82.40000 E0.31926 F2400.00000
G1 X115.65000 Y99.33500 Z82.40000 E0.35451 F2400.00000
G1 X114.73300 Y152.22099 Z82.40000 E1.74550 F2400.00000
G1 X112.02396 Y152.17402 Z82.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 913
G0 X114.73300 Y152.22099 Z82.80000 F20000.00000
G0 X137.95100 Y152.62399 Z82.80000 F20000.00000
G0 X137.95100 Y152.62399 Z82.60000 F20000.00000
G0 X137.95100 Y152.62399 Z82.40000 F20000.00000
; Layers: 914
G0 X137.95100 Y152.62399 Z82.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X138.86800 Y99.73800 Z82.40000 E1.74550 F2400.00000
G1 X147.24001 Y99.88300 Z82.40000 E0.27632 F2400.00000
G1 X161.81700 Y100.13600 Z82.40000 E0.48111 F2400.00000
G1 X160.89999 Y153.02200 Z82.40000 E1.74550 F2400.00000
G1 X137.95100 Y152.62399 Z82.40000 E0.75743 F2400.00000
G1 X138.06900 Y152.62601 Z82.40000 E0.00380 F2400.00000
; Layers: 915
G0 X138.06900 Y152.62601 Z82.60000 F2400.00000
G1 X138.98599 Y99.74000 Z82.60000 E1.74550 F2400.00000
G1 X147.26900 Y99.88300 Z82.60000 E0.27338 F2400.00000
G1 X161.93500 Y100.13800 Z82.60000 E0.48405 F2400.00000
G1 X161.01801 Y153.02400 Z82.60000 E1.74550 F2400.00000
G1 X138.06900 Y152.62601 Z82.60000 E0.75743 F2400.00000
G1 X138.11597 Y149.91697 Z82.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 916
G0 X138.06900 Y152.62601 Z83.00000 F20000.00000
G0 X114.61600 Y152.21899 Z83.00000 F20000.00000
G0 X114.61600 Y152.21899 Z82.80000 F20000.00000
G0 X114.61600 Y152.21899 Z82.60000 F20000.00000
; Layers: 917
G0 X114.61600 Y152.21899 Z82.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X94.19700 Y151.86501 Z82.60000 E0.67393 F2400.00000
G1 X95.11400 Y98.97900 Z82.60000 E1.74550 F2400.00000
G1 X105.07900 Y99.15100 Z82.60000 E0.32889 F2400.00000
G1 X115.53300 Y99.33300 Z82.60000 E0.34503 F2400.00000
G1 X114.61600 Y152.21899 Z82.60000 E1.74550 F2400.00000
G1 X114.49900 Y152.21700 Z82.60000 E0.00377 F2400.00000
; Layers: 918
G0 X114.49900 Y152.21700 Z82.80000 F2400.00000
G1 X94.07500 Y151.86301 Z82.80000 E0.67409 F2400.00000
G1 X94.99200 Y98.97700 Z82.80000 E1.74550 F2400.00000
G1 X104.85100 Y99.14800 Z82.80000 E0.32540 F2400.00000
G1 X115.41600 Y99.33100 Z82.80000 E0.34870 F2400.00000
G1 X114.49900 Y152.21700 Z82.80000 E1.74550 F2400.00000
G1 X111.78996 Y152.17004 Z82.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 919
G0 X114.49900 Y152.21700 Z83.20000 F20000.00000
G0 X138.18600 Y152.62801 Z83.20000 F20000.00000
G0 X138.18600 Y152.62801 Z83.00000 F20000.00000
G0 X138.18600 Y152.62801 Z82.80000 F20000.00000
; Layers: 920
G0 X138.18600 Y152.62801 Z82.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.10400 Y99.74200 Z82.80000 E1.74550 F2400.00000
G1 X147.29800 Y99.88400 Z82.80000 E0.27044 F2400.00000
G1 X162.05400 Y100.14000 Z82.80000 E0.48702 F2400.00000
G1 X161.13600 Y153.02600 Z82.80000 E1.74550 F2400.00000
G1 X138.18600 Y152.62801 Z82.80000 E0.75746 F2400.00000
G1 X138.30400 Y152.63000 Z82.80000 E0.00380 F2400.00000
; Layers: 921
G0 X138.30400 Y152.63000 Z83.00000 F2400.00000
G1 X139.22200 Y99.74400 Z83.00000 E1.74550 F2400.00000
G1 X147.32700 Y99.88400 Z83.00000 E0.26750 F2400.00000
G1 X162.17200 Y100.14200 Z83.00000 E0.48996 F2400.00000
G1 X161.25400 Y153.02800 Z83.00000 E1.74550 F2400.00000
G1 X138.30400 Y152.63000 Z83.00000 E0.75746 F2400.00000
G1 X138.35102 Y149.92097 Z83.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 922
G0 X138.30400 Y152.63000 Z83.40000 F20000.00000
G0 X114.38200 Y152.21500 Z83.40000 F20000.00000
G0 X114.38200 Y152.21500 Z83.20000 F20000.00000
G0 X114.38200 Y152.21500 Z83.00000 F20000.00000
; Layers: 923
G0 X114.38200 Y152.21500 Z83.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X93.95200 Y151.86000 Z83.00000 E0.67429 F2400.00000
G1 X94.87000 Y98.97400 Z83.00000 E1.74550 F2400.00000
G1 X104.62200 Y99.14400 Z83.00000 E0.32186 F2400.00000
G1 X115.29900 Y99.32900 Z83.00000 E0.35239 F2400.00000
G1 X114.38200 Y152.21500 Z83.00000 E1.74550 F2400.00000
G1 X114.26400 Y152.21300 Z83.00000 E0.00380 F2400.00000
; Layers: 924
G0 X114.26400 Y152.21300 Z83.20000 F2400.00000
G1 X93.83000 Y151.85800 Z83.20000 E0.67442 F2400.00000
G1 X94.74800 Y98.97200 Z83.20000 E1.74550 F2400.00000
G1 X104.39400 Y99.14000 Z83.20000 E0.31837 F2400.00000
G1 X115.18200 Y99.32700 Z83.20000 E0.35606 F2400.00000
G1 X114.26400 Y152.21300 Z83.20000 E1.74550 F2400.00000
G1 X111.55496 Y152.16593 Z83.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 925
G0 X114.26400 Y152.21300 Z83.60000 F20000.00000
G0 X138.42200 Y152.63200 Z83.60000 F20000.00000
G0 X138.42200 Y152.63200 Z83.40000 F20000.00000
G0 X138.42200 Y152.63200 Z83.20000 F20000.00000
; Layers: 926
G0 X138.42200 Y152.63200 Z83.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.33900 Y99.74600 Z83.20000 E1.74550 F2400.00000
G1 X147.35600 Y99.88500 Z83.20000 E0.26460 F2400.00000
G1 X162.28999 Y100.14400 Z83.20000 E0.49290 F2400.00000
G1 X161.37199 Y153.03000 Z83.20000 E1.74550 F2400.00000
G1 X138.42200 Y152.63200 Z83.20000 E0.75746 F2400.00000
G1 X138.53999 Y152.63400 Z83.20000 E0.00380 F2400.00000
; Layers: 927
G0 X138.53999 Y152.63400 Z83.40000 F2400.00000
G1 X139.45700 Y99.74800 Z83.40000 E1.74550 F2400.00000
G1 X147.38499 Y99.88500 Z83.40000 E0.26166 F2400.00000
G1 X162.40800 Y100.14600 Z83.40000 E0.49583 F2400.00000
G1 X161.49001 Y153.03200 Z83.40000 E1.74550 F2400.00000
G1 X138.53999 Y152.63400 Z83.40000 E0.75746 F2400.00000
G1 X138.58697 Y149.92496 Z83.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 928
G0 X138.53999 Y152.63400 Z83.80000 F20000.00000
G0 X114.14700 Y152.21100 Z83.80000 F20000.00000
G0 X114.14700 Y152.21100 Z83.60000 F20000.00000
G0 X114.14700 Y152.21100 Z83.40000 F20000.00000
; Layers: 929
G0 X114.14700 Y152.21100 Z83.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X93.70800 Y151.85600 Z83.40000 E0.67459 F2400.00000
G1 X94.62600 Y98.97000 Z83.40000 E1.74550 F2400.00000
G1 X104.16500 Y99.13600 Z83.40000 E0.31483 F2400.00000
G1 X115.06500 Y99.32500 Z83.40000 E0.35975 F2400.00000
G1 X114.14700 Y152.21100 Z83.40000 E1.74550 F2400.00000
G1 X114.03000 Y152.20900 Z83.40000 E0.00377 F2400.00000
; Layers: 930
G0 X114.03000 Y152.20900 Z83.60000 F2400.00000
G1 X93.58600 Y151.85400 Z83.60000 E0.67475 F2400.00000
G1 X94.50300 Y98.96800 Z83.60000 E1.74550 F2400.00000
G1 X103.93600 Y99.13200 Z83.60000 E0.31134 F2400.00000
G1 X114.94800 Y99.32300 Z83.60000 E0.36345 F2400.00000
G1 X114.03000 Y152.20900 Z83.60000 E1.74550 F2400.00000
G1 X111.32096 Y152.16196 Z83.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 931
G0 X114.03000 Y152.20900 Z84.00000 F20000.00000
G0 X138.65800 Y152.63600 Z84.00000 F20000.00000
G0 X138.65800 Y152.63600 Z83.80000 F20000.00000
G0 X138.65800 Y152.63600 Z83.60000 F20000.00000
; Layers: 932
G0 X138.65800 Y152.63600 Z83.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.57500 Y99.75000 Z83.60000 E1.74550 F2400.00000
G1 X147.41400 Y99.88600 Z83.60000 E0.25873 F2400.00000
G1 X162.52600 Y100.14800 Z83.60000 E0.49877 F2400.00000
G1 X161.60899 Y153.03400 Z83.60000 E1.74550 F2400.00000
G1 X138.65800 Y152.63600 Z83.60000 E0.75750 F2400.00000
G1 X138.77600 Y152.63800 Z83.60000 E0.00380 F2400.00000
; Layers: 933
G0 X138.77600 Y152.63800 Z83.80000 F2400.00000
G1 X139.69299 Y99.75200 Z83.80000 E1.74550 F2400.00000
G1 X147.44200 Y99.88600 Z83.80000 E0.25576 F2400.00000
G1 X162.64400 Y100.15000 Z83.80000 E0.50174 F2400.00000
G1 X161.72701 Y153.03600 Z83.80000 E1.74550 F2400.00000
G1 X138.77600 Y152.63800 Z83.80000 E0.75750 F2400.00000
G1 X138.82297 Y149.92896 Z83.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 934
G0 X138.77600 Y152.63800 Z84.20000 F20000.00000
G0 X113.91300 Y152.20700 Z84.20000 F20000.00000
G0 X113.91300 Y152.20700 Z84.00000 F20000.00000
G0 X113.91300 Y152.20700 Z83.80000 F20000.00000
; Layers: 935
G0 X113.91300 Y152.20700 Z83.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X93.46400 Y151.85201 Z83.80000 E0.67492 F2400.00000
G1 X94.38100 Y98.96600 Z83.80000 E1.74550 F2400.00000
G1 X103.70800 Y99.12800 Z83.80000 E0.30784 F2400.00000
G1 X114.83100 Y99.32100 Z83.80000 E0.36711 F2400.00000
G1 X113.91300 Y152.20700 Z83.80000 E1.74550 F2400.00000
G1 X113.79600 Y152.20500 Z83.80000 E0.00377 F2400.00000
; Layers: 936
G0 X113.79600 Y152.20500 Z84.00000 F2400.00000
G1 X93.34200 Y151.85001 Z84.00000 E0.67508 F2400.00000
G1 X94.25900 Y98.96400 Z84.00000 E1.74550 F2400.00000
G1 X103.47900 Y99.12400 Z84.00000 E0.30431 F2400.00000
G1 X114.71400 Y99.31900 Z84.00000 E0.37081 F2400.00000
G1 X113.79600 Y152.20500 Z84.00000 E1.74550 F2400.00000
G1 X111.08696 Y152.15798 Z84.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 937
G0 X113.79600 Y152.20500 Z84.40000 F20000.00000
G0 X138.89400 Y152.64000 Z84.40000 F20000.00000
G0 X138.89400 Y152.64000 Z84.20000 F20000.00000
G0 X138.89400 Y152.64000 Z84.00000 F20000.00000
; Layers: 938
G0 X138.89400 Y152.64000 Z84.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X139.81100 Y99.75400 Z84.00000 E1.74550 F2400.00000
G1 X147.47099 Y99.88700 Z84.00000 E0.25282 F2400.00000
G1 X162.76199 Y100.15200 Z84.00000 E0.50468 F2400.00000
G1 X161.84500 Y153.03799 Z84.00000 E1.74550 F2400.00000
G1 X138.89400 Y152.64000 Z84.00000 E0.75750 F2400.00000
G1 X139.01199 Y152.64200 Z84.00000 E0.00380 F2400.00000
; Layers: 939
G0 X139.01199 Y152.64200 Z84.20000 F2400.00000
G1 X139.92900 Y99.75600 Z84.20000 E1.74550 F2400.00000
G1 X147.50000 Y99.88700 Z84.20000 E0.24988 F2400.00000
G1 X162.88000 Y100.15400 Z84.20000 E0.50762 F2400.00000
G1 X161.96300 Y153.03999 Z84.20000 E1.74550 F2400.00000
G1 X139.01199 Y152.64200 Z84.20000 E0.75750 F2400.00000
G1 X139.05897 Y149.93296 Z84.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 940
G0 X139.01199 Y152.64200 Z84.60000 F20000.00000
G0 X113.67900 Y152.20300 Z84.60000 F20000.00000
G0 X113.67900 Y152.20300 Z84.40000 F20000.00000
G0 X113.67900 Y152.20300 Z84.20000 F20000.00000
; Layers: 941
G0 X113.67900 Y152.20300 Z84.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X93.22000 Y151.84801 Z84.20000 E0.67525 F2400.00000
G1 X94.13700 Y98.96200 Z84.20000 E1.74550 F2400.00000
G1 X103.25000 Y99.12000 Z84.20000 E0.30077 F2400.00000
G1 X114.59700 Y99.31700 Z84.20000 E0.37451 F2400.00000
G1 X113.67900 Y152.20300 Z84.20000 E1.74550 F2400.00000
G1 X113.56200 Y152.20100 Z84.20000 E0.00377 F2400.00000
; Layers: 942
G0 X113.56200 Y152.20100 Z84.40000 F2400.00000
G1 X93.09800 Y151.84599 Z84.40000 E0.67541 F2400.00000
G1 X94.01500 Y98.96000 Z84.40000 E1.74550 F2400.00000
G1 X103.02200 Y99.11600 Z84.40000 E0.29728 F2400.00000
G1 X114.48000 Y99.31500 Z84.40000 E0.37817 F2400.00000
G1 X113.56200 Y152.20100 Z84.40000 E1.74550 F2400.00000
G1 X110.85296 Y152.15401 Z84.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 943
G0 X113.56200 Y152.20100 Z84.80000 F20000.00000
G0 X139.12900 Y152.64400 Z84.80000 F20000.00000
G0 X139.12900 Y152.64400 Z84.60000 F20000.00000
G0 X139.12900 Y152.64400 Z84.40000 F20000.00000
; Layers: 944
G0 X139.12900 Y152.64400 Z84.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.04700 Y99.75800 Z84.40000 E1.74550 F2400.00000
G1 X147.52901 Y99.88800 Z84.40000 E0.24694 F2400.00000
G1 X162.99800 Y100.15600 Z84.40000 E0.51055 F2400.00000
G1 X162.08099 Y153.04201 Z84.40000 E1.74550 F2400.00000
G1 X139.12900 Y152.64400 Z84.40000 E0.75753 F2400.00000
G1 X139.24699 Y152.64600 Z84.40000 E0.00380 F2400.00000
; Layers: 945
G0 X139.24699 Y152.64600 Z84.60000 F2400.00000
G1 X140.16499 Y99.76000 Z84.60000 E1.74550 F2400.00000
G1 X147.55800 Y99.88800 Z84.60000 E0.24401 F2400.00000
G1 X163.11600 Y100.15800 Z84.60000 E0.51349 F2400.00000
G1 X162.19901 Y153.04401 Z84.60000 E1.74550 F2400.00000
G1 X139.24699 Y152.64600 Z84.60000 E0.75753 F2400.00000
G1 X139.29402 Y149.93696 Z84.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 946
G0 X139.24699 Y152.64600 Z85.00000 F20000.00000
G0 X113.44500 Y152.19901 Z85.00000 F20000.00000
G0 X113.44500 Y152.19901 Z84.80000 F20000.00000
G0 X113.44500 Y152.19901 Z84.60000 F20000.00000
; Layers: 947
G0 X113.44500 Y152.19901 Z84.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X92.97600 Y151.84300 Z84.60000 E0.67558 F2400.00000
G1 X93.89300 Y98.95700 Z84.60000 E1.74550 F2400.00000
G1 X102.79300 Y99.11200 Z84.60000 E0.29374 F2400.00000
G1 X114.36300 Y99.31300 Z84.60000 E0.38187 F2400.00000
G1 X113.44500 Y152.19901 Z84.60000 E1.74550 F2400.00000
G1 X113.32800 Y152.19600 Z84.60000 E0.00377 F2400.00000
; Layers: 948
G0 X113.32800 Y152.19600 Z84.80000 F2400.00000
G1 X92.85400 Y151.84100 Z84.80000 E0.67574 F2400.00000
G1 X93.77100 Y98.95500 Z84.80000 E1.74550 F2400.00000
G1 X102.56400 Y99.10800 Z84.80000 E0.29021 F2400.00000
G1 X114.24600 Y99.31000 Z84.80000 E0.38556 F2400.00000
G1 X113.32800 Y152.19600 Z84.80000 E1.74550 F2400.00000
G1 X110.61896 Y152.14903 Z84.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 949
G0 X113.32800 Y152.19600 Z85.20000 F20000.00000
G0 X139.36501 Y152.64799 Z85.20000 F20000.00000
G0 X139.36501 Y152.64799 Z85.00000 F20000.00000
G0 X139.36501 Y152.64799 Z84.80000 F20000.00000
; Layers: 950
G0 X139.36501 Y152.64799 Z84.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.28200 Y99.76200 Z84.80000 E1.74550 F2400.00000
G1 X147.58701 Y99.88900 Z84.80000 E0.24110 F2400.00000
G1 X163.23399 Y100.16000 Z84.80000 E0.51643 F2400.00000
G1 X162.31700 Y153.04601 Z84.80000 E1.74550 F2400.00000
G1 X139.36501 Y152.64799 Z84.80000 E0.75753 F2400.00000
G1 X139.48300 Y152.64999 Z84.80000 E0.00380 F2400.00000
; Layers: 951
G0 X139.48300 Y152.64999 Z85.00000 F2400.00000
G1 X140.39999 Y99.76400 Z85.00000 E1.74550 F2400.00000
G1 X147.61600 Y99.88900 Z85.00000 E0.23816 F2400.00000
G1 X163.35201 Y100.16200 Z85.00000 E0.51937 F2400.00000
G1 X162.43500 Y153.04800 Z85.00000 E1.74550 F2400.00000
G1 X139.48300 Y152.64999 Z85.00000 E0.75753 F2400.00000
G1 X139.52997 Y149.94095 Z85.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 952
G0 X139.48300 Y152.64999 Z85.40000 F20000.00000
G0 X113.21100 Y152.19400 Z85.40000 F20000.00000
G0 X113.21100 Y152.19400 Z85.20000 F20000.00000
G0 X113.21100 Y152.19400 Z85.00000 F20000.00000
; Layers: 953
G0 X113.21100 Y152.19400 Z85.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X92.73200 Y151.83900 Z85.00000 E0.67591 F2400.00000
G1 X93.64900 Y98.95300 Z85.00000 E1.74550 F2400.00000
G1 X102.33600 Y99.10400 Z85.00000 E0.28671 F2400.00000
G1 X114.12800 Y99.30800 Z85.00000 E0.38919 F2400.00000
G1 X113.21100 Y152.19400 Z85.00000 E1.74550 F2400.00000
G1 X113.09400 Y152.19200 Z85.00000 E0.00377 F2400.00000
; Layers: 954
G0 X113.09400 Y152.19200 Z85.20000 F2400.00000
G1 X92.61000 Y151.83701 Z85.20000 E0.67607 F2400.00000
G1 X93.52700 Y98.95100 Z85.20000 E1.74550 F2400.00000
G1 X102.10700 Y99.10000 Z85.20000 E0.28318 F2400.00000
G1 X114.01100 Y99.30600 Z85.20000 E0.39289 F2400.00000
G1 X113.09400 Y152.19200 Z85.20000 E1.74550 F2400.00000
G1 X110.38496 Y152.14505 Z85.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 955
G0 X113.09400 Y152.19200 Z85.60000 F20000.00000
G0 X139.60100 Y152.65199 Z85.60000 F20000.00000
G0 X139.60100 Y152.65199 Z85.40000 F20000.00000
G0 X139.60100 Y152.65199 Z85.20000 F20000.00000
; Layers: 956
G0 X139.60100 Y152.65199 Z85.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.51801 Y99.76600 Z85.20000 E1.74550 F2400.00000
G1 X147.64500 Y99.89000 Z85.20000 E0.23523 F2400.00000
G1 X163.47099 Y100.16400 Z85.20000 E0.52234 F2400.00000
G1 X162.55299 Y153.05000 Z85.20000 E1.74550 F2400.00000
G1 X139.60100 Y152.65199 Z85.20000 E0.75753 F2400.00000
G1 X139.71899 Y152.65401 Z85.20000 E0.00380 F2400.00000
; Layers: 957
G0 X139.71899 Y152.65401 Z85.40000 F2400.00000
G1 X140.63600 Y99.76800 Z85.40000 E1.74550 F2400.00000
G1 X147.67400 Y99.89000 Z85.40000 E0.23229 F2400.00000
G1 X163.58900 Y100.16600 Z85.40000 E0.52527 F2400.00000
G1 X162.67101 Y153.05200 Z85.40000 E1.74550 F2400.00000
G1 X139.71899 Y152.65401 Z85.40000 E0.75753 F2400.00000
G1 X139.76597 Y149.94497 Z85.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 958
G0 X139.71899 Y152.65401 Z85.80000 F20000.00000
G0 X112.97700 Y152.19000 Z85.80000 F20000.00000
G0 X112.97700 Y152.19000 Z85.60000 F20000.00000
G0 X112.97700 Y152.19000 Z85.40000 F20000.00000
; Layers: 959
G0 X112.97700 Y152.19000 Z85.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X92.48800 Y151.83501 Z85.40000 E0.67624 F2400.00000
G1 X93.40500 Y98.94900 Z85.40000 E1.74550 F2400.00000
G1 X101.87800 Y99.09600 Z85.40000 E0.27965 F2400.00000
G1 X113.89400 Y99.30400 Z85.40000 E0.39659 F2400.00000
G1 X112.97700 Y152.19000 Z85.40000 E1.74550 F2400.00000
G1 X112.86000 Y152.18800 Z85.40000 E0.00377 F2400.00000
; Layers: 960
G0 X112.86000 Y152.18800 Z85.60000 F2400.00000
G1 X92.36500 Y151.83299 Z85.60000 E0.67644 F2400.00000
G1 X93.28300 Y98.94700 Z85.60000 E1.74550 F2400.00000
G1 X101.65000 Y99.09200 Z85.60000 E0.27615 F2400.00000
G1 X113.77700 Y99.30200 Z85.60000 E0.40025 F2400.00000
G1 X112.86000 Y152.18800 Z85.60000 E1.74550 F2400.00000
G1 X110.15096 Y152.14108 Z85.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 961
G0 X112.86000 Y152.18800 Z86.00000 F20000.00000
G0 X139.83701 Y152.65601 Z86.00000 F20000.00000
G0 X139.83701 Y152.65601 Z85.80000 F20000.00000
G0 X139.83701 Y152.65601 Z85.60000 F20000.00000
; Layers: 962
G0 X139.83701 Y152.65601 Z85.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.75400 Y99.77000 Z85.60000 E1.74550 F2400.00000
G1 X147.70300 Y99.89100 Z85.60000 E0.22935 F2400.00000
G1 X163.70700 Y100.16800 Z85.60000 E0.52821 F2400.00000
G1 X162.78900 Y153.05400 Z85.60000 E1.74550 F2400.00000
G1 X139.83701 Y152.65601 Z85.60000 E0.75753 F2400.00000
G1 X139.95500 Y152.65800 Z85.60000 E0.00380 F2400.00000
; Layers: 963
G0 X139.95500 Y152.65800 Z85.80000 F2400.00000
G1 X140.87199 Y99.77200 Z85.80000 E1.74550 F2400.00000
G1 X147.73100 Y99.89100 Z85.80000 E0.22638 F2400.00000
G1 X163.82500 Y100.17000 Z85.80000 E0.53118 F2400.00000
G1 X162.90700 Y153.05600 Z85.80000 E1.74550 F2400.00000
G1 X139.95500 Y152.65800 Z85.80000 E0.75753 F2400.00000
G1 X140.00197 Y149.94896 Z85.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 964
G0 X139.95500 Y152.65800 Z86.20000 F20000.00000
G0 X112.74300 Y152.18600 Z86.20000 F20000.00000
G0 X112.74300 Y152.18600 Z86.00000 F20000.00000
G0 X112.74300 Y152.18600 Z85.80000 F20000.00000
; Layers: 965
G0 X112.74300 Y152.18600 Z85.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X92.24300 Y151.83099 Z85.80000 E0.67660 F2400.00000
G1 X93.16100 Y98.94500 Z85.80000 E1.74550 F2400.00000
G1 X101.42100 Y99.08800 Z85.80000 E0.27262 F2400.00000
G1 X113.66000 Y99.30000 Z85.80000 E0.40395 F2400.00000
G1 X112.74300 Y152.18600 Z85.80000 E1.74550 F2400.00000
G1 X112.62600 Y152.18401 Z85.80000 E0.00377 F2400.00000
; Layers: 966
G0 X112.62600 Y152.18401 Z86.00000 F2400.00000
G1 X92.12100 Y151.82899 Z86.00000 E0.67677 F2400.00000
G1 X93.03900 Y98.94300 Z86.00000 E1.74550 F2400.00000
G1 X101.19200 Y99.08400 Z86.00000 E0.26909 F2400.00000
G1 X113.54300 Y99.29800 Z86.00000 E0.40764 F2400.00000
G1 X112.62600 Y152.18401 Z86.00000 E1.74550 F2400.00000
G1 X109.91696 Y152.13710 Z86.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 967
G0 X112.62600 Y152.18401 Z86.40000 F20000.00000
G0 X140.07300 Y152.66000 Z86.40000 F20000.00000
G0 X140.07300 Y152.66000 Z86.20000 F20000.00000
G0 X140.07300 Y152.66000 Z86.00000 F20000.00000
; Layers: 968
G0 X140.07300 Y152.66000 Z86.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X140.99001 Y99.77400 Z86.00000 E1.74550 F2400.00000
G1 X147.75999 Y99.89200 Z86.00000 E0.22344 F2400.00000
G1 X163.94299 Y100.17200 Z86.00000 E0.53412 F2400.00000
G1 X163.02600 Y153.05800 Z86.00000 E1.74550 F2400.00000
G1 X140.07300 Y152.66000 Z86.00000 E0.75756 F2400.00000
G1 X140.19000 Y152.66200 Z86.00000 E0.00377 F2400.00000
; Layers: 969
G0 X140.19000 Y152.66200 Z86.20000 F2400.00000
G1 X141.10800 Y99.77600 Z86.20000 E1.74550 F2400.00000
G1 X147.78900 Y99.89200 Z86.20000 E0.22051 F2400.00000
G1 X164.06100 Y100.17500 Z86.20000 E0.53706 F2400.00000
G1 X163.14400 Y153.06000 Z86.20000 E1.74547 F2400.00000
G1 X140.19000 Y152.66200 Z86.20000 E0.75760 F2400.00000
G1 X140.23703 Y149.95296 Z86.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 970
G0 X140.19000 Y152.66200 Z86.60000 F20000.00000
G0 X112.50900 Y152.18201 Z86.60000 F20000.00000
G0 X112.50900 Y152.18201 Z86.40000 F20000.00000
G0 X112.50900 Y152.18201 Z86.20000 F20000.00000
; Layers: 971
G0 X112.50900 Y152.18201 Z86.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X91.99900 Y151.82700 Z86.20000 E0.67693 F2400.00000
G1 X92.91600 Y98.94100 Z86.20000 E1.74550 F2400.00000
G1 X100.96400 Y99.08000 Z86.20000 E0.26562 F2400.00000
G1 X113.42600 Y99.29600 Z86.20000 E0.41131 F2400.00000
G1 X112.50900 Y152.18201 Z86.20000 E1.74550 F2400.00000
G1 X112.39200 Y152.17999 Z86.20000 E0.00377 F2400.00000
; Layers: 972
G0 X112.39200 Y152.17999 Z86.40000 F2400.00000
G1 X91.87700 Y151.82401 Z86.40000 E0.67710 F2400.00000
G1 X92.79400 Y98.93800 Z86.40000 E1.74550 F2400.00000
G1 X100.73500 Y99.07600 Z86.40000 E0.26209 F2400.00000
G1 X113.30900 Y99.29400 Z86.40000 E0.41500 F2400.00000
G1 X112.39200 Y152.17999 Z86.40000 E1.74550 F2400.00000
G1 X109.68296 Y152.13298 Z86.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 973
G0 X112.39200 Y152.17999 Z86.80000 F20000.00000
G0 X140.30800 Y152.66400 Z86.80000 F20000.00000
G0 X140.30800 Y152.66400 Z86.60000 F20000.00000
G0 X140.30800 Y152.66400 Z86.40000 F20000.00000
; Layers: 974
G0 X140.30800 Y152.66400 Z86.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.22600 Y99.77800 Z86.40000 E1.74550 F2400.00000
G1 X147.81799 Y99.89300 Z86.40000 E0.21757 F2400.00000
G1 X164.17900 Y100.17700 Z86.40000 E0.53999 F2400.00000
G1 X163.26199 Y153.06300 Z86.40000 E1.74550 F2400.00000
G1 X140.30800 Y152.66400 Z86.40000 E0.75760 F2400.00000
G1 X140.42599 Y152.66600 Z86.40000 E0.00380 F2400.00000
; Layers: 975
G0 X140.42599 Y152.66600 Z86.60000 F2400.00000
G1 X141.34300 Y99.78000 Z86.60000 E1.74550 F2400.00000
G1 X147.84700 Y99.89300 Z86.60000 E0.21466 F2400.00000
G1 X164.29700 Y100.17900 Z86.60000 E0.54293 F2400.00000
G1 X163.38000 Y153.06500 Z86.60000 E1.74550 F2400.00000
G1 X140.42599 Y152.66600 Z86.60000 E0.75760 F2400.00000
G1 X140.47297 Y149.95696 Z86.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 976
G0 X140.42599 Y152.66600 Z87.00000 F20000.00000
G0 X112.27500 Y152.17799 Z87.00000 F20000.00000
G0 X112.27500 Y152.17799 Z86.80000 F20000.00000
G0 X112.27500 Y152.17799 Z86.60000 F20000.00000
; Layers: 977
G0 X112.27500 Y152.17799 Z86.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X91.75500 Y151.82201 Z86.60000 E0.67726 F2400.00000
G1 X92.67200 Y98.93600 Z86.60000 E1.74550 F2400.00000
G1 X100.50600 Y99.07200 Z86.60000 E0.25856 F2400.00000
G1 X113.19200 Y99.29200 Z86.60000 E0.41870 F2400.00000
G1 X112.27500 Y152.17799 Z86.60000 E1.74550 F2400.00000
G1 X112.15800 Y152.17599 Z86.60000 E0.00377 F2400.00000
; Layers: 978
G0 X112.15800 Y152.17599 Z86.80000 F2400.00000
G1 X91.63300 Y151.82001 Z86.80000 E0.67743 F2400.00000
G1 X92.55000 Y98.93400 Z86.80000 E1.74550 F2400.00000
G1 X100.27800 Y99.06800 Z86.80000 E0.25506 F2400.00000
G1 X113.07500 Y99.29000 Z86.80000 E0.42236 F2400.00000
G1 X112.15800 Y152.17599 Z86.80000 E1.74550 F2400.00000
G1 X109.44896 Y152.12901 Z86.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 979
G0 X112.15800 Y152.17599 Z87.20000 F20000.00000
G0 X140.54401 Y152.66901 Z87.20000 F20000.00000
G0 X140.54401 Y152.66901 Z87.00000 F20000.00000
G0 X140.54401 Y152.66901 Z86.80000 F20000.00000
; Layers: 980
G0 X140.54401 Y152.66901 Z86.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.46100 Y99.78300 Z86.80000 E1.74550 F2400.00000
G1 X147.87601 Y99.89400 Z86.80000 E0.21173 F2400.00000
G1 X164.41499 Y100.18100 Z86.80000 E0.54587 F2400.00000
G1 X163.49800 Y153.06700 Z86.80000 E1.74550 F2400.00000
G1 X140.54401 Y152.66901 Z86.80000 E0.75760 F2400.00000
G1 X140.66200 Y152.67101 Z86.80000 E0.00380 F2400.00000
; Layers: 981
G0 X140.66200 Y152.67101 Z87.00000 F2400.00000
G1 X141.57899 Y99.78500 Z87.00000 E1.74550 F2400.00000
G1 X147.90500 Y99.89400 Z87.00000 E0.20879 F2400.00000
G1 X164.53300 Y100.18300 Z87.00000 E0.54881 F2400.00000
G1 X163.61600 Y153.06900 Z87.00000 E1.74550 F2400.00000
G1 X140.66200 Y152.67101 Z87.00000 E0.75760 F2400.00000
G1 X140.70897 Y149.96197 Z87.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 982
G0 X140.66200 Y152.67101 Z87.40000 F20000.00000
G0 X112.04100 Y152.17400 Z87.40000 F20000.00000
G0 X112.04100 Y152.17400 Z87.20000 F20000.00000
G0 X112.04100 Y152.17400 Z87.00000 F20000.00000
; Layers: 983
G0 X112.04100 Y152.17400 Z87.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X91.51100 Y151.81799 Z87.00000 E0.67759 F2400.00000
G1 X92.42800 Y98.93200 Z87.00000 E1.74550 F2400.00000
G1 X100.04900 Y99.06400 Z87.00000 E0.25153 F2400.00000
G1 X112.95800 Y99.28800 Z87.00000 E0.42606 F2400.00000
G1 X112.04100 Y152.17400 Z87.00000 E1.74550 F2400.00000
G1 X111.92400 Y152.17200 Z87.00000 E0.00377 F2400.00000
; Layers: 984
G0 X111.92400 Y152.17200 Z87.20000 F2400.00000
G1 X91.38900 Y151.81599 Z87.20000 E0.67776 F2400.00000
G1 X92.30600 Y98.93000 Z87.20000 E1.74550 F2400.00000
G1 X99.82000 Y99.06000 Z87.20000 E0.24800 F2400.00000
G1 X112.84100 Y99.28600 Z87.20000 E0.42976 F2400.00000
G1 X111.92400 Y152.17200 Z87.20000 E1.74550 F2400.00000
G1 X109.21496 Y152.12503 Z87.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 985
G0 X111.92400 Y152.17200 Z87.60000 F20000.00000
G0 X140.78000 Y152.67300 Z87.60000 F20000.00000
G0 X140.78000 Y152.67300 Z87.40000 F20000.00000
G0 X140.78000 Y152.67300 Z87.20000 F20000.00000
; Layers: 986
G0 X140.78000 Y152.67300 Z87.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.69701 Y99.78700 Z87.20000 E1.74550 F2400.00000
G1 X147.93401 Y99.89500 Z87.20000 E0.20585 F2400.00000
G1 X164.65100 Y100.18500 Z87.20000 E0.55174 F2400.00000
G1 X163.73399 Y153.07100 Z87.20000 E1.74550 F2400.00000
G1 X140.78000 Y152.67300 Z87.20000 E0.75760 F2400.00000
G1 X140.89799 Y152.67500 Z87.20000 E0.00380 F2400.00000
; Layers: 987
G0 X140.89799 Y152.67500 Z87.40000 F2400.00000
G1 X141.81500 Y99.78900 Z87.40000 E1.74550 F2400.00000
G1 X147.96300 Y99.89500 Z87.40000 E0.20291 F2400.00000
G1 X164.76900 Y100.18700 Z87.40000 E0.55468 F2400.00000
G1 X163.85201 Y153.07300 Z87.40000 E1.74550 F2400.00000
G1 X140.89799 Y152.67500 Z87.40000 E0.75760 F2400.00000
G1 X140.94497 Y149.96596 Z87.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 988
G0 X140.89799 Y152.67500 Z87.80000 F20000.00000
G0 X111.80700 Y152.17000 Z87.80000 F20000.00000
G0 X111.80700 Y152.17000 Z87.60000 F20000.00000
G0 X111.80700 Y152.17000 Z87.40000 F20000.00000
; Layers: 989
G0 X111.80700 Y152.17000 Z87.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X91.26700 Y151.81400 Z87.40000 E0.67792 F2400.00000
G1 X92.18400 Y98.92800 Z87.40000 E1.74550 F2400.00000
G1 X99.59200 Y99.05600 Z87.40000 E0.24450 F2400.00000
G1 X112.72400 Y99.28400 Z87.40000 E0.43342 F2400.00000
G1 X111.80700 Y152.17000 Z87.40000 E1.74550 F2400.00000
G1 X111.69000 Y152.16800 Z87.40000 E0.00377 F2400.00000
; Layers: 990
G0 X111.69000 Y152.16800 Z87.60000 F2400.00000
G1 X91.14500 Y151.81200 Z87.60000 E0.67809 F2400.00000
G1 X92.06200 Y98.92600 Z87.60000 E1.74550 F2400.00000
G1 X99.36300 Y99.05200 Z87.60000 E0.24097 F2400.00000
G1 X112.60700 Y99.28200 Z87.60000 E0.43712 F2400.00000
G1 X111.69000 Y152.16800 Z87.60000 E1.74550 F2400.00000
G1 X108.98096 Y152.12106 Z87.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 991
G0 X111.69000 Y152.16800 Z88.00000 F20000.00000
G0 X141.01601 Y152.67700 Z88.00000 F20000.00000
G0 X141.01601 Y152.67700 Z87.80000 F20000.00000
G0 X141.01601 Y152.67700 Z87.60000 F20000.00000
; Layers: 992
G0 X141.01601 Y152.67700 Z87.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X141.93300 Y99.79100 Z87.60000 E1.74550 F2400.00000
G1 X147.99200 Y99.89600 Z87.60000 E0.19998 F2400.00000
G1 X164.88800 Y100.18900 Z87.60000 E0.55765 F2400.00000
G1 X163.97000 Y153.07500 Z87.60000 E1.74550 F2400.00000
G1 X141.01601 Y152.67700 Z87.60000 E0.75760 F2400.00000
G1 X141.13300 Y152.67900 Z87.60000 E0.00377 F2400.00000
; Layers: 993
G0 X141.13300 Y152.67900 Z87.80000 F2400.00000
G1 X142.05099 Y99.79300 Z87.80000 E1.74550 F2400.00000
G1 X148.02100 Y99.89600 Z87.80000 E0.19704 F2400.00000
G1 X165.00600 Y100.19100 Z87.80000 E0.56059 F2400.00000
G1 X164.08800 Y153.07700 Z87.80000 E1.74550 F2400.00000
G1 X141.13300 Y152.67900 Z87.80000 E0.75763 F2400.00000
G1 X141.18002 Y149.96996 Z87.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 994
G0 X141.13300 Y152.67900 Z88.20000 F20000.00000
G0 X111.57300 Y152.16600 Z88.20000 F20000.00000
G0 X111.57300 Y152.16600 Z88.00000 F20000.00000
G0 X111.57300 Y152.16600 Z87.80000 F20000.00000
; Layers: 995
G0 X111.57300 Y152.16600 Z87.80000 F2400.00000
G1 E0.80000 F1800.00000
G1 X91.02300 Y151.81000 Z87.80000 E0.67825 F2400.00000
G1 X91.94000 Y98.92400 Z87.80000 E1.74550 F2400.00000
G1 X99.13400 Y99.04800 Z87.80000 E0.23744 F2400.00000
G1 X112.49000 Y99.28000 Z87.80000 E0.44081 F2400.00000
G1 X111.57300 Y152.16600 Z87.80000 E1.74550 F2400.00000
G1 X111.45600 Y152.16400 Z87.80000 E0.00377 F2400.00000
; Layers: 996
G0 X111.45600 Y152.16400 Z88.00000 F2400.00000
G1 X90.90100 Y151.80701 Z88.00000 E0.67842 F2400.00000
G1 X91.81800 Y98.92100 Z88.00000 E1.74550 F2400.00000
G1 X98.90600 Y99.04400 Z88.00000 E0.23394 F2400.00000
G1 X112.37300 Y99.27800 Z88.00000 E0.44448 F2400.00000
G1 X111.45600 Y152.16400 Z88.00000 E1.74550 F2400.00000
G1 X108.74696 Y152.11695 Z88.00000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 997
G0 X111.45600 Y152.16400 Z88.40000 F20000.00000
G0 X141.25101 Y152.68100 Z88.40000 F20000.00000
G0 X141.25101 Y152.68100 Z88.20000 F20000.00000
G0 X141.25101 Y152.68100 Z88.00000 F20000.00000
; Layers: 998
G0 X141.25101 Y152.68100 Z88.00000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.16901 Y99.79500 Z88.00000 E1.74550 F2400.00000
G1 X148.04900 Y99.89700 Z88.00000 E0.19407 F2400.00000
G1 X165.12399 Y100.19300 Z88.00000 E0.56356 F2400.00000
G1 X164.20599 Y153.07899 Z88.00000 E1.74550 F2400.00000
G1 X141.25101 Y152.68100 Z88.00000 E0.75763 F2400.00000
G1 X141.36900 Y152.68300 Z88.00000 E0.00380 F2400.00000
; Layers: 999
G0 X141.36900 Y152.68300 Z88.20000 F2400.00000
G1 X142.28600 Y99.79700 Z88.20000 E1.74550 F2400.00000
G1 X148.07800 Y99.89700 Z88.20000 E0.19116 F2400.00000
G1 X165.24200 Y100.19500 Z88.20000 E0.56650 F2400.00000
G1 X164.32401 Y153.08099 Z88.20000 E1.74550 F2400.00000
G1 X141.36900 Y152.68300 Z88.20000 E0.75763 F2400.00000
G1 X141.41598 Y149.97396 Z88.20000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1000
G0 X141.36900 Y152.68300 Z88.60000 F20000.00000
G0 X111.33900 Y152.16200 Z88.60000 F20000.00000
G0 X111.33900 Y152.16200 Z88.40000 F20000.00000
G0 X111.33900 Y152.16200 Z88.20000 F20000.00000
; Layers: 1001
G0 X111.33900 Y152.16200 Z88.20000 F2400.00000
G1 E0.80000 F1800.00000
G1 X90.77800 Y151.80499 Z88.20000 E0.67862 F2400.00000
G1 X91.69600 Y98.91900 Z88.20000 E1.74550 F2400.00000
G1 X98.67700 Y99.04000 Z88.20000 E0.23041 F2400.00000
G1 X112.25600 Y99.27600 Z88.20000 E0.44817 F2400.00000
G1 X111.33900 Y152.16200 Z88.20000 E1.74550 F2400.00000
G1 X111.22200 Y152.16000 Z88.20000 E0.00377 F2400.00000
; Layers: 1002
G0 X111.22200 Y152.16000 Z88.40000 F2400.00000
G1 X90.65600 Y151.80299 Z88.40000 E0.67878 F2400.00000
G1 X91.57400 Y98.91700 Z88.40000 E1.74550 F2400.00000
G1 X98.44800 Y99.03600 Z88.40000 E0.22688 F2400.00000
G1 X112.13900 Y99.27400 Z88.40000 E0.45187 F2400.00000
G1 X111.22200 Y152.16000 Z88.40000 E1.74550 F2400.00000
G1 X108.51296 Y152.11298 Z88.40000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1003
G0 X111.22200 Y152.16000 Z88.80000 F20000.00000
G0 X141.48700 Y152.68500 Z88.80000 F20000.00000
G0 X141.48700 Y152.68500 Z88.60000 F20000.00000
G0 X141.48700 Y152.68500 Z88.40000 F20000.00000
; Layers: 1004
G0 X141.48700 Y152.68500 Z88.40000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.40401 Y99.79900 Z88.40000 E1.74550 F2400.00000
G1 X148.10699 Y99.89800 Z88.40000 E0.18823 F2400.00000
G1 X165.36000 Y100.19700 Z88.40000 E0.56943 F2400.00000
G1 X164.44299 Y153.08299 Z88.40000 E1.74550 F2400.00000
G1 X141.48700 Y152.68500 Z88.40000 E0.75766 F2400.00000
G1 X141.60500 Y152.68700 Z88.40000 E0.00380 F2400.00000
; Layers: 1005
G0 X141.60500 Y152.68700 Z88.60000 F2400.00000
G1 X142.52200 Y99.80100 Z88.60000 E1.74550 F2400.00000
G1 X148.13600 Y99.89800 Z88.60000 E0.18529 F2400.00000
G1 X165.47800 Y100.19900 Z88.60000 E0.57237 F2400.00000
G1 X164.56100 Y153.08501 Z88.60000 E1.74550 F2400.00000
G1 X141.60500 Y152.68700 Z88.60000 E0.75766 F2400.00000
G1 X141.65197 Y149.97796 Z88.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1006
G0 X141.60500 Y152.68700 Z89.00000 F20000.00000
G0 X111.10500 Y152.15800 Z89.00000 F20000.00000
G0 X111.10500 Y152.15800 Z88.80000 F20000.00000
G0 X111.10500 Y152.15800 Z88.60000 F20000.00000
; Layers: 1007
G0 X111.10500 Y152.15800 Z88.60000 F2400.00000
G1 E0.80000 F1800.00000
G1 X90.53400 Y151.80099 Z88.60000 E0.67895 F2400.00000
G1 X91.45200 Y98.91500 Z88.60000 E1.74550 F2400.00000
G1 X98.22000 Y99.03300 Z88.60000 E0.22338 F2400.00000
G1 X112.02200 Y99.27200 Z88.60000 E0.45553 F2400.00000
G1 X111.10500 Y152.15800 Z88.60000 E1.74550 F2400.00000
G1 X110.98800 Y152.15601 Z88.60000 E0.00377 F2400.00000
; Layers: 1008
G0 X110.98800 Y152.15601 Z88.80000 F2400.00000
G1 X90.41200 Y151.79900 Z88.80000 E0.67911 F2400.00000
G1 X91.32900 Y98.91300 Z88.80000 E1.74550 F2400.00000
G1 X97.99100 Y99.02900 Z88.80000 E0.21988 F2400.00000
G1 X111.90500 Y99.27000 Z88.80000 E0.45923 F2400.00000
G1 X110.98800 Y152.15601 Z88.80000 E1.74550 F2400.00000
G1 X108.27896 Y152.10900 Z88.80000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1009
G0 X110.98800 Y152.15601 Z89.20000 F20000.00000
G0 X141.72301 Y152.68900 Z89.20000 F20000.00000
G0 X141.72301 Y152.68900 Z89.00000 F20000.00000
G0 X141.72301 Y152.68900 Z88.80000 F20000.00000
; Layers: 1010
; --- LbL -> Helical Transition Wedge (extrude 0 -> 1) ---
G0 X141.72301 Y152.68900 Z88.70000 F2400.00000
G1 E0.80000 F1800.00000
G1 X142.64000 Y99.80300 Z88.73487 E1.17704 F2400.00000
G1 X148.16499 Y99.89900 Z88.73851 E0.12629 F2400.00000
G1 X165.59599 Y100.20100 Z88.75000 E0.43148 F2400.00000
G1 X164.67900 Y153.08701 Z88.78487 E1.61342 F2400.00000
G1 X141.72301 Y152.68900 Z88.80000 E0.75766 F2400.00000
G1 X141.84100 Y152.69099 Z88.80000 E0.00380 F2400.00000
; Layers: 1011
G0 X141.84100 Y152.69099 Z88.80000 F2400.00000
G1 X142.75800 Y99.80500 Z88.86973 E1.17704 F2400.00000
G1 X148.19400 Y99.89900 Z88.87690 E0.12420 F2400.00000
G1 X165.71400 Y100.20300 Z88.90000 E0.43369 F2400.00000
G1 X164.79700 Y153.08900 Z88.96973 E1.61342 F2400.00000
G1 X141.84100 Y152.69099 Z89.00000 E0.75766 F2400.00000
G1 X141.95900 Y152.69299 Z89.00000 E0.00380 F2400.00000
; Layers: 1012
G0 X141.95900 Y152.69299 Z89.00000 F2400.00000
G1 X142.87601 Y99.80700 Z89.06973 E1.74550 F2400.00000
G1 X148.22301 Y99.90000 Z89.07678 E0.17648 F2400.00000
G1 X165.83200 Y100.20500 Z89.10000 E0.58118 F2400.00000
G1 X164.91499 Y153.09100 Z89.16973 E1.74550 F2400.00000
G1 X141.95900 Y152.69299 Z89.20000 E0.75766 F2400.00000
G1 X142.07600 Y152.69501 Z89.20000 E0.00377 F2400.00000
; Layers: 1013
G0 X142.07600 Y152.69501 Z89.20000 F2400.00000
G1 X142.99400 Y99.80900 Z89.26973 E1.74550 F2400.00000
G1 X148.25200 Y99.90000 Z89.27667 E0.17354 F2400.00000
G1 X165.95000 Y100.20700 Z89.30000 E0.58412 F2400.00000
G1 X165.03300 Y153.09300 Z89.36973 E1.74550 F2400.00000
G1 X142.07600 Y152.69501 Z89.40000 E0.75770 F2400.00000
G1 X142.19400 Y152.69701 Z89.40000 E0.00380 F2400.00000
; Layers: 1014
G0 X142.19400 Y152.69701 Z89.40000 F2400.00000
G1 X143.11200 Y99.81100 Z89.46973 E1.74550 F2400.00000
G1 X148.28101 Y99.90100 Z89.47655 E0.17060 F2400.00000
G1 X166.06799 Y100.20900 Z89.50000 E0.58706 F2400.00000
G1 X165.15100 Y153.09500 Z89.56973 E1.74550 F2400.00000
G1 X142.19400 Y152.69701 Z89.60000 E0.75770 F2400.00000
G1 X142.31200 Y152.69901 Z89.60000 E0.00380 F2400.00000
; Layers: 1015
G0 X142.31200 Y152.69901 Z89.60000 F2400.00000
G1 X143.23000 Y99.81300 Z89.66973 E1.74550 F2400.00000
G1 X148.31000 Y99.90100 Z89.67643 E0.16767 F2400.00000
G1 X166.18600 Y100.21100 Z89.70000 E0.59000 F2400.00000
G1 X165.26900 Y153.09700 Z89.76973 E1.74550 F2400.00000
G1 X142.31200 Y152.69901 Z89.80000 E0.75770 F2400.00000
G1 X142.42999 Y152.70100 Z89.80000 E0.00380 F2400.00000
; Layers: 1016
G0 X142.42999 Y152.70100 Z89.80000 F2400.00000
G1 X143.34700 Y99.81500 Z89.86973 E1.74550 F2400.00000
G1 X148.33800 Y99.90200 Z89.87631 E0.16473 F2400.00000
G1 X166.30499 Y100.21300 Z89.90000 E0.59300 F2400.00000
G1 X165.38699 Y153.09900 Z89.96973 E1.74550 F2400.00000
G1 X142.42999 Y152.70100 Z90.00000 E0.75770 F2400.00000
G1 X142.54800 Y152.70300 Z90.00000 E0.00380 F2400.00000
; Layers: 1017
G0 X142.54800 Y152.70300 Z90.00000 F2400.00000
G1 X143.46500 Y99.81700 Z90.06973 E1.74550 F2400.00000
G1 X148.36700 Y99.90200 Z90.07619 E0.16179 F2400.00000
G1 X166.42300 Y100.21500 Z90.10000 E0.59594 F2400.00000
G1 X165.50500 Y153.10100 Z90.16973 E1.74550 F2400.00000
G1 X142.54800 Y152.70300 Z90.20000 E0.75770 F2400.00000
G1 X142.66600 Y152.70500 Z90.20000 E0.00380 F2400.00000
; Layers: 1018
G0 X142.66600 Y152.70500 Z90.20000 F2400.00000
G1 X143.58299 Y99.81900 Z90.26973 E1.74550 F2400.00000
G1 X148.39600 Y99.90300 Z90.27608 E0.15885 F2400.00000
G1 X166.54100 Y100.21800 Z90.30000 E0.59888 F2400.00000
G1 X165.62300 Y153.10400 Z90.36973 E1.74550 F2400.00000
G1 X142.66600 Y152.70500 Z90.40000 E0.75770 F2400.00000
G1 X142.78400 Y152.70700 Z90.40000 E0.00380 F2400.00000
; Layers: 1019
G0 X142.78400 Y152.70700 Z90.40000 F2400.00000
G1 X143.70100 Y99.82100 Z90.46973 E1.74550 F2400.00000
G1 X148.42500 Y99.90300 Z90.47596 E0.15592 F2400.00000
G1 X166.65900 Y100.22000 Z90.50000 E0.60181 F2400.00000
G1 X165.74100 Y153.10600 Z90.56973 E1.74550 F2400.00000
G1 X142.78400 Y152.70700 Z90.60000 E0.75770 F2400.00000
G1 X142.90199 Y152.70900 Z90.60000 E0.00380 F2400.00000
; Layers: 1020
G0 X142.90199 Y152.70900 Z90.60000 F2400.00000
G1 X143.81900 Y99.82300 Z90.66973 E1.74550 F2400.00000
G1 X148.45399 Y99.90400 Z90.67584 E0.15298 F2400.00000
G1 X166.77699 Y100.22200 Z90.70000 E0.60475 F2400.00000
G1 X165.86000 Y153.10800 Z90.76973 E1.74550 F2400.00000
G1 X142.90199 Y152.70900 Z90.80000 E0.75773 F2400.00000
G1 X143.02000 Y152.71100 Z90.80000 E0.00380 F2400.00000
; Layers: 1021
G0 X143.02000 Y152.71100 Z90.80000 F2400.00000
G1 X143.93700 Y99.82500 Z90.86973 E1.74550 F2400.00000
G1 X148.48300 Y99.90400 Z90.87572 E0.15004 F2400.00000
G1 X166.89500 Y100.22400 Z90.90000 E0.60769 F2400.00000
G1 X165.97800 Y153.11000 Z90.96973 E1.74550 F2400.00000
G1 X143.02000 Y152.71100 Z91.00000 E0.75773 F2400.00000
G1 X143.13699 Y152.71300 Z91.00000 E0.00377 F2400.00000
; Layers: 1022
G0 X143.13699 Y152.71300 Z91.00000 F2400.00000
G1 X144.05499 Y99.82800 Z91.06973 E1.74547 F2400.00000
G1 X148.51199 Y99.90500 Z91.07560 E0.14710 F2400.00000
G1 X167.01300 Y100.22600 Z91.10000 E0.61063 F2400.00000
G1 X166.09599 Y153.11200 Z91.16973 E1.74550 F2400.00000
G1 X143.13699 Y152.71300 Z91.20000 E0.75776 F2400.00000
G1 X143.25500 Y152.71600 Z91.20000 E0.00380 F2400.00000
; Layers: 1023
G0 X143.25500 Y152.71600 Z91.20000 F2400.00000
G1 X144.17300 Y99.83000 Z91.26973 E1.74550 F2400.00000
G1 X148.54100 Y99.90500 Z91.27549 E0.14417 F2400.00000
G1 X167.13100 Y100.22800 Z91.30000 E0.61356 F2400.00000
G1 X166.21400 Y153.11400 Z91.36973 E1.74550 F2400.00000
G1 X143.25500 Y152.71600 Z91.40000 E0.75776 F2400.00000
G1 X143.37300 Y152.71800 Z91.40000 E0.00380 F2400.00000
; Layers: 1024
G0 X143.37300 Y152.71800 Z91.40000 F2400.00000
G1 X144.28999 Y99.83200 Z91.46973 E1.74550 F2400.00000
G1 X148.57001 Y99.90600 Z91.47537 E0.14126 F2400.00000
G1 X167.24899 Y100.23000 Z91.50000 E0.61650 F2400.00000
G1 X166.33200 Y153.11600 Z91.56973 E1.74550 F2400.00000
G1 X143.37300 Y152.71800 Z91.60000 E0.75776 F2400.00000
G1 X143.49100 Y152.72000 Z91.60000 E0.00380 F2400.00000
; Layers: 1025
G0 X143.49100 Y152.72000 Z91.60000 F2400.00000
G1 X144.40800 Y99.83400 Z91.66973 E1.74550 F2400.00000
G1 X148.59900 Y99.90600 Z91.67526 E0.13832 F2400.00000
G1 X167.36700 Y100.23200 Z91.70000 E0.61944 F2400.00000
G1 X166.45000 Y153.11800 Z91.76973 E1.74550 F2400.00000
G1 X143.49100 Y152.72000 Z91.80000 E0.75776 F2400.00000
G1 X143.60899 Y152.72200 Z91.80000 E0.00380 F2400.00000
; Layers: 1026
G0 X143.60899 Y152.72200 Z91.80000 F2400.00000
G1 X144.52600 Y99.83600 Z91.86973 E1.74550 F2400.00000
G1 X148.62700 Y99.90700 Z91.87514 E0.13535 F2400.00000
G1 X167.48500 Y100.23400 Z91.90000 E0.62241 F2400.00000
G1 X166.56799 Y153.12000 Z91.96973 E1.74550 F2400.00000
G1 X143.60899 Y152.72200 Z92.00000 E0.75776 F2400.00000
G1 X143.72701 Y152.72400 Z92.00000 E0.00380 F2400.00000
; Layers: 1027
G0 X143.72701 Y152.72400 Z92.00000 F2400.00000
G1 X144.64400 Y99.83800 Z92.06973 E1.74550 F2400.00000
G1 X148.65601 Y99.90700 Z92.07502 E0.13242 F2400.00000
G1 X167.60300 Y100.23600 Z92.10000 E0.62535 F2400.00000
G1 X166.68600 Y153.12199 Z92.16973 E1.74550 F2400.00000
G1 X143.72701 Y152.72400 Z92.20000 E0.75776 F2400.00000
G1 X143.84500 Y152.72600 Z92.20000 E0.00380 F2400.00000
; Layers: 1028
G0 X143.84500 Y152.72600 Z92.20000 F2400.00000
G1 X144.76199 Y99.84000 Z92.26973 E1.74550 F2400.00000
G1 X148.68500 Y99.90800 Z92.27490 E0.12948 F2400.00000
G1 X167.72200 Y100.23800 Z92.30000 E0.62832 F2400.00000
G1 X166.80400 Y153.12399 Z92.36973 E1.74550 F2400.00000
G1 X143.84500 Y152.72600 Z92.40000 E0.75776 F2400.00000
G1 X143.96300 Y152.72800 Z92.40000 E0.00380 F2400.00000
; Layers: 1029
G0 X143.96300 Y152.72800 Z92.40000 F2400.00000
G1 X144.88000 Y99.84200 Z92.46973 E1.74550 F2400.00000
G1 X148.71400 Y99.90800 Z92.47478 E0.12654 F2400.00000
G1 X167.84000 Y100.24000 Z92.50000 E0.63125 F2400.00000
G1 X166.92200 Y153.12601 Z92.56973 E1.74550 F2400.00000
G1 X143.96300 Y152.72800 Z92.60000 E0.75776 F2400.00000
G1 X144.08000 Y152.73000 Z92.60000 E0.00377 F2400.00000
; Layers: 1030
G0 X144.08000 Y152.73000 Z92.60000 F2400.00000
G1 X144.99800 Y99.84400 Z92.66973 E1.74550 F2400.00000
G1 X148.74300 Y99.90900 Z92.67467 E0.12360 F2400.00000
G1 X167.95799 Y100.24200 Z92.70000 E0.63419 F2400.00000
G1 X167.03999 Y153.12801 Z92.76973 E1.74550 F2400.00000
G1 X144.08000 Y152.73000 Z92.80000 E0.75779 F2400.00000
G1 X144.19800 Y152.73199 Z92.80000 E0.00380 F2400.00000
; Layers: 1031
G0 X144.19800 Y152.73199 Z92.80000 F2400.00000
G1 X145.11600 Y99.84600 Z92.86973 E1.74550 F2400.00000
G1 X148.77200 Y99.90900 Z92.87455 E0.12067 F2400.00000
G1 X168.07600 Y100.24400 Z92.90000 E0.63713 F2400.00000
G1 X167.15800 Y153.13000 Z92.96973 E1.74550 F2400.00000
G1 X144.19800 Y152.73199 Z93.00000 E0.75779 F2400.00000
G1 X144.31599 Y152.73399 Z93.00000 E0.00380 F2400.00000
; Layers: 1032
G0 X144.31599 Y152.73399 Z93.00000 F2400.00000
G1 X145.23300 Y99.84800 Z93.06972 E1.74550 F2400.00000
G1 X148.80099 Y99.91000 Z93.07443 E0.11776 F2400.00000
G1 X168.19400 Y100.24600 Z93.10000 E0.64007 F2400.00000
G1 X167.27699 Y153.13200 Z93.16972 E1.74550 F2400.00000
G1 X144.31599 Y152.73399 Z93.20000 E0.75783 F2400.00000
G1 X144.43401 Y152.73599 Z93.20000 E0.00380 F2400.00000
; Layers: 1033
G0 X144.43401 Y152.73599 Z93.20000 F2400.00000
G1 X145.35100 Y99.85000 Z93.26973 E1.74550 F2400.00000
G1 X148.83000 Y99.91000 Z93.27432 E0.11482 F2400.00000
G1 X168.31200 Y100.24800 Z93.30000 E0.64300 F2400.00000
G1 X167.39500 Y153.13400 Z93.36973 E1.74550 F2400.00000
G1 X144.43401 Y152.73599 Z93.40000 E0.75783 F2400.00000
G1 X144.55200 Y152.73801 Z93.40000 E0.00380 F2400.00000
; Layers: 1034
G0 X144.55200 Y152.73801 Z93.40000 F2400.00000
G1 X145.46899 Y99.85200 Z93.46973 E1.74550 F2400.00000
G1 X148.85899 Y99.91100 Z93.47420 E0.11189 F2400.00000
G1 X168.42999 Y100.25000 Z93.50000 E0.64594 F2400.00000
G1 X167.51300 Y153.13600 Z93.56973 E1.74550 F2400.00000
G1 X144.55200 Y152.73801 Z93.60000 E0.75783 F2400.00000
G1 X144.67000 Y152.74001 Z93.60000 E0.00380 F2400.00000
; Layers: 1035
G0 X144.67000 Y152.74001 Z93.60000 F2400.00000
G1 X145.58701 Y99.85400 Z93.66973 E1.74550 F2400.00000
G1 X148.88800 Y99.91100 Z93.67408 E0.10895 F2400.00000
G1 X168.54800 Y100.25200 Z93.70000 E0.64888 F2400.00000
G1 X167.63100 Y153.13800 Z93.76973 E1.74550 F2400.00000
G1 X144.67000 Y152.74001 Z93.80000 E0.75783 F2400.00000
G1 X144.78799 Y152.74200 Z93.80000 E0.00380 F2400.00000
; Layers: 1036
G0 X144.78799 Y152.74200 Z93.80000 F2400.00000
G1 X145.70500 Y99.85600 Z93.86973 E1.74550 F2400.00000
G1 X148.91701 Y99.91200 Z93.87396 E0.10601 F2400.00000
G1 X168.66600 Y100.25400 Z93.90000 E0.65182 F2400.00000
G1 X167.74899 Y153.14000 Z93.96973 E1.74550 F2400.00000
G1 X144.78799 Y152.74200 Z94.00000 E0.75783 F2400.00000
G1 X144.90601 Y152.74400 Z94.00000 E0.00380 F2400.00000
; Layers: 1037
G0 X144.90601 Y152.74400 Z94.00000 F2400.00000
G1 X145.82300 Y99.85800 Z94.06972 E1.74550 F2400.00000
G1 X148.94501 Y99.91200 Z94.07384 E0.10304 F2400.00000
G1 X168.78400 Y100.25600 Z94.10000 E0.65479 F2400.00000
G1 X167.86700 Y153.14200 Z94.16972 E1.74550 F2400.00000
G1 X144.90601 Y152.74400 Z94.20000 E0.75783 F2400.00000
G1 X145.02400 Y152.74600 Z94.20000 E0.00380 F2400.00000
; Layers: 1038
G0 X145.02400 Y152.74600 Z94.20000 F2400.00000
G1 X145.94099 Y99.86000 Z94.26973 E1.74550 F2400.00000
G1 X148.97400 Y99.91300 Z94.27373 E0.10010 F2400.00000
G1 X168.90199 Y100.25800 Z94.30000 E0.65772 F2400.00000
G1 X167.98500 Y153.14400 Z94.36973 E1.74550 F2400.00000
G1 X145.02400 Y152.74600 Z94.40000 E0.75783 F2400.00000
G1 X145.14101 Y152.74800 Z94.40000 E0.00377 F2400.00000
; Layers: 1039
G0 X145.14101 Y152.74800 Z94.40000 F2400.00000
G1 X146.05901 Y99.86200 Z94.46973 E1.74550 F2400.00000
G1 X149.00301 Y99.91300 Z94.47361 E0.09717 F2400.00000
G1 X169.02000 Y100.26100 Z94.50000 E0.66066 F2400.00000
G1 X168.10300 Y153.14700 Z94.56972 E1.74550 F2400.00000
G1 X145.14101 Y152.74800 Z94.60000 E0.75786 F2400.00000
G1 X145.25900 Y152.75000 Z94.60000 E0.00380 F2400.00000
; Layers: 1040
G0 X145.25900 Y152.75000 Z94.60000 F2400.00000
G1 X146.17700 Y99.86400 Z94.66973 E1.74550 F2400.00000
G1 X149.03200 Y99.91400 Z94.67349 E0.09423 F2400.00000
G1 X169.13800 Y100.26300 Z94.70000 E0.66360 F2400.00000
G1 X168.22099 Y153.14900 Z94.76973 E1.74550 F2400.00000
G1 X145.25900 Y152.75000 Z94.80000 E0.75786 F2400.00000
G1 X145.37700 Y152.75200 Z94.80000 E0.00380 F2400.00000
; Layers: 1041
G0 X145.37700 Y152.75200 Z94.80000 F2400.00000
G1 X146.29401 Y99.86600 Z94.86973 E1.74550 F2400.00000
G1 X149.06100 Y99.91400 Z94.87337 E0.09132 F2400.00000
G1 X169.25700 Y100.26500 Z94.90000 E0.66657 F2400.00000
G1 X168.33900 Y153.15100 Z94.96973 E1.74550 F2400.00000
G1 X145.37700 Y152.75200 Z95.00000 E0.75786 F2400.00000
G1 X145.49500 Y152.75400 Z95.00000 E0.00380 F2400.00000
; Layers: 1042
G0 X145.49500 Y152.75400 Z95.00000 F2400.00000
G1 X146.41200 Y99.86800 Z95.06972 E1.74550 F2400.00000
G1 X149.09000 Y99.91500 Z95.07325 E0.08839 F2400.00000
G1 X169.37500 Y100.26700 Z95.10000 E0.66951 F2400.00000
G1 X168.45700 Y153.15300 Z95.16972 E1.74550 F2400.00000
G1 X145.49500 Y152.75400 Z95.20000 E0.75786 F2400.00000
G1 X145.61301 Y152.75600 Z95.20000 E0.00380 F2400.00000
; Layers: 1043
G0 X145.61301 Y152.75600 Z95.20000 F2400.00000
G1 X146.53000 Y99.87000 Z95.26973 E1.74550 F2400.00000
G1 X149.11900 Y99.91500 Z95.27314 E0.08545 F2400.00000
G1 X169.49300 Y100.26900 Z95.30000 E0.67244 F2400.00000
G1 X168.57500 Y153.15500 Z95.36973 E1.74550 F2400.00000
G1 X145.61301 Y152.75600 Z95.40000 E0.75786 F2400.00000
G1 X145.73100 Y152.75800 Z95.40000 E0.00380 F2400.00000
; Layers: 1044
G0 X145.73100 Y152.75800 Z95.40000 F2400.00000
G1 X146.64799 Y99.87200 Z95.46972 E1.74550 F2400.00000
G1 X149.14799 Y99.91600 Z95.47302 E0.08251 F2400.00000
G1 X169.61099 Y100.27100 Z95.50000 E0.67538 F2400.00000
G1 X168.69400 Y153.15700 Z95.56972 E1.74550 F2400.00000
G1 X145.73100 Y152.75800 Z95.60000 E0.75789 F2400.00000
G1 X145.84900 Y152.76100 Z95.60000 E0.00380 F2400.00000
; Layers: 1045
G0 X145.84900 Y152.76100 Z95.60000 F2400.00000
G1 X146.76601 Y99.87500 Z95.66973 E1.74550 F2400.00000
G1 X149.17700 Y99.91600 Z95.67291 E0.07957 F2400.00000
G1 X169.72900 Y100.27300 Z95.70000 E0.67832 F2400.00000
G1 X168.81200 Y153.15900 Z95.76973 E1.74550 F2400.00000
G1 X145.84900 Y152.76100 Z95.80000 E0.75789 F2400.00000
G1 X145.96700 Y152.76300 Z95.80000 E0.00380 F2400.00000
; Layers: 1046
G0 X145.96700 Y152.76300 Z95.80000 F2400.00000
G1 X146.88400 Y99.87700 Z95.86973 E1.74550 F2400.00000
G1 X149.20599 Y99.91700 Z95.87279 E0.07664 F2400.00000
G1 X169.84700 Y100.27500 Z95.90000 E0.68126 F2400.00000
G1 X168.92999 Y153.16100 Z95.96973 E1.74550 F2400.00000
G1 X145.96700 Y152.76300 Z96.00000 E0.75789 F2400.00000
G1 X146.08400 Y152.76500 Z96.00000 E0.00377 F2400.00000
; Layers: 1047
G0 X146.08400 Y152.76500 Z96.00000 F2400.00000
G1 X147.00200 Y99.87900 Z96.06972 E1.74550 F2400.00000
G1 X149.23399 Y99.91700 Z96.07266 E0.07367 F2400.00000
G1 X169.96500 Y100.27700 Z96.10000 E0.68423 F2400.00000
G1 X169.04800 Y153.16299 Z96.16972 E1.74550 F2400.00000
G1 X146.08400 Y152.76500 Z96.20000 E0.75793 F2400.00000
G1 X146.20200 Y152.76700 Z96.20000 E0.00380 F2400.00000
; Layers: 1048
G0 X146.20200 Y152.76700 Z96.20000 F2400.00000
G1 X147.12000 Y99.88100 Z96.26973 E1.74550 F2400.00000
G1 X149.26300 Y99.91800 Z96.27255 E0.07073 F2400.00000
G1 X170.08299 Y100.27900 Z96.30000 E0.68716 F2400.00000
G1 X169.16600 Y153.16499 Z96.36973 E1.74550 F2400.00000
G1 X146.20200 Y152.76700 Z96.40000 E0.75793 F2400.00000
G1 X146.32001 Y152.76900 Z96.40000 E0.00380 F2400.00000
; Layers: 1049
G0 X146.32001 Y152.76900 Z96.40000 F2400.00000
G1 X147.23700 Y99.88300 Z96.46972 E1.74550 F2400.00000
G1 X149.29201 Y99.91800 Z96.47243 E0.06783 F2400.00000
G1 X170.20100 Y100.28100 Z96.50000 E0.69010 F2400.00000
G1 X169.28400 Y153.16701 Z96.56972 E1.74550 F2400.00000
G1 X146.32001 Y152.76900 Z96.60000 E0.75793 F2400.00000
G1 X146.43800 Y152.77100 Z96.60000 E0.00380 F2400.00000
; Layers: 1050
G0 X146.43800 Y152.77100 Z96.60000 F2400.00000
G1 X147.35500 Y99.88500 Z96.66973 E1.74550 F2400.00000
G1 X149.32100 Y99.91900 Z96.67232 E0.06489 F2400.00000
G1 X170.31900 Y100.28300 Z96.70000 E0.69304 F2400.00000
G1 X169.40199 Y153.16901 Z96.76973 E1.74550 F2400.00000
G1 X146.43800 Y152.77100 Z96.80000 E0.75793 F2400.00000
G1 X146.55600 Y152.77299 Z96.80000 E0.00380 F2400.00000
; Layers: 1051
G0 X146.55600 Y152.77299 Z96.80000 F2400.00000
G1 X147.47301 Y99.88700 Z96.86972 E1.74550 F2400.00000
G1 X149.35001 Y99.91900 Z96.87220 E0.06195 F2400.00000
G1 X170.43700 Y100.28500 Z96.90000 E0.69598 F2400.00000
G1 X169.52000 Y153.17101 Z96.96972 E1.74550 F2400.00000
G1 X146.55600 Y152.77299 Z97.00000 E0.75793 F2400.00000
G1 X146.67400 Y152.77499 Z97.00000 E0.00380 F2400.00000
; Layers: 1052
G0 X146.67400 Y152.77499 Z97.00000 F2400.00000
G1 X147.59100 Y99.88900 Z97.06972 E1.74550 F2400.00000
G1 X149.37900 Y99.92000 Z97.07208 E0.05901 F2400.00000
G1 X170.55499 Y100.28700 Z97.10000 E0.69891 F2400.00000
G1 X169.63800 Y153.17300 Z97.16972 E1.74550 F2400.00000
G1 X146.67400 Y152.77499 Z97.20000 E0.75793 F2400.00000
G1 X146.79201 Y152.77699 Z97.20000 E0.00380 F2400.00000
; Layers: 1053
G0 X146.79201 Y152.77699 Z97.20000 F2400.00000
G1 X147.70900 Y99.89100 Z97.26973 E1.74550 F2400.00000
G1 X149.40800 Y99.92000 Z97.27197 E0.05608 F2400.00000
G1 X170.67400 Y100.28900 Z97.30000 E0.70188 F2400.00000
G1 X169.75600 Y153.17500 Z97.36973 E1.74550 F2400.00000
G1 X146.79201 Y152.77699 Z97.40000 E0.75793 F2400.00000
G1 X146.91000 Y152.77901 Z97.40000 E0.00380 F2400.00000
; Layers: 1054
G0 X146.91000 Y152.77901 Z97.40000 F2400.00000
G1 X147.82700 Y99.89300 Z97.46972 E1.74550 F2400.00000
G1 X149.43700 Y99.92100 Z97.47185 E0.05314 F2400.00000
G1 X170.79201 Y100.29100 Z97.50000 E0.70482 F2400.00000
G1 X169.87399 Y153.17700 Z97.56972 E1.74550 F2400.00000
G1 X146.91000 Y152.77901 Z97.60000 E0.75793 F2400.00000
G1 X147.02699 Y152.78101 Z97.60000 E0.00377 F2400.00000
; Layers: 1055
G0 X147.02699 Y152.78101 Z97.60000 F2400.00000
G1 X147.94501 Y99.89500 Z97.66973 E1.74550 F2400.00000
G1 X149.46600 Y99.92100 Z97.67173 E0.05020 F2400.00000
G1 X170.91000 Y100.29300 Z97.70000 E0.70776 F2400.00000
G1 X169.99200 Y153.17900 Z97.76973 E1.74550 F2400.00000
G1 X147.02699 Y152.78101 Z97.80000 E0.75796 F2400.00000
G1 X147.14500 Y152.78300 Z97.80000 E0.00380 F2400.00000
; Layers: 1056
G0 X147.14500 Y152.78300 Z97.80000 F2400.00000
G1 X148.06300 Y99.89700 Z97.86972 E1.74550 F2400.00000
G1 X149.49500 Y99.92200 Z97.87161 E0.04726 F2400.00000
G1 X171.02800 Y100.29500 Z97.90000 E0.71070 F2400.00000
G1 X170.11099 Y153.18100 Z97.96972 E1.74550 F2400.00000
G1 X147.14500 Y152.78300 Z98.00000 E0.75799 F2400.00000
G1 X147.26300 Y152.78500 Z98.00000 E0.00380 F2400.00000
; Layers: 1057
G0 X147.26300 Y152.78500 Z98.00000 F2400.00000
G1 X148.18100 Y99.89900 Z98.06972 E1.74550 F2400.00000
G1 X149.52400 Y99.92200 Z98.07149 E0.04433 F2400.00000
G1 X171.14600 Y100.29700 Z98.10000 E0.71363 F2400.00000
G1 X170.22900 Y153.18300 Z98.16972 E1.74550 F2400.00000
G1 X147.26300 Y152.78500 Z98.20000 E0.75799 F2400.00000
G1 X147.38100 Y152.78700 Z98.20000 E0.00380 F2400.00000
; Layers: 1058
G0 X147.38100 Y152.78700 Z98.20000 F2400.00000
G1 X148.29800 Y99.90100 Z98.26972 E1.74550 F2400.00000
G1 X149.55200 Y99.92300 Z98.27138 E0.04139 F2400.00000
G1 X171.26401 Y100.29900 Z98.30000 E0.71660 F2400.00000
G1 X170.34700 Y153.18500 Z98.36972 E1.74550 F2400.00000
G1 X147.38100 Y152.78700 Z98.40000 E0.75799 F2400.00000
G1 X147.49899 Y152.78900 Z98.40000 E0.00380 F2400.00000
; Layers: 1059
G0 X147.49899 Y152.78900 Z98.40000 F2400.00000
G1 X148.41600 Y99.90300 Z98.46972 E1.74550 F2400.00000
G1 X149.58099 Y99.92300 Z98.47126 E0.03845 F2400.00000
G1 X171.38200 Y100.30100 Z98.50000 E0.71954 F2400.00000
G1 X170.46500 Y153.18700 Z98.56972 E1.74550 F2400.00000
G1 X147.49899 Y152.78900 Z98.60000 E0.75799 F2400.00000
G1 X147.61700 Y152.79100 Z98.60000 E0.00380 F2400.00000
; Layers: 1060
G0 X147.61700 Y152.79100 Z98.60000 F2400.00000
G1 X148.53400 Y99.90500 Z98.66973 E1.74550 F2400.00000
G1 X149.61000 Y99.92400 Z98.67114 E0.03551 F2400.00000
G1 X171.50000 Y100.30400 Z98.70000 E0.72248 F2400.00000
G1 X170.58299 Y153.19000 Z98.76973 E1.74550 F2400.00000
G1 X147.61700 Y152.79100 Z98.80000 E0.75799 F2400.00000
G1 X147.73500 Y152.79300 Z98.80000 E0.00380 F2400.00000
; Layers: 1061
G0 X147.73500 Y152.79300 Z98.80000 F2400.00000
G1 X148.65199 Y99.90700 Z98.86972 E1.74550 F2400.00000
G1 X149.63901 Y99.92400 Z98.87102 E0.03258 F2400.00000
G1 X171.61800 Y100.30600 Z98.90000 E0.72542 F2400.00000
G1 X170.70100 Y153.19200 Z98.96972 E1.74550 F2400.00000
G1 X147.73500 Y152.79300 Z99.00000 E0.75799 F2400.00000
G1 X147.85300 Y152.79500 Z99.00000 E0.00380 F2400.00000
; Layers: 1062
G0 X147.85300 Y152.79500 Z99.00000 F2400.00000
G1 X148.77000 Y99.90900 Z99.06972 E1.74550 F2400.00000
G1 X149.66800 Y99.92500 Z99.07090 E0.02964 F2400.00000
G1 X171.73599 Y100.30800 Z99.10000 E0.72835 F2400.00000
G1 X170.81900 Y153.19400 Z99.16972 E1.74550 F2400.00000
G1 X147.85300 Y152.79500 Z99.20000 E0.75799 F2400.00000
G1 X147.97099 Y152.79700 Z99.20000 E0.00380 F2400.00000
; Layers: 1063
G0 X147.97099 Y152.79700 Z99.20000 F2400.00000
G1 X148.88800 Y99.91100 Z99.26972 E1.74550 F2400.00000
G1 X149.69701 Y99.92500 Z99.27079 E0.02670 F2400.00000
G1 X171.85400 Y100.31000 Z99.30000 E0.73129 F2400.00000
G1 X170.93700 Y153.19600 Z99.36972 E1.74550 F2400.00000
G1 X147.97099 Y152.79700 Z99.40000 E0.75799 F2400.00000
G1 X148.08800 Y152.79900 Z99.40000 E0.00377 F2400.00000
; Layers: 1064
G0 X148.08800 Y152.79900 Z99.40000 F2400.00000
G1 X149.00600 Y99.91300 Z99.46972 E1.74550 F2400.00000
G1 X149.72600 Y99.92600 Z99.47067 E0.02376 F2400.00000
G1 X171.97200 Y100.31200 Z99.50000 E0.73423 F2400.00000
G1 X171.05499 Y153.19800 Z99.56972 E1.74550 F2400.00000
G1 X148.08800 Y152.79900 Z99.60000 E0.75803 F2400.00000
G1 X148.20599 Y152.80099 Z99.60000 E0.00380 F2400.00000
; Layers: 1065
G0 X148.20599 Y152.80099 Z99.60000 F2400.00000
G1 X149.12399 Y99.91500 Z99.66972 E1.74550 F2400.00000
G1 X149.75500 Y99.92600 Z99.67056 E0.02083 F2400.00000
G1 X172.09100 Y100.31400 Z99.70000 E0.73720 F2400.00000
G1 X171.17300 Y153.20000 Z99.76972 E1.74550 F2400.00000
G1 X148.20599 Y152.80099 Z99.80000 E0.75803 F2400.00000
G1 X148.32401 Y152.80299 Z99.80000 E0.00380 F2400.00000
; Layers: 1066
G0 X148.32401 Y152.80299 Z99.80000 F2400.00000
G1 X149.24100 Y99.91700 Z99.86972 E1.74550 F2400.00000
G1 X149.78400 Y99.92700 Z99.87044 E0.01792 F2400.00000
G1 X172.20900 Y100.31600 Z99.90000 E0.74014 F2400.00000
G1 X171.29100 Y153.20200 Z99.96972 E1.74550 F2400.00000
G1 X148.32401 Y152.80299 Z100.00000 E0.75803 F2400.00000
G1 X148.44200 Y152.80600 Z100.00000 E0.00380 F2400.00000
; Layers: 1067
G0 X148.44200 Y152.80600 Z100.00000 F2400.00000
G1 X149.35899 Y99.92000 Z100.06972 E1.74550 F2400.00000
G1 X149.81300 Y99.92700 Z100.07032 E0.01498 F2400.00000
G1 X172.32700 Y100.31800 Z100.10000 E0.74307 F2400.00000
G1 X171.40900 Y153.20399 Z100.16972 E1.74550 F2400.00000
G1 X148.44200 Y152.80600 Z100.20000 E0.75803 F2400.00000
G1 X148.56000 Y152.80800 Z100.20000 E0.00380 F2400.00000
; Layers: 1068
G0 X148.56000 Y152.80800 Z100.20000 F2400.00000
G1 X149.47701 Y99.92200 Z100.26972 E1.74550 F2400.00000
G1 X149.84100 Y99.92800 Z100.27020 E0.01201 F2400.00000
G1 X172.44501 Y100.32000 Z100.30000 E0.74604 F2400.00000
G1 X171.52800 Y153.20599 Z100.36972 E1.74550 F2400.00000
G1 X148.56000 Y152.80800 Z100.40000 E0.75806 F2400.00000
G1 X148.67799 Y152.81000 Z100.40000 E0.00380 F2400.00000
; Layers: 1069
G0 X148.67799 Y152.81000 Z100.40000 F2400.00000
G1 X149.59500 Y99.92400 Z100.46972 E1.74550 F2400.00000
G1 X149.87000 Y99.92800 Z100.47008 E0.00908 F2400.00000
G1 X172.56300 Y100.32200 Z100.50000 E0.74898 F2400.00000
G1 X171.64600 Y153.20799 Z100.56972 E1.74550 F2400.00000
G1 X148.67799 Y152.81000 Z100.60000 E0.75806 F2400.00000
G1 X148.79601 Y152.81200 Z100.60000 E0.00380 F2400.00000
; Layers: 1070
G0 X148.79601 Y152.81200 Z100.60000 F2400.00000
G1 X149.71300 Y99.92600 Z100.66972 E1.74550 F2400.00000
G1 X149.89900 Y99.92900 Z100.66997 E0.00614 F2400.00000
G1 X172.68100 Y100.32400 Z100.70000 E0.75192 F2400.00000
G1 X171.76401 Y153.21001 Z100.76972 E1.74550 F2400.00000
G1 X148.79601 Y152.81200 Z100.80000 E0.75806 F2400.00000
G1 X148.91400 Y152.81400 Z100.80000 E0.00380 F2400.00000
; Layers: 1071
G0 X148.91400 Y152.81400 Z100.80000 F2400.00000
G1 X149.83099 Y99.92800 Z100.86972 E1.74550 F2400.00000
G1 X149.92799 Y99.92900 Z100.86985 E0.00320 F2400.00000
G1 X172.79900 Y100.32600 Z100.90000 E0.75486 F2400.00000
G1 X171.88200 Y153.21201 Z100.96972 E1.74550 F2400.00000
G1 X148.91400 Y152.81400 Z101.00000 E0.75806 F2400.00000
G1 X149.03101 Y152.81599 Z101.00000 E0.00377 F2400.00000
; Layers: 1072
G0 X149.03101 Y152.81599 Z101.00000 F2400.00000
G1 X149.95700 Y99.93000 Z101.06972 E1.74551 F2400.00000
G1 X172.91701 Y100.32800 Z101.09999 E0.75779 F2400.00000
G1 X172.00000 Y153.21400 Z101.16972 E1.74550 F2400.00000
G1 X149.03101 Y152.81599 Z101.20000 E0.75809 F2400.00000
; --- Helical -> LbL Transition Wedge (extrude 1 -> 0) ---
G1 X149.95700 Y99.93000 Z101.20000 E1.13699 F2400.00000
G1 X172.91701 Y100.32800 Z101.20000 E0.37892 F2400.00000
G1 X172.00000 Y153.21400 Z101.20000 E0.26429 F2400.00000
G0 X149.03101 Y152.81599 Z101.20000 F2400.00000
G1 X149.14900 Y152.81799 Z101.20000 E0.00380 F2400.00000
; Layers: 1073
G0 X149.14900 Y152.81799 Z101.40000 F2400.00000
G1 X150.06700 Y99.93200 Z101.40000 E1.74550 F2400.00000
G1 X173.03500 Y100.33000 Z101.40000 E0.75806 F2400.00000
G1 X172.11800 Y153.21600 Z101.40000 E1.74550 F2400.00000
G1 X149.14900 Y152.81799 Z101.40000 E0.75809 F2400.00000
G1 X149.26700 Y152.82001 Z101.40000 E0.00380 F2400.00000
; Layers: 1074
G0 X149.26700 Y152.82001 Z101.60000 F2400.00000
G1 X150.18401 Y99.93400 Z101.60000 E1.74550 F2400.00000
G1 X173.15300 Y100.33200 Z101.60000 E0.75809 F2400.00000
G1 X172.23599 Y153.21800 Z101.60000 E1.74550 F2400.00000
G1 X149.26700 Y152.82001 Z101.60000 E0.75809 F2400.00000
G1 X149.31397 Y150.11097 Z101.60000 E-0.76000 F2400.00000
G1 E-0.04000 F1800.00000
; Layers: 1075
G0 X149.26700 Y152.82001 Z102.00000 F20000.00000
G0 X110.87100 Y152.15401 Z102.00000 F20000.00000
G0 X110.87100 Y152.15401 Z89.20000 F20000.00000
G0 X110.87100 Y152.15401 Z89.00000 F20000.00000
; Layers: 1076
; --- LbL -> Helical Transition Wedge (extrude 0 -> 1) ---
G0 X110.87100 Y152.15401 Z88.90000 F2400.00000
G1 E0.80000 F1800.00000
G1 X90.29000 Y151.79700 Z88.91401 E0.38721 F2400.00000
G1 X91.20700 Y98.91100 Z88.95000 E1.30913 F2400.00000
G1 X97.76200 Y99.02500 Z88.95446 E0.16709 F2400.00000
G1 X111.78800 Y99.26800 Z88.96401 E0.37962 F2400.00000
G1 X110.87100 Y152.15401 Z89.00000 E1.74550 F2400.00000
G1 X110.75300 Y152.15199 Z89.00000 E0.00380 F2400.00000
; Layers: 1077
G0 X110.75300 Y152.15199 Z89.00000 F2400.00000
G1 X90.16800 Y151.79500 Z89.02801 E0.38729 F2400.00000
G1 X91.08500 Y98.90900 Z89.10000 E1.30912 F2400.00000
G1 X97.53400 Y99.02100 Z89.10877 E0.16431 F2400.00000
G1 X111.67100 Y99.26600 Z89.12802 E0.38263 F2400.00000
G1 X110.75300 Y152.15199 Z89.20000 E1.74550 F2400.00000
G1 X110.63600 Y152.14999 Z89.20000 E0.00377 F2400.00000
; Layers: 1078
G0 X110.63600 Y152.14999 Z89.20000 F2400.00000
G1 X90.04600 Y151.79300 Z89.22802 E0.67957 F2400.00000
G1 X90.96300 Y98.90700 Z89.30000 E1.74550 F2400.00000
G1 X97.30500 Y99.01700 Z89.30863 E0.20932 F2400.00000
G1 X111.55400 Y99.26400 Z89.32802 E0.47029 F2400.00000
G1 X110.63600 Y152.14999 Z89.40000 E1.74550 F2400.00000
G1 X110.51900 Y152.14799 Z89.40000 E0.00377 F2400.00000
; Layers: 1079
G0 X110.51900 Y152.14799 Z89.40000 F2400.00000
G1 X89.92400 Y151.79100 Z89.42803 E0.67974 F2400.00000
G1 X90.84100 Y98.90500 Z89.50000 E1.74550 F2400.00000
G1 X97.07600 Y99.01300 Z89.50848 E0.20579 F2400.00000
G1 X111.43700 Y99.26200 Z89.52803 E0.47398 F2400.00000
G1 X110.51900 Y152.14799 Z89.60000 E1.74550 F2400.00000
G1 X110.40200 Y152.14600 Z89.60000 E0.00377 F2400.00000
; Layers: 1080
G0 X110.40200 Y152.14600 Z89.60000 F2400.00000
G1 X89.80200 Y151.78799 Z89.62804 E0.67990 F2400.00000
G1 X90.71900 Y98.90200 Z89.70000 E1.74550 F2400.00000
G1 X96.84800 Y99.00900 Z89.70834 E0.20229 F2400.00000
G1 X111.32000 Y99.26000 Z89.72804 E0.47765 F2400.00000
G1 X110.40200 Y152.14600 Z89.80000 E1.74550 F2400.00000
G1 X110.28500 Y152.14400 Z89.80000 E0.00377 F2400.00000
; Layers: 1081
G0 X110.28500 Y152.14400 Z89.80000 F2400.00000
G1 X89.68000 Y151.78600 Z89.82804 E0.68007 F2400.00000
G1 X90.59700 Y98.90000 Z89.90000 E1.74550 F2400.00000
G1 X96.61900 Y99.00500 Z89.90819 E0.19876 F2400.00000
G1 X111.20300 Y99.25800 Z89.92804 E0.48134 F2400.00000
G1 X110.28500 Y152.14400 Z90.00000 E1.74550 F2400.00000
G1 X110.16800 Y152.14200 Z90.00000 E0.00377 F2400.00000
; Layers: 1082
G0 X110.16800 Y152.14200 Z90.00000 F2400.00000
G1 X89.55800 Y151.78400 Z90.02804 E0.68023 F2400.00000
G1 X90.47500 Y98.89800 Z90.10000 E1.74550 F2400.00000
G1 X96.39100 Y99.00100 Z90.10805 E0.19526 F2400.00000
G1 X111.08600 Y99.25600 Z90.12804 E0.48501 F2400.00000
G1 X110.16800 Y152.14200 Z90.20000 E1.74550 F2400.00000
G1 X110.05100 Y152.14000 Z90.20000 E0.00377 F2400.00000
; Layers: 1083
G0 X110.05100 Y152.14000 Z90.20000 F2400.00000
G1 X89.43600 Y151.78200 Z90.22805 E0.68040 F2400.00000
G1 X90.35300 Y98.89600 Z90.30000 E1.74550 F2400.00000
G1 X96.16200 Y98.99700 Z90.30790 E0.19173 F2400.00000
G1 X110.96900 Y99.25400 Z90.32805 E0.48871 F2400.00000
G1 X110.05100 Y152.14000 Z90.40000 E1.74550 F2400.00000
G1 X109.93400 Y152.13800 Z90.40000 E0.00377 F2400.00000
; Layers: 1084
G0 X109.93400 Y152.13800 Z90.40000 F2400.00000
G1 X89.31300 Y151.78000 Z90.42805 E0.68060 F2400.00000
G1 X90.23100 Y98.89400 Z90.50000 E1.74550 F2400.00000
G1 X95.93300 Y98.99300 Z90.50776 E0.18819 F2400.00000
G1 X110.85200 Y99.25200 Z90.52805 E0.49240 F2400.00000
G1 X109.93400 Y152.13800 Z90.60000 E1.74550 F2400.00000
G1 X109.81700 Y152.13600 Z90.60000 E0.00377 F2400.00000
; Layers: 1085
G0 X109.81700 Y152.13600 Z90.60000 F2400.00000
G1 X89.19100 Y151.77800 Z90.62806 E0.68076 F2400.00000
G1 X90.10900 Y98.89200 Z90.70000 E1.74550 F2400.00000
G1 X95.70500 Y98.98900 Z90.70762 E0.18470 F2400.00000
G1 X110.73400 Y99.25000 Z90.72806 E0.49603 F2400.00000
G1 X109.81700 Y152.13600 Z90.80000 E1.74550 F2400.00000
G1 X109.70000 Y152.13400 Z90.80000 E0.00377 F2400.00000
; Layers: 1086
G0 X109.70000 Y152.13400 Z90.80000 F2400.00000
G1 X89.06900 Y151.77600 Z90.82806 E0.68093 F2400.00000
G1 X89.98700 Y98.89000 Z90.90000 E1.74550 F2400.00000
G1 X95.47600 Y98.98500 Z90.90747 E0.18116 F2400.00000
G1 X110.61700 Y99.24800 Z90.92806 E0.49973 F2400.00000
G1 X109.70000 Y152.13400 Z91.00000 E1.74550 F2400.00000
G1 X109.58300 Y152.13200 Z91.00000 E0.00377 F2400.00000
; Layers: 1087
G0 X109.58300 Y152.13200 Z91.00000 F2400.00000
G1 X88.94700 Y151.77400 Z91.02806 E0.68109 F2400.00000
G1 X89.86500 Y98.88800 Z91.10000 E1.74550 F2400.00000
G1 X95.24700 Y98.98100 Z91.10732 E0.17763 F2400.00000
G1 X110.50000 Y99.24600 Z91.12806 E0.50343 F2400.00000
G1 X109.58300 Y152.13200 Z91.20000 E1.74550 F2400.00000
G1 X109.46600 Y152.12900 Z91.20000 E0.00377 F2400.00000
; Layers: 1088
G0 X109.46600 Y152.12900 Z91.20000 F2400.00000
G1 X88.82500 Y151.77100 Z91.22807 E0.68126 F2400.00000
G1 X89.74200 Y98.88500 Z91.30000 E1.74550 F2400.00000
G1 X95.01900 Y98.97700 Z91.30718 E0.17417 F2400.00000
G1 X110.38300 Y99.24400 Z91.32808 E0.50709 F2400.00000
G1 X109.46600 Y152.12900 Z91.40000 E1.74547 F2400.00000
G1 X109.34900 Y152.12700 Z91.40000 E0.00377 F2400.00000
; Layers: 1089
G0 X109.34900 Y152.12700 Z91.40000 F2400.00000
G1 X88.70300 Y151.76900 Z91.42808 E0.68142 F2400.00000
G1 X89.62000 Y98.88300 Z91.50000 E1.74550 F2400.00000
G1 X94.79000 Y98.97300 Z91.50703 E0.17064 F2400.00000
G1 X110.26600 Y99.24100 Z91.52808 E0.51078 F2400.00000
G1 X109.34900 Y152.12700 Z91.60000 E1.74550 F2400.00000
G1 X109.23200 Y152.12500 Z91.60000 E0.00377 F2400.00000
; Layers: 1090
G0 X109.23200 Y152.12500 Z91.60000 F2400.00000
G1 X88.58100 Y151.76700 Z91.62809 E0.68159 F2400.00000
G1 X89.49800 Y98.88100 Z91.70000 E1.74550 F2400.00000
G1 X94.56100 Y98.96900 Z91.70689 E0.16710 F2400.00000
G1 X110.14900 Y99.23900 Z91.72809 E0.51448 F2400.00000
G1 X109.23200 Y152.12500 Z91.80000 E1.74550 F2400.00000
G1 X109.11500 Y152.12300 Z91.80000 E0.00377 F2400.00000
; Layers: 1091
G0 X109.11500 Y152.12300 Z91.80000 F2400.00000
G1 X88.45900 Y151.76500 Z91.82809 E0.68175 F2400.00000
G1 X89.37600 Y98.87900 Z91.90000 E1.74550 F2400.00000
G1 X94.33300 Y98.96500 Z91.90674 E0.16361 F2400.00000
G1 X110.03200 Y99.23700 Z91.92809 E0.51815 F2400.00000
G1 X109.11500 Y152.12300 Z92.00000 E1.74550 F2400.00000
G1 X108.99800 Y152.12100 Z92.00000 E0.00377 F2400.00000
; Layers: 1092
G0 X108.99800 Y152.12100 Z92.00000 F2400.00000
G1 X88.33700 Y151.76300 Z92.02809 E0.68192 F2400.00000
G1 X89.25400 Y98.87700 Z92.10000 E1.74550 F2400.00000
G1 X94.10400 Y98.96100 Z92.10659 E0.16007 F2400.00000
G1 X109.91500 Y99.23500 Z92.12809 E0.52184 F2400.00000
G1 X108.99800 Y152.12100 Z92.20000 E1.74550 F2400.00000
G1 X108.88100 Y152.11900 Z92.20000 E0.00377 F2400.00000
; Layers: 1093
G0 X108.88100 Y152.11900 Z92.20000 F2400.00000
G1 X88.21500 Y151.76100 Z92.22810 E0.68208 F2400.00000
G1 X89.13200 Y98.87500 Z92.30000 E1.74550 F2400.00000
G1 X93.87500 Y98.95700 Z92.30645 E0.15654 F2400.00000
G1 X109.79800 Y99.23300 Z92.32810 E0.52554 F2400.00000
G1 X108.88100 Y152.11900 Z92.40000 E1.74550 F2400.00000
G1 X108.76400 Y152.11700 Z92.40000 E0.00377 F2400.00000
; Layers: 1094
G0 X108.76400 Y152.11700 Z92.40000 F2400.00000
G1 X88.09300 Y151.75900 Z92.42810 E0.68225 F2400.00000
G1 X89.01000 Y98.87300 Z92.50000 E1.74550 F2400.00000
G1 X93.64700 Y98.95300 Z92.50630 E0.15304 F2400.00000
G1 X109.68100 Y99.23100 Z92.52810 E0.52920 F2400.00000
G1 X108.76400 Y152.11700 Z92.60000 E1.74550 F2400.00000
G1 X108.64700 Y152.11501 Z92.60000 E0.00377 F2400.00000
; Layers: 1095
G0 X108.64700 Y152.11501 Z92.60000 F2400.00000
G1 X87.97100 Y151.75700 Z92.62811 E0.68241 F2400.00000
G1 X88.88800 Y98.87100 Z92.70000 E1.74550 F2400.00000
G1 X93.41800 Y98.94900 Z92.70616 E0.14951 F2400.00000
G1 X109.56400 Y99.22900 Z92.72811 E0.53290 F2400.00000
G1 X108.64700 Y152.11501 Z92.80000 E1.74550 F2400.00000
G1 X108.53000 Y152.11301 Z92.80000 E0.00377 F2400.00000
; Layers: 1096
G0 X108.53000 Y152.11301 Z92.80000 F2400.00000
G1 X87.84900 Y151.75500 Z92.82811 E0.68258 F2400.00000
G1 X88.76600 Y98.86900 Z92.90000 E1.74550 F2400.00000
G1 X93.18900 Y98.94500 Z92.90601 E0.14598 F2400.00000
G1 X109.44700 Y99.22700 Z92.92811 E0.53660 F2400.00000
G1 X108.53000 Y152.11301 Z93.00000 E1.74550 F2400.00000
G1 X108.41300 Y152.11099 Z93.00000 E0.00377 F2400.00000
; Layers: 1097
G0 X108.41300 Y152.11099 Z93.00000 F2400.00000
G1 X87.72600 Y151.75200 Z93.02811 E0.68277 F2400.00000
G1 X88.64400 Y98.86600 Z93.10000 E1.74550 F2400.00000
G1 X92.96100 Y98.94100 Z93.10587 E0.14248 F2400.00000
G1 X109.33000 Y99.22500 Z93.12811 E0.54026 F2400.00000
G1 X108.41300 Y152.11099 Z93.20000 E1.74550 F2400.00000
G1 X108.29600 Y152.10899 Z93.20000 E0.00377 F2400.00000
; Layers: 1098
G0 X108.29600 Y152.10899 Z93.20000 F2400.00000
G1 X87.60400 Y151.75000 Z93.22812 E0.68294 F2400.00000
G1 X88.52200 Y98.86400 Z93.30000 E1.74550 F2400.00000
G1 X92.73200 Y98.93700 Z93.30572 E0.13895 F2400.00000
G1 X109.21300 Y99.22300 Z93.32812 E0.54396 F2400.00000
G1 X108.29600 Y152.10899 Z93.40000 E1.74550 F2400.00000
G1 X108.17900 Y152.10699 Z93.40000 E0.00377 F2400.00000
; Layers: 1099
G0 X108.17900 Y152.10699 Z93.40000 F2400.00000
G1 X87.48200 Y151.74800 Z93.42813 E0.68310 F2400.00000
G1 X88.40000 Y98.86200 Z93.50000 E1.74550 F2400.00000
G1 X92.50300 Y98.93300 Z93.50558 E0.13542 F2400.00000
G1 X109.09600 Y99.22100 Z93.52813 E0.54765 F2400.00000
G1 X108.17900 Y152.10699 Z93.60000 E1.74550 F2400.00000
G1 X108.06200 Y152.10500 Z93.60000 E0.00377 F2400.00000
; Layers: 1100
G0 X108.06200 Y152.10500 Z93.60000 F2400.00000
G1 X87.36000 Y151.74600 Z93.62814 E0.68327 F2400.00000
G1 X88.27800 Y98.86000 Z93.70000 E1.74550 F2400.00000
G1 X92.27500 Y98.92900 Z93.70544 E0.13192 F2400.00000
G1 X108.97900 Y99.21900 Z93.72813 E0.55132 F2400.00000
G1 X108.06200 Y152.10500 Z93.80000 E1.74550 F2400.00000
G1 X107.94500 Y152.10300 Z93.80000 E0.00377 F2400.00000
; Layers: 1101
G0 X107.94500 Y152.10300 Z93.80000 F2400.00000
G1 X87.23800 Y151.74400 Z93.82814 E0.68343 F2400.00000
G1 X88.15500 Y98.85800 Z93.90000 E1.74550 F2400.00000
G1 X92.04600 Y98.92500 Z93.90529 E0.12842 F2400.00000
G1 X108.86200 Y99.21700 Z93.92814 E0.55501 F2400.00000
G1 X107.94500 Y152.10300 Z94.00000 E1.74550 F2400.00000
G1 X107.82800 Y152.10100 Z94.00000 E0.00377 F2400.00000
; Layers: 1102
G0 X107.82800 Y152.10100 Z94.00000 F2400.00000
G1 X87.11600 Y151.74200 Z94.02814 E0.68360 F2400.00000
G1 X88.03300 Y98.85600 Z94.10000 E1.74550 F2400.00000
G1 X91.81700 Y98.92100 Z94.10514 E0.12489 F2400.00000
G1 X108.74500 Y99.21500 Z94.12814 E0.55871 F2400.00000
G1 X107.82800 Y152.10100 Z94.20000 E1.74550 F2400.00000
G1 X107.71100 Y152.09900 Z94.20000 E0.00377 F2400.00000
; Layers: 1103
G0 X107.71100 Y152.09900 Z94.20000 F2400.00000
G1 X86.99400 Y151.74001 Z94.22815 E0.68376 F2400.00000
G1 X87.91100 Y98.85400 Z94.30000 E1.74550 F2400.00000
G1 X91.58900 Y98.91800 Z94.30500 E0.12139 F2400.00000
G1 X108.62800 Y99.21300 Z94.32815 E0.56237 F2400.00000
G1 X107.71100 Y152.09900 Z94.40000 E1.74550 F2400.00000
G1 X107.59400 Y152.09700 Z94.40000 E0.00377 F2400.00000
; Layers: 1104
G0 X107.59400 Y152.09700 Z94.40000 F2400.00000
G1 X86.87200 Y151.73801 Z94.42815 E0.68393 F2400.00000
G1 X87.78900 Y98.85200 Z94.50000 E1.74550 F2400.00000
G1 X91.36000 Y98.91400 Z94.50485 E0.11786 F2400.00000
G1 X108.51100 Y99.21100 Z94.52815 E0.56607 F2400.00000
G1 X107.59400 Y152.09700 Z94.60000 E1.74550 F2400.00000
G1 X107.47700 Y152.09500 Z94.60000 E0.00377 F2400.00000
; Layers: 1105
G0 X107.47700 Y152.09500 Z94.60000 F2400.00000
G1 X86.75000 Y151.73500 Z94.62816 E0.68409 F2400.00000
G1 X87.66700 Y98.84900 Z94.70000 E1.74550 F2400.00000
G1 X91.13100 Y98.91000 Z94.70471 E0.11433 F2400.00000
G1 X108.39400 Y99.20900 Z94.72816 E0.56976 F2400.00000
G1 X107.47700 Y152.09500 Z94.80000 E1.74550 F2400.00000
G1 X107.36000 Y152.09300 Z94.80000 E0.00377 F2400.00000
; Layers: 1106
G0 X107.36000 Y152.09300 Z94.80000 F2400.00000
G1 X86.62800 Y151.73300 Z94.82816 E0.68426 F2400.00000
G1 X87.54500 Y98.84700 Z94.90000 E1.74550 F2400.00000
G1 X90.90300 Y98.90600 Z94.90456 E0.11083 F2400.00000
G1 X108.27700 Y99.20700 Z94.92816 E0.57343 F2400.00000
G1 X107.36000 Y152.09300 Z95.00000 E1.74550 F2400.00000
G1 X107.24200 Y152.09100 Z95.00000 E0.00380 F2400.00000
; Layers: 1107
G0 X107.24200 Y152.09100 Z95.00000 F2400.00000
G1 X86.50600 Y151.73100 Z95.02816 E0.68439 F2400.00000
G1 X87.42300 Y98.84500 Z95.10000 E1.74550 F2400.00000
G1 X90.67400 Y98.90200 Z95.10441 E0.10730 F2400.00000
G1 X108.16000 Y99.20500 Z95.12816 E0.57713 F2400.00000
G1 X107.24200 Y152.09100 Z95.20000 E1.74550 F2400.00000
G1 X107.12500 Y152.08900 Z95.20000 E0.00377 F2400.00000
; Layers: 1108
G0 X107.12500 Y152.08900 Z95.20000 F2400.00000
G1 X86.38400 Y151.72900 Z95.22817 E0.68456 F2400.00000
G1 X87.30100 Y98.84300 Z95.30000 E1.74550 F2400.00000
G1 X90.44500 Y98.89800 Z95.30427 E0.10377 F2400.00000
G1 X108.04300 Y99.20300 Z95.32817 E0.58082 F2400.00000
G1 X107.12500 Y152.08900 Z95.40000 E1.74550 F2400.00000
G1 X107.00800 Y152.08701 Z95.40000 E0.00377 F2400.00000
; Layers: 1109
G0 X107.00800 Y152.08701 Z95.40000 F2400.00000
G1 X86.26200 Y151.72701 Z95.42817 E0.68472 F2400.00000
G1 X87.17900 Y98.84100 Z95.50000 E1.74550 F2400.00000
G1 X90.21700 Y98.89400 Z95.50412 E0.10027 F2400.00000
G1 X107.92600 Y99.20100 Z95.52817 E0.58449 F2400.00000
G1 X107.00800 Y152.08701 Z95.60000 E1.74550 F2400.00000
G1 X106.89100 Y152.08501 Z95.60000 E0.00377 F2400.00000
; Layers: 1110
G0 X106.89100 Y152.08501 Z95.60000 F2400.00000
G1 X86.13900 Y151.72501 Z95.62818 E0.68492 F2400.00000
G1 X87.05700 Y98.83900 Z95.70000 E1.74550 F2400.00000
G1 X89.98800 Y98.89000 Z95.70398 E0.09674 F2400.00000
G1 X107.80900 Y99.19900 Z95.72818 E0.58818 F2400.00000
G1 X106.89100 Y152.08501 Z95.80000 E1.74550 F2400.00000
G1 X106.77400 Y152.08299 Z95.80000 E0.00377 F2400.00000
; Layers: 1111
G0 X106.77400 Y152.08299 Z95.80000 F2400.00000
G1 X86.01700 Y151.72301 Z95.82819 E0.68508 F2400.00000
G1 X86.93500 Y98.83700 Z95.90000 E1.74550 F2400.00000
G1 X89.75900 Y98.88600 Z95.90383 E0.09321 F2400.00000
G1 X107.69200 Y99.19700 Z95.92819 E0.59188 F2400.00000
G1 X106.77400 Y152.08299 Z96.00000 E1.74550 F2400.00000
G1 X106.65700 Y152.08099 Z96.00000 E0.00377 F2400.00000
; Layers: 1112
G0 X106.65700 Y152.08099 Z96.00000 F2400.00000
G1 X85.89500 Y151.72099 Z96.02819 E0.68525 F2400.00000
G1 X86.81300 Y98.83500 Z96.10000 E1.74550 F2400.00000
G1 X89.53100 Y98.88200 Z96.10369 E0.08971 F2400.00000
G1 X107.57500 Y99.19500 Z96.12819 E0.59554 F2400.00000
G1 X106.65700 Y152.08099 Z96.20000 E1.74550 F2400.00000
G1 X106.54000 Y152.07899 Z96.20000 E0.00377 F2400.00000
; Layers: 1113
G0 X106.54000 Y152.07899 Z96.20000 F2400.00000
G1 X85.77300 Y151.71899 Z96.22820 E0.68541 F2400.00000
G1 X86.69100 Y98.83300 Z96.30000 E1.74550 F2400.00000
G1 X89.30200 Y98.87800 Z96.30355 E0.08618 F2400.00000
G1 X107.45800 Y99.19300 Z96.32820 E0.59924 F2400.00000
G1 X106.54000 Y152.07899 Z96.40000 E1.74550 F2400.00000
G1 X106.42300 Y152.07700 Z96.40000 E0.00377 F2400.00000
; Layers: 1114
G0 X106.42300 Y152.07700 Z96.40000 F2400.00000
G1 X85.65100 Y151.71600 Z96.42820 E0.68558 F2400.00000
G1 X86.56800 Y98.83000 Z96.50000 E1.74550 F2400.00000
G1 X89.07300 Y98.87400 Z96.50340 E0.08268 F2400.00000
G1 X107.34100 Y99.19100 Z96.52820 E0.60294 F2400.00000
G1 X106.42300 Y152.07700 Z96.60000 E1.74550 F2400.00000
G1 X106.30600 Y152.07500 Z96.60000 E0.00377 F2400.00000
; Layers: 1115
G0 X106.30600 Y152.07500 Z96.60000 F2400.00000
G1 X85.52900 Y151.71400 Z96.62821 E0.68575 F2400.00000
G1 X86.44600 Y98.82800 Z96.70000 E1.74550 F2400.00000
G1 X88.84500 Y98.87000 Z96.70326 E0.07918 F2400.00000
G1 X107.22300 Y99.18900 Z96.72821 E0.60657 F2400.00000
G1 X106.30600 Y152.07500 Z96.80000 E1.74550 F2400.00000
G1 X106.18900 Y152.07300 Z96.80000 E0.00377 F2400.00000
; Layers: 1116
G0 X106.18900 Y152.07300 Z96.80000 F2400.00000
G1 X85.40700 Y151.71201 Z96.82821 E0.68591 F2400.00000
G1 X86.32400 Y98.82600 Z96.90000 E1.74550 F2400.00000
G1 X88.61600 Y98.86600 Z96.90311 E0.07565 F2400.00000
G1 X107.10600 Y99.18700 Z96.92821 E0.61026 F2400.00000
G1 X106.18900 Y152.07300 Z97.00000 E1.74550 F2400.00000
G1 X106.07200 Y152.07100 Z97.00000 E0.00377 F2400.00000
; Layers: 1117
G0 X106.07200 Y152.07100 Z97.00000 F2400.00000
G1 X85.28500 Y151.71001 Z97.02821 E0.68607 F2400.00000
G1 X86.20200 Y98.82400 Z97.10000 E1.74550 F2400.00000
G1 X88.38700 Y98.86200 Z97.10296 E0.07212 F2400.00000
G1 X106.98900 Y99.18500 Z97.12821 E0.61396 F2400.00000
G1 X106.07200 Y152.07100 Z97.20000 E1.74550 F2400.00000
G1 X105.95500 Y152.06900 Z97.20000 E0.00377 F2400.00000
; Layers: 1118
G0 X105.95500 Y152.06900 Z97.20000 F2400.00000
G1 X85.16300 Y151.70799 Z97.22822 E0.68624 F2400.00000
G1 X86.08000 Y98.82200 Z97.30000 E1.74550 F2400.00000
G1 X88.15900 Y98.85800 Z97.30282 E0.06862 F2400.00000
G1 X106.87200 Y99.18300 Z97.32822 E0.61762 F2400.00000
G1 X105.95500 Y152.06900 Z97.40000 E1.74550 F2400.00000
G1 X105.83800 Y152.06700 Z97.40000 E0.00377 F2400.00000
; Layers: 1119
G0 X105.83800 Y152.06700 Z97.40000 F2400.00000
G1 X85.04100 Y151.70599 Z97.42822 E0.68640 F2400.00000
G1 X85.95800 Y98.82000 Z97.50000 E1.74550 F2400.00000
G1 X87.93000 Y98.85400 Z97.50267 E0.06509 F2400.00000
G1 X106.75500 Y99.18100 Z97.52822 E0.62132 F2400.00000
G1 X105.83800 Y152.06700 Z97.60000 E1.74550 F2400.00000
G1 X105.72100 Y152.06500 Z97.60000 E0.00377 F2400.00000
; Layers: 1120
G0 X105.72100 Y152.06500 Z97.60000 F2400.00000
G1 X84.91900 Y151.70399 Z97.62823 E0.68657 F2400.00000
G1 X85.83600 Y98.81800 Z97.70000 E1.74550 F2400.00000
G1 X87.70100 Y98.85000 Z97.70253 E0.06155 F2400.00000
G1 X106.63800 Y99.17900 Z97.72823 E0.62502 F2400.00000
G1 X105.72100 Y152.06500 Z97.80000 E1.74550 F2400.00000
G1 X105.60400 Y152.06300 Z97.80000 E0.00377 F2400.00000
; Layers: 1121
G0 X105.60400 Y152.06300 Z97.80000 F2400.00000
G1 X84.79700 Y151.70200 Z97.82823 E0.68673 F2400.00000
G1 X85.71400 Y98.81600 Z97.90000 E1.74550 F2400.00000
G1 X87.47300 Y98.84600 Z97.90239 E0.05806 F2400.00000
G1 X106.52100 Y99.17700 Z97.92823 E0.62868 F2400.00000
G1 X105.60400 Y152.06300 Z98.00000 E1.74550 F2400.00000
G1 X105.48700 Y152.06000 Z98.00000 E0.00377 F2400.00000
; Layers: 1122
G0 X105.48700 Y152.06000 Z98.00000 F2400.00000
G1 X84.67500 Y151.69901 Z98.02824 E0.68690 F2400.00000
G1 X85.59200 Y98.81400 Z98.10000 E1.74547 F2400.00000
G1 X87.24400 Y98.84200 Z98.10224 E0.05452 F2400.00000
G1 X106.40400 Y99.17400 Z98.12824 E0.63238 F2400.00000
G1 X105.48700 Y152.06000 Z98.20000 E1.74550 F2400.00000
G1 X105.37000 Y152.05800 Z98.20000 E0.00377 F2400.00000
; Layers: 1123
G0 X105.37000 Y152.05800 Z98.20000 F2400.00000
G1 X84.55200 Y151.69701 Z98.22825 E0.68710 F2400.00000
G1 X85.47000 Y98.81100 Z98.30000 E1.74550 F2400.00000
G1 X87.01500 Y98.83800 Z98.30210 E0.05099 F2400.00000
G1 X106.28700 Y99.17200 Z98.32825 E0.63607 F2400.00000
G1 X105.37000 Y152.05800 Z98.40000 E1.74550 F2400.00000
G1 X105.25300 Y152.05600 Z98.40000 E0.00377 F2400.00000
; Layers: 1124
G0 X105.25300 Y152.05600 Z98.40000 F2400.00000
G1 X84.43000 Y151.69501 Z98.42825 E0.68726 F2400.00000
G1 X85.34800 Y98.80900 Z98.50000 E1.74550 F2400.00000
G1 X86.78700 Y98.83400 Z98.50195 E0.04749 F2400.00000
G1 X106.17000 Y99.17000 Z98.52825 E0.63974 F2400.00000
G1 X105.25300 Y152.05600 Z98.60000 E1.74550 F2400.00000
G1 X105.13600 Y152.05400 Z98.60000 E0.00377 F2400.00000
; Layers: 1125
G0 X105.13600 Y152.05400 Z98.60000 F2400.00000
G1 X84.30800 Y151.69299 Z98.62826 E0.68743 F2400.00000
G1 X85.22600 Y98.80700 Z98.70000 E1.74550 F2400.00000
G1 X86.55800 Y98.83000 Z98.70181 E0.04396 F2400.00000
G1 X106.05300 Y99.16800 Z98.72826 E0.64343 F2400.00000
G1 X105.13600 Y152.05400 Z98.80000 E1.74550 F2400.00000
G1 X105.01900 Y152.05200 Z98.80000 E0.00377 F2400.00000
; Layers: 1126
G0 X105.01900 Y152.05200 Z98.80000 F2400.00000
G1 X84.18600 Y151.69099 Z98.82826 E0.68759 F2400.00000
G1 X85.10400 Y98.80500 Z98.90000 E1.74550 F2400.00000
G1 X86.32900 Y98.82600 Z98.90166 E0.04043 F2400.00000
G1 X105.93600 Y99.16600 Z98.92826 E0.64713 F2400.00000
G1 X105.01900 Y152.05200 Z99.00000 E1.74550 F2400.00000
G1 X104.90200 Y152.05000 Z99.00000 E0.00377 F2400.00000
; Layers: 1127
G0 X104.90200 Y152.05000 Z99.00000 F2400.00000
G1 X84.06400 Y151.68900 Z99.02826 E0.68776 F2400.00000
G1 X84.98100 Y98.80300 Z99.10000 E1.74550 F2400.00000
G1 X86.10100 Y98.82200 Z99.10152 E0.03697 F2400.00000
G1 X105.81900 Y99.16400 Z99.12826 E0.65079 F2400.00000
G1 X104.90200 Y152.05000 Z99.20000 E1.74550 F2400.00000
G1 X104.78500 Y152.04800 Z99.20000 E0.00377 F2400.00000
; Layers: 1128
G0 X104.78500 Y152.04800 Z99.20000 F2400.00000
G1 X83.94200 Y151.68700 Z99.22827 E0.68792 F2400.00000
G1 X84.85900 Y98.80100 Z99.30000 E1.74550 F2400.00000
G1 X85.87200 Y98.81800 Z99.30138 E0.03343 F2400.00000
G1 X105.70200 Y99.16200 Z99.32827 E0.65449 F2400.00000
G1 X104.78500 Y152.04800 Z99.40000 E1.74550 F2400.00000
G1 X104.66800 Y152.04601 Z99.40000 E0.00377 F2400.00000
; Layers: 1129
G0 X104.66800 Y152.04601 Z99.40000 F2400.00000
G1 X83.82000 Y151.68500 Z99.42827 E0.68809 F2400.00000
G1 X84.73700 Y98.79900 Z99.50000 E1.74550 F2400.00000
G1 X85.64300 Y98.81400 Z99.50123 E0.02990 F2400.00000
G1 X105.58500 Y99.16000 Z99.52827 E0.65819 F2400.00000
G1 X104.66800 Y152.04601 Z99.60000 E1.74550 F2400.00000
G1 X104.55100 Y152.04401 Z99.60000 E0.00377 F2400.00000
; Layers: 1130
G0 X104.55100 Y152.04401 Z99.60000 F2400.00000
G1 X83.69800 Y151.68300 Z99.62828 E0.68825 F2400.00000
G1 X84.61500 Y98.79700 Z99.70000 E1.74550 F2400.00000
G1 X85.41500 Y98.81000 Z99.70109 E0.02640 F2400.00000
G1 X105.46800 Y99.15800 Z99.72828 E0.66185 F2400.00000
G1 X104.55100 Y152.04401 Z99.80000 E1.74550 F2400.00000
G1 X104.43400 Y152.04201 Z99.80000 E0.00377 F2400.00000
; Layers: 1131
G0 X104.43400 Y152.04201 Z99.80000 F2400.00000
G1 X83.57600 Y151.67999 Z99.82828 E0.68842 F2400.00000
G1 X84.49300 Y98.79400 Z99.90000 E1.74550 F2400.00000
G1 X85.18600 Y98.80600 Z99.90094 E0.02287 F2400.00000
G1 X105.35100 Y99.15600 Z99.92828 E0.66555 F2400.00000
G1 X104.43400 Y152.04201 Z100.00000 E1.74550 F2400.00000
G1 X104.31700 Y152.03999 Z100.00000 E0.00377 F2400.00000
; Layers: 1132
G0 X104.31700 Y152.03999 Z100.00000 F2400.00000
G1 X83.45400 Y151.67799 Z100.02829 E0.68858 F2400.00000
G1 X84.37100 Y98.79200 Z100.10000 E1.74550 F2400.00000
G1 X84.95700 Y98.80300 Z100.10079 E0.01934 F2400.00000
G1 X105.23400 Y99.15400 Z100.12829 E0.66924 F2400.00000
G1 X104.31700 Y152.03999 Z100.20000 E1.74550 F2400.00000
G1 X104.20000 Y152.03799 Z100.20000 E0.00377 F2400.00000
; Layers: 1133
G0 X104.20000 Y152.03799 Z100.20000 F2400.00000
G1 X83.33200 Y151.67599 Z100.22830 E0.68875 F2400.00000
G1 X84.24900 Y98.79000 Z100.30000 E1.74550 F2400.00000
G1 X84.72900 Y98.79900 Z100.30065 E0.01584 F2400.00000
G1 X105.11700 Y99.15200 Z100.32830 E0.67291 F2400.00000
G1 X104.20000 Y152.03799 Z100.40000 E1.74550 F2400.00000
G1 X104.08300 Y152.03600 Z100.40000 E0.00377 F2400.00000
; Layers: 1134
G0 X104.08300 Y152.03600 Z100.40000 F2400.00000
G1 X83.21000 Y151.67400 Z100.42830 E0.68891 F2400.00000
G1 X84.12700 Y98.78800 Z100.50000 E1.74550 F2400.00000
G1 X84.50000 Y98.79500 Z100.50050 E0.01231 F2400.00000
G1 X105.00000 Y99.15000 Z100.52830 E0.67660 F2400.00000
G1 X104.08300 Y152.03600 Z100.60000 E1.74550 F2400.00000
G1 X103.96600 Y152.03400 Z100.60000 E0.00377 F2400.00000
; Layers: 1135
G0 X103.96600 Y152.03400 Z100.60000 F2400.00000
G1 X83.08800 Y151.67200 Z100.62831 E0.68908 F2400.00000
G1 X84.00500 Y98.78600 Z100.70000 E1.74550 F2400.00000
G1 X84.27100 Y98.79100 Z100.70036 E0.00878 F2400.00000
G1 X104.88300 Y99.14800 Z100.72831 E0.68030 F2400.00000
G1 X103.96600 Y152.03400 Z100.80000 E1.74550 F2400.00000
G1 X103.84800 Y152.03200 Z100.80000 E0.00380 F2400.00000
; Layers: 1136
G0 X103.84800 Y152.03200 Z100.80000 F2400.00000
G1 X82.96500 Y151.67000 Z100.82831 E0.68924 F2400.00000
G1 X83.88300 Y98.78400 Z100.90000 E1.74550 F2400.00000
G1 X84.04300 Y98.78700 Z100.90022 E0.00528 F2400.00000
G1 X104.76600 Y99.14600 Z100.92831 E0.68396 F2400.00000
G1 X103.84800 Y152.03200 Z101.00000 E1.74550 F2400.00000
G1 X103.73100 Y152.03000 Z101.00000 E0.00377 F2400.00000
; Layers: 1137
G0 X103.73100 Y152.03000 Z101.00000 F2400.00000
G1 X82.84300 Y151.66800 Z101.02831 E0.68941 F2400.00000
G1 X83.76100 Y98.78200 Z101.10000 E1.74550 F2400.00000
G1 X83.81400 Y98.78300 Z101.10007 E0.00175 F2400.00000
G1 X104.64900 Y99.14400 Z101.12831 E0.68766 F2400.00000
G1 X103.73100 Y152.03000 Z101.20000 E1.74550 F2400.00000
G1 X103.61400 Y152.02800 Z101.20000 E0.00377 F2400.00000
; Layers: 1138
G0 X103.61400 Y152.02800 Z101.20000 F2400.00000
G1 X82.72100 Y151.66600 Z101.22832 E0.68957 F2400.00000
G1 X83.63900 Y98.78000 Z101.30000 E1.74550 F2400.00000
G1 X104.53200 Y99.14200 Z101.32832 E0.68957 F2400.00000
G1 X103.61400 Y152.02800 Z101.40000 E1.74550 F2400.00000
G1 X103.49700 Y152.02600 Z101.40000 E0.00377 F2400.00000
; Layers: 1139
G0 X103.49700 Y152.02600 Z101.40000 F2400.00000
G1 X82.59900 Y151.66299 Z101.42832 E0.68974 F2400.00000
G1 X83.51600 Y98.77800 Z101.50000 E1.74547 F2400.00000
G1 X104.41500 Y99.14000 Z101.52832 E0.68977 F2400.00000
G1 X103.49700 Y152.02600 Z101.60000 E1.74550 F2400.00000
; --- Helical -> LbL Transition Wedge (extrude 1 -> 0) ---
G1 X82.59900 Y151.66299 Z101.60000 E0.59206 F2400.00000
G1 X83.51600 Y98.77800 Z101.60000 E0.87275 F2400.00000
G1 X104.41500 Y99.14000 Z101.60000 E0.24720 F2400.00000
G0 X103.49700 Y152.02600 Z101.60000 F2400.00000
G1 X100.78797 Y151.97894 Z101.40367 E-0.76000 F2400.00000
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
