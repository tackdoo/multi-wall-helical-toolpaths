; Pipeline: multi-wall with helical, sensitivity of filament consumption
; Source input: X(GenBambu).gcode
; LayerHeight: 0.200000
; Wall count: 2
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
G1 X108.13100 Y152.10600 Z0.71754 E1.02585 F2400.00000
G1 X85.15700 Y151.70799 Z0.72516 E0.47453 F2400.00000
G1 X86.07400 Y98.82200 Z0.74270 E1.24546 F2400.00000
G1 X108.60400 Y99.21300 Z0.75018 E0.55836 F2400.00000
G1 X109.04800 Y99.22000 Z0.75033 E0.01101 F2400.00000
G1 X108.66196 Y99.59346 Z0.75050 E0.01334 F2400.00000
G1 X107.75813 Y151.71999 Z0.76779 E1.44339 F2400.00000
G1 X85.54302 Y151.33512 Z0.77516 E0.64215 F2400.00000
G1 X86.44686 Y99.20803 Z0.79245 E1.65553 F2400.00000
G1 X108.59771 Y99.59245 Z0.79980 E0.73036 F2400.00000
G1 X108.66196 Y99.59346 Z0.79982 E0.00212 F2400.00000
G1 X109.04800 Y99.22000 Z0.80000 E0.01772 F2400.00000
G1 X109.16600 Y99.22200 Z0.80000 E0.00380 F2400.00000
; Layers: 10
G0 X109.16600 Y99.22200 Z0.80000 F2400.00000
G1 X108.24800 Y152.10800 Z0.83509 E1.02585 F2400.00000
G1 X85.27600 Y151.71001 Z0.85033 E0.47449 F2400.00000
G1 X86.19400 Y98.82400 Z0.88541 E1.24546 F2400.00000
G1 X108.53500 Y99.21100 Z0.90023 E0.55345 F2400.00000
G1 X109.16600 Y99.22200 Z0.90065 E0.01565 F2400.00000
G1 X108.77997 Y99.59483 Z0.90101 E0.01333 F2400.00000
G1 X107.87514 Y151.72198 Z0.93559 E1.44341 F2400.00000
G1 X85.66203 Y151.33714 Z0.95033 E0.64210 F2400.00000
G1 X86.56686 Y99.21001 Z0.98491 E1.65554 F2400.00000
G1 X108.52841 Y99.59044 Z0.99948 E0.72389 F2400.00000
G1 X108.77997 Y99.59483 Z0.99964 E0.00830 F2400.00000
G1 X109.16600 Y99.22200 Z1.00000 E0.01771 F2400.00000
G1 X109.28300 Y99.22400 Z1.00000 E0.00377 F2400.00000
; Layers: 11
G0 X109.28300 Y99.22400 Z1.00000 F2400.00000
G1 X108.36600 Y152.11000 Z1.03509 E1.74550 F2400.00000
G1 X85.39600 Y151.71201 Z1.05033 E0.75812 F2400.00000
G1 X86.31300 Y98.82600 Z1.08541 E1.74550 F2400.00000
G1 X108.46600 Y99.21000 Z1.10011 E0.73116 F2400.00000
G1 X109.28300 Y99.22400 Z1.10065 E0.02696 F2400.00000
G1 X108.89697 Y99.59694 Z1.10101 E0.01771 F2400.00000
G1 X107.99313 Y151.72398 Z1.13559 E1.72045 F2400.00000
G1 X85.78203 Y151.33914 Z1.15033 E0.73308 F2400.00000
G1 X86.68587 Y99.21202 Z1.18491 E1.72045 F2400.00000
G1 X108.45946 Y99.58944 Z1.19935 E0.71864 F2400.00000
G1 X108.89697 Y99.59694 Z1.19964 E0.01444 F2400.00000
G1 X109.28300 Y99.22400 Z1.20000 E0.01771 F2400.00000
G1 X109.40000 Y99.22600 Z1.20000 E0.00377 F2400.00000
; Layers: 12
G0 X109.40000 Y99.22600 Z1.20000 F2400.00000
G1 X108.48300 Y152.11200 Z1.23509 E1.74550 F2400.00000
G1 X85.51600 Y151.71400 Z1.25033 E0.75803 F2400.00000
G1 X86.43300 Y98.82800 Z1.28541 E1.74550 F2400.00000
G1 X108.39600 Y99.20900 Z1.29998 E0.72489 F2400.00000
G1 X109.40000 Y99.22600 Z1.30065 E0.03314 F2400.00000
G1 X109.01398 Y99.59902 Z1.30101 E0.01771 F2400.00000
G1 X108.11014 Y151.72598 Z1.33559 E1.72045 F2400.00000
G1 X85.90202 Y151.34114 Z1.35033 E0.73298 F2400.00000
G1 X86.80586 Y99.21403 Z1.38491 E1.72045 F2400.00000
G1 X108.38950 Y99.58844 Z1.39923 E0.71237 F2400.00000
G1 X109.01398 Y99.59902 Z1.39964 E0.02061 F2400.00000
G1 X109.40000 Y99.22600 Z1.40000 E0.01771 F2400.00000
G1 X109.51800 Y99.22800 Z1.40000 E0.00380 F2400.00000
; Layers: 13
G0 X109.51800 Y99.22800 Z1.40000 F2400.00000
G1 X108.60100 Y152.11400 Z1.43509 E1.74550 F2400.00000
G1 X85.63600 Y151.71600 Z1.45033 E0.75796 F2400.00000
G1 X86.55300 Y98.83000 Z1.48541 E1.74550 F2400.00000
G1 X108.32700 Y99.20800 Z1.49986 E0.71865 F2400.00000
G1 X109.51800 Y99.22800 Z1.50065 E0.03931 F2400.00000
G1 X109.13197 Y99.60107 Z1.50101 E0.01772 F2400.00000
G1 X108.22813 Y151.72798 Z1.53559 E1.72045 F2400.00000
G1 X86.02202 Y151.34314 Z1.55033 E0.73291 F2400.00000
G1 X86.92587 Y99.21603 Z1.58491 E1.72045 F2400.00000
G1 X108.32052 Y99.58744 Z1.59911 E0.70613 F2400.00000
G1 X109.13197 Y99.60107 Z1.59964 E0.02678 F2400.00000
G1 X109.51800 Y99.22800 Z1.60000 E0.01772 F2400.00000
G1 X109.63500 Y99.23100 Z1.60000 E0.00377 F2400.00000
; Layers: 14
G0 X109.63500 Y99.23100 Z1.60000 F2400.00000
G1 X108.71800 Y152.11700 Z1.63509 E1.74550 F2400.00000
G1 X85.75500 Y151.71800 Z1.65033 E0.75789 F2400.00000
G1 X86.67300 Y98.83200 Z1.68542 E1.74550 F2400.00000
G1 X108.25700 Y99.20700 Z1.69974 E0.71238 F2400.00000
G1 X109.63500 Y99.23100 Z1.70065 E0.04548 F2400.00000
G1 X109.24898 Y99.60384 Z1.70101 E0.01771 F2400.00000
G1 X108.34514 Y151.73097 Z1.73559 E1.72045 F2400.00000
G1 X86.14103 Y151.34515 Z1.75033 E0.73285 F2400.00000
G1 X87.04585 Y99.21804 Z1.78491 E1.72045 F2400.00000
G1 X108.25040 Y99.58644 Z1.79898 E0.69986 F2400.00000
G1 X109.24898 Y99.60384 Z1.79964 E0.03296 F2400.00000
G1 X109.63500 Y99.23100 Z1.80000 E0.01771 F2400.00000
G1 X109.75300 Y99.23300 Z1.80000 E0.00380 F2400.00000
; Layers: 15
G0 X109.75300 Y99.23300 Z1.80000 F2400.00000
G1 X108.83500 Y152.11900 Z1.83509 E1.74550 F2400.00000
G1 X85.87500 Y151.72000 Z1.85033 E0.75779 F2400.00000
G1 X86.79200 Y98.83400 Z1.88542 E1.74550 F2400.00000
G1 X108.18800 Y99.20500 Z1.89961 E0.70617 F2400.00000
G1 X109.75300 Y99.23300 Z1.90065 E0.05165 F2400.00000
G1 X109.36697 Y99.60566 Z1.90101 E0.01771 F2400.00000
G1 X108.46214 Y151.73297 Z1.93559 E1.72046 F2400.00000
G1 X86.26102 Y151.34715 Z1.95033 E0.73275 F2400.00000
G1 X87.16486 Y99.22002 Z1.98491 E1.72045 F2400.00000
G1 X108.18132 Y99.58444 Z1.99886 E0.69365 F2400.00000
G1 X109.36697 Y99.60566 Z1.99964 E0.03913 F2400.00000
G1 X109.75300 Y99.23300 Z2.00000 E0.01771 F2400.00000
G1 X109.87000 Y99.23500 Z2.00000 E0.00377 F2400.00000
; Layers: 16
G0 X109.87000 Y99.23500 Z2.00000 F2400.00000
G1 X108.95300 Y152.12100 Z2.03509 E1.74550 F2400.00000
G1 X85.99500 Y151.72200 Z2.05033 E0.75773 F2400.00000
G1 X86.91200 Y98.83600 Z2.08542 E1.74550 F2400.00000
G1 X108.11800 Y99.20400 Z2.09949 E0.69990 F2400.00000
G1 X109.87000 Y99.23500 Z2.10065 E0.05783 F2400.00000
G1 X109.48398 Y99.60773 Z2.10101 E0.01771 F2400.00000
G1 X108.58014 Y151.73496 Z2.13560 E1.72046 F2400.00000
G1 X86.38102 Y151.34915 Z2.15033 E0.73268 F2400.00000
G1 X87.28487 Y99.22203 Z2.18491 E1.72045 F2400.00000
G1 X108.11135 Y99.58344 Z2.19873 E0.68738 F2400.00000
G1 X109.48398 Y99.60773 Z2.19964 E0.04530 F2400.00000
G1 X109.87000 Y99.23500 Z2.20000 E0.01771 F2400.00000
G1 X109.98700 Y99.23700 Z2.20000 E0.00377 F2400.00000
; Layers: 17
G0 X109.98700 Y99.23700 Z2.20000 F2400.00000
G1 X109.07000 Y152.12300 Z2.23509 E1.74550 F2400.00000
G1 X86.11500 Y151.72400 Z2.25033 E0.75763 F2400.00000
G1 X87.03200 Y98.83800 Z2.28542 E1.74550 F2400.00000
G1 X108.04900 Y99.20300 Z2.29937 E0.69367 F2400.00000
G1 X109.98700 Y99.23700 Z2.30065 E0.06396 F2400.00000
G1 X109.60098 Y99.60979 Z2.30101 E0.01771 F2400.00000
G1 X108.69714 Y151.73696 Z2.33560 E1.72046 F2400.00000
G1 X86.50102 Y151.35115 Z2.35033 E0.73258 F2400.00000
G1 X87.40486 Y99.22403 Z2.38492 E1.72045 F2400.00000
G1 X108.04238 Y99.58245 Z2.39861 E0.68114 F2400.00000
G1 X109.60098 Y99.60979 Z2.39964 E0.05144 F2400.00000
G1 X109.98700 Y99.23700 Z2.40000 E0.01771 F2400.00000
G1 X110.10500 Y99.23900 Z2.40000 E0.00380 F2400.00000
; Layers: 18
G0 X110.10500 Y99.23900 Z2.40000 F2400.00000
G1 X109.18700 Y152.12500 Z2.43509 E1.74550 F2400.00000
G1 X86.23400 Y151.72701 Z2.45033 E0.75756 F2400.00000
G1 X87.15200 Y98.84100 Z2.48542 E1.74550 F2400.00000
G1 X107.98000 Y99.20200 Z2.49924 E0.68743 F2400.00000
G1 X110.10500 Y99.23900 Z2.50065 E0.07014 F2400.00000
G1 X109.71897 Y99.61184 Z2.50101 E0.01771 F2400.00000
G1 X108.81414 Y151.73898 Z2.53560 E1.72046 F2400.00000
G1 X86.62003 Y151.35414 Z2.55033 E0.73252 F2400.00000
G1 X87.52486 Y99.22702 Z2.58492 E1.72045 F2400.00000
G1 X107.97341 Y99.58145 Z2.59849 E0.67490 F2400.00000
G1 X109.71897 Y99.61184 Z2.59964 E0.05761 F2400.00000
G1 X110.10500 Y99.23900 Z2.60000 E0.01771 F2400.00000
G1 X110.22200 Y99.24100 Z2.60000 E0.00377 F2400.00000
; Layers: 19
G0 X110.22200 Y99.24100 Z2.60000 F2400.00000
G1 X109.30500 Y152.12700 Z2.63510 E1.74550 F2400.00000
G1 X86.35400 Y151.72900 Z2.65033 E0.75750 F2400.00000
G1 X87.27100 Y98.84300 Z2.68542 E1.74550 F2400.00000
G1 X107.91000 Y99.20100 Z2.69912 E0.68119 F2400.00000
G1 X110.22200 Y99.24100 Z2.70065 E0.07631 F2400.00000
G1 X109.83598 Y99.61388 Z2.70101 E0.01771 F2400.00000
G1 X108.93214 Y151.74098 Z2.73560 E1.72045 F2400.00000
G1 X86.74002 Y151.35614 Z2.75033 E0.73245 F2400.00000
G1 X87.64387 Y99.22903 Z2.78492 E1.72045 F2400.00000
G1 X107.90343 Y99.58044 Z2.79836 E0.66867 F2400.00000
G1 X109.83598 Y99.61388 Z2.79964 E0.06378 F2400.00000
G1 X110.22200 Y99.24100 Z2.80000 E0.01771 F2400.00000
G1 X110.33900 Y99.24300 Z2.80000 E0.00377 F2400.00000
; Layers: 20
G0 X110.33900 Y99.24300 Z2.80000 F2400.00000
G1 X109.42200 Y152.12900 Z2.83510 E1.74550 F2400.00000
G1 X86.47400 Y151.73100 Z2.85033 E0.75740 F2400.00000
G1 X87.39100 Y98.84500 Z2.88542 E1.74550 F2400.00000
G1 X107.84100 Y99.19900 Z2.89899 E0.67495 F2400.00000
G1 X110.33900 Y99.24300 Z2.90065 E0.08245 F2400.00000
G1 X109.95298 Y99.61576 Z2.90101 E0.01771 F2400.00000
G1 X109.04913 Y151.74297 Z2.93560 E1.72046 F2400.00000
G1 X86.86002 Y151.35814 Z2.95033 E0.73235 F2400.00000
G1 X87.76386 Y99.23101 Z2.98492 E1.72045 F2400.00000
G1 X107.83438 Y99.57844 Z2.99824 E0.66243 F2400.00000
G1 X109.95298 Y99.61576 Z2.99964 E0.06992 F2400.00000
G1 X110.33900 Y99.24300 Z3.00000 E0.01771 F2400.00000
G1 X110.45700 Y99.24500 Z3.00000 E0.00380 F2400.00000
; Layers: 21
G0 X110.45700 Y99.24500 Z3.00000 F2400.00000
G1 X109.53900 Y152.13100 Z3.03510 E1.74550 F2400.00000
G1 X86.59400 Y151.73300 Z3.05033 E0.75730 F2400.00000
G1 X87.51100 Y98.84700 Z3.08542 E1.74550 F2400.00000
G1 X107.77100 Y99.19800 Z3.09887 E0.66868 F2400.00000
G1 X110.45700 Y99.24500 Z3.10065 E0.08865 F2400.00000
G1 X110.07097 Y99.61781 Z3.10101 E0.01771 F2400.00000
G1 X109.16614 Y151.74497 Z3.13560 E1.72046 F2400.00000
G1 X86.98002 Y151.36014 Z3.15033 E0.73225 F2400.00000
G1 X87.88387 Y99.23302 Z3.18492 E1.72045 F2400.00000
G1 X107.76440 Y99.57744 Z3.19811 E0.65616 F2400.00000
G1 X110.07097 Y99.61781 Z3.19964 E0.07613 F2400.00000
G1 X110.45700 Y99.24500 Z3.20000 E0.01771 F2400.00000
G1 X110.57400 Y99.24700 Z3.20000 E0.00377 F2400.00000
; Layers: 22
G0 X110.57400 Y99.24700 Z3.20000 F2400.00000
G1 X109.65700 Y152.13300 Z3.23510 E1.74550 F2400.00000
G1 X86.71300 Y151.73500 Z3.25033 E0.75727 F2400.00000
G1 X87.63100 Y98.84900 Z3.28542 E1.74550 F2400.00000
G1 X107.70200 Y99.19700 Z3.29875 E0.66244 F2400.00000
G1 X110.57400 Y99.24700 Z3.30065 E0.09479 F2400.00000
G1 X110.18798 Y99.61984 Z3.30101 E0.01771 F2400.00000
G1 X109.28413 Y151.74697 Z3.33560 E1.72045 F2400.00000
G1 X87.09903 Y151.36214 Z3.35033 E0.73222 F2400.00000
G1 X88.00385 Y99.23502 Z3.38492 E1.72045 F2400.00000
G1 X107.69541 Y99.57644 Z3.39799 E0.64992 F2400.00000
G1 X110.18798 Y99.61984 Z3.39964 E0.08227 F2400.00000
G1 X110.57400 Y99.24700 Z3.40000 E0.01771 F2400.00000
G1 X110.69100 Y99.24900 Z3.40000 E0.00377 F2400.00000
; Layers: 23
G0 X110.69100 Y99.24900 Z3.40000 F2400.00000
G1 X109.77400 Y152.13499 Z3.43510 E1.74550 F2400.00000
G1 X86.83300 Y151.73700 Z3.45033 E0.75717 F2400.00000
G1 X87.75000 Y98.85100 Z3.48543 E1.74550 F2400.00000
G1 X107.63200 Y99.19600 Z3.49862 E0.65621 F2400.00000
G1 X110.69100 Y99.24900 Z3.50065 E0.10096 F2400.00000
G1 X110.30498 Y99.62187 Z3.50101 E0.01771 F2400.00000
G1 X109.40114 Y151.74897 Z3.53560 E1.72045 F2400.00000
G1 X87.21902 Y151.36414 Z3.55033 E0.73212 F2400.00000
G1 X88.12286 Y99.23703 Z3.58492 E1.72045 F2400.00000
G1 X107.62542 Y99.57544 Z3.59787 E0.64368 F2400.00000
G1 X110.30498 Y99.62187 Z3.59964 E0.08844 F2400.00000
G1 X110.69100 Y99.24900 Z3.60000 E0.01771 F2400.00000
G1 X110.80900 Y99.25100 Z3.60000 E0.00380 F2400.00000
; Layers: 24
G0 X110.80900 Y99.25100 Z3.60000 F2400.00000
G1 X109.89200 Y152.13699 Z3.63510 E1.74550 F2400.00000
G1 X86.95300 Y151.73900 Z3.65033 E0.75710 F2400.00000
G1 X87.87000 Y98.85300 Z3.68543 E1.74550 F2400.00000
G1 X107.56300 Y99.19500 Z3.69850 E0.64997 F2400.00000
G1 X110.80900 Y99.25100 Z3.70065 E0.10713 F2400.00000
G1 X110.42298 Y99.62390 Z3.70101 E0.01771 F2400.00000
G1 X109.51913 Y151.75097 Z3.73560 E1.72045 F2400.00000
G1 X87.33903 Y151.36614 Z3.75033 E0.73205 F2400.00000
G1 X88.24287 Y99.23903 Z3.78492 E1.72045 F2400.00000
G1 X107.55644 Y99.57444 Z3.79774 E0.63744 F2400.00000
G1 X110.42298 Y99.62390 Z3.79964 E0.09461 F2400.00000
G1 X110.80900 Y99.25100 Z3.80000 E0.01771 F2400.00000
G1 X110.92600 Y99.25300 Z3.80000 E0.00377 F2400.00000
; Layers: 25
G0 X110.92600 Y99.25300 Z3.80000 F2400.00000
G1 X110.00900 Y152.13901 Z3.83510 E1.74550 F2400.00000
G1 X87.07300 Y151.74100 Z3.85033 E0.75700 F2400.00000
G1 X87.99000 Y98.85500 Z3.88543 E1.74550 F2400.00000
G1 X107.49400 Y99.19300 Z3.89837 E0.64373 F2400.00000
G1 X110.92600 Y99.25300 Z3.90065 E0.11327 F2400.00000
G1 X110.53998 Y99.62581 Z3.90101 E0.01771 F2400.00000
G1 X109.63614 Y151.75298 Z3.93561 E1.72046 F2400.00000
G1 X87.45902 Y151.36814 Z3.95033 E0.73196 F2400.00000
G1 X88.36286 Y99.24102 Z3.98492 E1.72045 F2400.00000
G1 X107.48740 Y99.57244 Z3.99762 E0.63120 F2400.00000
G1 X110.53998 Y99.62581 Z3.99964 E0.10075 F2400.00000
G1 X110.92600 Y99.25300 Z4.00000 E0.01771 F2400.00000
G1 X111.04400 Y99.25500 Z4.00000 E0.00380 F2400.00000
; Layers: 26
G0 X111.04400 Y99.25500 Z4.00000 F2400.00000
G1 X110.12600 Y152.14101 Z4.03510 E1.74550 F2400.00000
G1 X87.19200 Y151.74300 Z4.05033 E0.75694 F2400.00000
G1 X88.11000 Y98.85700 Z4.08543 E1.74550 F2400.00000
G1 X107.42400 Y99.19200 Z4.09825 E0.63746 F2400.00000
G1 X111.04400 Y99.25500 Z4.10065 E0.11948 F2400.00000
G1 X110.65797 Y99.62784 Z4.10101 E0.01771 F2400.00000
G1 X109.75314 Y151.75498 Z4.13561 E1.72046 F2400.00000
G1 X87.57803 Y151.37014 Z4.15033 E0.73189 F2400.00000
G1 X88.48286 Y99.24303 Z4.18492 E1.72045 F2400.00000
G1 X107.41741 Y99.57144 Z4.19749 E0.62493 F2400.00000
G1 X110.65797 Y99.62784 Z4.19964 E0.10695 F2400.00000
G1 X111.04400 Y99.25500 Z4.20000 E0.01771 F2400.00000
G1 X111.16100 Y99.25700 Z4.20000 E0.00377 F2400.00000
; Layers: 27
G0 X111.16100 Y99.25700 Z4.20000 F2400.00000
G1 X110.24400 Y152.14301 Z4.23510 E1.74550 F2400.00000
G1 X87.31200 Y151.74500 Z4.25033 E0.75687 F2400.00000
G1 X88.22900 Y98.85900 Z4.28543 E1.74550 F2400.00000
G1 X107.35500 Y99.19100 Z4.29813 E0.63125 F2400.00000
G1 X111.16100 Y99.25700 Z4.30065 E0.12562 F2400.00000
G1 X110.77498 Y99.62987 Z4.30101 E0.01771 F2400.00000
G1 X109.87114 Y151.75698 Z4.33561 E1.72045 F2400.00000
G1 X87.69802 Y151.37214 Z4.35033 E0.73182 F2400.00000
G1 X88.60186 Y99.24503 Z4.38493 E1.72045 F2400.00000
G1 X107.34842 Y99.57044 Z4.39737 E0.61873 F2400.00000
G1 X110.77498 Y99.62987 Z4.39964 E0.11309 F2400.00000
G1 X111.16100 Y99.25700 Z4.40000 E0.01771 F2400.00000
G1 X111.27800 Y99.25900 Z4.40000 E0.00377 F2400.00000
; Layers: 28
G0 X111.27800 Y99.25900 Z4.40000 F2400.00000
G1 X110.36100 Y152.14500 Z4.43511 E1.74550 F2400.00000
G1 X87.43200 Y151.74699 Z4.45033 E0.75677 F2400.00000
G1 X88.34900 Y98.86100 Z4.48543 E1.74550 F2400.00000
G1 X107.28500 Y99.19000 Z4.49800 E0.62498 F2400.00000
G1 X111.27800 Y99.25900 Z4.50065 E0.13179 F2400.00000
G1 X110.89198 Y99.63189 Z4.50101 E0.01771 F2400.00000
G1 X109.98814 Y151.75897 Z4.53561 E1.72045 F2400.00000
G1 X87.81802 Y151.37414 Z4.55033 E0.73172 F2400.00000
G1 X88.72186 Y99.24704 Z4.58493 E1.72045 F2400.00000
G1 X107.27843 Y99.56945 Z4.59725 E0.61246 F2400.00000
G1 X110.89198 Y99.63189 Z4.59964 E0.11926 F2400.00000
G1 X111.27800 Y99.25900 Z4.60000 E0.01771 F2400.00000
G1 X111.39600 Y99.26100 Z4.60000 E0.00380 F2400.00000
; Layers: 29
G0 X111.39600 Y99.26100 Z4.60000 F2400.00000
G1 X110.47800 Y152.14700 Z4.63511 E1.74550 F2400.00000
G1 X87.55200 Y151.74899 Z4.65033 E0.75667 F2400.00000
G1 X88.46900 Y98.86300 Z4.68543 E1.74550 F2400.00000
G1 X107.21600 Y99.18900 Z4.69788 E0.61874 F2400.00000
G1 X111.39600 Y99.26100 Z4.70065 E0.13796 F2400.00000
G1 X111.00997 Y99.63391 Z4.70101 E0.01771 F2400.00000
G1 X110.10514 Y151.76097 Z4.73561 E1.72045 F2400.00000
G1 X87.93802 Y151.37614 Z4.75033 E0.73163 F2400.00000
G1 X88.84187 Y99.24904 Z4.78493 E1.72045 F2400.00000
G1 X107.20944 Y99.56845 Z4.79712 E0.60622 F2400.00000
G1 X111.00997 Y99.63391 Z4.79964 E0.12544 F2400.00000
G1 X111.39600 Y99.26100 Z4.80000 E0.01771 F2400.00000
G1 X111.51300 Y99.26300 Z4.80000 E0.00377 F2400.00000
; Layers: 30
G0 X111.51300 Y99.26300 Z4.80000 F2400.00000
G1 X110.59600 Y152.14900 Z4.83511 E1.74550 F2400.00000
G1 X87.67100 Y151.75101 Z4.85033 E0.75664 F2400.00000
G1 X88.58900 Y98.86500 Z4.88543 E1.74550 F2400.00000
G1 X107.14600 Y99.18700 Z4.89775 E0.61247 F2400.00000
G1 X111.51300 Y99.26300 Z4.90065 E0.14413 F2400.00000
G1 X111.12698 Y99.63584 Z4.90101 E0.01771 F2400.00000
G1 X110.22314 Y151.76297 Z4.93561 E1.72045 F2400.00000
G1 X88.05703 Y151.37815 Z4.95033 E0.73159 F2400.00000
G1 X88.96185 Y99.25102 Z4.98493 E1.72045 F2400.00000
G1 X107.13941 Y99.56644 Z4.99700 E0.59995 F2400.00000
G1 X111.12698 Y99.63584 Z4.99964 E0.13161 F2400.00000
G1 X111.51300 Y99.26300 Z5.00000 E0.01771 F2400.00000
G1 X111.63000 Y99.26500 Z5.00000 E0.00377 F2400.00000
; Layers: 31
G0 X111.63000 Y99.26500 Z5.00000 F2400.00000
G1 X110.71300 Y152.15100 Z5.03511 E1.74550 F2400.00000
G1 X87.79100 Y151.75400 Z5.05033 E0.75654 F2400.00000
G1 X88.70800 Y98.86800 Z5.08543 E1.74550 F2400.00000
G1 X107.07700 Y99.18600 Z5.09763 E0.60627 F2400.00000
G1 X111.63000 Y99.26500 Z5.10065 E0.15027 F2400.00000
G1 X111.24398 Y99.63786 Z5.10101 E0.01771 F2400.00000
G1 X110.34013 Y151.76499 Z5.13561 E1.72045 F2400.00000
G1 X88.17702 Y151.38113 Z5.15033 E0.73149 F2400.00000
G1 X89.08086 Y99.25401 Z5.18493 E1.72045 F2400.00000
G1 X107.07043 Y99.56544 Z5.19687 E0.59374 F2400.00000
G1 X111.24398 Y99.63786 Z5.19964 E0.13775 F2400.00000
G1 X111.63000 Y99.26500 Z5.20000 E0.01771 F2400.00000
G1 X111.74800 Y99.26700 Z5.20000 E0.00380 F2400.00000
; Layers: 32
G0 X111.74800 Y99.26700 Z5.20000 F2400.00000
G1 X110.83100 Y152.15300 Z5.23511 E1.74550 F2400.00000
G1 X87.91100 Y151.75600 Z5.25033 E0.75647 F2400.00000
G1 X88.82800 Y98.87000 Z5.28544 E1.74550 F2400.00000
G1 X107.00800 Y99.18500 Z5.29750 E0.60003 F2400.00000
G1 X111.74800 Y99.26700 Z5.30065 E0.15644 F2400.00000
G1 X111.36198 Y99.63988 Z5.30101 E0.01771 F2400.00000
G1 X110.45814 Y151.76698 Z5.33561 E1.72045 F2400.00000
G1 X88.29703 Y151.38313 Z5.35033 E0.73143 F2400.00000
G1 X89.20087 Y99.25602 Z5.38493 E1.72045 F2400.00000
G1 X107.00143 Y99.56444 Z5.39675 E0.58751 F2400.00000
G1 X111.36198 Y99.63988 Z5.39964 E0.14392 F2400.00000
G1 X111.74800 Y99.26700 Z5.40000 E0.01771 F2400.00000
G1 X111.86500 Y99.26900 Z5.40000 E0.00377 F2400.00000
; Layers: 33
G0 X111.86500 Y99.26900 Z5.40000 F2400.00000
G1 X110.94800 Y152.15500 Z5.43511 E1.74550 F2400.00000
G1 X88.03100 Y151.75800 Z5.45033 E0.75637 F2400.00000
G1 X88.94800 Y98.87200 Z5.48544 E1.74550 F2400.00000
G1 X106.93800 Y99.18400 Z5.49738 E0.59376 F2400.00000
G1 X111.86500 Y99.26900 Z5.50065 E0.16262 F2400.00000
G1 X111.47898 Y99.64189 Z5.50101 E0.01771 F2400.00000
G1 X110.57513 Y151.76898 Z5.53561 E1.72045 F2400.00000
G1 X88.41702 Y151.38513 Z5.55033 E0.73133 F2400.00000
G1 X89.32086 Y99.25803 Z5.58493 E1.72045 F2400.00000
G1 X106.93144 Y99.56344 Z5.59662 E0.58124 F2400.00000
G1 X111.47898 Y99.64189 Z5.59964 E0.15009 F2400.00000
G1 X111.86500 Y99.26900 Z5.60000 E0.01771 F2400.00000
G1 X111.98300 Y99.27100 Z5.60000 E0.00380 F2400.00000
; Layers: 34
G0 X111.98300 Y99.27100 Z5.60000 F2400.00000
G1 X111.06500 Y152.15700 Z5.63511 E1.74550 F2400.00000
G1 X88.15000 Y151.75999 Z5.65033 E0.75631 F2400.00000
G1 X89.06800 Y98.87400 Z5.68544 E1.74550 F2400.00000
G1 X106.86900 Y99.18300 Z5.69726 E0.58752 F2400.00000
G1 X111.98300 Y99.27100 Z5.70065 E0.16879 F2400.00000
G1 X111.59697 Y99.64392 Z5.70101 E0.01771 F2400.00000
G1 X110.69215 Y151.77098 Z5.73562 E1.72045 F2400.00000
G1 X88.53603 Y151.38713 Z5.75033 E0.73126 F2400.00000
G1 X89.44086 Y99.26003 Z5.78493 E1.72045 F2400.00000
G1 X106.86245 Y99.56244 Z5.79650 E0.57500 F2400.00000
G1 X111.59697 Y99.64392 Z5.79964 E0.15626 F2400.00000
G1 X111.98300 Y99.27100 Z5.80000 E0.01771 F2400.00000
G1 X112.10000 Y99.27300 Z5.80000 E0.00377 F2400.00000
; Layers: 35
G0 X112.10000 Y99.27300 Z5.80000 F2400.00000
G1 X111.18300 Y152.15900 Z5.83511 E1.74550 F2400.00000
G1 X88.27000 Y151.76199 Z5.85033 E0.75624 F2400.00000
G1 X89.18700 Y98.87600 Z5.88544 E1.74550 F2400.00000
G1 X106.79900 Y99.18100 Z5.89713 E0.58128 F2400.00000
G1 X112.10000 Y99.27300 Z5.90065 E0.17496 F2400.00000
G1 X111.71398 Y99.64586 Z5.90101 E0.01771 F2400.00000
G1 X110.81013 Y151.77298 Z5.93562 E1.72045 F2400.00000
G1 X88.65602 Y151.38912 Z5.95033 E0.73120 F2400.00000
G1 X89.55986 Y99.26201 Z5.98493 E1.72045 F2400.00000
G1 X106.79243 Y99.56044 Z5.99638 E0.56876 F2400.00000
G1 X111.71398 Y99.64586 Z5.99964 E0.16244 F2400.00000
G1 X112.10000 Y99.27300 Z6.00000 E0.01771 F2400.00000
G1 X112.21700 Y99.27500 Z6.00000 E0.00377 F2400.00000
; Layers: 36
G0 X112.21700 Y99.27500 Z6.00000 F2400.00000
G1 X111.30000 Y152.16100 Z6.03511 E1.74550 F2400.00000
G1 X88.39000 Y151.76401 Z6.05033 E0.75614 F2400.00000
G1 X89.30700 Y98.87800 Z6.08544 E1.74550 F2400.00000
G1 X106.73000 Y99.18000 Z6.09701 E0.57505 F2400.00000
G1 X112.21700 Y99.27500 Z6.10065 E0.18110 F2400.00000
G1 X111.83098 Y99.64787 Z6.10101 E0.01771 F2400.00000
G1 X110.92714 Y151.77498 Z6.13562 E1.72045 F2400.00000
G1 X88.77602 Y151.39114 Z6.15033 E0.73110 F2400.00000
G1 X89.67986 Y99.26402 Z6.18494 E1.72045 F2400.00000
G1 X106.72343 Y99.55944 Z6.19625 E0.56252 F2400.00000
G1 X111.83098 Y99.64787 Z6.19964 E0.16857 F2400.00000
G1 X112.21700 Y99.27500 Z6.20000 E0.01771 F2400.00000
G1 X112.33500 Y99.27700 Z6.20000 E0.00380 F2400.00000
; Layers: 37
G0 X112.33500 Y99.27700 Z6.20000 F2400.00000
G1 X111.41700 Y152.16299 Z6.23512 E1.74550 F2400.00000
G1 X88.51000 Y151.76601 Z6.25033 E0.75604 F2400.00000
G1 X89.42700 Y98.88000 Z6.28544 E1.74550 F2400.00000
G1 X106.66000 Y99.17900 Z6.29688 E0.56877 F2400.00000
G1 X112.33500 Y99.27700 Z6.30065 E0.18730 F2400.00000
G1 X111.94897 Y99.64989 Z6.30101 E0.01771 F2400.00000
G1 X111.04414 Y151.77698 Z6.33562 E1.72045 F2400.00000
G1 X88.89602 Y151.39314 Z6.35033 E0.73100 F2400.00000
G1 X89.79987 Y99.26602 Z6.38494 E1.72045 F2400.00000
G1 X106.65344 Y99.55844 Z6.39613 E0.55625 F2400.00000
G1 X111.94897 Y99.64989 Z6.39964 E0.17478 F2400.00000
G1 X112.33500 Y99.27700 Z6.40000 E0.01771 F2400.00000
G1 X112.45200 Y99.27900 Z6.40000 E0.00377 F2400.00000
; Layers: 38
G0 X112.45200 Y99.27900 Z6.40000 F2400.00000
G1 X111.53500 Y152.16499 Z6.43512 E1.74550 F2400.00000
G1 X88.62900 Y151.76801 Z6.45033 E0.75601 F2400.00000
G1 X89.54700 Y98.88200 Z6.48544 E1.74550 F2400.00000
G1 X106.59100 Y99.17800 Z6.49676 E0.56254 F2400.00000
G1 X112.45200 Y99.27900 Z6.50065 E0.19344 F2400.00000
G1 X112.06598 Y99.65190 Z6.50101 E0.01771 F2400.00000
G1 X111.16214 Y151.77897 Z6.53562 E1.72045 F2400.00000
G1 X89.01503 Y151.39514 Z6.55033 E0.73096 F2400.00000
G1 X89.91985 Y99.26804 Z6.58494 E1.72045 F2400.00000
G1 X106.58444 Y99.55744 Z6.59600 E0.55001 F2400.00000
G1 X112.06598 Y99.65190 Z6.59964 E0.18092 F2400.00000
G1 X112.45200 Y99.27900 Z6.60000 E0.01771 F2400.00000
G1 X112.56900 Y99.28100 Z6.60000 E0.00377 F2400.00000
; Layers: 39
G0 X112.56900 Y99.28100 Z6.60000 F2400.00000
G1 X111.65200 Y152.16701 Z6.63512 E1.74550 F2400.00000
G1 X88.74900 Y151.77000 Z6.65033 E0.75591 F2400.00000
G1 X89.66600 Y98.88400 Z6.68544 E1.74550 F2400.00000
G1 X106.52100 Y99.17700 Z6.69664 E0.55630 F2400.00000
G1 X112.56900 Y99.28100 Z6.70065 E0.19961 F2400.00000
G1 X112.18298 Y99.65392 Z6.70101 E0.01771 F2400.00000
G1 X111.27914 Y151.78099 Z6.73562 E1.72045 F2400.00000
G1 X89.13502 Y151.39714 Z6.75033 E0.73087 F2400.00000
G1 X90.03886 Y99.27004 Z6.78494 E1.72045 F2400.00000
G1 X106.51444 Y99.55645 Z6.79588 E0.54378 F2400.00000
G1 X112.18298 Y99.65392 Z6.79964 E0.18709 F2400.00000
G1 X112.56900 Y99.28100 Z6.80000 E0.01771 F2400.00000
G1 X112.68700 Y99.28300 Z6.80000 E0.00380 F2400.00000
; Layers: 40
G0 X112.68700 Y99.28300 Z6.80000 F2400.00000
G1 X111.77000 Y152.16901 Z6.83512 E1.74550 F2400.00000
G1 X88.86900 Y151.77200 Z6.85033 E0.75585 F2400.00000
G1 X89.78600 Y98.88600 Z6.88544 E1.74550 F2400.00000
G1 X106.45200 Y99.17500 Z6.89651 E0.55006 F2400.00000
G1 X112.68700 Y99.28300 Z6.90065 E0.20579 F2400.00000
G1 X112.30097 Y99.65587 Z6.90101 E0.01771 F2400.00000
G1 X111.39713 Y151.78299 Z6.93562 E1.72045 F2400.00000
G1 X89.25503 Y151.39914 Z6.95033 E0.73080 F2400.00000
G1 X90.15887 Y99.27202 Z6.98494 E1.72045 F2400.00000
G1 X106.44543 Y99.55445 Z6.99576 E0.53754 F2400.00000
G1 X112.30097 Y99.65587 Z6.99964 E0.19326 F2400.00000
G1 X112.68700 Y99.28300 Z7.00000 E0.01771 F2400.00000
G1 X112.80400 Y99.28500 Z7.00000 E0.00377 F2400.00000
; Layers: 41
G0 X112.80400 Y99.28500 Z7.00000 F2400.00000
G1 X111.88700 Y152.17101 Z7.03512 E1.74550 F2400.00000
G1 X88.98900 Y151.77400 Z7.05033 E0.75575 F2400.00000
G1 X89.90600 Y98.88800 Z7.08545 E1.74550 F2400.00000
G1 X106.38300 Y99.17400 Z7.09639 E0.54382 F2400.00000
G1 X112.80400 Y99.28500 Z7.10065 E0.21192 F2400.00000
G1 X112.41798 Y99.65789 Z7.10101 E0.01771 F2400.00000
G1 X111.51414 Y151.78498 Z7.13562 E1.72045 F2400.00000
G1 X89.37502 Y151.40114 Z7.15033 E0.73070 F2400.00000
G1 X90.27886 Y99.27403 Z7.18494 E1.72045 F2400.00000
G1 X106.37643 Y99.55345 Z7.19563 E0.53130 F2400.00000
G1 X112.41798 Y99.65789 Z7.19964 E0.19940 F2400.00000
G1 X112.80400 Y99.28500 Z7.20000 E0.01771 F2400.00000
G1 X112.92200 Y99.28800 Z7.20000 E0.00380 F2400.00000
; Layers: 42
G0 X112.92200 Y99.28800 Z7.20000 F2400.00000
G1 X112.00400 Y152.17400 Z7.23512 E1.74550 F2400.00000
G1 X89.10800 Y151.77600 Z7.25033 E0.75568 F2400.00000
G1 X90.02600 Y98.89000 Z7.28545 E1.74550 F2400.00000
G1 X106.31300 Y99.17300 Z7.29626 E0.53755 F2400.00000
G1 X112.92200 Y99.28800 Z7.30065 E0.21813 F2400.00000
G1 X112.53597 Y99.66084 Z7.30101 E0.01771 F2400.00000
G1 X111.63114 Y151.78796 Z7.33562 E1.72045 F2400.00000
G1 X89.49403 Y151.40315 Z7.35033 E0.73064 F2400.00000
G1 X90.39886 Y99.27604 Z7.38494 E1.72045 F2400.00000
G1 X106.30641 Y99.55244 Z7.39551 E0.52503 F2400.00000
G1 X112.53597 Y99.66084 Z7.39964 E0.20561 F2400.00000
G1 X112.92200 Y99.28800 Z7.40000 E0.01771 F2400.00000
G1 X113.03900 Y99.29000 Z7.40000 E0.00377 F2400.00000
; Layers: 43
G0 X113.03900 Y99.29000 Z7.40000 F2400.00000
G1 X112.12200 Y152.17599 Z7.43512 E1.74550 F2400.00000
G1 X89.22800 Y151.77800 Z7.45033 E0.75562 F2400.00000
G1 X90.14500 Y98.89200 Z7.48545 E1.74550 F2400.00000
G1 X106.24400 Y99.17200 Z7.49614 E0.53135 F2400.00000
G1 X113.03900 Y99.29000 Z7.50065 E0.22427 F2400.00000
G1 X112.65298 Y99.66285 Z7.50101 E0.01771 F2400.00000
G1 X111.74914 Y151.78996 Z7.53563 E1.72045 F2400.00000
G1 X89.61402 Y151.40515 Z7.55033 E0.73057 F2400.00000
G1 X90.51786 Y99.27804 Z7.58494 E1.72045 F2400.00000
G1 X106.23741 Y99.55144 Z7.59538 E0.51882 F2400.00000
G1 X112.65298 Y99.66285 Z7.59964 E0.21175 F2400.00000
G1 X113.03900 Y99.29000 Z7.60000 E0.01771 F2400.00000
G1 X113.15600 Y99.29200 Z7.60000 E0.00377 F2400.00000
; Layers: 44
G0 X113.15600 Y99.29200 Z7.60000 F2400.00000
G1 X112.23900 Y152.17799 Z7.63512 E1.74550 F2400.00000
G1 X89.34800 Y151.78101 Z7.65033 E0.75552 F2400.00000
G1 X90.26500 Y98.89500 Z7.68545 E1.74550 F2400.00000
G1 X106.17400 Y99.17000 Z7.69601 E0.52508 F2400.00000
G1 X113.15600 Y99.29200 Z7.70065 E0.23044 F2400.00000
G1 X112.76998 Y99.66481 Z7.70101 E0.01771 F2400.00000
G1 X111.86613 Y151.79197 Z7.73563 E1.72046 F2400.00000
G1 X89.73402 Y151.40814 Z7.75033 E0.73047 F2400.00000
G1 X90.63786 Y99.28100 Z7.78495 E1.72045 F2400.00000
G1 X106.16741 Y99.54944 Z7.79526 E0.51255 F2400.00000
G1 X112.76998 Y99.66481 Z7.79964 E0.21792 F2400.00000
G1 X113.15600 Y99.29200 Z7.80000 E0.01771 F2400.00000
G1 X113.27400 Y99.29400 Z7.80000 E0.00380 F2400.00000
; Layers: 45
G0 X113.27400 Y99.29400 Z7.80000 F2400.00000
G1 X112.35600 Y152.17999 Z7.83512 E1.74550 F2400.00000
G1 X89.46700 Y151.78300 Z7.85033 E0.75545 F2400.00000
G1 X90.38500 Y98.89700 Z7.88545 E1.74550 F2400.00000
G1 X106.10500 Y99.16900 Z7.89589 E0.51884 F2400.00000
G1 X113.27400 Y99.29400 Z7.90065 E0.23661 F2400.00000
G1 X112.88797 Y99.66683 Z7.90101 E0.01771 F2400.00000
G1 X111.98315 Y151.79397 Z7.93563 E1.72046 F2400.00000
G1 X89.85303 Y151.41014 Z7.95033 E0.73040 F2400.00000
G1 X90.75786 Y99.28301 Z7.98495 E1.72045 F2400.00000
G1 X106.09841 Y99.54844 Z7.99513 E0.50631 F2400.00000
G1 X112.88797 Y99.66683 Z7.99964 E0.22409 F2400.00000
G1 X113.27400 Y99.29400 Z8.00000 E0.01771 F2400.00000
G1 X113.39100 Y99.29600 Z8.00000 E0.00377 F2400.00000
; Layers: 46
G0 X113.39100 Y99.29600 Z8.00000 F2400.00000
G1 X112.47400 Y152.18201 Z8.03513 E1.74550 F2400.00000
G1 X89.58700 Y151.78500 Z8.05033 E0.75538 F2400.00000
G1 X90.50500 Y98.89900 Z8.08545 E1.74550 F2400.00000
G1 X106.03500 Y99.16800 Z8.09577 E0.51257 F2400.00000
G1 X113.39100 Y99.29600 Z8.10065 E0.24278 F2400.00000
G1 X113.00498 Y99.66884 Z8.10101 E0.01771 F2400.00000
G1 X112.10114 Y151.79598 Z8.13563 E1.72045 F2400.00000
G1 X89.97303 Y151.41214 Z8.15033 E0.73034 F2400.00000
G1 X90.87785 Y99.28502 Z8.18495 E1.72045 F2400.00000
G1 X106.02842 Y99.54744 Z8.19501 E0.50004 F2400.00000
G1 X113.00498 Y99.66884 Z8.19964 E0.23026 F2400.00000
G1 X113.39100 Y99.29600 Z8.20000 E0.01771 F2400.00000
G1 X113.50800 Y99.29800 Z8.20000 E0.00377 F2400.00000
; Layers: 47
G0 X113.50800 Y99.29800 Z8.20000 F2400.00000
G1 X112.59100 Y152.18401 Z8.23513 E1.74550 F2400.00000
G1 X89.70700 Y151.78700 Z8.25033 E0.75529 F2400.00000
G1 X90.62400 Y98.90100 Z8.28545 E1.74550 F2400.00000
G1 X105.96600 Y99.16700 Z8.29564 E0.50636 F2400.00000
G1 X113.50800 Y99.29800 Z8.30065 E0.24892 F2400.00000
G1 X113.12198 Y99.67085 Z8.30101 E0.01771 F2400.00000
G1 X112.21814 Y151.79798 Z8.33563 E1.72045 F2400.00000
G1 X90.09302 Y151.41414 Z8.35033 E0.73024 F2400.00000
G1 X90.99686 Y99.28702 Z8.38495 E1.72045 F2400.00000
G1 X105.95942 Y99.54644 Z8.39489 E0.49384 F2400.00000
G1 X113.12198 Y99.67085 Z8.39964 E0.23640 F2400.00000
G1 X113.50800 Y99.29800 Z8.40000 E0.01771 F2400.00000
G1 X113.62600 Y99.30000 Z8.40000 E0.00380 F2400.00000
; Layers: 48
G0 X113.62600 Y99.30000 Z8.40000 F2400.00000
G1 X112.70800 Y152.18600 Z8.43513 E1.74550 F2400.00000
G1 X89.82700 Y151.78900 Z8.45033 E0.75519 F2400.00000
G1 X90.74400 Y98.90300 Z8.48545 E1.74550 F2400.00000
G1 X105.89700 Y99.16600 Z8.49552 E0.50012 F2400.00000
G1 X113.62600 Y99.30000 Z8.50065 E0.25510 F2400.00000
G1 X113.23997 Y99.67287 Z8.50101 E0.01771 F2400.00000
G1 X112.33514 Y151.79998 Z8.53563 E1.72045 F2400.00000
G1 X90.21303 Y151.41614 Z8.55033 E0.73014 F2400.00000
G1 X91.11687 Y99.28903 Z8.58495 E1.72045 F2400.00000
G1 X105.89042 Y99.54544 Z8.59476 E0.48760 F2400.00000
G1 X113.23997 Y99.67287 Z8.59964 E0.24257 F2400.00000
G1 X113.62600 Y99.30000 Z8.60000 E0.01771 F2400.00000
G1 X113.74300 Y99.30200 Z8.60000 E0.00377 F2400.00000
; Layers: 49
G0 X113.74300 Y99.30200 Z8.60000 F2400.00000
G1 X112.82600 Y152.18800 Z8.63513 E1.74550 F2400.00000
G1 X89.94600 Y151.79100 Z8.65033 E0.75515 F2400.00000
G1 X90.86400 Y98.90500 Z8.68545 E1.74550 F2400.00000
G1 X105.82700 Y99.16400 Z8.69539 E0.49385 F2400.00000
G1 X113.74300 Y99.30200 Z8.70065 E0.26127 F2400.00000
G1 X113.35697 Y99.67483 Z8.70101 E0.01771 F2400.00000
G1 X112.45313 Y151.80198 Z8.73563 E1.72045 F2400.00000
G1 X90.33203 Y151.41814 Z8.75033 E0.73011 F2400.00000
G1 X91.23686 Y99.29101 Z8.78495 E1.72045 F2400.00000
G1 X105.82041 Y99.54344 Z8.79464 E0.48133 F2400.00000
G1 X113.35697 Y99.67483 Z8.79964 E0.24874 F2400.00000
G1 X113.74300 Y99.30200 Z8.80000 E0.01771 F2400.00000
G1 X113.86000 Y99.30400 Z8.80000 E0.00377 F2400.00000
; Layers: 50
G0 X113.86000 Y99.30400 Z8.80000 F2400.00000
G1 X112.94300 Y152.19000 Z8.83513 E1.74550 F2400.00000
G1 X90.06600 Y151.79300 Z8.85033 E0.75505 F2400.00000
G1 X90.98400 Y98.90700 Z8.88546 E1.74550 F2400.00000
G1 X105.75800 Y99.16300 Z8.89527 E0.48762 F2400.00000
G1 X113.86000 Y99.30400 Z8.90065 E0.26741 F2400.00000
G1 X113.47398 Y99.67684 Z8.90101 E0.01771 F2400.00000
G1 X112.57014 Y151.80397 Z8.93563 E1.72045 F2400.00000
G1 X90.45203 Y151.42014 Z8.95033 E0.73001 F2400.00000
G1 X91.35686 Y99.29302 Z8.98495 E1.72045 F2400.00000
G1 X105.75141 Y99.54244 Z8.99451 E0.47509 F2400.00000
G1 X113.47398 Y99.67684 Z8.99964 E0.25488 F2400.00000
G1 X113.86000 Y99.30400 Z9.00000 E0.01771 F2400.00000
G1 X113.97800 Y99.30600 Z9.00000 E0.00380 F2400.00000
; Layers: 51
G0 X113.97800 Y99.30600 Z9.00000 F2400.00000
G1 X113.06100 Y152.19200 Z9.03513 E1.74550 F2400.00000
G1 X90.18600 Y151.79500 Z9.05033 E0.75499 F2400.00000
G1 X91.10300 Y98.90900 Z9.08546 E1.74550 F2400.00000
G1 X105.68800 Y99.16200 Z9.09514 E0.48138 F2400.00000
G1 X113.97800 Y99.30600 Z9.10065 E0.27361 F2400.00000
G1 X113.59197 Y99.67885 Z9.10101 E0.01771 F2400.00000
G1 X112.68813 Y151.80597 Z9.13563 E1.72045 F2400.00000
G1 X90.57202 Y151.42214 Z9.15033 E0.72994 F2400.00000
G1 X91.47586 Y99.29502 Z9.18495 E1.72045 F2400.00000
G1 X105.68142 Y99.54145 Z9.19439 E0.46885 F2400.00000
G1 X113.59197 Y99.67885 Z9.19964 E0.26109 F2400.00000
G1 X113.97800 Y99.30600 Z9.20000 E0.01771 F2400.00000
G1 X114.09500 Y99.30800 Z9.20000 E0.00377 F2400.00000
; Layers: 52
G0 X114.09500 Y99.30800 Z9.20000 F2400.00000
G1 X113.17800 Y152.19400 Z9.23513 E1.74550 F2400.00000
G1 X90.30600 Y151.79700 Z9.25033 E0.75489 F2400.00000
G1 X91.22300 Y98.91100 Z9.28546 E1.74550 F2400.00000
G1 X105.61900 Y99.16100 Z9.29502 E0.47514 F2400.00000
G1 X114.09500 Y99.30800 Z9.30065 E0.27975 F2400.00000
G1 X113.70898 Y99.68086 Z9.30101 E0.01771 F2400.00000
G1 X112.80514 Y151.80797 Z9.33564 E1.72045 F2400.00000
G1 X90.69202 Y151.42414 Z9.35033 E0.72984 F2400.00000
G1 X91.59586 Y99.29704 Z9.38495 E1.72045 F2400.00000
G1 X105.61242 Y99.54045 Z9.39426 E0.46262 F2400.00000
G1 X113.70898 Y99.68086 Z9.39964 E0.26723 F2400.00000
G1 X114.09500 Y99.30800 Z9.40000 E0.01771 F2400.00000
; --- Helical -> LbL Transition Wedge (extrude 1 -> 0) ---
G1 X113.17800 Y152.19400 Z9.40000 E1.43889 F2400.00000
G1 X90.30600 Y151.79700 Z9.40000 E0.56494 F2400.00000
G1 X91.22300 Y98.91100 Z9.40000 E0.99967 F2400.00000
G1 X105.61900 Y99.16100 Z9.40000 E0.24940 F2400.00000
G1 X114.09500 Y99.30800 Z9.40000 E0.13896 F2400.00000
G1 X113.70898 Y99.68086 Z9.40000 E0.00877 F2400.00000
G1 X112.80514 Y151.80797 Z9.40000 E0.55367 F2400.00000
G1 X90.69202 Y151.42414 Z9.40000 E0.18127 F2400.00000
G1 X91.59586 Y99.29704 Z9.40000 E0.12943 F2400.00000
G1 X105.61242 Y99.54045 Z9.40000 E0.01327 F2400.00000
G1 X113.70898 Y99.68086 Z9.40000 E0.00048 F2400.00000
G0 X114.09500 Y99.30800 Z9.40000 F2400.00000
G1 X114.21300 Y99.31000 Z9.40000 E0.00380 F2400.00000
; Layers: 53
G0 X114.21300 Y99.31000 Z9.60000 F2400.00000
G1 X113.29500 Y152.19600 Z9.60000 E1.74550 F2400.00000
G1 X90.42500 Y151.79900 Z9.60000 E0.75482 F2400.00000
G1 X91.34300 Y98.91300 Z9.60000 E1.74550 F2400.00000
G1 X105.54900 Y99.16000 Z9.60000 E0.46887 F2400.00000
G1 X114.21300 Y99.31000 Z9.60000 E0.28595 F2400.00000
G1 X113.82697 Y99.68287 Z9.60000 E0.01771 F2400.00000
G1 X112.92214 Y151.80997 Z9.60000 E1.72045 F2400.00000
G1 X90.81103 Y151.42614 Z9.60000 E0.72978 F2400.00000
G1 X91.71586 Y99.29904 Z9.60000 E1.72045 F2400.00000
G1 X105.54242 Y99.53945 Z9.60000 E0.45635 F2400.00000
G1 X113.82697 Y99.68287 Z9.60000 E0.27343 F2400.00000
G1 X114.21300 Y99.31000 Z9.60000 E0.01771 F2400.00000
G1 X114.33000 Y99.31200 Z9.60000 E0.00377 F2400.00000
; Layers: 54
G0 X114.33000 Y99.31200 Z9.80000 F2400.00000
G1 X113.41300 Y152.19800 Z9.80000 E1.74550 F2400.00000
G1 X90.54500 Y151.80099 Z9.80000 E0.75476 F2400.00000
G1 X91.46300 Y98.91500 Z9.80000 E1.74550 F2400.00000
G1 X105.48000 Y99.15800 Z9.80000 E0.46263 F2400.00000
G1 X114.33000 Y99.31200 Z9.80000 E0.29209 F2400.00000
G1 X113.94398 Y99.68484 Z9.80000 E0.01771 F2400.00000
G1 X113.04014 Y151.81197 Z9.80000 E1.72045 F2400.00000
G1 X90.93103 Y151.42814 Z9.80000 E0.72971 F2400.00000
G1 X91.83585 Y99.30102 Z9.80000 E1.72045 F2400.00000
G1 X105.47341 Y99.53744 Z9.80000 E0.45011 F2400.00000
G1 X113.94398 Y99.68484 Z9.80000 E0.27957 F2400.00000
G1 X114.33000 Y99.31200 Z9.80000 E0.01771 F2400.00000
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
G1 X150.47400 Y99.93900 Z0.70007 E0.00319 F2400.00000
G1 X170.71201 Y100.29000 Z0.70701 E0.35740 F2400.00000
G1 X169.79401 Y153.17599 Z0.72517 E1.09241 F2400.00000
G1 X149.36400 Y152.82100 Z0.73218 E0.44565 F2400.00000
G1 X150.28101 Y99.93500 Z0.75034 E1.31206 F2400.00000
G1 X150.65386 Y100.32168 Z0.75052 E0.01334 F2400.00000
G1 X170.32598 Y100.66286 Z0.75727 E0.51057 F2400.00000
G1 X169.42115 Y152.78996 Z0.77517 E1.50685 F2400.00000
G1 X149.75002 Y152.44815 Z0.78192 E0.59056 F2400.00000
G1 X150.65386 Y100.32168 Z0.79982 E1.71885 F2400.00000
G1 X150.28101 Y99.93500 Z0.80000 E0.01773 F2400.00000
G1 X150.16901 Y99.93400 Z0.80000 E0.00361 F2400.00000
; Layers: 57
G0 X150.16901 Y99.93400 Z0.80000 F2400.00000
G1 X150.47800 Y99.93900 Z0.80021 E0.00510 F2400.00000
G1 X170.59399 Y100.28800 Z0.81402 E0.35524 F2400.00000
G1 X169.67700 Y153.17400 Z0.85034 E1.09241 F2400.00000
G1 X149.25101 Y152.82001 Z0.86436 E0.44555 F2400.00000
G1 X150.16901 Y99.93400 Z0.90067 E1.31207 F2400.00000
G1 X150.54187 Y100.31967 Z0.90104 E0.01332 F2400.00000
G1 X170.20797 Y100.66086 Z0.91455 E0.51041 F2400.00000
G1 X169.30414 Y152.78798 Z0.95034 E1.50684 F2400.00000
G1 X149.63704 Y152.44714 Z0.96384 E0.59043 F2400.00000
G1 X150.54187 Y100.31967 Z0.99963 E1.71888 F2400.00000
G1 X150.16901 Y99.93400 Z1.00000 E0.01770 F2400.00000
G1 X150.05600 Y99.93200 Z1.00000 E0.00365 F2400.00000
; Layers: 58
G0 X150.05600 Y99.93200 Z1.00000 F2400.00000
G1 X150.48199 Y99.93900 Z1.00029 E0.01406 F2400.00000
G1 X170.47701 Y100.28600 Z1.01402 E0.65993 F2400.00000
G1 X169.55901 Y153.17200 Z1.05034 E1.74550 F2400.00000
G1 X149.13901 Y152.81799 Z1.06436 E0.67396 F2400.00000
G1 X150.05600 Y99.93200 Z1.10067 E1.74550 F2400.00000
G1 X150.42887 Y100.31768 Z1.10104 E0.01770 F2400.00000
G1 X150.47558 Y100.31845 Z1.10107 E0.00154 F2400.00000
G1 X170.09098 Y100.65886 Z1.11454 E0.64741 F2400.00000
G1 X169.18615 Y152.78598 Z1.15034 E1.72045 F2400.00000
G1 X149.52503 Y152.44513 Z1.16384 E0.64891 F2400.00000
G1 X150.42887 Y100.31768 Z1.19963 E1.72046 F2400.00000
G1 X150.05600 Y99.93200 Z1.20000 E0.01770 F2400.00000
G1 X149.94400 Y99.93000 Z1.20000 E0.00361 F2400.00000
; Layers: 59
G0 X149.94400 Y99.93000 Z1.20000 F2400.00000
G1 X150.48599 Y99.93900 Z1.20037 E0.01789 F2400.00000
G1 X170.35899 Y100.28400 Z1.21402 E0.65591 F2400.00000
G1 X169.44200 Y153.17000 Z1.25034 E1.74550 F2400.00000
G1 X149.02699 Y152.81599 Z1.26436 E0.67380 F2400.00000
G1 X149.94400 Y99.93000 Z1.30067 E1.74550 F2400.00000
G1 X150.31687 Y100.31575 Z1.30104 E0.01770 F2400.00000
G1 X150.47955 Y100.31845 Z1.30115 E0.00537 F2400.00000
G1 X169.97297 Y100.65685 Z1.31454 E0.64338 F2400.00000
G1 X169.06914 Y152.78398 Z1.35034 E1.72045 F2400.00000
G1 X149.41302 Y152.44313 Z1.36383 E0.64875 F2400.00000
G1 X150.31687 Y100.31575 Z1.39963 E1.72046 F2400.00000
G1 X149.94400 Y99.93000 Z1.40000 E0.01770 F2400.00000
G1 X149.83200 Y99.92800 Z1.40000 E0.00361 F2400.00000
; Layers: 60
G0 X149.83200 Y99.92800 Z1.40000 F2400.00000
G1 X150.49001 Y99.93900 Z1.40045 E0.02172 F2400.00000
G1 X170.24200 Y100.28200 Z1.41402 E0.65191 F2400.00000
G1 X169.32500 Y153.16800 Z1.45034 E1.74550 F2400.00000
G1 X148.91400 Y152.81400 Z1.46435 E0.67366 F2400.00000
G1 X149.83200 Y99.92800 Z1.50067 E1.74550 F2400.00000
G1 X150.20486 Y100.31379 Z1.50104 E0.01771 F2400.00000
G1 X150.48354 Y100.31845 Z1.50123 E0.00920 F2400.00000
G1 X169.85598 Y100.65485 Z1.51454 E0.63939 F2400.00000
G1 X168.95213 Y152.78198 Z1.55034 E1.72045 F2400.00000
G1 X149.30003 Y152.44113 Z1.56383 E0.64862 F2400.00000
G1 X150.20486 Y100.31379 Z1.59963 E1.72046 F2400.00000
G1 X149.83200 Y99.92800 Z1.60000 E0.01771 F2400.00000
G1 X149.71899 Y99.92600 Z1.60000 E0.00365 F2400.00000
; Layers: 61
G0 X149.71899 Y99.92600 Z1.60000 F2400.00000
G1 X150.49400 Y99.93900 Z1.60053 E0.02558 F2400.00000
G1 X170.12399 Y100.28000 Z1.61401 E0.64789 F2400.00000
G1 X169.20700 Y153.16600 Z1.65034 E1.74550 F2400.00000
G1 X148.80200 Y152.81200 Z1.66435 E0.67347 F2400.00000
G1 X149.71899 Y99.92600 Z1.70067 E1.74550 F2400.00000
G1 X150.09186 Y100.31181 Z1.70104 E0.01771 F2400.00000
G1 X150.48753 Y100.31845 Z1.70131 E0.01306 F2400.00000
G1 X169.73797 Y100.65285 Z1.71454 E0.63536 F2400.00000
G1 X168.83414 Y152.77997 Z1.75034 E1.72045 F2400.00000
G1 X149.18802 Y152.43914 Z1.76383 E0.64842 F2400.00000
G1 X150.09186 Y100.31181 Z1.79963 E1.72046 F2400.00000
G1 X149.71899 Y99.92600 Z1.80000 E0.01771 F2400.00000
G1 X149.60699 Y99.92400 Z1.80000 E0.00361 F2400.00000
; Layers: 62
G0 X149.60699 Y99.92400 Z1.80000 F2400.00000
G1 X150.49800 Y99.93900 Z1.80061 E0.02941 F2400.00000
G1 X170.00700 Y100.27800 Z1.81401 E0.64389 F2400.00000
G1 X169.09000 Y153.16400 Z1.85034 E1.74550 F2400.00000
G1 X148.69000 Y152.81000 Z1.86435 E0.67330 F2400.00000
G1 X149.60699 Y99.92400 Z1.90067 E1.74550 F2400.00000
G1 X149.97986 Y100.30983 Z1.90104 E0.01771 F2400.00000
G1 X150.49151 Y100.31845 Z1.90139 E0.01689 F2400.00000
G1 X169.62098 Y100.65085 Z1.91453 E0.63137 F2400.00000
G1 X168.71713 Y152.77797 Z1.95034 E1.72045 F2400.00000
G1 X149.07602 Y152.43714 Z1.96383 E0.64825 F2400.00000
G1 X149.97986 Y100.30983 Z1.99963 E1.72046 F2400.00000
G1 X149.60699 Y99.92400 Z2.00000 E0.01771 F2400.00000
G1 X149.49500 Y99.92200 Z2.00000 E0.00361 F2400.00000
; Layers: 63
G0 X149.49500 Y99.92200 Z2.00000 F2400.00000
G1 X150.50200 Y99.93900 Z2.00069 E0.03324 F2400.00000
G1 X169.88901 Y100.27600 Z2.01401 E0.63987 F2400.00000
G1 X168.97200 Y153.16200 Z2.05034 E1.74550 F2400.00000
G1 X148.57700 Y152.80800 Z2.06435 E0.67314 F2400.00000
G1 X149.49500 Y99.92200 Z2.10067 E1.74550 F2400.00000
G1 X149.86785 Y100.30785 Z2.10104 E0.01771 F2400.00000
G1 X150.49550 Y100.31845 Z2.10147 E0.02072 F2400.00000
G1 X169.50299 Y100.64885 Z2.11453 E0.62734 F2400.00000
G1 X168.59914 Y152.77597 Z2.15034 E1.72045 F2400.00000
G1 X148.96303 Y152.43514 Z2.16382 E0.64809 F2400.00000
G1 X149.86785 Y100.30785 Z2.19963 E1.72046 F2400.00000
G1 X149.49500 Y99.92200 Z2.20000 E0.01771 F2400.00000
G1 X149.38200 Y99.92000 Z2.20000 E0.00365 F2400.00000
; Layers: 64
G0 X149.38200 Y99.92000 Z2.20000 F2400.00000
G1 X150.50600 Y99.93900 Z2.20077 E0.03710 F2400.00000
G1 X169.77200 Y100.27400 Z2.21401 E0.63587 F2400.00000
G1 X168.85500 Y153.16000 Z2.25034 E1.74550 F2400.00000
G1 X148.46500 Y152.80600 Z2.26434 E0.67297 F2400.00000
G1 X149.38200 Y99.92000 Z2.30067 E1.74550 F2400.00000
G1 X149.75487 Y100.30586 Z2.30104 E0.01771 F2400.00000
G1 X150.49949 Y100.31845 Z2.30155 E0.02458 F2400.00000
G1 X169.38598 Y100.64685 Z2.31453 E0.62335 F2400.00000
G1 X168.48213 Y152.77397 Z2.35034 E1.72045 F2400.00000
G1 X148.85102 Y152.43314 Z2.36382 E0.64792 F2400.00000
G1 X149.75487 Y100.30586 Z2.39963 E1.72046 F2400.00000
G1 X149.38200 Y99.92000 Z2.40000 E0.01771 F2400.00000
G1 X149.27000 Y99.91800 Z2.40000 E0.00361 F2400.00000
; Layers: 65
G0 X149.27000 Y99.91800 Z2.40000 F2400.00000
G1 X150.50999 Y99.93900 Z2.40085 E0.04093 F2400.00000
G1 X169.65500 Y100.27200 Z2.41400 E0.63188 F2400.00000
G1 X168.73700 Y153.15800 Z2.45034 E1.74550 F2400.00000
G1 X148.35300 Y152.80400 Z2.46434 E0.67277 F2400.00000
G1 X149.27000 Y99.91800 Z2.50067 E1.74550 F2400.00000
G1 X149.64287 Y100.30387 Z2.50104 E0.01771 F2400.00000
G1 X150.50348 Y100.31845 Z2.50163 E0.02840 F2400.00000
G1 X169.26897 Y100.64485 Z2.51453 E0.61935 F2400.00000
G1 X168.36414 Y152.77197 Z2.55034 E1.72045 F2400.00000
G1 X148.73902 Y152.43115 Z2.56382 E0.64773 F2400.00000
G1 X149.64287 Y100.30387 Z2.59963 E1.72046 F2400.00000
G1 X149.27000 Y99.91800 Z2.60000 E0.01771 F2400.00000
G1 X149.15700 Y99.91600 Z2.60000 E0.00365 F2400.00000
; Layers: 66
G0 X149.15700 Y99.91600 Z2.60000 F2400.00000
G1 X150.51401 Y99.94000 Z2.60093 E0.04479 F2400.00000
G1 X169.53700 Y100.26900 Z2.61400 E0.62785 F2400.00000
G1 X168.62000 Y153.15500 Z2.65034 E1.74550 F2400.00000
G1 X148.24001 Y152.80200 Z2.66434 E0.67264 F2400.00000
G1 X149.15700 Y99.91600 Z2.70067 E1.74550 F2400.00000
G1 X149.52986 Y100.30215 Z2.70104 E0.01771 F2400.00000
G1 X150.50737 Y100.31944 Z2.70171 E0.03226 F2400.00000
G1 X169.15098 Y100.64188 Z2.71452 E0.61533 F2400.00000
G1 X168.24713 Y152.76898 Z2.75034 E1.72045 F2400.00000
G1 X148.62603 Y152.42913 Z2.76382 E0.64759 F2400.00000
G1 X149.52986 Y100.30215 Z2.79963 E1.72045 F2400.00000
G1 X149.15700 Y99.91600 Z2.80000 E0.01771 F2400.00000
G1 X149.04500 Y99.91400 Z2.80000 E0.00361 F2400.00000
; Layers: 67
G0 X149.04500 Y99.91400 Z2.80000 F2400.00000
G1 X150.51801 Y99.94000 Z2.80101 E0.04862 F2400.00000
G1 X169.42000 Y100.26700 Z2.81400 E0.62386 F2400.00000
G1 X168.50200 Y153.15300 Z2.85034 E1.74550 F2400.00000
G1 X148.12801 Y152.80000 Z2.86434 E0.67244 F2400.00000
G1 X149.04500 Y99.91400 Z2.90067 E1.74550 F2400.00000
G1 X149.41786 Y100.30014 Z2.90104 E0.01771 F2400.00000
G1 X150.51137 Y100.31944 Z2.90179 E0.03609 F2400.00000
G1 X169.03397 Y100.63988 Z2.91452 E0.61134 F2400.00000
G1 X168.12914 Y152.76698 Z2.95034 E1.72045 F2400.00000
G1 X148.51403 Y152.42713 Z2.96381 E0.64740 F2400.00000
G1 X149.41786 Y100.30014 Z2.99963 E1.72045 F2400.00000
G1 X149.04500 Y99.91400 Z3.00000 E0.01771 F2400.00000
G1 X148.93300 Y99.91200 Z3.00000 E0.00361 F2400.00000
; Layers: 68
G0 X148.93300 Y99.91200 Z3.00000 F2400.00000
G1 X150.52200 Y99.94000 Z3.00109 E0.05245 F2400.00000
G1 X169.30200 Y100.26500 Z3.01400 E0.61983 F2400.00000
G1 X168.38499 Y153.15100 Z3.05034 E1.74550 F2400.00000
G1 X148.01601 Y152.79800 Z3.06433 E0.67228 F2400.00000
G1 X148.93300 Y99.91200 Z3.10067 E1.74550 F2400.00000
G1 X149.30586 Y100.29813 Z3.10104 E0.01771 F2400.00000
G1 X150.51538 Y100.31944 Z3.10187 E0.03992 F2400.00000
G1 X168.91598 Y100.63788 Z3.11452 E0.60731 F2400.00000
G1 X168.01213 Y152.76498 Z3.15034 E1.72045 F2400.00000
G1 X148.40203 Y152.42514 Z3.16381 E0.64723 F2400.00000
G1 X149.30586 Y100.29813 Z3.19963 E1.72045 F2400.00000
G1 X148.93300 Y99.91200 Z3.20000 E0.01771 F2400.00000
G1 X148.82001 Y99.91000 Z3.20000 E0.00365 F2400.00000
; Layers: 69
G0 X148.82001 Y99.91000 Z3.20000 F2400.00000
G1 X150.52600 Y99.94000 Z3.20117 E0.05631 F2400.00000
G1 X169.18500 Y100.26300 Z3.21399 E0.61584 F2400.00000
G1 X168.26700 Y153.14900 Z3.25034 E1.74550 F2400.00000
G1 X147.90300 Y152.79601 Z3.26433 E0.67211 F2400.00000
G1 X148.82001 Y99.91000 Z3.30067 E1.74550 F2400.00000
G1 X149.19287 Y100.29612 Z3.30104 E0.01771 F2400.00000
G1 X150.51938 Y100.31944 Z3.30195 E0.04378 F2400.00000
G1 X168.79897 Y100.63587 Z3.31452 E0.60332 F2400.00000
G1 X167.89414 Y152.76298 Z3.35034 E1.72045 F2400.00000
G1 X148.28902 Y152.42314 Z3.36381 E0.64707 F2400.00000
G1 X149.19287 Y100.29612 Z3.39963 E1.72045 F2400.00000
G1 X148.82001 Y99.91000 Z3.40000 E0.01771 F2400.00000
G1 X148.70799 Y99.90800 Z3.40000 E0.00361 F2400.00000
; Layers: 70
G0 X148.70799 Y99.90800 Z3.40000 F2400.00000
G1 X150.53000 Y99.94000 Z3.40125 E0.06014 F2400.00000
G1 X169.06700 Y100.26100 Z3.41399 E0.61181 F2400.00000
G1 X168.14999 Y153.14700 Z3.45034 E1.74550 F2400.00000
G1 X147.79100 Y152.79401 Z3.46433 E0.67195 F2400.00000
G1 X148.70799 Y99.90800 Z3.50067 E1.74550 F2400.00000
G1 X149.08085 Y100.29411 Z3.50104 E0.01771 F2400.00000
G1 X150.52338 Y100.31944 Z3.50203 E0.04761 F2400.00000
G1 X168.68098 Y100.63387 Z3.51451 E0.59929 F2400.00000
G1 X167.77713 Y152.76098 Z3.55034 E1.72045 F2400.00000
G1 X148.17702 Y152.42114 Z3.56381 E0.64690 F2400.00000
G1 X149.08085 Y100.29411 Z3.59963 E1.72045 F2400.00000
G1 X148.70799 Y99.90800 Z3.60000 E0.01771 F2400.00000
G1 X148.59599 Y99.90600 Z3.60000 E0.00361 F2400.00000
; Layers: 71
G0 X148.59599 Y99.90600 Z3.60000 F2400.00000
G1 X150.53400 Y99.94000 Z3.60133 E0.06396 F2400.00000
G1 X168.95000 Y100.25900 Z3.61399 E0.60782 F2400.00000
G1 X168.03300 Y153.14500 Z3.65034 E1.74550 F2400.00000
G1 X147.67799 Y152.79201 Z3.66433 E0.67182 F2400.00000
G1 X148.59599 Y99.90600 Z3.70067 E1.74550 F2400.00000
G1 X148.96885 Y100.29210 Z3.70104 E0.01771 F2400.00000
G1 X150.52738 Y100.31944 Z3.70211 E0.05144 F2400.00000
G1 X168.56397 Y100.63187 Z3.71451 E0.59530 F2400.00000
G1 X167.66014 Y152.75898 Z3.75034 E1.72045 F2400.00000
G1 X148.06402 Y152.41914 Z3.76380 E0.64677 F2400.00000
G1 X148.96885 Y100.29210 Z3.79963 E1.72045 F2400.00000
G1 X148.59599 Y99.90600 Z3.80000 E0.01771 F2400.00000
G1 X148.48300 Y99.90400 Z3.80000 E0.00365 F2400.00000
; Layers: 72
G0 X148.48300 Y99.90400 Z3.80000 F2400.00000
G1 X150.53799 Y99.94000 Z3.80141 E0.06783 F2400.00000
G1 X168.83200 Y100.25700 Z3.81399 E0.60379 F2400.00000
G1 X167.91499 Y153.14301 Z3.85034 E1.74550 F2400.00000
G1 X147.56599 Y152.78999 Z3.86432 E0.67162 F2400.00000
G1 X148.48300 Y99.90400 Z3.90067 E1.74550 F2400.00000
G1 X148.85586 Y100.29009 Z3.90104 E0.01771 F2400.00000
G1 X150.53138 Y100.31944 Z3.90219 E0.05530 F2400.00000
G1 X168.44598 Y100.62987 Z3.91451 E0.59127 F2400.00000
G1 X167.54213 Y152.75698 Z3.95034 E1.72045 F2400.00000
G1 X147.95202 Y152.41713 Z3.96380 E0.64657 F2400.00000
G1 X148.85586 Y100.29009 Z3.99963 E1.72045 F2400.00000
G1 X148.48300 Y99.90400 Z4.00000 E0.01771 F2400.00000
G1 X148.37100 Y99.90200 Z4.00000 E0.00361 F2400.00000
; Layers: 73
G0 X148.37100 Y99.90200 Z4.00000 F2400.00000
G1 X150.54201 Y99.94000 Z4.00149 E0.07165 F2400.00000
G1 X168.71500 Y100.25500 Z4.01398 E0.59980 F2400.00000
G1 X167.79800 Y153.14101 Z4.05034 E1.74550 F2400.00000
G1 X147.45399 Y152.78799 Z4.06432 E0.67145 F2400.00000
G1 X148.37100 Y99.90200 Z4.10067 E1.74550 F2400.00000
G1 X148.74386 Y100.28809 Z4.10104 E0.01771 F2400.00000
G1 X150.53540 Y100.31944 Z4.10227 E0.05913 F2400.00000
G1 X168.32897 Y100.62786 Z4.11451 E0.58728 F2400.00000
G1 X167.42514 Y152.75498 Z4.15034 E1.72045 F2400.00000
G1 X147.84002 Y152.41514 Z4.16380 E0.64641 F2400.00000
G1 X148.74386 Y100.28809 Z4.19963 E1.72045 F2400.00000
G1 X148.37100 Y99.90200 Z4.20000 E0.01771 F2400.00000
G1 X148.25900 Y99.90000 Z4.20000 E0.00361 F2400.00000
; Layers: 74
G0 X148.25900 Y99.90000 Z4.20000 F2400.00000
G1 X150.54601 Y99.94000 Z4.20157 E0.07548 F2400.00000
G1 X168.59801 Y100.25300 Z4.21398 E0.59581 F2400.00000
G1 X167.67999 Y153.13901 Z4.25034 E1.74550 F2400.00000
G1 X147.34100 Y152.78600 Z4.26432 E0.67129 F2400.00000
G1 X148.25900 Y99.90000 Z4.30067 E1.74550 F2400.00000
G1 X148.63186 Y100.28608 Z4.30104 E0.01771 F2400.00000
G1 X150.53940 Y100.31944 Z4.30235 E0.06296 F2400.00000
G1 X168.21198 Y100.62586 Z4.31450 E0.58328 F2400.00000
G1 X167.30714 Y152.75298 Z4.35034 E1.72045 F2400.00000
G1 X147.72703 Y152.41314 Z4.36380 E0.64624 F2400.00000
G1 X148.63186 Y100.28608 Z4.39963 E1.72045 F2400.00000
G1 X148.25900 Y99.90000 Z4.40000 E0.01771 F2400.00000
G1 X148.14600 Y99.89800 Z4.40000 E0.00365 F2400.00000
; Layers: 75
G0 X148.14600 Y99.89800 Z4.40000 F2400.00000
G1 X150.55099 Y99.94000 Z4.40165 E0.07938 F2400.00000
G1 X168.48000 Y100.25100 Z4.41398 E0.59175 F2400.00000
G1 X167.56300 Y153.13699 Z4.45034 E1.74550 F2400.00000
G1 X147.22900 Y152.78400 Z4.46432 E0.67112 F2400.00000
G1 X148.14600 Y99.89800 Z4.50067 E1.74550 F2400.00000
G1 X148.51886 Y100.28407 Z4.50104 E0.01771 F2400.00000
G1 X150.54439 Y100.31944 Z4.50244 E0.06685 F2400.00000
G1 X168.09397 Y100.62386 Z4.51450 E0.57922 F2400.00000
G1 X167.19014 Y152.75096 Z4.55034 E1.72045 F2400.00000
G1 X147.61503 Y152.41114 Z4.56379 E0.64608 F2400.00000
G1 X148.51886 Y100.28407 Z4.59963 E1.72045 F2400.00000
G1 X148.14600 Y99.89800 Z4.60000 E0.01771 F2400.00000
G1 X148.03400 Y99.89700 Z4.60000 E0.00361 F2400.00000
; Layers: 76
G0 X148.03400 Y99.89700 Z4.60000 F2400.00000
G1 X150.55499 Y99.94000 Z4.60173 E0.08320 F2400.00000
G1 X168.36301 Y100.24900 Z4.61398 E0.58775 F2400.00000
G1 X167.44501 Y153.13499 Z4.65034 E1.74550 F2400.00000
G1 X147.11700 Y152.78300 Z4.66431 E0.67092 F2400.00000
G1 X148.03400 Y99.89700 Z4.70067 E1.74550 F2400.00000
G1 X148.40686 Y100.28292 Z4.70104 E0.01771 F2400.00000
G1 X150.54846 Y100.31945 Z4.70252 E0.07068 F2400.00000
G1 X167.97698 Y100.62186 Z4.71450 E0.57523 F2400.00000
G1 X167.07215 Y152.74898 Z4.75034 E1.72045 F2400.00000
G1 X147.50303 Y152.41013 Z4.76379 E0.64588 F2400.00000
G1 X148.40686 Y100.28292 Z4.79963 E1.72046 F2400.00000
G1 X148.03400 Y99.89700 Z4.80000 E0.01771 F2400.00000
G1 X147.92200 Y99.89500 Z4.80000 E0.00361 F2400.00000
; Layers: 77
G0 X147.92200 Y99.89500 Z4.80000 F2400.00000
G1 X150.55901 Y99.94000 Z4.80181 E0.08703 F2400.00000
G1 X168.24500 Y100.24700 Z4.81397 E0.58373 F2400.00000
G1 X167.32800 Y153.13300 Z4.85034 E1.74550 F2400.00000
G1 X147.00400 Y152.78101 Z4.86431 E0.67079 F2400.00000
G1 X147.92200 Y99.89500 Z4.90067 E1.74550 F2400.00000
G1 X148.29486 Y100.28092 Z4.90104 E0.01771 F2400.00000
G1 X150.55247 Y100.31945 Z4.90260 E0.07451 F2400.00000
G1 X167.85897 Y100.61986 Z4.91450 E0.57120 F2400.00000
G1 X166.95514 Y152.74698 Z4.95034 E1.72045 F2400.00000
G1 X147.39003 Y152.40813 Z4.96379 E0.64575 F2400.00000
G1 X148.29486 Y100.28092 Z4.99963 E1.72046 F2400.00000
G1 X147.92200 Y99.89500 Z5.00000 E0.01771 F2400.00000
G1 X147.80901 Y99.89300 Z5.00000 E0.00365 F2400.00000
; Layers: 78
G0 X147.80901 Y99.89300 Z5.00000 F2400.00000
G1 X150.56300 Y99.94000 Z5.00189 E0.09090 F2400.00000
G1 X168.12801 Y100.24500 Z5.01397 E0.57973 F2400.00000
G1 X167.21001 Y153.13100 Z5.05034 E1.74550 F2400.00000
G1 X146.89200 Y152.77901 Z5.06431 E0.67060 F2400.00000
G1 X147.80901 Y99.89300 Z5.10067 E1.74550 F2400.00000
G1 X148.18187 Y100.27892 Z5.10104 E0.01771 F2400.00000
G1 X150.55647 Y100.31945 Z5.10268 E0.07837 F2400.00000
G1 X167.74198 Y100.61786 Z5.11449 E0.56721 F2400.00000
G1 X166.83715 Y152.74498 Z5.15034 E1.72045 F2400.00000
G1 X147.27802 Y152.40614 Z5.16379 E0.64555 F2400.00000
G1 X148.18187 Y100.27892 Z5.19963 E1.72046 F2400.00000
G1 X147.80901 Y99.89300 Z5.20000 E0.01771 F2400.00000
G1 X147.69701 Y99.89100 Z5.20000 E0.00361 F2400.00000
; Layers: 79
G0 X147.69701 Y99.89100 Z5.20000 F2400.00000
G1 X150.56700 Y99.94000 Z5.20197 E0.09472 F2400.00000
G1 X168.00999 Y100.24300 Z5.21397 E0.57571 F2400.00000
G1 X167.09300 Y153.12900 Z5.25034 E1.74550 F2400.00000
G1 X146.78000 Y152.77699 Z5.26431 E0.67043 F2400.00000
G1 X147.69701 Y99.89100 Z5.30067 E1.74550 F2400.00000
G1 X148.06987 Y100.27692 Z5.30104 E0.01771 F2400.00000
G1 X150.56047 Y100.31945 Z5.30276 E0.08220 F2400.00000
G1 X167.62397 Y100.61585 Z5.31449 E0.56318 F2400.00000
G1 X166.72014 Y152.74298 Z5.35034 E1.72045 F2400.00000
G1 X147.16602 Y152.40413 Z5.36378 E0.64538 F2400.00000
G1 X148.06987 Y100.27692 Z5.39963 E1.72046 F2400.00000
G1 X147.69701 Y99.89100 Z5.40000 E0.01771 F2400.00000
G1 X147.58501 Y99.88900 Z5.40000 E0.00361 F2400.00000
; Layers: 80
G0 X147.58501 Y99.88900 Z5.40000 F2400.00000
G1 X150.57100 Y99.94100 Z5.40205 E0.09855 F2400.00000
G1 X167.89301 Y100.24100 Z5.41397 E0.57171 F2400.00000
G1 X166.97600 Y153.12700 Z5.45034 E1.74550 F2400.00000
G1 X146.66701 Y152.77499 Z5.46430 E0.67030 F2400.00000
G1 X147.58501 Y99.88900 Z5.50067 E1.74550 F2400.00000
G1 X147.95786 Y100.27505 Z5.50104 E0.01771 F2400.00000
G1 X150.56441 Y100.32044 Z5.50284 E0.08603 F2400.00000
G1 X167.50698 Y100.61387 Z5.51449 E0.55919 F2400.00000
G1 X166.60313 Y152.74098 Z5.55034 E1.72045 F2400.00000
G1 X147.05304 Y152.40213 Z5.56378 E0.64525 F2400.00000
G1 X147.95786 Y100.27505 Z5.59963 E1.72045 F2400.00000
G1 X147.58501 Y99.88900 Z5.60000 E0.01771 F2400.00000
G1 X147.47200 Y99.88700 Z5.60000 E0.00365 F2400.00000
; Layers: 81
G0 X147.47200 Y99.88700 Z5.60000 F2400.00000
G1 X150.57500 Y99.94100 Z5.60213 E0.10241 F2400.00000
G1 X167.77499 Y100.23900 Z5.61396 E0.56769 F2400.00000
G1 X166.85800 Y153.12500 Z5.65034 E1.74550 F2400.00000
G1 X146.55499 Y152.77299 Z5.66430 E0.67010 F2400.00000
G1 X147.47200 Y99.88700 Z5.70068 E1.74550 F2400.00000
G1 X147.84486 Y100.27305 Z5.70104 E0.01771 F2400.00000
G1 X150.56841 Y100.32044 Z5.70292 E0.08989 F2400.00000
G1 X167.38897 Y100.61187 Z5.71449 E0.55516 F2400.00000
G1 X166.48514 Y152.73898 Z5.75034 E1.72045 F2400.00000
G1 X146.94101 Y152.40013 Z5.76378 E0.64505 F2400.00000
G1 X147.84486 Y100.27305 Z5.79963 E1.72045 F2400.00000
G1 X147.47200 Y99.88700 Z5.80000 E0.01771 F2400.00000
G1 X147.36000 Y99.88500 Z5.80000 E0.00361 F2400.00000
; Layers: 82
G0 X147.36000 Y99.88500 Z5.80000 F2400.00000
G1 X150.57899 Y99.94100 Z5.80221 E0.10624 F2400.00000
G1 X167.65800 Y100.23700 Z5.81396 E0.56369 F2400.00000
G1 X166.74100 Y153.12300 Z5.85034 E1.74550 F2400.00000
G1 X146.44299 Y152.77100 Z5.86430 E0.66994 F2400.00000
G1 X147.36000 Y99.88500 Z5.90067 E1.74550 F2400.00000
G1 X147.73286 Y100.27105 Z5.90104 E0.01771 F2400.00000
G1 X150.57241 Y100.32044 Z5.90300 E0.09372 F2400.00000
G1 X167.27198 Y100.60987 Z5.91448 E0.55117 F2400.00000
G1 X166.36813 Y152.73698 Z5.95034 E1.72045 F2400.00000
G1 X146.82902 Y152.39813 Z5.96378 E0.64489 F2400.00000
G1 X147.73286 Y100.27105 Z5.99963 E1.72045 F2400.00000
G1 X147.36000 Y99.88500 Z6.00000 E0.01771 F2400.00000
G1 X147.24699 Y99.88300 Z6.00000 E0.00365 F2400.00000
; Layers: 83
G0 X147.24699 Y99.88300 Z6.00000 F2400.00000
G1 X150.58299 Y99.94100 Z6.00229 E0.11010 F2400.00000
G1 X167.53999 Y100.23500 Z6.01396 E0.55967 F2400.00000
G1 X166.62300 Y153.12100 Z6.05034 E1.74550 F2400.00000
G1 X146.33000 Y152.76900 Z6.06430 E0.66977 F2400.00000
G1 X147.24699 Y99.88300 Z6.10067 E1.74550 F2400.00000
G1 X147.61986 Y100.26904 Z6.10104 E0.01771 F2400.00000
G1 X150.57640 Y100.32044 Z6.10308 E0.09758 F2400.00000
G1 X167.15397 Y100.60786 Z6.11448 E0.54714 F2400.00000
G1 X166.25014 Y152.73498 Z6.15034 E1.72045 F2400.00000
G1 X146.71602 Y152.39614 Z6.16377 E0.64472 F2400.00000
G1 X147.61986 Y100.26904 Z6.19963 E1.72045 F2400.00000
G1 X147.24699 Y99.88300 Z6.20000 E0.01771 F2400.00000
G1 X147.13499 Y99.88100 Z6.20000 E0.00361 F2400.00000
; Layers: 84
G0 X147.13499 Y99.88100 Z6.20000 F2400.00000
G1 X150.58701 Y99.94100 Z6.20237 E0.11393 F2400.00000
G1 X167.42300 Y100.23300 Z6.21396 E0.55567 F2400.00000
G1 X166.50600 Y153.11900 Z6.25034 E1.74550 F2400.00000
G1 X146.21800 Y152.76700 Z6.26429 E0.66960 F2400.00000
G1 X147.13499 Y99.88100 Z6.30068 E1.74550 F2400.00000
G1 X147.50786 Y100.26704 Z6.30104 E0.01771 F2400.00000
G1 X150.58042 Y100.32044 Z6.30316 E0.10141 F2400.00000
G1 X167.03698 Y100.60586 Z6.31448 E0.54315 F2400.00000
G1 X166.13313 Y152.73298 Z6.35034 E1.72045 F2400.00000
G1 X146.60402 Y152.39414 Z6.36377 E0.64456 F2400.00000
G1 X147.50786 Y100.26704 Z6.39963 E1.72045 F2400.00000
G1 X147.13499 Y99.88100 Z6.40000 E0.01771 F2400.00000
G1 X147.02299 Y99.87900 Z6.40000 E0.00361 F2400.00000
; Layers: 85
G0 X147.02299 Y99.87900 Z6.40000 F2400.00000
G1 X150.59100 Y99.94100 Z6.40245 E0.11776 F2400.00000
G1 X167.30600 Y100.23100 Z6.41395 E0.55168 F2400.00000
G1 X166.38800 Y153.11700 Z6.45034 E1.74550 F2400.00000
G1 X146.10500 Y152.76500 Z6.46429 E0.66944 F2400.00000
G1 X147.02299 Y99.87900 Z6.50067 E1.74550 F2400.00000
G1 X147.39585 Y100.26503 Z6.50104 E0.01771 F2400.00000
G1 X150.58441 Y100.32044 Z6.50324 E0.10524 F2400.00000
G1 X166.91997 Y100.60386 Z6.51448 E0.53915 F2400.00000
G1 X166.01514 Y152.73098 Z6.55034 E1.72045 F2400.00000
G1 X146.49102 Y152.39214 Z6.56377 E0.64439 F2400.00000
G1 X147.39585 Y100.26503 Z6.59963 E1.72045 F2400.00000
G1 X147.02299 Y99.87900 Z6.60000 E0.01771 F2400.00000
G1 X146.91000 Y99.87700 Z6.60000 E0.00365 F2400.00000
; Layers: 86
G0 X146.91000 Y99.87700 Z6.60000 F2400.00000
G1 X150.59500 Y99.94100 Z6.60254 E0.12162 F2400.00000
G1 X167.18800 Y100.22900 Z6.61395 E0.54765 F2400.00000
G1 X166.27100 Y153.11501 Z6.65034 E1.74550 F2400.00000
G1 X145.99300 Y152.76300 Z6.66429 E0.66927 F2400.00000
G1 X146.91000 Y99.87700 Z6.70068 E1.74550 F2400.00000
G1 X147.28287 Y100.26303 Z6.70104 E0.01771 F2400.00000
G1 X150.58841 Y100.32044 Z6.70332 E0.10910 F2400.00000
G1 X166.80198 Y100.60185 Z6.71447 E0.53513 F2400.00000
G1 X165.89813 Y152.72898 Z6.75034 E1.72045 F2400.00000
G1 X146.37902 Y152.39014 Z6.76377 E0.64423 F2400.00000
G1 X147.28287 Y100.26303 Z6.79963 E1.72045 F2400.00000
G1 X146.91000 Y99.87700 Z6.80000 E0.01771 F2400.00000
G1 X146.79800 Y99.87500 Z6.80000 E0.00361 F2400.00000
; Layers: 87
G0 X146.79800 Y99.87500 Z6.80000 F2400.00000
G1 X150.59900 Y99.94100 Z6.80262 E0.12545 F2400.00000
G1 X167.07100 Y100.22700 Z6.81395 E0.54366 F2400.00000
G1 X166.15300 Y153.11301 Z6.85034 E1.74550 F2400.00000
G1 X145.88100 Y152.76100 Z6.86429 E0.66908 F2400.00000
G1 X146.79800 Y99.87500 Z6.90068 E1.74550 F2400.00000
G1 X147.17087 Y100.26103 Z6.90104 E0.01771 F2400.00000
G1 X150.59241 Y100.32044 Z6.90340 E0.11293 F2400.00000
G1 X166.68497 Y100.59985 Z6.91447 E0.53113 F2400.00000
G1 X165.78014 Y152.72698 Z6.95034 E1.72045 F2400.00000
G1 X146.26702 Y152.38815 Z6.96376 E0.64403 F2400.00000
G1 X147.17087 Y100.26103 Z6.99963 E1.72045 F2400.00000
G1 X146.79800 Y99.87500 Z7.00000 E0.01771 F2400.00000
G1 X146.68600 Y99.87300 Z7.00000 E0.00361 F2400.00000
; Layers: 88
G0 X146.68600 Y99.87300 Z7.00000 F2400.00000
G1 X150.60300 Y99.94100 Z7.00270 E0.12928 F2400.00000
G1 X166.95300 Y100.22500 Z7.01395 E0.53963 F2400.00000
G1 X166.03600 Y153.11099 Z7.05034 E1.74550 F2400.00000
G1 X145.76801 Y152.75900 Z7.06428 E0.66894 F2400.00000
G1 X146.68600 Y99.87300 Z7.10067 E1.74550 F2400.00000
G1 X147.05886 Y100.25903 Z7.10104 E0.01771 F2400.00000
G1 X150.59641 Y100.32044 Z7.10348 E0.11676 F2400.00000
G1 X166.56698 Y100.59785 Z7.11447 E0.52711 F2400.00000
G1 X165.66313 Y152.72496 Z7.15034 E1.72045 F2400.00000
G1 X146.15403 Y152.38615 Z7.16376 E0.64390 F2400.00000
G1 X147.05886 Y100.25903 Z7.19963 E1.72045 F2400.00000
G1 X146.68600 Y99.87300 Z7.20000 E0.01771 F2400.00000
G1 X146.57300 Y99.87100 Z7.20000 E0.00365 F2400.00000
; Layers: 89
G0 X146.57300 Y99.87100 Z7.20000 F2400.00000
G1 X150.60699 Y99.94100 Z7.20278 E0.13314 F2400.00000
G1 X166.83600 Y100.22300 Z7.21394 E0.53564 F2400.00000
G1 X165.91800 Y153.10899 Z7.25034 E1.74550 F2400.00000
G1 X145.65601 Y152.75700 Z7.26428 E0.66875 F2400.00000
G1 X146.57300 Y99.87100 Z7.30068 E1.74550 F2400.00000
G1 X146.94586 Y100.25703 Z7.30104 E0.01771 F2400.00000
G1 X150.60041 Y100.32044 Z7.30356 E0.12062 F2400.00000
G1 X166.44997 Y100.59585 Z7.31447 E0.52311 F2400.00000
G1 X165.54514 Y152.72296 Z7.35034 E1.72045 F2400.00000
G1 X146.04203 Y152.38415 Z7.36376 E0.64370 F2400.00000
G1 X146.94586 Y100.25703 Z7.39963 E1.72045 F2400.00000
G1 X146.57300 Y99.87100 Z7.40000 E0.01771 F2400.00000
G1 X146.46100 Y99.86900 Z7.40000 E0.00361 F2400.00000
; Layers: 90
G0 X146.46100 Y99.86900 Z7.40000 F2400.00000
G1 X150.61099 Y99.94100 Z7.40286 E0.13697 F2400.00000
G1 X166.71800 Y100.22100 Z7.41394 E0.53161 F2400.00000
G1 X165.80099 Y153.10699 Z7.45034 E1.74550 F2400.00000
G1 X145.54401 Y152.75500 Z7.46428 E0.66858 F2400.00000
G1 X146.46100 Y99.86900 Z7.50068 E1.74550 F2400.00000
G1 X146.83386 Y100.25503 Z7.50104 E0.01771 F2400.00000
G1 X150.60440 Y100.32044 Z7.50364 E0.12445 F2400.00000
G1 X166.33198 Y100.59385 Z7.51446 E0.51909 F2400.00000
G1 X165.42813 Y152.72096 Z7.55034 E1.72045 F2400.00000
G1 X145.93003 Y152.38216 Z7.56376 E0.64353 F2400.00000
G1 X146.83386 Y100.25503 Z7.59963 E1.72045 F2400.00000
G1 X146.46100 Y99.86900 Z7.60000 E0.01771 F2400.00000
G1 X146.34900 Y99.86700 Z7.60000 E0.00361 F2400.00000
; Layers: 91
G0 X146.34900 Y99.86700 Z7.60000 F2400.00000
G1 X150.61501 Y99.94100 Z7.60294 E0.14080 F2400.00000
G1 X166.60100 Y100.21900 Z7.61394 E0.52762 F2400.00000
G1 X165.68401 Y153.10500 Z7.65034 E1.74550 F2400.00000
G1 X145.43100 Y152.75301 Z7.66428 E0.66845 F2400.00000
G1 X146.34900 Y99.86700 Z7.70068 E1.74550 F2400.00000
G1 X146.72186 Y100.25302 Z7.70104 E0.01771 F2400.00000
G1 X150.60841 Y100.32044 Z7.70372 E0.12828 F2400.00000
G1 X166.21498 Y100.59185 Z7.71446 E0.51509 F2400.00000
G1 X165.31114 Y152.71896 Z7.75034 E1.72045 F2400.00000
G1 X145.81703 Y152.38016 Z7.76375 E0.64340 F2400.00000
G1 X146.72186 Y100.25302 Z7.79963 E1.72046 F2400.00000
G1 X146.34900 Y99.86700 Z7.80000 E0.01771 F2400.00000
G1 X146.23599 Y99.86500 Z7.80000 E0.00365 F2400.00000
; Layers: 92
G0 X146.23599 Y99.86500 Z7.80000 F2400.00000
G1 X150.61900 Y99.94100 Z7.80302 E0.14466 F2400.00000
G1 X166.48300 Y100.21700 Z7.81394 E0.52359 F2400.00000
G1 X165.56599 Y153.10300 Z7.85034 E1.74550 F2400.00000
G1 X145.31900 Y152.75101 Z7.86427 E0.66825 F2400.00000
G1 X146.23599 Y99.86500 Z7.90068 E1.74550 F2400.00000
G1 X146.60886 Y100.25102 Z7.90104 E0.01771 F2400.00000
G1 X150.61241 Y100.32044 Z7.90380 E0.13214 F2400.00000
G1 X166.09698 Y100.58984 Z7.91446 E0.51107 F2400.00000
G1 X165.19313 Y152.71696 Z7.95034 E1.72045 F2400.00000
G1 X145.70502 Y152.37816 Z7.96375 E0.64320 F2400.00000
G1 X146.60886 Y100.25102 Z7.99963 E1.72045 F2400.00000
G1 X146.23599 Y99.86500 Z8.00000 E0.01771 F2400.00000
G1 X146.12399 Y99.86300 Z8.00000 E0.00361 F2400.00000
; Layers: 93
G0 X146.12399 Y99.86300 Z8.00000 F2400.00000
G1 X150.62300 Y99.94100 Z8.00310 E0.14849 F2400.00000
G1 X166.36600 Y100.21400 Z8.01393 E0.51960 F2400.00000
G1 X165.44901 Y153.10001 Z8.05034 E1.74550 F2400.00000
G1 X145.20700 Y152.74899 Z8.06427 E0.66809 F2400.00000
G1 X146.12399 Y99.86300 Z8.10068 E1.74550 F2400.00000
G1 X146.49686 Y100.24902 Z8.10104 E0.01771 F2400.00000
G1 X150.61642 Y100.32044 Z8.10388 E0.13597 F2400.00000
G1 X165.97998 Y100.58686 Z8.11446 E0.50707 F2400.00000
G1 X165.07614 Y152.71398 Z8.15034 E1.72045 F2400.00000
G1 X145.59302 Y152.37613 Z8.16375 E0.64304 F2400.00000
G1 X146.49686 Y100.24902 Z8.19963 E1.72045 F2400.00000
G1 X146.12399 Y99.86300 Z8.20000 E0.01771 F2400.00000
G1 X146.01199 Y99.86100 Z8.20000 E0.00361 F2400.00000
; Layers: 94
G0 X146.01199 Y99.86100 Z8.20000 F2400.00000
G1 X150.62700 Y99.94200 Z8.20318 E0.15232 F2400.00000
G1 X166.24800 Y100.21200 Z8.21393 E0.51557 F2400.00000
G1 X165.33099 Y153.09801 Z8.25034 E1.74550 F2400.00000
G1 X145.09399 Y152.74699 Z8.26427 E0.66792 F2400.00000
G1 X146.01199 Y99.86100 Z8.30068 E1.74550 F2400.00000
G1 X146.38485 Y100.24710 Z8.30104 E0.01771 F2400.00000
G1 X150.62039 Y100.32144 Z8.30396 E0.13979 F2400.00000
G1 X165.86198 Y100.58488 Z8.31445 E0.50305 F2400.00000
G1 X164.95813 Y152.71198 Z8.35034 E1.72045 F2400.00000
G1 X145.48002 Y152.37413 Z8.36375 E0.64287 F2400.00000
G1 X146.38485 Y100.24710 Z8.39963 E1.72045 F2400.00000
G1 X146.01199 Y99.86100 Z8.40000 E0.01771 F2400.00000
G1 X145.89900 Y99.85900 Z8.40000 E0.00365 F2400.00000
; Layers: 95
G0 X145.89900 Y99.85900 Z8.40000 F2400.00000
G1 X150.63100 Y99.94200 Z8.40326 E0.15618 F2400.00000
G1 X166.13100 Y100.21000 Z8.41393 E0.51158 F2400.00000
G1 X165.21400 Y153.09599 Z8.45034 E1.74550 F2400.00000
G1 X144.98199 Y152.74500 Z8.46427 E0.66776 F2400.00000
G1 X145.89900 Y99.85900 Z8.50068 E1.74550 F2400.00000
G1 X146.27186 Y100.24510 Z8.50105 E0.01771 F2400.00000
G1 X150.62439 Y100.32144 Z8.50404 E0.14366 F2400.00000
G1 X165.74497 Y100.58288 Z8.51445 E0.49905 F2400.00000
G1 X164.84114 Y152.70997 Z8.55034 E1.72045 F2400.00000
G1 X145.36802 Y152.37213 Z8.56374 E0.64271 F2400.00000
G1 X146.27186 Y100.24510 Z8.59963 E1.72045 F2400.00000
G1 X145.89900 Y99.85900 Z8.60000 E0.01771 F2400.00000
G1 X145.78700 Y99.85800 Z8.60000 E0.00361 F2400.00000
; Layers: 96
G0 X145.78700 Y99.85800 Z8.60000 F2400.00000
G1 X150.63499 Y99.94200 Z8.60334 E0.16001 F2400.00000
G1 X166.01401 Y100.20800 Z8.61393 E0.50758 F2400.00000
G1 X165.09599 Y153.09399 Z8.65034 E1.74550 F2400.00000
G1 X144.87000 Y152.74400 Z8.66426 E0.66756 F2400.00000
G1 X145.78700 Y99.85800 Z8.70068 E1.74550 F2400.00000
G1 X146.15987 Y100.24402 Z8.70105 E0.01771 F2400.00000
G1 X150.62843 Y100.32144 Z8.70412 E0.14748 F2400.00000
G1 X165.62798 Y100.58088 Z8.71445 E0.49506 F2400.00000
G1 X164.72314 Y152.70799 Z8.75034 E1.72045 F2400.00000
G1 X145.25602 Y152.37113 Z8.76374 E0.64251 F2400.00000
G1 X146.15987 Y100.24402 Z8.79963 E1.72045 F2400.00000
G1 X145.78700 Y99.85800 Z8.80000 E0.01771 F2400.00000
G1 X145.67400 Y99.85600 Z8.80000 E0.00365 F2400.00000
; Layers: 97
G0 X145.67400 Y99.85600 Z8.80000 F2400.00000
G1 X150.63901 Y99.94200 Z8.80342 E0.16387 F2400.00000
G1 X165.89600 Y100.20600 Z8.81392 E0.50356 F2400.00000
G1 X164.97900 Y153.09200 Z8.85034 E1.74550 F2400.00000
G1 X144.75700 Y152.74200 Z8.86426 E0.66743 F2400.00000
G1 X145.67400 Y99.85600 Z8.90068 E1.74550 F2400.00000
G1 X146.04686 Y100.24202 Z8.90105 E0.01771 F2400.00000
G1 X150.63244 Y100.32144 Z8.90420 E0.15135 F2400.00000
G1 X165.50997 Y100.57888 Z8.91445 E0.49103 F2400.00000
G1 X164.60614 Y152.70599 Z8.95034 E1.72045 F2400.00000
G1 X145.14303 Y152.36913 Z8.96374 E0.64238 F2400.00000
G1 X146.04686 Y100.24202 Z8.99963 E1.72045 F2400.00000
G1 X145.67400 Y99.85600 Z9.00000 E0.01771 F2400.00000
G1 X145.56200 Y99.85400 Z9.00000 E0.00361 F2400.00000
; Layers: 98
G0 X145.56200 Y99.85400 Z9.00000 F2400.00000
G1 X150.64301 Y99.94200 Z9.00350 E0.16770 F2400.00000
G1 X165.77901 Y100.20400 Z9.01392 E0.49956 F2400.00000
G1 X164.86099 Y153.09000 Z9.05034 E1.74550 F2400.00000
G1 X144.64500 Y152.74001 Z9.06426 E0.66723 F2400.00000
G1 X145.56200 Y99.85400 Z9.10068 E1.74550 F2400.00000
G1 X145.93486 Y100.24001 Z9.10104 E0.01771 F2400.00000
G1 X150.63644 Y100.32144 Z9.10428 E0.15518 F2400.00000
G1 X165.39298 Y100.57688 Z9.11444 E0.48704 F2400.00000
G1 X164.48814 Y152.70398 Z9.15034 E1.72045 F2400.00000
G1 X145.03103 Y152.36713 Z9.16374 E0.64218 F2400.00000
G1 X145.93486 Y100.24001 Z9.19963 E1.72045 F2400.00000
G1 X145.56200 Y99.85400 Z9.20000 E0.01771 F2400.00000
G1 X145.45000 Y99.85200 Z9.20000 E0.00361 F2400.00000
; Layers: 99
G0 X145.45000 Y99.85200 Z9.20000 F2400.00000
G1 X150.64700 Y99.94200 Z9.20358 E0.17153 F2400.00000
G1 X165.66100 Y100.20200 Z9.21392 E0.49554 F2400.00000
G1 X164.74400 Y153.08800 Z9.25034 E1.74550 F2400.00000
G1 X144.53200 Y152.73801 Z9.26426 E0.66710 F2400.00000
G1 X145.45000 Y99.85200 Z9.30068 E1.74550 F2400.00000
G1 X145.82285 Y100.23801 Z9.30104 E0.01771 F2400.00000
G1 X150.64043 Y100.32144 Z9.30436 E0.15900 F2400.00000
G1 X165.27497 Y100.57488 Z9.31444 E0.48301 F2400.00000
G1 X164.37114 Y152.70198 Z9.35034 E1.72045 F2400.00000
G1 X144.91803 Y152.36513 Z9.36373 E0.64205 F2400.00000
G1 X145.82285 Y100.23801 Z9.39963 E1.72045 F2400.00000
G1 X145.45000 Y99.85200 Z9.40000 E0.01771 F2400.00000
G1 X145.33701 Y99.85000 Z9.40000 E0.00365 F2400.00000
; Layers: 100
G0 X145.33701 Y99.85000 Z9.40000 F2400.00000
G1 X150.65100 Y99.94200 Z9.40366 E0.17539 F2400.00000
G1 X165.54401 Y100.20000 Z9.41392 E0.49154 F2400.00000
G1 X164.62601 Y153.08600 Z9.45034 E1.74550 F2400.00000
G1 X144.42000 Y152.73599 Z9.46425 E0.66690 F2400.00000
G1 X145.33701 Y99.85000 Z9.50068 E1.74550 F2400.00000
G1 X145.70987 Y100.23601 Z9.50105 E0.01771 F2400.00000
G1 X150.64443 Y100.32144 Z9.50444 E0.16286 F2400.00000
G1 X165.15798 Y100.57287 Z9.51444 E0.47902 F2400.00000
G1 X164.25315 Y152.69998 Z9.55034 E1.72045 F2400.00000
G1 X144.80602 Y152.36312 Z9.56373 E0.64185 F2400.00000
G1 X145.70987 Y100.23601 Z9.59963 E1.72045 F2400.00000
G1 X145.33701 Y99.85000 Z9.60000 E0.01771 F2400.00000
; --- Helical -> LbL Transition Wedge (extrude 1 -> 0) ---
G1 X150.65100 Y99.94200 Z9.60000 E0.17218 F2400.00000
G1 X165.54401 Y100.20000 Z9.60000 E0.45734 F2400.00000
G1 X164.62601 Y153.08600 Z9.60000 E1.30617 F2400.00000
G1 X144.42000 Y152.73599 Z9.60000 E0.45264 F2400.00000
G1 X145.33701 Y99.85000 Z9.60000 E0.86685 F2400.00000
G1 X145.70987 Y100.23601 Z9.60000 E0.00876 F2400.00000
G1 X150.64443 Y100.32144 Z9.60000 E0.07781 F2400.00000
G1 X165.15798 Y100.57287 Z9.60000 E0.20493 F2400.00000
G1 X164.25315 Y152.69998 Z9.60000 E0.42720 F2400.00000
G1 X144.80602 Y152.36312 Z9.60000 E0.11640 F2400.00000
G1 X145.70987 Y100.23601 Z9.60000 E0.00318 F2400.00000
G0 X145.33701 Y99.85000 Z9.60000 F2400.00000
G1 X145.22501 Y99.84800 Z9.60000 E0.00361 F2400.00000
; Layers: 101
G0 X145.22501 Y99.84800 Z9.80000 F2400.00000
G1 X150.65500 Y99.94200 Z9.80000 E0.17922 F2400.00000
G1 X165.42599 Y100.19800 Z9.80000 E0.48752 F2400.00000
G1 X164.50900 Y153.08400 Z9.80000 E1.74550 F2400.00000
G1 X144.30800 Y152.73399 Z9.80000 E0.66673 F2400.00000
G1 X145.22501 Y99.84800 Z9.80000 E1.74550 F2400.00000
G1 X145.59787 Y100.23401 Z9.80000 E0.01771 F2400.00000
G1 X150.64843 Y100.32144 Z9.80000 E0.16669 F2400.00000
G1 X165.03997 Y100.57086 Z9.80000 E0.47499 F2400.00000
G1 X164.13614 Y152.69798 Z9.80000 E1.72045 F2400.00000
G1 X144.69402 Y152.36112 Z9.80000 E0.64169 F2400.00000
G1 X145.59787 Y100.23401 Z9.80000 E1.72045 F2400.00000
G1 X145.22501 Y99.84800 Z9.80000 E0.01771 F2400.00000
G1 X145.11301 Y99.84600 Z9.80000 E0.00361 F2400.00000
; Layers: 102
G0 X145.11301 Y99.84600 Z10.00000 F2400.00000
G1 X150.65900 Y99.94200 Z10.00000 E0.18305 F2400.00000
G1 X165.30901 Y100.19600 Z10.00000 E0.48352 F2400.00000
G1 X164.39200 Y153.08200 Z10.00000 E1.74550 F2400.00000
G1 X144.19501 Y152.73199 Z10.00000 E0.66660 F2400.00000
G1 X145.11301 Y99.84600 Z10.00000 E1.74550 F2400.00000
G1 X145.48586 Y100.23201 Z10.00000 E0.01771 F2400.00000
G1 X150.65242 Y100.32144 Z10.00000 E0.17052 F2400.00000
G1 X164.92298 Y100.56886 Z10.00000 E0.47100 F2400.00000
G1 X164.01913 Y152.69598 Z10.00000 E1.72045 F2400.00000
G1 X144.58104 Y152.35913 Z10.00000 E0.64155 F2400.00000
G1 X145.48586 Y100.23201 Z10.00000 E1.72045 F2400.00000
G1 X145.11301 Y99.84600 Z10.00000 E0.01771 F2400.00000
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
G1 X114.06098 Y99.68685 Z10.00000 E0.01771 F2400.00000
G1 X113.15714 Y151.81397 Z10.00000 E1.72045 F2400.00000
G1 X91.05102 Y151.43014 Z10.00000 E0.72961 F2400.00000
G1 X91.95486 Y99.30303 Z10.00000 E1.72045 F2400.00000
G1 X105.40441 Y99.53644 Z10.00000 E0.44390 F2400.00000
G1 X114.06098 Y99.68685 Z10.00000 E0.28571 F2400.00000
G1 X114.44700 Y99.31400 Z10.00000 E0.01771 F2400.00000
G1 X114.56500 Y99.31600 Z10.00000 E0.00380 F2400.00000
; Layers: 105
G0 X114.56500 Y99.31600 Z10.20000 F2400.00000
G1 X113.64700 Y152.20200 Z10.20000 E1.74550 F2400.00000
G1 X90.78500 Y151.80499 Z10.20000 E0.75456 F2400.00000
G1 X91.70200 Y98.91900 Z10.20000 E1.74550 F2400.00000
G1 X105.34100 Y99.15600 Z10.20000 E0.45015 F2400.00000
G1 X114.56500 Y99.31600 Z10.20000 E0.30444 F2400.00000
G1 X114.17897 Y99.68886 Z10.20000 E0.01771 F2400.00000
G1 X113.27415 Y151.81596 Z10.20000 E1.72045 F2400.00000
G1 X91.17103 Y151.43214 Z10.20000 E0.72951 F2400.00000
G1 X92.07487 Y99.30504 Z10.20000 E1.72045 F2400.00000
G1 X105.33442 Y99.53544 Z10.20000 E0.43763 F2400.00000
G1 X114.17897 Y99.68886 Z10.20000 E0.29191 F2400.00000
G1 X114.56500 Y99.31600 Z10.20000 E0.01771 F2400.00000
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
G1 X145.37286 Y100.23001 Z10.20000 E0.01771 F2400.00000
G1 X150.65642 Y100.32144 Z10.20000 E0.17438 F2400.00000
G1 X164.80497 Y100.56686 Z10.20000 E0.46697 F2400.00000
G1 X163.90114 Y152.69398 Z10.20000 E1.72045 F2400.00000
G1 X144.46901 Y152.35713 Z10.20000 E0.64136 F2400.00000
G1 X145.37286 Y100.23001 Z10.20000 E1.72045 F2400.00000
G1 X145.00000 Y99.84400 Z10.20000 E0.01771 F2400.00000
G1 X144.88800 Y99.84200 Z10.20000 E0.00361 F2400.00000
; Layers: 108
G0 X144.88800 Y99.84200 Z10.40000 F2400.00000
G1 X150.66701 Y99.94200 Z10.40000 E0.19074 F2400.00000
G1 X165.07401 Y100.19200 Z10.40000 E0.47550 F2400.00000
G1 X164.15700 Y153.07800 Z10.40000 E1.74550 F2400.00000
G1 X143.97099 Y152.72800 Z10.40000 E0.66624 F2400.00000
G1 X144.88800 Y99.84200 Z10.40000 E1.74550 F2400.00000
G1 X145.26086 Y100.22801 Z10.40000 E0.01771 F2400.00000
G1 X150.66043 Y100.32144 Z10.40000 E0.17821 F2400.00000
G1 X164.68798 Y100.56486 Z10.40000 E0.46298 F2400.00000
G1 X163.78413 Y152.69198 Z10.40000 E1.72045 F2400.00000
G1 X144.35702 Y152.35513 Z10.40000 E0.64119 F2400.00000
G1 X145.26086 Y100.22801 Z10.40000 E1.72045 F2400.00000
G1 X144.88800 Y99.84200 Z10.40000 E0.01771 F2400.00000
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
G1 X114.29598 Y99.69087 Z10.40000 E0.01771 F2400.00000
G1 X113.39214 Y151.81798 Z10.40000 E1.72045 F2400.00000
G1 X91.29003 Y151.43513 Z10.40000 E0.72948 F2400.00000
G1 X92.19486 Y99.30801 Z10.40000 E1.72045 F2400.00000
G1 X105.26543 Y99.53444 Z10.40000 E0.43139 F2400.00000
G1 X114.29598 Y99.69087 Z10.40000 E0.29805 F2400.00000
G1 X114.68200 Y99.31800 Z10.40000 E0.01771 F2400.00000
G1 X114.79900 Y99.32000 Z10.40000 E0.00377 F2400.00000
; Layers: 111
G0 X114.79900 Y99.32000 Z10.60000 F2400.00000
G1 X113.88200 Y152.20599 Z10.60000 E1.74550 F2400.00000
G1 X91.02400 Y151.81000 Z10.60000 E0.75443 F2400.00000
G1 X91.94100 Y98.92400 Z10.60000 E1.74550 F2400.00000
G1 X105.20200 Y99.15400 Z10.60000 E0.43768 F2400.00000
G1 X114.79900 Y99.32000 Z10.60000 E0.31675 F2400.00000
G1 X114.41298 Y99.69288 Z10.60000 E0.01771 F2400.00000
G1 X113.50914 Y151.81998 Z10.60000 E1.72045 F2400.00000
G1 X91.41002 Y151.43713 Z10.60000 E0.72938 F2400.00000
G1 X92.31387 Y99.31003 Z10.60000 E1.72045 F2400.00000
G1 X105.19543 Y99.53344 Z10.60000 E0.42516 F2400.00000
G1 X114.41298 Y99.69288 Z10.60000 E0.30422 F2400.00000
G1 X114.79900 Y99.32000 Z10.60000 E0.01771 F2400.00000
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
G1 X145.14886 Y100.22600 Z10.60000 E0.01771 F2400.00000
G1 X150.66542 Y100.32144 Z10.60000 E0.18207 F2400.00000
G1 X164.56997 Y100.56286 Z10.60000 E0.45892 F2400.00000
G1 X163.66614 Y152.68998 Z10.60000 E1.72045 F2400.00000
G1 X144.24403 Y152.35314 Z10.60000 E0.64103 F2400.00000
G1 X145.14886 Y100.22600 Z10.60000 E1.72045 F2400.00000
G1 X144.77600 Y99.84000 Z10.60000 E0.01771 F2400.00000
G1 X144.66299 Y99.83800 Z10.60000 E0.00365 F2400.00000
; Layers: 114
G0 X144.66299 Y99.83800 Z10.80000 F2400.00000
G1 X150.67599 Y99.94200 Z10.80000 E0.19846 F2400.00000
G1 X164.83900 Y100.18800 Z10.80000 E0.46745 F2400.00000
G1 X163.92200 Y153.07401 Z10.80000 E1.74550 F2400.00000
G1 X143.74600 Y152.72400 Z10.80000 E0.66591 F2400.00000
G1 X144.66299 Y99.83800 Z10.80000 E1.74550 F2400.00000
G1 X145.03586 Y100.22400 Z10.80000 E0.01771 F2400.00000
G1 X150.66942 Y100.32144 Z10.80000 E0.18594 F2400.00000
G1 X164.45298 Y100.56086 Z10.80000 E0.45493 F2400.00000
G1 X163.54913 Y152.68798 Z10.80000 E1.72045 F2400.00000
G1 X144.13202 Y152.35114 Z10.80000 E0.64086 F2400.00000
G1 X145.03586 Y100.22400 Z10.80000 E1.72045 F2400.00000
G1 X144.66299 Y99.83800 Z10.80000 E0.01771 F2400.00000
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
G1 X114.53098 Y99.69485 Z10.80000 E0.01771 F2400.00000
G1 X113.62714 Y151.82198 Z10.80000 E1.72045 F2400.00000
G1 X91.53002 Y151.43913 Z10.80000 E0.72931 F2400.00000
G1 X92.43386 Y99.31201 Z10.80000 E1.72045 F2400.00000
G1 X105.12643 Y99.53144 Z10.80000 E0.41892 F2400.00000
G1 X114.53098 Y99.69485 Z10.80000 E0.31040 F2400.00000
G1 X114.91700 Y99.32200 Z10.80000 E0.01771 F2400.00000
G1 X115.03400 Y99.32400 Z10.80000 E0.00377 F2400.00000
; Layers: 117
G0 X115.03400 Y99.32400 Z11.00000 F2400.00000
G1 X114.11700 Y152.21001 Z11.00000 E1.74550 F2400.00000
G1 X91.26400 Y151.81400 Z11.00000 E0.75426 F2400.00000
G1 X92.18100 Y98.92800 Z11.00000 E1.74550 F2400.00000
G1 X105.06300 Y99.15100 Z11.00000 E0.42517 F2400.00000
G1 X115.03400 Y99.32400 Z11.00000 E0.32909 F2400.00000
G1 X114.64797 Y99.69686 Z11.00000 E0.01771 F2400.00000
G1 X113.74413 Y151.82399 Z11.00000 E1.72045 F2400.00000
G1 X91.65002 Y151.44113 Z11.00000 E0.72922 F2400.00000
G1 X92.55386 Y99.31401 Z11.00000 E1.72045 F2400.00000
G1 X105.05643 Y99.53044 Z11.00000 E0.41265 F2400.00000
G1 X114.64797 Y99.69686 Z11.00000 E0.31657 F2400.00000
G1 X115.03400 Y99.32400 Z11.00000 E0.01771 F2400.00000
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
G1 X144.92386 Y100.22200 Z11.00000 E0.01771 F2400.00000
G1 X150.67341 Y100.32144 Z11.00000 E0.18976 F2400.00000
G1 X164.33597 Y100.55885 Z11.00000 E0.45093 F2400.00000
G1 X163.43114 Y152.68598 Z11.00000 E1.72045 F2400.00000
G1 X144.02002 Y152.34914 Z11.00000 E0.64066 F2400.00000
G1 X144.92386 Y100.22200 Z11.00000 E1.72045 F2400.00000
G1 X144.55099 Y99.83600 Z11.00000 E0.01771 F2400.00000
G1 X144.43900 Y99.83400 Z11.00000 E0.00361 F2400.00000
; Layers: 120
G0 X144.43900 Y99.83400 Z11.20000 F2400.00000
G1 X150.68401 Y99.94200 Z11.20000 E0.20612 F2400.00000
G1 X164.60400 Y100.18400 Z11.20000 E0.45943 F2400.00000
G1 X163.68700 Y153.07001 Z11.20000 E1.74550 F2400.00000
G1 X143.52100 Y152.72000 Z11.20000 E0.66558 F2400.00000
G1 X144.43900 Y99.83400 Z11.20000 E1.74550 F2400.00000
G1 X144.81185 Y100.22000 Z11.20000 E0.01771 F2400.00000
G1 X150.67743 Y100.32144 Z11.20000 E0.19359 F2400.00000
G1 X164.21798 Y100.55684 Z11.20000 E0.44691 F2400.00000
G1 X163.31413 Y152.68398 Z11.20000 E1.72045 F2400.00000
G1 X143.90703 Y152.34714 Z11.20000 E0.64053 F2400.00000
G1 X144.81185 Y100.22000 Z11.20000 E1.72045 F2400.00000
G1 X144.43900 Y99.83400 Z11.20000 E0.01771 F2400.00000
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
G1 X114.76597 Y99.69887 Z11.20000 E0.01771 F2400.00000
G1 X113.86114 Y151.82599 Z11.20000 E1.72045 F2400.00000
G1 X91.76903 Y151.44313 Z11.20000 E0.72915 F2400.00000
G1 X92.67386 Y99.31602 Z11.20000 E1.72045 F2400.00000
G1 X104.98743 Y99.52944 Z11.20000 E0.40641 F2400.00000
G1 X114.76597 Y99.69887 Z11.20000 E0.32274 F2400.00000
G1 X115.15200 Y99.32600 Z11.20000 E0.01771 F2400.00000
G1 X115.26900 Y99.32800 Z11.20000 E0.00377 F2400.00000
; Layers: 123
G0 X115.26900 Y99.32800 Z11.40000 F2400.00000
G1 X114.35200 Y152.21400 Z11.40000 E1.74550 F2400.00000
G1 X91.50300 Y151.81799 Z11.40000 E0.75413 F2400.00000
G1 X92.42000 Y98.93200 Z11.40000 E1.74550 F2400.00000
G1 X104.92500 Y99.14900 Z11.40000 E0.41273 F2400.00000
G1 X115.26900 Y99.32800 Z11.40000 E0.34140 F2400.00000
G1 X114.88297 Y99.70088 Z11.40000 E0.01771 F2400.00000
G1 X113.97913 Y151.82799 Z11.40000 E1.72045 F2400.00000
G1 X91.88902 Y151.44513 Z11.40000 E0.72908 F2400.00000
G1 X92.79286 Y99.31803 Z11.40000 E1.72045 F2400.00000
G1 X104.91843 Y99.52845 Z11.40000 E0.40020 F2400.00000
G1 X114.88297 Y99.70088 Z11.40000 E0.32888 F2400.00000
G1 X115.26900 Y99.32800 Z11.40000 E0.01771 F2400.00000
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
G1 X144.69887 Y100.21806 Z11.40000 E0.01771 F2400.00000
G1 X150.68141 Y100.32244 Z11.40000 E0.19745 F2400.00000
G1 X164.10097 Y100.55487 Z11.40000 E0.44291 F2400.00000
G1 X163.19614 Y152.68196 Z11.40000 E1.72045 F2400.00000
G1 X143.79502 Y152.34515 Z11.40000 E0.64033 F2400.00000
G1 X144.69887 Y100.21806 Z11.40000 E1.72045 F2400.00000
G1 X144.32600 Y99.83200 Z11.40000 E0.01771 F2400.00000
G1 X144.21400 Y99.83000 Z11.40000 E0.00361 F2400.00000
; Layers: 126
G0 X144.21400 Y99.83000 Z11.60000 F2400.00000
G1 X150.69200 Y99.94300 Z11.60000 E0.21381 F2400.00000
G1 X164.36900 Y100.18000 Z11.60000 E0.45141 F2400.00000
G1 X163.45200 Y153.06599 Z11.60000 E1.74550 F2400.00000
G1 X143.29700 Y152.71600 Z11.60000 E0.66522 F2400.00000
G1 X144.21400 Y99.83000 Z11.60000 E1.74550 F2400.00000
G1 X144.58687 Y100.21606 Z11.60000 E0.01771 F2400.00000
G1 X150.68540 Y100.32244 Z11.60000 E0.20128 F2400.00000
G1 X163.98298 Y100.55287 Z11.60000 E0.43889 F2400.00000
G1 X163.07913 Y152.67996 Z11.60000 E1.72045 F2400.00000
G1 X143.68302 Y152.34315 Z11.60000 E0.64017 F2400.00000
G1 X144.58687 Y100.21606 Z11.60000 E1.72045 F2400.00000
G1 X144.21400 Y99.83000 Z11.60000 E0.01771 F2400.00000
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
G1 X114.99998 Y99.70289 Z11.60000 E0.01771 F2400.00000
G1 X114.09614 Y151.82998 Z11.60000 E1.72045 F2400.00000
G1 X92.00902 Y151.44714 Z11.60000 E0.72898 F2400.00000
G1 X92.91286 Y99.32003 Z11.60000 E1.72045 F2400.00000
G1 X104.84843 Y99.52745 Z11.60000 E0.39393 F2400.00000
G1 X114.99998 Y99.70289 Z11.60000 E0.33505 F2400.00000
G1 X115.38600 Y99.33000 Z11.60000 E0.01771 F2400.00000
G1 X115.50400 Y99.33200 Z11.60000 E0.00380 F2400.00000
; Layers: 129
G0 X115.50400 Y99.33200 Z11.80000 F2400.00000
G1 X114.58600 Y152.21800 Z11.80000 E1.74550 F2400.00000
G1 X91.74300 Y151.82201 Z11.80000 E0.75393 F2400.00000
G1 X92.66000 Y98.93600 Z11.80000 E1.74550 F2400.00000
G1 X104.78600 Y99.14600 Z11.80000 E0.40022 F2400.00000
G1 X115.50400 Y99.33200 Z11.80000 E0.35375 F2400.00000
G1 X115.11797 Y99.70486 Z11.80000 E0.01771 F2400.00000
G1 X114.21314 Y151.83198 Z11.80000 E1.72045 F2400.00000
G1 X92.12902 Y151.44914 Z11.80000 E0.72889 F2400.00000
G1 X93.03287 Y99.32201 Z11.80000 E1.72045 F2400.00000
G1 X104.77943 Y99.52545 Z11.80000 E0.38769 F2400.00000
G1 X115.11797 Y99.70486 Z11.80000 E0.34122 F2400.00000
G1 X115.50400 Y99.33200 Z11.80000 E0.01771 F2400.00000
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
G1 X144.47386 Y100.21406 Z11.80000 E0.01771 F2400.00000
G1 X150.68940 Y100.32244 Z11.80000 E0.20514 F2400.00000
G1 X163.86597 Y100.55087 Z11.80000 E0.43489 F2400.00000
G1 X162.96114 Y152.67796 Z11.80000 E1.72045 F2400.00000
G1 X143.57003 Y152.34115 Z11.80000 E0.64000 F2400.00000
G1 X144.47386 Y100.21406 Z11.80000 E1.72045 F2400.00000
G1 X144.10100 Y99.82800 Z11.80000 E0.01771 F2400.00000
G1 X143.98900 Y99.82600 Z11.80000 E0.00361 F2400.00000
; Layers: 132
G0 X143.98900 Y99.82600 Z12.00000 F2400.00000
G1 X150.70000 Y99.94300 Z12.00000 E0.22150 F2400.00000
G1 X164.13400 Y100.17600 Z12.00000 E0.44339 F2400.00000
G1 X163.21700 Y153.06200 Z12.00000 E1.74550 F2400.00000
G1 X143.07201 Y152.71201 Z12.00000 E0.66488 F2400.00000
G1 X143.98900 Y99.82600 Z12.00000 E1.74550 F2400.00000
G1 X144.36186 Y100.21205 Z12.00000 E0.01771 F2400.00000
G1 X150.69340 Y100.32244 Z12.00000 E0.20897 F2400.00000
G1 X163.74798 Y100.54886 Z12.00000 E0.43087 F2400.00000
G1 X162.84413 Y152.67596 Z12.00000 E1.72045 F2400.00000
G1 X143.45803 Y152.33915 Z12.00000 E0.63984 F2400.00000
G1 X144.36186 Y100.21205 Z12.00000 E1.72045 F2400.00000
G1 X143.98900 Y99.82600 Z12.00000 E0.01771 F2400.00000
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
G1 X115.23498 Y99.70687 Z12.00000 E0.01771 F2400.00000
G1 X114.33114 Y151.83398 Z12.00000 E1.72045 F2400.00000
G1 X92.24803 Y151.45114 Z12.00000 E0.72885 F2400.00000
G1 X93.15286 Y99.32403 Z12.00000 E1.72045 F2400.00000
G1 X104.70943 Y99.52444 Z12.00000 E0.38142 F2400.00000
G1 X115.23498 Y99.70687 Z12.00000 E0.34740 F2400.00000
G1 X115.62100 Y99.33400 Z12.00000 E0.01771 F2400.00000
G1 X115.73800 Y99.33600 Z12.00000 E0.00377 F2400.00000
; Layers: 135
G0 X115.73800 Y99.33600 Z12.20000 F2400.00000
G1 X114.82100 Y152.22200 Z12.20000 E1.74550 F2400.00000
G1 X91.98200 Y151.82600 Z12.20000 E0.75380 F2400.00000
G1 X92.89900 Y98.94000 Z12.20000 E1.74550 F2400.00000
G1 X104.64700 Y99.14400 Z12.20000 E0.38774 F2400.00000
G1 X115.73800 Y99.33600 Z12.20000 E0.36606 F2400.00000
G1 X115.35198 Y99.70887 Z12.20000 E0.01771 F2400.00000
G1 X114.44814 Y151.83598 Z12.20000 E1.72045 F2400.00000
G1 X92.36802 Y151.45314 Z12.20000 E0.72875 F2400.00000
G1 X93.27187 Y99.32603 Z12.20000 E1.72045 F2400.00000
G1 X104.64042 Y99.52344 Z12.20000 E0.37522 F2400.00000
G1 X115.35198 Y99.70887 Z12.20000 E0.35353 F2400.00000
G1 X115.73800 Y99.33600 Z12.20000 E0.01771 F2400.00000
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
G1 X144.24985 Y100.21005 Z12.20000 E0.01771 F2400.00000
G1 X150.69740 Y100.32244 Z12.20000 E0.21280 F2400.00000
G1 X163.63098 Y100.54686 Z12.20000 E0.42687 F2400.00000
G1 X162.72714 Y152.67396 Z12.20000 E1.72045 F2400.00000
G1 X143.34503 Y152.33716 Z12.20000 E0.63971 F2400.00000
G1 X144.24985 Y100.21005 Z12.20000 E1.72045 F2400.00000
G1 X143.87700 Y99.82400 Z12.20000 E0.01771 F2400.00000
G1 X143.76401 Y99.82200 Z12.20000 E0.00365 F2400.00000
; Layers: 138
G0 X143.76401 Y99.82200 Z12.40000 F2400.00000
G1 X150.70799 Y99.94300 Z12.40000 E0.22919 F2400.00000
G1 X163.89900 Y100.17200 Z12.40000 E0.43537 F2400.00000
G1 X162.98199 Y153.05800 Z12.40000 E1.74550 F2400.00000
G1 X142.84700 Y152.70799 Z12.40000 E0.66456 F2400.00000
G1 X143.76401 Y99.82200 Z12.40000 E1.74550 F2400.00000
G1 X144.13687 Y100.20805 Z12.40000 E0.01771 F2400.00000
G1 X150.70139 Y100.32244 Z12.40000 E0.21666 F2400.00000
G1 X163.51298 Y100.54485 Z12.40000 E0.42285 F2400.00000
G1 X162.60913 Y152.67196 Z12.40000 E1.72045 F2400.00000
G1 X143.23302 Y152.33515 Z12.40000 E0.63951 F2400.00000
G1 X144.13687 Y100.20805 Z12.40000 E1.72045 F2400.00000
G1 X143.76401 Y99.82200 Z12.40000 E0.01771 F2400.00000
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
G1 X115.46997 Y99.71088 Z12.40000 E0.01771 F2400.00000
G1 X114.56515 Y151.83798 Z12.40000 E1.72045 F2400.00000
G1 X92.48802 Y151.45514 Z12.40000 E0.72865 F2400.00000
G1 X93.39186 Y99.32804 Z12.40000 E1.72045 F2400.00000
G1 X104.57042 Y99.52244 Z12.40000 E0.36895 F2400.00000
G1 X115.46997 Y99.71088 Z12.40000 E0.35974 F2400.00000
G1 X115.85600 Y99.33800 Z12.40000 E0.01771 F2400.00000
G1 X115.97300 Y99.34000 Z12.40000 E0.00377 F2400.00000
; Layers: 141
G0 X115.97300 Y99.34000 Z12.60000 F2400.00000
G1 X115.05600 Y152.22600 Z12.60000 E1.74550 F2400.00000
G1 X92.22200 Y151.83000 Z12.60000 E0.75364 F2400.00000
G1 X93.13900 Y98.94400 Z12.60000 E1.74550 F2400.00000
G1 X104.50800 Y99.14200 Z12.60000 E0.37523 F2400.00000
G1 X115.97300 Y99.34000 Z12.60000 E0.37840 F2400.00000
G1 X115.58698 Y99.71289 Z12.60000 E0.01771 F2400.00000
G1 X114.68314 Y151.83997 Z12.60000 E1.72045 F2400.00000
G1 X92.60802 Y151.45714 Z12.60000 E0.72859 F2400.00000
G1 X93.51186 Y99.33005 Z12.60000 E1.72045 F2400.00000
G1 X104.50142 Y99.52144 Z12.60000 E0.36271 F2400.00000
G1 X115.58698 Y99.71289 Z12.60000 E0.36588 F2400.00000
G1 X115.97300 Y99.34000 Z12.60000 E0.01771 F2400.00000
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
G1 X144.02486 Y100.20700 Z12.60000 E0.01771 F2400.00000
G1 X150.70543 Y100.32244 Z12.60000 E0.22049 F2400.00000
G1 X163.39598 Y100.54285 Z12.60000 E0.41885 F2400.00000
G1 X162.49214 Y152.66998 Z12.60000 E1.72045 F2400.00000
G1 X143.12102 Y152.33414 Z12.60000 E0.63934 F2400.00000
G1 X144.02486 Y100.20700 Z12.60000 E1.72045 F2400.00000
G1 X143.65199 Y99.82100 Z12.60000 E0.01771 F2400.00000
G1 X143.53999 Y99.81900 Z12.60000 E0.00361 F2400.00000
; Layers: 144
G0 X143.53999 Y99.81900 Z12.80000 F2400.00000
G1 X150.71600 Y99.94300 Z12.80000 E0.23684 F2400.00000
G1 X163.66400 Y100.16800 Z12.80000 E0.42735 F2400.00000
G1 X162.74699 Y153.05400 Z12.80000 E1.74550 F2400.00000
G1 X142.62199 Y152.70500 Z12.80000 E0.66422 F2400.00000
G1 X143.53999 Y99.81900 Z12.80000 E1.74550 F2400.00000
G1 X143.91285 Y100.20500 Z12.80000 E0.01771 F2400.00000
G1 X150.70943 Y100.32244 Z12.80000 E0.22432 F2400.00000
G1 X163.27798 Y100.54085 Z12.80000 E0.41482 F2400.00000
G1 X162.37413 Y152.66798 Z12.80000 E1.72045 F2400.00000
G1 X143.00802 Y152.33214 Z12.80000 E0.63918 F2400.00000
G1 X143.91285 Y100.20500 Z12.80000 E1.72045 F2400.00000
G1 X143.53999 Y99.81900 Z12.80000 E0.01771 F2400.00000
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
G1 X115.70497 Y99.71487 Z12.80000 E0.01771 F2400.00000
G1 X114.80014 Y151.84197 Z12.80000 E1.72045 F2400.00000
G1 X92.72703 Y151.45914 Z12.80000 E0.72852 F2400.00000
G1 X93.63186 Y99.33203 Z12.80000 E1.72045 F2400.00000
G1 X104.43142 Y99.51944 Z12.80000 E0.35644 F2400.00000
G1 X115.70497 Y99.71487 Z12.80000 E0.37208 F2400.00000
G1 X116.09100 Y99.34200 Z12.80000 E0.01771 F2400.00000
G1 X116.20800 Y99.34500 Z12.80000 E0.00377 F2400.00000
; Layers: 147
G0 X116.20800 Y99.34500 Z13.00000 F2400.00000
G1 X115.29100 Y152.23100 Z13.00000 E1.74550 F2400.00000
G1 X92.46100 Y151.83501 Z13.00000 E0.75350 F2400.00000
G1 X93.37800 Y98.94900 Z13.00000 E1.74550 F2400.00000
G1 X104.36900 Y99.13900 Z13.00000 E0.36276 F2400.00000
G1 X116.20800 Y99.34500 Z13.00000 E0.39075 F2400.00000
G1 X115.82198 Y99.71784 Z13.00000 E0.01771 F2400.00000
G1 X114.91814 Y151.84498 Z13.00000 E1.72045 F2400.00000
G1 X92.84702 Y151.46215 Z13.00000 E0.72846 F2400.00000
G1 X93.75086 Y99.33500 Z13.00000 E1.72045 F2400.00000
G1 X104.36242 Y99.51844 Z13.00000 E0.35023 F2400.00000
G1 X115.82198 Y99.71784 Z13.00000 E0.37822 F2400.00000
G1 X116.20800 Y99.34500 Z13.00000 E0.01771 F2400.00000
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
G1 X143.79987 Y100.20300 Z13.00000 E0.01771 F2400.00000
G1 X150.71343 Y100.32244 Z13.00000 E0.22818 F2400.00000
G1 X163.16098 Y100.53885 Z13.00000 E0.41083 F2400.00000
G1 X162.25714 Y152.66598 Z13.00000 E1.72045 F2400.00000
G1 X142.89602 Y152.33014 Z13.00000 E0.63901 F2400.00000
G1 X143.79987 Y100.20300 Z13.00000 E1.72045 F2400.00000
G1 X143.42700 Y99.81700 Z13.00000 E0.01771 F2400.00000
G1 X143.31500 Y99.81500 Z13.00000 E0.00361 F2400.00000
; Layers: 150
G0 X143.31500 Y99.81500 Z13.20000 F2400.00000
G1 X150.72400 Y99.94300 Z13.20000 E0.24453 F2400.00000
G1 X163.42999 Y100.16400 Z13.20000 E0.41936 F2400.00000
G1 X162.51199 Y153.05000 Z13.20000 E1.74550 F2400.00000
G1 X142.39799 Y152.70100 Z13.20000 E0.66386 F2400.00000
G1 X143.31500 Y99.81500 Z13.20000 E1.74550 F2400.00000
G1 X143.68787 Y100.20100 Z13.20000 E0.01771 F2400.00000
G1 X150.71742 Y100.32244 Z13.20000 E0.23201 F2400.00000
G1 X163.04396 Y100.53684 Z13.20000 E0.40684 F2400.00000
G1 X162.13914 Y152.66398 Z13.20000 E1.72045 F2400.00000
G1 X142.78402 Y152.32814 Z13.20000 E0.63882 F2400.00000
G1 X143.68787 Y100.20100 Z13.20000 E1.72045 F2400.00000
G1 X143.31500 Y99.81500 Z13.20000 E0.01771 F2400.00000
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
G1 X115.93898 Y99.71985 Z13.20000 E0.01771 F2400.00000
G1 X115.03513 Y151.84698 Z13.20000 E1.72045 F2400.00000
G1 X92.96702 Y151.46415 Z13.20000 E0.72836 F2400.00000
G1 X93.87087 Y99.33701 Z13.20000 E1.72045 F2400.00000
G1 X104.29342 Y99.51744 Z13.20000 E0.34400 F2400.00000
G1 X115.93898 Y99.71985 Z13.20000 E0.38436 F2400.00000
G1 X116.32500 Y99.34700 Z13.20000 E0.01771 F2400.00000
G1 X116.44300 Y99.34900 Z13.20000 E0.00380 F2400.00000
; Layers: 153
G0 X116.44300 Y99.34900 Z13.40000 F2400.00000
G1 X115.52500 Y152.23500 Z13.40000 E1.74550 F2400.00000
G1 X92.70100 Y151.83900 Z13.40000 E0.75331 F2400.00000
G1 X93.61800 Y98.95300 Z13.40000 E1.74550 F2400.00000
G1 X104.23000 Y99.13700 Z13.40000 E0.35025 F2400.00000
G1 X116.44300 Y99.34900 Z13.40000 E0.40309 F2400.00000
G1 X116.05697 Y99.72186 Z13.40000 E0.01771 F2400.00000
G1 X115.15215 Y151.84897 Z13.40000 E1.72045 F2400.00000
G1 X93.08702 Y151.46614 Z13.40000 E0.72826 F2400.00000
G1 X93.99086 Y99.33902 Z13.40000 E1.72045 F2400.00000
G1 X104.22342 Y99.51644 Z13.40000 E0.33773 F2400.00000
G1 X116.05697 Y99.72186 Z13.40000 E0.39057 F2400.00000
G1 X116.44300 Y99.34900 Z13.40000 E0.01771 F2400.00000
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
G1 X143.57586 Y100.19900 Z13.40000 E0.01771 F2400.00000
G1 X150.72142 Y100.32244 Z13.40000 E0.23584 F2400.00000
G1 X162.92597 Y100.53484 Z13.40000 E0.40281 F2400.00000
G1 X162.02214 Y152.66198 Z13.40000 E1.72045 F2400.00000
G1 X142.67103 Y152.32615 Z13.40000 E0.63868 F2400.00000
G1 X143.57586 Y100.19900 Z13.40000 E1.72045 F2400.00000
G1 X143.20300 Y99.81300 Z13.40000 E0.01771 F2400.00000
G1 X143.09000 Y99.81100 Z13.40000 E0.00365 F2400.00000
; Layers: 156
G0 X143.09000 Y99.81100 Z13.60000 F2400.00000
G1 X150.73199 Y99.94300 Z13.60000 E0.25222 F2400.00000
G1 X163.19501 Y100.15900 Z13.60000 E0.41134 F2400.00000
G1 X162.27699 Y153.04500 Z13.60000 E1.74550 F2400.00000
G1 X142.17300 Y152.69701 Z13.60000 E0.66353 F2400.00000
G1 X143.09000 Y99.81100 Z13.60000 E1.74550 F2400.00000
G1 X143.46286 Y100.19699 Z13.60000 E0.01771 F2400.00000
G1 X150.72543 Y100.32244 Z13.60000 E0.23970 F2400.00000
G1 X162.80898 Y100.53186 Z13.60000 E0.39882 F2400.00000
G1 X161.90414 Y152.65899 Z13.60000 E1.72045 F2400.00000
G1 X142.55903 Y152.32413 Z13.60000 E0.63848 F2400.00000
G1 X143.46286 Y100.19699 Z13.60000 E1.72045 F2400.00000
G1 X143.09000 Y99.81100 Z13.60000 E0.01771 F2400.00000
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
G1 X116.17398 Y99.72386 Z13.60000 E0.01771 F2400.00000
G1 X115.27013 Y151.85097 Z13.60000 E1.72045 F2400.00000
G1 X93.20603 Y151.46814 Z13.60000 E0.72823 F2400.00000
G1 X94.11086 Y99.34103 Z13.60000 E1.72045 F2400.00000
G1 X104.15442 Y99.51544 Z13.60000 E0.33149 F2400.00000
G1 X116.17398 Y99.72386 Z13.60000 E0.39670 F2400.00000
G1 X116.56000 Y99.35100 Z13.60000 E0.01771 F2400.00000
G1 X116.67700 Y99.35300 Z13.60000 E0.00377 F2400.00000
; Layers: 159
G0 X116.67700 Y99.35300 Z13.80000 F2400.00000
G1 X115.76000 Y152.23900 Z13.80000 E1.74550 F2400.00000
G1 X92.94000 Y151.84300 Z13.80000 E0.75317 F2400.00000
G1 X93.85700 Y98.95700 Z13.80000 E1.74550 F2400.00000
G1 X104.09100 Y99.13400 Z13.80000 E0.33777 F2400.00000
G1 X116.67700 Y99.35300 Z13.80000 E0.41540 F2400.00000
G1 X116.29098 Y99.72584 Z13.80000 E0.01771 F2400.00000
G1 X115.38714 Y151.85297 Z13.80000 E1.72045 F2400.00000
G1 X93.32602 Y151.47014 Z13.80000 E0.72813 F2400.00000
G1 X94.22987 Y99.34301 Z13.80000 E1.72045 F2400.00000
G1 X104.08442 Y99.51345 Z13.80000 E0.32525 F2400.00000
G1 X116.29098 Y99.72584 Z13.80000 E0.40288 F2400.00000
G1 X116.67700 Y99.35300 Z13.80000 E0.01771 F2400.00000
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
G1 X143.35086 Y100.19500 Z13.80000 E0.01771 F2400.00000
G1 X150.72943 Y100.32244 Z13.80000 E0.24353 F2400.00000
G1 X162.69097 Y100.52986 Z13.80000 E0.39479 F2400.00000
G1 X161.78714 Y152.65699 Z13.80000 E1.72045 F2400.00000
G1 X142.44703 Y152.32213 Z13.80000 E0.63832 F2400.00000
G1 X143.35086 Y100.19500 Z13.80000 E1.72045 F2400.00000
G1 X142.97800 Y99.80900 Z13.80000 E0.01771 F2400.00000
G1 X142.86600 Y99.80700 Z13.80000 E0.00361 F2400.00000
; Layers: 162
G0 X142.86600 Y99.80700 Z14.00000 F2400.00000
G1 X150.74001 Y99.94300 Z14.00000 E0.25988 F2400.00000
G1 X162.96001 Y100.15500 Z14.00000 E0.40332 F2400.00000
G1 X162.04201 Y153.04100 Z14.00000 E1.74550 F2400.00000
G1 X141.94800 Y152.69299 Z14.00000 E0.66320 F2400.00000
G1 X142.86600 Y99.80700 Z14.00000 E1.74550 F2400.00000
G1 X143.23885 Y100.19300 Z14.00000 E0.01771 F2400.00000
G1 X150.73344 Y100.32244 Z14.00000 E0.24736 F2400.00000
G1 X162.57398 Y100.52786 Z14.00000 E0.39080 F2400.00000
G1 X161.66915 Y152.65499 Z14.00000 E1.72045 F2400.00000
G1 X142.33403 Y152.32012 Z14.00000 E0.63815 F2400.00000
G1 X143.23885 Y100.19300 Z14.00000 E1.72045 F2400.00000
G1 X142.86600 Y99.80700 Z14.00000 E0.01771 F2400.00000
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
G1 X116.40897 Y99.72785 Z14.00000 E0.01771 F2400.00000
G1 X115.50414 Y151.85497 Z14.00000 E1.72045 F2400.00000
G1 X93.44602 Y151.47214 Z14.00000 E0.72803 F2400.00000
G1 X94.34986 Y99.34502 Z14.00000 E1.72045 F2400.00000
G1 X104.01542 Y99.51245 Z14.00000 E0.31901 F2400.00000
G1 X116.40897 Y99.72785 Z14.00000 E0.40905 F2400.00000
G1 X116.79500 Y99.35500 Z14.00000 E0.01771 F2400.00000
G1 X116.91200 Y99.35700 Z14.00000 E0.00377 F2400.00000
; Layers: 165
G0 X116.91200 Y99.35700 Z14.20000 F2400.00000
G1 X115.99500 Y152.24300 Z14.20000 E1.74550 F2400.00000
G1 X93.18000 Y151.84700 Z14.20000 E0.75301 F2400.00000
G1 X94.09700 Y98.96100 Z14.20000 E1.74550 F2400.00000
G1 X103.95200 Y99.13200 Z14.20000 E0.32526 F2400.00000
G1 X116.91200 Y99.35700 Z14.20000 E0.42774 F2400.00000
G1 X116.52598 Y99.72986 Z14.20000 E0.01771 F2400.00000
G1 X115.62214 Y151.85697 Z14.20000 E1.72045 F2400.00000
G1 X93.56602 Y151.47414 Z14.20000 E0.72796 F2400.00000
G1 X94.46986 Y99.34703 Z14.20000 E1.72045 F2400.00000
G1 X103.94542 Y99.51145 Z14.20000 E0.31274 F2400.00000
G1 X116.52598 Y99.72986 Z14.20000 E0.41522 F2400.00000
G1 X116.91200 Y99.35700 Z14.20000 E0.01771 F2400.00000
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
G1 X143.12587 Y100.19104 Z14.20000 E0.01771 F2400.00000
G1 X150.73743 Y100.32344 Z14.20000 E0.25122 F2400.00000
G1 X162.45597 Y100.52589 Z14.20000 E0.38677 F2400.00000
G1 X161.55214 Y152.65299 Z14.20000 E1.72045 F2400.00000
G1 X142.22202 Y152.31812 Z14.20000 E0.63799 F2400.00000
G1 X143.12587 Y100.19104 Z14.20000 E1.72045 F2400.00000
G1 X142.75301 Y99.80500 Z14.20000 E0.01771 F2400.00000
G1 X142.64101 Y99.80300 Z14.20000 E0.00361 F2400.00000
; Layers: 168
G0 X142.64101 Y99.80300 Z14.40000 F2400.00000
G1 X150.74800 Y99.94400 Z14.40000 E0.26757 F2400.00000
G1 X162.72501 Y100.15100 Z14.40000 E0.39530 F2400.00000
G1 X161.80800 Y153.03700 Z14.40000 E1.74550 F2400.00000
G1 X141.72400 Y152.68900 Z14.40000 E0.66287 F2400.00000
G1 X142.64101 Y99.80300 Z14.40000 E1.74550 F2400.00000
G1 X143.01387 Y100.18904 Z14.40000 E0.01771 F2400.00000
G1 X150.74142 Y100.32344 Z14.40000 E0.25505 F2400.00000
G1 X162.33898 Y100.52389 Z14.40000 E0.38278 F2400.00000
G1 X161.43513 Y152.65098 Z14.40000 E1.72045 F2400.00000
G1 X142.11002 Y152.31613 Z14.40000 E0.63782 F2400.00000
G1 X143.01387 Y100.18904 Z14.40000 E1.72045 F2400.00000
G1 X142.64101 Y99.80300 Z14.40000 E0.01771 F2400.00000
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
G1 X116.64298 Y99.73186 Z14.40000 E0.01771 F2400.00000
G1 X115.73914 Y151.85897 Z14.40000 E1.72045 F2400.00000
G1 X93.68503 Y151.47614 Z14.40000 E0.72790 F2400.00000
G1 X94.58986 Y99.34904 Z14.40000 E1.72045 F2400.00000
G1 X103.87642 Y99.51044 Z14.40000 E0.30650 F2400.00000
G1 X116.64298 Y99.73186 Z14.40000 E0.42136 F2400.00000
G1 X117.02900 Y99.35900 Z14.40000 E0.01771 F2400.00000
G1 X117.14700 Y99.36100 Z14.40000 E0.00380 F2400.00000
; Layers: 171
G0 X117.14700 Y99.36100 Z14.60000 F2400.00000
G1 X116.23000 Y152.24699 Z14.60000 E1.74550 F2400.00000
G1 X93.41900 Y151.85100 Z14.60000 E0.75288 F2400.00000
G1 X94.33600 Y98.96500 Z14.60000 E1.74550 F2400.00000
G1 X103.81400 Y99.13000 Z14.60000 E0.31282 F2400.00000
G1 X117.14700 Y99.36100 Z14.60000 E0.44006 F2400.00000
G1 X116.76098 Y99.73387 Z14.60000 E0.01771 F2400.00000
G1 X115.85714 Y151.86096 Z14.60000 E1.72045 F2400.00000
G1 X93.80502 Y151.47814 Z14.60000 E0.72783 F2400.00000
G1 X94.70886 Y99.35104 Z14.60000 E1.72045 F2400.00000
G1 X103.80741 Y99.50944 Z14.60000 E0.30030 F2400.00000
G1 X116.76098 Y99.73387 Z14.60000 E0.42753 F2400.00000
G1 X117.14700 Y99.36100 Z14.60000 E0.01771 F2400.00000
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
G1 X142.90086 Y100.18704 Z14.60000 E0.01771 F2400.00000
G1 X150.74542 Y100.32344 Z14.60000 E0.25891 F2400.00000
G1 X162.22097 Y100.52188 Z14.60000 E0.37875 F2400.00000
G1 X161.31714 Y152.64898 Z14.60000 E1.72045 F2400.00000
G1 X141.99701 Y152.31413 Z14.60000 E0.63766 F2400.00000
G1 X142.90086 Y100.18704 Z14.60000 E1.72045 F2400.00000
G1 X142.52800 Y99.80100 Z14.60000 E0.01771 F2400.00000
G1 X142.41600 Y99.79900 Z14.60000 E0.00361 F2400.00000
; Layers: 174
G0 X142.41600 Y99.79900 Z14.80000 F2400.00000
G1 X150.75600 Y99.94400 Z14.80000 E0.27526 F2400.00000
G1 X162.49001 Y100.14700 Z14.80000 E0.38728 F2400.00000
G1 X161.57300 Y153.03300 Z14.80000 E1.74550 F2400.00000
G1 X141.49899 Y152.68500 Z14.80000 E0.66254 F2400.00000
G1 X142.41600 Y99.79900 Z14.80000 E1.74550 F2400.00000
G1 X142.78886 Y100.18504 Z14.80000 E0.01771 F2400.00000
G1 X150.74942 Y100.32344 Z14.80000 E0.26274 F2400.00000
G1 X162.10398 Y100.51988 Z14.80000 E0.37476 F2400.00000
G1 X161.20013 Y152.64698 Z14.80000 E1.72045 F2400.00000
G1 X141.88502 Y152.31213 Z14.80000 E0.63749 F2400.00000
G1 X142.78886 Y100.18504 Z14.80000 E1.72045 F2400.00000
G1 X142.41600 Y99.79900 Z14.80000 E0.01771 F2400.00000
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
G1 X116.87798 Y99.73585 Z14.80000 E0.01771 F2400.00000
G1 X115.97414 Y151.86296 Z14.80000 E1.72045 F2400.00000
G1 X93.92502 Y151.48014 Z14.80000 E0.72773 F2400.00000
G1 X94.82887 Y99.35302 Z14.80000 E1.72045 F2400.00000
G1 X103.73742 Y99.50744 Z14.80000 E0.29403 F2400.00000
G1 X116.87798 Y99.73585 Z14.80000 E0.43370 F2400.00000
G1 X117.26400 Y99.36300 Z14.80000 E0.01771 F2400.00000
G1 X117.38200 Y99.36500 Z14.80000 E0.00380 F2400.00000
; Layers: 177
G0 X117.38200 Y99.36500 Z15.00000 F2400.00000
G1 X116.46400 Y152.25101 Z15.00000 E1.74550 F2400.00000
G1 X93.65900 Y151.85500 Z15.00000 E0.75268 F2400.00000
G1 X94.57600 Y98.96900 Z15.00000 E1.74550 F2400.00000
G1 X103.67500 Y99.12700 Z15.00000 E0.30031 F2400.00000
G1 X117.38200 Y99.36500 Z15.00000 E0.45240 F2400.00000
G1 X116.99597 Y99.73785 Z15.00000 E0.01771 F2400.00000
G1 X116.09114 Y151.86498 Z15.00000 E1.72045 F2400.00000
G1 X94.04502 Y151.48214 Z15.00000 E0.72763 F2400.00000
G1 X94.94886 Y99.35503 Z15.00000 E1.72045 F2400.00000
G1 X103.66841 Y99.50644 Z15.00000 E0.28779 F2400.00000
G1 X116.99597 Y99.73785 Z15.00000 E0.43988 F2400.00000
G1 X117.38200 Y99.36500 Z15.00000 E0.01771 F2400.00000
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
G1 X142.67686 Y100.18304 Z15.00000 E0.01771 F2400.00000
G1 X150.75341 Y100.32344 Z15.00000 E0.26657 F2400.00000
G1 X161.98597 Y100.51787 Z15.00000 E0.37073 F2400.00000
G1 X161.08214 Y152.64498 Z15.00000 E1.72045 F2400.00000
G1 X141.77203 Y152.31014 Z15.00000 E0.63733 F2400.00000
G1 X142.67686 Y100.18304 Z15.00000 E1.72045 F2400.00000
G1 X142.30400 Y99.79700 Z15.00000 E0.01771 F2400.00000
G1 X142.19099 Y99.79500 Z15.00000 E0.00365 F2400.00000
; Layers: 180
G0 X142.19099 Y99.79500 Z15.20000 F2400.00000
G1 X150.76401 Y99.94400 Z15.20000 E0.28295 F2400.00000
G1 X162.25500 Y100.14300 Z15.20000 E0.37926 F2400.00000
G1 X161.33800 Y153.02901 Z15.20000 E1.74550 F2400.00000
G1 X141.27400 Y152.68100 Z15.20000 E0.66221 F2400.00000
G1 X142.19099 Y99.79500 Z15.20000 E1.74550 F2400.00000
G1 X142.56386 Y100.18104 Z15.20000 E0.01771 F2400.00000
G1 X150.75742 Y100.32344 Z15.20000 E0.27043 F2400.00000
G1 X161.86898 Y100.51587 Z15.20000 E0.36674 F2400.00000
G1 X160.96513 Y152.64298 Z15.20000 E1.72045 F2400.00000
G1 X141.66002 Y152.30814 Z15.20000 E0.63716 F2400.00000
G1 X142.56386 Y100.18104 Z15.20000 E1.72045 F2400.00000
G1 X142.19099 Y99.79500 Z15.20000 E0.01771 F2400.00000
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
G1 X117.11298 Y99.73986 Z15.20000 E0.01771 F2400.00000
G1 X116.20914 Y151.86697 Z15.20000 E1.72045 F2400.00000
G1 X94.16403 Y151.48414 Z15.20000 E0.72760 F2400.00000
G1 X95.06886 Y99.35705 Z15.20000 E1.72045 F2400.00000
G1 X103.59841 Y99.50544 Z15.20000 E0.28152 F2400.00000
G1 X117.11298 Y99.73986 Z15.20000 E0.44605 F2400.00000
G1 X117.49900 Y99.36700 Z15.20000 E0.01771 F2400.00000
G1 X117.61600 Y99.36900 Z15.20000 E0.00377 F2400.00000
; Layers: 183
G0 X117.61600 Y99.36900 Z15.40000 F2400.00000
G1 X116.69900 Y152.25500 Z15.40000 E1.74550 F2400.00000
G1 X93.89800 Y151.85899 Z15.40000 E0.75255 F2400.00000
G1 X94.81500 Y98.97300 Z15.40000 E1.74550 F2400.00000
G1 X103.53600 Y99.12500 Z15.40000 E0.28784 F2400.00000
G1 X117.61600 Y99.36900 Z15.40000 E0.46471 F2400.00000
G1 X117.22998 Y99.74187 Z15.40000 E0.01771 F2400.00000
G1 X116.32613 Y151.86897 Z15.40000 E1.72045 F2400.00000
G1 X94.28402 Y151.48614 Z15.40000 E0.72750 F2400.00000
G1 X95.18787 Y99.35906 Z15.40000 E1.72045 F2400.00000
G1 X103.52941 Y99.50444 Z15.40000 E0.27531 F2400.00000
G1 X117.22998 Y99.74187 Z15.40000 E0.45219 F2400.00000
G1 X117.61600 Y99.36900 Z15.40000 E0.01771 F2400.00000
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
G1 X142.45186 Y100.17904 Z15.40000 E0.01771 F2400.00000
G1 X150.76142 Y100.32344 Z15.40000 E0.27426 F2400.00000
G1 X161.75197 Y100.51387 Z15.40000 E0.36274 F2400.00000
G1 X160.84714 Y152.64097 Z15.40000 E1.72045 F2400.00000
G1 X141.54802 Y152.30614 Z15.40000 E0.63697 F2400.00000
G1 X142.45186 Y100.17904 Z15.40000 E1.72045 F2400.00000
G1 X142.07899 Y99.79300 Z15.40000 E0.01771 F2400.00000
G1 X141.96700 Y99.79100 Z15.40000 E0.00361 F2400.00000
; Layers: 186
G0 X141.96700 Y99.79100 Z15.60000 F2400.00000
G1 X150.77200 Y99.94400 Z15.60000 E0.29061 F2400.00000
G1 X162.02000 Y100.13900 Z15.60000 E0.37124 F2400.00000
G1 X161.10300 Y153.02499 Z15.60000 E1.74550 F2400.00000
G1 X141.04900 Y152.67700 Z15.60000 E0.66188 F2400.00000
G1 X141.96700 Y99.79100 Z15.60000 E1.74550 F2400.00000
G1 X142.33985 Y100.17704 Z15.60000 E0.01771 F2400.00000
G1 X150.76542 Y100.32344 Z15.60000 E0.27809 F2400.00000
G1 X161.63398 Y100.51186 Z15.60000 E0.35872 F2400.00000
G1 X160.73013 Y152.63897 Z15.60000 E1.72045 F2400.00000
G1 X141.43503 Y152.30414 Z15.60000 E0.63683 F2400.00000
G1 X142.33985 Y100.17704 Z15.60000 E1.72045 F2400.00000
G1 X141.96700 Y99.79100 Z15.60000 E0.01771 F2400.00000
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
G1 X117.34797 Y99.74388 Z15.60000 E0.01771 F2400.00000
G1 X116.44315 Y151.87099 Z15.60000 E1.72045 F2400.00000
G1 X94.40402 Y151.48913 Z15.60000 E0.72740 F2400.00000
G1 X95.30786 Y99.36202 Z15.60000 E1.72045 F2400.00000
G1 X103.45943 Y99.50344 Z15.60000 E0.26904 F2400.00000
G1 X117.34797 Y99.74388 Z15.60000 E0.45839 F2400.00000
G1 X117.73400 Y99.37100 Z15.60000 E0.01771 F2400.00000
G1 X117.85100 Y99.37300 Z15.60000 E0.00377 F2400.00000
; Layers: 189
G0 X117.85100 Y99.37300 Z15.80000 F2400.00000
G1 X116.93400 Y152.25900 Z15.80000 E1.74550 F2400.00000
G1 X94.13800 Y151.86400 Z15.80000 E0.75238 F2400.00000
G1 X95.05500 Y98.97800 Z15.80000 E1.74550 F2400.00000
G1 X103.39700 Y99.12200 Z15.80000 E0.27533 F2400.00000
G1 X117.85100 Y99.37300 Z15.80000 E0.47705 F2400.00000
G1 X117.46498 Y99.74585 Z15.80000 E0.01771 F2400.00000
G1 X116.56113 Y151.87298 Z15.80000 E1.72045 F2400.00000
G1 X94.52402 Y151.49113 Z15.80000 E0.72733 F2400.00000
G1 X95.42786 Y99.36399 Z15.80000 E1.72045 F2400.00000
G1 X103.39043 Y99.50144 Z15.80000 E0.26280 F2400.00000
G1 X117.46498 Y99.74585 Z15.80000 E0.46453 F2400.00000
G1 X117.85100 Y99.37300 Z15.80000 E0.01771 F2400.00000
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
G1 X142.22687 Y100.17504 Z15.80000 E0.01771 F2400.00000
G1 X150.76941 Y100.32344 Z15.80000 E0.28195 F2400.00000
G1 X161.51697 Y100.50986 Z15.80000 E0.35472 F2400.00000
G1 X160.61214 Y152.63697 Z15.80000 E1.72045 F2400.00000
G1 X141.32302 Y152.30215 Z15.80000 E0.63664 F2400.00000
G1 X142.22687 Y100.17504 Z15.80000 E1.72045 F2400.00000
G1 X141.85400 Y99.78900 Z15.80000 E0.01771 F2400.00000
G1 X141.74200 Y99.78700 Z15.80000 E0.00361 F2400.00000
; Layers: 192
G0 X141.74200 Y99.78700 Z16.00000 F2400.00000
G1 X150.78000 Y99.94400 Z16.00000 E0.29830 F2400.00000
G1 X161.78500 Y100.13500 Z16.00000 E0.36322 F2400.00000
G1 X160.86800 Y153.02100 Z16.00000 E1.74550 F2400.00000
G1 X140.82500 Y152.67300 Z16.00000 E0.66152 F2400.00000
G1 X141.74200 Y99.78700 Z16.00000 E1.74550 F2400.00000
G1 X142.11487 Y100.17304 Z16.00000 E0.01771 F2400.00000
G1 X150.77341 Y100.32344 Z16.00000 E0.28578 F2400.00000
G1 X161.39898 Y100.50786 Z16.00000 E0.35070 F2400.00000
G1 X160.49513 Y152.63497 Z16.00000 E1.72045 F2400.00000
G1 X141.21102 Y152.30015 Z16.00000 E0.63647 F2400.00000
G1 X142.11487 Y100.17304 Z16.00000 E1.72045 F2400.00000
G1 X141.74200 Y99.78700 Z16.00000 E0.01771 F2400.00000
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
G1 X117.58198 Y99.74786 Z16.00000 E0.01771 F2400.00000
G1 X116.67814 Y151.87498 Z16.00000 E1.72045 F2400.00000
G1 X94.64303 Y151.49313 Z16.00000 E0.72727 F2400.00000
G1 X95.54786 Y99.36601 Z16.00000 E1.72045 F2400.00000
G1 X103.32143 Y99.50045 Z16.00000 E0.25657 F2400.00000
G1 X117.58198 Y99.74786 Z16.00000 E0.47067 F2400.00000
G1 X117.96800 Y99.37500 Z16.00000 E0.01771 F2400.00000
G1 X118.08600 Y99.37700 Z16.00000 E0.00380 F2400.00000
; Layers: 195
G0 X118.08600 Y99.37700 Z16.20000 F2400.00000
G1 X117.16900 Y152.26300 Z16.20000 E1.74550 F2400.00000
G1 X94.37700 Y151.86800 Z16.20000 E0.75225 F2400.00000
G1 X95.29400 Y98.98200 Z16.20000 E1.74550 F2400.00000
G1 X103.25800 Y99.12000 Z16.20000 E0.26285 F2400.00000
G1 X118.08600 Y99.37700 Z16.20000 E0.48940 F2400.00000
G1 X117.69998 Y99.74987 Z16.20000 E0.01771 F2400.00000
G1 X116.79613 Y151.87698 Z16.20000 E1.72045 F2400.00000
G1 X94.76302 Y151.49513 Z16.20000 E0.72720 F2400.00000
G1 X95.66686 Y99.36802 Z16.20000 E1.72045 F2400.00000
G1 X103.25143 Y99.49945 Z16.20000 E0.25033 F2400.00000
G1 X117.69998 Y99.74987 Z16.20000 E0.47687 F2400.00000
G1 X118.08600 Y99.37700 Z16.20000 E0.01771 F2400.00000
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
G1 X142.00286 Y100.17104 Z16.20000 E0.01771 F2400.00000
G1 X150.77741 Y100.32344 Z16.20000 E0.28960 F2400.00000
G1 X161.28197 Y100.50586 Z16.20000 E0.34670 F2400.00000
G1 X160.37714 Y152.63296 Z16.20000 E1.72045 F2400.00000
G1 X141.09803 Y152.29815 Z16.20000 E0.63631 F2400.00000
G1 X142.00286 Y100.17104 Z16.20000 E1.72045 F2400.00000
G1 X141.63000 Y99.78500 Z16.20000 E0.01771 F2400.00000
G1 X141.51700 Y99.78300 Z16.20000 E0.00365 F2400.00000
; Layers: 198
G0 X141.51700 Y99.78300 Z16.40000 F2400.00000
G1 X150.78900 Y99.94400 Z16.40000 E0.30602 F2400.00000
G1 X161.55000 Y100.13100 Z16.40000 E0.35517 F2400.00000
G1 X160.63300 Y153.01700 Z16.40000 E1.74550 F2400.00000
G1 X140.60001 Y152.66901 Z16.40000 E0.66119 F2400.00000
G1 X141.51700 Y99.78300 Z16.40000 E1.74550 F2400.00000
G1 X141.88986 Y100.16903 Z16.40000 E0.01771 F2400.00000
G1 X150.78241 Y100.32344 Z16.40000 E0.29350 F2400.00000
G1 X161.16398 Y100.50385 Z16.40000 E0.34264 F2400.00000
G1 X160.26013 Y152.63096 Z16.40000 E1.72045 F2400.00000
G1 X140.98603 Y152.29615 Z16.40000 E0.63614 F2400.00000
G1 X141.88986 Y100.16903 Z16.40000 E1.72045 F2400.00000
G1 X141.51700 Y99.78300 Z16.40000 E0.01771 F2400.00000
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
G1 X117.81698 Y99.75187 Z16.40000 E0.01771 F2400.00000
G1 X116.91314 Y151.87898 Z16.40000 E1.72045 F2400.00000
G1 X94.88302 Y151.49713 Z16.40000 E0.72710 F2400.00000
G1 X95.78687 Y99.37003 Z16.40000 E1.72045 F2400.00000
G1 X103.18242 Y99.49845 Z16.40000 E0.24409 F2400.00000
G1 X117.81698 Y99.75187 Z16.40000 E0.48301 F2400.00000
G1 X118.20300 Y99.37900 Z16.40000 E0.01771 F2400.00000
G1 X118.32100 Y99.38100 Z16.40000 E0.00380 F2400.00000
; Layers: 201
G0 X118.32100 Y99.38100 Z16.60000 F2400.00000
G1 X117.40300 Y152.26700 Z16.60000 E1.74550 F2400.00000
G1 X94.61700 Y151.87199 Z16.60000 E0.75205 F2400.00000
G1 X95.53400 Y98.98600 Z16.60000 E1.74550 F2400.00000
G1 X103.11900 Y99.11800 Z16.60000 E0.25034 F2400.00000
G1 X118.32100 Y99.38100 Z16.60000 E0.50174 F2400.00000
G1 X117.93497 Y99.75388 Z16.60000 E0.01771 F2400.00000
G1 X117.03014 Y151.88098 Z16.60000 E1.72045 F2400.00000
G1 X95.00302 Y151.49913 Z16.60000 E0.72700 F2400.00000
G1 X95.90686 Y99.37205 Z16.60000 E1.72045 F2400.00000
G1 X103.11242 Y99.49744 Z16.60000 E0.23782 F2400.00000
G1 X117.93497 Y99.75388 Z16.60000 E0.48922 F2400.00000
G1 X118.32100 Y99.38100 Z16.60000 E0.01771 F2400.00000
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
G1 X141.77786 Y100.16799 Z16.60000 E0.01771 F2400.00000
G1 X150.78643 Y100.32344 Z16.60000 E0.29733 F2400.00000
G1 X161.04698 Y100.50184 Z16.60000 E0.33865 F2400.00000
G1 X160.14314 Y152.62898 Z16.60000 E1.72045 F2400.00000
G1 X140.87403 Y152.29513 Z16.60000 E0.63598 F2400.00000
G1 X141.77786 Y100.16799 Z16.60000 E1.72045 F2400.00000
G1 X141.40500 Y99.78200 Z16.60000 E0.01771 F2400.00000
G1 X141.29300 Y99.78000 Z16.60000 E0.00361 F2400.00000
; Layers: 204
G0 X141.29300 Y99.78000 Z16.80000 F2400.00000
G1 X150.79700 Y99.94400 Z16.80000 E0.31368 F2400.00000
G1 X161.31500 Y100.12700 Z16.80000 E0.34715 F2400.00000
G1 X160.39799 Y153.01300 Z16.80000 E1.74550 F2400.00000
G1 X140.37500 Y152.66600 Z16.80000 E0.66086 F2400.00000
G1 X141.29300 Y99.78000 Z16.80000 E1.74550 F2400.00000
G1 X141.66586 Y100.16599 Z16.80000 E0.01771 F2400.00000
G1 X150.79042 Y100.32344 Z16.80000 E0.30116 F2400.00000
G1 X160.92898 Y100.49984 Z16.80000 E0.33462 F2400.00000
G1 X160.02513 Y152.62698 Z16.80000 E1.72045 F2400.00000
G1 X140.76103 Y152.29313 Z16.80000 E0.63581 F2400.00000
G1 X141.66586 Y100.16599 Z16.80000 E1.72045 F2400.00000
G1 X141.29300 Y99.78000 Z16.80000 E0.01771 F2400.00000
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
G1 X118.05198 Y99.75586 Z16.80000 E0.01771 F2400.00000
G1 X117.14814 Y151.88298 Z16.80000 E1.72045 F2400.00000
G1 X95.12203 Y151.50113 Z16.80000 E0.72697 F2400.00000
G1 X96.02686 Y99.37401 Z16.80000 E1.72045 F2400.00000
G1 X103.04343 Y99.49544 Z16.80000 E0.23158 F2400.00000
G1 X118.05198 Y99.75586 Z16.80000 E0.49536 F2400.00000
G1 X118.43800 Y99.38300 Z16.80000 E0.01771 F2400.00000
G1 X118.55500 Y99.38500 Z16.80000 E0.00377 F2400.00000
; Layers: 207
G0 X118.55500 Y99.38500 Z17.00000 F2400.00000
G1 X117.63800 Y152.27100 Z17.00000 E1.74550 F2400.00000
G1 X94.85600 Y151.87601 Z17.00000 E0.75192 F2400.00000
G1 X95.77300 Y98.99000 Z17.00000 E1.74550 F2400.00000
G1 X102.98000 Y99.11500 Z17.00000 E0.23787 F2400.00000
G1 X118.55500 Y99.38500 Z17.00000 E0.51405 F2400.00000
G1 X118.16898 Y99.75787 Z17.00000 E0.01771 F2400.00000
G1 X117.26514 Y151.88497 Z17.00000 E1.72045 F2400.00000
G1 X95.24203 Y151.50314 Z17.00000 E0.72687 F2400.00000
G1 X96.14587 Y99.37602 Z17.00000 E1.72045 F2400.00000
G1 X102.97342 Y99.49444 Z17.00000 E0.22534 F2400.00000
G1 X118.16898 Y99.75787 Z17.00000 E0.50153 F2400.00000
G1 X118.55500 Y99.38500 Z17.00000 E0.01771 F2400.00000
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
G1 X141.55286 Y100.16403 Z17.00000 E0.01771 F2400.00000
G1 X150.79442 Y100.32444 Z17.00000 E0.30502 F2400.00000
G1 X160.81198 Y100.49787 Z17.00000 E0.33063 F2400.00000
G1 X159.90814 Y152.62498 Z17.00000 E1.72045 F2400.00000
G1 X140.64902 Y152.29114 Z17.00000 E0.63565 F2400.00000
G1 X141.55286 Y100.16403 Z17.00000 E1.72045 F2400.00000
G1 X141.17999 Y99.77800 Z17.00000 E0.01771 F2400.00000
G1 X141.06799 Y99.77600 Z17.00000 E0.00361 F2400.00000
; Layers: 210
G0 X141.06799 Y99.77600 Z17.20000 F2400.00000
G1 X150.80499 Y99.94500 Z17.20000 E0.32137 F2400.00000
G1 X161.08099 Y100.12300 Z17.20000 E0.33916 F2400.00000
G1 X160.16299 Y153.00900 Z17.20000 E1.74550 F2400.00000
G1 X140.15100 Y152.66200 Z17.20000 E0.66050 F2400.00000
G1 X141.06799 Y99.77600 Z17.20000 E1.74550 F2400.00000
G1 X141.44086 Y100.16203 Z17.20000 E0.01771 F2400.00000
G1 X150.79841 Y100.32444 Z17.20000 E0.30885 F2400.00000
G1 X160.69496 Y100.49587 Z17.20000 E0.32664 F2400.00000
G1 X159.79014 Y152.62298 Z17.20000 E1.72045 F2400.00000
G1 X140.53702 Y152.28914 Z17.20000 E0.63545 F2400.00000
G1 X141.44086 Y100.16203 Z17.20000 E1.72045 F2400.00000
G1 X141.06799 Y99.77600 Z17.20000 E0.01771 F2400.00000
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
G1 X118.28697 Y99.75987 Z17.20000 E0.01771 F2400.00000
G1 X117.38214 Y151.88697 Z17.20000 E1.72045 F2400.00000
G1 X95.36202 Y151.50514 Z17.20000 E0.72677 F2400.00000
G1 X96.26586 Y99.37804 Z17.20000 E1.72045 F2400.00000
G1 X102.90442 Y99.49344 Z17.20000 E0.21911 F2400.00000
G1 X118.28697 Y99.75987 Z17.20000 E0.50770 F2400.00000
G1 X118.67300 Y99.38700 Z17.20000 E0.01771 F2400.00000
G1 X118.79000 Y99.38900 Z17.20000 E0.00377 F2400.00000
; Layers: 213
G0 X118.79000 Y99.38900 Z17.40000 F2400.00000
G1 X117.87300 Y152.27499 Z17.40000 E1.74550 F2400.00000
G1 X95.09600 Y151.88000 Z17.40000 E0.75175 F2400.00000
G1 X96.01300 Y98.99400 Z17.40000 E1.74550 F2400.00000
G1 X102.84200 Y99.11300 Z17.40000 E0.22539 F2400.00000
G1 X118.79000 Y99.38900 Z17.40000 E0.52636 F2400.00000
G1 X118.40398 Y99.76188 Z17.40000 E0.01771 F2400.00000
G1 X117.50014 Y151.88897 Z17.40000 E1.72045 F2400.00000
G1 X95.48202 Y151.50714 Z17.40000 E0.72671 F2400.00000
G1 X96.38586 Y99.38006 Z17.40000 E1.72045 F2400.00000
G1 X102.83541 Y99.49244 Z17.40000 E0.21287 F2400.00000
G1 X118.40398 Y99.76188 Z17.40000 E0.51384 F2400.00000
G1 X118.79000 Y99.38900 Z17.40000 E0.01771 F2400.00000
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
G1 X141.32885 Y100.16003 Z17.40000 E0.01771 F2400.00000
G1 X150.80242 Y100.32444 Z17.40000 E0.31268 F2400.00000
G1 X160.57698 Y100.49387 Z17.40000 E0.32261 F2400.00000
G1 X159.67314 Y152.62098 Z17.40000 E1.72045 F2400.00000
G1 X140.42402 Y152.28714 Z17.40000 E0.63532 F2400.00000
G1 X141.32885 Y100.16003 Z17.40000 E1.72045 F2400.00000
G1 X140.95599 Y99.77400 Z17.40000 E0.01771 F2400.00000
G1 X140.84300 Y99.77200 Z17.40000 E0.00365 F2400.00000
; Layers: 216
G0 X140.84300 Y99.77200 Z17.60000 F2400.00000
G1 X150.81300 Y99.94500 Z17.60000 E0.32906 F2400.00000
G1 X160.84599 Y100.11900 Z17.60000 E0.33114 F2400.00000
G1 X159.92799 Y153.00500 Z17.60000 E1.74550 F2400.00000
G1 X139.92599 Y152.65800 Z17.60000 E0.66017 F2400.00000
G1 X140.84300 Y99.77200 Z17.60000 E1.74550 F2400.00000
G1 X141.21587 Y100.15803 Z17.60000 E0.01771 F2400.00000
G1 X150.80642 Y100.32444 Z17.60000 E0.31654 F2400.00000
G1 X160.45996 Y100.49187 Z17.60000 E0.31861 F2400.00000
G1 X159.55514 Y152.61898 Z17.60000 E1.72045 F2400.00000
G1 X140.31202 Y152.28514 Z17.60000 E0.63512 F2400.00000
G1 X141.21587 Y100.15803 Z17.60000 E1.72045 F2400.00000
G1 X140.84300 Y99.77200 Z17.60000 E0.01771 F2400.00000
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
G1 X118.52098 Y99.76386 Z17.60000 E0.01771 F2400.00000
G1 X117.61713 Y151.89097 Z17.60000 E1.72045 F2400.00000
G1 X95.60103 Y151.50914 Z17.60000 E0.72664 F2400.00000
G1 X96.50586 Y99.38202 Z17.60000 E1.72045 F2400.00000
G1 X102.76542 Y99.49044 Z17.60000 E0.20660 F2400.00000
G1 X118.52098 Y99.76386 Z17.60000 E0.52001 F2400.00000
G1 X118.90700 Y99.39100 Z17.60000 E0.01771 F2400.00000
G1 X119.02500 Y99.39300 Z17.60000 E0.00380 F2400.00000
; Layers: 219
G0 X119.02500 Y99.39300 Z17.80000 F2400.00000
G1 X118.10700 Y152.27901 Z17.80000 E1.74550 F2400.00000
G1 X95.33500 Y151.88400 Z17.80000 E0.75159 F2400.00000
G1 X96.25200 Y98.99800 Z17.80000 E1.74550 F2400.00000
G1 X102.70300 Y99.11000 Z17.80000 E0.21292 F2400.00000
G1 X119.02500 Y99.39300 Z17.80000 E0.53871 F2400.00000
G1 X118.63897 Y99.76586 Z17.80000 E0.01771 F2400.00000
G1 X117.73415 Y151.89298 Z17.80000 E1.72045 F2400.00000
G1 X95.72102 Y151.51114 Z17.80000 E0.72654 F2400.00000
G1 X96.62486 Y99.38403 Z17.80000 E1.72045 F2400.00000
G1 X102.69642 Y99.48944 Z17.80000 E0.20039 F2400.00000
G1 X118.63897 Y99.76586 Z17.80000 E0.52618 F2400.00000
G1 X119.02500 Y99.39300 Z17.80000 E0.01771 F2400.00000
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
G1 X141.10387 Y100.15602 Z17.80000 E0.01771 F2400.00000
G1 X150.81042 Y100.32444 Z17.80000 E0.32036 F2400.00000
G1 X160.34197 Y100.48985 Z17.80000 E0.31459 F2400.00000
G1 X159.43814 Y152.61698 Z17.80000 E1.72045 F2400.00000
G1 X140.20002 Y152.28315 Z17.80000 E0.63495 F2400.00000
G1 X141.10387 Y100.15602 Z17.80000 E1.72045 F2400.00000
G1 X140.73100 Y99.77000 Z17.80000 E0.01771 F2400.00000
G1 X140.61800 Y99.76800 Z17.80000 E0.00365 F2400.00000
; Layers: 222
G0 X140.61800 Y99.76800 Z18.00000 F2400.00000
G1 X150.82100 Y99.94500 Z18.00000 E0.33675 F2400.00000
G1 X160.61099 Y100.11500 Z18.00000 E0.32312 F2400.00000
G1 X159.69299 Y153.00101 Z18.00000 E1.74550 F2400.00000
G1 X139.70100 Y152.65401 Z18.00000 E0.65984 F2400.00000
G1 X140.61800 Y99.76800 Z18.00000 E1.74550 F2400.00000
G1 X140.99086 Y100.15402 Z18.00000 E0.01771 F2400.00000
G1 X150.81441 Y100.32444 Z18.00000 E0.32423 F2400.00000
G1 X160.22496 Y100.48785 Z18.00000 E0.31059 F2400.00000
G1 X159.32014 Y152.61498 Z18.00000 E1.72045 F2400.00000
G1 X140.08703 Y152.28115 Z18.00000 E0.63479 F2400.00000
G1 X140.99086 Y100.15402 Z18.00000 E1.72045 F2400.00000
G1 X140.61800 Y99.76800 Z18.00000 E0.01771 F2400.00000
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
G1 X118.75598 Y99.76787 Z18.00000 E0.01771 F2400.00000
G1 X117.85213 Y151.89498 Z18.00000 E1.72045 F2400.00000
G1 X95.84102 Y151.51314 Z18.00000 E0.72648 F2400.00000
G1 X96.74486 Y99.38605 Z18.00000 E1.72045 F2400.00000
G1 X102.62641 Y99.48844 Z18.00000 E0.19412 F2400.00000
G1 X118.75598 Y99.76787 Z18.00000 E0.53236 F2400.00000
G1 X119.14200 Y99.39500 Z18.00000 E0.01771 F2400.00000
G1 X119.25900 Y99.39700 Z18.00000 E0.00377 F2400.00000
; Layers: 225
G0 X119.25900 Y99.39700 Z18.20000 F2400.00000
G1 X118.34200 Y152.28300 Z18.20000 E1.74550 F2400.00000
G1 X95.57500 Y151.88901 Z18.20000 E0.75142 F2400.00000
G1 X96.49200 Y99.00300 Z18.20000 E1.74550 F2400.00000
G1 X102.56400 Y99.10800 Z18.20000 E0.20041 F2400.00000
G1 X119.25900 Y99.39700 Z18.20000 E0.55102 F2400.00000
G1 X118.87298 Y99.76988 Z18.20000 E0.01771 F2400.00000
G1 X117.96914 Y151.89700 Z18.20000 E1.72045 F2400.00000
G1 X95.96102 Y151.51613 Z18.20000 E0.72638 F2400.00000
G1 X96.86486 Y99.38900 Z18.20000 E1.72045 F2400.00000
G1 X102.55744 Y99.48744 Z18.20000 E0.18788 F2400.00000
G1 X118.87298 Y99.76988 Z18.20000 E0.53849 F2400.00000
G1 X119.25900 Y99.39700 Z18.20000 E0.01771 F2400.00000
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
G1 X140.87886 Y100.15201 Z18.20000 E0.01771 F2400.00000
G1 X150.60741 Y100.32044 Z18.20000 E0.32109 F2400.00000
G1 X160.10697 Y100.48584 Z18.20000 E0.31353 F2400.00000
G1 X159.20314 Y152.61296 Z18.20000 E1.72045 F2400.00000
G1 X139.97503 Y152.27914 Z18.20000 E0.63462 F2400.00000
G1 X140.87886 Y100.15201 Z18.20000 E1.72045 F2400.00000
G1 X140.50600 Y99.76600 Z18.20000 E0.01771 F2400.00000
G1 X140.39400 Y99.76400 Z18.20000 E0.00361 F2400.00000
; Layers: 228
G0 X140.39400 Y99.76400 Z18.40000 F2400.00000
G1 X150.38499 Y99.93700 Z18.40000 E0.32975 F2400.00000
G1 X160.37601 Y100.11100 Z18.40000 E0.32975 F2400.00000
G1 X159.45900 Y152.99699 Z18.40000 E1.74550 F2400.00000
G1 X139.47600 Y152.64999 Z18.40000 E0.65954 F2400.00000
G1 X140.39400 Y99.76400 Z18.40000 E1.74550 F2400.00000
G1 X140.76685 Y100.15001 Z18.40000 E0.01771 F2400.00000
G1 X150.37841 Y100.31644 Z18.40000 E0.31723 F2400.00000
G1 X159.98999 Y100.48383 Z18.40000 E0.31723 F2400.00000
G1 X159.08614 Y152.61096 Z18.40000 E1.72045 F2400.00000
G1 X139.86203 Y152.27714 Z18.40000 E0.63449 F2400.00000
G1 X140.76685 Y100.15001 Z18.40000 E1.72045 F2400.00000
G1 X140.39400 Y99.76400 Z18.40000 E0.01771 F2400.00000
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
G1 X118.99098 Y99.77188 Z18.40000 E0.01771 F2400.00000
G1 X118.08714 Y151.89899 Z18.40000 E1.72045 F2400.00000
G1 X96.08003 Y151.51813 Z18.40000 E0.72634 F2400.00000
G1 X96.98486 Y99.39102 Z18.40000 E1.72045 F2400.00000
G1 X102.48743 Y99.48645 Z18.40000 E0.18161 F2400.00000
G1 X118.99098 Y99.77188 Z18.40000 E0.54470 F2400.00000
G1 X119.37700 Y99.39900 Z18.40000 E0.01771 F2400.00000
G1 X119.49400 Y99.40200 Z18.40000 E0.00377 F2400.00000
; Layers: 231
G0 X119.49400 Y99.40200 Z18.60000 F2400.00000
G1 X118.57700 Y152.28799 Z18.60000 E1.74550 F2400.00000
G1 X95.81400 Y151.89301 Z18.60000 E0.75129 F2400.00000
G1 X96.73100 Y99.00700 Z18.60000 E1.74550 F2400.00000
G1 X102.42500 Y99.10500 Z18.60000 E0.18793 F2400.00000
G1 X119.49400 Y99.40200 Z18.60000 E0.56336 F2400.00000
G1 X119.10798 Y99.77484 Z18.60000 E0.01771 F2400.00000
G1 X118.20414 Y151.90197 Z18.60000 E1.72045 F2400.00000
G1 X96.20003 Y151.52015 Z18.60000 E0.72625 F2400.00000
G1 X97.10387 Y99.39298 Z18.60000 E1.72046 F2400.00000
G1 X102.41844 Y99.48445 Z18.60000 E0.17541 F2400.00000
G1 X119.10798 Y99.77484 Z18.60000 E0.55084 F2400.00000
G1 X119.49400 Y99.40200 Z18.60000 E0.01771 F2400.00000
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
G1 X140.65387 Y100.14801 Z18.60000 E0.01771 F2400.00000
G1 X150.15041 Y100.31244 Z18.60000 E0.31343 F2400.00000
G1 X159.87197 Y100.48183 Z18.60000 E0.32086 F2400.00000
G1 X158.96814 Y152.60896 Z18.60000 E1.72045 F2400.00000
G1 X139.75002 Y152.27514 Z18.60000 E0.63429 F2400.00000
G1 X140.65387 Y100.14801 Z18.60000 E1.72045 F2400.00000
G1 X140.28101 Y99.76200 Z18.60000 E0.01771 F2400.00000
G1 X140.16901 Y99.76000 Z18.60000 E0.00361 F2400.00000
; Layers: 234
G0 X140.16901 Y99.76000 Z18.80000 F2400.00000
G1 X149.92799 Y99.92900 Z18.80000 E0.32209 F2400.00000
G1 X160.14101 Y100.10700 Z18.80000 E0.33708 F2400.00000
G1 X159.22400 Y152.99300 Z18.80000 E1.74550 F2400.00000
G1 X139.25200 Y152.64600 Z18.80000 E0.65918 F2400.00000
G1 X140.16901 Y99.76000 Z18.80000 E1.74550 F2400.00000
G1 X140.54187 Y100.14602 Z18.80000 E0.01771 F2400.00000
G1 X149.92140 Y100.30844 Z18.80000 E0.30957 F2400.00000
G1 X159.75498 Y100.47983 Z18.80000 E0.32456 F2400.00000
G1 X158.85114 Y152.60696 Z18.80000 E1.72045 F2400.00000
G1 X139.63802 Y152.27315 Z18.80000 E0.63413 F2400.00000
G1 X140.54187 Y100.14602 Z18.80000 E1.72045 F2400.00000
G1 X140.16901 Y99.76000 Z18.80000 E0.01771 F2400.00000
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
G1 X119.22597 Y99.77685 Z18.80000 E0.01771 F2400.00000
G1 X118.32114 Y151.90397 Z18.80000 E1.72045 F2400.00000
G1 X96.32002 Y151.52215 Z18.80000 E0.72615 F2400.00000
G1 X97.22386 Y99.39499 Z18.80000 E1.72045 F2400.00000
G1 X102.34943 Y99.48344 Z18.80000 E0.16917 F2400.00000
G1 X119.22597 Y99.77685 Z18.80000 E0.55701 F2400.00000
G1 X119.61200 Y99.40400 Z18.80000 E0.01771 F2400.00000
G1 X119.72900 Y99.40600 Z18.80000 E0.00377 F2400.00000
; Layers: 237
G0 X119.72900 Y99.40600 Z19.00000 F2400.00000
G1 X118.81200 Y152.29201 Z19.00000 E1.74550 F2400.00000
G1 X96.05400 Y151.89700 Z19.00000 E0.75113 F2400.00000
G1 X96.97100 Y99.01100 Z19.00000 E1.74550 F2400.00000
G1 X102.28600 Y99.10300 Z19.00000 E0.17542 F2400.00000
G1 X119.72900 Y99.40600 Z19.00000 E0.57571 F2400.00000
G1 X119.34297 Y99.77885 Z19.00000 E0.01771 F2400.00000
G1 X118.43913 Y151.90598 Z19.00000 E1.72045 F2400.00000
G1 X96.44002 Y151.52415 Z19.00000 E0.72608 F2400.00000
G1 X97.34386 Y99.39701 Z19.00000 E1.72045 F2400.00000
G1 X102.27942 Y99.48244 Z19.00000 E0.16290 F2400.00000
G1 X119.34297 Y99.77885 Z19.00000 E0.56318 F2400.00000
G1 X119.72900 Y99.40600 Z19.00000 E0.01771 F2400.00000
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
G1 X140.42986 Y100.14402 Z19.00000 E0.01771 F2400.00000
G1 X149.69243 Y100.30445 Z19.00000 E0.30571 F2400.00000
G1 X159.63697 Y100.47686 Z19.00000 E0.32822 F2400.00000
G1 X158.73314 Y152.60399 Z19.00000 E1.72045 F2400.00000
G1 X139.52504 Y152.27113 Z19.00000 E0.63396 F2400.00000
G1 X140.42986 Y100.14402 Z19.00000 E1.72045 F2400.00000
G1 X140.05701 Y99.75800 Z19.00000 E0.01771 F2400.00000
G1 X139.94400 Y99.75600 Z19.00000 E0.00365 F2400.00000
; Layers: 240
G0 X139.94400 Y99.75600 Z19.20000 F2400.00000
G1 X149.47099 Y99.92100 Z19.20000 E0.31444 F2400.00000
G1 X159.90601 Y100.10200 Z19.20000 E0.34441 F2400.00000
G1 X158.98900 Y152.98801 Z19.20000 E1.74550 F2400.00000
G1 X139.02699 Y152.64200 Z19.20000 E0.65885 F2400.00000
G1 X139.94400 Y99.75600 Z19.20000 E1.74550 F2400.00000
G1 X140.31686 Y100.14201 Z19.20000 E0.01771 F2400.00000
G1 X149.46442 Y100.30044 Z19.20000 E0.30191 F2400.00000
G1 X159.51998 Y100.47486 Z19.20000 E0.33188 F2400.00000
G1 X158.61613 Y152.60199 Z19.20000 E1.72045 F2400.00000
G1 X139.41302 Y152.26913 Z19.20000 E0.63380 F2400.00000
G1 X140.31686 Y100.14201 Z19.20000 E1.72045 F2400.00000
G1 X139.94400 Y99.75600 Z19.20000 E0.01771 F2400.00000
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
G1 X119.45998 Y99.78085 Z19.20000 E0.01771 F2400.00000
G1 X118.55614 Y151.90798 Z19.20000 E1.72045 F2400.00000
G1 X96.55903 Y151.52615 Z19.20000 E0.72601 F2400.00000
G1 X97.46386 Y99.39903 Z19.20000 E1.72045 F2400.00000
G1 X102.21042 Y99.48144 Z19.20000 E0.15666 F2400.00000
G1 X119.45998 Y99.78085 Z19.20000 E0.56932 F2400.00000
G1 X119.84600 Y99.40800 Z19.20000 E0.01771 F2400.00000
G1 X119.96400 Y99.41000 Z19.20000 E0.00380 F2400.00000
; Layers: 243
G0 X119.96400 Y99.41000 Z19.40000 F2400.00000
G1 X119.04600 Y152.29601 Z19.40000 E1.74550 F2400.00000
G1 X96.29300 Y151.90100 Z19.40000 E0.75096 F2400.00000
G1 X97.21000 Y99.01500 Z19.40000 E1.74550 F2400.00000
G1 X102.14700 Y99.10100 Z19.40000 E0.16295 F2400.00000
G1 X119.96400 Y99.41000 Z19.40000 E0.58805 F2400.00000
G1 X119.57797 Y99.78287 Z19.40000 E0.01771 F2400.00000
G1 X118.67314 Y151.90998 Z19.40000 E1.72045 F2400.00000
G1 X96.67902 Y151.52815 Z19.40000 E0.72592 F2400.00000
G1 X97.58286 Y99.40105 Z19.40000 E1.72045 F2400.00000
G1 X102.14041 Y99.48044 Z19.40000 E0.15042 F2400.00000
G1 X119.57797 Y99.78287 Z19.40000 E0.57553 F2400.00000
G1 X119.96400 Y99.41000 Z19.40000 E0.01771 F2400.00000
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
G1 X140.20486 Y100.14001 Z19.40000 E0.01771 F2400.00000
G1 X149.23543 Y100.29644 Z19.40000 E0.29805 F2400.00000
G1 X159.40297 Y100.47286 Z19.40000 E0.33558 F2400.00000
G1 X158.49815 Y152.59997 Z19.40000 E1.72045 F2400.00000
G1 X139.30102 Y152.26714 Z19.40000 E0.63360 F2400.00000
G1 X140.20486 Y100.14001 Z19.40000 E1.72045 F2400.00000
G1 X139.83200 Y99.75400 Z19.40000 E0.01771 F2400.00000
G1 X139.72000 Y99.75200 Z19.40000 E0.00361 F2400.00000
; Layers: 246
G0 X139.72000 Y99.75200 Z19.60000 F2400.00000
G1 X149.01401 Y99.91400 Z19.60000 E0.30675 F2400.00000
G1 X159.67101 Y100.09800 Z19.60000 E0.35173 F2400.00000
G1 X158.75400 Y152.98399 Z19.60000 E1.74550 F2400.00000
G1 X138.80200 Y152.63800 Z19.60000 E0.65851 F2400.00000
G1 X139.72000 Y99.75200 Z19.60000 E1.74550 F2400.00000
G1 X140.09286 Y100.13806 Z19.60000 E0.01771 F2400.00000
G1 X149.00742 Y100.29344 Z19.60000 E0.29423 F2400.00000
G1 X159.28498 Y100.47089 Z19.60000 E0.33921 F2400.00000
G1 X158.38113 Y152.59797 Z19.60000 E1.72045 F2400.00000
G1 X139.18803 Y152.26514 Z19.60000 E0.63347 F2400.00000
G1 X140.09286 Y100.13806 Z19.60000 E1.72045 F2400.00000
G1 X139.72000 Y99.75200 Z19.60000 E0.01771 F2400.00000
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
G1 X119.69498 Y99.78485 Z19.60000 E0.01771 F2400.00000
G1 X118.79114 Y151.91197 Z19.60000 E1.72045 F2400.00000
G1 X96.79902 Y151.53014 Z19.60000 E0.72585 F2400.00000
G1 X97.70287 Y99.40299 Z19.60000 E1.72045 F2400.00000
G1 X102.07143 Y99.47844 Z19.60000 E0.14418 F2400.00000
G1 X119.69498 Y99.78485 Z19.60000 E0.58167 F2400.00000
G1 X120.08100 Y99.41200 Z19.60000 E0.01771 F2400.00000
G1 X120.19800 Y99.41400 Z19.60000 E0.00377 F2400.00000
; Layers: 249
G0 X120.19800 Y99.41400 Z19.80000 F2400.00000
G1 X119.28100 Y152.30000 Z19.80000 E1.74550 F2400.00000
G1 X96.53300 Y151.90500 Z19.80000 E0.75080 F2400.00000
G1 X97.45000 Y99.01900 Z19.80000 E1.74550 F2400.00000
G1 X102.00800 Y99.09800 Z19.80000 E0.15044 F2400.00000
G1 X120.19800 Y99.41400 Z19.80000 E0.60036 F2400.00000
G1 X119.81198 Y99.78685 Z19.80000 E0.01771 F2400.00000
G1 X118.90813 Y151.91397 Z19.80000 E1.72045 F2400.00000
G1 X96.91902 Y151.53214 Z19.80000 E0.72575 F2400.00000
G1 X97.82286 Y99.40502 Z19.80000 E1.72045 F2400.00000
G1 X102.00142 Y99.47744 Z19.80000 E0.13791 F2400.00000
G1 X119.81198 Y99.78685 Z19.80000 E0.58784 F2400.00000
G1 X120.19800 Y99.41400 Z19.80000 E0.01771 F2400.00000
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
G1 X139.97986 Y100.13606 Z19.80000 E0.01771 F2400.00000
G1 X148.77842 Y100.28945 Z19.80000 E0.29040 F2400.00000
G1 X159.16797 Y100.46889 Z19.80000 E0.34291 F2400.00000
G1 X158.26315 Y152.59597 Z19.80000 E1.72045 F2400.00000
G1 X139.07602 Y152.26314 Z19.80000 E0.63327 F2400.00000
G1 X139.97986 Y100.13606 Z19.80000 E1.72045 F2400.00000
G1 X139.60699 Y99.75000 Z19.80000 E0.01771 F2400.00000
G1 X139.49500 Y99.74800 Z19.80000 E0.00361 F2400.00000
; Layers: 252
G0 X139.49500 Y99.74800 Z20.00000 F2400.00000
G1 X148.55600 Y99.90600 Z20.00000 E0.29906 F2400.00000
G1 X159.43600 Y100.09400 Z20.00000 E0.35909 F2400.00000
G1 X158.51900 Y152.98000 Z20.00000 E1.74550 F2400.00000
G1 X138.57800 Y152.63400 Z20.00000 E0.65815 F2400.00000
G1 X139.49500 Y99.74800 Z20.00000 E1.74550 F2400.00000
G1 X139.86786 Y100.13406 Z20.00000 E0.01771 F2400.00000
G1 X148.54941 Y100.28544 Z20.00000 E0.28653 F2400.00000
G1 X159.04998 Y100.46689 Z20.00000 E0.34657 F2400.00000
G1 X158.14613 Y152.59397 Z20.00000 E1.72045 F2400.00000
G1 X138.96402 Y152.26114 Z20.00000 E0.63310 F2400.00000
G1 X139.86786 Y100.13406 Z20.00000 E1.72045 F2400.00000
G1 X139.49500 Y99.74800 Z20.00000 E0.01771 F2400.00000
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
G1 X119.92998 Y99.78886 Z20.00000 E0.01771 F2400.00000
G1 X119.02614 Y151.91597 Z20.00000 E1.72045 F2400.00000
G1 X97.03803 Y151.53414 Z20.00000 E0.72572 F2400.00000
G1 X97.94286 Y99.40705 Z20.00000 E1.72045 F2400.00000
G1 X101.93241 Y99.47644 Z20.00000 E0.13168 F2400.00000
G1 X119.92998 Y99.78886 Z20.00000 E0.59401 F2400.00000
G1 X120.31600 Y99.41600 Z20.00000 E0.01771 F2400.00000
G1 X120.43300 Y99.41800 Z20.00000 E0.00377 F2400.00000
; Layers: 255
G0 X120.43300 Y99.41800 Z20.20000 F2400.00000
G1 X119.51600 Y152.30400 Z20.20000 E1.74550 F2400.00000
G1 X96.77200 Y151.90900 Z20.20000 E0.75067 F2400.00000
G1 X97.68900 Y99.02300 Z20.20000 E1.74550 F2400.00000
G1 X101.86900 Y99.09600 Z20.20000 E0.13796 F2400.00000
G1 X120.43300 Y99.41800 Z20.20000 E0.61270 F2400.00000
G1 X120.04698 Y99.79086 Z20.20000 E0.01771 F2400.00000
G1 X119.14314 Y151.91797 Z20.20000 E1.72045 F2400.00000
G1 X97.15803 Y151.53614 Z20.20000 E0.72562 F2400.00000
G1 X98.06187 Y99.40907 Z20.20000 E1.72045 F2400.00000
G1 X101.86240 Y99.47544 Z20.20000 E0.12544 F2400.00000
G1 X120.04698 Y99.79086 Z20.20000 E0.60018 F2400.00000
G1 X120.43300 Y99.41800 Z20.20000 E0.01771 F2400.00000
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
G1 X139.75585 Y100.13206 Z20.20000 E0.01771 F2400.00000
G1 X148.32141 Y100.28144 Z20.20000 E0.28271 F2400.00000
G1 X158.93297 Y100.46489 Z20.20000 E0.35023 F2400.00000
G1 X158.02814 Y152.59197 Z20.20000 E1.72045 F2400.00000
G1 X138.85103 Y152.25915 Z20.20000 E0.63294 F2400.00000
G1 X139.75585 Y100.13206 Z20.20000 E1.72045 F2400.00000
G1 X139.38300 Y99.74600 Z20.20000 E0.01771 F2400.00000
G1 X139.27000 Y99.74500 Z20.20000 E0.00364 F2400.00000
; Layers: 258
G0 X139.27000 Y99.74500 Z20.40000 F2400.00000
G1 X148.09900 Y99.89800 Z20.40000 E0.29140 F2400.00000
G1 X159.20100 Y100.09000 Z20.40000 E0.36642 F2400.00000
G1 X158.28400 Y152.97600 Z20.40000 E1.74550 F2400.00000
G1 X138.35300 Y152.63100 Z20.40000 E0.65782 F2400.00000
G1 X139.27000 Y99.74500 Z20.40000 E1.74550 F2400.00000
G1 X139.64287 Y100.13102 Z20.40000 E0.01771 F2400.00000
G1 X148.09243 Y100.27745 Z20.40000 E0.27888 F2400.00000
G1 X158.81498 Y100.46288 Z20.40000 E0.35390 F2400.00000
G1 X157.91113 Y152.58999 Z20.40000 E1.72045 F2400.00000
G1 X138.73902 Y152.25812 Z20.40000 E0.63277 F2400.00000
G1 X139.64287 Y100.13102 Z20.40000 E1.72045 F2400.00000
G1 X139.27000 Y99.74500 Z20.40000 E0.01771 F2400.00000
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
G1 X120.16497 Y99.79286 Z20.40000 E0.01771 F2400.00000
G1 X119.26015 Y151.91997 Z20.40000 E1.72045 F2400.00000
G1 X97.27802 Y151.53814 Z20.40000 E0.72552 F2400.00000
G1 X98.18186 Y99.41110 Z20.40000 E1.72045 F2400.00000
G1 X101.79339 Y99.47444 Z20.40000 E0.11920 F2400.00000
G1 X120.16497 Y99.79286 Z20.40000 E0.60635 F2400.00000
G1 X120.55100 Y99.42000 Z20.40000 E0.01771 F2400.00000
G1 X120.66800 Y99.42200 Z20.40000 E0.00377 F2400.00000
; Layers: 261
G0 X120.66800 Y99.42200 Z20.60000 F2400.00000
G1 X119.75100 Y152.30800 Z20.60000 E1.74550 F2400.00000
G1 X97.01200 Y151.91299 Z20.60000 E0.75050 F2400.00000
G1 X97.92900 Y99.02700 Z20.60000 E1.74550 F2400.00000
G1 X101.73100 Y99.09300 Z20.60000 E0.12548 F2400.00000
G1 X120.66800 Y99.42200 Z20.60000 E0.62502 F2400.00000
G1 X120.28198 Y99.79485 Z20.60000 E0.01771 F2400.00000
G1 X119.37814 Y151.92196 Z20.60000 E1.72045 F2400.00000
G1 X97.39802 Y151.54014 Z20.60000 E0.72545 F2400.00000
G1 X98.30186 Y99.41303 Z20.60000 E1.72045 F2400.00000
G1 X101.72441 Y99.47245 Z20.60000 E0.11296 F2400.00000
G1 X120.28198 Y99.79485 Z20.60000 E0.61249 F2400.00000
G1 X120.66800 Y99.42200 Z20.60000 E0.01771 F2400.00000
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
G1 X139.53087 Y100.12902 Z20.60000 E0.01771 F2400.00000
G1 X147.86342 Y100.27344 Z20.60000 E0.27502 F2400.00000
G1 X158.69798 Y100.46088 Z20.60000 E0.35759 F2400.00000
G1 X157.79414 Y152.58799 Z20.60000 E1.72045 F2400.00000
G1 X138.62702 Y152.25612 Z20.60000 E0.63261 F2400.00000
G1 X139.53087 Y100.12902 Z20.60000 E1.72045 F2400.00000
G1 X139.15800 Y99.74300 Z20.60000 E0.01771 F2400.00000
G1 X139.04500 Y99.74100 Z20.60000 E0.00365 F2400.00000
; Layers: 264
G0 X139.04500 Y99.74100 Z20.80000 F2400.00000
G1 X147.64200 Y99.89000 Z20.80000 E0.28374 F2400.00000
G1 X158.96600 Y100.08600 Z20.80000 E0.37375 F2400.00000
G1 X158.04900 Y152.97200 Z20.80000 E1.74550 F2400.00000
G1 X138.12801 Y152.62700 Z20.80000 E0.65749 F2400.00000
G1 X139.04500 Y99.74100 Z20.80000 E1.74550 F2400.00000
G1 X139.41786 Y100.12702 Z20.80000 E0.01771 F2400.00000
G1 X147.63543 Y100.26944 Z20.80000 E0.27122 F2400.00000
G1 X158.57998 Y100.45887 Z20.80000 E0.36122 F2400.00000
G1 X157.67613 Y152.58599 Z20.80000 E1.72045 F2400.00000
G1 X138.51403 Y152.25413 Z20.80000 E0.63244 F2400.00000
G1 X139.41786 Y100.12702 Z20.80000 E1.72045 F2400.00000
G1 X139.04500 Y99.74100 Z20.80000 E0.01771 F2400.00000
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
G1 X120.39898 Y99.79686 Z20.80000 E0.01771 F2400.00000
G1 X119.49513 Y151.92398 Z20.80000 E1.72045 F2400.00000
G1 X97.51703 Y151.54313 Z20.80000 E0.72539 F2400.00000
G1 X98.42186 Y99.41596 Z20.80000 E1.72046 F2400.00000
G1 X101.65445 Y99.47145 Z20.80000 E0.10669 F2400.00000
G1 X120.39898 Y99.79686 Z20.80000 E0.61866 F2400.00000
G1 X120.78500 Y99.42400 Z20.80000 E0.01771 F2400.00000
G1 X120.90300 Y99.42600 Z20.80000 E0.00380 F2400.00000
; Layers: 267
G0 X120.90300 Y99.42600 Z21.00000 F2400.00000
G1 X119.98500 Y152.31200 Z21.00000 E1.74550 F2400.00000
G1 X97.25100 Y151.91800 Z21.00000 E0.75033 F2400.00000
G1 X98.16800 Y99.03200 Z21.00000 E1.74550 F2400.00000
G1 X101.59200 Y99.09100 Z21.00000 E0.11301 F2400.00000
G1 X120.90300 Y99.42600 Z21.00000 E0.63736 F2400.00000
G1 X120.51697 Y99.79886 Z21.00000 E0.01771 F2400.00000
G1 X119.61214 Y151.92598 Z21.00000 E1.72045 F2400.00000
G1 X97.63702 Y151.54513 Z21.00000 E0.72529 F2400.00000
G1 X98.54086 Y99.41798 Z21.00000 E1.72045 F2400.00000
G1 X101.58544 Y99.47045 Z21.00000 E0.10049 F2400.00000
G1 X120.51697 Y99.79886 Z21.00000 E0.62483 F2400.00000
G1 X120.90300 Y99.42600 Z21.00000 E0.01771 F2400.00000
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
G1 X139.30586 Y100.12502 Z21.00000 E0.01771 F2400.00000
G1 X147.40642 Y100.26544 Z21.00000 E0.26736 F2400.00000
G1 X158.46298 Y100.45687 Z21.00000 E0.36492 F2400.00000
G1 X157.55914 Y152.58399 Z21.00000 E1.72045 F2400.00000
G1 X138.40203 Y152.25213 Z21.00000 E0.63228 F2400.00000
G1 X139.30586 Y100.12502 Z21.00000 E1.72045 F2400.00000
G1 X138.93300 Y99.73900 Z21.00000 E0.01771 F2400.00000
G1 X138.82100 Y99.73700 Z21.00000 E0.00361 F2400.00000
; Layers: 270
G0 X138.82100 Y99.73700 Z21.20000 F2400.00000
G1 X147.18401 Y99.88200 Z21.20000 E0.27602 F2400.00000
G1 X158.73100 Y100.08200 Z21.20000 E0.38111 F2400.00000
G1 X157.81400 Y152.96800 Z21.20000 E1.74550 F2400.00000
G1 X137.90300 Y152.62300 Z21.20000 E0.65716 F2400.00000
G1 X138.82100 Y99.73700 Z21.20000 E1.74550 F2400.00000
G1 X139.19386 Y100.12302 Z21.20000 E0.01771 F2400.00000
G1 X147.17743 Y100.26145 Z21.20000 E0.26350 F2400.00000
G1 X158.34498 Y100.45487 Z21.20000 E0.36858 F2400.00000
G1 X157.44113 Y152.58198 Z21.20000 E1.72045 F2400.00000
G1 X138.28903 Y152.25013 Z21.20000 E0.63211 F2400.00000
G1 X139.19386 Y100.12302 Z21.20000 E1.72045 F2400.00000
G1 X138.82100 Y99.73700 Z21.20000 E0.01771 F2400.00000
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
G1 X120.63397 Y99.80087 Z21.20000 E0.01771 F2400.00000
G1 X119.73013 Y151.92798 Z21.20000 E1.72045 F2400.00000
G1 X97.75702 Y151.54713 Z21.20000 E0.72522 F2400.00000
G1 X98.66087 Y99.42001 Z21.20000 E1.72045 F2400.00000
G1 X101.51543 Y99.46944 Z21.20000 E0.09421 F2400.00000
G1 X120.63397 Y99.80087 Z21.20000 E0.63101 F2400.00000
G1 X121.02000 Y99.42800 Z21.20000 E0.01771 F2400.00000
G1 X121.13700 Y99.43000 Z21.20000 E0.00377 F2400.00000
; Layers: 273
G0 X121.13700 Y99.43000 Z21.40000 F2400.00000
G1 X120.22000 Y152.31599 Z21.40000 E1.74550 F2400.00000
G1 X97.49100 Y151.92200 Z21.40000 E0.75017 F2400.00000
G1 X98.40800 Y99.03600 Z21.40000 E1.74550 F2400.00000
G1 X101.45300 Y99.08900 Z21.40000 E0.10050 F2400.00000
G1 X121.13700 Y99.43000 Z21.40000 E0.64967 F2400.00000
G1 X120.75098 Y99.80287 Z21.40000 E0.01771 F2400.00000
G1 X119.84714 Y151.92997 Z21.40000 E1.72045 F2400.00000
G1 X97.87702 Y151.54913 Z21.40000 E0.72512 F2400.00000
G1 X98.78086 Y99.42205 Z21.40000 E1.72045 F2400.00000
G1 X101.44641 Y99.46844 Z21.40000 E0.08798 F2400.00000
G1 X120.75098 Y99.80287 Z21.40000 E0.63715 F2400.00000
G1 X121.13700 Y99.43000 Z21.40000 E0.01771 F2400.00000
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
G1 X139.08086 Y100.12102 Z21.40000 E0.01771 F2400.00000
G1 X146.94942 Y100.25744 Z21.40000 E0.25970 F2400.00000
G1 X158.22798 Y100.45287 Z21.40000 E0.37225 F2400.00000
G1 X157.32414 Y152.57998 Z21.40000 E1.72045 F2400.00000
G1 X138.17702 Y152.24814 Z21.40000 E0.63195 F2400.00000
G1 X139.08086 Y100.12102 Z21.40000 E1.72045 F2400.00000
G1 X138.70799 Y99.73500 Z21.40000 E0.01771 F2400.00000
G1 X138.59599 Y99.73300 Z21.40000 E0.00361 F2400.00000
; Layers: 276
G0 X138.59599 Y99.73300 Z21.60000 F2400.00000
G1 X146.72701 Y99.87400 Z21.60000 E0.26836 F2400.00000
G1 X158.49699 Y100.07800 Z21.60000 E0.38847 F2400.00000
G1 X157.57899 Y152.96400 Z21.60000 E1.74550 F2400.00000
G1 X137.67900 Y152.61900 Z21.60000 E0.65680 F2400.00000
G1 X138.59599 Y99.73300 Z21.60000 E1.74550 F2400.00000
G1 X138.96886 Y100.11902 Z21.60000 E0.01771 F2400.00000
G1 X146.72043 Y100.25344 Z21.60000 E0.25584 F2400.00000
G1 X158.11096 Y100.45087 Z21.60000 E0.37594 F2400.00000
G1 X157.20614 Y152.57798 Z21.60000 E1.72045 F2400.00000
G1 X138.06502 Y152.24614 Z21.60000 E0.63175 F2400.00000
G1 X138.96886 Y100.11902 Z21.60000 E1.72045 F2400.00000
G1 X138.59599 Y99.73300 Z21.60000 E0.01771 F2400.00000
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
G1 X120.86898 Y99.80485 Z21.60000 E0.01771 F2400.00000
G1 X119.96513 Y151.93197 Z21.60000 E1.72045 F2400.00000
G1 X97.99603 Y151.55113 Z21.60000 E0.72509 F2400.00000
G1 X98.90086 Y99.42396 Z21.60000 E1.72046 F2400.00000
G1 X101.37645 Y99.46644 Z21.60000 E0.08171 F2400.00000
G1 X120.86898 Y99.80485 Z21.60000 E0.64335 F2400.00000
G1 X121.25500 Y99.43200 Z21.60000 E0.01771 F2400.00000
G1 X121.37200 Y99.43400 Z21.60000 E0.00377 F2400.00000
; Layers: 279
G0 X121.37200 Y99.43400 Z21.80000 F2400.00000
G1 X120.45500 Y152.32001 Z21.80000 E1.74550 F2400.00000
G1 X97.73000 Y151.92599 Z21.80000 E0.75004 F2400.00000
G1 X98.64700 Y99.04000 Z21.80000 E1.74550 F2400.00000
G1 X101.31400 Y99.08600 Z21.80000 E0.08802 F2400.00000
G1 X121.37200 Y99.43400 Z21.80000 E0.66201 F2400.00000
G1 X120.98598 Y99.80686 Z21.80000 E0.01771 F2400.00000
G1 X120.08214 Y151.93399 Z21.80000 E1.72045 F2400.00000
G1 X98.11603 Y151.55313 Z21.80000 E0.72499 F2400.00000
G1 X99.01987 Y99.42599 Z21.80000 E1.72045 F2400.00000
G1 X101.30744 Y99.46544 Z21.80000 E0.07550 F2400.00000
G1 X120.98598 Y99.80686 Z21.80000 E0.64949 F2400.00000
G1 X121.37200 Y99.43400 Z21.80000 E0.01771 F2400.00000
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
G1 X138.85685 Y100.11703 Z21.80000 E0.01771 F2400.00000
G1 X146.49142 Y100.24945 Z21.80000 E0.25198 F2400.00000
G1 X157.99298 Y100.44886 Z21.80000 E0.37961 F2400.00000
G1 X157.08914 Y152.57598 Z21.80000 E1.72045 F2400.00000
G1 X137.95202 Y152.24414 Z21.80000 E0.63162 F2400.00000
G1 X138.85685 Y100.11703 Z21.80000 E1.72045 F2400.00000
G1 X138.48399 Y99.73100 Z21.80000 E0.01771 F2400.00000
G1 X138.37100 Y99.72900 Z21.80000 E0.00365 F2400.00000
; Layers: 282
G0 X138.37100 Y99.72900 Z22.00000 F2400.00000
G1 X146.27000 Y99.86600 Z22.00000 E0.26071 F2400.00000
G1 X158.26199 Y100.07400 Z22.00000 E0.39580 F2400.00000
G1 X157.34399 Y152.96001 Z22.00000 E1.74550 F2400.00000
G1 X137.45399 Y152.61501 Z22.00000 E0.65647 F2400.00000
G1 X138.37100 Y99.72900 Z22.00000 E1.74550 F2400.00000
G1 X138.74387 Y100.11502 Z22.00000 E0.01771 F2400.00000
G1 X146.26342 Y100.24544 Z22.00000 E0.24818 F2400.00000
G1 X157.87596 Y100.44686 Z22.00000 E0.38327 F2400.00000
G1 X156.97114 Y152.57398 Z22.00000 E1.72045 F2400.00000
G1 X137.84002 Y152.24214 Z22.00000 E0.63142 F2400.00000
G1 X138.74387 Y100.11502 Z22.00000 E1.72045 F2400.00000
G1 X138.37100 Y99.72900 Z22.00000 E0.01771 F2400.00000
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
G1 X121.10397 Y99.80886 Z22.00000 E0.01771 F2400.00000
G1 X120.19914 Y151.93598 Z22.00000 E1.72045 F2400.00000
G1 X98.23602 Y151.55513 Z22.00000 E0.72489 F2400.00000
G1 X99.13986 Y99.42803 Z22.00000 E1.72045 F2400.00000
G1 X101.23842 Y99.46444 Z22.00000 E0.06926 F2400.00000
G1 X121.10397 Y99.80886 Z22.00000 E0.65566 F2400.00000
G1 X121.49000 Y99.43600 Z22.00000 E0.01771 F2400.00000
G1 X121.60700 Y99.43800 Z22.00000 E0.00377 F2400.00000
; Layers: 285
G0 X121.60700 Y99.43800 Z22.20000 F2400.00000
G1 X120.69000 Y152.32401 Z22.20000 E1.74550 F2400.00000
G1 X97.97000 Y151.92999 Z22.20000 E0.74987 F2400.00000
G1 X98.88700 Y99.04400 Z22.20000 E1.74550 F2400.00000
G1 X101.17500 Y99.08400 Z22.20000 E0.07552 F2400.00000
G1 X121.60700 Y99.43800 Z22.20000 E0.67436 F2400.00000
G1 X121.22098 Y99.81087 Z22.20000 E0.01771 F2400.00000
G1 X120.31714 Y151.93798 Z22.20000 E1.72045 F2400.00000
G1 X98.35602 Y151.55713 Z22.20000 E0.72483 F2400.00000
G1 X99.25986 Y99.43008 Z22.20000 E1.72045 F2400.00000
G1 X101.16840 Y99.46344 Z22.20000 E0.06299 F2400.00000
G1 X121.22098 Y99.81087 Z22.20000 E0.66183 F2400.00000
G1 X121.60700 Y99.43800 Z22.20000 E0.01771 F2400.00000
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
G1 X138.63187 Y100.11302 Z22.20000 E0.01771 F2400.00000
G1 X146.03442 Y100.24144 Z22.20000 E0.24432 F2400.00000
G1 X157.75798 Y100.44486 Z22.20000 E0.38694 F2400.00000
G1 X156.85414 Y152.57197 Z22.20000 E1.72045 F2400.00000
G1 X137.72802 Y152.24015 Z22.20000 E0.63126 F2400.00000
G1 X138.63187 Y100.11302 Z22.20000 E1.72045 F2400.00000
G1 X138.25900 Y99.72700 Z22.20000 E0.01771 F2400.00000
G1 X138.14700 Y99.72500 Z22.20000 E0.00361 F2400.00000
; Layers: 288
G0 X138.14700 Y99.72500 Z22.40000 F2400.00000
G1 X145.81300 Y99.85800 Z22.40000 E0.25302 F2400.00000
G1 X158.02699 Y100.07000 Z22.40000 E0.40312 F2400.00000
G1 X157.10899 Y152.95599 Z22.40000 E1.74550 F2400.00000
G1 X137.22900 Y152.61099 Z22.40000 E0.65614 F2400.00000
G1 X138.14700 Y99.72500 Z22.40000 E1.74550 F2400.00000
G1 X138.51986 Y100.11102 Z22.40000 E0.01771 F2400.00000
G1 X145.80642 Y100.23744 Z22.40000 E0.24049 F2400.00000
G1 X157.64096 Y100.44286 Z22.40000 E0.39060 F2400.00000
G1 X156.73614 Y152.56997 Z22.40000 E1.72045 F2400.00000
G1 X137.61503 Y152.23813 Z22.40000 E0.63109 F2400.00000
G1 X138.51986 Y100.11102 Z22.40000 E1.72045 F2400.00000
G1 X138.14700 Y99.72500 Z22.40000 E0.01771 F2400.00000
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
G1 X121.33798 Y99.81288 Z22.40000 E0.01771 F2400.00000
G1 X120.43414 Y151.93998 Z22.40000 E1.72045 F2400.00000
G1 X98.47503 Y151.55914 Z22.40000 E0.72476 F2400.00000
G1 X99.37986 Y99.43213 Z22.40000 E1.72045 F2400.00000
G1 X101.09937 Y99.46244 Z22.40000 E0.05675 F2400.00000
G1 X121.33798 Y99.81288 Z22.40000 E0.66797 F2400.00000
G1 X121.72400 Y99.44000 Z22.40000 E0.01771 F2400.00000
G1 X121.84200 Y99.44200 Z22.40000 E0.00380 F2400.00000
; Layers: 291
G0 X121.84200 Y99.44200 Z22.60000 F2400.00000
G1 X120.92400 Y152.32800 Z22.60000 E1.74550 F2400.00000
G1 X98.20900 Y151.93401 Z22.60000 E0.74971 F2400.00000
G1 X99.12600 Y99.04800 Z22.60000 E1.74550 F2400.00000
G1 X101.03600 Y99.08100 Z22.60000 E0.06304 F2400.00000
G1 X121.84200 Y99.44200 Z22.60000 E0.68670 F2400.00000
G1 X121.45597 Y99.81486 Z22.60000 E0.01771 F2400.00000
G1 X120.55115 Y151.94198 Z22.60000 E1.72045 F2400.00000
G1 X98.59502 Y151.56114 Z22.60000 E0.72466 F2400.00000
G1 X99.49886 Y99.43400 Z22.60000 E1.72045 F2400.00000
G1 X101.02943 Y99.46044 Z22.60000 E0.05052 F2400.00000
G1 X121.45597 Y99.81486 Z22.60000 E0.67418 F2400.00000
G1 X121.84200 Y99.44200 Z22.60000 E0.01771 F2400.00000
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
G1 X138.40686 Y100.10903 Z22.60000 E0.01771 F2400.00000
G1 X145.57741 Y100.23344 Z22.60000 E0.23666 F2400.00000
G1 X157.52297 Y100.44086 Z22.60000 E0.39426 F2400.00000
G1 X156.61914 Y152.56797 Z22.60000 E1.72045 F2400.00000
G1 X137.50303 Y152.23614 Z22.60000 E0.63093 F2400.00000
G1 X138.40686 Y100.10903 Z22.60000 E1.72045 F2400.00000
G1 X138.03400 Y99.72300 Z22.60000 E0.01771 F2400.00000
G1 X137.92200 Y99.72100 Z22.60000 E0.00361 F2400.00000
; Layers: 294
G0 X137.92200 Y99.72100 Z22.80000 F2400.00000
G1 X145.35500 Y99.85000 Z22.80000 E0.24533 F2400.00000
G1 X157.79201 Y100.06600 Z22.80000 E0.41048 F2400.00000
G1 X156.87500 Y152.95200 Z22.80000 E1.74550 F2400.00000
G1 X137.00500 Y152.60699 Z22.80000 E0.65581 F2400.00000
G1 X137.92200 Y99.72100 Z22.80000 E1.74550 F2400.00000
G1 X138.29486 Y100.10703 Z22.80000 E0.01771 F2400.00000
G1 X145.34841 Y100.22944 Z22.80000 E0.23280 F2400.00000
G1 X157.40599 Y100.43885 Z22.80000 E0.39796 F2400.00000
G1 X156.50214 Y152.56596 Z22.80000 E1.72045 F2400.00000
G1 X137.39103 Y152.23414 Z22.80000 E0.63076 F2400.00000
G1 X138.29486 Y100.10703 Z22.80000 E1.72045 F2400.00000
G1 X137.92200 Y99.72100 Z22.80000 E0.01771 F2400.00000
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
G1 X121.57298 Y99.81686 Z22.80000 E0.01771 F2400.00000
G1 X120.66914 Y151.94398 Z22.80000 E1.72045 F2400.00000
G1 X98.71502 Y151.56314 Z22.80000 E0.72459 F2400.00000
G1 X99.61887 Y99.43606 Z22.80000 E1.72045 F2400.00000
G1 X100.96041 Y99.45944 Z22.80000 E0.04428 F2400.00000
G1 X121.57298 Y99.81686 Z22.80000 E0.68032 F2400.00000
G1 X121.95900 Y99.44400 Z22.80000 E0.01771 F2400.00000
G1 X122.07600 Y99.44600 Z22.80000 E0.00377 F2400.00000
; Layers: 297
G0 X122.07600 Y99.44600 Z23.00000 F2400.00000
G1 X121.15900 Y152.33200 Z23.00000 E1.74550 F2400.00000
G1 X98.44900 Y151.93800 Z23.00000 E0.74954 F2400.00000
G1 X99.36600 Y99.05200 Z23.00000 E1.74550 F2400.00000
G1 X100.89700 Y99.07900 Z23.00000 E0.05053 F2400.00000
G1 X122.07600 Y99.44600 Z23.00000 E0.69901 F2400.00000
G1 X121.68997 Y99.81887 Z23.00000 E0.01771 F2400.00000
G1 X120.78613 Y151.94597 Z23.00000 E1.72045 F2400.00000
G1 X98.83502 Y151.56514 Z23.00000 E0.72450 F2400.00000
G1 X99.73886 Y99.43814 Z23.00000 E1.72045 F2400.00000
G1 X100.89037 Y99.45844 Z23.00000 E0.03801 F2400.00000
G1 X121.68997 Y99.81887 Z23.00000 E0.68649 F2400.00000
G1 X122.07600 Y99.44600 Z23.00000 E0.01771 F2400.00000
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
G1 X138.18285 Y100.10503 Z23.00000 E0.01771 F2400.00000
G1 X145.12041 Y100.22544 Z23.00000 E0.22897 F2400.00000
G1 X157.28797 Y100.43685 Z23.00000 E0.40159 F2400.00000
G1 X156.38414 Y152.56396 Z23.00000 E1.72045 F2400.00000
G1 X137.27803 Y152.23214 Z23.00000 E0.63060 F2400.00000
G1 X138.18285 Y100.10503 Z23.00000 E1.72045 F2400.00000
G1 X137.81000 Y99.71900 Z23.00000 E0.01771 F2400.00000
G1 X137.69701 Y99.71700 Z23.00000 E0.00365 F2400.00000
; Layers: 300
G0 X137.69701 Y99.71700 Z23.20000 F2400.00000
G1 X144.89799 Y99.84200 Z23.20000 E0.23767 F2400.00000
G1 X157.55701 Y100.06200 Z23.20000 E0.41781 F2400.00000
G1 X156.64000 Y152.94800 Z23.20000 E1.74550 F2400.00000
G1 X136.78000 Y152.60300 Z23.20000 E0.65548 F2400.00000
G1 X137.69701 Y99.71700 Z23.20000 E1.74550 F2400.00000
G1 X138.06987 Y100.10303 Z23.20000 E0.01771 F2400.00000
G1 X144.89140 Y100.22145 Z23.20000 E0.22514 F2400.00000
G1 X157.17098 Y100.43485 Z23.20000 E0.40529 F2400.00000
G1 X156.26714 Y152.56196 Z23.20000 E1.72045 F2400.00000
G1 X137.16602 Y152.23015 Z23.20000 E0.63043 F2400.00000
G1 X138.06987 Y100.10303 Z23.20000 E1.72045 F2400.00000
G1 X137.69701 Y99.71700 Z23.20000 E0.01771 F2400.00000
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
G1 X121.80797 Y99.82087 Z23.20000 E0.01771 F2400.00000
G1 X120.90314 Y151.94797 Z23.20000 E1.72045 F2400.00000
G1 X98.95403 Y151.56714 Z23.20000 E0.72443 F2400.00000
G1 X99.85885 Y99.44023 Z23.20000 E1.72045 F2400.00000
G1 X100.82132 Y99.45744 Z23.20000 E0.03177 F2400.00000
G1 X121.80797 Y99.82087 Z23.20000 E0.69266 F2400.00000
G1 X122.19400 Y99.44800 Z23.20000 E0.01771 F2400.00000
G1 X122.31100 Y99.45000 Z23.20000 E0.00377 F2400.00000
; Layers: 303
G0 X122.31100 Y99.45000 Z23.40000 F2400.00000
G1 X121.39400 Y152.33600 Z23.40000 E1.74550 F2400.00000
G1 X98.68800 Y151.94299 Z23.40000 E0.74941 F2400.00000
G1 X99.60500 Y99.05700 Z23.40000 E1.74550 F2400.00000
G1 X100.75900 Y99.07700 Z23.40000 E0.03809 F2400.00000
G1 X122.31100 Y99.45000 Z23.40000 E0.71132 F2400.00000
G1 X121.92497 Y99.82287 Z23.40000 E0.01771 F2400.00000
G1 X121.02113 Y151.94999 Z23.40000 E1.72045 F2400.00000
G1 X99.07403 Y151.57012 Z23.40000 E0.72436 F2400.00000
G1 X99.97787 Y99.44302 Z23.40000 E1.72045 F2400.00000
G1 X100.75243 Y99.45645 Z23.40000 E0.02556 F2400.00000
G1 X121.92497 Y99.82287 Z23.40000 E0.69880 F2400.00000
G1 X122.31100 Y99.45000 Z23.40000 E0.01771 F2400.00000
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
G1 X137.95787 Y100.10103 Z23.40000 E0.01771 F2400.00000
G1 X144.66241 Y100.21744 Z23.40000 E0.22128 F2400.00000
G1 X157.05297 Y100.43284 Z23.40000 E0.40895 F2400.00000
G1 X156.14914 Y152.55996 Z23.40000 E1.72045 F2400.00000
G1 X137.05402 Y152.22815 Z23.40000 E0.63023 F2400.00000
G1 X137.95787 Y100.10103 Z23.40000 E1.72045 F2400.00000
G1 X137.58501 Y99.71500 Z23.40000 E0.01771 F2400.00000
G1 X137.47200 Y99.71300 Z23.40000 E0.00365 F2400.00000
; Layers: 306
G0 X137.47200 Y99.71300 Z23.60000 F2400.00000
G1 X144.44099 Y99.83400 Z23.60000 E0.23001 F2400.00000
G1 X157.32201 Y100.05800 Z23.60000 E0.42514 F2400.00000
G1 X156.40500 Y152.94400 Z23.60000 E1.74550 F2400.00000
G1 X136.55499 Y152.59900 Z23.60000 E0.65515 F2400.00000
G1 X137.47200 Y99.71300 Z23.60000 E1.74550 F2400.00000
G1 X137.84486 Y100.09903 Z23.60000 E0.01771 F2400.00000
G1 X144.43440 Y100.21344 Z23.60000 E0.21749 F2400.00000
G1 X156.93598 Y100.43084 Z23.60000 E0.41261 F2400.00000
G1 X156.03214 Y152.55796 Z23.60000 E1.72045 F2400.00000
G1 X136.94101 Y152.22615 Z23.60000 E0.63010 F2400.00000
G1 X137.84486 Y100.09903 Z23.60000 E1.72045 F2400.00000
G1 X137.47200 Y99.71300 Z23.60000 E0.01771 F2400.00000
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
G1 X122.04198 Y99.82487 Z23.60000 E0.01771 F2400.00000
G1 X121.13814 Y151.95199 Z23.60000 E1.72045 F2400.00000
G1 X99.19402 Y151.57213 Z23.60000 E0.72426 F2400.00000
G1 X100.09787 Y99.44474 Z23.60000 E1.72046 F2400.00000
G1 X100.68256 Y99.45444 Z23.60000 E0.01930 F2400.00000
G1 X122.04198 Y99.82487 Z23.60000 E0.70497 F2400.00000
G1 X122.42800 Y99.45200 Z23.60000 E0.01771 F2400.00000
G1 X122.54600 Y99.45400 Z23.60000 E0.00380 F2400.00000
; Layers: 309
G0 X122.54600 Y99.45400 Z23.80000 F2400.00000
G1 X121.62900 Y152.34000 Z23.80000 E1.74550 F2400.00000
G1 X98.92800 Y151.94701 Z23.80000 E0.74925 F2400.00000
G1 X99.84500 Y99.06100 Z23.80000 E1.74550 F2400.00000
G1 X100.62000 Y99.07400 Z23.80000 E0.02558 F2400.00000
G1 X122.54600 Y99.45400 Z23.80000 E0.72367 F2400.00000
G1 X122.15998 Y99.82687 Z23.80000 E0.01771 F2400.00000
G1 X121.25613 Y151.95398 Z23.80000 E1.72045 F2400.00000
G1 X99.31402 Y151.57413 Z23.80000 E0.72420 F2400.00000
G1 X100.21787 Y99.44681 Z23.80000 E1.72046 F2400.00000
G1 X100.61353 Y99.45344 Z23.80000 E0.01306 F2400.00000
G1 X122.15998 Y99.82687 Z23.80000 E0.71114 F2400.00000
G1 X122.54600 Y99.45400 Z23.80000 E0.01771 F2400.00000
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
G1 X137.73286 Y100.09703 Z23.80000 E0.01771 F2400.00000
G1 X144.20541 Y100.20944 Z23.80000 E0.21363 F2400.00000
G1 X156.81897 Y100.42884 Z23.80000 E0.41631 F2400.00000
G1 X155.91415 Y152.55596 Z23.80000 E1.72045 F2400.00000
G1 X136.82902 Y152.22415 Z23.80000 E0.62990 F2400.00000
G1 X137.73286 Y100.09703 Z23.80000 E1.72045 F2400.00000
G1 X137.36000 Y99.71100 Z23.80000 E0.01771 F2400.00000
G1 X137.24800 Y99.70900 Z23.80000 E0.00361 F2400.00000
; Layers: 312
G0 X137.24800 Y99.70900 Z24.00000 F2400.00000
G1 X143.98300 Y99.82600 Z24.00000 E0.22229 F2400.00000
G1 X157.08701 Y100.05400 Z24.00000 E0.43250 F2400.00000
G1 X156.17000 Y152.94000 Z24.00000 E1.74550 F2400.00000
G1 X136.33000 Y152.59500 Z24.00000 E0.65482 F2400.00000
G1 X137.24800 Y99.70900 Z24.00000 E1.74550 F2400.00000
G1 X137.62086 Y100.09503 Z24.00000 E0.01771 F2400.00000
G1 X143.97640 Y100.20544 Z24.00000 E0.20976 F2400.00000
G1 X156.70098 Y100.42684 Z24.00000 E0.41997 F2400.00000
G1 X155.79713 Y152.55396 Z24.00000 E1.72045 F2400.00000
G1 X136.71603 Y152.22216 Z24.00000 E0.62977 F2400.00000
G1 X137.62086 Y100.09503 Z24.00000 E1.72045 F2400.00000
G1 X137.24800 Y99.70900 Z24.00000 E0.01771 F2400.00000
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
G1 X122.27698 Y99.82887 Z24.00000 E0.01771 F2400.00000
G1 X121.37314 Y151.95598 Z24.00000 E1.72045 F2400.00000
G1 X99.43303 Y151.57613 Z24.00000 E0.72413 F2400.00000
G1 X100.33785 Y99.44893 Z24.00000 E1.72046 F2400.00000
G1 X100.54348 Y99.45244 Z24.00000 E0.00679 F2400.00000
G1 X122.27698 Y99.82887 Z24.00000 E0.71731 F2400.00000
G1 X122.66300 Y99.45600 Z24.00000 E0.01771 F2400.00000
G1 X122.78100 Y99.45900 Z24.00000 E0.00380 F2400.00000
; Layers: 315
G0 X122.78100 Y99.45900 Z24.20000 F2400.00000
G1 X121.86300 Y152.34500 Z24.20000 E1.74550 F2400.00000
G1 X99.16700 Y151.95100 Z24.20000 E0.74908 F2400.00000
G1 X100.08400 Y99.06500 Z24.20000 E1.74550 F2400.00000
G1 X100.48100 Y99.07200 Z24.20000 E0.01310 F2400.00000
G1 X122.78100 Y99.45900 Z24.20000 E0.73601 F2400.00000
G1 X122.39497 Y99.83186 Z24.20000 E0.01771 F2400.00000
G1 X121.49014 Y151.95897 Z24.20000 E1.72045 F2400.00000
G1 X99.55302 Y151.57815 Z24.20000 E0.72403 F2400.00000
G1 X100.45686 Y99.45113 Z24.20000 E1.72045 F2400.00000
G1 X100.47437 Y99.45144 Z24.20000 E0.00058 F2400.00000
G1 X122.39497 Y99.83186 Z24.20000 E0.72349 F2400.00000
G1 X122.78100 Y99.45900 Z24.20000 E0.01771 F2400.00000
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
G1 X137.50786 Y100.09304 Z24.20000 E0.01771 F2400.00000
G1 X143.74841 Y100.20144 Z24.20000 E0.20597 F2400.00000
G1 X156.58397 Y100.42484 Z24.20000 E0.42364 F2400.00000
G1 X155.67915 Y152.55196 Z24.20000 E1.72045 F2400.00000
G1 X136.60402 Y152.22016 Z24.20000 E0.62957 F2400.00000
G1 X137.50786 Y100.09304 Z24.20000 E1.72045 F2400.00000
G1 X137.13499 Y99.70700 Z24.20000 E0.01771 F2400.00000
G1 X137.02299 Y99.70600 Z24.20000 E0.00361 F2400.00000
; Layers: 318
G0 X137.02299 Y99.70600 Z24.40000 F2400.00000
G1 X143.52600 Y99.81800 Z24.40000 E0.21463 F2400.00000
G1 X156.85201 Y100.04900 Z24.40000 E0.43982 F2400.00000
G1 X155.93500 Y152.93500 Z24.40000 E1.74550 F2400.00000
G1 X136.10600 Y152.59200 Z24.40000 E0.65445 F2400.00000
G1 X137.02299 Y99.70600 Z24.40000 E1.74550 F2400.00000
G1 X137.39586 Y100.09198 Z24.40000 E0.01771 F2400.00000
G1 X143.51944 Y100.19744 Z24.40000 E0.20211 F2400.00000
G1 X156.46598 Y100.42187 Z24.40000 E0.42730 F2400.00000
G1 X155.56213 Y152.54899 Z24.40000 E1.72045 F2400.00000
G1 X136.49203 Y152.21912 Z24.40000 E0.62941 F2400.00000
G1 X137.39586 Y100.09198 Z24.40000 E1.72045 F2400.00000
G1 X137.02299 Y99.70600 Z24.40000 E0.01771 F2400.00000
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
G1 X122.51198 Y99.83386 Z24.40000 E0.01771 F2400.00000
G1 X121.60814 Y151.96097 Z24.40000 E1.72045 F2400.00000
G1 X99.67302 Y151.58015 Z24.40000 E0.72397 F2400.00000
G1 X100.57686 Y99.45343 Z24.40000 E1.72044 F2400.00000
G1 X122.51198 Y99.83386 Z24.40000 E0.72397 F2400.00000
G1 X122.89800 Y99.46100 Z24.40000 E0.01771 F2400.00000
G1 X123.01500 Y99.46300 Z24.40000 E0.00377 F2400.00000
; Layers: 321
G0 X123.01500 Y99.46300 Z24.60000 F2400.00000
G1 X122.09800 Y152.34900 Z24.60000 E1.74550 F2400.00000
G1 X99.40700 Y151.95500 Z24.60000 E0.74892 F2400.00000
G1 X100.32400 Y99.06900 Z24.60000 E1.74550 F2400.00000
G1 X100.34200 Y99.06900 Z24.60000 E0.00059 F2400.00000
G1 X123.01500 Y99.46300 Z24.60000 E0.74832 F2400.00000
G1 X122.62898 Y99.83585 Z24.60000 E0.01771 F2400.00000
G1 X121.72514 Y151.96297 Z24.60000 E1.72045 F2400.00000
G1 X99.79302 Y151.58215 Z24.60000 E0.72387 F2400.00000
G1 X100.69687 Y99.45472 Z24.60000 E1.72046 F2400.00000
G1 X122.62898 Y99.83585 Z24.60000 E0.72387 F2400.00000
G1 X123.01500 Y99.46300 Z24.60000 E0.01771 F2400.00000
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
G1 X137.28385 Y100.08998 Z24.60000 E0.01771 F2400.00000
G1 X143.29145 Y100.19345 Z24.60000 E0.19828 F2400.00000
G1 X156.34897 Y100.41986 Z24.60000 E0.43096 F2400.00000
G1 X155.44414 Y152.54699 Z24.60000 E1.72045 F2400.00000
G1 X136.37903 Y152.21712 Z24.60000 E0.62924 F2400.00000
G1 X137.28385 Y100.08998 Z24.60000 E1.72045 F2400.00000
G1 X136.91100 Y99.70400 Z24.60000 E0.01771 F2400.00000
G1 X136.79800 Y99.70200 Z24.60000 E0.00365 F2400.00000
; Layers: 324
G0 X136.79800 Y99.70200 Z24.80000 F2400.00000
G1 X143.06900 Y99.81000 Z24.80000 E0.20697 F2400.00000
G1 X156.61700 Y100.04500 Z24.80000 E0.44715 F2400.00000
G1 X155.70000 Y152.93100 Z24.80000 E1.74550 F2400.00000
G1 X135.88100 Y152.58800 Z24.80000 E0.65412 F2400.00000
G1 X136.79800 Y99.70200 Z24.80000 E1.74550 F2400.00000
G1 X137.17087 Y100.08798 Z24.80000 E0.01771 F2400.00000
G1 X143.06244 Y100.18944 Z24.80000 E0.19445 F2400.00000
G1 X156.23098 Y100.41786 Z24.80000 E0.43463 F2400.00000
G1 X155.32713 Y152.54499 Z24.80000 E1.72045 F2400.00000
G1 X136.26702 Y152.21512 Z24.80000 E0.62908 F2400.00000
G1 X137.17087 Y100.08798 Z24.80000 E1.72045 F2400.00000
G1 X136.79800 Y99.70200 Z24.80000 E0.01771 F2400.00000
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
G1 X122.74697 Y99.83785 Z24.80000 E0.01771 F2400.00000
G1 X121.84214 Y151.96497 Z24.80000 E1.72045 F2400.00000
G1 X99.91203 Y151.58415 Z24.80000 E0.72380 F2400.00000
G1 X100.81686 Y99.45703 Z24.80000 E1.72045 F2400.00000
G1 X122.74697 Y99.83785 Z24.80000 E0.72380 F2400.00000
G1 X123.13300 Y99.46500 Z24.80000 E0.01771 F2400.00000
G1 X123.25000 Y99.46700 Z24.80000 E0.00377 F2400.00000
; Layers: 327
G0 X123.25000 Y99.46700 Z25.00000 F2400.00000
G1 X122.33300 Y152.35300 Z25.00000 E1.74550 F2400.00000
G1 X99.64600 Y151.95900 Z25.00000 E0.74878 F2400.00000
G1 X100.56300 Y99.07300 Z25.00000 E1.74550 F2400.00000
G1 X111.98100 Y99.27100 Z25.00000 E0.37685 F2400.00000
G1 X123.25000 Y99.46700 Z25.00000 E0.37193 F2400.00000
G1 X122.86398 Y99.83985 Z25.00000 E0.01771 F2400.00000
G1 X121.96014 Y151.96696 Z25.00000 E1.72045 F2400.00000
G1 X100.03203 Y151.58615 Z25.00000 E0.72374 F2400.00000
G1 X100.93587 Y99.45902 Z25.00000 E1.72045 F2400.00000
G1 X111.97441 Y99.65045 Z25.00000 E0.36433 F2400.00000
G1 X122.86398 Y99.83985 Z25.00000 E0.35941 F2400.00000
G1 X123.25000 Y99.46700 Z25.00000 E0.01771 F2400.00000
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
G1 X137.05887 Y100.08598 Z25.00000 E0.01771 F2400.00000
G1 X142.83344 Y100.18544 Z25.00000 E0.19059 F2400.00000
G1 X156.11398 Y100.41586 Z25.00000 E0.43832 F2400.00000
G1 X155.21013 Y152.54299 Z25.00000 E1.72045 F2400.00000
G1 X136.15502 Y152.21312 Z25.00000 E0.62891 F2400.00000
G1 X137.05887 Y100.08598 Z25.00000 E1.72045 F2400.00000
G1 X136.68600 Y99.70000 Z25.00000 E0.01771 F2400.00000
G1 X136.57401 Y99.69800 Z25.00000 E0.00361 F2400.00000
; Layers: 330
G0 X136.57401 Y99.69800 Z25.20000 F2400.00000
G1 X142.61200 Y99.80200 Z25.20000 E0.19928 F2400.00000
G1 X156.38300 Y100.04100 Z25.20000 E0.45451 F2400.00000
G1 X155.46500 Y152.92700 Z25.20000 E1.74550 F2400.00000
G1 X135.65601 Y152.58400 Z25.20000 E0.65379 F2400.00000
G1 X136.57401 Y99.69800 Z25.20000 E1.74550 F2400.00000
G1 X136.94686 Y100.08398 Z25.20000 E0.01771 F2400.00000
G1 X142.60544 Y100.18145 Z25.20000 E0.18676 F2400.00000
G1 X155.99697 Y100.41386 Z25.20000 E0.44199 F2400.00000
G1 X155.09214 Y152.54099 Z25.20000 E1.72045 F2400.00000
G1 X136.04204 Y152.21113 Z25.20000 E0.62875 F2400.00000
G1 X136.94686 Y100.08398 Z25.20000 E1.72046 F2400.00000
G1 X136.57401 Y99.69800 Z25.20000 E0.01771 F2400.00000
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
G1 X122.98097 Y99.84187 Z25.20000 E0.01771 F2400.00000
G1 X122.07713 Y151.96896 Z25.20000 E1.72045 F2400.00000
G1 X100.15202 Y151.58815 Z25.20000 E0.72364 F2400.00000
G1 X101.05586 Y99.46104 Z25.20000 E1.72045 F2400.00000
G1 X111.99941 Y99.65145 Z25.20000 E0.36119 F2400.00000
G1 X122.98097 Y99.84187 Z25.20000 E0.36245 F2400.00000
G1 X123.36700 Y99.46900 Z25.20000 E0.01771 F2400.00000
G1 X123.48500 Y99.47100 Z25.20000 E0.00380 F2400.00000
; Layers: 333
G0 X123.48500 Y99.47100 Z25.40000 F2400.00000
G1 X122.56800 Y152.35699 Z25.40000 E1.74550 F2400.00000
G1 X99.88600 Y151.96300 Z25.40000 E0.74862 F2400.00000
G1 X100.80300 Y99.07700 Z25.40000 E1.74550 F2400.00000
G1 X112.03100 Y99.27200 Z25.40000 E0.37058 F2400.00000
G1 X123.48500 Y99.47100 Z25.40000 E0.37804 F2400.00000
G1 X123.09898 Y99.84385 Z25.40000 E0.01771 F2400.00000
G1 X122.19514 Y151.97096 Z25.40000 E1.72045 F2400.00000
G1 X100.27202 Y151.59015 Z25.40000 E0.72357 F2400.00000
G1 X101.17586 Y99.46304 Z25.40000 E1.72045 F2400.00000
G1 X112.02441 Y99.65145 Z25.40000 E0.35806 F2400.00000
G1 X123.09898 Y99.84385 Z25.40000 E0.36552 F2400.00000
G1 X123.48500 Y99.47100 Z25.40000 E0.01771 F2400.00000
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
G1 X136.83386 Y100.08204 Z25.40000 E0.01771 F2400.00000
G1 X142.37642 Y100.17845 Z25.40000 E0.18293 F2400.00000
G1 X155.87898 Y100.41188 Z25.40000 E0.44565 F2400.00000
G1 X154.97514 Y152.53899 Z25.40000 E1.72045 F2400.00000
G1 X135.93003 Y152.20913 Z25.40000 E0.62858 F2400.00000
G1 X136.83386 Y100.08204 Z25.40000 E1.72045 F2400.00000
G1 X136.46100 Y99.69600 Z25.40000 E0.01771 F2400.00000
G1 X136.34900 Y99.69400 Z25.40000 E0.00361 F2400.00000
; Layers: 336
G0 X136.34900 Y99.69400 Z25.60000 F2400.00000
G1 X142.15401 Y99.79500 Z25.60000 E0.19159 F2400.00000
G1 X156.14799 Y100.03700 Z25.60000 E0.46187 F2400.00000
G1 X155.23100 Y152.92300 Z25.60000 E1.74550 F2400.00000
G1 X135.43201 Y152.58000 Z25.60000 E0.65346 F2400.00000
G1 X136.34900 Y99.69400 Z25.60000 E1.74550 F2400.00000
G1 X136.72186 Y100.08004 Z25.60000 E0.01771 F2400.00000
G1 X142.14743 Y100.17444 Z25.60000 E0.17907 F2400.00000
G1 X155.76197 Y100.40988 Z25.60000 E0.44935 F2400.00000
G1 X154.85814 Y152.53699 Z25.60000 E1.72045 F2400.00000
G1 X135.81803 Y152.20713 Z25.60000 E0.62842 F2400.00000
G1 X136.72186 Y100.08004 Z25.60000 E1.72045 F2400.00000
G1 X136.34900 Y99.69400 Z25.60000 E0.01771 F2400.00000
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
G1 X123.21598 Y99.84587 Z25.60000 E0.01771 F2400.00000
G1 X122.31213 Y151.97296 Z25.60000 E1.72045 F2400.00000
G1 X100.39202 Y151.59215 Z25.60000 E0.72347 F2400.00000
G1 X101.29586 Y99.46506 Z25.60000 E1.72045 F2400.00000
G1 X112.04941 Y99.65245 Z25.60000 E0.35492 F2400.00000
G1 X123.21598 Y99.84587 Z25.60000 E0.36855 F2400.00000
G1 X123.60200 Y99.47300 Z25.60000 E0.01771 F2400.00000
G1 X123.72000 Y99.47500 Z25.60000 E0.00380 F2400.00000
; Layers: 339
G0 X123.72000 Y99.47500 Z25.80000 F2400.00000
G1 X122.80200 Y152.36099 Z25.80000 E1.74550 F2400.00000
G1 X100.12500 Y151.96700 Z25.80000 E0.74845 F2400.00000
G1 X101.04300 Y99.08100 Z25.80000 E1.74550 F2400.00000
G1 X112.08100 Y99.27300 Z25.80000 E0.36431 F2400.00000
G1 X123.72000 Y99.47500 Z25.80000 E0.38414 F2400.00000
G1 X123.33397 Y99.84786 Z25.80000 E0.01771 F2400.00000
G1 X122.42915 Y151.97496 Z25.80000 E1.72045 F2400.00000
G1 X100.51103 Y151.59414 Z25.80000 E0.72341 F2400.00000
G1 X101.41586 Y99.46704 Z25.80000 E1.72045 F2400.00000
G1 X112.07441 Y99.65245 Z25.80000 E0.35179 F2400.00000
G1 X123.33397 Y99.84786 Z25.80000 E0.37162 F2400.00000
G1 X123.72000 Y99.47500 Z25.80000 E0.01771 F2400.00000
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
G1 X136.60986 Y100.07805 Z25.80000 E0.01771 F2400.00000
G1 X141.91941 Y100.17044 Z25.80000 E0.17524 F2400.00000
G1 X155.64498 Y100.40788 Z25.80000 E0.45301 F2400.00000
G1 X154.74015 Y152.53499 Z25.80000 E1.72045 F2400.00000
G1 X135.70503 Y152.20514 Z25.80000 E0.62825 F2400.00000
G1 X136.60986 Y100.07805 Z25.80000 E1.72045 F2400.00000
G1 X136.23700 Y99.69200 Z25.80000 E0.01771 F2400.00000
G1 X136.12399 Y99.69000 Z25.80000 E0.00365 F2400.00000
; Layers: 342
G0 X136.12399 Y99.69000 Z26.00000 F2400.00000
G1 X141.69701 Y99.78700 Z26.00000 E0.18394 F2400.00000
G1 X155.91299 Y100.03300 Z26.00000 E0.46920 F2400.00000
G1 X154.99600 Y152.91901 Z26.00000 E1.74550 F2400.00000
G1 X135.20700 Y152.57600 Z26.00000 E0.65314 F2400.00000
G1 X136.12399 Y99.69000 Z26.00000 E1.74550 F2400.00000
G1 X136.49686 Y100.07605 Z26.00000 E0.01771 F2400.00000
G1 X141.69042 Y100.16645 Z26.00000 E0.17141 F2400.00000
G1 X155.52697 Y100.40587 Z26.00000 E0.45667 F2400.00000
G1 X154.62314 Y152.53299 Z26.00000 E1.72045 F2400.00000
G1 X135.59302 Y152.20314 Z26.00000 E0.62809 F2400.00000
G1 X136.49686 Y100.07605 Z26.00000 E1.72045 F2400.00000
G1 X136.12399 Y99.69000 Z26.00000 E0.01771 F2400.00000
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
G1 X123.45098 Y99.84984 Z26.00000 E0.01771 F2400.00000
G1 X122.54713 Y151.97699 Z26.00000 E1.72045 F2400.00000
G1 X100.63102 Y151.59713 Z26.00000 E0.72334 F2400.00000
G1 X101.53487 Y99.47000 Z26.00000 E1.72045 F2400.00000
G1 X112.09943 Y99.65245 Z26.00000 E0.34868 F2400.00000
G1 X123.45098 Y99.84984 Z26.00000 E0.37466 F2400.00000
G1 X123.83700 Y99.47700 Z26.00000 E0.01771 F2400.00000
G1 X123.95400 Y99.47900 Z26.00000 E0.00377 F2400.00000
; Layers: 345
G0 X123.95400 Y99.47900 Z26.20000 F2400.00000
G1 X123.03700 Y152.36501 Z26.20000 E1.74550 F2400.00000
G1 X100.36500 Y151.97200 Z26.20000 E0.74829 F2400.00000
G1 X101.28200 Y99.08600 Z26.20000 E1.74550 F2400.00000
G1 X112.13200 Y99.27400 Z26.20000 E0.35810 F2400.00000
G1 X123.95400 Y99.47900 Z26.20000 E0.39018 F2400.00000
G1 X123.56798 Y99.85186 Z26.20000 E0.01771 F2400.00000
G1 X122.66414 Y151.97899 Z26.20000 E1.72045 F2400.00000
G1 X100.75102 Y151.59913 Z26.20000 E0.72324 F2400.00000
G1 X101.65486 Y99.47202 Z26.20000 E1.72045 F2400.00000
G1 X112.12543 Y99.65345 Z26.20000 E0.34558 F2400.00000
G1 X123.56798 Y99.85186 Z26.20000 E0.37766 F2400.00000
G1 X123.95400 Y99.47900 Z26.20000 E0.01771 F2400.00000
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
G1 X136.38486 Y100.07405 Z26.20000 E0.01771 F2400.00000
G1 X141.46142 Y100.16244 Z26.20000 E0.16755 F2400.00000
G1 X155.40998 Y100.40387 Z26.20000 E0.46037 F2400.00000
G1 X154.50613 Y152.53099 Z26.20000 E1.72045 F2400.00000
G1 X135.48102 Y152.20114 Z26.20000 E0.62792 F2400.00000
G1 X136.38486 Y100.07405 Z26.20000 E1.72045 F2400.00000
G1 X136.01199 Y99.68800 Z26.20000 E0.01771 F2400.00000
G1 X135.89900 Y99.68600 Z26.20000 E0.00365 F2400.00000
; Layers: 348
G0 X135.89900 Y99.68600 Z26.40000 F2400.00000
G1 X141.24001 Y99.77900 Z26.40000 E0.17628 F2400.00000
G1 X155.67900 Y100.02900 Z26.40000 E0.47656 F2400.00000
G1 X154.76100 Y152.91499 Z26.40000 E1.74550 F2400.00000
G1 X134.98199 Y152.57201 Z26.40000 E0.65281 F2400.00000
G1 X135.89900 Y99.68600 Z26.40000 E1.74550 F2400.00000
G1 X136.27187 Y100.07205 Z26.40000 E0.01771 F2400.00000
G1 X141.23342 Y100.15844 Z26.40000 E0.16376 F2400.00000
G1 X155.29297 Y100.40187 Z26.40000 E0.46403 F2400.00000
G1 X154.38815 Y152.52897 Z26.40000 E1.72045 F2400.00000
G1 X135.36802 Y152.19914 Z26.40000 E0.62776 F2400.00000
G1 X136.27187 Y100.07205 Z26.40000 E1.72045 F2400.00000
G1 X135.89900 Y99.68600 Z26.40000 E0.01771 F2400.00000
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
G1 X123.68597 Y99.85385 Z26.40000 E0.01771 F2400.00000
G1 X122.78114 Y151.98098 Z26.40000 E1.72045 F2400.00000
G1 X100.87102 Y151.60113 Z26.40000 E0.72314 F2400.00000
G1 X101.77486 Y99.47400 Z26.40000 E1.72045 F2400.00000
G1 X112.15042 Y99.65345 Z26.40000 E0.34244 F2400.00000
G1 X123.68597 Y99.85385 Z26.40000 E0.38073 F2400.00000
G1 X124.07200 Y99.48100 Z26.40000 E0.01771 F2400.00000
G1 X124.18900 Y99.48300 Z26.40000 E0.00377 F2400.00000
; Layers: 351
G0 X124.18900 Y99.48300 Z26.60000 F2400.00000
G1 X123.27200 Y152.36900 Z26.60000 E1.74550 F2400.00000
G1 X100.60500 Y151.97600 Z26.60000 E0.74812 F2400.00000
G1 X101.52200 Y99.09000 Z26.60000 E1.74550 F2400.00000
G1 X112.18200 Y99.27500 Z26.60000 E0.35183 F2400.00000
G1 X124.18900 Y99.48300 Z26.60000 E0.39629 F2400.00000
G1 X123.80298 Y99.85587 Z26.60000 E0.01771 F2400.00000
G1 X122.89914 Y151.98298 Z26.60000 E1.72045 F2400.00000
G1 X100.99103 Y151.60313 Z26.60000 E0.72308 F2400.00000
G1 X101.89487 Y99.47602 Z26.60000 E1.72045 F2400.00000
G1 X112.17542 Y99.65444 Z26.60000 E0.33931 F2400.00000
G1 X123.80298 Y99.85587 Z26.60000 E0.38377 F2400.00000
G1 X124.18900 Y99.48300 Z26.60000 E0.01771 F2400.00000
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
G1 X136.15987 Y100.07005 Z26.60000 E0.01771 F2400.00000
G1 X141.00441 Y100.15444 Z26.60000 E0.15989 F2400.00000
G1 X155.17498 Y100.39987 Z26.60000 E0.46770 F2400.00000
G1 X154.27113 Y152.52697 Z26.60000 E1.72045 F2400.00000
G1 X135.25602 Y152.19715 Z26.60000 E0.62759 F2400.00000
G1 X136.15987 Y100.07005 Z26.60000 E1.72045 F2400.00000
G1 X135.78700 Y99.68400 Z26.60000 E0.01771 F2400.00000
G1 X135.67500 Y99.68200 Z26.60000 E0.00361 F2400.00000
; Layers: 354
G0 X135.67500 Y99.68200 Z26.80000 F2400.00000
G1 X140.78200 Y99.77100 Z26.80000 E0.16856 F2400.00000
G1 X155.44400 Y100.02500 Z26.80000 E0.48392 F2400.00000
G1 X154.52699 Y152.91100 Z26.80000 E1.74550 F2400.00000
G1 X134.75700 Y152.56799 Z26.80000 E0.65251 F2400.00000
G1 X135.67500 Y99.68200 Z26.80000 E1.74550 F2400.00000
G1 X136.04786 Y100.06805 Z26.80000 E0.01771 F2400.00000
G1 X140.77540 Y100.15045 Z26.80000 E0.15603 F2400.00000
G1 X155.05798 Y100.39787 Z26.80000 E0.47140 F2400.00000
G1 X154.15413 Y152.52497 Z26.80000 E1.72045 F2400.00000
G1 X135.14303 Y152.19513 Z26.80000 E0.62746 F2400.00000
G1 X136.04786 Y100.06805 Z26.80000 E1.72045 F2400.00000
G1 X135.67500 Y99.68200 Z26.80000 E0.01771 F2400.00000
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
G1 X123.91998 Y99.85786 Z26.80000 E0.01771 F2400.00000
G1 X123.01614 Y151.98498 Z26.80000 E1.72045 F2400.00000
G1 X101.11003 Y151.60513 Z26.80000 E0.72301 F2400.00000
G1 X102.01485 Y99.47802 Z26.80000 E1.72045 F2400.00000
G1 X112.20042 Y99.65444 Z26.80000 E0.33617 F2400.00000
G1 X123.91998 Y99.85786 Z26.80000 E0.38680 F2400.00000
G1 X124.30600 Y99.48500 Z26.80000 E0.01771 F2400.00000
G1 X124.42400 Y99.48700 Z26.80000 E0.00380 F2400.00000
; Layers: 357
G0 X124.42400 Y99.48700 Z27.00000 F2400.00000
G1 X123.50600 Y152.37300 Z27.00000 E1.74550 F2400.00000
G1 X100.84400 Y151.98000 Z27.00000 E0.74796 F2400.00000
G1 X101.76200 Y99.09400 Z27.00000 E1.74550 F2400.00000
G1 X112.23200 Y99.27600 Z27.00000 E0.34556 F2400.00000
G1 X124.42400 Y99.48700 Z27.00000 E0.40240 F2400.00000
G1 X124.03797 Y99.85988 Z27.00000 E0.01771 F2400.00000
G1 X123.13314 Y151.98698 Z27.00000 E1.72045 F2400.00000
G1 X101.23003 Y151.60713 Z27.00000 E0.72291 F2400.00000
G1 X102.13486 Y99.48004 Z27.00000 E1.72045 F2400.00000
G1 X112.22542 Y99.65544 Z27.00000 E0.33304 F2400.00000
G1 X124.03797 Y99.85988 Z27.00000 E0.38987 F2400.00000
G1 X124.42400 Y99.48700 Z27.00000 E0.01771 F2400.00000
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
G1 X135.93486 Y100.06606 Z27.00000 E0.01771 F2400.00000
G1 X140.54741 Y100.14644 Z27.00000 E0.15224 F2400.00000
G1 X154.94097 Y100.39587 Z27.00000 E0.47506 F2400.00000
G1 X154.03614 Y152.52297 Z27.00000 E1.72045 F2400.00000
G1 X135.03103 Y152.19314 Z27.00000 E0.62726 F2400.00000
G1 X135.93486 Y100.06606 Z27.00000 E1.72045 F2400.00000
G1 X135.56200 Y99.68000 Z27.00000 E0.01771 F2400.00000
G1 X135.45000 Y99.67800 Z27.00000 E0.00361 F2400.00000
; Layers: 360
G0 X135.45000 Y99.67800 Z27.20000 F2400.00000
G1 X140.32500 Y99.76300 Z27.20000 E0.16090 F2400.00000
G1 X155.20900 Y100.02100 Z27.20000 E0.49125 F2400.00000
G1 X154.29201 Y152.90700 Z27.20000 E1.74550 F2400.00000
G1 X134.53300 Y152.56400 Z27.20000 E0.65215 F2400.00000
G1 X135.45000 Y99.67800 Z27.20000 E1.74550 F2400.00000
G1 X135.82286 Y100.06406 Z27.20000 E0.01771 F2400.00000
G1 X140.31840 Y100.14244 Z27.20000 E0.14838 F2400.00000
G1 X154.82298 Y100.39387 Z27.20000 E0.47872 F2400.00000
G1 X153.91914 Y152.52097 Z27.20000 E1.72045 F2400.00000
G1 X134.91903 Y152.19114 Z27.20000 E0.62710 F2400.00000
G1 X135.82286 Y100.06406 Z27.20000 E1.72045 F2400.00000
G1 X135.45000 Y99.67800 Z27.20000 E0.01771 F2400.00000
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
G1 X124.15498 Y99.86186 Z27.20000 E0.01771 F2400.00000
G1 X123.25114 Y151.98898 Z27.20000 E1.72045 F2400.00000
G1 X101.35002 Y151.60913 Z27.20000 E0.72285 F2400.00000
G1 X102.25386 Y99.48203 Z27.20000 E1.72045 F2400.00000
G1 X112.25042 Y99.65544 Z27.20000 E0.32994 F2400.00000
G1 X124.15498 Y99.86186 Z27.20000 E0.39291 F2400.00000
G1 X124.54100 Y99.48900 Z27.20000 E0.01771 F2400.00000
G1 X124.65900 Y99.49100 Z27.20000 E0.00380 F2400.00000
; Layers: 363
G0 X124.65900 Y99.49100 Z27.40000 F2400.00000
G1 X123.74100 Y152.37700 Z27.40000 E1.74550 F2400.00000
G1 X101.08400 Y151.98399 Z27.40000 E0.74779 F2400.00000
G1 X102.00100 Y99.09800 Z27.40000 E1.74550 F2400.00000
G1 X112.28300 Y99.27600 Z27.40000 E0.33936 F2400.00000
G1 X124.65900 Y99.49100 Z27.40000 E0.40847 F2400.00000
G1 X124.27297 Y99.86385 Z27.40000 E0.01771 F2400.00000
G1 X123.36814 Y151.99097 Z27.40000 E1.72045 F2400.00000
G1 X101.47002 Y151.61113 Z27.40000 E0.72275 F2400.00000
G1 X102.37386 Y99.48401 Z27.40000 E1.72045 F2400.00000
G1 X112.27642 Y99.65544 Z27.40000 E0.32683 F2400.00000
G1 X124.27297 Y99.86385 Z27.40000 E0.39595 F2400.00000
G1 X124.65900 Y99.49100 Z27.40000 E0.01771 F2400.00000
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
G1 X135.71085 Y100.06206 Z27.40000 E0.01771 F2400.00000
G1 X140.09040 Y100.13845 Z27.40000 E0.14455 F2400.00000
G1 X154.70597 Y100.39186 Z27.40000 E0.48239 F2400.00000
G1 X153.80214 Y152.51897 Z27.40000 E1.72045 F2400.00000
G1 X134.80603 Y152.18914 Z27.40000 E0.62697 F2400.00000
G1 X135.71085 Y100.06206 Z27.40000 E1.72045 F2400.00000
G1 X135.33800 Y99.67600 Z27.40000 E0.01771 F2400.00000
G1 X135.22501 Y99.67400 Z27.40000 E0.00365 F2400.00000
; Layers: 366
G0 X135.22501 Y99.67400 Z27.60000 F2400.00000
G1 X139.86800 Y99.75500 Z27.60000 E0.15324 F2400.00000
G1 X154.97501 Y100.01700 Z27.60000 E0.49861 F2400.00000
G1 X154.05701 Y152.90300 Z27.60000 E1.74550 F2400.00000
G1 X134.30800 Y152.56000 Z27.60000 E0.65182 F2400.00000
G1 X135.22501 Y99.67400 Z27.60000 E1.74550 F2400.00000
G1 X135.59787 Y100.06007 Z27.60000 E0.01771 F2400.00000
G1 X139.86140 Y100.13444 Z27.60000 E0.14072 F2400.00000
G1 X154.58898 Y100.38986 Z27.60000 E0.48608 F2400.00000
G1 X153.68415 Y152.51697 Z27.60000 E1.72045 F2400.00000
G1 X134.69402 Y152.18714 Z27.60000 E0.62677 F2400.00000
G1 X135.59787 Y100.06007 Z27.60000 E1.72045 F2400.00000
G1 X135.22501 Y99.67400 Z27.60000 E0.01771 F2400.00000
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
G1 X124.38998 Y99.86587 Z27.60000 E0.01771 F2400.00000
G1 X123.48614 Y151.99297 Z27.60000 E1.72045 F2400.00000
G1 X101.59002 Y151.61313 Z27.60000 E0.72268 F2400.00000
G1 X102.49387 Y99.48603 Z27.60000 E1.72045 F2400.00000
G1 X112.30142 Y99.65644 Z27.60000 E0.32370 F2400.00000
G1 X124.38998 Y99.86587 Z27.60000 E0.39898 F2400.00000
G1 X124.77600 Y99.49300 Z27.60000 E0.01771 F2400.00000
G1 X124.89300 Y99.49500 Z27.60000 E0.00377 F2400.00000
; Layers: 369
G0 X124.89300 Y99.49500 Z27.80000 F2400.00000
G1 X123.97600 Y152.38100 Z27.80000 E1.74550 F2400.00000
G1 X101.32400 Y151.98801 Z27.80000 E0.74763 F2400.00000
G1 X102.24100 Y99.10200 Z27.80000 E1.74550 F2400.00000
G1 X112.33300 Y99.27700 Z27.80000 E0.33309 F2400.00000
G1 X124.89300 Y99.49500 Z27.80000 E0.41454 F2400.00000
G1 X124.50698 Y99.86786 Z27.80000 E0.01771 F2400.00000
G1 X123.60313 Y151.99497 Z27.80000 E1.72045 F2400.00000
G1 X101.71002 Y151.61515 Z27.80000 E0.72258 F2400.00000
G1 X102.61386 Y99.48802 Z27.80000 E1.72045 F2400.00000
G1 X112.32642 Y99.65644 Z27.80000 E0.32056 F2400.00000
G1 X124.50698 Y99.86786 Z27.80000 E0.40202 F2400.00000
G1 X124.89300 Y99.49500 Z27.80000 E0.01771 F2400.00000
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
G1 X135.48587 Y100.05806 Z27.80000 E0.01771 F2400.00000
G1 X139.63240 Y100.13044 Z27.80000 E0.13686 F2400.00000
G1 X154.47097 Y100.38786 Z27.80000 E0.48975 F2400.00000
G1 X153.56714 Y152.51497 Z27.80000 E1.72045 F2400.00000
G1 X134.58202 Y152.18515 Z27.80000 E0.62660 F2400.00000
G1 X135.48587 Y100.05806 Z27.80000 E1.72045 F2400.00000
G1 X135.11301 Y99.67200 Z27.80000 E0.01771 F2400.00000
G1 X135.00101 Y99.67000 Z27.80000 E0.00361 F2400.00000
; Layers: 372
G0 X135.00101 Y99.67000 Z28.00000 F2400.00000
G1 X139.41100 Y99.74700 Z28.00000 E0.14555 F2400.00000
G1 X154.74001 Y100.01300 Z28.00000 E0.50593 F2400.00000
G1 X153.82300 Y152.89900 Z28.00000 E1.74550 F2400.00000
G1 X134.08299 Y152.55600 Z28.00000 E0.65152 F2400.00000
G1 X135.00101 Y99.67000 Z28.00000 E1.74550 F2400.00000
G1 X135.37386 Y100.05607 Z28.00000 E0.01771 F2400.00000
G1 X139.40439 Y100.12644 Z28.00000 E0.13303 F2400.00000
G1 X154.35398 Y100.38586 Z28.00000 E0.49341 F2400.00000
G1 X153.45013 Y152.51297 Z28.00000 E1.72045 F2400.00000
G1 X134.46902 Y152.18315 Z28.00000 E0.62647 F2400.00000
G1 X135.37386 Y100.05607 Z28.00000 E1.72045 F2400.00000
G1 X135.00101 Y99.67000 Z28.00000 E0.01771 F2400.00000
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
G1 X124.62497 Y99.86988 Z28.00000 E0.01771 F2400.00000
G1 X123.72015 Y151.99697 Z28.00000 E1.72045 F2400.00000
G1 X101.82903 Y151.61715 Z28.00000 E0.72252 F2400.00000
G1 X102.73386 Y99.49004 Z28.00000 E1.72045 F2400.00000
G1 X112.35142 Y99.65744 Z28.00000 E0.31743 F2400.00000
G1 X124.62497 Y99.86988 Z28.00000 E0.40509 F2400.00000
G1 X125.01100 Y99.49700 Z28.00000 E0.01771 F2400.00000
G1 X125.12800 Y99.49900 Z28.00000 E0.00377 F2400.00000
; Layers: 375
G0 X125.12800 Y99.49900 Z28.20000 F2400.00000
G1 X124.21100 Y152.38499 Z28.20000 E1.74550 F2400.00000
G1 X101.56300 Y151.99200 Z28.20000 E0.74750 F2400.00000
G1 X102.48000 Y99.10600 Z28.20000 E1.74550 F2400.00000
G1 X112.38300 Y99.27800 Z28.20000 E0.32685 F2400.00000
G1 X125.12800 Y99.49900 Z28.20000 E0.42065 F2400.00000
G1 X124.74198 Y99.87186 Z28.20000 E0.01771 F2400.00000
G1 X123.83813 Y151.99897 Z28.20000 E1.72045 F2400.00000
G1 X101.94903 Y151.61915 Z28.20000 E0.72245 F2400.00000
G1 X102.85287 Y99.49204 Z28.20000 E1.72045 F2400.00000
G1 X112.37642 Y99.65744 Z28.20000 E0.31432 F2400.00000
G1 X124.74198 Y99.87186 Z28.20000 E0.40812 F2400.00000
G1 X125.12800 Y99.49900 Z28.20000 E0.01771 F2400.00000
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
G1 X135.26086 Y100.05498 Z28.20000 E0.01771 F2400.00000
G1 X139.17544 Y100.12244 Z28.20000 E0.12920 F2400.00000
G1 X154.23697 Y100.38386 Z28.20000 E0.49711 F2400.00000
G1 X153.33215 Y152.51098 Z28.20000 E1.72045 F2400.00000
G1 X134.35702 Y152.18213 Z28.20000 E0.62627 F2400.00000
G1 X135.26086 Y100.05498 Z28.20000 E1.72045 F2400.00000
G1 X134.88800 Y99.66900 Z28.20000 E0.01771 F2400.00000
G1 X134.77600 Y99.66700 Z28.20000 E0.00361 F2400.00000
; Layers: 378
G0 X134.77600 Y99.66700 Z28.40000 F2400.00000
G1 X138.95300 Y99.73900 Z28.40000 E0.13786 F2400.00000
G1 X154.50500 Y100.00900 Z28.40000 E0.51329 F2400.00000
G1 X153.58800 Y152.89500 Z28.40000 E1.74550 F2400.00000
G1 X133.85899 Y152.55299 Z28.40000 E0.65115 F2400.00000
G1 X134.77600 Y99.66700 Z28.40000 E1.74550 F2400.00000
G1 X135.14887 Y100.05298 Z28.40000 E0.01771 F2400.00000
G1 X138.94644 Y100.11844 Z28.40000 E0.12534 F2400.00000
G1 X154.11898 Y100.38186 Z28.40000 E0.50077 F2400.00000
G1 X153.21513 Y152.50898 Z28.40000 E1.72045 F2400.00000
G1 X134.24502 Y152.18013 Z28.40000 E0.62611 F2400.00000
G1 X135.14887 Y100.05298 Z28.40000 E1.72045 F2400.00000
G1 X134.77600 Y99.66700 Z28.40000 E0.01771 F2400.00000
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
G1 X124.85898 Y99.87388 Z28.40000 E0.01771 F2400.00000
G1 X123.95514 Y152.00097 Z28.40000 E1.72045 F2400.00000
G1 X102.06902 Y151.62115 Z28.40000 E0.72235 F2400.00000
G1 X102.97286 Y99.49502 Z28.40000 E1.72042 F2400.00000
G1 X112.40143 Y99.65844 Z28.40000 E0.31119 F2400.00000
G1 X124.85898 Y99.87388 Z28.40000 E0.41116 F2400.00000
G1 X125.24500 Y99.50100 Z28.40000 E0.01771 F2400.00000
G1 X125.36300 Y99.50300 Z28.40000 E0.00380 F2400.00000
; Layers: 381
G0 X125.36300 Y99.50300 Z28.60000 F2400.00000
G1 X124.44500 Y152.38901 Z28.60000 E1.74550 F2400.00000
G1 X101.80300 Y151.99699 Z28.60000 E0.74730 F2400.00000
G1 X102.72000 Y99.11100 Z28.60000 E1.74550 F2400.00000
G1 X112.43400 Y99.27900 Z28.60000 E0.32061 F2400.00000
G1 X125.36300 Y99.50300 Z28.60000 E0.42672 F2400.00000
G1 X124.97697 Y99.87587 Z28.60000 E0.01771 F2400.00000
G1 X124.07214 Y152.00300 Z28.60000 E1.72045 F2400.00000
G1 X102.18902 Y151.62412 Z28.60000 E0.72225 F2400.00000
G1 X103.09287 Y99.49701 Z28.60000 E1.72045 F2400.00000
G1 X112.42743 Y99.65844 Z28.60000 E0.30809 F2400.00000
G1 X124.97697 Y99.87587 Z28.60000 E0.41420 F2400.00000
G1 X125.36300 Y99.50300 Z28.60000 E0.01771 F2400.00000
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
G1 X135.03686 Y100.05098 Z28.60000 E0.01771 F2400.00000
G1 X138.71844 Y100.11444 Z28.60000 E0.12151 F2400.00000
G1 X154.00198 Y100.37986 Z28.60000 E0.50443 F2400.00000
G1 X153.09813 Y152.50698 Z28.60000 E1.72045 F2400.00000
G1 X134.13203 Y152.17813 Z28.60000 E0.62598 F2400.00000
G1 X135.03686 Y100.05098 Z28.60000 E1.72045 F2400.00000
G1 X134.66400 Y99.66500 Z28.60000 E0.01771 F2400.00000
G1 X134.55099 Y99.66300 Z28.60000 E0.00365 F2400.00000
; Layers: 384
G0 X134.55099 Y99.66300 Z28.80000 F2400.00000
G1 X138.49600 Y99.73100 Z28.80000 E0.13020 F2400.00000
G1 X154.27100 Y100.00500 Z28.80000 E0.52065 F2400.00000
G1 X153.35300 Y152.89101 Z28.80000 E1.74550 F2400.00000
G1 X133.63400 Y152.54900 Z28.80000 E0.65082 F2400.00000
G1 X134.55099 Y99.66300 Z28.80000 E1.74550 F2400.00000
G1 X134.92386 Y100.04899 Z28.80000 E0.01771 F2400.00000
G1 X138.48944 Y100.11045 Z28.80000 E0.11768 F2400.00000
G1 X153.88497 Y100.37785 Z28.80000 E0.50813 F2400.00000
G1 X152.98014 Y152.50498 Z28.80000 E1.72045 F2400.00000
G1 X134.02002 Y152.17613 Z28.80000 E0.62578 F2400.00000
G1 X134.92386 Y100.04899 Z28.80000 E1.72045 F2400.00000
G1 X134.55099 Y99.66300 Z28.80000 E0.01771 F2400.00000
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
G1 X125.09398 Y99.87785 Z28.80000 E0.01771 F2400.00000
G1 X124.19014 Y152.00499 Z28.80000 E1.72045 F2400.00000
G1 X102.30902 Y151.62612 Z28.80000 E0.72219 F2400.00000
G1 X103.21286 Y99.49899 Z28.80000 E1.72045 F2400.00000
G1 X112.45243 Y99.65844 Z28.80000 E0.30495 F2400.00000
G1 X125.09398 Y99.87785 Z28.80000 E0.41723 F2400.00000
G1 X125.48000 Y99.50500 Z28.80000 E0.01771 F2400.00000
G1 X125.59700 Y99.50700 Z28.80000 E0.00377 F2400.00000
; Layers: 387
G0 X125.59700 Y99.50700 Z29.00000 F2400.00000
G1 X124.68000 Y152.39301 Z29.00000 E1.74550 F2400.00000
G1 X102.04200 Y152.00101 Z29.00000 E0.74717 F2400.00000
G1 X102.96000 Y99.11500 Z29.00000 E1.74550 F2400.00000
G1 X112.48400 Y99.28000 Z29.00000 E0.31434 F2400.00000
G1 X125.59700 Y99.50700 Z29.00000 E0.43279 F2400.00000
G1 X125.21098 Y99.87988 Z29.00000 E0.01771 F2400.00000
G1 X124.30714 Y152.00699 Z29.00000 E1.72045 F2400.00000
G1 X102.42803 Y151.62813 Z29.00000 E0.72212 F2400.00000
G1 X103.33286 Y99.50101 Z29.00000 E1.72045 F2400.00000
G1 X112.47743 Y99.65944 Z29.00000 E0.30182 F2400.00000
G1 X125.21098 Y99.87988 Z29.00000 E0.42027 F2400.00000
G1 X125.59700 Y99.50700 Z29.00000 E0.01771 F2400.00000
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
G1 X134.81186 Y100.04699 Z29.00000 E0.01771 F2400.00000
G1 X138.26043 Y100.10644 Z29.00000 E0.11382 F2400.00000
G1 X153.76698 Y100.37585 Z29.00000 E0.51179 F2400.00000
G1 X152.86313 Y152.50298 Z29.00000 E1.72045 F2400.00000
G1 X133.90803 Y152.17414 Z29.00000 E0.62561 F2400.00000
G1 X134.81186 Y100.04699 Z29.00000 E1.72045 F2400.00000
G1 X134.43900 Y99.66100 Z29.00000 E0.01771 F2400.00000
G1 X134.32600 Y99.65900 Z29.00000 E0.00365 F2400.00000
; Layers: 390
G0 X134.32600 Y99.65900 Z29.20000 F2400.00000
G1 X138.03900 Y99.72300 Z29.20000 E0.12255 F2400.00000
G1 X154.03600 Y100.00100 Z29.20000 E0.52798 F2400.00000
G1 X153.11900 Y152.88699 Z29.20000 E1.74550 F2400.00000
G1 X133.40900 Y152.54500 Z29.20000 E0.65053 F2400.00000
G1 X134.32600 Y99.65900 Z29.20000 E1.74550 F2400.00000
G1 X134.69887 Y100.04498 Z29.20000 E0.01771 F2400.00000
G1 X138.03243 Y100.10244 Z29.20000 E0.11002 F2400.00000
G1 X153.64997 Y100.37385 Z29.20000 E0.51546 F2400.00000
G1 X152.74614 Y152.50097 Z29.20000 E1.72045 F2400.00000
G1 X133.79502 Y152.17214 Z29.20000 E0.62548 F2400.00000
G1 X134.69887 Y100.04498 Z29.20000 E1.72045 F2400.00000
G1 X134.32600 Y99.65900 Z29.20000 E0.01771 F2400.00000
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
G1 X125.32897 Y99.88187 Z29.20000 E0.01771 F2400.00000
G1 X124.42513 Y152.00899 Z29.20000 E1.72045 F2400.00000
G1 X102.54803 Y151.63013 Z29.20000 E0.72205 F2400.00000
G1 X103.45286 Y99.50300 Z29.20000 E1.72045 F2400.00000
G1 X112.50243 Y99.65944 Z29.20000 E0.29868 F2400.00000
G1 X125.32897 Y99.88187 Z29.20000 E0.42334 F2400.00000
G1 X125.71500 Y99.50900 Z29.20000 E0.01771 F2400.00000
G1 X125.83200 Y99.51100 Z29.20000 E0.00377 F2400.00000
; Layers: 393
G0 X125.83200 Y99.51100 Z29.40000 F2400.00000
G1 X124.91500 Y152.39700 Z29.40000 E1.74550 F2400.00000
G1 X102.28200 Y152.00500 Z29.40000 E0.74700 F2400.00000
G1 X103.19900 Y99.11900 Z29.40000 E1.74550 F2400.00000
G1 X112.53400 Y99.28100 Z29.40000 E0.30810 F2400.00000
G1 X125.83200 Y99.51100 Z29.40000 E0.43890 F2400.00000
G1 X125.44598 Y99.88388 Z29.40000 E0.01771 F2400.00000
G1 X124.54214 Y152.01099 Z29.40000 E1.72045 F2400.00000
G1 X102.66802 Y151.63213 Z29.40000 E0.72195 F2400.00000
G1 X103.57186 Y99.50503 Z29.40000 E1.72045 F2400.00000
G1 X112.52742 Y99.66044 Z29.40000 E0.29558 F2400.00000
G1 X125.44598 Y99.88388 Z29.40000 E0.42638 F2400.00000
G1 X125.83200 Y99.51100 Z29.40000 E0.01771 F2400.00000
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
G1 X134.58687 Y100.04298 Z29.40000 E0.01771 F2400.00000
G1 X137.80343 Y100.09844 Z29.40000 E0.10616 F2400.00000
G1 X153.53298 Y100.37185 Z29.40000 E0.51915 F2400.00000
G1 X152.62815 Y152.49897 Z29.40000 E1.72045 F2400.00000
G1 X133.68302 Y152.17014 Z29.40000 E0.62528 F2400.00000
G1 X134.58687 Y100.04298 Z29.40000 E1.72045 F2400.00000
G1 X134.21400 Y99.65700 Z29.40000 E0.01771 F2400.00000
G1 X134.10201 Y99.65500 Z29.40000 E0.00361 F2400.00000
; Layers: 396
G0 X134.10201 Y99.65500 Z29.60000 F2400.00000
G1 X137.58099 Y99.71500 Z29.60000 E0.11482 F2400.00000
G1 X153.80099 Y99.99700 Z29.60000 E0.53534 F2400.00000
G1 X152.88400 Y152.88300 Z29.60000 E1.74550 F2400.00000
G1 X133.18500 Y152.54100 Z29.60000 E0.65017 F2400.00000
G1 X134.10201 Y99.65500 Z29.60000 E1.74550 F2400.00000
G1 X134.47487 Y100.04099 Z29.60000 E0.01771 F2400.00000
G1 X137.57442 Y100.09444 Z29.60000 E0.10230 F2400.00000
G1 X153.41497 Y100.36985 Z29.60000 E0.52282 F2400.00000
G1 X152.51114 Y152.49697 Z29.60000 E1.72045 F2400.00000
G1 X133.57102 Y152.16814 Z29.60000 E0.62512 F2400.00000
G1 X134.47487 Y100.04099 Z29.60000 E1.72045 F2400.00000
G1 X134.10201 Y99.65500 Z29.60000 E0.01771 F2400.00000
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
G1 X125.56397 Y99.88587 Z29.60000 E0.01771 F2400.00000
G1 X124.65914 Y152.01299 Z29.60000 E1.72045 F2400.00000
G1 X102.78802 Y151.63413 Z29.60000 E0.72186 F2400.00000
G1 X103.69186 Y99.50702 Z29.60000 E1.72045 F2400.00000
G1 X112.55243 Y99.66044 Z29.60000 E0.29244 F2400.00000
G1 X125.56397 Y99.88587 Z29.60000 E0.42945 F2400.00000
G1 X125.95000 Y99.51300 Z29.60000 E0.01771 F2400.00000
G1 X126.06700 Y99.51600 Z29.60000 E0.00377 F2400.00000
; Layers: 399
G0 X126.06700 Y99.51600 Z29.80000 F2400.00000
G1 X125.15000 Y152.40199 Z29.80000 E1.74550 F2400.00000
G1 X102.52200 Y152.00900 Z29.80000 E0.74684 F2400.00000
G1 X103.43900 Y99.12300 Z29.80000 E1.74550 F2400.00000
G1 X112.58500 Y99.28200 Z29.80000 E0.30186 F2400.00000
G1 X126.06700 Y99.51600 Z29.80000 E0.44497 F2400.00000
G1 X125.68098 Y99.88886 Z29.80000 E0.01771 F2400.00000
G1 X124.77714 Y152.01596 Z29.80000 E1.72045 F2400.00000
G1 X102.90803 Y151.63615 Z29.80000 E0.72179 F2400.00000
G1 X103.81187 Y99.50904 Z29.80000 E1.72045 F2400.00000
G1 X112.57841 Y99.66144 Z29.80000 E0.28934 F2400.00000
G1 X125.68098 Y99.88886 Z29.80000 E0.43245 F2400.00000
G1 X126.06700 Y99.51600 Z29.80000 E0.01771 F2400.00000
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
G1 X134.36186 Y100.03898 Z29.80000 E0.01771 F2400.00000
G1 X137.34643 Y100.09044 Z29.80000 E0.09851 F2400.00000
G1 X153.29798 Y100.36785 Z29.80000 E0.52648 F2400.00000
G1 X152.39413 Y152.49496 Z29.80000 E1.72045 F2400.00000
G1 X133.45803 Y152.16615 Z29.80000 E0.62499 F2400.00000
G1 X134.36186 Y100.03898 Z29.80000 E1.72045 F2400.00000
G1 X133.98900 Y99.65300 Z29.80000 E0.01771 F2400.00000
G1 X133.87700 Y99.65100 Z29.80000 E0.00361 F2400.00000
; Layers: 402
G0 X133.87700 Y99.65100 Z30.00000 F2400.00000
G1 X137.12399 Y99.70700 Z30.00000 E0.10717 F2400.00000
G1 X153.56700 Y99.99200 Z30.00000 E0.54270 F2400.00000
G1 X152.64900 Y152.87801 Z30.00000 E1.74550 F2400.00000
G1 X132.96001 Y152.53700 Z30.00000 E0.64983 F2400.00000
G1 X133.87700 Y99.65100 Z30.00000 E1.74550 F2400.00000
G1 X134.24986 Y100.03699 Z30.00000 E0.01771 F2400.00000
G1 X137.11743 Y100.08644 Z30.00000 E0.09464 F2400.00000
G1 X153.18097 Y100.36486 Z30.00000 E0.53018 F2400.00000
G1 X152.27615 Y152.49199 Z30.00000 E1.72045 F2400.00000
G1 X133.34603 Y152.16413 Z30.00000 E0.62479 F2400.00000
G1 X134.24986 Y100.03699 Z30.00000 E1.72045 F2400.00000
G1 X133.87700 Y99.65100 Z30.00000 E0.01771 F2400.00000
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
G1 X125.79798 Y99.89084 Z30.00000 E0.01771 F2400.00000
G1 X124.89413 Y152.01797 Z30.00000 E1.72045 F2400.00000
G1 X103.02802 Y151.63815 Z30.00000 E0.72169 F2400.00000
G1 X103.93186 Y99.51102 Z30.00000 E1.72045 F2400.00000
G1 X112.60341 Y99.66144 Z30.00000 E0.28620 F2400.00000
G1 X125.79798 Y99.89084 Z30.00000 E0.43549 F2400.00000
G1 X126.18400 Y99.51800 Z30.00000 E0.01771 F2400.00000
G1 X126.30200 Y99.52000 Z30.00000 E0.00380 F2400.00000
; Layers: 405
G0 X126.30200 Y99.52000 Z30.20000 F2400.00000
G1 X125.38400 Y152.40601 Z30.20000 E1.74550 F2400.00000
G1 X102.76100 Y152.01300 Z30.20000 E0.74667 F2400.00000
G1 X103.67900 Y99.12700 Z30.20000 E1.74550 F2400.00000
G1 X112.63500 Y99.28300 Z30.20000 E0.29559 F2400.00000
G1 X126.30200 Y99.52000 Z30.20000 E0.45108 F2400.00000
G1 X125.91597 Y99.89286 Z30.20000 E0.01771 F2400.00000
G1 X125.01115 Y152.01997 Z30.20000 E1.72045 F2400.00000
G1 X103.14703 Y151.64015 Z30.20000 E0.72162 F2400.00000
G1 X104.05186 Y99.51305 Z30.20000 E1.72045 F2400.00000
G1 X112.62841 Y99.66244 Z30.20000 E0.28307 F2400.00000
G1 X125.91597 Y99.89286 Z30.20000 E0.43856 F2400.00000
G1 X126.30200 Y99.52000 Z30.20000 E0.01771 F2400.00000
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
G1 X134.13786 Y100.03499 Z30.20000 E0.01771 F2400.00000
G1 X136.88943 Y100.08245 Z30.20000 E0.09082 F2400.00000
G1 X153.06298 Y100.36286 Z30.20000 E0.53381 F2400.00000
G1 X152.15913 Y152.48999 Z30.20000 E1.72045 F2400.00000
G1 X133.23303 Y152.16213 Z30.20000 E0.62466 F2400.00000
G1 X134.13786 Y100.03499 Z30.20000 E1.72045 F2400.00000
G1 X133.76500 Y99.64900 Z30.20000 E0.01771 F2400.00000
G1 X133.65199 Y99.64700 Z30.20000 E0.00365 F2400.00000
; Layers: 408
G0 X133.65199 Y99.64700 Z30.40000 F2400.00000
G1 X136.66701 Y99.69900 Z30.40000 E0.09951 F2400.00000
G1 X153.33200 Y99.98800 Z30.40000 E0.55003 F2400.00000
G1 X152.41499 Y152.87399 Z30.40000 E1.74550 F2400.00000
G1 X132.73500 Y152.53300 Z30.40000 E0.64954 F2400.00000
G1 X133.65199 Y99.64700 Z30.40000 E1.74550 F2400.00000
G1 X134.02486 Y100.03299 Z30.40000 E0.01771 F2400.00000
G1 X136.66045 Y100.07844 Z30.40000 E0.08699 F2400.00000
G1 X152.94598 Y100.36086 Z30.40000 E0.53750 F2400.00000
G1 X152.04213 Y152.48798 Z30.40000 E1.72045 F2400.00000
G1 X133.12102 Y152.16014 Z30.40000 E0.62449 F2400.00000
G1 X134.02486 Y100.03299 Z30.40000 E1.72045 F2400.00000
G1 X133.65199 Y99.64700 Z30.40000 E0.01771 F2400.00000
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
G1 X126.03298 Y99.89485 Z30.40000 E0.01771 F2400.00000
G1 X125.12914 Y152.02197 Z30.40000 E1.72045 F2400.00000
G1 X103.26702 Y151.64215 Z30.40000 E0.72156 F2400.00000
G1 X104.17086 Y99.51503 Z30.40000 E1.72045 F2400.00000
G1 X112.65341 Y99.66244 Z30.40000 E0.27997 F2400.00000
G1 X126.03298 Y99.89485 Z30.40000 E0.44159 F2400.00000
G1 X126.41900 Y99.52200 Z30.40000 E0.01771 F2400.00000
G1 X126.53600 Y99.52400 Z30.40000 E0.00377 F2400.00000
; Layers: 411
G0 X126.53600 Y99.52400 Z30.60000 F2400.00000
G1 X125.61900 Y152.41000 Z30.60000 E1.74550 F2400.00000
G1 X103.00100 Y152.01700 Z30.60000 E0.74651 F2400.00000
G1 X103.91800 Y99.13100 Z30.60000 E1.74550 F2400.00000
G1 X112.68500 Y99.28300 Z30.60000 E0.28935 F2400.00000
G1 X126.53600 Y99.52400 Z30.60000 E0.45715 F2400.00000
G1 X126.14998 Y99.89684 Z30.60000 E0.01771 F2400.00000
G1 X125.24614 Y152.02397 Z30.60000 E1.72045 F2400.00000
G1 X103.38702 Y151.64415 Z30.60000 E0.72146 F2400.00000
G1 X104.29086 Y99.51702 Z30.60000 E1.72045 F2400.00000
G1 X112.67841 Y99.66244 Z30.60000 E0.27683 F2400.00000
G1 X126.14998 Y99.89684 Z30.60000 E0.44463 F2400.00000
G1 X126.53600 Y99.52400 Z30.60000 E0.01771 F2400.00000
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
G1 X133.91286 Y100.03099 Z30.60000 E0.01771 F2400.00000
G1 X136.43144 Y100.07444 Z30.60000 E0.08313 F2400.00000
G1 X152.82897 Y100.35886 Z30.60000 E0.54120 F2400.00000
G1 X151.92414 Y152.48597 Z30.60000 E1.72045 F2400.00000
G1 X133.00902 Y152.15814 Z30.60000 E0.62429 F2400.00000
G1 X133.91286 Y100.03099 Z30.60000 E1.72045 F2400.00000
G1 X133.53999 Y99.64500 Z30.60000 E0.01771 F2400.00000
G1 X133.42799 Y99.64300 Z30.60000 E0.00361 F2400.00000
; Layers: 414
G0 X133.42799 Y99.64300 Z30.80000 F2400.00000
G1 X136.21001 Y99.69100 Z30.80000 E0.09182 F2400.00000
G1 X153.09700 Y99.98400 Z30.80000 E0.55735 F2400.00000
G1 X152.17999 Y152.87000 Z30.80000 E1.74550 F2400.00000
G1 X132.50999 Y152.52901 Z30.80000 E0.64921 F2400.00000
G1 X133.42799 Y99.64300 Z30.80000 E1.74550 F2400.00000
G1 X133.80085 Y100.02899 Z30.80000 E0.01771 F2400.00000
G1 X136.20344 Y100.07045 Z30.80000 E0.07930 F2400.00000
G1 X152.71098 Y100.35686 Z30.80000 E0.54483 F2400.00000
G1 X151.80713 Y152.48397 Z30.80000 E1.72045 F2400.00000
G1 X132.89602 Y152.15614 Z30.80000 E0.62416 F2400.00000
G1 X133.80085 Y100.02899 Z30.80000 E1.72046 F2400.00000
G1 X133.42799 Y99.64300 Z30.80000 E0.01771 F2400.00000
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
G1 X126.26798 Y99.89886 Z30.80000 E0.01771 F2400.00000
G1 X125.36414 Y152.02597 Z30.80000 E1.72045 F2400.00000
G1 X103.50702 Y151.64615 Z30.80000 E0.72139 F2400.00000
G1 X104.41087 Y99.51905 Z30.80000 E1.72045 F2400.00000
G1 X112.70340 Y99.66344 Z30.80000 E0.27370 F2400.00000
G1 X126.26798 Y99.89886 Z30.80000 E0.44770 F2400.00000
G1 X126.65400 Y99.52600 Z30.80000 E0.01771 F2400.00000
G1 X126.77100 Y99.52800 Z30.80000 E0.00377 F2400.00000
; Layers: 417
G0 X126.77100 Y99.52800 Z31.00000 F2400.00000
G1 X125.85400 Y152.41400 Z31.00000 E1.74550 F2400.00000
G1 X103.24100 Y152.02200 Z31.00000 E0.74634 F2400.00000
G1 X104.15800 Y99.13600 Z31.00000 E1.74550 F2400.00000
G1 X112.73600 Y99.28400 Z31.00000 E0.28312 F2400.00000
G1 X126.77100 Y99.52800 Z31.00000 E0.46323 F2400.00000
G1 X126.38498 Y99.90085 Z31.00000 E0.01771 F2400.00000
G1 X125.48113 Y152.02798 Z31.00000 E1.72045 F2400.00000
G1 X103.62702 Y151.64914 Z31.00000 E0.72129 F2400.00000
G1 X104.53086 Y99.52199 Z31.00000 E1.72045 F2400.00000
G1 X112.72943 Y99.66344 Z31.00000 E0.27059 F2400.00000
G1 X126.38498 Y99.90085 Z31.00000 E0.45070 F2400.00000
G1 X126.77100 Y99.52800 Z31.00000 E0.01771 F2400.00000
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
G1 X133.68787 Y100.02699 Z31.00000 E0.01771 F2400.00000
G1 X135.97444 Y100.06644 Z31.00000 E0.07547 F2400.00000
G1 X152.59397 Y100.35486 Z31.00000 E0.54853 F2400.00000
G1 X151.69014 Y152.48197 Z31.00000 E1.72045 F2400.00000
G1 X132.78402 Y152.15413 Z31.00000 E0.62400 F2400.00000
G1 X133.68787 Y100.02699 Z31.00000 E1.72045 F2400.00000
G1 X133.31500 Y99.64100 Z31.00000 E0.01771 F2400.00000
G1 X133.20300 Y99.63900 Z31.00000 E0.00361 F2400.00000
; Layers: 420
G0 X133.20300 Y99.63900 Z31.20000 F2400.00000
G1 X135.75200 Y99.68400 Z31.20000 E0.08413 F2400.00000
G1 X152.86301 Y99.98000 Z31.20000 E0.56475 F2400.00000
G1 X151.94501 Y152.86600 Z31.20000 E1.74550 F2400.00000
G1 X132.28600 Y152.52499 Z31.20000 E0.64884 F2400.00000
G1 X133.20300 Y99.63900 Z31.20000 E1.74550 F2400.00000
G1 X133.57586 Y100.02514 Z31.20000 E0.01771 F2400.00000
G1 X135.74537 Y100.06344 Z31.20000 E0.07160 F2400.00000
G1 X152.47698 Y100.35288 Z31.20000 E0.55223 F2400.00000
G1 X151.57215 Y152.47997 Z31.20000 E1.72045 F2400.00000
G1 X132.67202 Y152.15213 Z31.20000 E0.62380 F2400.00000
G1 X133.57586 Y100.02514 Z31.20000 E1.72045 F2400.00000
G1 X133.20300 Y99.63900 Z31.20000 E0.01771 F2400.00000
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
G1 X126.50297 Y99.90286 Z31.20000 E0.01771 F2400.00000
G1 X125.59814 Y152.02998 Z31.20000 E1.72045 F2400.00000
G1 X103.74603 Y151.65114 Z31.20000 E0.72123 F2400.00000
G1 X104.65086 Y99.52402 Z31.20000 E1.72045 F2400.00000
G1 X112.75442 Y99.66445 Z31.20000 E0.26746 F2400.00000
G1 X126.50297 Y99.90286 Z31.20000 E0.45377 F2400.00000
G1 X126.88900 Y99.53000 Z31.20000 E0.01771 F2400.00000
G1 X127.00600 Y99.53200 Z31.20000 E0.00377 F2400.00000
; Layers: 423
G0 X127.00600 Y99.53200 Z31.40000 F2400.00000
G1 X126.08900 Y152.41800 Z31.40000 E1.74550 F2400.00000
G1 X103.48000 Y152.02600 Z31.40000 E0.74621 F2400.00000
G1 X104.39800 Y99.14000 Z31.40000 E1.74550 F2400.00000
G1 X112.78600 Y99.28500 Z31.40000 E0.27685 F2400.00000
G1 X127.00600 Y99.53200 Z31.40000 E0.46933 F2400.00000
G1 X126.61997 Y99.90485 Z31.40000 E0.01771 F2400.00000
G1 X125.71613 Y152.03198 Z31.40000 E1.72045 F2400.00000
G1 X103.86603 Y151.65314 Z31.40000 E0.72116 F2400.00000
G1 X104.77086 Y99.52600 Z31.40000 E1.72045 F2400.00000
G1 X112.77943 Y99.66445 Z31.40000 E0.26432 F2400.00000
G1 X126.61997 Y99.90485 Z31.40000 E0.45681 F2400.00000
G1 X127.00600 Y99.53200 Z31.40000 E0.01771 F2400.00000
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
G1 X133.46386 Y100.02315 Z31.40000 E0.01771 F2400.00000
G1 X135.51737 Y100.05944 Z31.40000 E0.06778 F2400.00000
G1 X152.35897 Y100.35087 Z31.40000 E0.55586 F2400.00000
G1 X151.45514 Y152.47797 Z31.40000 E1.72045 F2400.00000
G1 X132.55903 Y152.15014 Z31.40000 E0.62367 F2400.00000
G1 X133.46386 Y100.02315 Z31.40000 E1.72045 F2400.00000
G1 X133.09100 Y99.63700 Z31.40000 E0.01771 F2400.00000
G1 X132.97800 Y99.63500 Z31.40000 E0.00365 F2400.00000
; Layers: 426
G0 X132.97800 Y99.63500 Z31.60000 F2400.00000
G1 X135.29500 Y99.67600 Z31.60000 E0.07647 F2400.00000
G1 X152.62801 Y99.97600 Z31.60000 E0.57207 F2400.00000
G1 X151.71100 Y152.86200 Z31.60000 E1.74550 F2400.00000
G1 X132.06100 Y152.52100 Z31.60000 E0.64855 F2400.00000
G1 X132.97800 Y99.63500 Z31.60000 E1.74550 F2400.00000
G1 X133.35086 Y100.02116 Z31.60000 E0.01771 F2400.00000
G1 X135.28836 Y100.05544 Z31.60000 E0.06395 F2400.00000
G1 X152.24198 Y100.34887 Z31.60000 E0.55955 F2400.00000
G1 X151.33813 Y152.47597 Z31.60000 E1.72045 F2400.00000
G1 X132.44703 Y152.14814 Z31.60000 E0.62350 F2400.00000
G1 X133.35086 Y100.02116 Z31.60000 E1.72045 F2400.00000
G1 X132.97800 Y99.63500 Z31.60000 E0.01771 F2400.00000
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
G1 X126.73698 Y99.90686 Z31.60000 E0.01771 F2400.00000
G1 X125.83314 Y152.03398 Z31.60000 E1.72045 F2400.00000
G1 X103.98602 Y151.65514 Z31.60000 E0.72106 F2400.00000
G1 X104.88986 Y99.52803 Z31.60000 E1.72045 F2400.00000
G1 X112.80442 Y99.66545 Z31.60000 E0.26122 F2400.00000
G1 X126.73698 Y99.90686 Z31.60000 E0.45984 F2400.00000
G1 X127.12300 Y99.53400 Z31.60000 E0.01771 F2400.00000
G1 X127.24100 Y99.53600 Z31.60000 E0.00380 F2400.00000
; Layers: 429
G0 X127.24100 Y99.53600 Z31.80000 F2400.00000
G1 X126.32300 Y152.42200 Z31.80000 E1.74550 F2400.00000
G1 X103.72000 Y152.03000 Z31.80000 E0.74601 F2400.00000
G1 X104.63700 Y99.14400 Z31.80000 E1.74550 F2400.00000
G1 X112.83600 Y99.28600 Z31.80000 E0.27061 F2400.00000
G1 X127.24100 Y99.53600 Z31.80000 E0.47544 F2400.00000
G1 X126.85497 Y99.90886 Z31.80000 E0.01771 F2400.00000
G1 X125.95014 Y152.03597 Z31.80000 E1.72045 F2400.00000
G1 X104.10602 Y151.65714 Z31.80000 E0.72096 F2400.00000
G1 X105.00986 Y99.53001 Z31.80000 E1.72045 F2400.00000
G1 X112.82942 Y99.66545 Z31.80000 E0.25808 F2400.00000
G1 X126.85497 Y99.90886 Z31.80000 E0.46291 F2400.00000
G1 X127.24100 Y99.53600 Z31.80000 E0.01771 F2400.00000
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
G1 X133.23886 Y100.01917 Z31.80000 E0.01771 F2400.00000
G1 X135.05935 Y100.05144 Z31.80000 E0.06009 F2400.00000
G1 X152.12497 Y100.34687 Z31.80000 E0.56325 F2400.00000
G1 X151.22015 Y152.47397 Z31.80000 E1.72045 F2400.00000
G1 X132.33503 Y152.14614 Z31.80000 E0.62330 F2400.00000
G1 X133.23886 Y100.01917 Z31.80000 E1.72045 F2400.00000
G1 X132.86600 Y99.63300 Z31.80000 E0.01771 F2400.00000
G1 X132.75400 Y99.63100 Z31.80000 E0.00361 F2400.00000
; Layers: 432
G0 X132.75400 Y99.63100 Z32.00000 F2400.00000
G1 X134.83800 Y99.66800 Z32.00000 E0.06878 F2400.00000
G1 X152.39301 Y99.97200 Z32.00000 E0.57940 F2400.00000
G1 X151.47600 Y152.85800 Z32.00000 E1.74550 F2400.00000
G1 X131.83600 Y152.51700 Z32.00000 E0.64822 F2400.00000
G1 X132.75400 Y99.63100 Z32.00000 E1.74550 F2400.00000
G1 X133.12685 Y100.01718 Z32.00000 E0.01771 F2400.00000
G1 X134.83134 Y100.04744 Z32.00000 E0.05626 F2400.00000
G1 X152.00698 Y100.34487 Z32.00000 E0.56688 F2400.00000
G1 X151.10313 Y152.47197 Z32.00000 E1.72045 F2400.00000
G1 X132.22203 Y152.14414 Z32.00000 E0.62317 F2400.00000
G1 X133.12685 Y100.01718 Z32.00000 E1.72045 F2400.00000
G1 X132.75400 Y99.63100 Z32.00000 E0.01771 F2400.00000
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
G1 X126.97198 Y99.91085 Z32.00000 E0.01771 F2400.00000
G1 X126.06814 Y152.03797 Z32.00000 E1.72045 F2400.00000
G1 X104.22602 Y151.65914 Z32.00000 E0.72090 F2400.00000
G1 X105.12987 Y99.53200 Z32.00000 E1.72045 F2400.00000
G1 X112.85442 Y99.66545 Z32.00000 E0.25495 F2400.00000
G1 X126.97198 Y99.91085 Z32.00000 E0.46595 F2400.00000
G1 X127.35800 Y99.53800 Z32.00000 E0.01771 F2400.00000
G1 X127.47500 Y99.54000 Z32.00000 E0.00377 F2400.00000
; Layers: 435
G0 X127.47500 Y99.54000 Z32.20000 F2400.00000
G1 X126.55800 Y152.42599 Z32.20000 E1.74550 F2400.00000
G1 X103.96000 Y152.03400 Z32.20000 E0.74585 F2400.00000
G1 X104.87700 Y99.14800 Z32.20000 E1.74550 F2400.00000
G1 X112.88700 Y99.28700 Z32.20000 E0.26437 F2400.00000
G1 X127.47500 Y99.54000 Z32.20000 E0.48148 F2400.00000
G1 X127.08898 Y99.91286 Z32.20000 E0.01771 F2400.00000
G1 X126.18513 Y152.03997 Z32.20000 E1.72045 F2400.00000
G1 X104.34602 Y151.66114 Z32.20000 E0.72080 F2400.00000
G1 X105.24986 Y99.53403 Z32.20000 E1.72045 F2400.00000
G1 X112.88042 Y99.66645 Z32.20000 E0.25185 F2400.00000
G1 X127.08898 Y99.91286 Z32.20000 E0.46895 F2400.00000
G1 X127.47500 Y99.54000 Z32.20000 E0.01771 F2400.00000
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
G1 X133.01387 Y100.01600 Z32.20000 E0.01771 F2400.00000
G1 X134.60243 Y100.04344 Z32.20000 E0.05243 F2400.00000
G1 X151.88998 Y100.34287 Z32.20000 E0.57057 F2400.00000
G1 X150.98613 Y152.46999 Z32.20000 E1.72045 F2400.00000
G1 X132.11002 Y152.14313 Z32.20000 E0.62300 F2400.00000
G1 X133.01387 Y100.01600 Z32.20000 E1.72045 F2400.00000
G1 X132.64101 Y99.63000 Z32.20000 E0.01771 F2400.00000
G1 X132.52901 Y99.62800 Z32.20000 E0.00361 F2400.00000
; Layers: 438
G0 X132.52901 Y99.62800 Z32.40000 F2400.00000
G1 X134.38100 Y99.66000 Z32.40000 E0.06112 F2400.00000
G1 X152.15800 Y99.96800 Z32.40000 E0.58673 F2400.00000
G1 X151.24100 Y152.85400 Z32.40000 E1.74550 F2400.00000
G1 X131.61200 Y152.51401 Z32.40000 E0.64785 F2400.00000
G1 X132.52901 Y99.62800 Z32.40000 E1.74550 F2400.00000
G1 X132.90187 Y100.01400 Z32.40000 E0.01771 F2400.00000
G1 X134.37443 Y100.03945 Z32.40000 E0.04860 F2400.00000
G1 X151.77198 Y100.34087 Z32.40000 E0.57421 F2400.00000
G1 X150.86813 Y152.46799 Z32.40000 E1.72045 F2400.00000
G1 X131.99802 Y152.14114 Z32.40000 E0.62281 F2400.00000
G1 X132.90187 Y100.01400 Z32.40000 E1.72045 F2400.00000
G1 X132.52901 Y99.62800 Z32.40000 E0.01771 F2400.00000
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
G1 X127.20697 Y99.91485 Z32.40000 E0.01771 F2400.00000
G1 X126.30215 Y152.04197 Z32.40000 E1.72045 F2400.00000
G1 X104.46503 Y151.66314 Z32.40000 E0.72073 F2400.00000
G1 X105.36986 Y99.53601 Z32.40000 E1.72045 F2400.00000
G1 X112.90542 Y99.66645 Z32.40000 E0.24871 F2400.00000
G1 X127.20697 Y99.91485 Z32.40000 E0.47202 F2400.00000
G1 X127.59300 Y99.54200 Z32.40000 E0.01771 F2400.00000
G1 X127.71000 Y99.54400 Z32.40000 E0.00377 F2400.00000
; Layers: 441
G0 X127.71000 Y99.54400 Z32.60000 F2400.00000
G1 X126.79300 Y152.42999 Z32.60000 E1.74550 F2400.00000
G1 X104.19900 Y152.03799 Z32.60000 E0.74571 F2400.00000
G1 X105.11600 Y99.15200 Z32.60000 E1.74550 F2400.00000
G1 X112.93700 Y99.28800 Z32.60000 E0.25813 F2400.00000
G1 X127.71000 Y99.54400 Z32.60000 E0.48758 F2400.00000
G1 X127.32398 Y99.91687 Z32.60000 E0.01771 F2400.00000
G1 X126.42014 Y152.04397 Z32.60000 E1.72045 F2400.00000
G1 X104.58502 Y151.66513 Z32.60000 E0.72067 F2400.00000
G1 X105.48886 Y99.53804 Z32.60000 E1.72045 F2400.00000
G1 X112.93041 Y99.66744 Z32.60000 E0.24561 F2400.00000
G1 X127.32398 Y99.91687 Z32.60000 E0.47506 F2400.00000
G1 X127.71000 Y99.54400 Z32.60000 E0.01771 F2400.00000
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
G1 X132.78886 Y100.01200 Z32.60000 E0.01771 F2400.00000
G1 X134.14543 Y100.03544 Z32.60000 E0.04477 F2400.00000
G1 X151.65498 Y100.33887 Z32.60000 E0.57790 F2400.00000
G1 X150.75113 Y152.46599 Z32.60000 E1.72045 F2400.00000
G1 X131.88502 Y152.13912 Z32.60000 E0.62268 F2400.00000
G1 X132.78886 Y100.01200 Z32.60000 E1.72045 F2400.00000
G1 X132.41600 Y99.62600 Z32.60000 E0.01771 F2400.00000
G1 X132.30400 Y99.62400 Z32.60000 E0.00361 F2400.00000
; Layers: 444
G0 X132.30400 Y99.62400 Z32.80000 F2400.00000
G1 X133.92300 Y99.65200 Z32.80000 E0.05344 F2400.00000
G1 X151.92400 Y99.96400 Z32.80000 E0.59412 F2400.00000
G1 X151.00700 Y152.85001 Z32.80000 E1.74550 F2400.00000
G1 X131.38699 Y152.50999 Z32.80000 E0.64756 F2400.00000
G1 X132.30400 Y99.62400 Z32.80000 E1.74550 F2400.00000
G1 X132.67686 Y100.01001 Z32.80000 E0.01771 F2400.00000
G1 X133.91643 Y100.03144 Z32.80000 E0.04091 F2400.00000
G1 X151.53797 Y100.33686 Z32.80000 E0.58160 F2400.00000
G1 X150.63414 Y152.46399 Z32.80000 E1.72045 F2400.00000
G1 X131.77302 Y152.13713 Z32.80000 E0.62251 F2400.00000
G1 X132.67686 Y100.01001 Z32.80000 E1.72045 F2400.00000
G1 X132.30400 Y99.62400 Z32.80000 E0.01771 F2400.00000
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
G1 X127.44197 Y99.91886 Z32.80000 E0.01771 F2400.00000
G1 X126.53715 Y152.04598 Z32.80000 E1.72045 F2400.00000
G1 X104.70502 Y151.66713 Z32.80000 E0.72057 F2400.00000
G1 X105.60886 Y99.54002 Z32.80000 E1.72045 F2400.00000
G1 X112.95541 Y99.66744 Z32.80000 E0.24247 F2400.00000
G1 X127.44197 Y99.91886 Z32.80000 E0.47813 F2400.00000
G1 X127.82800 Y99.54600 Z32.80000 E0.01771 F2400.00000
G1 X127.94500 Y99.54800 Z32.80000 E0.00377 F2400.00000
; Layers: 447
G0 X127.94500 Y99.54800 Z33.00000 F2400.00000
G1 X127.02800 Y152.43401 Z33.00000 E1.74550 F2400.00000
G1 X104.43900 Y152.04201 Z33.00000 E0.74555 F2400.00000
G1 X105.35600 Y99.15600 Z33.00000 E1.74550 F2400.00000
G1 X112.98700 Y99.28900 Z33.00000 E0.25186 F2400.00000
G1 X127.94500 Y99.54800 Z33.00000 E0.49369 F2400.00000
G1 X127.55898 Y99.92087 Z33.00000 E0.01771 F2400.00000
G1 X126.65514 Y152.04798 Z33.00000 E1.72045 F2400.00000
G1 X104.82503 Y151.66915 Z33.00000 E0.72050 F2400.00000
G1 X105.72887 Y99.54205 Z33.00000 E1.72045 F2400.00000
G1 X112.98041 Y99.66844 Z33.00000 E0.23934 F2400.00000
G1 X127.55898 Y99.92087 Z33.00000 E0.48116 F2400.00000
G1 X127.94500 Y99.54800 Z33.00000 E0.01771 F2400.00000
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
G1 X132.56486 Y100.00801 Z33.00000 E0.01771 F2400.00000
G1 X133.68844 Y100.02745 Z33.00000 E0.03708 F2400.00000
G1 X151.41998 Y100.33486 Z33.00000 E0.58523 F2400.00000
G1 X150.51614 Y152.46199 Z33.00000 E1.72045 F2400.00000
G1 X131.66003 Y152.13513 Z33.00000 E0.62235 F2400.00000
G1 X132.56486 Y100.00801 Z33.00000 E1.72045 F2400.00000
G1 X132.19200 Y99.62200 Z33.00000 E0.01771 F2400.00000
G1 X132.07899 Y99.62000 Z33.00000 E0.00365 F2400.00000
; Layers: 450
G0 X132.07899 Y99.62000 Z33.20000 F2400.00000
G1 X133.46600 Y99.64400 Z33.20000 E0.04578 F2400.00000
G1 X151.68900 Y99.96000 Z33.20000 E0.60145 F2400.00000
G1 X150.77200 Y152.84599 Z33.20000 E1.74550 F2400.00000
G1 X131.16200 Y152.50600 Z33.20000 E0.64723 F2400.00000
G1 X132.07899 Y99.62000 Z33.20000 E1.74550 F2400.00000
G1 X132.45186 Y100.00601 Z33.20000 E0.01771 F2400.00000
G1 X133.45943 Y100.02344 Z33.20000 E0.03325 F2400.00000
G1 X151.30297 Y100.33286 Z33.20000 E0.58893 F2400.00000
G1 X150.39914 Y152.45997 Z33.20000 E1.72045 F2400.00000
G1 X131.54802 Y152.13313 Z33.20000 E0.62218 F2400.00000
G1 X132.45186 Y100.00601 Z33.20000 E1.72045 F2400.00000
G1 X132.07899 Y99.62000 Z33.20000 E0.01771 F2400.00000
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
G1 X127.67597 Y99.92287 Z33.20000 E0.01771 F2400.00000
G1 X126.77213 Y152.04998 Z33.20000 E1.72045 F2400.00000
G1 X104.94502 Y151.67115 Z33.20000 E0.72040 F2400.00000
G1 X105.84886 Y99.54404 Z33.20000 E1.72045 F2400.00000
G1 X113.00541 Y99.66844 Z33.20000 E0.23620 F2400.00000
G1 X127.67597 Y99.92287 Z33.20000 E0.48420 F2400.00000
G1 X128.06200 Y99.55000 Z33.20000 E0.01771 F2400.00000
G1 X128.17999 Y99.55200 Z33.20000 E0.00380 F2400.00000
; Layers: 453
G0 X128.17999 Y99.55200 Z33.40000 F2400.00000
G1 X127.26200 Y152.43800 Z33.40000 E1.74550 F2400.00000
G1 X104.67800 Y152.04601 Z33.40000 E0.74538 F2400.00000
G1 X105.59600 Y99.16000 Z33.40000 E1.74550 F2400.00000
G1 X113.03800 Y99.29000 Z33.40000 E0.24562 F2400.00000
G1 X128.17999 Y99.55200 Z33.40000 E0.49976 F2400.00000
G1 X127.79396 Y99.92488 Z33.40000 E0.01771 F2400.00000
G1 X126.88914 Y152.05197 Z33.40000 E1.72045 F2400.00000
G1 X105.06403 Y151.67315 Z33.40000 E0.72034 F2400.00000
G1 X105.96886 Y99.54607 Z33.40000 E1.72045 F2400.00000
G1 X113.03141 Y99.66944 Z33.40000 E0.23310 F2400.00000
G1 X127.79396 Y99.92488 Z33.40000 E0.48724 F2400.00000
G1 X128.17999 Y99.55200 Z33.40000 E0.01771 F2400.00000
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
G1 X132.33986 Y100.00401 Z33.40000 E0.01771 F2400.00000
G1 X133.23042 Y100.01944 Z33.40000 E0.02939 F2400.00000
G1 X151.18598 Y100.33086 Z33.40000 E0.59262 F2400.00000
G1 X150.28214 Y152.45797 Z33.40000 E1.72045 F2400.00000
G1 X131.43603 Y152.13114 Z33.40000 E0.62202 F2400.00000
G1 X132.33986 Y100.00401 Z33.40000 E1.72045 F2400.00000
G1 X131.96700 Y99.61800 Z33.40000 E0.01771 F2400.00000
G1 X131.85500 Y99.61600 Z33.40000 E0.00361 F2400.00000
; Layers: 456
G0 X131.85500 Y99.61600 Z33.60000 F2400.00000
G1 X133.00900 Y99.63600 Z33.60000 E0.03809 F2400.00000
G1 X151.45399 Y99.95600 Z33.60000 E0.60878 F2400.00000
G1 X150.53700 Y152.84200 Z33.60000 E1.74550 F2400.00000
G1 X130.93700 Y152.50200 Z33.60000 E0.64690 F2400.00000
G1 X131.85500 Y99.61600 Z33.60000 E1.74550 F2400.00000
G1 X132.22785 Y100.00202 Z33.60000 E0.01771 F2400.00000
G1 X133.00242 Y100.01544 Z33.60000 E0.02556 F2400.00000
G1 X151.06797 Y100.32886 Z33.60000 E0.59625 F2400.00000
G1 X150.16414 Y152.45597 Z33.60000 E1.72045 F2400.00000
G1 X131.32303 Y152.12914 Z33.60000 E0.62185 F2400.00000
G1 X132.22785 Y100.00202 Z33.60000 E1.72045 F2400.00000
G1 X131.85500 Y99.61600 Z33.60000 E0.01771 F2400.00000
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
G1 X127.91097 Y99.92687 Z33.60000 E0.01771 F2400.00000
G1 X127.00713 Y152.05399 Z33.60000 E1.72045 F2400.00000
G1 X105.18403 Y151.67612 Z33.60000 E0.72027 F2400.00000
G1 X106.08886 Y99.54900 Z33.60000 E1.72045 F2400.00000
G1 X113.05644 Y99.66944 Z33.60000 E0.22996 F2400.00000
G1 X127.91097 Y99.92687 Z33.60000 E0.49027 F2400.00000
G1 X128.29700 Y99.55400 Z33.60000 E0.01771 F2400.00000
G1 X128.41400 Y99.55600 Z33.60000 E0.00377 F2400.00000
; Layers: 459
G0 X128.41400 Y99.55600 Z33.80000 F2400.00000
G1 X127.49700 Y152.44200 Z33.80000 E1.74550 F2400.00000
G1 X104.91800 Y152.05099 Z33.80000 E0.74522 F2400.00000
G1 X105.83500 Y99.16500 Z33.80000 E1.74550 F2400.00000
G1 X113.08800 Y99.29000 Z33.80000 E0.23938 F2400.00000
G1 X128.41400 Y99.55600 Z33.80000 E0.50583 F2400.00000
G1 X128.02798 Y99.92886 Z33.80000 E0.01771 F2400.00000
G1 X127.12414 Y152.05599 Z33.80000 E1.72045 F2400.00000
G1 X105.30402 Y151.67812 Z33.80000 E0.72017 F2400.00000
G1 X106.20786 Y99.55098 Z33.80000 E1.72045 F2400.00000
G1 X113.08143 Y99.66944 Z33.80000 E0.22686 F2400.00000
G1 X128.02798 Y99.92886 Z33.80000 E0.49331 F2400.00000
G1 X128.41400 Y99.55600 Z33.80000 E0.01771 F2400.00000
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
G1 X132.11487 Y100.00002 Z33.80000 E0.01771 F2400.00000
G1 X132.77342 Y100.01145 Z33.80000 E0.02174 F2400.00000
G1 X150.95098 Y100.32686 Z33.80000 E0.59995 F2400.00000
G1 X150.04713 Y152.45397 Z33.80000 E1.72045 F2400.00000
G1 X131.21102 Y152.12714 Z33.80000 E0.62169 F2400.00000
G1 X132.11487 Y100.00002 Z33.80000 E1.72045 F2400.00000
G1 X131.74200 Y99.61400 Z33.80000 E0.01771 F2400.00000
G1 X131.63000 Y99.61200 Z33.80000 E0.00361 F2400.00000
; Layers: 462
G0 X131.63000 Y99.61200 Z34.00000 F2400.00000
G1 X132.55099 Y99.62800 Z34.00000 E0.03040 F2400.00000
G1 X151.22000 Y99.95200 Z34.00000 E0.61617 F2400.00000
G1 X150.30299 Y152.83800 Z34.00000 E1.74550 F2400.00000
G1 X130.71300 Y152.49800 Z34.00000 E0.64657 F2400.00000
G1 X131.63000 Y99.61200 Z34.00000 E1.74550 F2400.00000
G1 X132.00287 Y99.99803 Z34.00000 E0.01771 F2400.00000
G1 X132.54441 Y100.00744 Z34.00000 E0.01787 F2400.00000
G1 X150.83398 Y100.32486 Z34.00000 E0.60365 F2400.00000
G1 X149.93013 Y152.45197 Z34.00000 E1.72045 F2400.00000
G1 X131.09902 Y152.12514 Z34.00000 E0.62152 F2400.00000
G1 X132.00287 Y99.99803 Z34.00000 E1.72045 F2400.00000
G1 X131.63000 Y99.61200 Z34.00000 E0.01771 F2400.00000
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
G1 X128.14597 Y99.93087 Z34.00000 E0.01771 F2400.00000
G1 X127.24114 Y152.05799 Z34.00000 E1.72045 F2400.00000
G1 X105.42402 Y151.68012 Z34.00000 E0.72007 F2400.00000
G1 X106.32787 Y99.55302 Z34.00000 E1.72045 F2400.00000
G1 X113.10643 Y99.67044 Z34.00000 E0.22373 F2400.00000
G1 X128.14597 Y99.93087 Z34.00000 E0.49638 F2400.00000
G1 X128.53200 Y99.55800 Z34.00000 E0.01771 F2400.00000
G1 X128.64900 Y99.56000 Z34.00000 E0.00377 F2400.00000
; Layers: 465
G0 X128.64900 Y99.56000 Z34.20000 F2400.00000
G1 X127.73200 Y152.44600 Z34.20000 E1.74550 F2400.00000
G1 X105.15800 Y152.05499 Z34.20000 E0.74505 F2400.00000
G1 X106.07500 Y99.16900 Z34.20000 E1.74550 F2400.00000
G1 X113.13800 Y99.29100 Z34.20000 E0.23311 F2400.00000
G1 X128.64900 Y99.56000 Z34.20000 E0.51194 F2400.00000
G1 X128.26298 Y99.93286 Z34.20000 E0.01771 F2400.00000
G1 X127.35914 Y152.05998 Z34.20000 E1.72045 F2400.00000
G1 X105.54402 Y151.68212 Z34.20000 E0.72001 F2400.00000
G1 X106.44786 Y99.55500 Z34.20000 E1.72045 F2400.00000
G1 X113.13143 Y99.67044 Z34.20000 E0.22059 F2400.00000
G1 X128.26298 Y99.93286 Z34.20000 E0.49942 F2400.00000
G1 X128.64900 Y99.56000 Z34.20000 E0.01771 F2400.00000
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
G1 X131.89086 Y99.99604 Z34.20000 E0.01771 F2400.00000
G1 X132.31641 Y100.00344 Z34.20000 E0.01405 F2400.00000
G1 X150.71598 Y100.32285 Z34.20000 E0.60728 F2400.00000
G1 X149.81213 Y152.44997 Z34.20000 E1.72045 F2400.00000
G1 X130.98604 Y152.12315 Z34.20000 E0.62135 F2400.00000
G1 X131.89086 Y99.99604 Z34.20000 E1.72045 F2400.00000
G1 X131.51801 Y99.61000 Z34.20000 E0.01771 F2400.00000
G1 X131.40500 Y99.60800 Z34.20000 E0.00365 F2400.00000
; Layers: 468
G0 X131.40500 Y99.60800 Z34.40000 F2400.00000
G1 X132.09399 Y99.62000 Z34.40000 E0.02274 F2400.00000
G1 X150.98500 Y99.94800 Z34.40000 E0.62350 F2400.00000
G1 X150.06799 Y152.83400 Z34.40000 E1.74550 F2400.00000
G1 X130.48801 Y152.49400 Z34.40000 E0.64624 F2400.00000
G1 X131.40500 Y99.60800 Z34.40000 E1.74550 F2400.00000
G1 X131.77786 Y99.99405 Z34.40000 E0.01771 F2400.00000
G1 X132.08740 Y99.99945 Z34.40000 E0.01022 F2400.00000
G1 X150.59898 Y100.32085 Z34.40000 E0.61097 F2400.00000
G1 X149.69513 Y152.44797 Z34.40000 E1.72045 F2400.00000
G1 X130.87403 Y152.12115 Z34.40000 E0.62119 F2400.00000
G1 X131.77786 Y99.99405 Z34.40000 E1.72045 F2400.00000
G1 X131.40500 Y99.60800 Z34.40000 E0.01771 F2400.00000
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
G1 X128.37998 Y99.93487 Z34.40000 E0.01771 F2400.00000
G1 X127.47614 Y152.06198 Z34.40000 E1.72045 F2400.00000
G1 X105.66402 Y151.68414 Z34.40000 E0.71991 F2400.00000
G1 X106.56786 Y99.55703 Z34.40000 E1.72045 F2400.00000
G1 X113.15642 Y99.67144 Z34.40000 E0.21746 F2400.00000
G1 X128.37998 Y99.93487 Z34.40000 E0.50245 F2400.00000
G1 X128.76601 Y99.56200 Z34.40000 E0.01771 F2400.00000
G1 X128.88400 Y99.56400 Z34.40000 E0.00380 F2400.00000
; Layers: 471
G0 X128.88400 Y99.56400 Z34.60000 F2400.00000
G1 X127.96700 Y152.45000 Z34.60000 E1.74550 F2400.00000
G1 X105.39700 Y152.05901 Z34.60000 E0.74492 F2400.00000
G1 X106.31500 Y99.17300 Z34.60000 E1.74550 F2400.00000
G1 X113.18900 Y99.29200 Z34.60000 E0.22688 F2400.00000
G1 X128.88400 Y99.56400 Z34.60000 E0.51801 F2400.00000
G1 X128.49798 Y99.93687 Z34.60000 E0.01771 F2400.00000
G1 X127.59414 Y152.06398 Z34.60000 E1.72045 F2400.00000
G1 X105.78303 Y151.68614 Z34.60000 E0.71987 F2400.00000
G1 X106.68786 Y99.55901 Z34.60000 E1.72045 F2400.00000
G1 X113.18243 Y99.67144 Z34.60000 E0.21435 F2400.00000
G1 X128.49798 Y99.93687 Z34.60000 E0.50549 F2400.00000
G1 X128.88400 Y99.56400 Z34.60000 E0.01771 F2400.00000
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
G1 X131.66586 Y99.99208 Z34.60000 E0.01771 F2400.00000
G1 X131.85840 Y99.99544 Z34.60000 E0.00635 F2400.00000
G1 X150.48197 Y100.31885 Z34.60000 E0.61467 F2400.00000
G1 X149.57814 Y152.44597 Z34.60000 E1.72045 F2400.00000
G1 X130.76203 Y152.11915 Z34.60000 E0.62103 F2400.00000
G1 X131.66586 Y99.99208 Z34.60000 E1.72045 F2400.00000
G1 X131.29300 Y99.60600 Z34.60000 E0.01771 F2400.00000
G1 X131.18100 Y99.60400 Z34.60000 E0.00361 F2400.00000
; Layers: 474
G0 X131.18100 Y99.60400 Z34.80000 F2400.00000
G1 X131.63699 Y99.61200 Z34.80000 E0.01505 F2400.00000
G1 X150.75000 Y99.94400 Z34.80000 E0.63082 F2400.00000
G1 X149.83299 Y152.83000 Z34.80000 E1.74550 F2400.00000
G1 X130.26300 Y152.49001 Z34.80000 E0.64591 F2400.00000
G1 X131.18100 Y99.60400 Z34.80000 E1.74550 F2400.00000
G1 X131.55385 Y99.99010 Z34.80000 E0.01771 F2400.00000
G1 X131.63037 Y99.99144 Z34.80000 E0.00253 F2400.00000
G1 X150.36398 Y100.31685 Z34.80000 E0.61830 F2400.00000
G1 X149.46013 Y152.44397 Z34.80000 E1.72045 F2400.00000
G1 X130.64903 Y152.11715 Z34.80000 E0.62086 F2400.00000
G1 X131.55385 Y99.99010 Z34.80000 E1.72045 F2400.00000
G1 X131.18100 Y99.60400 Z34.80000 E0.01771 F2400.00000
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
G1 X128.61498 Y99.93888 Z34.80000 E0.01771 F2400.00000
G1 X127.71114 Y152.06598 Z34.80000 E1.72045 F2400.00000
G1 X105.90302 Y151.68814 Z34.80000 E0.71978 F2400.00000
G1 X106.80686 Y99.56105 Z34.80000 E1.72045 F2400.00000
G1 X113.20741 Y99.67244 Z34.80000 E0.21125 F2400.00000
G1 X128.61498 Y99.93888 Z34.80000 E0.50853 F2400.00000
G1 X129.00101 Y99.56600 Z34.80000 E0.01771 F2400.00000
G1 X129.11900 Y99.56800 Z34.80000 E0.00380 F2400.00000
; Layers: 477
; --- Pre-Floor Helical Wall Cap ---
G0 X129.11900 Y99.56800 Z35.00000 F20000.00000
G0 X129.11900 Y99.56800 Z35.00000 F2400.00000
G1 X128.20100 Y152.45399 Z35.00000 E1.74550 F2400.00000
G1 X105.63700 Y152.06300 Z35.00000 E0.74472 F2400.00000
G1 X106.55400 Y99.17700 Z35.00000 E1.74550 F2400.00000
G1 X113.23900 Y99.29300 Z35.00000 E0.22064 F2400.00000
G1 X129.11900 Y99.56800 Z35.00000 E0.52412 F2400.00000
G1 X128.73297 Y99.94087 Z35.00000 E0.01771 F2400.00000
G1 X127.82815 Y152.06798 Z35.00000 E1.72045 F2400.00000
G1 X106.02302 Y151.69014 Z35.00000 E0.71968 F2400.00000
G1 X106.92686 Y99.56303 Z35.00000 E1.72045 F2400.00000
G1 X113.23242 Y99.67244 Z35.00000 E0.20811 F2400.00000
G1 X128.73297 Y99.94087 Z35.00000 E0.51159 F2400.00000
G1 X129.11900 Y99.56800 Z35.00000 E0.01771 F2400.00000
G0 X129.11900 Y99.56800 Z35.00000 F2400.00000
G1 X129.07198 Y102.27704 Z35.00000 E-0.76000 F2400.00000
G1 X129.07198 Y102.27704 Z35.00000 E-0.04000 F2400.00000
G0 X129.07198 Y102.27704 Z35.20000 F20000.00000
G0 X128.42415 Y100.23917 Z35.20000 F20000.00000
G0 X128.42415 Y100.23917 Z35.00000 F20000.00000
G0 X128.42415 Y100.23917 Z35.00000 F20000.00000
G1 X127.52986 Y151.75916 Z35.00000 E1.70042 F1800.00000
G1 X106.33184 Y151.39184 Z35.00000 E0.69964 F1800.00000
G1 X107.22516 Y99.87185 Z35.00000 E1.70042 F1800.00000
G1 X113.22716 Y99.97600 Z35.00000 E0.19810 F1800.00000
G1 X128.42415 Y100.23917 Z35.00000 E0.50158 F1800.00000
G0 X128.42415 Y100.23917 Z35.00000 F20000.00000
G1 X128.07672 Y100.57475 Z35.00000 E0.01594 F1800.00000
G1 X127.19429 Y151.41175 Z35.00000 E1.67787 F1800.00000
G1 X106.67926 Y151.05626 Z35.00000 E0.67710 F1800.00000
G1 X107.56073 Y100.21927 Z35.00000 E1.67787 F1800.00000
G1 X113.22124 Y100.31750 Z35.00000 E0.18682 F1800.00000
G1 X128.07672 Y100.57475 Z35.00000 E0.49030 F1800.00000
G0 X128.07672 Y100.57475 Z35.00000 F20000.00000
G1 X127.72930 Y100.91034 Z35.00000 E0.01594 F1700.00000
G1 X126.85872 Y151.06433 Z35.00000 E1.65533 F1700.00000
G1 X107.02668 Y150.72068 Z35.00000 E0.65456 F1700.00000
G1 X107.89631 Y100.56670 Z35.00000 E1.65533 F1700.00000
G1 X113.21532 Y100.65899 Z35.00000 E0.17555 F1700.00000
G1 X127.72930 Y100.91034 Z35.00000 E0.47903 F1700.00000
G0 X127.72930 Y100.91034 Z35.00000 F20000.00000
G1 X127.38187 Y101.24592 Z35.00000 E0.01594 F1700.00000
G1 X126.52315 Y150.71691 Z35.00000 E1.63279 F1700.00000
G1 X107.37410 Y150.38510 Z35.00000 E0.63201 F1700.00000
G1 X108.23189 Y100.91412 Z35.00000 E1.63279 F1700.00000
G1 X113.20940 Y101.00049 Z35.00000 E0.16428 F1700.00000
G1 X127.38187 Y101.24592 Z35.00000 E0.46776 F1700.00000
G0 X127.38187 Y101.24592 Z35.00000 F20000.00000
G1 X127.03444 Y101.58151 Z35.00000 E0.01594 F1700.00000
G1 X126.18758 Y150.36950 Z35.00000 E1.61025 F1700.00000
G1 X107.72152 Y150.04952 Z35.00000 E0.60947 F1700.00000
G1 X108.56746 Y101.26155 Z35.00000 E1.61024 F1700.00000
G1 X113.20348 Y101.34199 Z35.00000 E0.15301 F1700.00000
G1 X127.03444 Y101.58151 Z35.00000 E0.45649 F1700.00000
G0 X127.03444 Y101.58151 Z35.00000 F20000.00000
G1 X126.68702 Y101.91709 Z35.00000 E0.01594 F1700.00000
G1 X125.85201 Y150.02208 Z35.00000 E1.58770 F1700.00000
G1 X108.06894 Y149.71394 Z35.00000 E0.58693 F1700.00000
G1 X108.90304 Y101.60897 Z35.00000 E1.58770 F1700.00000
G1 X113.19756 Y101.68349 Z35.00000 E0.14174 F1700.00000
G1 X126.68702 Y101.91709 Z35.00000 E0.44522 F1700.00000
G0 X126.68702 Y101.91709 Z35.00000 F20000.00000
G1 X126.33959 Y102.25268 Z35.00000 E0.01594 F1600.00000
G1 X125.51644 Y149.67467 Z35.00000 E1.56516 F1600.00000
G1 X108.41636 Y149.37835 Z35.00000 E0.56439 F1600.00000
G1 X109.23862 Y101.95640 Z35.00000 E1.56516 F1600.00000
G1 X113.19164 Y102.02499 Z35.00000 E0.13047 F1600.00000
G1 X126.33959 Y102.25268 Z35.00000 E0.43395 F1600.00000
G0 X126.33959 Y102.25268 Z35.00000 F20000.00000
G1 X125.99216 Y102.58826 Z35.00000 E0.01594 F1600.00000
G1 X125.18087 Y149.32725 Z35.00000 E1.54262 F1600.00000
G1 X108.76378 Y149.04277 Z35.00000 E0.54185 F1600.00000
G1 X109.57420 Y102.30382 Z35.00000 E1.54262 F1600.00000
G1 X113.18572 Y102.36649 Z35.00000 E0.11920 F1600.00000
G1 X125.99216 Y102.58826 Z35.00000 E0.42268 F1600.00000
G0 X125.99216 Y102.58826 Z35.00000 F20000.00000
G1 X125.64474 Y102.92385 Z35.00000 E0.01594 F1600.00000
G1 X124.84529 Y148.97983 Z35.00000 E1.52008 F1600.00000
G1 X109.11120 Y148.70719 Z35.00000 E0.51930 F1600.00000
G1 X109.90977 Y102.65125 Z35.00000 E1.52007 F1600.00000
G1 X113.17980 Y102.70799 Z35.00000 E0.10793 F1600.00000
G1 X125.64474 Y102.92385 Z35.00000 E0.41140 F1600.00000
G0 X125.64474 Y102.92385 Z35.00000 F20000.00000
G1 X125.29731 Y103.25943 Z35.00000 E0.01594 F1500.00000
G1 X124.50972 Y148.63242 Z35.00000 E1.49753 F1500.00000
G1 X109.45862 Y148.37161 Z35.00000 E0.49676 F1500.00000
G1 X110.24535 Y102.99867 Z35.00000 E1.49753 F1500.00000
G1 X113.17388 Y103.04948 Z35.00000 E0.09666 F1500.00000
G1 X125.29731 Y103.25943 Z35.00000 E0.40013 F1500.00000
G0 X125.29731 Y103.25943 Z35.00000 F20000.00000
G1 X124.94988 Y103.59502 Z35.00000 E0.01594 F1500.00000
G1 X124.17415 Y148.28500 Z35.00000 E1.47499 F1500.00000
G1 X109.80604 Y148.03603 Z35.00000 E0.47422 F1500.00000
G1 X110.58093 Y103.34609 Z35.00000 E1.47499 F1500.00000
G1 X113.16796 Y103.39098 Z35.00000 E0.08538 F1500.00000
G1 X124.94988 Y103.59502 Z35.00000 E0.38886 F1500.00000
G0 X124.94988 Y103.59502 Z35.00000 F20000.00000
G1 X124.60246 Y103.93060 Z35.00000 E0.01594 F1500.00000
G1 X123.83858 Y147.93759 Z35.00000 E1.45245 F1500.00000
G1 X110.15346 Y147.70045 Z35.00000 E0.45168 F1500.00000
G1 X110.91651 Y103.69352 Z35.00000 E1.45245 F1500.00000
G1 X113.16204 Y103.73248 Z35.00000 E0.07411 F1500.00000
G1 X124.60246 Y103.93060 Z35.00000 E0.37759 F1500.00000
G0 X124.60246 Y103.93060 Z35.00000 F20000.00000
G1 X124.25503 Y104.26619 Z35.00000 E0.01594 F1400.00000
G1 X123.50301 Y147.59017 Z35.00000 E1.42991 F1400.00000
G1 X110.50088 Y147.36487 Z35.00000 E0.42913 F1400.00000
G1 X111.25208 Y104.04094 Z35.00000 E1.42990 F1400.00000
G1 X113.15612 Y104.07398 Z35.00000 E0.06284 F1400.00000
G1 X124.25503 Y104.26619 Z35.00000 E0.36632 F1400.00000
G0 X124.25503 Y104.26619 Z35.00000 F20000.00000
G1 X123.90760 Y104.60177 Z35.00000 E0.01594 F1400.00000
G1 X123.16744 Y147.24275 Z35.00000 E1.40736 F1400.00000
G1 X110.84830 Y147.02929 Z35.00000 E0.40659 F1400.00000
G1 X111.58766 Y104.38837 Z35.00000 E1.40736 F1400.00000
G1 X113.15020 Y104.41548 Z35.00000 E0.05157 F1400.00000
G1 X123.90760 Y104.60177 Z35.00000 E0.35505 F1400.00000
G0 X123.90760 Y104.60177 Z35.00000 F20000.00000
G1 X123.56018 Y104.93736 Z35.00000 E0.01594 F1400.00000
G1 X122.83187 Y146.89534 Z35.00000 E1.38482 F1400.00000
G1 X111.19572 Y146.69371 Z35.00000 E0.38405 F1400.00000
G1 X111.92324 Y104.73579 Z35.00000 E1.38482 F1400.00000
G1 X113.14428 Y104.75698 Z35.00000 E0.04030 F1400.00000
G1 X123.56018 Y104.93736 Z35.00000 E0.34378 F1400.00000
G0 X123.56018 Y104.93736 Z35.00000 F20000.00000
G1 X123.21275 Y105.27294 Z35.00000 E0.01594 F1400.00000
G1 X122.49630 Y146.54792 Z35.00000 E1.36228 F1400.00000
G1 X111.54314 Y146.35812 Z35.00000 E0.36151 F1400.00000
G1 X112.25881 Y105.08322 Z35.00000 E1.36228 F1400.00000
G1 X113.13836 Y105.09848 Z35.00000 E0.02903 F1400.00000
G1 X123.21275 Y105.27294 Z35.00000 E0.33250 F1400.00000
G0 X123.21275 Y105.27294 Z35.00000 F20000.00000
G1 X122.86533 Y105.60852 Z35.00000 E0.01594 F1300.00000
G1 X122.16073 Y146.20051 Z35.00000 E1.33974 F1300.00000
G1 X111.89056 Y146.02254 Z35.00000 E0.33897 F1300.00000
G1 X112.59439 Y105.43064 Z35.00000 E1.33973 F1300.00000
G1 X113.13244 Y105.43998 Z35.00000 E0.01776 F1300.00000
G1 X122.86533 Y105.60852 Z35.00000 E0.32123 F1300.00000
G0 X122.86533 Y105.60852 Z35.00000 F20000.00000
G1 X122.51790 Y105.94411 Z35.00000 E0.01594 F1300.00000
G1 X121.82516 Y145.85309 Z35.00000 E1.31719 F1300.00000
G1 X112.23798 Y145.68696 Z35.00000 E0.31642 F1300.00000
G1 X112.92997 Y105.77806 Z35.00000 E1.31719 F1300.00000
G1 X113.12652 Y105.78147 Z35.00000 E0.00649 F1300.00000
G1 X122.51790 Y105.94411 Z35.00000 E0.30996 F1300.00000
G0 X122.51790 Y105.94411 Z35.00000 F20000.00000
G1 X122.17047 Y106.27969 Z35.00000 E0.01594 F1300.00000
G1 X121.48958 Y145.50567 Z35.00000 E1.29465 F1300.00000
G1 X112.58540 Y145.35138 Z35.00000 E0.29388 F1300.00000
G1 X113.26555 Y106.12548 Z35.00000 E1.29465 F1300.00000
G1 X122.17047 Y106.27969 Z35.00000 E0.29391 F1300.00000
G0 X122.17047 Y106.27969 Z35.00000 F20000.00000
G1 X121.82305 Y106.61528 Z35.00000 E0.01594 F1200.00000
G1 X121.15401 Y145.15826 Z35.00000 E1.27211 F1200.00000
G1 X112.93282 Y145.01580 Z35.00000 E0.27134 F1200.00000
G1 X113.60112 Y106.47290 Z35.00000 E1.27211 F1200.00000
G1 X121.82305 Y106.61528 Z35.00000 E0.27136 F1200.00000
G0 X121.82305 Y106.61528 Z35.00000 F20000.00000
G1 X121.47562 Y106.95086 Z35.00000 E0.01594 F1200.00000
G1 X120.81844 Y144.81084 Z35.00000 E1.24957 F1200.00000
G1 X113.28024 Y144.68022 Z35.00000 E0.24880 F1200.00000
G1 X113.93670 Y106.82031 Z35.00000 E1.24956 F1200.00000
G1 X121.47562 Y106.95086 Z35.00000 E0.24882 F1200.00000
G0 X121.47562 Y106.95086 Z35.00000 F20000.00000
G1 X121.12819 Y107.28645 Z35.00000 E0.01594 F1200.00000
G1 X120.48287 Y144.46342 Z35.00000 E1.22703 F1200.00000
G1 X113.62766 Y144.34464 Z35.00000 E0.22626 F1200.00000
G1 X114.27228 Y107.16772 Z35.00000 E1.22702 F1200.00000
G1 X121.12819 Y107.28645 Z35.00000 E0.22628 F1200.00000
G0 X121.12819 Y107.28645 Z35.00000 F20000.00000
G1 X120.78077 Y107.62203 Z35.00000 E0.01594 F1100.00000
G1 X120.14730 Y144.11601 Z35.00000 E1.20448 F1100.00000
G1 X113.97508 Y144.00906 Z35.00000 E0.20371 F1100.00000
G1 X114.60786 Y107.51513 Z35.00000 E1.20448 F1100.00000
G1 X120.78077 Y107.62203 Z35.00000 E0.20374 F1100.00000
G0 X120.78077 Y107.62203 Z35.00000 F20000.00000
G1 X120.43334 Y107.95762 Z35.00000 E0.01594 F1100.00000
G1 X119.81173 Y143.76859 Z35.00000 E1.18194 F1100.00000
G1 X114.32250 Y143.67347 Z35.00000 E0.18117 F1100.00000
G1 X114.94343 Y107.86255 Z35.00000 E1.18194 F1100.00000
G1 X120.43334 Y107.95762 Z35.00000 E0.18119 F1100.00000
G0 X120.43334 Y107.95762 Z35.00000 F20000.00000
G1 X120.08591 Y108.29320 Z35.00000 E0.01594 F1100.00000
G1 X119.47616 Y143.42118 Z35.00000 E1.15940 F1100.00000
G1 X114.66992 Y143.33789 Z35.00000 E0.15863 F1100.00000
G1 X115.27901 Y108.20996 Z35.00000 E1.15940 F1100.00000
G1 X120.08591 Y108.29320 Z35.00000 E0.15865 F1100.00000
G0 X120.08591 Y108.29320 Z35.00000 F20000.00000
G1 X119.73849 Y108.62879 Z35.00000 E0.01594 F1100.00000
G1 X119.14059 Y143.07376 Z35.00000 E1.13686 F1100.00000
G1 X115.01734 Y143.00231 Z35.00000 E0.13609 F1100.00000
G1 X115.61459 Y108.55737 Z35.00000 E1.13685 F1100.00000
G1 X119.73849 Y108.62879 Z35.00000 E0.13611 F1100.00000
G0 X119.73849 Y108.62879 Z35.00000 F20000.00000
G1 X119.39106 Y108.96437 Z35.00000 E0.01594 F1000.00000
G1 X118.80502 Y142.72634 Z35.00000 E1.11431 F1000.00000
G1 X115.36476 Y142.66673 Z35.00000 E0.11355 F1000.00000
G1 X115.95017 Y108.90478 Z35.00000 E1.11431 F1000.00000
G1 X119.39106 Y108.96437 Z35.00000 E0.11357 F1000.00000
G0 X119.39106 Y108.96437 Z35.00000 F20000.00000
G1 X119.04363 Y109.29996 Z35.00000 E0.01594 F1000.00000
G1 X118.46945 Y142.37893 Z35.00000 E1.09177 F1000.00000
G1 X115.71218 Y142.33115 Z35.00000 E0.09100 F1000.00000
G1 X116.28574 Y109.25220 Z35.00000 E1.09177 F1000.00000
G1 X119.04363 Y109.29996 Z35.00000 E0.09102 F1000.00000
G0 X119.04363 Y109.29996 Z35.00000 F20000.00000
G1 E-0.76000 F2400.00000
G1 E-0.04000 F2400.00000
; Layers: 478
G0 X129.11900 Y99.56800 Z35.40000 F20000.00000
G0 X131.06799 Y99.60200 Z35.40000 F20000.00000
G0 X131.06799 Y99.60200 Z35.20000 F20000.00000
G0 X131.06799 Y99.60200 Z35.00000 F20000.00000
; Layers: 479
; --- Pre-Floor Helical Wall Cap ---
G0 X131.06799 Y99.60200 Z35.00000 F20000.00000
G0 X131.06799 Y99.60200 Z35.00000 F2400.00000
G1 X131.06799 Y99.60200 Z35.00000 E0.80000 F2400.00000
G1 X131.40800 Y99.60800 Z35.00000 E0.01122 F2400.00000
G1 X150.63300 Y99.94200 Z35.00000 E0.63452 F2400.00000
G1 X149.71600 Y152.82800 Z35.00000 E1.74550 F2400.00000
G1 X130.15100 Y152.48801 Z35.00000 E0.64574 F2400.00000
G1 X131.06799 Y99.60200 Z35.00000 E1.74550 F2400.00000
G1 X131.44086 Y99.98813 Z35.00000 E0.01771 F2400.00000
G1 X150.24697 Y100.31485 Z35.00000 E0.62070 F2400.00000
G1 X149.34314 Y152.44197 Z35.00000 E1.72045 F2400.00000
G1 X130.53702 Y152.11516 Z35.00000 E0.62070 F2400.00000
G1 X131.44086 Y99.98813 Z35.00000 E1.72045 F2400.00000
G1 X131.06799 Y99.60200 Z35.00000 E0.01771 F2400.00000
G0 X131.06799 Y99.60200 Z35.00000 F2400.00000
G1 X131.17999 Y99.60400 Z35.00000 E0.00361 F2400.00000
G0 X131.17999 Y99.60400 Z35.20000 F20000.00000
G0 X131.73915 Y100.29696 Z35.20000 F20000.00000
G0 X131.73915 Y100.29696 Z35.00000 F20000.00000
G0 X131.73915 Y100.29696 Z35.00000 F20000.00000
G1 X149.93816 Y100.61313 Z35.00000 E0.60066 F1800.00000
G1 X149.04485 Y152.13314 Z35.00000 E1.70042 F1800.00000
G1 X130.84584 Y151.81688 Z35.00000 E0.60066 F1800.00000
G1 X131.73915 Y100.29696 Z35.00000 E1.70041 F1800.00000
G0 X131.73915 Y100.29696 Z35.00000 F20000.00000
G1 X132.07472 Y100.64439 Z35.00000 E0.01594 F1800.00000
G1 X149.59074 Y100.94870 Z35.00000 E0.57812 F1800.00000
G1 X148.70927 Y151.78570 Z35.00000 E1.67787 F1800.00000
G1 X131.19326 Y151.48131 Z35.00000 E0.57812 F1800.00000
G1 X132.07472 Y100.64439 Z35.00000 E1.67787 F1800.00000
G0 X132.07472 Y100.64439 Z35.00000 F20000.00000
G1 X132.41030 Y100.99182 Z35.00000 E0.01594 F1700.00000
G1 X149.24332 Y101.28426 Z35.00000 E0.55557 F1700.00000
G1 X148.37369 Y151.43827 Z35.00000 E1.65533 F1700.00000
G1 X131.54068 Y151.14575 Z35.00000 E0.55557 F1700.00000
G1 X132.41030 Y100.99182 Z35.00000 E1.65533 F1700.00000
G0 X132.41030 Y100.99182 Z35.00000 F20000.00000
G1 X132.74588 Y101.33925 Z35.00000 E0.01594 F1700.00000
G1 X148.89590 Y101.61983 Z35.00000 E0.53303 F1700.00000
G1 X148.03812 Y151.09084 Z35.00000 E1.63279 F1700.00000
G1 X131.88810 Y150.81019 Z35.00000 E0.53303 F1700.00000
G1 X132.74588 Y101.33925 Z35.00000 E1.63279 F1700.00000
G0 X132.74588 Y101.33925 Z35.00000 F20000.00000
G1 X133.08145 Y101.68668 Z35.00000 E0.01594 F1700.00000
G1 X148.54848 Y101.95540 Z35.00000 E0.51049 F1700.00000
G1 X147.70254 Y150.74340 Z35.00000 E1.61025 F1700.00000
G1 X132.23552 Y150.47462 Z35.00000 E0.51049 F1700.00000
G1 X133.08145 Y101.68668 Z35.00000 E1.61024 F1700.00000
G0 X133.08145 Y101.68668 Z35.00000 F20000.00000
G1 X133.41703 Y102.03412 Z35.00000 E0.01594 F1600.00000
G1 X148.20106 Y102.29096 Z35.00000 E0.48795 F1600.00000
G1 X147.36696 Y150.39597 Z35.00000 E1.58770 F1600.00000
G1 X132.58294 Y150.13906 Z35.00000 E0.48795 F1600.00000
G1 X133.41703 Y102.03412 Z35.00000 E1.58770 F1600.00000
G0 X133.41703 Y102.03412 Z35.00000 F20000.00000
G1 X133.75261 Y102.38155 Z35.00000 E0.01594 F1600.00000
G1 X147.85364 Y102.62653 Z35.00000 E0.46540 F1600.00000
G1 X147.03139 Y150.04854 Z35.00000 E1.56516 F1600.00000
G1 X132.93036 Y149.80349 Z35.00000 E0.46540 F1600.00000
G1 X133.75261 Y102.38155 Z35.00000 E1.56516 F1600.00000
G0 X133.75261 Y102.38155 Z35.00000 F20000.00000
G1 X134.08819 Y102.72898 Z35.00000 E0.01594 F1500.00000
G1 X147.50622 Y102.96209 Z35.00000 E0.44286 F1500.00000
G1 X146.69581 Y149.70110 Z35.00000 E1.54262 F1500.00000
G1 X133.27778 Y149.46793 Z35.00000 E0.44286 F1500.00000
G1 X134.08819 Y102.72898 Z35.00000 E1.54262 F1500.00000
G0 X134.08819 Y102.72898 Z35.00000 F20000.00000
G1 X134.42376 Y103.07641 Z35.00000 E0.01594 F1500.00000
G1 X147.15880 Y103.29766 Z35.00000 E0.42032 F1500.00000
G1 X146.36023 Y149.35367 Z35.00000 E1.52008 F1500.00000
G1 X133.62520 Y149.13236 Z35.00000 E0.42032 F1500.00000
G1 X134.42376 Y103.07641 Z35.00000 E1.52007 F1500.00000
G0 X134.42376 Y103.07641 Z35.00000 F20000.00000
G1 X134.75934 Y103.42384 Z35.00000 E0.01594 F1500.00000
G1 X146.81138 Y103.63322 Z35.00000 E0.39778 F1500.00000
G1 X146.02465 Y149.00624 Z35.00000 E1.49753 F1500.00000
G1 X133.97262 Y148.79680 Z35.00000 E0.39778 F1500.00000
G1 X134.75934 Y103.42384 Z35.00000 E1.49753 F1500.00000
G0 X134.75934 Y103.42384 Z35.00000 F20000.00000
G1 X135.09492 Y103.77127 Z35.00000 E0.01594 F1400.00000
G1 X146.46396 Y103.96879 Z35.00000 E0.37523 F1400.00000
G1 X145.68908 Y148.65881 Z35.00000 E1.47499 F1400.00000
G1 X134.32004 Y148.46124 Z35.00000 E0.37523 F1400.00000
G1 X135.09492 Y103.77127 Z35.00000 E1.47499 F1400.00000
G0 X135.09492 Y103.77127 Z35.00000 F20000.00000
G1 X135.43050 Y104.11871 Z35.00000 E0.01594 F1400.00000
G1 X146.11654 Y104.30436 Z35.00000 E0.35269 F1400.00000
G1 X145.35350 Y148.31137 Z35.00000 E1.45245 F1400.00000
G1 X134.66746 Y148.12567 Z35.00000 E0.35269 F1400.00000
G1 X135.43050 Y104.11871 Z35.00000 E1.45245 F1400.00000
G0 X135.43050 Y104.11871 Z35.00000 F20000.00000
G1 X135.76607 Y104.46614 Z35.00000 E0.01594 F1400.00000
G1 X145.76912 Y104.63992 Z35.00000 E0.33015 F1400.00000
G1 X145.01792 Y147.96394 Z35.00000 E1.42991 F1400.00000
G1 X135.01488 Y147.79011 Z35.00000 E0.33015 F1400.00000
G1 X135.76607 Y104.46614 Z35.00000 E1.42991 F1400.00000
G0 X135.76607 Y104.46614 Z35.00000 F20000.00000
G1 X136.10165 Y104.81357 Z35.00000 E0.01594 F1300.00000
G1 X145.42170 Y104.97549 Z35.00000 E0.30761 F1300.00000
G1 X144.68235 Y147.61651 Z35.00000 E1.40737 F1300.00000
G1 X135.36230 Y147.45454 Z35.00000 E0.30761 F1300.00000
G1 X136.10165 Y104.81357 Z35.00000 E1.40736 F1300.00000
G0 X136.10165 Y104.81357 Z35.00000 F20000.00000
G1 X136.43723 Y105.16100 Z35.00000 E0.01594 F1300.00000
G1 X145.07428 Y105.31105 Z35.00000 E0.28507 F1300.00000
G1 X144.34677 Y147.26907 Z35.00000 E1.38482 F1300.00000
G1 X135.70972 Y147.11898 Z35.00000 E0.28507 F1300.00000
G1 X136.43723 Y105.16100 Z35.00000 E1.38482 F1300.00000
G0 X136.43723 Y105.16100 Z35.00000 F20000.00000
G1 X136.77280 Y105.50843 Z35.00000 E0.01594 F1300.00000
G1 X144.72686 Y105.64662 Z35.00000 E0.26252 F1300.00000
G1 X144.01119 Y146.92164 Z35.00000 E1.36228 F1300.00000
G1 X136.05714 Y146.78342 Z35.00000 E0.26252 F1300.00000
G1 X136.77280 Y105.50843 Z35.00000 E1.36228 F1300.00000
G0 X136.77280 Y105.50843 Z35.00000 F20000.00000
G1 X137.10838 Y105.85586 Z35.00000 E0.01594 F1200.00000
G1 X144.37944 Y105.98218 Z35.00000 E0.23998 F1200.00000
G1 X143.67561 Y146.57421 Z35.00000 E1.33974 F1200.00000
G1 X136.40456 Y146.44785 Z35.00000 E0.23998 F1200.00000
G1 X137.10838 Y105.85586 Z35.00000 E1.33974 F1200.00000
G0 X137.10838 Y105.85586 Z35.00000 F20000.00000
G1 X137.44396 Y106.20329 Z35.00000 E0.01594 F1200.00000
G1 X144.03202 Y106.31775 Z35.00000 E0.21744 F1200.00000
G1 X143.34004 Y146.22677 Z35.00000 E1.31720 F1200.00000
G1 X136.75198 Y146.11229 Z35.00000 E0.21744 F1200.00000
G1 X137.44396 Y106.20329 Z35.00000 E1.31719 F1200.00000
G0 X137.44396 Y106.20329 Z35.00000 F20000.00000
G1 X137.77954 Y106.55073 Z35.00000 E0.01594 F1100.00000
G1 X143.68460 Y106.65332 Z35.00000 E0.19490 F1100.00000
G1 X143.00446 Y145.87934 Z35.00000 E1.29465 F1100.00000
G1 X137.09939 Y145.77672 Z35.00000 E0.19490 F1100.00000
G1 X137.77954 Y106.55073 Z35.00000 E1.29465 F1100.00000
G0 X137.77954 Y106.55073 Z35.00000 F20000.00000
G1 X138.11511 Y106.89816 Z35.00000 E0.01594 F1100.00000
G1 X143.33718 Y106.98888 Z35.00000 E0.17235 F1100.00000
G1 X142.66888 Y145.53191 Z35.00000 E1.27211 F1100.00000
G1 X137.44681 Y145.44116 Z35.00000 E0.17235 F1100.00000
G1 X138.11511 Y106.89816 Z35.00000 E1.27211 F1100.00000
G0 X138.11511 Y106.89816 Z35.00000 F20000.00000
G1 X138.45069 Y107.24559 Z35.00000 E0.01594 F1100.00000
G1 X142.98976 Y107.32445 Z35.00000 E0.14981 F1100.00000
G1 X142.33331 Y145.18447 Z35.00000 E1.24957 F1100.00000
G1 X137.79423 Y145.10559 Z35.00000 E0.14981 F1100.00000
G1 X138.45069 Y107.24559 Z35.00000 E1.24957 F1100.00000
G0 X138.45069 Y107.24559 Z35.00000 F20000.00000
G1 X138.78627 Y107.59302 Z35.00000 E0.01594 F1000.00000
G1 X142.64234 Y107.66001 Z35.00000 E0.12727 F1000.00000
G1 X141.99773 Y144.83704 Z35.00000 E1.22703 F1000.00000
G1 X138.14165 Y144.77003 Z35.00000 E0.12727 F1000.00000
G1 X138.78627 Y107.59302 Z35.00000 E1.22703 F1000.00000
G0 X138.78627 Y107.59302 Z35.00000 F20000.00000
G1 X139.12184 Y107.94045 Z35.00000 E0.01594 F1000.00000
G1 X142.29492 Y107.99558 Z35.00000 E0.10473 F1000.00000
G1 X141.66215 Y144.48961 Z35.00000 E1.20448 F1000.00000
G1 X138.48907 Y144.43447 Z35.00000 E0.10473 F1000.00000
G1 X139.12184 Y107.94045 Z35.00000 E1.20448 F1000.00000
G0 X139.12184 Y107.94045 Z35.00000 F20000.00000
G1 E-0.76000 F2400.00000
G1 E-0.04000 F2400.00000
; Layers: 480
G1 Z35.20000
; Move to next
G0 X131.17999 Y99.60400 Z35.20000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X131.17999 Y99.60400 Z35.20000 F20000.00000
G1 E0.80000 F1800.00000
G1 X150.51601 Y99.94000 Z35.20000 E0.63818 F2400.00000
G1 X149.59801 Y152.82600 Z35.20000 E1.74550 F2400.00000
G1 X130.03900 Y152.48599 Z35.20000 E0.64554 F2400.00000
G1 X130.95599 Y99.60000 Z35.20000 E1.74550 F2400.00000
G1 X131.17999 Y99.60400 Z35.20000 E0.00739 F2400.00000
G1 X150.12998 Y100.31285 Z35.20000 E0.62579 F2400.00000
G1 X149.22515 Y152.43996 Z35.20000 E1.72045 F2400.00000
G1 X130.42502 Y152.11315 Z35.20000 E0.62050 F2400.00000
G1 X131.32886 Y99.98614 Z35.20000 E1.72045 F2400.00000
G1 X150.12998 Y100.31285 Z35.20000 E0.62053 F2400.00000
G1 X131.17999 Y99.60400 Z35.20000 E0.62579 F2400.00000
G1 X131.17999 Y99.60400 Z35.20000 E-0.76000 F2400.00000
G1 X131.17999 Y99.60400 Z35.20000 E-0.00000 F2400.00000
G1 X131.17999 Y99.60400 Z35.20000 E-0.04000 F2400.00000
G0 X133.88903 Y99.65107 Z35.20000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z35.50000 F20000.00000
G0 X136.95934 Y100.48004 F20000.00000
G0 Z35.20000 F20000.00000
G0 X136.95934 Y100.48004 Z35.20000 F20000.00000
G1 E0.80000 F2400.00000
G1 X131.62384 Y105.81555 Z35.20000 E0.24900 F2400.00000
G1 X131.50515 Y112.66075 Z35.20000 E0.22593 F2400.00000
G1 X149.21222 Y130.36783 Z35.20000 E0.82637 F2400.00000
G1 X149.15771 Y133.50823 Z35.20000 E0.10365 F2400.00000
G1 X130.93990 Y151.72604 Z35.20000 E0.85021 F2400.00000
G1 X132.91599 Y151.76039 Z35.20000 E0.06522 F2400.00000
G1 X130.86280 Y149.70720 Z35.20000 E0.09582 F2400.00000
G1 X130.95882 Y144.16936 Z35.20000 E0.18278 F2400.00000
G1 X149.29086 Y125.83732 Z35.20000 E0.85554 F2400.00000
G1 X149.34083 Y122.95868 Z35.20000 E0.09501 F2400.00000
G1 X131.63362 Y105.25147 Z35.20000 E0.82638 F2400.00000
G1 X142.02575 Y100.56808 Z35.20000 E0.37616 F2400.00000
G1 X149.59805 Y108.14038 Z35.20000 E0.35339 F2400.00000
G1 X149.55717 Y110.49549 Z35.20000 E0.07773 F2400.00000
G1 X131.22483 Y128.82783 Z35.20000 E0.85555 F2400.00000
G1 X131.35783 Y121.15707 Z35.20000 E0.25317 F2400.00000
G1 X149.69032 Y102.82458 Z35.20000 E0.85556 F2400.00000
G1 X144.36835 Y100.60879 Z35.20000 E0.19024 F2400.00000
G1 X131.49083 Y113.48631 Z35.20000 E0.60098 F2400.00000
G1 X131.37668 Y120.07004 Z35.20000 E0.21730 F2400.00000
G1 X149.08361 Y137.77698 Z35.20000 E0.82637 F2400.00000
G1 X148.95500 Y145.18612 Z35.20000 E0.24454 F2400.00000
G1 X131.24821 Y127.47933 Z35.20000 E0.82636 F2400.00000
G1 X131.11974 Y134.88862 Z35.20000 E0.24454 F2400.00000
G1 X148.25822 Y152.02710 Z35.20000 E0.79984 F2400.00000
G1 X145.75782 Y151.98363 Z35.20000 E0.08253 F2400.00000
G1 X148.89141 Y148.85005 Z35.20000 E0.14624 F2400.00000
G1 X149.02456 Y141.17914 Z35.20000 E0.25318 F2400.00000
G1 X138.34886 Y151.85483 Z35.20000 E0.49822 F2400.00000
G1 X140.58710 Y151.89374 Z35.20000 E0.07387 F2400.00000
G1 X130.99127 Y142.29791 Z35.20000 E0.44783 F2400.00000
G1 X131.09182 Y136.49860 Z35.20000 E0.19141 F2400.00000
G1 X149.42401 Y118.16640 Z35.20000 E0.85555 F2400.00000
G1 X149.46944 Y115.54953 Z35.20000 E0.08637 F2400.00000
G1 X134.35469 Y100.43478 Z35.20000 E0.70539 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 481
G0 X131.17999 Y99.60400 Z35.60000 F20000.00000
G0 X129.23599 Y99.57000 Z35.60000 F20000.00000
G0 X129.23599 Y99.57000 Z35.40000 F20000.00000
G0 X129.23599 Y99.57000 Z35.20000 F20000.00000
; Layers: 482
G1 Z35.20000
; Move to next
G0 X129.23599 Y99.57000 Z35.20000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X129.23599 Y99.57000 Z35.20000 F20000.00000
G1 E0.80000 F1800.00000
G1 X128.31900 Y152.45599 Z35.20000 E1.74550 F2400.00000
G1 X105.75700 Y152.06500 Z35.20000 E0.74466 F2400.00000
G1 X106.67400 Y99.17900 Z35.20000 E1.74550 F2400.00000
G1 X113.26400 Y99.29300 Z35.20000 E0.21750 F2400.00000
G1 X129.23599 Y99.57000 Z35.20000 E0.52716 F2400.00000
G1 X128.84997 Y99.94286 Z35.20000 E0.01771 F2400.00000
G1 X127.94614 Y152.06998 Z35.20000 E1.72045 F2400.00000
G1 X106.14303 Y151.69214 Z35.20000 E0.71961 F2400.00000
G1 X107.04687 Y99.56501 Z35.20000 E1.72045 F2400.00000
G1 X113.25743 Y99.67244 Z35.20000 E0.20498 F2400.00000
G1 X128.84997 Y99.94286 Z35.20000 E0.51463 F2400.00000
G1 X129.23599 Y99.57000 Z35.20000 E0.01771 F2400.00000
G1 X129.35300 Y99.57300 Z35.20000 E0.00377 F2400.00000
G1 X129.18902 Y102.27904 Z35.20000 E-0.76000 F2400.00000
G1 X129.18902 Y102.27904 Z35.20000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z35.50000 F20000.00000
G0 X128.42736 Y101.47427 F20000.00000
G0 Z35.20000 F20000.00000
G0 X128.42736 Y101.47427 Z35.20000 F20000.00000
G1 E0.80000 F2400.00000
G1 X107.03896 Y122.86266 Z35.20000 E0.99818 F2400.00000
G1 X106.98748 Y125.83188 Z35.20000 E0.09800 F2400.00000
G1 X127.64681 Y146.49120 Z35.20000 E0.96415 F2400.00000
G1 X127.62934 Y147.49884 Z35.20000 E0.03326 F2400.00000
G1 X123.53078 Y151.59740 Z35.20000 E0.19128 F2400.00000
G1 X125.24495 Y151.62711 Z35.20000 E0.05658 F2400.00000
G1 X106.85901 Y133.24116 Z35.20000 E0.85805 F2400.00000
G1 X106.90596 Y130.53343 Z35.20000 E0.08937 F2400.00000
G1 X128.29435 Y109.14503 Z35.20000 E0.99818 F2400.00000
G1 X128.28916 Y109.44476 Z35.20000 E0.00989 F2400.00000
G1 X119.01271 Y100.16832 Z35.20000 E0.43292 F2400.00000
G1 X114.73204 Y100.09408 Z35.20000 E0.14128 F2400.00000
G1 X107.30497 Y107.52114 Z35.20000 E0.34661 F2400.00000
G1 X107.24442 Y111.01330 Z35.20000 E0.11526 F2400.00000
G1 X127.90375 Y131.67263 Z35.20000 E0.96415 F2400.00000
G1 X127.89534 Y132.15732 Z35.20000 E0.01600 F2400.00000
G1 X108.71206 Y151.34060 Z35.20000 E0.89527 F2400.00000
G1 X109.90357 Y151.36124 Z35.20000 E0.03933 F2400.00000
G1 X106.60207 Y148.05974 Z35.20000 E0.15408 F2400.00000
G1 X106.63995 Y145.87495 Z35.20000 E0.07211 F2400.00000
G1 X128.02835 Y124.48656 Z35.20000 E0.99818 F2400.00000
G1 X128.03222 Y124.26334 Z35.20000 E0.00737 F2400.00000
G1 X107.37289 Y103.60401 Z35.20000 E0.96415 F2400.00000
G1 X111.34200 Y100.03537 Z35.20000 E0.17614 F2400.00000
G1 X128.16069 Y116.85405 Z35.20000 E0.78491 F2400.00000
G1 X128.16135 Y116.81579 Z35.20000 E0.00126 F2400.00000
G1 X106.77296 Y138.20419 Z35.20000 E0.99818 F2400.00000
G1 X106.73054 Y140.65045 Z35.20000 E0.08074 F2400.00000
G1 X117.57426 Y151.49417 Z35.20000 E0.50607 F2400.00000
G1 X116.12142 Y151.46900 Z35.20000 E0.04795 F2400.00000
G1 X127.76234 Y139.82808 Z35.20000 E0.54327 F2400.00000
G1 X127.77528 Y139.08191 Z35.20000 E0.02463 F2400.00000
G1 X107.11595 Y118.42259 Z35.20000 E0.96415 F2400.00000
G1 X107.17197 Y115.19190 Z35.20000 E0.10663 F2400.00000
G1 X122.14130 Y100.22257 Z35.20000 E0.69860 F2400.00000
G1 X126.68350 Y100.30135 Z35.20000 E0.14992 F2400.00000
G1 X128.41763 Y102.03547 Z35.20000 E0.08093 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 483
G1 Z35.40000
; Move to next
G0 X129.35300 Y99.57300 Z35.40000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X129.35300 Y99.57300 Z35.40000 F20000.00000
G1 E0.80000 F1800.00000
G1 X128.43600 Y152.45900 Z35.40000 E1.74550 F2400.00000
G1 X105.87700 Y152.06700 Z35.40000 E0.74456 F2400.00000
G1 X106.79400 Y99.18100 Z35.40000 E1.74550 F2400.00000
G1 X113.28900 Y99.29400 Z35.40000 E0.21437 F2400.00000
G1 X129.35300 Y99.57300 Z35.40000 E0.53019 F2400.00000
G1 X128.96697 Y99.94585 Z35.40000 E0.01771 F2400.00000
G1 X128.06314 Y152.07296 Z35.40000 E1.72045 F2400.00000
G1 X106.26302 Y151.69415 Z35.40000 E0.71951 F2400.00000
G1 X107.16686 Y99.56704 Z35.40000 E1.72045 F2400.00000
G1 X113.28241 Y99.67344 Z35.40000 E0.20184 F2400.00000
G1 X128.96697 Y99.94585 Z35.40000 E0.51767 F2400.00000
G1 X129.35300 Y99.57300 Z35.40000 E0.01771 F2400.00000
G1 X129.35300 Y99.57300 Z35.40000 E-0.76000 F2400.00000
G1 X129.35300 Y99.57300 Z35.40000 E-0.00000 F2400.00000
G1 X129.35300 Y99.57300 Z35.40000 E-0.04000 F2400.00000
G0 X129.30602 Y102.28204 Z35.40000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z35.70000 F20000.00000
G0 X128.53269 Y102.15053 F20000.00000
G0 Z35.40000 F20000.00000
G0 X128.53269 Y102.15053 Z35.40000 F20000.00000
G1 E0.80000 F2400.00000
G1 X126.68442 Y100.30227 Z35.40000 E0.08626 F2400.00000
G1 X122.14052 Y100.22335 Z35.40000 E0.14997 F2400.00000
G1 X107.29412 Y115.06975 Z35.40000 E0.69287 F2400.00000
G1 X107.23394 Y118.54057 Z35.40000 E0.11455 F2400.00000
G1 X127.89034 Y139.19698 Z35.40000 E0.96401 F2400.00000
G1 X127.88146 Y139.70896 Z35.40000 E0.01690 F2400.00000
G1 X116.12103 Y151.46939 Z35.40000 E0.54885 F2400.00000
G1 X117.57474 Y151.49465 Z35.40000 E0.04798 F2400.00000
G1 X106.84852 Y140.76844 Z35.40000 E0.50058 F2400.00000
G1 X106.89510 Y138.08204 Z35.40000 E0.08866 F2400.00000
G1 X128.28047 Y116.69667 Z35.40000 E0.99803 F2400.00000
G1 X128.27575 Y116.96911 Z35.40000 E0.00899 F2400.00000
G1 X111.34239 Y100.03575 Z35.40000 E0.79026 F2400.00000
G1 X107.49088 Y103.72200 Z35.40000 E0.17593 F2400.00000
G1 X128.14728 Y124.37840 Z35.40000 E0.96401 F2400.00000
G1 X128.14747 Y124.36743 Z35.40000 E0.00036 F2400.00000
G1 X106.76210 Y145.75280 Z35.40000 E0.99803 F2400.00000
G1 X106.72005 Y148.17772 Z35.40000 E0.08003 F2400.00000
G1 X109.90368 Y151.36135 Z35.40000 E0.14858 F2400.00000
G1 X108.71201 Y151.34065 Z35.40000 E0.03933 F2400.00000
G1 X128.01447 Y132.03820 Z35.40000 E0.90083 F2400.00000
G1 X128.01881 Y131.78769 Z35.40000 E0.00827 F2400.00000
G1 X107.36241 Y111.13129 Z35.40000 E0.96401 F2400.00000
G1 X107.42712 Y107.39899 Z35.40000 E0.12318 F2400.00000
G1 X114.73144 Y100.09467 Z35.40000 E0.34089 F2400.00000
G1 X119.01343 Y100.16904 Z35.40000 E0.14133 F2400.00000
G1 X128.40422 Y109.55982 Z35.40000 E0.43826 F2400.00000
G1 X128.41348 Y109.02591 Z35.40000 E0.01762 F2400.00000
G1 X107.02811 Y130.41128 Z35.40000 E0.99803 F2400.00000
G1 X106.97699 Y133.35915 Z35.40000 E0.09729 F2400.00000
G1 X125.24579 Y151.62795 Z35.40000 E0.85259 F2400.00000
G1 X123.53004 Y151.59813 Z35.40000 E0.05663 F2400.00000
G1 X127.74846 Y147.37972 Z35.40000 E0.19687 F2400.00000
G1 X127.76187 Y146.60626 Z35.40000 E0.02553 F2400.00000
G1 X107.10547 Y125.94986 Z35.40000 E0.96401 F2400.00000
G1 X107.16111 Y122.74052 Z35.40000 E0.10592 F2400.00000
G1 X128.54648 Y101.35515 Z35.40000 E0.99803 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 484
G0 X129.35300 Y99.57300 Z35.80000 F20000.00000
G0 X130.95100 Y99.60000 Z35.80000 F20000.00000
G0 X130.95100 Y99.60000 Z35.60000 F20000.00000
G0 X130.95100 Y99.60000 Z35.40000 F20000.00000
; Layers: 485
G1 Z35.40000
; Move to next
G0 X130.95100 Y99.60000 Z35.40000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X130.95100 Y99.60000 Z35.40000 F20000.00000
G1 E0.80000 F1800.00000
G1 X150.39799 Y99.93800 Z35.40000 E0.64185 F2400.00000
G1 X149.48100 Y152.82401 Z35.40000 E1.74550 F2400.00000
G1 X129.92599 Y152.48399 Z35.40000 E0.64541 F2400.00000
G1 X130.84300 Y99.59800 Z35.40000 E1.74550 F2400.00000
G1 X130.95100 Y99.60000 Z35.40000 E0.00356 F2400.00000
G1 X150.01197 Y100.31085 Z35.40000 E0.62945 F2400.00000
G1 X149.10814 Y152.43796 Z35.40000 E1.72045 F2400.00000
G1 X130.31202 Y152.11115 Z35.40000 E0.62037 F2400.00000
G1 X131.21586 Y99.98416 Z35.40000 E1.72045 F2400.00000
G1 X150.01197 Y100.31085 Z35.40000 E0.62037 F2400.00000
G1 X130.95100 Y99.60000 Z35.40000 E0.62945 F2400.00000
G1 X130.73100 Y99.59600 Z35.40000 E0.00694 F2400.00000
G1 X133.66004 Y99.64708 Z35.40000 E-0.76000 F2400.00000
G1 X133.66004 Y99.64708 Z35.40000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z35.70000 F20000.00000
G0 X134.35469 Y100.43477 F20000.00000
G0 Z35.40000 F20000.00000
G0 X134.35469 Y100.43477 Z35.40000 F20000.00000
G1 E0.80000 F2400.00000
G1 X149.35370 Y115.43378 Z35.40000 E0.69999 F2400.00000
G1 X149.30424 Y118.28618 Z35.40000 E0.09414 F2400.00000
G1 X130.97679 Y136.61363 Z35.40000 E0.85532 F2400.00000
G1 X130.88016 Y142.18680 Z35.40000 E0.18394 F2400.00000
G1 X140.58711 Y151.89375 Z35.40000 E0.45301 F2400.00000
G1 X138.34887 Y151.85483 Z35.40000 E0.07387 F2400.00000
G1 X148.90523 Y141.29847 Z35.40000 E0.49266 F2400.00000
G1 X148.96829 Y137.66165 Z35.40000 E0.12003 F2400.00000
G1 X131.26557 Y119.95894 Z35.40000 E0.82617 F2400.00000
G1 X131.37581 Y113.60133 Z35.40000 E0.20983 F2400.00000
G1 X144.36832 Y100.60882 Z35.40000 E0.60635 F2400.00000
G1 X149.57025 Y102.94466 Z35.40000 E0.18818 F2400.00000
G1 X131.24280 Y121.27210 Z35.40000 E0.85532 F2400.00000
G1 X131.13710 Y127.36822 Z35.40000 E0.20120 F2400.00000
G1 X148.83982 Y145.07094 Z35.40000 E0.82617 F2400.00000
G1 X148.77222 Y148.96923 Z35.40000 E0.12866 F2400.00000
G1 X145.75780 Y151.98365 Z35.40000 E0.14068 F2400.00000
G1 X148.25825 Y152.02713 Z35.40000 E0.08253 F2400.00000
G1 X131.00863 Y134.77751 Z35.40000 E0.80502 F2400.00000
G1 X131.10980 Y128.94286 Z35.40000 E0.19257 F2400.00000
G1 X149.43724 Y110.61542 Z35.40000 E0.85532 F2400.00000
G1 X149.48217 Y108.02450 Z35.40000 E0.08551 F2400.00000
G1 X142.02578 Y100.56810 Z35.40000 E0.34798 F2400.00000
G1 X136.95934 Y100.48005 Z35.40000 E0.16722 F2400.00000
G1 X131.50882 Y105.93057 Z35.40000 E0.25437 F2400.00000
G1 X131.39405 Y112.54965 Z35.40000 E0.21846 F2400.00000
G1 X149.09676 Y130.25236 Z35.40000 E0.82617 F2400.00000
G1 X149.03823 Y133.62770 Z35.40000 E0.11140 F2400.00000
G1 X130.93993 Y151.72601 Z35.40000 E0.84463 F2400.00000
G1 X132.91597 Y151.76036 Z35.40000 E0.06522 F2400.00000
G1 X130.75169 Y149.59608 Z35.40000 E0.10101 F2400.00000
G1 X130.84379 Y144.28439 Z35.40000 E0.17531 F2400.00000
G1 X149.17124 Y125.95694 Z35.40000 E0.85532 F2400.00000
G1 X149.22523 Y122.84307 Z35.40000 E0.10277 F2400.00000
G1 X131.52252 Y105.14036 Z35.40000 E0.82617 F2400.00000
G1 E-0.80000 F2400.00000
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
G1 X131.10387 Y99.98204 Z35.60000 E0.01771 F2400.00000
G1 X149.89498 Y100.30884 Z35.60000 E0.62020 F2400.00000
G1 X148.99113 Y152.43498 Z35.60000 E1.72042 F2400.00000
G1 X130.20002 Y152.10913 Z35.60000 E0.62020 F2400.00000
G1 X131.10387 Y99.98204 Z35.60000 E1.72045 F2400.00000
G1 X130.73100 Y99.59600 Z35.60000 E0.01771 F2400.00000
G1 X130.73100 Y99.59600 Z35.60000 E-0.76000 F2400.00000
G1 X130.73100 Y99.59600 Z35.60000 E-0.00000 F2400.00000
G1 X130.73100 Y99.59600 Z35.60000 E-0.04000 F2400.00000
G0 X133.44004 Y99.64311 Z35.60000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z35.90000 F20000.00000
G0 X134.35455 Y100.43464 F20000.00000
G0 Z35.60000 F20000.00000
G0 X134.35455 Y100.43464 Z35.60000 F20000.00000
G1 E0.80000 F2400.00000
G1 X149.23866 Y115.31875 Z35.60000 E0.69463 F2400.00000
G1 X149.18514 Y118.40528 Z35.60000 E0.10187 F2400.00000
G1 X130.86278 Y136.72764 Z35.60000 E0.85509 F2400.00000
G1 X130.77003 Y142.07667 Z35.60000 E0.17654 F2400.00000
G1 X140.58654 Y151.89318 Z35.60000 E0.45813 F2400.00000
G1 X138.34931 Y151.85438 Z35.60000 E0.07384 F2400.00000
G1 X148.78611 Y141.41758 Z35.60000 E0.48708 F2400.00000
G1 X148.85323 Y137.54660 Z35.60000 E0.12776 F2400.00000
G1 X131.15545 Y119.84881 Z35.60000 E0.82594 F2400.00000
G1 X131.26180 Y113.71534 Z35.60000 E0.20243 F2400.00000
G1 X144.36836 Y100.60879 Z35.60000 E0.61167 F2400.00000
G1 X149.45116 Y103.06375 Z35.60000 E0.18627 F2400.00000
G1 X131.12879 Y121.38611 Z35.60000 E0.85509 F2400.00000
G1 X131.02698 Y127.25810 Z35.60000 E0.19380 F2400.00000
G1 X148.72476 Y144.95588 Z35.60000 E0.82594 F2400.00000
G1 X148.65310 Y149.08835 Z35.60000 E0.13639 F2400.00000
G1 X145.75859 Y151.98286 Z35.60000 E0.13508 F2400.00000
G1 X148.25731 Y152.02619 Z35.60000 E0.08247 F2400.00000
G1 X130.89851 Y134.66738 Z35.60000 E0.81012 F2400.00000
G1 X130.99579 Y129.05687 Z35.60000 E0.18517 F2400.00000
G1 X149.31815 Y110.73451 Z35.60000 E0.85509 F2400.00000
G1 X149.36713 Y107.90946 Z35.60000 E0.09324 F2400.00000
G1 X142.02572 Y100.56805 Z35.60000 E0.34262 F2400.00000
G1 X136.95945 Y100.47994 Z35.60000 E0.16721 F2400.00000
G1 X131.39481 Y106.04458 Z35.60000 E0.25970 F2400.00000
G1 X131.28392 Y112.43953 Z35.60000 E0.21106 F2400.00000
G1 X148.98171 Y130.13731 Z35.60000 E0.82594 F2400.00000
G1 X148.91912 Y133.74681 Z35.60000 E0.11913 F2400.00000
G1 X130.94003 Y151.72590 Z35.60000 E0.83907 F2400.00000
G1 X132.91577 Y151.76016 Z35.60000 E0.06521 F2400.00000
G1 X130.64156 Y149.48596 Z35.60000 E0.10614 F2400.00000
G1 X130.72978 Y144.39840 Z35.60000 E0.16791 F2400.00000
G1 X149.05213 Y126.07605 Z35.60000 E0.85509 F2400.00000
G1 X149.11018 Y122.72803 Z35.60000 E0.11050 F2400.00000
G1 X131.41239 Y105.03024 Z35.60000 E0.82594 F2400.00000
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
G1 X129.08496 Y99.94784 Z35.60000 E0.01771 F2400.00000
G1 X128.18014 Y152.07496 Z35.60000 E1.72045 F2400.00000
G1 X106.38203 Y151.69615 Z35.60000 E0.71945 F2400.00000
G1 X107.28686 Y99.56902 Z35.60000 E1.72045 F2400.00000
G1 X113.30741 Y99.67344 Z35.60000 E0.19871 F2400.00000
G1 X129.08496 Y99.94784 Z35.60000 E0.52074 F2400.00000
G1 X129.47099 Y99.57500 Z35.60000 E0.01771 F2400.00000
G1 X129.58800 Y99.57700 Z35.60000 E0.00377 F2400.00000
G1 X129.42397 Y102.28404 Z35.60000 E-0.76000 F2400.00000
G1 X129.42397 Y102.28404 Z35.60000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z35.90000 F20000.00000
G0 X128.66656 Y101.23507 F20000.00000
G0 Z35.60000 F20000.00000
G0 X128.66656 Y101.23507 Z35.60000 F20000.00000
G1 E0.80000 F2400.00000
G1 X107.28282 Y122.61881 Z35.60000 E0.99796 F2400.00000
G1 X107.14967 Y130.28972 Z35.60000 E0.25318 F2400.00000
G1 X128.53341 Y108.90598 Z35.60000 E0.99796 F2400.00000
G1 X128.40026 Y116.57689 Z35.60000 E0.25318 F2400.00000
G1 X107.01651 Y137.96063 Z35.60000 E0.99796 F2400.00000
G1 X106.88336 Y145.63154 Z35.60000 E0.25318 F2400.00000
G1 X128.26710 Y124.24780 Z35.60000 E0.99796 F2400.00000
G1 X128.13395 Y131.91871 Z35.60000 E0.25318 F2400.00000
G1 X108.71208 Y151.34058 Z35.60000 E0.90640 F2400.00000
G1 X116.12108 Y151.46934 Z35.60000 E0.24453 F2400.00000
G1 X128.00080 Y139.58962 Z35.60000 E0.55442 F2400.00000
G1 X127.86765 Y147.26053 Z35.60000 E0.25318 F2400.00000
G1 X123.53008 Y151.59809 Z35.60000 E0.20243 F2400.00000
G1 X109.90362 Y151.36129 Z35.60000 E0.44974 F2400.00000
G1 X106.83713 Y148.29480 Z35.60000 E0.14311 F2400.00000
G1 X106.96574 Y140.88565 Z35.60000 E0.24454 F2400.00000
G1 X117.57469 Y151.49460 Z35.60000 E0.49511 F2400.00000
G1 X125.24575 Y151.62791 Z35.60000 E0.25318 F2400.00000
G1 X107.09435 Y133.47650 Z35.60000 E0.84711 F2400.00000
G1 X107.22296 Y126.06735 Z35.60000 E0.24454 F2400.00000
G1 X127.87701 Y146.72140 Z35.60000 E0.96390 F2400.00000
G1 X128.00561 Y139.31225 Z35.60000 E0.24454 F2400.00000
G1 X107.35157 Y118.65820 Z35.60000 E0.96390 F2400.00000
G1 X107.41597 Y114.94790 Z35.60000 E0.12246 F2400.00000
G1 X122.14074 Y100.22313 Z35.60000 E0.68719 F2400.00000
G1 X114.73184 Y100.09427 Z35.60000 E0.24453 F2400.00000
G1 X107.54912 Y107.27699 Z35.60000 E0.33521 F2400.00000
G1 X107.48017 Y111.24905 Z35.60000 E0.13110 F2400.00000
G1 X128.13422 Y131.90310 Z35.60000 E0.96390 F2400.00000
G1 X128.26283 Y124.49395 Z35.60000 E0.24454 F2400.00000
G1 X107.60878 Y103.83990 Z35.60000 E0.96390 F2400.00000
G1 X111.34205 Y100.03541 Z35.60000 E0.17590 F2400.00000
G1 X128.39144 Y117.08480 Z35.60000 E0.79568 F2400.00000
G1 X128.52005 Y109.67565 Z35.60000 E0.24454 F2400.00000
G1 X119.01313 Y100.16873 Z35.60000 E0.44368 F2400.00000
G1 X126.68430 Y100.30215 Z35.60000 E0.25319 F2400.00000
G1 X128.64866 Y102.26650 Z35.60000 E0.09167 F2400.00000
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
G1 X129.20198 Y99.94986 Z35.80000 E0.01771 F2400.00000
G1 X128.29814 Y152.07696 Z35.80000 E1.72045 F2400.00000
G1 X106.50203 Y151.69815 Z35.80000 E0.71938 F2400.00000
G1 X107.40685 Y99.57106 Z35.80000 E1.72045 F2400.00000
G1 X113.33339 Y99.67444 Z35.80000 E0.19561 F2400.00000
G1 X129.20198 Y99.94986 Z35.80000 E0.52374 F2400.00000
G1 X129.58800 Y99.57700 Z35.80000 E0.01771 F2400.00000
G1 X129.58800 Y99.57700 Z35.80000 E-0.76000 F2400.00000
G1 X129.58800 Y99.57700 Z35.80000 E-0.04000 F2400.00000
G0 X129.54103 Y102.28604 Z35.80000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z36.10000 F20000.00000
G0 X128.76375 Y102.38160 F20000.00000
G0 Z35.80000 F20000.00000
G0 X128.76375 Y102.38160 Z35.80000 F20000.00000
G1 E0.80000 F2400.00000
G1 X126.68438 Y100.30222 Z35.80000 E0.09704 F2400.00000
G1 X122.14051 Y100.22336 Z35.80000 E0.14997 F2400.00000
G1 X107.53812 Y114.82575 Z35.80000 E0.68148 F2400.00000
G1 X107.46955 Y118.77619 Z35.80000 E0.13038 F2400.00000
G1 X128.12140 Y139.42804 Z35.80000 E0.96380 F2400.00000
G1 X128.12068 Y139.46974 Z35.80000 E0.00138 F2400.00000
G1 X116.12115 Y151.46927 Z35.80000 E0.56001 F2400.00000
G1 X117.57462 Y151.49453 Z35.80000 E0.04797 F2400.00000
G1 X107.08372 Y141.00363 Z35.80000 E0.48960 F2400.00000
G1 X107.13866 Y137.83848 Z35.80000 E0.10447 F2400.00000
G1 X128.51969 Y116.45745 Z35.80000 E0.99783 F2400.00000
G1 X128.50681 Y117.20017 Z35.80000 E0.02451 F2400.00000
G1 X111.34241 Y100.03577 Z35.80000 E0.80105 F2400.00000
G1 X107.72677 Y103.95789 Z35.80000 E0.17604 F2400.00000
G1 X128.37834 Y124.60946 Z35.80000 E0.96379 F2400.00000
G1 X128.38669 Y124.12822 Z35.80000 E0.01588 F2400.00000
G1 X107.00551 Y145.50939 Z35.80000 E0.99784 F2400.00000
G1 X106.95511 Y148.41278 Z35.80000 E0.09583 F2400.00000
G1 X109.90354 Y151.36121 Z35.80000 E0.13760 F2400.00000
G1 X108.71216 Y151.34050 Z35.80000 E0.03932 F2400.00000
G1 X128.25368 Y131.79898 Z35.80000 E0.91198 F2400.00000
G1 X128.24987 Y132.01875 Z35.80000 E0.00725 F2400.00000
G1 X107.59816 Y111.36704 Z35.80000 E0.96380 F2400.00000
G1 X107.67127 Y107.15484 Z35.80000 E0.13902 F2400.00000
G1 X114.73135 Y100.09476 Z35.80000 E0.32949 F2400.00000
G1 X119.01348 Y100.16909 Z35.80000 E0.14133 F2400.00000
G1 X128.63528 Y109.79089 Z35.80000 E0.44904 F2400.00000
G1 X128.65269 Y108.78669 Z35.80000 E0.03314 F2400.00000
G1 X107.27182 Y130.16757 Z35.80000 E0.99783 F2400.00000
G1 X107.21233 Y133.59448 Z35.80000 E0.11311 F2400.00000
G1 X125.24570 Y151.62785 Z35.80000 E0.84160 F2400.00000
G1 X123.53014 Y151.59803 Z35.80000 E0.05662 F2400.00000
G1 X127.98768 Y147.14050 Z35.80000 E0.20803 F2400.00000
G1 X127.99293 Y146.83733 Z35.80000 E0.01001 F2400.00000
G1 X107.34094 Y126.18534 Z35.80000 E0.96381 F2400.00000
G1 X107.40497 Y122.49666 Z35.80000 E0.12174 F2400.00000
G1 X128.78570 Y101.11593 Z35.80000 E0.99782 F2400.00000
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
G1 X130.99186 Y99.98003 Z35.80000 E0.01771 F2400.00000
G1 X149.77797 Y100.30586 Z35.80000 E0.62003 F2400.00000
G1 X148.87315 Y152.43298 Z35.80000 E1.72045 F2400.00000
G1 X130.08703 Y152.10713 Z35.80000 E0.62003 F2400.00000
G1 X130.99186 Y99.98003 Z35.80000 E1.72045 F2400.00000
G1 X130.61900 Y99.59400 Z35.80000 E0.01771 F2400.00000
G1 X147.33697 Y99.88401 Z35.80000 E-0.76000 F2400.00000
G1 X147.33697 Y99.88401 Z35.80000 E-0.04000 F2400.00000
G0 X133.32804 Y99.64099 Z35.80000 F20000.00000
G0 X150.04601 Y99.93100 Z35.80000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z36.10000 F20000.00000
G0 X149.33197 Y103.18293 F20000.00000
G0 Z35.80000 F20000.00000
G0 X149.33197 Y103.18293 Z35.80000 F20000.00000
G1 E0.80000 F2400.00000
G1 X131.01436 Y121.50054 Z35.80000 E0.85487 F2400.00000
G1 X130.91634 Y127.14747 Z35.80000 E0.18638 F2400.00000
G1 X148.60889 Y144.84001 Z35.80000 E0.82569 F2400.00000
G1 X148.53306 Y149.20839 Z35.80000 E0.14418 F2400.00000
G1 X145.75856 Y151.98289 Z35.80000 E0.12948 F2400.00000
G1 X148.25736 Y152.02624 Z35.80000 E0.08247 F2400.00000
G1 X130.78774 Y134.55662 Z35.80000 E0.81529 F2400.00000
G1 X130.88121 Y129.17145 Z35.80000 E0.17774 F2400.00000
G1 X149.19882 Y110.85384 Z35.80000 E0.85487 F2400.00000
G1 X149.25193 Y107.79426 Z35.80000 E0.10098 F2400.00000
G1 X142.02512 Y100.56745 Z35.80000 E0.33727 F2400.00000
G1 X136.95979 Y100.47960 Z35.80000 E0.16718 F2400.00000
G1 X131.28067 Y106.15872 Z35.80000 E0.26504 F2400.00000
G1 X131.17356 Y112.32917 Z35.80000 E0.20366 F2400.00000
G1 X148.86610 Y130.02171 Z35.80000 E0.82569 F2400.00000
G1 X148.79936 Y133.86657 Z35.80000 E0.12690 F2400.00000
G1 X130.94007 Y151.72587 Z35.80000 E0.83348 F2400.00000
G1 X132.91574 Y151.76014 Z35.80000 E0.06521 F2400.00000
G1 X130.53052 Y149.37491 Z35.80000 E0.11132 F2400.00000
G1 X130.61491 Y144.51327 Z35.80000 E0.16046 F2400.00000
G1 X148.93252 Y126.19566 Z35.80000 E0.85487 F2400.00000
G1 X148.99471 Y122.61256 Z35.80000 E0.11826 F2400.00000
G1 X131.30217 Y104.92002 Z35.80000 E0.82569 F2400.00000
G1 X134.35432 Y100.43441 Z35.80000 E0.17904 F2400.00000
G1 X149.12332 Y115.20341 Z35.80000 E0.68926 F2400.00000
G1 X149.06567 Y118.52475 Z35.80000 E0.10962 F2400.00000
G1 X130.74806 Y136.84236 Z35.80000 E0.85487 F2400.00000
G1 X130.65913 Y141.96577 Z35.80000 E0.16910 F2400.00000
G1 X140.58655 Y151.89319 Z35.80000 E0.46330 F2400.00000
G1 X138.34931 Y151.85438 Z35.80000 E0.07384 F2400.00000
G1 X148.66621 Y141.53748 Z35.80000 E0.48148 F2400.00000
G1 X148.73749 Y137.43086 Z35.80000 E0.13554 F2400.00000
G1 X131.04495 Y119.73832 Z35.80000 E0.82569 F2400.00000
G1 X131.14752 Y113.82963 Z35.80000 E0.19502 F2400.00000
G1 X144.36904 Y100.60810 Z35.80000 E0.61704 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 492
; --- LbL -> Helical Transition Wedge (extrude 0 -> 1) ---
G0 X150.04601 Y99.93100 Z35.90000 F20000.00000
G1 E0.80000 F1800.00000
G1 X149.12900 Y152.81700 Z35.91388 E0.99385 F2400.00000
G1 X129.29201 Y152.47301 Z35.91908 E0.38982 F2400.00000
G1 X129.08099 Y152.47000 Z35.91914 E0.00415 F2400.00000
G1 X106.23600 Y152.07300 Z35.92513 E0.47173 F2400.00000
G1 X107.15300 Y99.18700 Z35.93900 E1.21316 F2400.00000
G1 X113.36500 Y99.29500 Z35.94063 E0.14417 F2400.00000
G1 X129.99800 Y99.58400 Z35.94500 E0.39800 F2400.00000
G1 X130.20900 Y99.58700 Z35.94505 E0.00505 F2400.00000
G1 X150.04601 Y99.93100 Z35.95026 E0.49188 F2400.00000
G1 X149.65998 Y100.30386 Z35.95040 E0.01332 F2400.00000
G1 X148.75613 Y152.43098 Z35.96407 E1.41141 F2400.00000
G1 X129.29800 Y152.09355 Z35.96918 E0.54325 F2400.00000
G1 X129.08699 Y152.09055 Z35.96923 E0.00589 F2400.00000
G1 X106.62202 Y151.70015 Z35.97513 E0.64925 F2400.00000
G1 X107.52586 Y99.57304 Z35.98880 E1.62415 F2400.00000
G1 X113.35840 Y99.67444 Z35.99034 E0.18320 F2400.00000
G1 X129.99201 Y99.96345 Z35.99470 E0.53444 F2400.00000
G1 X130.20301 Y99.96645 Z35.99475 E0.00678 F2400.00000
G1 X149.65998 Y100.30386 Z35.99986 E0.64172 F2400.00000
G1 X150.04601 Y99.93100 Z36.00000 E0.01771 F2400.00000
G1 X149.92900 Y99.92900 Z36.00000 E0.00377 F2400.00000
; Layers: 493
G0 X149.92900 Y99.92900 Z36.00000 F2400.00000
G1 X149.01199 Y152.81500 Z36.02782 E0.99415 F2400.00000
G1 X106.35600 Y152.07600 Z36.05026 E0.88082 F2400.00000
G1 X107.27300 Y99.19000 Z36.07808 E1.21346 F2400.00000
G1 X113.39000 Y99.29600 Z36.08130 E0.14198 F2400.00000
G1 X149.92900 Y99.92900 Z36.10052 E0.90603 F2400.00000
G1 X149.54298 Y100.30187 Z36.10080 E0.01332 F2400.00000
G1 X148.63913 Y152.42899 Z36.12822 E1.41171 F2400.00000
G1 X106.74203 Y151.70313 Z36.15026 E1.21085 F2400.00000
G1 X107.64587 Y99.57602 Z36.17768 E1.62445 F2400.00000
G1 X113.38343 Y99.67544 Z36.18070 E0.18023 F2400.00000
G1 X149.54298 Y100.30187 Z36.19972 E1.19260 F2400.00000
G1 X149.92900 Y99.92900 Z36.20000 E0.01771 F2400.00000
G1 X149.81200 Y99.92700 Z36.20000 E0.00377 F2400.00000
; Layers: 494
G0 X149.81200 Y99.92700 Z36.20000 F2400.00000
G1 X148.89400 Y152.81300 Z36.22789 E1.74550 F2400.00000
G1 X106.47600 Y152.07800 Z36.25026 E1.40000 F2400.00000
G1 X107.39300 Y99.19200 Z36.27815 E1.74550 F2400.00000
G1 X113.41500 Y99.29600 Z36.28133 E0.19876 F2400.00000
G1 X149.81200 Y99.92700 Z36.30052 E1.20128 F2400.00000
G1 X149.42597 Y100.29987 Z36.30080 E0.01771 F2400.00000
G1 X148.52114 Y152.42699 Z36.32829 E1.72045 F2400.00000
G1 X106.86202 Y151.70513 Z36.35026 E1.37496 F2400.00000
G1 X107.76586 Y99.57800 Z36.37775 E1.72045 F2400.00000
G1 X113.40844 Y99.67544 Z36.38072 E0.18623 F2400.00000
G1 X149.42597 Y100.29987 Z36.39972 E1.18876 F2400.00000
G1 X149.81200 Y99.92700 Z36.40000 E0.01771 F2400.00000
G1 X149.69400 Y99.92500 Z36.40000 E0.00380 F2400.00000
; Layers: 495
G0 X149.69400 Y99.92500 Z36.40000 F2400.00000
G1 X148.77699 Y152.81100 Z36.42796 E1.74550 F2400.00000
G1 X106.59600 Y152.08000 Z36.45026 E1.39218 F2400.00000
G1 X107.51300 Y99.19400 Z36.47822 E1.74550 F2400.00000
G1 X113.44000 Y99.29700 Z36.48135 E0.19562 F2400.00000
G1 X149.69400 Y99.92500 Z36.50052 E1.19656 F2400.00000
G1 X149.30798 Y100.29787 Z36.50080 E0.01771 F2400.00000
G1 X148.40413 Y152.42499 Z36.52836 E1.72045 F2400.00000
G1 X106.98202 Y151.70713 Z36.55026 E1.36713 F2400.00000
G1 X107.88586 Y99.58004 Z36.57782 E1.72045 F2400.00000
G1 X113.43342 Y99.67644 Z36.58075 E0.18310 F2400.00000
G1 X149.30798 Y100.29787 Z36.59971 E1.18404 F2400.00000
G1 X149.69400 Y99.92500 Z36.60000 E0.01771 F2400.00000
G1 X149.57700 Y99.92300 Z36.60000 E0.00377 F2400.00000
; Layers: 496
G0 X149.57700 Y99.92300 Z36.60000 F2400.00000
G1 X148.66000 Y152.80901 Z36.62803 E1.74550 F2400.00000
G1 X106.71500 Y152.08200 Z36.65026 E1.38439 F2400.00000
G1 X107.63300 Y99.19600 Z36.67829 E1.74550 F2400.00000
G1 X113.46500 Y99.29700 Z36.68138 E0.19248 F2400.00000
G1 X149.57700 Y99.92300 Z36.70052 E1.19188 F2400.00000
G1 X149.19097 Y100.29586 Z36.70080 E0.01771 F2400.00000
G1 X148.28714 Y152.42299 Z36.72843 E1.72045 F2400.00000
G1 X107.10103 Y151.70913 Z36.75026 E1.35935 F2400.00000
G1 X108.00586 Y99.58201 Z36.77789 E1.72045 F2400.00000
G1 X113.45842 Y99.67644 Z36.78078 E0.17996 F2400.00000
G1 X149.19097 Y100.29586 Z36.79971 E1.17935 F2400.00000
G1 X149.57700 Y99.92300 Z36.80000 E0.01771 F2400.00000
G1 X149.46001 Y99.92100 Z36.80000 E0.00377 F2400.00000
; Layers: 497
G0 X149.46001 Y99.92100 Z36.80000 F2400.00000
G1 X148.54201 Y152.80701 Z36.82810 E1.74550 F2400.00000
G1 X106.83500 Y152.08400 Z36.85026 E1.37654 F2400.00000
G1 X107.75200 Y99.19800 Z36.87836 E1.74550 F2400.00000
G1 X113.49100 Y99.29700 Z36.88141 E0.18942 F2400.00000
G1 X149.46001 Y99.92100 Z36.90052 E1.18716 F2400.00000
G1 X149.07398 Y100.29386 Z36.90081 E0.01771 F2400.00000
G1 X148.16915 Y152.42099 Z36.92850 E1.72045 F2400.00000
G1 X107.22102 Y151.71113 Z36.95026 E1.35149 F2400.00000
G1 X108.12486 Y99.58399 Z36.97796 E1.72045 F2400.00000
G1 X113.48443 Y99.67644 Z36.98080 E0.17689 F2400.00000
G1 X149.07398 Y100.29386 Z36.99971 E1.17463 F2400.00000
G1 X149.46001 Y99.92100 Z37.00000 E0.01771 F2400.00000
G1 X149.34200 Y99.91900 Z37.00000 E0.00380 F2400.00000
; Layers: 498
G0 X149.34200 Y99.91900 Z37.00000 F2400.00000
G1 X148.42500 Y152.80499 Z37.02817 E1.74550 F2400.00000
G1 X106.95500 Y152.08600 Z37.05026 E1.36872 F2400.00000
G1 X107.87200 Y99.20000 Z37.07843 E1.74550 F2400.00000
G1 X113.51600 Y99.29800 Z37.08144 E0.18628 F2400.00000
G1 X149.34200 Y99.91900 Z37.10052 E1.18244 F2400.00000
G1 X148.95597 Y100.29186 Z37.10081 E0.01771 F2400.00000
G1 X148.05214 Y152.41897 Z37.12858 E1.72045 F2400.00000
G1 X107.34102 Y151.71313 Z37.15026 E1.34367 F2400.00000
G1 X108.24487 Y99.58603 Z37.17803 E1.72045 F2400.00000
G1 X113.50942 Y99.67744 Z37.18083 E0.17376 F2400.00000
G1 X148.95597 Y100.29186 Z37.19971 E1.16991 F2400.00000
G1 X149.34200 Y99.91900 Z37.20000 E0.01771 F2400.00000
G1 X149.22501 Y99.91700 Z37.20000 E0.00377 F2400.00000
; Layers: 499
G0 X149.22501 Y99.91700 Z37.20000 F2400.00000
G1 X148.30800 Y152.80299 Z37.22824 E1.74550 F2400.00000
G1 X107.07500 Y152.08800 Z37.25026 E1.36089 F2400.00000
G1 X107.99200 Y99.20200 Z37.27851 E1.74550 F2400.00000
G1 X113.54100 Y99.29800 Z37.28147 E0.18314 F2400.00000
G1 X149.22501 Y99.91700 Z37.30053 E1.17775 F2400.00000
G1 X148.83898 Y100.28986 Z37.30081 E0.01771 F2400.00000
G1 X147.93513 Y152.41697 Z37.32865 E1.72045 F2400.00000
G1 X107.46102 Y151.71513 Z37.35026 E1.33585 F2400.00000
G1 X108.36486 Y99.58801 Z37.37810 E1.72045 F2400.00000
G1 X113.53443 Y99.67744 Z37.38086 E0.17062 F2400.00000
G1 X148.83898 Y100.28986 Z37.39971 E1.16523 F2400.00000
G1 X149.22501 Y99.91700 Z37.40000 E0.01771 F2400.00000
G1 X149.10800 Y99.91500 Z37.40000 E0.00377 F2400.00000
; Layers: 500
G0 X149.10800 Y99.91500 Z37.40000 F2400.00000
G1 X148.19000 Y152.80099 Z37.42831 E1.74550 F2400.00000
G1 X107.19500 Y152.09000 Z37.45026 E1.35304 F2400.00000
G1 X108.11200 Y99.20400 Z37.47858 E1.74550 F2400.00000
G1 X113.56600 Y99.29900 Z37.48150 E0.18001 F2400.00000
G1 X149.10800 Y99.91500 Z37.50052 E1.17306 F2400.00000
G1 X148.72197 Y100.28787 Z37.50081 E0.01771 F2400.00000
G1 X147.81715 Y152.41497 Z37.52872 E1.72045 F2400.00000
G1 X107.58102 Y151.71713 Z37.55026 E1.32799 F2400.00000
G1 X108.48486 Y99.59005 Z37.57817 E1.72045 F2400.00000
G1 X113.55941 Y99.67845 Z37.58089 E0.16749 F2400.00000
G1 X148.72197 Y100.28787 Z37.59971 E1.16054 F2400.00000
G1 X149.10800 Y99.91500 Z37.60000 E0.01771 F2400.00000
G1 X148.99001 Y99.91300 Z37.60000 E0.00380 F2400.00000
; Layers: 501
G0 X148.99001 Y99.91300 Z37.60000 F2400.00000
G1 X148.07300 Y152.79900 Z37.62839 E1.74550 F2400.00000
G1 X107.31400 Y152.09200 Z37.65026 E1.34525 F2400.00000
G1 X108.23200 Y99.20600 Z37.67865 E1.74550 F2400.00000
G1 X113.59100 Y99.29900 Z37.68153 E0.17687 F2400.00000
G1 X148.99001 Y99.91300 Z37.70053 E1.16834 F2400.00000
G1 X148.60398 Y100.28586 Z37.70081 E0.01771 F2400.00000
G1 X147.70013 Y152.41297 Z37.72879 E1.72045 F2400.00000
G1 X107.70003 Y151.71913 Z37.75026 E1.32020 F2400.00000
G1 X108.60486 Y99.59203 Z37.77824 E1.72045 F2400.00000
G1 X113.58442 Y99.67845 Z37.78091 E0.16435 F2400.00000
G1 X148.60398 Y100.28586 Z37.79971 E1.15582 F2400.00000
G1 X148.99001 Y99.91300 Z37.80000 E0.01771 F2400.00000
G1 X148.87300 Y99.91100 Z37.80000 E0.00377 F2400.00000
; Layers: 502
G0 X148.87300 Y99.91100 Z37.80000 F2400.00000
G1 X147.95599 Y152.79700 Z37.82846 E1.74550 F2400.00000
G1 X107.43400 Y152.09399 Z37.85026 E1.33743 F2400.00000
G1 X108.35200 Y99.20800 Z37.87872 E1.74550 F2400.00000
G1 X113.61600 Y99.30000 Z37.88156 E0.17374 F2400.00000
G1 X148.87300 Y99.91100 Z37.90053 E1.16366 F2400.00000
G1 X148.48698 Y100.28387 Z37.90082 E0.01771 F2400.00000
G1 X147.58313 Y152.41097 Z37.92887 E1.72045 F2400.00000
G1 X107.82003 Y151.72113 Z37.95026 E1.31238 F2400.00000
G1 X108.72485 Y99.59407 Z37.97831 E1.72045 F2400.00000
G1 X113.60939 Y99.67945 Z37.98094 E0.16121 F2400.00000
G1 X148.48698 Y100.28387 Z37.99971 E1.15113 F2400.00000
G1 X148.87300 Y99.91100 Z38.00000 E0.01771 F2400.00000
G1 X148.75600 Y99.90900 Z38.00000 E0.00377 F2400.00000
; Layers: 503
G0 X148.75600 Y99.90900 Z38.00000 F2400.00000
G1 X147.83800 Y152.79500 Z38.02853 E1.74550 F2400.00000
G1 X107.55400 Y152.09599 Z38.05027 E1.32957 F2400.00000
G1 X108.47100 Y99.21000 Z38.07880 E1.74550 F2400.00000
G1 X113.64200 Y99.30000 Z38.08159 E0.17067 F2400.00000
G1 X148.75600 Y99.90900 Z38.10053 E1.15894 F2400.00000
G1 X148.36997 Y100.28186 Z38.10082 E0.01771 F2400.00000
G1 X147.46514 Y152.40897 Z38.12894 E1.72045 F2400.00000
G1 X107.94002 Y151.72313 Z38.15027 E1.30453 F2400.00000
G1 X108.84386 Y99.59605 Z38.17839 E1.72045 F2400.00000
G1 X113.63541 Y99.67945 Z38.18097 E0.15814 F2400.00000
G1 X148.36997 Y100.28186 Z38.19971 E1.14641 F2400.00000
G1 X148.75600 Y99.90900 Z38.20000 E0.01771 F2400.00000
G1 X148.63800 Y99.90700 Z38.20000 E0.00380 F2400.00000
; Layers: 504
G0 X148.63800 Y99.90700 Z38.20000 F2400.00000
G1 X147.72099 Y152.79300 Z38.22861 E1.74550 F2400.00000
G1 X107.67400 Y152.09801 Z38.25027 E1.32175 F2400.00000
G1 X108.59100 Y99.21200 Z38.27887 E1.74550 F2400.00000
G1 X113.66700 Y99.30000 Z38.28162 E0.16753 F2400.00000
G1 X148.63800 Y99.90700 Z38.30053 E1.15422 F2400.00000
G1 X148.25198 Y100.27985 Z38.30082 E0.01771 F2400.00000
G1 X147.34813 Y152.40697 Z38.32902 E1.72045 F2400.00000
G1 X108.06003 Y151.72515 Z38.35027 E1.29670 F2400.00000
G1 X108.96387 Y99.59802 Z38.37846 E1.72045 F2400.00000
G1 X113.66042 Y99.67945 Z38.38100 E0.15501 F2400.00000
G1 X148.25198 Y100.27985 Z38.39971 E1.14169 F2400.00000
G1 X148.63800 Y99.90700 Z38.40000 E0.01771 F2400.00000
G1 X148.52100 Y99.90500 Z38.40000 E0.00377 F2400.00000
; Layers: 505
G0 X148.52100 Y99.90500 Z38.40000 F2400.00000
G1 X147.60400 Y152.79100 Z38.42868 E1.74550 F2400.00000
G1 X107.79400 Y152.10001 Z38.45026 E1.31393 F2400.00000
G1 X108.71100 Y99.21400 Z38.47894 E1.74550 F2400.00000
G1 X113.69200 Y99.30100 Z38.48164 E0.16440 F2400.00000
G1 X148.52100 Y99.90500 Z38.50053 E1.14953 F2400.00000
G1 X148.13497 Y100.27786 Z38.50082 E0.01771 F2400.00000
G1 X147.23114 Y152.40497 Z38.52909 E1.72045 F2400.00000
G1 X108.18002 Y151.72715 Z38.55026 E1.28888 F2400.00000
G1 X109.08386 Y99.60007 Z38.57853 E1.72045 F2400.00000
G1 X113.68540 Y99.68045 Z38.58103 E0.15187 F2400.00000
G1 X148.13497 Y100.27786 Z38.59971 E1.13701 F2400.00000
G1 X148.52100 Y99.90500 Z38.60000 E0.01771 F2400.00000
G1 X148.40401 Y99.90300 Z38.60000 E0.00377 F2400.00000
; Layers: 506
G0 X148.40401 Y99.90300 Z38.60000 F2400.00000
G1 X147.48599 Y152.78900 Z38.62875 E1.74550 F2400.00000
G1 X107.91400 Y152.10300 Z38.65027 E1.30607 F2400.00000
G1 X108.83100 Y99.21700 Z38.67902 E1.74550 F2400.00000
G1 X113.71700 Y99.30100 Z38.68167 E0.16126 F2400.00000
G1 X148.40401 Y99.90300 Z38.70053 E1.14484 F2400.00000
G1 X148.01798 Y100.27586 Z38.70082 E0.01771 F2400.00000
G1 X147.11314 Y152.40298 Z38.72916 E1.72045 F2400.00000
G1 X108.30002 Y151.73013 Z38.75027 E1.28103 F2400.00000
G1 X109.20387 Y99.60297 Z38.77861 E1.72046 F2400.00000
G1 X113.71045 Y99.68045 Z38.78106 E0.14874 F2400.00000
G1 X148.01798 Y100.27586 Z38.79971 E1.13232 F2400.00000
G1 X148.40401 Y99.90300 Z38.80000 E0.01771 F2400.00000
G1 X148.28600 Y99.90100 Z38.80000 E0.00380 F2400.00000
; Layers: 507
G0 X148.28600 Y99.90100 Z38.80000 F2400.00000
G1 X147.36900 Y152.78700 Z38.82883 E1.74550 F2400.00000
G1 X108.03300 Y152.10500 Z38.85027 E1.29828 F2400.00000
G1 X108.95100 Y99.21900 Z38.87909 E1.74550 F2400.00000
G1 X113.74200 Y99.30200 Z38.88171 E0.15813 F2400.00000
G1 X148.28600 Y99.90100 Z38.90053 E1.14012 F2400.00000
G1 X147.89997 Y100.27386 Z38.90083 E0.01771 F2400.00000
G1 X146.99614 Y152.40098 Z38.92924 E1.72045 F2400.00000
G1 X108.41903 Y151.73213 Z38.95027 E1.27324 F2400.00000
G1 X109.32385 Y99.60502 Z38.97868 E1.72045 F2400.00000
G1 X113.73542 Y99.68144 Z38.98109 E0.14560 F2400.00000
G1 X147.89997 Y100.27386 Z38.99971 E1.12760 F2400.00000
G1 X148.28600 Y99.90100 Z39.00000 E0.01771 F2400.00000
G1 X148.16901 Y99.89900 Z39.00000 E0.00377 F2400.00000
; Layers: 508
G0 X148.16901 Y99.89900 Z39.00000 F2400.00000
G1 X147.25200 Y152.78500 Z39.02890 E1.74550 F2400.00000
G1 X108.15300 Y152.10699 Z39.05027 E1.29046 F2400.00000
G1 X109.07000 Y99.22100 Z39.07917 E1.74550 F2400.00000
G1 X113.76700 Y99.30200 Z39.08174 E0.15502 F2400.00000
G1 X148.16901 Y99.89900 Z39.10054 E1.13544 F2400.00000
G1 X147.78298 Y100.27186 Z39.10083 E0.01771 F2400.00000
G1 X146.87914 Y152.39898 Z39.12932 E1.72045 F2400.00000
G1 X108.53902 Y151.73413 Z39.15027 E1.26541 F2400.00000
G1 X109.44286 Y99.60699 Z39.17876 E1.72045 F2400.00000
G1 X113.76043 Y99.68145 Z39.18111 E0.14250 F2400.00000
G1 X147.78298 Y100.27186 Z39.19971 E1.12291 F2400.00000
G1 X148.16901 Y99.89900 Z39.20000 E0.01771 F2400.00000
G1 X148.05200 Y99.89700 Z39.20000 E0.00377 F2400.00000
; Layers: 509
G0 X148.05200 Y99.89700 Z39.20000 F2400.00000
G1 X147.13400 Y152.78300 Z39.22898 E1.74550 F2400.00000
G1 X108.27300 Y152.10899 Z39.25027 E1.28261 F2400.00000
G1 X109.19000 Y99.22300 Z39.27925 E1.74550 F2400.00000
G1 X113.79300 Y99.30300 Z39.28177 E0.15192 F2400.00000
G1 X148.05200 Y99.89700 Z39.30054 E1.13072 F2400.00000
G1 X147.66597 Y100.26987 Z39.30083 E0.01771 F2400.00000
G1 X146.76115 Y152.39698 Z39.32939 E1.72045 F2400.00000
G1 X108.65902 Y151.73613 Z39.35027 E1.25756 F2400.00000
G1 X109.56287 Y99.60904 Z39.37883 E1.72045 F2400.00000
G1 X113.78641 Y99.68244 Z39.38114 E0.13940 F2400.00000
G1 X147.66597 Y100.26987 Z39.39971 E1.11819 F2400.00000
G1 X148.05200 Y99.89700 Z39.40000 E0.01771 F2400.00000
G1 X147.93401 Y99.89500 Z39.40000 E0.00380 F2400.00000
; Layers: 510
G0 X147.93401 Y99.89500 Z39.40000 F2400.00000
G1 X147.01700 Y152.78101 Z39.42905 E1.74550 F2400.00000
G1 X108.39300 Y152.11099 Z39.45027 E1.27478 F2400.00000
G1 X109.31000 Y99.22500 Z39.47932 E1.74550 F2400.00000
G1 X113.81800 Y99.30300 Z39.48180 E0.14879 F2400.00000
G1 X147.93401 Y99.89500 Z39.50054 E1.12600 F2400.00000
G1 X147.54798 Y100.26786 Z39.50083 E0.01771 F2400.00000
G1 X146.64413 Y152.39498 Z39.52947 E1.72045 F2400.00000
G1 X108.77902 Y151.73813 Z39.55027 E1.24974 F2400.00000
G1 X109.68286 Y99.61101 Z39.57890 E1.72045 F2400.00000
G1 X113.81143 Y99.68244 Z39.58117 E0.13626 F2400.00000
G1 X147.54798 Y100.26786 Z39.59970 E1.11347 F2400.00000
G1 X147.93401 Y99.89500 Z39.60000 E0.01771 F2400.00000
G1 X147.81700 Y99.89300 Z39.60000 E0.00377 F2400.00000
; Layers: 511
G0 X147.81700 Y99.89300 Z39.60000 F2400.00000
G1 X146.89999 Y152.77901 Z39.62913 E1.74550 F2400.00000
G1 X108.51300 Y152.11301 Z39.65027 E1.26696 F2400.00000
G1 X109.43000 Y99.22700 Z39.67940 E1.74550 F2400.00000
G1 X113.84300 Y99.30400 Z39.68183 E0.14565 F2400.00000
G1 X147.81700 Y99.89300 Z39.70054 E1.12131 F2400.00000
G1 X147.43098 Y100.26586 Z39.70084 E0.01771 F2400.00000
G1 X146.52713 Y152.39298 Z39.72955 E1.72045 F2400.00000
G1 X108.89902 Y151.74015 Z39.75027 E1.24191 F2400.00000
G1 X109.80286 Y99.61306 Z39.77898 E1.72045 F2400.00000
G1 X113.83640 Y99.68344 Z39.78120 E0.13313 F2400.00000
G1 X147.43098 Y100.26586 Z39.79970 E1.10879 F2400.00000
G1 X147.81700 Y99.89300 Z39.80000 E0.01771 F2400.00000
G1 X147.70000 Y99.89100 Z39.80000 E0.00377 F2400.00000
; Layers: 512
G0 X147.70000 Y99.89100 Z39.80000 F2400.00000
G1 X146.78200 Y152.77699 Z39.82920 E1.74550 F2400.00000
G1 X108.63200 Y152.11501 Z39.85027 E1.25914 F2400.00000
G1 X109.55000 Y99.22900 Z39.87948 E1.74550 F2400.00000
G1 X113.86800 Y99.30400 Z39.88186 E0.14252 F2400.00000
G1 X147.70000 Y99.89100 Z39.90054 E1.11662 F2400.00000
G1 X147.31397 Y100.26386 Z39.90084 E0.01771 F2400.00000
G1 X146.40914 Y152.39097 Z39.92962 E1.72045 F2400.00000
G1 X109.01803 Y151.74215 Z39.95027 E1.23409 F2400.00000
G1 X109.92286 Y99.61503 Z39.97906 E1.72045 F2400.00000
G1 X113.86141 Y99.68344 Z39.98123 E0.12999 F2400.00000
G1 X147.31397 Y100.26386 Z39.99970 E1.10410 F2400.00000
G1 X147.70000 Y99.89100 Z40.00000 E0.01771 F2400.00000
G1 X147.58200 Y99.88900 Z40.00000 E0.00380 F2400.00000
; Layers: 513
G0 X147.58200 Y99.88900 Z40.00000 F2400.00000
G1 X146.66499 Y152.77499 Z40.02928 E1.74550 F2400.00000
G1 X108.75200 Y152.11700 Z40.05027 E1.25132 F2400.00000
G1 X109.67000 Y99.23100 Z40.07955 E1.74550 F2400.00000
G1 X113.89300 Y99.30400 Z40.08189 E0.13938 F2400.00000
G1 X147.58200 Y99.88900 Z40.10054 E1.11190 F2400.00000
G1 X147.19598 Y100.26185 Z40.10084 E0.01771 F2400.00000
G1 X146.29213 Y152.38897 Z40.12970 E1.72045 F2400.00000
G1 X109.13803 Y151.74415 Z40.15027 E1.22627 F2400.00000
G1 X110.04286 Y99.61700 Z40.17913 E1.72046 F2400.00000
G1 X113.88642 Y99.68344 Z40.18126 E0.12686 F2400.00000
G1 X147.19598 Y100.26185 Z40.19970 E1.09938 F2400.00000
G1 X147.58200 Y99.88900 Z40.20000 E0.01771 F2400.00000
G1 X147.46500 Y99.88700 Z40.20000 E0.00377 F2400.00000
; Layers: 514
G0 X147.46500 Y99.88700 Z40.20000 F2400.00000
G1 X146.54800 Y152.77299 Z40.22936 E1.74550 F2400.00000
G1 X108.87200 Y152.11900 Z40.25027 E1.24350 F2400.00000
G1 X109.78900 Y99.23300 Z40.27963 E1.74550 F2400.00000
G1 X113.91800 Y99.30500 Z40.28192 E0.13628 F2400.00000
G1 X147.46500 Y99.88700 Z40.30055 E1.10722 F2400.00000
G1 X147.07897 Y100.25986 Z40.30084 E0.01771 F2400.00000
G1 X146.17514 Y152.38697 Z40.32978 E1.72045 F2400.00000
G1 X109.25802 Y151.74615 Z40.35027 E1.21845 F2400.00000
G1 X110.16186 Y99.61906 Z40.37921 E1.72045 F2400.00000
G1 X113.91140 Y99.68444 Z40.38129 E0.12375 F2400.00000
G1 X147.07897 Y100.25986 Z40.39970 E1.09469 F2400.00000
G1 X147.46500 Y99.88700 Z40.40000 E0.01771 F2400.00000
G1 X147.34801 Y99.88500 Z40.40000 E0.00377 F2400.00000
; Layers: 515
G0 X147.34801 Y99.88500 Z40.40000 F2400.00000
G1 X146.42999 Y152.77100 Z40.42943 E1.74550 F2400.00000
G1 X108.99200 Y152.12100 Z40.45027 E1.23564 F2400.00000
G1 X109.90900 Y99.23500 Z40.47971 E1.74550 F2400.00000
G1 X113.94400 Y99.30500 Z40.48195 E0.13318 F2400.00000
G1 X147.34801 Y99.88500 Z40.50054 E1.10250 F2400.00000
G1 X146.96198 Y100.25786 Z40.50084 E0.01771 F2400.00000
G1 X146.05714 Y152.38497 Z40.52986 E1.72045 F2400.00000
G1 X109.37802 Y151.74815 Z40.55027 E1.21059 F2400.00000
G1 X110.28186 Y99.62103 Z40.57928 E1.72045 F2400.00000
G1 X113.93741 Y99.68444 Z40.58132 E0.12065 F2400.00000
G1 X146.96198 Y100.25786 Z40.59970 E1.08998 F2400.00000
G1 X147.34801 Y99.88500 Z40.60000 E0.01771 F2400.00000
G1 X147.23000 Y99.88300 Z40.60000 E0.00380 F2400.00000
; Layers: 516
G0 X147.23000 Y99.88300 Z40.60000 F2400.00000
G1 X146.31300 Y152.76900 Z40.62951 E1.74550 F2400.00000
G1 X109.11200 Y152.12300 Z40.65027 E1.22782 F2400.00000
G1 X110.02900 Y99.23700 Z40.67979 E1.74550 F2400.00000
G1 X113.96900 Y99.30600 Z40.68199 E0.13004 F2400.00000
G1 X147.23000 Y99.88300 Z40.70055 E1.09778 F2400.00000
G1 X146.84397 Y100.25586 Z40.70085 E0.01771 F2400.00000
G1 X145.94014 Y152.38297 Z40.72994 E1.72045 F2400.00000
G1 X109.49802 Y151.75015 Z40.75027 E1.20277 F2400.00000
G1 X110.40186 Y99.62309 Z40.77936 E1.72045 F2400.00000
G1 X113.96239 Y99.68544 Z40.78135 E0.11752 F2400.00000
G1 X146.84397 Y100.25586 Z40.79970 E1.08526 F2400.00000
G1 X147.23000 Y99.88300 Z40.80000 E0.01771 F2400.00000
G1 X147.11301 Y99.88100 Z40.80000 E0.00377 F2400.00000
; Layers: 517
G0 X147.11301 Y99.88100 Z40.80000 F2400.00000
G1 X146.19600 Y152.76700 Z40.82959 E1.74550 F2400.00000
G1 X109.23200 Y152.12500 Z40.85027 E1.22000 F2400.00000
G1 X110.14900 Y99.23900 Z40.87987 E1.74550 F2400.00000
G1 X113.99400 Y99.30600 Z40.88202 E0.12690 F2400.00000
G1 X147.11301 Y99.88100 Z40.90055 E1.09309 F2400.00000
G1 X146.72698 Y100.25385 Z40.90085 E0.01771 F2400.00000
G1 X145.82314 Y152.38097 Z40.93002 E1.72045 F2400.00000
G1 X109.61802 Y151.75215 Z40.95027 E1.19495 F2400.00000
G1 X110.52187 Y99.62505 Z40.97944 E1.72045 F2400.00000
G1 X113.98740 Y99.68544 Z40.98138 E0.11438 F2400.00000
G1 X146.72698 Y100.25385 Z40.99970 E1.08057 F2400.00000
G1 X147.11301 Y99.88100 Z41.00000 E0.01771 F2400.00000
G1 X146.99600 Y99.87900 Z41.00000 E0.00377 F2400.00000
; Layers: 518
G0 X146.99600 Y99.87900 Z41.00000 F2400.00000
G1 X146.07800 Y152.76500 Z41.02967 E1.74550 F2400.00000
G1 X109.35100 Y152.12700 Z41.05028 E1.21217 F2400.00000
G1 X110.26900 Y99.24200 Z41.07995 E1.74547 F2400.00000
G1 X114.01900 Y99.30700 Z41.08205 E0.12377 F2400.00000
G1 X146.99600 Y99.87900 Z41.10055 E1.08841 F2400.00000
G1 X146.60997 Y100.25186 Z41.10085 E0.01771 F2400.00000
G1 X145.70515 Y152.37897 Z41.13010 E1.72045 F2400.00000
G1 X109.73703 Y151.75415 Z41.15028 E1.18713 F2400.00000
G1 X110.64185 Y99.62802 Z41.17952 E1.72042 F2400.00000
G1 X114.01242 Y99.68644 Z41.18141 E0.11125 F2400.00000
G1 X146.60997 Y100.25186 Z41.19970 E1.07588 F2400.00000
G1 X146.99600 Y99.87900 Z41.20000 E0.01771 F2400.00000
G1 X146.87801 Y99.87600 Z41.20000 E0.00380 F2400.00000
; Layers: 519
G0 X146.87801 Y99.87600 Z41.20000 F2400.00000
G1 X145.96100 Y152.76199 Z41.22975 E1.74550 F2400.00000
G1 X109.47100 Y152.13000 Z41.25028 E1.20435 F2400.00000
G1 X110.38800 Y99.24400 Z41.28003 E1.74550 F2400.00000
G1 X114.04400 Y99.30700 Z41.28208 E0.12067 F2400.00000
G1 X146.87801 Y99.87600 Z41.30055 E1.08369 F2400.00000
G1 X146.49198 Y100.24887 Z41.30086 E0.01771 F2400.00000
G1 X145.58813 Y152.37598 Z41.33018 E1.72045 F2400.00000
G1 X109.85702 Y151.75713 Z41.35028 E1.17930 F2400.00000
G1 X110.76086 Y99.62998 Z41.37960 E1.72045 F2400.00000
G1 X114.03744 Y99.68644 Z41.38144 E0.10814 F2400.00000
G1 X146.49198 Y100.24887 Z41.39970 E1.07116 F2400.00000
G1 X146.87801 Y99.87600 Z41.40000 E0.01771 F2400.00000
G1 X146.76100 Y99.87400 Z41.40000 E0.00377 F2400.00000
; Layers: 520
G0 X146.76100 Y99.87400 Z41.40000 F2400.00000
G1 X145.84399 Y152.75999 Z41.42983 E1.74550 F2400.00000
G1 X109.59100 Y152.13200 Z41.45028 E1.19653 F2400.00000
G1 X110.50800 Y99.24600 Z41.48010 E1.74550 F2400.00000
G1 X114.06900 Y99.30700 Z41.48211 E0.11753 F2400.00000
G1 X146.76100 Y99.87400 Z41.50055 E1.07900 F2400.00000
G1 X146.37498 Y100.24686 Z41.50085 E0.01771 F2400.00000
G1 X145.47113 Y152.37398 Z41.53026 E1.72045 F2400.00000
G1 X109.97703 Y151.75913 Z41.55028 E1.17148 F2400.00000
G1 X110.88087 Y99.63194 Z41.57968 E1.72046 F2400.00000
G1 X114.06246 Y99.68644 Z41.58147 E0.10501 F2400.00000
G1 X146.37498 Y100.24686 Z41.59970 E1.06647 F2400.00000
G1 X146.76100 Y99.87400 Z41.60000 E0.01771 F2400.00000
G1 X146.64400 Y99.87200 Z41.60000 E0.00377 F2400.00000
; Layers: 521
G0 X146.64400 Y99.87200 Z41.60000 F2400.00000
G1 X145.72600 Y152.75800 Z41.62991 E1.74550 F2400.00000
G1 X109.71100 Y152.13400 Z41.65028 E1.18867 F2400.00000
G1 X110.62800 Y99.24800 Z41.68019 E1.74550 F2400.00000
G1 X114.09500 Y99.30800 Z41.68215 E0.11443 F2400.00000
G1 X146.64400 Y99.87200 Z41.70055 E1.07428 F2400.00000
G1 X146.25797 Y100.24487 Z41.70086 E0.01771 F2400.00000
G1 X145.35314 Y152.37198 Z41.73034 E1.72045 F2400.00000
G1 X110.09702 Y151.76113 Z41.75028 E1.16363 F2400.00000
G1 X111.00086 Y99.63401 Z41.77976 E1.72045 F2400.00000
G1 X114.08843 Y99.68744 Z41.78150 E0.10191 F2400.00000
G1 X146.25797 Y100.24487 Z41.79970 E1.06175 F2400.00000
G1 X146.64400 Y99.87200 Z41.80000 E0.01771 F2400.00000
G1 X146.52600 Y99.87000 Z41.80000 E0.00380 F2400.00000
; Layers: 522
G0 X146.52600 Y99.87000 Z41.80000 F2400.00000
G1 X145.60899 Y152.75600 Z41.82999 E1.74550 F2400.00000
G1 X109.83100 Y152.13600 Z41.85028 E1.18085 F2400.00000
G1 X110.74800 Y99.25000 Z41.88027 E1.74550 F2400.00000
G1 X114.12000 Y99.30800 Z41.88218 E0.11129 F2400.00000
G1 X146.52600 Y99.87000 Z41.90056 E1.06956 F2400.00000
G1 X146.13998 Y100.24287 Z41.90086 E0.01771 F2400.00000
G1 X145.23613 Y152.36998 Z41.93042 E1.72045 F2400.00000
G1 X110.21702 Y151.76313 Z41.95028 E1.15580 F2400.00000
G1 X111.12087 Y99.63597 Z41.97984 E1.72046 F2400.00000
G1 X114.11345 Y99.68744 Z41.98153 E0.09877 F2400.00000
G1 X146.13998 Y100.24287 Z41.99970 E1.05703 F2400.00000
G1 X146.52600 Y99.87000 Z42.00000 E0.01771 F2400.00000
G1 X146.40900 Y99.86800 Z42.00000 E0.00377 F2400.00000
; Layers: 523
G0 X146.40900 Y99.86800 Z42.00000 F2400.00000
G1 X145.49200 Y152.75400 Z42.03007 E1.74550 F2400.00000
G1 X109.95000 Y152.13800 Z42.05028 E1.17306 F2400.00000
G1 X110.86800 Y99.25200 Z42.08035 E1.74550 F2400.00000
G1 X114.14500 Y99.30900 Z42.08221 E0.10816 F2400.00000
G1 X146.40900 Y99.86800 Z42.10056 E1.06487 F2400.00000
G1 X146.02297 Y100.24087 Z42.10086 E0.01771 F2400.00000
G1 X145.11914 Y152.36798 Z42.13050 E1.72045 F2400.00000
G1 X110.33603 Y151.76513 Z42.15028 E1.14802 F2400.00000
G1 X111.24085 Y99.63804 Z42.17992 E1.72045 F2400.00000
G1 X114.13841 Y99.68844 Z42.18157 E0.09563 F2400.00000
G1 X146.02297 Y100.24087 Z42.19970 E1.05235 F2400.00000
G1 X146.40900 Y99.86800 Z42.20000 E0.01771 F2400.00000
G1 X146.29201 Y99.86600 Z42.20000 E0.00377 F2400.00000
; Layers: 524
G0 X146.29201 Y99.86600 Z42.20000 F2400.00000
G1 X145.37399 Y152.75200 Z42.23015 E1.74550 F2400.00000
G1 X110.07000 Y152.14000 Z42.25028 E1.16521 F2400.00000
G1 X110.98800 Y99.25400 Z42.28043 E1.74550 F2400.00000
G1 X114.17000 Y99.30900 Z42.28225 E0.10502 F2400.00000
G1 X146.29201 Y99.86600 Z42.30056 E1.06019 F2400.00000
G1 X145.90598 Y100.23886 Z42.30087 E0.01771 F2400.00000
G1 X145.00114 Y152.36598 Z42.33059 E1.72045 F2400.00000
G1 X110.45603 Y151.76713 Z42.35028 E1.14016 F2400.00000
G1 X111.36086 Y99.64000 Z42.38000 E1.72045 F2400.00000
G1 X114.16343 Y99.68844 Z42.38160 E0.09250 F2400.00000
G1 X145.90598 Y100.23886 Z42.39970 E1.04766 F2400.00000
G1 X146.29201 Y99.86600 Z42.40000 E0.01771 F2400.00000
G1 X146.17400 Y99.86400 Z42.40000 E0.00380 F2400.00000
; Layers: 525
G0 X146.17400 Y99.86400 Z42.40000 F2400.00000
G1 X145.25700 Y152.75000 Z42.43023 E1.74550 F2400.00000
G1 X110.19000 Y152.14200 Z42.45028 E1.15739 F2400.00000
G1 X111.10700 Y99.25600 Z42.48051 E1.74550 F2400.00000
G1 X114.19500 Y99.31000 Z42.48228 E0.10192 F2400.00000
G1 X146.17400 Y99.86400 Z42.50056 E1.05547 F2400.00000
G1 X145.78797 Y100.23687 Z42.50087 E0.01771 F2400.00000
G1 X144.88414 Y152.36398 Z42.53067 E1.72045 F2400.00000
G1 X110.57602 Y151.76913 Z42.55028 E1.13234 F2400.00000
G1 X111.47987 Y99.64208 Z42.58008 E1.72045 F2400.00000
G1 X114.18840 Y99.68944 Z42.58163 E0.08940 F2400.00000
G1 X145.78797 Y100.23687 Z42.59969 E1.04294 F2400.00000
G1 X146.17400 Y99.86400 Z42.60000 E0.01771 F2400.00000
G1 X146.05701 Y99.86200 Z42.60000 E0.00377 F2400.00000
; Layers: 526
G0 X146.05701 Y99.86200 Z42.60000 F2400.00000
G1 X145.14000 Y152.74800 Z42.63031 E1.74550 F2400.00000
G1 X110.31000 Y152.14400 Z42.65028 E1.14956 F2400.00000
G1 X111.22700 Y99.25800 Z42.68060 E1.74550 F2400.00000
G1 X114.22000 Y99.31000 Z42.68231 E0.09878 F2400.00000
G1 X146.05701 Y99.86200 Z42.70056 E1.05078 F2400.00000
G1 X145.67098 Y100.23486 Z42.70087 E0.01771 F2400.00000
G1 X144.76714 Y152.36198 Z42.73075 E1.72045 F2400.00000
G1 X110.69602 Y151.77113 Z42.75028 E1.12452 F2400.00000
G1 X111.59986 Y99.64404 Z42.78016 E1.72045 F2400.00000
G1 X114.21342 Y99.68944 Z42.78166 E0.08626 F2400.00000
G1 X145.67098 Y100.23486 Z42.79969 E1.03826 F2400.00000
G1 X146.05701 Y99.86200 Z42.80000 E0.01771 F2400.00000
G1 X145.94000 Y99.86000 Z42.80000 E0.00377 F2400.00000
; Layers: 527
G0 X145.94000 Y99.86000 Z42.80000 F2400.00000
G1 X145.02200 Y152.74600 Z42.83040 E1.74550 F2400.00000
G1 X110.43000 Y152.14600 Z42.85028 E1.14171 F2400.00000
G1 X111.34700 Y99.26000 Z42.88068 E1.74550 F2400.00000
G1 X114.24600 Y99.31000 Z42.88235 E0.09568 F2400.00000
G1 X145.94000 Y99.86000 Z42.90056 E1.04606 F2400.00000
G1 X145.55397 Y100.23286 Z42.90087 E0.01771 F2400.00000
G1 X144.64915 Y152.35998 Z42.93083 E1.72045 F2400.00000
G1 X110.81602 Y151.77313 Z42.95028 E1.11666 F2400.00000
G1 X111.71986 Y99.64599 Z42.98024 E1.72045 F2400.00000
G1 X114.23944 Y99.68944 Z42.98169 E0.08316 F2400.00000
G1 X145.55397 Y100.23286 Z42.99969 E1.03354 F2400.00000
G1 X145.94000 Y99.86000 Z43.00000 E0.01771 F2400.00000
G1 X145.82201 Y99.85800 Z43.00000 E0.00380 F2400.00000
; Layers: 528
G0 X145.82201 Y99.85800 Z43.00000 F2400.00000
G1 X144.90500 Y152.74400 Z43.03048 E1.74550 F2400.00000
G1 X110.55000 Y152.14799 Z43.05028 E1.13389 F2400.00000
G1 X111.46700 Y99.26200 Z43.08077 E1.74550 F2400.00000
G1 X114.27100 Y99.31100 Z43.08238 E0.09255 F2400.00000
G1 X145.82201 Y99.85800 Z43.10057 E1.04134 F2400.00000
G1 X145.43598 Y100.23087 Z43.10088 E0.01771 F2400.00000
G1 X144.53214 Y152.35798 Z43.13092 E1.72045 F2400.00000
G1 X110.93603 Y151.77513 Z43.15028 E1.10884 F2400.00000
G1 X111.83987 Y99.64807 Z43.18033 E1.72045 F2400.00000
G1 X114.26440 Y99.69044 Z43.18173 E0.08002 F2400.00000
G1 X145.43598 Y100.23087 Z43.19969 E1.02882 F2400.00000
G1 X145.82201 Y99.85800 Z43.20000 E0.01771 F2400.00000
G1 X145.70500 Y99.85600 Z43.20000 E0.00377 F2400.00000
; Layers: 529
G0 X145.70500 Y99.85600 Z43.20000 F2400.00000
G1 X144.78799 Y152.74200 Z43.23057 E1.74550 F2400.00000
G1 X110.66900 Y152.14999 Z43.25029 E1.12610 F2400.00000
G1 X111.58700 Y99.26400 Z43.28085 E1.74550 F2400.00000
G1 X114.29600 Y99.31100 Z43.28242 E0.08941 F2400.00000
G1 X145.70500 Y99.85600 Z43.30057 E1.03665 F2400.00000
G1 X145.31898 Y100.22886 Z43.30088 E0.01771 F2400.00000
G1 X144.41513 Y152.35598 Z43.33101 E1.72045 F2400.00000
G1 X111.05503 Y151.77713 Z43.35029 E1.10105 F2400.00000
G1 X111.95985 Y99.65003 Z43.38041 E1.72045 F2400.00000
G1 X114.28941 Y99.69044 Z43.38176 E0.07689 F2400.00000
G1 X145.31898 Y100.22886 Z43.39969 E1.02413 F2400.00000
G1 X145.70500 Y99.85600 Z43.40000 E0.01771 F2400.00000
G1 X145.58800 Y99.85400 Z43.40000 E0.00377 F2400.00000
; Layers: 530
G0 X145.58800 Y99.85400 Z43.40000 F2400.00000
G1 X144.67000 Y152.74001 Z43.43065 E1.74550 F2400.00000
G1 X110.78900 Y152.15199 Z43.45028 E1.11824 F2400.00000
G1 X111.70600 Y99.26600 Z43.48093 E1.74550 F2400.00000
G1 X114.32100 Y99.31200 Z43.48245 E0.08631 F2400.00000
G1 X145.58800 Y99.85400 Z43.50057 E1.03197 F2400.00000
G1 X145.20197 Y100.22686 Z43.50088 E0.01771 F2400.00000
G1 X144.29714 Y152.35398 Z43.53109 E1.72045 F2400.00000
G1 X111.17502 Y151.77914 Z43.55028 E1.09319 F2400.00000
G1 X112.07886 Y99.65212 Z43.58049 E1.72045 F2400.00000
G1 X114.31437 Y99.69144 Z43.58179 E0.07378 F2400.00000
G1 X145.20197 Y100.22686 Z43.59969 E1.01944 F2400.00000
G1 X145.58800 Y99.85400 Z43.60000 E0.01771 F2400.00000
G1 X145.47000 Y99.85200 Z43.60000 E0.00380 F2400.00000
; Layers: 531
G0 X145.47000 Y99.85200 Z43.60000 F2400.00000
G1 X144.55299 Y152.73801 Z43.63073 E1.74550 F2400.00000
G1 X110.90900 Y152.15500 Z43.65028 E1.11042 F2400.00000
G1 X111.82600 Y99.26900 Z43.68102 E1.74550 F2400.00000
G1 X114.34600 Y99.31200 Z43.68248 E0.08317 F2400.00000
G1 X145.47000 Y99.85200 Z43.70057 E1.02725 F2400.00000
G1 X145.08398 Y100.22486 Z43.70088 E0.01771 F2400.00000
G1 X144.18013 Y152.35199 Z43.73117 E1.72045 F2400.00000
G1 X111.29502 Y151.78213 Z43.75028 E1.08537 F2400.00000
G1 X112.19886 Y99.65491 Z43.78058 E1.72046 F2400.00000
G1 X114.33947 Y99.69144 Z43.78182 E0.07065 F2400.00000
G1 X145.08398 Y100.22486 Z43.79969 E1.01472 F2400.00000
G1 X145.47000 Y99.85200 Z43.80000 E0.01771 F2400.00000
G1 X145.35300 Y99.85000 Z43.80000 E0.00377 F2400.00000
; Layers: 532
G0 X145.35300 Y99.85000 Z43.80000 F2400.00000
G1 X144.43600 Y152.73599 Z43.83082 E1.74550 F2400.00000
G1 X111.02900 Y152.15700 Z43.85029 E1.10260 F2400.00000
G1 X111.94600 Y99.27100 Z43.88110 E1.74550 F2400.00000
G1 X114.37100 Y99.31300 Z43.88252 E0.08004 F2400.00000
G1 X145.35300 Y99.85000 Z43.90057 E1.02256 F2400.00000
G1 X144.96697 Y100.22286 Z43.90088 E0.01771 F2400.00000
G1 X144.06314 Y152.34997 Z43.93126 E1.72045 F2400.00000
G1 X111.41502 Y151.78413 Z43.95029 E1.07755 F2400.00000
G1 X112.31886 Y99.65702 Z43.98066 E1.72045 F2400.00000
G1 X114.36443 Y99.69245 Z43.98185 E0.06751 F2400.00000
G1 X144.96697 Y100.22286 Z43.99969 E1.01004 F2400.00000
G1 X145.35300 Y99.85000 Z44.00000 E0.01771 F2400.00000
G1 X145.23599 Y99.84800 Z44.00000 E0.00377 F2400.00000
; Layers: 533
G0 X145.23599 Y99.84800 Z44.00000 F2400.00000
G1 X144.31799 Y152.73399 Z44.03090 E1.74550 F2400.00000
G1 X111.14900 Y152.15900 Z44.05029 E1.09474 F2400.00000
G1 X112.06600 Y99.27300 Z44.08119 E1.74550 F2400.00000
G1 X114.39700 Y99.31300 Z44.08255 E0.07693 F2400.00000
G1 X145.23599 Y99.84800 Z44.10057 E1.01784 F2400.00000
G1 X144.84996 Y100.22086 Z44.10089 E0.01771 F2400.00000
G1 X143.94514 Y152.34797 Z44.13135 E1.72045 F2400.00000
G1 X111.53502 Y151.78613 Z44.15029 E1.06969 F2400.00000
G1 X112.43887 Y99.65896 Z44.18075 E1.72046 F2400.00000
G1 X114.39046 Y99.69245 Z44.18189 E0.06441 F2400.00000
G1 X144.84996 Y100.22086 Z44.19969 E1.00532 F2400.00000
G1 X145.23599 Y99.84800 Z44.20000 E0.01771 F2400.00000
G1 X145.11800 Y99.84600 Z44.20000 E0.00380 F2400.00000
; Layers: 534
G0 X145.11800 Y99.84600 Z44.20000 F2400.00000
G1 X144.20100 Y152.73199 Z44.23099 E1.74550 F2400.00000
G1 X111.26800 Y152.16100 Z44.25029 E1.08695 F2400.00000
G1 X112.18600 Y99.27500 Z44.28128 E1.74550 F2400.00000
G1 X114.42200 Y99.31400 Z44.28259 E0.07380 F2400.00000
G1 X145.11800 Y99.84600 Z44.30058 E1.01312 F2400.00000
G1 X144.73197 Y100.21887 Z44.30089 E0.01771 F2400.00000
G1 X143.82814 Y152.34597 Z44.33144 E1.72045 F2400.00000
G1 X111.65403 Y151.78813 Z44.35029 E1.06191 F2400.00000
G1 X112.55885 Y99.66106 Z44.38083 E1.72045 F2400.00000
G1 X114.41540 Y99.69345 Z44.38192 E0.06128 F2400.00000
G1 X144.73197 Y100.21887 Z44.39969 E1.00060 F2400.00000
G1 X145.11800 Y99.84600 Z44.40000 E0.01771 F2400.00000
G1 X145.00101 Y99.84400 Z44.40000 E0.00377 F2400.00000
; Layers: 535
G0 X145.00101 Y99.84400 Z44.40000 F2400.00000
G1 X144.08400 Y152.73000 Z44.43107 E1.74550 F2400.00000
G1 X111.38800 Y152.16299 Z44.45029 E1.07913 F2400.00000
G1 X112.30600 Y99.27700 Z44.48136 E1.74550 F2400.00000
G1 X114.44700 Y99.31400 Z44.48262 E0.07066 F2400.00000
G1 X145.00101 Y99.84400 Z44.50058 E1.00843 F2400.00000
G1 X144.61498 Y100.21686 Z44.50089 E0.01771 F2400.00000
G1 X143.71114 Y152.34397 Z44.53152 E1.72045 F2400.00000
G1 X111.77403 Y151.79013 Z44.55029 E1.05408 F2400.00000
G1 X112.67886 Y99.66300 Z44.58092 E1.72045 F2400.00000
G1 X114.44043 Y99.69345 Z44.58195 E0.05814 F2400.00000
G1 X144.61498 Y100.21686 Z44.59968 E0.99591 F2400.00000
G1 X145.00101 Y99.84400 Z44.60000 E0.01771 F2400.00000
G1 X144.88400 Y99.84200 Z44.60000 E0.00377 F2400.00000
; Layers: 536
G0 X144.88400 Y99.84200 Z44.60000 F2400.00000
G1 X143.96600 Y152.72800 Z44.63116 E1.74550 F2400.00000
G1 X111.50800 Y152.16499 Z44.65029 E1.07128 F2400.00000
G1 X112.42500 Y99.27900 Z44.68145 E1.74550 F2400.00000
G1 X114.47200 Y99.31400 Z44.68266 E0.06756 F2400.00000
G1 X144.88400 Y99.84200 Z44.70058 E1.00375 F2400.00000
G1 X144.49797 Y100.21486 Z44.70089 E0.01771 F2400.00000
G1 X143.59315 Y152.34197 Z44.73161 E1.72045 F2400.00000
G1 X111.89403 Y151.79213 Z44.75029 E1.04623 F2400.00000
G1 X112.79787 Y99.66493 Z44.78100 E1.72046 F2400.00000
G1 X114.46546 Y99.69345 Z44.78199 E0.05504 F2400.00000
G1 X144.49797 Y100.21486 Z44.79968 E0.99122 F2400.00000
G1 X144.88400 Y99.84200 Z44.80000 E0.01771 F2400.00000
G1 X144.76601 Y99.84000 Z44.80000 E0.00380 F2400.00000
; Layers: 537
G0 X144.76601 Y99.84000 Z44.80000 F2400.00000
G1 X143.84900 Y152.72600 Z44.83125 E1.74550 F2400.00000
G1 X111.62800 Y152.16701 Z44.85029 E1.06345 F2400.00000
G1 X112.54500 Y99.28100 Z44.88154 E1.74550 F2400.00000
G1 X114.49700 Y99.31500 Z44.88269 E0.06443 F2400.00000
G1 X144.76601 Y99.84000 Z44.90058 E0.99903 F2400.00000
G1 X144.37998 Y100.21286 Z44.90090 E0.01771 F2400.00000
G1 X143.47614 Y152.33997 Z44.93170 E1.72045 F2400.00000
G1 X112.01402 Y151.79415 Z44.95029 E1.03841 F2400.00000
G1 X112.91786 Y99.66705 Z44.98109 E1.72045 F2400.00000
G1 X114.49041 Y99.69445 Z44.98202 E0.05190 F2400.00000
G1 X144.37998 Y100.21286 Z44.99968 E0.98650 F2400.00000
G1 X144.76601 Y99.84000 Z45.00000 E0.01771 F2400.00000
G1 X144.64900 Y99.83800 Z45.00000 E0.00377 F2400.00000
; Layers: 538
G0 X144.64900 Y99.83800 Z45.00000 F2400.00000
G1 X143.73199 Y152.72400 Z45.03134 E1.74550 F2400.00000
G1 X111.74800 Y152.16901 Z45.05029 E1.05563 F2400.00000
G1 X112.66500 Y99.28300 Z45.08163 E1.74550 F2400.00000
G1 X114.52200 Y99.31500 Z45.08273 E0.06129 F2400.00000
G1 X144.64900 Y99.83800 Z45.10058 E0.99434 F2400.00000
G1 X144.26298 Y100.21085 Z45.10090 E0.01771 F2400.00000
G1 X143.35913 Y152.33797 Z45.13179 E1.72045 F2400.00000
G1 X112.13402 Y151.79615 Z45.15029 E1.03058 F2400.00000
G1 X113.03787 Y99.66898 Z45.18118 E1.72046 F2400.00000
G1 X114.51544 Y99.69445 Z45.18206 E0.04877 F2400.00000
G1 X144.26298 Y100.21085 Z45.19968 E0.98182 F2400.00000
G1 X144.64900 Y99.83800 Z45.20000 E0.01771 F2400.00000
G1 X144.53200 Y99.83600 Z45.20000 E0.00377 F2400.00000
; Layers: 539
G0 X144.53200 Y99.83600 Z45.20000 F2400.00000
G1 X143.61400 Y152.72200 Z45.23143 E1.74550 F2400.00000
G1 X111.86800 Y152.17101 Z45.25029 E1.04778 F2400.00000
G1 X112.78500 Y99.28500 Z45.28172 E1.74550 F2400.00000
G1 X114.54800 Y99.31600 Z45.28277 E0.05819 F2400.00000
G1 X144.53200 Y99.83600 Z45.30058 E0.98962 F2400.00000
G1 X144.14597 Y100.20886 Z45.30090 E0.01771 F2400.00000
G1 X143.24114 Y152.33597 Z45.33188 E1.72045 F2400.00000
G1 X112.25402 Y151.79815 Z45.35029 E1.02273 F2400.00000
G1 X113.15787 Y99.67112 Z45.38127 E1.72045 F2400.00000
G1 X114.54137 Y99.69544 Z45.38209 E0.04566 F2400.00000
G1 X144.14597 Y100.20886 Z45.39968 E0.97710 F2400.00000
G1 X144.53200 Y99.83600 Z45.40000 E0.01771 F2400.00000
G1 X144.41400 Y99.83400 Z45.40000 E0.00380 F2400.00000
; Layers: 540
G0 X144.41400 Y99.83400 Z45.40000 F2400.00000
G1 X143.49699 Y152.72000 Z45.43151 E1.74550 F2400.00000
G1 X111.98700 Y152.17300 Z45.45029 E1.03999 F2400.00000
G1 X112.90500 Y99.28700 Z45.48181 E1.74550 F2400.00000
G1 X114.57300 Y99.31600 Z45.48280 E0.05505 F2400.00000
G1 X144.41400 Y99.83400 Z45.50058 E0.98490 F2400.00000
G1 X144.02798 Y100.20686 Z45.50090 E0.01771 F2400.00000
G1 X143.12413 Y152.33397 Z45.53197 E1.72045 F2400.00000
G1 X112.37303 Y151.80015 Z45.55029 E1.01494 F2400.00000
G1 X113.27786 Y99.67304 Z45.58135 E1.72045 F2400.00000
G1 X114.56641 Y99.69544 Z45.58212 E0.04253 F2400.00000
G1 X144.02798 Y100.20686 Z45.59968 E0.97238 F2400.00000
G1 X144.41400 Y99.83400 Z45.60000 E0.01771 F2400.00000
G1 X144.29700 Y99.83200 Z45.60000 E0.00377 F2400.00000
; Layers: 541
G0 X144.29700 Y99.83200 Z45.60000 F2400.00000
G1 X143.38000 Y152.71800 Z45.63160 E1.74550 F2400.00000
G1 X112.10700 Y152.17500 Z45.65029 E1.03216 F2400.00000
G1 X113.02400 Y99.28900 Z45.68190 E1.74550 F2400.00000
G1 X114.59800 Y99.31700 Z45.68284 E0.05195 F2400.00000
G1 X144.29700 Y99.83200 Z45.70059 E0.98021 F2400.00000
G1 X143.91097 Y100.20486 Z45.70091 E0.01771 F2400.00000
G1 X143.00714 Y152.33197 Z45.73206 E1.72045 F2400.00000
G1 X112.49302 Y151.80215 Z45.75029 E1.00712 F2400.00000
G1 X113.39686 Y99.67519 Z45.78144 E1.72045 F2400.00000
G1 X114.59133 Y99.69644 Z45.78216 E0.03942 F2400.00000
G1 X143.91097 Y100.20486 Z45.79968 E0.96769 F2400.00000
G1 X144.29700 Y99.83200 Z45.80000 E0.01771 F2400.00000
G1 X144.17999 Y99.83000 Z45.80000 E0.00377 F2400.00000
; Layers: 542
G0 X144.17999 Y99.83000 Z45.80000 F2400.00000
G1 X143.26199 Y152.71600 Z45.83169 E1.74550 F2400.00000
G1 X112.22700 Y152.17700 Z45.85029 E1.02431 F2400.00000
G1 X113.14400 Y99.29100 Z45.88199 E1.74550 F2400.00000
G1 X114.62300 Y99.31700 Z45.88287 E0.04881 F2400.00000
G1 X144.17999 Y99.83000 Z45.90059 E0.97553 F2400.00000
G1 X143.79396 Y100.20286 Z45.90091 E0.01771 F2400.00000
G1 X142.88914 Y152.32997 Z45.93215 E1.72045 F2400.00000
G1 X112.61302 Y151.80415 Z45.95029 E0.99926 F2400.00000
G1 X113.51686 Y99.67711 Z45.98153 E1.72045 F2400.00000
G1 X114.61637 Y99.69644 Z45.98219 E0.03629 F2400.00000
G1 X143.79396 Y100.20286 Z45.99968 E0.96301 F2400.00000
G1 X144.17999 Y99.83000 Z46.00000 E0.01771 F2400.00000
G1 X144.06200 Y99.82800 Z46.00000 E0.00380 F2400.00000
; Layers: 543
G0 X144.06200 Y99.82800 Z46.00000 F2400.00000
G1 X143.14500 Y152.71400 Z46.03179 E1.74550 F2400.00000
G1 X112.34700 Y152.17900 Z46.05030 E1.01649 F2400.00000
G1 X113.26400 Y99.29300 Z46.08208 E1.74550 F2400.00000
G1 X114.64800 Y99.31700 Z46.08291 E0.04568 F2400.00000
G1 X144.06200 Y99.82800 Z46.10059 E0.97081 F2400.00000
G1 X143.67597 Y100.20085 Z46.10091 E0.01771 F2400.00000
G1 X142.77214 Y152.32797 Z46.13224 E1.72045 F2400.00000
G1 X112.73302 Y151.80615 Z46.15030 E0.99144 F2400.00000
G1 X113.63686 Y99.67902 Z46.18162 E1.72045 F2400.00000
G1 X114.64142 Y99.69644 Z46.18223 E0.03316 F2400.00000
G1 X143.67597 Y100.20085 Z46.19968 E0.95829 F2400.00000
G1 X144.06200 Y99.82800 Z46.20000 E0.01771 F2400.00000
G1 X143.94501 Y99.82600 Z46.20000 E0.00377 F2400.00000
; Layers: 544
G0 X143.94501 Y99.82600 Z46.20000 F2400.00000
G1 X143.02800 Y152.71201 Z46.23188 E1.74550 F2400.00000
G1 X112.46700 Y152.18201 Z46.25030 E1.00866 F2400.00000
G1 X113.38400 Y99.29600 Z46.28217 E1.74550 F2400.00000
G1 X114.67300 Y99.31800 Z46.28295 E0.04254 F2400.00000
G1 X143.94501 Y99.82600 Z46.30059 E0.96612 F2400.00000
G1 X143.55899 Y100.19885 Z46.30092 E0.01771 F2400.00000
G1 X142.65514 Y152.32598 Z46.33233 E1.72045 F2400.00000
G1 X112.85303 Y151.80914 Z46.35030 E0.98362 F2400.00000
G1 X113.75687 Y99.68192 Z46.38172 E1.72046 F2400.00000
G1 X114.66647 Y99.69744 Z46.38226 E0.03002 F2400.00000
G1 X143.55899 Y100.19885 Z46.39968 E0.95360 F2400.00000
G1 X143.94501 Y99.82600 Z46.40000 E0.01771 F2400.00000
G1 X143.82700 Y99.82400 Z46.40000 E0.00380 F2400.00000
; Layers: 545
G0 X143.82700 Y99.82400 Z46.40000 F2400.00000
G1 X142.91000 Y152.71001 Z46.43197 E1.74550 F2400.00000
G1 X112.58600 Y152.18401 Z46.45030 E1.00084 F2400.00000
G1 X113.50400 Y99.29800 Z46.48226 E1.74550 F2400.00000
G1 X114.69900 Y99.31800 Z46.48298 E0.03944 F2400.00000
G1 X143.82700 Y99.82400 Z46.50059 E0.96137 F2400.00000
G1 X143.44097 Y100.19685 Z46.50092 E0.01771 F2400.00000
G1 X142.53714 Y152.32398 Z46.53242 E1.72045 F2400.00000
G1 X112.97203 Y151.81114 Z46.55030 E0.97580 F2400.00000
G1 X113.87686 Y99.68379 Z46.58180 E1.72046 F2400.00000
G1 X114.69253 Y99.69745 Z46.58230 E0.02692 F2400.00000
G1 X143.44097 Y100.19685 Z46.59967 E0.94884 F2400.00000
G1 X143.82700 Y99.82400 Z46.60000 E0.01771 F2400.00000
G1 X143.71001 Y99.82200 Z46.60000 E0.00377 F2400.00000
; Layers: 546
G0 X143.71001 Y99.82200 Z46.60000 F2400.00000
G1 X142.79300 Y152.70799 Z46.63206 E1.74550 F2400.00000
G1 X112.70600 Y152.18600 Z46.65030 E0.99302 F2400.00000
G1 X113.62400 Y99.30000 Z46.68236 E1.74550 F2400.00000
G1 X114.72400 Y99.31900 Z46.68302 E0.03631 F2400.00000
G1 X143.71001 Y99.82200 Z46.70059 E0.95668 F2400.00000
G1 X143.32398 Y100.19486 Z46.70092 E0.01771 F2400.00000
G1 X142.42014 Y152.32197 Z46.73252 E1.72045 F2400.00000
G1 X113.09203 Y151.81314 Z46.75030 E0.96797 F2400.00000
G1 X113.99686 Y99.68600 Z46.78190 E1.72046 F2400.00000
G1 X114.71743 Y99.69844 Z46.78233 E0.02378 F2400.00000
G1 X143.32398 Y100.19486 Z46.79967 E0.94416 F2400.00000
G1 X143.71001 Y99.82200 Z46.80000 E0.01771 F2400.00000
G1 X143.59300 Y99.81900 Z46.80000 E0.00377 F2400.00000
; Layers: 547
G0 X143.59300 Y99.81900 Z46.80000 F2400.00000
G1 X142.67599 Y152.70500 Z46.83215 E1.74550 F2400.00000
G1 X112.82600 Y152.18800 Z46.85030 E0.98520 F2400.00000
G1 X113.74300 Y99.30200 Z46.88245 E1.74550 F2400.00000
G1 X114.74900 Y99.31900 Z46.88306 E0.03320 F2400.00000
G1 X143.59300 Y99.81900 Z46.90060 E0.95200 F2400.00000
G1 X143.20698 Y100.19187 Z46.90092 E0.01771 F2400.00000
G1 X142.30313 Y152.31899 Z46.93261 E1.72045 F2400.00000
G1 X113.21202 Y151.81513 Z46.95030 E0.96015 F2400.00000
G1 X114.11586 Y99.68786 Z46.98199 E1.72046 F2400.00000
G1 X114.74251 Y99.69844 Z46.98237 E0.02068 F2400.00000
G1 X143.20698 Y100.19187 Z46.99967 E0.93947 F2400.00000
G1 X143.59300 Y99.81900 Z47.00000 E0.01771 F2400.00000
G1 X143.47501 Y99.81700 Z47.00000 E0.00380 F2400.00000
; Layers: 548
G0 X143.47501 Y99.81700 Z47.00000 F2400.00000
G1 X142.55800 Y152.70300 Z47.03225 E1.74550 F2400.00000
G1 X112.94600 Y152.19000 Z47.05030 E0.97734 F2400.00000
G1 X113.86300 Y99.30400 Z47.08254 E1.74550 F2400.00000
G1 X114.77400 Y99.32000 Z47.08310 E0.03007 F2400.00000
G1 X143.47501 Y99.81700 Z47.10060 E0.94728 F2400.00000
G1 X143.08898 Y100.18987 Z47.10093 E0.01771 F2400.00000
G1 X142.18513 Y152.31699 Z47.13271 E1.72045 F2400.00000
G1 X113.33202 Y151.81713 Z47.15030 E0.95230 F2400.00000
G1 X114.23586 Y99.69011 Z47.18208 E1.72045 F2400.00000
G1 X114.76738 Y99.69944 Z47.18241 E0.01754 F2400.00000
G1 X143.08898 Y100.18987 Z47.19967 E0.93475 F2400.00000
G1 X143.47501 Y99.81700 Z47.20000 E0.01771 F2400.00000
G1 X143.35800 Y99.81500 Z47.20000 E0.00377 F2400.00000
; Layers: 549
G0 X143.35800 Y99.81500 Z47.20000 F2400.00000
G1 X142.44099 Y152.70100 Z47.23234 E1.74550 F2400.00000
G1 X113.06600 Y152.19200 Z47.25030 E0.96952 F2400.00000
G1 X113.98300 Y99.30600 Z47.28264 E1.74550 F2400.00000
G1 X114.79900 Y99.32000 Z47.28314 E0.02693 F2400.00000
G1 X143.35800 Y99.81500 Z47.30060 E0.94259 F2400.00000
G1 X142.97198 Y100.18787 Z47.30093 E0.01771 F2400.00000
G1 X142.06813 Y152.31499 Z47.33280 E1.72045 F2400.00000
G1 X113.45202 Y151.81913 Z47.35030 E0.94447 F2400.00000
G1 X114.35587 Y99.69195 Z47.38218 E1.72046 F2400.00000
G1 X114.79246 Y99.69944 Z47.38244 E0.01441 F2400.00000
G1 X142.97198 Y100.18787 Z47.39967 E0.93006 F2400.00000
G1 X143.35800 Y99.81500 Z47.40000 E0.01771 F2400.00000
G1 X143.24100 Y99.81300 Z47.40000 E0.00377 F2400.00000
; Layers: 550
G0 X143.24100 Y99.81300 Z47.40000 F2400.00000
G1 X142.32401 Y152.69901 Z47.43243 E1.74550 F2400.00000
G1 X113.18600 Y152.19400 Z47.45030 E0.96170 F2400.00000
G1 X114.10300 Y99.30800 Z47.48273 E1.74550 F2400.00000
G1 X114.82400 Y99.32100 Z47.48317 E0.02380 F2400.00000
G1 X143.24100 Y99.81300 Z47.50060 E0.93790 F2400.00000
G1 X142.85498 Y100.18588 Z47.50093 E0.01771 F2400.00000
G1 X141.95114 Y152.31299 Z47.53290 E1.72045 F2400.00000
G1 X113.57202 Y151.82113 Z47.55030 E0.93665 F2400.00000
G1 X114.47586 Y99.69428 Z47.58227 E1.72044 F2400.00000
G1 X114.81729 Y99.70044 Z47.58248 E0.01127 F2400.00000
G1 X142.85498 Y100.18588 Z47.59967 E0.92538 F2400.00000
G1 X143.24100 Y99.81300 Z47.60000 E0.01771 F2400.00000
G1 X143.12300 Y99.81100 Z47.60000 E0.00380 F2400.00000
; Layers: 551
G0 X143.12300 Y99.81100 Z47.60000 F2400.00000
G1 X142.20599 Y152.69701 Z47.63253 E1.74550 F2400.00000
G1 X113.30500 Y152.19600 Z47.65030 E0.95388 F2400.00000
G1 X114.22300 Y99.31000 Z47.68283 E1.74550 F2400.00000
G1 X114.85000 Y99.32100 Z47.68321 E0.02069 F2400.00000
G1 X143.12300 Y99.81100 Z47.70060 E0.93315 F2400.00000
G1 X142.73698 Y100.18386 Z47.70093 E0.01771 F2400.00000
G1 X141.83313 Y152.31099 Z47.73299 E1.72045 F2400.00000
G1 X113.69103 Y151.82313 Z47.75030 E0.92883 F2400.00000
G1 X114.59585 Y99.69610 Z47.78236 E1.72045 F2400.00000
G1 X114.84338 Y99.70044 Z47.78251 E0.00817 F2400.00000
G1 X142.73698 Y100.18386 Z47.79967 E0.92063 F2400.00000
G1 X143.12300 Y99.81100 Z47.80000 E0.01771 F2400.00000
G1 X143.00600 Y99.80900 Z47.80000 E0.00377 F2400.00000
; Layers: 552
G0 X143.00600 Y99.80900 Z47.80000 F2400.00000
G1 X142.08900 Y152.69501 Z47.83262 E1.74550 F2400.00000
G1 X113.42500 Y152.19800 Z47.85030 E0.94605 F2400.00000
G1 X114.34200 Y99.31200 Z47.88292 E1.74550 F2400.00000
G1 X114.87500 Y99.32100 Z47.88325 E0.01759 F2400.00000
G1 X143.00600 Y99.80900 Z47.90061 E0.92846 F2400.00000
G1 X142.61997 Y100.18186 Z47.90094 E0.01771 F2400.00000
G1 X141.71614 Y152.30899 Z47.93309 E1.72045 F2400.00000
G1 X113.81103 Y151.82513 Z47.95030 E0.92101 F2400.00000
G1 X114.71487 Y99.69785 Z47.98246 E1.72046 F2400.00000
G1 X114.86850 Y99.70044 Z47.98255 E0.00507 F2400.00000
G1 X142.61997 Y100.18186 Z47.99967 E0.91594 F2400.00000
G1 X143.00600 Y99.80900 Z48.00000 E0.01771 F2400.00000
G1 X142.88901 Y99.80700 Z48.00000 E0.00377 F2400.00000
; Layers: 553
G0 X142.88901 Y99.80700 Z48.00000 F2400.00000
G1 X141.97200 Y152.69299 Z48.03272 E1.74550 F2400.00000
G1 X113.54500 Y152.20000 Z48.05030 E0.93823 F2400.00000
G1 X114.46200 Y99.31400 Z48.08302 E1.74550 F2400.00000
G1 X114.90000 Y99.32200 Z48.08329 E0.01446 F2400.00000
G1 X142.88901 Y99.80700 Z48.10061 E0.92378 F2400.00000
G1 X142.50299 Y100.17987 Z48.10094 E0.01771 F2400.00000
G1 X141.59914 Y152.30697 Z48.13319 E1.72045 F2400.00000
G1 X113.93102 Y151.82713 Z48.15030 E0.91319 F2400.00000
G1 X114.83486 Y99.70037 Z48.18255 E1.72044 F2400.00000
G1 X114.89325 Y99.70144 Z48.18259 E0.00193 F2400.00000
G1 X142.50299 Y100.17987 Z48.19967 E0.91126 F2400.00000
G1 X142.88901 Y99.80700 Z48.20000 E0.01771 F2400.00000
G1 X142.77100 Y99.80500 Z48.20000 E0.00380 F2400.00000
; Layers: 554
G0 X142.77100 Y99.80500 Z48.20000 F2400.00000
G1 X141.85400 Y152.69099 Z48.23282 E1.74550 F2400.00000
G1 X113.66500 Y152.20200 Z48.25031 E0.93038 F2400.00000
G1 X114.58200 Y99.31600 Z48.28312 E1.74550 F2400.00000
G1 X114.92500 Y99.32200 Z48.28333 E0.01132 F2400.00000
G1 X142.77100 Y99.80500 Z48.30061 E0.91906 F2400.00000
G1 X142.38497 Y100.17786 Z48.30094 E0.01771 F2400.00000
G1 X141.48114 Y152.30497 Z48.33329 E1.72045 F2400.00000
G1 X114.05102 Y151.82914 Z48.35031 E0.90533 F2400.00000
G1 X114.95486 Y99.70207 Z48.38265 E1.72045 F2400.00000
G1 X142.38497 Y100.17786 Z48.39967 E0.90533 F2400.00000
G1 X142.77100 Y99.80500 Z48.40000 E0.01771 F2400.00000
G1 X142.65401 Y99.80300 Z48.40000 E0.00377 F2400.00000
; Layers: 555
G0 X142.65401 Y99.80300 Z48.40000 F2400.00000
G1 X141.73700 Y152.68900 Z48.43291 E1.74550 F2400.00000
G1 X113.78500 Y152.20399 Z48.45030 E0.92255 F2400.00000
G1 X114.70200 Y99.31800 Z48.48321 E1.74550 F2400.00000
G1 X114.95000 Y99.32300 Z48.48337 E0.00819 F2400.00000
G1 X142.65401 Y99.80300 Z48.50061 E0.91437 F2400.00000
G1 X142.26798 Y100.17587 Z48.50094 E0.01771 F2400.00000
G1 X141.36414 Y152.30297 Z48.53338 E1.72045 F2400.00000
G1 X114.17103 Y151.83114 Z48.55030 E0.89751 F2400.00000
G1 X115.07486 Y99.70472 Z48.58274 E1.72043 F2400.00000
G1 X142.26798 Y100.17587 Z48.59966 E0.89751 F2400.00000
G1 X142.65401 Y99.80300 Z48.60000 E0.01771 F2400.00000
G1 X142.53700 Y99.80100 Z48.60000 E0.00377 F2400.00000
; Layers: 556
G0 X142.53700 Y99.80100 Z48.60000 F2400.00000
G1 X141.61900 Y152.68700 Z48.63301 E1.74550 F2400.00000
G1 X113.90400 Y152.20599 Z48.65031 E0.91473 F2400.00000
G1 X114.82200 Y99.32000 Z48.68331 E1.74550 F2400.00000
G1 X114.97500 Y99.32300 Z48.68341 E0.00505 F2400.00000
G1 X142.53700 Y99.80100 Z48.70061 E0.90968 F2400.00000
G1 X142.15097 Y100.17386 Z48.70095 E0.01771 F2400.00000
G1 X141.24615 Y152.30097 Z48.73348 E1.72045 F2400.00000
G1 X114.29003 Y151.83314 Z48.75031 E0.88969 F2400.00000
G1 X115.19485 Y99.70637 Z48.78284 E1.72044 F2400.00000
G1 X142.15097 Y100.17386 Z48.79966 E0.88969 F2400.00000
G1 X142.53700 Y99.80100 Z48.80000 E0.01771 F2400.00000
G1 X142.41901 Y99.79900 Z48.80000 E0.00380 F2400.00000
; Layers: 557
G0 X142.41901 Y99.79900 Z48.80000 F2400.00000
G1 X141.50200 Y152.68500 Z48.83311 E1.74550 F2400.00000
G1 X114.02400 Y152.20900 Z48.85031 E0.90691 F2400.00000
G1 X114.94200 Y99.32300 Z48.88341 E1.74550 F2400.00000
G1 X115.00000 Y99.32400 Z48.88345 E0.00191 F2400.00000
G1 X142.41901 Y99.79900 Z48.90061 E0.90496 F2400.00000
G1 X142.03298 Y100.17187 Z48.90095 E0.01771 F2400.00000
G1 X141.12914 Y152.29898 Z48.93358 E1.72045 F2400.00000
G1 X114.41003 Y151.83613 Z48.95031 E0.88186 F2400.00000
G1 X115.31486 Y99.70901 Z48.98294 E1.72045 F2400.00000
G1 X142.03298 Y100.17187 Z48.99966 E0.88183 F2400.00000
G1 X142.41901 Y99.79900 Z49.00000 E0.01771 F2400.00000
G1 X142.30200 Y99.79700 Z49.00000 E0.00377 F2400.00000
; Layers: 558
G0 X142.30200 Y99.79700 Z49.00000 F2400.00000
G1 X141.38499 Y152.68300 Z49.03321 E1.74550 F2400.00000
G1 X114.14400 Y152.21100 Z49.05031 E0.89909 F2400.00000
G1 X115.06100 Y99.32500 Z49.08351 E1.74550 F2400.00000
G1 X142.30200 Y99.79700 Z49.10062 E0.89909 F2400.00000
G1 X141.91598 Y100.16987 Z49.10095 E0.01771 F2400.00000
G1 X141.01213 Y152.29698 Z49.13368 E1.72045 F2400.00000
G1 X114.53002 Y151.83813 Z49.15031 E0.87404 F2400.00000
G1 X115.43386 Y99.71101 Z49.18304 E1.72045 F2400.00000
G1 X141.91598 Y100.16987 Z49.19966 E0.87404 F2400.00000
G1 X142.30200 Y99.79700 Z49.20000 E0.01771 F2400.00000
G1 X142.33400 Y99.79800 Z49.20000 E0.00105 F2400.00000
; Layers: 559
G0 X142.33400 Y99.79800 Z49.20000 F2400.00000
G1 X141.41600 Y152.68401 Z49.23324 E1.74550 F2400.00000
G1 X114.26400 Y152.21300 Z49.25031 E0.89615 F2400.00000
G1 X115.18100 Y99.32700 Z49.28355 E1.74550 F2400.00000
G1 X142.33400 Y99.79800 Z49.30062 E0.89618 F2400.00000
G1 X141.94797 Y100.17086 Z49.30096 E0.01771 F2400.00000
G1 X141.04314 Y152.29798 Z49.33372 E1.72045 F2400.00000
G1 X114.65002 Y151.84014 Z49.35031 E0.87110 F2400.00000
G1 X115.55386 Y99.71303 Z49.38307 E1.72045 F2400.00000
G1 X141.94797 Y100.17086 Z49.39966 E0.87114 F2400.00000
G1 X142.33400 Y99.79800 Z49.40000 E0.01771 F2400.00000
G1 X142.45200 Y99.80000 Z49.40000 E0.00380 F2400.00000
; Layers: 560
G0 X142.45200 Y99.80000 Z49.40000 F2400.00000
G1 X141.53400 Y152.68600 Z49.43322 E1.74550 F2400.00000
G1 X114.34500 Y152.21400 Z49.45031 E0.89737 F2400.00000
G1 X115.26300 Y99.32800 Z49.48353 E1.74550 F2400.00000
G1 X142.45200 Y99.80000 Z49.50061 E0.89737 F2400.00000
G1 X142.06597 Y100.17286 Z49.50095 E0.01771 F2400.00000
G1 X141.16114 Y152.29997 Z49.53370 E1.72045 F2400.00000
G1 X114.73103 Y151.84115 Z49.55031 E0.87233 F2400.00000
G1 X115.63586 Y99.71403 Z49.58306 E1.72045 F2400.00000
G1 X142.06597 Y100.17286 Z49.59966 E0.87233 F2400.00000
G1 X142.45200 Y99.80000 Z49.60000 E0.01771 F2400.00000
G1 X142.57001 Y99.80200 Z49.60000 E0.00380 F2400.00000
; Layers: 561
G0 X142.57001 Y99.80200 Z49.60000 F2400.00000
G1 X141.65199 Y152.68800 Z49.63313 E1.74550 F2400.00000
G1 X114.22300 Y152.21201 Z49.65031 E0.90529 F2400.00000
G1 X115.14000 Y99.32600 Z49.68343 E1.74550 F2400.00000
G1 X115.26900 Y99.32800 Z49.68351 E0.00426 F2400.00000
G1 X142.57001 Y99.80200 Z49.70061 E0.90107 F2400.00000
G1 X142.18398 Y100.17486 Z49.70095 E0.01771 F2400.00000
G1 X141.27914 Y152.30198 Z49.73360 E1.72045 F2400.00000
G1 X114.60902 Y151.83915 Z49.75031 E0.88025 F2400.00000
G1 X115.51287 Y99.71179 Z49.78296 E1.72046 F2400.00000
G1 X142.18398 Y100.17486 Z49.79966 E0.88028 F2400.00000
G1 X142.57001 Y99.80200 Z49.80000 E0.01771 F2400.00000
G1 X142.68800 Y99.80400 Z49.80000 E0.00380 F2400.00000
; Layers: 562
G0 X142.68800 Y99.80400 Z49.80000 F2400.00000
G1 X141.77100 Y152.69000 Z49.83303 E1.74550 F2400.00000
G1 X114.10100 Y152.21001 Z49.85031 E0.91325 F2400.00000
G1 X115.01800 Y99.32400 Z49.88333 E1.74550 F2400.00000
G1 X115.43900 Y99.33100 Z49.88360 E0.01390 F2400.00000
G1 X142.68800 Y99.80400 Z49.90061 E0.89935 F2400.00000
G1 X142.30198 Y100.17686 Z49.90095 E0.01771 F2400.00000
G1 X141.39813 Y152.30398 Z49.93350 E1.72045 F2400.00000
G1 X114.48702 Y151.83715 Z49.95031 E0.88820 F2400.00000
G1 X115.39087 Y99.70975 Z49.98286 E1.72046 F2400.00000
G1 X115.43255 Y99.71045 Z49.98289 E0.00138 F2400.00000
G1 X142.30198 Y100.17686 Z49.99966 E0.88682 F2400.00000
G1 X142.68800 Y99.80400 Z50.00000 E0.01771 F2400.00000
G1 X142.80600 Y99.80600 Z50.00000 E0.00380 F2400.00000
; Layers: 563
G0 X142.80600 Y99.80600 Z50.00000 F2400.00000
G1 X141.88901 Y152.69200 Z50.03293 E1.74550 F2400.00000
G1 X113.97900 Y152.20799 Z50.05031 E0.92117 F2400.00000
G1 X114.89600 Y99.32200 Z50.08323 E1.74550 F2400.00000
G1 X115.61000 Y99.33400 Z50.08368 E0.02357 F2400.00000
G1 X142.80600 Y99.80600 Z50.10061 E0.89760 F2400.00000
G1 X142.41998 Y100.17886 Z50.10095 E0.01771 F2400.00000
G1 X141.51614 Y152.30598 Z50.13340 E1.72045 F2400.00000
G1 X114.36502 Y151.83513 Z50.15031 E0.89612 F2400.00000
G1 X115.26887 Y99.70782 Z50.18276 E1.72046 F2400.00000
G1 X115.60352 Y99.71344 Z50.18297 E0.01104 F2400.00000
G1 X142.41998 Y100.17886 Z50.19967 E0.88508 F2400.00000
G1 X142.80600 Y99.80600 Z50.20000 E0.01771 F2400.00000
G1 X142.92400 Y99.80800 Z50.20000 E0.00380 F2400.00000
; Layers: 564
G0 X142.92400 Y99.80800 Z50.20000 F2400.00000
G1 X142.00700 Y152.69400 Z50.23283 E1.74550 F2400.00000
G1 X113.85700 Y152.20599 Z50.25031 E0.92909 F2400.00000
G1 X114.77400 Y99.32000 Z50.28314 E1.74550 F2400.00000
G1 X115.78000 Y99.33700 Z50.28376 E0.03320 F2400.00000
G1 X142.92400 Y99.80800 Z50.30061 E0.89589 F2400.00000
G1 X142.53797 Y100.18086 Z50.30094 E0.01771 F2400.00000
G1 X141.63414 Y152.30798 Z50.33330 E1.72045 F2400.00000
G1 X114.24302 Y151.83313 Z50.35031 E0.90404 F2400.00000
G1 X115.14687 Y99.70585 Z50.38266 E1.72046 F2400.00000
G1 X115.77350 Y99.71644 Z50.38305 E0.02068 F2400.00000
G1 X142.53797 Y100.18086 Z50.39967 E0.88336 F2400.00000
G1 X142.92400 Y99.80800 Z50.40000 E0.01771 F2400.00000
G1 X143.04201 Y99.81000 Z50.40000 E0.00380 F2400.00000
; Layers: 565
G0 X143.04201 Y99.81000 Z50.40000 F2400.00000
G1 X142.12500 Y152.69600 Z50.43273 E1.74550 F2400.00000
G1 X113.73500 Y152.20399 Z50.45030 E0.93701 F2400.00000
G1 X114.65200 Y99.31800 Z50.48303 E1.74550 F2400.00000
G1 X115.95000 Y99.34000 Z50.48384 E0.04284 F2400.00000
G1 X143.04201 Y99.81000 Z50.50061 E0.89417 F2400.00000
G1 X142.65599 Y100.18286 Z50.50094 E0.01771 F2400.00000
G1 X141.75214 Y152.30998 Z50.53320 E1.72045 F2400.00000
G1 X114.12102 Y151.83113 Z50.55030 E0.91196 F2400.00000
G1 X115.02487 Y99.70387 Z50.58256 E1.72046 F2400.00000
G1 X115.94349 Y99.71944 Z50.58313 E0.03032 F2400.00000
G1 X142.65599 Y100.18286 Z50.59967 E0.88165 F2400.00000
G1 X143.04201 Y99.81000 Z50.60000 E0.01771 F2400.00000
G1 X143.16000 Y99.81200 Z50.60000 E0.00380 F2400.00000
; Layers: 566
G0 X143.16000 Y99.81200 Z50.60000 F2400.00000
G1 X142.24300 Y152.69800 Z50.63263 E1.74550 F2400.00000
G1 X113.61300 Y152.20100 Z50.65030 E0.94493 F2400.00000
G1 X114.53000 Y99.31500 Z50.68294 E1.74550 F2400.00000
G1 X116.12000 Y99.34300 Z50.68392 E0.05248 F2400.00000
G1 X143.16000 Y99.81200 Z50.70060 E0.89245 F2400.00000
G1 X142.77398 Y100.18486 Z50.70094 E0.01771 F2400.00000
G1 X141.87013 Y152.31197 Z50.73310 E1.72045 F2400.00000
G1 X113.99902 Y151.82815 Z50.75030 E0.91989 F2400.00000
G1 X114.90286 Y99.70113 Z50.78247 E1.72045 F2400.00000
G1 X116.11337 Y99.72244 Z50.78322 E0.03995 F2400.00000
G1 X142.77398 Y100.18486 Z50.79967 E0.87993 F2400.00000
G1 X143.16000 Y99.81200 Z50.80000 E0.01771 F2400.00000
G1 X143.27800 Y99.81400 Z50.80000 E0.00380 F2400.00000
; Layers: 567
G0 X143.27800 Y99.81400 Z50.80000 F2400.00000
G1 X142.36099 Y152.70000 Z50.83254 E1.74550 F2400.00000
G1 X113.49000 Y152.19901 Z50.85030 E0.95289 F2400.00000
G1 X114.40800 Y99.31300 Z50.88284 E1.74550 F2400.00000
G1 X116.29100 Y99.34600 Z50.88400 E0.06215 F2400.00000
G1 X143.27800 Y99.81400 Z50.90060 E0.89071 F2400.00000
G1 X142.89198 Y100.18687 Z50.90093 E0.01771 F2400.00000
G1 X141.98813 Y152.31397 Z50.93301 E1.72045 F2400.00000
G1 X113.87603 Y151.82615 Z50.95030 E0.92784 F2400.00000
G1 X114.78085 Y99.69910 Z50.98237 E1.72045 F2400.00000
G1 X116.28439 Y99.72544 Z50.98330 E0.04962 F2400.00000
G1 X142.89198 Y100.18687 Z50.99967 E0.87818 F2400.00000
G1 X143.27800 Y99.81400 Z51.00000 E0.01771 F2400.00000
G1 X143.39600 Y99.81600 Z51.00000 E0.00380 F2400.00000
; Layers: 568
G0 X143.39600 Y99.81600 Z51.00000 F2400.00000
G1 X142.47900 Y152.70200 Z51.03244 E1.74550 F2400.00000
G1 X113.36800 Y152.19701 Z51.05030 E0.96081 F2400.00000
G1 X114.28600 Y99.31100 Z51.08275 E1.74550 F2400.00000
G1 X116.46100 Y99.34900 Z51.08408 E0.07179 F2400.00000
G1 X143.39600 Y99.81600 Z51.10060 E0.88899 F2400.00000
G1 X143.00997 Y100.18887 Z51.10093 E0.01771 F2400.00000
G1 X142.10614 Y152.31597 Z51.13291 E1.72045 F2400.00000
G1 X113.75403 Y151.82415 Z51.15030 E0.93576 F2400.00000
G1 X114.65886 Y99.69707 Z51.18228 E1.72045 F2400.00000
G1 X116.45439 Y99.72844 Z51.18338 E0.05926 F2400.00000
G1 X143.00997 Y100.18887 Z51.19967 E0.87647 F2400.00000
G1 X143.39600 Y99.81600 Z51.20000 E0.01771 F2400.00000
G1 X143.51401 Y99.81800 Z51.20000 E0.00380 F2400.00000
; Layers: 569
G0 X143.51401 Y99.81800 Z51.20000 F2400.00000
G1 X142.59700 Y152.70399 Z51.23235 E1.74550 F2400.00000
G1 X113.24600 Y152.19501 Z51.25030 E0.96873 F2400.00000
G1 X114.16300 Y99.30900 Z51.28265 E1.74550 F2400.00000
G1 X116.63100 Y99.35200 Z51.28416 E0.08146 F2400.00000
G1 X143.51401 Y99.81800 Z51.30060 E0.88727 F2400.00000
G1 X143.12799 Y100.19087 Z51.30093 E0.01771 F2400.00000
G1 X142.22414 Y152.31797 Z51.33281 E1.72045 F2400.00000
G1 X113.63202 Y151.82214 Z51.35030 E0.94368 F2400.00000
G1 X114.53587 Y99.69505 Z51.38219 E1.72045 F2400.00000
G1 X116.62440 Y99.73144 Z51.38346 E0.06893 F2400.00000
G1 X143.12799 Y100.19087 Z51.39967 E0.87475 F2400.00000
G1 X143.51401 Y99.81800 Z51.40000 E0.01771 F2400.00000
G1 X143.63300 Y99.82000 Z51.40000 E0.00383 F2400.00000
; Layers: 570
G0 X143.63300 Y99.82000 Z51.40000 F2400.00000
G1 X142.71500 Y152.70599 Z51.43225 E1.74550 F2400.00000
G1 X113.12400 Y152.19299 Z51.45030 E0.97665 F2400.00000
G1 X114.04100 Y99.30700 Z51.48255 E1.74550 F2400.00000
G1 X116.80100 Y99.35500 Z51.48423 E0.09109 F2400.00000
G1 X143.63300 Y99.82000 Z51.50060 E0.88559 F2400.00000
G1 X143.24697 Y100.19287 Z51.50092 E0.01771 F2400.00000
G1 X142.34214 Y152.31997 Z51.53271 E1.72045 F2400.00000
G1 X113.51002 Y151.82013 Z51.55030 E0.95160 F2400.00000
G1 X114.41386 Y99.69304 Z51.58209 E1.72045 F2400.00000
G1 X116.79441 Y99.73445 Z51.58354 E0.07857 F2400.00000
G1 X143.24697 Y100.19287 Z51.59967 E0.87307 F2400.00000
G1 X143.63300 Y99.82000 Z51.60000 E0.01771 F2400.00000
G1 X143.75101 Y99.82200 Z51.60000 E0.00380 F2400.00000
; Layers: 571
G0 X143.75101 Y99.82200 Z51.60000 F2400.00000
G1 X142.83299 Y152.70799 Z51.63216 E1.74550 F2400.00000
G1 X113.00200 Y152.19099 Z51.65030 E0.98457 F2400.00000
G1 X113.91900 Y99.30500 Z51.68246 E1.74550 F2400.00000
G1 X116.97200 Y99.35800 Z51.68431 E0.10076 F2400.00000
G1 X143.75101 Y99.82200 Z51.70060 E0.88384 F2400.00000
G1 X143.36498 Y100.19487 Z51.70092 E0.01771 F2400.00000
G1 X142.46014 Y152.32197 Z51.73262 E1.72045 F2400.00000
G1 X113.38802 Y151.81813 Z51.75030 E0.95952 F2400.00000
G1 X114.29186 Y99.69103 Z51.78199 E1.72045 F2400.00000
G1 X116.96542 Y99.73744 Z51.78362 E0.08824 F2400.00000
G1 X143.36498 Y100.19487 Z51.79967 E0.87132 F2400.00000
G1 X143.75101 Y99.82200 Z51.80000 E0.01771 F2400.00000
G1 X143.86900 Y99.82400 Z51.80000 E0.00380 F2400.00000
; Layers: 572
G0 X143.86900 Y99.82400 Z51.80000 F2400.00000
G1 X142.95100 Y152.71001 Z51.83206 E1.74550 F2400.00000
G1 X112.88000 Y152.18900 Z51.85030 E0.99249 F2400.00000
G1 X113.79700 Y99.30300 Z51.88236 E1.74550 F2400.00000
G1 X117.14200 Y99.36100 Z51.88439 E0.11040 F2400.00000
G1 X143.86900 Y99.82400 Z51.90059 E0.88212 F2400.00000
G1 X143.48297 Y100.19687 Z51.90092 E0.01771 F2400.00000
G1 X142.57815 Y152.32399 Z51.93253 E1.72045 F2400.00000
G1 X113.26602 Y151.81613 Z51.95030 E0.96745 F2400.00000
G1 X114.16986 Y99.68902 Z51.98190 E1.72045 F2400.00000
G1 X117.13542 Y99.74044 Z51.98370 E0.09788 F2400.00000
G1 X143.48297 Y100.19687 Z51.99967 E0.86960 F2400.00000
G1 X143.86900 Y99.82400 Z52.00000 E0.01771 F2400.00000
G1 X143.98700 Y99.82600 Z52.00000 E0.00380 F2400.00000
; Layers: 573
G0 X143.98700 Y99.82600 Z52.00000 F2400.00000
G1 X143.06900 Y152.71201 Z52.03197 E1.74550 F2400.00000
G1 X112.75800 Y152.18700 Z52.05030 E1.00041 F2400.00000
G1 X113.67500 Y99.30100 Z52.08227 E1.74550 F2400.00000
G1 X117.31200 Y99.36400 Z52.08447 E0.12004 F2400.00000
G1 X143.98700 Y99.82600 Z52.10059 E0.88041 F2400.00000
G1 X143.60097 Y100.19887 Z52.10092 E0.01771 F2400.00000
G1 X142.69614 Y152.32599 Z52.13243 E1.72045 F2400.00000
G1 X113.14403 Y151.81413 Z52.15030 E0.97537 F2400.00000
G1 X114.04787 Y99.68702 Z52.18181 E1.72045 F2400.00000
G1 X117.30542 Y99.74344 Z52.18378 E0.10752 F2400.00000
G1 X143.60097 Y100.19887 Z52.19968 E0.86788 F2400.00000
G1 X143.98700 Y99.82600 Z52.20000 E0.01771 F2400.00000
G1 X144.10500 Y99.82800 Z52.20000 E0.00380 F2400.00000
; Layers: 574
G0 X144.10500 Y99.82800 Z52.20000 F2400.00000
G1 X143.18800 Y152.71400 Z52.23188 E1.74550 F2400.00000
G1 X112.63600 Y152.18401 Z52.25030 E1.00837 F2400.00000
G1 X113.55300 Y99.29800 Z52.28218 E1.74550 F2400.00000
G1 X117.48200 Y99.36700 Z52.28454 E0.12968 F2400.00000
G1 X144.10500 Y99.82800 Z52.30059 E0.87869 F2400.00000
G1 X143.71897 Y100.20088 Z52.30092 E0.01771 F2400.00000
G1 X142.81514 Y152.32798 Z52.33234 E1.72045 F2400.00000
G1 X113.02202 Y151.81115 Z52.35030 E0.98332 F2400.00000
G1 X113.92586 Y99.68410 Z52.38172 E1.72045 F2400.00000
G1 X117.47539 Y99.74644 Z52.38386 E0.11715 F2400.00000
G1 X143.71897 Y100.20088 Z52.39968 E0.86617 F2400.00000
G1 X144.10500 Y99.82800 Z52.40000 E0.01771 F2400.00000
G1 X144.22301 Y99.83000 Z52.40000 E0.00380 F2400.00000
; Layers: 575
G0 X144.22301 Y99.83000 Z52.40000 F2400.00000
G1 X143.30600 Y152.71600 Z52.43179 E1.74550 F2400.00000
G1 X112.51300 Y152.18201 Z52.45029 E1.01632 F2400.00000
G1 X113.43100 Y99.29600 Z52.48208 E1.74550 F2400.00000
G1 X117.65200 Y99.37000 Z52.48462 E0.13931 F2400.00000
G1 X144.22301 Y99.83000 Z52.50059 E0.87697 F2400.00000
G1 X143.83698 Y100.20288 Z52.50091 E0.01771 F2400.00000
G1 X142.93314 Y152.32998 Z52.53224 E1.72045 F2400.00000
G1 X112.89903 Y151.80914 Z52.55029 E0.99127 F2400.00000
G1 X113.80386 Y99.68209 Z52.58162 E1.72045 F2400.00000
G1 X117.64539 Y99.74945 Z52.58393 E0.12679 F2400.00000
G1 X143.83698 Y100.20288 Z52.59968 E0.86445 F2400.00000
G1 X144.22301 Y99.83000 Z52.60000 E0.01771 F2400.00000
G1 X144.34100 Y99.83200 Z52.60000 E0.00380 F2400.00000
; Layers: 576
G0 X144.34100 Y99.83200 Z52.60000 F2400.00000
G1 X143.42400 Y152.71800 Z52.63169 E1.74550 F2400.00000
G1 X112.39100 Y152.17999 Z52.65029 E1.02424 F2400.00000
G1 X113.30900 Y99.29400 Z52.68199 E1.74550 F2400.00000
G1 X117.82300 Y99.37300 Z52.68469 E0.14898 F2400.00000
G1 X144.34100 Y99.83200 Z52.70059 E0.87523 F2400.00000
G1 X143.95498 Y100.20488 Z52.70091 E0.01771 F2400.00000
G1 X143.05113 Y152.33198 Z52.73215 E1.72045 F2400.00000
G1 X112.77703 Y151.80713 Z52.75029 E0.99920 F2400.00000
G1 X113.68185 Y99.68008 Z52.78153 E1.72045 F2400.00000
G1 X117.81639 Y99.75244 Z52.78401 E0.13646 F2400.00000
G1 X143.95498 Y100.20488 Z52.79968 E0.86270 F2400.00000
G1 X144.34100 Y99.83200 Z52.80000 E0.01771 F2400.00000
G1 X144.45900 Y99.83500 Z52.80000 E0.00380 F2400.00000
; Layers: 577
G0 X144.45900 Y99.83500 Z52.80000 F2400.00000
G1 X143.54201 Y152.72099 Z52.83160 E1.74550 F2400.00000
G1 X112.26900 Y152.17799 Z52.85029 E1.03217 F2400.00000
G1 X113.18600 Y99.29200 Z52.88190 E1.74550 F2400.00000
G1 X117.99300 Y99.37500 Z52.88477 E0.15865 F2400.00000
G1 X144.45900 Y99.83500 Z52.90059 E0.87351 F2400.00000
G1 X144.07298 Y100.20785 Z52.90091 E0.01771 F2400.00000
G1 X143.16914 Y152.33496 Z52.93206 E1.72045 F2400.00000
G1 X112.65502 Y151.80514 Z52.95029 E1.00712 F2400.00000
G1 X113.55886 Y99.67799 Z52.98144 E1.72045 F2400.00000
G1 X117.98642 Y99.75444 Z52.98409 E0.14613 F2400.00000
G1 X144.07298 Y100.20785 Z52.99968 E0.86099 F2400.00000
G1 X144.45900 Y99.83500 Z53.00000 E0.01771 F2400.00000
G1 X144.57700 Y99.83700 Z53.00000 E0.00380 F2400.00000
; Layers: 578
G0 X144.57700 Y99.83700 Z53.00000 F2400.00000
G1 X143.66000 Y152.72301 Z53.03151 E1.74550 F2400.00000
G1 X112.14700 Y152.17599 Z53.05029 E1.04009 F2400.00000
G1 X113.06400 Y99.29000 Z53.08181 E1.74550 F2400.00000
G1 X118.16300 Y99.37800 Z53.08485 E0.16829 F2400.00000
G1 X144.57700 Y99.83700 Z53.10059 E0.87179 F2400.00000
G1 X144.19097 Y100.20985 Z53.10091 E0.01771 F2400.00000
G1 X143.28714 Y152.33698 Z53.13197 E1.72045 F2400.00000
G1 X112.53303 Y151.80314 Z53.15029 E1.01504 F2400.00000
G1 X113.43687 Y99.67599 Z53.18136 E1.72045 F2400.00000
G1 X118.15643 Y99.75744 Z53.18417 E0.15577 F2400.00000
G1 X144.19097 Y100.20985 Z53.19968 E0.85927 F2400.00000
G1 X144.57700 Y99.83700 Z53.20000 E0.01771 F2400.00000
G1 X144.69501 Y99.83900 Z53.20000 E0.00380 F2400.00000
; Layers: 579
G0 X144.69501 Y99.83900 Z53.20000 F2400.00000
G1 X143.77800 Y152.72501 Z53.23143 E1.74550 F2400.00000
G1 X112.02500 Y152.17400 Z53.25029 E1.04801 F2400.00000
G1 X112.94200 Y99.28800 Z53.28172 E1.74550 F2400.00000
G1 X118.33300 Y99.38100 Z53.28492 E0.17793 F2400.00000
G1 X144.69501 Y99.83900 Z53.30058 E0.87008 F2400.00000
G1 X144.30899 Y100.21185 Z53.30090 E0.01771 F2400.00000
G1 X143.40514 Y152.33898 Z53.33188 E1.72045 F2400.00000
G1 X112.41102 Y151.80114 Z53.35029 E1.02296 F2400.00000
G1 X113.31487 Y99.67399 Z53.38127 E1.72045 F2400.00000
G1 X118.32643 Y99.76044 Z53.38424 E0.16541 F2400.00000
G1 X144.30899 Y100.21185 Z53.39968 E0.85755 F2400.00000
G1 X144.69501 Y99.83900 Z53.40000 E0.01771 F2400.00000
G1 X144.81300 Y99.84100 Z53.40000 E0.00380 F2400.00000
; Layers: 580
G0 X144.81300 Y99.84100 Z53.40000 F2400.00000
G1 X143.89600 Y152.72701 Z53.43133 E1.74550 F2400.00000
G1 X111.90300 Y152.17200 Z53.45029 E1.05593 F2400.00000
G1 X112.82000 Y99.28600 Z53.48162 E1.74550 F2400.00000
G1 X118.50400 Y99.38400 Z53.48499 E0.18760 F2400.00000
G1 X144.81300 Y99.84100 Z53.50058 E0.86833 F2400.00000
G1 X144.42698 Y100.21386 Z53.50090 E0.01771 F2400.00000
G1 X143.52313 Y152.34098 Z53.53178 E1.72045 F2400.00000
G1 X112.28902 Y151.79914 Z53.55029 E1.03088 F2400.00000
G1 X113.19286 Y99.67199 Z53.58117 E1.72045 F2400.00000
G1 X118.49743 Y99.76345 Z53.58432 E0.17508 F2400.00000
G1 X144.42698 Y100.21386 Z53.59968 E0.85580 F2400.00000
G1 X144.81300 Y99.84100 Z53.60000 E0.01771 F2400.00000
G1 X144.93100 Y99.84300 Z53.60000 E0.00380 F2400.00000
; Layers: 581
G0 X144.93100 Y99.84300 Z53.60000 F2400.00000
G1 X144.01401 Y152.72900 Z53.63125 E1.74550 F2400.00000
G1 X111.78100 Y152.17000 Z53.65029 E1.06385 F2400.00000
G1 X112.69800 Y99.28400 Z53.68154 E1.74550 F2400.00000
G1 X118.67400 Y99.38700 Z53.68507 E0.19724 F2400.00000
G1 X144.93100 Y99.84300 Z53.70058 E0.86661 F2400.00000
G1 X144.54498 Y100.21586 Z53.70090 E0.01771 F2400.00000
G1 X143.64114 Y152.34298 Z53.73169 E1.72045 F2400.00000
G1 X112.16702 Y151.79714 Z53.75029 E1.03880 F2400.00000
G1 X113.07086 Y99.66998 Z53.78109 E1.72046 F2400.00000
G1 X118.66744 Y99.76644 Z53.78439 E0.18471 F2400.00000
G1 X144.54498 Y100.21586 Z53.79968 E0.85409 F2400.00000
G1 X144.93100 Y99.84300 Z53.80000 E0.01771 F2400.00000
G1 X145.05000 Y99.84500 Z53.80000 E0.00383 F2400.00000
; Layers: 582
G0 X145.05000 Y99.84500 Z53.80000 F2400.00000
G1 X144.13200 Y152.73100 Z53.83116 E1.74550 F2400.00000
G1 X111.65900 Y152.16800 Z53.85029 E1.07177 F2400.00000
G1 X112.57600 Y99.28200 Z53.88145 E1.74550 F2400.00000
G1 X118.84400 Y99.39000 Z53.88514 E0.20687 F2400.00000
G1 X145.05000 Y99.84500 Z53.90058 E0.86493 F2400.00000
G1 X144.66397 Y100.21786 Z53.90089 E0.01771 F2400.00000
G1 X143.75915 Y152.34498 Z53.93160 E1.72045 F2400.00000
G1 X112.04502 Y151.79513 Z53.95029 E1.04672 F2400.00000
G1 X112.94886 Y99.66798 Z53.98100 E1.72046 F2400.00000
G1 X118.83744 Y99.76944 Z53.98447 E0.19435 F2400.00000
G1 X144.66397 Y100.21786 Z53.99968 E0.85240 F2400.00000
G1 X145.05000 Y99.84500 Z54.00000 E0.01771 F2400.00000
G1 X145.16800 Y99.84700 Z54.00000 E0.00380 F2400.00000
; Layers: 583
G0 X145.16800 Y99.84700 Z54.00000 F2400.00000
G1 X144.25000 Y152.73300 Z54.03107 E1.74550 F2400.00000
G1 X111.53600 Y152.16499 Z54.05029 E1.07972 F2400.00000
G1 X112.45400 Y99.27900 Z54.08136 E1.74550 F2400.00000
G1 X119.01400 Y99.39300 Z54.08521 E0.21651 F2400.00000
G1 X145.16800 Y99.84700 Z54.10058 E0.86321 F2400.00000
G1 X144.78197 Y100.21986 Z54.10089 E0.01771 F2400.00000
G1 X143.87714 Y152.34697 Z54.13152 E1.72045 F2400.00000
G1 X111.92203 Y151.79214 Z54.15029 E1.05468 F2400.00000
G1 X112.82686 Y99.66504 Z54.18091 E1.72045 F2400.00000
G1 X119.00741 Y99.77244 Z54.18454 E0.20399 F2400.00000
G1 X144.78197 Y100.21986 Z54.19969 E0.85069 F2400.00000
G1 X145.16800 Y99.84700 Z54.20000 E0.01771 F2400.00000
G1 X145.28600 Y99.84900 Z54.20000 E0.00380 F2400.00000
; Layers: 584
G0 X145.28600 Y99.84900 Z54.20000 F2400.00000
G1 X144.36800 Y152.73500 Z54.23098 E1.74550 F2400.00000
G1 X111.41400 Y152.16299 Z54.25029 E1.08765 F2400.00000
G1 X112.33200 Y99.27700 Z54.28127 E1.74550 F2400.00000
G1 X119.18500 Y99.39600 Z54.28529 E0.22618 F2400.00000
G1 X145.28600 Y99.84900 Z54.30058 E0.86146 F2400.00000
G1 X144.89997 Y100.22186 Z54.30089 E0.01771 F2400.00000
G1 X143.99514 Y152.34897 Z54.33143 E1.72045 F2400.00000
G1 X111.80003 Y151.79014 Z54.35029 E1.06260 F2400.00000
G1 X112.70486 Y99.66303 Z54.38083 E1.72045 F2400.00000
G1 X119.17841 Y99.77545 Z54.38462 E0.21366 F2400.00000
G1 X144.89997 Y100.22186 Z54.39969 E0.84894 F2400.00000
G1 X145.28600 Y99.84900 Z54.40000 E0.01771 F2400.00000
G1 X145.40401 Y99.85100 Z54.40000 E0.00380 F2400.00000
; Layers: 585
G0 X145.40401 Y99.85100 Z54.40000 F2400.00000
G1 X144.48599 Y152.73700 Z54.43089 E1.74550 F2400.00000
G1 X111.29200 Y152.16100 Z54.45028 E1.09557 F2400.00000
G1 X112.20900 Y99.27500 Z54.48118 E1.74550 F2400.00000
G1 X119.35500 Y99.39900 Z54.48535 E0.23585 F2400.00000
G1 X145.40401 Y99.85100 Z54.50057 E0.85975 F2400.00000
G1 X145.01798 Y100.22386 Z54.50089 E0.01771 F2400.00000
G1 X144.11314 Y152.35097 Z54.53134 E1.72045 F2400.00000
G1 X111.67802 Y151.78814 Z54.55028 E1.07052 F2400.00000
G1 X112.58186 Y99.66103 Z54.58074 E1.72045 F2400.00000
G1 X119.34842 Y99.77844 Z54.58469 E0.22333 F2400.00000
G1 X145.01798 Y100.22386 Z54.59968 E0.84722 F2400.00000
G1 X145.40401 Y99.85100 Z54.60000 E0.01771 F2400.00000
G1 X145.52200 Y99.85300 Z54.60000 E0.00380 F2400.00000
; Layers: 586
G0 X145.52200 Y99.85300 Z54.60000 F2400.00000
G1 X144.60500 Y152.73900 Z54.63081 E1.74550 F2400.00000
G1 X111.17000 Y152.15900 Z54.65029 E1.10352 F2400.00000
G1 X112.08700 Y99.27300 Z54.68109 E1.74550 F2400.00000
G1 X119.52500 Y99.40200 Z54.68543 E0.24549 F2400.00000
G1 X145.52200 Y99.85300 Z54.70057 E0.85803 F2400.00000
G1 X145.13598 Y100.22586 Z54.70088 E0.01771 F2400.00000
G1 X144.23213 Y152.35297 Z54.73125 E1.72045 F2400.00000
G1 X111.55602 Y151.78614 Z54.75029 E1.07847 F2400.00000
G1 X112.45986 Y99.65903 Z54.78065 E1.72045 F2400.00000
G1 X119.51842 Y99.78144 Z54.78476 E0.23297 F2400.00000
G1 X145.13598 Y100.22586 Z54.79969 E0.84551 F2400.00000
G1 X145.52200 Y99.85300 Z54.80000 E0.01771 F2400.00000
G1 X145.64000 Y99.85500 Z54.80000 E0.00380 F2400.00000
; Layers: 587
G0 X145.64000 Y99.85500 Z54.80000 F2400.00000
G1 X144.72301 Y152.74100 Z54.83072 E1.74550 F2400.00000
G1 X111.04800 Y152.15700 Z54.85028 E1.11144 F2400.00000
G1 X111.96500 Y99.27100 Z54.88101 E1.74550 F2400.00000
G1 X119.69500 Y99.40500 Z54.88550 E0.25513 F2400.00000
G1 X145.64000 Y99.85500 Z54.90057 E0.85631 F2400.00000
G1 X145.25398 Y100.22787 Z54.90088 E0.01771 F2400.00000
G1 X144.35014 Y152.35497 Z54.93116 E1.72045 F2400.00000
G1 X111.43402 Y151.78414 Z54.95028 E1.08640 F2400.00000
G1 X112.33786 Y99.65702 Z54.98057 E1.72045 F2400.00000
G1 X119.68842 Y99.78444 Z54.98484 E0.24260 F2400.00000
G1 X145.25398 Y100.22787 Z54.99969 E0.84379 F2400.00000
G1 X145.64000 Y99.85500 Z55.00000 E0.01771 F2400.00000
G1 X145.75800 Y99.85700 Z55.00000 E0.00380 F2400.00000
; Layers: 588
G0 X145.75800 Y99.85700 Z55.00000 F2400.00000
G1 X144.84100 Y152.74300 Z55.03064 E1.74550 F2400.00000
G1 X110.92600 Y152.15500 Z55.05028 E1.11936 F2400.00000
G1 X111.84300 Y99.26900 Z55.08092 E1.74550 F2400.00000
G1 X119.86500 Y99.40800 Z55.08557 E0.26477 F2400.00000
G1 X145.75800 Y99.85700 Z55.10057 E0.85460 F2400.00000
G1 X145.37197 Y100.22987 Z55.10088 E0.01771 F2400.00000
G1 X144.46814 Y152.35697 Z55.13108 E1.72045 F2400.00000
G1 X111.31202 Y151.78213 Z55.15028 E1.09432 F2400.00000
G1 X112.21587 Y99.65501 Z55.18048 E1.72045 F2400.00000
G1 X119.85842 Y99.78744 Z55.18491 E0.25224 F2400.00000
G1 X145.37197 Y100.22987 Z55.19969 E0.84207 F2400.00000
G1 X145.75800 Y99.85700 Z55.20000 E0.01771 F2400.00000
G1 X145.87601 Y99.85900 Z55.20000 E0.00380 F2400.00000
; Layers: 589
G0 X145.87601 Y99.85900 Z55.20000 F2400.00000
G1 X144.95900 Y152.74500 Z55.23055 E1.74550 F2400.00000
G1 X110.80400 Y152.15300 Z55.25028 E1.12728 F2400.00000
G1 X111.72100 Y99.26700 Z55.28084 E1.74550 F2400.00000
G1 X120.03600 Y99.41100 Z55.28564 E0.27444 F2400.00000
G1 X145.87601 Y99.85900 Z55.30057 E0.85285 F2400.00000
G1 X145.48998 Y100.23187 Z55.30088 E0.01771 F2400.00000
G1 X144.58614 Y152.35898 Z55.33099 E1.72045 F2400.00000
G1 X111.19002 Y151.78013 Z55.35028 E1.10224 F2400.00000
G1 X112.09386 Y99.65301 Z55.38040 E1.72045 F2400.00000
G1 X120.02943 Y99.79045 Z55.38498 E0.26191 F2400.00000
G1 X145.48998 Y100.23187 Z55.39969 E0.84032 F2400.00000
G1 X145.87601 Y99.85900 Z55.40000 E0.01771 F2400.00000
G1 X145.99400 Y99.86100 Z55.40000 E0.00380 F2400.00000
; Layers: 590
G0 X145.99400 Y99.86100 Z55.40000 F2400.00000
G1 X145.07700 Y152.74699 Z55.43047 E1.74550 F2400.00000
G1 X110.68200 Y152.15100 Z55.45028 E1.13521 F2400.00000
G1 X111.59900 Y99.26500 Z55.48075 E1.74550 F2400.00000
G1 X120.20600 Y99.41400 Z55.48571 E0.28407 F2400.00000
G1 X145.99400 Y99.86100 Z55.50056 E0.85113 F2400.00000
G1 X145.60798 Y100.23387 Z55.50087 E0.01771 F2400.00000
G1 X144.70413 Y152.36098 Z55.53090 E1.72045 F2400.00000
G1 X111.06802 Y151.77813 Z55.55028 E1.11016 F2400.00000
G1 X111.97186 Y99.65101 Z55.58031 E1.72045 F2400.00000
G1 X120.19943 Y99.79344 Z55.58505 E0.27155 F2400.00000
G1 X145.60798 Y100.23387 Z55.59969 E0.83861 F2400.00000
G1 X145.99400 Y99.86100 Z55.60000 E0.01771 F2400.00000
G1 X146.11200 Y99.86300 Z55.60000 E0.00380 F2400.00000
; Layers: 591
G0 X146.11200 Y99.86300 Z55.60000 F2400.00000
G1 X145.19501 Y152.74899 Z55.63038 E1.74550 F2400.00000
G1 X110.55900 Y152.14799 Z55.65028 E1.14316 F2400.00000
G1 X111.47700 Y99.26200 Z55.68066 E1.74550 F2400.00000
G1 X120.37600 Y99.41700 Z55.68578 E0.29371 F2400.00000
G1 X146.11200 Y99.86300 Z55.70056 E0.84942 F2400.00000
G1 X145.72598 Y100.23587 Z55.70087 E0.01771 F2400.00000
G1 X144.82214 Y152.36297 Z55.73082 E1.72045 F2400.00000
G1 X110.94503 Y151.77514 Z55.75028 E1.11811 F2400.00000
G1 X111.84985 Y99.64805 Z55.78023 E1.72045 F2400.00000
G1 X120.36941 Y99.79644 Z55.78512 E0.28119 F2400.00000
G1 X145.72598 Y100.23587 Z55.79969 E0.83689 F2400.00000
G1 X146.11200 Y99.86300 Z55.80000 E0.01771 F2400.00000
G1 X146.23000 Y99.86500 Z55.80000 E0.00380 F2400.00000
; Layers: 592
G0 X146.23000 Y99.86500 Z55.80000 F2400.00000
G1 X145.31300 Y152.75101 Z55.83030 E1.74550 F2400.00000
G1 X110.43700 Y152.14600 Z55.85028 E1.15108 F2400.00000
G1 X111.35500 Y99.26000 Z55.88058 E1.74550 F2400.00000
G1 X120.54600 Y99.42000 Z55.88585 E0.30335 F2400.00000
G1 X146.23000 Y99.86500 Z55.90056 E0.84770 F2400.00000
G1 X145.84397 Y100.23787 Z55.90087 E0.01771 F2400.00000
G1 X144.94014 Y152.36498 Z55.93073 E1.72045 F2400.00000
G1 X110.82303 Y151.77314 Z55.95028 E1.12603 F2400.00000
G1 X111.72786 Y99.64605 Z55.98015 E1.72045 F2400.00000
G1 X120.53941 Y99.79944 Z55.98519 E0.29083 F2400.00000
G1 X145.84397 Y100.23787 Z55.99969 E0.83518 F2400.00000
G1 X146.23000 Y99.86500 Z56.00000 E0.01771 F2400.00000
G1 X146.34801 Y99.86700 Z56.00000 E0.00380 F2400.00000
; Layers: 593
G0 X146.34801 Y99.86700 Z56.00000 F2400.00000
G1 X145.43100 Y152.75301 Z56.03022 E1.74550 F2400.00000
G1 X110.31500 Y152.14400 Z56.05028 E1.15900 F2400.00000
G1 X111.23300 Y99.25800 Z56.08050 E1.74550 F2400.00000
G1 X120.71700 Y99.42300 Z56.08592 E0.31302 F2400.00000
G1 X146.34801 Y99.86700 Z56.10056 E0.84595 F2400.00000
G1 X145.96198 Y100.23987 Z56.10087 E0.01771 F2400.00000
G1 X145.05814 Y152.36698 Z56.13065 E1.72045 F2400.00000
G1 X110.70103 Y151.77113 Z56.15028 E1.13396 F2400.00000
G1 X111.60586 Y99.64405 Z56.18006 E1.72045 F2400.00000
G1 X120.71042 Y99.80244 Z56.18527 E0.30050 F2400.00000
G1 X145.96198 Y100.23987 Z56.19969 E0.83343 F2400.00000
G1 X146.34801 Y99.86700 Z56.20000 E0.01771 F2400.00000
G1 X146.46700 Y99.86900 Z56.20000 E0.00383 F2400.00000
; Layers: 594
G0 X146.46700 Y99.86900 Z56.20000 F2400.00000
G1 X145.54900 Y152.75500 Z56.23014 E1.74550 F2400.00000
G1 X110.19300 Y152.14200 Z56.25028 E1.16692 F2400.00000
G1 X111.11000 Y99.25600 Z56.28041 E1.74550 F2400.00000
G1 X120.88700 Y99.42600 Z56.28599 E0.32269 F2400.00000
G1 X146.46700 Y99.86900 Z56.30056 E0.84427 F2400.00000
G1 X146.08097 Y100.24187 Z56.30087 E0.01771 F2400.00000
G1 X145.17614 Y152.36898 Z56.33057 E1.72045 F2400.00000
G1 X110.57902 Y151.76913 Z56.35028 E1.14188 F2400.00000
G1 X111.48286 Y99.64204 Z56.37998 E1.72045 F2400.00000
G1 X120.88042 Y99.80545 Z56.38534 E0.31017 F2400.00000
G1 X146.08097 Y100.24187 Z56.39970 E0.83174 F2400.00000
G1 X146.46700 Y99.86900 Z56.40000 E0.01771 F2400.00000
G1 X146.58501 Y99.87100 Z56.40000 E0.00380 F2400.00000
; Layers: 595
G0 X146.58501 Y99.87100 Z56.40000 F2400.00000
G1 X145.66701 Y152.75700 Z56.43005 E1.74550 F2400.00000
G1 X110.07100 Y152.14000 Z56.45028 E1.17484 F2400.00000
G1 X110.98800 Y99.25400 Z56.48033 E1.74550 F2400.00000
G1 X121.05700 Y99.42900 Z56.48605 E0.33233 F2400.00000
G1 X146.58501 Y99.87100 Z56.50056 E0.84255 F2400.00000
G1 X146.19898 Y100.24388 Z56.50086 E0.01771 F2400.00000
G1 X145.29415 Y152.37098 Z56.53048 E1.72045 F2400.00000
G1 X110.45702 Y151.76713 Z56.55028 E1.14980 F2400.00000
G1 X111.36086 Y99.64004 Z56.57990 E1.72045 F2400.00000
G1 X121.05042 Y99.80844 Z56.58540 E0.31980 F2400.00000
G1 X146.19898 Y100.24388 Z56.59969 E0.83003 F2400.00000
G1 X146.58501 Y99.87100 Z56.60000 E0.01771 F2400.00000
G1 X146.70300 Y99.87300 Z56.60000 E0.00380 F2400.00000
; Layers: 596
G0 X146.70300 Y99.87300 Z56.60000 F2400.00000
G1 X145.78500 Y152.75900 Z56.62997 E1.74550 F2400.00000
G1 X109.94900 Y152.13800 Z56.65028 E1.18277 F2400.00000
G1 X110.86600 Y99.25200 Z56.68025 E1.74550 F2400.00000
G1 X121.22700 Y99.43200 Z56.68612 E0.34196 F2400.00000
G1 X146.70300 Y99.87300 Z56.70056 E0.84083 F2400.00000
G1 X146.31697 Y100.24588 Z56.70086 E0.01771 F2400.00000
G1 X145.41215 Y152.37298 Z56.73040 E1.72045 F2400.00000
G1 X110.33502 Y151.76513 Z56.75028 E1.15772 F2400.00000
G1 X111.23886 Y99.63803 Z56.77982 E1.72045 F2400.00000
G1 X121.22042 Y99.81144 Z56.78547 E0.32944 F2400.00000
G1 X146.31697 Y100.24588 Z56.79970 E0.82831 F2400.00000
G1 X146.70300 Y99.87300 Z56.80000 E0.01771 F2400.00000
G1 X146.82100 Y99.87500 Z56.80000 E0.00380 F2400.00000
; Layers: 597
G0 X146.82100 Y99.87500 Z56.80000 F2400.00000
G1 X145.90300 Y152.76100 Z56.82989 E1.74550 F2400.00000
G1 X109.82700 Y152.13600 Z56.85028 E1.19069 F2400.00000
G1 X110.74400 Y99.25000 Z56.88017 E1.74550 F2400.00000
G1 X121.39800 Y99.43500 Z56.88619 E0.35164 F2400.00000
G1 X146.82100 Y99.87500 Z56.90055 E0.83908 F2400.00000
G1 X146.43497 Y100.24788 Z56.90086 E0.01771 F2400.00000
G1 X145.53014 Y152.37499 Z56.93032 E1.72045 F2400.00000
G1 X110.21303 Y151.76313 Z56.95028 E1.16564 F2400.00000
G1 X111.11687 Y99.63603 Z56.97974 E1.72045 F2400.00000
G1 X121.39142 Y99.81444 Z56.98554 E0.33911 F2400.00000
G1 X146.43497 Y100.24788 Z56.99970 E0.82656 F2400.00000
G1 X146.82100 Y99.87500 Z57.00000 E0.01771 F2400.00000
G1 X146.93900 Y99.87800 Z57.00000 E0.00380 F2400.00000
; Layers: 598
G0 X146.93900 Y99.87800 Z57.00000 F2400.00000
G1 X146.02200 Y152.76401 Z57.02981 E1.74550 F2400.00000
G1 X109.70500 Y152.13400 Z57.05028 E1.19864 F2400.00000
G1 X110.62200 Y99.24800 Z57.08008 E1.74550 F2400.00000
G1 X121.56800 Y99.43700 Z57.08625 E0.36127 F2400.00000
G1 X146.93900 Y99.87800 Z57.10055 E0.83737 F2400.00000
G1 X146.55297 Y100.25085 Z57.10086 E0.01771 F2400.00000
G1 X145.64914 Y152.37798 Z57.13024 E1.72045 F2400.00000
G1 X110.09102 Y151.76114 Z57.15028 E1.17359 F2400.00000
G1 X110.99487 Y99.63400 Z57.17966 E1.72045 F2400.00000
G1 X121.56143 Y99.81644 Z57.18561 E0.34875 F2400.00000
G1 X146.55297 Y100.25085 Z57.19970 E0.82485 F2400.00000
G1 X146.93900 Y99.87800 Z57.20000 E0.01771 F2400.00000
G1 X147.05701 Y99.88000 Z57.20000 E0.00380 F2400.00000
; Layers: 599
G0 X147.05701 Y99.88000 Z57.20000 F2400.00000
G1 X146.14000 Y152.76601 Z57.22973 E1.74550 F2400.00000
G1 X109.58200 Y152.13200 Z57.25028 E1.20660 F2400.00000
G1 X110.50000 Y99.24600 Z57.28000 E1.74550 F2400.00000
G1 X121.73800 Y99.44000 Z57.28632 E0.37091 F2400.00000
G1 X147.05701 Y99.88000 Z57.30055 E0.83565 F2400.00000
G1 X146.67098 Y100.25285 Z57.30085 E0.01771 F2400.00000
G1 X145.76714 Y152.37998 Z57.33016 E1.72045 F2400.00000
G1 X109.96803 Y151.75914 Z57.35028 E1.18155 F2400.00000
G1 X110.87286 Y99.63200 Z57.37958 E1.72046 F2400.00000
G1 X121.73143 Y99.81945 Z57.38568 E0.35839 F2400.00000
G1 X146.67098 Y100.25285 Z57.39970 E0.82313 F2400.00000
G1 X147.05701 Y99.88000 Z57.40000 E0.01771 F2400.00000
G1 X147.17500 Y99.88200 Z57.40000 E0.00380 F2400.00000
; Layers: 600
G0 X147.17500 Y99.88200 Z57.40000 F2400.00000
G1 X146.25800 Y152.76801 Z57.42965 E1.74550 F2400.00000
G1 X109.46000 Y152.12900 Z57.45027 E1.21452 F2400.00000
G1 X110.37800 Y99.24300 Z57.47992 E1.74550 F2400.00000
G1 X121.90800 Y99.44300 Z57.48638 E0.38055 F2400.00000
G1 X147.17500 Y99.88200 Z57.50055 E0.83394 F2400.00000
G1 X146.78898 Y100.25485 Z57.50085 E0.01771 F2400.00000
G1 X145.88513 Y152.38197 Z57.53007 E1.72045 F2400.00000
G1 X109.84603 Y151.75614 Z57.55027 E1.18947 F2400.00000
G1 X110.75085 Y99.62902 Z57.57950 E1.72045 F2400.00000
G1 X121.90141 Y99.82244 Z57.58575 E0.36802 F2400.00000
G1 X146.78898 Y100.25485 Z57.59970 E0.82141 F2400.00000
G1 X147.17500 Y99.88200 Z57.60000 E0.01771 F2400.00000
G1 X147.29300 Y99.88400 Z57.60000 E0.00380 F2400.00000
; Layers: 601
G0 X147.29300 Y99.88400 Z57.60000 F2400.00000
G1 X146.37601 Y152.77000 Z57.62957 E1.74550 F2400.00000
G1 X109.33800 Y152.12700 Z57.65027 E1.22244 F2400.00000
G1 X110.25600 Y99.24100 Z57.67984 E1.74550 F2400.00000
G1 X122.07800 Y99.44600 Z57.68645 E0.39018 F2400.00000
G1 X147.29300 Y99.88400 Z57.70055 E0.83222 F2400.00000
G1 X146.90698 Y100.25685 Z57.70085 E0.01771 F2400.00000
G1 X146.00314 Y152.38397 Z57.72999 E1.72045 F2400.00000
G1 X109.72403 Y151.75414 Z57.75027 E1.19739 F2400.00000
G1 X110.62885 Y99.62702 Z57.77942 E1.72045 F2400.00000
G1 X122.07142 Y99.82544 Z57.78581 E0.37766 F2400.00000
G1 X146.90698 Y100.25685 Z57.79970 E0.81970 F2400.00000
G1 X147.29300 Y99.88400 Z57.80000 E0.01771 F2400.00000
G1 X147.41100 Y99.88600 Z57.80000 E0.00380 F2400.00000
; Layers: 602
G0 X147.41100 Y99.88600 Z57.80000 F2400.00000
G1 X146.49400 Y152.77200 Z57.82949 E1.74550 F2400.00000
G1 X109.21600 Y152.12500 Z57.85027 E1.23036 F2400.00000
G1 X110.13300 Y99.23900 Z57.87976 E1.74550 F2400.00000
G1 X122.24900 Y99.44900 Z57.88652 E0.39989 F2400.00000
G1 X147.41100 Y99.88600 Z57.90055 E0.83047 F2400.00000
G1 X147.02497 Y100.25885 Z57.90085 E0.01771 F2400.00000
G1 X146.12114 Y152.38597 Z57.92991 E1.72045 F2400.00000
G1 X109.60203 Y151.75214 Z57.95027 E1.20531 F2400.00000
G1 X110.50587 Y99.62502 Z57.97934 E1.72045 F2400.00000
G1 X122.24242 Y99.82844 Z57.98588 E0.38736 F2400.00000
G1 X147.02497 Y100.25885 Z57.99970 E0.81795 F2400.00000
G1 X147.41100 Y99.88600 Z58.00000 E0.01771 F2400.00000
G1 X147.52901 Y99.88800 Z58.00000 E0.00380 F2400.00000
; Layers: 603
G0 X147.52901 Y99.88800 Z58.00000 F2400.00000
G1 X146.61200 Y152.77400 Z58.02941 E1.74550 F2400.00000
G1 X109.09400 Y152.12300 Z58.05027 E1.23828 F2400.00000
G1 X110.01100 Y99.23700 Z58.07968 E1.74550 F2400.00000
G1 X122.41900 Y99.45200 Z58.08658 E0.40953 F2400.00000
G1 X147.52901 Y99.88800 Z58.10055 E0.82876 F2400.00000
G1 X147.14298 Y100.26086 Z58.10084 E0.01771 F2400.00000
G1 X146.23914 Y152.38798 Z58.12983 E1.72045 F2400.00000
G1 X109.48002 Y151.75014 Z58.15027 E1.21323 F2400.00000
G1 X110.38387 Y99.62302 Z58.17926 E1.72045 F2400.00000
G1 X122.41242 Y99.83145 Z58.18595 E0.39700 F2400.00000
G1 X147.14298 Y100.26086 Z58.19970 E0.81623 F2400.00000
G1 X147.52901 Y99.88800 Z58.20000 E0.01771 F2400.00000
G1 X147.64700 Y99.89000 Z58.20000 E0.00380 F2400.00000
; Layers: 604
G0 X147.64700 Y99.89000 Z58.20000 F2400.00000
G1 X146.73000 Y152.77600 Z58.22933 E1.74550 F2400.00000
G1 X108.97200 Y152.12100 Z58.25027 E1.24620 F2400.00000
G1 X109.88900 Y99.23500 Z58.27960 E1.74550 F2400.00000
G1 X122.58900 Y99.45500 Z58.28665 E0.41916 F2400.00000
G1 X147.64700 Y99.89000 Z58.30055 E0.82704 F2400.00000
G1 X147.26098 Y100.26286 Z58.30084 E0.01771 F2400.00000
G1 X146.35713 Y152.38998 Z58.32975 E1.72045 F2400.00000
G1 X109.35802 Y151.74814 Z58.35027 E1.22115 F2400.00000
G1 X110.26186 Y99.62102 Z58.37918 E1.72045 F2400.00000
G1 X122.58242 Y99.83444 Z58.38602 E0.40664 F2400.00000
G1 X147.26098 Y100.26286 Z58.39970 E0.81452 F2400.00000
G1 X147.64700 Y99.89000 Z58.40000 E0.01771 F2400.00000
G1 X147.76500 Y99.89200 Z58.40000 E0.00380 F2400.00000
; Layers: 605
G0 X147.76500 Y99.89200 Z58.40000 F2400.00000
G1 X146.84801 Y152.77800 Z58.42925 E1.74550 F2400.00000
G1 X108.85000 Y152.11900 Z58.45027 E1.25412 F2400.00000
G1 X109.76700 Y99.23300 Z58.47952 E1.74550 F2400.00000
G1 X122.75900 Y99.45800 Z58.48671 E0.42880 F2400.00000
G1 X147.76500 Y99.89200 Z58.50054 E0.82532 F2400.00000
G1 X147.37898 Y100.26486 Z58.50084 E0.01771 F2400.00000
G1 X146.47514 Y152.39198 Z58.52967 E1.72045 F2400.00000
G1 X109.23602 Y151.74614 Z58.55027 E1.22908 F2400.00000
G1 X110.13986 Y99.61902 Z58.57910 E1.72045 F2400.00000
G1 X122.75242 Y99.83744 Z58.58608 E0.41628 F2400.00000
G1 X147.37898 Y100.26486 Z58.59970 E0.81280 F2400.00000
G1 X147.76500 Y99.89200 Z58.60000 E0.01771 F2400.00000
G1 X147.88400 Y99.89400 Z58.60000 E0.00383 F2400.00000
; Layers: 606
G0 X147.88400 Y99.89400 Z58.60000 F2400.00000
G1 X146.96600 Y152.78000 Z58.62917 E1.74550 F2400.00000
G1 X108.72800 Y152.11700 Z58.65027 E1.26204 F2400.00000
G1 X109.64500 Y99.23100 Z58.67945 E1.74550 F2400.00000
G1 X122.93000 Y99.46100 Z58.68677 E0.43847 F2400.00000
G1 X147.88400 Y99.89400 Z58.70054 E0.82361 F2400.00000
G1 X147.49797 Y100.26686 Z58.70084 E0.01771 F2400.00000
G1 X146.59315 Y152.39398 Z58.72959 E1.72045 F2400.00000
G1 X109.11402 Y151.74414 Z58.75027 E1.23700 F2400.00000
G1 X110.01786 Y99.61701 Z58.77903 E1.72045 F2400.00000
G1 X122.92342 Y99.84044 Z58.78615 E0.42595 F2400.00000
G1 X147.49797 Y100.26686 Z58.79970 E0.81108 F2400.00000
G1 X147.88400 Y99.89400 Z58.80000 E0.01771 F2400.00000
G1 X148.00200 Y99.89600 Z58.80000 E0.00380 F2400.00000
; Layers: 607
G0 X148.00200 Y99.89600 Z58.80000 F2400.00000
G1 X147.08400 Y152.78200 Z58.82910 E1.74550 F2400.00000
G1 X108.60600 Y152.11501 Z58.85027 E1.26996 F2400.00000
G1 X109.52300 Y99.22900 Z58.87937 E1.74550 F2400.00000
G1 X123.10000 Y99.46400 Z58.88684 E0.44811 F2400.00000
G1 X148.00200 Y99.89600 Z58.90054 E0.82189 F2400.00000
G1 X147.61597 Y100.26886 Z58.90084 E0.01771 F2400.00000
G1 X146.71114 Y152.39598 Z58.92952 E1.72045 F2400.00000
G1 X108.99203 Y151.74214 Z58.95027 E1.24492 F2400.00000
G1 X109.89587 Y99.61501 Z58.97895 E1.72045 F2400.00000
G1 X123.09342 Y99.84344 Z58.98621 E0.43558 F2400.00000
G1 X147.61597 Y100.26886 Z58.99970 E0.80937 F2400.00000
G1 X148.00200 Y99.89600 Z59.00000 E0.01771 F2400.00000
G1 X148.12000 Y99.89800 Z59.00000 E0.00380 F2400.00000
; Layers: 608
G0 X148.12000 Y99.89800 Z59.00000 F2400.00000
G1 X147.20200 Y152.78400 Z59.02902 E1.74550 F2400.00000
G1 X108.48300 Y152.11200 Z59.05027 E1.27792 F2400.00000
G1 X109.40100 Y99.22600 Z59.07929 E1.74550 F2400.00000
G1 X123.27000 Y99.46700 Z59.08690 E0.45775 F2400.00000
G1 X148.12000 Y99.89800 Z59.10054 E0.82017 F2400.00000
G1 X147.73397 Y100.27086 Z59.10083 E0.01771 F2400.00000
G1 X146.82914 Y152.39797 Z59.12944 E1.72045 F2400.00000
G1 X108.86903 Y151.73914 Z59.15027 E1.25287 F2400.00000
G1 X109.77386 Y99.61203 Z59.17888 E1.72045 F2400.00000
G1 X123.26341 Y99.84645 Z59.18628 E0.44522 F2400.00000
G1 X147.73397 Y100.27086 Z59.19971 E0.80765 F2400.00000
G1 X148.12000 Y99.89800 Z59.20000 E0.01771 F2400.00000
G1 X148.23801 Y99.90000 Z59.20000 E0.00380 F2400.00000
; Layers: 609
G0 X148.23801 Y99.90000 Z59.20000 F2400.00000
G1 X147.32001 Y152.78600 Z59.22895 E1.74550 F2400.00000
G1 X108.36100 Y152.11000 Z59.25027 E1.28584 F2400.00000
G1 X109.27900 Y99.22400 Z59.27922 E1.74550 F2400.00000
G1 X123.44000 Y99.47000 Z59.28697 E0.46738 F2400.00000
G1 X148.23801 Y99.90000 Z59.30054 E0.81846 F2400.00000
G1 X147.85198 Y100.27286 Z59.30083 E0.01771 F2400.00000
G1 X146.94715 Y152.39997 Z59.32936 E1.72045 F2400.00000
G1 X108.74703 Y151.73714 Z59.35027 E1.26079 F2400.00000
G1 X109.65186 Y99.61003 Z59.37880 E1.72045 F2400.00000
G1 X123.43342 Y99.84944 Z59.38634 E0.45486 F2400.00000
G1 X147.85198 Y100.27286 Z59.39971 E0.80593 F2400.00000
G1 X148.23801 Y99.90000 Z59.40000 E0.01771 F2400.00000
G1 X148.35600 Y99.90200 Z59.40000 E0.00380 F2400.00000
; Layers: 610
G0 X148.35600 Y99.90200 Z59.40000 F2400.00000
G1 X147.43900 Y152.78799 Z59.42887 E1.74550 F2400.00000
G1 X108.23900 Y152.10800 Z59.45027 E1.29379 F2400.00000
G1 X109.15600 Y99.22200 Z59.47914 E1.74550 F2400.00000
G1 X123.61000 Y99.47300 Z59.48703 E0.47705 F2400.00000
G1 X148.35600 Y99.90200 Z59.50053 E0.81674 F2400.00000
G1 X147.96998 Y100.27487 Z59.50083 E0.01771 F2400.00000
G1 X147.06613 Y152.40197 Z59.52928 E1.72045 F2400.00000
G1 X108.62502 Y151.73514 Z59.55027 E1.26875 F2400.00000
G1 X109.52886 Y99.60803 Z59.57872 E1.72045 F2400.00000
G1 X123.60342 Y99.85244 Z59.58640 E0.46453 F2400.00000
G1 X147.96998 Y100.27487 Z59.59971 E0.80422 F2400.00000
G1 X148.35600 Y99.90200 Z59.60000 E0.01771 F2400.00000
G1 X148.47400 Y99.90400 Z59.60000 E0.00380 F2400.00000
; Layers: 611
G0 X148.47400 Y99.90400 Z59.60000 F2400.00000
G1 X147.55701 Y152.78999 Z59.62879 E1.74550 F2400.00000
G1 X108.11700 Y152.10600 Z59.65027 E1.30172 F2400.00000
G1 X109.03400 Y99.22000 Z59.67906 E1.74550 F2400.00000
G1 X123.78100 Y99.47600 Z59.68709 E0.48672 F2400.00000
G1 X148.47400 Y99.90400 Z59.70053 E0.81499 F2400.00000
G1 X148.08798 Y100.27687 Z59.70083 E0.01771 F2400.00000
G1 X147.18414 Y152.40397 Z59.72921 E1.72045 F2400.00000
G1 X108.50302 Y151.73314 Z59.75027 E1.27667 F2400.00000
G1 X109.40686 Y99.60603 Z59.77865 E1.72045 F2400.00000
G1 X123.77442 Y99.85544 Z59.78647 E0.47420 F2400.00000
G1 X148.08798 Y100.27687 Z59.79971 E0.80247 F2400.00000
G1 X148.47400 Y99.90400 Z59.80000 E0.01771 F2400.00000
G1 X148.59200 Y99.90600 Z59.80000 E0.00380 F2400.00000
; Layers: 612
G0 X148.59200 Y99.90600 Z59.80000 F2400.00000
G1 X147.67500 Y152.79201 Z59.82872 E1.74550 F2400.00000
G1 X107.99500 Y152.10400 Z59.85027 E1.30964 F2400.00000
G1 X108.91200 Y99.21800 Z59.87899 E1.74550 F2400.00000
G1 X123.95100 Y99.47900 Z59.88715 E0.49636 F2400.00000
G1 X148.59200 Y99.90600 Z59.90053 E0.81328 F2400.00000
G1 X148.20597 Y100.27887 Z59.90082 E0.01771 F2400.00000
G1 X147.30214 Y152.40599 Z59.92913 E1.72045 F2400.00000
G1 X108.38102 Y151.73114 Z59.95027 E1.28459 F2400.00000
G1 X109.28487 Y99.60403 Z59.97857 E1.72045 F2400.00000
G1 X123.94442 Y99.85844 Z59.98653 E0.48384 F2400.00000
G1 X148.20597 Y100.27887 Z59.99971 E0.80075 F2400.00000
G1 X148.59200 Y99.90600 Z60.00000 E0.01771 F2400.00000
G1 X148.71001 Y99.90800 Z60.00000 E0.00380 F2400.00000
; Layers: 613
G0 X148.71001 Y99.90800 Z60.00000 F2400.00000
G1 X147.79300 Y152.79401 Z60.02864 E1.74550 F2400.00000
G1 X107.87300 Y152.10201 Z60.05027 E1.31756 F2400.00000
G1 X108.79000 Y99.21600 Z60.07891 E1.74550 F2400.00000
G1 X124.12100 Y99.48200 Z60.08721 E0.50600 F2400.00000
G1 X148.71001 Y99.90800 Z60.10053 E0.81156 F2400.00000
G1 X148.32398 Y100.28087 Z60.10082 E0.01771 F2400.00000
G1 X147.42014 Y152.40799 Z60.12906 E1.72045 F2400.00000
G1 X108.25902 Y151.72914 Z60.15027 E1.29251 F2400.00000
G1 X109.16286 Y99.60203 Z60.17850 E1.72045 F2400.00000
G1 X124.11442 Y99.86145 Z60.18660 E0.49348 F2400.00000
G1 X148.32398 Y100.28087 Z60.19971 E0.79904 F2400.00000
G1 X148.71001 Y99.90800 Z60.20000 E0.01771 F2400.00000
G1 X148.82800 Y99.91000 Z60.20000 E0.00380 F2400.00000
; Layers: 614
G0 X148.82800 Y99.91000 Z60.20000 F2400.00000
G1 X147.91100 Y152.79601 Z60.22857 E1.74550 F2400.00000
G1 X107.75100 Y152.10001 Z60.25027 E1.32548 F2400.00000
G1 X108.66800 Y99.21400 Z60.27884 E1.74550 F2400.00000
G1 X124.29100 Y99.48500 Z60.28728 E0.51564 F2400.00000
G1 X148.82800 Y99.91000 Z60.30053 E0.80984 F2400.00000
G1 X148.44198 Y100.28287 Z60.30082 E0.01771 F2400.00000
G1 X147.53813 Y152.40999 Z60.32898 E1.72045 F2400.00000
G1 X108.13702 Y151.72714 Z60.35027 E1.30043 F2400.00000
G1 X109.04086 Y99.60002 Z60.37843 E1.72045 F2400.00000
G1 X124.28442 Y99.86444 Z60.38666 E0.50311 F2400.00000
G1 X148.44198 Y100.28287 Z60.39971 E0.79732 F2400.00000
G1 X148.82800 Y99.91000 Z60.40000 E0.01771 F2400.00000
G1 X148.94600 Y99.91200 Z60.40000 E0.00380 F2400.00000
; Layers: 615
G0 X148.94600 Y99.91200 Z60.40000 F2400.00000
G1 X148.02901 Y152.79800 Z60.42849 E1.74550 F2400.00000
G1 X107.62900 Y152.09801 Z60.45026 E1.33340 F2400.00000
G1 X108.54600 Y99.21200 Z60.47876 E1.74550 F2400.00000
G1 X124.46200 Y99.48800 Z60.48733 E0.52531 F2400.00000
G1 X148.94600 Y99.91200 Z60.50053 E0.80809 F2400.00000
G1 X148.55998 Y100.28487 Z60.50082 E0.01771 F2400.00000
G1 X147.65614 Y152.41199 Z60.52890 E1.72045 F2400.00000
G1 X108.01502 Y151.72514 Z60.55026 E1.30835 F2400.00000
G1 X108.91886 Y99.59802 Z60.57835 E1.72045 F2400.00000
G1 X124.45542 Y99.86744 Z60.58672 E0.51278 F2400.00000
G1 X148.55998 Y100.28487 Z60.59971 E0.79557 F2400.00000
G1 X148.94600 Y99.91200 Z60.60000 E0.01771 F2400.00000
G1 X149.06400 Y99.91400 Z60.60000 E0.00380 F2400.00000
; Layers: 616
G0 X149.06400 Y99.91400 Z60.60000 F2400.00000
G1 X148.14700 Y152.80000 Z60.62842 E1.74550 F2400.00000
G1 X107.50600 Y152.09500 Z60.65026 E1.34136 F2400.00000
G1 X108.42400 Y99.21000 Z60.67869 E1.74547 F2400.00000
G1 X124.63200 Y99.49100 Z60.68740 E0.53494 F2400.00000
G1 X149.06400 Y99.91400 Z60.70053 E0.80638 F2400.00000
G1 X148.67797 Y100.28687 Z60.70081 E0.01771 F2400.00000
G1 X147.77414 Y152.41398 Z60.72883 E1.72045 F2400.00000
G1 X107.89203 Y151.72214 Z60.75026 E1.31631 F2400.00000
G1 X108.79686 Y99.59602 Z60.77828 E1.72042 F2400.00000
G1 X124.62543 Y99.87044 Z60.78678 E0.52242 F2400.00000
G1 X148.67797 Y100.28687 Z60.79971 E0.79385 F2400.00000
G1 X149.06400 Y99.91400 Z60.80000 E0.01771 F2400.00000
G1 X149.18201 Y99.91600 Z60.80000 E0.00380 F2400.00000
; Layers: 617
G0 X149.18201 Y99.91600 Z60.80000 F2400.00000
G1 X148.26500 Y152.80200 Z60.82835 E1.74550 F2400.00000
G1 X107.38400 Y152.09300 Z60.85026 E1.34928 F2400.00000
G1 X108.30200 Y99.20700 Z60.87861 E1.74550 F2400.00000
G1 X124.80200 Y99.49400 Z60.88746 E0.54458 F2400.00000
G1 X149.18201 Y99.91600 Z60.90053 E0.80466 F2400.00000
G1 X148.79598 Y100.28888 Z60.90081 E0.01771 F2400.00000
G1 X147.89214 Y152.41598 Z60.92876 E1.72045 F2400.00000
G1 X107.77003 Y151.72014 Z60.95026 E1.32423 F2400.00000
G1 X108.67486 Y99.59304 Z60.97821 E1.72045 F2400.00000
G1 X124.79542 Y99.87345 Z60.98685 E0.53206 F2400.00000
G1 X148.79598 Y100.28888 Z60.99971 E0.79214 F2400.00000
G1 X149.18201 Y99.91600 Z61.00000 E0.01771 F2400.00000
G1 X149.30099 Y99.91800 Z61.00000 E0.00383 F2400.00000
; Layers: 618
G0 X149.30099 Y99.91800 Z61.00000 F2400.00000
G1 X148.38300 Y152.80400 Z61.02828 E1.74550 F2400.00000
G1 X107.26200 Y152.09100 Z61.05026 E1.35720 F2400.00000
G1 X108.17900 Y99.20500 Z61.07854 E1.74550 F2400.00000
G1 X124.97200 Y99.49700 Z61.08752 E0.55425 F2400.00000
G1 X149.30099 Y99.91800 Z61.10053 E0.80298 F2400.00000
G1 X148.91497 Y100.29088 Z61.10081 E0.01771 F2400.00000
G1 X148.01014 Y152.41798 Z61.12868 E1.72045 F2400.00000
G1 X107.64802 Y151.71814 Z61.15026 E1.33215 F2400.00000
G1 X108.55186 Y99.59104 Z61.17813 E1.72045 F2400.00000
G1 X124.96542 Y99.87644 Z61.18691 E0.54173 F2400.00000
G1 X148.91497 Y100.29088 Z61.19971 E0.79045 F2400.00000
G1 X149.30099 Y99.91800 Z61.20000 E0.01771 F2400.00000
G1 X149.41901 Y99.92100 Z61.20000 E0.00380 F2400.00000
; Layers: 619
G0 X149.41901 Y99.92100 Z61.20000 F2400.00000
G1 X148.50101 Y152.80701 Z61.22821 E1.74550 F2400.00000
G1 X107.14000 Y152.08900 Z61.25026 E1.36512 F2400.00000
G1 X108.05700 Y99.20300 Z61.27847 E1.74550 F2400.00000
G1 X125.14300 Y99.49900 Z61.28758 E0.56392 F2400.00000
G1 X149.41901 Y99.92100 Z61.30052 E0.80123 F2400.00000
G1 X149.03298 Y100.29384 Z61.30081 E0.01771 F2400.00000
G1 X148.12815 Y152.42098 Z61.32861 E1.72045 F2400.00000
G1 X107.52602 Y151.71615 Z61.35026 E1.34007 F2400.00000
G1 X108.42986 Y99.58902 Z61.37806 E1.72045 F2400.00000
G1 X125.13641 Y99.87844 Z61.38697 E0.55140 F2400.00000
G1 X149.03298 Y100.29384 Z61.39972 E0.78871 F2400.00000
G1 X149.41901 Y99.92100 Z61.40000 E0.01771 F2400.00000
G1 X149.53700 Y99.92300 Z61.40000 E0.00380 F2400.00000
; Layers: 620
G0 X149.53700 Y99.92300 Z61.40000 F2400.00000
G1 X148.61900 Y152.80901 Z61.42813 E1.74550 F2400.00000
G1 X107.01800 Y152.08701 Z61.45026 E1.37304 F2400.00000
G1 X107.93500 Y99.20100 Z61.47839 E1.74550 F2400.00000
G1 X125.31300 Y99.50200 Z61.48763 E0.57356 F2400.00000
G1 X149.53700 Y99.92300 Z61.50052 E0.79951 F2400.00000
G1 X149.15097 Y100.29584 Z61.50081 E0.01771 F2400.00000
G1 X148.24615 Y152.42298 Z61.52853 E1.72045 F2400.00000
G1 X107.40402 Y151.71415 Z61.55026 E1.34799 F2400.00000
G1 X108.30786 Y99.58701 Z61.57799 E1.72045 F2400.00000
G1 X125.30642 Y99.88144 Z61.58703 E0.56104 F2400.00000
G1 X149.15097 Y100.29584 Z61.59971 E0.78699 F2400.00000
G1 X149.53700 Y99.92300 Z61.60000 E0.01771 F2400.00000
G1 X149.65500 Y99.92500 Z61.60000 E0.00380 F2400.00000
; Layers: 621
G0 X149.65500 Y99.92500 Z61.60000 F2400.00000
G1 X148.73700 Y152.81100 Z61.62806 E1.74550 F2400.00000
G1 X106.89600 Y152.08501 Z61.65026 E1.38096 F2400.00000
G1 X107.81300 Y99.19900 Z61.67832 E1.74550 F2400.00000
G1 X125.48300 Y99.50500 Z61.68769 E0.58320 F2400.00000
G1 X149.65500 Y99.92500 Z61.70052 E0.79780 F2400.00000
G1 X149.26897 Y100.29785 Z61.70080 E0.01771 F2400.00000
G1 X148.36414 Y152.42498 Z61.72846 E1.72045 F2400.00000
G1 X107.28203 Y151.71215 Z61.75026 E1.35591 F2400.00000
G1 X108.18587 Y99.58501 Z61.77792 E1.72045 F2400.00000
G1 X125.47642 Y99.88444 Z61.78709 E0.57067 F2400.00000
G1 X149.26897 Y100.29785 Z61.79971 E0.78527 F2400.00000
G1 X149.65500 Y99.92500 Z61.80000 E0.01771 F2400.00000
G1 X149.77299 Y99.92700 Z61.80000 E0.00380 F2400.00000
; Layers: 622
G0 X149.77299 Y99.92700 Z61.80000 F2400.00000
G1 X148.85600 Y152.81300 Z61.82799 E1.74550 F2400.00000
G1 X106.77400 Y152.08299 Z61.85026 E1.38892 F2400.00000
G1 X107.69100 Y99.19700 Z61.87825 E1.74550 F2400.00000
G1 X125.65300 Y99.50800 Z61.88775 E0.59283 F2400.00000
G1 X149.77299 Y99.92700 Z61.90052 E0.79608 F2400.00000
G1 X149.38697 Y100.29985 Z61.90080 E0.01771 F2400.00000
G1 X148.48314 Y152.42698 Z61.92839 E1.72045 F2400.00000
G1 X107.16002 Y151.71013 Z61.95026 E1.36387 F2400.00000
G1 X108.06387 Y99.58301 Z61.97785 E1.72045 F2400.00000
G1 X125.64642 Y99.88745 Z61.98715 E0.58031 F2400.00000
G1 X149.38697 Y100.29985 Z61.99972 E0.78356 F2400.00000
G1 X149.77299 Y99.92700 Z62.00000 E0.01771 F2400.00000
G1 X149.89101 Y99.92900 Z62.00000 E0.00380 F2400.00000
; Layers: 623
G0 X149.89101 Y99.92900 Z62.00000 F2400.00000
G1 X148.97400 Y152.81500 Z62.02792 E1.74550 F2400.00000
G1 X106.65200 Y152.08099 Z62.05026 E1.39684 F2400.00000
G1 X107.56900 Y99.19500 Z62.07818 E1.74550 F2400.00000
G1 X125.82300 Y99.51100 Z62.08781 E0.60247 F2400.00000
G1 X149.89101 Y99.92900 Z62.10052 E0.79436 F2400.00000
G1 X149.50498 Y100.30185 Z62.10080 E0.01771 F2400.00000
G1 X148.60114 Y152.42898 Z62.12832 E1.72045 F2400.00000
G1 X107.03802 Y151.70813 Z62.15026 E1.37179 F2400.00000
G1 X107.94186 Y99.58101 Z62.17778 E1.72045 F2400.00000
G1 X125.81642 Y99.89044 Z62.18721 E0.58995 F2400.00000
G1 X149.50498 Y100.30185 Z62.19972 E0.78184 F2400.00000
G1 X149.89101 Y99.92900 Z62.20000 E0.01771 F2400.00000
G1 X150.00900 Y99.93100 Z62.20000 E0.00380 F2400.00000
; Layers: 624
G0 X150.00900 Y99.93100 Z62.20000 F2400.00000
G1 X149.09200 Y152.81700 Z62.22785 E1.74550 F2400.00000
G1 X106.52900 Y152.07899 Z62.25026 E1.40479 F2400.00000
G1 X107.44700 Y99.19300 Z62.27811 E1.74550 F2400.00000
G1 X125.99400 Y99.51400 Z62.28787 E0.61214 F2400.00000
G1 X150.00900 Y99.93100 Z62.30052 E0.79261 F2400.00000
G1 X149.62298 Y100.30385 Z62.30080 E0.01771 F2400.00000
G1 X148.71913 Y152.43098 Z62.32825 E1.72045 F2400.00000
G1 X106.91503 Y151.70613 Z62.35026 E1.37974 F2400.00000
G1 X107.81986 Y99.57901 Z62.37771 E1.72045 F2400.00000
G1 X125.98743 Y99.89344 Z62.38727 E0.59962 F2400.00000
G1 X149.62298 Y100.30385 Z62.39972 E0.78009 F2400.00000
G1 X150.00900 Y99.93100 Z62.40000 E0.01771 F2400.00000
; --- Helical -> LbL Transition Wedge (extrude 1 -> 0) ---
G1 X149.09200 Y152.81700 Z62.40000 E1.50247 F2400.00000
G1 X106.52900 Y152.07899 Z62.40000 E1.05178 F2400.00000
G1 X107.44700 Y99.19300 Z62.40000 E1.06383 F2400.00000
G1 X125.99400 Y99.51400 Z62.40000 E0.34319 F2400.00000
G1 X150.00900 Y99.93100 Z62.40000 E0.39426 F2400.00000
G1 X149.62298 Y100.30385 Z62.40000 E0.00878 F2400.00000
G1 X148.71913 Y152.43098 Z62.40000 E0.61724 F2400.00000
G1 X106.91503 Y151.70613 Z62.40000 E0.34315 F2400.00000
G1 X107.81986 Y99.57901 Z62.40000 E0.19178 F2400.00000
G1 X125.98743 Y99.89344 Z62.40000 E0.03816 F2400.00000
G1 X149.62298 Y100.30385 Z62.40000 E0.00110 F2400.00000
G0 X150.00900 Y99.93100 Z62.40000 F2400.00000
G1 X150.12700 Y99.93300 Z62.40000 E0.00380 F2400.00000
; Layers: 625
; --- Pre-Floor Helical Wall Cap ---
G0 X150.12700 Y99.93300 Z62.60000 F20000.00000
G0 X150.12700 Y99.93300 Z62.60000 F2400.00000
G1 X149.21001 Y152.81900 Z62.60000 E1.74550 F2400.00000
G1 X106.40700 Y152.07600 Z62.60000 E1.41271 F2400.00000
G1 X107.32500 Y99.19000 Z62.60000 E1.74550 F2400.00000
G1 X126.16400 Y99.51700 Z62.60000 E0.62178 F2400.00000
G1 X150.12700 Y99.93300 Z62.60000 E0.79090 F2400.00000
G1 X149.74098 Y100.30585 Z62.60000 E0.01771 F2400.00000
G1 X148.83714 Y152.43297 Z62.60000 E1.72045 F2400.00000
G1 X106.79303 Y151.70315 Z62.60000 E1.38766 F2400.00000
G1 X107.69785 Y99.57603 Z62.60000 E1.72045 F2400.00000
G1 X126.15741 Y99.89644 Z62.60000 E0.60926 F2400.00000
G1 X149.74098 Y100.30585 Z62.60000 E0.77837 F2400.00000
G1 X150.12700 Y99.93300 Z62.60000 E0.01771 F2400.00000
G0 X150.12700 Y99.93300 Z62.60000 F2400.00000
G1 X150.24500 Y99.93500 Z62.60000 E0.00380 F2400.00000
G0 X150.24500 Y99.93500 Z62.80000 F20000.00000
G0 X149.43216 Y100.60414 Z62.80000 F20000.00000
G0 X149.43216 Y100.60414 Z62.60000 F20000.00000
G0 X149.43216 Y100.60414 Z62.60000 F20000.00000
G1 X148.53885 Y152.12415 Z62.60000 E1.70042 F1800.00000
G1 X107.10185 Y151.40486 Z62.60000 E1.36763 F1800.00000
G1 X107.99614 Y99.88485 Z62.60000 E1.70042 F1800.00000
G1 X126.15215 Y100.20000 Z62.60000 E0.59924 F1800.00000
G1 X149.43216 Y100.60414 Z62.60000 E0.76836 F1800.00000
G0 X149.43216 Y100.60414 Z62.60000 F20000.00000
G1 X149.08474 Y100.93971 Z62.60000 E0.01594 F1800.00000
G1 X148.20327 Y151.77672 Z62.60000 E1.67787 F1800.00000
G1 X107.44928 Y151.06929 Z62.60000 E1.34508 F1800.00000
G1 X108.33171 Y100.23228 Z62.60000 E1.67787 F1800.00000
G1 X126.14622 Y100.54149 Z62.60000 E0.58797 F1800.00000
G1 X149.08474 Y100.93971 Z62.60000 E0.75709 F1800.00000
G0 X149.08474 Y100.93971 Z62.60000 F20000.00000
G1 X148.73732 Y101.27528 Z62.60000 E0.01594 F1800.00000
G1 X147.86770 Y151.42929 Z62.60000 E1.65533 F1800.00000
G1 X107.79670 Y150.73372 Z62.60000 E1.32254 F1800.00000
G1 X108.66728 Y100.57971 Z62.60000 E1.65533 F1800.00000
G1 X126.14029 Y100.88299 Z62.60000 E0.57670 F1800.00000
G1 X148.73732 Y101.27528 Z62.60000 E0.74581 F1800.00000
G0 X148.73732 Y101.27528 Z62.60000 F20000.00000
G1 X148.38990 Y101.61085 Z62.60000 E0.01594 F1800.00000
G1 X147.53212 Y151.08187 Z62.60000 E1.63279 F1800.00000
G1 X108.14413 Y150.39815 Z62.60000 E1.30000 F1800.00000
G1 X109.00285 Y100.92713 Z62.60000 E1.63279 F1800.00000
G1 X126.13436 Y101.22449 Z62.60000 E0.56543 F1800.00000
G1 X148.38990 Y101.61085 Z62.60000 E0.73454 F1800.00000
G0 X148.38990 Y101.61085 Z62.60000 F20000.00000
G1 X148.04248 Y101.94642 Z62.60000 E0.01594 F1700.00000
G1 X147.19654 Y150.73444 Z62.60000 E1.61025 F1700.00000
G1 X108.49156 Y150.06258 Z62.60000 E1.27746 F1700.00000
G1 X109.33842 Y101.27456 Z62.60000 E1.61025 F1700.00000
G1 X126.12843 Y101.56599 Z62.60000 E0.55415 F1700.00000
G1 X148.04248 Y101.94642 Z62.60000 E0.72327 F1700.00000
G0 X148.04248 Y101.94642 Z62.60000 F20000.00000
G1 X147.69506 Y102.28199 Z62.60000 E0.01594 F1700.00000
G1 X146.86097 Y150.38701 Z62.60000 E1.58770 F1700.00000
G1 X108.83898 Y149.72701 Z62.60000 E1.25491 F1700.00000
G1 X109.67399 Y101.62198 Z62.60000 E1.58770 F1700.00000
G1 X126.12251 Y101.90749 Z62.60000 E0.54288 F1700.00000
G1 X147.69506 Y102.28199 Z62.60000 E0.71200 F1700.00000
G0 X147.69506 Y102.28199 Z62.60000 F20000.00000
G1 X147.34764 Y102.61756 Z62.60000 E0.01594 F1700.00000
G1 X146.52539 Y150.03959 Z62.60000 E1.56516 F1700.00000
G1 X109.18641 Y149.39144 Z62.60000 E1.23237 F1700.00000
G1 X110.00956 Y101.96941 Z62.60000 E1.56516 F1700.00000
G1 X126.11658 Y102.24899 Z62.60000 E0.53161 F1700.00000
G1 X147.34764 Y102.61756 Z62.60000 E0.70073 F1700.00000
G0 X147.34764 Y102.61756 Z62.60000 F20000.00000
G1 X147.00022 Y102.95313 Z62.60000 E0.01594 F1700.00000
G1 X146.18981 Y149.69216 Z62.60000 E1.54262 F1700.00000
G1 X109.53383 Y149.05587 Z62.60000 E1.20983 F1700.00000
G1 X110.34513 Y102.31684 Z62.60000 E1.54262 F1700.00000
G1 X126.11065 Y102.59049 Z62.60000 E0.52034 F1700.00000
G1 X147.00022 Y102.95313 Z62.60000 E0.68946 F1700.00000
G0 X147.00022 Y102.95313 Z62.60000 F20000.00000
G1 X146.65280 Y103.28870 Z62.60000 E0.01594 F1700.00000
G1 X145.85423 Y149.34473 Z62.60000 E1.52008 F1700.00000
G1 X109.88126 Y148.72030 Z62.60000 E1.18729 F1700.00000
G1 X110.68070 Y102.66426 Z62.60000 E1.52008 F1700.00000
G1 X126.10472 Y102.93198 Z62.60000 E0.50907 F1700.00000
G1 X146.65280 Y103.28870 Z62.60000 E0.67819 F1700.00000
G0 X146.65280 Y103.28870 Z62.60000 F20000.00000
G1 X146.30538 Y103.62427 Z62.60000 E0.01594 F1700.00000
G1 X145.51866 Y148.99731 Z62.60000 E1.49754 F1700.00000
G1 X110.22869 Y148.38473 Z62.60000 E1.16474 F1700.00000
G1 X111.01628 Y103.01169 Z62.60000 E1.49754 F1700.00000
G1 X126.09879 Y103.27348 Z62.60000 E0.49780 F1700.00000
G1 X146.30538 Y103.62427 Z62.60000 E0.66692 F1700.00000
G0 X146.30538 Y103.62427 Z62.60000 F20000.00000
G1 X145.95796 Y103.95984 Z62.60000 E0.01594 F1700.00000
G1 X145.18308 Y148.64988 Z62.60000 E1.47499 F1700.00000
G1 X110.57611 Y148.04916 Z62.60000 E1.14220 F1700.00000
G1 X111.35185 Y103.35912 Z62.60000 E1.47499 F1700.00000
G1 X126.09287 Y103.61498 Z62.60000 E0.48653 F1700.00000
G1 X145.95796 Y103.95984 Z62.60000 E0.65565 F1700.00000
G0 X145.95796 Y103.95984 Z62.60000 F20000.00000
G1 X145.61054 Y104.29541 Z62.60000 E0.01594 F1600.00000
G1 X144.84750 Y148.30245 Z62.60000 E1.45245 F1600.00000
G1 X110.92354 Y147.71359 Z62.60000 E1.11966 F1600.00000
G1 X111.68742 Y103.70654 Z62.60000 E1.45245 F1600.00000
G1 X126.08694 Y103.95648 Z62.60000 E0.47526 F1600.00000
G1 X145.61054 Y104.29541 Z62.60000 E0.64438 F1600.00000
G0 X145.61054 Y104.29541 Z62.60000 F20000.00000
G1 X145.26312 Y104.63098 Z62.60000 E0.01594 F1600.00000
G1 X144.51192 Y147.95503 Z62.60000 E1.42991 F1600.00000
G1 X111.27097 Y147.37801 Z62.60000 E1.09712 F1600.00000
G1 X112.02299 Y104.05397 Z62.60000 E1.42991 F1600.00000
G1 X126.08101 Y104.29798 Z62.60000 E0.46398 F1600.00000
G1 X145.26312 Y104.63098 Z62.60000 E0.63311 F1600.00000
G0 X145.26312 Y104.63098 Z62.60000 F20000.00000
G1 X144.91570 Y104.96655 Z62.60000 E0.01594 F1600.00000
G1 X144.17635 Y147.60760 Z62.60000 E1.40737 F1600.00000
G1 X111.61839 Y147.04244 Z62.60000 E1.07457 F1600.00000
G1 X112.35856 Y104.40139 Z62.60000 E1.40737 F1600.00000
G1 X126.07508 Y104.63948 Z62.60000 E0.45271 F1600.00000
G1 X144.91570 Y104.96655 Z62.60000 E0.62183 F1600.00000
G0 X144.91570 Y104.96655 Z62.60000 F20000.00000
G1 X144.56828 Y105.30212 Z62.60000 E0.01594 F1600.00000
G1 X143.84077 Y147.26018 Z62.60000 E1.38482 F1600.00000
G1 X111.96582 Y146.70687 Z62.60000 E1.05203 F1600.00000
G1 X112.69413 Y104.74882 Z62.60000 E1.38482 F1600.00000
G1 X126.06915 Y104.98098 Z62.60000 E0.44144 F1600.00000
G1 X144.56828 Y105.30212 Z62.60000 E0.61056 F1600.00000
G0 X144.56828 Y105.30212 Z62.60000 F20000.00000
G1 X144.22086 Y105.63769 Z62.60000 E0.01594 F1600.00000
G1 X143.50519 Y146.91275 Z62.60000 E1.36228 F1600.00000
G1 X112.31324 Y146.37130 Z62.60000 E1.02949 F1600.00000
G1 X113.02970 Y105.09625 Z62.60000 E1.36228 F1600.00000
G1 X126.06323 Y105.32247 Z62.60000 E0.43017 F1600.00000
G1 X144.22086 Y105.63769 Z62.60000 E0.59929 F1600.00000
G0 X144.22086 Y105.63769 Z62.60000 F20000.00000
G1 X143.87344 Y105.97326 Z62.60000 E0.01594 F1600.00000
G1 X143.16962 Y146.56532 Z62.60000 E1.33974 F1600.00000
G1 X112.66067 Y146.03573 Z62.60000 E1.00695 F1600.00000
G1 X113.36527 Y105.44367 Z62.60000 E1.33974 F1600.00000
G1 X126.05730 Y105.66397 Z62.60000 E0.41890 F1600.00000
G1 X143.87344 Y105.97326 Z62.60000 E0.58802 F1600.00000
G0 X143.87344 Y105.97326 Z62.60000 F20000.00000
G1 X143.52602 Y106.30883 Z62.60000 E0.01594 F1600.00000
G1 X142.83404 Y146.21790 Z62.60000 E1.31720 F1600.00000
G1 X113.00810 Y145.70016 Z62.60000 E0.98440 F1600.00000
G1 X113.70084 Y105.79110 Z62.60000 E1.31720 F1600.00000
G1 X126.05137 Y106.00547 Z62.60000 E0.40763 F1600.00000
G1 X143.52602 Y106.30883 Z62.60000 E0.57675 F1600.00000
G0 X143.52602 Y106.30883 Z62.60000 F20000.00000
G1 X143.17860 Y106.64440 Z62.60000 E0.01594 F1500.00000
G1 X142.49846 Y145.87047 Z62.60000 E1.29465 F1500.00000
G1 X113.35552 Y145.36459 Z62.60000 E0.96186 F1500.00000
G1 X114.03641 Y106.13852 Z62.60000 E1.29466 F1500.00000
G1 X126.04544 Y106.34697 Z62.60000 E0.39636 F1500.00000
G1 X143.17860 Y106.64440 Z62.60000 E0.56548 F1500.00000
G0 X143.17860 Y106.64440 Z62.60000 F20000.00000
G1 X142.83118 Y106.97997 Z62.60000 E0.01594 F1500.00000
G1 X142.16288 Y145.52304 Z62.60000 E1.27211 F1500.00000
G1 X113.70295 Y145.02902 Z62.60000 E0.93932 F1500.00000
G1 X114.37198 Y106.48595 Z62.60000 E1.27211 F1500.00000
G1 X126.03951 Y106.68847 Z62.60000 E0.38509 F1500.00000
G1 X142.83118 Y106.97997 Z62.60000 E0.55421 F1500.00000
G0 X142.83118 Y106.97997 Z62.60000 F20000.00000
G1 X142.48376 Y107.31554 Z62.60000 E0.01594 F1500.00000
G1 X141.82731 Y145.17562 Z62.60000 E1.24957 F1500.00000
G1 X114.05038 Y144.69345 Z62.60000 E0.91678 F1500.00000
G1 X114.70755 Y106.83338 Z62.60000 E1.24957 F1500.00000
G1 X126.03359 Y107.02997 Z62.60000 E0.37382 F1500.00000
G1 X142.48376 Y107.31554 Z62.60000 E0.54294 F1500.00000
G0 X142.48376 Y107.31554 Z62.60000 F20000.00000
G1 X142.13634 Y107.65111 Z62.60000 E0.01594 F1500.00000
G1 X141.49173 Y144.82819 Z62.60000 E1.22703 F1500.00000
G1 X114.39780 Y144.35788 Z62.60000 E0.89423 F1500.00000
G1 X115.04313 Y107.18080 Z62.60000 E1.22703 F1500.00000
G1 X126.02766 Y107.37147 Z62.60000 E0.36254 F1500.00000
G1 X142.13634 Y107.65111 Z62.60000 E0.53167 F1500.00000
G0 X142.13634 Y107.65111 Z62.60000 F20000.00000
G1 X141.78892 Y107.98668 Z62.60000 E0.01594 F1500.00000
G1 X141.15615 Y144.48076 Z62.60000 E1.20449 F1500.00000
G1 X114.74523 Y144.02231 Z62.60000 E0.87169 F1500.00000
G1 X115.37870 Y107.52823 Z62.60000 E1.20449 F1500.00000
G1 X126.02173 Y107.71296 Z62.60000 E0.35127 F1500.00000
G1 X141.78892 Y107.98668 Z62.60000 E0.52040 F1500.00000
G0 X141.78892 Y107.98668 Z62.60000 F20000.00000
G1 X141.44150 Y108.32225 Z62.60000 E0.01594 F1500.00000
G1 X140.82057 Y144.13334 Z62.60000 E1.18194 F1500.00000
G1 X115.09266 Y143.68674 Z62.60000 E0.84915 F1500.00000
G1 X115.71427 Y107.87565 Z62.60000 E1.18194 F1500.00000
G1 X126.01580 Y108.05446 Z62.60000 E0.34000 F1500.00000
G1 X141.44150 Y108.32225 Z62.60000 E0.50912 F1500.00000
G0 X141.44150 Y108.32225 Z62.60000 F20000.00000
G1 X141.09408 Y108.65782 Z62.60000 E0.01594 F1500.00000
G1 X140.48500 Y143.78591 Z62.60000 E1.15940 F1500.00000
G1 X115.44008 Y143.35117 Z62.60000 E0.82661 F1500.00000
G1 X116.04984 Y108.22308 Z62.60000 E1.15940 F1500.00000
G1 X126.00987 Y108.39596 Z62.60000 E0.32873 F1500.00000
G1 X141.09408 Y108.65782 Z62.60000 E0.49785 F1500.00000
G0 X141.09408 Y108.65782 Z62.60000 F20000.00000
G1 X140.74666 Y108.99339 Z62.60000 E0.01594 F1400.00000
G1 X140.14942 Y143.43848 Z62.60000 E1.13686 F1400.00000
G1 X115.78751 Y143.01560 Z62.60000 E0.80406 F1400.00000
G1 X116.38541 Y108.57051 Z62.60000 E1.13686 F1400.00000
G1 X126.00395 Y108.73746 Z62.60000 E0.31746 F1400.00000
G1 X140.74666 Y108.99339 Z62.60000 E0.48658 F1400.00000
G0 X140.74666 Y108.99339 Z62.60000 F20000.00000
G1 X140.39924 Y109.32896 Z62.60000 E0.01594 F1400.00000
G1 X139.81384 Y143.09106 Z62.60000 E1.11432 F1400.00000
G1 X116.13493 Y142.68003 Z62.60000 E0.78152 F1400.00000
G1 X116.72098 Y108.91793 Z62.60000 E1.11432 F1400.00000
G1 X125.99802 Y109.07896 Z62.60000 E0.30619 F1400.00000
G1 X140.39924 Y109.32896 Z62.60000 E0.47531 F1400.00000
G0 X140.39924 Y109.32896 Z62.60000 F20000.00000
G1 X140.05182 Y109.66453 Z62.60000 E0.01594 F1400.00000
G1 X139.47827 Y142.74363 Z62.60000 E1.09177 F1400.00000
G1 X116.48236 Y142.34446 Z62.60000 E0.75898 F1400.00000
G1 X117.05655 Y109.26536 Z62.60000 E1.09177 F1400.00000
G1 X125.99209 Y109.42046 Z62.60000 E0.29492 F1400.00000
G1 X140.05182 Y109.66453 Z62.60000 E0.46404 F1400.00000
G0 X140.05182 Y109.66453 Z62.60000 F20000.00000
G1 X139.70440 Y110.00011 Z62.60000 E0.01594 F1400.00000
G1 X139.14269 Y142.39620 Z62.60000 E1.06923 F1400.00000
G1 X116.82979 Y142.00888 Z62.60000 E0.73644 F1400.00000
G1 X117.39212 Y109.61278 Z62.60000 E1.06923 F1400.00000
G1 X125.98616 Y109.76195 Z62.60000 E0.28365 F1400.00000
G1 X139.70440 Y110.00011 Z62.60000 E0.45277 F1400.00000
G0 X139.70440 Y110.00011 Z62.60000 F20000.00000
G1 X139.35699 Y110.33568 Z62.60000 E0.01594 F1400.00000
G1 X138.80711 Y142.04878 Z62.60000 E1.04669 F1400.00000
G1 X117.17721 Y141.67331 Z62.60000 E0.71389 F1400.00000
G1 X117.72769 Y109.96021 Z62.60000 E1.04669 F1400.00000
G1 X125.98023 Y110.10345 Z62.60000 E0.27237 F1400.00000
G1 X139.35699 Y110.33568 Z62.60000 E0.44150 F1400.00000
G0 X139.35699 Y110.33568 Z62.60000 F20000.00000
G1 X139.00957 Y110.67125 Z62.60000 E0.01594 F1400.00000
G1 X138.47153 Y141.70135 Z62.60000 E1.02415 F1400.00000
G1 X117.52464 Y141.33774 Z62.60000 E0.69135 F1400.00000
G1 X118.06326 Y110.30764 Z62.60000 E1.02415 F1400.00000
G1 X125.97431 Y110.44495 Z62.60000 E0.26110 F1400.00000
G1 X139.00957 Y110.67125 Z62.60000 E0.43023 F1400.00000
G0 X139.00957 Y110.67125 Z62.60000 F20000.00000
G1 X138.66215 Y111.00682 Z62.60000 E0.01594 F1400.00000
G1 X138.13596 Y141.35392 Z62.60000 E1.00161 F1400.00000
G1 X117.87207 Y141.00217 Z62.60000 E0.66881 F1400.00000
G1 X118.39883 Y110.65506 Z62.60000 E1.00161 F1400.00000
G1 X125.96838 Y110.78645 Z62.60000 E0.24983 F1400.00000
G1 X138.66215 Y111.00682 Z62.60000 E0.41896 F1400.00000
G0 X138.66215 Y111.00682 Z62.60000 F20000.00000
G1 X138.31473 Y111.34239 Z62.60000 E0.01594 F1300.00000
G1 X137.80038 Y141.00650 Z62.60000 E0.97906 F1300.00000
G1 X118.21949 Y140.66660 Z62.60000 E0.64627 F1300.00000
G1 X118.73440 Y111.00249 Z62.60000 E0.97906 F1300.00000
G1 X125.96245 Y111.12795 Z62.60000 E0.23856 F1300.00000
G1 X138.31473 Y111.34239 Z62.60000 E0.40769 F1300.00000
G0 X138.31473 Y111.34239 Z62.60000 F20000.00000
G1 X137.96731 Y111.67796 Z62.60000 E0.01594 F1300.00000
G1 X137.46480 Y140.65907 Z62.60000 E0.95652 F1300.00000
G1 X118.56692 Y140.33103 Z62.60000 E0.62372 F1300.00000
G1 X119.06998 Y111.34992 Z62.60000 E0.95652 F1300.00000
G1 X125.95652 Y111.46945 Z62.60000 E0.22729 F1300.00000
G1 X137.96731 Y111.67796 Z62.60000 E0.39642 F1300.00000
G0 X137.96731 Y111.67796 Z62.60000 F20000.00000
G1 X137.61989 Y112.01353 Z62.60000 E0.01594 F1300.00000
G1 X137.12922 Y140.31164 Z62.60000 E0.93398 F1300.00000
G1 X118.91434 Y139.99546 Z62.60000 E0.60118 F1300.00000
G1 X119.40555 Y111.69734 Z62.60000 E0.93398 F1300.00000
G1 X125.95059 Y111.81095 Z62.60000 E0.21602 F1300.00000
G1 X137.61989 Y112.01353 Z62.60000 E0.38514 F1300.00000
G0 X137.61989 Y112.01353 Z62.60000 F20000.00000
G1 X137.27247 Y112.34910 Z62.60000 E0.01594 F1300.00000
G1 X136.79365 Y139.96422 Z62.60000 E0.91144 F1300.00000
G1 X119.26177 Y139.65989 Z62.60000 E0.57864 F1300.00000
G1 X119.74112 Y112.04477 Z62.60000 E0.91144 F1300.00000
G1 X125.94467 Y112.15244 Z62.60000 E0.20475 F1300.00000
G1 X137.27247 Y112.34910 Z62.60000 E0.37387 F1300.00000
G0 X137.27247 Y112.34910 Z62.60000 F20000.00000
G1 X136.92505 Y112.68467 Z62.60000 E0.01594 F1300.00000
G1 X136.45807 Y139.61679 Z62.60000 E0.88889 F1300.00000
G1 X119.60920 Y139.32432 Z62.60000 E0.55610 F1300.00000
G1 X120.07669 Y112.39219 Z62.60000 E0.88889 F1300.00000
G1 X125.93874 Y112.49394 Z62.60000 E0.19348 F1300.00000
G1 X136.92505 Y112.68467 Z62.60000 E0.36260 F1300.00000
G0 X136.92505 Y112.68467 Z62.60000 F20000.00000
G1 X136.57763 Y113.02024 Z62.60000 E0.01594 F1300.00000
G1 X136.12249 Y139.26936 Z62.60000 E0.86635 F1300.00000
G1 X119.95662 Y138.98875 Z62.60000 E0.53355 F1300.00000
G1 X120.41226 Y112.73962 Z62.60000 E0.86635 F1300.00000
G1 X125.93281 Y112.83544 Z62.60000 E0.18221 F1300.00000
G1 X136.57763 Y113.02024 Z62.60000 E0.35133 F1300.00000
G0 X136.57763 Y113.02024 Z62.60000 F20000.00000
G1 X136.23021 Y113.35581 Z62.60000 E0.01594 F1300.00000
G1 X135.78691 Y138.92194 Z62.60000 E0.84381 F1300.00000
G1 X120.30405 Y138.65318 Z62.60000 E0.51101 F1300.00000
G1 X120.74783 Y113.08705 Z62.60000 E0.84381 F1300.00000
G1 X125.92688 Y113.17694 Z62.60000 E0.17093 F1300.00000
G1 X136.23021 Y113.35581 Z62.60000 E0.34006 F1300.00000
G0 X136.23021 Y113.35581 Z62.60000 F20000.00000
G1 X135.88279 Y113.69138 Z62.60000 E0.01594 F1200.00000
G1 X135.45134 Y138.57451 Z62.60000 E0.82127 F1200.00000
G1 X120.65148 Y138.31761 Z62.60000 E0.48847 F1200.00000
G1 X121.08340 Y113.43447 Z62.60000 E0.82127 F1200.00000
G1 X125.92095 Y113.51844 Z62.60000 E0.15966 F1200.00000
G1 X135.88279 Y113.69138 Z62.60000 E0.32879 F1200.00000
G0 X135.88279 Y113.69138 Z62.60000 F20000.00000
G1 X135.53537 Y114.02695 Z62.60000 E0.01594 F1200.00000
G1 X135.11576 Y138.22708 Z62.60000 E0.79872 F1200.00000
G1 X120.99890 Y137.98204 Z62.60000 E0.46593 F1200.00000
G1 X121.41897 Y113.78190 Z62.60000 E0.79872 F1200.00000
G1 X125.91503 Y113.85994 Z62.60000 E0.14839 F1200.00000
G1 X135.53537 Y114.02695 Z62.60000 E0.31752 F1200.00000
G0 X135.53537 Y114.02695 Z62.60000 F20000.00000
G1 X135.18795 Y114.36252 Z62.60000 E0.01594 F1200.00000
G1 X134.78018 Y137.87966 Z62.60000 E0.77618 F1200.00000
G1 X121.34633 Y137.64647 Z62.60000 E0.44338 F1200.00000
G1 X121.75454 Y114.12932 Z62.60000 E0.77618 F1200.00000
G1 X125.90910 Y114.20144 Z62.60000 E0.13712 F1200.00000
G1 X135.18795 Y114.36252 Z62.60000 E0.30625 F1200.00000
G0 X135.18795 Y114.36252 Z62.60000 F20000.00000
G1 X134.84053 Y114.69809 Z62.60000 E0.01594 F1200.00000
G1 X134.44461 Y137.53223 Z62.60000 E0.75364 F1200.00000
G1 X121.69376 Y137.31090 Z62.60000 E0.42084 F1200.00000
G1 X122.09011 Y114.47675 Z62.60000 E0.75364 F1200.00000
G1 X125.90317 Y114.54293 Z62.60000 E0.12585 F1200.00000
G1 X134.84053 Y114.69809 Z62.60000 E0.29498 F1200.00000
G0 X134.84053 Y114.69809 Z62.60000 F20000.00000
G1 X134.49311 Y115.03366 Z62.60000 E0.01594 F1200.00000
G1 X134.10903 Y137.18480 Z62.60000 E0.73110 F1200.00000
G1 X122.04118 Y136.97532 Z62.60000 E0.39830 F1200.00000
G1 X122.42568 Y114.82418 Z62.60000 E0.73110 F1200.00000
G1 X125.89724 Y114.88443 Z62.60000 E0.11458 F1200.00000
G1 X134.49311 Y115.03366 Z62.60000 E0.28371 F1200.00000
G0 X134.49311 Y115.03366 Z62.60000 F20000.00000
G1 X134.14569 Y115.36923 Z62.60000 E0.01594 F1200.00000
G1 X133.77345 Y136.83738 Z62.60000 E0.70856 F1200.00000
G1 X122.38861 Y136.63975 Z62.60000 E0.37576 F1200.00000
G1 X122.76125 Y115.17160 Z62.60000 E0.70856 F1200.00000
G1 X125.89131 Y115.22593 Z62.60000 E0.10331 F1200.00000
G1 X134.14569 Y115.36923 Z62.60000 E0.27244 F1200.00000
G0 X134.14569 Y115.36923 Z62.60000 F20000.00000
G1 X133.79827 Y115.70480 Z62.60000 E0.01594 F1200.00000
G1 X133.43787 Y136.48995 Z62.60000 E0.68601 F1200.00000
G1 X122.73603 Y136.30418 Z62.60000 E0.35321 F1200.00000
G1 X123.09682 Y115.51903 Z62.60000 E0.68601 F1200.00000
G1 X125.88539 Y115.56743 Z62.60000 E0.09204 F1200.00000
G1 X133.79827 Y115.70480 Z62.60000 E0.26116 F1200.00000
G0 X133.79827 Y115.70480 Z62.60000 F20000.00000
G1 X133.45085 Y116.04037 Z62.60000 E0.01594 F1100.00000
G1 X133.10230 Y136.14252 Z62.60000 E0.66347 F1100.00000
G1 X123.08346 Y135.96861 Z62.60000 E0.33067 F1100.00000
G1 X123.43240 Y115.86645 Z62.60000 E0.66347 F1100.00000
G1 X125.87946 Y115.90893 Z62.60000 E0.08077 F1100.00000
G1 X133.45085 Y116.04037 Z62.60000 E0.24989 F1100.00000
G0 X133.45085 Y116.04037 Z62.60000 F20000.00000
G1 X133.10343 Y116.37594 Z62.60000 E0.01594 F1100.00000
G1 X132.76672 Y135.79510 Z62.60000 E0.64093 F1100.00000
G1 X123.43089 Y135.63304 Z62.60000 E0.30813 F1100.00000
G1 X123.76797 Y116.21388 Z62.60000 E0.64093 F1100.00000
G1 X125.87353 Y116.25043 Z62.60000 E0.06949 F1100.00000
G1 X133.10343 Y116.37594 Z62.60000 E0.23862 F1100.00000
G0 X133.10343 Y116.37594 Z62.60000 F20000.00000
G1 X132.75601 Y116.71151 Z62.60000 E0.01594 F1100.00000
G1 X132.43114 Y135.44767 Z62.60000 E0.61839 F1100.00000
G1 X123.77831 Y135.29747 Z62.60000 E0.28559 F1100.00000
G1 X124.10354 Y116.56131 Z62.60000 E0.61839 F1100.00000
G1 X125.86760 Y116.59193 Z62.60000 E0.05822 F1100.00000
G1 X132.75601 Y116.71151 Z62.60000 E0.22735 F1100.00000
G0 X132.75601 Y116.71151 Z62.60000 F20000.00000
G1 X132.40859 Y117.04708 Z62.60000 E0.01594 F1100.00000
G1 X132.09556 Y135.10024 Z62.60000 E0.59584 F1100.00000
G1 X124.12574 Y134.96190 Z62.60000 E0.26304 F1100.00000
G1 X124.43911 Y116.90873 Z62.60000 E0.59584 F1100.00000
G1 X125.86167 Y116.93342 Z62.60000 E0.04695 F1100.00000
G1 X132.40859 Y117.04708 Z62.60000 E0.21608 F1100.00000
G0 X132.40859 Y117.04708 Z62.60000 F20000.00000
G1 X132.06117 Y117.38265 Z62.60000 E0.01594 F1100.00000
G1 X131.75999 Y134.75282 Z62.60000 E0.57330 F1100.00000
G1 X124.47317 Y134.62633 Z62.60000 E0.24050 F1100.00000
G1 X124.77468 Y117.25616 Z62.60000 E0.57330 F1100.00000
G1 X125.85575 Y117.27492 Z62.60000 E0.03568 F1100.00000
G1 X132.06117 Y117.38265 Z62.60000 E0.20481 F1100.00000
G0 X132.06117 Y117.38265 Z62.60000 F20000.00000
G1 X131.71375 Y117.71822 Z62.60000 E0.01594 F1100.00000
G1 X131.42441 Y134.40539 Z62.60000 E0.55076 F1100.00000
G1 X124.82059 Y134.29076 Z62.60000 E0.21796 F1100.00000
G1 X125.11025 Y117.60358 Z62.60000 E0.55076 F1100.00000
G1 X125.84982 Y117.61642 Z62.60000 E0.02441 F1100.00000
G1 X131.71375 Y117.71822 Z62.60000 E0.19354 F1100.00000
G0 X131.71375 Y117.71822 Z62.60000 F20000.00000
G1 X131.36633 Y118.05379 Z62.60000 E0.01594 F1100.00000
G1 X131.08883 Y134.05797 Z62.60000 E0.52822 F1100.00000
G1 X125.16802 Y133.95519 Z62.60000 E0.19542 F1100.00000
G1 X125.44582 Y117.95101 Z62.60000 E0.52822 F1100.00000
G1 X125.84389 Y117.95792 Z62.60000 E0.01314 F1100.00000
G1 X131.36633 Y118.05379 Z62.60000 E0.18227 F1100.00000
G0 X131.36633 Y118.05379 Z62.60000 F20000.00000
G1 X131.01891 Y118.38936 Z62.60000 E0.01594 F1000.00000
G1 X130.75326 Y133.71054 Z62.60000 E0.50567 F1000.00000
G1 X125.51544 Y133.61962 Z62.60000 E0.17287 F1000.00000
G1 X125.78139 Y118.29844 Z62.60000 E0.50568 F1000.00000
G1 X125.83796 Y118.29942 Z62.60000 E0.00187 F1000.00000
G1 X131.01891 Y118.38936 Z62.60000 E0.17100 F1000.00000
G0 X131.01891 Y118.38936 Z62.60000 F20000.00000
G1 X130.67149 Y118.72493 Z62.60000 E0.01594 F1000.00000
G1 X130.41768 Y133.36311 Z62.60000 E0.48313 F1000.00000
G1 X125.86287 Y133.28405 Z62.60000 E0.15033 F1000.00000
G1 X126.11696 Y118.64586 Z62.60000 E0.48313 F1000.00000
G1 X130.67149 Y118.72493 Z62.60000 E0.15032 F1000.00000
G0 X130.67149 Y118.72493 Z62.60000 F20000.00000
G1 X130.32407 Y119.06050 Z62.60000 E0.01594 F1000.00000
G1 X130.08210 Y133.01569 Z62.60000 E0.46059 F1000.00000
G1 X126.21030 Y132.94848 Z62.60000 E0.12779 F1000.00000
G1 X126.45253 Y118.99329 Z62.60000 E0.46059 F1000.00000
G1 X130.32407 Y119.06050 Z62.60000 E0.12778 F1000.00000
G0 X130.32407 Y119.06050 Z62.60000 F20000.00000
G1 X129.97665 Y119.39607 Z62.60000 E0.01594 F1000.00000
G1 X129.74652 Y132.66826 Z62.60000 E0.43805 F1000.00000
G1 X126.55772 Y132.61291 Z62.60000 E0.10525 F1000.00000
G1 X126.78810 Y119.34072 Z62.60000 E0.43805 F1000.00000
G1 X129.97665 Y119.39607 Z62.60000 E0.10524 F1000.00000
G0 X129.97665 Y119.39607 Z62.60000 F20000.00000
G1 E-0.76000 F2400.00000
G1 E-0.04000 F2400.00000
; Layers: 626
G1 Z62.80000
; Move to next
G0 X150.24500 Y99.93500 Z62.80000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X150.24500 Y99.93500 Z62.80000 F20000.00000
G1 E0.80000 F1800.00000
G1 X149.32800 Y152.82100 Z62.80000 E1.74550 F2400.00000
G1 X106.28500 Y152.07401 Z62.80000 E1.42063 F2400.00000
G1 X107.20200 Y99.18800 Z62.80000 E1.74550 F2400.00000
G1 X126.33400 Y99.52000 Z62.80000 E0.63145 F2400.00000
G1 X150.24500 Y99.93500 Z62.80000 E0.78918 F2400.00000
G1 X149.85897 Y100.30785 Z62.80000 E0.01771 F2400.00000
G1 X148.95514 Y152.43497 Z62.80000 E1.72045 F2400.00000
G1 X106.67103 Y151.70115 Z62.80000 E1.39559 F2400.00000
G1 X107.57487 Y99.57403 Z62.80000 E1.72045 F2400.00000
G1 X126.32741 Y99.89944 Z62.80000 E0.61893 F2400.00000
G1 X149.85897 Y100.30785 Z62.80000 E0.77666 F2400.00000
G1 X150.24500 Y99.93500 Z62.80000 E0.01771 F2400.00000
G1 X150.36301 Y99.93700 Z62.80000 E0.00380 F2400.00000
G1 X150.19802 Y102.64404 Z62.80000 E-0.76000 F2400.00000
G1 X150.19802 Y102.64404 Z62.80000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z63.10000 F20000.00000
G0 X149.41449 Y103.10041 F20000.00000
G0 Z62.80000 F20000.00000
G0 X149.41449 Y103.10041 Z62.80000 F20000.00000
G1 E0.80000 F2400.00000
G1 X107.17743 Y145.33748 Z62.80000 E1.97116 F2400.00000
G1 X107.12122 Y148.57889 Z62.80000 E0.10698 F2400.00000
G1 X109.90352 Y151.36119 Z62.80000 E0.12985 F2400.00000
G1 X108.71215 Y151.34051 Z62.80000 E0.03932 F2400.00000
G1 X149.28149 Y110.77117 Z62.80000 E1.89333 F2400.00000
G1 X149.33172 Y107.87405 Z62.80000 E0.09562 F2400.00000
G1 X142.02563 Y100.56796 Z62.80000 E0.34097 F2400.00000
G1 X136.95936 Y100.48003 Z62.80000 E0.16721 F2400.00000
G1 X107.44344 Y129.99595 Z62.80000 E1.37748 F2400.00000
G1 X107.37816 Y133.76032 Z62.80000 E0.12424 F2400.00000
G1 X125.24528 Y151.62744 Z62.80000 E0.83384 F2400.00000
G1 X123.53050 Y151.59768 Z62.80000 E0.05660 F2400.00000
G1 X149.01548 Y126.11269 Z62.80000 E1.18936 F2400.00000
G1 X149.07478 Y122.69263 Z62.80000 E0.11288 F2400.00000
G1 X126.68384 Y100.30169 Z62.80000 E1.04496 F2400.00000
G1 X122.14102 Y100.22285 Z62.80000 E0.14994 F2400.00000
G1 X107.70945 Y114.65442 Z62.80000 E0.67351 F2400.00000
G1 X107.63511 Y118.94174 Z62.80000 E0.14150 F2400.00000
G1 X140.58705 Y151.89369 Z62.80000 E1.53784 F2400.00000
G1 X138.34885 Y151.85484 Z62.80000 E0.07387 F2400.00000
G1 X148.74948 Y141.45422 Z62.80000 E0.48539 F2400.00000
G1 X148.81784 Y137.51121 Z62.80000 E0.13014 F2400.00000
G1 X111.34210 Y100.03546 Z62.80000 E1.74896 F2400.00000
G1 X107.89205 Y104.12317 Z62.80000 E0.17652 F2400.00000
G1 X148.68937 Y144.92049 Z62.80000 E1.90397 F2400.00000
G1 X148.61647 Y149.12498 Z62.80000 E0.13877 F2400.00000
G1 X145.75803 Y151.98343 Z62.80000 E0.13340 F2400.00000
G1 X148.25793 Y152.02681 Z62.80000 E0.08251 F2400.00000
G1 X107.76358 Y111.53246 Z62.80000 E1.88983 F2400.00000
G1 X107.84245 Y106.98366 Z62.80000 E0.15013 F2400.00000
G1 X114.73183 Y100.09428 Z62.80000 E0.32152 F2400.00000
G1 X119.01297 Y100.16857 Z62.80000 E0.14130 F2400.00000
G1 X148.94631 Y130.10192 Z62.80000 E1.39696 F2400.00000
G1 X148.88248 Y133.78346 Z62.80000 E0.12151 F2400.00000
G1 X130.93968 Y151.72626 Z62.80000 E0.83737 F2400.00000
G1 X132.91617 Y151.76056 Z62.80000 E0.06523 F2400.00000
G1 X107.50664 Y126.35103 Z62.80000 E1.18584 F2400.00000
G1 X107.57644 Y122.32519 Z62.80000 E0.13287 F2400.00000
G1 X129.55019 Y100.35143 Z62.80000 E1.02549 F2400.00000
G1 X134.35473 Y100.43482 Z62.80000 E0.15857 F2400.00000
G1 X149.20325 Y115.28334 Z62.80000 E0.69297 F2400.00000
G1 X149.14849 Y118.44193 Z62.80000 E0.10425 F2400.00000
G1 X116.12133 Y151.46909 Z62.80000 E1.54135 F2400.00000
G1 X117.57440 Y151.49431 Z62.80000 E0.04796 F2400.00000
G1 X107.24969 Y141.16961 Z62.80000 E0.48184 F2400.00000
G1 X107.31043 Y137.66671 Z62.80000 E0.11561 F2400.00000
G1 X144.36852 Y100.60862 Z62.80000 E1.72947 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 627
G1 Z63.00000
; Move to next
G0 X150.36301 Y99.93700 Z63.00000 F20000.00000
; --- Standard Layer (from processed paths) ---
G0 X150.36301 Y99.93700 Z63.00000 F20000.00000
G1 E0.80000 F1800.00000
G1 X149.44600 Y152.82300 Z63.00000 E1.74550 F2400.00000
G1 X106.16300 Y152.07201 Z63.00000 E1.42855 F2400.00000
G1 X107.08000 Y99.18600 Z63.00000 E1.74550 F2400.00000
G1 X126.50400 Y99.52300 Z63.00000 E0.64109 F2400.00000
G1 X150.36301 Y99.93700 Z63.00000 E0.78747 F2400.00000
G1 X149.97698 Y100.30986 Z63.00000 E0.01771 F2400.00000
G1 X149.07314 Y152.43697 Z63.00000 E1.72045 F2400.00000
G1 X106.54902 Y151.69915 Z63.00000 E1.40351 F2400.00000
G1 X107.45287 Y99.57202 Z63.00000 E1.72045 F2400.00000
G1 X126.49741 Y99.90245 Z63.00000 E0.62856 F2400.00000
G1 X149.97698 Y100.30986 Z63.00000 E0.77494 F2400.00000
G1 X150.36301 Y99.93700 Z63.00000 E0.01771 F2400.00000
G1 X150.48100 Y99.93900 Z63.00000 E0.00380 F2400.00000
G1 X150.31603 Y102.64604 Z63.00000 E-0.76000 F2400.00000
G1 X150.31603 Y102.64604 Z63.00000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z63.30000 F20000.00000
G0 X149.53462 Y102.98028 F20000.00000
G0 Z63.00000 F20000.00000
G0 X149.53462 Y102.98028 Z63.00000 F20000.00000
G1 E0.80000 F2400.00000
G1 X107.05324 Y145.46167 Z63.00000 E1.98257 F2400.00000
G1 X107.00127 Y148.45894 Z63.00000 E0.09892 F2400.00000
G1 X109.90362 Y151.36129 Z63.00000 E0.13545 F2400.00000
G1 X108.71204 Y151.34062 Z63.00000 E0.03933 F2400.00000
G1 X149.40162 Y110.65105 Z63.00000 E1.89894 F2400.00000
G1 X149.44775 Y107.99008 Z63.00000 E0.08782 F2400.00000
G1 X142.02562 Y100.56795 Z63.00000 E0.34638 F2400.00000
G1 X136.95935 Y100.48004 Z63.00000 E0.16721 F2400.00000
G1 X107.31925 Y130.12014 Z63.00000 E1.38328 F2400.00000
G1 X107.25821 Y133.64036 Z63.00000 E0.11618 F2400.00000
G1 X125.24533 Y151.62748 Z63.00000 E0.83944 F2400.00000
G1 X123.53045 Y151.59773 Z63.00000 E0.05660 F2400.00000
G1 X149.13560 Y125.99257 Z63.00000 E1.19497 F2400.00000
G1 X149.19081 Y122.80866 Z63.00000 E0.10509 F2400.00000
G1 X126.68389 Y100.30174 Z63.00000 E1.05038 F2400.00000
G1 X119.01305 Y100.16865 Z63.00000 E0.25318 F2400.00000
G1 X149.06234 Y130.21794 Z63.00000 E1.40237 F2400.00000
G1 X148.93387 Y137.62723 Z63.00000 E0.24454 F2400.00000
G1 X111.34220 Y100.03556 Z63.00000 E1.75437 F2400.00000
G1 X107.77209 Y104.00321 Z63.00000 E0.17613 F2400.00000
G1 X148.80539 Y145.03652 Z63.00000 E1.91499 F2400.00000
G1 X148.73659 Y149.00487 Z63.00000 E0.13098 F2400.00000
G1 X145.75806 Y151.98339 Z63.00000 E0.13901 F2400.00000
G1 X148.25789 Y152.02677 Z63.00000 E0.08251 F2400.00000
G1 X107.64362 Y111.41250 Z63.00000 E1.89543 F2400.00000
G1 X107.71826 Y107.10785 Z63.00000 E0.14207 F2400.00000
G1 X114.73174 Y100.09437 Z63.00000 E0.32731 F2400.00000
G1 X122.14095 Y100.22292 Z63.00000 E0.24454 F2400.00000
G1 X107.58526 Y114.77861 Z63.00000 E0.67930 F2400.00000
G1 X107.51515 Y118.82179 Z63.00000 E0.13344 F2400.00000
G1 X140.58703 Y151.89367 Z63.00000 E1.54343 F2400.00000
G1 X138.34886 Y151.85484 Z63.00000 E0.07387 F2400.00000
G1 X148.86959 Y141.33410 Z63.00000 E0.49099 F2400.00000
G1 X149.00260 Y133.66334 Z63.00000 E0.25317 F2400.00000
G1 X130.93965 Y151.72628 Z63.00000 E0.84298 F2400.00000
G1 X132.91618 Y151.76058 Z63.00000 E0.06524 F2400.00000
G1 X107.38668 Y126.23107 Z63.00000 E1.19144 F2400.00000
G1 X107.45225 Y122.44938 Z63.00000 E0.12481 F2400.00000
G1 X129.55015 Y100.35148 Z63.00000 E1.03129 F2400.00000
G1 X134.35476 Y100.43484 Z63.00000 E0.15858 F2400.00000
G1 X149.31928 Y115.39937 Z63.00000 E0.69838 F2400.00000
G1 X149.26861 Y118.32181 Z63.00000 E0.09645 F2400.00000
G1 X116.12125 Y151.46917 Z63.00000 E1.54696 F2400.00000
G1 X117.57447 Y151.49439 Z63.00000 E0.04796 F2400.00000
G1 X107.12974 Y141.04965 Z63.00000 E0.48745 F2400.00000
G1 X107.18624 Y137.79090 Z63.00000 E0.10755 F2400.00000
G1 X144.36855 Y100.60860 Z63.00000 E1.73526 F2400.00000
G1 E-0.80000 F2400.00000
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
G1 X150.09498 Y100.31186 Z63.20000 E0.01771 F2400.00000
G1 X149.19113 Y152.43897 Z63.20000 E1.72045 F2400.00000
G1 X106.42702 Y151.69715 Z63.20000 E1.41143 F2400.00000
G1 X107.33086 Y99.57002 Z63.20000 E1.72045 F2400.00000
G1 X126.66842 Y99.90544 Z63.20000 E0.63824 F2400.00000
G1 X150.09498 Y100.31186 Z63.20000 E0.77319 F2400.00000
G1 X150.48100 Y99.93900 Z63.20000 E0.01771 F2400.00000
G1 X150.59900 Y99.94100 Z63.20000 E0.00380 F2400.00000
G1 X150.43403 Y102.64804 Z63.20000 E-0.76000 F2400.00000
G1 X150.43403 Y102.64804 Z63.20000 E-0.04000 F2400.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z63.50000 F20000.00000
G0 X149.65474 Y102.86017 F20000.00000
G0 Z63.20000 F20000.00000
G0 X149.65474 Y102.86017 Z63.20000 F20000.00000
G1 E0.80000 F2400.00000
G1 X106.92905 Y145.58586 Z63.20000 E1.99397 F2400.00000
G1 X106.88131 Y148.33898 Z63.20000 E0.09087 F2400.00000
G1 X109.90373 Y151.36140 Z63.20000 E0.14105 F2400.00000
G1 X108.71194 Y151.34072 Z63.20000 E0.03933 F2400.00000
G1 X149.52173 Y110.53093 Z63.20000 E1.90455 F2400.00000
G1 X149.56377 Y108.10610 Z63.20000 E0.08003 F2400.00000
G1 X142.02560 Y100.56793 Z63.20000 E0.35180 F2400.00000
G1 X136.95935 Y100.48004 Z63.20000 E0.16721 F2400.00000
G1 X107.19506 Y130.24433 Z63.20000 E1.38907 F2400.00000
G1 X107.13825 Y133.52041 Z63.20000 E0.10813 F2400.00000
G1 X125.24537 Y151.62753 Z63.20000 E0.84504 F2400.00000
G1 X123.53040 Y151.59778 Z63.20000 E0.05660 F2400.00000
G1 X149.25572 Y125.87246 Z63.20000 E1.20058 F2400.00000
G1 X149.30683 Y122.92468 Z63.20000 E0.09729 F2400.00000
G1 X126.68393 Y100.30177 Z63.20000 E1.05579 F2400.00000
G1 X122.14090 Y100.22297 Z63.20000 E0.14994 F2400.00000
G1 X107.46107 Y114.90280 Z63.20000 E0.68509 F2400.00000
G1 X107.39519 Y118.70183 Z63.20000 E0.12539 F2400.00000
G1 X140.58702 Y151.89366 Z63.20000 E1.54903 F2400.00000
G1 X138.34886 Y151.85483 Z63.20000 E0.07387 F2400.00000
G1 X148.98971 Y141.21399 Z63.20000 E0.49660 F2400.00000
G1 X149.04989 Y137.74325 Z63.20000 E0.11455 F2400.00000
G1 X111.34230 Y100.03566 Z63.20000 E1.75978 F2400.00000
G1 X107.65214 Y103.88326 Z63.20000 E0.17593 F2400.00000
G1 X148.92141 Y145.15253 Z63.20000 E1.92600 F2400.00000
G1 X148.85670 Y148.88475 Z63.20000 E0.12318 F2400.00000
G1 X145.75809 Y151.98336 Z63.20000 E0.14461 F2400.00000
G1 X148.25784 Y152.02672 Z63.20000 E0.08250 F2400.00000
G1 X107.52366 Y111.29254 Z63.20000 E1.90103 F2400.00000
G1 X107.59407 Y107.23204 Z63.20000 E0.13402 F2400.00000
G1 X114.73166 Y100.09445 Z63.20000 E0.33310 F2400.00000
G1 X119.01311 Y100.16872 Z63.20000 E0.14131 F2400.00000
G1 X149.17836 Y130.33396 Z63.20000 E1.40778 F2400.00000
G1 X149.12271 Y133.54322 Z63.20000 E0.10592 F2400.00000
G1 X130.93963 Y151.72631 Z63.20000 E0.84859 F2400.00000
G1 X132.91620 Y151.76059 Z63.20000 E0.06524 F2400.00000
G1 X107.26672 Y126.11112 Z63.20000 E1.19704 F2400.00000
G1 X107.32806 Y122.57357 Z63.20000 E0.11676 F2400.00000
G1 X129.55013 Y100.35150 Z63.20000 E1.03708 F2400.00000
G1 X134.35476 Y100.43485 Z63.20000 E0.15858 F2400.00000
G1 X149.43530 Y115.51539 Z63.20000 E0.70379 F2400.00000
G1 X149.38872 Y118.20170 Z63.20000 E0.08866 F2400.00000
G1 X116.12117 Y151.46925 Z63.20000 E1.55257 F2400.00000
G1 X117.57455 Y151.49446 Z63.20000 E0.04797 F2400.00000
G1 X107.00978 Y140.92969 Z63.20000 E0.49305 F2400.00000
G1 X107.06205 Y137.91509 Z63.20000 E0.09950 F2400.00000
G1 X144.36857 Y100.60858 Z63.20000 E1.74106 F2400.00000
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
G1 X150.21298 Y100.31386 Z63.40000 E0.01771 F2400.00000
G1 X149.30914 Y152.44097 Z63.40000 E1.72045 F2400.00000
G1 X106.30502 Y151.69513 Z63.40000 E1.41935 F2400.00000
G1 X107.20886 Y99.56802 Z63.40000 E1.72045 F2400.00000
G1 X126.83842 Y99.90844 Z63.40000 E0.64787 F2400.00000
G1 X150.21298 Y100.31386 Z63.40000 E0.77148 F2400.00000
G1 X150.59900 Y99.94100 Z63.40000 E0.01771 F2400.00000
G1 X126.94325 Y149.98737 Z63.40000 E-0.76000 F2400.00000
G1 X126.94325 Y149.98737 Z63.40000 E-0.04000 F2400.00000
G0 X150.55203 Y102.65004 Z63.40000 F20000.00000
G0 X125.73400 Y152.41200 Z63.40000 F20000.00000
; --- Custom Net Infill ---
; FEATURE: Sparse infill
G0 Z63.70000 F20000.00000
G0 X125.24541 Y151.62756 F20000.00000
G0 Z63.40000 F20000.00000
G0 X125.24541 Y151.62756 Z63.40000 F20000.00000
G1 E0.80000 F2400.00000
G1 X107.01830 Y133.40045 Z63.40000 E0.85064 F2400.00000
G1 X106.93786 Y138.03928 Z63.40000 E0.15310 F2400.00000
G1 X144.36859 Y100.60855 Z63.40000 E1.74686 F2400.00000
G1 X142.02559 Y100.56792 Z63.40000 E0.07733 F2400.00000
G1 X149.67980 Y108.22213 Z63.40000 E0.35721 F2400.00000
G1 X149.77485 Y102.74005 Z63.40000 E0.18094 F2400.00000
G1 X106.80486 Y145.71005 Z63.40000 E2.00537 F2400.00000
G1 X106.88982 Y140.80974 Z63.40000 E0.16173 F2400.00000
G1 X117.57461 Y151.49453 Z63.40000 E0.49865 F2400.00000
G1 X130.93961 Y151.72632 Z63.40000 E0.44111 F2400.00000
G1 X149.24284 Y133.42310 Z63.40000 E0.85419 F2400.00000
G1 X149.16592 Y137.85928 Z63.40000 E0.14642 F2400.00000
G1 X111.34240 Y100.03577 Z63.40000 E1.76519 F2400.00000
G1 X114.73157 Y100.09454 Z63.40000 E0.11186 F2400.00000
G1 X107.46988 Y107.35623 Z63.40000 E0.33890 F2400.00000
G1 X107.53218 Y103.76330 Z63.40000 E0.11858 F2400.00000
G1 X149.03745 Y145.26857 Z63.40000 E1.93701 F2400.00000
G1 X149.10983 Y141.09386 Z63.40000 E0.13779 F2400.00000
G1 X138.34887 Y151.85482 Z63.40000 E0.50220 F2400.00000
G1 X132.91621 Y151.76060 Z63.40000 E0.17930 F2400.00000
G1 X107.14677 Y125.99116 Z63.40000 E1.20264 F2400.00000
G1 X107.07087 Y130.36852 Z63.40000 E0.14447 F2400.00000
G1 X136.95934 Y100.48004 Z63.40000 E1.39487 F2400.00000
G1 X134.35478 Y100.43487 Z63.40000 E0.08596 F2400.00000
G1 X149.55133 Y115.63141 Z63.40000 E0.70921 F2400.00000
G1 X149.64185 Y110.41081 Z63.40000 E0.17231 F2400.00000
G1 X108.71185 Y151.34081 Z63.40000 E1.91016 F2400.00000
G1 X106.76135 Y148.21902 Z63.40000 E0.12147 F2400.00000
G1 X109.90382 Y151.36149 Z63.40000 E0.14666 F2400.00000
G1 X116.12110 Y151.46932 Z63.40000 E0.20520 F2400.00000
G1 X149.50884 Y118.08158 Z63.40000 E1.55817 F2400.00000
G1 X149.42286 Y123.04070 Z63.40000 E0.16368 F2400.00000
G1 X126.68398 Y100.30182 Z63.40000 E1.06120 F2400.00000
G1 X129.55009 Y100.35153 Z63.40000 E0.09460 F2400.00000
G1 X107.20387 Y122.69776 Z63.40000 E1.04288 F2400.00000
G1 X107.27524 Y118.58187 Z63.40000 E0.13584 F2400.00000
G1 X140.58700 Y151.89364 Z63.40000 E1.55463 F2400.00000
G1 X145.75813 Y151.98333 Z63.40000 E0.17067 F2400.00000
G1 X148.97683 Y148.76462 Z63.40000 E0.15021 F2400.00000
G1 X148.25780 Y152.02668 Z63.40000 E0.11023 F2400.00000
G1 X107.40371 Y111.17259 Z63.40000 E1.90662 F2400.00000
G1 X107.33688 Y115.02699 Z63.40000 E0.12721 F2400.00000
G1 X122.14083 Y100.22304 Z63.40000 E0.69089 F2400.00000
G1 X119.01319 Y100.16880 Z63.40000 E0.10323 F2400.00000
G1 X149.29439 Y130.44999 Z63.40000 E1.41319 F2400.00000
G1 X149.37584 Y125.75234 Z63.40000 E0.15505 F2400.00000
G1 X123.53036 Y151.59782 Z63.40000 E1.20618 F2400.00000
G1 E-0.80000 F2400.00000
; Layers: 630
G0 X125.73400 Y152.41200 Z63.60000 F20000.00000
G1 E0.80000 F1800.00000
G1 X105.79700 Y152.06599 Z63.60000 E0.65802 F2400.00000
G1 X106.71400 Y99.18000 Z63.60000 E1.74550 F2400.00000
G1 X126.65100 Y99.52600 Z63.60000 E0.65802 F2400.00000
G1 X125.73400 Y152.41200 Z63.60000 E1.74550 F2400.00000
G1 X125.36114 Y152.02597 Z63.60000 E0.01771 F2400.00000
G1 X106.18302 Y151.69314 Z63.60000 E0.63297 F2400.00000
G1 X107.08686 Y99.56603 Z63.60000 E1.72045 F2400.00000
G1 X126.26498 Y99.89886 Z63.60000 E0.63297 F2400.00000
G1 X125.36114 Y152.02597 Z63.60000 E1.72045 F2400.00000
G1 X125.73400 Y152.41200 Z63.60000 E0.01771 F2400.00000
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
G1 X127.25602 Y152.05814 Z63.60000 E0.01771 F2400.00000
G1 X128.15987 Y99.93103 Z63.60000 E1.72045 F2400.00000
G1 X150.33197 Y100.31586 Z63.60000 E0.73179 F2400.00000
G1 X149.42715 Y152.44297 Z63.60000 E1.72045 F2400.00000
G1 X127.25602 Y152.05814 Z63.60000 E0.73176 F2400.00000
G1 X126.87000 Y152.43100 Z63.60000 E0.01771 F2400.00000
G1 X126.98800 Y152.43300 Z63.60000 E0.00380 F2400.00000
; Layers: 633
G0 X126.98800 Y152.43300 Z63.80000 F2400.00000
G1 X127.90500 Y99.54700 Z63.80000 E1.74550 F2400.00000
G1 X127.99700 Y99.54900 Z63.80000 E0.00304 F2400.00000
G1 X150.83600 Y99.94500 Z63.80000 E0.75380 F2400.00000
G1 X149.91800 Y152.83099 Z63.80000 E1.74550 F2400.00000
G1 X126.98800 Y152.43300 Z63.80000 E0.75680 F2400.00000
G1 X127.37402 Y152.06014 Z63.80000 E0.01771 F2400.00000
G1 X128.27786 Y99.93343 Z63.80000 E1.72044 F2400.00000
G1 X150.44997 Y100.31786 Z63.80000 E0.73179 F2400.00000
G1 X149.54514 Y152.44496 Z63.80000 E1.72045 F2400.00000
G1 X127.37402 Y152.06014 Z63.80000 E0.73176 F2400.00000
G1 X126.98800 Y152.43300 Z63.80000 E0.01771 F2400.00000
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
G1 X125.24413 Y152.02398 Z63.80000 E0.01771 F2400.00000
G1 X106.06103 Y151.69114 Z63.80000 E0.63314 F2400.00000
G1 X106.96487 Y99.56402 Z63.80000 E1.72045 F2400.00000
G1 X126.14798 Y99.89629 Z63.80000 E0.63314 F2400.00000
G1 X125.24413 Y152.02398 Z63.80000 E1.72047 F2400.00000
G1 X125.61700 Y152.41000 Z63.80000 E0.01771 F2400.00000
G1 X125.50000 Y152.40800 Z63.80000 E0.00377 F2400.00000
; Layers: 636
G0 X125.50000 Y152.40800 Z64.00000 F2400.00000
G1 X105.55200 Y152.06200 Z64.00000 E0.65838 F2400.00000
G1 X106.47000 Y99.17600 Z64.00000 E1.74550 F2400.00000
G1 X125.76400 Y99.51000 Z64.00000 E0.63680 F2400.00000
G1 X126.41700 Y99.52200 Z64.00000 E0.02155 F2400.00000
G1 X125.50000 Y152.40800 Z64.00000 E1.74550 F2400.00000
G1 X125.12714 Y152.02198 Z64.00000 E0.01771 F2400.00000
G1 X105.93803 Y151.68914 Z64.00000 E0.63334 F2400.00000
G1 X106.84286 Y99.56201 Z64.00000 E1.72045 F2400.00000
G1 X125.75723 Y99.88944 Z64.00000 E0.62427 F2400.00000
G1 X126.03098 Y99.89447 Z64.00000 E0.00904 F2400.00000
G1 X125.12714 Y152.02198 Z64.00000 E1.72047 F2400.00000
G1 X125.50000 Y152.40800 Z64.00000 E0.01771 F2400.00000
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
G1 X127.49202 Y152.06214 Z64.00000 E0.01771 F2400.00000
G1 X128.39586 Y99.93507 Z64.00000 E1.72045 F2400.00000
G1 X150.56797 Y100.31986 Z64.00000 E0.73179 F2400.00000
G1 X149.66314 Y152.44696 Z64.00000 E1.72045 F2400.00000
G1 X127.49202 Y152.06214 Z64.00000 E0.73176 F2400.00000
G1 X127.10600 Y152.43500 Z64.00000 E0.01771 F2400.00000
G1 X127.22300 Y152.43700 Z64.00000 E0.00377 F2400.00000
; Layers: 639
G0 X127.22300 Y152.43700 Z64.20000 F2400.00000
G1 X128.14101 Y99.55100 Z64.20000 E1.74550 F2400.00000
G1 X128.62100 Y99.56000 Z64.20000 E0.01584 F2400.00000
G1 X151.07201 Y99.94900 Z64.20000 E0.74099 F2400.00000
G1 X150.15401 Y152.83501 Z64.20000 E1.74550 F2400.00000
G1 X127.22300 Y152.43700 Z64.20000 E0.75684 F2400.00000
G1 X127.60903 Y152.06414 Z64.20000 E0.01771 F2400.00000
G1 X128.51385 Y99.93756 Z64.20000 E1.72044 F2400.00000
G1 X128.61416 Y99.93944 Z64.20000 E0.00331 F2400.00000
G1 X150.68598 Y100.32187 Z64.20000 E0.72848 F2400.00000
G1 X149.78115 Y152.44898 Z64.20000 E1.72045 F2400.00000
G1 X127.60903 Y152.06414 Z64.20000 E0.73179 F2400.00000
G1 X127.22300 Y152.43700 Z64.20000 E0.01771 F2400.00000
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
G1 X125.01014 Y152.01996 Z64.20000 E0.01771 F2400.00000
G1 X105.81603 Y151.68616 Z64.20000 E0.63350 F2400.00000
G1 X106.72086 Y99.55902 Z64.20000 E1.72045 F2400.00000
G1 X125.30027 Y99.88144 Z64.20000 E0.61321 F2400.00000
G1 X125.91399 Y99.89256 Z64.20000 E0.02026 F2400.00000
G1 X125.01014 Y152.01996 Z64.20000 E1.72046 F2400.00000
G1 X125.38300 Y152.40601 Z64.20000 E0.01771 F2400.00000
G1 X125.26600 Y152.40401 Z64.20000 E0.00377 F2400.00000
; Layers: 642
G0 X125.26600 Y152.40401 Z64.40000 F2400.00000
G1 X105.30800 Y152.05701 Z64.40000 E0.65871 F2400.00000
G1 X106.22500 Y99.17100 Z64.40000 E1.74550 F2400.00000
G1 X124.84900 Y99.49400 Z64.40000 E0.61468 F2400.00000
G1 X126.18300 Y99.51800 Z64.40000 E0.04403 F2400.00000
G1 X125.26600 Y152.40401 Z64.40000 E1.74550 F2400.00000
G1 X124.89314 Y152.01797 Z64.40000 E0.01771 F2400.00000
G1 X105.69402 Y151.68416 Z64.40000 E0.63367 F2400.00000
G1 X106.59786 Y99.55702 Z64.40000 E1.72045 F2400.00000
G1 X124.84230 Y99.87344 Z64.40000 E0.60216 F2400.00000
G1 X125.79698 Y99.89062 Z64.40000 E0.03151 F2400.00000
G1 X124.89314 Y152.01797 Z64.40000 E1.72046 F2400.00000
G1 X125.26600 Y152.40401 Z64.40000 E0.01771 F2400.00000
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
G1 X127.72703 Y152.06713 Z64.40000 E0.01771 F2400.00000
G1 X128.63187 Y99.93963 Z64.40000 E1.72047 F2400.00000
G1 X128.92762 Y99.94445 Z64.40000 E0.00976 F2400.00000
G1 X150.80398 Y100.32386 Z64.40000 E0.72203 F2400.00000
G1 X149.90013 Y152.45099 Z64.40000 E1.72045 F2400.00000
G1 X127.72703 Y152.06713 Z64.40000 E0.73182 F2400.00000
G1 X127.34100 Y152.44000 Z64.40000 E0.01771 F2400.00000
G1 X127.45900 Y152.44200 Z64.40000 E0.00380 F2400.00000
; Layers: 645
G0 X127.45900 Y152.44200 Z64.60000 F2400.00000
G1 X128.37700 Y99.55600 Z64.60000 E1.74550 F2400.00000
G1 X129.24600 Y99.57100 Z64.60000 E0.02868 F2400.00000
G1 X151.30800 Y99.95300 Z64.60000 E0.72816 F2400.00000
G1 X150.39101 Y152.83900 Z64.60000 E1.74550 F2400.00000
G1 X127.45900 Y152.44200 Z64.60000 E0.75687 F2400.00000
G1 X127.84503 Y152.06913 Z64.60000 E0.01771 F2400.00000
G1 X128.74986 Y99.94199 Z64.60000 E1.72045 F2400.00000
G1 X129.23944 Y99.95044 Z64.60000 E0.01616 F2400.00000
G1 X150.92198 Y100.32588 Z64.60000 E0.71563 F2400.00000
G1 X150.01814 Y152.45299 Z64.60000 E1.72045 F2400.00000
G1 X127.84503 Y152.06913 Z64.60000 E0.73182 F2400.00000
G1 X127.45900 Y152.44200 Z64.60000 E0.01771 F2400.00000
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
G1 X124.77614 Y152.01498 Z64.60000 E0.01771 F2400.00000
G1 X105.57202 Y151.68213 Z64.60000 E0.63383 F2400.00000
G1 X106.47586 Y99.55502 Z64.60000 E1.72045 F2400.00000
G1 X124.38531 Y99.86544 Z64.60000 E0.59110 F2400.00000
G1 X125.67998 Y99.88864 Z64.60000 E0.04273 F2400.00000
G1 X124.77614 Y152.01498 Z64.60000 E1.72043 F2400.00000
G1 X125.14900 Y152.40100 Z64.60000 E0.01771 F2400.00000
G1 X125.03200 Y152.39900 Z64.60000 E0.00377 F2400.00000
; Layers: 648
G0 X125.03200 Y152.39900 Z64.80000 F2400.00000
G1 X105.06400 Y152.05299 Z64.80000 E0.65904 F2400.00000
G1 X105.98100 Y99.16700 Z64.80000 E1.74550 F2400.00000
G1 X123.93500 Y99.47900 Z64.80000 E0.59257 F2400.00000
G1 X125.94900 Y99.51300 Z64.80000 E0.06647 F2400.00000
G1 X125.03200 Y152.39900 Z64.80000 E1.74550 F2400.00000
G1 X124.65913 Y152.01298 Z64.80000 E0.01771 F2400.00000
G1 X105.45003 Y151.68013 Z64.80000 E0.63400 F2400.00000
G1 X106.35387 Y99.55304 Z64.80000 E1.72045 F2400.00000
G1 X123.92850 Y99.85844 Z64.80000 E0.58005 F2400.00000
G1 X125.56297 Y99.88604 Z64.80000 E0.05395 F2400.00000
G1 X124.65913 Y152.01298 Z64.80000 E1.72045 F2400.00000
G1 X125.03200 Y152.39900 Z64.80000 E0.01771 F2400.00000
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
G1 X127.96303 Y152.07113 Z64.80000 E0.01771 F2400.00000
G1 X128.86687 Y99.94386 Z64.80000 E1.72046 F2400.00000
G1 X129.55150 Y99.95544 Z64.80000 E0.02260 F2400.00000
G1 X151.03997 Y100.32787 Z64.80000 E0.70923 F2400.00000
G1 X150.13614 Y152.45499 Z64.80000 E1.72045 F2400.00000
G1 X127.96303 Y152.07113 Z64.80000 E0.73182 F2400.00000
G1 X127.57700 Y152.44400 Z64.80000 E0.01771 F2400.00000
G1 X127.69500 Y152.44600 Z64.80000 E0.00380 F2400.00000
; Layers: 651
G0 X127.69500 Y152.44600 Z65.00000 F2400.00000
G1 X128.61200 Y99.56000 Z65.00000 E1.74550 F2400.00000
G1 X129.87000 Y99.58100 Z65.00000 E0.04152 F2400.00000
G1 X151.54401 Y99.95700 Z65.00000 E0.71535 F2400.00000
G1 X150.62700 Y152.84300 Z65.00000 E1.74550 F2400.00000
G1 X127.69500 Y152.44600 Z65.00000 E0.75687 F2400.00000
G1 X128.08102 Y152.07313 Z65.00000 E0.01771 F2400.00000
G1 X128.98487 Y99.94578 Z65.00000 E1.72046 F2400.00000
G1 X129.86354 Y99.96045 Z65.00000 E0.02900 F2400.00000
G1 X151.15798 Y100.32986 Z65.00000 E0.70282 F2400.00000
G1 X150.25414 Y152.45699 Z65.00000 E1.72045 F2400.00000
G1 X128.08102 Y152.07313 Z65.00000 E0.73182 F2400.00000
G1 X127.69500 Y152.44600 Z65.00000 E0.01771 F2400.00000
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
G1 X124.54214 Y152.01099 Z65.00000 E0.01771 F2400.00000
G1 X105.32802 Y151.67813 Z65.00000 E0.63416 F2400.00000
G1 X106.23186 Y99.55103 Z65.00000 E1.72045 F2400.00000
G1 X123.47048 Y99.85044 Z65.00000 E0.56896 F2400.00000
G1 X125.44598 Y99.88400 Z65.00000 E0.06520 F2400.00000
G1 X124.54214 Y152.01099 Z65.00000 E1.72045 F2400.00000
G1 X124.91500 Y152.39700 Z65.00000 E0.01771 F2400.00000
G1 X124.79800 Y152.39500 Z65.00000 E0.00377 F2400.00000
; Layers: 654
G0 X124.79800 Y152.39500 Z65.20000 F2400.00000
G1 X104.82000 Y152.04900 Z65.20000 E0.65937 F2400.00000
G1 X105.73700 Y99.16300 Z65.20000 E1.74550 F2400.00000
G1 X123.02000 Y99.46300 Z65.20000 E0.57042 F2400.00000
G1 X125.71500 Y99.50900 Z65.20000 E0.08895 F2400.00000
G1 X124.79800 Y152.39500 Z65.20000 E1.74550 F2400.00000
G1 X124.42513 Y152.00899 Z65.20000 E0.01771 F2400.00000
G1 X105.20602 Y151.67612 Z65.20000 E0.63433 F2400.00000
G1 X106.10986 Y99.54903 Z65.20000 E1.72045 F2400.00000
G1 X123.01346 Y99.84244 Z65.20000 E0.55790 F2400.00000
G1 X125.32897 Y99.88197 Z65.20000 E0.07642 F2400.00000
G1 X124.42513 Y152.00899 Z65.20000 E1.72045 F2400.00000
G1 X124.79800 Y152.39500 Z65.20000 E0.01771 F2400.00000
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
G1 X128.19903 Y152.07512 Z65.20000 E0.01771 F2400.00000
G1 X129.10286 Y99.94797 Z65.20000 E1.72045 F2400.00000
G1 X130.17545 Y99.96644 Z65.20000 E0.03540 F2400.00000
G1 X151.27598 Y100.33187 Z65.20000 E0.69642 F2400.00000
G1 X150.37213 Y152.45899 Z65.20000 E1.72045 F2400.00000
G1 X128.19903 Y152.07512 Z65.20000 E0.73182 F2400.00000
G1 X127.81300 Y152.44800 Z65.20000 E0.01771 F2400.00000
G1 X127.93100 Y152.45000 Z65.20000 E0.00380 F2400.00000
; Layers: 657
G0 X127.93100 Y152.45000 Z65.40000 F2400.00000
G1 X128.84801 Y99.56400 Z65.40000 E1.74550 F2400.00000
G1 X130.49400 Y99.59200 Z65.40000 E0.05433 F2400.00000
G1 X151.78000 Y99.96200 Z65.40000 E0.70254 F2400.00000
G1 X150.86301 Y152.84700 Z65.40000 E1.74547 F2400.00000
G1 X127.93100 Y152.45000 Z65.40000 E0.75687 F2400.00000
G1 X128.31702 Y152.07712 Z65.40000 E0.01771 F2400.00000
G1 X129.22087 Y99.94990 Z65.40000 E1.72046 F2400.00000
G1 X130.48748 Y99.97145 Z65.40000 E0.04180 F2400.00000
G1 X151.39398 Y100.33485 Z65.40000 E0.69002 F2400.00000
G1 X150.49014 Y152.46099 Z65.40000 E1.72042 F2400.00000
G1 X128.31702 Y152.07712 Z65.40000 E0.73182 F2400.00000
G1 X127.93100 Y152.45000 Z65.40000 E0.01771 F2400.00000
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
G1 X124.30714 Y152.00699 Z65.40000 E0.01771 F2400.00000
G1 X105.08402 Y151.67412 Z65.40000 E0.63446 F2400.00000
G1 X105.98786 Y99.54703 Z65.40000 E1.72045 F2400.00000
G1 X122.55646 Y99.83445 Z65.40000 E0.54685 F2400.00000
G1 X125.21197 Y99.87995 Z65.40000 E0.08764 F2400.00000
G1 X124.30714 Y152.00699 Z65.40000 E1.72045 F2400.00000
G1 X124.68000 Y152.39301 Z65.40000 E0.01771 F2400.00000
G1 X124.56300 Y152.39101 Z65.40000 E0.00377 F2400.00000
; Layers: 660
G0 X124.56300 Y152.39101 Z65.60000 F2400.00000
G1 X104.57500 Y152.04500 Z65.60000 E0.65970 F2400.00000
G1 X105.49300 Y99.15900 Z65.60000 E1.74550 F2400.00000
G1 X122.10600 Y99.44700 Z65.60000 E0.54831 F2400.00000
G1 X125.48100 Y99.50500 Z65.60000 E0.11139 F2400.00000
G1 X124.56300 Y152.39101 Z65.60000 E1.74550 F2400.00000
G1 X124.19015 Y152.00500 Z65.60000 E0.01771 F2400.00000
G1 X104.96103 Y151.67212 Z65.60000 E0.63466 F2400.00000
G1 X105.86585 Y99.54502 Z65.60000 E1.72045 F2400.00000
G1 X122.09945 Y99.82644 Z65.60000 E0.53579 F2400.00000
G1 X125.09497 Y99.87792 Z65.60000 E0.09887 F2400.00000
G1 X124.19015 Y152.00500 Z65.60000 E1.72045 F2400.00000
G1 X124.56300 Y152.39101 Z65.60000 E0.01771 F2400.00000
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
G1 X128.43502 Y152.07914 Z65.60000 E0.01771 F2400.00000
G1 X129.33887 Y99.95204 Z65.60000 E1.72045 F2400.00000
G1 X130.80042 Y99.97744 Z65.60000 E0.04824 F2400.00000
G1 X151.51197 Y100.33686 Z65.60000 E0.68358 F2400.00000
G1 X150.60814 Y152.46398 Z65.60000 E1.72045 F2400.00000
G1 X128.43502 Y152.07914 Z65.60000 E0.73182 F2400.00000
G1 X128.04900 Y152.45200 Z65.60000 E0.01771 F2400.00000
G1 X128.16701 Y152.45399 Z65.60000 E0.00380 F2400.00000
; Layers: 663
G0 X128.16701 Y152.45399 Z65.80000 F2400.00000
G1 X129.08400 Y99.56800 Z65.80000 E1.74550 F2400.00000
G1 X131.11900 Y99.60300 Z65.80000 E0.06717 F2400.00000
G1 X152.01601 Y99.96600 Z65.80000 E0.68971 F2400.00000
G1 X151.09900 Y152.85201 Z65.80000 E1.74550 F2400.00000
G1 X128.16701 Y152.45399 Z65.80000 E0.75687 F2400.00000
G1 X128.55303 Y152.08114 Z65.80000 E0.01771 F2400.00000
G1 X129.45686 Y99.95397 Z65.80000 E1.72046 F2400.00000
G1 X131.11244 Y99.98244 Z65.80000 E0.05464 F2400.00000
G1 X151.62998 Y100.33885 Z65.80000 E0.67718 F2400.00000
G1 X150.72614 Y152.46598 Z65.80000 E1.72045 F2400.00000
G1 X128.55303 Y152.08114 Z65.80000 E0.73182 F2400.00000
G1 X128.16701 Y152.45399 Z65.80000 E0.01771 F2400.00000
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
G1 X124.07314 Y152.00300 Z65.80000 E0.01771 F2400.00000
G1 X104.83903 Y151.67012 Z65.80000 E0.63482 F2400.00000
G1 X105.74386 Y99.54301 Z65.80000 E1.72045 F2400.00000
G1 X121.64145 Y99.81845 Z65.80000 E0.52470 F2400.00000
G1 X124.97797 Y99.87591 Z65.80000 E0.11012 F2400.00000
G1 X124.07314 Y152.00300 Z65.80000 E1.72045 F2400.00000
G1 X124.44600 Y152.38901 Z65.80000 E0.01771 F2400.00000
G1 X124.32900 Y152.38699 Z65.80000 E0.00377 F2400.00000
; Layers: 666
G0 X124.32900 Y152.38699 Z66.00000 F2400.00000
G1 X104.33100 Y152.03999 Z66.00000 E0.66003 F2400.00000
G1 X105.24900 Y99.15400 Z66.00000 E1.74550 F2400.00000
G1 X121.19100 Y99.43100 Z66.00000 E0.52617 F2400.00000
G1 X125.24700 Y99.50100 Z66.00000 E0.13387 F2400.00000
G1 X124.32900 Y152.38699 Z66.00000 E1.74550 F2400.00000
G1 X123.95615 Y152.00097 Z66.00000 E0.01771 F2400.00000
G1 X104.71703 Y151.66713 Z66.00000 E0.63499 F2400.00000
G1 X105.62186 Y99.54004 Z66.00000 E1.72045 F2400.00000
G1 X121.18443 Y99.81044 Z66.00000 E0.51364 F2400.00000
G1 X124.86097 Y99.87389 Z66.00000 E0.12134 F2400.00000
G1 X123.95615 Y152.00097 Z66.00000 E1.72045 F2400.00000
G1 X124.32900 Y152.38699 Z66.00000 E0.01771 F2400.00000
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
G1 X128.67003 Y152.08314 Z66.00000 E0.01771 F2400.00000
G1 X129.57485 Y99.95608 Z66.00000 E1.72045 F2400.00000
G1 X131.42439 Y99.98844 Z66.00000 E0.06104 F2400.00000
G1 X151.74897 Y100.34087 Z66.00000 E0.67081 F2400.00000
G1 X150.84414 Y152.46798 Z66.00000 E1.72045 F2400.00000
G1 X128.67003 Y152.08314 Z66.00000 E0.73186 F2400.00000
G1 X128.28400 Y152.45599 Z66.00000 E0.01771 F2400.00000
G1 X128.40199 Y152.45799 Z66.00000 E0.00380 F2400.00000
; Layers: 669
G0 X128.40199 Y152.45799 Z66.20000 F2400.00000
G1 X129.32001 Y99.57200 Z66.20000 E1.74550 F2400.00000
G1 X131.74300 Y99.61400 Z66.20000 E0.07997 F2400.00000
G1 X152.25301 Y99.97000 Z66.20000 E0.67693 F2400.00000
G1 X151.33501 Y152.85600 Z66.20000 E1.74550 F2400.00000
G1 X128.40199 Y152.45799 Z66.20000 E0.75690 F2400.00000
G1 X128.78802 Y152.08514 Z66.20000 E0.01771 F2400.00000
G1 X129.69286 Y99.95802 Z66.20000 E1.72045 F2400.00000
G1 X131.73641 Y99.99344 Z66.20000 E0.06745 F2400.00000
G1 X151.86698 Y100.34286 Z66.20000 E0.66441 F2400.00000
G1 X150.96215 Y152.46997 Z66.20000 E1.72045 F2400.00000
G1 X128.78802 Y152.08514 Z66.20000 E0.73186 F2400.00000
G1 X128.40199 Y152.45799 Z66.20000 E0.01771 F2400.00000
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
G1 X123.83914 Y151.99897 Z66.20000 E0.01771 F2400.00000
G1 X104.59502 Y151.66513 Z66.20000 E0.63515 F2400.00000
G1 X105.49886 Y99.53803 Z66.20000 E1.72045 F2400.00000
G1 X120.72743 Y99.80244 Z66.20000 E0.50262 F2400.00000
G1 X124.74397 Y99.87188 Z66.20000 E0.13257 F2400.00000
G1 X123.83914 Y151.99897 Z66.20000 E1.72045 F2400.00000
G1 X124.21200 Y152.38499 Z66.20000 E0.01771 F2400.00000
G1 X124.09500 Y152.38300 Z66.20000 E0.00377 F2400.00000
; Layers: 672
G0 X124.09500 Y152.38300 Z66.40000 F2400.00000
G1 X104.08700 Y152.03600 Z66.40000 E0.66036 F2400.00000
G1 X105.00400 Y99.15000 Z66.40000 E1.74550 F2400.00000
G1 X120.27600 Y99.41500 Z66.40000 E0.50405 F2400.00000
G1 X125.01300 Y99.49700 Z66.40000 E0.15634 F2400.00000
G1 X124.09500 Y152.38300 Z66.40000 E1.74550 F2400.00000
G1 X123.72214 Y151.99697 Z66.40000 E0.01771 F2400.00000
G1 X104.47302 Y151.66313 Z66.40000 E0.63532 F2400.00000
G1 X105.37686 Y99.53603 Z66.40000 E1.72045 F2400.00000
G1 X120.26942 Y99.79444 Z66.40000 E0.49153 F2400.00000
G1 X124.62697 Y99.86988 Z66.40000 E0.14382 F2400.00000
G1 X123.72214 Y151.99697 Z66.40000 E1.72045 F2400.00000
G1 X124.09500 Y152.38300 Z66.40000 E0.01771 F2400.00000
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
G1 X128.90603 Y152.08715 Z66.40000 E0.01771 F2400.00000
G1 X129.80986 Y99.95996 Z66.40000 E1.72046 F2400.00000
G1 X132.04843 Y99.99845 Z66.40000 E0.07388 F2400.00000
G1 X151.98497 Y100.34485 Z66.40000 E0.65801 F2400.00000
G1 X151.08015 Y152.47197 Z66.40000 E1.72045 F2400.00000
G1 X128.90603 Y152.08715 Z66.40000 E0.73186 F2400.00000
G1 X128.52000 Y152.46001 Z66.40000 E0.01771 F2400.00000
G1 X128.63800 Y152.46201 Z66.40000 E0.00380 F2400.00000
; Layers: 675
G0 X128.63800 Y152.46201 Z66.60000 F2400.00000
G1 X129.55499 Y99.57600 Z66.60000 E1.74550 F2400.00000
G1 X132.36700 Y99.62500 Z66.60000 E0.09281 F2400.00000
G1 X152.48900 Y99.97400 Z66.60000 E0.66413 F2400.00000
G1 X151.57100 Y152.86000 Z66.60000 E1.74550 F2400.00000
G1 X128.63800 Y152.46201 Z66.60000 E0.75690 F2400.00000
G1 X129.02402 Y152.08915 Z66.60000 E0.01771 F2400.00000
G1 X129.92786 Y99.96205 Z66.60000 E1.72045 F2400.00000
G1 X132.36041 Y100.00444 Z66.60000 E0.08029 F2400.00000
G1 X152.10297 Y100.34686 Z66.60000 E0.65160 F2400.00000
G1 X151.19814 Y152.47397 Z66.60000 E1.72045 F2400.00000
G1 X129.02402 Y152.08915 Z66.60000 E0.73186 F2400.00000
G1 X128.63800 Y152.46201 Z66.60000 E0.01771 F2400.00000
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
G1 X123.60514 Y151.99497 Z66.60000 E0.01771 F2400.00000
G1 X104.35102 Y151.66113 Z66.60000 E0.63548 F2400.00000
G1 X105.25487 Y99.53402 Z66.60000 E1.72045 F2400.00000
G1 X119.81242 Y99.78644 Z66.60000 E0.48047 F2400.00000
G1 X124.50997 Y99.86787 Z66.60000 E0.15504 F2400.00000
G1 X123.60514 Y151.99497 Z66.60000 E1.72045 F2400.00000
G1 X123.97800 Y152.38100 Z66.60000 E0.01771 F2400.00000
G1 X123.86100 Y152.37900 Z66.60000 E0.00377 F2400.00000
; Layers: 678
G0 X123.86100 Y152.37900 Z66.80000 F2400.00000
G1 X103.84300 Y152.03200 Z66.80000 E0.66069 F2400.00000
G1 X104.76000 Y99.14600 Z66.80000 E1.74550 F2400.00000
G1 X119.36200 Y99.39900 Z66.80000 E0.48194 F2400.00000
G1 X124.77900 Y99.49300 Z66.80000 E0.17879 F2400.00000
G1 X123.86100 Y152.37900 Z66.80000 E1.74550 F2400.00000
G1 X123.48814 Y151.99298 Z66.80000 E0.01771 F2400.00000
G1 X104.22902 Y151.65913 Z66.80000 E0.63565 F2400.00000
G1 X105.13287 Y99.53202 Z66.80000 E1.72045 F2400.00000
G1 X119.35542 Y99.77845 Z66.80000 E0.46941 F2400.00000
G1 X124.39297 Y99.86586 Z66.80000 E0.16626 F2400.00000
G1 X123.48814 Y151.99298 Z66.80000 E1.72045 F2400.00000
G1 X123.86100 Y152.37900 Z66.80000 E0.01771 F2400.00000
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
G1 X129.14202 Y152.09115 Z66.80000 E0.01771 F2400.00000
G1 X130.04587 Y99.96401 Z66.80000 E1.72045 F2400.00000
G1 X132.67342 Y100.00944 Z66.80000 E0.08672 F2400.00000
G1 X152.22097 Y100.34885 Z66.80000 E0.64517 F2400.00000
G1 X151.31714 Y152.47597 Z66.80000 E1.72045 F2400.00000
G1 X129.14202 Y152.09115 Z66.80000 E0.73189 F2400.00000
G1 X128.75600 Y152.46400 Z66.80000 E0.01771 F2400.00000
G1 X128.87399 Y152.46600 Z66.80000 E0.00380 F2400.00000
; Layers: 681
G0 X128.87399 Y152.46600 Z67.00000 F2400.00000
G1 X129.79100 Y99.58000 Z67.00000 E1.74550 F2400.00000
G1 X132.99200 Y99.63600 Z67.00000 E0.10565 F2400.00000
G1 X152.72501 Y99.97800 Z67.00000 E0.65129 F2400.00000
G1 X151.80800 Y152.86400 Z67.00000 E1.74550 F2400.00000
G1 X128.87399 Y152.46600 Z67.00000 E0.75694 F2400.00000
G1 X129.26002 Y152.09315 Z67.00000 E0.01771 F2400.00000
G1 X130.16386 Y99.96608 Z67.00000 E1.72045 F2400.00000
G1 X132.98540 Y100.01544 Z67.00000 E0.09312 F2400.00000
G1 X152.33898 Y100.35086 Z67.00000 E0.63876 F2400.00000
G1 X151.43514 Y152.47797 Z67.00000 E1.72045 F2400.00000
G1 X129.26002 Y152.09315 Z67.00000 E0.73189 F2400.00000
G1 X128.87399 Y152.46600 Z67.00000 E0.01771 F2400.00000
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
G1 X123.37115 Y151.99098 Z67.00000 E0.01771 F2400.00000
G1 X104.10702 Y151.65713 Z67.00000 E0.63581 F2400.00000
G1 X105.01086 Y99.53001 Z67.00000 E1.72045 F2400.00000
G1 X118.89742 Y99.77044 Z67.00000 E0.45833 F2400.00000
G1 X124.27597 Y99.86385 Z67.00000 E0.17752 F2400.00000
G1 X123.37115 Y151.99098 Z67.00000 E1.72045 F2400.00000
G1 X123.74400 Y152.37700 Z67.00000 E0.01771 F2400.00000
G1 X123.62700 Y152.37500 Z67.00000 E0.00377 F2400.00000
; Layers: 684
G0 X123.62700 Y152.37500 Z67.20000 F2400.00000
G1 X103.59800 Y152.02800 Z67.20000 E0.66106 F2400.00000
G1 X104.51600 Y99.14200 Z67.20000 E1.74550 F2400.00000
G1 X118.44700 Y99.38300 Z67.20000 E0.45979 F2400.00000
G1 X124.54400 Y99.48900 Z67.20000 E0.20123 F2400.00000
G1 X123.62700 Y152.37500 Z67.20000 E1.74550 F2400.00000
G1 X123.25414 Y151.98898 Z67.20000 E0.01771 F2400.00000
G1 X103.98403 Y151.65513 Z67.20000 E0.63601 F2400.00000
G1 X104.88886 Y99.52801 Z67.20000 E1.72045 F2400.00000
G1 X118.44042 Y99.76245 Z67.20000 E0.44727 F2400.00000
G1 X124.15798 Y99.86184 Z67.20000 E0.18871 F2400.00000
G1 X123.25414 Y151.98898 Z67.20000 E1.72045 F2400.00000
G1 X123.62700 Y152.37500 Z67.20000 E0.01771 F2400.00000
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
G1 X129.37803 Y152.09514 Z67.20000 E0.01771 F2400.00000
G1 X130.28186 Y99.96804 Z67.20000 E1.72045 F2400.00000
G1 X133.29741 Y100.02044 Z67.20000 E0.09953 F2400.00000
G1 X152.45698 Y100.35286 Z67.20000 E0.63236 F2400.00000
G1 X151.55313 Y152.47997 Z67.20000 E1.72045 F2400.00000
G1 X129.37803 Y152.09514 Z67.20000 E0.73189 F2400.00000
G1 X128.99200 Y152.46800 Z67.20000 E0.01771 F2400.00000
G1 X129.11000 Y152.47000 Z67.20000 E0.00380 F2400.00000
; Layers: 687
G0 X129.11000 Y152.47000 Z67.40000 F2400.00000
G1 X130.02699 Y99.58400 Z67.40000 E1.74550 F2400.00000
G1 X133.61600 Y99.64600 Z67.40000 E0.11845 F2400.00000
G1 X152.96100 Y99.98200 Z67.40000 E0.63848 F2400.00000
G1 X152.04401 Y152.86800 Z67.40000 E1.74550 F2400.00000
G1 X129.11000 Y152.47000 Z67.40000 E0.75694 F2400.00000
G1 X129.49602 Y152.09714 Z67.40000 E0.01771 F2400.00000
G1 X130.39986 Y99.97000 Z67.40000 E1.72045 F2400.00000
G1 X133.60942 Y100.02545 Z67.40000 E0.10593 F2400.00000
G1 X152.57498 Y100.35485 Z67.40000 E0.62596 F2400.00000
G1 X151.67114 Y152.48197 Z67.40000 E1.72045 F2400.00000
G1 X129.49602 Y152.09714 Z67.40000 E0.73189 F2400.00000
G1 X129.11000 Y152.47000 Z67.40000 E0.01771 F2400.00000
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
G1 X123.13714 Y151.98699 Z67.40000 E0.01771 F2400.00000
G1 X103.86203 Y151.65313 Z67.40000 E0.63617 F2400.00000
G1 X104.76685 Y99.52600 Z67.40000 E1.72045 F2400.00000
G1 X117.98342 Y99.75444 Z67.40000 E0.43621 F2400.00000
G1 X124.04098 Y99.85984 Z67.40000 E0.19993 F2400.00000
G1 X123.13714 Y151.98699 Z67.40000 E1.72045 F2400.00000
G1 X123.51000 Y152.37300 Z67.40000 E0.01771 F2400.00000
G1 X123.39300 Y152.37100 Z67.40000 E0.00377 F2400.00000
; Layers: 690
G0 X123.39300 Y152.37100 Z67.60000 F2400.00000
G1 X103.35400 Y152.02299 Z67.60000 E0.66139 F2400.00000
G1 X104.27200 Y99.13700 Z67.60000 E1.74550 F2400.00000
G1 X117.53300 Y99.36700 Z67.60000 E0.43768 F2400.00000
G1 X124.31000 Y99.48500 Z67.60000 E0.22367 F2400.00000
G1 X123.39300 Y152.37100 Z67.60000 E1.74550 F2400.00000
G1 X123.02013 Y151.98497 Z67.60000 E0.01771 F2400.00000
G1 X103.74003 Y151.65014 Z67.60000 E0.63634 F2400.00000
G1 X104.64486 Y99.52302 Z67.60000 E1.72045 F2400.00000
G1 X117.52640 Y99.74644 Z67.60000 E0.42515 F2400.00000
G1 X123.92398 Y99.85784 Z67.60000 E0.21115 F2400.00000
G1 X123.02013 Y151.98497 Z67.60000 E1.72045 F2400.00000
G1 X123.39300 Y152.37100 Z67.60000 E0.01771 F2400.00000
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
G1 X129.61303 Y152.09914 Z67.60000 E0.01771 F2400.00000
G1 X130.51786 Y99.97206 Z67.60000 E1.72045 F2400.00000
G1 X133.92139 Y100.03144 Z67.60000 E0.11233 F2400.00000
G1 X152.69297 Y100.35687 Z67.60000 E0.61956 F2400.00000
G1 X151.78914 Y152.48397 Z67.60000 E1.72045 F2400.00000
G1 X129.61303 Y152.09914 Z67.60000 E0.73192 F2400.00000
G1 X129.22701 Y152.47200 Z67.60000 E0.01771 F2400.00000
G1 X129.34500 Y152.47400 Z67.60000 E0.00380 F2400.00000
; Layers: 693
G0 X129.34500 Y152.47400 Z67.80000 F2400.00000
G1 X130.26300 Y99.58800 Z67.80000 E1.74550 F2400.00000
G1 X134.24001 Y99.65700 Z67.80000 E0.13126 F2400.00000
G1 X153.19701 Y99.98600 Z67.80000 E0.62568 F2400.00000
G1 X152.28000 Y152.87199 Z67.80000 E1.74550 F2400.00000
G1 X129.34500 Y152.47400 Z67.80000 E0.75697 F2400.00000
G1 X129.73103 Y152.10114 Z67.80000 E0.01771 F2400.00000
G1 X130.63586 Y99.97402 Z67.80000 E1.72045 F2400.00000
G1 X134.23342 Y100.03644 Z67.80000 E0.11874 F2400.00000
G1 X152.81098 Y100.35886 Z67.80000 E0.61315 F2400.00000
G1 X151.90714 Y152.48597 Z67.80000 E1.72045 F2400.00000
G1 X129.73103 Y152.10114 Z67.80000 E0.73192 F2400.00000
G1 X129.34500 Y152.47400 Z67.80000 E0.01771 F2400.00000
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
G1 X122.90314 Y151.98297 Z67.80000 E0.01771 F2400.00000
G1 X103.61802 Y151.64814 Z67.80000 E0.63650 F2400.00000
G1 X104.52187 Y99.52105 Z67.80000 E1.72045 F2400.00000
G1 X117.06842 Y99.73944 Z67.80000 E0.41410 F2400.00000
G1 X123.80698 Y99.85589 Z67.80000 E0.22241 F2400.00000
G1 X122.90314 Y151.98297 Z67.80000 E1.72045 F2400.00000
G1 X123.27600 Y152.36900 Z67.80000 E0.01771 F2400.00000
G1 X123.15900 Y152.36700 Z67.80000 E0.00377 F2400.00000
; Layers: 696
G0 X123.15900 Y152.36700 Z68.00000 F2400.00000
G1 X103.11000 Y152.01900 Z68.00000 E0.66172 F2400.00000
G1 X104.02700 Y99.13300 Z68.00000 E1.74550 F2400.00000
G1 X116.61800 Y99.35200 Z68.00000 E0.41557 F2400.00000
G1 X124.07600 Y99.48100 Z68.00000 E0.24615 F2400.00000
G1 X123.15900 Y152.36700 Z68.00000 E1.74550 F2400.00000
G1 X122.78613 Y151.98098 Z68.00000 E0.01771 F2400.00000
G1 X103.49602 Y151.64614 Z68.00000 E0.63667 F2400.00000
G1 X104.39986 Y99.51905 Z68.00000 E1.72045 F2400.00000
G1 X116.61141 Y99.73144 Z68.00000 E0.40304 F2400.00000
G1 X123.68997 Y99.85388 Z68.00000 E0.23363 F2400.00000
G1 X122.78613 Y151.98098 Z68.00000 E1.72045 F2400.00000
G1 X123.15900 Y152.36700 Z68.00000 E0.01771 F2400.00000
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
G1 X129.84902 Y152.10314 Z68.00000 E0.01771 F2400.00000
G1 X130.75287 Y99.97608 Z68.00000 E1.72045 F2400.00000
G1 X134.54639 Y100.04244 Z68.00000 E0.12521 F2400.00000
G1 X152.92898 Y100.36087 Z68.00000 E0.60672 F2400.00000
G1 X152.02513 Y152.48797 Z68.00000 E1.72045 F2400.00000
G1 X129.84902 Y152.10314 Z68.00000 E0.73192 F2400.00000
G1 X129.46300 Y152.47600 Z68.00000 E0.01771 F2400.00000
G1 X129.58099 Y152.47800 Z68.00000 E0.00380 F2400.00000
; Layers: 699
G0 X129.58099 Y152.47800 Z68.20000 F2400.00000
G1 X130.49800 Y99.59200 Z68.20000 E1.74550 F2400.00000
G1 X134.86501 Y99.66800 Z68.20000 E0.14413 F2400.00000
G1 X153.43300 Y99.99000 Z68.20000 E0.61284 F2400.00000
G1 X152.51601 Y152.87601 Z68.20000 E1.74550 F2400.00000
G1 X129.58099 Y152.47800 Z68.20000 E0.75697 F2400.00000
G1 X129.96702 Y152.10514 Z68.20000 E0.01771 F2400.00000
G1 X130.87086 Y99.97805 Z68.20000 E1.72045 F2400.00000
G1 X134.85841 Y100.04744 Z68.20000 E0.13161 F2400.00000
G1 X153.04698 Y100.36286 Z68.20000 E0.60031 F2400.00000
G1 X152.14314 Y152.48998 Z68.20000 E1.72045 F2400.00000
G1 X129.96702 Y152.10514 Z68.20000 E0.73192 F2400.00000
G1 X129.58099 Y152.47800 Z68.20000 E0.01771 F2400.00000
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
G1 X122.66914 Y151.97898 Z68.20000 E0.01771 F2400.00000
G1 X103.37402 Y151.64414 Z68.20000 E0.63683 F2400.00000
G1 X104.27786 Y99.51703 Z68.20000 E1.72045 F2400.00000
G1 X116.15442 Y99.72344 Z68.20000 E0.39199 F2400.00000
G1 X123.57298 Y99.85187 Z68.20000 E0.24485 F2400.00000
G1 X122.66914 Y151.97898 Z68.20000 E1.72045 F2400.00000
G1 X123.04200 Y152.36501 Z68.20000 E0.01771 F2400.00000
G1 X122.92500 Y152.36301 Z68.20000 E0.00377 F2400.00000
; Layers: 702
G0 X122.92500 Y152.36301 Z68.40000 F2400.00000
G1 X102.86600 Y152.01500 Z68.40000 E0.66205 F2400.00000
G1 X103.78300 Y99.12900 Z68.40000 E1.74550 F2400.00000
G1 X115.70300 Y99.33600 Z68.40000 E0.39342 F2400.00000
G1 X123.84200 Y99.47700 Z68.40000 E0.26863 F2400.00000
G1 X122.92500 Y152.36301 Z68.40000 E1.74550 F2400.00000
G1 X122.55214 Y151.97698 Z68.40000 E0.01771 F2400.00000
G1 X103.25202 Y151.64214 Z68.40000 E0.63700 F2400.00000
G1 X104.15586 Y99.51503 Z68.40000 E1.72045 F2400.00000
G1 X115.69642 Y99.71544 Z68.40000 E0.38090 F2400.00000
G1 X123.45598 Y99.84987 Z68.40000 E0.25610 F2400.00000
G1 X122.55214 Y151.97698 Z68.40000 E1.72045 F2400.00000
G1 X122.92500 Y152.36301 Z68.40000 E0.01771 F2400.00000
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
G1 X130.08503 Y152.10714 Z68.40000 E0.01771 F2400.00000
G1 X130.98886 Y99.98010 Z68.40000 E1.72045 F2400.00000
G1 X135.17039 Y100.05345 Z68.40000 E0.13801 F2400.00000
G1 X153.16597 Y100.36487 Z68.40000 E0.59394 F2400.00000
G1 X152.26115 Y152.49198 Z68.40000 E1.72045 F2400.00000
G1 X130.08503 Y152.10714 Z68.40000 E0.73192 F2400.00000
G1 X129.69901 Y152.48000 Z68.40000 E0.01771 F2400.00000
G1 X129.81700 Y152.48199 Z68.40000 E0.00380 F2400.00000
; Layers: 705
G0 X129.81700 Y152.48199 Z68.60000 F2400.00000
G1 X130.73399 Y99.59600 Z68.60000 E1.74550 F2400.00000
G1 X135.48900 Y99.67900 Z68.60000 E0.15694 F2400.00000
G1 X153.67000 Y99.99400 Z68.60000 E0.60006 F2400.00000
G1 X152.75200 Y152.88000 Z68.60000 E1.74550 F2400.00000
G1 X129.81700 Y152.48199 Z68.60000 E0.75697 F2400.00000
G1 X130.20302 Y152.10914 Z68.60000 E0.01771 F2400.00000
G1 X131.10686 Y99.98207 Z68.60000 E1.72045 F2400.00000
G1 X135.48240 Y100.05844 Z68.60000 E0.14441 F2400.00000
G1 X153.28397 Y100.36687 Z68.60000 E0.58754 F2400.00000
G1 X152.37914 Y152.49398 Z68.60000 E1.72045 F2400.00000
G1 X130.20302 Y152.10914 Z68.60000 E0.73192 F2400.00000
G1 X129.81700 Y152.48199 Z68.60000 E0.01771 F2400.00000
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
G1 X122.43513 Y151.97497 Z68.60000 E0.01771 F2400.00000
G1 X103.13003 Y151.64014 Z68.60000 E0.63716 F2400.00000
G1 X104.03387 Y99.51303 Z68.60000 E1.72045 F2400.00000
G1 X115.23942 Y99.70745 Z68.60000 E0.36984 F2400.00000
G1 X123.33898 Y99.84786 Z68.60000 E0.26733 F2400.00000
G1 X122.43513 Y151.97497 Z68.60000 E1.72045 F2400.00000
G1 X122.80800 Y152.36099 Z68.60000 E0.01771 F2400.00000
G1 X122.69100 Y152.35899 Z68.60000 E0.00377 F2400.00000
; Layers: 708
G0 X122.69100 Y152.35899 Z68.80000 F2400.00000
G1 X102.62200 Y152.01100 Z68.80000 E0.66238 F2400.00000
G1 X103.53900 Y99.12500 Z68.80000 E1.74550 F2400.00000
G1 X114.78900 Y99.32000 Z68.80000 E0.37131 F2400.00000
G1 X123.60800 Y99.47300 Z68.80000 E0.29107 F2400.00000
G1 X122.69100 Y152.35899 Z68.80000 E1.74550 F2400.00000
G1 X122.31814 Y151.97297 Z68.80000 E0.01771 F2400.00000
G1 X103.00802 Y151.63814 Z68.80000 E0.63733 F2400.00000
G1 X103.91187 Y99.51102 Z68.80000 E1.72045 F2400.00000
G1 X114.78242 Y99.69944 Z68.80000 E0.35878 F2400.00000
G1 X123.22198 Y99.84586 Z68.80000 E0.27855 F2400.00000
G1 X122.31814 Y151.97297 Z68.80000 E1.72045 F2400.00000
G1 X122.69100 Y152.35899 Z68.80000 E0.01771 F2400.00000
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
G1 X130.32102 Y152.11213 Z68.80000 E0.01771 F2400.00000
G1 X131.22487 Y99.98496 Z68.80000 E1.72046 F2400.00000
G1 X135.79445 Y100.06344 Z68.80000 E0.15082 F2400.00000
G1 X153.40197 Y100.36886 Z68.80000 E0.58114 F2400.00000
G1 X152.49714 Y152.49599 Z68.80000 E1.72045 F2400.00000
G1 X130.32102 Y152.11213 Z68.80000 E0.73192 F2400.00000
G1 X129.93500 Y152.48500 Z68.80000 E0.01771 F2400.00000
G1 X130.05299 Y152.48700 Z68.80000 E0.00380 F2400.00000
; Layers: 711
G0 X130.05299 Y152.48700 Z69.00000 F2400.00000
G1 X130.97000 Y99.60100 Z69.00000 E1.74550 F2400.00000
G1 X136.11301 Y99.69000 Z69.00000 E0.16974 F2400.00000
G1 X153.90601 Y99.99800 Z69.00000 E0.58726 F2400.00000
G1 X152.98801 Y152.88400 Z69.00000 E1.74550 F2400.00000
G1 X130.05299 Y152.48700 Z69.00000 E0.75697 F2400.00000
G1 X130.43902 Y152.11412 Z69.00000 E0.01771 F2400.00000
G1 X131.34287 Y99.98701 Z69.00000 E1.72045 F2400.00000
G1 X136.10644 Y100.06945 Z69.00000 E0.15722 F2400.00000
G1 X153.51998 Y100.37088 Z69.00000 E0.57473 F2400.00000
G1 X152.61515 Y152.49799 Z69.00000 E1.72045 F2400.00000
G1 X130.43902 Y152.11412 Z69.00000 E0.73192 F2400.00000
G1 X130.05299 Y152.48700 Z69.00000 E0.01771 F2400.00000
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
G1 X122.20113 Y151.97097 Z69.00000 E0.01771 F2400.00000
G1 X102.88503 Y151.63614 Z69.00000 E0.63753 F2400.00000
G1 X103.78986 Y99.50901 Z69.00000 E1.72045 F2400.00000
G1 X114.32442 Y99.69144 Z69.00000 E0.34769 F2400.00000
G1 X123.10498 Y99.84386 Z69.00000 E0.28980 F2400.00000
G1 X122.20113 Y151.97097 Z69.00000 E1.72045 F2400.00000
G1 X122.57400 Y152.35699 Z69.00000 E0.01771 F2400.00000
G1 X122.45700 Y152.35500 Z69.00000 E0.00377 F2400.00000
; Layers: 714
G0 X122.45700 Y152.35500 Z69.20000 F2400.00000
G1 X102.37700 Y152.00700 Z69.20000 E0.66274 F2400.00000
G1 X103.29500 Y99.12100 Z69.20000 E1.74550 F2400.00000
G1 X113.87400 Y99.30400 Z69.20000 E0.34916 F2400.00000
G1 X123.37400 Y99.46900 Z69.20000 E0.31355 F2400.00000
G1 X122.45700 Y152.35500 Z69.20000 E1.74550 F2400.00000
G1 X122.08414 Y151.96898 Z69.20000 E0.01771 F2400.00000
G1 X102.76303 Y151.63414 Z69.20000 E0.63769 F2400.00000
G1 X103.66786 Y99.50701 Z69.20000 E1.72045 F2400.00000
G1 X113.86742 Y99.68344 Z69.20000 E0.33664 F2400.00000
G1 X122.98798 Y99.84185 Z69.20000 E0.30102 F2400.00000
G1 X122.08414 Y151.96898 Z69.20000 E1.72045 F2400.00000
G1 X122.45700 Y152.35500 Z69.20000 E0.01771 F2400.00000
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
G1 X130.55703 Y152.11612 Z69.20000 E0.01771 F2400.00000
G1 X131.46086 Y99.98898 Z69.20000 E1.72045 F2400.00000
G1 X136.41844 Y100.07444 Z69.20000 E0.16362 F2400.00000
G1 X153.63798 Y100.37287 Z69.20000 E0.56833 F2400.00000
G1 X152.73413 Y152.49999 Z69.20000 E1.72045 F2400.00000
G1 X130.55703 Y152.11612 Z69.20000 E0.73195 F2400.00000
G1 X130.17101 Y152.48900 Z69.20000 E0.01771 F2400.00000
G1 X130.28799 Y152.49100 Z69.20000 E0.00377 F2400.00000
; Layers: 717
G0 X130.28799 Y152.49100 Z69.40000 F2400.00000
G1 X131.20599 Y99.60500 Z69.40000 E1.74550 F2400.00000
G1 X136.73801 Y99.70100 Z69.40000 E0.18258 F2400.00000
G1 X154.14200 Y100.00200 Z69.40000 E0.57442 F2400.00000
G1 X153.22501 Y152.88800 Z69.40000 E1.74550 F2400.00000
G1 X130.28799 Y152.49100 Z69.40000 E0.75703 F2400.00000
G1 X130.67402 Y152.11812 Z69.40000 E0.01771 F2400.00000
G1 X131.57885 Y99.99103 Z69.40000 E1.72045 F2400.00000
G1 X136.73143 Y100.08044 Z69.40000 E0.17006 F2400.00000
G1 X153.75598 Y100.37488 Z69.40000 E0.56189 F2400.00000
G1 X152.85214 Y152.50199 Z69.40000 E1.72045 F2400.00000
G1 X130.67402 Y152.11812 Z69.40000 E0.73199 F2400.00000
G1 X130.28799 Y152.49100 Z69.40000 E0.01771 F2400.00000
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
G1 X121.96713 Y151.96696 Z69.40000 E0.01771 F2400.00000
G1 X102.64102 Y151.63115 Z69.40000 E0.63786 F2400.00000
G1 X103.54486 Y99.50403 Z69.40000 E1.72045 F2400.00000
G1 X113.41041 Y99.67544 Z69.40000 E0.32561 F2400.00000
G1 X122.87098 Y99.83985 Z69.40000 E0.31225 F2400.00000
G1 X121.96713 Y151.96696 Z69.40000 E1.72045 F2400.00000
G1 X122.34000 Y152.35300 Z69.40000 E0.01771 F2400.00000
G1 X122.22300 Y152.35100 Z69.40000 E0.00377 F2400.00000
; Layers: 720
G0 X122.22300 Y152.35100 Z69.60000 F2400.00000
G1 X102.13300 Y152.00200 Z69.60000 E0.66307 F2400.00000
G1 X103.05000 Y99.11600 Z69.60000 E1.74550 F2400.00000
G1 X112.96000 Y99.28800 Z69.60000 E0.32708 F2400.00000
G1 X123.14000 Y99.46500 Z69.60000 E0.33599 F2400.00000
G1 X122.22300 Y152.35100 Z69.60000 E1.74550 F2400.00000
G1 X121.85014 Y151.96496 Z69.60000 E0.01771 F2400.00000
G1 X102.51903 Y151.62915 Z69.60000 E0.63802 F2400.00000
G1 X103.42287 Y99.50203 Z69.60000 E1.72045 F2400.00000
G1 X112.95341 Y99.66744 Z69.60000 E0.31456 F2400.00000
G1 X122.75398 Y99.83784 Z69.60000 E0.32347 F2400.00000
G1 X121.85014 Y151.96496 Z69.60000 E1.72045 F2400.00000
G1 X122.22300 Y152.35100 Z69.60000 E0.01771 F2400.00000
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
G1 X130.79204 Y152.12014 Z69.60000 E0.01771 F2400.00000
G1 X131.69686 Y99.99301 Z69.60000 E1.72045 F2400.00000
G1 X137.04343 Y100.08544 Z69.60000 E0.17646 F2400.00000
G1 X153.87397 Y100.37785 Z69.60000 E0.55549 F2400.00000
G1 X152.97014 Y152.50498 Z69.60000 E1.72045 F2400.00000
G1 X130.79204 Y152.12014 Z69.60000 E0.73199 F2400.00000
G1 X130.40601 Y152.49300 Z69.60000 E0.01771 F2400.00000
G1 X130.52400 Y152.49500 Z69.60000 E0.00380 F2400.00000
; Layers: 723
G0 X130.52400 Y152.49500 Z69.80000 F2400.00000
G1 X131.44099 Y99.60900 Z69.80000 E1.74550 F2400.00000
G1 X137.36200 Y99.71100 Z69.80000 E0.19542 F2400.00000
G1 X154.37801 Y100.00700 Z69.80000 E0.56161 F2400.00000
G1 X153.46100 Y152.89301 Z69.80000 E1.74550 F2400.00000
G1 X130.52400 Y152.49500 Z69.80000 E0.75703 F2400.00000
G1 X130.91002 Y152.12214 Z69.80000 E0.01771 F2400.00000
G1 X131.81386 Y99.99498 Z69.80000 E1.72045 F2400.00000
G1 X137.35543 Y100.09044 Z69.80000 E0.18290 F2400.00000
G1 X153.99198 Y100.37985 Z69.80000 E0.54909 F2400.00000
G1 X153.08813 Y152.50698 Z69.80000 E1.72045 F2400.00000
G1 X130.91002 Y152.12214 Z69.80000 E0.73199 F2400.00000
G1 X130.52400 Y152.49500 Z69.80000 E0.01771 F2400.00000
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
G1 X121.73314 Y151.96297 Z69.80000 E0.01771 F2400.00000
G1 X102.39702 Y151.62715 Z69.80000 E0.63819 F2400.00000
G1 X103.30087 Y99.50002 Z69.80000 E1.72045 F2400.00000
G1 X112.49541 Y99.65944 Z69.80000 E0.30347 F2400.00000
G1 X122.63698 Y99.83584 Z69.80000 E0.33472 F2400.00000
G1 X121.73314 Y151.96297 Z69.80000 E1.72045 F2400.00000
G1 X122.10600 Y152.34900 Z69.80000 E0.01771 F2400.00000
G1 X121.98900 Y152.34700 Z69.80000 E0.00377 F2400.00000
; Layers: 726
G0 X121.98900 Y152.34700 Z70.00000 F2400.00000
G1 X101.88900 Y151.99800 Z70.00000 E0.66340 F2400.00000
G1 X102.80600 Y99.11200 Z70.00000 E1.74550 F2400.00000
G1 X112.04500 Y99.27200 Z70.00000 E0.30493 F2400.00000
G1 X122.90600 Y99.46100 Z70.00000 E0.35847 F2400.00000
G1 X121.98900 Y152.34700 Z70.00000 E1.74550 F2400.00000
G1 X121.61613 Y151.96097 Z70.00000 E0.01771 F2400.00000
G1 X102.27502 Y151.62515 Z70.00000 E0.63835 F2400.00000
G1 X103.17886 Y99.49801 Z70.00000 E1.72045 F2400.00000
G1 X112.03841 Y99.65145 Z70.00000 E0.29241 F2400.00000
G1 X122.51998 Y99.83384 Z70.00000 E0.34594 F2400.00000
G1 X121.61613 Y151.96097 Z70.00000 E1.72045 F2400.00000
G1 X121.98900 Y152.34700 Z70.00000 E0.01771 F2400.00000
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
G1 X131.02802 Y152.12414 Z70.00000 E0.01771 F2400.00000
G1 X131.93187 Y99.99702 Z70.00000 E1.72045 F2400.00000
G1 X137.66741 Y100.09645 Z70.00000 E0.18930 F2400.00000
G1 X154.10998 Y100.38186 Z70.00000 E0.54269 F2400.00000
G1 X153.20613 Y152.50898 Z70.00000 E1.72045 F2400.00000
G1 X131.02802 Y152.12414 Z70.00000 E0.73199 F2400.00000
G1 X130.64200 Y152.49699 Z70.00000 E0.01771 F2400.00000
G1 X130.75999 Y152.49899 Z70.00000 E0.00380 F2400.00000
; Layers: 729
G0 X130.75999 Y152.49899 Z70.20000 F2400.00000
G1 X131.67700 Y99.61300 Z70.20000 E1.74550 F2400.00000
G1 X137.98599 Y99.72200 Z70.20000 E0.20823 F2400.00000
G1 X154.61400 Y100.01100 Z70.20000 E0.54881 F2400.00000
G1 X153.69701 Y152.89700 Z70.20000 E1.74550 F2400.00000
G1 X130.75999 Y152.49899 Z70.20000 E0.75704 F2400.00000
G1 X131.14602 Y152.12613 Z70.20000 E0.01771 F2400.00000
G1 X132.04987 Y99.99900 Z70.20000 E1.72045 F2400.00000
G1 X137.97942 Y100.10144 Z70.20000 E0.19570 F2400.00000
G1 X154.22798 Y100.38385 Z70.20000 E0.53628 F2400.00000
G1 X153.32414 Y152.51098 Z70.20000 E1.72045 F2400.00000
G1 X131.14602 Y152.12613 Z70.20000 E0.73199 F2400.00000
G1 X130.75999 Y152.49899 Z70.20000 E0.01771 F2400.00000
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
G1 X121.49914 Y151.95897 Z70.20000 E0.01771 F2400.00000
G1 X102.15302 Y151.62315 Z70.20000 E0.63852 F2400.00000
G1 X103.05686 Y99.49601 Z70.20000 E1.72045 F2400.00000
G1 X111.58141 Y99.64344 Z70.20000 E0.28135 F2400.00000
G1 X122.40298 Y99.83184 Z70.20000 E0.35717 F2400.00000
G1 X121.49914 Y151.95897 Z70.20000 E1.72045 F2400.00000
G1 X121.87200 Y152.34500 Z70.20000 E0.01771 F2400.00000
G1 X121.75500 Y152.34300 Z70.20000 E0.00377 F2400.00000
; Layers: 732
G0 X121.75500 Y152.34300 Z70.40000 F2400.00000
G1 X101.64500 Y151.99400 Z70.40000 E0.66373 F2400.00000
G1 X102.56200 Y99.10800 Z70.40000 E1.74550 F2400.00000
G1 X111.13000 Y99.25600 Z70.40000 E0.28279 F2400.00000
G1 X122.67200 Y99.45700 Z70.40000 E0.38094 F2400.00000
G1 X121.75500 Y152.34300 Z70.40000 E1.74550 F2400.00000
G1 X121.38213 Y151.95697 Z70.40000 E0.01771 F2400.00000
G1 X102.03102 Y151.62115 Z70.40000 E0.63868 F2400.00000
G1 X102.93486 Y99.49400 Z70.40000 E1.72045 F2400.00000
G1 X111.12342 Y99.63544 Z70.40000 E0.27026 F2400.00000
G1 X122.28598 Y99.82984 Z70.40000 E0.36842 F2400.00000
G1 X121.38213 Y151.95697 Z70.40000 E1.72045 F2400.00000
G1 X121.75500 Y152.34300 Z70.40000 E0.01771 F2400.00000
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
G1 X131.26403 Y152.12815 Z70.40000 E0.01771 F2400.00000
G1 X132.16786 Y100.00103 Z70.40000 E1.72045 F2400.00000
G1 X138.29142 Y100.10744 Z70.40000 E0.20211 F2400.00000
G1 X154.34597 Y100.38586 Z70.40000 E0.52988 F2400.00000
G1 X153.44214 Y152.51298 Z70.40000 E1.72045 F2400.00000
G1 X131.26403 Y152.12815 Z70.40000 E0.73199 F2400.00000
G1 X130.87801 Y152.50101 Z70.40000 E0.01771 F2400.00000
G1 X130.99600 Y152.50301 Z70.40000 E0.00380 F2400.00000
; Layers: 735
G0 X130.99600 Y152.50301 Z70.60000 F2400.00000
G1 X131.91299 Y99.61700 Z70.60000 E1.74550 F2400.00000
G1 X138.61099 Y99.73300 Z70.60000 E0.22107 F2400.00000
G1 X154.85001 Y100.01500 Z70.60000 E0.53597 F2400.00000
G1 X153.93300 Y152.90100 Z70.60000 E1.74550 F2400.00000
G1 X130.99600 Y152.50301 Z70.60000 E0.75703 F2400.00000
G1 X131.38202 Y152.13015 Z70.60000 E0.01771 F2400.00000
G1 X132.28586 Y100.00301 Z70.60000 E1.72045 F2400.00000
G1 X138.60441 Y100.11244 Z70.60000 E0.20854 F2400.00000
G1 X154.46398 Y100.38785 Z70.60000 E0.52344 F2400.00000
G1 X153.56014 Y152.51497 Z70.60000 E1.72045 F2400.00000
G1 X131.38202 Y152.13015 Z70.60000 E0.73199 F2400.00000
G1 X130.99600 Y152.50301 Z70.60000 E0.01771 F2400.00000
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
G1 X121.26514 Y151.95498 Z70.60000 E0.01771 F2400.00000
G1 X101.90803 Y151.61914 Z70.60000 E0.63888 F2400.00000
G1 X102.81286 Y99.49204 Z70.60000 E1.72045 F2400.00000
G1 X110.66641 Y99.62844 Z70.60000 E0.25921 F2400.00000
G1 X122.16898 Y99.82787 Z70.60000 E0.37964 F2400.00000
G1 X121.26514 Y151.95498 Z70.60000 E1.72045 F2400.00000
G1 X121.63800 Y152.34100 Z70.60000 E0.01771 F2400.00000
G1 X121.52100 Y152.33900 Z70.60000 E0.00377 F2400.00000
; Layers: 738
G0 X121.52100 Y152.33900 Z70.80000 F2400.00000
G1 X101.40000 Y151.99001 Z70.80000 E0.66409 F2400.00000
G1 X102.31800 Y99.10400 Z70.80000 E1.74550 F2400.00000
G1 X110.21600 Y99.24100 Z70.80000 E0.26067 F2400.00000
G1 X122.43800 Y99.45300 Z70.80000 E0.40339 F2400.00000
G1 X121.52100 Y152.33900 Z70.80000 E1.74550 F2400.00000
G1 X121.14814 Y151.95298 Z70.80000 E0.01771 F2400.00000
G1 X101.78603 Y151.61714 Z70.80000 E0.63905 F2400.00000
G1 X102.69086 Y99.49002 Z70.80000 E1.72045 F2400.00000
G1 X110.20942 Y99.62044 Z70.80000 E0.24815 F2400.00000
G1 X122.05198 Y99.82586 Z70.80000 E0.39086 F2400.00000
G1 X121.14814 Y151.95298 Z70.80000 E1.72045 F2400.00000
G1 X121.52100 Y152.33900 Z70.80000 E0.01771 F2400.00000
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
G1 X131.50002 Y152.13215 Z70.80000 E0.01771 F2400.00000
G1 X132.40387 Y100.00500 Z70.80000 E1.72045 F2400.00000
G1 X138.91643 Y100.11744 Z70.80000 E0.21495 F2400.00000
G1 X154.58297 Y100.38984 Z70.80000 E0.51707 F2400.00000
G1 X153.67814 Y152.51697 Z70.80000 E1.72045 F2400.00000
G1 X131.50002 Y152.13215 Z70.80000 E0.73199 F2400.00000
G1 X131.11400 Y152.50500 Z70.80000 E0.01771 F2400.00000
G1 X131.23100 Y152.50700 Z70.80000 E0.00377 F2400.00000
; Layers: 741
G0 X131.23100 Y152.50700 Z71.00000 F2400.00000
G1 X132.14900 Y99.62100 Z71.00000 E1.74550 F2400.00000
G1 X139.23500 Y99.74400 Z71.00000 E0.23387 F2400.00000
G1 X155.08701 Y100.01900 Z71.00000 E0.52319 F2400.00000
G1 X154.16901 Y152.90500 Z71.00000 E1.74550 F2400.00000
G1 X131.23100 Y152.50700 Z71.00000 E0.75707 F2400.00000
G1 X131.61703 Y152.13414 Z71.00000 E0.01771 F2400.00000
G1 X132.52186 Y100.00703 Z71.00000 E1.72045 F2400.00000
G1 X139.22842 Y100.12345 Z71.00000 E0.22135 F2400.00000
G1 X154.70098 Y100.39186 Z71.00000 E0.51067 F2400.00000
G1 X153.79615 Y152.51897 Z71.00000 E1.72045 F2400.00000
G1 X131.61703 Y152.13414 Z71.00000 E0.73202 F2400.00000
G1 X131.23100 Y152.50700 Z71.00000 E0.01771 F2400.00000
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
G1 X121.03114 Y151.95096 Z71.00000 E0.01771 F2400.00000
G1 X101.66402 Y151.61416 Z71.00000 E0.63921 F2400.00000
G1 X102.56786 Y99.48706 Z71.00000 E1.72045 F2400.00000
G1 X109.75140 Y99.61244 Z71.00000 E0.23709 F2400.00000
G1 X121.93498 Y99.82386 Z71.00000 E0.40212 F2400.00000
G1 X121.03114 Y151.95096 Z71.00000 E1.72045 F2400.00000
G1 X121.40400 Y152.33701 Z71.00000 E0.01771 F2400.00000
G1 X121.28700 Y152.33501 Z71.00000 E0.00377 F2400.00000
; Layers: 744
G0 X121.28700 Y152.33501 Z71.20000 F2400.00000
G1 X101.15600 Y151.98500 Z71.20000 E0.66442 F2400.00000
G1 X102.07300 Y99.09900 Z71.20000 E1.74550 F2400.00000
G1 X109.30100 Y99.22500 Z71.20000 E0.23856 F2400.00000
G1 X122.20400 Y99.44900 Z71.20000 E0.42586 F2400.00000
G1 X121.28700 Y152.33501 Z71.20000 E1.74550 F2400.00000
G1 X120.91414 Y151.94897 Z71.20000 E0.01771 F2400.00000
G1 X101.54202 Y151.61215 Z71.20000 E0.63938 F2400.00000
G1 X102.44586 Y99.48506 Z71.20000 E1.72045 F2400.00000
G1 X109.29440 Y99.60444 Z71.20000 E0.22604 F2400.00000
G1 X121.81798 Y99.82185 Z71.20000 E0.41334 F2400.00000
G1 X120.91414 Y151.94897 Z71.20000 E1.72045 F2400.00000
G1 X121.28700 Y152.33501 Z71.20000 E0.01771 F2400.00000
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
G1 X131.73503 Y152.13614 Z71.20000 E0.01771 F2400.00000
G1 X132.63986 Y100.00901 Z71.20000 E1.72045 F2400.00000
G1 X139.54042 Y100.12844 Z71.20000 E0.22775 F2400.00000
G1 X154.81897 Y100.39386 Z71.20000 E0.50427 F2400.00000
G1 X153.91415 Y152.52097 Z71.20000 E1.72045 F2400.00000
G1 X131.73503 Y152.13614 Z71.20000 E0.73202 F2400.00000
G1 X131.34900 Y152.50900 Z71.20000 E0.01771 F2400.00000
G1 X131.46700 Y152.51100 Z71.20000 E0.00380 F2400.00000
; Layers: 747
G0 X131.46700 Y152.51100 Z71.40000 F2400.00000
G1 X132.38400 Y99.62500 Z71.40000 E1.74550 F2400.00000
G1 X139.85899 Y99.75500 Z71.40000 E0.24671 F2400.00000
G1 X155.32300 Y100.02300 Z71.40000 E0.51039 F2400.00000
G1 X154.40500 Y152.90900 Z71.40000 E1.74550 F2400.00000
G1 X131.46700 Y152.51100 Z71.40000 E0.75707 F2400.00000
G1 X131.85302 Y152.13814 Z71.40000 E0.01771 F2400.00000
G1 X132.75687 Y100.01104 Z71.40000 E1.72045 F2400.00000
G1 X139.85241 Y100.13444 Z71.40000 E0.23419 F2400.00000
G1 X154.93697 Y100.39587 Z71.40000 E0.49787 F2400.00000
G1 X154.03214 Y152.52297 Z71.40000 E1.72045 F2400.00000
G1 X131.85302 Y152.13814 Z71.40000 E0.73202 F2400.00000
G1 X131.46700 Y152.51100 Z71.40000 E0.01771 F2400.00000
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
G1 X120.79614 Y151.94598 Z71.40000 E0.01771 F2400.00000
G1 X101.42002 Y151.61014 Z71.40000 E0.63951 F2400.00000
G1 X102.32386 Y99.48305 Z71.40000 E1.72045 F2400.00000
G1 X108.83742 Y99.59645 Z71.40000 E0.21498 F2400.00000
G1 X121.70097 Y99.81888 Z71.40000 E0.42456 F2400.00000
G1 X120.79614 Y151.94598 Z71.40000 E1.72045 F2400.00000
G1 X121.16900 Y152.33200 Z71.40000 E0.01771 F2400.00000
G1 X121.05200 Y152.33000 Z71.40000 E0.00377 F2400.00000
; Layers: 750
G0 X121.05200 Y152.33000 Z71.60000 F2400.00000
G1 X100.91200 Y151.98100 Z71.60000 E0.66472 F2400.00000
G1 X101.82900 Y99.09500 Z71.60000 E1.74550 F2400.00000
G1 X108.38700 Y99.20900 Z71.60000 E0.21645 F2400.00000
G1 X121.97000 Y99.44400 Z71.60000 E0.44831 F2400.00000
G1 X121.05200 Y152.33000 Z71.60000 E1.74550 F2400.00000
G1 X120.67915 Y151.94398 Z71.60000 E0.01771 F2400.00000
G1 X101.29802 Y151.60814 Z71.60000 E0.63967 F2400.00000
G1 X102.20187 Y99.48104 Z71.60000 E1.72045 F2400.00000
G1 X108.38042 Y99.58844 Z71.60000 E0.20392 F2400.00000
G1 X121.58397 Y99.81688 Z71.60000 E0.43578 F2400.00000
G1 X120.67915 Y151.94398 Z71.60000 E1.72045 F2400.00000
G1 X121.05200 Y152.33000 Z71.60000 E0.01771 F2400.00000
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
G1 X131.97103 Y152.14014 Z71.60000 E0.01771 F2400.00000
G1 X132.87486 Y100.01302 Z71.60000 E1.72045 F2400.00000
G1 X140.16442 Y100.13945 Z71.60000 E0.24059 F2400.00000
G1 X155.05497 Y100.39786 Z71.60000 E0.49146 F2400.00000
G1 X154.15114 Y152.52497 Z71.60000 E1.72045 F2400.00000
G1 X131.97103 Y152.14014 Z71.60000 E0.73205 F2400.00000
G1 X131.58501 Y152.51300 Z71.60000 E0.01771 F2400.00000
G1 X131.70300 Y152.51500 Z71.60000 E0.00380 F2400.00000
; Layers: 753
G0 X131.70300 Y152.51500 Z71.80000 F2400.00000
G1 X132.62000 Y99.62900 Z71.80000 E1.74550 F2400.00000
G1 X140.48399 Y99.76600 Z71.80000 E0.25955 F2400.00000
G1 X155.55901 Y100.02700 Z71.80000 E0.49755 F2400.00000
G1 X154.64200 Y152.91299 Z71.80000 E1.74550 F2400.00000
G1 X131.70300 Y152.51500 Z71.80000 E0.75710 F2400.00000
G1 X132.08902 Y152.14214 Z71.80000 E0.01771 F2400.00000
G1 X132.99286 Y100.01505 Z71.80000 E1.72045 F2400.00000
G1 X140.47740 Y100.14544 Z71.80000 E0.24703 F2400.00000
G1 X155.17298 Y100.39987 Z71.80000 E0.48503 F2400.00000
G1 X154.26913 Y152.52697 Z71.80000 E1.72045 F2400.00000
G1 X132.08902 Y152.14214 Z71.80000 E0.73205 F2400.00000
G1 X131.70300 Y152.51500 Z71.80000 E0.01771 F2400.00000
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
G1 X120.56214 Y151.94199 Z71.80000 E0.01771 F2400.00000
G1 X101.17602 Y151.60613 Z71.80000 E0.63984 F2400.00000
G1 X102.07986 Y99.47903 Z71.80000 E1.72045 F2400.00000
G1 X107.92242 Y99.58044 Z71.80000 E0.19283 F2400.00000
G1 X121.46697 Y99.81488 Z71.80000 E0.44704 F2400.00000
G1 X120.56214 Y151.94199 Z71.80000 E1.72045 F2400.00000
G1 X120.93500 Y152.32800 Z71.80000 E0.01771 F2400.00000
G1 X120.81800 Y152.32600 Z71.80000 E0.00377 F2400.00000
; Layers: 756
G0 X120.81800 Y152.32600 Z72.00000 F2400.00000
G1 X100.66800 Y151.97701 Z72.00000 E0.66505 F2400.00000
G1 X101.58500 Y99.09100 Z72.00000 E1.74550 F2400.00000
G1 X107.47200 Y99.19300 Z72.00000 E0.19430 F2400.00000
G1 X121.73600 Y99.44000 Z72.00000 E0.47078 F2400.00000
G1 X120.81800 Y152.32600 Z72.00000 E1.74550 F2400.00000
G1 X120.44514 Y151.93999 Z72.00000 E0.01771 F2400.00000
G1 X101.05402 Y151.60413 Z72.00000 E0.64000 F2400.00000
G1 X101.95786 Y99.47702 Z72.00000 E1.72045 F2400.00000
G1 X107.46543 Y99.57244 Z72.00000 E0.18178 F2400.00000
G1 X121.34997 Y99.81287 Z72.00000 E0.45826 F2400.00000
G1 X120.44514 Y151.93999 Z72.00000 E1.72045 F2400.00000
G1 X120.81800 Y152.32600 Z72.00000 E0.01771 F2400.00000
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
G1 X132.20702 Y152.14414 Z72.00000 E0.01771 F2400.00000
G1 X133.11087 Y100.01703 Z72.00000 E1.72045 F2400.00000
G1 X140.78942 Y100.15045 Z72.00000 E0.25343 F2400.00000
G1 X155.29098 Y100.40186 Z72.00000 E0.47862 F2400.00000
G1 X154.38713 Y152.52897 Z72.00000 E1.72045 F2400.00000
G1 X132.20702 Y152.14414 Z72.00000 E0.73205 F2400.00000
G1 X131.82100 Y152.51700 Z72.00000 E0.01771 F2400.00000
G1 X131.93900 Y152.51900 Z72.00000 E0.00380 F2400.00000
; Layers: 759
G0 X131.93900 Y152.51900 Z72.20000 F2400.00000
G1 X132.85600 Y99.63300 Z72.20000 E1.74550 F2400.00000
G1 X141.10800 Y99.77600 Z72.20000 E0.27236 F2400.00000
G1 X155.79500 Y100.03100 Z72.20000 E0.48474 F2400.00000
G1 X154.87801 Y152.91701 Z72.20000 E1.74550 F2400.00000
G1 X131.93900 Y152.51900 Z72.20000 E0.75710 F2400.00000
G1 X132.32502 Y152.14614 Z72.20000 E0.01771 F2400.00000
G1 X133.22887 Y100.01902 Z72.20000 E1.72045 F2400.00000
G1 X141.10142 Y100.15544 Z72.20000 E0.25983 F2400.00000
G1 X155.40898 Y100.40385 Z72.20000 E0.47222 F2400.00000
G1 X154.50514 Y152.53098 Z72.20000 E1.72045 F2400.00000
G1 X132.32502 Y152.14614 Z72.20000 E0.73205 F2400.00000
G1 X131.93900 Y152.51900 Z72.20000 E0.01771 F2400.00000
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
G1 X120.32814 Y151.93799 Z72.20000 E0.01771 F2400.00000
G1 X100.93103 Y151.60213 Z72.20000 E0.64020 F2400.00000
G1 X101.83585 Y99.47500 Z72.20000 E1.72045 F2400.00000
G1 X107.00843 Y99.56444 Z72.20000 E0.17072 F2400.00000
G1 X121.23297 Y99.81087 Z72.20000 E0.46948 F2400.00000
G1 X120.32814 Y151.93799 Z72.20000 E1.72045 F2400.00000
G1 X120.70100 Y152.32401 Z72.20000 E0.01771 F2400.00000
G1 X120.58400 Y152.32201 Z72.20000 E0.00377 F2400.00000
; Layers: 762
G0 X120.58400 Y152.32201 Z72.40000 F2400.00000
G1 X100.42300 Y151.97301 Z72.40000 E0.66541 F2400.00000
G1 X101.34100 Y99.08700 Z72.40000 E1.74550 F2400.00000
G1 X106.55700 Y99.17700 Z72.40000 E0.17215 F2400.00000
G1 X121.50200 Y99.43600 Z72.40000 E0.49326 F2400.00000
G1 X120.58400 Y152.32201 Z72.40000 E1.74550 F2400.00000
G1 X120.21114 Y151.93599 Z72.40000 E0.01771 F2400.00000
G1 X100.80903 Y151.60013 Z72.40000 E0.64037 F2400.00000
G1 X101.71386 Y99.47299 Z72.40000 E1.72045 F2400.00000
G1 X106.55044 Y99.55645 Z72.40000 E0.15963 F2400.00000
G1 X121.11597 Y99.80886 Z72.40000 E0.48073 F2400.00000
G1 X120.21114 Y151.93599 Z72.40000 E1.72045 F2400.00000
G1 X120.58400 Y152.32201 Z72.40000 E0.01771 F2400.00000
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
G1 X132.44303 Y152.14814 Z72.40000 E0.01771 F2400.00000
G1 X133.34686 Y100.02105 Z72.40000 E1.72045 F2400.00000
G1 X141.41341 Y100.16144 Z72.40000 E0.26624 F2400.00000
G1 X155.52697 Y100.40587 Z72.40000 E0.46582 F2400.00000
G1 X154.62314 Y152.53298 Z72.40000 E1.72045 F2400.00000
G1 X132.44303 Y152.14814 Z72.40000 E0.73205 F2400.00000
G1 X132.05701 Y152.52100 Z72.40000 E0.01771 F2400.00000
G1 X132.17400 Y152.52299 Z72.40000 E0.00377 F2400.00000
; Layers: 765
G0 X132.17400 Y152.52299 Z72.60000 F2400.00000
G1 X133.09200 Y99.63700 Z72.60000 E1.74550 F2400.00000
G1 X141.73199 Y99.78700 Z72.60000 E0.28516 F2400.00000
G1 X156.03101 Y100.03500 Z72.60000 E0.47194 F2400.00000
G1 X155.11400 Y152.92101 Z72.60000 E1.74550 F2400.00000
G1 X132.17400 Y152.52299 Z72.60000 E0.75713 F2400.00000
G1 X132.56003 Y152.15014 Z72.60000 E0.01771 F2400.00000
G1 X133.46485 Y100.02303 Z72.60000 E1.72045 F2400.00000
G1 X141.72541 Y100.16645 Z72.60000 E0.27264 F2400.00000
G1 X155.64498 Y100.40787 Z72.60000 E0.45942 F2400.00000
G1 X154.74113 Y152.53498 Z72.60000 E1.72045 F2400.00000
G1 X132.56003 Y152.15014 Z72.60000 E0.73209 F2400.00000
G1 X132.17400 Y152.52299 Z72.60000 E0.01771 F2400.00000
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
G1 X120.09415 Y151.93400 Z72.60000 E0.01771 F2400.00000
G1 X100.68702 Y151.59812 Z72.60000 E0.64053 F2400.00000
G1 X101.59087 Y99.47097 Z72.60000 E1.72045 F2400.00000
G1 X106.09344 Y99.54844 Z72.60000 E0.14861 F2400.00000
G1 X120.99897 Y99.80686 Z72.60000 E0.49196 F2400.00000
G1 X120.09415 Y151.93400 Z72.60000 E1.72045 F2400.00000
G1 X120.46700 Y152.32001 Z72.60000 E0.01771 F2400.00000
G1 X120.35000 Y152.31799 Z72.60000 E0.00377 F2400.00000
; Layers: 768
G0 X120.35000 Y152.31799 Z72.80000 F2400.00000
G1 X100.17900 Y151.96800 Z72.80000 E0.66574 F2400.00000
G1 X101.09600 Y99.08200 Z72.80000 E1.74550 F2400.00000
G1 X105.64300 Y99.16100 Z72.80000 E0.15007 F2400.00000
G1 X121.26800 Y99.43200 Z72.80000 E0.51570 F2400.00000
G1 X120.35000 Y152.31799 Z72.80000 E1.74550 F2400.00000
G1 X119.97714 Y151.93197 Z72.80000 E0.01771 F2400.00000
G1 X100.56502 Y151.59514 Z72.80000 E0.64070 F2400.00000
G1 X101.46886 Y99.46804 Z72.80000 E1.72045 F2400.00000
G1 X105.63641 Y99.54045 Z72.80000 E0.13755 F2400.00000
G1 X120.88197 Y99.80486 Z72.80000 E0.50318 F2400.00000
G1 X119.97714 Y151.93197 Z72.80000 E1.72045 F2400.00000
G1 X120.35000 Y152.31799 Z72.80000 E0.01771 F2400.00000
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
G1 X132.67804 Y152.15213 Z72.80000 E0.01771 F2400.00000
G1 X133.58286 Y100.02506 Z72.80000 E1.72045 F2400.00000
G1 X142.03742 Y100.17244 Z72.80000 E0.27904 F2400.00000
G1 X155.76298 Y100.40988 Z72.80000 E0.45301 F2400.00000
G1 X154.85913 Y152.53698 Z72.80000 E1.72045 F2400.00000
G1 X132.67804 Y152.15213 Z72.80000 E0.73209 F2400.00000
G1 X132.29201 Y152.52499 Z72.80000 E0.01771 F2400.00000
G1 X132.41000 Y152.52699 Z72.80000 E0.00380 F2400.00000
; Layers: 771
G0 X132.41000 Y152.52699 Z73.00000 F2400.00000
G1 X133.32800 Y99.64100 Z73.00000 E1.74550 F2400.00000
G1 X142.35699 Y99.79800 Z73.00000 E0.29800 F2400.00000
G1 X156.26700 Y100.03900 Z73.00000 E0.45910 F2400.00000
G1 X155.35001 Y152.92500 Z73.00000 E1.74550 F2400.00000
G1 X132.41000 Y152.52699 Z73.00000 E0.75713 F2400.00000
G1 X132.79603 Y152.15413 Z73.00000 E0.01771 F2400.00000
G1 X133.70086 Y100.02704 Z73.00000 E1.72045 F2400.00000
G1 X142.35041 Y100.17744 Z73.00000 E0.28548 F2400.00000
G1 X155.88098 Y100.41187 Z73.00000 E0.44658 F2400.00000
G1 X154.97714 Y152.53898 Z73.00000 E1.72045 F2400.00000
G1 X132.79603 Y152.15413 Z73.00000 E0.73209 F2400.00000
G1 X132.41000 Y152.52699 Z73.00000 E0.01771 F2400.00000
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
G1 X119.86014 Y151.92997 Z73.00000 E0.01771 F2400.00000
G1 X100.44302 Y151.59314 Z73.00000 E0.64086 F2400.00000
G1 X101.34686 Y99.46602 Z73.00000 E1.72045 F2400.00000
G1 X105.17842 Y99.53244 Z73.00000 E0.12646 F2400.00000
G1 X120.76398 Y99.80286 Z73.00000 E0.51440 F2400.00000
G1 X119.86014 Y151.92997 Z73.00000 E1.72045 F2400.00000
G1 X120.23300 Y152.31599 Z73.00000 E0.01771 F2400.00000
G1 X120.11600 Y152.31400 Z73.00000 E0.00377 F2400.00000
; Layers: 774
G0 X120.11600 Y152.31400 Z73.20000 F2400.00000
G1 X99.93500 Y151.96400 Z73.20000 E0.66607 F2400.00000
G1 X100.85200 Y99.07800 Z73.20000 E1.74550 F2400.00000
G1 X104.72800 Y99.14500 Z73.20000 E0.12793 F2400.00000
G1 X121.03300 Y99.42800 Z73.20000 E0.53815 F2400.00000
G1 X120.11600 Y152.31400 Z73.20000 E1.74550 F2400.00000
G1 X119.74313 Y151.92797 Z73.20000 E0.01771 F2400.00000
G1 X100.32102 Y151.59114 Z73.20000 E0.64103 F2400.00000
G1 X101.22486 Y99.46400 Z73.20000 E1.72045 F2400.00000
G1 X104.72142 Y99.52444 Z73.20000 E0.11540 F2400.00000
G1 X120.64698 Y99.80086 Z73.20000 E0.52562 F2400.00000
G1 X119.74313 Y151.92797 Z73.20000 E1.72045 F2400.00000
G1 X120.11600 Y152.31400 Z73.20000 E0.01771 F2400.00000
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
G1 X132.91402 Y152.15615 Z73.20000 E0.01771 F2400.00000
G1 X133.81787 Y100.02902 Z73.20000 E1.72045 F2400.00000
G1 X142.66242 Y100.18244 Z73.20000 E0.29191 F2400.00000
G1 X155.99997 Y100.41386 Z73.20000 E0.44021 F2400.00000
G1 X155.09515 Y152.54098 Z73.20000 E1.72045 F2400.00000
G1 X132.91402 Y152.15615 Z73.20000 E0.73209 F2400.00000
G1 X132.52800 Y152.52901 Z73.20000 E0.01771 F2400.00000
G1 X132.64600 Y152.53200 Z73.20000 E0.00380 F2400.00000
; Layers: 777
G0 X132.64600 Y152.53200 Z73.40000 F2400.00000
G1 X133.56300 Y99.64600 Z73.40000 E1.74550 F2400.00000
G1 X142.98100 Y99.80900 Z73.40000 E0.31084 F2400.00000
G1 X156.50400 Y100.04300 Z73.40000 E0.44633 F2400.00000
G1 X155.58600 Y152.92900 Z73.40000 E1.74550 F2400.00000
G1 X132.64600 Y152.53200 Z73.40000 E0.75713 F2400.00000
G1 X133.03202 Y152.15912 Z73.40000 E0.01771 F2400.00000
G1 X133.93587 Y100.03201 Z73.40000 E1.72045 F2400.00000
G1 X142.97444 Y100.18844 Z73.40000 E0.29832 F2400.00000
G1 X156.11797 Y100.41588 Z73.40000 E0.43380 F2400.00000
G1 X155.21314 Y152.54299 Z73.40000 E1.72045 F2400.00000
G1 X133.03202 Y152.15912 Z73.40000 E0.73209 F2400.00000
G1 X132.64600 Y152.53200 Z73.40000 E0.01771 F2400.00000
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
G1 X119.62614 Y151.92597 Z73.40000 E0.01771 F2400.00000
G1 X100.19903 Y151.58914 Z73.40000 E0.64119 F2400.00000
G1 X101.10287 Y99.46198 Z73.40000 E1.72046 F2400.00000
G1 X104.26444 Y99.51644 Z73.40000 E0.10435 F2400.00000
G1 X120.52998 Y99.79886 Z73.40000 E0.53684 F2400.00000
G1 X119.62614 Y151.92597 Z73.40000 E1.72045 F2400.00000
G1 X119.99900 Y152.31200 Z73.40000 E0.01771 F2400.00000
G1 X119.88200 Y152.31000 Z73.40000 E0.00377 F2400.00000
; Layers: 780
G0 X119.88200 Y152.31000 Z73.60000 F2400.00000
G1 X99.69100 Y151.96001 Z73.60000 E0.66640 F2400.00000
G1 X100.60800 Y99.07400 Z73.60000 E1.74550 F2400.00000
G1 X103.81300 Y99.13000 Z73.60000 E0.10578 F2400.00000
G1 X120.79900 Y99.42400 Z73.60000 E0.56062 F2400.00000
G1 X119.88200 Y152.31000 Z73.60000 E1.74550 F2400.00000
G1 X119.50914 Y151.92398 Z73.60000 E0.01771 F2400.00000
G1 X100.07702 Y151.58714 Z73.60000 E0.64136 F2400.00000
G1 X100.98086 Y99.46007 Z73.60000 E1.72045 F2400.00000
G1 X103.80640 Y99.50944 Z73.60000 E0.09326 F2400.00000
G1 X120.41298 Y99.79688 Z73.60000 E0.54810 F2400.00000
G1 X119.50914 Y151.92398 Z73.60000 E1.72045 F2400.00000
G1 X119.88200 Y152.31000 Z73.60000 E0.01771 F2400.00000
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
G1 X133.15003 Y152.16112 Z73.60000 E0.01771 F2400.00000
G1 X134.05386 Y100.03400 Z73.60000 E1.72045 F2400.00000
G1 X143.28643 Y100.19345 Z73.60000 E0.30472 F2400.00000
G1 X156.23596 Y100.41787 Z73.60000 E0.42740 F2400.00000
G1 X155.33114 Y152.54499 Z73.60000 E1.72045 F2400.00000
G1 X133.15003 Y152.16112 Z73.60000 E0.73209 F2400.00000
G1 X132.76401 Y152.53400 Z73.60000 E0.01771 F2400.00000
G1 X132.88200 Y152.53600 Z73.60000 E0.00380 F2400.00000
; Layers: 783
G0 X132.88200 Y152.53600 Z73.80000 F2400.00000
G1 X133.79900 Y99.65000 Z73.80000 E1.74550 F2400.00000
G1 X143.60500 Y99.82000 Z73.80000 E0.32365 F2400.00000
G1 X156.74001 Y100.04800 Z73.80000 E0.43352 F2400.00000
G1 X155.82201 Y152.93401 Z73.80000 E1.74550 F2400.00000
G1 X132.88200 Y152.53600 Z73.80000 E0.75713 F2400.00000
G1 X133.26803 Y152.16314 Z73.80000 E0.01771 F2400.00000
G1 X134.17186 Y100.03602 Z73.80000 E1.72045 F2400.00000
G1 X143.59841 Y100.19944 Z73.80000 E0.31112 F2400.00000
G1 X156.35398 Y100.42085 Z73.80000 E0.42100 F2400.00000
G1 X155.44915 Y152.54798 Z73.80000 E1.72045 F2400.00000
G1 X133.26803 Y152.16314 Z73.80000 E0.73209 F2400.00000
G1 X132.88200 Y152.53600 Z73.80000 E0.01771 F2400.00000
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
G1 X119.39214 Y151.92198 Z73.80000 E0.01771 F2400.00000
G1 X99.95403 Y151.58513 Z73.80000 E0.64155 F2400.00000
G1 X100.85886 Y99.45805 Z73.80000 E1.72045 F2400.00000
G1 X103.34941 Y99.50144 Z73.80000 E0.08220 F2400.00000
G1 X120.29598 Y99.79487 Z73.80000 E0.55932 F2400.00000
G1 X119.39214 Y151.92198 Z73.80000 E1.72045 F2400.00000
G1 X119.76500 Y152.30800 Z73.80000 E0.01771 F2400.00000
G1 X119.64800 Y152.30600 Z73.80000 E0.00377 F2400.00000
; Layers: 786
G0 X119.64800 Y152.30600 Z74.00000 F2400.00000
G1 X99.44600 Y151.95599 Z74.00000 E0.66677 F2400.00000
G1 X100.36400 Y99.07000 Z74.00000 E1.74550 F2400.00000
G1 X102.89900 Y99.11400 Z74.00000 E0.08367 F2400.00000
G1 X120.56500 Y99.42000 Z74.00000 E0.58307 F2400.00000
G1 X119.64800 Y152.30600 Z74.00000 E1.74550 F2400.00000
G1 X119.27514 Y151.91998 Z74.00000 E0.01771 F2400.00000
G1 X99.83203 Y151.58312 Z74.00000 E0.64172 F2400.00000
G1 X100.73685 Y99.45603 Z74.00000 E1.72045 F2400.00000
G1 X102.89242 Y99.49344 Z74.00000 E0.07114 F2400.00000
G1 X120.17898 Y99.79287 Z74.00000 E0.57054 F2400.00000
G1 X119.27514 Y151.91998 Z74.00000 E1.72045 F2400.00000
G1 X119.64800 Y152.30600 Z74.00000 E0.01771 F2400.00000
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
G1 X133.38602 Y152.16513 Z74.00000 E0.01771 F2400.00000
G1 X134.28987 Y100.03801 Z74.00000 E1.72045 F2400.00000
G1 X143.91043 Y100.20444 Z74.00000 E0.31753 F2400.00000
G1 X156.47198 Y100.42285 Z74.00000 E0.41459 F2400.00000
G1 X155.56813 Y152.54998 Z74.00000 E1.72045 F2400.00000
G1 X133.38602 Y152.16513 Z74.00000 E0.73212 F2400.00000
G1 X133.00000 Y152.53799 Z74.00000 E0.01771 F2400.00000
G1 X133.11800 Y152.53999 Z74.00000 E0.00380 F2400.00000
; Layers: 789
G0 X133.11800 Y152.53999 Z74.20000 F2400.00000
G1 X134.03500 Y99.65400 Z74.20000 E1.74550 F2400.00000
G1 X144.22900 Y99.83100 Z74.20000 E0.33645 F2400.00000
G1 X156.97600 Y100.05200 Z74.20000 E0.42071 F2400.00000
G1 X156.05901 Y152.93800 Z74.20000 E1.74550 F2400.00000
G1 X133.11800 Y152.53999 Z74.20000 E0.75717 F2400.00000
G1 X133.50402 Y152.16713 Z74.20000 E0.01771 F2400.00000
G1 X134.40787 Y100.04003 Z74.20000 E1.72045 F2400.00000
G1 X144.22242 Y100.21044 Z74.20000 E0.32393 F2400.00000
G1 X156.58998 Y100.42487 Z74.20000 E0.40819 F2400.00000
G1 X155.68614 Y152.55198 Z74.20000 E1.72045 F2400.00000
G1 X133.50402 Y152.16713 Z74.20000 E0.73212 F2400.00000
G1 X133.11800 Y152.53999 Z74.20000 E0.01771 F2400.00000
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
G1 X119.15813 Y151.91799 Z74.20000 E0.01771 F2400.00000
G1 X99.71002 Y151.58112 Z74.20000 E0.64188 F2400.00000
G1 X100.61386 Y99.45400 Z74.20000 E1.72045 F2400.00000
G1 X102.43544 Y99.48545 Z74.20000 E0.06012 F2400.00000
G1 X120.06198 Y99.79087 Z74.20000 E0.58176 F2400.00000
G1 X119.15813 Y151.91799 Z74.20000 E1.72045 F2400.00000
G1 X119.53100 Y152.30400 Z74.20000 E0.01771 F2400.00000
G1 X119.41400 Y152.30200 Z74.20000 E0.00377 F2400.00000
; Layers: 792
G0 X119.41400 Y152.30200 Z74.40000 F2400.00000
G1 X99.20200 Y151.95100 Z74.40000 E0.66710 F2400.00000
G1 X100.11900 Y99.06500 Z74.40000 E1.74550 F2400.00000
G1 X101.98400 Y99.09800 Z74.40000 E0.06155 F2400.00000
G1 X120.33100 Y99.41600 Z74.40000 E0.60554 F2400.00000
G1 X119.41400 Y152.30200 Z74.40000 E1.74550 F2400.00000
G1 X119.04114 Y151.91597 Z74.40000 E0.01771 F2400.00000
G1 X99.58803 Y151.57815 Z74.40000 E0.64205 F2400.00000
G1 X100.49186 Y99.45116 Z74.40000 E1.72045 F2400.00000
G1 X101.97736 Y99.47744 Z74.40000 E0.04903 F2400.00000
G1 X119.94498 Y99.78887 Z74.40000 E0.59302 F2400.00000
G1 X119.04114 Y151.91597 Z74.40000 E1.72045 F2400.00000
G1 X119.41400 Y152.30200 Z74.40000 E0.01771 F2400.00000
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
G1 X133.62103 Y152.16915 Z74.40000 E0.01771 F2400.00000
G1 X134.52586 Y100.04202 Z74.40000 E1.72045 F2400.00000
G1 X144.53543 Y100.21544 Z74.40000 E0.33037 F2400.00000
G1 X156.70797 Y100.42685 Z74.40000 E0.40175 F2400.00000
G1 X155.80414 Y152.55398 Z74.40000 E1.72045 F2400.00000
G1 X133.62103 Y152.16915 Z74.40000 E0.73215 F2400.00000
G1 X133.23500 Y152.54201 Z74.40000 E0.01771 F2400.00000
G1 X133.35300 Y152.54401 Z74.40000 E0.00380 F2400.00000
; Layers: 795
G0 X133.35300 Y152.54401 Z74.60000 F2400.00000
G1 X134.27100 Y99.65800 Z74.60000 E1.74550 F2400.00000
G1 X144.85400 Y99.84100 Z74.60000 E0.34929 F2400.00000
G1 X157.21201 Y100.05600 Z74.60000 E0.40788 F2400.00000
G1 X156.29500 Y152.94200 Z74.60000 E1.74550 F2400.00000
G1 X133.35300 Y152.54401 Z74.60000 E0.75720 F2400.00000
G1 X133.73903 Y152.17115 Z74.60000 E0.01771 F2400.00000
G1 X134.64385 Y100.04400 Z74.60000 E1.72045 F2400.00000
G1 X144.84742 Y100.22045 Z74.60000 E0.33677 F2400.00000
G1 X156.82598 Y100.42884 Z74.60000 E0.39535 F2400.00000
G1 X155.92213 Y152.55598 Z74.60000 E1.72045 F2400.00000
G1 X133.73903 Y152.17115 Z74.60000 E0.73215 F2400.00000
G1 X133.35300 Y152.54401 Z74.60000 E0.01771 F2400.00000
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
G1 X118.92413 Y151.91397 Z74.60000 E0.01771 F2400.00000
G1 X99.46602 Y151.57615 Z74.60000 E0.64221 F2400.00000
G1 X100.36986 Y99.44914 Z74.60000 E1.72045 F2400.00000
G1 X101.52036 Y99.46944 Z74.60000 E0.03797 F2400.00000
G1 X119.82797 Y99.78687 Z74.60000 E0.60424 F2400.00000
G1 X118.92413 Y151.91397 Z74.60000 E1.72045 F2400.00000
G1 X119.29700 Y152.30000 Z74.60000 E0.01771 F2400.00000
G1 X119.18000 Y152.29800 Z74.60000 E0.00377 F2400.00000
; Layers: 798
G0 X119.18000 Y152.29800 Z74.80000 F2400.00000
G1 X98.95800 Y151.94701 Z74.80000 E0.66743 F2400.00000
G1 X99.87500 Y99.06100 Z74.80000 E1.74550 F2400.00000
G1 X101.07000 Y99.08200 Z74.80000 E0.03944 F2400.00000
G1 X120.09700 Y99.41200 Z74.80000 E0.62799 F2400.00000
G1 X119.18000 Y152.29800 Z74.80000 E1.74550 F2400.00000
G1 X118.80714 Y151.91198 Z74.80000 E0.01771 F2400.00000
G1 X99.34402 Y151.57415 Z74.80000 E0.64238 F2400.00000
G1 X100.24786 Y99.44711 Z74.80000 E1.72045 F2400.00000
G1 X101.06337 Y99.46144 Z74.80000 E0.02692 F2400.00000
G1 X119.71098 Y99.78486 Z74.80000 E0.61546 F2400.00000
G1 X118.80714 Y151.91198 Z74.80000 E1.72045 F2400.00000
G1 X119.18000 Y152.29800 Z74.80000 E0.01771 F2400.00000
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
G1 X133.85702 Y152.17314 Z74.80000 E0.01771 F2400.00000
G1 X134.76086 Y100.04603 Z74.80000 E1.72045 F2400.00000
G1 X145.15942 Y100.22644 Z74.80000 E0.34320 F2400.00000
G1 X156.94398 Y100.43086 Z74.80000 E0.38895 F2400.00000
G1 X156.04013 Y152.55797 Z74.80000 E1.72045 F2400.00000
G1 X133.85702 Y152.17314 Z74.80000 E0.73215 F2400.00000
G1 X133.47099 Y152.54601 Z74.80000 E0.01771 F2400.00000
G1 X133.58900 Y152.54800 Z74.80000 E0.00380 F2400.00000
; Layers: 801
G0 X133.58900 Y152.54800 Z75.00000 F2400.00000
G1 X134.50600 Y99.66200 Z75.00000 E1.74550 F2400.00000
G1 X145.47800 Y99.85200 Z75.00000 E0.36213 F2400.00000
G1 X157.44800 Y100.06000 Z75.00000 E0.39507 F2400.00000
G1 X156.53101 Y152.94600 Z75.00000 E1.74550 F2400.00000
G1 X133.58900 Y152.54800 Z75.00000 E0.75720 F2400.00000
G1 X133.97503 Y152.17514 Z75.00000 E0.01771 F2400.00000
G1 X134.87886 Y100.04802 Z75.00000 E1.72045 F2400.00000
G1 X145.47141 Y100.23144 Z75.00000 E0.34961 F2400.00000
G1 X157.06198 Y100.43285 Z75.00000 E0.38255 F2400.00000
G1 X156.15814 Y152.55997 Z75.00000 E1.72045 F2400.00000
G1 X133.97503 Y152.17514 Z75.00000 E0.73215 F2400.00000
G1 X133.58900 Y152.54800 Z75.00000 E0.01771 F2400.00000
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
G1 X118.69014 Y151.90998 Z75.00000 E0.01771 F2400.00000
G1 X99.22202 Y151.57215 Z75.00000 E0.64254 F2400.00000
G1 X100.12586 Y99.44507 Z75.00000 E1.72045 F2400.00000
G1 X100.60540 Y99.45344 Z75.00000 E0.01583 F2400.00000
G1 X119.59398 Y99.78286 Z75.00000 E0.62672 F2400.00000
G1 X118.69014 Y151.90998 Z75.00000 E1.72045 F2400.00000
G1 X119.06300 Y152.29601 Z75.00000 E0.01771 F2400.00000
G1 X118.94600 Y152.29401 Z75.00000 E0.00377 F2400.00000
; Layers: 804
G0 X118.94600 Y152.29401 Z75.20000 F2400.00000
G1 X98.71400 Y151.94299 Z75.20000 E0.66776 F2400.00000
G1 X99.63100 Y99.05700 Z75.20000 E1.74550 F2400.00000
G1 X100.15500 Y99.06600 Z75.20000 E0.01729 F2400.00000
G1 X119.86300 Y99.40800 Z75.20000 E0.65046 F2400.00000
G1 X118.94600 Y152.29401 Z75.20000 E1.74550 F2400.00000
G1 X118.57314 Y151.90798 Z75.20000 E0.01771 F2400.00000
G1 X99.10002 Y151.57013 Z75.20000 E0.64271 F2400.00000
G1 X100.00386 Y99.44296 Z75.20000 E1.72046 F2400.00000
G1 X100.14845 Y99.44545 Z75.20000 E0.00477 F2400.00000
G1 X119.47698 Y99.78086 Z75.20000 E0.63794 F2400.00000
G1 X118.57314 Y151.90798 Z75.20000 E1.72045 F2400.00000
G1 X118.94600 Y152.29401 Z75.20000 E0.01771 F2400.00000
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
G1 X134.09302 Y152.17714 Z75.20000 E0.01771 F2400.00000
G1 X134.99686 Y100.05004 Z75.20000 E1.72045 F2400.00000
G1 X145.78341 Y100.23744 Z75.20000 E0.35601 F2400.00000
G1 X157.17997 Y100.43487 Z75.20000 E0.37614 F2400.00000
G1 X156.27614 Y152.56197 Z75.20000 E1.72045 F2400.00000
G1 X134.09302 Y152.17714 Z75.20000 E0.73215 F2400.00000
G1 X133.70700 Y152.55000 Z75.20000 E0.01771 F2400.00000
G1 X133.82500 Y152.55200 Z75.20000 E0.00380 F2400.00000
; Layers: 807
G0 X133.82500 Y152.55200 Z75.40000 F2400.00000
G1 X134.74200 Y99.66600 Z75.40000 E1.74550 F2400.00000
G1 X146.10201 Y99.86300 Z75.40000 E0.37494 F2400.00000
G1 X157.68401 Y100.06400 Z75.40000 E0.38226 F2400.00000
G1 X156.76700 Y152.95000 Z75.40000 E1.74550 F2400.00000
G1 X133.82500 Y152.55200 Z75.40000 E0.75720 F2400.00000
G1 X134.21102 Y152.17914 Z75.40000 E0.01771 F2400.00000
G1 X135.11487 Y100.05202 Z75.40000 E1.72045 F2400.00000
G1 X146.09542 Y100.24244 Z75.40000 E0.36241 F2400.00000
G1 X157.29798 Y100.43686 Z75.40000 E0.36974 F2400.00000
G1 X156.39413 Y152.56397 Z75.40000 E1.72045 F2400.00000
G1 X134.21102 Y152.17914 Z75.40000 E0.73215 F2400.00000
G1 X133.82500 Y152.55200 Z75.40000 E0.01771 F2400.00000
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
G1 X118.45614 Y151.90598 Z75.40000 E0.01771 F2400.00000
G1 X98.97703 Y151.56813 Z75.40000 E0.64291 F2400.00000
G1 X99.88186 Y99.44075 Z75.40000 E1.72046 F2400.00000
G1 X119.35998 Y99.77885 Z75.40000 E0.64287 F2400.00000
G1 X118.45614 Y151.90598 Z75.40000 E1.72045 F2400.00000
G1 X118.82900 Y152.29201 Z75.40000 E0.01771 F2400.00000
G1 X118.71200 Y152.28999 Z75.40000 E0.00377 F2400.00000
; Layers: 810
G0 X118.71200 Y152.28999 Z75.60000 F2400.00000
G1 X98.46900 Y151.93900 Z75.60000 E0.66812 F2400.00000
G1 X99.38700 Y99.05300 Z75.60000 E1.74550 F2400.00000
G1 X119.62900 Y99.40400 Z75.60000 E0.66809 F2400.00000
G1 X118.71200 Y152.28999 Z75.60000 E1.74550 F2400.00000
G1 X118.33913 Y151.90397 Z75.60000 E0.01771 F2400.00000
G1 X98.85503 Y151.56613 Z75.60000 E0.64307 F2400.00000
G1 X99.75986 Y99.43902 Z75.60000 E1.72045 F2400.00000
G1 X119.24298 Y99.77686 Z75.60000 E0.64304 F2400.00000
G1 X118.33913 Y151.90397 Z75.60000 E1.72045 F2400.00000
G1 X118.71200 Y152.28999 Z75.60000 E0.01771 F2400.00000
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
G1 X134.32902 Y152.18114 Z75.60000 E0.01771 F2400.00000
G1 X135.23286 Y100.05403 Z75.60000 E1.72045 F2400.00000
G1 X146.25042 Y100.24544 Z75.60000 E0.36363 F2400.00000
G1 X157.41696 Y100.43887 Z75.60000 E0.36855 F2400.00000
G1 X156.51214 Y152.56597 Z75.60000 E1.72045 F2400.00000
G1 X134.32902 Y152.18114 Z75.60000 E0.73215 F2400.00000
G1 X133.94299 Y152.55400 Z75.60000 E0.01771 F2400.00000
G1 X134.06100 Y152.55600 Z75.60000 E0.00380 F2400.00000
; Layers: 813
G0 X134.06100 Y152.55600 Z75.80000 F2400.00000
G1 X134.97800 Y99.67000 Z75.80000 E1.74550 F2400.00000
G1 X146.28600 Y99.86600 Z75.80000 E0.37322 F2400.00000
G1 X157.92101 Y100.06800 Z75.80000 E0.38401 F2400.00000
G1 X157.00301 Y152.95399 Z75.80000 E1.74550 F2400.00000
G1 X134.06100 Y152.55600 Z75.80000 E0.75720 F2400.00000
G1 X134.44703 Y152.18314 Z75.80000 E0.01771 F2400.00000
G1 X135.35086 Y100.05602 Z75.80000 E1.72045 F2400.00000
G1 X146.27941 Y100.24544 Z75.80000 E0.36070 F2400.00000
G1 X157.53498 Y100.44086 Z75.80000 E0.37149 F2400.00000
G1 X156.63015 Y152.56797 Z75.80000 E1.72045 F2400.00000
G1 X134.44703 Y152.18314 Z75.80000 E0.73215 F2400.00000
G1 X134.06100 Y152.55600 Z75.80000 E0.01771 F2400.00000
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
G1 X118.22214 Y151.90197 Z75.80000 E0.01771 F2400.00000
G1 X98.73303 Y151.56413 Z75.80000 E0.64324 F2400.00000
G1 X99.63786 Y99.43658 Z75.80000 E1.72047 F2400.00000
G1 X119.12598 Y99.77486 Z75.80000 E0.64320 F2400.00000
G1 X118.22214 Y151.90197 Z75.80000 E1.72045 F2400.00000
G1 X118.59500 Y152.28799 Z75.80000 E0.01771 F2400.00000
G1 X118.47800 Y152.28600 Z75.80000 E0.00377 F2400.00000
; Layers: 816
G0 X118.47800 Y152.28600 Z76.00000 F2400.00000
G1 X98.22500 Y151.93500 Z76.00000 E0.66845 F2400.00000
G1 X99.14200 Y99.04900 Z76.00000 E1.74550 F2400.00000
G1 X99.46100 Y99.05400 Z76.00000 E0.01053 F2400.00000
G1 X119.39500 Y99.40000 Z76.00000 E0.65792 F2400.00000
G1 X118.47800 Y152.28600 Z76.00000 E1.74550 F2400.00000
G1 X118.10513 Y151.89998 Z76.00000 E0.01771 F2400.00000
G1 X98.61102 Y151.56213 Z76.00000 E0.64340 F2400.00000
G1 X99.51487 Y99.43449 Z76.00000 E1.72047 F2400.00000
G1 X119.00897 Y99.77286 Z76.00000 E0.64340 F2400.00000
G1 X118.10513 Y151.89998 Z76.00000 E1.72045 F2400.00000
G1 X118.47800 Y152.28600 Z76.00000 E0.01771 F2400.00000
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
G1 X134.56402 Y152.18514 Z76.00000 E0.01771 F2400.00000
G1 X135.46885 Y100.05804 Z76.00000 E1.72045 F2400.00000
G1 X146.30842 Y100.24644 Z76.00000 E0.35776 F2400.00000
G1 X157.65297 Y100.44287 Z76.00000 E0.37443 F2400.00000
G1 X156.74815 Y152.56997 Z76.00000 E1.72045 F2400.00000
G1 X134.56402 Y152.18514 Z76.00000 E0.73219 F2400.00000
G1 X134.17799 Y152.55800 Z76.00000 E0.01771 F2400.00000
G1 X134.29601 Y152.56000 Z76.00000 E0.00380 F2400.00000
; Layers: 819
G0 X134.29601 Y152.56000 Z76.20000 F2400.00000
G1 X135.21400 Y99.67400 Z76.20000 E1.74550 F2400.00000
G1 X146.34399 Y99.86700 Z76.20000 E0.36734 F2400.00000
G1 X158.15700 Y100.07200 Z76.20000 E0.38989 F2400.00000
G1 X157.23900 Y152.95799 Z76.20000 E1.74550 F2400.00000
G1 X134.29601 Y152.56000 Z76.20000 E0.75723 F2400.00000
G1 X134.68203 Y152.18714 Z76.20000 E0.01771 F2400.00000
G1 X135.58686 Y100.06003 Z76.20000 E1.72045 F2400.00000
G1 X146.33741 Y100.24644 Z76.20000 E0.35482 F2400.00000
G1 X157.77097 Y100.44486 Z76.20000 E0.37736 F2400.00000
G1 X156.86614 Y152.57197 Z76.20000 E1.72045 F2400.00000
G1 X134.68203 Y152.18714 Z76.20000 E0.73219 F2400.00000
G1 X134.29601 Y152.56000 Z76.20000 E0.01771 F2400.00000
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
G1 X117.98814 Y151.89796 Z76.20000 E0.01771 F2400.00000
G1 X98.48902 Y151.55916 Z76.20000 E0.64357 F2400.00000
G1 X99.39286 Y99.43226 Z76.20000 E1.72045 F2400.00000
G1 X99.62530 Y99.43644 Z76.20000 E0.00767 F2400.00000
G1 X118.89198 Y99.77086 Z76.20000 E0.63590 F2400.00000
G1 X117.98814 Y151.89796 Z76.20000 E1.72045 F2400.00000
G1 X118.36100 Y152.28400 Z76.20000 E0.01771 F2400.00000
G1 X118.24400 Y152.28200 Z76.20000 E0.00377 F2400.00000
; Layers: 822
G0 X118.24400 Y152.28200 Z76.40000 F2400.00000
G1 X97.98100 Y151.92999 Z76.40000 E0.66878 F2400.00000
G1 X98.89800 Y99.04400 Z76.40000 E1.74550 F2400.00000
G1 X99.80200 Y99.06000 Z76.40000 E0.02984 F2400.00000
G1 X119.16100 Y99.39600 Z76.40000 E0.63894 F2400.00000
G1 X118.24400 Y152.28200 Z76.40000 E1.74550 F2400.00000
G1 X117.87114 Y151.89596 Z76.40000 E0.01771 F2400.00000
G1 X98.36702 Y151.55714 Z76.40000 E0.64373 F2400.00000
G1 X99.27086 Y99.43016 Z76.40000 E1.72045 F2400.00000
G1 X99.79535 Y99.43944 Z76.40000 E0.01731 F2400.00000
G1 X118.77498 Y99.76886 Z76.40000 E0.62642 F2400.00000
G1 X117.87114 Y151.89596 Z76.40000 E1.72045 F2400.00000
G1 X118.24400 Y152.28200 Z76.40000 E0.01771 F2400.00000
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
G1 X134.80002 Y152.18914 Z76.40000 E0.01771 F2400.00000
G1 X135.70386 Y100.06204 Z76.40000 E1.72045 F2400.00000
G1 X146.36642 Y100.24744 Z76.40000 E0.35192 F2400.00000
G1 X157.88897 Y100.44687 Z76.40000 E0.38030 F2400.00000
G1 X156.98514 Y152.57398 Z76.40000 E1.72045 F2400.00000
G1 X134.80002 Y152.18914 Z76.40000 E0.73222 F2400.00000
G1 X134.41400 Y152.56200 Z76.40000 E0.01771 F2400.00000
G1 X134.53200 Y152.56400 Z76.40000 E0.00380 F2400.00000
; Layers: 825
G0 X134.53200 Y152.56400 Z76.60000 F2400.00000
G1 X135.44901 Y99.67800 Z76.60000 E1.74550 F2400.00000
G1 X146.40199 Y99.86800 Z76.60000 E0.36150 F2400.00000
G1 X158.39301 Y100.07600 Z76.60000 E0.39576 F2400.00000
G1 X157.47600 Y152.96201 Z76.60000 E1.74550 F2400.00000
G1 X134.53200 Y152.56400 Z76.60000 E0.75727 F2400.00000
G1 X134.91802 Y152.19113 Z76.60000 E0.01771 F2400.00000
G1 X135.82187 Y100.06403 Z76.60000 E1.72045 F2400.00000
G1 X146.39541 Y100.24744 Z76.60000 E0.34898 F2400.00000
G1 X158.00698 Y100.44886 Z76.60000 E0.38324 F2400.00000
G1 X157.10313 Y152.57598 Z76.60000 E1.72045 F2400.00000
G1 X134.91802 Y152.19113 Z76.60000 E0.73222 F2400.00000
G1 X134.53200 Y152.56400 Z76.60000 E0.01771 F2400.00000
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
G1 X117.75414 Y151.89397 Z76.60000 E0.01771 F2400.00000
G1 X98.24502 Y151.55514 Z76.60000 E0.64390 F2400.00000
G1 X99.14886 Y99.42811 Z76.60000 E1.72045 F2400.00000
G1 X99.96538 Y99.44245 Z76.60000 E0.02695 F2400.00000
G1 X118.65798 Y99.76685 Z76.60000 E0.61695 F2400.00000
G1 X117.75414 Y151.89397 Z76.60000 E1.72045 F2400.00000
G1 X118.12700 Y152.28000 Z76.60000 E0.01771 F2400.00000
G1 X118.01000 Y152.27800 Z76.60000 E0.00377 F2400.00000
; Layers: 828
G0 X118.01000 Y152.27800 Z76.80000 F2400.00000
G1 X97.73700 Y151.92599 Z76.80000 E0.66911 F2400.00000
G1 X98.65400 Y99.04000 Z76.80000 E1.74550 F2400.00000
G1 X100.14200 Y99.06600 Z76.80000 E0.04911 F2400.00000
G1 X118.92700 Y99.39200 Z76.80000 E0.62000 F2400.00000
G1 X118.01000 Y152.27800 Z76.80000 E1.74550 F2400.00000
G1 X117.63714 Y151.89197 Z76.80000 E0.01771 F2400.00000
G1 X98.12302 Y151.55314 Z76.80000 E0.64406 F2400.00000
G1 X99.02686 Y99.42607 Z76.80000 E1.72045 F2400.00000
G1 X100.13539 Y99.44544 Z76.80000 E0.03659 F2400.00000
G1 X118.54098 Y99.76486 Z76.80000 E0.60748 F2400.00000
G1 X117.63714 Y151.89197 Z76.80000 E1.72045 F2400.00000
G1 X118.01000 Y152.27800 Z76.80000 E0.01771 F2400.00000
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
G1 X135.03602 Y152.19313 Z76.80000 E0.01771 F2400.00000
G1 X135.93986 Y100.06604 Z76.80000 E1.72045 F2400.00000
G1 X146.42442 Y100.24845 Z76.80000 E0.34604 F2400.00000
G1 X158.12498 Y100.45088 Z76.80000 E0.38618 F2400.00000
G1 X157.22113 Y152.57798 Z76.80000 E1.72045 F2400.00000
G1 X135.03602 Y152.19313 Z76.80000 E0.73222 F2400.00000
G1 X134.64999 Y152.56599 Z76.80000 E0.01771 F2400.00000
G1 X134.76801 Y152.56799 Z76.80000 E0.00380 F2400.00000
; Layers: 831
G0 X134.76801 Y152.56799 Z77.00000 F2400.00000
G1 X135.68500 Y99.68200 Z77.00000 E1.74550 F2400.00000
G1 X146.46001 Y99.86900 Z77.00000 E0.35563 F2400.00000
G1 X158.62900 Y100.08000 Z77.00000 E0.40164 F2400.00000
G1 X157.71201 Y152.96600 Z77.00000 E1.74550 F2400.00000
G1 X134.76801 Y152.56799 Z77.00000 E0.75727 F2400.00000
G1 X135.15403 Y152.19513 Z77.00000 E0.01771 F2400.00000
G1 X136.05786 Y100.06803 Z77.00000 E1.72045 F2400.00000
G1 X146.45342 Y100.24845 Z77.00000 E0.34311 F2400.00000
G1 X158.24298 Y100.45287 Z77.00000 E0.38911 F2400.00000
G1 X157.33914 Y152.57998 Z77.00000 E1.72045 F2400.00000
G1 X135.15403 Y152.19513 Z77.00000 E0.73222 F2400.00000
G1 X134.76801 Y152.56799 Z77.00000 E0.01771 F2400.00000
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
G1 X117.52013 Y151.88997 Z77.00000 E0.01771 F2400.00000
G1 X98.00102 Y151.55114 Z77.00000 E0.64423 F2400.00000
G1 X98.90486 Y99.42405 Z77.00000 E1.72045 F2400.00000
G1 X100.30641 Y99.44844 Z77.00000 E0.04626 F2400.00000
G1 X118.42398 Y99.76286 Z77.00000 E0.59797 F2400.00000
G1 X117.52013 Y151.88997 Z77.00000 E1.72045 F2400.00000
G1 X117.89300 Y152.27600 Z77.00000 E0.01771 F2400.00000
G1 X117.77600 Y152.27400 Z77.00000 E0.00377 F2400.00000
; Layers: 834
G0 X117.77600 Y152.27400 Z77.20000 F2400.00000
G1 X97.49300 Y151.92200 Z77.20000 E0.66944 F2400.00000
G1 X98.41000 Y99.03600 Z77.20000 E1.74550 F2400.00000
G1 X100.48300 Y99.07200 Z77.20000 E0.06842 F2400.00000
G1 X118.69300 Y99.38800 Z77.20000 E0.60102 F2400.00000
G1 X117.77600 Y152.27400 Z77.20000 E1.74550 F2400.00000
G1 X117.40314 Y151.88797 Z77.20000 E0.01771 F2400.00000
G1 X97.87902 Y151.54914 Z77.20000 E0.64439 F2400.00000
G1 X98.78287 Y99.42203 Z77.20000 E1.72045 F2400.00000
G1 X100.47642 Y99.45144 Z77.20000 E0.05590 F2400.00000
G1 X118.30698 Y99.76086 Z77.20000 E0.58850 F2400.00000
G1 X117.40314 Y151.88797 Z77.20000 E1.72045 F2400.00000
G1 X117.77600 Y152.27400 Z77.20000 E0.01771 F2400.00000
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
G1 X135.27202 Y152.19715 Z77.20000 E0.01771 F2400.00000
G1 X136.17586 Y100.07005 Z77.20000 E1.72045 F2400.00000
G1 X146.48241 Y100.24945 Z77.20000 E0.34017 F2400.00000
G1 X158.36097 Y100.45488 Z77.20000 E0.39205 F2400.00000
G1 X157.45714 Y152.58198 Z77.20000 E1.72045 F2400.00000
G1 X135.27202 Y152.19715 Z77.20000 E0.73222 F2400.00000
G1 X134.88600 Y152.57001 Z77.20000 E0.01771 F2400.00000
G1 X135.00400 Y152.57201 Z77.20000 E0.00380 F2400.00000
; Layers: 837
G0 X135.00400 Y152.57201 Z77.40000 F2400.00000
G1 X135.92101 Y99.68600 Z77.40000 E1.74550 F2400.00000
G1 X146.51801 Y99.87000 Z77.40000 E0.34975 F2400.00000
G1 X158.86501 Y100.08400 Z77.40000 E0.40751 F2400.00000
G1 X157.94800 Y152.97000 Z77.40000 E1.74550 F2400.00000
G1 X135.00400 Y152.57201 Z77.40000 E0.75727 F2400.00000
G1 X135.39002 Y152.19915 Z77.40000 E0.01771 F2400.00000
G1 X136.29387 Y100.07203 Z77.40000 E1.72045 F2400.00000
G1 X146.51142 Y100.24945 Z77.40000 E0.33723 F2400.00000
G1 X158.47898 Y100.45687 Z77.40000 E0.39499 F2400.00000
G1 X157.57513 Y152.58398 Z77.40000 E1.72045 F2400.00000
G1 X135.39002 Y152.19915 Z77.40000 E0.73222 F2400.00000
G1 X135.00400 Y152.57201 Z77.40000 E0.01771 F2400.00000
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
G1 X117.28514 Y151.88598 Z77.40000 E0.01771 F2400.00000
G1 X97.75702 Y151.54714 Z77.40000 E0.64452 F2400.00000
G1 X98.66087 Y99.42002 Z77.40000 E1.72045 F2400.00000
G1 X100.64642 Y99.45444 Z77.40000 E0.06553 F2400.00000
G1 X118.18997 Y99.75886 Z77.40000 E0.57902 F2400.00000
G1 X117.28514 Y151.88598 Z77.40000 E1.72045 F2400.00000
G1 X117.65800 Y152.27200 Z77.40000 E0.01771 F2400.00000
G1 X117.54100 Y152.27000 Z77.40000 E0.00377 F2400.00000
; Layers: 840
G0 X117.54100 Y152.27000 Z77.60000 F2400.00000
G1 X97.24900 Y151.91800 Z77.60000 E0.66974 F2400.00000
G1 X98.16600 Y99.03200 Z77.60000 E1.74550 F2400.00000
G1 X100.82300 Y99.07800 Z77.60000 E0.08769 F2400.00000
G1 X118.45900 Y99.38400 Z77.60000 E0.58208 F2400.00000
G1 X117.54100 Y152.27000 Z77.60000 E1.74550 F2400.00000
G1 X117.16814 Y151.88398 Z77.60000 E0.01771 F2400.00000
G1 X97.63502 Y151.54514 Z77.60000 E0.64469 F2400.00000
G1 X98.53886 Y99.41801 Z77.60000 E1.72045 F2400.00000
G1 X100.81642 Y99.45745 Z77.60000 E0.07517 F2400.00000
G1 X118.07297 Y99.75686 Z77.60000 E0.56955 F2400.00000
G1 X117.16814 Y151.88398 Z77.60000 E1.72045 F2400.00000
G1 X117.54100 Y152.27000 Z77.60000 E0.01771 F2400.00000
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
G1 X135.50802 Y152.20114 Z77.60000 E0.01771 F2400.00000
G1 X136.41186 Y100.07406 Z77.60000 E1.72045 F2400.00000
G1 X146.53942 Y100.25045 Z77.60000 E0.33426 F2400.00000
G1 X158.59698 Y100.45888 Z77.60000 E0.39796 F2400.00000
G1 X157.69313 Y152.58598 Z77.60000 E1.72045 F2400.00000
G1 X135.50802 Y152.20114 Z77.60000 E0.73222 F2400.00000
G1 X135.12199 Y152.57401 Z77.60000 E0.01771 F2400.00000
G1 X135.23900 Y152.57700 Z77.60000 E0.00377 F2400.00000
; Layers: 843
G0 X135.23900 Y152.57700 Z77.80000 F2400.00000
G1 X136.15700 Y99.69100 Z77.80000 E1.74550 F2400.00000
G1 X146.57500 Y99.87100 Z77.80000 E0.34385 F2400.00000
G1 X159.10100 Y100.08800 Z77.80000 E0.41342 F2400.00000
G1 X158.18401 Y152.97400 Z77.80000 E1.74550 F2400.00000
G1 X135.23900 Y152.57700 Z77.80000 E0.75730 F2400.00000
G1 X135.62503 Y152.20412 Z77.80000 E0.01771 F2400.00000
G1 X136.52985 Y100.07700 Z77.80000 E1.72045 F2400.00000
G1 X146.56843 Y100.25045 Z77.80000 E0.33132 F2400.00000
G1 X158.71498 Y100.46087 Z77.80000 E0.40090 F2400.00000
G1 X157.81114 Y152.58799 Z77.80000 E1.72045 F2400.00000
G1 X135.62503 Y152.20412 Z77.80000 E0.73225 F2400.00000
G1 X135.23900 Y152.57700 Z77.80000 E0.01771 F2400.00000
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
G1 X117.05115 Y151.88196 Z77.80000 E0.01771 F2400.00000
G1 X97.51203 Y151.54215 Z77.80000 E0.64489 F2400.00000
G1 X98.41685 Y99.41513 Z77.80000 E1.72045 F2400.00000
G1 X100.98737 Y99.46044 Z77.80000 E0.08484 F2400.00000
G1 X117.95597 Y99.75486 Z77.80000 E0.56005 F2400.00000
G1 X117.05115 Y151.88196 Z77.80000 E1.72045 F2400.00000
G1 X117.42400 Y152.26801 Z77.80000 E0.01771 F2400.00000
G1 X117.30700 Y152.26500 Z77.80000 E0.00377 F2400.00000
; Layers: 846
G0 X117.30700 Y152.26500 Z78.00000 F2400.00000
G1 X97.00400 Y151.91299 Z78.00000 E0.67010 F2400.00000
G1 X97.92200 Y99.02700 Z78.00000 E1.74550 F2400.00000
G1 X101.16400 Y99.08400 Z78.00000 E0.10700 F2400.00000
G1 X118.22500 Y99.38000 Z78.00000 E0.56310 F2400.00000
G1 X117.30700 Y152.26500 Z78.00000 E1.74547 F2400.00000
G1 X116.93414 Y151.87898 Z78.00000 E0.01771 F2400.00000
G1 X97.39003 Y151.54013 Z78.00000 E0.64505 F2400.00000
G1 X98.29485 Y99.41311 Z78.00000 E1.72045 F2400.00000
G1 X101.15737 Y99.46344 Z78.00000 E0.09448 F2400.00000
G1 X117.83897 Y99.75286 Z78.00000 E0.55058 F2400.00000
G1 X116.93414 Y151.87898 Z78.00000 E1.72042 F2400.00000
G1 X117.30700 Y152.26500 Z78.00000 E0.01771 F2400.00000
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
G1 X135.74302 Y152.20613 Z78.00000 E0.01771 F2400.00000
G1 X136.64785 Y100.07902 Z78.00000 E1.72045 F2400.00000
G1 X146.59742 Y100.25144 Z78.00000 E0.32839 F2400.00000
G1 X158.83397 Y100.46386 Z78.00000 E0.40387 F2400.00000
G1 X157.92915 Y152.59098 Z78.00000 E1.72045 F2400.00000
G1 X135.74302 Y152.20613 Z78.00000 E0.73225 F2400.00000
G1 X135.35699 Y152.57899 Z78.00000 E0.01771 F2400.00000
G1 X135.47501 Y152.58099 Z78.00000 E0.00380 F2400.00000
; Layers: 849
G0 X135.47501 Y152.58099 Z78.20000 F2400.00000
G1 X136.39200 Y99.69500 Z78.20000 E1.74550 F2400.00000
G1 X146.63300 Y99.87200 Z78.20000 E0.33800 F2400.00000
G1 X159.33800 Y100.09300 Z78.20000 E0.41933 F2400.00000
G1 X158.42000 Y152.97900 Z78.20000 E1.74550 F2400.00000
G1 X135.47501 Y152.58099 Z78.20000 E0.75730 F2400.00000
G1 X135.86103 Y152.20813 Z78.20000 E0.01771 F2400.00000
G1 X136.76486 Y100.08100 Z78.20000 E1.72045 F2400.00000
G1 X146.62642 Y100.25144 Z78.20000 E0.32548 F2400.00000
G1 X158.95197 Y100.46584 Z78.20000 E0.40680 F2400.00000
G1 X158.04714 Y152.59298 Z78.20000 E1.72045 F2400.00000
G1 X135.86103 Y152.20813 Z78.20000 E0.73225 F2400.00000
G1 X135.47501 Y152.58099 Z78.20000 E0.01771 F2400.00000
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
G1 X116.81715 Y151.87698 Z78.20000 E0.01771 F2400.00000
G1 X97.26803 Y151.53813 Z78.20000 E0.64522 F2400.00000
G1 X98.17286 Y99.41110 Z78.20000 E1.72045 F2400.00000
G1 X101.32739 Y99.46644 Z78.20000 E0.10412 F2400.00000
G1 X117.72197 Y99.74988 Z78.20000 E0.54110 F2400.00000
G1 X116.81715 Y151.87698 Z78.20000 E1.72045 F2400.00000
G1 X117.19000 Y152.26300 Z78.20000 E0.01771 F2400.00000
G1 X117.07300 Y152.26100 Z78.20000 E0.00377 F2400.00000
; Layers: 852
G0 X117.07300 Y152.26100 Z78.40000 F2400.00000
G1 X96.76000 Y151.90900 Z78.40000 E0.67043 F2400.00000
G1 X97.67800 Y99.02300 Z78.40000 E1.74550 F2400.00000
G1 X101.50400 Y99.08900 Z78.40000 E0.12628 F2400.00000
G1 X117.99100 Y99.37500 Z78.40000 E0.54415 F2400.00000
G1 X117.07300 Y152.26100 Z78.40000 E1.74550 F2400.00000
G1 X116.70014 Y151.87498 Z78.40000 E0.01771 F2400.00000
G1 X97.14603 Y151.53613 Z78.40000 E0.64538 F2400.00000
G1 X98.05086 Y99.40899 Z78.40000 E1.72045 F2400.00000
G1 X101.49743 Y99.46844 Z78.40000 E0.11375 F2400.00000
G1 X117.60497 Y99.74786 Z78.40000 E0.53163 F2400.00000
G1 X116.70014 Y151.87498 Z78.40000 E1.72045 F2400.00000
G1 X117.07300 Y152.26100 Z78.40000 E0.01771 F2400.00000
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
G1 X135.97902 Y152.21013 Z78.40000 E0.01771 F2400.00000
G1 X136.88286 Y100.08302 Z78.40000 E1.72045 F2400.00000
G1 X146.65542 Y100.25244 Z78.40000 E0.32254 F2400.00000
G1 X159.06996 Y100.46786 Z78.40000 E0.40974 F2400.00000
G1 X158.16514 Y152.59498 Z78.40000 E1.72045 F2400.00000
G1 X135.97902 Y152.21013 Z78.40000 E0.73225 F2400.00000
G1 X135.59300 Y152.58299 Z78.40000 E0.01771 F2400.00000
G1 X135.71100 Y152.58501 Z78.40000 E0.00380 F2400.00000
; Layers: 855
G0 X135.71100 Y152.58501 Z78.60000 F2400.00000
G1 X136.62801 Y99.69900 Z78.60000 E1.74550 F2400.00000
G1 X146.69099 Y99.87300 Z78.60000 E0.33213 F2400.00000
G1 X159.57401 Y100.09700 Z78.60000 E0.42520 F2400.00000
G1 X158.65601 Y152.98300 Z78.60000 E1.74550 F2400.00000
G1 X135.71100 Y152.58501 Z78.60000 E0.75730 F2400.00000
G1 X136.09702 Y152.21215 Z78.60000 E0.01771 F2400.00000
G1 X137.00087 Y100.08500 Z78.60000 E1.72045 F2400.00000
G1 X146.68441 Y100.25244 Z78.60000 E0.31960 F2400.00000
G1 X159.18798 Y100.46985 Z78.60000 E0.41268 F2400.00000
G1 X158.28315 Y152.59698 Z78.60000 E1.72045 F2400.00000
G1 X136.09702 Y152.21215 Z78.60000 E0.73225 F2400.00000
G1 X135.71100 Y152.58501 Z78.60000 E0.01771 F2400.00000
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
G1 X116.58314 Y151.87299 Z78.60000 E0.01771 F2400.00000
G1 X97.02402 Y151.53413 Z78.60000 E0.64555 F2400.00000
G1 X97.92786 Y99.40699 Z78.60000 E1.72045 F2400.00000
G1 X101.66744 Y99.47145 Z78.60000 E0.12342 F2400.00000
G1 X117.48797 Y99.74586 Z78.60000 E0.52216 F2400.00000
G1 X116.58314 Y151.87299 Z78.60000 E1.72045 F2400.00000
G1 X116.95600 Y152.25900 Z78.60000 E0.01771 F2400.00000
G1 X116.83900 Y152.25700 Z78.60000 E0.00377 F2400.00000
; Layers: 858
G0 X116.83900 Y152.25700 Z78.80000 F2400.00000
G1 X96.51600 Y151.90500 Z78.80000 E0.67076 F2400.00000
G1 X97.43300 Y99.01900 Z78.80000 E1.74550 F2400.00000
G1 X101.84500 Y99.09500 Z78.80000 E0.14562 F2400.00000
G1 X117.75700 Y99.37100 Z78.80000 E0.52518 F2400.00000
G1 X116.83900 Y152.25700 Z78.80000 E1.74550 F2400.00000
G1 X116.46614 Y151.87099 Z78.80000 E0.01771 F2400.00000
G1 X96.90202 Y151.53213 Z78.80000 E0.64571 F2400.00000
G1 X97.80586 Y99.40498 Z78.80000 E1.72045 F2400.00000
G1 X101.83844 Y99.47444 Z78.80000 E0.13309 F2400.00000
G1 X117.37097 Y99.74386 Z78.80000 E0.51265 F2400.00000
G1 X116.46614 Y151.87099 Z78.80000 E1.72045 F2400.00000
G1 X116.83900 Y152.25700 Z78.80000 E0.01771 F2400.00000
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
G1 X136.21502 Y152.21414 Z78.80000 E0.01771 F2400.00000
G1 X137.11887 Y100.08702 Z78.80000 E1.72045 F2400.00000
G1 X146.71342 Y100.25344 Z78.80000 E0.31667 F2400.00000
G1 X159.30598 Y100.47186 Z78.80000 E0.41562 F2400.00000
G1 X158.40213 Y152.59898 Z78.80000 E1.72045 F2400.00000
G1 X136.21502 Y152.21414 Z78.80000 E0.73228 F2400.00000
G1 X135.82899 Y152.58701 Z78.80000 E0.01771 F2400.00000
G1 X135.94701 Y152.58900 Z78.80000 E0.00380 F2400.00000
; Layers: 861
G0 X135.94701 Y152.58900 Z79.00000 F2400.00000
G1 X136.86400 Y99.70300 Z79.00000 E1.74550 F2400.00000
G1 X146.74899 Y99.87400 Z79.00000 E0.32625 F2400.00000
G1 X159.81000 Y100.10100 Z79.00000 E0.43108 F2400.00000
G1 X158.89301 Y152.98700 Z79.00000 E1.74550 F2400.00000
G1 X135.94701 Y152.58900 Z79.00000 E0.75733 F2400.00000
G1 X136.33303 Y152.21614 Z79.00000 E0.01771 F2400.00000
G1 X137.23686 Y100.08901 Z79.00000 E1.72045 F2400.00000
G1 X146.74241 Y100.25344 Z79.00000 E0.31373 F2400.00000
G1 X159.42398 Y100.47385 Z79.00000 E0.41855 F2400.00000
G1 X158.52014 Y152.60098 Z79.00000 E1.72045 F2400.00000
G1 X136.33303 Y152.21614 Z79.00000 E0.73228 F2400.00000
G1 X135.94701 Y152.58900 Z79.00000 E0.01771 F2400.00000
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
G1 X116.34914 Y151.86899 Z79.00000 E0.01771 F2400.00000
G1 X96.78002 Y151.53013 Z79.00000 E0.64588 F2400.00000
G1 X97.68386 Y99.40298 Z79.00000 E1.72045 F2400.00000
G1 X102.00844 Y99.47744 Z79.00000 E0.14273 F2400.00000
G1 X117.25298 Y99.74186 Z79.00000 E0.50315 F2400.00000
G1 X116.34914 Y151.86899 Z79.00000 E1.72045 F2400.00000
G1 X116.72200 Y152.25500 Z79.00000 E0.01771 F2400.00000
G1 X116.60500 Y152.25301 Z79.00000 E0.00377 F2400.00000
; Layers: 864
G0 X116.60500 Y152.25301 Z79.20000 F2400.00000
G1 X96.27200 Y151.90100 Z79.20000 E0.67109 F2400.00000
G1 X97.18900 Y99.01500 Z79.20000 E1.74550 F2400.00000
G1 X102.18500 Y99.10100 Z79.20000 E0.16489 F2400.00000
G1 X117.52200 Y99.36700 Z79.20000 E0.50620 F2400.00000
G1 X116.60500 Y152.25301 Z79.20000 E1.74550 F2400.00000
G1 X116.23214 Y151.86699 Z79.20000 E0.01771 F2400.00000
G1 X96.65803 Y151.52813 Z79.20000 E0.64604 F2400.00000
G1 X97.56187 Y99.40097 Z79.20000 E1.72045 F2400.00000
G1 X102.17844 Y99.48044 Z79.20000 E0.15237 F2400.00000
G1 X117.13598 Y99.73986 Z79.20000 E0.49367 F2400.00000
G1 X116.23214 Y151.86699 Z79.20000 E1.72045 F2400.00000
G1 X116.60500 Y152.25301 Z79.20000 E0.01771 F2400.00000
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
G1 X136.45102 Y152.21814 Z79.20000 E0.01771 F2400.00000
G1 X137.35486 Y100.09103 Z79.20000 E1.72045 F2400.00000
G1 X146.77142 Y100.25444 Z79.20000 E0.31079 F2400.00000
G1 X159.54197 Y100.47586 Z79.20000 E0.42149 F2400.00000
G1 X158.63814 Y152.60297 Z79.20000 E1.72045 F2400.00000
G1 X136.45102 Y152.21814 Z79.20000 E0.73228 F2400.00000
G1 X136.06500 Y152.59100 Z79.20000 E0.01771 F2400.00000
G1 X136.18201 Y152.59300 Z79.20000 E0.00377 F2400.00000
; Layers: 867
G0 X136.18201 Y152.59300 Z79.40000 F2400.00000
G1 X137.10001 Y99.70700 Z79.40000 E1.74550 F2400.00000
G1 X146.80701 Y99.87500 Z79.40000 E0.32038 F2400.00000
G1 X160.04601 Y100.10500 Z79.40000 E0.43695 F2400.00000
G1 X159.12900 Y152.99100 Z79.40000 E1.74550 F2400.00000
G1 X136.18201 Y152.59300 Z79.40000 E0.75736 F2400.00000
G1 X136.56804 Y152.22014 Z79.40000 E0.01771 F2400.00000
G1 X137.47286 Y100.09301 Z79.40000 E1.72045 F2400.00000
G1 X146.80043 Y100.25444 Z79.40000 E0.30786 F2400.00000
G1 X159.65998 Y100.47785 Z79.40000 E0.42443 F2400.00000
G1 X158.75613 Y152.60497 Z79.40000 E1.72045 F2400.00000
G1 X136.56804 Y152.22014 Z79.40000 E0.73232 F2400.00000
G1 X136.18201 Y152.59300 Z79.40000 E0.01771 F2400.00000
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
G1 X116.11514 Y151.86500 Z79.40000 E0.01771 F2400.00000
G1 X96.53602 Y151.52613 Z79.40000 E0.64621 F2400.00000
G1 X97.43987 Y99.39897 Z79.40000 E1.72045 F2400.00000
G1 X102.34845 Y99.48344 Z79.40000 E0.16201 F2400.00000
G1 X117.01898 Y99.73786 Z79.40000 E0.48420 F2400.00000
G1 X116.11514 Y151.86500 Z79.40000 E1.72045 F2400.00000
G1 X116.48800 Y152.25101 Z79.40000 E0.01771 F2400.00000
G1 X116.37100 Y152.24899 Z79.40000 E0.00377 F2400.00000
; Layers: 870
G0 X116.37100 Y152.24899 Z79.60000 F2400.00000
G1 X96.02800 Y151.89600 Z79.60000 E0.67142 F2400.00000
G1 X96.94500 Y99.01000 Z79.60000 E1.74550 F2400.00000
G1 X102.52600 Y99.10700 Z79.60000 E0.18420 F2400.00000
G1 X117.28800 Y99.36300 Z79.60000 E0.48722 F2400.00000
G1 X116.37100 Y152.24899 Z79.60000 E1.74550 F2400.00000
G1 X115.99814 Y151.86297 Z79.60000 E0.01771 F2400.00000
G1 X96.41402 Y151.52314 Z79.60000 E0.64637 F2400.00000
G1 X97.31786 Y99.39604 Z79.60000 E1.72045 F2400.00000
G1 X102.51941 Y99.48645 Z79.60000 E0.17168 F2400.00000
G1 X116.90198 Y99.73586 Z79.60000 E0.47470 F2400.00000
G1 X115.99814 Y151.86297 Z79.60000 E1.72045 F2400.00000
G1 X116.37100 Y152.24899 Z79.60000 E0.01771 F2400.00000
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
G1 X136.68603 Y152.22214 Z79.60000 E0.01771 F2400.00000
G1 X137.59086 Y100.09503 Z79.60000 E1.72045 F2400.00000
G1 X146.82842 Y100.25544 Z79.60000 E0.30489 F2400.00000
G1 X159.77798 Y100.47987 Z79.60000 E0.42740 F2400.00000
G1 X158.87413 Y152.60697 Z79.60000 E1.72045 F2400.00000
G1 X136.68603 Y152.22214 Z79.60000 E0.73232 F2400.00000
G1 X136.30000 Y152.59500 Z79.60000 E0.01771 F2400.00000
G1 X136.41800 Y152.59700 Z79.60000 E0.00380 F2400.00000
; Layers: 873
G0 X136.41800 Y152.59700 Z79.80000 F2400.00000
G1 X137.33501 Y99.71100 Z79.80000 E1.74550 F2400.00000
G1 X146.86400 Y99.87600 Z79.80000 E0.31450 F2400.00000
G1 X160.28200 Y100.10900 Z79.80000 E0.44286 F2400.00000
G1 X159.36501 Y152.99500 Z79.80000 E1.74550 F2400.00000
G1 X136.41800 Y152.59700 Z79.80000 E0.75737 F2400.00000
G1 X136.80402 Y152.22414 Z79.80000 E0.01771 F2400.00000
G1 X137.70787 Y100.09701 Z79.80000 E1.72045 F2400.00000
G1 X146.85742 Y100.25544 Z79.80000 E0.30198 F2400.00000
G1 X159.89598 Y100.48186 Z79.80000 E0.43034 F2400.00000
G1 X158.99214 Y152.60897 Z79.80000 E1.72045 F2400.00000
G1 X136.80402 Y152.22414 Z79.80000 E0.73232 F2400.00000
G1 X136.41800 Y152.59700 Z79.80000 E0.01771 F2400.00000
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
G1 X115.88113 Y151.86097 Z79.80000 E0.01771 F2400.00000
G1 X96.29202 Y151.52114 Z79.80000 E0.64654 F2400.00000
G1 X97.19586 Y99.39404 Z79.80000 E1.72045 F2400.00000
G1 X102.68941 Y99.48944 Z79.80000 E0.18131 F2400.00000
G1 X116.78498 Y99.73386 Z79.80000 E0.46522 F2400.00000
G1 X115.88113 Y151.86097 Z79.80000 E1.72045 F2400.00000
G1 X116.25400 Y152.24699 Z79.80000 E0.01771 F2400.00000
G1 X116.13700 Y152.24500 Z79.80000 E0.00377 F2400.00000
; Layers: 876
G0 X116.13700 Y152.24500 Z80.00000 F2400.00000
G1 X95.78400 Y151.89200 Z80.00000 E0.67175 F2400.00000
G1 X96.70100 Y99.00600 Z80.00000 E1.74550 F2400.00000
G1 X102.86600 Y99.11300 Z80.00000 E0.20348 F2400.00000
G1 X117.05400 Y99.35900 Z80.00000 E0.46827 F2400.00000
G1 X116.13700 Y152.24500 Z80.00000 E1.74550 F2400.00000
G1 X115.76414 Y151.85897 Z80.00000 E0.01771 F2400.00000
G1 X96.17002 Y151.51914 Z80.00000 E0.64670 F2400.00000
G1 X97.07386 Y99.39203 Z80.00000 E1.72045 F2400.00000
G1 X102.85941 Y99.49244 Z80.00000 E0.19095 F2400.00000
G1 X116.66798 Y99.73187 Z80.00000 E0.45575 F2400.00000
G1 X115.76414 Y151.85897 Z80.00000 E1.72045 F2400.00000
G1 X116.13700 Y152.24500 Z80.00000 E0.01771 F2400.00000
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
G1 X136.92202 Y152.22614 Z80.00000 E0.01771 F2400.00000
G1 X137.82587 Y100.09903 Z80.00000 E1.72045 F2400.00000
G1 X146.88642 Y100.25644 Z80.00000 E0.29904 F2400.00000
G1 X160.01397 Y100.48387 Z80.00000 E0.43327 F2400.00000
G1 X159.11014 Y152.61097 Z80.00000 E1.72045 F2400.00000
G1 X136.92202 Y152.22614 Z80.00000 E0.73232 F2400.00000
G1 X136.53600 Y152.59900 Z80.00000 E0.01771 F2400.00000
G1 X136.65401 Y152.60100 Z80.00000 E0.00380 F2400.00000
; Layers: 879
G0 X136.65401 Y152.60100 Z80.20000 F2400.00000
G1 X137.57100 Y99.71500 Z80.20000 E1.74550 F2400.00000
G1 X146.92200 Y99.87700 Z80.20000 E0.30863 F2400.00000
G1 X160.51801 Y100.11300 Z80.20000 E0.44874 F2400.00000
G1 X159.60100 Y152.99899 Z80.20000 E1.74550 F2400.00000
G1 X136.65401 Y152.60100 Z80.20000 E0.75736 F2400.00000
G1 X137.04003 Y152.22814 Z80.20000 E0.01771 F2400.00000
G1 X137.94386 Y100.10101 Z80.20000 E1.72045 F2400.00000
G1 X146.91542 Y100.25644 Z80.20000 E0.29611 F2400.00000
G1 X160.13198 Y100.48586 Z80.20000 E0.43621 F2400.00000
G1 X159.22813 Y152.61297 Z80.20000 E1.72045 F2400.00000
G1 X137.04003 Y152.22814 Z80.20000 E0.73232 F2400.00000
G1 X136.65401 Y152.60100 Z80.20000 E0.01771 F2400.00000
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
G1 X115.64713 Y151.85697 Z80.20000 E0.01771 F2400.00000
G1 X96.04802 Y151.51714 Z80.20000 E0.64687 F2400.00000
G1 X96.95187 Y99.39002 Z80.20000 E1.72045 F2400.00000
G1 X103.02942 Y99.49544 Z80.20000 E0.20059 F2400.00000
G1 X116.55097 Y99.72987 Z80.20000 E0.44628 F2400.00000
G1 X115.64713 Y151.85697 Z80.20000 E1.72045 F2400.00000
G1 X116.02000 Y152.24300 Z80.20000 E0.01771 F2400.00000
G1 X115.90300 Y152.24100 Z80.20000 E0.00377 F2400.00000
; Layers: 882
G0 X115.90300 Y152.24100 Z80.40000 F2400.00000
G1 X95.53900 Y151.88800 Z80.40000 E0.67211 F2400.00000
G1 X96.45700 Y99.00200 Z80.40000 E1.74550 F2400.00000
G1 X103.20600 Y99.11900 Z80.40000 E0.22275 F2400.00000
G1 X116.82000 Y99.35500 Z80.40000 E0.44933 F2400.00000
G1 X115.90300 Y152.24100 Z80.40000 E1.74550 F2400.00000
G1 X115.53014 Y151.85498 Z80.40000 E0.01771 F2400.00000
G1 X95.92503 Y151.51514 Z80.40000 E0.64707 F2400.00000
G1 X96.82986 Y99.38802 Z80.40000 E1.72045 F2400.00000
G1 X103.19942 Y99.49845 Z80.40000 E0.21023 F2400.00000
G1 X116.43398 Y99.72787 Z80.40000 E0.43681 F2400.00000
G1 X115.53014 Y151.85498 Z80.40000 E1.72045 F2400.00000
G1 X115.90300 Y152.24100 Z80.40000 E0.01771 F2400.00000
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
G1 X137.15803 Y152.23014 Z80.40000 E0.01771 F2400.00000
G1 X138.06186 Y100.10304 Z80.40000 E1.72045 F2400.00000
G1 X146.94442 Y100.25744 Z80.40000 E0.29317 F2400.00000
G1 X160.25096 Y100.48787 Z80.40000 E0.43918 F2400.00000
G1 X159.34614 Y152.61498 Z80.40000 E1.72045 F2400.00000
G1 X137.15803 Y152.23014 Z80.40000 E0.73232 F2400.00000
G1 X136.77200 Y152.60300 Z80.40000 E0.01771 F2400.00000
G1 X136.89000 Y152.60500 Z80.40000 E0.00380 F2400.00000
; Layers: 885
G0 X136.89000 Y152.60500 Z80.60000 F2400.00000
G1 X137.80701 Y99.71900 Z80.60000 E1.74550 F2400.00000
G1 X146.98000 Y99.87800 Z80.60000 E0.30275 F2400.00000
G1 X160.75500 Y100.11700 Z80.60000 E0.45464 F2400.00000
G1 X159.83701 Y153.00301 Z80.60000 E1.74550 F2400.00000
G1 X136.89000 Y152.60500 Z80.60000 E0.75737 F2400.00000
G1 X137.27602 Y152.23213 Z80.60000 E0.01771 F2400.00000
G1 X138.17987 Y100.10502 Z80.60000 E1.72045 F2400.00000
G1 X146.97342 Y100.25744 Z80.60000 E0.29023 F2400.00000
G1 X160.36898 Y100.48986 Z80.60000 E0.44212 F2400.00000
G1 X159.46415 Y152.61698 Z80.60000 E1.72045 F2400.00000
G1 X137.27602 Y152.23213 Z80.60000 E0.73232 F2400.00000
G1 X136.89000 Y152.60500 Z80.60000 E0.01771 F2400.00000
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
G1 X115.41314 Y151.85298 Z80.60000 E0.01771 F2400.00000
G1 X95.80303 Y151.51313 Z80.60000 E0.64723 F2400.00000
G1 X96.70786 Y99.38602 Z80.60000 E1.72045 F2400.00000
G1 X103.37042 Y99.50144 Z80.60000 E0.21990 F2400.00000
G1 X116.31698 Y99.72586 Z80.60000 E0.42730 F2400.00000
G1 X115.41314 Y151.85298 Z80.60000 E1.72045 F2400.00000
G1 X115.78600 Y152.23900 Z80.60000 E0.01771 F2400.00000
G1 X115.66900 Y152.23700 Z80.60000 E0.00377 F2400.00000
; Layers: 888
G0 X115.66900 Y152.23700 Z80.80000 F2400.00000
G1 X95.29500 Y151.88400 Z80.80000 E0.67244 F2400.00000
G1 X96.21300 Y98.99800 Z80.80000 E1.74550 F2400.00000
G1 X103.54700 Y99.12500 Z80.80000 E0.24206 F2400.00000
G1 X116.58600 Y99.35100 Z80.80000 E0.43035 F2400.00000
G1 X115.66900 Y152.23700 Z80.80000 E1.74550 F2400.00000
G1 X115.29613 Y151.85098 Z80.80000 E0.01771 F2400.00000
G1 X95.68103 Y151.51113 Z80.80000 E0.64740 F2400.00000
G1 X96.58585 Y99.38401 Z80.80000 E1.72045 F2400.00000
G1 X103.54042 Y99.50444 Z80.80000 E0.22954 F2400.00000
G1 X116.19998 Y99.72386 Z80.80000 E0.41783 F2400.00000
G1 X115.29613 Y151.85098 Z80.80000 E1.72045 F2400.00000
G1 X115.66900 Y152.23700 Z80.80000 E0.01771 F2400.00000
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
G1 X137.39402 Y152.23413 Z80.80000 E0.01771 F2400.00000
G1 X138.29787 Y100.10704 Z80.80000 E1.72045 F2400.00000
G1 X147.00242 Y100.25844 Z80.80000 E0.28729 F2400.00000
G1 X160.48697 Y100.49188 Z80.80000 E0.44506 F2400.00000
G1 X159.58215 Y152.61898 Z80.80000 E1.72045 F2400.00000
G1 X137.39402 Y152.23413 Z80.80000 E0.73232 F2400.00000
G1 X137.00800 Y152.60699 Z80.80000 E0.01771 F2400.00000
G1 X137.12500 Y152.60899 Z80.80000 E0.00377 F2400.00000
; Layers: 891
G0 X137.12500 Y152.60899 Z81.00000 F2400.00000
G1 X138.04300 Y99.72300 Z81.00000 E1.74550 F2400.00000
G1 X147.03799 Y99.87900 Z81.00000 E0.29688 F2400.00000
G1 X160.99100 Y100.12100 Z81.00000 E0.46052 F2400.00000
G1 X160.07300 Y153.00700 Z81.00000 E1.74550 F2400.00000
G1 X137.12500 Y152.60899 Z81.00000 E0.75740 F2400.00000
G1 X137.51103 Y152.23613 Z81.00000 E0.01771 F2400.00000
G1 X138.41586 Y100.10902 Z81.00000 E1.72045 F2400.00000
G1 X147.03141 Y100.25844 Z81.00000 E0.28436 F2400.00000
G1 X160.60497 Y100.49386 Z81.00000 E0.44799 F2400.00000
G1 X159.70014 Y152.62098 Z81.00000 E1.72045 F2400.00000
G1 X137.51103 Y152.23613 Z81.00000 E0.73235 F2400.00000
G1 X137.12500 Y152.60899 Z81.00000 E0.01771 F2400.00000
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
G1 X115.17914 Y151.84899 Z81.00000 E0.01771 F2400.00000
G1 X95.55903 Y151.50913 Z81.00000 E0.64756 F2400.00000
G1 X96.46386 Y99.38201 Z81.00000 E1.72045 F2400.00000
G1 X103.71043 Y99.50744 Z81.00000 E0.23917 F2400.00000
G1 X116.08298 Y99.72187 Z81.00000 E0.40836 F2400.00000
G1 X115.17914 Y151.84899 Z81.00000 E1.72045 F2400.00000
G1 X115.55200 Y152.23500 Z81.00000 E0.01771 F2400.00000
G1 X115.43500 Y152.23300 Z81.00000 E0.00377 F2400.00000
; Layers: 894
G0 X115.43500 Y152.23300 Z81.20000 F2400.00000
G1 X95.05100 Y151.87900 Z81.20000 E0.67277 F2400.00000
G1 X95.96800 Y98.99300 Z81.20000 E1.74550 F2400.00000
G1 X103.88700 Y99.13100 Z81.20000 E0.26137 F2400.00000
G1 X116.35200 Y99.34700 Z81.20000 E0.41141 F2400.00000
G1 X115.43500 Y152.23300 Z81.20000 E1.74550 F2400.00000
G1 X115.06213 Y151.84697 Z81.20000 E0.01771 F2400.00000
G1 X95.43702 Y151.50614 Z81.20000 E0.64773 F2400.00000
G1 X96.34087 Y99.37905 Z81.20000 E1.72045 F2400.00000
G1 X103.88041 Y99.51044 Z81.20000 E0.24884 F2400.00000
G1 X115.96598 Y99.71987 Z81.20000 E0.39888 F2400.00000
G1 X115.06213 Y151.84697 Z81.20000 E1.72045 F2400.00000
G1 X115.43500 Y152.23300 Z81.20000 E0.01771 F2400.00000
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
G1 X137.62903 Y152.23813 Z81.20000 E0.01771 F2400.00000
G1 X138.53385 Y100.11105 Z81.20000 E1.72045 F2400.00000
G1 X147.06042 Y100.25944 Z81.20000 E0.28142 F2400.00000
G1 X160.72297 Y100.49588 Z81.20000 E0.45093 F2400.00000
G1 X159.81914 Y152.62298 Z81.20000 E1.72045 F2400.00000
G1 X137.62903 Y152.23813 Z81.20000 E0.73238 F2400.00000
G1 X137.24300 Y152.61099 Z81.20000 E0.01771 F2400.00000
G1 X137.36099 Y152.61301 Z81.20000 E0.00380 F2400.00000
; Layers: 897
G0 X137.36099 Y152.61301 Z81.40000 F2400.00000
G1 X138.27901 Y99.72700 Z81.40000 E1.74550 F2400.00000
G1 X147.09599 Y99.88000 Z81.40000 E0.29100 F2400.00000
G1 X161.22701 Y100.12500 Z81.40000 E0.46639 F2400.00000
G1 X160.31000 Y153.01100 Z81.40000 E1.74550 F2400.00000
G1 X137.36099 Y152.61301 Z81.40000 E0.75743 F2400.00000
G1 X137.74702 Y152.24014 Z81.40000 E0.01771 F2400.00000
G1 X138.65186 Y100.11302 Z81.40000 E1.72045 F2400.00000
G1 X147.08941 Y100.25944 Z81.40000 E0.27848 F2400.00000
G1 X160.84098 Y100.49786 Z81.40000 E0.45387 F2400.00000
G1 X159.93713 Y152.62498 Z81.40000 E1.72045 F2400.00000
G1 X137.74702 Y152.24014 Z81.40000 E0.73238 F2400.00000
G1 X137.36099 Y152.61301 Z81.40000 E0.01771 F2400.00000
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
G1 X114.94514 Y151.84497 Z81.40000 E0.01771 F2400.00000
G1 X95.31502 Y151.50414 Z81.40000 E0.64789 F2400.00000
G1 X96.21886 Y99.37705 Z81.40000 E1.72045 F2400.00000
G1 X104.05141 Y99.51345 Z81.40000 E0.25851 F2400.00000
G1 X115.84898 Y99.71787 Z81.40000 E0.38938 F2400.00000
G1 X114.94514 Y151.84497 Z81.40000 E1.72045 F2400.00000
G1 X115.31800 Y152.23100 Z81.40000 E0.01771 F2400.00000
G1 X115.20100 Y152.22900 Z81.40000 E0.00377 F2400.00000
; Layers: 900
G0 X115.20100 Y152.22900 Z81.60000 F2400.00000
G1 X94.80700 Y151.87500 Z81.60000 E0.67310 F2400.00000
G1 X95.72400 Y98.98900 Z81.60000 E1.74550 F2400.00000
G1 X104.22800 Y99.13700 Z81.60000 E0.28067 F2400.00000
G1 X116.11800 Y99.34300 Z81.60000 E0.39243 F2400.00000
G1 X115.20100 Y152.22900 Z81.60000 E1.74550 F2400.00000
G1 X114.82813 Y151.84297 Z81.60000 E0.01771 F2400.00000
G1 X95.19302 Y151.50214 Z81.60000 E0.64806 F2400.00000
G1 X96.09686 Y99.37505 Z81.60000 E1.72045 F2400.00000
G1 X104.22141 Y99.51644 Z81.60000 E0.26815 F2400.00000
G1 X115.73197 Y99.71587 Z81.60000 E0.37991 F2400.00000
G1 X114.82813 Y151.84297 Z81.60000 E1.72045 F2400.00000
G1 X115.20100 Y152.22900 Z81.60000 E0.01771 F2400.00000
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
G1 X137.86503 Y152.24214 Z81.60000 E0.01771 F2400.00000
G1 X138.76886 Y100.11505 Z81.60000 E1.72045 F2400.00000
G1 X147.11741 Y100.26044 Z81.60000 E0.27554 F2400.00000
G1 X160.95898 Y100.49988 Z81.60000 E0.45684 F2400.00000
G1 X160.05513 Y152.62698 Z81.60000 E1.72045 F2400.00000
G1 X137.86503 Y152.24214 Z81.60000 E0.73238 F2400.00000
G1 X137.47900 Y152.61501 Z81.60000 E0.01771 F2400.00000
G1 X137.59700 Y152.61700 Z81.60000 E0.00380 F2400.00000
; Layers: 903
G0 X137.59700 Y152.61700 Z81.80000 F2400.00000
G1 X138.51401 Y99.73100 Z81.80000 E1.74550 F2400.00000
G1 X147.15300 Y99.88100 Z81.80000 E0.28513 F2400.00000
G1 X161.46300 Y100.12900 Z81.80000 E0.47230 F2400.00000
G1 X160.54601 Y153.01500 Z81.80000 E1.74550 F2400.00000
G1 X137.59700 Y152.61700 Z81.80000 E0.75743 F2400.00000
G1 X137.98302 Y152.24414 Z81.80000 E0.01771 F2400.00000
G1 X138.88687 Y100.11703 Z81.80000 E1.72045 F2400.00000
G1 X147.14642 Y100.26044 Z81.80000 E0.27261 F2400.00000
G1 X161.07698 Y100.50186 Z81.80000 E0.45978 F2400.00000
G1 X160.17314 Y152.62898 Z81.80000 E1.72045 F2400.00000
G1 X137.98302 Y152.24414 Z81.80000 E0.73238 F2400.00000
G1 X137.59700 Y152.61700 Z81.80000 E0.01771 F2400.00000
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
G1 X114.71114 Y151.84098 Z81.80000 E0.01771 F2400.00000
G1 X95.07102 Y151.50014 Z81.80000 E0.64822 F2400.00000
G1 X95.97486 Y99.37304 Z81.80000 E1.72045 F2400.00000
G1 X104.39142 Y99.51944 Z81.80000 E0.27779 F2400.00000
G1 X115.61498 Y99.71387 Z81.80000 E0.37043 F2400.00000
G1 X114.71114 Y151.84098 Z81.80000 E1.72045 F2400.00000
G1 X115.08400 Y152.22701 Z81.80000 E0.01771 F2400.00000
G1 X114.96700 Y152.22501 Z81.80000 E0.00377 F2400.00000
; Layers: 906
G0 X114.96700 Y152.22501 Z82.00000 F2400.00000
G1 X94.56300 Y151.87100 Z82.00000 E0.67343 F2400.00000
G1 X95.48000 Y98.98500 Z82.00000 E1.74550 F2400.00000
G1 X104.56800 Y99.14300 Z82.00000 E0.29995 F2400.00000
G1 X115.88400 Y99.33900 Z82.00000 E0.37348 F2400.00000
G1 X114.96700 Y152.22501 Z82.00000 E1.74550 F2400.00000
G1 X114.59414 Y151.83898 Z82.00000 E0.01771 F2400.00000
G1 X94.94903 Y151.49814 Z82.00000 E0.64839 F2400.00000
G1 X95.85287 Y99.37104 Z82.00000 E1.72045 F2400.00000
G1 X104.56142 Y99.52244 Z82.00000 E0.28743 F2400.00000
G1 X115.49798 Y99.71187 Z82.00000 E0.36096 F2400.00000
G1 X114.59414 Y151.83898 Z82.00000 E1.72045 F2400.00000
G1 X114.96700 Y152.22501 Z82.00000 E0.01771 F2400.00000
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
G1 X138.10102 Y152.24614 Z82.00000 E0.01771 F2400.00000
G1 X139.00487 Y100.11906 Z82.00000 E1.72045 F2400.00000
G1 X147.17542 Y100.26145 Z82.00000 E0.26967 F2400.00000
G1 X161.19497 Y100.50388 Z82.00000 E0.46271 F2400.00000
G1 X160.29114 Y152.63097 Z82.00000 E1.72045 F2400.00000
G1 X138.10102 Y152.24614 Z82.00000 E0.73238 F2400.00000
G1 X137.71500 Y152.61900 Z82.00000 E0.01771 F2400.00000
G1 X137.83299 Y152.62100 Z82.00000 E0.00380 F2400.00000
; Layers: 909
G0 X137.83299 Y152.62100 Z82.20000 F2400.00000
G1 X138.75000 Y99.73500 Z82.20000 E1.74550 F2400.00000
G1 X147.21100 Y99.88200 Z82.20000 E0.27926 F2400.00000
G1 X161.69901 Y100.13400 Z82.20000 E0.47818 F2400.00000
G1 X160.78200 Y153.02000 Z82.20000 E1.74550 F2400.00000
G1 X137.83299 Y152.62100 Z82.20000 E0.75743 F2400.00000
G1 X138.21901 Y152.24816 Z82.20000 E0.01771 F2400.00000
G1 X139.12286 Y100.12104 Z82.20000 E1.72045 F2400.00000
G1 X147.20440 Y100.26145 Z82.20000 E0.26673 F2400.00000
G1 X161.31298 Y100.50685 Z82.20000 E0.46565 F2400.00000
G1 X160.40913 Y152.63396 Z82.20000 E1.72045 F2400.00000
G1 X138.21901 Y152.24816 Z82.20000 E0.73238 F2400.00000
G1 X137.83299 Y152.62100 Z82.20000 E0.01771 F2400.00000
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
G1 X114.47713 Y151.83698 Z82.20000 E0.01771 F2400.00000
G1 X94.82702 Y151.49614 Z82.20000 E0.64855 F2400.00000
G1 X95.73087 Y99.36904 Z82.20000 E1.72045 F2400.00000
G1 X104.73242 Y99.52545 Z82.20000 E0.29710 F2400.00000
G1 X115.38098 Y99.70987 Z82.20000 E0.35146 F2400.00000
G1 X114.47713 Y151.83698 Z82.20000 E1.72045 F2400.00000
G1 X114.85000 Y152.22301 Z82.20000 E0.01771 F2400.00000
G1 X114.73300 Y152.22099 Z82.20000 E0.00377 F2400.00000
; Layers: 912
G0 X114.73300 Y152.22099 Z82.40000 F2400.00000
G1 X94.31900 Y151.86700 Z82.40000 E0.67376 F2400.00000
G1 X95.23600 Y98.98100 Z82.40000 E1.74550 F2400.00000
G1 X104.90900 Y99.14900 Z82.40000 E0.31926 F2400.00000
G1 X115.65000 Y99.33500 Z82.40000 E0.35451 F2400.00000
G1 X114.73300 Y152.22099 Z82.40000 E1.74550 F2400.00000
G1 X114.36014 Y151.83497 Z82.40000 E0.01771 F2400.00000
G1 X94.70502 Y151.49414 Z82.40000 E0.64872 F2400.00000
G1 X95.60886 Y99.36704 Z82.40000 E1.72045 F2400.00000
G1 X104.90242 Y99.52845 Z82.40000 E0.30673 F2400.00000
G1 X115.26398 Y99.70787 Z82.40000 E0.34198 F2400.00000
G1 X114.36014 Y151.83497 Z82.40000 E1.72045 F2400.00000
G1 X114.73300 Y152.22099 Z82.40000 E0.01771 F2400.00000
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
G1 X138.33703 Y152.25113 Z82.40000 E0.01771 F2400.00000
G1 X139.24086 Y100.12401 Z82.40000 E1.72045 F2400.00000
G1 X147.23343 Y100.26245 Z82.40000 E0.26379 F2400.00000
G1 X161.43098 Y100.50886 Z82.40000 E0.46859 F2400.00000
G1 X160.52713 Y152.63598 Z82.40000 E1.72045 F2400.00000
G1 X138.33703 Y152.25113 Z82.40000 E0.73238 F2400.00000
G1 X137.95100 Y152.62399 Z82.40000 E0.01771 F2400.00000
G1 X138.06900 Y152.62601 Z82.40000 E0.00380 F2400.00000
; Layers: 915
G0 X138.06900 Y152.62601 Z82.60000 F2400.00000
G1 X138.98599 Y99.74000 Z82.60000 E1.74550 F2400.00000
G1 X147.26900 Y99.88300 Z82.60000 E0.27338 F2400.00000
G1 X161.93500 Y100.13800 Z82.60000 E0.48405 F2400.00000
G1 X161.01801 Y153.02400 Z82.60000 E1.74550 F2400.00000
G1 X138.06900 Y152.62601 Z82.60000 E0.75743 F2400.00000
G1 X138.45502 Y152.25314 Z82.60000 E0.01771 F2400.00000
G1 X139.35886 Y100.12599 Z82.60000 E1.72045 F2400.00000
G1 X147.26242 Y100.26245 Z82.60000 E0.26086 F2400.00000
G1 X161.54898 Y100.51085 Z82.60000 E0.47153 F2400.00000
G1 X160.64514 Y152.63798 Z82.60000 E1.72045 F2400.00000
G1 X138.45502 Y152.25314 Z82.60000 E0.73238 F2400.00000
G1 X138.06900 Y152.62601 Z82.60000 E0.01771 F2400.00000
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
G1 X114.24313 Y151.83297 Z82.60000 E0.01771 F2400.00000
G1 X94.58302 Y151.49214 Z82.60000 E0.64888 F2400.00000
G1 X95.48686 Y99.36499 Z82.60000 E1.72045 F2400.00000
G1 X105.07242 Y99.53044 Z82.60000 E0.31637 F2400.00000
G1 X115.14698 Y99.70584 Z82.60000 E0.33251 F2400.00000
G1 X114.24313 Y151.83297 Z82.60000 E1.72045 F2400.00000
G1 X114.61600 Y152.21899 Z82.60000 E0.01771 F2400.00000
G1 X114.49900 Y152.21700 Z82.60000 E0.00377 F2400.00000
; Layers: 918
G0 X114.49900 Y152.21700 Z82.80000 F2400.00000
G1 X94.07500 Y151.86301 Z82.80000 E0.67409 F2400.00000
G1 X94.99200 Y98.97700 Z82.80000 E1.74550 F2400.00000
G1 X104.85100 Y99.14800 Z82.80000 E0.32540 F2400.00000
G1 X115.41600 Y99.33100 Z82.80000 E0.34870 F2400.00000
G1 X114.49900 Y152.21700 Z82.80000 E1.74550 F2400.00000
G1 X114.12614 Y151.83098 Z82.80000 E0.01771 F2400.00000
G1 X94.46102 Y151.49014 Z82.80000 E0.64905 F2400.00000
G1 X95.36486 Y99.36302 Z82.80000 E1.72045 F2400.00000
G1 X104.84442 Y99.52745 Z82.80000 E0.31287 F2400.00000
G1 X115.02998 Y99.70387 Z82.80000 E0.33617 F2400.00000
G1 X114.12614 Y151.83098 Z82.80000 E1.72045 F2400.00000
G1 X114.49900 Y152.21700 Z82.80000 E0.01771 F2400.00000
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
G1 X138.57203 Y152.25514 Z82.80000 E0.01771 F2400.00000
G1 X139.47686 Y100.12802 Z82.80000 E1.72045 F2400.00000
G1 X147.29142 Y100.26345 Z82.80000 E0.25792 F2400.00000
G1 X161.66797 Y100.51286 Z82.80000 E0.47450 F2400.00000
G1 X160.76315 Y152.63998 Z82.80000 E1.72045 F2400.00000
G1 X138.57203 Y152.25514 Z82.80000 E0.73242 F2400.00000
G1 X138.18600 Y152.62801 Z82.80000 E0.01771 F2400.00000
G1 X138.30400 Y152.63000 Z82.80000 E0.00380 F2400.00000
; Layers: 921
G0 X138.30400 Y152.63000 Z83.00000 F2400.00000
G1 X139.22200 Y99.74400 Z83.00000 E1.74550 F2400.00000
G1 X147.32700 Y99.88400 Z83.00000 E0.26750 F2400.00000
G1 X162.17200 Y100.14200 Z83.00000 E0.48996 F2400.00000
G1 X161.25400 Y153.02800 Z83.00000 E1.74550 F2400.00000
G1 X138.30400 Y152.63000 Z83.00000 E0.75746 F2400.00000
G1 X138.69003 Y152.25714 Z83.00000 E0.01771 F2400.00000
G1 X139.59486 Y100.13000 Z83.00000 E1.72045 F2400.00000
G1 X147.32042 Y100.26345 Z83.00000 E0.25498 F2400.00000
G1 X161.78597 Y100.51485 Z83.00000 E0.47744 F2400.00000
G1 X160.88114 Y152.64198 Z83.00000 E1.72045 F2400.00000
G1 X138.69003 Y152.25714 Z83.00000 E0.73242 F2400.00000
G1 X138.30400 Y152.63000 Z83.00000 E0.01771 F2400.00000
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
G1 X114.00914 Y151.82896 Z83.00000 E0.01771 F2400.00000
G1 X94.33803 Y151.48715 Z83.00000 E0.64924 F2400.00000
G1 X95.24286 Y99.36006 Z83.00000 E1.72045 F2400.00000
G1 X104.61541 Y99.52344 Z83.00000 E0.30934 F2400.00000
G1 X114.91298 Y99.70187 Z83.00000 E0.33987 F2400.00000
G1 X114.00914 Y151.82896 Z83.00000 E1.72045 F2400.00000
G1 X114.38200 Y152.21500 Z83.00000 E0.01771 F2400.00000
G1 X114.26400 Y152.21300 Z83.00000 E0.00380 F2400.00000
; Layers: 924
G0 X114.26400 Y152.21300 Z83.20000 F2400.00000
G1 X93.83000 Y151.85800 Z83.20000 E0.67442 F2400.00000
G1 X94.74800 Y98.97200 Z83.20000 E1.74550 F2400.00000
G1 X104.39400 Y99.14000 Z83.20000 E0.31837 F2400.00000
G1 X115.18200 Y99.32700 Z83.20000 E0.35606 F2400.00000
G1 X114.26400 Y152.21300 Z83.20000 E1.74550 F2400.00000
G1 X113.89114 Y151.82696 Z83.20000 E0.01771 F2400.00000
G1 X94.21603 Y151.48515 Z83.20000 E0.64938 F2400.00000
G1 X95.12086 Y99.35805 Z83.20000 E1.72045 F2400.00000
G1 X104.38740 Y99.51944 Z83.20000 E0.30584 F2400.00000
G1 X114.79597 Y99.69987 Z83.20000 E0.34353 F2400.00000
G1 X113.89114 Y151.82696 Z83.20000 E1.72045 F2400.00000
G1 X114.26400 Y152.21300 Z83.20000 E0.01771 F2400.00000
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
G1 X138.80802 Y152.25914 Z83.20000 E0.01771 F2400.00000
G1 X139.71187 Y100.13202 Z83.20000 E1.72045 F2400.00000
G1 X147.34942 Y100.26445 Z83.20000 E0.25208 F2400.00000
G1 X161.90396 Y100.51686 Z83.20000 E0.48037 F2400.00000
G1 X160.99914 Y152.64398 Z83.20000 E1.72045 F2400.00000
G1 X138.80802 Y152.25914 Z83.20000 E0.73242 F2400.00000
G1 X138.42200 Y152.63200 Z83.20000 E0.01771 F2400.00000
G1 X138.53999 Y152.63400 Z83.20000 E0.00380 F2400.00000
; Layers: 927
G0 X138.53999 Y152.63400 Z83.40000 F2400.00000
G1 X139.45700 Y99.74800 Z83.40000 E1.74550 F2400.00000
G1 X147.38499 Y99.88500 Z83.40000 E0.26166 F2400.00000
G1 X162.40800 Y100.14600 Z83.40000 E0.49583 F2400.00000
G1 X161.49001 Y153.03200 Z83.40000 E1.74550 F2400.00000
G1 X138.53999 Y152.63400 Z83.40000 E0.75746 F2400.00000
G1 X138.92602 Y152.26114 Z83.40000 E0.01771 F2400.00000
G1 X139.82986 Y100.13400 Z83.40000 E1.72045 F2400.00000
G1 X147.37842 Y100.26445 Z83.40000 E0.24914 F2400.00000
G1 X162.02198 Y100.51885 Z83.40000 E0.48331 F2400.00000
G1 X161.11715 Y152.64597 Z83.40000 E1.72045 F2400.00000
G1 X138.92602 Y152.26114 Z83.40000 E0.73242 F2400.00000
G1 X138.53999 Y152.63400 Z83.40000 E0.01771 F2400.00000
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
G1 X113.77415 Y151.82497 Z83.40000 E0.01771 F2400.00000
G1 X94.09403 Y151.48315 Z83.40000 E0.64954 F2400.00000
G1 X94.99886 Y99.35605 Z83.40000 E1.72045 F2400.00000
G1 X104.15841 Y99.51544 Z83.40000 E0.30231 F2400.00000
G1 X114.67897 Y99.69786 Z83.40000 E0.34723 F2400.00000
G1 X113.77415 Y151.82497 Z83.40000 E1.72045 F2400.00000
G1 X114.14700 Y152.21100 Z83.40000 E0.01771 F2400.00000
G1 X114.03000 Y152.20900 Z83.40000 E0.00377 F2400.00000
; Layers: 930
G0 X114.03000 Y152.20900 Z83.60000 F2400.00000
G1 X93.58600 Y151.85400 Z83.60000 E0.67475 F2400.00000
G1 X94.50300 Y98.96800 Z83.60000 E1.74550 F2400.00000
G1 X103.93600 Y99.13200 Z83.60000 E0.31134 F2400.00000
G1 X114.94800 Y99.32300 Z83.60000 E0.36345 F2400.00000
G1 X114.03000 Y152.20900 Z83.60000 E1.74550 F2400.00000
G1 X113.65714 Y151.82297 Z83.60000 E0.01771 F2400.00000
G1 X93.97202 Y151.48115 Z83.60000 E0.64971 F2400.00000
G1 X94.87586 Y99.35404 Z83.60000 E1.72045 F2400.00000
G1 X103.92941 Y99.51145 Z83.60000 E0.29881 F2400.00000
G1 X114.56197 Y99.69586 Z83.60000 E0.35093 F2400.00000
G1 X113.65714 Y151.82297 Z83.60000 E1.72045 F2400.00000
G1 X114.03000 Y152.20900 Z83.60000 E0.01771 F2400.00000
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
G1 X139.04403 Y152.26314 Z83.60000 E0.01771 F2400.00000
G1 X139.94786 Y100.13603 Z83.60000 E1.72045 F2400.00000
G1 X147.40742 Y100.26544 Z83.60000 E0.24620 F2400.00000
G1 X162.13998 Y100.52087 Z83.60000 E0.48625 F2400.00000
G1 X161.23613 Y152.64797 Z83.60000 E1.72045 F2400.00000
G1 X139.04403 Y152.26314 Z83.60000 E0.73245 F2400.00000
G1 X138.65800 Y152.63600 Z83.60000 E0.01771 F2400.00000
G1 X138.77600 Y152.63800 Z83.60000 E0.00380 F2400.00000
; Layers: 933
G0 X138.77600 Y152.63800 Z83.80000 F2400.00000
G1 X139.69299 Y99.75200 Z83.80000 E1.74550 F2400.00000
G1 X147.44200 Y99.88600 Z83.80000 E0.25576 F2400.00000
G1 X162.64400 Y100.15000 Z83.80000 E0.50174 F2400.00000
G1 X161.72701 Y153.03600 Z83.80000 E1.74550 F2400.00000
G1 X138.77600 Y152.63800 Z83.80000 E0.75750 F2400.00000
G1 X139.16202 Y152.26514 Z83.80000 E0.01771 F2400.00000
G1 X140.06586 Y100.13800 Z83.80000 E1.72045 F2400.00000
G1 X147.43543 Y100.26544 Z83.80000 E0.24323 F2400.00000
G1 X162.25798 Y100.52286 Z83.80000 E0.48922 F2400.00000
G1 X161.35414 Y152.64997 Z83.80000 E1.72045 F2400.00000
G1 X139.16202 Y152.26514 Z83.80000 E0.73245 F2400.00000
G1 X138.77600 Y152.63800 Z83.80000 E0.01771 F2400.00000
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
G1 X113.54015 Y151.82097 Z83.80000 E0.01771 F2400.00000
G1 X93.85002 Y151.47915 Z83.80000 E0.64987 F2400.00000
G1 X94.75386 Y99.35204 Z83.80000 E1.72045 F2400.00000
G1 X103.70141 Y99.50744 Z83.80000 E0.29531 F2400.00000
G1 X114.44497 Y99.69386 Z83.80000 E0.35459 F2400.00000
G1 X113.54015 Y151.82097 Z83.80000 E1.72045 F2400.00000
G1 X113.91300 Y152.20700 Z83.80000 E0.01771 F2400.00000
G1 X113.79600 Y152.20500 Z83.80000 E0.00377 F2400.00000
; Layers: 936
G0 X113.79600 Y152.20500 Z84.00000 F2400.00000
G1 X93.34200 Y151.85001 Z84.00000 E0.67508 F2400.00000
G1 X94.25900 Y98.96400 Z84.00000 E1.74550 F2400.00000
G1 X103.47900 Y99.12400 Z84.00000 E0.30431 F2400.00000
G1 X114.71400 Y99.31900 Z84.00000 E0.37081 F2400.00000
G1 X113.79600 Y152.20500 Z84.00000 E1.74550 F2400.00000
G1 X113.42314 Y151.81897 Z84.00000 E0.01771 F2400.00000
G1 X93.72802 Y151.47715 Z84.00000 E0.65004 F2400.00000
G1 X94.63187 Y99.35002 Z84.00000 E1.72045 F2400.00000
G1 X103.47241 Y99.50344 Z84.00000 E0.29178 F2400.00000
G1 X114.32797 Y99.69186 Z84.00000 E0.35829 F2400.00000
G1 X113.42314 Y151.81897 Z84.00000 E1.72045 F2400.00000
G1 X113.79600 Y152.20500 Z84.00000 E0.01771 F2400.00000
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
G1 X139.28002 Y152.26714 Z84.00000 E0.01771 F2400.00000
G1 X140.18387 Y100.14003 Z84.00000 E1.72045 F2400.00000
G1 X147.46441 Y100.26644 Z84.00000 E0.24029 F2400.00000
G1 X162.37597 Y100.52487 Z84.00000 E0.49216 F2400.00000
G1 X161.47214 Y152.65197 Z84.00000 E1.72045 F2400.00000
G1 X139.28002 Y152.26714 Z84.00000 E0.73245 F2400.00000
G1 X138.89400 Y152.64000 Z84.00000 E0.01771 F2400.00000
G1 X139.01199 Y152.64200 Z84.00000 E0.00380 F2400.00000
; Layers: 939
G0 X139.01199 Y152.64200 Z84.20000 F2400.00000
G1 X139.92900 Y99.75600 Z84.20000 E1.74550 F2400.00000
G1 X147.50000 Y99.88700 Z84.20000 E0.24988 F2400.00000
G1 X162.88000 Y100.15400 Z84.20000 E0.50762 F2400.00000
G1 X161.96300 Y153.03999 Z84.20000 E1.74550 F2400.00000
G1 X139.01199 Y152.64200 Z84.20000 E0.75750 F2400.00000
G1 X139.39802 Y152.26914 Z84.20000 E0.01771 F2400.00000
G1 X140.30186 Y100.14201 Z84.20000 E1.72045 F2400.00000
G1 X147.49342 Y100.26644 Z84.20000 E0.23736 F2400.00000
G1 X162.49398 Y100.52686 Z84.20000 E0.49509 F2400.00000
G1 X161.59013 Y152.65397 Z84.20000 E1.72045 F2400.00000
G1 X139.39802 Y152.26914 Z84.20000 E0.73245 F2400.00000
G1 X139.01199 Y152.64200 Z84.20000 E0.01771 F2400.00000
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
G1 X113.30614 Y151.81698 Z84.20000 E0.01771 F2400.00000
G1 X93.60602 Y151.47515 Z84.20000 E0.65020 F2400.00000
G1 X94.50986 Y99.34802 Z84.20000 E1.72045 F2400.00000
G1 X103.24342 Y99.49945 Z84.20000 E0.28825 F2400.00000
G1 X114.21097 Y99.68986 Z84.20000 E0.36198 F2400.00000
G1 X113.30614 Y151.81698 Z84.20000 E1.72045 F2400.00000
G1 X113.67900 Y152.20300 Z84.20000 E0.01771 F2400.00000
G1 X113.56200 Y152.20100 Z84.20000 E0.00377 F2400.00000
; Layers: 942
G0 X113.56200 Y152.20100 Z84.40000 F2400.00000
G1 X93.09800 Y151.84599 Z84.40000 E0.67541 F2400.00000
G1 X94.01500 Y98.96000 Z84.40000 E1.74550 F2400.00000
G1 X103.02200 Y99.11600 Z84.40000 E0.29728 F2400.00000
G1 X114.48000 Y99.31500 Z84.40000 E0.37817 F2400.00000
G1 X113.56200 Y152.20100 Z84.40000 E1.74550 F2400.00000
G1 X113.18914 Y151.81498 Z84.40000 E0.01771 F2400.00000
G1 X93.48402 Y151.47313 Z84.40000 E0.65037 F2400.00000
G1 X94.38786 Y99.34601 Z84.40000 E1.72045 F2400.00000
G1 X103.01542 Y99.49544 Z84.40000 E0.28475 F2400.00000
G1 X114.09397 Y99.68786 Z84.40000 E0.36565 F2400.00000
G1 X113.18914 Y151.81498 Z84.40000 E1.72045 F2400.00000
G1 X113.56200 Y152.20100 Z84.40000 E0.01771 F2400.00000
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
G1 X139.51503 Y152.27113 Z84.40000 E0.01771 F2400.00000
G1 X140.41985 Y100.14404 Z84.40000 E1.72045 F2400.00000
G1 X147.52242 Y100.26744 Z84.40000 E0.23442 F2400.00000
G1 X162.61198 Y100.52887 Z84.40000 E0.49803 F2400.00000
G1 X161.70813 Y152.65598 Z84.40000 E1.72045 F2400.00000
G1 X139.51503 Y152.27113 Z84.40000 E0.73248 F2400.00000
G1 X139.12900 Y152.64400 Z84.40000 E0.01771 F2400.00000
G1 X139.24699 Y152.64600 Z84.40000 E0.00380 F2400.00000
; Layers: 945
G0 X139.24699 Y152.64600 Z84.60000 F2400.00000
G1 X140.16499 Y99.76000 Z84.60000 E1.74550 F2400.00000
G1 X147.55800 Y99.88800 Z84.60000 E0.24401 F2400.00000
G1 X163.11600 Y100.15800 Z84.60000 E0.51349 F2400.00000
G1 X162.19901 Y153.04401 Z84.60000 E1.74550 F2400.00000
G1 X139.24699 Y152.64600 Z84.60000 E0.75753 F2400.00000
G1 X139.63302 Y152.27313 Z84.60000 E0.01771 F2400.00000
G1 X140.53785 Y100.14601 Z84.60000 E1.72045 F2400.00000
G1 X147.55142 Y100.26744 Z84.60000 E0.23148 F2400.00000
G1 X162.72998 Y100.53086 Z84.60000 E0.50097 F2400.00000
G1 X161.82614 Y152.65798 Z84.60000 E1.72045 F2400.00000
G1 X139.63302 Y152.27313 Z84.60000 E0.73248 F2400.00000
G1 X139.24699 Y152.64600 Z84.60000 E0.01771 F2400.00000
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
G1 X113.07214 Y151.81296 Z84.60000 E0.01771 F2400.00000
G1 X93.36202 Y151.47016 Z84.60000 E0.65053 F2400.00000
G1 X94.26586 Y99.34305 Z84.60000 E1.72045 F2400.00000
G1 X102.78640 Y99.49144 Z84.60000 E0.28122 F2400.00000
G1 X113.97697 Y99.68585 Z84.60000 E0.36934 F2400.00000
G1 X113.07214 Y151.81296 Z84.60000 E1.72045 F2400.00000
G1 X113.44500 Y152.19901 Z84.60000 E0.01771 F2400.00000
G1 X113.32800 Y152.19600 Z84.60000 E0.00377 F2400.00000
; Layers: 948
G0 X113.32800 Y152.19600 Z84.80000 F2400.00000
G1 X92.85400 Y151.84100 Z84.80000 E0.67574 F2400.00000
G1 X93.77100 Y98.95500 Z84.80000 E1.74550 F2400.00000
G1 X102.56400 Y99.10800 Z84.80000 E0.29021 F2400.00000
G1 X114.24600 Y99.31000 Z84.80000 E0.38556 F2400.00000
G1 X113.32800 Y152.19600 Z84.80000 E1.74550 F2400.00000
G1 X112.95515 Y151.80998 Z84.80000 E0.01771 F2400.00000
G1 X93.24002 Y151.46814 Z84.80000 E0.65070 F2400.00000
G1 X94.14387 Y99.34105 Z84.80000 E1.72045 F2400.00000
G1 X102.55742 Y99.48744 Z84.80000 E0.27769 F2400.00000
G1 X113.85997 Y99.68288 Z84.80000 E0.37304 F2400.00000
G1 X112.95515 Y151.80998 Z84.80000 E1.72045 F2400.00000
G1 X113.32800 Y152.19600 Z84.80000 E0.01771 F2400.00000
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
G1 X139.75103 Y152.27513 Z84.80000 E0.01771 F2400.00000
G1 X140.65486 Y100.14804 Z84.80000 E1.72045 F2400.00000
G1 X147.58042 Y100.26844 Z84.80000 E0.22858 F2400.00000
G1 X162.84797 Y100.53287 Z84.80000 E0.50390 F2400.00000
G1 X161.94414 Y152.65998 Z84.80000 E1.72045 F2400.00000
G1 X139.75103 Y152.27513 Z84.80000 E0.73248 F2400.00000
G1 X139.36501 Y152.64799 Z84.80000 E0.01771 F2400.00000
G1 X139.48300 Y152.64999 Z84.80000 E0.00380 F2400.00000
; Layers: 951
G0 X139.48300 Y152.64999 Z85.00000 F2400.00000
G1 X140.39999 Y99.76400 Z85.00000 E1.74550 F2400.00000
G1 X147.61600 Y99.88900 Z85.00000 E0.23816 F2400.00000
G1 X163.35201 Y100.16200 Z85.00000 E0.51937 F2400.00000
G1 X162.43500 Y153.04800 Z85.00000 E1.74550 F2400.00000
G1 X139.48300 Y152.64999 Z85.00000 E0.75753 F2400.00000
G1 X139.86902 Y152.27713 Z85.00000 E0.01771 F2400.00000
G1 X140.77286 Y100.15002 Z85.00000 E1.72045 F2400.00000
G1 X147.60942 Y100.26844 Z85.00000 E0.22564 F2400.00000
G1 X162.96598 Y100.53486 Z85.00000 E0.50684 F2400.00000
G1 X162.06213 Y152.66198 Z85.00000 E1.72045 F2400.00000
G1 X139.86902 Y152.27713 Z85.00000 E0.73248 F2400.00000
G1 X139.48300 Y152.64999 Z85.00000 E0.01771 F2400.00000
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
G1 X112.83813 Y151.80798 Z85.00000 E0.01771 F2400.00000
G1 X93.11802 Y151.46614 Z85.00000 E0.65086 F2400.00000
G1 X94.02187 Y99.33904 Z85.00000 E1.72045 F2400.00000
G1 X102.32942 Y99.48344 Z85.00000 E0.27419 F2400.00000
G1 X113.74198 Y99.68088 Z85.00000 E0.37667 F2400.00000
G1 X112.83813 Y151.80798 Z85.00000 E1.72045 F2400.00000
G1 X113.21100 Y152.19400 Z85.00000 E0.01771 F2400.00000
G1 X113.09400 Y152.19200 Z85.00000 E0.00377 F2400.00000
; Layers: 954
G0 X113.09400 Y152.19200 Z85.20000 F2400.00000
G1 X92.61000 Y151.83701 Z85.20000 E0.67607 F2400.00000
G1 X93.52700 Y98.95100 Z85.20000 E1.74550 F2400.00000
G1 X102.10700 Y99.10000 Z85.20000 E0.28318 F2400.00000
G1 X114.01100 Y99.30600 Z85.20000 E0.39289 F2400.00000
G1 X113.09400 Y152.19200 Z85.20000 E1.74550 F2400.00000
G1 X112.72114 Y151.80598 Z85.20000 E0.01771 F2400.00000
G1 X92.99602 Y151.46414 Z85.20000 E0.65103 F2400.00000
G1 X93.89986 Y99.33703 Z85.20000 E1.72045 F2400.00000
G1 X102.10042 Y99.47944 Z85.20000 E0.27066 F2400.00000
G1 X113.62498 Y99.67888 Z85.20000 E0.38037 F2400.00000
G1 X112.72114 Y151.80598 Z85.20000 E1.72045 F2400.00000
G1 X113.09400 Y152.19200 Z85.20000 E0.01771 F2400.00000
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
G1 X139.98702 Y152.27913 Z85.20000 E0.01771 F2400.00000
G1 X140.89087 Y100.15204 Z85.20000 E1.72045 F2400.00000
G1 X147.63842 Y100.26944 Z85.20000 E0.22270 F2400.00000
G1 X163.08496 Y100.53687 Z85.20000 E0.50981 F2400.00000
G1 X162.18014 Y152.66398 Z85.20000 E1.72045 F2400.00000
G1 X139.98702 Y152.27913 Z85.20000 E0.73248 F2400.00000
G1 X139.60100 Y152.65199 Z85.20000 E0.01771 F2400.00000
G1 X139.71899 Y152.65401 Z85.20000 E0.00380 F2400.00000
; Layers: 957
G0 X139.71899 Y152.65401 Z85.40000 F2400.00000
G1 X140.63600 Y99.76800 Z85.40000 E1.74550 F2400.00000
G1 X147.67400 Y99.89000 Z85.40000 E0.23229 F2400.00000
G1 X163.58900 Y100.16600 Z85.40000 E0.52527 F2400.00000
G1 X162.67101 Y153.05200 Z85.40000 E1.74550 F2400.00000
G1 X139.71899 Y152.65401 Z85.40000 E0.75753 F2400.00000
G1 X140.10502 Y152.28114 Z85.40000 E0.01771 F2400.00000
G1 X141.00887 Y100.15402 Z85.40000 E1.72045 F2400.00000
G1 X147.66742 Y100.26944 Z85.40000 E0.21977 F2400.00000
G1 X163.20298 Y100.53886 Z85.40000 E0.51275 F2400.00000
G1 X162.29815 Y152.66598 Z85.40000 E1.72045 F2400.00000
G1 X140.10502 Y152.28114 Z85.40000 E0.73248 F2400.00000
G1 X139.71899 Y152.65401 Z85.40000 E0.01771 F2400.00000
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
G1 X112.60413 Y151.80399 Z85.40000 E0.01771 F2400.00000
G1 X92.87402 Y151.46214 Z85.40000 E0.65119 F2400.00000
G1 X93.77786 Y99.33502 Z85.40000 E1.72045 F2400.00000
G1 X101.87142 Y99.47544 Z85.40000 E0.26713 F2400.00000
G1 X113.50797 Y99.67688 Z85.40000 E0.38406 F2400.00000
G1 X112.60413 Y151.80399 Z85.40000 E1.72045 F2400.00000
G1 X112.97700 Y152.19000 Z85.40000 E0.01771 F2400.00000
G1 X112.86000 Y152.18800 Z85.40000 E0.00377 F2400.00000
; Layers: 960
G0 X112.86000 Y152.18800 Z85.60000 F2400.00000
G1 X92.36500 Y151.83299 Z85.60000 E0.67644 F2400.00000
G1 X93.28300 Y98.94700 Z85.60000 E1.74550 F2400.00000
G1 X101.65000 Y99.09200 Z85.60000 E0.27615 F2400.00000
G1 X113.77700 Y99.30200 Z85.60000 E0.40025 F2400.00000
G1 X112.86000 Y152.18800 Z85.60000 E1.74550 F2400.00000
G1 X112.48714 Y151.80199 Z85.60000 E0.01771 F2400.00000
G1 X92.75103 Y151.46012 Z85.60000 E0.65139 F2400.00000
G1 X93.65585 Y99.33302 Z85.60000 E1.72045 F2400.00000
G1 X101.64343 Y99.47145 Z85.60000 E0.26363 F2400.00000
G1 X113.39098 Y99.67487 Z85.60000 E0.38773 F2400.00000
G1 X112.48714 Y151.80199 Z85.60000 E1.72045 F2400.00000
G1 X112.86000 Y152.18800 Z85.60000 E0.01771 F2400.00000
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
G1 X140.22303 Y152.28314 Z85.60000 E0.01771 F2400.00000
G1 X141.12686 Y100.15605 Z85.60000 E1.72045 F2400.00000
G1 X147.69642 Y100.27044 Z85.60000 E0.21683 F2400.00000
G1 X163.32097 Y100.54087 Z85.60000 E0.51569 F2400.00000
G1 X162.41614 Y152.66798 Z85.60000 E1.72045 F2400.00000
G1 X140.22303 Y152.28314 Z85.60000 E0.73248 F2400.00000
G1 X139.83701 Y152.65601 Z85.60000 E0.01771 F2400.00000
G1 X139.95500 Y152.65800 Z85.60000 E0.00380 F2400.00000
; Layers: 963
G0 X139.95500 Y152.65800 Z85.80000 F2400.00000
G1 X140.87199 Y99.77200 Z85.80000 E1.74550 F2400.00000
G1 X147.73100 Y99.89100 Z85.80000 E0.22638 F2400.00000
G1 X163.82500 Y100.17000 Z85.80000 E0.53118 F2400.00000
G1 X162.90700 Y153.05600 Z85.80000 E1.74550 F2400.00000
G1 X139.95500 Y152.65800 Z85.80000 E0.75753 F2400.00000
G1 X140.34102 Y152.28514 Z85.80000 E0.01771 F2400.00000
G1 X141.24486 Y100.15803 Z85.80000 E1.72045 F2400.00000
G1 X147.72442 Y100.27044 Z85.80000 E0.21386 F2400.00000
G1 X163.43897 Y100.54286 Z85.80000 E0.51866 F2400.00000
G1 X162.53414 Y152.66998 Z85.80000 E1.72045 F2400.00000
G1 X140.34102 Y152.28514 Z85.80000 E0.73248 F2400.00000
G1 X139.95500 Y152.65800 Z85.80000 E0.01771 F2400.00000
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
G1 X112.37013 Y151.79999 Z85.80000 E0.01771 F2400.00000
G1 X92.62903 Y151.45812 Z85.80000 E0.65155 F2400.00000
G1 X93.53386 Y99.33101 Z85.80000 E1.72045 F2400.00000
G1 X101.41443 Y99.46744 Z85.80000 E0.26010 F2400.00000
G1 X113.27398 Y99.67287 Z85.80000 E0.39142 F2400.00000
G1 X112.37013 Y151.79999 Z85.80000 E1.72045 F2400.00000
G1 X112.74300 Y152.18600 Z85.80000 E0.01771 F2400.00000
G1 X112.62600 Y152.18401 Z85.80000 E0.00377 F2400.00000
; Layers: 966
G0 X112.62600 Y152.18401 Z86.00000 F2400.00000
G1 X92.12100 Y151.82899 Z86.00000 E0.67677 F2400.00000
G1 X93.03900 Y98.94300 Z86.00000 E1.74550 F2400.00000
G1 X101.19200 Y99.08400 Z86.00000 E0.26909 F2400.00000
G1 X113.54300 Y99.29800 Z86.00000 E0.40764 F2400.00000
G1 X112.62600 Y152.18401 Z86.00000 E1.74550 F2400.00000
G1 X112.25314 Y151.79799 Z86.00000 E0.01771 F2400.00000
G1 X92.50703 Y151.45612 Z86.00000 E0.65172 F2400.00000
G1 X93.41186 Y99.32901 Z86.00000 E1.72045 F2400.00000
G1 X101.18543 Y99.46344 Z86.00000 E0.25657 F2400.00000
G1 X113.15698 Y99.67087 Z86.00000 E0.39512 F2400.00000
G1 X112.25314 Y151.79799 Z86.00000 E1.72045 F2400.00000
G1 X112.62600 Y152.18401 Z86.00000 E0.01771 F2400.00000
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
G1 X140.45902 Y152.28714 Z86.00000 E0.01771 F2400.00000
G1 X141.36287 Y100.16006 Z86.00000 E1.72045 F2400.00000
G1 X147.75341 Y100.27144 Z86.00000 E0.21092 F2400.00000
G1 X163.55697 Y100.54487 Z86.00000 E0.52160 F2400.00000
G1 X162.65314 Y152.67198 Z86.00000 E1.72045 F2400.00000
G1 X140.45902 Y152.28714 Z86.00000 E0.73252 F2400.00000
G1 X140.07300 Y152.66000 Z86.00000 E0.01771 F2400.00000
G1 X140.19000 Y152.66200 Z86.00000 E0.00377 F2400.00000
; Layers: 969
G0 X140.19000 Y152.66200 Z86.20000 F2400.00000
G1 X141.10800 Y99.77600 Z86.20000 E1.74550 F2400.00000
G1 X147.78900 Y99.89200 Z86.20000 E0.22051 F2400.00000
G1 X164.06100 Y100.17500 Z86.20000 E0.53706 F2400.00000
G1 X163.14400 Y153.06000 Z86.20000 E1.74547 F2400.00000
G1 X140.19000 Y152.66200 Z86.20000 E0.75760 F2400.00000
G1 X140.57603 Y152.28914 Z86.20000 E0.01771 F2400.00000
G1 X141.48086 Y100.16203 Z86.20000 E1.72045 F2400.00000
G1 X147.78241 Y100.27144 Z86.20000 E0.20798 F2400.00000
G1 X163.67498 Y100.54785 Z86.20000 E0.52453 F2400.00000
G1 X162.77113 Y152.67398 Z86.20000 E1.72042 F2400.00000
G1 X140.57603 Y152.28914 Z86.20000 E0.73255 F2400.00000
G1 X140.19000 Y152.66200 Z86.20000 E0.01771 F2400.00000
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
G1 X112.13614 Y151.79600 Z86.20000 E0.01771 F2400.00000
G1 X92.38502 Y151.45412 Z86.20000 E0.65188 F2400.00000
G1 X93.28886 Y99.32700 Z86.20000 E1.72045 F2400.00000
G1 X100.95743 Y99.45945 Z86.20000 E0.25310 F2400.00000
G1 X113.03998 Y99.66886 Z86.20000 E0.39878 F2400.00000
G1 X112.13614 Y151.79600 Z86.20000 E1.72045 F2400.00000
G1 X112.50900 Y152.18201 Z86.20000 E0.01771 F2400.00000
G1 X112.39200 Y152.17999 Z86.20000 E0.00377 F2400.00000
; Layers: 972
G0 X112.39200 Y152.17999 Z86.40000 F2400.00000
G1 X91.87700 Y151.82401 Z86.40000 E0.67710 F2400.00000
G1 X92.79400 Y98.93800 Z86.40000 E1.74550 F2400.00000
G1 X100.73500 Y99.07600 Z86.40000 E0.26209 F2400.00000
G1 X113.30900 Y99.29400 Z86.40000 E0.41500 F2400.00000
G1 X112.39200 Y152.17999 Z86.40000 E1.74550 F2400.00000
G1 X112.01913 Y151.79397 Z86.40000 E0.01771 F2400.00000
G1 X92.26302 Y151.45115 Z86.40000 E0.65205 F2400.00000
G1 X93.16686 Y99.32404 Z86.40000 E1.72045 F2400.00000
G1 X100.72841 Y99.45544 Z86.40000 E0.24957 F2400.00000
G1 X112.92298 Y99.66686 Z86.40000 E0.40248 F2400.00000
G1 X112.01913 Y151.79397 Z86.40000 E1.72045 F2400.00000
G1 X112.39200 Y152.17999 Z86.40000 E0.01771 F2400.00000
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
G1 X140.69403 Y152.29115 Z86.40000 E0.01771 F2400.00000
G1 X141.59885 Y100.16406 Z86.40000 E1.72045 F2400.00000
G1 X147.81139 Y100.27244 Z86.40000 E0.20504 F2400.00000
G1 X163.79298 Y100.54986 Z86.40000 E0.52747 F2400.00000
G1 X162.88913 Y152.67696 Z86.40000 E1.72045 F2400.00000
G1 X140.69403 Y152.29115 Z86.40000 E0.73255 F2400.00000
G1 X140.30800 Y152.66400 Z86.40000 E0.01771 F2400.00000
G1 X140.42599 Y152.66600 Z86.40000 E0.00380 F2400.00000
; Layers: 975
G0 X140.42599 Y152.66600 Z86.60000 F2400.00000
G1 X141.34300 Y99.78000 Z86.60000 E1.74550 F2400.00000
G1 X147.84700 Y99.89300 Z86.60000 E0.21466 F2400.00000
G1 X164.29700 Y100.17900 Z86.60000 E0.54293 F2400.00000
G1 X163.38000 Y153.06500 Z86.60000 E1.74550 F2400.00000
G1 X140.42599 Y152.66600 Z86.60000 E0.75760 F2400.00000
G1 X140.81202 Y152.29315 Z86.60000 E0.01771 F2400.00000
G1 X141.71587 Y100.16603 Z86.60000 E1.72045 F2400.00000
G1 X147.84041 Y100.27244 Z86.60000 E0.20214 F2400.00000
G1 X163.91098 Y100.55185 Z86.60000 E0.53041 F2400.00000
G1 X163.00714 Y152.67896 Z86.60000 E1.72045 F2400.00000
G1 X140.81202 Y152.29315 Z86.60000 E0.73255 F2400.00000
G1 X140.42599 Y152.66600 Z86.60000 E0.01771 F2400.00000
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
G1 X111.90214 Y151.79197 Z86.60000 E0.01771 F2400.00000
G1 X92.14102 Y151.44915 Z86.60000 E0.65222 F2400.00000
G1 X93.04486 Y99.32203 Z86.60000 E1.72045 F2400.00000
G1 X100.49941 Y99.45144 Z86.60000 E0.24604 F2400.00000
G1 X112.80598 Y99.66486 Z86.60000 E0.40618 F2400.00000
G1 X111.90214 Y151.79197 Z86.60000 E1.72045 F2400.00000
G1 X112.27500 Y152.17799 Z86.60000 E0.01771 F2400.00000
G1 X112.15800 Y152.17599 Z86.60000 E0.00377 F2400.00000
; Layers: 978
G0 X112.15800 Y152.17599 Z86.80000 F2400.00000
G1 X91.63300 Y151.82001 Z86.80000 E0.67743 F2400.00000
G1 X92.55000 Y98.93400 Z86.80000 E1.74550 F2400.00000
G1 X100.27800 Y99.06800 Z86.80000 E0.25506 F2400.00000
G1 X113.07500 Y99.29000 Z86.80000 E0.42236 F2400.00000
G1 X112.15800 Y152.17599 Z86.80000 E1.74550 F2400.00000
G1 X111.78513 Y151.78997 Z86.80000 E0.01771 F2400.00000
G1 X92.01903 Y151.44715 Z86.80000 E0.65238 F2400.00000
G1 X92.92287 Y99.32002 Z86.80000 E1.72045 F2400.00000
G1 X100.27142 Y99.44744 Z86.80000 E0.24254 F2400.00000
G1 X112.68897 Y99.66286 Z86.80000 E0.40984 F2400.00000
G1 X111.78513 Y151.78997 Z86.80000 E1.72045 F2400.00000
G1 X112.15800 Y152.17599 Z86.80000 E0.01771 F2400.00000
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
G1 X140.93003 Y152.29614 Z86.80000 E0.01771 F2400.00000
G1 X141.83386 Y100.16901 Z86.80000 E1.72045 F2400.00000
G1 X147.86943 Y100.27344 Z86.80000 E0.19920 F2400.00000
G1 X164.02897 Y100.55386 Z86.80000 E0.53335 F2400.00000
G1 X163.12514 Y152.68098 Z86.80000 E1.72045 F2400.00000
G1 X140.93003 Y152.29614 Z86.80000 E0.73255 F2400.00000
G1 X140.54401 Y152.66901 Z86.80000 E0.01771 F2400.00000
G1 X140.66200 Y152.67101 Z86.80000 E0.00380 F2400.00000
; Layers: 981
G0 X140.66200 Y152.67101 Z87.00000 F2400.00000
G1 X141.57899 Y99.78500 Z87.00000 E1.74550 F2400.00000
G1 X147.90500 Y99.89400 Z87.00000 E0.20879 F2400.00000
G1 X164.53300 Y100.18300 Z87.00000 E0.54881 F2400.00000
G1 X163.61600 Y153.06900 Z87.00000 E1.74550 F2400.00000
G1 X140.66200 Y152.67101 Z87.00000 E0.75760 F2400.00000
G1 X141.04802 Y152.29814 Z87.00000 E0.01771 F2400.00000
G1 X141.95186 Y100.17098 Z87.00000 E1.72045 F2400.00000
G1 X147.89843 Y100.27344 Z87.00000 E0.19627 F2400.00000
G1 X164.14698 Y100.55585 Z87.00000 E0.53628 F2400.00000
G1 X163.24313 Y152.68298 Z87.00000 E1.72045 F2400.00000
G1 X141.04802 Y152.29814 Z87.00000 E0.73255 F2400.00000
G1 X140.66200 Y152.67101 Z87.00000 E0.01771 F2400.00000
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
G1 X111.66814 Y151.78797 Z87.00000 E0.01771 F2400.00000
G1 X91.89702 Y151.44513 Z87.00000 E0.65254 F2400.00000
G1 X92.80087 Y99.31801 Z87.00000 E1.72045 F2400.00000
G1 X100.04243 Y99.44345 Z87.00000 E0.23901 F2400.00000
G1 X112.57198 Y99.66086 Z87.00000 E0.41354 F2400.00000
G1 X111.66814 Y151.78797 Z87.00000 E1.72045 F2400.00000
G1 X112.04100 Y152.17400 Z87.00000 E0.01771 F2400.00000
G1 X111.92400 Y152.17200 Z87.00000 E0.00377 F2400.00000
; Layers: 984
G0 X111.92400 Y152.17200 Z87.20000 F2400.00000
G1 X91.38900 Y151.81599 Z87.20000 E0.67776 F2400.00000
G1 X92.30600 Y98.93000 Z87.20000 E1.74550 F2400.00000
G1 X99.82000 Y99.06000 Z87.20000 E0.24800 F2400.00000
G1 X112.84100 Y99.28600 Z87.20000 E0.42976 F2400.00000
G1 X111.92400 Y152.17200 Z87.20000 E1.74550 F2400.00000
G1 X111.55114 Y151.78598 Z87.20000 E0.01771 F2400.00000
G1 X91.77502 Y151.44313 Z87.20000 E0.65271 F2400.00000
G1 X92.67886 Y99.31601 Z87.20000 E1.72045 F2400.00000
G1 X99.81342 Y99.43944 Z87.20000 E0.23548 F2400.00000
G1 X112.45498 Y99.65886 Z87.20000 E0.41723 F2400.00000
G1 X111.55114 Y151.78598 Z87.20000 E1.72045 F2400.00000
G1 X111.92400 Y152.17200 Z87.20000 E0.01771 F2400.00000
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
G1 X141.16602 Y152.30014 Z87.20000 E0.01771 F2400.00000
G1 X142.06987 Y100.17302 Z87.20000 E1.72045 F2400.00000
G1 X147.92743 Y100.27444 Z87.20000 E0.19333 F2400.00000
G1 X164.26498 Y100.55786 Z87.20000 E0.53922 F2400.00000
G1 X163.36113 Y152.68498 Z87.20000 E1.72045 F2400.00000
G1 X141.16602 Y152.30014 Z87.20000 E0.73255 F2400.00000
G1 X140.78000 Y152.67300 Z87.20000 E0.01771 F2400.00000
G1 X140.89799 Y152.67500 Z87.20000 E0.00380 F2400.00000
; Layers: 987
G0 X140.89799 Y152.67500 Z87.40000 F2400.00000
G1 X141.81500 Y99.78900 Z87.40000 E1.74550 F2400.00000
G1 X147.96300 Y99.89500 Z87.40000 E0.20291 F2400.00000
G1 X164.76900 Y100.18700 Z87.40000 E0.55468 F2400.00000
G1 X163.85201 Y153.07300 Z87.40000 E1.74550 F2400.00000
G1 X140.89799 Y152.67500 Z87.40000 E0.75760 F2400.00000
G1 X141.28402 Y152.30214 Z87.40000 E0.01771 F2400.00000
G1 X142.18787 Y100.17499 Z87.40000 E1.72045 F2400.00000
G1 X147.95643 Y100.27444 Z87.40000 E0.19039 F2400.00000
G1 X164.38298 Y100.55985 Z87.40000 E0.54216 F2400.00000
G1 X163.47914 Y152.68698 Z87.40000 E1.72045 F2400.00000
G1 X141.28402 Y152.30214 Z87.40000 E0.73255 F2400.00000
G1 X140.89799 Y152.67500 Z87.40000 E0.01771 F2400.00000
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
G1 X111.43414 Y151.78398 Z87.40000 E0.01771 F2400.00000
G1 X91.65302 Y151.44113 Z87.40000 E0.65287 F2400.00000
G1 X92.55686 Y99.31400 Z87.40000 E1.72045 F2400.00000
G1 X99.58543 Y99.43544 Z87.40000 E0.23198 F2400.00000
G1 X112.33798 Y99.65685 Z87.40000 E0.42090 F2400.00000
G1 X111.43414 Y151.78398 Z87.40000 E1.72045 F2400.00000
G1 X111.80700 Y152.17000 Z87.40000 E0.01771 F2400.00000
G1 X111.69000 Y152.16800 Z87.40000 E0.00377 F2400.00000
; Layers: 990
G0 X111.69000 Y152.16800 Z87.60000 F2400.00000
G1 X91.14500 Y151.81200 Z87.60000 E0.67809 F2400.00000
G1 X92.06200 Y98.92600 Z87.60000 E1.74550 F2400.00000
G1 X99.36300 Y99.05200 Z87.60000 E0.24097 F2400.00000
G1 X112.60700 Y99.28200 Z87.60000 E0.43712 F2400.00000
G1 X111.69000 Y152.16800 Z87.60000 E1.74550 F2400.00000
G1 X111.31714 Y151.78198 Z87.60000 E0.01771 F2400.00000
G1 X91.53102 Y151.43913 Z87.60000 E0.65304 F2400.00000
G1 X92.43486 Y99.31199 Z87.60000 E1.72045 F2400.00000
G1 X99.35643 Y99.43145 Z87.60000 E0.22845 F2400.00000
G1 X112.22098 Y99.65485 Z87.60000 E0.42459 F2400.00000
G1 X111.31714 Y151.78198 Z87.60000 E1.72045 F2400.00000
G1 X111.69000 Y152.16800 Z87.60000 E0.01771 F2400.00000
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
G1 X141.40203 Y152.30414 Z87.60000 E0.01771 F2400.00000
G1 X142.30586 Y100.17702 Z87.60000 E1.72045 F2400.00000
G1 X147.98543 Y100.27545 Z87.60000 E0.18745 F2400.00000
G1 X164.50197 Y100.56187 Z87.60000 E0.54513 F2400.00000
G1 X163.59714 Y152.68898 Z87.60000 E1.72045 F2400.00000
G1 X141.40203 Y152.30414 Z87.60000 E0.73255 F2400.00000
G1 X141.01601 Y152.67700 Z87.60000 E0.01771 F2400.00000
G1 X141.13300 Y152.67900 Z87.60000 E0.00377 F2400.00000
; Layers: 993
G0 X141.13300 Y152.67900 Z87.80000 F2400.00000
G1 X142.05099 Y99.79300 Z87.80000 E1.74550 F2400.00000
G1 X148.02100 Y99.89600 Z87.80000 E0.19704 F2400.00000
G1 X165.00600 Y100.19100 Z87.80000 E0.56059 F2400.00000
G1 X164.08800 Y153.07700 Z87.80000 E1.74550 F2400.00000
G1 X141.13300 Y152.67900 Z87.80000 E0.75763 F2400.00000
G1 X141.51902 Y152.30614 Z87.80000 E0.01771 F2400.00000
G1 X142.42385 Y100.17899 Z87.80000 E1.72046 F2400.00000
G1 X148.01443 Y100.27545 Z87.80000 E0.18452 F2400.00000
G1 X164.61997 Y100.56385 Z87.80000 E0.54807 F2400.00000
G1 X163.71514 Y152.69097 Z87.80000 E1.72045 F2400.00000
G1 X141.51902 Y152.30614 Z87.80000 E0.73258 F2400.00000
G1 X141.13300 Y152.67900 Z87.80000 E0.01771 F2400.00000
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
G1 X111.20013 Y151.77998 Z87.80000 E0.01771 F2400.00000
G1 X91.40902 Y151.43713 Z87.80000 E0.65320 F2400.00000
G1 X92.31287 Y99.30999 Z87.80000 E1.72045 F2400.00000
G1 X99.12744 Y99.42744 Z87.80000 E0.22491 F2400.00000
G1 X112.10398 Y99.65285 Z87.80000 E0.42829 F2400.00000
G1 X111.20013 Y151.77998 Z87.80000 E1.72045 F2400.00000
G1 X111.57300 Y152.16600 Z87.80000 E0.01771 F2400.00000
G1 X111.45600 Y152.16400 Z87.80000 E0.00377 F2400.00000
; Layers: 996
G0 X111.45600 Y152.16400 Z88.00000 F2400.00000
G1 X90.90100 Y151.80701 Z88.00000 E0.67842 F2400.00000
G1 X91.81800 Y98.92100 Z88.00000 E1.74550 F2400.00000
G1 X98.90600 Y99.04400 Z88.00000 E0.23394 F2400.00000
G1 X112.37300 Y99.27800 Z88.00000 E0.44448 F2400.00000
G1 X111.45600 Y152.16400 Z88.00000 E1.74550 F2400.00000
G1 X111.08314 Y151.77797 Z88.00000 E0.01771 F2400.00000
G1 X91.28702 Y151.43415 Z88.00000 E0.65337 F2400.00000
G1 X92.19086 Y99.30703 Z88.00000 E1.72045 F2400.00000
G1 X98.89941 Y99.42344 Z88.00000 E0.22142 F2400.00000
G1 X111.98698 Y99.65085 Z88.00000 E0.43195 F2400.00000
G1 X111.08314 Y151.77797 Z88.00000 E1.72045 F2400.00000
G1 X111.45600 Y152.16400 Z88.00000 E0.01771 F2400.00000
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
G1 X141.63704 Y152.30814 Z88.00000 E0.01771 F2400.00000
G1 X142.54186 Y100.18102 Z88.00000 E1.72045 F2400.00000
G1 X148.04242 Y100.27645 Z88.00000 E0.18155 F2400.00000
G1 X164.73796 Y100.56587 Z88.00000 E0.55104 F2400.00000
G1 X163.83314 Y152.69297 Z88.00000 E1.72045 F2400.00000
G1 X141.63704 Y152.30814 Z88.00000 E0.73258 F2400.00000
G1 X141.25101 Y152.68100 Z88.00000 E0.01771 F2400.00000
G1 X141.36900 Y152.68300 Z88.00000 E0.00380 F2400.00000
; Layers: 999
G0 X141.36900 Y152.68300 Z88.20000 F2400.00000
G1 X142.28600 Y99.79700 Z88.20000 E1.74550 F2400.00000
G1 X148.07800 Y99.89700 Z88.20000 E0.19116 F2400.00000
G1 X165.24200 Y100.19500 Z88.20000 E0.56650 F2400.00000
G1 X164.32401 Y153.08099 Z88.20000 E1.74550 F2400.00000
G1 X141.36900 Y152.68300 Z88.20000 E0.75763 F2400.00000
G1 X141.75503 Y152.31013 Z88.20000 E0.01771 F2400.00000
G1 X142.65886 Y100.18299 Z88.20000 E1.72045 F2400.00000
G1 X148.07143 Y100.27645 Z88.20000 E0.17864 F2400.00000
G1 X164.85598 Y100.56785 Z88.20000 E0.55397 F2400.00000
G1 X163.95115 Y152.69497 Z88.20000 E1.72045 F2400.00000
G1 X141.75503 Y152.31013 Z88.20000 E0.73258 F2400.00000
G1 X141.36900 Y152.68300 Z88.20000 E0.01771 F2400.00000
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
G1 X110.96613 Y151.77597 Z88.20000 E0.01771 F2400.00000
G1 X91.16403 Y151.43214 Z88.20000 E0.65357 F2400.00000
G1 X92.06886 Y99.30502 Z88.20000 E1.72045 F2400.00000
G1 X98.67042 Y99.41944 Z88.20000 E0.21788 F2400.00000
G1 X111.86997 Y99.64885 Z88.20000 E0.43565 F2400.00000
G1 X110.96613 Y151.77597 Z88.20000 E1.72045 F2400.00000
G1 X111.33900 Y152.16200 Z88.20000 E0.01771 F2400.00000
G1 X111.22200 Y152.16000 Z88.20000 E0.00377 F2400.00000
; Layers: 1002
G0 X111.22200 Y152.16000 Z88.40000 F2400.00000
G1 X90.65600 Y151.80299 Z88.40000 E0.67878 F2400.00000
G1 X91.57400 Y98.91700 Z88.40000 E1.74550 F2400.00000
G1 X98.44800 Y99.03600 Z88.40000 E0.22688 F2400.00000
G1 X112.13900 Y99.27400 Z88.40000 E0.45187 F2400.00000
G1 X111.22200 Y152.16000 Z88.40000 E1.74550 F2400.00000
G1 X110.84914 Y151.77397 Z88.40000 E0.01771 F2400.00000
G1 X91.04203 Y151.43014 Z88.40000 E0.65373 F2400.00000
G1 X91.94685 Y99.30301 Z88.40000 E1.72045 F2400.00000
G1 X98.44142 Y99.41545 Z88.40000 E0.21435 F2400.00000
G1 X111.75298 Y99.64685 Z88.40000 E0.43935 F2400.00000
G1 X110.84914 Y151.77397 Z88.40000 E1.72045 F2400.00000
G1 X111.22200 Y152.16000 Z88.40000 E0.01771 F2400.00000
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
G1 X141.87302 Y152.31213 Z88.40000 E0.01771 F2400.00000
G1 X142.77687 Y100.18503 Z88.40000 E1.72045 F2400.00000
G1 X148.10041 Y100.27745 Z88.40000 E0.17570 F2400.00000
G1 X164.97398 Y100.56987 Z88.40000 E0.55691 F2400.00000
G1 X164.07013 Y152.69697 Z88.40000 E1.72045 F2400.00000
G1 X141.87302 Y152.31213 Z88.40000 E0.73261 F2400.00000
G1 X141.48700 Y152.68500 Z88.40000 E0.01771 F2400.00000
G1 X141.60500 Y152.68700 Z88.40000 E0.00380 F2400.00000
; Layers: 1005
G0 X141.60500 Y152.68700 Z88.60000 F2400.00000
G1 X142.52200 Y99.80100 Z88.60000 E1.74550 F2400.00000
G1 X148.13600 Y99.89800 Z88.60000 E0.18529 F2400.00000
G1 X165.47800 Y100.19900 Z88.60000 E0.57237 F2400.00000
G1 X164.56100 Y153.08501 Z88.60000 E1.74550 F2400.00000
G1 X141.60500 Y152.68700 Z88.60000 E0.75766 F2400.00000
G1 X141.99102 Y152.31413 Z88.60000 E0.01771 F2400.00000
G1 X142.89487 Y100.18700 Z88.60000 E1.72045 F2400.00000
G1 X148.12943 Y100.27745 Z88.60000 E0.17277 F2400.00000
G1 X165.09197 Y100.57185 Z88.60000 E0.55985 F2400.00000
G1 X164.18814 Y152.69898 Z88.60000 E1.72045 F2400.00000
G1 X141.99102 Y152.31413 Z88.60000 E0.73262 F2400.00000
G1 X141.60500 Y152.68700 Z88.60000 E0.01771 F2400.00000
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
G1 X110.73214 Y151.77198 Z88.60000 E0.01771 F2400.00000
G1 X90.92003 Y151.42814 Z88.60000 E0.65390 F2400.00000
G1 X91.82486 Y99.30106 Z88.60000 E1.72045 F2400.00000
G1 X98.21341 Y99.41244 Z88.60000 E0.21085 F2400.00000
G1 X111.63598 Y99.64488 Z88.60000 E0.44301 F2400.00000
G1 X110.73214 Y151.77198 Z88.60000 E1.72045 F2400.00000
G1 X111.10500 Y152.15800 Z88.60000 E0.01771 F2400.00000
G1 X110.98800 Y152.15601 Z88.60000 E0.00377 F2400.00000
; Layers: 1008
G0 X110.98800 Y152.15601 Z88.80000 F2400.00000
G1 X90.41200 Y151.79900 Z88.80000 E0.67911 F2400.00000
G1 X91.32900 Y98.91300 Z88.80000 E1.74550 F2400.00000
G1 X97.99100 Y99.02900 Z88.80000 E0.21988 F2400.00000
G1 X111.90500 Y99.27000 Z88.80000 E0.45923 F2400.00000
G1 X110.98800 Y152.15601 Z88.80000 E1.74550 F2400.00000
G1 X110.61514 Y151.76998 Z88.80000 E0.01771 F2400.00000
G1 X90.79802 Y151.42614 Z88.80000 E0.65406 F2400.00000
G1 X91.70187 Y99.29905 Z88.80000 E1.72045 F2400.00000
G1 X97.98441 Y99.40844 Z88.80000 E0.20736 F2400.00000
G1 X111.51898 Y99.64287 Z88.80000 E0.44671 F2400.00000
G1 X110.61514 Y151.76998 Z88.80000 E1.72045 F2400.00000
G1 X110.98800 Y152.15601 Z88.80000 E0.01771 F2400.00000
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
G1 X142.64000 Y99.80300 Z88.71755 E1.02589 F2400.00000
G1 X148.16499 Y99.89900 Z88.71938 E0.10885 F2400.00000
G1 X165.59599 Y100.20100 Z88.72517 E0.36004 F2400.00000
G1 X164.67900 Y153.08701 Z88.74271 E1.24550 F2400.00000
G1 X141.72301 Y152.68900 Z88.75033 E0.56948 F2400.00000
G1 X142.10903 Y152.31613 Z88.75051 E0.01333 F2400.00000
G1 X143.01286 Y100.18904 Z88.76780 E1.44344 F2400.00000
G1 X148.15841 Y100.27844 Z88.76951 E0.14393 F2400.00000
G1 X165.20997 Y100.57387 Z88.77517 E0.49290 F2400.00000
G1 X164.30614 Y152.70098 Z88.79246 E1.65557 F2400.00000
G1 X142.10903 Y152.31613 Z88.79983 E0.73196 F2400.00000
G1 X141.72301 Y152.68900 Z88.80000 E0.01771 F2400.00000
G1 X141.84100 Y152.69099 Z88.80000 E0.00380 F2400.00000
; Layers: 1011
G0 X141.84100 Y152.69099 Z88.80000 F2400.00000
G1 X142.75800 Y99.80500 Z88.83509 E1.02589 F2400.00000
G1 X148.19400 Y99.89900 Z88.83870 E0.10707 F2400.00000
G1 X165.71400 Y100.20300 Z88.85033 E0.36188 F2400.00000
G1 X164.79700 Y153.08900 Z88.88542 E1.24550 F2400.00000
G1 X141.84100 Y152.69099 Z88.90065 E0.56948 F2400.00000
G1 X142.22703 Y152.31813 Z88.90101 E0.01333 F2400.00000
G1 X143.13086 Y100.19100 Z88.93560 E1.44345 F2400.00000
G1 X148.18743 Y100.27845 Z88.93895 E0.14142 F2400.00000
G1 X165.32798 Y100.57586 Z88.95033 E0.49547 F2400.00000
G1 X164.42413 Y152.70298 Z88.98491 E1.65557 F2400.00000
G1 X142.22703 Y152.31813 Z88.99964 E0.73196 F2400.00000
G1 X141.84100 Y152.69099 Z89.00000 E0.01771 F2400.00000
G1 X141.95900 Y152.69299 Z89.00000 E0.00380 F2400.00000
; Layers: 1012
G0 X141.95900 Y152.69299 Z89.00000 F2400.00000
G1 X142.87601 Y99.80700 Z89.03509 E1.74550 F2400.00000
G1 X148.22301 Y99.90000 Z89.03864 E0.17648 F2400.00000
G1 X165.83200 Y100.20500 Z89.05032 E0.58118 F2400.00000
G1 X164.91499 Y153.09100 Z89.08542 E1.74550 F2400.00000
G1 X141.95900 Y152.69299 Z89.10065 E0.75766 F2400.00000
G1 X142.34502 Y152.32013 Z89.10100 E0.01771 F2400.00000
G1 X143.24887 Y100.19304 Z89.13559 E1.72045 F2400.00000
G1 X148.21642 Y100.27944 Z89.13889 E0.16395 F2400.00000
G1 X165.44598 Y100.57787 Z89.15032 E0.56866 F2400.00000
G1 X164.54213 Y152.70498 Z89.18491 E1.72045 F2400.00000
G1 X142.34502 Y152.32013 Z89.19964 E0.73261 F2400.00000
G1 X141.95900 Y152.69299 Z89.20000 E0.01771 F2400.00000
G1 X142.07600 Y152.69501 Z89.20000 E0.00377 F2400.00000
; Layers: 1013
G0 X142.07600 Y152.69501 Z89.20000 F2400.00000
G1 X142.99400 Y99.80900 Z89.23509 E1.74550 F2400.00000
G1 X148.25200 Y99.90000 Z89.23858 E0.17354 F2400.00000
G1 X165.95000 Y100.20700 Z89.25033 E0.58412 F2400.00000
G1 X165.03300 Y153.09300 Z89.28542 E1.74550 F2400.00000
G1 X142.07600 Y152.69501 Z89.30065 E0.75770 F2400.00000
G1 X142.46203 Y152.32214 Z89.30101 E0.01771 F2400.00000
G1 X143.36686 Y100.19501 Z89.33560 E1.72045 F2400.00000
G1 X148.24542 Y100.27944 Z89.33883 E0.16102 F2400.00000
G1 X165.56397 Y100.57986 Z89.35033 E0.57160 F2400.00000
G1 X164.66014 Y152.70698 Z89.38492 E1.72045 F2400.00000
G1 X142.46203 Y152.32214 Z89.39965 E0.73265 F2400.00000
G1 X142.07600 Y152.69501 Z89.40000 E0.01771 F2400.00000
G1 X142.19400 Y152.69701 Z89.40000 E0.00380 F2400.00000
; Layers: 1014
G0 X142.19400 Y152.69701 Z89.40000 F2400.00000
G1 X143.11200 Y99.81100 Z89.43509 E1.74550 F2400.00000
G1 X148.28101 Y99.90100 Z89.43852 E0.17060 F2400.00000
G1 X166.06799 Y100.20900 Z89.45032 E0.58706 F2400.00000
G1 X165.15100 Y153.09500 Z89.48542 E1.74550 F2400.00000
G1 X142.19400 Y152.69701 Z89.50065 E0.75770 F2400.00000
G1 X142.58003 Y152.32414 Z89.50101 E0.01771 F2400.00000
G1 X143.48486 Y100.19705 Z89.53559 E1.72045 F2400.00000
G1 X148.27442 Y100.28044 Z89.53877 E0.15808 F2400.00000
G1 X165.68197 Y100.58187 Z89.55032 E0.57454 F2400.00000
G1 X164.77814 Y152.70898 Z89.58491 E1.72045 F2400.00000
G1 X142.58003 Y152.32414 Z89.59964 E0.73265 F2400.00000
G1 X142.19400 Y152.69701 Z89.60000 E0.01771 F2400.00000
G1 X142.31200 Y152.69901 Z89.60000 E0.00380 F2400.00000
; Layers: 1015
G0 X142.31200 Y152.69901 Z89.60000 F2400.00000
G1 X143.23000 Y99.81300 Z89.63510 E1.74550 F2400.00000
G1 X148.31000 Y99.90100 Z89.63847 E0.16767 F2400.00000
G1 X166.18600 Y100.21100 Z89.65033 E0.59000 F2400.00000
G1 X165.26900 Y153.09700 Z89.68542 E1.74550 F2400.00000
G1 X142.31200 Y152.69901 Z89.70065 E0.75770 F2400.00000
G1 X142.69803 Y152.32614 Z89.70101 E0.01771 F2400.00000
G1 X143.60285 Y100.19902 Z89.73560 E1.72045 F2400.00000
G1 X148.30342 Y100.28044 Z89.73872 E0.15514 F2400.00000
G1 X165.79998 Y100.58386 Z89.75033 E0.57747 F2400.00000
G1 X164.89613 Y152.71098 Z89.78492 E1.72045 F2400.00000
G1 X142.69803 Y152.32614 Z89.79965 E0.73265 F2400.00000
G1 X142.31200 Y152.69901 Z89.80000 E0.01771 F2400.00000
G1 X142.42999 Y152.70100 Z89.80000 E0.00380 F2400.00000
; Layers: 1016
G0 X142.42999 Y152.70100 Z89.80000 F2400.00000
G1 X143.34700 Y99.81500 Z89.83509 E1.74550 F2400.00000
G1 X148.33800 Y99.90200 Z89.83840 E0.16473 F2400.00000
G1 X166.30499 Y100.21300 Z89.85033 E0.59300 F2400.00000
G1 X165.38699 Y153.09900 Z89.88542 E1.74550 F2400.00000
G1 X142.42999 Y152.70100 Z89.90065 E0.75770 F2400.00000
G1 X142.81601 Y152.32814 Z89.90101 E0.01771 F2400.00000
G1 X143.71986 Y100.20106 Z89.93560 E1.72045 F2400.00000
G1 X148.33141 Y100.28144 Z89.93866 E0.15220 F2400.00000
G1 X165.91896 Y100.58587 Z89.95033 E0.58048 F2400.00000
G1 X165.01414 Y152.71298 Z89.98491 E1.72045 F2400.00000
G1 X142.81601 Y152.32814 Z89.99964 E0.73265 F2400.00000
G1 X142.42999 Y152.70100 Z90.00000 E0.01771 F2400.00000
G1 X142.54800 Y152.70300 Z90.00000 E0.00380 F2400.00000
; Layers: 1017
G0 X142.54800 Y152.70300 Z90.00000 F2400.00000
G1 X143.46500 Y99.81700 Z90.03509 E1.74550 F2400.00000
G1 X148.36700 Y99.90200 Z90.03834 E0.16179 F2400.00000
G1 X166.42300 Y100.21500 Z90.05032 E0.59594 F2400.00000
G1 X165.50500 Y153.10100 Z90.08542 E1.74550 F2400.00000
G1 X142.54800 Y152.70300 Z90.10065 E0.75770 F2400.00000
G1 X142.93403 Y152.33014 Z90.10100 E0.01771 F2400.00000
G1 X143.83786 Y100.20302 Z90.13559 E1.72045 F2400.00000
G1 X148.36043 Y100.28144 Z90.13859 E0.14927 F2400.00000
G1 X166.03697 Y100.58786 Z90.15032 E0.58341 F2400.00000
G1 X165.13215 Y152.71498 Z90.18491 E1.72045 F2400.00000
G1 X142.93403 Y152.33014 Z90.19964 E0.73265 F2400.00000
G1 X142.54800 Y152.70300 Z90.20000 E0.01771 F2400.00000
G1 X142.66600 Y152.70500 Z90.20000 E0.00380 F2400.00000
; Layers: 1018
G0 X142.66600 Y152.70500 Z90.20000 F2400.00000
G1 X143.58299 Y99.81900 Z90.23509 E1.74550 F2400.00000
G1 X148.39600 Y99.90300 Z90.23829 E0.15885 F2400.00000
G1 X166.54100 Y100.21800 Z90.25033 E0.59888 F2400.00000
G1 X165.62300 Y153.10400 Z90.28542 E1.74550 F2400.00000
G1 X142.66600 Y152.70500 Z90.30065 E0.75770 F2400.00000
G1 X143.05202 Y152.33215 Z90.30101 E0.01771 F2400.00000
G1 X143.95586 Y100.20507 Z90.33560 E1.72045 F2400.00000
G1 X148.38939 Y100.28244 Z90.33854 E0.14633 F2400.00000
G1 X166.15497 Y100.59086 Z90.35033 E0.58635 F2400.00000
G1 X165.25014 Y152.71797 Z90.38492 E1.72045 F2400.00000
G1 X143.05202 Y152.33215 Z90.39965 E0.73265 F2400.00000
G1 X142.66600 Y152.70500 Z90.40000 E0.01771 F2400.00000
G1 X142.78400 Y152.70700 Z90.40000 E0.00380 F2400.00000
; Layers: 1019
G0 X142.78400 Y152.70700 Z90.40000 F2400.00000
G1 X143.70100 Y99.82100 Z90.43509 E1.74550 F2400.00000
G1 X148.42500 Y99.90300 Z90.43823 E0.15592 F2400.00000
G1 X166.65900 Y100.22000 Z90.45032 E0.60181 F2400.00000
G1 X165.74100 Y153.10600 Z90.48542 E1.74550 F2400.00000
G1 X142.78400 Y152.70700 Z90.50065 E0.75770 F2400.00000
G1 X143.17002 Y152.33415 Z90.50101 E0.01771 F2400.00000
G1 X144.07387 Y100.20703 Z90.53559 E1.72045 F2400.00000
G1 X148.41841 Y100.28244 Z90.53848 E0.14339 F2400.00000
G1 X166.27297 Y100.59285 Z90.55032 E0.58929 F2400.00000
G1 X165.36814 Y152.71997 Z90.58491 E1.72045 F2400.00000
G1 X143.17002 Y152.33415 Z90.59964 E0.73265 F2400.00000
G1 X142.78400 Y152.70700 Z90.60000 E0.01771 F2400.00000
G1 X142.90199 Y152.70900 Z90.60000 E0.00380 F2400.00000
; Layers: 1020
G0 X142.90199 Y152.70900 Z90.60000 F2400.00000
G1 X143.81900 Y99.82300 Z90.63510 E1.74550 F2400.00000
G1 X148.45399 Y99.90400 Z90.63817 E0.15298 F2400.00000
G1 X166.77699 Y100.22200 Z90.65033 E0.60475 F2400.00000
G1 X165.86000 Y153.10800 Z90.68542 E1.74550 F2400.00000
G1 X142.90199 Y152.70900 Z90.70065 E0.75773 F2400.00000
G1 X143.28801 Y152.33615 Z90.70101 E0.01771 F2400.00000
G1 X144.19186 Y100.20907 Z90.73560 E1.72045 F2400.00000
G1 X148.44739 Y100.28344 Z90.73842 E0.14045 F2400.00000
G1 X166.39097 Y100.59486 Z90.75033 E0.59223 F2400.00000
G1 X165.48714 Y152.72196 Z90.78492 E1.72045 F2400.00000
G1 X143.28801 Y152.33615 Z90.79965 E0.73268 F2400.00000
G1 X142.90199 Y152.70900 Z90.80000 E0.01771 F2400.00000
G1 X143.02000 Y152.71100 Z90.80000 E0.00380 F2400.00000
; Layers: 1021
G0 X143.02000 Y152.71100 Z90.80000 F2400.00000
G1 X143.93700 Y99.82500 Z90.83509 E1.74550 F2400.00000
G1 X148.48300 Y99.90400 Z90.83811 E0.15004 F2400.00000
G1 X166.89500 Y100.22400 Z90.85033 E0.60769 F2400.00000
G1 X165.97800 Y153.11000 Z90.88542 E1.74550 F2400.00000
G1 X143.02000 Y152.71100 Z90.90065 E0.75773 F2400.00000
G1 X143.40603 Y152.33815 Z90.90101 E0.01771 F2400.00000
G1 X144.30986 Y100.21103 Z90.93560 E1.72045 F2400.00000
G1 X148.47641 Y100.28344 Z90.93836 E0.13752 F2400.00000
G1 X166.50898 Y100.59685 Z90.95033 E0.59516 F2400.00000
G1 X165.60513 Y152.72396 Z90.98491 E1.72045 F2400.00000
G1 X143.40603 Y152.33815 Z90.99964 E0.73268 F2400.00000
G1 X143.02000 Y152.71100 Z91.00000 E0.01771 F2400.00000
G1 X143.13699 Y152.71300 Z91.00000 E0.00377 F2400.00000
; Layers: 1022
G0 X143.13699 Y152.71300 Z91.00000 F2400.00000
G1 X144.05499 Y99.82800 Z91.03509 E1.74547 F2400.00000
G1 X148.51199 Y99.90500 Z91.03805 E0.14710 F2400.00000
G1 X167.01300 Y100.22600 Z91.05032 E0.61063 F2400.00000
G1 X166.09599 Y153.11200 Z91.08541 E1.74550 F2400.00000
G1 X143.13699 Y152.71300 Z91.10065 E0.75776 F2400.00000
G1 X143.52302 Y152.34015 Z91.10100 E0.01771 F2400.00000
G1 X144.42785 Y100.21400 Z91.13559 E1.72042 F2400.00000
G1 X148.50542 Y100.28444 Z91.13830 E0.13458 F2400.00000
G1 X166.62698 Y100.59886 Z91.15032 E0.59810 F2400.00000
G1 X165.72313 Y152.72596 Z91.18491 E1.72045 F2400.00000
G1 X143.52302 Y152.34015 Z91.19964 E0.73271 F2400.00000
G1 X143.13699 Y152.71300 Z91.20000 E0.01771 F2400.00000
G1 X143.25500 Y152.71600 Z91.20000 E0.00380 F2400.00000
; Layers: 1023
G0 X143.25500 Y152.71600 Z91.20000 F2400.00000
G1 X144.17300 Y99.83000 Z91.23509 E1.74550 F2400.00000
G1 X148.54100 Y99.90500 Z91.23799 E0.14417 F2400.00000
G1 X167.13100 Y100.22800 Z91.25033 E0.61356 F2400.00000
G1 X166.21400 Y153.11400 Z91.28542 E1.74550 F2400.00000
G1 X143.25500 Y152.71600 Z91.30065 E0.75776 F2400.00000
G1 X143.64103 Y152.34314 Z91.30101 E0.01771 F2400.00000
G1 X144.54586 Y100.21596 Z91.33560 E1.72046 F2400.00000
G1 X148.53445 Y100.28444 Z91.33824 E0.13164 F2400.00000
G1 X166.74497 Y100.60085 Z91.35033 E0.60104 F2400.00000
G1 X165.84114 Y152.72798 Z91.38491 E1.72045 F2400.00000
G1 X143.64103 Y152.34314 Z91.39965 E0.73271 F2400.00000
G1 X143.25500 Y152.71600 Z91.40000 E0.01771 F2400.00000
G1 X143.37300 Y152.71800 Z91.40000 E0.00380 F2400.00000
; Layers: 1024
G0 X143.37300 Y152.71800 Z91.40000 F2400.00000
G1 X144.28999 Y99.83200 Z91.43509 E1.74550 F2400.00000
G1 X148.57001 Y99.90600 Z91.43793 E0.14126 F2400.00000
G1 X167.24899 Y100.23000 Z91.45032 E0.61650 F2400.00000
G1 X166.33200 Y153.11600 Z91.48542 E1.74550 F2400.00000
G1 X143.37300 Y152.71800 Z91.50065 E0.75776 F2400.00000
G1 X143.75902 Y152.34514 Z91.50101 E0.01771 F2400.00000
G1 X144.66286 Y100.21800 Z91.53559 E1.72045 F2400.00000
G1 X148.56344 Y100.28544 Z91.53818 E0.12874 F2400.00000
G1 X166.86297 Y100.60286 Z91.55032 E0.60398 F2400.00000
G1 X165.95914 Y152.72998 Z91.58491 E1.72045 F2400.00000
G1 X143.75902 Y152.34514 Z91.59964 E0.73271 F2400.00000
G1 X143.37300 Y152.71800 Z91.60000 E0.01771 F2400.00000
G1 X143.49100 Y152.72000 Z91.60000 E0.00380 F2400.00000
; Layers: 1025
G0 X143.49100 Y152.72000 Z91.60000 F2400.00000
G1 X144.40800 Y99.83400 Z91.63509 E1.74550 F2400.00000
G1 X148.59900 Y99.90600 Z91.63788 E0.13832 F2400.00000
G1 X167.36700 Y100.23200 Z91.65033 E0.61944 F2400.00000
G1 X166.45000 Y153.11800 Z91.68542 E1.74550 F2400.00000
G1 X143.49100 Y152.72000 Z91.70065 E0.75776 F2400.00000
G1 X143.87702 Y152.34714 Z91.70101 E0.01771 F2400.00000
G1 X144.78087 Y100.21996 Z91.73560 E1.72046 F2400.00000
G1 X148.59244 Y100.28544 Z91.73813 E0.12580 F2400.00000
G1 X166.98098 Y100.60485 Z91.75033 E0.60691 F2400.00000
G1 X166.07713 Y152.73198 Z91.78492 E1.72045 F2400.00000
G1 X143.87702 Y152.34714 Z91.79965 E0.73271 F2400.00000
G1 X143.49100 Y152.72000 Z91.80000 E0.01771 F2400.00000
G1 X143.60899 Y152.72200 Z91.80000 E0.00380 F2400.00000
; Layers: 1026
G0 X143.60899 Y152.72200 Z91.80000 F2400.00000
G1 X144.52600 Y99.83600 Z91.83509 E1.74550 F2400.00000
G1 X148.62700 Y99.90700 Z91.83781 E0.13535 F2400.00000
G1 X167.48500 Y100.23400 Z91.85033 E0.62241 F2400.00000
G1 X166.56799 Y153.12000 Z91.88542 E1.74550 F2400.00000
G1 X143.60899 Y152.72200 Z91.90065 E0.75776 F2400.00000
G1 X143.99502 Y152.34913 Z91.90101 E0.01771 F2400.00000
G1 X144.89886 Y100.22201 Z91.93560 E1.72045 F2400.00000
G1 X148.62042 Y100.28644 Z91.93806 E0.12283 F2400.00000
G1 X167.09898 Y100.60686 Z91.95033 E0.60988 F2400.00000
G1 X166.19513 Y152.73397 Z91.98491 E1.72045 F2400.00000
G1 X143.99502 Y152.34913 Z91.99964 E0.73271 F2400.00000
G1 X143.60899 Y152.72200 Z92.00000 E0.01771 F2400.00000
G1 X143.72701 Y152.72400 Z92.00000 E0.00380 F2400.00000
; Layers: 1027
G0 X143.72701 Y152.72400 Z92.00000 F2400.00000
G1 X144.64400 Y99.83800 Z92.03509 E1.74550 F2400.00000
G1 X148.65601 Y99.90700 Z92.03775 E0.13242 F2400.00000
G1 X167.60300 Y100.23600 Z92.05032 E0.62535 F2400.00000
G1 X166.68600 Y153.12199 Z92.08541 E1.74550 F2400.00000
G1 X143.72701 Y152.72400 Z92.10065 E0.75776 F2400.00000
G1 X144.11303 Y152.35113 Z92.10100 E0.01771 F2400.00000
G1 X145.01686 Y100.22397 Z92.13559 E1.72046 F2400.00000
G1 X148.64945 Y100.28644 Z92.13800 E0.11989 F2400.00000
G1 X167.21697 Y100.60885 Z92.15032 E0.61282 F2400.00000
G1 X166.31314 Y152.73597 Z92.18491 E1.72045 F2400.00000
G1 X144.11303 Y152.35113 Z92.19964 E0.73271 F2400.00000
G1 X143.72701 Y152.72400 Z92.20000 E0.01771 F2400.00000
G1 X143.84500 Y152.72600 Z92.20000 E0.00380 F2400.00000
; Layers: 1028
G0 X143.84500 Y152.72600 Z92.20000 F2400.00000
G1 X144.76199 Y99.84000 Z92.23509 E1.74550 F2400.00000
G1 X148.68500 Y99.90800 Z92.23770 E0.12948 F2400.00000
G1 X167.72200 Y100.23800 Z92.25033 E0.62832 F2400.00000
G1 X166.80400 Y153.12399 Z92.28542 E1.74550 F2400.00000
G1 X143.84500 Y152.72600 Z92.30065 E0.75776 F2400.00000
G1 X144.23102 Y152.35313 Z92.30101 E0.01771 F2400.00000
G1 X145.13486 Y100.22602 Z92.33560 E1.72045 F2400.00000
G1 X148.67842 Y100.28744 Z92.33795 E0.11696 F2400.00000
G1 X167.33597 Y100.61086 Z92.35033 E0.61579 F2400.00000
G1 X166.43114 Y152.73797 Z92.38492 E1.72045 F2400.00000
G1 X144.23102 Y152.35313 Z92.39965 E0.73271 F2400.00000
G1 X143.84500 Y152.72600 Z92.40000 E0.01771 F2400.00000
G1 X143.96300 Y152.72800 Z92.40000 E0.00380 F2400.00000
; Layers: 1029
G0 X143.96300 Y152.72800 Z92.40000 F2400.00000
G1 X144.88000 Y99.84200 Z92.43509 E1.74550 F2400.00000
G1 X148.71400 Y99.90800 Z92.43763 E0.12654 F2400.00000
G1 X167.84000 Y100.24000 Z92.45032 E0.63125 F2400.00000
G1 X166.92200 Y153.12601 Z92.48542 E1.74550 F2400.00000
G1 X143.96300 Y152.72800 Z92.50065 E0.75776 F2400.00000
G1 X144.34902 Y152.35513 Z92.50101 E0.01771 F2400.00000
G1 X145.25287 Y100.22798 Z92.53559 E1.72046 F2400.00000
G1 X148.70745 Y100.28744 Z92.53789 E0.11402 F2400.00000
G1 X167.45397 Y100.61285 Z92.55032 E0.61873 F2400.00000
G1 X166.54914 Y152.73999 Z92.58491 E1.72045 F2400.00000
G1 X144.34902 Y152.35513 Z92.59964 E0.73271 F2400.00000
G1 X143.96300 Y152.72800 Z92.60000 E0.01771 F2400.00000
G1 X144.08000 Y152.73000 Z92.60000 E0.00377 F2400.00000
; Layers: 1030
G0 X144.08000 Y152.73000 Z92.60000 F2400.00000
G1 X144.99800 Y99.84400 Z92.63509 E1.74550 F2400.00000
G1 X148.74300 Y99.90900 Z92.63758 E0.12360 F2400.00000
G1 X167.95799 Y100.24200 Z92.65033 E0.63419 F2400.00000
G1 X167.03999 Y153.12801 Z92.68542 E1.74550 F2400.00000
G1 X144.08000 Y152.73000 Z92.70065 E0.75779 F2400.00000
G1 X144.46603 Y152.35713 Z92.70101 E0.01771 F2400.00000
G1 X145.37086 Y100.23003 Z92.73560 E1.72045 F2400.00000
G1 X148.73642 Y100.28844 Z92.73783 E0.11108 F2400.00000
G1 X167.57196 Y100.61486 Z92.75033 E0.62167 F2400.00000
G1 X166.66714 Y152.74199 Z92.78492 E1.72045 F2400.00000
G1 X144.46603 Y152.35713 Z92.79965 E0.73275 F2400.00000
G1 X144.08000 Y152.73000 Z92.80000 E0.01771 F2400.00000
G1 X144.19800 Y152.73199 Z92.80000 E0.00380 F2400.00000
; Layers: 1031
G0 X144.19800 Y152.73199 Z92.80000 F2400.00000
G1 X145.11600 Y99.84600 Z92.83509 E1.74550 F2400.00000
G1 X148.77200 Y99.90900 Z92.83752 E0.12067 F2400.00000
G1 X168.07600 Y100.24400 Z92.85033 E0.63713 F2400.00000
G1 X167.15800 Y153.13000 Z92.88542 E1.74550 F2400.00000
G1 X144.19800 Y152.73199 Z92.90065 E0.75779 F2400.00000
G1 X144.58403 Y152.35913 Z92.90101 E0.01771 F2400.00000
G1 X145.48885 Y100.23198 Z92.93559 E1.72046 F2400.00000
G1 X148.76544 Y100.28844 Z92.93777 E0.10814 F2400.00000
G1 X167.68997 Y100.61686 Z92.95033 E0.62460 F2400.00000
G1 X166.78515 Y152.74398 Z92.98491 E1.72045 F2400.00000
G1 X144.58403 Y152.35913 Z92.99964 E0.73275 F2400.00000
G1 X144.19800 Y152.73199 Z93.00000 E0.01771 F2400.00000
G1 X144.31599 Y152.73399 Z93.00000 E0.00380 F2400.00000
; Layers: 1032
G0 X144.31599 Y152.73399 Z93.00000 F2400.00000
G1 X145.23300 Y99.84800 Z93.03509 E1.74550 F2400.00000
G1 X148.80099 Y99.91000 Z93.03745 E0.11776 F2400.00000
G1 X168.19400 Y100.24600 Z93.05032 E0.64007 F2400.00000
G1 X167.27699 Y153.13200 Z93.08541 E1.74550 F2400.00000
G1 X144.31599 Y152.73399 Z93.10065 E0.75783 F2400.00000
G1 X144.70202 Y152.36113 Z93.10100 E0.01771 F2400.00000
G1 X145.60587 Y100.23404 Z93.13559 E1.72045 F2400.00000
G1 X148.79441 Y100.28945 Z93.13771 E0.10524 F2400.00000
G1 X167.80798 Y100.61887 Z93.15032 E0.62754 F2400.00000
G1 X166.90413 Y152.74598 Z93.18491 E1.72045 F2400.00000
G1 X144.70202 Y152.36113 Z93.19964 E0.73278 F2400.00000
G1 X144.31599 Y152.73399 Z93.20000 E0.01771 F2400.00000
G1 X144.43401 Y152.73599 Z93.20000 E0.00380 F2400.00000
; Layers: 1033
G0 X144.43401 Y152.73599 Z93.20000 F2400.00000
G1 X145.35100 Y99.85000 Z93.23509 E1.74550 F2400.00000
G1 X148.83000 Y99.91000 Z93.23740 E0.11482 F2400.00000
G1 X168.31200 Y100.24800 Z93.25033 E0.64300 F2400.00000
G1 X167.39500 Y153.13400 Z93.28542 E1.74550 F2400.00000
G1 X144.43401 Y152.73599 Z93.30065 E0.75783 F2400.00000
G1 X144.82003 Y152.36313 Z93.30101 E0.01771 F2400.00000
G1 X145.72386 Y100.23599 Z93.33560 E1.72045 F2400.00000
G1 X148.82344 Y100.28945 Z93.33765 E0.10230 F2400.00000
G1 X167.92597 Y100.62086 Z93.35033 E0.63048 F2400.00000
G1 X167.02214 Y152.74798 Z93.38491 E1.72045 F2400.00000
G1 X144.82003 Y152.36313 Z93.39965 E0.73278 F2400.00000
G1 X144.43401 Y152.73599 Z93.40000 E0.01771 F2400.00000
G1 X144.55200 Y152.73801 Z93.40000 E0.00380 F2400.00000
; Layers: 1034
G0 X144.55200 Y152.73801 Z93.40000 F2400.00000
G1 X145.46899 Y99.85200 Z93.43509 E1.74550 F2400.00000
G1 X148.85899 Y99.91100 Z93.43734 E0.11189 F2400.00000
G1 X168.42999 Y100.25000 Z93.45032 E0.64594 F2400.00000
G1 X167.51300 Y153.13600 Z93.48541 E1.74550 F2400.00000
G1 X144.55200 Y152.73801 Z93.50065 E0.75783 F2400.00000
G1 X144.93802 Y152.36514 Z93.50101 E0.01771 F2400.00000
G1 X145.84186 Y100.23804 Z93.53559 E1.72045 F2400.00000
G1 X148.85241 Y100.29045 Z93.53759 E0.09936 F2400.00000
G1 X168.04397 Y100.62287 Z93.55032 E0.63342 F2400.00000
G1 X167.14014 Y152.74998 Z93.58491 E1.72045 F2400.00000
G1 X144.93802 Y152.36514 Z93.59964 E0.73278 F2400.00000
G1 X144.55200 Y152.73801 Z93.60000 E0.01771 F2400.00000
G1 X144.67000 Y152.74001 Z93.60000 E0.00380 F2400.00000
; Layers: 1035
G0 X144.67000 Y152.74001 Z93.60000 F2400.00000
G1 X145.58701 Y99.85400 Z93.63509 E1.74550 F2400.00000
G1 X148.88800 Y99.91100 Z93.63728 E0.10895 F2400.00000
G1 X168.54800 Y100.25200 Z93.65033 E0.64888 F2400.00000
G1 X167.63100 Y153.13800 Z93.68542 E1.74550 F2400.00000
G1 X144.67000 Y152.74001 Z93.70065 E0.75783 F2400.00000
G1 X145.05602 Y152.36714 Z93.70101 E0.01771 F2400.00000
G1 X145.95987 Y100.23999 Z93.73560 E1.72045 F2400.00000
G1 X148.88143 Y100.29045 Z93.73754 E0.09643 F2400.00000
G1 X168.16198 Y100.62486 Z93.75033 E0.63635 F2400.00000
G1 X167.25813 Y152.75198 Z93.78492 E1.72045 F2400.00000
G1 X145.05602 Y152.36714 Z93.79965 E0.73278 F2400.00000
G1 X144.67000 Y152.74001 Z93.80000 E0.01771 F2400.00000
G1 X144.78799 Y152.74200 Z93.80000 E0.00380 F2400.00000
; Layers: 1036
G0 X144.78799 Y152.74200 Z93.80000 F2400.00000
G1 X145.70500 Y99.85600 Z93.83509 E1.74550 F2400.00000
G1 X148.91701 Y99.91200 Z93.83722 E0.10601 F2400.00000
G1 X168.66600 Y100.25400 Z93.85033 E0.65181 F2400.00000
G1 X167.74899 Y153.14000 Z93.88542 E1.74550 F2400.00000
G1 X144.78799 Y152.74200 Z93.90065 E0.75783 F2400.00000
G1 X145.17402 Y152.36914 Z93.90101 E0.01771 F2400.00000
G1 X146.07786 Y100.24206 Z93.93559 E1.72045 F2400.00000
G1 X148.91041 Y100.29145 Z93.93747 E0.09349 F2400.00000
G1 X168.27998 Y100.62687 Z93.95033 E0.63929 F2400.00000
G1 X167.37613 Y152.75398 Z93.98491 E1.72045 F2400.00000
G1 X145.17402 Y152.36914 Z93.99964 E0.73278 F2400.00000
G1 X144.78799 Y152.74200 Z94.00000 E0.01771 F2400.00000
G1 X144.90601 Y152.74400 Z94.00000 E0.00380 F2400.00000
; Layers: 1037
G0 X144.90601 Y152.74400 Z94.00000 F2400.00000
G1 X145.82300 Y99.85800 Z94.03509 E1.74550 F2400.00000
G1 X148.94501 Y99.91200 Z94.03716 E0.10304 F2400.00000
G1 X168.78400 Y100.25600 Z94.05032 E0.65479 F2400.00000
G1 X167.86700 Y153.14200 Z94.08541 E1.74550 F2400.00000
G1 X144.90601 Y152.74400 Z94.10065 E0.75783 F2400.00000
G1 X145.29203 Y152.37114 Z94.10100 E0.01771 F2400.00000
G1 X146.19586 Y100.24401 Z94.13559 E1.72045 F2400.00000
G1 X148.93844 Y100.29145 Z94.13741 E0.09052 F2400.00000
G1 X168.39797 Y100.62886 Z94.15032 E0.64226 F2400.00000
G1 X167.49414 Y152.75598 Z94.18491 E1.72045 F2400.00000
G1 X145.29203 Y152.37114 Z94.19964 E0.73278 F2400.00000
G1 X144.90601 Y152.74400 Z94.20000 E0.01771 F2400.00000
G1 X145.02400 Y152.74600 Z94.20000 E0.00380 F2400.00000
; Layers: 1038
G0 X145.02400 Y152.74600 Z94.20000 F2400.00000
G1 X145.94099 Y99.86000 Z94.23509 E1.74550 F2400.00000
G1 X148.97400 Y99.91300 Z94.23710 E0.10010 F2400.00000
G1 X168.90199 Y100.25800 Z94.25033 E0.65772 F2400.00000
G1 X167.98500 Y153.14400 Z94.28542 E1.74550 F2400.00000
G1 X145.02400 Y152.74600 Z94.30065 E0.75783 F2400.00000
G1 X145.41002 Y152.37314 Z94.30101 E0.01771 F2400.00000
G1 X146.31386 Y100.24607 Z94.33560 E1.72045 F2400.00000
G1 X148.96740 Y100.29244 Z94.33736 E0.08758 F2400.00000
G1 X168.51597 Y100.63088 Z94.35033 E0.64520 F2400.00000
G1 X167.61214 Y152.75798 Z94.38491 E1.72045 F2400.00000
G1 X145.41002 Y152.37314 Z94.39965 E0.73278 F2400.00000
G1 X145.02400 Y152.74600 Z94.40000 E0.01771 F2400.00000
G1 X145.14101 Y152.74800 Z94.40000 E0.00377 F2400.00000
; Layers: 1039
G0 X145.14101 Y152.74800 Z94.40000 F2400.00000
G1 X146.05901 Y99.86200 Z94.43509 E1.74550 F2400.00000
G1 X149.00301 Y99.91300 Z94.43704 E0.09717 F2400.00000
G1 X169.02000 Y100.26100 Z94.45032 E0.66066 F2400.00000
G1 X168.10300 Y153.14700 Z94.48541 E1.74550 F2400.00000
G1 X145.14101 Y152.74800 Z94.50065 E0.75786 F2400.00000
G1 X145.52704 Y152.37515 Z94.50101 E0.01771 F2400.00000
G1 X146.43186 Y100.24802 Z94.53559 E1.72045 F2400.00000
G1 X148.99642 Y100.29244 Z94.53729 E0.08464 F2400.00000
G1 X168.63398 Y100.63385 Z94.55032 E0.64814 F2400.00000
G1 X167.73013 Y152.76097 Z94.58491 E1.72045 F2400.00000
G1 X145.52704 Y152.37515 Z94.59964 E0.73281 F2400.00000
G1 X145.14101 Y152.74800 Z94.60000 E0.01771 F2400.00000
G1 X145.25900 Y152.75000 Z94.60000 E0.00380 F2400.00000
; Layers: 1040
G0 X145.25900 Y152.75000 Z94.60000 F2400.00000
G1 X146.17700 Y99.86400 Z94.63509 E1.74550 F2400.00000
G1 X149.03200 Y99.91400 Z94.63699 E0.09423 F2400.00000
G1 X169.13800 Y100.26300 Z94.65033 E0.66360 F2400.00000
G1 X168.22099 Y153.14900 Z94.68542 E1.74550 F2400.00000
G1 X145.25900 Y152.75000 Z94.70065 E0.75786 F2400.00000
G1 X145.64503 Y152.37715 Z94.70101 E0.01771 F2400.00000
G1 X146.54986 Y100.25009 Z94.73560 E1.72045 F2400.00000
G1 X149.02538 Y100.29344 Z94.73724 E0.08170 F2400.00000
G1 X168.75198 Y100.63586 Z94.75033 E0.65108 F2400.00000
G1 X167.84813 Y152.76297 Z94.78492 E1.72045 F2400.00000
G1 X145.64503 Y152.37715 Z94.79965 E0.73281 F2400.00000
G1 X145.25900 Y152.75000 Z94.80000 E0.01771 F2400.00000
G1 X145.37700 Y152.75200 Z94.80000 E0.00380 F2400.00000
; Layers: 1041
G0 X145.37700 Y152.75200 Z94.80000 F2400.00000
G1 X146.29401 Y99.86600 Z94.83509 E1.74550 F2400.00000
G1 X149.06100 Y99.91400 Z94.83693 E0.09132 F2400.00000
G1 X169.25700 Y100.26500 Z94.85033 E0.66657 F2400.00000
G1 X168.33900 Y153.15100 Z94.88542 E1.74550 F2400.00000
G1 X145.37700 Y152.75200 Z94.90065 E0.75786 F2400.00000
G1 X145.76302 Y152.37915 Z94.90101 E0.01771 F2400.00000
G1 X146.66687 Y100.25202 Z94.93559 E1.72045 F2400.00000
G1 X149.05442 Y100.29344 Z94.93718 E0.07880 F2400.00000
G1 X168.87097 Y100.63785 Z94.95033 E0.65405 F2400.00000
G1 X167.96615 Y152.76496 Z94.98491 E1.72045 F2400.00000
G1 X145.76302 Y152.37915 Z94.99964 E0.73281 F2400.00000
G1 X145.37700 Y152.75200 Z95.00000 E0.01771 F2400.00000
G1 X145.49500 Y152.75400 Z95.00000 E0.00380 F2400.00000
; Layers: 1042
G0 X145.49500 Y152.75400 Z95.00000 F2400.00000
G1 X146.41200 Y99.86800 Z95.03509 E1.74550 F2400.00000
G1 X149.09000 Y99.91500 Z95.03686 E0.08839 F2400.00000
G1 X169.37500 Y100.26700 Z95.05032 E0.66951 F2400.00000
G1 X168.45700 Y153.15300 Z95.08541 E1.74550 F2400.00000
G1 X145.49500 Y152.75400 Z95.10065 E0.75786 F2400.00000
G1 X145.88102 Y152.38115 Z95.10100 E0.01771 F2400.00000
G1 X146.78486 Y100.25410 Z95.13559 E1.72045 F2400.00000
G1 X149.08337 Y100.29444 Z95.13712 E0.07586 F2400.00000
G1 X168.98897 Y100.63986 Z95.15032 E0.65698 F2400.00000
G1 X168.08414 Y152.76696 Z95.18491 E1.72045 F2400.00000
G1 X145.88102 Y152.38115 Z95.19964 E0.73281 F2400.00000
G1 X145.49500 Y152.75400 Z95.20000 E0.01771 F2400.00000
G1 X145.61301 Y152.75600 Z95.20000 E0.00380 F2400.00000
; Layers: 1043
G0 X145.61301 Y152.75600 Z95.20000 F2400.00000
G1 X146.53000 Y99.87000 Z95.23509 E1.74550 F2400.00000
G1 X149.11900 Y99.91500 Z95.23681 E0.08545 F2400.00000
G1 X169.49300 Y100.26900 Z95.25033 E0.67244 F2400.00000
G1 X168.57500 Y153.15500 Z95.28542 E1.74550 F2400.00000
G1 X145.61301 Y152.75600 Z95.30065 E0.75786 F2400.00000
G1 X145.99903 Y152.38315 Z95.30101 E0.01771 F2400.00000
G1 X146.90286 Y100.25604 Z95.33559 E1.72045 F2400.00000
G1 X149.11241 Y100.29444 Z95.33706 E0.07293 F2400.00000
G1 X169.10697 Y100.64185 Z95.35033 E0.65992 F2400.00000
G1 X168.20214 Y152.76896 Z95.38491 E1.72045 F2400.00000
G1 X145.99903 Y152.38315 Z95.39965 E0.73281 F2400.00000
G1 X145.61301 Y152.75600 Z95.40000 E0.01771 F2400.00000
G1 X145.73100 Y152.75800 Z95.40000 E0.00380 F2400.00000
; Layers: 1044
G0 X145.73100 Y152.75800 Z95.40000 F2400.00000
G1 X146.64799 Y99.87200 Z95.43509 E1.74550 F2400.00000
G1 X149.14799 Y99.91600 Z95.43675 E0.08251 F2400.00000
G1 X169.61099 Y100.27100 Z95.45032 E0.67538 F2400.00000
G1 X168.69400 Y153.15700 Z95.48541 E1.74550 F2400.00000
G1 X145.73100 Y152.75800 Z95.50065 E0.75789 F2400.00000
G1 X146.11702 Y152.38515 Z95.50101 E0.01771 F2400.00000
G1 X147.02086 Y100.25812 Z95.53559 E1.72045 F2400.00000
G1 X149.14136 Y100.29544 Z95.53700 E0.06999 F2400.00000
G1 X169.22497 Y100.64386 Z95.55032 E0.66286 F2400.00000
G1 X168.32114 Y152.77096 Z95.58491 E1.72045 F2400.00000
G1 X146.11702 Y152.38515 Z95.59964 E0.73285 F2400.00000
G1 X145.73100 Y152.75800 Z95.60000 E0.01771 F2400.00000
G1 X145.84900 Y152.76100 Z95.60000 E0.00380 F2400.00000
; Layers: 1045
G0 X145.84900 Y152.76100 Z95.60000 F2400.00000
G1 X146.76601 Y99.87500 Z95.63509 E1.74550 F2400.00000
G1 X149.17700 Y99.91600 Z95.63669 E0.07957 F2400.00000
G1 X169.72900 Y100.27300 Z95.65033 E0.67832 F2400.00000
G1 X168.81200 Y153.15900 Z95.68542 E1.74550 F2400.00000
G1 X145.84900 Y152.76100 Z95.70065 E0.75789 F2400.00000
G1 X146.23502 Y152.38814 Z95.70101 E0.01771 F2400.00000
G1 X147.13887 Y100.26090 Z95.73560 E1.72046 F2400.00000
G1 X149.17048 Y100.29544 Z95.73694 E0.06705 F2400.00000
G1 X169.34298 Y100.64585 Z95.75033 E0.66579 F2400.00000
G1 X168.43913 Y152.77298 Z95.78491 E1.72045 F2400.00000
G1 X146.23502 Y152.38814 Z95.79965 E0.73285 F2400.00000
G1 X145.84900 Y152.76100 Z95.80000 E0.01771 F2400.00000
G1 X145.96700 Y152.76300 Z95.80000 E0.00380 F2400.00000
; Layers: 1046
G0 X145.96700 Y152.76300 Z95.80000 F2400.00000
G1 X146.88400 Y99.87700 Z95.83509 E1.74550 F2400.00000
G1 X149.20599 Y99.91700 Z95.83663 E0.07664 F2400.00000
G1 X169.84700 Y100.27500 Z95.85033 E0.68126 F2400.00000
G1 X168.92999 Y153.16100 Z95.88542 E1.74550 F2400.00000
G1 X145.96700 Y152.76300 Z95.90065 E0.75789 F2400.00000
G1 X146.35302 Y152.39013 Z95.90101 E0.01771 F2400.00000
G1 X147.25687 Y100.26298 Z95.93559 E1.72046 F2400.00000
G1 X149.19943 Y100.29644 Z95.93688 E0.06411 F2400.00000
G1 X169.46098 Y100.64786 Z95.95033 E0.66873 F2400.00000
G1 X168.55713 Y152.77498 Z95.98491 E1.72045 F2400.00000
G1 X146.35302 Y152.39013 Z95.99964 E0.73285 F2400.00000
G1 X145.96700 Y152.76300 Z96.00000 E0.01771 F2400.00000
G1 X146.08400 Y152.76500 Z96.00000 E0.00377 F2400.00000
; Layers: 1047
G0 X146.08400 Y152.76500 Z96.00000 F2400.00000
G1 X147.00200 Y99.87900 Z96.03509 E1.74550 F2400.00000
G1 X149.23399 Y99.91700 Z96.03657 E0.07367 F2400.00000
G1 X169.96500 Y100.27700 Z96.05032 E0.68423 F2400.00000
G1 X169.04800 Y153.16299 Z96.08541 E1.74550 F2400.00000
G1 X146.08400 Y152.76500 Z96.10065 E0.75793 F2400.00000
G1 X146.47003 Y152.39213 Z96.10100 E0.01771 F2400.00000
G1 X147.37486 Y100.26490 Z96.13559 E1.72046 F2400.00000
G1 X149.22747 Y100.29644 Z96.13682 E0.06115 F2400.00000
G1 X169.57897 Y100.64985 Z96.15032 E0.67170 F2400.00000
G1 X168.67514 Y152.77698 Z96.18491 E1.72045 F2400.00000
G1 X146.47003 Y152.39213 Z96.19964 E0.73288 F2400.00000
G1 X146.08400 Y152.76500 Z96.20000 E0.01771 F2400.00000
G1 X146.20200 Y152.76700 Z96.20000 E0.00380 F2400.00000
; Layers: 1048
G0 X146.20200 Y152.76700 Z96.20000 F2400.00000
G1 X147.12000 Y99.88100 Z96.23509 E1.74550 F2400.00000
G1 X149.26300 Y99.91800 Z96.23651 E0.07073 F2400.00000
G1 X170.08299 Y100.27900 Z96.25033 E0.68716 F2400.00000
G1 X169.16600 Y153.16499 Z96.28542 E1.74550 F2400.00000
G1 X146.20200 Y152.76700 Z96.30065 E0.75793 F2400.00000
G1 X146.58803 Y152.39413 Z96.30101 E0.01771 F2400.00000
G1 X147.49285 Y100.26699 Z96.33559 E1.72046 F2400.00000
G1 X149.25644 Y100.29744 Z96.33676 E0.05821 F2400.00000
G1 X169.69697 Y100.65186 Z96.35033 E0.67464 F2400.00000
G1 X168.79314 Y152.77897 Z96.38491 E1.72045 F2400.00000
G1 X146.58803 Y152.39413 Z96.39965 E0.73288 F2400.00000
G1 X146.20200 Y152.76700 Z96.40000 E0.01771 F2400.00000
G1 X146.32001 Y152.76900 Z96.40000 E0.00380 F2400.00000
; Layers: 1049
G0 X146.32001 Y152.76900 Z96.40000 F2400.00000
G1 X147.23700 Y99.88300 Z96.43509 E1.74550 F2400.00000
G1 X149.29201 Y99.91800 Z96.43645 E0.06783 F2400.00000
G1 X170.20100 Y100.28100 Z96.45032 E0.69010 F2400.00000
G1 X169.28400 Y153.16701 Z96.48541 E1.74550 F2400.00000
G1 X146.32001 Y152.76900 Z96.50065 E0.75793 F2400.00000
G1 X146.70603 Y152.39613 Z96.50101 E0.01771 F2400.00000
G1 X147.60987 Y100.26891 Z96.53559 E1.72046 F2400.00000
G1 X149.28548 Y100.29744 Z96.53670 E0.05530 F2400.00000
G1 X169.81498 Y100.65385 Z96.55032 E0.67758 F2400.00000
G1 X168.91113 Y152.78099 Z96.58491 E1.72045 F2400.00000
G1 X146.70603 Y152.39613 Z96.59964 E0.73288 F2400.00000
G1 X146.32001 Y152.76900 Z96.60000 E0.01771 F2400.00000
G1 X146.43800 Y152.77100 Z96.60000 E0.00380 F2400.00000
; Layers: 1050
G0 X146.43800 Y152.77100 Z96.60000 F2400.00000
G1 X147.35500 Y99.88500 Z96.63509 E1.74550 F2400.00000
G1 X149.32100 Y99.91900 Z96.63640 E0.06489 F2400.00000
G1 X170.31900 Y100.28300 Z96.65033 E0.69304 F2400.00000
G1 X169.40199 Y153.16901 Z96.68542 E1.74550 F2400.00000
G1 X146.43800 Y152.77100 Z96.70065 E0.75793 F2400.00000
G1 X146.82403 Y152.39813 Z96.70101 E0.01771 F2400.00000
G1 X147.72786 Y100.27101 Z96.73560 E1.72045 F2400.00000
G1 X149.31443 Y100.29844 Z96.73665 E0.05236 F2400.00000
G1 X169.93298 Y100.65586 Z96.75033 E0.68051 F2400.00000
G1 X169.02913 Y152.78299 Z96.78491 E1.72045 F2400.00000
G1 X146.82403 Y152.39813 Z96.79965 E0.73288 F2400.00000
G1 X146.43800 Y152.77100 Z96.80000 E0.01771 F2400.00000
G1 X146.55600 Y152.77299 Z96.80000 E0.00380 F2400.00000
; Layers: 1051
G0 X146.55600 Y152.77299 Z96.80000 F2400.00000
G1 X147.47301 Y99.88700 Z96.83509 E1.74550 F2400.00000
G1 X149.35001 Y99.91900 Z96.83633 E0.06195 F2400.00000
G1 X170.43700 Y100.28500 Z96.85033 E0.69598 F2400.00000
G1 X169.52000 Y153.17101 Z96.88541 E1.74550 F2400.00000
G1 X146.55600 Y152.77299 Z96.90065 E0.75793 F2400.00000
G1 X146.94202 Y152.40013 Z96.90101 E0.01771 F2400.00000
G1 X147.84587 Y100.27291 Z96.93559 E1.72046 F2400.00000
G1 X149.34348 Y100.29844 Z96.93659 E0.04943 F2400.00000
G1 X170.05097 Y100.65786 Z96.95033 E0.68345 F2400.00000
G1 X169.14714 Y152.78499 Z96.98491 E1.72045 F2400.00000
G1 X146.94202 Y152.40013 Z96.99964 E0.73288 F2400.00000
G1 X146.55600 Y152.77299 Z97.00000 E0.01771 F2400.00000
G1 X146.67400 Y152.77499 Z97.00000 E0.00380 F2400.00000
; Layers: 1052
G0 X146.67400 Y152.77499 Z97.00000 F2400.00000
G1 X147.59100 Y99.88900 Z97.03509 E1.74550 F2400.00000
G1 X149.37900 Y99.92000 Z97.03627 E0.05901 F2400.00000
G1 X170.55499 Y100.28700 Z97.05032 E0.69891 F2400.00000
G1 X169.63800 Y153.17300 Z97.08541 E1.74550 F2400.00000
G1 X146.67400 Y152.77499 Z97.10065 E0.75793 F2400.00000
G1 X147.06002 Y152.40213 Z97.10100 E0.01771 F2400.00000
G1 X147.96387 Y100.27502 Z97.13559 E1.72045 F2400.00000
G1 X149.37242 Y100.29944 Z97.13652 E0.04649 F2400.00000
G1 X170.16897 Y100.65987 Z97.15032 E0.68639 F2400.00000
G1 X169.26514 Y152.78698 Z97.18491 E1.72045 F2400.00000
G1 X147.06002 Y152.40213 Z97.19964 E0.73288 F2400.00000
G1 X146.67400 Y152.77499 Z97.20000 E0.01771 F2400.00000
G1 X146.79201 Y152.77699 Z97.20000 E0.00380 F2400.00000
; Layers: 1053
G0 X146.79201 Y152.77699 Z97.20000 F2400.00000
G1 X147.70900 Y99.89100 Z97.23509 E1.74550 F2400.00000
G1 X149.40800 Y99.92000 Z97.23622 E0.05608 F2400.00000
G1 X170.67400 Y100.28900 Z97.25033 E0.70188 F2400.00000
G1 X169.75600 Y153.17500 Z97.28542 E1.74550 F2400.00000
G1 X146.79201 Y152.77699 Z97.30065 E0.75793 F2400.00000
G1 X147.17803 Y152.40413 Z97.30101 E0.01771 F2400.00000
G1 X148.08187 Y100.27692 Z97.33559 E1.72046 F2400.00000
G1 X149.40147 Y100.29944 Z97.33647 E0.04355 F2400.00000
G1 X170.28797 Y100.66186 Z97.35033 E0.68936 F2400.00000
G1 X169.38314 Y152.78898 Z97.38491 E1.72045 F2400.00000
G1 X147.17803 Y152.40413 Z97.39965 E0.73288 F2400.00000
G1 X146.79201 Y152.77699 Z97.40000 E0.01771 F2400.00000
G1 X146.91000 Y152.77901 Z97.40000 E0.00380 F2400.00000
; Layers: 1054
G0 X146.91000 Y152.77901 Z97.40000 F2400.00000
G1 X147.82700 Y99.89300 Z97.43509 E1.74550 F2400.00000
G1 X149.43700 Y99.92100 Z97.43616 E0.05314 F2400.00000
G1 X170.79201 Y100.29100 Z97.45032 E0.70482 F2400.00000
G1 X169.87399 Y153.17700 Z97.48541 E1.74550 F2400.00000
G1 X146.91000 Y152.77901 Z97.50065 E0.75793 F2400.00000
G1 X147.29603 Y152.40614 Z97.50101 E0.01771 F2400.00000
G1 X148.19986 Y100.27904 Z97.53559 E1.72045 F2400.00000
G1 X149.43041 Y100.30044 Z97.53641 E0.04061 F2400.00000
G1 X170.40598 Y100.66387 Z97.55032 E0.69230 F2400.00000
G1 X169.50114 Y152.79098 Z97.58491 E1.72045 F2400.00000
G1 X147.29603 Y152.40614 Z97.59964 E0.73288 F2400.00000
G1 X146.91000 Y152.77901 Z97.60000 E0.01771 F2400.00000
G1 X147.02699 Y152.78101 Z97.60000 E0.00377 F2400.00000
; Layers: 1055
G0 X147.02699 Y152.78101 Z97.60000 F2400.00000
G1 X147.94501 Y99.89500 Z97.63509 E1.74550 F2400.00000
G1 X149.46600 Y99.92100 Z97.63610 E0.05020 F2400.00000
G1 X170.91000 Y100.29300 Z97.65033 E0.70776 F2400.00000
G1 X169.99200 Y153.17900 Z97.68542 E1.74550 F2400.00000
G1 X147.02699 Y152.78101 Z97.70065 E0.75796 F2400.00000
G1 X147.41302 Y152.40814 Z97.70101 E0.01771 F2400.00000
G1 X148.31787 Y100.28093 Z97.73560 E1.72046 F2400.00000
G1 X149.45947 Y100.30044 Z97.73635 E0.03768 F2400.00000
G1 X170.52397 Y100.66586 Z97.75033 E0.69523 F2400.00000
G1 X169.61915 Y152.79298 Z97.78491 E1.72045 F2400.00000
G1 X147.41302 Y152.40814 Z97.79965 E0.73291 F2400.00000
G1 X147.02699 Y152.78101 Z97.80000 E0.01771 F2400.00000
G1 X147.14500 Y152.78300 Z97.80000 E0.00380 F2400.00000
; Layers: 1056
G0 X147.14500 Y152.78300 Z97.80000 F2400.00000
G1 X148.06300 Y99.89700 Z97.83509 E1.74550 F2400.00000
G1 X149.49500 Y99.92200 Z97.83604 E0.04726 F2400.00000
G1 X171.02800 Y100.29500 Z97.85033 E0.71070 F2400.00000
G1 X170.11099 Y153.18100 Z97.88541 E1.74550 F2400.00000
G1 X147.14500 Y152.78300 Z97.90065 E0.75799 F2400.00000
G1 X147.53103 Y152.41014 Z97.90101 E0.01771 F2400.00000
G1 X148.43586 Y100.28307 Z97.93559 E1.72045 F2400.00000
G1 X149.48840 Y100.30144 Z97.93629 E0.03474 F2400.00000
G1 X170.64198 Y100.66787 Z97.95033 E0.69817 F2400.00000
G1 X169.73813 Y152.79498 Z97.98491 E1.72045 F2400.00000
G1 X147.53103 Y152.41014 Z97.99964 E0.73294 F2400.00000
G1 X147.14500 Y152.78300 Z98.00000 E0.01771 F2400.00000
G1 X147.26300 Y152.78500 Z98.00000 E0.00380 F2400.00000
; Layers: 1057
G0 X147.26300 Y152.78500 Z98.00000 F2400.00000
G1 X148.18100 Y99.89900 Z98.03509 E1.74550 F2400.00000
G1 X149.52400 Y99.92200 Z98.03598 E0.04433 F2400.00000
G1 X171.14600 Y100.29700 Z98.05032 E0.71363 F2400.00000
G1 X170.22900 Y153.18300 Z98.08541 E1.74550 F2400.00000
G1 X147.26300 Y152.78500 Z98.10065 E0.75799 F2400.00000
G1 X147.64903 Y152.41214 Z98.10100 E0.01771 F2400.00000
G1 X148.55386 Y100.28494 Z98.13559 E1.72046 F2400.00000
G1 X149.51746 Y100.30144 Z98.13623 E0.03180 F2400.00000
G1 X170.75997 Y100.66986 Z98.15032 E0.70111 F2400.00000
G1 X169.85614 Y152.79698 Z98.18491 E1.72045 F2400.00000
G1 X147.64903 Y152.41214 Z98.19964 E0.73294 F2400.00000
G1 X147.26300 Y152.78500 Z98.20000 E0.01771 F2400.00000
G1 X147.38100 Y152.78700 Z98.20000 E0.00380 F2400.00000
; Layers: 1058
G0 X147.38100 Y152.78700 Z98.20000 F2400.00000
G1 X148.29800 Y99.90100 Z98.23509 E1.74550 F2400.00000
G1 X149.55200 Y99.92300 Z98.23592 E0.04139 F2400.00000
G1 X171.26401 Y100.29900 Z98.25033 E0.71660 F2400.00000
G1 X170.34700 Y153.18500 Z98.28542 E1.74550 F2400.00000
G1 X147.38100 Y152.78700 Z98.30065 E0.75799 F2400.00000
G1 X147.76702 Y152.41414 Z98.30101 E0.01771 F2400.00000
G1 X148.67087 Y100.28710 Z98.33559 E1.72045 F2400.00000
G1 X149.54539 Y100.30244 Z98.33617 E0.02886 F2400.00000
G1 X170.87799 Y100.67188 Z98.35033 E0.70408 F2400.00000
G1 X169.97414 Y152.79898 Z98.38491 E1.72045 F2400.00000
G1 X147.76702 Y152.41414 Z98.39965 E0.73295 F2400.00000
G1 X147.38100 Y152.78700 Z98.40000 E0.01771 F2400.00000
G1 X147.49899 Y152.78900 Z98.40000 E0.00380 F2400.00000
; Layers: 1059
G0 X147.49899 Y152.78900 Z98.40000 F2400.00000
G1 X148.41600 Y99.90300 Z98.43509 E1.74550 F2400.00000
G1 X149.58099 Y99.92300 Z98.43586 E0.03845 F2400.00000
G1 X171.38200 Y100.30100 Z98.45032 E0.71954 F2400.00000
G1 X170.46500 Y153.18700 Z98.48541 E1.74550 F2400.00000
G1 X147.49899 Y152.78900 Z98.50065 E0.75799 F2400.00000
G1 X147.88502 Y152.41613 Z98.50101 E0.01771 F2400.00000
G1 X148.78887 Y100.28896 Z98.53559 E1.72046 F2400.00000
G1 X149.57445 Y100.30244 Z98.53611 E0.02593 F2400.00000
G1 X170.99598 Y100.67387 Z98.55032 E0.70702 F2400.00000
G1 X170.09213 Y152.80098 Z98.58491 E1.72045 F2400.00000
G1 X147.88502 Y152.41613 Z98.59964 E0.73295 F2400.00000
G1 X147.49899 Y152.78900 Z98.60000 E0.01771 F2400.00000
G1 X147.61700 Y152.79100 Z98.60000 E0.00380 F2400.00000
; Layers: 1060
G0 X147.61700 Y152.79100 Z98.60000 F2400.00000
G1 X148.53400 Y99.90500 Z98.63509 E1.74550 F2400.00000
G1 X149.61000 Y99.92400 Z98.63581 E0.03551 F2400.00000
G1 X171.50000 Y100.30400 Z98.65033 E0.72248 F2400.00000
G1 X170.58299 Y153.19000 Z98.68542 E1.74550 F2400.00000
G1 X147.61700 Y152.79100 Z98.70065 E0.75799 F2400.00000
G1 X148.00303 Y152.41815 Z98.70101 E0.01771 F2400.00000
G1 X148.90686 Y100.29114 Z98.73559 E1.72045 F2400.00000
G1 X149.60336 Y100.30345 Z98.73606 E0.02299 F2400.00000
G1 X171.11398 Y100.67686 Z98.75033 E0.70996 F2400.00000
G1 X170.21013 Y152.80397 Z98.78491 E1.72045 F2400.00000
G1 X148.00303 Y152.41815 Z98.79965 E0.73295 F2400.00000
G1 X147.61700 Y152.79100 Z98.80000 E0.01771 F2400.00000
G1 X147.73500 Y152.79300 Z98.80000 E0.00380 F2400.00000
; Layers: 1061
G0 X147.73500 Y152.79300 Z98.80000 F2400.00000
G1 X148.65199 Y99.90700 Z98.83509 E1.74550 F2400.00000
G1 X149.63901 Y99.92400 Z98.83574 E0.03258 F2400.00000
G1 X171.61800 Y100.30600 Z98.85033 E0.72542 F2400.00000
G1 X170.70100 Y153.19200 Z98.88541 E1.74550 F2400.00000
G1 X147.73500 Y152.79300 Z98.90065 E0.75799 F2400.00000
G1 X148.12102 Y152.42015 Z98.90101 E0.01771 F2400.00000
G1 X149.02486 Y100.29298 Z98.93559 E1.72046 F2400.00000
G1 X149.63244 Y100.30345 Z98.93599 E0.02005 F2400.00000
G1 X171.23197 Y100.67885 Z98.95033 E0.71289 F2400.00000
G1 X170.32814 Y152.80597 Z98.98491 E1.72045 F2400.00000
G1 X148.12102 Y152.42015 Z98.99964 E0.73295 F2400.00000
G1 X147.73500 Y152.79300 Z99.00000 E0.01771 F2400.00000
G1 X147.85300 Y152.79500 Z99.00000 E0.00380 F2400.00000
; Layers: 1062
G0 X147.85300 Y152.79500 Z99.00000 F2400.00000
G1 X148.77000 Y99.90900 Z99.03509 E1.74550 F2400.00000
G1 X149.66800 Y99.92500 Z99.03568 E0.02964 F2400.00000
G1 X171.73599 Y100.30800 Z99.05032 E0.72835 F2400.00000
G1 X170.81900 Y153.19400 Z99.08541 E1.74550 F2400.00000
G1 X147.85300 Y152.79500 Z99.10065 E0.75799 F2400.00000
G1 X148.23902 Y152.42215 Z99.10100 E0.01771 F2400.00000
G1 X149.14286 Y100.29520 Z99.13559 E1.72045 F2400.00000
G1 X149.66132 Y100.30444 Z99.13593 E0.01711 F2400.00000
G1 X171.34997 Y100.68086 Z99.15032 E0.71583 F2400.00000
G1 X170.44614 Y152.80796 Z99.18491 E1.72045 F2400.00000
G1 X148.23902 Y152.42215 Z99.19964 E0.73295 F2400.00000
G1 X147.85300 Y152.79500 Z99.20000 E0.01771 F2400.00000
G1 X147.97099 Y152.79700 Z99.20000 E0.00380 F2400.00000
; Layers: 1063
G0 X147.97099 Y152.79700 Z99.20000 F2400.00000
G1 X148.88800 Y99.91100 Z99.23509 E1.74550 F2400.00000
G1 X149.69701 Y99.92500 Z99.23563 E0.02670 F2400.00000
G1 X171.85400 Y100.31000 Z99.25033 E0.73129 F2400.00000
G1 X170.93700 Y153.19600 Z99.28542 E1.74550 F2400.00000
G1 X147.97099 Y152.79700 Z99.30065 E0.75799 F2400.00000
G1 X148.35702 Y152.42415 Z99.30101 E0.01771 F2400.00000
G1 X149.26086 Y100.29701 Z99.33559 E1.72045 F2400.00000
G1 X149.69043 Y100.30445 Z99.33588 E0.01418 F2400.00000
G1 X171.46798 Y100.68285 Z99.35033 E0.71877 F2400.00000
G1 X170.56413 Y152.80996 Z99.38491 E1.72045 F2400.00000
G1 X148.35702 Y152.42415 Z99.39965 E0.73295 F2400.00000
G1 X147.97099 Y152.79700 Z99.40000 E0.01771 F2400.00000
G1 X148.08800 Y152.79900 Z99.40000 E0.00377 F2400.00000
; Layers: 1064
G0 X148.08800 Y152.79900 Z99.40000 F2400.00000
G1 X149.00600 Y99.91300 Z99.43509 E1.74550 F2400.00000
G1 X149.72600 Y99.92600 Z99.43556 E0.02376 F2400.00000
G1 X171.97200 Y100.31200 Z99.45032 E0.73423 F2400.00000
G1 X171.05499 Y153.19800 Z99.48541 E1.74550 F2400.00000
G1 X148.08800 Y152.79900 Z99.50065 E0.75803 F2400.00000
G1 X148.47403 Y152.42615 Z99.50101 E0.01771 F2400.00000
G1 X149.37885 Y100.29930 Z99.53559 E1.72045 F2400.00000
G1 X149.71928 Y100.30544 Z99.53582 E0.01124 F2400.00000
G1 X171.58598 Y100.68486 Z99.55032 E0.72171 F2400.00000
G1 X170.68213 Y152.81196 Z99.58491 E1.72045 F2400.00000
G1 X148.47403 Y152.42615 Z99.59964 E0.73298 F2400.00000
G1 X148.08800 Y152.79900 Z99.60000 E0.01771 F2400.00000
G1 X148.20599 Y152.80099 Z99.60000 E0.00380 F2400.00000
; Layers: 1065
G0 X148.20599 Y152.80099 Z99.60000 F2400.00000
G1 X149.12399 Y99.91500 Z99.63509 E1.74550 F2400.00000
G1 X149.75500 Y99.92600 Z99.63551 E0.02083 F2400.00000
G1 X172.09100 Y100.31400 Z99.65033 E0.73720 F2400.00000
G1 X171.17300 Y153.20000 Z99.68542 E1.74550 F2400.00000
G1 X148.20599 Y152.80099 Z99.70065 E0.75803 F2400.00000
G1 X148.59202 Y152.42814 Z99.70101 E0.01771 F2400.00000
G1 X149.49685 Y100.30106 Z99.73559 E1.72045 F2400.00000
G1 X149.74840 Y100.30545 Z99.73576 E0.00830 F2400.00000
G1 X171.70497 Y100.68685 Z99.75033 E0.72468 F2400.00000
G1 X170.80015 Y152.81396 Z99.78491 E1.72045 F2400.00000
G1 X148.59202 Y152.42814 Z99.79965 E0.73298 F2400.00000
G1 X148.20599 Y152.80099 Z99.80000 E0.01771 F2400.00000
G1 X148.32401 Y152.80299 Z99.80000 E0.00380 F2400.00000
; Layers: 1066
G0 X148.32401 Y152.80299 Z99.80000 F2400.00000
G1 X149.24100 Y99.91700 Z99.83509 E1.74550 F2400.00000
G1 X149.78400 Y99.92700 Z99.83545 E0.01792 F2400.00000
G1 X172.20900 Y100.31600 Z99.85033 E0.74014 F2400.00000
G1 X171.29100 Y153.20200 Z99.88541 E1.74550 F2400.00000
G1 X148.32401 Y152.80299 Z99.90065 E0.75803 F2400.00000
G1 X148.71003 Y152.43014 Z99.90101 E0.01771 F2400.00000
G1 X149.61385 Y100.30343 Z99.93559 E1.72044 F2400.00000
G1 X149.77721 Y100.30644 Z99.93570 E0.00539 F2400.00000
G1 X171.82297 Y100.68886 Z99.95033 E0.72762 F2400.00000
G1 X170.91814 Y152.81596 Z99.98491 E1.72045 F2400.00000
G1 X148.71003 Y152.43014 Z99.99964 E0.73298 F2400.00000
G1 X148.32401 Y152.80299 Z100.00000 E0.01771 F2400.00000
G1 X148.44200 Y152.80600 Z100.00000 E0.00380 F2400.00000
; Layers: 1067
G0 X148.44200 Y152.80600 Z100.00000 F2400.00000
G1 X149.35899 Y99.92000 Z100.03508 E1.74550 F2400.00000
G1 X149.81300 Y99.92700 Z100.03539 E0.01498 F2400.00000
G1 X172.32700 Y100.31800 Z100.05032 E0.74307 F2400.00000
G1 X171.40900 Y153.20399 Z100.08541 E1.74550 F2400.00000
G1 X148.44200 Y152.80600 Z100.10065 E0.75802 F2400.00000
G1 X148.82802 Y152.43313 Z100.10100 E0.01771 F2400.00000
G1 X149.73187 Y100.30530 Z100.13559 E1.72048 F2400.00000
G1 X149.80678 Y100.30645 Z100.13564 E0.00247 F2400.00000
G1 X171.94097 Y100.69085 Z100.15032 E0.73054 F2400.00000
G1 X171.03614 Y152.81798 Z100.18491 E1.72045 F2400.00000
G1 X148.82802 Y152.43313 Z100.19964 E0.73298 F2400.00000
G1 X148.44200 Y152.80600 Z100.20000 E0.01771 F2400.00000
G1 X148.56000 Y152.80800 Z100.20000 E0.00380 F2400.00000
; Layers: 1068
G0 X148.56000 Y152.80800 Z100.20000 F2400.00000
G1 X149.47701 Y99.92200 Z100.23509 E1.74550 F2400.00000
G1 X149.84100 Y99.92800 Z100.23533 E0.01201 F2400.00000
G1 X172.44501 Y100.32000 Z100.25033 E0.74604 F2400.00000
G1 X171.52800 Y153.20599 Z100.28541 E1.74550 F2400.00000
G1 X148.56000 Y152.80800 Z100.30065 E0.75806 F2400.00000
G1 X148.94602 Y152.43513 Z100.30101 E0.01771 F2400.00000
G1 X149.84987 Y100.30771 Z100.33559 E1.72046 F2400.00000
G1 X172.05899 Y100.69286 Z100.35033 E0.73301 F2400.00000
G1 X171.15514 Y152.81998 Z100.38491 E1.72045 F2400.00000
G1 X148.94602 Y152.43513 Z100.39965 E0.73301 F2400.00000
G1 X148.56000 Y152.80800 Z100.40000 E0.01771 F2400.00000
G1 X148.67799 Y152.81000 Z100.40000 E0.00380 F2400.00000
; Layers: 1069
G0 X148.67799 Y152.81000 Z100.40000 F2400.00000
G1 X149.59500 Y99.92400 Z100.43509 E1.74550 F2400.00000
G1 X149.87000 Y99.92800 Z100.43527 E0.00908 F2400.00000
G1 X172.56300 Y100.32200 Z100.45032 E0.74898 F2400.00000
G1 X171.64600 Y153.20799 Z100.48541 E1.74550 F2400.00000
G1 X148.67799 Y152.81000 Z100.50065 E0.75806 F2400.00000
G1 X149.06402 Y152.43713 Z100.50101 E0.01771 F2400.00000
G1 X149.96788 Y100.30926 Z100.53559 E1.72048 F2400.00000
G1 X172.17698 Y100.69485 Z100.55032 E0.73301 F2400.00000
G1 X171.27313 Y152.82197 Z100.58491 E1.72045 F2400.00000
G1 X149.06402 Y152.43713 Z100.59964 E0.73301 F2400.00000
G1 X148.67799 Y152.81000 Z100.60000 E0.01771 F2400.00000
G1 X148.79601 Y152.81200 Z100.60000 E0.00380 F2400.00000
; Layers: 1070
G0 X148.79601 Y152.81200 Z100.60000 F2400.00000
G1 X149.71300 Y99.92600 Z100.63509 E1.74550 F2400.00000
G1 X149.89900 Y99.92900 Z100.63521 E0.00614 F2400.00000
G1 X172.68100 Y100.32400 Z100.65033 E0.75192 F2400.00000
G1 X171.76401 Y153.21001 Z100.68542 E1.74550 F2400.00000
G1 X148.79601 Y152.81200 Z100.70065 E0.75806 F2400.00000
G1 X149.18203 Y152.43913 Z100.70101 E0.01771 F2400.00000
G1 X150.08587 Y100.31180 Z100.73559 E1.72046 F2400.00000
G1 X172.29498 Y100.69686 Z100.75033 E0.73301 F2400.00000
G1 X171.39114 Y152.82399 Z100.78491 E1.72045 F2400.00000
G1 X149.18203 Y152.43913 Z100.79965 E0.73301 F2400.00000
G1 X148.79601 Y152.81200 Z100.80000 E0.01771 F2400.00000
G1 X148.91400 Y152.81400 Z100.80000 E0.00380 F2400.00000
; Layers: 1071
G0 X148.91400 Y152.81400 Z100.80000 F2400.00000
G1 X149.83099 Y99.92800 Z100.83509 E1.74550 F2400.00000
G1 X149.92799 Y99.92900 Z100.83515 E0.00320 F2400.00000
G1 X172.79900 Y100.32600 Z100.85033 E0.75486 F2400.00000
G1 X171.88200 Y153.21201 Z100.88541 E1.74550 F2400.00000
G1 X148.91400 Y152.81400 Z100.90065 E0.75806 F2400.00000
G1 X149.30002 Y152.44113 Z100.90101 E0.01771 F2400.00000
G1 X150.20387 Y100.31335 Z100.93559 E1.72048 F2400.00000
G1 X172.41297 Y100.69885 Z100.95033 E0.73301 F2400.00000
G1 X171.50914 Y152.82599 Z100.98491 E1.72045 F2400.00000
G1 X149.30002 Y152.44113 Z100.99964 E0.73301 F2400.00000
G1 X148.91400 Y152.81400 Z101.00000 E0.01771 F2400.00000
G1 X149.03101 Y152.81599 Z101.00000 E0.00377 F2400.00000
; Layers: 1072
G0 X149.03101 Y152.81599 Z101.00000 F2400.00000
G1 X149.95700 Y99.93000 Z101.03509 E1.74551 F2400.00000
G1 X172.91701 Y100.32800 Z101.05032 E0.75779 F2400.00000
G1 X172.00000 Y153.21400 Z101.08541 E1.74550 F2400.00000
G1 X149.03101 Y152.81599 Z101.10065 E0.75809 F2400.00000
G1 X149.41709 Y152.44313 Z101.10100 E0.01771 F2400.00000
G1 X150.32980 Y100.31602 Z101.13559 E1.72046 F2400.00000
G1 X172.53099 Y100.70087 Z101.15032 E0.73275 F2400.00000
G1 X171.62714 Y152.82799 Z101.18490 E1.72045 F2400.00000
G1 X149.41709 Y152.44313 Z101.19964 E0.73304 F2400.00000
G1 X149.03101 Y152.81599 Z101.20000 E0.01771 F2400.00000
; --- Helical -> LbL Transition Wedge (extrude 1 -> 0) ---
G1 X149.95700 Y99.93000 Z101.20000 E1.43927 F2400.00000
G1 X172.91701 Y100.32800 Z101.20000 E0.56712 F2400.00000
G1 X172.00000 Y153.21400 Z101.20000 E1.00007 F2400.00000
G1 X149.03101 Y152.81599 Z101.20000 E0.37658 F2400.00000
G1 X149.41709 Y152.44313 Z101.20000 E0.00877 F2400.00000
G1 X150.32980 Y100.31602 Z101.20000 E0.55405 F2400.00000
G1 X172.53099 Y100.70087 Z101.20000 E0.18201 F2400.00000
G1 X171.62714 Y152.82799 Z101.20000 E0.12983 F2400.00000
G1 X149.41709 Y152.44313 Z101.20000 E0.00131 F2400.00000
G0 X149.03101 Y152.81599 Z101.20000 F2400.00000
G1 X149.14900 Y152.81799 Z101.20000 E0.00380 F2400.00000
; Layers: 1073
G0 X149.14900 Y152.81799 Z101.40000 F2400.00000
G1 X150.06700 Y99.93200 Z101.40000 E1.74550 F2400.00000
G1 X173.03500 Y100.33000 Z101.40000 E0.75806 F2400.00000
G1 X172.11800 Y153.21600 Z101.40000 E1.74550 F2400.00000
G1 X149.14900 Y152.81799 Z101.40000 E0.75809 F2400.00000
G1 X149.53503 Y152.44513 Z101.40000 E0.01771 F2400.00000
G1 X150.43986 Y100.31802 Z101.40000 E1.72045 F2400.00000
G1 X172.64898 Y100.70287 Z101.40000 E0.73301 F2400.00000
G1 X171.74513 Y152.82999 Z101.40000 E1.72045 F2400.00000
G1 X149.53503 Y152.44513 Z101.40000 E0.73304 F2400.00000
G1 X149.14900 Y152.81799 Z101.40000 E0.01771 F2400.00000
G1 X149.26700 Y152.82001 Z101.40000 E0.00380 F2400.00000
; Layers: 1074
G0 X149.26700 Y152.82001 Z101.60000 F2400.00000
G1 X150.18401 Y99.93400 Z101.60000 E1.74550 F2400.00000
G1 X173.15300 Y100.33200 Z101.60000 E0.75809 F2400.00000
G1 X172.23599 Y153.21800 Z101.60000 E1.74550 F2400.00000
G1 X149.26700 Y152.82001 Z101.60000 E0.75809 F2400.00000
G1 X149.65302 Y152.44714 Z101.60000 E0.01771 F2400.00000
G1 X150.55687 Y100.32002 Z101.60000 E1.72045 F2400.00000
G1 X172.76698 Y100.70487 Z101.60000 E0.73304 F2400.00000
G1 X171.86313 Y152.83198 Z101.60000 E1.72045 F2400.00000
G1 X149.65302 Y152.44714 Z101.60000 E0.73304 F2400.00000
G1 X149.26700 Y152.82001 Z101.60000 E0.01771 F2400.00000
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
G1 X90.29000 Y151.79700 Z88.90705 E0.36358 F2400.00000
G1 X91.20700 Y98.91100 Z88.92517 E1.09240 F2400.00000
G1 X97.76200 Y99.02500 Z88.92741 E0.13783 F2400.00000
G1 X111.78800 Y99.26800 Z88.93222 E0.30604 F2400.00000
G1 X110.87100 Y152.15401 Z88.95034 E1.31206 F2400.00000
G1 X110.49814 Y151.76798 Z88.95052 E0.01333 F2400.00000
G1 X90.67602 Y151.42414 Z88.95731 E0.51459 F2400.00000
G1 X91.57986 Y99.29704 Z88.97517 E1.50684 F2400.00000
G1 X97.75541 Y99.40444 Z88.97728 E0.18067 F2400.00000
G1 X111.40198 Y99.64087 Z88.98196 E0.40977 F2400.00000
G1 X110.49814 Y151.76798 Z88.99982 E1.71887 F2400.00000
G1 X110.87100 Y152.15401 Z89.00000 E0.01771 F2400.00000
G1 X110.75300 Y152.15199 Z89.00000 E0.00380 F2400.00000
; Layers: 1077
G0 X110.75300 Y152.15199 Z89.00000 F2400.00000
G1 X90.16800 Y151.79500 Z89.01410 E0.36366 F2400.00000
G1 X91.08500 Y98.90900 Z89.05033 E1.09240 F2400.00000
G1 X97.53400 Y99.02100 Z89.05475 E0.13556 F2400.00000
G1 X111.67100 Y99.26600 Z89.06444 E0.30846 F2400.00000
G1 X110.75300 Y152.15199 Z89.10067 E1.31206 F2400.00000
G1 X110.38014 Y151.76597 Z89.10104 E0.01333 F2400.00000
G1 X90.55402 Y151.42214 Z89.11462 E0.51469 F2400.00000
G1 X91.45786 Y99.29503 Z89.15033 E1.50684 F2400.00000
G1 X97.52741 Y99.40045 Z89.15449 E0.17754 F2400.00000
G1 X111.28497 Y99.63887 Z89.16392 E0.41311 F2400.00000
G1 X110.38014 Y151.76597 Z89.19963 E1.71887 F2400.00000
G1 X110.75300 Y152.15199 Z89.20000 E0.01771 F2400.00000
G1 X110.63600 Y152.14999 Z89.20000 E0.00377 F2400.00000
; Layers: 1078
G0 X110.63600 Y152.14999 Z89.20000 F2400.00000
G1 X90.04600 Y151.79300 Z89.21411 E0.67957 F2400.00000
G1 X90.96300 Y98.90700 Z89.25034 E1.74550 F2400.00000
G1 X97.30500 Y99.01700 Z89.25468 E0.20932 F2400.00000
G1 X111.55400 Y99.26400 Z89.26444 E0.47029 F2400.00000
G1 X110.63600 Y152.14999 Z89.30067 E1.74550 F2400.00000
G1 X110.26315 Y151.76397 Z89.30104 E0.01771 F2400.00000
G1 X90.43202 Y151.42014 Z89.31463 E0.65453 F2400.00000
G1 X91.33586 Y99.29302 Z89.35034 E1.72045 F2400.00000
G1 X97.29842 Y99.39644 Z89.35442 E0.19679 F2400.00000
G1 X111.16797 Y99.63687 Z89.36392 E0.45776 F2400.00000
G1 X110.26315 Y151.76397 Z89.39963 E1.72045 F2400.00000
G1 X110.63600 Y152.14999 Z89.40000 E0.01771 F2400.00000
G1 X110.51900 Y152.14799 Z89.40000 E0.00377 F2400.00000
; Layers: 1079
G0 X110.51900 Y152.14799 Z89.40000 F2400.00000
G1 X89.92400 Y151.79100 Z89.41411 E0.67974 F2400.00000
G1 X90.84100 Y98.90500 Z89.45033 E1.74550 F2400.00000
G1 X97.07600 Y99.01300 Z89.45461 E0.20579 F2400.00000
G1 X111.43700 Y99.26200 Z89.46444 E0.47398 F2400.00000
G1 X110.51900 Y152.14799 Z89.50067 E1.74550 F2400.00000
G1 X110.14614 Y151.76197 Z89.50104 E0.01771 F2400.00000
G1 X90.31003 Y151.41813 Z89.51463 E0.65469 F2400.00000
G1 X91.21387 Y99.29101 Z89.55033 E1.72045 F2400.00000
G1 X97.06942 Y99.39244 Z89.55435 E0.19326 F2400.00000
G1 X111.05097 Y99.63486 Z89.56392 E0.46146 F2400.00000
G1 X110.14614 Y151.76197 Z89.59963 E1.72045 F2400.00000
G1 X110.51900 Y152.14799 Z89.60000 E0.01771 F2400.00000
G1 X110.40200 Y152.14600 Z89.60000 E0.00377 F2400.00000
; Layers: 1080
G0 X110.40200 Y152.14600 Z89.60000 F2400.00000
G1 X89.80200 Y151.78799 Z89.61411 E0.67990 F2400.00000
G1 X90.71900 Y98.90200 Z89.65034 E1.74550 F2400.00000
G1 X96.84800 Y99.00900 Z89.65454 E0.20229 F2400.00000
G1 X111.32000 Y99.26000 Z89.66445 E0.47765 F2400.00000
G1 X110.40200 Y152.14600 Z89.70068 E1.74550 F2400.00000
G1 X110.02914 Y151.75996 Z89.70104 E0.01771 F2400.00000
G1 X90.18802 Y151.41515 Z89.71463 E0.65486 F2400.00000
G1 X91.09186 Y99.28807 Z89.75034 E1.72045 F2400.00000
G1 X96.84140 Y99.38845 Z89.75428 E0.18976 F2400.00000
G1 X110.93397 Y99.63286 Z89.76393 E0.46512 F2400.00000
G1 X110.02914 Y151.75996 Z89.79964 E1.72045 F2400.00000
G1 X110.40200 Y152.14600 Z89.80000 E0.01771 F2400.00000
G1 X110.28500 Y152.14400 Z89.80000 E0.00377 F2400.00000
; Layers: 1081
G0 X110.28500 Y152.14400 Z89.80000 F2400.00000
G1 X89.68000 Y151.78600 Z89.81411 E0.68007 F2400.00000
G1 X90.59700 Y98.90000 Z89.85034 E1.74550 F2400.00000
G1 X96.61900 Y99.00500 Z89.85446 E0.19876 F2400.00000
G1 X111.20300 Y99.25800 Z89.86445 E0.48134 F2400.00000
G1 X110.28500 Y152.14400 Z89.90067 E1.74550 F2400.00000
G1 X109.91215 Y151.75796 Z89.90104 E0.01771 F2400.00000
G1 X90.06602 Y151.41315 Z89.91463 E0.65502 F2400.00000
G1 X90.96986 Y99.28606 Z89.95034 E1.72045 F2400.00000
G1 X96.61240 Y99.38444 Z89.95420 E0.18623 F2400.00000
G1 X110.81697 Y99.63086 Z89.96393 E0.46882 F2400.00000
G1 X109.91215 Y151.75796 Z89.99963 E1.72045 F2400.00000
G1 X110.28500 Y152.14400 Z90.00000 E0.01771 F2400.00000
G1 X110.16800 Y152.14200 Z90.00000 E0.00377 F2400.00000
; Layers: 1082
G0 X110.16800 Y152.14200 Z90.00000 F2400.00000
G1 X89.55800 Y151.78400 Z90.01411 E0.68023 F2400.00000
G1 X90.47500 Y98.89800 Z90.05033 E1.74550 F2400.00000
G1 X96.39100 Y99.00100 Z90.05438 E0.19526 F2400.00000
G1 X111.08600 Y99.25600 Z90.06445 E0.48501 F2400.00000
G1 X110.16800 Y152.14200 Z90.10067 E1.74550 F2400.00000
G1 X109.79514 Y151.75596 Z90.10104 E0.01771 F2400.00000
G1 X89.94402 Y151.41114 Z90.11463 E0.65519 F2400.00000
G1 X90.84786 Y99.28405 Z90.15033 E1.72045 F2400.00000
G1 X96.38440 Y99.38044 Z90.15412 E0.18273 F2400.00000
G1 X110.69997 Y99.62886 Z90.16393 E0.47248 F2400.00000
G1 X109.79514 Y151.75596 Z90.19963 E1.72045 F2400.00000
G1 X110.16800 Y152.14200 Z90.20000 E0.01771 F2400.00000
G1 X110.05100 Y152.14000 Z90.20000 E0.00377 F2400.00000
; Layers: 1083
G0 X110.05100 Y152.14000 Z90.20000 F2400.00000
G1 X89.43600 Y151.78200 Z90.21412 E0.68040 F2400.00000
G1 X90.35300 Y98.89600 Z90.25034 E1.74550 F2400.00000
G1 X96.16200 Y98.99700 Z90.25432 E0.19173 F2400.00000
G1 X110.96900 Y99.25400 Z90.26446 E0.48870 F2400.00000
G1 X110.05100 Y152.14000 Z90.30067 E1.74550 F2400.00000
G1 X109.67815 Y151.75397 Z90.30104 E0.01771 F2400.00000
G1 X89.82202 Y151.40914 Z90.31464 E0.65535 F2400.00000
G1 X90.72586 Y99.28204 Z90.35034 E1.72045 F2400.00000
G1 X96.15541 Y99.37644 Z90.35406 E0.17920 F2400.00000
G1 X110.58297 Y99.62685 Z90.36394 E0.47618 F2400.00000
G1 X109.67815 Y151.75397 Z90.39963 E1.72045 F2400.00000
G1 X110.05100 Y152.14000 Z90.40000 E0.01771 F2400.00000
G1 X109.93400 Y152.13800 Z90.40000 E0.00377 F2400.00000
; Layers: 1084
G0 X109.93400 Y152.13800 Z90.40000 F2400.00000
G1 X89.31300 Y151.78000 Z90.41412 E0.68060 F2400.00000
G1 X90.23100 Y98.89400 Z90.45033 E1.74550 F2400.00000
G1 X95.93300 Y98.99300 Z90.45424 E0.18819 F2400.00000
G1 X110.85200 Y99.25200 Z90.46446 E0.49240 F2400.00000
G1 X109.93400 Y152.13800 Z90.50067 E1.74550 F2400.00000
G1 X109.56114 Y151.75197 Z90.50104 E0.01771 F2400.00000
G1 X89.69903 Y151.40714 Z90.51464 E0.65555 F2400.00000
G1 X90.60386 Y99.28003 Z90.55033 E1.72045 F2400.00000
G1 X95.92641 Y99.37244 Z90.55398 E0.17567 F2400.00000
G1 X110.46597 Y99.62485 Z90.56394 E0.47988 F2400.00000
G1 X109.56114 Y151.75197 Z90.59963 E1.72045 F2400.00000
G1 X109.93400 Y152.13800 Z90.60000 E0.01771 F2400.00000
G1 X109.81700 Y152.13600 Z90.60000 E0.00377 F2400.00000
; Layers: 1085
G0 X109.81700 Y152.13600 Z90.60000 F2400.00000
G1 X89.19100 Y151.77800 Z90.61413 E0.68076 F2400.00000
G1 X90.10900 Y98.89200 Z90.65034 E1.74550 F2400.00000
G1 X95.70500 Y98.98900 Z90.65417 E0.18470 F2400.00000
G1 X110.73400 Y99.25000 Z90.66446 E0.49603 F2400.00000
G1 X109.81700 Y152.13600 Z90.70067 E1.74550 F2400.00000
G1 X109.44414 Y151.74997 Z90.70104 E0.01771 F2400.00000
G1 X89.57703 Y151.40514 Z90.71465 E0.65571 F2400.00000
G1 X90.48186 Y99.27802 Z90.75034 E1.72045 F2400.00000
G1 X95.69842 Y99.36844 Z90.75391 E0.17217 F2400.00000
G1 X110.34798 Y99.62285 Z90.76394 E0.48351 F2400.00000
G1 X109.44414 Y151.74997 Z90.79964 E1.72045 F2400.00000
G1 X109.81700 Y152.13600 Z90.80000 E0.01771 F2400.00000
G1 X109.70000 Y152.13400 Z90.80000 E0.00377 F2400.00000
; Layers: 1086
G0 X109.70000 Y152.13400 Z90.80000 F2400.00000
G1 X89.06900 Y151.77600 Z90.81413 E0.68093 F2400.00000
G1 X89.98700 Y98.89000 Z90.85034 E1.74550 F2400.00000
G1 X95.47600 Y98.98500 Z90.85409 E0.18116 F2400.00000
G1 X110.61700 Y99.24800 Z90.86446 E0.49973 F2400.00000
G1 X109.70000 Y152.13400 Z90.90067 E1.74550 F2400.00000
G1 X109.32713 Y151.74798 Z90.90104 E0.01771 F2400.00000
G1 X89.45503 Y151.40314 Z90.91465 E0.65588 F2400.00000
G1 X90.35986 Y99.27601 Z90.95034 E1.72045 F2400.00000
G1 X95.46942 Y99.36444 Z90.95383 E0.16864 F2400.00000
G1 X110.23097 Y99.62085 Z90.96394 E0.48720 F2400.00000
G1 X109.32713 Y151.74798 Z90.99963 E1.72045 F2400.00000
G1 X109.70000 Y152.13400 Z91.00000 E0.01771 F2400.00000
G1 X109.58300 Y152.13200 Z91.00000 E0.00377 F2400.00000
; Layers: 1087
G0 X109.58300 Y152.13200 Z91.00000 F2400.00000
G1 X88.94700 Y151.77400 Z91.01413 E0.68109 F2400.00000
G1 X89.86500 Y98.88800 Z91.05033 E1.74550 F2400.00000
G1 X95.24700 Y98.98100 Z91.05402 E0.17763 F2400.00000
G1 X110.50000 Y99.24600 Z91.06446 E0.50343 F2400.00000
G1 X109.58300 Y152.13200 Z91.10067 E1.74550 F2400.00000
G1 X109.21014 Y151.74598 Z91.10104 E0.01771 F2400.00000
G1 X89.33303 Y151.40114 Z91.11464 E0.65604 F2400.00000
G1 X90.23785 Y99.27400 Z91.15033 E1.72046 F2400.00000
G1 X95.24043 Y99.36045 Z91.15376 E0.16511 F2400.00000
G1 X110.11398 Y99.61885 Z91.16394 E0.49090 F2400.00000
G1 X109.21014 Y151.74598 Z91.19963 E1.72045 F2400.00000
G1 X109.58300 Y152.13200 Z91.20000 E0.01771 F2400.00000
G1 X109.46600 Y152.12900 Z91.20000 E0.00377 F2400.00000
; Layers: 1088
G0 X109.46600 Y152.12900 Z91.20000 F2400.00000
G1 X88.82500 Y151.77100 Z91.21413 E0.68126 F2400.00000
G1 X89.74200 Y98.88500 Z91.25034 E1.74550 F2400.00000
G1 X95.01900 Y98.97700 Z91.25395 E0.17417 F2400.00000
G1 X110.38300 Y99.24400 Z91.26447 E0.50709 F2400.00000
G1 X109.46600 Y152.12900 Z91.30067 E1.74547 F2400.00000
G1 X109.09314 Y151.74297 Z91.30104 E0.01771 F2400.00000
G1 X89.21102 Y151.39813 Z91.31465 E0.65621 F2400.00000
G1 X90.11486 Y99.27106 Z91.35034 E1.72045 F2400.00000
G1 X95.01239 Y99.35644 Z91.35369 E0.16164 F2400.00000
G1 X109.99698 Y99.61685 Z91.36395 E0.49457 F2400.00000
G1 X109.09314 Y151.74297 Z91.39963 E1.72042 F2400.00000
G1 X109.46600 Y152.12900 Z91.40000 E0.01771 F2400.00000
G1 X109.34900 Y152.12700 Z91.40000 E0.00377 F2400.00000
; Layers: 1089
G0 X109.34900 Y152.12700 Z91.40000 F2400.00000
G1 X88.70300 Y151.76900 Z91.41413 E0.68142 F2400.00000
G1 X89.62000 Y98.88300 Z91.45033 E1.74550 F2400.00000
G1 X94.79000 Y98.97300 Z91.45387 E0.17064 F2400.00000
G1 X110.26600 Y99.24100 Z91.46447 E0.51078 F2400.00000
G1 X109.34900 Y152.12700 Z91.50067 E1.74550 F2400.00000
G1 X108.97614 Y151.74098 Z91.50104 E0.01771 F2400.00000
G1 X89.08903 Y151.39613 Z91.51465 E0.65637 F2400.00000
G1 X89.99287 Y99.26905 Z91.55033 E1.72045 F2400.00000
G1 X94.78341 Y99.35244 Z91.55361 E0.15811 F2400.00000
G1 X109.87998 Y99.61387 Z91.56395 E0.49826 F2400.00000
G1 X108.97614 Y151.74098 Z91.59963 E1.72045 F2400.00000
G1 X109.34900 Y152.12700 Z91.60000 E0.01771 F2400.00000
G1 X109.23200 Y152.12500 Z91.60000 E0.00377 F2400.00000
; Layers: 1090
G0 X109.23200 Y152.12500 Z91.60000 F2400.00000
G1 X88.58100 Y151.76700 Z91.61414 E0.68159 F2400.00000
G1 X89.49800 Y98.88100 Z91.65034 E1.74550 F2400.00000
G1 X94.56100 Y98.96900 Z91.65380 E0.16710 F2400.00000
G1 X110.14900 Y99.23900 Z91.66447 E0.51448 F2400.00000
G1 X109.23200 Y152.12500 Z91.70067 E1.74550 F2400.00000
G1 X108.85914 Y151.73898 Z91.70104 E0.01771 F2400.00000
G1 X88.96702 Y151.39413 Z91.71466 E0.65654 F2400.00000
G1 X89.87086 Y99.26704 Z91.75034 E1.72045 F2400.00000
G1 X94.55441 Y99.34844 Z91.75354 E0.15458 F2400.00000
G1 X109.76298 Y99.61187 Z91.76395 E0.50196 F2400.00000
G1 X108.85914 Y151.73898 Z91.79964 E1.72045 F2400.00000
G1 X109.23200 Y152.12500 Z91.80000 E0.01771 F2400.00000
G1 X109.11500 Y152.12300 Z91.80000 E0.00377 F2400.00000
; Layers: 1091
G0 X109.11500 Y152.12300 Z91.80000 F2400.00000
G1 X88.45900 Y151.76500 Z91.81414 E0.68175 F2400.00000
G1 X89.37600 Y98.87900 Z91.85034 E1.74550 F2400.00000
G1 X94.33300 Y98.96500 Z91.85373 E0.16361 F2400.00000
G1 X110.03200 Y99.23700 Z91.86447 E0.51814 F2400.00000
G1 X109.11500 Y152.12300 Z91.90067 E1.74550 F2400.00000
G1 X108.74213 Y151.73698 Z91.90104 E0.01771 F2400.00000
G1 X88.84502 Y151.39213 Z91.91466 E0.65670 F2400.00000
G1 X89.74886 Y99.26502 Z91.95034 E1.72045 F2400.00000
G1 X94.32642 Y99.34444 Z91.95347 E0.15108 F2400.00000
G1 X109.64598 Y99.60987 Z91.96395 E0.50562 F2400.00000
G1 X108.74213 Y151.73698 Z91.99963 E1.72045 F2400.00000
G1 X109.11500 Y152.12300 Z92.00000 E0.01771 F2400.00000
G1 X108.99800 Y152.12100 Z92.00000 E0.00377 F2400.00000
; Layers: 1092
G0 X108.99800 Y152.12100 Z92.00000 F2400.00000
G1 X88.33700 Y151.76300 Z92.01414 E0.68192 F2400.00000
G1 X89.25400 Y98.87700 Z92.05033 E1.74550 F2400.00000
G1 X94.10400 Y98.96100 Z92.05365 E0.16007 F2400.00000
G1 X109.91500 Y99.23500 Z92.06447 E0.52184 F2400.00000
G1 X108.99800 Y152.12100 Z92.10067 E1.74550 F2400.00000
G1 X108.62514 Y151.73498 Z92.10104 E0.01771 F2400.00000
G1 X88.72302 Y151.39013 Z92.11466 E0.65687 F2400.00000
G1 X89.62686 Y99.26301 Z92.15033 E1.72045 F2400.00000
G1 X94.09742 Y99.34044 Z92.15339 E0.14755 F2400.00000
G1 X109.52898 Y99.60787 Z92.16395 E0.50932 F2400.00000
G1 X108.62514 Y151.73498 Z92.19963 E1.72045 F2400.00000
G1 X108.99800 Y152.12100 Z92.20000 E0.01771 F2400.00000
G1 X108.88100 Y152.11900 Z92.20000 E0.00377 F2400.00000
; Layers: 1093
G0 X108.88100 Y152.11900 Z92.20000 F2400.00000
G1 X88.21500 Y151.76100 Z92.21414 E0.68208 F2400.00000
G1 X89.13200 Y98.87500 Z92.25034 E1.74550 F2400.00000
G1 X93.87500 Y98.95700 Z92.25358 E0.15654 F2400.00000
G1 X109.79800 Y99.23300 Z92.26448 E0.52554 F2400.00000
G1 X108.88100 Y152.11900 Z92.30067 E1.74550 F2400.00000
G1 X108.50813 Y151.73299 Z92.30104 E0.01771 F2400.00000
G1 X88.60102 Y151.38813 Z92.31466 E0.65703 F2400.00000
G1 X89.50487 Y99.26100 Z92.35034 E1.72045 F2400.00000
G1 X93.86843 Y99.33644 Z92.35332 E0.14402 F2400.00000
G1 X109.41197 Y99.60587 Z92.36396 E0.51301 F2400.00000
G1 X108.50813 Y151.73299 Z92.39963 E1.72045 F2400.00000
G1 X108.88100 Y152.11900 Z92.40000 E0.01771 F2400.00000
G1 X108.76400 Y152.11700 Z92.40000 E0.00377 F2400.00000
; Layers: 1094
G0 X108.76400 Y152.11700 Z92.40000 F2400.00000
G1 X88.09300 Y151.75900 Z92.41414 E0.68225 F2400.00000
G1 X89.01000 Y98.87300 Z92.45033 E1.74550 F2400.00000
G1 X93.64700 Y98.95300 Z92.45351 E0.15304 F2400.00000
G1 X109.68100 Y99.23100 Z92.46448 E0.52920 F2400.00000
G1 X108.76400 Y152.11700 Z92.50067 E1.74550 F2400.00000
G1 X108.39114 Y151.73099 Z92.50104 E0.01771 F2400.00000
G1 X88.47902 Y151.38613 Z92.51466 E0.65720 F2400.00000
G1 X89.38287 Y99.25899 Z92.55033 E1.72045 F2400.00000
G1 X93.64044 Y99.33245 Z92.55325 E0.14052 F2400.00000
G1 X109.29498 Y99.60387 Z92.56396 E0.51668 F2400.00000
G1 X108.39114 Y151.73099 Z92.59963 E1.72045 F2400.00000
G1 X108.76400 Y152.11700 Z92.60000 E0.01771 F2400.00000
G1 X108.64700 Y152.11501 Z92.60000 E0.00377 F2400.00000
; Layers: 1095
G0 X108.64700 Y152.11501 Z92.60000 F2400.00000
G1 X87.97100 Y151.75700 Z92.61415 E0.68241 F2400.00000
G1 X88.88800 Y98.87100 Z92.65034 E1.74550 F2400.00000
G1 X93.41800 Y98.94900 Z92.65344 E0.14951 F2400.00000
G1 X109.56400 Y99.22900 Z92.66449 E0.53290 F2400.00000
G1 X108.64700 Y152.11501 Z92.70067 E1.74550 F2400.00000
G1 X108.27414 Y151.72899 Z92.70104 E0.01771 F2400.00000
G1 X88.35702 Y151.38413 Z92.71467 E0.65736 F2400.00000
G1 X89.26087 Y99.25698 Z92.75034 E1.72046 F2400.00000
G1 X93.41144 Y99.32844 Z92.75318 E0.13699 F2400.00000
G1 X109.17798 Y99.60186 Z92.76397 E0.52037 F2400.00000
G1 X108.27414 Y151.72899 Z92.79964 E1.72045 F2400.00000
G1 X108.64700 Y152.11501 Z92.80000 E0.01771 F2400.00000
G1 X108.53000 Y152.11301 Z92.80000 E0.00377 F2400.00000
; Layers: 1096
G0 X108.53000 Y152.11301 Z92.80000 F2400.00000
G1 X87.84900 Y151.75500 Z92.81415 E0.68258 F2400.00000
G1 X88.76600 Y98.86900 Z92.85034 E1.74550 F2400.00000
G1 X93.18900 Y98.94500 Z92.85336 E0.14598 F2400.00000
G1 X109.44700 Y99.22700 Z92.86449 E0.53659 F2400.00000
G1 X108.53000 Y152.11301 Z92.90067 E1.74550 F2400.00000
G1 X108.15713 Y151.72700 Z92.90104 E0.01771 F2400.00000
G1 X88.23502 Y151.38213 Z92.91467 E0.65753 F2400.00000
G1 X89.13886 Y99.25497 Z92.95034 E1.72046 F2400.00000
G1 X93.18245 Y99.32444 Z92.95310 E0.13346 F2400.00000
G1 X109.06098 Y99.59986 Z92.96397 E0.52407 F2400.00000
G1 X108.15713 Y151.72700 Z92.99963 E1.72045 F2400.00000
G1 X108.53000 Y152.11301 Z93.00000 E0.01771 F2400.00000
G1 X108.41300 Y152.11099 Z93.00000 E0.00377 F2400.00000
; Layers: 1097
G0 X108.41300 Y152.11099 Z93.00000 F2400.00000
G1 X87.72600 Y151.75200 Z93.01415 E0.68277 F2400.00000
G1 X88.64400 Y98.86600 Z93.05033 E1.74550 F2400.00000
G1 X92.96100 Y98.94100 Z93.05329 E0.14248 F2400.00000
G1 X109.33000 Y99.22500 Z93.06449 E0.54026 F2400.00000
G1 X108.41300 Y152.11099 Z93.10067 E1.74550 F2400.00000
G1 X108.04014 Y151.72496 Z93.10104 E0.01771 F2400.00000
G1 X88.11203 Y151.37914 Z93.11467 E0.65773 F2400.00000
G1 X89.01685 Y99.25203 Z93.15033 E1.72045 F2400.00000
G1 X92.95441 Y99.32044 Z93.15303 E0.12996 F2400.00000
G1 X108.94398 Y99.59786 Z93.16397 E0.52774 F2400.00000
G1 X108.04014 Y151.72496 Z93.19963 E1.72045 F2400.00000
G1 X108.41300 Y152.11099 Z93.20000 E0.01771 F2400.00000
G1 X108.29600 Y152.10899 Z93.20000 E0.00377 F2400.00000
; Layers: 1098
G0 X108.29600 Y152.10899 Z93.20000 F2400.00000
G1 X87.60400 Y151.75000 Z93.21416 E0.68294 F2400.00000
G1 X88.52200 Y98.86400 Z93.25034 E1.74550 F2400.00000
G1 X92.73200 Y98.93700 Z93.25322 E0.13895 F2400.00000
G1 X109.21300 Y99.22300 Z93.26449 E0.54395 F2400.00000
G1 X108.29600 Y152.10899 Z93.30067 E1.74550 F2400.00000
G1 X107.92313 Y151.72297 Z93.30104 E0.01771 F2400.00000
G1 X87.99003 Y151.37714 Z93.31468 E0.65789 F2400.00000
G1 X88.89486 Y99.25002 Z93.35034 E1.72045 F2400.00000
G1 X92.72542 Y99.31644 Z93.35296 E0.12643 F2400.00000
G1 X108.82698 Y99.59586 Z93.36397 E0.53143 F2400.00000
G1 X107.92313 Y151.72297 Z93.39963 E1.72045 F2400.00000
G1 X108.29600 Y152.10899 Z93.40000 E0.01771 F2400.00000
G1 X108.17900 Y152.10699 Z93.40000 E0.00377 F2400.00000
; Layers: 1099
G0 X108.17900 Y152.10699 Z93.40000 F2400.00000
G1 X87.48200 Y151.74800 Z93.41416 E0.68310 F2400.00000
G1 X88.40000 Y98.86200 Z93.45033 E1.74550 F2400.00000
G1 X92.50300 Y98.93300 Z93.45314 E0.13542 F2400.00000
G1 X109.09600 Y99.22100 Z93.46449 E0.54765 F2400.00000
G1 X108.17900 Y152.10699 Z93.50067 E1.74550 F2400.00000
G1 X107.80614 Y151.72097 Z93.50104 E0.01771 F2400.00000
G1 X87.86803 Y151.37514 Z93.51468 E0.65806 F2400.00000
G1 X88.77286 Y99.24801 Z93.55033 E1.72045 F2400.00000
G1 X92.49642 Y99.31244 Z93.55288 E0.12290 F2400.00000
G1 X108.70998 Y99.59386 Z93.56397 E0.53513 F2400.00000
G1 X107.80614 Y151.72097 Z93.59963 E1.72045 F2400.00000
G1 X108.17900 Y152.10699 Z93.60000 E0.01771 F2400.00000
G1 X108.06200 Y152.10500 Z93.60000 E0.00377 F2400.00000
; Layers: 1100
G0 X108.06200 Y152.10500 Z93.60000 F2400.00000
G1 X87.36000 Y151.74600 Z93.61416 E0.68327 F2400.00000
G1 X88.27800 Y98.86000 Z93.65034 E1.74550 F2400.00000
G1 X92.27500 Y98.92900 Z93.65307 E0.13192 F2400.00000
G1 X108.97900 Y99.21900 Z93.66450 E0.55132 F2400.00000
G1 X108.06200 Y152.10500 Z93.70067 E1.74550 F2400.00000
G1 X107.68913 Y151.71897 Z93.70104 E0.01771 F2400.00000
G1 X87.74603 Y151.37314 Z93.71468 E0.65822 F2400.00000
G1 X88.65086 Y99.24599 Z93.75034 E1.72046 F2400.00000
G1 X92.26843 Y99.30844 Z93.75281 E0.11940 F2400.00000
G1 X108.59297 Y99.59186 Z93.76398 E0.53879 F2400.00000
G1 X107.68913 Y151.71897 Z93.79964 E1.72045 F2400.00000
G1 X108.06200 Y152.10500 Z93.80000 E0.01771 F2400.00000
G1 X107.94500 Y152.10300 Z93.80000 E0.00377 F2400.00000
; Layers: 1101
G0 X107.94500 Y152.10300 Z93.80000 F2400.00000
G1 X87.23800 Y151.74400 Z93.81416 E0.68343 F2400.00000
G1 X88.15500 Y98.85800 Z93.85034 E1.74550 F2400.00000
G1 X92.04600 Y98.92500 Z93.85300 E0.12842 F2400.00000
G1 X108.86200 Y99.21700 Z93.86450 E0.55501 F2400.00000
G1 X107.94500 Y152.10300 Z93.90067 E1.74550 F2400.00000
G1 X107.57214 Y151.71698 Z93.90104 E0.01771 F2400.00000
G1 X87.62402 Y151.37114 Z93.91468 E0.65839 F2400.00000
G1 X88.52786 Y99.24398 Z93.95034 E1.72046 F2400.00000
G1 X92.03944 Y99.30445 Z93.95274 E0.11590 F2400.00000
G1 X108.47598 Y99.58986 Z93.96398 E0.54249 F2400.00000
G1 X107.57214 Y151.71698 Z93.99963 E1.72045 F2400.00000
G1 X107.94500 Y152.10300 Z94.00000 E0.01771 F2400.00000
G1 X107.82800 Y152.10100 Z94.00000 E0.00377 F2400.00000
; Layers: 1102
G0 X107.82800 Y152.10100 Z94.00000 F2400.00000
G1 X87.11600 Y151.74200 Z94.01416 E0.68360 F2400.00000
G1 X88.03300 Y98.85600 Z94.05033 E1.74550 F2400.00000
G1 X91.81700 Y98.92100 Z94.05292 E0.12489 F2400.00000
G1 X108.74500 Y99.21500 Z94.06450 E0.55871 F2400.00000
G1 X107.82800 Y152.10100 Z94.10067 E1.74550 F2400.00000
G1 X107.45514 Y151.71498 Z94.10103 E0.01771 F2400.00000
G1 X87.50202 Y151.36914 Z94.11468 E0.65855 F2400.00000
G1 X88.40586 Y99.24196 Z94.15033 E1.72046 F2400.00000
G1 X91.81045 Y99.30044 Z94.15266 E0.11237 F2400.00000
G1 X108.35898 Y99.58785 Z94.16398 E0.54618 F2400.00000
G1 X107.45514 Y151.71498 Z94.19963 E1.72045 F2400.00000
G1 X107.82800 Y152.10100 Z94.20000 E0.01771 F2400.00000
G1 X107.71100 Y152.09900 Z94.20000 E0.00377 F2400.00000
; Layers: 1103
G0 X107.71100 Y152.09900 Z94.20000 F2400.00000
G1 X86.99400 Y151.74001 Z94.21417 E0.68376 F2400.00000
G1 X87.91100 Y98.85400 Z94.25034 E1.74550 F2400.00000
G1 X91.58900 Y98.91800 Z94.25285 E0.12139 F2400.00000
G1 X108.62800 Y99.21300 Z94.26450 E0.56237 F2400.00000
G1 X107.71100 Y152.09900 Z94.30067 E1.74550 F2400.00000
G1 X107.33813 Y151.71298 Z94.30104 E0.01771 F2400.00000
G1 X87.38003 Y151.36714 Z94.31469 E0.65872 F2400.00000
G1 X88.28387 Y99.24004 Z94.35034 E1.72045 F2400.00000
G1 X91.58241 Y99.29744 Z94.35259 E0.10887 F2400.00000
G1 X108.24198 Y99.58587 Z94.36399 E0.54985 F2400.00000
G1 X107.33813 Y151.71298 Z94.39963 E1.72045 F2400.00000
G1 X107.71100 Y152.09900 Z94.40000 E0.01771 F2400.00000
G1 X107.59400 Y152.09700 Z94.40000 E0.00377 F2400.00000
; Layers: 1104
G0 X107.59400 Y152.09700 Z94.40000 F2400.00000
G1 X86.87200 Y151.73801 Z94.41417 E0.68393 F2400.00000
G1 X87.78900 Y98.85200 Z94.45033 E1.74550 F2400.00000
G1 X91.36000 Y98.91400 Z94.45278 E0.11786 F2400.00000
G1 X108.51100 Y99.21100 Z94.46450 E0.56607 F2400.00000
G1 X107.59400 Y152.09700 Z94.50067 E1.74550 F2400.00000
G1 X107.22114 Y151.71098 Z94.50104 E0.01771 F2400.00000
G1 X87.25802 Y151.36514 Z94.51469 E0.65888 F2400.00000
G1 X88.16187 Y99.23803 Z94.55033 E1.72045 F2400.00000
G1 X91.35342 Y99.29344 Z94.55252 E0.10534 F2400.00000
G1 X108.12498 Y99.58387 Z94.56399 E0.55354 F2400.00000
G1 X107.22114 Y151.71098 Z94.59963 E1.72045 F2400.00000
G1 X107.59400 Y152.09700 Z94.60000 E0.01771 F2400.00000
G1 X107.47700 Y152.09500 Z94.60000 E0.00377 F2400.00000
; Layers: 1105
G0 X107.47700 Y152.09500 Z94.60000 F2400.00000
G1 X86.75000 Y151.73500 Z94.61418 E0.68409 F2400.00000
G1 X87.66700 Y98.84900 Z94.65034 E1.74550 F2400.00000
G1 X91.13100 Y98.91000 Z94.65271 E0.11433 F2400.00000
G1 X108.39400 Y99.20900 Z94.66451 E0.56976 F2400.00000
G1 X107.47700 Y152.09500 Z94.70067 E1.74550 F2400.00000
G1 X107.10413 Y151.70897 Z94.70104 E0.01771 F2400.00000
G1 X87.13602 Y151.36215 Z94.71469 E0.65905 F2400.00000
G1 X88.03986 Y99.23512 Z94.75034 E1.72045 F2400.00000
G1 X91.12437 Y99.28945 Z94.75245 E0.10180 F2400.00000
G1 X108.00797 Y99.58187 Z94.76399 E0.55724 F2400.00000
G1 X107.10413 Y151.70897 Z94.79964 E1.72045 F2400.00000
G1 X107.47700 Y152.09500 Z94.80000 E0.01771 F2400.00000
G1 X107.36000 Y152.09300 Z94.80000 E0.00377 F2400.00000
; Layers: 1106
G0 X107.36000 Y152.09300 Z94.80000 F2400.00000
G1 X86.62800 Y151.73300 Z94.81418 E0.68426 F2400.00000
G1 X87.54500 Y98.84700 Z94.85034 E1.74550 F2400.00000
G1 X90.90300 Y98.90600 Z94.85263 E0.11083 F2400.00000
G1 X108.27700 Y99.20700 Z94.86451 E0.57343 F2400.00000
G1 X107.36000 Y152.09300 Z94.90067 E1.74550 F2400.00000
G1 X106.98714 Y151.70697 Z94.90104 E0.01771 F2400.00000
G1 X87.01402 Y151.36015 Z94.91469 E0.65921 F2400.00000
G1 X87.91786 Y99.23311 Z94.95034 E1.72045 F2400.00000
G1 X90.89638 Y99.28544 Z94.95237 E0.09831 F2400.00000
G1 X107.89098 Y99.57987 Z94.96399 E0.56091 F2400.00000
G1 X106.98714 Y151.70697 Z94.99963 E1.72045 F2400.00000
G1 X107.36000 Y152.09300 Z95.00000 E0.01771 F2400.00000
G1 X107.24200 Y152.09100 Z95.00000 E0.00380 F2400.00000
; Layers: 1107
G0 X107.24200 Y152.09100 Z95.00000 F2400.00000
G1 X86.50600 Y151.73100 Z95.01417 E0.68439 F2400.00000
G1 X87.42300 Y98.84500 Z95.05033 E1.74550 F2400.00000
G1 X90.67400 Y98.90200 Z95.05255 E0.10730 F2400.00000
G1 X108.16000 Y99.20500 Z95.06451 E0.57712 F2400.00000
G1 X107.24200 Y152.09100 Z95.10067 E1.74550 F2400.00000
G1 X106.86914 Y151.70497 Z95.10103 E0.01771 F2400.00000
G1 X86.89202 Y151.35815 Z95.11469 E0.65934 F2400.00000
G1 X87.79586 Y99.23110 Z95.15033 E1.72045 F2400.00000
G1 X90.66739 Y99.28144 Z95.15230 E0.09478 F2400.00000
G1 X107.77397 Y99.57787 Z95.16399 E0.56460 F2400.00000
G1 X106.86914 Y151.70497 Z95.19963 E1.72045 F2400.00000
G1 X107.24200 Y152.09100 Z95.20000 E0.01771 F2400.00000
G1 X107.12500 Y152.08900 Z95.20000 E0.00377 F2400.00000
; Layers: 1108
G0 X107.12500 Y152.08900 Z95.20000 F2400.00000
G1 X86.38400 Y151.72900 Z95.21418 E0.68456 F2400.00000
G1 X87.30100 Y98.84300 Z95.25034 E1.74550 F2400.00000
G1 X90.44500 Y98.89800 Z95.25249 E0.10377 F2400.00000
G1 X108.04300 Y99.20300 Z95.26452 E0.58082 F2400.00000
G1 X107.12500 Y152.08900 Z95.30067 E1.74550 F2400.00000
G1 X106.75214 Y151.70298 Z95.30104 E0.01771 F2400.00000
G1 X86.77002 Y151.35615 Z95.31470 E0.65951 F2400.00000
G1 X87.67387 Y99.22908 Z95.35034 E1.72045 F2400.00000
G1 X90.43839 Y99.27745 Z95.35223 E0.09124 F2400.00000
G1 X107.65697 Y99.57587 Z95.36400 E0.56830 F2400.00000
G1 X106.75214 Y151.70298 Z95.39963 E1.72045 F2400.00000
G1 X107.12500 Y152.08900 Z95.40000 E0.01771 F2400.00000
G1 X107.00800 Y152.08701 Z95.40000 E0.00377 F2400.00000
; Layers: 1109
G0 X107.00800 Y152.08701 Z95.40000 F2400.00000
G1 X86.26200 Y151.72701 Z95.41418 E0.68472 F2400.00000
G1 X87.17900 Y98.84100 Z95.45033 E1.74550 F2400.00000
G1 X90.21700 Y98.89400 Z95.45241 E0.10027 F2400.00000
G1 X107.92600 Y99.20100 Z95.46452 E0.58448 F2400.00000
G1 X107.00800 Y152.08701 Z95.50067 E1.74550 F2400.00000
G1 X106.63515 Y151.70098 Z95.50104 E0.01771 F2400.00000
G1 X86.64802 Y151.35415 Z95.51470 E0.65967 F2400.00000
G1 X87.55186 Y99.22707 Z95.55033 E1.72045 F2400.00000
G1 X90.21040 Y99.27344 Z95.55215 E0.08775 F2400.00000
G1 X107.53997 Y99.57386 Z95.56400 E0.57196 F2400.00000
G1 X106.63515 Y151.70098 Z95.59963 E1.72045 F2400.00000
G1 X107.00800 Y152.08701 Z95.60000 E0.01771 F2400.00000
G1 X106.89100 Y152.08501 Z95.60000 E0.00377 F2400.00000
; Layers: 1110
G0 X106.89100 Y152.08501 Z95.60000 F2400.00000
G1 X86.13900 Y151.72501 Z95.61419 E0.68492 F2400.00000
G1 X87.05700 Y98.83900 Z95.65034 E1.74550 F2400.00000
G1 X89.98800 Y98.89000 Z95.65234 E0.09674 F2400.00000
G1 X107.80900 Y99.19900 Z95.66452 E0.58818 F2400.00000
G1 X106.89100 Y152.08501 Z95.70067 E1.74550 F2400.00000
G1 X106.51814 Y151.69898 Z95.70104 E0.01771 F2400.00000
G1 X86.52503 Y151.35215 Z95.71471 E0.65987 F2400.00000
G1 X87.42986 Y99.22504 Z95.75034 E1.72045 F2400.00000
G1 X89.98141 Y99.26944 Z95.75208 E0.08421 F2400.00000
G1 X107.42297 Y99.57186 Z95.76400 E0.57566 F2400.00000
G1 X106.51814 Y151.69898 Z95.79964 E1.72045 F2400.00000
G1 X106.89100 Y152.08501 Z95.80000 E0.01771 F2400.00000
G1 X106.77400 Y152.08299 Z95.80000 E0.00377 F2400.00000
; Layers: 1111
G0 X106.77400 Y152.08299 Z95.80000 F2400.00000
G1 X86.01700 Y151.72301 Z95.81419 E0.68508 F2400.00000
G1 X86.93500 Y98.83700 Z95.85034 E1.74550 F2400.00000
G1 X89.75900 Y98.88600 Z95.85227 E0.09321 F2400.00000
G1 X107.69200 Y99.19700 Z95.86452 E0.59188 F2400.00000
G1 X106.77400 Y152.08299 Z95.90067 E1.74550 F2400.00000
G1 X106.40115 Y151.69697 Z95.90104 E0.01771 F2400.00000
G1 X86.40303 Y151.35014 Z95.91471 E0.66004 F2400.00000
G1 X87.30785 Y99.22303 Z95.95034 E1.72045 F2400.00000
G1 X89.75242 Y99.26544 Z95.95201 E0.08068 F2400.00000
G1 X107.30597 Y99.56986 Z95.96400 E0.57935 F2400.00000
G1 X106.40115 Y151.69697 Z95.99963 E1.72045 F2400.00000
G1 X106.77400 Y152.08299 Z96.00000 E0.01771 F2400.00000
G1 X106.65700 Y152.08099 Z96.00000 E0.00377 F2400.00000
; Layers: 1112
G0 X106.65700 Y152.08099 Z96.00000 F2400.00000
G1 X85.89500 Y151.72099 Z96.01419 E0.68525 F2400.00000
G1 X86.81300 Y98.83500 Z96.05033 E1.74550 F2400.00000
G1 X89.53100 Y98.88200 Z96.05219 E0.08971 F2400.00000
G1 X107.57500 Y99.19500 Z96.06452 E0.59554 F2400.00000
G1 X106.65700 Y152.08099 Z96.10067 E1.74550 F2400.00000
G1 X106.28414 Y151.69497 Z96.10103 E0.01771 F2400.00000
G1 X86.28103 Y151.34813 Z96.11471 E0.66020 F2400.00000
G1 X87.18586 Y99.22100 Z96.15033 E1.72045 F2400.00000
G1 X89.52443 Y99.26145 Z96.15193 E0.07718 F2400.00000
G1 X107.18897 Y99.56786 Z96.16400 E0.58302 F2400.00000
G1 X106.28414 Y151.69497 Z96.19963 E1.72045 F2400.00000
G1 X106.65700 Y152.08099 Z96.20000 E0.01771 F2400.00000
G1 X106.54000 Y152.07899 Z96.20000 E0.00377 F2400.00000
; Layers: 1113
G0 X106.54000 Y152.07899 Z96.20000 F2400.00000
G1 X85.77300 Y151.71899 Z96.21419 E0.68541 F2400.00000
G1 X86.69100 Y98.83300 Z96.25034 E1.74550 F2400.00000
G1 X89.30200 Y98.87800 Z96.25212 E0.08618 F2400.00000
G1 X107.45800 Y99.19300 Z96.26453 E0.59924 F2400.00000
G1 X106.54000 Y152.07899 Z96.30067 E1.74550 F2400.00000
G1 X106.16714 Y151.69297 Z96.30104 E0.01771 F2400.00000
G1 X86.15903 Y151.34613 Z96.31471 E0.66037 F2400.00000
G1 X87.06386 Y99.21898 Z96.35034 E1.72046 F2400.00000
G1 X89.29544 Y99.25744 Z96.35186 E0.07365 F2400.00000
G1 X107.07197 Y99.56586 Z96.36401 E0.58671 F2400.00000
G1 X106.16714 Y151.69297 Z96.39963 E1.72045 F2400.00000
G1 X106.54000 Y152.07899 Z96.40000 E0.01771 F2400.00000
G1 X106.42300 Y152.07700 Z96.40000 E0.00377 F2400.00000
; Layers: 1114
G0 X106.42300 Y152.07700 Z96.40000 F2400.00000
G1 X85.65100 Y151.71600 Z96.41419 E0.68558 F2400.00000
G1 X86.56800 Y98.83000 Z96.45033 E1.74550 F2400.00000
G1 X89.07300 Y98.87400 Z96.45205 E0.08268 F2400.00000
G1 X107.34100 Y99.19100 Z96.46453 E0.60294 F2400.00000
G1 X106.42300 Y152.07700 Z96.50067 E1.74550 F2400.00000
G1 X106.05014 Y151.69096 Z96.50104 E0.01771 F2400.00000
G1 X86.03702 Y151.34315 Z96.51471 E0.66053 F2400.00000
G1 X86.94086 Y99.21611 Z96.55033 E1.72045 F2400.00000
G1 X89.06637 Y99.25344 Z96.55179 E0.07015 F2400.00000
G1 X106.95497 Y99.56386 Z96.56401 E0.59041 F2400.00000
G1 X106.05014 Y151.69096 Z96.59963 E1.72045 F2400.00000
G1 X106.42300 Y152.07700 Z96.60000 E0.01771 F2400.00000
G1 X106.30600 Y152.07500 Z96.60000 E0.00377 F2400.00000
; Layers: 1115
G0 X106.30600 Y152.07500 Z96.60000 F2400.00000
G1 X85.52900 Y151.71400 Z96.61420 E0.68574 F2400.00000
G1 X86.44600 Y98.82800 Z96.65034 E1.74550 F2400.00000
G1 X88.84500 Y98.87000 Z96.65198 E0.07918 F2400.00000
G1 X107.22300 Y99.18900 Z96.66454 E0.60657 F2400.00000
G1 X106.30600 Y152.07500 Z96.70067 E1.74550 F2400.00000
G1 X105.93314 Y151.68896 Z96.70104 E0.01771 F2400.00000
G1 X85.91502 Y151.34115 Z96.71472 E0.66070 F2400.00000
G1 X86.81886 Y99.21409 Z96.75034 E1.72045 F2400.00000
G1 X88.83839 Y99.24945 Z96.75172 E0.06665 F2400.00000
G1 X106.83698 Y99.56186 Z96.76402 E0.59404 F2400.00000
G1 X105.93314 Y151.68896 Z96.79964 E1.72045 F2400.00000
G1 X106.30600 Y152.07500 Z96.80000 E0.01771 F2400.00000
G1 X106.18900 Y152.07300 Z96.80000 E0.00377 F2400.00000
; Layers: 1116
G0 X106.18900 Y152.07300 Z96.80000 F2400.00000
G1 X85.40700 Y151.71201 Z96.81420 E0.68591 F2400.00000
G1 X86.32400 Y98.82600 Z96.85034 E1.74550 F2400.00000
G1 X88.61600 Y98.86600 Z96.85190 E0.07565 F2400.00000
G1 X107.10600 Y99.18700 Z96.86453 E0.61026 F2400.00000
G1 X106.18900 Y152.07300 Z96.90067 E1.74550 F2400.00000
G1 X105.81614 Y151.68696 Z96.90104 E0.01771 F2400.00000
G1 X85.79302 Y151.33915 Z96.91472 E0.66086 F2400.00000
G1 X86.69686 Y99.21206 Z96.95034 E1.72045 F2400.00000
G1 X88.60939 Y99.24544 Z96.95164 E0.06312 F2400.00000
G1 X106.71998 Y99.55985 Z96.96402 E0.59774 F2400.00000
G1 X105.81614 Y151.68696 Z96.99963 E1.72045 F2400.00000
G1 X106.18900 Y152.07300 Z97.00000 E0.01771 F2400.00000
G1 X106.07200 Y152.07100 Z97.00000 E0.00377 F2400.00000
; Layers: 1117
G0 X106.07200 Y152.07100 Z97.00000 F2400.00000
G1 X85.28500 Y151.71001 Z97.01420 E0.68607 F2400.00000
G1 X86.20200 Y98.82400 Z97.05033 E1.74550 F2400.00000
G1 X88.38700 Y98.86200 Z97.05182 E0.07212 F2400.00000
G1 X106.98900 Y99.18500 Z97.06453 E0.61396 F2400.00000
G1 X106.07200 Y152.07100 Z97.10067 E1.74550 F2400.00000
G1 X105.69914 Y151.68497 Z97.10103 E0.01771 F2400.00000
G1 X85.67103 Y151.33715 Z97.11472 E0.66103 F2400.00000
G1 X86.57487 Y99.21004 Z97.15033 E1.72045 F2400.00000
G1 X88.38041 Y99.24144 Z97.15157 E0.05959 F2400.00000
G1 X106.60298 Y99.55785 Z97.16402 E0.60144 F2400.00000
G1 X105.69914 Y151.68497 Z97.19963 E1.72045 F2400.00000
G1 X106.07200 Y152.07100 Z97.20000 E0.01771 F2400.00000
G1 X105.95500 Y152.06900 Z97.20000 E0.00377 F2400.00000
; Layers: 1118
G0 X105.95500 Y152.06900 Z97.20000 F2400.00000
G1 X85.16300 Y151.70799 Z97.21421 E0.68624 F2400.00000
G1 X86.08000 Y98.82200 Z97.25034 E1.74550 F2400.00000
G1 X88.15900 Y98.85800 Z97.25176 E0.06862 F2400.00000
G1 X106.87200 Y99.18300 Z97.26454 E0.61762 F2400.00000
G1 X105.95500 Y152.06900 Z97.30067 E1.74550 F2400.00000
G1 X105.58214 Y151.68297 Z97.30104 E0.01771 F2400.00000
G1 X85.54902 Y151.33514 Z97.31472 E0.66119 F2400.00000
G1 X86.45287 Y99.20801 Z97.35034 E1.72045 F2400.00000
G1 X88.15242 Y99.23744 Z97.35150 E0.05609 F2400.00000
G1 X106.48598 Y99.55585 Z97.36402 E0.60510 F2400.00000
G1 X105.58214 Y151.68297 Z97.39963 E1.72045 F2400.00000
G1 X105.95500 Y152.06900 Z97.40000 E0.01771 F2400.00000
G1 X105.83800 Y152.06700 Z97.40000 E0.00377 F2400.00000
; Layers: 1119
G0 X105.83800 Y152.06700 Z97.40000 F2400.00000
G1 X85.04100 Y151.70599 Z97.41421 E0.68640 F2400.00000
G1 X85.95800 Y98.82000 Z97.45033 E1.74550 F2400.00000
G1 X87.93000 Y98.85400 Z97.45168 E0.06509 F2400.00000
G1 X106.75500 Y99.18100 Z97.46454 E0.62132 F2400.00000
G1 X105.83800 Y152.06700 Z97.50067 E1.74550 F2400.00000
G1 X105.46513 Y151.68097 Z97.50104 E0.01771 F2400.00000
G1 X85.42702 Y151.33314 Z97.51472 E0.66136 F2400.00000
G1 X86.33086 Y99.20598 Z97.55033 E1.72046 F2400.00000
G1 X87.92343 Y99.23344 Z97.55142 E0.05256 F2400.00000
G1 X106.36898 Y99.55385 Z97.56402 E0.60879 F2400.00000
G1 X105.46513 Y151.68097 Z97.59963 E1.72045 F2400.00000
G1 X105.83800 Y152.06700 Z97.60000 E0.01771 F2400.00000
G1 X105.72100 Y152.06500 Z97.60000 E0.00377 F2400.00000
; Layers: 1120
G0 X105.72100 Y152.06500 Z97.60000 F2400.00000
G1 X84.91900 Y151.70399 Z97.61421 E0.68657 F2400.00000
G1 X85.83600 Y98.81800 Z97.65034 E1.74550 F2400.00000
G1 X87.70100 Y98.85000 Z97.65161 E0.06155 F2400.00000
G1 X106.63800 Y99.17900 Z97.66455 E0.62502 F2400.00000
G1 X105.72100 Y152.06500 Z97.70067 E1.74550 F2400.00000
G1 X105.34814 Y151.67897 Z97.70104 E0.01771 F2400.00000
G1 X85.30502 Y151.33114 Z97.71473 E0.66152 F2400.00000
G1 X86.20886 Y99.20395 Z97.75034 E1.72046 F2400.00000
G1 X87.69445 Y99.22944 Z97.75135 E0.04903 F2400.00000
G1 X106.25198 Y99.55185 Z97.76403 E0.61249 F2400.00000
G1 X105.34814 Y151.67897 Z97.79964 E1.72045 F2400.00000
G1 X105.72100 Y152.06500 Z97.80000 E0.01771 F2400.00000
G1 X105.60400 Y152.06300 Z97.80000 E0.00377 F2400.00000
; Layers: 1121
G0 X105.60400 Y152.06300 Z97.80000 F2400.00000
G1 X84.79700 Y151.70200 Z97.81421 E0.68673 F2400.00000
G1 X85.71400 Y98.81600 Z97.85034 E1.74550 F2400.00000
G1 X87.47300 Y98.84600 Z97.85154 E0.05806 F2400.00000
G1 X106.52100 Y99.17700 Z97.86455 E0.62868 F2400.00000
G1 X105.60400 Y152.06300 Z97.90067 E1.74550 F2400.00000
G1 X105.23113 Y151.67698 Z97.90104 E0.01771 F2400.00000
G1 X85.18302 Y151.32914 Z97.91473 E0.66169 F2400.00000
G1 X86.08686 Y99.20192 Z97.95034 E1.72046 F2400.00000
G1 X87.46647 Y99.22544 Z97.95128 E0.04553 F2400.00000
G1 X106.13498 Y99.54985 Z97.96403 E0.61615 F2400.00000
G1 X105.23113 Y151.67698 Z97.99963 E1.72045 F2400.00000
G1 X105.60400 Y152.06300 Z98.00000 E0.01771 F2400.00000
G1 X105.48700 Y152.06000 Z98.00000 E0.00377 F2400.00000
; Layers: 1122
G0 X105.48700 Y152.06000 Z98.00000 F2400.00000
G1 X84.67500 Y151.69901 Z98.01421 E0.68690 F2400.00000
G1 X85.59200 Y98.81400 Z98.05033 E1.74547 F2400.00000
G1 X87.24400 Y98.84200 Z98.05146 E0.05452 F2400.00000
G1 X106.40400 Y99.17400 Z98.06455 E0.63237 F2400.00000
G1 X105.48700 Y152.06000 Z98.10067 E1.74550 F2400.00000
G1 X105.11414 Y151.67397 Z98.10103 E0.01771 F2400.00000
G1 X85.06103 Y151.32614 Z98.11473 E0.66185 F2400.00000
G1 X85.96487 Y99.19988 Z98.15033 E1.72043 F2400.00000
G1 X87.23750 Y99.22145 Z98.15120 E0.04200 F2400.00000
G1 X106.01798 Y99.54687 Z98.16403 E0.61985 F2400.00000
G1 X105.11414 Y151.67397 Z98.19963 E1.72045 F2400.00000
G1 X105.48700 Y152.06000 Z98.20000 E0.01771 F2400.00000
G1 X105.37000 Y152.05800 Z98.20000 E0.00377 F2400.00000
; Layers: 1123
G0 X105.37000 Y152.05800 Z98.20000 F2400.00000
G1 X84.55200 Y151.69701 Z98.21422 E0.68710 F2400.00000
G1 X85.47000 Y98.81100 Z98.25034 E1.74550 F2400.00000
G1 X87.01500 Y98.83800 Z98.25139 E0.05099 F2400.00000
G1 X106.28700 Y99.17200 Z98.26455 E0.63607 F2400.00000
G1 X105.37000 Y152.05800 Z98.30067 E1.74550 F2400.00000
G1 X104.99714 Y151.67198 Z98.30104 E0.01771 F2400.00000
G1 X84.93803 Y151.32414 Z98.31474 E0.66205 F2400.00000
G1 X85.84286 Y99.19707 Z98.35034 E1.72045 F2400.00000
G1 X87.00840 Y99.21744 Z98.35113 E0.03847 F2400.00000
G1 X105.90098 Y99.54486 Z98.36404 E0.62355 F2400.00000
G1 X104.99714 Y151.67198 Z98.39964 E1.72045 F2400.00000
G1 X105.37000 Y152.05800 Z98.40000 E0.01771 F2400.00000
G1 X105.25300 Y152.05600 Z98.40000 E0.00377 F2400.00000
; Layers: 1124
G0 X105.25300 Y152.05600 Z98.40000 F2400.00000
G1 X84.43000 Y151.69501 Z98.41422 E0.68726 F2400.00000
G1 X85.34800 Y98.80900 Z98.45033 E1.74550 F2400.00000
G1 X86.78700 Y98.83400 Z98.45132 E0.04749 F2400.00000
G1 X106.17000 Y99.17000 Z98.46455 E0.63974 F2400.00000
G1 X105.25300 Y152.05600 Z98.50067 E1.74550 F2400.00000
G1 X104.88013 Y151.66998 Z98.50103 E0.01771 F2400.00000
G1 X84.81603 Y151.32214 Z98.51474 E0.66222 F2400.00000
G1 X85.72086 Y99.19503 Z98.55033 E1.72045 F2400.00000
G1 X86.78042 Y99.21344 Z98.55106 E0.03497 F2400.00000
G1 X105.78398 Y99.54286 Z98.56403 E0.62721 F2400.00000
G1 X104.88013 Y151.66998 Z98.59963 E1.72045 F2400.00000
G1 X105.25300 Y152.05600 Z98.60000 E0.01771 F2400.00000
G1 X105.13600 Y152.05400 Z98.60000 E0.00377 F2400.00000
; Layers: 1125
G0 X105.13600 Y152.05400 Z98.60000 F2400.00000
G1 X84.30800 Y151.69299 Z98.61423 E0.68743 F2400.00000
G1 X85.22600 Y98.80700 Z98.65034 E1.74550 F2400.00000
G1 X86.55800 Y98.83000 Z98.65125 E0.04396 F2400.00000
G1 X106.05300 Y99.16800 Z98.66456 E0.64343 F2400.00000
G1 X105.13600 Y152.05400 Z98.70067 E1.74550 F2400.00000
G1 X104.76314 Y151.66798 Z98.70104 E0.01771 F2400.00000
G1 X84.69403 Y151.32013 Z98.71474 E0.66238 F2400.00000
G1 X85.59885 Y99.19299 Z98.75034 E1.72045 F2400.00000
G1 X86.55143 Y99.20945 Z98.75099 E0.03144 F2400.00000
G1 X105.66698 Y99.54086 Z98.76404 E0.63091 F2400.00000
G1 X104.76314 Y151.66798 Z98.79964 E1.72045 F2400.00000
G1 X105.13600 Y152.05400 Z98.80000 E0.01771 F2400.00000
G1 X105.01900 Y152.05200 Z98.80000 E0.00377 F2400.00000
; Layers: 1126
G0 X105.01900 Y152.05200 Z98.80000 F2400.00000
G1 X84.18600 Y151.69099 Z98.81422 E0.68759 F2400.00000
G1 X85.10400 Y98.80500 Z98.85034 E1.74550 F2400.00000
G1 X86.32900 Y98.82600 Z98.85117 E0.04043 F2400.00000
G1 X105.93600 Y99.16600 Z98.86456 E0.64713 F2400.00000
G1 X105.01900 Y152.05200 Z98.90067 E1.74550 F2400.00000
G1 X104.64613 Y151.66598 Z98.90104 E0.01771 F2400.00000
G1 X84.57203 Y151.31813 Z98.91474 E0.66255 F2400.00000
G1 X85.47685 Y99.19095 Z98.95034 E1.72046 F2400.00000
G1 X86.32246 Y99.20544 Z98.95091 E0.02791 F2400.00000
G1 X105.54997 Y99.53886 Z98.96404 E0.63460 F2400.00000
G1 X104.64613 Y151.66598 Z98.99963 E1.72045 F2400.00000
G1 X105.01900 Y152.05200 Z99.00000 E0.01771 F2400.00000
G1 X104.90200 Y152.05000 Z99.00000 E0.00377 F2400.00000
; Layers: 1127
G0 X104.90200 Y152.05000 Z99.00000 F2400.00000
G1 X84.06400 Y151.68900 Z99.01422 E0.68776 F2400.00000
G1 X84.98100 Y98.80300 Z99.05033 E1.74550 F2400.00000
G1 X86.10100 Y98.82200 Z99.05110 E0.03697 F2400.00000
G1 X105.81900 Y99.16400 Z99.06456 E0.65079 F2400.00000
G1 X104.90200 Y152.05000 Z99.10067 E1.74550 F2400.00000
G1 X104.52914 Y151.66399 Z99.10103 E0.01771 F2400.00000
G1 X84.45003 Y151.31613 Z99.11474 E0.66271 F2400.00000
G1 X85.35387 Y99.18888 Z99.15033 E1.72046 F2400.00000
G1 X86.09449 Y99.20144 Z99.15084 E0.02444 F2400.00000
G1 X105.43298 Y99.53686 Z99.16404 E0.63827 F2400.00000
G1 X104.52914 Y151.66399 Z99.19963 E1.72045 F2400.00000
G1 X104.90200 Y152.05000 Z99.20000 E0.01771 F2400.00000
G1 X104.78500 Y152.04800 Z99.20000 E0.00377 F2400.00000
; Layers: 1128
G0 X104.78500 Y152.04800 Z99.20000 F2400.00000
G1 X83.94200 Y151.68700 Z99.21423 E0.68792 F2400.00000
G1 X84.85900 Y98.80100 Z99.25034 E1.74550 F2400.00000
G1 X85.87200 Y98.81800 Z99.25103 E0.03343 F2400.00000
G1 X105.70200 Y99.16200 Z99.26457 E0.65449 F2400.00000
G1 X104.78500 Y152.04800 Z99.30067 E1.74550 F2400.00000
G1 X104.41214 Y151.66199 Z99.30104 E0.01771 F2400.00000
G1 X84.32802 Y151.31413 Z99.31475 E0.66288 F2400.00000
G1 X85.23187 Y99.18681 Z99.35034 E1.72046 F2400.00000
G1 X85.86553 Y99.19745 Z99.35077 E0.02091 F2400.00000
G1 X105.31598 Y99.53486 Z99.36405 E0.64196 F2400.00000
G1 X104.41214 Y151.66199 Z99.39964 E1.72045 F2400.00000
G1 X104.78500 Y152.04800 Z99.40000 E0.01771 F2400.00000
G1 X104.66800 Y152.04601 Z99.40000 E0.00377 F2400.00000
; Layers: 1129
G0 X104.66800 Y152.04601 Z99.40000 F2400.00000
G1 X83.82000 Y151.68500 Z99.41423 E0.68809 F2400.00000
G1 X84.73700 Y98.79900 Z99.45033 E1.74550 F2400.00000
G1 X85.64300 Y98.81400 Z99.45095 E0.02990 F2400.00000
G1 X105.58500 Y99.16000 Z99.46457 E0.65819 F2400.00000
G1 X104.66800 Y152.04601 Z99.50067 E1.74550 F2400.00000
G1 X104.29514 Y151.65999 Z99.50103 E0.01771 F2400.00000
G1 X84.20602 Y151.31213 Z99.51475 E0.66304 F2400.00000
G1 X85.10987 Y99.18473 Z99.55033 E1.72046 F2400.00000
G1 X85.63657 Y99.19345 Z99.55069 E0.01738 F2400.00000
G1 X105.19898 Y99.53286 Z99.56405 E0.64566 F2400.00000
G1 X104.29514 Y151.65999 Z99.59963 E1.72045 F2400.00000
G1 X104.66800 Y152.04601 Z99.60000 E0.01771 F2400.00000
G1 X104.55100 Y152.04401 Z99.60000 E0.00377 F2400.00000
; Layers: 1130
G0 X104.55100 Y152.04401 Z99.60000 F2400.00000
G1 X83.69800 Y151.68300 Z99.61424 E0.68825 F2400.00000
G1 X84.61500 Y98.79700 Z99.65034 E1.74550 F2400.00000
G1 X85.41500 Y98.81000 Z99.65088 E0.02640 F2400.00000
G1 X105.46800 Y99.15800 Z99.66457 E0.66185 F2400.00000
G1 X104.55100 Y152.04401 Z99.70067 E1.74550 F2400.00000
G1 X104.17814 Y151.65799 Z99.70104 E0.01771 F2400.00000
G1 X84.08402 Y151.31012 Z99.71476 E0.66321 F2400.00000
G1 X84.98787 Y99.18261 Z99.75034 E1.72047 F2400.00000
G1 X85.40863 Y99.18944 Z99.75063 E0.01389 F2400.00000
G1 X105.08198 Y99.53086 Z99.76405 E0.64932 F2400.00000
G1 X104.17814 Y151.65799 Z99.79964 E1.72045 F2400.00000
G1 X104.55100 Y152.04401 Z99.80000 E0.01771 F2400.00000
G1 X104.43400 Y152.04201 Z99.80000 E0.00377 F2400.00000
; Layers: 1131
G0 X104.43400 Y152.04201 Z99.80000 F2400.00000
G1 X83.57600 Y151.67999 Z99.81424 E0.68842 F2400.00000
G1 X84.49300 Y98.79400 Z99.85033 E1.74550 F2400.00000
G1 X85.18600 Y98.80600 Z99.85081 E0.02287 F2400.00000
G1 X105.35100 Y99.15600 Z99.86457 E0.66555 F2400.00000
G1 X104.43400 Y152.04201 Z99.90067 E1.74550 F2400.00000
G1 X104.06113 Y151.65598 Z99.90104 E0.01771 F2400.00000
G1 X83.96202 Y151.30714 Z99.91475 E0.66337 F2400.00000
G1 X84.86586 Y99.18001 Z99.95033 E1.72045 F2400.00000
G1 X85.17942 Y99.18544 Z99.95055 E0.01035 F2400.00000
G1 X104.96498 Y99.52886 Z99.96405 E0.65302 F2400.00000
G1 X104.06113 Y151.65598 Z99.99963 E1.72045 F2400.00000
G1 X104.43400 Y152.04201 Z100.00000 E0.01771 F2400.00000
G1 X104.31700 Y152.03999 Z100.00000 E0.00377 F2400.00000
; Layers: 1132
G0 X104.31700 Y152.03999 Z100.00000 F2400.00000
G1 X83.45400 Y151.67799 Z100.01424 E0.68858 F2400.00000
G1 X84.37100 Y98.79200 Z100.05033 E1.74550 F2400.00000
G1 X84.95700 Y98.80300 Z100.05073 E0.01934 F2400.00000
G1 X105.23400 Y99.15400 Z100.06457 E0.66924 F2400.00000
G1 X104.31700 Y152.03999 Z100.10067 E1.74550 F2400.00000
G1 X103.94414 Y151.65397 Z100.10103 E0.01771 F2400.00000
G1 X83.84002 Y151.30513 Z100.11475 E0.66354 F2400.00000
G1 X84.74386 Y99.17857 Z100.15033 E1.72044 F2400.00000
G1 X84.95015 Y99.18244 Z100.15047 E0.00681 F2400.00000
G1 X104.84798 Y99.52687 Z100.16405 E0.65673 F2400.00000
G1 X103.94414 Y151.65397 Z100.19963 E1.72045 F2400.00000
G1 X104.31700 Y152.03999 Z100.20000 E0.01771 F2400.00000
G1 X104.20000 Y152.03799 Z100.20000 E0.00377 F2400.00000
; Layers: 1133
G0 X104.20000 Y152.03799 Z100.20000 F2400.00000
G1 X83.33200 Y151.67599 Z100.21424 E0.68875 F2400.00000
G1 X84.24900 Y98.79000 Z100.25034 E1.74550 F2400.00000
G1 X84.72900 Y98.79900 Z100.25066 E0.01584 F2400.00000
G1 X105.11700 Y99.15200 Z100.26458 E0.67291 F2400.00000
G1 X104.20000 Y152.03799 Z100.30067 E1.74550 F2400.00000
G1 X103.82713 Y151.65197 Z100.30104 E0.01771 F2400.00000
G1 X83.71802 Y151.30313 Z100.31476 E0.66370 F2400.00000
G1 X84.62185 Y99.17656 Z100.35034 E1.72044 F2400.00000
G1 X84.72215 Y99.17844 Z100.35040 E0.00331 F2400.00000
G1 X104.73097 Y99.52487 Z100.36406 E0.66039 F2400.00000
G1 X103.82713 Y151.65197 Z100.39964 E1.72045 F2400.00000
G1 X104.20000 Y152.03799 Z100.40000 E0.01771 F2400.00000
G1 X104.08300 Y152.03600 Z100.40000 E0.00377 F2400.00000
; Layers: 1134
G0 X104.08300 Y152.03600 Z100.40000 F2400.00000
G1 X83.21000 Y151.67400 Z100.41424 E0.68891 F2400.00000
G1 X84.12700 Y98.78800 Z100.45033 E1.74550 F2400.00000
G1 X84.50000 Y98.79500 Z100.45059 E0.01231 F2400.00000
G1 X105.00000 Y99.15000 Z100.46458 E0.67660 F2400.00000
G1 X104.08300 Y152.03600 Z100.50067 E1.74550 F2400.00000
G1 X103.71014 Y151.64997 Z100.50103 E0.01771 F2400.00000
G1 X83.59602 Y151.30113 Z100.51476 E0.66387 F2400.00000
G1 X84.49985 Y99.17455 Z100.55033 E1.72044 F2400.00000
G1 X104.61398 Y99.52287 Z100.56406 E0.66387 F2400.00000
G1 X103.71014 Y151.64997 Z100.59963 E1.72045 F2400.00000
G1 X104.08300 Y152.03600 Z100.60000 E0.01771 F2400.00000
G1 X103.96600 Y152.03400 Z100.60000 E0.00377 F2400.00000
; Layers: 1135
G0 X103.96600 Y152.03400 Z100.60000 F2400.00000
G1 X83.08800 Y151.67200 Z100.61425 E0.68908 F2400.00000
G1 X84.00500 Y98.78600 Z100.65034 E1.74550 F2400.00000
G1 X84.27100 Y98.79100 Z100.65052 E0.00878 F2400.00000
G1 X104.88300 Y99.14800 Z100.66458 E0.68030 F2400.00000
G1 X103.96600 Y152.03400 Z100.70067 E1.74550 F2400.00000
G1 X103.59314 Y151.64797 Z100.70104 E0.01771 F2400.00000
G1 X83.47402 Y151.29913 Z100.71477 E0.66403 F2400.00000
G1 X84.37785 Y99.17241 Z100.75034 E1.72044 F2400.00000
G1 X104.49698 Y99.52087 Z100.76407 E0.66403 F2400.00000
G1 X103.59314 Y151.64797 Z100.79964 E1.72045 F2400.00000
G1 X103.96600 Y152.03400 Z100.80000 E0.01771 F2400.00000
G1 X103.84800 Y152.03200 Z100.80000 E0.00380 F2400.00000
; Layers: 1136
G0 X103.84800 Y152.03200 Z100.80000 F2400.00000
G1 X82.96500 Y151.67000 Z100.81425 E0.68924 F2400.00000
G1 X83.88300 Y98.78400 Z100.85033 E1.74550 F2400.00000
G1 X84.04300 Y98.78700 Z100.85044 E0.00528 F2400.00000
G1 X104.76600 Y99.14600 Z100.86458 E0.68396 F2400.00000
G1 X103.84800 Y152.03200 Z100.90067 E1.74550 F2400.00000
G1 X103.47514 Y151.64598 Z100.90104 E0.01771 F2400.00000
G1 X83.35103 Y151.29713 Z100.91477 E0.66420 F2400.00000
G1 X84.25586 Y99.17025 Z100.95033 E1.72045 F2400.00000
G1 X104.37997 Y99.51887 Z100.96407 E0.66420 F2400.00000
G1 X103.47514 Y151.64598 Z100.99963 E1.72045 F2400.00000
G1 X103.84800 Y152.03200 Z101.00000 E0.01771 F2400.00000
G1 X103.73100 Y152.03000 Z101.00000 E0.00377 F2400.00000
; Layers: 1137
G0 X103.73100 Y152.03000 Z101.00000 F2400.00000
G1 X82.84300 Y151.66800 Z101.01425 E0.68941 F2400.00000
G1 X83.76100 Y98.78200 Z101.05033 E1.74550 F2400.00000
G1 X83.81400 Y98.78300 Z101.05037 E0.00175 F2400.00000
G1 X104.64900 Y99.14400 Z101.06458 E0.68766 F2400.00000
G1 X103.73100 Y152.03000 Z101.10067 E1.74550 F2400.00000
G1 X103.35815 Y151.64398 Z101.10103 E0.01771 F2400.00000
G1 X83.22903 Y151.29513 Z101.11477 E0.66436 F2400.00000
G1 X84.13386 Y99.16810 Z101.15033 E1.72045 F2400.00000
G1 X104.26297 Y99.51687 Z101.16407 E0.66436 F2400.00000
G1 X103.35815 Y151.64398 Z101.19963 E1.72045 F2400.00000
G1 X103.73100 Y152.03000 Z101.20000 E0.01771 F2400.00000
G1 X103.61400 Y152.02800 Z101.20000 E0.00377 F2400.00000
; Layers: 1138
G0 X103.61400 Y152.02800 Z101.20000 F2400.00000
G1 X82.72100 Y151.66600 Z101.21426 E0.68957 F2400.00000
G1 X83.63900 Y98.78000 Z101.25034 E1.74550 F2400.00000
G1 X104.53200 Y99.14200 Z101.26459 E0.68957 F2400.00000
G1 X103.61400 Y152.02800 Z101.30067 E1.74550 F2400.00000
G1 X103.24114 Y151.64198 Z101.30104 E0.01771 F2400.00000
G1 X83.10703 Y151.29313 Z101.31477 E0.66453 F2400.00000
G1 X84.01186 Y99.16602 Z101.35034 E1.72045 F2400.00000
G1 X104.14597 Y99.51487 Z101.36407 E0.66453 F2400.00000
G1 X103.24114 Y151.64198 Z101.39964 E1.72045 F2400.00000
G1 X103.61400 Y152.02800 Z101.40000 E0.01771 F2400.00000
G1 X103.49700 Y152.02600 Z101.40000 E0.00377 F2400.00000
; Layers: 1139
G0 X103.49700 Y152.02600 Z101.40000 F2400.00000
G1 X82.59900 Y151.66299 Z101.41425 E0.68974 F2400.00000
G1 X83.51600 Y98.77800 Z101.45033 E1.74547 F2400.00000
G1 X104.41500 Y99.14000 Z101.46459 E0.68977 F2400.00000
G1 X103.49700 Y152.02600 Z101.50067 E1.74550 F2400.00000
G1 X103.12415 Y151.63997 Z101.50103 E0.01771 F2400.00000
G1 X82.98502 Y151.29014 Z101.51477 E0.66469 F2400.00000
G1 X83.88886 Y99.16402 Z101.55033 E1.72042 F2400.00000
G1 X104.02897 Y99.51287 Z101.56407 E0.66472 F2400.00000
G1 X103.12415 Y151.63997 Z101.59963 E1.72045 F2400.00000
G1 X103.49700 Y152.02600 Z101.60000 E0.01771 F2400.00000
; --- Helical -> LbL Transition Wedge (extrude 1 -> 0) ---
G1 X82.59900 Y151.66299 Z101.60000 E0.64057 F2400.00000
G1 X83.51600 Y98.77800 Z101.60000 E1.30619 F2400.00000
G1 X104.41500 Y99.14000 Z101.60000 E0.46701 F2400.00000
G1 X103.49700 Y152.02600 Z101.60000 E0.86691 F2400.00000
G1 X103.12415 Y151.63997 Z101.60000 E0.00876 F2400.00000
G1 X82.98502 Y151.29014 Z101.60000 E0.28324 F2400.00000
G1 X83.88886 Y99.16402 Z101.60000 E0.42723 F2400.00000
G1 X104.02897 Y99.51287 Z101.60000 E0.11941 F2400.00000
G1 X103.12415 Y151.63997 Z101.60000 E0.00315 F2400.00000
G0 X103.49700 Y152.02600 Z101.60000 F2400.00000
G1 X100.78796 Y151.97894 Z101.40185 E-0.76000 F2400.00000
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
